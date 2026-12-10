// Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/iban-validation-scripts)
// SPDX-License-Identifier: Apache-2.0
#include <iostream>
#include <string>
#include <vector>
bool ok(const std::string& r){
  std::string s;for(unsigned char c:r)if(c>' ')s.push_back(c>='a'&&c<='z'?c-32:c);
  if(s.size()!=21||s[0]!='L'||s[1]!='I')return false;
  for(size_t i=2;i<s.size();++i){char c=s[i];bool A=c>='A'&&c<='Z',D=c>='0'&&c<='9';if((i<4&&!D)||(i>=4&&!A&&!D))return false;}
  int m=0;for(char c:s.substr(4)+s.substr(0,4))for(char d:(c>'9'?std::to_string(c-55):std::string(1,c)))m=(m*10+(d-'0'))%97;
  return m==1;
}
int main(int argc,char** argv){std::vector<std::string> v=argc>1?std::vector<std::string>(argv+1,argv+argc):std::vector<std::string>{"LI"+std::string(19,'0')};for(auto& a:v)std::cout<<a<<" "<<(ok(a)?"VALID":"INVALID")<<"\n";}
