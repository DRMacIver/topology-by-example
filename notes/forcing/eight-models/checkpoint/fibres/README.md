# Countable supports and positivity of Borel sections

This parcel of PR #1776 is in `lean/TopologyByExample/Wip/CaptureFibres`.
The unary, block, Fubini and initial-data modules passed targeted
`lake build --wfail` at 01:30 UTC. The positive guide is a separate stage.

## Unary sections

Work over a transitive model V. All countable sets, including unions of
countably many of them, must be internal to V. For a relation A on Xⁿ⁺¹,
call a section large if for every internal countable D ⊆ X it contains
a final entry outside D. The prefix can have repetitions. This condition
is expressed using `Same n` and the last coordinate. A support for A is
a countable H ⊆ X such that a tuple in A whose final entry avoids H and
differs from every earlier entry has a large section. `FreshSections V X`
asks for such a support for every Borel relation and every finite n.
In contrast, `Found` merely finds a possibly different witness in H or
on a diagonal. It would be incorrect to negate `Found` as a freshness test.

For the Jensen construction, represent A by a countable union of
rectangles on distinct tuples outside the countable initial segment H.
Given a tuple with distinct prefix avoiding H and fresh last entry, one
rectangle contains it. Keep that rectangle and that prefix. To avoid D in
the last slot, choose a point of its last factor outside H ∪ D and the
range of the entire old tuple. This is possible by `Construction.fresh`.
The new tuple is still distinct and late, so it lies in A. This also
handles n = 0 when the prefix is empty.

Induct on n. If a prefix is exceptional, compress it to a shorter tuple
by deleting one repetition or one early constant. The smaller tuple uses
only entries in the old prefix. Extend the substitution across the final
slot by the identity and pull A back along that readable map. There are
only countably many substitutions. The support predicate is definable
in V. Use `witness_union` in V to cover all supports given by induction,
and add their union to H. A witness avoiding this enlarged support and
the original prefix is fresh in the shorter problem. The arbitrarily late
replacements there map back to A with the same prefix and last entry as
required. This argument does not extrapolate the rectangle representation
to exceptional tuples.

## Block sections and Fubini

Now assume `Sections V X`, `FreshSections V X` and X ⊆ ω^ω in V.
At arity m ≤ n, keep a prefix x of length m and treat slots m through
n−1 as the fibre. A tuple is fresh in those slots over D if each of
their entries avoids D and differs from every other entry in the whole
tuple. Prefix entries need not be distinct. Say the fibre is positive
at x if for every countable D ⊆ X a tuple in A agrees with x on m and
is fresh in those slots over D. The extra demand of avoiding the
parameters is harmless because their range is finite.

For the unary step, positivity is equivalent to having a witness outside
the uniform support and the prefix. One direction uses freshness and the
other tests the section against the union of the support and the range of
the prefix. This restricted test is Borel by countable Boolean operations
and Borel equality of reals. Therefore the large-section predicate is Borel,
by `CaptureFrame.project_one` using ordinary sections.

Induct on n ≥ m. At n = m, positivity on prefixes is membership, with empty
support. In the successor case use the Borel test B of large last sections
and its unary support H. Positivity in the whole block is equivalent to
positivity for B on the shorter block. Indeed for a given D first use a
whole witness avoiding D ∪ H, then restrict it to n. Conversely a witness
for B over D extends by a last entry avoiding D and the range of this
shorter tuple. Both arguments preserve the given prefix. Borelness follows
by induction and the union of H with the support obtained for B works as
a uniform support in the whole block.

Joint positivity gives a positive family of positive sections by taking
a joint tuple avoiding the prescribed D and the uniform support and then
restricting to the prefix. Conversely a fresh prefix with positive fibre
extends to a fresh joint tuple over D. This includes both nullary cases.

