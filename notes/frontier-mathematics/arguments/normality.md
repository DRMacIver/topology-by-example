# Normality and covering properties

[Subject guide](README.md) · [Index by property](../properties.md) · [How to read these arguments](../README.md)

Normality is separate from the separation axioms unless they are explicitly included in the property.

Each entry considers all the required properties together and negates every excluded property. These are informal arguments. A linked Lean term checks the stated direction separately.

## Checked directions

### O050

**Example.** [Lean term for this direction](../terms/o034.md#o050).

**Required**  [Cut-point space](../../../content/properties/cut-point-space.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md)

**Excluded**  [$\alpha_{1}$](../../../content/properties/alpha-1.md) · [Meta-Lindelöf](../../../content/properties/meta-lindelof.md)

Take the open two-sided long line with countably many ordinary half-lines wedged by their initial points to its centre. Use the final topology from the branches. It is connected and deleting any point separates the two directions along its branch, or separates the branches at the centre. In every subspace omitting the centre one has a disjoint sum of subspaces of lines, which are monotonically normal and hence collectionwise normal.

In a subspace containing the centre, at most one member of a discrete closed family meets some neighbourhood of the centre. If none contains the centre, add its singleton to the family, which is still discrete after shrinking there. In each branch separate the traces by collectionwise normality, with the centre assigned to the same member in every branch, and take unions branchwise.

They are open by the wedge topology, which restricts to the analogous topology on subspaces containing the centre. The sequences 1/k on the separate rays converge to the centre but choosing one nonzero point from each almost-contained tail gives an infinite set excluded by a single neighbourhood, refuting alpha-1.

The closed copy of omega_1 along the positive long ray (the ordinal vertices including the centre) is not meta-Lindelöf. For its cover by bounded initial intervals, a point-countable refinement would give at every nonzero limit ordinal a member containing a final interval up to that ordinal. Pressing down the lower endpoints gives unboundedly many such intervals containing one fixed point, impossible for countably many bounded members. Meta-Lindelöfness passes to closed subspaces.

**Informal check**

The wedge is connected and each deletion separates branches or the two directions on a branch. Away from the wedge point, subspaces are sums of subspaces of ordered spaces. For subspaces containing the centre the final topology still applies, since any branchwise relative neighbourhood of the centre lifts to open neighbourhoods there on all branches.

The discrete family can be augmented by the singleton centre when needed, since the union of a discrete closed family is closed. Branchwise separations then glue. A diagonal choice from the required tails can be omitted by one wedge neighbourhood, excluding alpha-1. The ordinal vertices are a closed copy of omega_1. Pressing down gives unboundedly many covered limits whose chosen bounded members all contain the same point, contradicting point-countability. This combines a special wedge with ordered-space and stationary-set results.

### O065

**Example.** [Lean term for this direction](../terms/o052.md#o065).

**Required**  [Countable extent](../../../content/properties/countable-extent.md) · [Has a cut point](../../../content/properties/has-cut-point.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md)

**Excluded**  [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

Start with an uncountable set I and binary coordinates indexed by the disjoint union of P(I) and the natural numbers. Represent i in I by its membership vector on P(I) with zero on every numerical coordinate. Take these vectors and all binary vectors D having at least one numerical one. Give the I-points the cylinder neighbourhoods and isolate D.

This space Z is T1. I is closed discrete by singleton coordinates. Any disjoint closed sets A,B can be separated by a clopen: use the coordinate A ∩ I to get the correct traces on I, remove B and add A. At an I-point the modification preserves the required neighbourhood by closedness of the opposite set, and D is isolated.

All opens are Fσ since every subset of I is closed and D is the countable union of clopen discrete sets (the individual numerical one-sets). Thus Z is perfectly normal. It fails the diagonal square property. Take the open relation obtained by deleting all unequal pairs of I-points. The deleted set is closed since I is closed discrete.

A square root would give pairwise disjoint open neighbourhoods of the I-points by choosing one open square per point inside the root. This is impossible since among uncountably many finite cylinder specifications two agree on their overlap by the Δ-system lemma, and their union is realized in D using a fresh numerical one.

Collapse Z × {0} in Z × [0,1] to form a cone C. The product is normal by the normal countably paracompact product theorem (perfect normality implies countable paracompactness), and its opens are Fσ by expressing them as a countable union over an interval base of open horizontal sets times those intervals.

Collapsing the closed bottom preserves normality by saturated separation and preserves closed Gδ sets by using open supersets containing the bottom or deleting the bottom when disjoint. The cone is connected by its rays and disconnected upon removing the apex, since Z has a nontrivial clopen. The closed top copy of Z still witnesses failure of the diagonal square property, which passes to closed subspaces by extending a relative open diagonal neighbourhood by the complement of the subspace square.

Finally double every point of C except the apex, using the topology of inverse images of opens of C. This preserves perfect normality since all opens and closed sets are saturated, and preserves connectedness and the cut at the single apex. A closed discrete set can contain no doubled point, because closed sets contain both indistinguishable copies and these cannot be discrete together.

This gives countable extent. Failure of the diagonal square property persists: for a lifted open diagonal neighbourhood, a square root would contain a union of open neighbourhood squares, which is saturated and projects to a square root downstairs by surjectivity.

**Informal check**

The finite cylinder traces and isolated added vectors give the stated clopen separation and countable closed decompositions. The Δ-system argument forces some two assigned open squares to overlap in their underlying neighbourhoods, contradicting the diagonal root requirement. The normal product theorem applies because perfect normality gives countable paracompactness.

A countable interval base gives the Fσ decomposition, and saturated separation and Gδ representations survive the collapse. Rays connect the cone, with the apex a cut point and the closed top retaining failure of the square property. Doubling away from the apex preserves those saturated properties and forces closed discrete sets to avoid every doubled fibre, as countable extent requires. This uses several nonroutine constructions.

### O067

**Example.** [Lean term for this direction](../terms/o052.md#o067).

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Nowhere locally compact](../../../content/properties/nowhere-locally-compact.md) · [Reznichenko property](../../../content/properties/reznichenko.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Hereditarily separable](../../../content/properties/hereditarily-separable.md)

I use the ZFC remote point theorem of van Douwen for a nonpseudocompact space of countable pi-weight, applied to the countable dense subspace Q of rational points of [0,1]. There is a point in the Stone-Cech remainder avoiding the closure of every nowhere dense subset of Q. Its image under extension of the inclusion to [0,1] is some irrational a, since a point over a rational would be that rational by the ordinary neighbourhood base.

Adjoining a to Q yields a countable crowded metric space homeomorphic to Q by the countable metric space theorem. By homogeneity, for each q in Q we therefore have a remote point p_q of Q minus q projecting to q in [0,1], by transport of the punctured space (convergence to the added point transports to convergence to q).

Let K be the Stone space of the complete regular open algebra of Q, canonically also that of Q minus q by density. Lift p_q to an ultrafilter u_q on this algebra containing the regular open sets whose traces contain a neighbourhood trace of p_q. These form a proper filter and can be extended. In particular u_q contains every regular open neighbourhood of q.

If F is nowhere dense in Q minus q, there is also a member of u_q with closure in the punctured space avoiding F. Indeed shrink a neighbourhood of p_q in the Stone-Cech compactification off the closure of F and regularize its trace. Put D={u_q}. Distinct projections separate points. D is dense in K, with countable pi-base given by traces of a clopen base of Q, and is crowded.

K is extremally disconnected since joins give clopen closures of unions of clopens. D inherits this by density, so disjoint cozero sets have disjoint clopen closures. Every nowhere dense subset A of D has nowhere dense projection in Q. Otherwise it would be dense in the trace of a nonempty basic clopen lying over an open set where its projection is dense, since basic subclopens contain all lifts of points of a nonempty open set.

The avoidance property just proved therefore makes A closed and discrete in D, applying it also to A minus one point. If x lies in cl(B) but not B, it lies in the closure of the interior of cl(B) because the remaining boundary portion of B is nowhere dense and closed. Enumerate a countable pi-base of that interior.

At stage n take a fresh finite subset of B meeting the first n members, possible by density and crowdedness. Every neighbourhood of x contains one of these pi-base members and hence meets all sufficiently late finite sets. This gives Reznichenko. D is countable regular, hence paracompact Hausdorff and collectionwise normal by regular Lindelöfness.

It is nowhere locally compact since infinite compact subspaces would be countable compact Hausdorff with a nontrivial convergent sequence, impossible by alternating disjoint clopen shells around the limit in an extremally disconnected space. Finally take an uncountable topological sum of copies. All stated positive properties persist componentwise, and choosing one point per copy refutes hereditary separability.

**Informal check**

The remote-point theorem applies to the countable nonpseudocompact metric space. A rational fibre of the extended inclusion is a singleton, and transport of the puncture by a homeomorphism preserves remoteness and convergence to the inserted point. The regular-open filter has finite intersections and contains neighbourhoods of that point in the unpunctured sense.

Shrinking off a nowhere dense set before regularizing ensures avoidance of its closure by a filter member. Thus the lifts are separated and dense. A nowhere dense set of lifts must have nowhere dense projection since every basic subclopen over an open set contains all lifts over a smaller open set. Avoidance then gives closed discreteness.

The interior of the closure supplies the pi-base for disjoint finite selections, and crowdedness allows fresh choices. Extremal disconnectedness separates cozero sets by clopen closures and excludes infinite countable compact subspaces by the sequence argument. Countable regularity gives collectionwise normality. The sum preserves these local or branchwise conclusions and contains an uncountable discrete transversal. The proof needs the remote-point theorem and a special lift.

### O072

**Impossibility.** [Lean term for this direction](../terms/o068.md#o072).

**Required**  [Locally metrizable](../../../content/properties/locally-metrizable.md) · [Metacompact](../../../content/properties/metacompact.md) · [Normal](../../../content/properties/normal.md)

**Excluded**  [Embeds in a topological $W$-group](../../../content/properties/embeds-in-w-group.md)

Local metrizability gives T1, so normality gives a Tychonoff space. Take a point-finite open refinement U_i by metrizable charts. It has a closed shrinking F_i still covering. Well-order the indices and successively replace each open by an open containing the closed set missed by the other current members, with closure inside the original.

Coverage persists at limits because membership is point-finite. Use Urysohn functions f_i equal to one on F_i and zero off U_i. Embed each U_i into the unit ball of a normed space by the distance-function embedding for a bounded compatible metric, denoting this map by g_i. The coordinates (f_i,f_i g_i), extended by zero outside U_i, are continuous and together give an embedding since near each point one positive coordinate recovers its chart by division.

They even have finite support. The countable-support subgroup of the product of these normed additive groups is a W-group. At zero enumerate each played support as it appears and in round n constrain the first n coordinates of each of the first n previously enumerated supports to norm less than 1/(n+1). This forces coordinatewise convergence. Translate the strategy to all points. This contradicts the required nonembedding.

**Informal check**

Open metric neighbourhoods imply T1. The point-finite refinement admits the stated shrinking because each point has only finitely many original containing sets, so no point can first be lost at a limit step. Normality supplies the cutoff functions. Boundedness of the chart embeddings ensures continuity at the boundary, while division where the cutoff is positive recovers the local topology and separates points.

Finite support puts the image inside the countable-support group. At zero every coordinate ever used is eventually constrained at every subsequent sufficiently late turn, giving convergence in the product. Translation handles all basepoints. The shrinking, embedding and strategy together constitute a construction beyond a direct implication.

### O085

**Example.** [Lean term for this direction](../terms/o080.md#o085).

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Ultranormal](../../../content/properties/ultranormal.md)

**Excluded**  [Subparacompact](../../../content/properties/subparacompact.md)

Start with Y the stationary set of ordinals below ω₂ of cofinality ω₁, in the ordinal subspace topology. Stationarity follows by taking suprema of strictly increasing ω₁-sequences from any club. Y is a P-space by cofinality, so all countable sets are closed. It is ultranormal since ordered subspaces are normal and zero sets are clopen here.

Its clopen interval base has size at most ω₂. The bounded initial-segment cover defeats subparacompactness. Otherwise at some level of the refining sequence stationarily many α of Y belong to just one member. On those α choose a bound below α above which the interval through α lies in that member. Pressing down gives a stationary subset with a common bound.

Take two of its points, the second beyond the first one's bounded member. The second one's member contains the first point too, a contradiction. This obstruction passes to any space containing Y closed, by extending the cover and adding the open complement. We construct a ccc ultranormal enlargement X = Y ⊔ D preserving Y closed.

Choose κ ≥ ω₂ with κ^ω = κ and |D| = κ. Use κ initial binary coordinates on X, with traces of their 1-sets on Y prescribed as follows. Include each basic clopen of Y and require for each such clopen and each countable C ⊂ D a coordinate with that trace and value zero on C. Also for d in D and countable C ⊂ D minus {d}, include a coordinate with empty trace on Y, one at d and zero on C.

Use separate coordinates throughout. Arrange that every finite binary pattern on these coordinates is realized by κ points of D. Indeed enumerate the patterns with κ repetitions in κ stages. For each choose a fresh row avoiding the countably many prescribed entries in the finitely many columns involved and assign that pattern there.

Fill unspecified entries arbitrarily. In the topology generated by the coordinates, Y is closed with its given topology and countable sets are closed, by the indicated separations. Prepare λ = 2^κ further binary labels on D so that every finite pattern using both kinds of columns occurs. To do this, for each initial finite pattern reserve κ distinct witnessing rows, disjoint between patterns by the preceding fresh-row recursion.

Index the new labels by subsets of κ. On the reserved rows for each pattern run through pairs (s,H) with s finite in κ and H a family of subsets of s. Set the label indexed by A to one iff A ∩ s belongs to H. Distinct finitely many indices can be distinguished on a finite s, giving independence. Run λ stages, scheduling every pair of subsets of X cofinally often, possible by cardinal arithmetic.

Maintain that every nonempty open set contains on D the entire realization of some finite pattern on the initial and already used labels. At a limit take the generated topology, so the assertion persists by finite bases. At a successor if the scheduled pair A,B is disjoint closed, add a clopen separator.

On Y use a clopen separator of the traces. On D prescribe one on A, zero on B, and elsewhere use a fresh independent label. This preserves the assertion. In an old open U, if U meets the open complement of A ∪ B then a whole pattern in that intersection can be further specified by the fresh label to witness either side.

Otherwise any nonempty side of U is already open there by closedness of A and B. The topology on Y is unchanged. At the end every disjoint closed pair was addressed since its two open complements are unions of at most κ basic opens and cf(2^κ) &gt; κ by König's theorem. Thus X is ultranormal. The pattern assertion gives ccc, since among uncountably many finite patterns two are compatible by the Δ-system lemma and their common realization precludes disjointness. Countable sets remain closed and the closed Y gives the required failure.

**Informal check**

In the stationary ordinal subspace countable intersections of neighbourhoods contain a final interval at each point. Normality and clopen zero sets give ultranormality. Pressing down on one stationary uniqueness level defeats the bounded cover, and restricting refinements passes the obstruction from a closed subspace.

The initial coordinates separate points from countable sets and keep that subspace closed. The fresh rows support all finite specifications, and the finite traces of distinct subsets of κ realize all extra binary patterns. The separator recursion preserves a whole pattern on D inside every nonempty open, either off the two closed sets or on an already open side. Cofinality above κ ensures every final closed pair occurs in time. The compatible-pattern argument yields ccc and the initial countable-set separations persist. This is an extensive transfinite construction.

### O110

**Example.** [Lean term for this direction](../terms/o110.md#o110).

**Required**  [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Perfectly normal T₁](../../../content/properties/perfectly-normal-t1.md)

Fix a free ultrafilter on the integers N. Use all finite and infinite words over N, with infinite words isolated. A basic neighbourhood of a finite word t is a subtree rooted at t containing an ultrafilter-large set of immediate successors at each included finite word, together with all infinite paths through this subtree.

Prefix closure is relative to the root. These are a base by finite intersections and restriction below an included vertex. The space is T1 since any prescribed extension can be avoided by deleting its first step. It is monotonically normal: take a basic rooted neighbourhood inside the input open set (a singleton at an infinite word).

When two such sets meet their roots are comparable, and the later root belongs to the earlier set. It has a G-delta diagonal. At stage n cover by one basic subtree at every finite root using only successor labels greater than n throughout, and the infinite singletons. Distinct words have only finitely many common finite prefixes and at each such root at least one further required step, so eventually no cover member contains both.

Take the unions of the squares of cover members. On the finite nodes alone disjoint open sets have disjoint closures. Indeed if t is in the closure of an open U and not in U, ultrafilter-many children must be in the closure, or one can put together neighbourhoods at the other children avoiding U. Thus the argument says that the closure itself is open, since membership requires ultrafilter-many children and this condition defines openness on finite words.

Next any countable union of closed sets E_n consisting entirely of infinite words can be avoided near every finite word. At every finite node s below a chosen root t choose a basic subtree avoiding E_n with n the distance of s below t. Build a subtree in which at each node the children allowed are those allowed by all chosen subtrees along its finite ancestral path starting at t.

This is a finite intersection of ultrafilter sets. Each infinite path avoids every E_n by the requirement introduced at the corresponding depth. This applies also inside any fixed basic subtree by including its restrictions. Consequently a finite node in the closure of a cozero set must be in the closure of its finite trace: otherwise work in a basic subtree missing that trace, where the cozero set is a countable union of relatively closed sets of infinite words by taking positive thresholds of the defining function.

Thus disjoint cozero sets have disjoint closures. Monotone normality gives normality and Urysohn separation of these closures gives the required disjoint zero sets. Finally the open set of all infinite words cannot be F-sigma by the same subtree construction, since every such subtree has an infinite path. Perfect normality fails.

**Informal check**

Finite intersections of successor constraints are large. Comparable roots account for intersecting basic neighbourhoods and give the monotone normal operator. Distinct words eventually share no member of the indicated covers, giving the diagonal. On the finite nodes, a closure point outside the open set must have a large set of children in the closure by assembling avoiding subtrees otherwise.

Iterating this makes the closure open. The subtree built from finitely many ancestral constraints per node avoids all the closed infinite-word sets, as each path meets the constraint for each depth. This applies to positive absolute-value thresholds of a cozero function where its finite trace is absent. Thus disjoint cozero closures cannot meet at finite nodes or isolated infinite ones, and normality supplies separating zero sets. The same subtree always has a path and prevents the infinite-word open set from being F-sigma. This is a special ultrafilter construction.

## Proposed constructions

### B010

**Proposed construction.**

**Required**  [F-space](../../../content/properties/f-space.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Has a cut point](../../../content/properties/has-cut-point.md) · [Pseudonormal](../../../content/properties/pseudonormal.md)

Construct injections e_b from b to the naturals for b below omega_1, with coinfinite range and e_b restricted to a equal modulo finitely many entries to e_a whenever a&lt;b. At successors extend by one value. At a countable limit take increasing cofinal initial segments. Recursively extend the current injection on one segment to the next using the next prescribed injection on the new part.

Only finitely many collisions occur since the current part differs finitely from the prescribed restriction. Also avoid finitely many previously reserved unused values, changing finitely many entries using the infinite spare range. Reserve one additional unused value at every step. The union works.

Use isolated edges (a,b) for a&lt;b below omega_1, row points R_a and column points C_b. Their basic neighbourhoods consist of the point and its incident edges with e_b(a) at least the threshold. This is first countable Hausdorff, since any two stars share at most one edge. Every continuous real function has one common value on all but countably many rows and all but countably many columns.

Indeed any two uncountable sets of rows and columns cannot have disjoint neighbourhoods. Thin to constant thresholds and take a chosen column above infinitely many chosen rows, using injectivity. Two different condensation values of the respective families would contradict this, and by second countability all but countably many values are condensation values (every neighbourhood contains uncountably many indexed values).

Make a chain of copies indexed by the integers. Glue consecutive copies by matching row points at even seams and column points at odd seams, using the quotient topology. Add endpoints p and q with bases the negative and positive tails, including their endpoint and all points represented only in the indicated tail of copies.

These tails are open by deleting the boundary seam in the outermost copy, and their closures lie within tails extended one step. This gadget is Hausdorff and first countable, with stars at a seam using the same threshold on both sides. Identifications and limits force equal function values at p and q.

It is pseudonormal. To separate a countable closed H from a closed F, first cover any endpoints in H by tails whose closures miss F. Only a bounded range towards either endpoint of H remains, and H is also bounded away from endpoints outside H by closedness. Use the remaining countably many isolated singletons and stars about points of H, avoiding F and confined to finitely many copies.

In each copy tighten the selected row thresholds so their union does not accumulate at any column point outside H. Choose g above the countably many selected row indices. The functions e_b on those rows for b at least g agree modulo finite errors with e_g. Use thresholds strictly above e_g and eventually above each of the countably many partial e_b for b&lt;g by diagonalization along the selected rows.

Thus each column sees finitely many chosen row edges. For selected columns choose a bound g above them. Only countably many rows are incident, so choose column thresholds eventually exceeding each such row's edge labels by diagonalization along the selected columns. Each row then sees only finitely many chosen column edges. Take maxima of thresholds at seams. The chosen singletons have closure in H, and the star union has no new limit points in F by these finite incidences. Its union with the tails therefore has closure missing F, which suffices.

Start with two discrete points and at every natural stage attach a fresh copy of the gadget between every pair of distinct old points by its endpoints. Give the union the final topology of the discrete start and the individual gadgets. The space is T1. It is pseudonormal by extending disjoint open neighbourhoods inductively.

In each new gadget add to the two closed traces the endpoints already assigned to the respective opens, separate the resulting closed sets (the first stays countable), then remove unassigned endpoints to match the old traces exactly. This gives disjoint opens in the final topology. Every real continuous function is constant since any pair eventually gets a gadget.

The union has G-delta diagonal. The gadget has open covers indexed by n whose squares intersect in the diagonal. Use the two tails beyond distance n, stars of threshold n at all nonisolated seam points, and isolated singletons. Two different points eventually share none of these. For each n start a cover on the discrete base by singletons.

At each attachment extend every earlier member by the nth disjoint endpoint tails at its included endpoints, and add the gadget's nth cover with both endpoints removed. Take the increasing union of each member through all later stages. The resulting sets are open by their traces. Two old points cannot become jointly covered if they were not already.

An old and a new interior point eventually avoid joint membership since the tails shrink, and two new interior points do so by the gadget covers and tails. This proves the diagonal assertion. Finally wedge two copies of this union at a point. The same separation extension and open-cover construction apply at the common point (combine cover members containing that point across the copies, and keep the others separately). All real functions are constant, hence the space is connected and satisfies the F condition. Deleting the common point leaves the two nonempty disjoint open sides.

Related arguments include [B120](normality.md#b120).

### B024

**Proposed construction.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [ω-bounded](../../../content/properties/omega-bounded.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Subparacompact](../../../content/properties/subparacompact.md)

Call a T₁ space KC when its compact subsets are closed. If Z is KC and closedness is tested on its compact subsets, its one-point compactification using complements of compact sets at infinity is compact KC. Indeed a compact set missing infinity is already closed there, and for one containing infinity its trace on each compact subset of Z is compact and hence closed, which suffices.

Apply this first to Q, a metric space where compact sets test closedness by sequences. The resulting countable compact KC bridge B has two inseparable points, infinity and any chosen rational, since no rational has a compact neighbourhood in Q. Two compact KC spaces glued by identifying two distinct marked points in one with two distinct marked points in the other, with the final topology, are closed embedded pieces of a compact KC space.

This follows by testing closedness on the pieces, since the overlap is finite closed and discrete. Another operation takes a strictly increasing sequence of countable compact KC spaces embedded as closed subspaces, forms its union with the final topology and then takes its one-point compactification.

Each piece still embeds as a closed subspace. Every compact subset of the union lies in one piece, since otherwise one could choose an infinite subset meeting each piece finitely, hence closed discrete. Thus the union is KC with compact tests, noncompact, and its compactification is countable compact KC.

If the union is hyperconnected (any two nonempty opens intersect), the compactification is too by density. Construct a chain K_α for α&lt;ω₁ of countable compact KC hyperconnected spaces with closed embedded marked copies of [0,α], coherent under inclusion. Start with a singleton. At a successor add a disjoint singleton to be the next ordinal marker, then successively glue on countably many copies of B by their inseparable pair so that every pair of distinct points of the growing union eventually gets such a bridge.

This is possible by enumerating points at each finite step and dovetailing all pairs of indices from preceding steps. Any two nonempty opens of the union meet since their chosen points have inseparable neighbourhoods on a bridge. Use the sequence operation above. The old marked copy together with the new disjoint singleton remains closed embedded.

At a countable limit take the union of preceding stages with the final topology, equivalently along a cofinal sequence. It is hyperconnected by nestedness. Apply the same compactification operation using the new infinity as limit marker. The earlier markers are closed in the union by testing each stage, with their usual ordinal topology by the same test.

At infinity neighbourhoods on the markers contain tails since compact sets lie in a stage, and complements of stages give tails, so the new marked copy is closed embedded as required. Finally take the union X at ω₁ with final topology and no extra point. It is hyperconnected, hence extremally disconnected.

Each countable set lies in a closed compact stage, giving ω-boundedness. A countably compact subspace meets each closed stage in a countably compact, thus compact since countable, subset, closed by KC. Hence it is closed by finality. The marked copy of ω₁ is closed with its usual topology by the stage test, proving noncompactness.

X is countably compact since every sequence lies in a compact stage. A countably compact subparacompact space would be compact. For each refining cover in the definition the locus of unique membership is closed, and the restricted cover there is a disjoint open partition with only finitely many nonempty cells by countable compactness (otherwise group the cells into countably many nonempty parts). This would give a countable subcover of the initial cover and then a finite one.

### B097

**Proposed construction.**

**Required**  [Compact-open topological homeomorphism group](../../../content/properties/compact-open-homeo-group.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Separable](../../../content/properties/separable.md) · [Totally separated](../../../content/properties/totally-separated.md)

**Excluded**  [σ-space](../../../content/properties/sigma-space.md) · [Ultraparacompact](../../../content/properties/ultraparacompact.md)

Use a sum of two rigid spaces constructed by diagonalization. The first is a subset S of the Sorgenfrey line with continuum many points in every interval. The second is a subset M of E=ℓ²∩ℚ^ℕ with the norm metric, meeting every uncountable relatively closed subset of E in continuum many points. Here is how to choose both with rigidity.

In the respective complete metric ambients ℝ (ordinary) and ℓ² list all homeomorphisms between Gδ subsets having continuum many moved points in the relevant base set ℝ or E whose images are also in that set. There are at most continuum many such maps by second countability and continuity. Repeat each continuum many times.

At each step require inclusion of a fresh moved point and exclusion of its fresh image. Interleave the required inclusions in intervals or in uncountable relatively closed sets, repeating each continuum many times. Those closed sets have size continuum by the perfect set theorem since E is Borel. Fewer than continuum many points have been decided at any earlier ordinal below the initial ordinal of continuum, so this is possible.

Take the included points. Any nontrivial self-homeomorphism of M moves continuum many points since it moves a nonempty relative open portion, and every nonempty open part of E contains an uncountable relatively closed ball. It extends by the Lavrentiev extension theorem to a homeomorphism between ambient Gδ sets, contradicting the exclusions.

For S, a relatively Sorgenfrey open set differs from its relative ordinary interior by at most countably many points, since its right-hand interval witnesses for distinct exceptional points have pairwise disjoint interiors. Apply this to preimages of a countable ordinary base for a self-homeomorphism and its inverse.

Removing countably many points on either side and their mates gives a homeomorphism in the ordinary subspace topologies. A nonidentity moves continuum many points since it moves a nonempty relatively Sorgenfrey open set. Again apply Lavrentiev and use the continuum many distinct exclusion witnesses, which cannot all have been removed. Thus both spaces are rigid.

S is hereditarily Lindelöf by the ordinary-interior observation and second countability of the ordinary topology. It is separable by ordinary density in every interval, and has a clopen base. It is perfectly normal since each open is a countable union of clopens and regular Lindelöf spaces are normal.

No uncountable Sorgenfrey subspace has a countable network, since at each x the ray starting at x requires a network set with minimum x. In particular S has no nonempty second-countable open subspace, whereas M is second countable. Hence the two summands are invariant, so the homeomorphism group is trivial.

The sum is perfectly normal, separable and totally separated (in E use irrational coordinate cuts). A locally finite family of nonempty sets in a Lindelöf space is countable by covering with neighbourhoods meeting only finitely many members. Thus a σ-locally finite network would give a countable network on S.

To exclude ultraparacompactness, E has no bounded nonempty clopen A. Otherwise start with an empty fixed coordinate prefix. At stage n≥1 let s_n be the supremum of norms in A extending the prefix, take an extension in A of norm above s_n−1/n and lengthen the fixed prefix from it until the prefix norm exceeds s_n−2/n.

Lengths strictly increase. The nested prefixes define a rational-coordinate vector with norm equal to the decreasing limit of s_n, and the selected extensions converge to it in norm by the tail bound. Thus the vector is in A. Openness allows increasing the absolute value of one rational coordinate beyond any given prefix by a fixed small positive rational, giving a uniform positive increase of squared norm contrary to the suprema.

Now a bounded nonempty clopen in M would give disjoint open expansions U,V of the two sides in E with U bounded (use distances to the two sides). The missing closed set in E is countable by the choice of M. In U choose a point whose even-coordinate projection avoids the countably many such projections of missing points, possible by small rational-coordinate perturbations in a norm ball.

Holding these even coordinates fixed gives a copy of E missing the exceptional set. Its trace of U is bounded nonempty clopen, impossible. A disjoint open refinement of a cover by bounded balls on M would give such a clopen, so the sum fails ultraparacompactness.

### B116

**Proposed construction.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Regular](../../../content/properties/regular.md) · [Has a separable metrizable compression](../../../content/properties/separable-compression.md)

**Excluded**  [Pseudonormal](../../../content/properties/pseudonormal.md)

Let q_n enumerate distinct rationals and assign to each sequence f of natural numbers a distinct irrational r_f in the Cantor set. Choose an infinite subsequence I_f of indices along which q_n tends to r_f. Add an uncountable set D_nf of isolated points for every n in I_f, all these sets disjoint. Assign their images injectively to reals outside the rationals and the Cantor set within 1/(1+f(n)) of q_n.

This is possible by recursion over continuum many individual points since each interval has continuum many available reals. A basic neighbourhood of q_n adds all D_nf with f(n) at least a chosen threshold, minus arbitrary countably many isolated points. A basic neighbourhood of r_f adds all D_nf for sufficiently large n in I_f with f(n) also at least a chosen threshold, minus countably many points.

To ensure the latter tails are never lost, use only sequences f satisfying f(n) at least n, both for the indexing and the assignments. These bases give a continuous injection into the reals by their construction. Every countable set is closed since each nonisolated neighbourhood contains no other nonisolated point and can omit countably many isolated points.

Basic neighbourhoods are clopen. A row neighbourhood is avoided by every column point by taking a tail, and a column neighbourhood by each row point by taking threshold greater than f(n). Other rows or columns of the same kind are already disjoint. Thus the space is regular. The countable closed set of row points and the closed set of column points cannot be separated. Given row thresholds k_n take f(n)=max(n,k_n). Every neighbourhood of r_f meets the corresponding row neighbourhoods for large n in I_f because each shared uncountable cell survives both countable deletions.

### B118

**Proposed construction.**

**Required**  [Pseudonormal](../../../content/properties/pseudonormal.md) · [Separable](../../../content/properties/separable.md) · [Strongly connected](../../../content/properties/strongly-connected.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [σ-space](../../../content/properties/sigma-space.md)

First put Y=(βN × βN) minus (p,p) for a free ultrafilter p. It is separable and every countable closed subset is finite. Otherwise its closure in the compact square would be an infinite countable compact Hausdorff space and contain a nontrivial convergent sequence. Such a sequence would give one in βN by projection and thinning.

In βN an injective convergent sequence is impossible since one can thin to terms in pairwise disjoint clopen neighbourhoods avoiding the limit, then separate odd and even terms by the clopen determined by the union of the odd traces on N. The disjoint closed sets A={(q,q):q≠p} and B={(p,q):q≠p} in Y have no disjoint open neighbourhoods.

For any open V about B choose S_n in p such that (m,n) lies in V for m in S_n. Recursively choose distinct n_i with every later n_j in all earlier S_{n_i}. Any free cluster ultrafilter q of these terms other than p exists by splitting the sequence into two infinite parts, and every neighbourhood of (q,q) meets V.

Consequently A and B have intersecting closures in βY, since disjoint compact closed sets there could be separated. Fix a point z in both closures. Form a bridge from copies Y_n indexed by all integers and two ends with basic neighbourhoods consisting of an end and all sufficiently far copies in its direction.

Identify matching points of A across the seam n,n+1 for even n and matching B for odd n. This quotient map is closed with finite fibres. Saturating a closed set adds closed traces in each copy from adjacent copies and cannot approach a new end. Before quotienting the space is T₁ and pseudonormal. Given disjoint closed sets with one countable, choose disjoint tails at the two ends so that each belongs to the side containing its end and misses the opposite closed set, or misses both when neither contains that end.

In the finite remaining copies separate the finite traces of the countable side from the opposite closed set by regularity. Pseudonormality descends since the inverse image of a countable closed set is countable and disjoint open expansions descend by taking points whose entire fibres are in each expansion.

Singletons remain closed. Any continuous real map on the bridge takes the same value at both ends. Compose with a bounded injective continuous real transformation and extend its restrictions on the copies to βY. Consecutive extensions agree at z because the restrictions agree on the corresponding seam.

The common value must be the value at each end by the tail neighbourhoods. The bridge is separable. Finally start with two discrete points and repeatedly attach countably many such bridges by their ends, one for every pair in a chosen countable dense set of the preceding stage. Use the final topology on the resulting countable union, tested on all bridges and the original pair.

It is separable by countable union of the dense sets of the pieces, and T₁ by testing singletons. It is pseudonormal. For disjoint closed sets with one countable, extend disjoint open expansions stage by stage. In each new bridge prescribe at each end its already assigned membership, add the finitely many assigned ends to their corresponding closed traces, separate by pseudonormality, then remove unassigned ends from both opens.

The expansions match on all attachments and are open in the final topology. Thus the space is Hausdorff. Continuous real maps are constant on each chosen dense set by the bridges and hence on each stage by continuity, so constant everywhere. The space contains a copy of βN in a slice of one Y_n. The bridge quotient is closed on that copy and later attachments preserve embeddings, since opens extend over every new bridge by deleting whichever ends are to be excluded.

A σ-locally finite network restricts to a countable network on any compact subspace, by a finite subcover at each level. This is impossible for βN. Indeed in a compact Hausdorff space with countable network each point is Gδ by taking complements of closures of network elements whose closures miss it, and compactness then gives first countability by shrinking. A free ultrafilter would consequently be the limit of an injective sequence from N.

### B120

**Proposed construction.**

**Required**  [Pseudonormal](../../../content/properties/pseudonormal.md) · [Pytkeev property](../../../content/properties/pytkeev.md) · [Strongly connected](../../../content/properties/strongly-connected.md)

**Excluded**  [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md)

Construct injections e_b from b to the naturals for b below omega_1, with coinfinite range and e_b restricted to a equal modulo finitely many entries to e_a whenever a&lt;b. At successors extend by one value. At a countable limit take increasing cofinal initial segments. Recursively extend the current injection on one segment to the next using the next prescribed injection on the new part.

Only finitely many collisions occur since the current part differs finitely from the prescribed restriction. Also avoid finitely many previously reserved unused values, changing finitely many entries using the infinite spare range. Reserve one additional unused value at every step. The union works.

Use isolated edges (a,b) for a&lt;b below omega_1, row points R_a and column points C_b. Their basic neighbourhoods consist of the point and its incident edges with e_b(a) at least the threshold. This is first countable Hausdorff, since any two stars share at most one edge. Every continuous real function has one common value on all but countably many rows and all but countably many columns.

Indeed any two uncountable sets of rows and columns cannot have disjoint neighbourhoods. Thin to constant thresholds and take a chosen column above infinitely many chosen rows, using injectivity. Two different condensation values of the respective families would contradict this, and by second countability all but countably many values are condensation values (every neighbourhood contains uncountably many indexed values).

Make a chain of copies indexed by the integers. Glue consecutive copies by matching row points at even seams and column points at odd seams, using the quotient topology. Add endpoints p and q with bases the negative and positive tails, including their endpoint and all points represented only in the indicated tail of copies.

These tails are open by deleting the boundary seam in the outermost copy, and their closures lie within tails extended one step. This gadget is Hausdorff and first countable, with stars at a seam using the same threshold on both sides. Identifications and limits force equal function values at p and q.

It is pseudonormal. To separate a countable closed H from a closed F, first cover any endpoints in H by tails whose closures miss F. Only a bounded range towards either endpoint of H remains, and H is also bounded away from endpoints outside H by closedness. Use the remaining countably many isolated singletons and stars about points of H, avoiding F and confined to finitely many copies.

In each copy tighten the selected row thresholds so their union does not accumulate at any column point outside H. Choose g above the countably many selected row indices. The functions e_b on those rows for b at least g agree modulo finite errors with e_g. Use thresholds strictly above e_g and eventually above each of the countably many partial e_b for b&lt;g by diagonalization along the selected rows.

Thus each column sees finitely many chosen row edges. For selected columns choose a bound g above them. Only countably many rows are incident, so choose column thresholds eventually exceeding each such row's edge labels by diagonalization along the selected columns. Each row then sees only finitely many chosen column edges. Take maxima of thresholds at seams. The chosen singletons have closure in H, and the star union has no new limit points in F by these finite incidences. Its union with the tails therefore has closure missing F, which suffices.

Start with two discrete points and at every natural stage attach a fresh copy of the gadget between every pair of distinct old points by its endpoints. Give the union the final topology of the discrete start and the individual gadgets. The space is T1. It is pseudonormal by extending disjoint open neighbourhoods inductively.

In each new gadget add to the two closed traces the endpoints already assigned to the respective opens, separate the resulting closed sets (the first stays countable), then remove unassigned endpoints to match the old traces exactly. This gives disjoint opens in the final topology. Every real continuous function is constant since any pair eventually gets a gadget.

The union is sequential, since a sequentially closed set has closed trace in each first countable gadget and hence is closed. In a sequential space iterate sequential closure up to omega_1 to obtain ordinary closure, since every sequence uses only countably many stages. For a point in the closure outside a set A, induct on its first stage of appearance.

If approached by infinitely many distinct members of A, take the tails of that sequence. Otherwise use a sequence of earlier points outside A tending to it, and take the union of their countable witnessing families of infinite subsets of A. Each neighbourhood contains an earlier point and hence contains a member of its family.

This proves Pytkeev. Every nonempty open set meets arbitrarily late stages in new points by the attached endpoint neighbourhoods. From any countable family of nonempty opens choose one point in each, all away from a given x and of strictly increasing birth stages. They form a closed set because each individual gadget meets it finitely. Its complement disproves that family being a local pi-base.

Related arguments include [B010](normality.md#b010).

### C036

**Proposed construction.**

**Required**  [Almost P-space](../../../content/properties/almost-p-space.md) · [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Metacompact](../../../content/properties/metacompact.md)

**Excluded**  [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

Let A be uncountable. Besides its points put in isolated points (F,h) for every finite F ⊂ A and every h from the power set of A to {0,1}. At a in A use basic neighbourhoods containing just a from A and all (F,h) with a in F and h(S) equal to the indicator of a in S for each S in a specified finite list.

These form a T₁ basis. In any subspace two disjoint closed sets can be separated by testing at all their A-points the same subset S, the A-part of the first closed set. Shrink the two sides also to miss the opposite closed set and add each side's own isolated points. This gives disjoint open neighbourhoods and proves complete normality and Hausdorffness.

Every nonempty Gδ contains an isolated point, since even countably many tests at a are met by F = {a} and its actual membership function. For any cover choose one basic refinement per a and singleton refinements elsewhere. Every isolated point belongs to only finitely many chosen basic sets by finiteness of F, proving metacompactness.

Yet no pairwise disjoint open neighbourhoods of all a exist. Thin any uncountable family of finite test lists by the Δ-system lemma and then to common membership values on the finite root. Two surviving points a,b have compatible tests, witnessed together by F = {a,b} and an extending h. Now the union R of squares of the empty-test basic neighbourhoods and isolated singletons is a diagonal neighbourhood containing no pair of distinct A-points.

A diagonal neighbourhood S with S composed with S inside R would yield for each a an open W_a whose square is inside S. An intersection W_a ∩ W_b would force (a,b) in R, giving the impossible disjointness.

### D018

**Proposed construction.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Lindelöf deleted square](../../../content/properties/lindelof-deleted-square.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Finite Cantor-Bendixson rank](../../../content/properties/finite-cantor-bendixson-rank.md)

Use a free ultrafilter p on ω. On a tree of finite sequences of natural numbers (either the whole tree or all lengths at most a given finite h), declare U open when for every nonterminal s in U the indices of its immediate successors belonging to U form a member of p. This defines a topology. Cones are clopen, since outside a cone at most one immediate successor can enter it.

They separate points. Every neighbourhood of s contains the clopen set of its descendants reachable from s along a path entirely in that neighbourhood, including s itself when the neighbourhood is open. Indeed it is open by the rule and a point outside has at most one immediate successor inside. The countable tree is therefore regular Hausdorff, and all subspaces are regular Lindelöf and normal.

It is extremally disconnected. If s is in the closure of an open U but not in U, then p-many immediate successors are in its closure, since otherwise one can combine neighbourhoods avoiding U at p-many successors with s to obtain an open neighbourhood avoiding U. Thus the closure itself is open. Disjoint open sets have disjoint clopen closures, hence disjoint zero-set supersets.

These properties persist in topological sums. Take the sum over all finite h. Every strong Choquet response can be the current open move intersected with the marked point's cone. The successive marks are then nested by extension in a fixed finite height, so eventually constant, giving a point in all moves. At each derivative of a finite tree exactly its current terminal level disappears by the ultrafilter rule, so no finite derivative exhausts the sum. The deleted square is countable and therefore Lindelöf.

Related arguments include [D048](omega-selection.md#d048).

### F001

**Proposed construction.**

**Required**  [Countable closed pseudocharacter](../../../content/properties/countable-closed-pseudocharacter.md) · [Menger](../../../content/properties/menger.md) · [Superconnected](../../../content/properties/superconnected.md)

**Excluded**  [Metacompact](../../../content/properties/metacompact.md)

Let B=[0,1]×(Q∩[0,1]) with its Euclidean topology refined by deleting arbitrary countable sets from basic opens. For every finite nonempty list of nonempty basic rectangles of the ambient square choose a new vertex and a finite footprint of points, one in each rectangle, with irrational second coordinates, disjoint from all other footprints.

Use a countable rectangle base. Make B open and give each vertex v basic neighborhoods consisting of v and the trace on B of an ε-neighborhood of its footprint minus a countable set. Every nonempty open set contains a basic rectangle trace less countably many points. For any finite list of these, the corresponding vertex is in all their closures, since every ambient open intersection around a footprint point hits B uncountably.

Treat a base point as having its singleton footprint. Distinct points have disjoint finite footprints, so sufficiently small radius neighborhoods are disjoint, and the radii 1/n at each point give countable closed pseudocharacter. For the Menger selections, use infinitely many turns to cover the successive compact horizontal segments up to countably many errors by taking finite ordinary subcovers of the ambient opens of basic neighborhoods.

Use remaining turns on the errors and countably many vertices. To see failure of metacompactness take a countably infinite dense D on one horizontal segment and cover by X minus D and X minus (D minus {d}) for d in D. These are open. In any refinement choose a distinct open about each d. Its trace contains an ordinary relative interval around d less countably many points. The union of every tail of the intervals is dense open in the segment. By Baire their intersection minus all the countable exceptions is nonempty, giving infinite order.

### F010

**Proposed construction.**

**Required**  [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [Paracompact](../../../content/properties/paracompact.md) · [Regular](../../../content/properties/regular.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Ultranormal](../../../content/properties/ultranormal.md)

Refine the usual topology on I=[0,1] as follows. At each x choose pairwise disjoint ordinary open intervals J_n(x), with pairwise disjoint closures avoiding x, tending to x, on each available side infinitely often. In each J_n choose a point y_n and a sequence of open intervals B_nj with disjoint closures inside J_n avoiding and tending to y_n, leaving open gaps accumulating at y_n on both sides.

Fix a centre b_nj in each B_nj. Impose two requirements: (i) at y_n choose its own J's in the gaps, avoiding all the parent's B intervals; (ii) for each nonempty perfect K⊆I some x∈K has infinitely many rows n with all centres b_nj in K. Here is the simultaneous construction. Enumerate all nonempty perfect sets and points in continuum many steps.

For a perfect set start a fresh root x in K, and for a point start it as a root if still unused. At a perfect-set root choose infinitely many J's meeting K in relatively open pieces, interleaving intervals on the opposite side as needed, and choose fresh interior y_n in K there. Choose b_nj in K tending to y_n, leaving gaps by taking a sparse subsequence and small intervals.

At ordinary rows take arbitrary fresh interior y_n. Recursively assign all children y_n their own rows within the gaps, with fresh children and the same gap condition. Only countably many points are assigned in one tree, hence fewer than continuum before any step, and every relevant relatively open perfect-set piece has continuum size.

Only roots and children need be fresh. Take a base at x consisting of x plus, for each n≥N and j≥f(n), an arbitrary ordinary open subinterval of B_nj containing b_nj. This defines a topology: finite intersections refine, and at other included points ordinary interiors work because all ordinary opens are open.

It is regular, since one can shrink the individual subintervals with closures inside the old ones. The only additional possible ordinary closure points are x and the y_n, and each y_n has a neighbourhood avoiding the parent's blocks by (i). For any open cover the union of the ordinary interiors misses a closed set containing no nonempty perfect subset by (ii), hence only countably many points.

Second countability off that remainder and covering the remainder individually give Lindelöfness, hence paracompactness by regularity. The ordinary topology gives a Gδ-diagonal. A sequence converging to x converges ordinarily, so only finitely many terms lie in each fixed row. By raising each f(n) one excludes all terms different from x, forcing eventual equality.

Finally a clopen partition would have ordinary interiors covering all but a closed countable set. If the remainder is nonempty it has an isolated point p. Each immediate side there is monochromatic, and every neighbourhood of p meets each available side, forcing those sides to have p's colour. Then p was already interior. If there is no remainder, ordinary connectedness suffices. This connected Hausdorff space cannot separate two singleton closed sets by a clopen.

### F029

**Proposed construction.**

**Required**  [Completely regular](../../../content/properties/completely-regular.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Regular $G_\delta$-diagonal](../../../content/properties/regular-gdelta-diagonal.md)

**Excluded**  [Pseudonormal](../../../content/properties/pseudonormal.md)

Take vertices the real numbers, and for every rational q and irrational t add a continuum-sized set D(q,t) of distinct isolated points belonging only to this pair. At vertex x a basic neighbourhood contains x and all the points on its incident pairs of length less than ε, except for an arbitrary countable deletion.

This is a base and all countable subsets are closed. Each such neighbourhood is clopen, since at another vertex the only possible common incident pair is excluded by taking radius less than the distance between the vertices. Isolated singletons are also closed, so the space is completely regular. Inject it continuously into the plane by sending vertices to (x,0) and points of D(q,t) to ((q+t)/2,h) with 0&lt;h&lt;|q−t|.

The heights can be distinct globally, by recursive choice through the continuum many points, each stage excluding fewer than continuum choices. Continuity follows from the length bound. Pullbacks of the open relations of Euclidean distance less than 1/n have closures contained in the corresponding weak inequalities, yielding a regular Gδ-diagonal.

The rationals and irrational vertices are disjoint closed sets. Given neighbourhoods of them choose radii r_x at all vertices and enumerate the rationals q_i. For each m the union over i≥m of intervals about q_i of radii min(r_qᵢ,1/m) is dense open on the usual line. By Baire there is an irrational t in every such union. Taking 1/m&lt;r_t gives a pair short enough for both chosen neighbourhoods. Two countable deletions cannot exhaust its added points, so separation fails despite the countable rational side.

### F038

**Proposed construction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [Hurewicz](../../../content/properties/hurewicz.md)

**Excluded**  [Ultranormal](../../../content/properties/ultranormal.md)

For n∈ℕ take disjoint uncountable discrete sets D_n, adding a point a_n to each with cocountable neighbourhoods in Y_n=D_n∪{a_n}. Make each Y_n open. Add p with basic neighbourhoods consisting of p and, for n in a member of a fixed free ultrafilter on ℕ, all but countably many points of each D_n. All countable sets are closed.

The Y_n are clopen by freeness, and the isolated singletons are clopen, giving functional Hausdorffness. The space is Hurewicz. For covers with no finite subcovers, choose one set for p and one for a_n for n≤m at inning m. For each fixed n the points of D_n omitted by the chosen a_n sets at any m≥n form a countable set in total.

Enumerate all these exceptions over n and use extra finite selections to cover the first m by stage m and at every later stage. Each point is eventually covered, and the finite unions must have infinitely many distinct values since each is proper. A continuous real function is constant off a countable subset of each Y_n by intersecting countably many neighbourhoods of a_n.

Thus its cozero set is clopen on each Y_n. If p belongs to the closure of this cozero set but is outside it, the set of n with f(a_n)≠0 must be ultrafilter-large, since otherwise a basic neighbourhood avoids all the countably many exceptions in the remaining components. Therefore the closure contains a neighbourhood of p in all cases where it contains p. This proves basic disconnectedness. The closed set of all a_n and the closed singleton p cannot have disjoint open neighbourhoods since two cocountable sets in an uncountable D_n intersect. In particular ultranormality fails.

### F062

**Proposed construction.**

**Required**  [Countable extent](../../../content/properties/countable-extent.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Countably metacompact](../../../content/properties/countably-metacompact.md) · [Regular $G_\delta$-diagonal](../../../content/properties/regular-gdelta-diagonal.md)

**Excluded**  [Strongly paracompact](../../../content/properties/strongly-paracompact.md)

Choose fα in ω^ω for α&lt;ω₁ strictly increasing under eventual strict inequality, by diagonal domination at each countable stage. In the metric subspace L of these functions each initial segment below α is Gδ: the complementary tail is given by eventual ≥fα, an Fσ condition. Each countable subset is contained in a countable initial segment and is relatively Gδ there, so is Gδ in L.

Refine the topology by deleting arbitrary countable sets from metric opens. Countable sets are closed. Every cover has a countable basic refinement covering L, since countably many ordinary parts cover and only countably many errors remain. Thus there is countable extent. The metric diagonal neighborhoods and their ordinary closures witness regular Gδ-diagonal in the finer topology.

Given a cover, take a countable basic refining cover Oi minus Di and put D=union Di. Refine the ordinary Oi by a locally finite metric open cover, deleting D from every member. To cover D enumerate it as d₁,d₂,… and take decreasing metric opens Gn containing D with intersection D. At dn use a refining open inside Gn missing D minus {dn}.

These additional opens are point-finite also off D, proving metacompactness (finite D is easier). Remove the union of all countable members of a countable metric base from L to obtain an uncountable kernel K. Every metric neighborhood of a point in K intersects K uncountably. Choose a countable metrically dense subset C of K and a point x in K outside C.

Every refined basic neighborhood of x has metric part meeting C. Any such point of C lies in the refined closure of that neighborhood by uncountability of metric neighborhoods in K, even after countable deletions. Thus regularity fails. A Hausdorff space with star-finite refinements is paracompact and regular, so this space is not strongly paracompact.

### F069

**Proposed construction.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Completely normal](../../../content/properties/completely-normal.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md)

**Excluded**  [Strongly paracompact](../../../content/properties/strongly-paracompact.md)

Let V be any uncountable set of vertices. Add isolated points d=(a,s,p,m) where a is a two-element subset of V, s is a finite subset of V containing a, p is any function from the power set of s to {0,1}, and m is a natural number. Let I be the ideal of sets of asymptotic density zero in ℕ. A basic neighbourhood at x∈V consists of x and those d with x∈a, m outside a chosen I-member, and p(T∩s)=1_T(x) for all T in a chosen finite list of subsets of V.

This gives a topology. In every subspace disjoint relatively closed sides can be separated by testing the same set T of all vertices on the first side, requiring opposite bits on the two sides. At the vertices also shrink to avoid the opposite closed side, then add isolated members to their respective sides.

This proves complete normality. For each n take the union of the squares of vertex neighbourhoods omitting levels through n together with isolated singleton squares. These open relations have intersection exactly the diagonal. The vertices form a closed discrete set. Any infinite set of isolated points has infinitely many with levels in some I-member (one repeated level, or a sufficiently sparse subsequence of distinct levels).

Those points are closed discrete in the whole space. Hence all compact subsets are finite. For tightness at x, suppose a set H of isolated points accumulates there. For each finite set F of levels and each n, consider the problem of finding n tests T_1,...,T_n such that every incident d∈H at levels in F fails at least one test.

Each d imposes a clopen condition on the compact cube {0,1}^{V×n} of tests since s is finite. Whenever impossible, keep finitely many points witnessing impossibility by compactness. The retained set is countable. It still accumulates at x. Indeed, for any E∈I and n, the same test problem on all levels outside E is impossible by the original accumulation.

A finite witness again suffices, and its finite set of levels was treated in the construction, so the retained points also defeat every choice of n tests there. Other vertices are irrelevant to closure at x. Finally cover by sets each containing only one vertex, plus isolated singletons. From any open refinement covering the space take one member for each vertex and a basic neighbourhood inside it.

Thin to uncountably many vertices allowing the same level m, then by the Δ-system lemma thin the finite test lists to a common root with all root answers the same. For two such vertices x,y take a={x,y} and enlarge s finitely so all distinct tests in their two lists have distinct traces on s, using one point of each symmetric difference. Assign p to realize all requested bits, compatible on the common tests. Thus their chosen members meet at level m. These uncountably many distinct pairwise meeting members rule out star-finiteness.

## Proposed obstructions

### A016

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Countable fan tightness](../../../content/properties/countable-fan-tightness.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Submetrizable](../../../content/properties/submetrizable.md)

Here collectionwise normal implies normal by using two disjoint closed sets. Normal Hausdorff gives cozero neighborhoods inside open neighborhoods by Urysohn's lemma, and disjoint cozero sets have disjoint closures by basic disconnectedness. Let D be the nonisolated points. If x∈D accumulates D minus x, constant-sequence fan tightness first gives a countable set {a_n} of such points accumulating at x.

Take decreasing neighborhoods U_n of x with closures missing a₀,…,a_n. Apply fan tightness to {a_j}∩U_n. The union B of finite choices accumulates at x and is discrete, since at a_j the later choices can all be avoided and only finitely many earlier points remain. Enumerate B as b_i and take disjoint cozero neighborhoods V_i of b_i avoiding x: recursively keep their closures away from x, the other b_j and earlier closures, using regularity and discreteness.

For each n, the union of V_i minus their centers for i≥n has x in its closure, since the centers are nonisolated and their tails accumulate at x. Fan tightness picks a set F accumulating at x meeting each V_i only finitely and missing all centers. Inside each V_i take disjoint cozero neighborhoods of b_i and of F∩V_i.

The respective unions are disjoint cozero sets (sum bounded defining functions with weights 2^(-i−1)), both with x in their closure, impossible. Thus D is closed discrete. By collectionwise normality expand it to disjoint open W_d. At each d a countable set of isolated points of W_d accumulates at d by tightness.

Its closure is clopen since a countable union of isolated singletons is cozero. Intersect that closure with W_d to get a countable open block with d the only nonisolated point. These disjoint open blocks and remaining singleton opens partition X. Each block admits a coarser metric by mapping d to 0 and the isolated points injectively to 1/n, continuously by T1. The metric sum gives a submetrization.

### A102

**Proposed obstruction.**

**Required**  [Normal](../../../content/properties/normal.md) · [Pseudocompact](../../../content/properties/pseudocompact.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Finitely many homeomorphism orbits](../../../content/properties/finitely-many-orbits.md)

Strong KC gives T1, hence normality gives normal Hausdorff. In such a space pseudocompactness implies countable compactness, since otherwise a countably infinite closed discrete set would support an unbounded continuous real function extending by Tietze. If p is nonisolated then X minus p is not closed and therefore not countably compact.

A sequence there without a cluster point in that subspace must converge to p: infinitely many terms outside a neighbourhood would have a cluster point in its closed complement by countable compactness. This contradicts sequential discreteness. So X is discrete and countably compact, hence finite with finitely many orbits.

### B095

**Proposed obstruction.**

**Required**  [Cardinality equal to $\aleph_1$](../../../content/properties/cardinality-aleph-one.md) · [Countable extent](../../../content/properties/countable-extent.md) · [P-space](../../../content/properties/p-space.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Normal Hausdorff](../../../content/properties/normal-hausdorff.md)

A cover without countable subcover would have a subcover indexed by ω₁ by choosing a member at each point. For each α choose a point outside the members through α. Each cover member meets the resulting set in at most countably many points, and the set is uncountable since any countably many points are covered by a bounded initial segment.

Countable subsets are closed and discrete in a Hausdorff P-space, so locally the resulting set is closed and discrete, contradicting countable extent. Thus X is Lindelöf. For a point and a disjoint closed set, use Hausdorff separation from each point of the closed set and take a countable subcover on it. Intersect the corresponding countably many neighbourhoods of the original point using the P-space property. This proves regularity, and regular Lindelöf spaces are normal.

### C014

**Proposed obstruction.**

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Has a σ-locally finite $k$-network](../../../content/properties/sigma-locally-finite-k-network.md)

**Excluded**  [Functionally countable](../../../content/properties/functionally-countable.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

Choosing one point per π-base member gives a countable dense set. Suppose f is continuous with uncountable range. For each x the network members containing x are countable by local finiteness in each layer, and form a local network by the k-test on singletons. Some finite intersection of these members must be finite, since otherwise one can choose distinct points in successive initial intersections, converging to x.

Select one point per distinct f-value, and group selected points by a bound n on the layers needed to witness such a finite intersection. Each group is locally finite as a set of points, since locally just finitely many network members of those layers are available, giving just finitely many finite intersections which are finite.

The closures of the singletons in a group are pairwise disjoint by f and form a locally finite family, hence a discrete family of closed sets. Collectionwise normality supplies disjoint open expansions, only countably many by separability. Thus all groups are countable, contradicting the range.

### D059

**Proposed obstruction.**

**Required**  [Countably paracompact](../../../content/properties/countably-paracompact.md) · [Functionally Hausdorff](../../../content/properties/functionally-hausdorff.md) · [Nodec](../../../content/properties/nodec.md) · [ω-Menger](../../../content/properties/omega-menger.md)

**Excluded**  [Ultraparacompact](../../../content/properties/ultraparacompact.md)

The space is Lindelöf, since given an open cover without finite subcover its finite unions give an ω-cover to which one applies ω-Menger on the constant sequence. Countable paracompactness now gives paracompactness, and functional Hausdorffness gives Hausdorffness. In particular it is normal and completely regular.

Every closed nowhere dense set is countable, since nodec makes it discrete and it is Lindelöf. For any point and neighbourhood choose a continuous f into [0,1] zero at the point and one outside the neighbourhood. A missed intermediate value immediately gives a clopen refinement. Otherwise take uncountably many pairwise disjoint Cantor sets P inside (0,1), for example slices of a Cantor square.

Let U_P be the interior of the preimage of P. Its boundary lies in the boundary of the union of all these opens, since no other open meets its closure. That common boundary is countable, and the individual boundaries are disjoint by the disjoint closed preimages. Thus some U_P is clopen. The preimage of P outside U_P is closed nowhere dense and countable.

Choose t in P missing its image. Then every point at level t lies in U_P. On the clopen complement the strict sublevel at t is clopen and gives the desired refinement. This proves a clopen base. Every cover now has a countable clopen subcover of its refinement, which disjointizes by subtracting the earlier sets, contradicting failure of ultraparacompactness.

### F031

**Proposed obstruction.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable strong fan tightness](../../../content/properties/countable-strong-fan-tightness.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Strongly paracompact](../../../content/properties/strongly-paracompact.md)

Pass to the quotient by topological indistinguishability. Regularity makes it T₁, open and closed sets correspond, and collectionwise normality and basic disconnectedness pass through that correspondence. Strong fan tightness passes by pulling back the sets, choosing a representative of the point, and projecting the selections.

A disjoint open refinement in the quotient pulls back. Thus work in a normal Hausdorff space. Complete regularity and basic disconnectedness give a clopen base by closing a small cozero neighbourhood. Strong fan tightness gives countable tightness by using constant families. Hence the space is extremally disconnected.

Indeed at any point in the closure of an open set choose countably many points of that set witnessing closure. Surround them by clopens inside it, whose countable union is cozero by summing weighted indicators. Its open closure supplies the required neighbourhood. I claim every nowhere dense set A is closed.

Otherwise take x∈cl A outside A and a countable B⊂A accumulating at x. Cover B by countably many clopens avoiding x and make them disjoint by subtracting predecessors, obtaining V_i. Every union of a tail of the V_i has x in its closure, even after removing cl A by nowhere density. Strong fan tightness selects a point c_n from each such punctured tail with x in the closure of the selections.

In each V_i only finitely many selections occur. Enclose them by a clopen W_i⊂V_i disjoint from cl A. Then the disjoint opens formed by the unions of W_i and of V_i minus W_i respectively have x in both closures, the latter because it contains B. This contradicts extremal disconnectedness. Now for any open cover take a maximal disjoint family of nonempty clopens subordinate to it.

Its union is dense by the clopen base. The remaining closed nowhere dense set D is discrete since every subset of it is closed. Expand the singletons of D by collectionwise normality to disjoint opens O_d, intersecting each with a covering member containing d. Normality and extremal disconnectedness give a clopen H containing D inside the union of O_d, by shrinking then closing. Partition H by the O_d and the complement of H by the original disjoint family. This is a disjoint open refinement, in particular star-finite.

### F085

**Proposed obstruction.**

**Required**  [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Semi-Hausdorff](../../../content/properties/semi-hausdorff.md) · [Weakly compact-bounded](../../../content/properties/weakly-compact-bounded.md)

**Excluded**  [Metacompact](../../../content/properties/metacompact.md)

Every compact subset is finite, since any countably infinite subset would be closed and discrete. Thus there can be no infinite sequence of pairwise disjoint nonempty opens by weak compact-boundedness. In an infinite semi-Hausdorff space the Boolean algebra of regular open sets is infinite because it separates the points. Every infinite Boolean algebra contains a countably infinite disjoint family of nonzero elements, by taking atoms if infinitely many or repeatedly splitting below an atomless part otherwise. This gives precisely such open sets. Finite spaces are metacompact.

### F107

**Proposed obstruction.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Hurewicz](../../../content/properties/hurewicz.md) · [Nodec](../../../content/properties/nodec.md)

**Excluded**  [Ultraparacompact](../../../content/properties/ultraparacompact.md)

For any disjoint closed A,B in this normal Hausdorff space, take a Urysohn function zero on A and one on B. For distinct r_i strictly increasing to 1/2 from below in (0,1/2), put U_i={f&lt;r_i}. Their boundaries L_i lie in the respective levels. The union of the L_i is discrete. Indeed every subset of each nowhere dense boundary is closed by nodec, hence the boundary is discrete, and the levels are isolated from one another.

A discrete subset with no points isolated in X is nowhere dense: if its closure contained a nonempty open set, within it one could isolate a member relative to the dense subset and hence in the space by T₁. Boundaries have no points isolated in X. Thus the union is closed discrete by nodec. Cover X by open sets whose closures meet at most one L_i, using regularity.

For any finite selection let C be the union of its closures. Choose i with L_i missing C. The two pieces C∩U_i and C minus U_i are closed, and adjoining them respectively to A and B gives a larger disjoint closed pair because A⊂U_i and B misses its closure. Repeat this procedure as a strategy for the cover player in the Menger game, keeping the enlarged pair after each finite reply.

The Hurewicz property implies the ordinary Menger selection property (use a finite subcover if any cover has one). By Hurewicz's game theorem the cover player has no winning strategy, so there is a play of this strategy whose finite replies cover X. The increasing labelled sides then give a clopen separation of the original pair.

Indeed on each selected open set the label was assigned by an open cut whose boundary missed its closure and is never changed, so both total sides are open. This proves ultranormality. Finally Menger implies Lindelöf by constant covers. A cover can be refined by clopen neighbourhoods using ultranormality and T₁, reduced to countably many, and made disjoint by subtracting earlier members. This contradicts failure of ultraparacompactness.

### F109

**Proposed obstruction.**

**Required**  [Nodec](../../../content/properties/nodec.md) · [Groupable ω-subcover property](../../../content/properties/omega-choose-groupable.md) · [Tychonoff](../../../content/properties/tychonoff-space.md)

**Excluded**  [Ultraparacompact](../../../content/properties/ultraparacompact.md)

The groupable ω-subcover property implies Lindelöfness: for a cover with no finite subcover use its finite unions and unpack the countably many selected unions. Every nowhere dense subset is closed discrete by nodec and hence countable. Let Y be the closed set of nonisolated points. Its isolated points are countable, since they are in the boundary of the open set of isolated points of X.

Moreover Y is ccc. From uncountably many disjoint relatively open sets one could discard those meeting isolated points of Y and select one point in each remaining set. This selection is nowhere dense in Y (inside each open its closure meets it just at a nonisolated singleton, and off their union only the boundary can remain), hence nowhere dense in X, impossible.

For continuous f:X→[0,1], f(Y) cannot contain an interval. Otherwise choose uncountably many pairwise disjoint uncountable compact Cantor subsets of that interval using the two factors of a Cantor square. Their inverse images in Y are closed uncountable and must have nonempty relative interior since nowhere dense subsets of Y are nowhere dense in X.

This violates ccc. Now separate a point from a closed set by f taking values 0 and 1 respectively. For t in (0,1) outside f(Y), the set {f&lt;t} is clopen because all points at level t are isolated. This yields a clopen base, hence every cover has a countable clopen refinement which disjointifies by subtracting earlier members. This is ultraparacompactness.

## Partial results and failed approaches

### A057

**Partial result or failed approach.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [k-Lindelöf](../../../content/properties/k-lindelof.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md)

The hypotheses force T1 by Gδ points, then Hausdorff by regularity, and Lindelöf by applying k-Lindelöf to finite unions from any cover without a finite subcover. They give a clopen base by closing small neighborhoods. A counterexample needs a nonnormal open subspace. My candidate is a subspace of βN containing N and an uncountable discrete family in the remainder, plus sufficiently many accumulation points for Lindelöfness.

Without extra points the family is closed discrete; taking the full compactification instead destroys Gδ points. I cannot make the intermediate choice ensuring countable subcovers for all k-covers while keeping Gδ points and failure of hereditary normality.

### A104

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Lindelöf](../../../content/properties/lindelof.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Cofinite topology](../../../content/properties/has-cofinite-topology.md) · [Has an isolated point](../../../content/properties/has-isolated-point.md)

A crowded Lindelöf P-space cannot work. In a regular P-space one can use clopen neighbourhoods (iterate closure-shrinking countably and intersect). Against a putative strong Choquet strategy construct binary splitting clopen moves recursively with disjoint children inside each reply. The intersection along each branch is a nonempty clopen set by the P condition and the strategy.

The union of these intersections is closed too, being the countable intersection of the finite level unions, so Lindelöfness fails by the uncountable disjoint clopen cover of that closed subspace. In a weak P-space, where only countable sets are closed, these intersections need not be open. I could not get the same contradiction from complete normality or find a crowded example.

### B026

**Partial result or failed approach.**

**Required**  [Normal](../../../content/properties/normal.md) · [Open components](../../../content/properties/open-components.md) · [Strongly KC](../../../content/properties/strongly-kc.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Paracompact](../../../content/properties/paracompact.md)

Strong KC implies T1, so normality gives a completely regular Hausdorff space. A zero-set F-space of this kind cannot have an injective convergent sequence. A continuous real function vanishing at the limit but positive at all the other terms can be obtained by summing bounded point-separating functions.

Alternate disjoint open bands about a decreasing subsequence of positive values give two cozeros whose closures both contain the limit. Then every compact subset must be finite. Indeed deleting any point of a compact Hausdorff subspace with no such sequences leaves a countably compact space, since a sequence with just the deleted point as cluster point would converge to it.

Strong KC therefore makes every point isolated in each compactum. A nonparacompact example must have a nonparacompact connected component because components are open and closed. I do not know how to obtain that component while preserving normality and the restrictions on countably compact sets.

### B030

**Partial result or failed approach.**

**Required**  [Cut-point space](../../../content/properties/cut-point-space.md) · [$G_\delta$ space](../../../content/properties/gdelta-space.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

**Excluded**  [Metacompact](../../../content/properties/metacompact.md)

The Gδ condition makes each closed set saturated. Applied to singleton closures this gives R₀. Two indistinguishable points are impossible since collapsing one onto its twin is a continuous surjection to a one-point deletion, preserving connectedness. Thus the space is T₁. The diagonal square-root condition implies normality.

For disjoint closed A and B take the complement of (A × B) union (B × A) and a symmetric open square root. Its images of A and B are disjoint open neighbourhoods. This forces perfect normality. The open long line supplies the cut and covering obstruction but fails the Gδ test, for example on its closed set of ordinal markers, whose complementary intervals cannot be covered by countably many closed subsets missing all markers on a countably compact tail segment of uncountable cofinality.

I cannot deduce a point-finite refinement in the general cut-point setting or construct a perfectly normal replacement.

### B039

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Pseudonormal](../../../content/properties/pseudonormal.md)

I obtain an example under CH but lack a ZFC argument or the opposite consistency. Let K be the Stone space of the regular open algebra of the binary cube of weight ω₁. It is crowded extremally disconnected and ccc. Every regular open is a regularized union of countably many basic cylinders by ccc, so under CH K has a clopen base of size ω₁ and there is a cofinal family of ω₁ closed nowhere dense sets (complements contain countable unions of basic clopens dense in K).

Recursively choose ω₁ points, making each basic clopen a target ω₁ often and avoiding all earlier listed nowhere dense sets at each step by Baire category. Arrange also that all countable subsets of the resulting X are closed discrete. Indeed for each point choose a cutoff ordinal exceeding the countably many coordinates supporting its requirements and target, and prescribe all higher coordinate bits to be 1 precisely on its own cell of a fixed partition of ω₁ into ω₁ unbounded sets.

These tail prescriptions are compatible with the choices in the countable-coordinate Stone factor and extend to ultrafilters. A fresh coordinate above countably many cutoffs then separates any chosen point from any other countable set. X is dense in K and every nowhere dense subset of X is countable by construction.

Thus it has countable spread, since discrete subsets of a crowded T₁ space are nowhere dense. Split X into two dense sets D and E by choosing distinct representatives in every basic open, possible since each has size ω₁. Declare D open in addition to the existing topology. This preserves Hausdorffness, nonseparability, and countable spread, the last by restricting to the two unchanged subspaces.

The closure of every new open is the old closure of its trace on D, which is clopen by density of D and extremal disconnectedness of the old topology. But each neighbourhood of a point of D now has closure meeting the closed E, so even pseudonormality fails. Countable dense homogeneity holds vacuously. The recursion avoiding all earlier nowhere dense sets only gives the required countable bounds under CH.

### B078

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Lindelöf](../../../content/properties/lindelof.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Countable spread](../../../content/properties/countable-spread.md)

The zero-set separation condition excludes nontrivial convergent sequences: in a regular Hausdorff space choose a subsequence with pairwise disjoint cozero neighbourhoods, then the unions at alternate indices are cozeros whose closures meet. Thus first-countable constructions cannot supply an uncountable discrete subspace inside a Lindelöf example.

If D were uncountable discrete it would have a complete accumulation point p outside D by Lindelöfness. One can use the Gδ hypothesis and normality to obtain a real function vanishing precisely at p. Partitioning the positive values into annuli need not give two disjoint cozeros accumulating at p: the neighbourhoods may concentrate on the indices dictated by a free ultrafilter. I cannot defeat that possibility using hereditary normality or construct such an example.

### C010

**Partial result or failed approach.**

**Required**  [F-space](../../../content/properties/f-space.md) · [Lindelöf deleted square](../../../content/properties/lindelof-deleted-square.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md)

Strong KC gives T1. The diagonal square-root condition gives disjoint open expansions of disjoint closed sets by using a diagonal neighbourhood excluding the product of the two sets in both orders, so the space is normal Hausdorff. In particular the deleted square can be covered countably by disjoint-sided rectangles, giving a Gδ diagonal.

For a nonsingleton the two coordinate slices with different fixed coordinates also give Lindelöfness of X by closedness in the deleted square. This makes X paracompact, but I cannot show paracompactness of arbitrary open subspaces or construct a nonparacompact one compatible with the F-space requirement.

### C070

**Partial result or failed approach.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Normal](../../../content/properties/normal.md) · [Pseudocompact](../../../content/properties/pseudocompact.md) · [Totally disconnected](../../../content/properties/totally-disconnected.md)

**Excluded**  [Contains a copy of $\beta\mathbb{N}$](../../../content/properties/contains-beta-nat.md) · [Monotonically normal](../../../content/properties/monotonically-normal.md)

Total disconnectedness gives T₁ since a comparable pair in the specialization order is connected. Thus normality makes the space Tychonoff and pseudocompactness then gives countable compactness in this normal setting (an infinite closed discrete sequence supports an unbounded function extended by Tietze).

A dense countably compact subset of βN of size c is obtained by closing N under chosen cluster points of sequences for ω₁ stages. It is extremally disconnected, totally disconnected and too small to contain βN. I cannot show that such a choice can be made normal while also excluding monotone normality. Merely passing to the ambient compactification loses the cardinal obstruction.

### C080

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [F-space](../../../content/properties/f-space.md) · [Locally σ-compact](../../../content/properties/locally-sigma-compact.md)

**Excluded**  [Para-Lindelöf](../../../content/properties/para-lindelof.md)

Complete normal Hausdorffness makes compact subspaces closed and C\*-embedded by Tietze. The F condition therefore passes to compact subspaces. An infinite compact Hausdorff F-space contains a copy of βN, by taking disjoint cozero patches and points in them, since arbitrary complementary unions of the patches have disjoint closures. βN is not hereditarily normal.

Thus the local σ-compactness condition pushes toward locally countable examples. The ordinal ω₁ has the local size, hereditary normality and failure of para-Lindelöfness, but its convergent sequences contradict the F condition. Replacing limit neighbourhoods by ultrafilter tails suppresses those sequences but I cannot keep hereditary normality and failure of para-Lindelöfness simultaneously.

### C082

**Partial result or failed approach.**

**Required**  [Countably paracompact](../../../content/properties/countably-paracompact.md) · [Projectively σ-compact](../../../content/properties/projectively-sigma-compact.md) · [Has a separable metrizable compression](../../../content/properties/separable-compression.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Locally countable](../../../content/properties/locally-countable.md)

Countable paracompactness and the compression make the space regular. For x∈U use the increasing cover U union the complement of the closed metric ball of radius 1/n about x. In a locally finite open refinement, members not contained in U each avoid a metric ball about x, hence their union misses a neighbourhood of x.

The complement of that union is a closed neighbourhood inside U. If completely regular, one could use a countable dense set in a perfect compact piece of the compressed image and continuous functions witnessing discontinuity relative to the compression there. Combining the functions with the compression would contradict projective σ-compactness by the Baire theorem on that piece. I do not know how to obtain the requisite functions from regularity alone.

### D077

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Locally has a countable $k$-network](../../../content/properties/locally-countable-k-network.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Perfectly normal](../../../content/properties/perfectly-normal.md)

Anticompactness and a countable local network imply local countability: on a chart make the network elements basic open generators for a finer second countable topology. It is T₁ by strong KC. If the chart is uncountable this gives an injective convergent sequence also in the original topology, a contradiction.

The ordinal ω₁ gives the desired failure of perfect normality but has convergent sequences. Replacing limit neighbourhoods by ultrafilter tails on ladders of isolated successors kills those sequences but makes the stationary set of limits closed discrete. A disjoint open expansion would give an injective regressive choice of one ladder point per limit, impossible by pressing down. I cannot preserve hereditary collectionwise normality with this method.

### D089

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [Resolvable](../../../content/properties/resolvable.md) · [Second category](../../../content/properties/second-category.md)

A countable crowded Hausdorff example is meagre, so countable tree constructions with ultrafilter neighborhoods will not suffice. Taking disjoint sums of such examples remains meagre by grouping the nth nowhere dense layer across components. A Baire example can instead be sought by taking one point over each Cantor point in a regular-open algebra representation, with basic clopens having ordinary cylinders inside them.

This gives the desired category behavior, but if the lifts avoid all nowhere dense traces away from their centers, entire ordinary nowhere dense perfect sets become closed discrete, contradicting collectionwise normality in the resulting ccc space. I do not know how to ensure the required separation of discrete families.

### D100

**Partial result or failed approach.**

**Required**  [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Lindelöf deleted square](../../../content/properties/lindelof-deleted-square.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md)

The deleted square projects onto the space when there are at least two points, and countably many disjoint-open rectangles suffice to cover it. Extremal disconnectedness turns the sides into disjoint clopen closures, yielding a countable family of clopens separating points. This excludes many familiar nonhereditarily paracompact extremally disconnected compacta. The family need not generate the given topology, and countable dense homogeneity may hold vacuously without separability. I cannot obtain hereditary paracompactness or construct a counterexample under these conditions.

### D106

**Partial result or failed approach.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [$G_\delta$-diagonal](../../../content/properties/gdelta-diagonal.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Gerlits–Nagy δ property](../../../content/properties/delta-space.md)

Assuming CH take two dense Luzin subsets of the Cantor group with sum the entire group. Enumerate the group and closed nowhere dense sets in ω₁ steps. For each required sum z choose a pair x,z−x outside all meagre obstructions listed to date and previously chosen points by Baire, adding countable dense sets at the end.

For a dense Luzin subset of the Cantor group use the refinement with basic neighbourhoods of x consisting of x and the trace of an open neighbourhood of a remote point over x in the Stone–Čech compactification of the punctured group, supplied by the van Douwen remote point theorem. The topology is regular by shrinking in the compactification and includes the ordinary topology.

Every nonempty open contains an ordinary open trace, so refined nowhere dense sets are ordinarily nowhere dense and hence countable. They are closed by remoteness. This also gives hereditary Lindelöfness, since in an open subspace a countable subfamily of a cover can be chosen with dense union by the ordinary π-base and the remainder is countable.

The refinement is extremally disconnected. Two disjoint refined opens have disjoint ordinary open interiors in the following sense: take the unions of ambient opens whose traces lie in each of the refined opens. They are disjoint by density, and their traces are dense in the respective refined opens.

In the punctured space their ordinary closures meet only in a nowhere dense set. Its Stone–Čech closure misses the remote point. Shrink a compactification neighbourhood of that point off this intersection and the two resulting disjoint closed traces in the punctured space have disjoint Stone–Čech closures by normality.

Thus the remote point cannot adhere to both sides, and neither can x in the refinement. Take the disjoint sum X of the two refinements. It is regular hereditarily Lindelöf, hence completely normal, and has countable π-weight. It continuously injects into the metric disjoint sum so has a Gδ diagonal and all countably compact subsets are closed.

Compact subsets are finite since they are metrizable under the injection and an injective convergent sequence would contradict extremal disconnectedness by separating alternate terms in disjoint open unions. The map f on X² adding the underlying Cantor coordinates is onto. The disjoint cozero sets have disjoint clopen closures and so admit disjoint zero sets.

Take the family of subsets A with f[A²] contained in a Borel set of Haar measure at most 1/2. It is closed under sequential lower limits since the image for the lower limit is contained in the lower limit of the Borel bounds, still of measure at most 1/2 by Fatou. Its open members form an ω-cover by taking small neighbourhoods of finitely many points using continuity on all their pairs and atomlessness. The family omits X, witnessing failure of δ. This conditional construction does not settle existence without CH or give a model of nonexistence.

Related arguments include [D006](compact-covers.md#d006), [D015](compact-covers.md#d015), [D016](category.md#d016), [D103](omega-selection.md#d103).

### D119

**Partial result or failed approach.**

**Required**  [Hurewicz](../../../content/properties/hurewicz.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Strongly KC](../../../content/properties/strongly-kc.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Ultraparacompact](../../../content/properties/ultraparacompact.md)

The partition condition implies normality, and strong KC gives T₁. In fact every countably compact subspace is finite: deleting a nonisolated point leaves countable compactness, since a sequence whose only cluster point there was the deleted point would have to converge to it, contrary to sequential discreteness.

This contradicts strong KC for the deletion. Hurewicz implies Lindelöf, so a clopen base would give ultraparacompactness by disjointizing a countable clopen refinement. I cannot decide whether a nonzero-dimensional Lindelöf example with the stated partition and selection properties can avoid all infinite countably compact subspaces.

### E008

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Lindelöf deleted square](../../../content/properties/lindelof-deleted-square.md) · [Second category](../../../content/properties/second-category.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [Has an isolated point](../../../content/properties/has-isolated-point.md)

The deleted square gives a separable metric compression: separate each pair by a real function, take the corresponding open sets of pairs with unequal values and choose a countable subcover. This would force first countability on compact subsets and hence finiteness of every compact subset. One can destroy convergent sequences on Cantor space by keeping at each point only ultrafilter-large sets of its successive clopen shells as basic punctured neighbourhoods.

I cannot show hereditary normality or the Lindelöf property of the deleted square for such a refinement, and the compression alone does not imply first countability.

### E014

**Partial result or failed approach.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Dieudonné complete](../../../content/properties/dieudonne-complete.md) · [F-space](../../../content/properties/f-space.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

**Excluded**  [Ultraparacompact](../../../content/properties/ultraparacompact.md)

A compatible uniformity gives complete regularity, so every open set has a dense cozero subset. Indeed take a maximal disjoint family of nonempty cozero sets in it, countable by ccc, and take their union using a bounded weighted sum. Consequently disjoint opens have disjoint closures by the F-space property, and the space is extremally disconnected with a clopen base.

Were it Lindelöf one could refine by countably many clopen sets and disjointify. Completeness alone does not turn the countable dense refinements into covers. In trying to use the diagonal square-root axiom I obtain that sufficiently small pairs for a refined relation lie together in a cover member, but the member may vary with the pair. I cannot get a countable subcover or a complete non-Lindelöf example satisfying that axiom.

### E019

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Pseudonormal](../../../content/properties/pseudonormal.md) · [Strongly KC](../../../content/properties/strongly-kc.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Ultraparacompact](../../../content/properties/ultraparacompact.md)

Strongly KC gives T1, and pseudonormality then gives regularity. In a Tychonoff candidate the F condition and countable spread would force extremal disconnectedness: each open set has a countable disjoint family of cozero subsets dense in it by ccc and maximality, whose union is cozero. Thus disjoint opens have disjoint closures. A Lindelöf example of this type would be ultraparacompact by disjointifying a countable clopen refinement. I did not find a non-Lindelöf example retaining countable spread and the strong KC test, or a way to rule one out without extra hypotheses.

### E029

**Partial result or failed approach.**

**Required**  [Countable tightness](../../../content/properties/countable-tightness.md) · [Dieudonné complete](../../../content/properties/dieudonne-complete.md) · [F-space](../../../content/properties/f-space.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

**Excluded**  [Ultraparacompact](../../../content/properties/ultraparacompact.md)

In the separated case countable tightness forces an F-space to be extremally disconnected. For a cozero U and a point in its closure also adherent to the open exterior, take a countable subset of the exterior accumulating there, cover that subset by a countable union of cozeros inside the exterior, and contradict the F condition.

Thus cozero closures are clopen. The same countable witness argument applied to any open set gives open closure. This would give the required disjoint refinements for countable covers. I could not derive disjoint refinements of arbitrary covers from uniform completeness and the diagonal square-root condition.

### E036

**Partial result or failed approach.**

**Required**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

**Excluded**  [Strongly paracompact](../../../content/properties/strongly-paracompact.md)

Sequential discreteness gives T1. The diagonal condition separates disjoint closed sets by taking R to forbid pairs between them in either direction and symmetrizing its square root, so there is normality. Countable π-weight gives separability. A Lindelöf regular example would be strongly paracompact by the star-finite refinement theorem for regular Lindelöf spaces. I did not produce a separable non-Lindelöf example meeting the diagonal requirement while eliminating all nonconstant convergent sequences.

### E089

**Partial result or failed approach.**

**Required**  [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Fully normal](../../../content/properties/fully-normal.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md)

**Excluded**  [Dense set of isolated points](../../../content/properties/dense-isolated-points.md)

Point-star refinement and T1 give Hausdorff separation by applying them to the cover by complements of each of two different singletons. Hereditary paracompactness therefore gives hereditary collectionwise normality. There can be no infinite compact subspace. From one choose points d_n in disjoint open sets U_n, using regularity and an accumulation point.

For each index set A, the closure of the union of the U_n with n in A is clopen. Taking accumulation points p_A of the corresponding d_n for an uncountable almost disjoint family of infinite index sets gives an uncountable closed discrete family in the subspace of the d_n and p_A, since the indicated clopens isolate the p_A among themselves.

This contradicts collectionwise normality of that separable subspace. I cannot conclude the desired isolated-point density from this. A strong Choquet strategy can supply branch intersections of shrinking open sets without giving compactness of their union, and arbitrary choices of points in those intersections need not make a compact set.

### E098

**Partial result or failed approach.** See the [longer treatment](../studies/strong-kc.md).

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Completely normal](../../../content/properties/completely-normal.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Ultraparacompact](../../../content/properties/ultraparacompact.md)

**Earlier argument**

Strong KC gives T1, hence complete normality gives regular Hausdorff separation. A maximal disjoint family of nonempty cozero sets inside an open set is countable by ccc and has dense union there. That union is cozero, so basic disconnection makes the closure of the original open set open. Thus the space is extremally disconnected.

Moreover separated sets have disjoint closures by first separating with open sets, which gives extremal disconnectedness in every subspace. Lindelöfness would yield ultraparacompactness by disjointifying a countable clopen refinement. I do not know how to deduce Lindelöfness from hereditary separation and strong KC. In particular the ccc only gives a countable dense union and does not directly control the remaining closed nowhere dense subspace.

### E102

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Has countable $\pi$-character](../../../content/properties/countable-pi-character.md) · [k-Rothberger](../../../content/properties/k-rothberger.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Has countable $\pi$-weight](../../../content/properties/countable-pi-weight.md)

