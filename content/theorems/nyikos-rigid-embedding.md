---
name: Embedding small regular separable spaces in $\mathbb R$-rigid Nyikos spaces
kind: general
status: lean
lean: TopologyByExample.Nyikos.rigid_extension
concerns:
  properties: [regular-hausdorff, separable, first-countable, countably-compact, strongly-connected]
references:
  - {source: bardyla-nyikos-zdomskyy-2025, locator: "Proof of Corollary 3.7(2)", note: "The cardinal hypothesis used in the proof."}
---
## Statement

A *Nyikos space* is a [regular Hausdorff](../properties/regular-hausdorff.md),
[separable](../properties/separable.md),
[first countable](../properties/first-countable.md),
[countably compact](../properties/countably-compact.md) space. A space
is *$\mathbb R$-rigid* if
[every continuous real function on it is constant](../properties/strongly-connected.md).

If the [bounding number](../axioms/bounding-number-aleph-one.md)
$\mathfrak b$ and [splitting number](../axioms/splitting-number-aleph-one.md)
$\mathfrak s$ satisfy $\aleph_1<\mathfrak b=\mathfrak s=\mathfrak c$,
every regular Hausdorff separable first countable space of
[weight](nyikos-weight.md) less than $\mathfrak c$ embeds in an
$\mathbb R$-rigid Nyikos space.

## Proof

*Obtaining two points with common values.* Take the given space $X$
and a [space $J$ with two distinct points identified by every continuous real function](nyikos-small-pair.md).
The disjoint sum $Z=X\sqcup J$ is [regular](sum-regular.md),
[Hausdorff](sum-t2.md), [separable](sum-separable.md) and
[first countable](sum-first-countable.md). The strict inequality
$\aleph_1<\mathfrak c$ gives $w(J)<\mathfrak c$ by
[the weight bound](nyikos-weight.md) and $|J|\le\aleph_1$.
The two bases together give $w(Z)<\mathfrak c$. Every continuous
real function on $Z$ restricts to one on $J$, so the two specified
points still have the same value.

*Obtaining a countably compact space.* The
[sequence construction](nyikos-corkscrew.md) embeds $Z$ in an
$\mathbb R$-rigid regular Hausdorff first countable separable space
$R$ of weight less than $\mathfrak c$. By the
[regular extension theorem](nyikos-regular.md), $R$ embeds densely
in a regular Hausdorff first countable countably compact space $Y$.
A countable dense set in $R$ remains dense in $Y$. A continuous
real function on $Y$ has a single value on $R$, and its closed
fibre at that value contains the dense set $R$. Hence $Y$ is
$\mathbb R$-rigid. Composing the embeddings gives a copy of $X$
in $Y$. $\blacksquare$
