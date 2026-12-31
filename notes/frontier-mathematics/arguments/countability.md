# Small local bases and countable subspaces

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

Small local pieces need not have a countable subcover. Some arguments instead construct discrete families to control the number of pieces.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O075

**Example.** [Lean term for this direction](../terms/o068.md#o075).

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Locally countable](../../../content/properties/locally-countable.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Second category](../../../content/properties/second-category.md) · [Weakly locally compact](../../../content/properties/weakly-locally-compact.md)

Use the topological sum of the ordinary rationals and ω₁×ℚ ordered lexicographically, the latter with all initial segments open (the down-set topology). Principal initial segments are countable neighbourhoods. In the second summand any two nonempty opens meet, and in every subspace the opens remain nested.

Thus in a subspace a discrete family of nonempty closed sets has at most one member, since two nonempty closed sets intersect. This gives hereditary collectionwise normality, also true of the metric first summand, and the sum has ccc. The space is uncountable. Countably many final segments starting at (0,−n) cover the ordered summand and are closed nowhere dense since none contains a nonempty initial segment.

The rational summand is meagre as a countable union of singletons and has no compact neighbourhoods, for a rational interval contains sequences converging to an irrational. This gives both negative signs.

**Informal check**

This is a direct sum of the rationals and a down-set chain, with elementary checks. The chain is uncountable, its principal down-sets are countable and all nonempty opens intersect. In every subspace closed sets remain nested, so any discrete family has at most one nonempty member. The metric summand is countable and collectionwise normal hereditarily. Both summands are meagre by the stated countable covers, and compact neighbourhoods fail in the rational summand. No separation axiom is needed in the chain.

### O112

**Example.** [Lean term for this direction](../terms/o110.md#o112).

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md)

**Excluded**  [Cardinality at most $\mathfrak{c}$](../../../content/properties/cardinality-at-most-c.md) · [Open path components](../../../content/properties/open-path-components.md) · [Para-Lindelöf](../../../content/properties/para-lindelof.md)

Take the disjoint sum of the usual rationals and an ordinal of cardinality greater than the continuum and uncountable cofinality, say the successor cardinal of the continuum, with all initial segments open and no other opens. The minimum refines every nonempty ordinal open by its singleton, and the rationals have a countable base.

In every ordinal subspace any two nonempty closed sets intersect (both are final segments), so a discrete family of closed sets has at most one nonempty member and collectionwise normality is automatic. Hereditary collectionwise normality holds on the metric summand too and passes to sums. Rational singleton path components are not open. The bounded initial segments together with the rational summand cover, and a locally countable open refinement could use only countably many nonempty ordinal pieces, since all contain the minimum, contradicting uncountable cofinality.

**Informal check**

The ordinal summand has the required size and its least singleton refines every nonempty open there, supplementing the rational countable base. Subspace final segments cannot be two disjoint nonempty closed sets, so discrete families there are trivial and the hereditary collectionwise normal property follows summand by summand. Rational singleton components fail openness. Local countability at the minimum would bound the ordinal part of the refinement by countably many bounded sets, impossible at this cofinality. This is a direct sum example with elementary checks.

## Proposed constructions

### A028

