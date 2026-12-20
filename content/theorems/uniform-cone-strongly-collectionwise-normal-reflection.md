---
name: A strongly collectionwise normal uniform-height cone has strongly collectionwise normal base
kind: transfer
operator: uniform-cone
clauses:
- [~result.strongly-collectionwise-normal, arg1.strongly-collectionwise-normal]
status: lean
lean: TopologyByExample.DiagonalRoots.cone
lean_proof: "fun _ ↦ TopologyByExample.DiagonalRoots.cone"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) over $X$ is
[strongly collectionwise normal](../properties/strongly-collectionwise-normal.md),
so is $X$.

## Proof

Identify $X$ with the closed copy at height one. Given a diagonal
neighbourhood $R$ in $X^2$, enlarge it to $T$ by adding all pairs
with at least one point outside $X$. At a point of $X$ choose an
open neighbourhood whose square lies in $R$ and extend the neighbourhood
to an open set of the cone. Its square lies in $T$. Elsewhere use the
open complement of $X$. Thus $T$ is a diagonal neighbourhood.
Choose a diagonal neighbourhood $S$ with $S\circ S\subseteq T$.
Its restriction to $X^2$ has relational square contained in $R$.
$\blacksquare$
