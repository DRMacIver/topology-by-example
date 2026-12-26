# Cone guide interface

My planned conclusion is a ground-model family U, with

* U ∈ V and U ⊆ C.poset.P, upward closed among conditions, containing
  C.base and closed under intersections.
* For each A ∈ borel V X n with A ⊆ C.base, either A ∈ U or
  C.base ∖ A ∈ U.
* For any m ∈ ω and R with BorelPair V X m n R, the predicate
  x ↦ Capture.Trace.Large U (R x) is a Test V X m.
* Given a distinguished jointly positive R restricted to the cone,
  the set of those x is positive.
* The exact discrepancy conclusion for any old array T z a x. Here
  z is a letter in C.base, a is an element of H, x is a parameter in
  tuples V X m. For each a ∈ H, (x,z) ↦ T z a x must be BorelPair.
  Require Definable3 V T, and at most one selected y in each column j
  at each (x,z), with a = pair j y. For every admissible budget c
  and alphabet H in M, obtain a list L with Slim V Y c L and
  CaptureBranch.Catches (tuples V X m) H T U L. This is exactly
  ∀ x ∈ tuples V X m, Large U (fun z ↦ ∀ a ∈ H, T z a x →
  a ∈ L ∨ Large U (fun w ↦ T w a x)).

For the interaction with reading arrays, one can already take
T z a x to mean ∃ v ∈ tuples V X (zfNat (k+l)), apply s.fst v = x ∧
apply s.snd v = z ∧ a ∈ apply W v, given a TupleSplit s and joint
Words W. I can prove this bridge. If you supply the reading relation
directly, it is convenient to have T z a x := pair x z ∈ apply f a
for one internal f. Nothing stronger about the actual generics is needed
provided there is one such f or W for all generics, with

    ∀ G, ∀ hg : IsGeneric C.poset G, Valid G →
      ∀ x ∈ tuples V X m, ∀ a ∈ H,
        Happens (apply g a) G x ↔ ∀ᶠ z in C.filter hg, T z a x

where Valid G is any needed premise to handle a partially forced name.
The per-letter equivalence suffices. The important point is that T is
fixed before G is chosen. If the original array is forced valid at one,
the strengthened premise can be dropped, giving exactly C.Reading for
each a. For localizing in a single extension I need no extra machinery.
The guide refers to arbitrary old joint tests. If the only existing
statement is fixed-generic and your proof requires this restriction,
I can use C.read_family unconditionally and treat invalid parameters
separately in the guide application.

The internal guide proof uses Borel choice and a countable-cover lemma
for positive samples. See discrepancy.md. The resulting global decisions
on all configurations translate down to Borel pairs by JointTests.lean.

## Passing to words

Number each finite alphabet of a word injectively by the initial
segment witnessing its bound. For a fixed column and number there is
at most one letter with this number. The cell recording the value at
the parameter x and cone letter z therefore amounts to testing the
joint Borel relation for that single alphabet letter. Its graph is a
configuration test by Base.joint_test. Combine the cells by a countable
union over column and number. The definition collects all cells
internally since the given ternary predicate and the numbering are
definable. No countable enumeration of the cone alphabet is involved.
The matrix obtained is bounded and single-valued by the respective
properties of the numbering and the word. A list for this matrix
pulls back to a list of letters by inverse image in each column.
Injectivity of the numbering shows that every word entry missing this
list is a filter limit on the same selected set as for the matrix.
This last argument is identical to the countable-row argument, and can
be shared with branch guides.

For the existing countable-row clients, a graph on tuples and letters
is a configuration test by a countable union over the letters. Its
individual terms use the old tuple tests with the second coordinate
fixed. This supplies precisely the same hypothesis as the jointly
Borel test used on a cone, so all matrix coding and list pullback
arguments are shared by the fan, branch and cone cases.

For the cone filter use IsFilter C.poset U.toSet. A test of
configurations included in the cone alphabet is exactly a Borel subset
of the base, by reading on the identity chart and by tuple_borel.
Thus every selected test is a positive condition and intersections
in the test filter give directedness. Conversely upward closure among
conditions and decision of all Borel sets give the corresponding
filter on this algebra. Since the initial scheme consists of positive
answers on a positive set of x, the generated filter answers the
distinguished question positively.

## Planned Lean signatures

`PositiveCone.Guide (C : PositiveCone V X n) (U : ZFSet)` supplies
`.mem : U ∈ V`, `.filter : IsFilter C.poset U.toSet`,
`.decide : ∀ A ∈ borel V X n, A ⊆ C.base → A ∈ U ∨ C.base ∖ A ∈ U`,
and `.limits : ∀ m ∈ ZFSet.omega, ∀ R, BorelPair V X m n R →
Test V X m (fun t ↦ Large U (R t))`.

