---
name: Pseudometrizable spaces are of countable type
kind: implication
hypotheses: [pseudometrizable]
conclusion: countable-type
status: lean
lean: TopologyByExample.CountableTypeSpace.of_pseudoMetrizable
---
## Statement

Every [pseudometrizable](../properties/pseudometrizable.md) space is
[of countable type](../properties/countable-type.md).

## Proof

Choose a compatible pseudometric. The unions of balls of radius $1/n$
centred in a compact set $K$, for $n\geq 1$, form a countable outer base
at $K$. For an open set $U$ containing a nonempty $K$, choose at each
point of $K$ a ball whose concentric double lies in $U$. Finitely many
of the smaller balls cover $K$. If $1/n$ is less than all their radii,
the triangle inequality puts the whole $1/n$-neighbourhood of $K$ in $U$.
For $K=\varnothing$ the unions are empty. $\blacksquare$