Complete normal Hausdorffness and zero-set separation rule out convergent injective sequences by using alternating cozero unions around a subsequence. k-Rothberger gives Lindelöfness by the finite-union cover argument. Local countable π-bases do not themselves provide open neighbourhoods with countable π-weight, so a Lindelöf reduction of those local families is unavailable. An uncountable discrete set with one uniform ultrafilter point also fails Lindelöfness because some ultrafilter member misses uncountably many isolated points. I cannot produce the required local-to-global π-base gap.

### E109

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Ultraparacompact](../../../content/properties/ultraparacompact.md)

The diagonal square-root requirement implies normality. For disjoint closed sets use the union of the squares of their two open complements, and take a symmetric open diagonal subrelation of a square root. Its images of the two closed sets are disjoint open expansions. With T2 this gives complete regularity.

By ccc every open set contains a dense cozero set, using the union of a maximal disjoint family of nonempty cozero sets inside it. Basic disconnection then gives extremal disconnectedness and a clopen base. Lindelöfness would suffice to disjointify countable clopen refinements. I cannot strengthen the diagonal condition to achieve this for arbitrary covers. A relation made of the squares of cover members may even be the entire square for an increasing cover lacking a countable subcover.

### E111

**Partial result or failed approach.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md)

**Excluded**  [$G_\delta$ points](../../../content/properties/gdelta-points.md)

