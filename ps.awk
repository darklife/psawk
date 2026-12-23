#!/usr/bin/awk -f

# Copyright (c) 2026, Marcelo Samsoniuk
# All rights reserved.
#
# Redistribution and use in source and binary forms, with or without
# modification, are permitted provided that the following conditions are met:
#
# * Redistributions of source code must retain the above copyright notice, this
#   list of conditions and the following disclaimer.
#
# * Redistributions in binary form must reproduce the above copyright notice,
#   this list of conditions and the following disclaimer in the documentation
#   and/or other materials provided with the distribution.
#
# * Neither the name of the copyright holder nor the names of its
#   contributors may be used to endorse or promote products derived from
#   this software without specific prior written permission.
#
# THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
# AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
# IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
# DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
# FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
# DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
# SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
# CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
# OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
# OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

BEGIN { SP=0; DEBUG=0; INSIDE="!"; DICT["ver"]="PSAWKv0.1"; }

function pop()     { return STK[SP++];     }
function push(val) { return STK[--SP]=val; }

function parse(LVL,STR,SAVE)
{
    if(DEBUG) print "parse level "LVL":"STR;
    n=split(STR,LIST);
    for(i=1;i<=n;i++)
    {
        if(LIST[i]=="%")    { break; }
        if(LIST[i]=="#")    { continue; }
        if(LIST[i]=="}")    { push(INSIDE); INSIDE="!"; continue; }
        if(LIST[i]=="{")    { if(DEBUG) print "inside is { "INSIDE" }"; INSIDE="#"; continue; }
        if(INSIDE!="!")     { INSIDE=INSIDE" "LIST[i]; if(DEBUG) print "inside is { "INSIDE" }"; continue; }
        if(LIST[i]=="def")  { A=pop(); B=pop(); sub("/","",B); DICT[B]=A; if(DEBUG) print "def: dict["B"]={"A" }"; continue; }
        if(LIST[i]=="show") { print "show:",pop(); continue; }
        if(LIST[i]=="add")  { A=pop(); B=pop(); push(B+A); continue; }
        if(LIST[i]=="mul")  { A=pop(); B=pop(); push(B*A); continue; }
        if(LIST[i]=="sub")  { A=pop(); B=pop(); push(B-A); continue; }
        if(LIST[i]=="div")  { A=pop(); B=pop(); push(B/A); continue; }
        if(LIST[i]=="mod")  { A=pop(); B=pop(); push(B%A); continue; }
        if(LIST[i]=="end")  { exit }
        if(LIST[i]=="dup")  { A=pop(); push(A); push(A);          continue; }
        if(LIST[i]=="exch") { A=pop(); B=pop(); push(A); push(B); continue; }
        if(LIST[i]=="dict") { for(j in DICT) if(DEBUG) print "  dict["j"] defined as {"DICT[j]" }"; continue; }
        if(LIST[i]=="dump") { for(j=SP;j<=0;j++) print "  stackt["j"]={"STK[j]" }"; continue; }
        if(LIST[i]=="debug"){ print "debug is now",(DEBUG=!DEBUG)?"on":"off"; continue }
        if(DICT[LIST[i]])   { STR=parse(LVL+1,DICT[LIST[i]],STR" "i); n=split(STR,LIST); i=LIST[n--];  continue; }
                       else { delete DICT[LIST[i]]; }

        push(LIST[i]);

        if(DEBUG) print "    stack["SP"]:",STK[SP];
    }
    return SAVE;
}

{ if(DEBUG) print "input: ",$0; parse(0,$0,0); }
