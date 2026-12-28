---
name: The Hurewicz property after countable deletions in a product factor
kind: general
concerns:
  properties: [hurewicz]
  operators: [cocountable-refinement, product]
status: lean
lean: TopologyByExample.CocountableRefinement.hurewicz_prod
---
## Statement

Write $X^*$ for the [cocountable refinement](../operators/cocountable-refinement.md)
of $X$. If $X\times Y$ is [Hurewicz](../properties/hurewicz.md), then
$X^*\times Y$ is Hurewicz.

## Proof

Given a sequence of open covers of $X^*\times Y$, refine each by
rectangles $(A\setminus C)\times B$ with $A$ open in $X$, $B$ open
in $Y$ and $C$ countable. Record a cover member containing each
rectangle. The enlarged rectangles $A\times B$ cover $X\times Y$.
By [indexed Hurewicz selection](hurewicz-indexed-selections.md)
choose finitely many in each cover so that each point belongs to
their union for all sufficiently large indices.

Let $D$ be the union of the deleted sets $C$ for all these choices.
The recorded cover members already cover each point outside
$D\times Y$ eventually. Write $D=\bigcup_n D_n$ with $D_n$ finite
and increasing. For each $x\in D$, the map $(s,y)\mapsto(x,y)$
makes the fibre $\{x\}\times Y$ a
[Hurewicz image](hurewicz-continuous-images.md) of $X\times Y$.
Make finite selections from the original covers that cover each
point of that fibre eventually.

At index $n$ add the selections for all $x\in D_n$ to the recorded
cover members. The selection is still finite, and each point of
$D\times Y$ now belongs to its union eventually too. $\blacksquare$