Closing countable sets gives T1 and hence regular Hausdorff separation from complete normality. A point failing to be G-delta forces its punctured complement to be non-Lindelöf, by covering that complement with open sets whose closures miss the point. As every countable subset is closed discrete, a right-separated sequence of length omega-one in the punctured space can then be made discrete simply by deleting earlier points from each isolating neighbourhood.

Complete normality allows disjoint open expansions of the two parts of any partition of this discrete set. If one had simultaneous disjoint expansions of all singletons, ccc would give a contradiction, but that is a collectionwise requirement. I do not see how to obtain it here or keep hereditary normality when adding such a point to a ccc space.

### E118

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Hereditarily separable](../../../content/properties/hereditarily-separable.md) · [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md) · [Sequentially compact](../../../content/properties/sequentially-compact.md)

**Excluded**  [Pseudometrizable](../../../content/properties/pseudometrizable.md)

Sequential compactness gives countable compactness. In the Hausdorff case injective paths are arcs, so the local condition is local arc connectedness. The split interval provides hereditary separability, compactness and failure of metrizability but has no nontrivial arcs. The lexicographic square supplies connected order intervals but has uncountably many disjoint open vertical intervals. I cannot obtain a locally arc connected version retaining hereditary separability and hereditary normality or prove a metrization theorem under these assumptions.

