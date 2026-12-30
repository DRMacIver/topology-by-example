---
name: Locally constant extensions from nowhere dense sets
kind: general
concerns: {properties: [p-space, t1, nodec, cardinality-at-most-c]}
status: lean
lean: TopologyByExample.ColourGraph.ClopenOnNowhereDense.extend
---
## Statement

Suppose $D$ is a $T_1$ [P-space](../properties/p-space.md) with a clopen neighbourhood of each
nowhere dense set inside every prescribed open neighbourhood.
Let $E\subseteq D$ be nowhere dense and let $Y$ be a nonempty
set of size at most $\mathfrak c$. Every map $f:E\to Y$ extends
to a locally constant map on $D$.

## Proof

Choose an injection $c:Y\to 2^{\mathbb N}$. For each $n$ divide
$E$ into two parts according to bit $n$ of $c(f(x))$. Both parts
are closed, since each has a clopen neighbourhood missing any
given exterior point. Take a clopen set containing the part with
bit 1 and missing the part with bit 0.

The indicators of these clopen sets give a map $D\to2^{\mathbb N}$
extending $c\circ f$. Its fibres are open by the P-space property.
Follow the map by a left inverse of $c$, assigning any fixed
element of $Y$ to unused codes. $\blacksquare$
