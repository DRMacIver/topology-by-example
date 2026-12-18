---
name: Small dense sets in regular ccc spaces of countable $\pi$-character
kind: implication
hypotheses: [regular, countable-chain-condition, countable-pi-character]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.PiBounds.piDensity
---
## Statement

Every [regular](../properties/regular.md) space satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
with [countable $\pi$-character](../properties/countable-pi-character.md)
has [density at most the continuum](../properties/density-at-most-c.md).

## Proof

We use the first step of the
[cardinality bound for spaces with $G_\delta$ points](regular-countable-chain-condition-gdelta-points-countable-pi-character-implies-cardinality-at-most-c.md).
Assume $X$ is nonempty and fix countable local $\pi$-bases at its points.
Start with one point. At each countable stage, for each nonempty countable
family drawn from the local $\pi$-bases at previously chosen points whose
union is not dense in $X$, add a point outside the closure of its union.

Let $D$ be the set of points chosen before $\omega_1$. Its size is at
most $\mathfrak c$ because $\mathfrak c^{\aleph_0}=\mathfrak c$ and
$\aleph_1\leq\mathfrak c$. Every nonempty countable family drawn from the
local $\pi$-bases at points of $D$ was considered at some stage, since
countably many countable ordinals have countable supremum.

If $D$ is not dense, regularity gives a closed neighbourhood $K$ of a
point outside $\overline D$ with $K\cap\overline D=\varnothing$.
Choose a maximal disjoint family from the local $\pi$-bases at points of
$D$ among members lying in $X\setminus K$. It is countable, and its
union has closure containing $D$. Indeed, a point of $D$ outside this
closure would provide another local $\pi$-base member to add.
But the union misses the nonempty interior of $K$, so the construction
placed a point of $D$ outside its closure. This contradiction proves
density. $\blacksquare$
