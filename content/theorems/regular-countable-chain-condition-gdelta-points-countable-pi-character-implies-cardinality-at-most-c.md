---
name: Cardinality of regular ccc spaces with countable $\pi$-character and $G_\delta$ points
kind: implication
hypotheses: [regular, countable-chain-condition, gdelta-points, countable-pi-character]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.PiBounds.piCharacter
cross_ids:
  pi-base: [T000903]
---
## Statement

A [regular](../properties/regular.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
with [$G_\delta$ points](../properties/gdelta-points.md) and
[countable $\pi$-character](../properties/countable-pi-character.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Fix countable local $\pi$-bases. Starting with one point in a nonempty
space, at each countable stage consider all countable families drawn
from the local $\pi$-bases of the points already chosen. Whenever their
union is not dense, add one point outside its closure. Take unions at
limit stages. The resulting set $D$ after $\omega_1$ stages has size
at most $\mathfrak c$, since $\mathfrak c^{\aleph_0}=\mathfrak c$.
Every countable family from the local $\pi$-bases on $D$ was considered
at some stage.

If $D$ is not dense, take a proper open set containing $D$ whose
closure is proper, using regularity. Inside it choose a maximal disjoint
family from the local $\pi$-bases on $D$. This family is countable and
its union has closure containing $D$, since otherwise one could add
another member. This contradicts the construction.

The local $\pi$-bases on $D$ thus form a $\pi$-base for the space.
Inside any nonempty open set a maximal disjoint family from this
$\pi$-base is countable and has dense union there. Hence there are at
most $\mathfrak c$ possible closures of open sets. By regularity and
the $G_\delta$ hypothesis, each singleton is a countable intersection
of such closures. This gives the claimed bound. $\blacksquare$
