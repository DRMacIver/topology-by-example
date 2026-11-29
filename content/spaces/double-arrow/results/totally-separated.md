---
name: Totally separated
status: lean
lean: TopologyByExample.DoubleArrow.instTotallySeparatedSpace
order: 3
---
## Statement

For any two distinct points $p, q \in D$ there are disjoint open sets $U \ni p$
and $V \ni q$ with $U \cup V = D$.

## Proof

By the theorem that
[a linear order with a jump between any two points is totally separated](../../../theorems/jumps-totally-separated.md),
it suffices to show that for all $p < q$ in $D$ there are $c < d$ in $D$ with
$p \le c$, $d \le q$ and no point strictly between $c$ and $d$.

If $\pi(p) < \pi(q)$, choose $z$ with $\pi(p) < z < \pi(q)$. Then $0 < z < 1$,
and $c = (z, 0)$, $d = (z, 1)$ lie in $D$ with no point between them, since a
point between them would have first coordinate $z$. Moreover $p < c$ and $d < q$,
since the first coordinates satisfy $\pi(p) < z < \pi(q)$. If $\pi(p) = \pi(q) = x$,
then $p = (x, 0)$ and $q = (x, 1)$, and $c = p$, $d = q$ will do. $\blacksquare$

In particular every connected subset of $D$ has at most one point, by the theorem
that [a preconnected set meeting a clopen set lies in it](../../../theorems/preconnected-subset-clopen.md).
