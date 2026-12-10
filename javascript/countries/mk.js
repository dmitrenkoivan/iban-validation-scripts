// Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/iban-validation-scripts)
// SPDX-License-Identifier: Apache-2.0
const ok=r=>{let s=r.replace(/\s+/g,"").toUpperCase(),m=0;if(!/^MK\d{2}[A-Z0-9]{15}$/.test(s))return !1;for(let c of s.slice(4)+s.slice(0,4))for(let d of c>"9"?""+(c.charCodeAt()-55):c)m=(m*10+ +d)%97;return m===1;};
for(let a of process.argv.slice(2).length?process.argv.slice(2):["MK00"+ "0"*15])console.log(a,ok(a)?"VALID":"INVALID");
