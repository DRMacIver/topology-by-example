---
name: Nonempty ultraconnected spaces without nontrivial convergent sequences are weakly contractible
kind: implication
hypotheses: [ultraconnected, ~has-nontrivial-convergent-sequence, ~empty-space-property]
conclusion: weakly-contractible
status: lean
lean: TopologyByExample.UltraconnectedSpace.weakContractible_of_no_sequence
---
## Statement

Every [nonempty](../properties/empty-space-property.md)
[ultraconnected](../properties/ultraconnected.md) space with
[no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [weakly contractible](../properties/weakly-contractible.md).

## Proof

Let $X$ be such a space and let $f\colon S^n\to X$ be continuous. We show
that $f$ is homotopic to a constant map. If its image were infinite,
we could choose a sequence of points of the sphere with pairwise
distinct images. Passing to a convergent subsequence on the sphere
would give an injective convergent sequence in $X$.

By ultraconnectedness any two nonempty closed sets intersect. Applying
this repeatedly to the finitely many point closures
$\overline{\{f(x)\}}$ gives a point $p$ in all of them. Hence every
open neighbourhood of $p$ contains the entire image.

Set $H(t,x)=f(x)$ for $t<1$ and $H(1,x)=p$. The preimage of an open
set $U$ is the whole cylinder if $p\in U$, and
$[0,1)\times f^{-1}(U)$ otherwise. This gives a
[homotopy by specialisation](pointwise-specialisation-homotopy.md)
to the constant map at $p$. $\blacksquare$