**Proposed construction.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Scattered](../../../content/properties/scattered.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [k-Menger](../../../content/properties/k-menger.md)

Take the sum of K=ω₁+1 with all initial segments open, and a fan Y consisting of isolated (n,j)∈N² and a point p with neighborhoods containing all rows n≥m for some m. K is uncountable, compact by its greatest element, scattered by least elements, and has nested opens even in subspaces, giving ccc and hereditary collectionwise normality (at most one nonempty member of a discrete family).

Y is countable, scattered and metrizable, for example by a tree metric with distance 1/(n+1) from p. The sum retains those required separation, chain and scatteredness properties componentwise. For any k-cover and each basic finite union W from a countable base of Y, choose a cover member containing K∪W when possible.

These countably many suffice, since for compact C a member containing K∪C admits such a W covering C∩Y by compactness. At inning n use the k-cover by complements of {(n,j):j≥m} as m varies. A compact subset meets the closed discrete row only finitely. Against finite choices take one omitted point in each row. Together with p these points are compact and no chosen member contains them all.

### B019

**Proposed construction.**

**Required**  [Groupable ω-subcover property](../../../content/properties/omega-choose-groupable.md) · [Pseudocompact](../../../content/properties/pseudocompact.md) · [Scattered](../../../content/properties/scattered.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

Let R be the compact remainder βℕ minus ℕ, and write A\* for the clopen of free ultrafilters containing A⊆ℕ. Take isolated ℕ and one point for each nonempty finite subset F of R. A basic neighbourhood of F contains F as a point, the naturals in A where F⊆A\*, and all points G⊆A\* with 0&lt;|G|&lt;|F| except for an arbitrary countable list.

These sets are a base by intersection and by using the same A and exception list at a retained lower point. The space is T₁ and scattered by choosing a natural if present or else a point of minimum size. Points of size two have no countable neighbourhood since nonempty A\* is uncountable (use continuum many almost disjoint infinite subsets of A).

The naturals are dense, and any sequence of distinct naturals clusters at the point corresponding to a singleton free ultrafilter containing its range. Hence continuous real functions are bounded on ℕ, so everywhere. Countable lists of other finite-set points can be avoided at will. No injective sequence of naturals of range B converges to F either, since B\* contains a free ultrafilter outside F and a clopen A\* containing F can omit that ultrafilter, leaving infinitely many terms outside A.

This proves sequential discreteness. Given an ω-cover, at stage n≥1 keep a finite list E of points to cover and use only previously unused members. Removing finitely many preserves an ω-cover by adjoining a missed point for each removed member to any finite target. For each tuple in R^n pad its entries to an (n+1)-element F.

Take a member containing E and the point F, and choose a basic neighbourhood at F in that member. The boxes (A\*)^n cover compact R^n, so finitely many chosen members suffice for these boxes. This nonempty finite block covers E in each member. Record the union of the countable exception lists for that block.

In subsequent stages take E to include the first n naturals and the first n entries of each earlier list (or all if shorter). Given any finite target, its natural points and any points ever recorded are eventually in E. The union of all remaining finite supports fits into an n-tuple for every sufficiently large n. Some box contains that tuple, so its member covers the whole target since none of the remaining points are exceptions. These disjoint blocks give the required groupable subcover.

### B087

**Proposed construction.**

**Required**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Locally arc connected](../../../content/properties/locally-arc-connected.md) · [Locally compact](../../../content/properties/locally-compact.md) · [Strongly 2-homogeneous](../../../content/properties/strongly-2-homogeneous.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

Let L be a complex vector space of countably infinite algebraic dimension, and X its full algebraic dual. Use the topology generated by complements of affine hyperplanes x(v)=a for nonzero v in L. Translations and the dual action of GL(L) are homeomorphisms. All nonzero functionals are conjugate by choosing bases of their kernels and one vector of value one, so the action is doubly transitive.

Each finite-dimensional coordinate projection has the topology generated by complements of affine hyperplanes. Every subspace of this projection is separable by induction on dimension, since a subset whose affine hull is the whole space and which lies in no finite union of proper affine subspaces contains a sequence in affine general position (avoid all affine spans of at most d previous points in dimension d).

Such a sequence meets each hyperplane only finitely, and in the finite-union case apply induction to the pieces. Dimension zero is trivial. Taking countably many lifts for each finite initial projection in a fixed basis gives a countable dense set in every subspace of X. No countable family of basic nonempty opens is a π-base. A hyperplane distinct from all those excluded still meets every such open, since an affine space over an infinite field is not a finite union of proper affine subspaces.

Each basic open B is compact. By the closed subbase theorem it suffices to solve any system of linear value equations finitely solvable in B. Finite consistency defines a linear functional on the span of the vectors in the equations, extendible to L. Its full affine space of extensions is not contained in any single hyperplane excluded by B, as such containment would already follow from finitely many of the equations by linear dependence.

It therefore avoids their finite union at some point. Lastly let x≠y in B. Enclose the finitely many constraint vectors and a vector separating x,y in a finite-dimensional initial block of a basis. In the remaining countably many basis positions arrange that x,y differ at each by adding multiples of the separating vector.

In the initial dual block connect the restrictions by an ordinary continuous path in their complex affine line avoiding the finitely many excluded points. In the other coordinates use ordinary continuous paths between the prescribed values, one for every rational cut r in (0,1) in each direction. In one direction keep the initial value precisely on [0,r] then interpolate linearly, and in the other keep the final value precisely on [r,1] with linear interpolation before r.

The resulting map stays in B and is continuous since each vector uses finitely many coordinates with ordinary continuous values. The complements of the plateau fibres give all rational open rays in the parameter interval, making the map an embedding. Thus basic opens are arc connected.

### F096

**Proposed construction.**

**Required**  [Hereditarily Lindelöf](../../../content/properties/hereditarily-lindelof.md) · [Reznichenko property](../../../content/properties/reznichenko.md) · [Toronto](../../../content/properties/toronto.md) · [Well-filtered](../../../content/properties/well-filtered.md)

**Excluded**  [Countable](../../../content/properties/countable.md)

On ω₁ declare the proper closed sets to be exactly the subsets of order type less than ω². This is an ideal, since a union of two such sets cannot include ω successive infinite blocks. Otherwise one of the two sets meets infinitely many blocks in infinitely many points each and has order type at least ω².

Every uncountable subset has order type ω₁ and its increasing enumeration is a homeomorphism by the ideal description. Each nonempty open set omits only countably many points, giving hereditary Lindelöfness. Every infinite set contains a subset of type ω, closed and discrete even in the whole space, so compact sets are finite.

For a filtered family of finite compact sets whose intersection lies in an open U, start with one member and exclude each of its finitely many points outside U by another member. A common filtered refinement is contained in U. This proves well-filteredness. If x∈cl(A) outside A, then A has type at least ω².

Take ω successive blocks of type ω inside A and form F_n from the nth element of each of the first n+1 blocks. The F_n are finite and disjoint. The union of any infinite subfamily has type at least ω², since it meets every block infinitely. A neighbourhood of x can therefore miss only finitely many of them.

## Partial results and failed approaches

### C053

**Partial result or failed approach.**

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Finitely many homeomorphism orbits](../../../content/properties/finitely-many-orbits.md) · [Normal Hausdorff](../../../content/properties/normal-hausdorff.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Gerlits–Nagy δ property](../../../content/properties/delta-space.md)

I can build an example assuming CH, with no argument yet for ZFC or consistency of nonexistence. Work in C = 2^N as a Boolean group and take its absolute K, the Stone space of the complete regular-open algebra. This is extremally disconnected by the join formula for clopen closures. The map π onto C is restriction to the ordinary clopens.

Every regular-open basic clopen [U] contains π⁻¹(U) and is contained in π⁻¹(cl U). Translations lift to K. Pick an ultrafilter u over zero. For a dense subgroup G of C take S = {x+u : x in G}. It is homogeneous by translations, indeed bihomogeneous since these have order two. S is dense in K, hence extremally disconnected and has disjoint clopen closures for disjoint cozeros.

The projection is a continuous injection and preimages of ordinary basic opens form a countable π-base. Under CH build G as an uncountable Luzin subgroup (countable intersection with each meagre set), starting with the finite-support group. At each countable stage adjoin generators avoiding the first countably many meagre requirements under all nonzero finite linear combinations and all translations by the old group.

These are countably many dense Gδ requirements after enlarging the meagre sets to meagre Fσ sets. For S, every open subspace is Lindelöf. Refine an open cover there to traces of [U]. Countably many ordinary U have the same union as all of them. Points missed project into the nowhere dense boundary of that union, leaving countably many by the Luzin property.

Thus S is perfectly normal and paracompact Hausdorff, with no isolated points and Gδ points. Additionally maintain that every finite subset of G has infinitely many common zero coordinates. For a new generator this is a countable list of dense Gδ conditions asking for infinitely many zeros among the common zeros of each old finite subset.

Then the clopens of points having zero at coordinate n form an ω-cover. The family of all subsets either meagre in the ambient Cantor space after projection or contained modulo such a meagre set in one of those clopens is closed under liminf. Indeed a meagre bound recurring infinitely often or a single coordinate bound recurring infinitely often suffices, and infinitely many distinct coordinate bounds give a meagre liminf by independence of the bits in the category sense.

The family omits S since the Luzin group is nonmeagre in each ordinary open it meets (each such trace is uncountable by density and group translations). This refutes δ.

Related arguments include [C031](compact-covers.md#c031), [C052](dense.md#c052).

### C110

**Partial result or failed approach.**

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Submaximal](../../../content/properties/submaximal.md)

Under CH I get the following conditional construction. In Cantor space let I be the ideal of subsets S of N with finite sum of 1/(n+1) over S. Refine the topology at each x by allowing all first-difference levels in N∖S together with x itself, for arbitrary S∈I. These are clopen basic sets since membership off x is ordinary locally constant.

Every nonempty open contains an ordinary cylinder, translations by binary addition act as homeomorphisms, and no injective sequence converges: along a converging sequence first-difference levels tend to infinity and an infinite sparse subsequence has summable levels. Enumerate the ordinary closed sets and the even-coordinate strings separately in type ω1.

Starting with the countable finite-support subgroup, at stage α adjoin a generator with the α-th even string, ensuring its translates by the current countable subgroup avoid all earlier closed sets' relative boundaries in the respective fixed-even-string fibres. This is possible by Baire in the free odd coordinates and CH.

In the resulting dense subgroup H every point of any ordinary closed F isolated in the refined topology relative to F must be in the boundary of F in its even-string fibre, since the odd levels have divergent harmonic sum. Thus only countably many points of H are so isolated in F. Every relatively open U of H is a countable union of clopens: remove the ordinary relative interior, and for remaining points take F the ordinary closure of H∖U.

Each such point lies in F but has a basic neighbourhood avoiding H∖U, so is isolated in F since away from its centre that neighbourhood is ordinarily open. Cover the countable remainder individually by basic sets inside U. Hence H is hereditarily Lindelöf, with a clopen base, and perfectly normal (disjoint clopen refinement by subtracting predecessors in a countable clopen refining cover).

The even projection maps continuously onto Cantor space, preventing Rothberger and even omega-Rothberger by using covers by opens of measure less than 2^(-n-2) at inning n, which include neighbourhoods of every finite set. Ordinary cylinders give countable π-weight and the finite-support subgroup is dense but not open, because any ordinary cylinder in H has finitely many translates covering H. This is uncountable. I cannot eliminate the CH assumption or settle the opposite consistency direction.

Related arguments include [C020](selection.md#c020), [C023](selection.md#c023), [C056](dense.md#c056).

### E085

**Partial result or failed approach.**

**Required**  [F-space](../../../content/properties/f-space.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md) · [Regular $G_\delta$-diagonal](../../../content/properties/regular-gdelta-diagonal.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md)

**Excluded**  [Countably infinite](../../../content/properties/countably-infinite.md) · [Stonean](../../../content/properties/stonean.md)

The diagonal property implies countable closed pseudocharacter, and the F-property forbids nontrivial convergent sequences by splitting a subsequence into disjoint alternating cozero unions. Thus compact subsets are finite by first countability in compact Hausdorff subspaces. An ultrafilter point added to a countable discrete space gives a natural nondiscrete monotonically normal F-space, but the size restriction rules it out, and uncountably many disjoint copies lose weak Lindelöfness. I cannot show that monotone normality and this diagonal make the whole weakly Lindelöf space countable.

### F030

**Partial result or failed approach.**

**Required**  [Monotonically normal](../../../content/properties/monotonically-normal.md) · [Open homeomorphism orbits](../../../content/properties/open-orbits.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Weakly Lindelöf](../../../content/properties/weakly-lindelof.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Countable](../../../content/properties/countable.md)

Monotone normality gives normal Hausdorffness, and the zero-set separation condition rules out a nontrivial convergent sequence. Indeed one can thin such a sequence to points with disjoint cozero neighbourhoods and take the two countable unions at alternating indices, whose closures both contain the limit.

The isolated orbit, being clopen discrete, is countable by weak Lindelöfness. The remaining problem is a crowded strongly Choquet orbit. If it were a P-space, the strong strategy would support a binary tree of disjoint clopen children and nonempty intersections on every branch. The branch intersections would be open, with closed total union by the finite levels, contradicting weak Lindelöfness. I cannot deduce this openness from the F-space and monotone normality hypotheses.

### O044

**Partial result or failed approach.**

**Required**  [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [k-Rothberger](../../../content/properties/k-rothberger.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

The usual line with countable deletions has no nontrivial convergences, has G-delta points and uncountable pi-weight, and permits a nested-interval strong Choquet strategy by gradually avoiding the deleted points. But its compact sets are finite, so the k-Rothberger condition would force ordinary Rothberger and fail by projection to the line. A cocountable topology instead fails G-delta points. I cannot make the selection and completeness conditions coexist at the required size.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