### F021

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Normal Hausdorff](../../../content/properties/normal-hausdorff.md)

**Excluded**  [Subparacompact](../../../content/properties/subparacompact.md)

The countable space of discrete integers and one free ultrafilter point is extremally disconnected, normal and countably tight but has the covering property. Extending this to a family of isolated ultrafilter points over the same countable core does not by itself solve the problem: if those points form a closed discrete remainder, choose one refining neighbourhood per remainder point and avoid successively the first n integers, adding isolated singletons.

This gives the required one-member stage at every point. A construction with many successive accumulation levels must also preserve normality; I do not have that step.

### F024

**Partial result or failed approach.**

**Required**  [Anticompact](../../../content/properties/anticompact.md) · [$G_\delta$ points](../../../content/properties/gdelta-points.md) · [k-Menger](../../../content/properties/k-menger.md) · [Regular](../../../content/properties/regular.md)

**Excluded**  [Completely normal](../../../content/properties/completely-normal.md)

For an anticompact space the k-covers are precisely ω-covers. Applying the constant sequence test to the family of finite unions of a cover gives Lindelöfness, so regularity and T₁ force normality. Failure of complete normality must occur in a subspace. I tried a duplicate over a large Lindelöf weak P-space with Gδ points to introduce an uncountable discrete layer. I could not prove finite-power Lindelöfness, needed even for the constant ω-cover test, nor exhibit a nonnormal subspace with the needed selections.

