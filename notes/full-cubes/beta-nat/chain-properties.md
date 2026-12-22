# A simultaneous diagonal for the chain space

[Lean proof of the combined properties](../../../lean/TopologyByExample/OpenProblems/Resolved/BetaNatChainProperties.lean).

David R. MacIver's [space of chains of ultrafilters](../../../lean/TopologyByExample/OpenProblems/Resolved/BetaNatPseudoradial.lean) for TBE-OP-11337 also satisfies [α₁](../../../content/properties/alpha-1.md). It is [pseudocompact](../../../content/properties/pseudocompact.md) and a [Baire space](../../../content/properties/baire.md) of [countable π-weight](../../../content/properties/countable-pi-weight.md), hence separable with countable π-character. These properties hold together in ZFC.

Here is the useful test. Fix a point x and countably infinite sets Sₙ converging to x. Suppose we can find sets Gₙ such that Sₙ ∖ Gₙ is finite and every neighbourhood U of x contains Gₙ for all sufficiently large n. Then

    A = ⋃ₙ (Sₙ ∩ Gₙ)

contains all but finitely many points of each Sₙ. Only finitely many rows can contribute to A ∖ U, and each contributes finitely many points. Thus A converges to x.

At an old point no countably infinite set converges. At the end of a long chain take every Gₙ to be the old ultrafilters containing the trace filter of the point. The convergence estimates for the construction show that each Sₙ is almost contained in this set, and every neighbourhood contains it.

At the end of an ordinary sequence take Gₙ to be the union of the tail from index n and the old ultrafilters containing every set common to the trace filters of that tail. Again the convergence estimates give finiteness of Sₙ ∖ Gₙ. A basic neighbourhood requires membership of a single set in the trace filter and excludes a thin set of new points. Eventually the entire tail passes both tests. The old ultrafilters just chosen then pass the trace test and automatically avoid the excluded points. This gives the desired eventual containment of Gₙ.

For the π-base use the principal ultrafilters on ℕ. Every basic neighbourhood contains one, since the required set belongs to a proper filter and the excluded thin set contains only new points. Each principal ultrafilter is isolated. Indeed, if a singleton {n} belonged to the trace filter at a new point, then eventually the filters along its defining chain would all contain {n}. The distinct labels of those terms would then all equal the image of n under the labelling map, a contradiction. Every dense open set contains all isolated points, so the space is Baire.

The embedded copy of βℕ contains the principal ultrafilters, so it is dense. Every continuous real function has compact image on that copy, and its full image must lie in this closed set. This proves pseudocompactness.

## Why these chains alone do not fill the cube

Take the two chains of principal ultrafilters n and n+1. Each gives a distinct root, with the cofinite filter as its trace. A singleton consisting of a new point is thin, so either root can be deleted by an open set containing the other. But an open set containing either root already contains all but finitely many principal ultrafilters. Its closure contains a neighbourhood of the other root. Indeed, take the points whose trace contains this cofinite set. Every neighbourhood of such a point meets the given principal ultrafilters, since any two members of its trace intersect. Thus every regular open set containing either root contains both. The space fails [semiregularity](../../../content/properties/semiregular.md).

More generally every permutation of ℕ gives its own root. Every subset of those roots is thin, since an immediate child in the tree is either an old point or has an address of positive length. This gives a [closed discrete set of size continuum](../../../content/properties/closed-discrete-continuum.md). In particular the space fails [countable extent](../../../content/theorems/closed-discrete-continuum-implies-not-countable-extent.md) and limit point compactness. It fails collectionwise Hausdorffness since a disjoint family of nonempty open sets in a separable space is countable. It fails meta-Lindelöfness as well, since [separable meta-Lindelöf spaces are Lindelöf](../../../content/theorems/meta-lindelof-separable-implies-lindelof.md) and [Lindelöf spaces have countable extent](../../../content/theorems/lindelof-implies-countable-extent.md). The [dimension obstruction](../../../content/theorems/separable-closed-discrete-continuum-implies-not-finite-dimensional.md) also gives failure of finite covering dimension.

The original copy of βℕ consists of precisely the maximal points of the specialization order.
Every point has an old ultrafilter above it, obtained by extending its trace.
At an old point no distinct old point can lie above it because the old subspace
is Hausdorff. A new point can be excluded by deleting its thin singleton.
Thus every homeomorphism preserves the copy of βℕ, which already has
[infinitely many orbits](../../../content/spaces/stone-cech-naturals/finitely-many-orbits.md).

These conclusions concern this particular space. They leave open whether another construction can give (b).

This argument is an extension by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov of the chain construction by Claude (Anthropic) under the direction of David R. MacIver.