For a relation R on Xᵐ × Xⁿ, pull it back to Xᵐ⁺ⁿ by the two coordinate
projections. They are Borel substitutions, and concatenating finite
sequences gives a preimage of every pair. The suffix is fresh over D in the
joint tuple iff its entries are distinct and avoid D and the prefix range.
Hence block positivity agrees with `CaptureTraces.Positive` on the actual
suffix fibre. Joint positivity amounts to finding, over each D, two fresh
tuples with disjoint ranges satisfying R. This condition is symmetric under
interchange of the two blocks. The two orders of successive positivity are
therefore equivalent when R is jointly Borel. Neither order assumes any
uniform choice of witnesses across uncountably many sections.

## Positive initial requests for a guide

Let B be a Borel set of n-tuples and R a jointly Borel relation on
Xᵐ × Xⁿ. Assume that R restricted to B is jointly positive. We want one
z ∈ B and a positive Borel set of x such that every finite list of active
requests B ∩ R(x,−) has positive intersection. The entries of these x
may overlap with one another.

Inside V, index patterns by finite sequences H of functions m → ω.
These constitute a single countable set. For each finite arity p, take
those H whose entries α all map m into p. Consider the test on Xᵖ × Xⁿ

    z ∈ B and ∀ α in the range of H, R(t ∘ α, z).

It is jointly Borel since selecting coordinates is a Borel substitution
and all its conjuncts are indexed by the range of an internal finite
sequence. Obtain a uniform support for the z-sections as above. The
support criterion is first-order in H and p. Indeed the restriction of
R to its domain is first-order by writing each pair as the image of a
tuple in the internal Borel pullback of R under the split. Countable
choice twice inside V gives one countable D containing supports for all
p and H. Invalid patterns impose no requirement.

Conversely, it suffices to test this single Borel pullback. Any pair of
substitutions with common input combines to a tuple in the joint power by
internal choice, and the coordinates of that tuple are Borel because the
two original families of coordinates are. Thus Borelness of an internal
set of pairs is first-order. Countable unions and intersections of
definable families are tested after any substitution. Finite intersections
need no definability assumption. Composition of substitutions then gives
the same Borel test for positive finite intersections after arbitrary
substitutions of the free variables.

By Fubini there is a z ∈ B fresh over D such that R(−,z) is positive.
Remove the x whose range meets that of z. This gives a Borel positive
set of active requests. For any list x₀,…,xₕ₋₁ of these tuples let t be
the flattened list of all h·m entries and H the list of the h coordinate
selections recovering the xᵢ from t. The chosen z avoids t and D, so
the displayed section is positive. This is exactly the desired finite
intersection. For the empty list the same argument gives positivity of B.
The flattening uses a bijection with Fin (h·m), including when m or h is
zero. No distinctness condition on t is introduced.
For the family indexed by all parameters, request the entire B outside
the active set. Replace each inactive parameter in a finite list by one
fixed active parameter to see that the intersection remains positive.

## Integration

`SectionProperty.lean` replaces `CaptureTraces/SectionProperty.lean`.
Its generic induction handles ordinary and fresh sections.
`Parameters.lean` allows the new modules to compile while the canonical
module is unchanged. Do **not** promote it.
`Product.lean` is an edited copy of `CaptureFrame/Product.lean` exposing
both coordinate laws via `TupleSplit` and naming the input to
`project_product` as `BorelPair`. The original `split_inputs` interface
is provided by a specialization.

Move `Fresh`, `Initial`, `Last`, `Blocks`, `Split`, `Fubini` and `Relations` to
`Forcing/CaptureFibres/`. In all seven modules replace imports as follows.

* `Wip.CaptureFibres.Parameters` becomes `Forcing.CaptureTraces.SectionProperty`
* `Wip.CaptureFibres.Product` becomes `Forcing.CaptureFrame.Product`
* Other `Wip.CaptureFibres` imports become `Forcing.CaptureFibres`

Import endpoints `Initial`, `Fubini`, and `Relations`. The latter two can be
replaced by `Conjunction` or a later guide module once ready.

Authored by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