### F039

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Locally has a countable network](../../../content/properties/locally-countable-network.md) · [F-space in the zero-set sense](../../../content/properties/zero-set-f-space.md)

**Excluded**  [Ultraparacompact](../../../content/properties/ultraparacompact.md)

There is a useful local reduction. Take a closed neighborhood Y with a countable network. It inherits the F property by Tietze applied to a bounded real function with prescribed positive and negative cozero sets. A countable family of continuous real functions separates the points of Y: Y² minus the diagonal has a countable network and is Lindelöf, so take a countable subcover of the opens on which some function separates the pair.

Use the corresponding coarser metric. Except for countably many points, no point x is metrically isolated in any network member containing it. At such x split the punctured metric distances into countably many annuli tending to zero. For each network member containing x choose a sequence tending metrically to x, thinning all these sequences by a diagonal choice of distinct distance bands colored alternately so both colors occur arbitrarily close in each member.

More explicitly, at successive steps take points in the prescribed network member with distance smaller than half the previous positive distance and put tiny disjoint open intervals around these distances. Repeat each member in both colors. The inverse images of the two unions of intervals are disjoint cozero sets both accumulating at x, impossible. Thus Y is countable. Local countability and local clopen bases follow, since a countable regular T₁ space is zero-dimensional. I cannot pass from local countability to disjoint open refinements of arbitrary covers in the absence of global Lindelöfness.

