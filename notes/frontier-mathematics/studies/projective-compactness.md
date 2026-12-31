# Projective σ-compactness and zero sets

[Longer arguments](README.md) · [Earlier notes on F045](../arguments/dimension.md#f045)

**Partial results.** Two reductions using finite compacta and the map onto the interval forced by two zero sets.

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Projectively σ-compact](../../../content/properties/projectively-sigma-compact.md) · [Shrinking](../../../content/properties/shrinking.md)

**Excluded**  [Strongly zero-dimensional](../../../content/properties/strongly-zero-dimensional.md)

## Review of the argument

Necessary conditions and restrictions on possible examples. No general resolution claimed.

## Working argument

#### Partial result

I have not established existence or impossibility. Every candidate admits a continuous map onto the unit interval, and for **every** such map the fibers are uncountable throughout a dense open subset of the interval. This obstruction persists after adjoining any countable family of continuous real functions to the map, in the precise sense below.

The countable-set condition implies that the space is T₁ and that every countable subspace is closed and discrete. Shrinking implies normality. Indeed, for disjoint nonempty closed sets A and B shrink the cover by the complements of A and B. The open set assigned to the complement of B contains A and its closure misses B.

Let f be a continuous map to a separable metric space and Y its image. Take any nonempty countable set D of values with countable fibers. Its full preimage E is countable, closed and discrete. Choose an injection of E into the positive integers and extend it to a real-valued continuous function g on the space by the unbounded Tietze extension theorem. By the projective hypothesis the image of (f,g) is a countable union of compact sets. Projecting these sets onto Y gives a compact cover K₁, K₂, … of Y. Each Kₙ meets D in only finitely many points, since the second coordinates on the corresponding compact set are bounded and all lifts of D have distinct positive integer second coordinates.

**In every nonempty compact perfect subset P of Y the countable-fiber values are nowhere dense relative to P.** Indeed, if they are dense in a nonempty relatively open subset V of P, choose D from those values in V countable and dense in V. Then every Kₙ meets V in a relatively closed set with empty interior, because every nonempty relatively open subset of V meets D infinitely often. This contradicts the Baire theorem for the locally compact Hausdorff space V. In particular a countable-to-one map to a separable metric space can have only countable image, since Y is σ-compact and every uncountable compact metric space contains a nonempty perfect compactum.

For disjoint zero sets without a clopen separator, choose continuous real functions u and v defining them. Then f = |u|/(|u|+|v|) maps onto the whole unit interval, since any omitted intermediate value would give a clopen cut. Consequently every candidate has a map onto the interval with uncountable fibers throughout a dense open subset.

For every countable refinement (f,g₁,g₂,…) there is a compact perfect set in the refined image projecting onto a nondegenerate interval. To see this, cover the refined image by compact sets. Some compact set projects onto a set containing an interval by Baire. Restrict to the preimage of a closed nondegenerate subinterval and take a minimal closed subset still mapping onto it, using compactness and Zorn's lemma. An isolated point could be removed, since the image of its compact complement would contain all but at most one point of the interval and hence the whole interval. The perfect-set conclusion therefore applies to this minimal subset. Indeed the countable-fiber values there project to a nowhere dense subset of the interval. Their relative closure is a closed nowhere dense subset, and under a minimal compact surjection any such closed subset has nowhere dense image. Otherwise its union with the preimage of the complement of a nonempty open set inside that image would be a proper closed subset still mapping onto the interval. Hence on a dense open part of this subinterval each original fiber contains an uncountable subset on which every gᵢ is constant.

#### A second obstruction

A Lindelöf candidate cannot embed into the product of a Hausdorff P-space Y and a separable metric space M. Here a P-space is a space where countable intersections of open sets are open. To prove this, suppose X is such a subspace. The fiber over y is discrete, since it is metrizable and any nonisolated point in it would be the limit of a sequence of distinct other points. Fix (y,t) in X and a basic neighborhood. Choose a positive radius about t small enough that the open ball lies inside the specified metric neighborhood and its boundary misses the fiber over y, using discreteness. The portion of X on that boundary is closed and Lindelöf. Its projection onto Y is Lindelöf, hence closed, since a point outside any Lindelöf subspace of a Hausdorff P-space can be separated from it by intersecting countably many open neighborhoods. Thus some neighborhood of y avoids the projected boundary.

Here one may take Y to be the projection of X onto Y, a Lindelöf Hausdorff P-space. It has a clopen base. Indeed for any point and any closed set missing it, the same countable separation argument gives an open neighborhood whose closure misses the closed set. Iterating this construction with nested closures and intersecting gives a clopen neighborhood. Choose a clopen neighborhood of y avoiding the projected boundary and inside the specified first-coordinate neighborhood. Its product with the open ball, intersected with X, is clopen in X. This gives a clopen base. A Lindelöf space with a clopen base separates disjoint closed sets by clopens, by taking a countable clopen refinement of the cover by their complements, subtracting all preceding members from each member, and grouping the resulting disjoint clopen partition according to the complement refined.

The unresolved difficulty is that the first argument leaves uncountable fibers on which the countable-set hypothesis gives no extension control, and the second argument needs additional structural hypotheses that do not follow from the stated assumptions by any argument I have found.

## A second approach via compact subspaces

Both approaches force compact subspaces to be finite and use two zero sets to obtain a surjection onto the interval. The first gives more information on the size of fibres. A compact subset of a continuous image need not lift to a compact subset of the domain. Deleting countable sets from opens raises a separate difficulty with shrinking.

I did not resolve existence. The following restrictions on an example follow from the hypotheses.

Shrinking implies normality here. For disjoint closed sets (A,B), shrink the cover by their complements. The member assigned to the complement of (B) contains (A), and its closure misses (B), which gives disjoint open neighbourhoods. Singletons are closed by the countable-set hypothesis, so the space is Hausdorff.

Every compact subspace is finite. Otherwise a countably infinite subset would be closed in it and hence compact, yet discrete because every subset of that countable set is closed. In particular a σ-compact candidate would be countable and discrete and could not work. The same obstruction applies if the space admits a topological embedding into a separable metrizable space, by projective σ-compactness.

In fact a witness to the failure of strong zero-dimensionality gives a continuous surjection onto the unit interval. For inseparable zero sets (A,B), choose continuous nonnegative defining functions (a,b), respectively, and put (f=a/(a+b)). The denominator is everywhere positive, and both endpoint fibres are nonempty since an empty set is trivially separable. Any missing intermediate value would give a clopen separator by cutting there. Thus no compact subspace of the domain can map onto even a nondegenerate subinterval, though the full image is compact.

One tempting construction refines the usual interval topology by allowing the deletion of countably many points from each basic neighbourhood. This does make countable sets closed, but it fails shrinking. For an interior irrational point, every neighbourhood contains a usual open interval about it minus a countable set. Its closure in the refined topology contains that entire interval, since any two countable deletions still leave points in each nonempty open subinterval. Hence the point cannot be separated from the closed set of rationals by open neighbourhoods.

The gap is that projective σ-compactness supplies compact pieces only in the image. The argument gives no way to lift them or otherwise force a clopen cut in the domain.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