`C.Captures M U` directly applies to the three witnesses of
`C.read_array`. With `M ⊆ V`, `T` given as in read_array, apply
`hcapt m hm c hc Y H ha T hdef (fun _ ha ↦ (hread _ ha).joint) huniq`
to get `∃ L, Slim V Y c L ∧ ∀ t ∈ tuples V X m, Large U fun z ↦
∀ a ∈ H, T z a t → a ∈ L ∨ Large U (fun w ↦ T w a t)`. The second
component is definitionally `CaptureBranch.Catches (tuples V X m) H T U L`.
I will also wrap this into `C.read_guided` with the same premises as
`C.read_array`, retaining its first two components and returning
`∀ U, C.Captures M U → ∀ c, Budget M c → ∃ L, Slim V Y c L ∧ ...`
as the final component, so one T works for all guides.

Given the frame and sections, `C.guide_for` will prove
`∃ U, C.Guide U ∧ C.Captures M U ∧ Positive V X m
(ZFSet.sep (fun x ↦ Large U (R x)) (tuples V X m))` for any R
with joint positivity on C.base.

## Applying a guide to word names

Fix a guide U. For a jointly Borel R and parameter x, a condition in U
forces the event read by R iff R(x,−) holds on a member of U. Indeed,
the forward implication follows by choosing the decided side in U
and meeting its condition with the given one. A generic through this
meet would witness both R and its negation if the wrong side had been
chosen. Conversely a condition contained in the fibre forces the event
by reading on every generic through it. This also identifies guide
limits with the projected predicate used for Borel projection.

For a countable array read by T, let L be the discrepancy list for U.
At each parameter x pick p in U witnessing the discrepancy assertion.
When replacing L by D missing only finitely many letters of L, refine
p within U to decide each missing letter. On every generic through the
refinement, a true letter a outside D therefore has positive pure
answer in U. By the preceding equivalence it is forced by a condition
in U. This gives the local estimate needed by CaptureStep.matching.
The pattern is fixed before L is chosen, as already allowed throughout
the induction via CaptureWords.link_list. Different guides need not
share the same list.

## A panel of guides

It suffices to enumerate codes of schemes, not all trees of operations
producing Borel relations. The tests B of the frame already have an
injection into ω₁ by CH. Consider the property Good(U) of selecting a
filter on B restricted to the alphabet C.base, selecting only members
of C.poset.P, having measurable limits and satisfying the list property
for matrices on this alphabet. Using the ground classes of widths and
alphabet sizes this is a single formula in all extensions. We quantify
over the matrices by their test code in B.
For every η ∈ ω₁ choose U satisfying Good such that for each g ∈ B
numbered η, if some good filter answers every request of g positively,
then U does too. This is an internal choice by first-order separation
and choice. There is at most one such g, and a good default filter is
obtained from the top condition.

Every individual scheme Γ is completed to a test guide, so some index
answers all its requests, using the code of Γ in B. Consequently the
panel covers every condition and also supplies positive projections at
every arity. The choice argument itself only uses a definable predicate
on filters and an injection on B, and so is available for other families
of requirements. This approach does not require a new arity-by-arity
definability lemma for Borel pair tests.

## Pure answers and projection of readings

For a single parameter, even for an arbitrary open event, use its
Boolean value. The generic value has a representative which is a
Borel subset of the cone, by ccc. If its test is large in the guide,
a witnessing guide member forces the event. Otherwise a guide member
contained in the complement refutes it, since a generic through any
contrary condition would make the representative both true and false
eventually. This argument needs no joint Borel reading when the
parameter is fixed. For a Borel family the pure projection is Borel
by the joint reading and Guide.projected. If positivity of the family
is possible, its reading is jointly positive, and the panel gives an
index where the pure projection is positive by Guide.forces_iff.

## Choosing a single name

Fix names for the base of the cone and for its carrier. The arity may
vary across prefix generics. Let the frame be in the ground, with
ground sections. Its tests in any prefix extension are generated from
the old tests by Base.generated_extension, so there is a single name
for that set. The two sets of width codes are fixed in the ground and
the index set is the first uncountable ordinal of each extension. Thus
all parameters of the uniform panel predicate are represented by
names. Assuming the cone hypotheses in all extensions, the maximum
principle selects a single name W for a panel. Decode it pointwise by
panel_of. This step needs neither an arity-specific recursion on names
nor an assertion of ccc in the ground.

## Recovering the carrier

When the arity n has a name, a name for the carrier itself follows from
the names for n and the cone base. The formation of tuples is the
internal function-set operation. Composing uniform expressions for
cylinders and generated σ-algebras then gives a uniform expression for
the Borel sets on any power. Positivity also has a single formula.
Choose a name I for all the positive Borel sets included in the base
by these formulas. This applies even if the arity varies across
extensions. The conditions can be bounded in size by the frame tests
under CH, so the same constructions provide bound and enumeration
statements per guide if required.
## Cardinal bound on the cone

The cylinders in each finite power form a countable internal family. Under
CH the existing rank argument bounds the generated algebra by ω₁, hence
also its subfamily of conditions and their subfamilies forming guides.
The powerset of ω is internally uncountable by the diagonal argument and
therefore admits an old injection from ω₁. Composing gives the desired
injections into the reals independently of the particular base, sections,
or initial frame used in the guide construction.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
