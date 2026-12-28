---
name: Feebly compact spaces of pointwise countable type are weakly compact-bounded
kind: implication
hypotheses: [pointwise-countable-type, feebly-compact]
conclusion: weakly-compact-bounded
status: lean
lean: TopologyByExample.PointwiseCountableType.weaklyCompactBounded
---
## Statement

Every [feebly compact](../properties/feebly-compact.md) space
[of pointwise countable type](../properties/pointwise-countable-type.md)
is [weakly compact-bounded](../properties/weakly-compact-bounded.md).

## Proof

Let $(U_n)$ be a sequence of nonempty open sets. By feeble compactness
some point $x$ has every neighbourhood meeting infinitely many terms.
Take a compact set $K$ containing $x$ with a decreasing countable
outer base $(B_n)$ of open sets. For each $n$ pick $j_n\ge n$ and
$y_n\in B_n\cap U_{j_n}$.

Then $K\cup\{y_n:n\in\mathbb N\}$ is compact. Indeed, finitely many
members of any open cover cover $K$. Their union contains some $B_m$,
so covers every $y_n$ with $n\ge m$. Finitely many further members
cover the remaining terms. This compact set meets $U_{j_n}$ for every
$n$, hence meets terms of arbitrarily large index. $\blacksquare$
