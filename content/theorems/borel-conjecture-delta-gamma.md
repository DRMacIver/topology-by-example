---
name: Borel’s conjecture makes every Tychonoff δ-space a γ-space
kind: implication
hypotheses: [tychonoff-space, delta-space]
conclusion: gamma-space
lean_proof: >-
  letI : CompletelyRegularSpace X := h1.1;
  TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.gamma_of_borel a1 h2
status: lean
axioms: [borel-conjecture]
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.gamma_of_borel
---
## Statement

If [Borel’s conjecture](../axioms/borel-conjecture.md) holds,
every [Tychonoff](../properties/tychonoff-space.md) space $X$ with
the [$\delta$ property](delta-cover-by-finite-tests.md) satisfies
[$S_1(\Omega,\Gamma)$](gamma-cover-diagonal-selection.md).

## Proof

Every open [$\omega$-cover](gamma-and-omega-covers.md) of $X$
has a countable $\omega$-subcover. Indeed, consider the subsets
$A\subseteq X$ for which some countable subfamily covers each finite
subset of $A$ by a single member. This class contains the cover and
is closed under lower limits. For a sequence of such sets, take the
union of the witnessing subfamilies, since every finite subset of
the lower limit lies in some term. The $\delta$ property puts $X$
in this class.

By the [criterion using separable metrizable images](gamma-separable-metrizable-images.md)
and the [diagonal selection theorem](gamma-cover-diagonal-selection.md),
it suffices that every open $\omega$-cover of each such image contain
a $\gamma$-cover. Each image is [countable](borel-conjecture-delta-images.md).
Exhaust it by increasing finite sets and choose a cover member
containing each in turn. Every point lies in all sufficiently late
choices. Each member is proper and hence occurs only finitely often,
so these choices give a $\gamma$-cover. $\blacksquare$
