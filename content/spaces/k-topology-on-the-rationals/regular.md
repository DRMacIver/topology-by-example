---
value: false
status: lean
lean: TopologyByExample.RationalKSpace.not_regularSpace
---
## Proof

The set $K$ is closed. At $0$ its complement contains $B(0,r)\setminus K$
for every $r>0$. Every nonzero $x$ outside $K$ has a usual ball missing
$K$, since $B(x,|x|/2)$ meets only finitely many terms of the sequence
and none equals $x$.

Let $U$ and $V$ be open sets containing $0$ and $K$, respectively.
Choose $r>0$ with $B(0,r)\setminus K\subseteq U$ and then an integer
$n\ge 1$ with $1/n<r$. Since $1/n\ne 0$, some usual ball about $1/n$
lies in $V$. This ball contains a rational $y$ strictly between
$1/(n+1)$ and $1/n$. Then $y\notin K$ and $y\in U\cap V$, so $0$
and $K$ have no disjoint open neighbourhoods. $\blacksquare$
