---
name: Contractible Artinian spaces admit homotopy units
kind: implication
hypotheses: [artinian, contractible]
conclusion: h-space
status: lean
lean: TopologyByExample.ArtinianSpace.unit_of_contractible
---
## Statement

Every [contractible](../properties/contractible.md)
[Artinian space](../properties/artinian.md) admits an
[H-space structure](../properties/h-space.md).

## Proof

Pass to the [Kolmogorov quotient](../operators/kolmogorov-quotient.md),
which is still [Artinian](kolmogorov-quotient-artinian.md) and
[contractible](kolmogorov-quotient-contractible.md). It suffices to
give the quotient an H-space structure, since this
[lifts](kolmogorov-quotient-h-space.md).

Choose a finite dense subset $D$ of the quotient $X$.
Indeed, starting with the empty set, keep adding points outside
the closure of the points chosen so far. The complements of these
closures decrease strictly, so the process stops. Take a
[finite homotopy model](artinian-t0-finite-homotopy-model.md)
$r:X\to S$ relative to $D$. The finite space $S$ is contractible,
so it admits a [contraction fixing an isolated point](finite-t0-isolated-pointed-contraction.md)
$e$. Since $S$ contains $D$, this dense set contains $e$.
Thus we may first deform the identity of $X$ to the retraction,
then contract its image to $e$, fixing $e$ throughout.

Use the constant multiplication with value $e$. Both translations
by $e$ are homotopic to the identity relative to $\{e\}$ by this
contraction. $\blacksquare$
