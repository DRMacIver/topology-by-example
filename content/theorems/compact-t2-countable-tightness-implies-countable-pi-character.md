---
name: Countably tight compact Hausdorff spaces have countable π-character
kind: implication
hypotheses: [compact, t2, countable-tightness]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.CountablePiCharacter.of_compact
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space with [countable tightness](../properties/countable-tightness.md)
has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

Let $X$ be such a space. First, every nonempty closed subspace $F$
has a point of countable $\pi$-character relative to $F$. Otherwise
Šapirovskiĭ's mapping theorem gives a closed subspace of $F$ mapping
continuously onto the Cantor cube $2^{\omega_1}$.

This is impossible. Countable tightness passes to subspaces and to
images under closed continuous surjections. Indeed, if $y$ is in the
closure of $A$ in the image, the closed image of the closure of the
inverse image of $A$ contains $y$. Apply countable tightness at a
preimage of $y$ in that closure and project the resulting countable
set. The surjection onto the cube would be closed by compactness.
But the all-ones point is in the closure of the finite-support points
of the cube, and no countable family of them suffices since their
supports miss a common coordinate.

Next let $U$ be nonempty and open in $X$. By regularity choose a
nonempty open $V$ with $\overline V\subseteq U$. Take a countable
local $\pi$-base at some $x\in\overline V$ relative to $\overline V$.
Write each member as $O\cap\overline V$ with $O$ open in $X$.
The sets $O\cap V$ are nonempty by density and form a local $\pi$-base
at $x$ in $X$. Thus the points of countable $\pi$-character are dense.

Finally, any $p\in X$ belongs to the closure of a countable set of
these points. Take the union of their countable local $\pi$-bases.
Each open neighbourhood of $p$ contains one of the chosen points, so
it contains a member of this countable family. $\blacksquare$
