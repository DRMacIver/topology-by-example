---
value: true
status: lean
lean: TopologyByExample.SignedRanks.sigmaLocallyFinitePiBase
---
For each $n$, use the family of sets $C_n(x)$ for $x$ with
all ranks at most $n$. At any $y$ the neighbourhood $C_n(y)$ meets
at most one member of this family. Indeed all points of $C_n(y)$
agree with $y$ through rank $n$, and these entries determine $x$
if $C_n(x)$ meets $C_n(y)$.

Every nonempty open set contains some $U(x,n,E)$. Form $z$ from
$x$ by adding to $B_x$ the pairs $(n+1,r)$ for $r\in E$.
This is possible since $E$ misses $P(x)$. Choose $m\ge n$ bounding
all ranks of $z$. Then $C_m(z)\subseteq U(x,n,E)$, since every
extension preserves those negative labels and therefore cannot use
any of them as positive labels. $\blacksquare$
