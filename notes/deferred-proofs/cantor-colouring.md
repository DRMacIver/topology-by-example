# Two-colouring every Hausdorff space under constructibility

Weiss's C1 and C2 ask for regular T₁ and metrizable spaces respectively in
which every countable colouring has a monochromatic copy of Cantor space.
The common negative consistency argument is now checked for TBE-OP-0520
and TBE-OP-0727. The positive direction of C1 in Shelah, *On Arhangelskii's
problem*, [Conclusion 2.4](https://arxiv.org/abs/math/9906025), assumes the
consistency of a supercompact cardinal. It is separate from these proofs.
For the attribution to Weiss and a stronger result assuming no inner model
with a measurable cardinal see Shelah and Verner, *Ramsey partitions of metric spaces*,
[page 2](https://arxiv.org/abs/2210.12836). We prove the constructibility
case, using the existing certificate for the axiom of constructibility.

## The cardinal step

The target in `Theorems/CantorColouring` is a single colouring by two
colours that is nonconstant on every embedded Cantor set. In size at most
the continuum the restrictions to a countable dense set determine the
embeddings, so there are at most continuum many to split by recursion.
For larger spaces consider a counterexample of least cardinality λ.

Suppose an increasing family covers the space. For any uncountable subset
of a cut, ask for an uncountable subfamily such that the sequential closure
of every countable part stays in that cut. Ask the analogous question of
the union of the strictly earlier cuts and of the whole space, with each
closure landing in a single cut of the corresponding union. On a Cantor
copy, take a countable dense subset of the preimage of the uncountable
subfamily. Its closure is uncountable and its image lies in one cut.
Consequently some cut has uncountable trace. At the first such cut the
earlier union has countable trace. Removing that countable set from an
uncountable closed subset of the trace leaves a copy of Cantor space by
the perfect set theorem. Thus it suffices to colour successive differences
individually, provided they each have size less than λ.

Sequentially closed hulls of bounded sets give such cuts if smaller
cardinals have countable powers below λ. At the first jump in countable
power there must therefore be a singular cardinal μ of countable
cofinality strictly between the continuum and λ with λ ≤ μ^ℵ₀.
This already rules out all Hausdorff witnesses through ℵ_ω in ZFC.
Under GCH, λ = μ⁺ and every smaller cardinal than μ has countable
power at most μ.

## A sufficient covering principle

For every assignment F taking subsets of μ⁺ to ordinals below μ⁺, ask
for a club of cuts α such that either α has countable cofinality or a
cofinal set S in α satisfies the following. Each countable part of S
is contained in some V of size less than μ with F(V) < α. This is
`WeakApproach`. There is no coherence requirement on the choices of S.

Enumerate the space in order type μ⁺. Cover each initial segment indexed
by δ by countably many sets E(δ,n), with a uniform size bound below μ
for each fixed n. For small V, choose F(V) bounding all ranks of sequential
limits from the union of E(δ,n) over δ in V, for every n. The cardinal
arithmetic gives this bound. At α, one column indexed by S meets the
given uncountable set in uncountably many points. A countable selection
uses only countably many ordinals of S, so all its limits fall below α.
Closure under the singleton bounds handles countable cofinality.
The preceding cut argument now applies.

## Constructible sets and the hierarchy of records

The proof of the covering principle is in `Theorems/Approachability`.
The following are entry points for reusing its components.

* `SmallStage` and `SmallPairs` apply condensation to a transitive set of
  size at most μ. Its elements are fixed by the collapse and occur in
  L at stages below μ⁺. For a graph of ordinal pairs one need only add the
  singletons, doubletons and ordered pairs to a suitable ordinal, then
  include the graph. This gives arbitrary surjections from μ onto each
  larger ordinal below μ⁺.
* `Representation` realises the ordinary constructible hierarchy inside
  a well-order of records. Each record has ordinal coordinates, a tag
  and a dual interpretation as a set and a test on finite words. The tests
  admit countable disjunctions. The tags can be ordered with countable
  initial segments by CH. The first tag at a level marks its ordinal.
  `PairQuery` and `Enumeration` read the surjections by single tests.
* `Diagonal` assigns a distinct ordinal below μ to each record below
  α, then reverses that record's answer on its marker. Hence some
  relation on the fixed base through the marker of μ is missing below
  α but becomes definable later. Take the first such stage γ ≥ α.
  `StageSystem` converts the gap into failure of definability on any
  bounded part of the structure below γ.
* `Condensation` compresses the ordinal support of a witness-closed
  substructure to an initial interval. For each selected level, its
  earlier part is elementary for the tests. This preserves the atomic
  predicates, including membership and the answer predicate. A collapse
  of smaller height gives bounded definitions. At full height the
  collapsed structure is another copy of the original one. If γ > α,
  include the marker of α among the parameters. A downward move of α
  would give a code for a surjection onto its image from below α.
  Pulling back the code forces all earlier markers into the support
  by elementarity and uniqueness. Thus α is fixed. In both full-height
  cases the substructure reads ordinals cofinally in α. See `FixedCut`
  and `StageReturn`.
* `Descent` reduces the generating interval of this substructure to
  the fixed base, with finitely many additional parameters. First choose
  a failing formula with its proper subformulas locally coded. Close
  under least witnesses for the resulting countable family of tests.
  Finite computations of those witnesses are called sketches. Use the
  least cut where a formula or a primitive relation on computed outputs
  lacks a bounded definition. The hull generated up to this cut cannot
  collapse to a smaller height, since the failure would then have a
  bounded definition. If the cut exceeds the base, use computations
  on the strictly shorter interval as coordinates. The primitive
  relations in this presentation are locally coded by minimality.
  The gap and the collapse alternative pass to the shorter presentation.
  Well-founded induction therefore gives cofinal readings on a hull
  generated from the base.
* `CofinalRun`, `ComputedGraph` and `Control` extract small covers.
  The base tuples are a countable union of sets of size less than μ.
  At uncountable cofinality, fix one such set, one computation and one
  reading giving cofinal outputs. Bound all intermediate values. If
  their bounds have countable cofinality one bounded piece is already
  cofinal. Otherwise every countable selection fits into one bounded
  piece. For a countable selection choose δ below α above its outputs.
  Compare the bounded computation to the fixed surjection onto δ.
  The resulting graph test has a code below α by minimality of γ.
  Decoding on the small input set covers the selection and still has
  size less than μ because the computation and reading are functional.
* `Club` chooses α closed under the numbering codes and F applied to
  every such decoded set. `Constructible` concludes the covering
  principle. `CantorColouring.of_constructible` combines it with GCH.

The solution module `OpenProblems/Resolved/WeissCantor` applies this to
the original two questions. All 125 modules in the two directories and
the solution were built with warnings as errors and passed the environment
linters. The award checker verified both negative implications against the
catalogue and the existing constructibility certificate.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
