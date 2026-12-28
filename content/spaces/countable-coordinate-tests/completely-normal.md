---
value: true
status: lean
lean: TopologyByExample.CoordinateTests.completelyNormal
---
## Proof

Suppose $A\cap\overline B=B\cap\overline A=\varnothing$. Choose the
coordinate $f$ with $f(r)=1$ if $x_r\in A$ and $f(r)=0$ otherwise.
Adjoin to $A$ all tests $t(p,h)$ outside $\overline B$ with
$h(f)=1$. The resulting set is open, since it contains
$U(r,\{f\})\setminus\overline B$ at every foot $x_r\in A$.
Similarly adjoin to $B$ all tests outside $\overline A$ with
$h(f)=0$. The two open sets are disjoint. $\blacksquare$