### F043

**Partial result or failed approach.**

**Required**  [Countable spread](../../../content/properties/countable-spread.md) · [Cut-point space](../../../content/properties/cut-point-space.md) · [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md)

**Excluded**  [Fully normal](../../../content/properties/fully-normal.md)

In a connected normal space a cut point p must be closed. For a separation of the punctured space, its two open lifts must either both omit p or both contain it, since otherwise they separate X. In the second case the sides are disjoint closed sets, and open supersets of either side avoiding the other must contain p by connectedness, contradicting normality.

Thus all points here are closed. Ordered cut-point spaces with countable spread are poor candidates since ccc bounds both cofinalities in every interval, leading to Lindelöf covers. I lack either an argument extending this to general cut-point spaces or a nonparacompact completely separated example of countable spread.

### F048

**Partial result or failed approach.**

**Required**  [Completely normal](../../../content/properties/completely-normal.md) · [Powerfully Lindelöf](../../../content/properties/powerfully-lindelof.md) · [Strongly Choquet](../../../content/properties/strongly-choquet.md) · [Strongly KC](../../../content/properties/strongly-kc.md)

**Excluded**  [Dense set of isolated points](../../../content/properties/dense-isolated-points.md) · [Has a nontrivial convergent sequence](../../../content/properties/has-nontrivial-convergent-sequence.md)

