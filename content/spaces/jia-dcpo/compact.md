---
value: false
status: lean
lean: TopologyByExample.JiaDcpo.not_compactSpace
---
In fact a compact set $K$ meets only finitely many blocks. In each block
$i$ meeting $K$ choose a column $f(i)$ meeting $K$, and set $f(i)=0$
elsewhere. Put
$$
U_n=L\setminus\bigcup_{i\ge n}\downarrow(i,f(i),\infty).
$$
Each $U_n$ is upper. If it contains a top $(b,j,\infty)$ it also contains
$(b,j,f(b+1)+1)$, which is too high to lie below the chosen top in
block $b+1$. Thus $U_n$ is [open](scott.md).

The sets $U_n$ increase and cover $L$, since $U_{b+2}$ contains block
$b$. One $U_n$ therefore covers $K$. By choice of $f$, no block with
index at least $n$ can meet $K$. This rules out $K=L$. $\blacksquare$
