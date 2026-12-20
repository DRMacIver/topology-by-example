---
name: Realising moves within the summands when one summand is connected
kind: general
concerns: {properties: [connected, finitely-many-orbits, torsion-homeomorphism-group], operators: [sum]}
status: lean
lean: TopologyByExample.IndependentProjection.sumCongr_on_same_side
---
## Statement

Let $X$ be [connected](../properties/connected.md) and $Y$ arbitrary.
For every self-homeomorphism $h$ of the [sum](../operators/sum.md)
$X\sqcup Y$, there are self-homeomorphisms $f$ of $X$ and $g$ of $Y$
such that $f\sqcup g$ agrees with $h$ at every point $z$ for which
$z$ and $h(z)$ lie in the same summand.

## Proof

If $h(X)$ meets $X$, the connectedness of $h(X)$ gives $h(X)\subseteq X$,
since $X$ is clopen. The connectedness of $X$ and clopenness of $h(X)$
give the reverse inclusion. Thus $h$ restricts to homeomorphisms of the
two summands. This is also immediate when $X$ is empty.

Otherwise $X$ and $h(X)$ are disjoint clopen sets. Exchange them by $h$
on $X$ and $h^{-1}$ on $h(X)$, fixing the complement. Composing $h$ on
the left with this exchange gives a homeomorphism fixing $X$ pointwise.
If $z,h(z)\in Y$ then $h(z)$ lies outside both exchanged sets, so the
composite agrees with $h$ at $z$. Restrict it to $X$ and $Y$.
$\blacksquare$
