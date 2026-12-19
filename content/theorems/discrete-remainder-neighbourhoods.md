---
name: A neighbourhood basis detecting the least size of a member
kind: general
concerns:
  operators: [discrete-remainder]
  properties: [compact, zero-dimensional, t2]
status: lean
lean: TopologyByExample.DiscreteRemainder.clopen_basis_iff
---
## Statement

For a free ultrafilter $p$ on $X$, put $m(p)=\min\{|A|:A\in p\}$.
Let $D$ be an infinite set. In the
[discrete remainder](../operators/discrete-remainder.md) $X^*$,
the point $p$ has a neighbourhood basis of clopens homeomorphic to
$D^*$ if and only if $m(p)=|D|$.

## Proof

Choose $A\in p$ attaining the minimum, which exists since $X\in p$
and cardinals are well ordered. Write $B^*=\{q\in X^*:B\in q\}$.

*The minimum gives the basis.* If $m(p)=|D|$, take any neighbourhood
of $p$ and a basic neighbourhood $B^*$ inside it. Then
$(A\cap B)^*$ is a clopen neighbourhood inside $B^*$.
The set $A\cap B$ belongs to $p$ and is contained in $A$,
so has size $m(p)=|D|$. Thus this clopen is
[homeomorphic to $D^*$](discrete-remainder-clopens.md).

*The basis gives the minimum.* Choose a clopen neighbourhood of $p$
homeomorphic to $D^*$ inside $A^*$. It has the
[form $B^*$](discrete-remainder-clopen-order.md), so
$B^*=(A\cap B)^*$. Since $A\cap B$ is in $p$, it again has
size $m(p)$ and is infinite. The
[homeomorphism type of the clopen](discrete-remainder-clopens.md)
forces this size to be $|D|$. $\blacksquare$
