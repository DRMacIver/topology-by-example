---
name: A modified layered space has the countable chain condition exactly when every pairwise incompatible set of labels is countable
kind: general
concerns: {properties: [countable-chain-condition, countable-pi-weight]}
status: lean
lean: TopologyByExample.SpreadClosure.ccc_iff
---
## Statement

Let $X$ be a nonempty regular Hausdorff space without isolated points
of [countable $\pi$-weight](../properties/countable-pi-weight.md).
Let $\ell:X\to P$ be a labelling by a preordered set such that every
infinite set accumulates in every layer $\ell^{-1}(p)$. Two labels are
*compatible* when they have a common upper bound. The
[countable modification](countable-modification-local-pi-bases.md)
of the [layered topology](../glossary/layered-topology.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md)
if and only if every pairwise incompatible subset of $P$ is countable.

## Proof

Each label $p$ gives a nonempty open set $X_{\ge p}$ of points whose
label is at least $p$. Incompatible labels give disjoint sets,
proving necessity.

Conversely fix a countable $\pi$-base $\mathcal B$ in $X$. Inside
each member of a disjoint family of nonempty open sets choose a
[slice](modified-layers-local-pi-bases.md) $B_{\ge p}$ with
$B\in\mathcal B$. For fixed $B$ the labels are distinct and pairwise
incompatible. Indeed, every label occurs in $B$, so a common upper
bound would give a point in both slices. Each $B$ accounts for at
most countably many members, and there are countably many choices of
$B$. $\blacksquare$