Strong KC implies T₁ and in the absence of injective convergent sequences every convergent sequence is eventually constant. Deleting a point p from any countably compact subspace C leaves a countably compact space, since otherwise a sequence without any remaining cluster would converge to p, by countable compactness applied outside each neighbourhood of p.

Strong KC therefore forces C discrete and hence finite. The power condition implies Lindelöfness. In a nonempty open patch without isolated points, the strong Choquet strategy gives a binary splitting tree of nested disjoint open choices with every branch realized. I cannot ensure that selecting one point from each branch produces an infinite compact subset. A branch intersection need not be a singleton or a neighbourhood, so the tree alone does not contradict the hypotheses.

### F068

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Has a dispersion point](../../../content/properties/has-dispersion-point.md)

**Excluded**  [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

The standard planar dispersion-point fan is metrizable and so satisfies the unwanted diagonal square-root condition. More generally a Lindelöf regular Hausdorff example would be paracompact, giving open star refinements and hence the diagonal property. A possible obstruction would be an uncountable closed discrete set, since the diagonal property forces disjoint neighbourhoods of such points, contradicting ccc. Constructing this while retaining complete normality and connectedness through a single point is the gap; simply making uncountably many distinct arms open would destroy ccc.

### F076

**Partial result or failed approach.**

**Required**  [Basically disconnected](../../../content/properties/basically-disconnected.md) · [Countable extent](../../../content/properties/countable-extent.md) · [Countable tightness](../../../content/properties/countable-tightness.md) · [Tychonoff](../../../content/properties/tychonoff-space.md)

**Excluded**  [Ultranormal](../../../content/properties/ultranormal.md)

In a Tychonoff basically disconnected space the clopen sets form a base by taking closures of small cozero neighbourhoods. If Lindelöf this gives ultranormality by a countable clopen refinement of a binary open cover followed by successive differences. Thus a witness needs countable extent but failure of Lindelöfness.

A one-point construction with discrete remainder fails. Countable tightness at the added nonisolated point gives a countable discrete set accumulating there. Its singletons are clopen, so its closure is open by basic disconnectedness, giving a countable neighbourhood and leaving at most countably many points by countable extent. I have no construction or reduction handling more than one layer of accumulation.

### F098

**Partial result or failed approach.**

**Required**  [Locally has a countable network](../../../content/properties/locally-countable-network.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

**Excluded**  [Strongly paracompact](../../../content/properties/strongly-paracompact.md)

A countable network in a sequentially discrete space makes it countable: codes by the containing network members in Cantor space are injective by T₁, and convergence of distinct codes to a code gives convergence of the represented points. Hence X must be locally countable. The diagonal condition gives a compatible uniformity by repeatedly extracting symmetric square roots of each neighbourhood of the diagonal; since sequential discreteness gives T₁ this is Hausdorff.

If X were paracompact a locally finite cover by countable opens would have countable intersection components, giving a clopen sum of Lindelöf regular spaces and thus strong paracompactness. The ordinal example avoiding paracompactness has convergent sequences. I do not know whether sequential discreteness prevents the obstruction in a locally countable space with this uniformity.

### F105

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable dense homogeneous](../../../content/properties/countable-dense-homogeneous.md) · [Countably compact](../../../content/properties/countably-compact.md) · [Rationally acyclic](../../../content/properties/rationally-acyclic.md)

**Excluded**  [Second countable](../../../content/properties/second-countable.md)

Rational acyclicity forces path connectedness. The usual long-line construction has uncountably many disjoint open intervals. Nonseparable ordered continua with ccc would make countable dense homogeneity vacuous but path connectedness forces each interval between points to be separable as it lies in a path image.

Taking a cone to obtain contractibility introduces a distinguished apex in many standard examples, which is incompatible with countable dense homogeneity in a crowded separable space: dense countable sets could respectively include and omit that point. I cannot arrange hereditary normality, ccc and the required symmetry simultaneously.

### F113

**Partial result or failed approach.**

**Required**  [Collectionwise normal](../../../content/properties/collectionwise-normal.md) · [ω-bounded](../../../content/properties/omega-bounded.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md)

**Excluded**  [CGWH](../../../content/properties/cgwh.md)

Sequential discreteness gives T₁ and collectionwise normality then gives Hausdorffness, so weak Hausdorffness is automatic. With ω-boundedness the countably tight case would be compactly generated: every closure point would be witnessed inside a compact closure of a countable subset. Thus uncountable tightness is needed.

Compact extremally disconnected examples have no nontrivial convergent sequences but pass the compact generation test by identity. The subspace of βD consisting of ultrafilters carried by countable subsets of a large discrete D is ω-bounded, but is locally compact since each such support gives a clopen compact neighborhood. I cannot adjoin points to break compact generation while proving collectionwise normality.

### F117

**Partial result or failed approach.**

**Required**  [Hereditarily collectionwise normal](../../../content/properties/hereditarily-collectionwise-normal.md) · [Sequentially discrete](../../../content/properties/sequentially-discrete.md) · [Sequentially pseudocompact](../../../content/properties/sequentially-pseudocompact.md)

**Excluded**  [Locally separable](../../../content/properties/locally-separable.md)

Sequential discreteness gives T₁ and hereditary collectionwise normality gives normal Hausdorffness. An infinite closed discrete set could be expanded to disjoint open neighbourhoods and shrunk so the family is locally finite, by normality separating the set from the complement of their union. Such a sequence of opens contradicts sequential pseudocompactness.

Thus the space must be countably compact. Also there can be only finitely many isolated points, since their singleton opens would otherwise give a convergent subsequence. I cannot convert the eventual intersection of every neighbourhood with chosen open sets into convergence of actual selected points when the sets live in nonseparable neighbourhoods.

### F119

**Partial result or failed approach.**

**Required**  [Limit point compact](../../../content/properties/limit-point-compact.md) · [Perfectly normal](../../../content/properties/perfectly-normal.md) · [Small diagonal](../../../content/properties/small-diagonal.md)

**Excluded**  [Strongly collectionwise normal](../../../content/properties/strongly-collectionwise-normal.md)

Perfect normality makes singleton closures unions of indistinguishable points with no strict specialization, since a closed set is an intersection of opens. Small diagonal allows only countably many distinct indistinguishable pairs. The Hausdorff quotient is perfectly normal and countably compact, hence first countable by shrinking the Gδ at each point and applying countable compactness to the closed complements of neighbourhoods.

A compact quotient would give the required diagonal square roots by finite refinements, pulling back to X. I cannot establish compactness from small diagonal or build the square roots directly for the potentially noncompact countably compact quotient.

### O033

**Partial result or failed approach.**

**Required**  [Countable chain condition](../../../content/properties/countable-chain-condition.md) · [Countable sets are closed](../../../content/properties/countable-sets-closed.md) · [Weakly infinite-dimensional](../../../content/properties/weakly-infinite-dimensional.md)

**Excluded**  [Has a closed discrete subset of cardinality $\mathfrak{c}$](../../../content/properties/closed-discrete-continuum.md) · [Ultraparacompact](../../../content/properties/ultraparacompact.md)

Countable closedness and the partition condition give normal Hausdorffness by using a constant sequence of pairs. A Lindelöf example smaller than continuum would be ultraparacompact, since continuous separating functions omit intermediate levels and give clopen refinements. My zero-dimensional hereditary Lindelöf weak P-space thus fails to help. The density topology gives ccc and countable closedness but has continuum-sized closed discrete null sets and lacks normality. I cannot combine the cardinal restriction and the partition property with failure of ultraparacompactness.

### O105

**Partial result or failed approach.**

**Required**  [Completely normal Hausdorff](../../../content/properties/completely-normal-hausdorff.md) · [Countable spread](../../../content/properties/countable-spread.md) · [Dimension at most one](../../../content/properties/dim-at-most-one.md) · [Locally injectively path connected](../../../content/properties/locally-injectively-path-connected.md)

**Excluded**  [Separable](../../../content/properties/separable.md)

The open path components must be countably many by countable spread. Moreover if the space were locally separable it would be separable: a maximal disjoint family of separable opens is countable and its union would be dense. Thus a witness needs points with no separable neighbourhood despite the local injective paths.

Ordinary nonseparable ordered continua do not work, since an injective path between two ordered points contains the order interval and has separable metrizable compact image, forcing local separability under the stated local hypothesis. I did not obtain a similar argument for arbitrary hereditarily normal spaces of covering dimension at most one, or a branching construction preserving countable spread.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
