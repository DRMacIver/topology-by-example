# Lindelöf subspaces and products

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

A reduction to the square may preserve a cover on each vertical line without producing a countable subcover of the square. Look for the extra uniformisation step.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Proposed constructions

### B005

**Proposed construction.**

**Required**  [Countable extent](../../../content/properties/countable-extent.md) · [Open components](../../../content/properties/open-components.md) · [P-space](../../../content/properties/p-space.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

Let κ=c⁺ and start with the ordinals below κ. Give each unordered pair of ordinals a distinct coordinate, and also give each ordinal a private coordinate. In a pair coordinate initially assign opposite bits to disjoint bounded ordinal-open neighbourhoods of the two points. In a private coordinate assign bit 1 on a bounded open neighbourhood of its owner.

Extend these partial assignments so every countable prescription of bits on coordinates is realized somewhere. There are κ such prescriptions, since countable subsets of κ are bounded and every proper initial segment has size at most c. Recursively use a fresh successor ordinal above all initial bounds of the coordinates involved, putting only the prescribed bits there in those coordinates.

Leave everything else undefined. Use the topology with basic sets requiring countably many specified bits. It is Hausdorff by the pair coordinates and is a P-space by combining consistent prescriptions. Each single-bit set is open in the original ordinal topology, since the added values were on successors.

Thus any uncountable set has an accumulation point. The supremum of its first ω₁ elements has cofinality ω₁ and is below κ, so even a countable intersection of ordinal neighbourhoods there contains a final segment below it. For any two basic opens take a limit ordinal beyond all initial bounds of both prescriptions.

It is undefined on those coordinates, so every basic neighbourhood of it is compatible separately with both and meets both by realization. Thus any two nonempty opens have intersecting closures, implying connectedness and hence open components. Finally the private bit-1 sets cover the space, and for any countably many of them the opposite simultaneous zeros give a nonempty open disjoint from their union.

## Proposed obstructions

### D026

**Proposed obstruction.**

**Required**  [Almost hereditarily Lindelöf](../../../content/properties/almost-hereditarily-lindelof.md) · [K-analytic](../../../content/properties/k-analytic.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Weakly σ-discrete](../../../content/properties/weakly-sigma-discrete.md)

Fix p. For each other point choose a neighborhood whose closure avoids p by Hausdorffness. Almost hereditary Lindelöfness gives countably many such closures covering X minus p, so p is Gδ. Every compact subspace is compact Hausdorff with Gδ points, hence first countable by shrinking neighborhoods and compactness.

Sequential discreteness forces every such compact subspace to be finite. For the upper semicontinuous family K_f, each f has a neighborhood on which all K_g are subsets of K_f. Otherwise choose g_n tending to f and x_n in K_{g_n} outside K_f. They are eventually in every open superset of K_f, which rules out K_f empty and excludes each outside point eventually.

Choose distinct terms, then infinitely many in one of pairwise disjoint neighborhoods of the finitely many points of K_f. Shrinking that neighborhood and keeping the others fixed proves that this subsequence converges, a contradiction. Baire space is Lindelöf, so countably many of the parameter neighborhoods suffice. X is countable and T₁, hence weakly σ-discrete by enumerating singletons.

## Partial results and failed approaches

### A091

**Partial result or failed approach.**

**Required**  [Lindelöf](../../../content/properties/lindelof.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [ω-Lindelöf](../../../content/properties/omega-lindelof.md)

For a Lindelöf P-space, products with any Lindelöf space are Lindelöf by covering each vertical fibre countably by boxes and intersecting the corresponding horizontal neighborhoods. This yields Lindelöf finite powers and hence ω-Lindelöfness by covering each power with powers of cover members. A monotonically normal F-space need not be a P-space: one free ultrafilter point added to discrete N is Lindelöf, has disjoint clopen closures of disjoint opens, and the operator can take singletons at isolated points and the given neighborhood at the added point.

That space is countable so still ω-Lindelöf. I cannot prove finite-power Lindelöfness for the general non-P case or adapt a failing example such as the Sorgenfrey line while excluding its convergent sequences as required by the F condition.

### C117

**Partial result or failed approach.**

**Required**  [Almost hereditarily Lindelöf](../../../content/properties/almost-hereditarily-lindelof.md) · [Completely normal](../../../content/properties/completely-normal.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [ω-Lindelöf](../../../content/properties/omega-lindelof.md)

The Sorgenfrey line is hereditarily Lindelöf and completely normal with non-Lindelöf square but admits injective convergent sequences. Refining the one-sided neighbourhoods by selecting annuli from free ultrafilters prevents such sequences and preserves a clopen base. The obstruction is that a nowhere dense perfect set may become uncountable discrete. Choosing one accumulation witness for each perfect set can secure Lindelöfness of the whole space, but does not secure it for arbitrary open subspaces as required in the regular case.

### E012

**Partial result or failed approach.**

**Required**  [Almost Lindelöf](../../../content/properties/almost-lindelof.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md) · [Scattered](../../../content/properties/scattered.md)

There is an example assuming CH. Enumerate the nonempty perfect subsets of ordinary Cantor space and the points in length omega-one. At x indexed by alpha assign rational labels bijectively to the shells of first difference from x so that for every perfect set indexed at most alpha containing x, the labels of shells meeting it are dense in the rationals.

These are countably many infinite index sets, so a back-and-forth assignment meeting every rational interval for each and exhausting both sides works. Take basic neighbourhoods of x to be x and its shells except those labelled in a nowhere dense rational set. These are ordinary closed and clopen in the new topology.

It refines Cantor space and has no isolated points. An injective convergent sequence would visit infinitely many shells at the limit, with labels having an infinite nowhere dense subset by monotone subselection. This contradicts convergence. In the strong Choquet game reply by a basic set at the mark.

The ordinary compact nested closed sets ensure a win. For any union of basic sets take the ordinary open union of their full included shells. Its closed complement is the union of a perfect kernel and countably many points. A centre in the kernel can be missed by that ordinary union only if it preceded that perfect set in the enumeration, leaving just countably many. Hence ordinary second countability and covering the exceptions give hereditary Lindelöfness, thus hereditary paracompactness and almost Lindelöfness. I cannot handle the enumeration obstruction without CH or prove consistent failure.

### E034

**Partial result or failed approach.**

**Required**  [Almost Lindelöf](../../../content/properties/almost-lindelof.md) · [Completely normal](../../../content/properties/completely-normal.md) · [F-space](../../../content/properties/f-space.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md)

I have a conditional construction under CH. Choose a dense subgroup H of the Cantor Boolean group of size c meeting each Haar-null Borel set in at most countably many points. Enumerate null Borel sets in ω₁ steps and starting with a countable dense subgroup adjoin at each step a point outside the old group and the translates by old elements of all null sets listed so far.

Lift each h to an ultrafilter on the Haar measure algebra extending its filter of sets of density one at h, taking translates of a fixed such ultrafilter at zero. In the Stone space these lifts are dense since every positive measurable set has density-one points of positive measure and H meets every positive measurable set: its outer measure is positive and a measurable hull is invariant modulo null sets under the dense subgroup, hence conull by ergodicity.

The label map to the Cantor group is continuous and injective on the lifts. The lift space is zero-dimensional Hausdorff and extremally disconnected as a dense subspace of the Stone space of a complete Boolean algebra. Each clopen trace agrees modulo countably many H points with the corresponding measurable set by density differentiation.

In any union of basic clopens, the measure join is already the join of a countable subfamily. The leftover lies in the trace of that join minus the countable union, hence is countable. This proves hereditary Lindelöfness and thus hereditary normality. Countable subsets are closed: at an outside label h surround the other labels by clopen cylinders so small that their union has density zero at h (at distance scale 2^(-n) allocate total mass at most 2^(-2n)).

The complementary element belongs to the ultrafilter at h. Consequently even countably compact subsets are finite. For this case use two copies with different ultrafilter choices at each label. For h split the clopen annuli of first difference from h into even and odd levels. Neither side has density zero at h, so either can be included in a lift extending the density-one filter, and the two choices at h use opposite sides.

All other labels make the same decision in both copies for this cut, since it is locally constant off h. The preceding hereditary Lindelöf, separation and countable-closed arguments are unchanged without translation invariance. Their disjoint sum is Lindelöf, completely normal, an F-space and strongly KC. The cross-product of the copies contains the uncountable closed discrete set of corresponding pairs, closed by equality of labels and discrete by the opposite choices at each label. Thus even the square is not Lindelöf. I cannot make the construction unconditional or show consistency of nonexistence.

Related arguments include [E031](selection.md#e031), [E035](selection.md#e035), [E047](f-spaces.md#e047), [E062](selection.md#e062).

### F002

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Locally has a countable network](../../../content/properties/locally-countable-network.md) · [Projectively σ-compact](../../../content/properties/projectively-sigma-compact.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Almost hereditarily Lindelöf](../../../content/properties/almost-hereditarily-lindelof.md)

The local network hypothesis actually gives local countability. Encode each point of a network neighbourhood by the set of containing network members in Cantor space. A sequence of codes tending to a code forces convergence to the represented point, so in the Hausdorff sequentially discrete case the codes form a discrete countable set.

Also any uncountable closed discrete set would admit a map to a non-σ-compact subset of the interval, but extending via Tietze alone would not control the rest of the image. In a completely normal space one can instead try to force such an image using disjoint clopens. I could not establish the required global covering consequence from local countability and the projection condition. Ordinal spaces avoid large metric images but have converging sequences.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
