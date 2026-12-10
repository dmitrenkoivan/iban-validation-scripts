<?php
// Copyright (c) 2026 Ivan Dmytrenko (https://github.com/dmitrenkoivan/iban-validation-scripts)
// SPDX-License-Identifier: Apache-2.0
function ok(string $r):bool{$s=strtoupper(preg_replace('/\s+/','',$r));if(!preg_match('/^SE\d{2}[A-Z0-9]{20}$/',$s))return false;$m=0;foreach(str_split(substr($s,4).substr($s,0,4)) as $c)foreach(str_split($c>'9'?(string)(ord($c)-55):$c) as $d)$m=($m*10+(int)$d)%97;return $m===1;}
foreach(array_slice($argv,1)?:['SE'.str_repeat('0',22)] as $a)echo "$a ".(ok($a)?'VALID':'INVALID')."\n";
