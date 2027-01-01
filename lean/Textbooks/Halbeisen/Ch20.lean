/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib.Tactic.Cases
import Halbeisen.Glossary.Ch20

/-!
# `Halbeisen.Ch20`

This module consolidates 15 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch20.S_cantor_characterisation`: Halbeisen 20.S.cantor_characterisation: the real line as the unique dense, unbounded, complete, separable order
* `Halbeisen.Ch20.I20_0`: Halbeisen 20.0: separable linear orders satisfy the chain condition
* `Halbeisen.Ch20.S_suslin_problem_equivalence`: Halbeisen 20.S.suslin_problem_equivalence: Suslin's Problem and Suslin lines
* `Halbeisen.Ch20.I20_1`: Halbeisen 20.1: completing a dense unbounded linear order
* `Halbeisen.Ch20.S_construct_suslin_enough`: Halbeisen 20.S.construct_suslin_enough: a Suslin line from a non-separable ccc dense unbounded order
* `Halbeisen.Ch20.S_branch_downward_closed`: Halbeisen 20.S.branch_downward_closed: branches are closed under going down
* `Halbeisen.Ch20.I20_2`: Halbeisen 20.2: Suslin lines and Suslin trees
* `Halbeisen.Ch20.S_ma_omega1_no_suslin_tree`: Halbeisen 20.S.ma_omega1_no_suslin_tree: Martin's Axiom for ℵ₁ excludes Suslin trees
* `Halbeisen.Ch20.I20_3`: Halbeisen 20.3: Martin's Axiom for ℵ₁ excludes Suslin lines
* `Halbeisen.Ch20.S_ma_implies_real_line`: Halbeisen 20.S.ma_implies_real_line: MA(ω₁) forces every complete ccc dense order to be the real line
* `Halbeisen.Ch20.I20_5`: Halbeisen 20.5: a coherent sequence of injections of the countable ordinals
* `Halbeisen.Ch20.S_t_omega1_aronszajn`: Halbeisen 20.S.t_omega1_aronszajn: the tree T_ω₁ has height ω₁ and countable branches and levels
* `Halbeisen.Ch20.S_aronszajn_provable`: Halbeisen 20.S.aronszajn_provable: the existence of Aronszajn trees is a ZFC theorem
* `Halbeisen.Ch20.RR143`: Halbeisen, Related Result 143: the diamond principle yields a Suslin line
* `Halbeisen.Ch20.RR144`: Halbeisen, Related Result 144: the square of a Suslin line does not satisfy the chain condition

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_cantor_characterisation

/-!
## Halbeisen 20.S.cantor_characterisation: the real line as the unique dense, unbounded, complete, separable order

The item is a cited, unproved claim (the book gives no proof and treats it as standard): the real line,
with its usual order, is dense, unbounded, complete and separable, and every linear order with these four
properties is order-isomorphic to it. The Lean statement is the conjunction of the two parts, given as the
single proposition `Halbeisen.Cited.cantor_characterisation`, using the glossary notions
`IsUnboundedLinOrder`, `IsCompleteLinOrder` and `IsSeparableLinOrder`, Mathlib's `DenselyOrdered` for
density, and an order isomorphism `≃o` for "isomorphic". The statement is a claim of ZFC; no further
set-theoretic hypothesis is needed.

Degenerate-case hypothesis (S3): the empty linear order has all four properties vacuously and is not
isomorphic to `ℝ`, so the literal uniqueness claim is false for it. As for the glossary's Suslin's Problem,
the claim is read for non-empty linear orders, and the hypothesis `Nonempty P` is added to the uniqueness
part. The book does not mention this case.

The statement is universe-polymorphic in the universe `u` of the linear orders.
-/

namespace Halbeisen

universe u

/-- Halbeisen 20.S.cantor_characterisation (cited, not proved in the book). The real line is dense,
unbounded, complete and separable, and every non-empty linear order with these four properties is
order-isomorphic to the real line. The book states this as well known and gives no proof; the
non-emptiness hypothesis is the degenerate-case addition described in the module docstring. -/
def Cited.cantor_characterisation : Prop :=
  (DenselyOrdered ℝ ∧ IsUnboundedLinOrder ℝ ∧ IsCompleteLinOrder ℝ ∧ IsSeparableLinOrder ℝ) ∧
    ∀ (P : Type u) [LinearOrder P], Nonempty P → DenselyOrdered P → IsUnboundedLinOrder P →
      IsCompleteLinOrder P → IsSeparableLinOrder P → Nonempty (P ≃o ℝ)

end Halbeisen

end S_cantor_characterisation

section I20_0

/-!
## Halbeisen 20.0: separable linear orders satisfy the chain condition

The item asserts that every separable linearly ordered set satisfies the chain condition for linear
orders. Separability is the glossary's `IsSeparableLinOrder`: some countable set of elements has an
element strictly between any two elements of the order. The chain condition is `LinOrderCCC`: any
collection of mutually non-overlapping, non-empty open intervals is countable. The statement is for an arbitrary
linear order in any universe, with no added hypotheses. The proof assigns to each interval a point of the
countable set lying inside it; because the intervals never overlap, these assigned points cannot coincide.

Not formalized: none (the item has no deferred parts).
-/

namespace Halbeisen

universe u

/-- Halbeisen 20.0. Every separable linearly ordered set satisfies the chain condition for linear
orders: each family of pairwise disjoint, non-empty open intervals is countable. -/
theorem separable_linOrder_satisfies_ccc (P : Type u) [LinearOrder P]
    (hP : IsSeparableLinOrder P) : LinOrderCCC P := by
  unfold IsSeparableLinOrder at hP
  obtain ⟨C, hC, hdense⟩ := hP
  unfold LinOrderCCC
  intro F hF hdisj
  -- Every member of the family contains a point of the countable set `C`.
  have key : ∀ I ∈ F, ∃ c, c ∈ C ∧ c ∈ I := by
    intro I hI
    obtain ⟨⟨a, b, rfl⟩, ⟨x, hx⟩⟩ := hF I hI
    obtain ⟨c, hcC, hac, hcb⟩ := hdense a b (lt_trans hx.1 hx.2)
    exact ⟨c, hcC, hac, hcb⟩
  -- Choose, for each member of the family, a point of `C` inside it.
  choose g hgC hgI using fun I : F => key I.1 I.2
  have hC' : Countable C := hC.to_subtype
  -- Distinct members are disjoint, so their chosen points are distinct.
  have hinj : Function.Injective (fun I : F => (⟨g I, hgC I⟩ : C)) := by
    rintro ⟨I, hI⟩ ⟨J, hJ⟩ heq
    have hgeq : g ⟨I, hI⟩ = g ⟨J, hJ⟩ := congrArg Subtype.val heq
    by_contra hne
    have hdisjIJ : Disjoint I J := hdisj hI hJ (fun h => hne (Subtype.ext h))
    have hgI' : g ⟨I, hI⟩ ∈ J := by
      rw [hgeq]
      exact hgI ⟨J, hJ⟩
    exact Set.disjoint_left.1 hdisjIJ (hgI ⟨I, hI⟩) hgI'
  exact Set.countable_coe_iff.mp hinj.countable

end Halbeisen

end I20_0

section S_suslin_problem_equivalence

/-!
## Halbeisen 20.S.suslin_problem_equivalence: Suslin's Problem and Suslin lines

The item says that Suslin's Problem is equivalent to asking whether the chain condition implies
separability, and hence to asking whether a Suslin line exists. Both equivalences are stated as
theorems about the glossary's `SuslinProblem`, `LinOrderCCC`, `IsSeparableLinOrder` and `IsSuslinLine`.
Both use the cited characterisation of the real line (item 20.S.cantor_characterisation), taken as an
explicit hypothesis; its non-emptiness clause is the degenerate-case addition recorded in that item's file.
The existence question is rendered as the negation of the existence of a Suslin line: the item equates
Suslin's Problem with the non-existence of such a line. The book's fact that separability implies the
chain condition (Fact 20.0, item 20.0) is not needed for these two statements, so it is not assumed.
-/

namespace Halbeisen

universe u

/-- Transport of separability along an order isomorphism onto the real line: a countable order-dense
set of reals pulls back along the inverse isomorphism. -/
private theorem separable_of_orderIso {P : Type u} [LinearOrder P] (e : P ≃o ℝ)
    (h : IsSeparableLinOrder ℝ) : IsSeparableLinOrder P := by
  obtain ⟨C, hC, hD⟩ := h
  refine ⟨e.symm '' C, hC.image _, fun a b hab => ?_⟩
  obtain ⟨c, hc, h1, h2⟩ := hD (e a) (e b) (e.strictMono hab)
  refine ⟨e.symm c, ⟨c, hc, rfl⟩, ?_, ?_⟩
  · exact e.lt_iff_lt.1 (by simpa using h1 : e a < e (e.symm c))
  · exact e.lt_iff_lt.1 (by simpa using h2 : e (e.symm c) < e b)

/-- Halbeisen 20.S.suslin_problem_equivalence. Assuming the cited characterisation of the real line,
Suslin's Problem holds exactly when every dense, unbounded, complete linear order that satisfies the
chain condition is separable. -/
theorem suslin_problem_iff_ccc_implies_separable
    (hC : Halbeisen.Cited.cantor_characterisation.{u}) :
    SuslinProblem.{u} ↔
      ∀ (P : Type u) [LinearOrder P], DenselyOrdered P → IsUnboundedLinOrder P →
        IsCompleteLinOrder P → LinOrderCCC P → IsSeparableLinOrder P := by
  unfold Halbeisen.Cited.cantor_characterisation at hC
  obtain ⟨⟨-, -, -, hRsep⟩, hUniq⟩ := hC
  constructor
  · intro hS P _ hD hU hCo hCCC
    by_cases hne : Nonempty P
    · obtain ⟨e⟩ := hS P hne hD hU hCo hCCC
      exact separable_of_orderIso e hRsep
    · exact ⟨∅, Set.countable_empty, fun a _ _ => absurd ⟨a⟩ hne⟩
  · intro h P inst hne hD hU hCo hCCC
    exact hUniq P hne hD hU hCo (h P hD hU hCo hCCC)

/-- Halbeisen 20.S.suslin_problem_equivalence. Assuming the cited characterisation of the real line,
Suslin's Problem holds exactly when no Suslin line exists. -/
theorem suslin_problem_iff_no_suslin_line
    (hC : Halbeisen.Cited.cantor_characterisation.{u}) :
    SuslinProblem.{u} ↔ ¬ ∃ (P : Type u) (_ : LinearOrder P), IsSuslinLine P := by
  constructor
  · rintro hS ⟨P, inst, hSusp⟩
    unfold IsSuslinLine at hSusp
    obtain ⟨hD, hU, hCo, hCCC, hNs⟩ := hSusp
    exact hNs ((suslin_problem_iff_ccc_implies_separable hC).1 hS P hD hU hCo hCCC)
  · intro h
    rw [suslin_problem_iff_ccc_implies_separable hC]
    intro P inst hD hU hCo hCCC
    by_contra hns
    exact h ⟨P, inst, by unfold IsSuslinLine; exact ⟨hD, hU, hCo, hCCC, hns⟩⟩

end Halbeisen

end S_suslin_problem_equivalence

section I20_1

/-!
## Halbeisen 20.1: completing a dense unbounded linear order

The item says that every dense, unbounded linearly ordered set can be embedded, as an order-isomorphic
copy of itself, into a complete, dense, unbounded linearly ordered set in which the copy is dense. The
statements are for an arbitrary linear order in universe `u`, with the completion `P` also in `Type u`.
The completion is existential, as in the book: the proof builds it from the Dedekind cuts, but that
construction is not part of the statement. Density of the order is Mathlib's `DenselyOrdered`, the
dense subset is the glossary's `IsOrderDenseSubset`, and completeness is `IsCompleteLinOrder`.

The second theorem is the item's furthermore clause. It says that the same completion, under the same
hypotheses, also has the chain condition and is not separable when the original order has the chain
condition and is not separable. Its statement reads "the completion" as the one from the first part,
so the two conclusions are asserted for one and the same `P` (flagged as a reading choice).

Not formalized: none (the item has no deferred parts).
-/

namespace Halbeisen

universe u

section Cuts

variable {Q : Type u} [LinearOrder Q]

/-- A lower set of a linear order that is a Dedekind cut: its complement is non-empty, it is
non-empty, and it has no greatest element. -/
private structure LowerCut (A : Set Q) : Prop where
  lower : ∀ a b : Q, a ≤ b → b ∈ A → a ∈ A
  nonempty : A.Nonempty
  co_nonempty : Aᶜ.Nonempty
  no_max : ∀ a ∈ A, ∃ b ∈ A, a < b

/-- The Dedekind cuts of `Q`, ordered by inclusion of their lower parts. -/
private abbrev DedekindCut_I20_1 (Q : Type u) [LinearOrder Q] : Type u := {A : Set Q // LowerCut A}

/-- The lower part `Iio q` is a Dedekind cut when `Q` is dense and has no least element. -/
private theorem lowerCut_iio [DenselyOrdered Q] [NoMinOrder Q] (q : Q) : LowerCut (Set.Iio q) where
  lower a b hab hb := lt_of_le_of_lt hab hb
  nonempty := by
    obtain ⟨b, hb⟩ := exists_lt q
    exact ⟨b, hb⟩
  co_nonempty := ⟨q, fun h => lt_irrefl q h⟩
  no_max a ha := by
    obtain ⟨c, hac, hcq⟩ := exists_between (show a < q from ha)
    exact ⟨c, show c < q from hcq, hac⟩

/-- The cut at `q`: the elements strictly below `q`. -/
private def cutOf [DenselyOrdered Q] [NoMinOrder Q] (q : Q) : DedekindCut_I20_1 Q :=
  ⟨Set.Iio q, lowerCut_iio q⟩

/-- If `u` lies in the lower part of `B`-side, the cut at `u` lies strictly below `B`. -/
private theorem cutOf_lt_of_mem [DenselyOrdered Q] [NoMinOrder Q] {B : DedekindCut_I20_1 Q} {u : Q}
    (hu : u ∈ B.1) : cutOf u < B := by
  refine lt_iff_le_not_ge.2 ⟨?_, ?_⟩
  · show Set.Iio u ⊆ B.1
    intro z hz
    exact B.2.lower z u (le_of_lt hz) hu
  · intro h
    have h' : B.1 ⊆ Set.Iio u := h
    exact lt_irrefl u (h' hu)

/-- If `x` is not in the cut `A` and `x < u`, the cut at `u` lies strictly above `A`. -/
private theorem lt_cutOf_of_not_mem [DenselyOrdered Q] [NoMinOrder Q] {A : DedekindCut_I20_1 Q} {x u : Q}
    (hx : x ∉ A.1) (hxu : x < u) : A < cutOf u := by
  refine lt_iff_le_not_ge.2 ⟨?_, ?_⟩
  · show A.1 ⊆ Set.Iio u
    intro a ha
    have hax : a < x := not_le.1 (fun hle => hx (A.2.lower x a hle ha))
    exact lt_trans hax hxu
  · intro h
    have h' : Set.Iio u ⊆ A.1 := h
    exact hx (h' hxu)

/-- Between two Dedekind cuts with `A < B` there is a cut at some `u : Q`. -/
private theorem exists_cutOf_between [DenselyOrdered Q] [NoMinOrder Q] [NoMaxOrder Q]
    {A B : DedekindCut_I20_1 Q} (h : A < B) : ∃ u : Q, A < cutOf u ∧ cutOf u < B := by
  obtain ⟨-, hBA⟩ := lt_iff_le_not_ge.1 h
  have hBA' : ¬ B.1 ⊆ A.1 := hBA
  obtain ⟨x, hxB, hxA⟩ := Set.not_subset.1 hBA'
  obtain ⟨u, hu, hxu⟩ := B.2.no_max x hxB
  exact ⟨u, lt_cutOf_of_not_mem hxA hxu, cutOf_lt_of_mem hu⟩

/-- Totality of the inclusion order on Dedekind cuts. -/
private theorem dedekind_le_total (A B : DedekindCut_I20_1 Q) : A ≤ B ∨ B ≤ A := by
  by_contra hcon
  have h1 : ¬ A.1 ⊆ B.1 := fun h => hcon (Or.inl h)
  have h2 : ¬ B.1 ⊆ A.1 := fun h => hcon (Or.inr h)
  obtain ⟨a, ha, haB⟩ := Set.not_subset.1 h1
  obtain ⟨b, hb, hbA⟩ := Set.not_subset.1 h2
  rcases le_total a b with hab | hab
  · exact haB (B.2.lower a b hab hb)
  · exact hbA (A.2.lower b a hab ha)

/-- The Dedekind cuts form a linear order under inclusion of lower parts. -/
private noncomputable instance dedekindLinearOrder : LinearOrder (DedekindCut_I20_1 Q) :=
  { (inferInstance : PartialOrder (DedekindCut_I20_1 Q)) with
    le_total := dedekind_le_total
    toDecidableLE := Classical.decRel _ }

/-- The cut at `q` is an order embedding of `Q` into the cuts. -/
private noncomputable def cutEmbedding [DenselyOrdered Q] [NoMinOrder Q] :
    Q ↪o DedekindCut_I20_1 Q :=
  OrderEmbedding.ofStrictMono cutOf (fun a b hab => cutOf_lt_of_mem (show a ∈ Set.Iio b from hab))

private theorem cutOf_lt_cutOf_iff [DenselyOrdered Q] [NoMinOrder Q] {a b : Q} :
    cutOf a < cutOf b ↔ a < b :=
  cutEmbedding.lt_iff_lt

private theorem cutOf_le_cutOf_iff [DenselyOrdered Q] [NoMinOrder Q] {a b : Q} :
    cutOf a ≤ cutOf b ↔ a ≤ b :=
  cutEmbedding.le_iff_le

private theorem cutOf_injective [DenselyOrdered Q] [NoMinOrder Q] :
    Function.Injective (cutOf : Q → DedekindCut_I20_1 Q) :=
  cutEmbedding.injective

/-- The cut embedding as an order isomorphism onto its range. -/
private noncomputable def cutIso [DenselyOrdered Q] [NoMinOrder Q] :
    Q ≃o Set.range (cutOf : Q → DedekindCut_I20_1 Q) :=
  { Equiv.ofInjective (cutOf : Q → DedekindCut_I20_1 Q) cutOf_injective with
    map_rel_iff' := cutOf_le_cutOf_iff }

/-- The image of the cut embedding is order-dense in the cuts. -/
private theorem range_cutOf_dense [DenselyOrdered Q] [NoMinOrder Q] [NoMaxOrder Q] :
    IsOrderDenseSubset (Set.range (cutOf : Q → DedekindCut_I20_1 Q)) := by
  intro x y hxy
  obtain ⟨u, hxu, huy⟩ := exists_cutOf_between hxy
  exact ⟨cutOf u, ⟨u, rfl⟩, hxu, huy⟩

/-- The Dedekind cuts are densely ordered. -/
private instance dedekindDenselyOrdered [DenselyOrdered Q] [NoMinOrder Q] [NoMaxOrder Q] :
    DenselyOrdered (DedekindCut_I20_1 Q) :=
  ⟨fun _ _ h => by
    obtain ⟨u, hu⟩ := exists_cutOf_between h
    exact ⟨cutOf u, hu⟩⟩

/-- The Dedekind cuts are unbounded. -/
private theorem dedekind_unbounded [DenselyOrdered Q] [NoMinOrder Q] [NoMaxOrder Q] :
    IsUnboundedLinOrder (DedekindCut_I20_1 Q) := by
  intro A
  constructor
  · obtain ⟨a, ha⟩ := A.2.nonempty
    exact ⟨cutOf a, cutOf_lt_of_mem ha⟩
  · obtain ⟨x, hx⟩ := A.2.co_nonempty
    obtain ⟨u, hxu⟩ := exists_gt x
    exact ⟨cutOf u, lt_cutOf_of_not_mem hx hxu⟩

/-- The Dedekind cuts are complete. -/
private theorem dedekind_complete : IsCompleteLinOrder (DedekindCut_I20_1 Q) := by
  refine (isCompleteLinOrder_iff _).2 ⟨fun S hne hbdd => ?_, fun S hne hbdd => ?_⟩
  · obtain ⟨M, hM⟩ := hbdd
    obtain ⟨A0, hA0⟩ := hne
    have hcut : LowerCut (⋃ A ∈ S, A.1) := by
      refine ⟨?_, ?_, ?_, ?_⟩
      · intro a b hab hb
        obtain ⟨A, hA, hbA⟩ := Set.mem_iUnion₂.1 hb
        exact Set.mem_iUnion₂.2 ⟨A, hA, A.2.lower a b hab hbA⟩
      · obtain ⟨a, ha⟩ := A0.2.nonempty
        exact ⟨a, Set.mem_iUnion₂.2 ⟨A0, hA0, ha⟩⟩
      · obtain ⟨x, hx⟩ := M.2.co_nonempty
        refine ⟨x, fun hxU => ?_⟩
        obtain ⟨A, hA, hxA⟩ := Set.mem_iUnion₂.1 hxU
        have hsub : A.1 ⊆ M.1 := hM hA
        exact hx (hsub hxA)
      · intro a ha
        obtain ⟨A, hA, haA⟩ := Set.mem_iUnion₂.1 ha
        obtain ⟨b, hb, hab⟩ := A.2.no_max a haA
        exact ⟨b, Set.mem_iUnion₂.2 ⟨A, hA, hb⟩, hab⟩
    refine ⟨⟨⋃ A ∈ S, A.1, hcut⟩, ?_⟩
    refine ⟨fun A hA => ?_, fun M hM => ?_⟩
    · show A.1 ⊆ ⋃ B ∈ S, B.1
      intro x hx
      exact Set.mem_iUnion₂.2 ⟨A, hA, hx⟩
    · show (⋃ B ∈ S, B.1) ⊆ M.1
      intro x hx
      obtain ⟨B, hB, hxB⟩ := Set.mem_iUnion₂.1 hx
      have hsub : B.1 ⊆ M.1 := hM hB
      exact hsub hxB
  · obtain ⟨L0, hL0⟩ := hbdd
    obtain ⟨A0, hA0⟩ := hne
    have hcut : LowerCut (⋃ L ∈ {L : DedekindCut_I20_1 Q | ∀ A ∈ S, L ≤ A}, L.1) := by
      refine ⟨?_, ?_, ?_, ?_⟩
      · intro a b hab hb
        obtain ⟨L, hL, hbL⟩ := Set.mem_iUnion₂.1 hb
        exact Set.mem_iUnion₂.2 ⟨L, hL, L.2.lower a b hab hbL⟩
      · obtain ⟨a, ha⟩ := L0.2.nonempty
        exact ⟨a, Set.mem_iUnion₂.2 ⟨L0, fun A hA => hL0 hA, ha⟩⟩
      · obtain ⟨x, hx⟩ := A0.2.co_nonempty
        refine ⟨x, fun hxG => ?_⟩
        obtain ⟨L, hL, hxL⟩ := Set.mem_iUnion₂.1 hxG
        have hsub : L.1 ⊆ A0.1 := hL A0 hA0
        exact hx (hsub hxL)
      · intro a ha
        obtain ⟨L, hL, haL⟩ := Set.mem_iUnion₂.1 ha
        obtain ⟨b, hb, hab⟩ := L.2.no_max a haL
        exact ⟨b, Set.mem_iUnion₂.2 ⟨L, hL, hb⟩, hab⟩
    refine ⟨⟨⋃ L ∈ {L : DedekindCut_I20_1 Q | ∀ A ∈ S, L ≤ A}, L.1, hcut⟩, ?_⟩
    refine ⟨fun A hA => ?_, fun M hM => ?_⟩
    · show (⋃ L ∈ {L : DedekindCut_I20_1 Q | ∀ B ∈ S, L ≤ B}, L.1) ⊆ A.1
      intro x hx
      obtain ⟨L, hL, hxL⟩ := Set.mem_iUnion₂.1 hx
      have hsub : L.1 ⊆ A.1 := hL A hA
      exact hsub hxL
    · show M.1 ⊆ ⋃ L ∈ {L : DedekindCut_I20_1 Q | ∀ B ∈ S, L ≤ B}, L.1
      intro x hx
      exact Set.mem_iUnion₂.2 ⟨M, fun A hA => hM hA, hx⟩

/-- A non-separable linear order is non-empty, since the empty order is separable. -/
private theorem nonempty_of_not_separable {Q : Type u} [LinearOrder Q]
    (hns : ¬ IsSeparableLinOrder Q) : Nonempty Q := by
  by_contra hE
  rw [not_nonempty_iff] at hE
  exact hns ⟨∅, Set.countable_empty, fun a _ _ => isEmptyElim a⟩

/-- The cuts satisfy the chain condition when `Q` does. Each non-empty open interval of cuts
contains the cut of an open interval of `Q`, and these intervals are pairwise disjoint. -/
private theorem dedekind_ccc {Q : Type u} [LinearOrder Q] [DenselyOrdered Q] [NoMinOrder Q]
    [NoMaxOrder Q] [Nonempty Q] (hccc : LinOrderCCC Q) : LinOrderCCC (DedekindCut_I20_1 Q) := by
  intro F hF hdisj
  have key : ∀ I ∈ F, ∃ q1 q2 : Q, q1 < q2 ∧ ∀ q : Q, q1 < q → q < q2 → cutOf q ∈ I := by
    intro I hI
    obtain ⟨⟨a, b, hab⟩, ⟨x, hx⟩⟩ := hF I hI
    subst hab
    obtain ⟨hax, hxb⟩ := hx
    obtain ⟨u, hau, hux⟩ := exists_cutOf_between hax
    obtain ⟨v, hxv, hvb⟩ := exists_cutOf_between hxb
    have huv : u < v := cutOf_lt_cutOf_iff.1 (lt_trans hux hxv)
    exact ⟨u, v, huv, fun q hq1 hq2 =>
      ⟨lt_trans hau (cutOf_lt_cutOf_iff.2 hq1), lt_trans (cutOf_lt_cutOf_iff.2 hq2) hvb⟩⟩
  choose! f g hfg using key
  have hJ : ∀ I ∈ F, (Set.Ioo (f I) (g I)).Nonempty := by
    intro I hI
    obtain ⟨c, h1, h2⟩ := exists_between (hfg I hI).1
    exact ⟨c, h1, h2⟩
  have hGdisj : ((fun I => Set.Ioo (f I) (g I)) '' F).PairwiseDisjoint id := by
    rintro _ ⟨I1, hI1, rfl⟩ _ ⟨I2, hI2, rfl⟩ hne
    have hI12 : I1 ≠ I2 := by
      rintro rfl
      exact hne rfl
    show Disjoint (Set.Ioo (f I1) (g I1)) (Set.Ioo (f I2) (g I2))
    refine Set.disjoint_left.2 fun q hq1 hq2 => ?_
    exact Set.disjoint_left.1 (hdisj hI1 hI2 hI12)
      ((hfg I1 hI1).2 q hq1.1 hq1.2) ((hfg I2 hI2).2 q hq2.1 hq2.2)
  have hG : ∀ J ∈ (fun I => Set.Ioo (f I) (g I)) '' F,
      (∃ a b : Q, J = Set.Ioo a b) ∧ J.Nonempty := by
    rintro J ⟨I, hI, rfl⟩
    exact ⟨⟨f I, g I, rfl⟩, hJ I hI⟩
  have hGcount := hccc _ hG hGdisj
  have hinj : Set.InjOn (fun I => Set.Ioo (f I) (g I)) F := by
    intro I1 hI1 I2 hI2 heq
    by_contra hne
    obtain ⟨q, hq⟩ := exists_between (hfg I1 hI1).1
    have h1 : cutOf q ∈ I1 := (hfg I1 hI1).2 q hq.1 hq.2
    have heq' : Set.Ioo (f I1) (g I1) = Set.Ioo (f I2) (g I2) := heq
    have hq' : q ∈ Set.Ioo (f I2) (g I2) := by
      rw [← heq']
      exact ⟨hq.1, hq.2⟩
    have h2 : cutOf q ∈ I2 := (hfg I2 hI2).2 q hq'.1 hq'.2
    exact Set.disjoint_left.1 (hdisj hI1 hI2 hne) h1 h2
  refine Set.MapsTo.countable_of_injOn (t := (fun I => Set.Ioo (f I) (g I)) '' F) ?_ hinj hGcount
  exact fun I hI => ⟨I, hI, rfl⟩

/-- The cuts are not separable when `Q` is not: a countable dense set of cuts pulls back to a
countable dense set of `Q`, since the cuts of `Q` are dense among the cuts. -/
private theorem dedekind_not_separable {Q : Type u} [LinearOrder Q] [DenselyOrdered Q]
    [NoMinOrder Q] [NoMaxOrder Q] [Nonempty Q] (hns : ¬ IsSeparableLinOrder Q) :
    ¬ IsSeparableLinOrder (DedekindCut_I20_1 Q) := by
  rintro ⟨C, hC, hdense⟩
  have hpair : ∀ c1 c2 : DedekindCut_I20_1 Q, ∃ u : Q, c1 < c2 → c1 < cutOf u ∧ cutOf u < c2 := by
    intro c1 c2
    by_cases h : c1 < c2
    · obtain ⟨u, hu⟩ := exists_cutOf_between h
      exact ⟨u, fun _ => hu⟩
    · exact ⟨Classical.arbitrary Q, fun h' => absurd h' h⟩
  choose! g hg using hpair
  let D0 : Set (DedekindCut_I20_1 Q) :=
    (fun p : DedekindCut_I20_1 Q × DedekindCut_I20_1 Q => cutOf (g p.1 p.2)) '' (C ×ˢ C)
  have hD0 : D0.Countable := (hC.prod hC).image _
  have hD0dense : ∀ a b : DedekindCut_I20_1 Q, a < b → ∃ d ∈ D0, a < d ∧ d < b := by
    intro a b hab
    obtain ⟨c, hc, hac, hcb⟩ := hdense a b hab
    obtain ⟨c', hc', hac', hc'c⟩ := hdense a c hac
    exact ⟨cutOf (g c' c), ⟨(c', c), ⟨hc', hc⟩, rfl⟩,
      lt_trans hac' (hg c' c hc'c).1, lt_trans (hg c' c hc'c).2 hcb⟩
  refine hns ⟨{q : Q | cutOf q ∈ D0}, hD0.preimage cutOf_injective, fun a b hab => ?_⟩
  obtain ⟨d, hdD0, had, hdb⟩ := hD0dense (cutOf a) (cutOf b) (cutOf_lt_cutOf_iff.2 hab)
  obtain ⟨p, hp, rfl⟩ := hdD0
  refine ⟨g p.1 p.2, ⟨p, hp, rfl⟩, ?_, ?_⟩
  · exact cutOf_lt_cutOf_iff.1 had
  · exact cutOf_lt_cutOf_iff.1 hdb

end Cuts

/-- Halbeisen 20.1. Every dense, unbounded linearly ordered set `Q` is order-isomorphic to a dense
subset of a complete, dense, unbounded linearly ordered set `P`. -/
theorem exists_complete_dense_unbounded_extension (Q : Type u) [LinearOrder Q]
    (hQ : DenselyOrdered Q) (hQu : IsUnboundedLinOrder Q) :
    ∃ (P : Type u) (_ : LinearOrder P), IsCompleteLinOrder P ∧ DenselyOrdered P ∧
      IsUnboundedLinOrder P ∧
      ∃ Q' : Set P, Nonempty (Q ≃o Q') ∧ IsOrderDenseSubset Q' := by
  obtain ⟨hlo, hhi⟩ := (isUnboundedLinOrder_iff_noMinOrder_noMaxOrder Q).1 hQu
  exact ⟨DedekindCut_I20_1 Q, inferInstance, dedekind_complete, inferInstance, dedekind_unbounded,
    Set.range (cutOf : Q → DedekindCut_I20_1 Q), ⟨cutIso⟩, range_cutOf_dense⟩

/-- Halbeisen 20.1 (furthermore clause). If a dense, unbounded linearly ordered set `Q` satisfies the
chain condition and is not separable, then it has a completion as in the first part, with a dense
copy of `Q`, that also satisfies the chain condition and is not separable. -/
theorem exists_complete_dense_unbounded_extension_ccc_nonseparable (Q : Type u) [LinearOrder Q]
    (hQ : DenselyOrdered Q) (hQu : IsUnboundedLinOrder Q) (hccc : LinOrderCCC Q)
    (hns : ¬ IsSeparableLinOrder Q) :
    ∃ (P : Type u) (_ : LinearOrder P), IsCompleteLinOrder P ∧ DenselyOrdered P ∧
      IsUnboundedLinOrder P ∧
      (∃ Q' : Set P, Nonempty (Q ≃o Q') ∧ IsOrderDenseSubset Q') ∧
      LinOrderCCC P ∧ ¬ IsSeparableLinOrder P := by
  obtain ⟨hlo, hhi⟩ := (isUnboundedLinOrder_iff_noMinOrder_noMaxOrder Q).1 hQu
  have : Nonempty Q := nonempty_of_not_separable hns
  exact ⟨DedekindCut_I20_1 Q, inferInstance, dedekind_complete, inferInstance, dedekind_unbounded,
    ⟨Set.range (cutOf : Q → DedekindCut_I20_1 Q), ⟨cutIso⟩, range_cutOf_dense⟩,
    dedekind_ccc hccc, dedekind_not_separable hns⟩

end Halbeisen

end I20_1

section S_construct_suslin_enough

/-!
## Halbeisen 20.S.construct_suslin_enough: a Suslin line from a non-separable ccc dense unbounded order

The item is the remark that producing a Suslin line reduces to producing a linear order that is dense,
unbounded and satisfies the chain condition, but is not separable. The Lean statement is the implication
from the existence of such an order (as a type with a linear order instance, in the glossary's notions) to
the existence of a Suslin line (`Halbeisen.IsSuslinLine`). The completeness required of a Suslin line is
not assumed of the given order; the book obtains it by passing to a completion (its Lemma 20.1).

The book's clause that the order is "not separable" is `¬ Halbeisen.IsSeparableLinOrder`; the other clauses
are `DenselyOrdered`, `Halbeisen.IsUnboundedLinOrder` and `Halbeisen.LinOrderCCC`. No degenerate-case
hypothesis is added: the empty order is separable, so the hypothesis of non-separability excludes it.

The proof takes the Dedekind cuts of the given order whose two sides are both non-empty, ordered by
inclusion of lower sides. These form a complete, dense, unbounded linear order containing the given order
as a dense subset. The chain condition and non-separability pass from the given order to the cuts: an
interval of cuts contains an interval of the given order, and a countable dense set of cuts yields a
countable dense set of the given order.
-/

namespace Halbeisen

universe u

section CutCompletion

variable {P : Type u} [LinearOrder P]

/-- The Dedekind cuts of `P` with both sides non-empty. -/
private abbrev hbCutS (P : Type u) [LinearOrder P] : Type u :=
  {c : DedekindCut P // c.left.Nonempty ∧ c.right.Nonempty}

/-- The principal cut of a point, viewed as a cut of `P` with both sides non-empty. -/
private def hbCutEmb (x : P) : hbCutS P :=
  ⟨DedekindCut.principal x, ⟨⟨x, by simp⟩, ⟨x, by simp⟩⟩⟩

private theorem hbCutS_lt_iff {a b : hbCutS P} :
    a < b ↔ (a : DedekindCut P) < (b : DedekindCut P) :=
  Iff.rfl

private theorem hbCutS_le_iff {a b : hbCutS P} :
    a ≤ b ↔ (a : DedekindCut P) ≤ (b : DedekindCut P) :=
  Iff.rfl

private theorem hbCutEmb_lt_iff {x y : P} : hbCutEmb x < hbCutEmb y ↔ x < y :=
  hbCutS_lt_iff.trans DedekindCut.principal_lt_principal

/-- Between two cuts with both sides non-empty there is a principal cut. -/
private theorem hbCutEmb_between [DenselyOrdered P] {s t : hbCutS P} (h : s < t) :
    ∃ x : P, s < hbCutEmb x ∧ hbCutEmb x < t := by
  obtain ⟨u, hsu, hut⟩ := exists_between (hbCutS_lt_iff.mp h)
  obtain ⟨c, hsc, hcu⟩ := DedekindCut.lt_iff_exists.mp hsu
  exact ⟨c, hbCutS_lt_iff.mpr hsc, hbCutS_lt_iff.mpr (lt_of_le_of_lt hcu hut)⟩

private theorem hbCutS_densely [DenselyOrdered P] : DenselyOrdered (hbCutS P) :=
  ⟨fun _ _ h => by
    obtain ⟨x, h1, h2⟩ := hbCutEmb_between h
    exact ⟨hbCutEmb x, h1, h2⟩⟩

private theorem hbCutS_unbounded (hu : IsUnboundedLinOrder P) : IsUnboundedLinOrder (hbCutS P) := by
  unfold IsUnboundedLinOrder
  intro a
  constructor
  · obtain ⟨p, hp⟩ := a.2.1
    obtain ⟨q, hq⟩ := (hu p).1
    exact ⟨hbCutEmb q, hbCutS_lt_iff.mpr (DedekindCut.principal_lt_iff.mpr ⟨p, hp, hq⟩)⟩
  · obtain ⟨r, hr⟩ := a.2.2
    obtain ⟨t, hrt⟩ := (hu r).2
    exact ⟨hbCutEmb t, hbCutS_lt_iff.mpr (DedekindCut.lt_principal_iff.mpr ⟨r, hr, hrt⟩)⟩

private theorem hbCutS_complete : IsCompleteLinOrder (hbCutS P) := by
  unfold IsCompleteLinOrder
  intro T hT hBa hBb
  obtain ⟨t0, ht0⟩ := hT
  obtain ⟨u, hu⟩ := hBa
  obtain ⟨l, hl⟩ := hBb
  have hle : ∀ t ∈ T, (t : DedekindCut P) ≤ sSup (Subtype.val '' T) := fun t ht =>
    le_sSup (Set.mem_image_of_mem Subtype.val ht)
  have hge : ∀ v : hbCutS P, (∀ t ∈ T, t ≤ v) →
      sSup (Subtype.val '' T) ≤ (v : DedekindCut P) := fun v hv =>
    sSup_le (by
      rintro _ ⟨t, ht, rfl⟩
      exact hbCutS_le_iff.mp (hv t ht))
  have hle' : ∀ t ∈ T, (t : DedekindCut P) ≥ sInf (Subtype.val '' T) := fun t ht =>
    sInf_le (Set.mem_image_of_mem Subtype.val ht)
  have hge' : ∀ v : hbCutS P, (∀ t ∈ T, v ≤ t) →
      (v : DedekindCut P) ≤ sInf (Subtype.val '' T) := fun v hv =>
    le_sInf (by
      rintro _ ⟨t, ht, rfl⟩
      exact hbCutS_le_iff.mp (hv t ht))
  have hmem : (sSup (Subtype.val '' T)).left.Nonempty ∧ (sSup (Subtype.val '' T)).right.Nonempty :=
    ⟨Set.Nonempty.mono (DedekindCut.left_subset_left_iff.mpr (hle t0 ht0)) t0.2.1,
      Set.Nonempty.mono (DedekindCut.right_subset_right_iff.mpr (hge u (fun t ht => hu ht))) u.2.2⟩
  have hmem' : (sInf (Subtype.val '' T)).left.Nonempty ∧ (sInf (Subtype.val '' T)).right.Nonempty :=
    ⟨Set.Nonempty.mono (DedekindCut.left_subset_left_iff.mpr (hge' l (fun t ht => hl ht))) l.2.1,
      Set.Nonempty.mono (DedekindCut.right_subset_right_iff.mpr (hle' t0 ht0)) t0.2.2⟩
  refine ⟨⟨⟨sSup (Subtype.val '' T), hmem⟩, ?_, ?_⟩, ⟨⟨sInf (Subtype.val '' T), hmem'⟩, ?_, ?_⟩⟩
  · exact fun t ht => hbCutS_le_iff.mpr (hle t ht)
  · exact fun v hv => hbCutS_le_iff.mpr (hge v (fun t ht => hv ht))
  · exact fun t ht => hbCutS_le_iff.mpr (hle' t ht)
  · exact fun v hv => hbCutS_le_iff.mpr (hge' v (fun t ht => hv ht))

private theorem hbCutS_ccc [DenselyOrdered P] [Nonempty P] (hc : LinOrderCCC P) :
    LinOrderCCC (hbCutS P) := by
  unfold LinOrderCCC
  intro F hF hdisj
  have key : ∀ I : Set (hbCutS P), (∃ a b : hbCutS P, I = Set.Ioo a b) → I.Nonempty →
      ∃ x0 x1 : P, x0 < x1 ∧ ∀ y : P, x0 < y → y < x1 → hbCutEmb y ∈ I := by
    rintro I ⟨a, b, rfl⟩ ⟨c, hac, hcb⟩
    obtain ⟨x0, h0a, h0c⟩ := hbCutEmb_between hac
    obtain ⟨x1, h1c, h1b⟩ := hbCutEmb_between hcb
    have hx : x0 < x1 := hbCutEmb_lt_iff.mp (h0c.trans h1c)
    exact ⟨x0, x1, hx, fun y hy0 hy1 =>
      ⟨h0a.trans (hbCutEmb_lt_iff.mpr hy0), (hbCutEmb_lt_iff.mpr hy1).trans h1b⟩⟩
  choose! g0 g1 hg using key
  have hlt : ∀ I ∈ F, g0 I < g1 I := fun I hI => (hg I (hF I hI).1 (hF I hI).2).1
  have hmem : ∀ I ∈ F, ∀ y : P, g0 I < y → y < g1 I → hbCutEmb y ∈ I := fun I hI y h1 h2 =>
    (hg I (hF I hI).1 (hF I hI).2).2 y h1 h2
  have hG1 : ∀ J ∈ (fun I => Set.Ioo (g0 I) (g1 I)) '' F,
      (∃ a b : P, J = Set.Ioo a b) ∧ J.Nonempty := by
    rintro J ⟨I, hI, rfl⟩
    exact ⟨⟨_, _, rfl⟩, Set.nonempty_Ioo.mpr (hlt I hI)⟩
  have hdisjG : ((fun I => Set.Ioo (g0 I) (g1 I)) '' F).PairwiseDisjoint id := by
    rintro _ ⟨I, hI, rfl⟩ _ ⟨I', hI', rfl⟩ hne
    have hII : I ≠ I' := by
      rintro rfl
      exact hne rfl
    refine Set.disjoint_left.mpr fun y hy1 hy2 => ?_
    exact Set.disjoint_left.mp (hdisj hI hI' hII) (hmem I hI y hy1.1 hy1.2)
      (hmem I' hI' y hy2.1 hy2.2)
  have hGc := hc _ hG1 hdisjG
  have hinj : Set.InjOn (fun I => Set.Ioo (g0 I) (g1 I)) F := by
    intro I hI I' hI' heq
    by_contra hne
    obtain ⟨y, hy⟩ := Set.nonempty_Ioo.mpr (hlt I hI)
    have hy' : y ∈ Set.Ioo (g0 I') (g1 I') := by
      simp only at heq
      rw [← heq]
      exact hy
    exact Set.disjoint_left.mp (hdisj hI hI' hne) (hmem I hI y hy.1 hy.2)
      (hmem I' hI' y hy'.1 hy'.2)
  exact Set.MapsTo.countable_of_injOn (fun I hI => Set.mem_image_of_mem _ hI) hinj hGc

private theorem hbCutS_not_separable [DenselyOrdered P] [Nonempty P]
    (hns : ¬ IsSeparableLinOrder P) : ¬ IsSeparableLinOrder (hbCutS P) := by
  rintro hsep
  unfold IsSeparableLinOrder at hsep
  obtain ⟨C, hC, hCd⟩ := hsep
  have key : ∀ q : hbCutS P × hbCutS P, ∃ x : P,
      q.1 < q.2 → (q.1 < hbCutEmb x ∧ hbCutEmb x < q.2) := by
    rintro ⟨a, b⟩
    by_cases hab : a < b
    · obtain ⟨x, h1, h2⟩ := hbCutEmb_between hab
      exact ⟨x, fun _ => ⟨h1, h2⟩⟩
    · exact ⟨Classical.arbitrary P, fun h => absurd h hab⟩
  choose g hg using key
  apply hns
  unfold IsSeparableLinOrder
  refine ⟨g '' (C ×ˢ C), (hC.prod hC).image g, ?_⟩
  intro x y hxy
  obtain ⟨c, hcC, hxc, hcy⟩ := hCd (hbCutEmb x) (hbCutEmb y) (hbCutEmb_lt_iff.mpr hxy)
  obtain ⟨c1, hc1, hxc1, hc1c⟩ := hCd (hbCutEmb x) c hxc
  obtain ⟨c2, hc2, hcc2, hc2y⟩ := hCd c (hbCutEmb y) hcy
  have h12 : c1 < c2 := hc1c.trans hcc2
  obtain ⟨hl, hr⟩ := hg (c1, c2) h12
  exact ⟨g (c1, c2), ⟨(c1, c2), ⟨hc1, hc2⟩, rfl⟩,
    hbCutEmb_lt_iff.mp (hxc1.trans hl), hbCutEmb_lt_iff.mp (hr.trans hc2y)⟩

end CutCompletion

/-- Halbeisen 20.S.construct_suslin_enough. If some linearly ordered set is dense, unbounded and satisfies
the chain condition but is not separable, then a Suslin line exists. -/
theorem exists_suslinLine_of_dense_unbounded_ccc_not_separable :
    (∃ (P : Type u) (_ : LinearOrder P),
        DenselyOrdered P ∧ IsUnboundedLinOrder P ∧ LinOrderCCC P ∧ ¬ IsSeparableLinOrder P) →
      ∃ (S : Type u) (_ : LinearOrder S), IsSuslinLine S := by
  rintro ⟨P, hP, hd, hu, hc, hns⟩
  have : DenselyOrdered P := hd
  have hne : Nonempty P := by
    by_contra h
    exact hns (by
      unfold IsSeparableLinOrder
      exact ⟨∅, Set.countable_empty, fun a _ _ => (h ⟨a⟩).elim⟩)
  have : Nonempty P := hne
  refine ⟨hbCutS P, inferInstance, ?_⟩
  unfold IsSuslinLine
  exact ⟨hbCutS_densely, hbCutS_unbounded hu, hbCutS_complete, hbCutS_ccc hc,
    hbCutS_not_separable hns⟩

end Halbeisen

end S_construct_suslin_enough

section S_branch_downward_closed

/-!
## Halbeisen 20.S.branch_downward_closed: branches are closed under going down

In a tree `(T, <)`, a branch is a maximal linearly ordered subset. The item observes that a branch
contains every element lying below or equal to any of its elements. The Lean takes the tree as a
type `T` with a strict relation `lt`, assumed to satisfy the glossary's `OrderTree.IsOrderTree` (the
chapter's standing requirement that `T` is a tree), and the branch as a set `b` satisfying
`OrderTree.IsBranch`. The book's `y ≤ x` is rendered as `lt y x ∨ y = x`.

This file formalizes the single claim of the item; the item's proof is omitted in the book as obvious,
and no deferred part is involved. The proof adjoins to the branch all predecessors of `x`, checks that
the enlarged set is still linearly ordered, and concludes from maximality that nothing was added.
-/

namespace Halbeisen

universe u

/-- Two elements `a`, `d` that are each below or equal to `x` are comparable, provided they are
distinct: the predecessors of `x` form a well-order. -/
private theorem comparable_of_le_root {T : Type u} {lt : T → T → Prop}
    (htree : OrderTree.IsOrderTree.{u} lt) (x a d : T)
    (ha : lt a x ∨ a = x) (hd : lt d x ∨ d = x) (hne : a ≠ d) : lt a d ∨ lt d a := by
  have := htree.2.1 x
  rcases ha with ha | ha <;> rcases hd with hd | hd
  · rcases trichotomous_of (fun p q : {z // lt z x} => lt p.1 q.1) ⟨a, ha⟩ ⟨d, hd⟩ with h | h | h
    · exact Or.inl h
    · exact absurd (congrArg Subtype.val h) hne
    · exact Or.inr h
  · rw [hd]
    exact Or.inl ha
  · rw [ha]
    exact Or.inr hd
  · exact absurd (ha.trans hd.symm) hne

/-- An element `a` of a linearly ordered set `b` containing `x` is comparable with every element
`y` at or below `x`, provided `a ≠ y`. -/
private theorem comparable_of_mem_branch {T : Type u} {lt : T → T → Prop}
    (htree : OrderTree.IsOrderTree.{u} lt) {b : Set T} (hb : OrderTree.IsLinearSubset lt b)
    {x : T} (hx : x ∈ b) {a : T} (ha : a ∈ b) {y : T} (hy : lt y x ∨ y = x) (hne : a ≠ y) :
    lt a y ∨ lt y a := by
  have hso := htree.1
  rcases hy with hy | hy
  · by_cases hax : a = x
    · rw [hax]
      exact Or.inr hy
    · rcases hb a ha x hx hax with h | h
      · exact comparable_of_le_root htree x a y (Or.inl h) (Or.inl hy) hne
      · exact Or.inr (hso.trans y x a hy h)
  · rw [hy] at hne ⊢
    exact hb a ha x hx hne

/-- Halbeisen 20.S.branch_downward_closed. In a tree, if `b` is a branch and `x ∈ b`, then every
element at or below `x` lies in `b`. -/
theorem branch_downward_closed {T : Type u} (lt : T → T → Prop)
    (htree : OrderTree.IsOrderTree.{u} lt) (b : Set T) (hb : OrderTree.IsBranch lt b)
    (x : T) (hx : x ∈ b) :
    {y : T | lt y x ∨ y = x} ⊆ b := by
  have hlin : OrderTree.IsLinearSubset lt (b ∪ {y : T | lt y x ∨ y = x}) := by
    intro a ha d hd hne
    rcases ha with ha | ha <;> rcases hd with hd | hd
    · exact hb.1 a ha d hd hne
    · exact comparable_of_mem_branch htree hb.1 hx ha hd hne
    · exact (comparable_of_mem_branch htree hb.1 hx hd ha hne.symm).symm
    · exact comparable_of_le_root htree x a d ha hd hne
  have hsub : b ∪ {y : T | lt y x ∨ y = x} ⊆ b := hb.2 _ hlin Set.subset_union_left
  intro y hy
  exact hsub (Set.mem_union_right _ hy)

end Halbeisen

end S_branch_downward_closed

section I20_2

/-!
## Halbeisen 20.2: Suslin lines and Suslin trees

The item says that a Suslin line exists exactly when a Suslin tree exists. Both notions are the
glossary's `IsSuslinLine` and `OrderTree.IsSuslinTree`, and the claim is stated for linear orders and
trees living in the universe `u`, as the chapter's general notions are. The existence of a Suslin line
is the existence of a linear order `P` with an instance `LinearOrder P` satisfying `IsSuslinLine`, and
the existence of a Suslin tree is the existence of a relation `lt` on a type `T` satisfying
`OrderTree.IsSuslinTree`. The statement takes no hypothesis. Nothing from the item is deferred.

The proof of (⇒) follows the book: non-degenerate closed intervals are chosen along `ω₁`, each
avoiding the endpoints of the earlier ones, and with an added root they form a Suslin tree, an
interval lying below the intervals inside its interior. The chain condition bounds anti-chains and
branches, and the height is `ω₁` because the tree is uncountable while its levels are countable.

The proof of (⇐) keeps the book's plan (a linear order on paths through the tree, made complete by
Lemma 20.1) but replaces the normalisation of the tree by a direct choice of points. Call a node
big when uncountably many nodes lie above it. The points are the predecessor sets shared by two
distinct big nodes; every node gets a non-zero integer label, injective on each level, and of the
two big nodes over each point one is labelled positively and the other negatively. Points are
compared lexicographically by the labels of their nodes, level by level. The points through a node
form a convex set, and every non-empty open interval contains all points through some big node;
this gives density, unboundedness and the chain condition. Non-separability comes from big nodes at
arbitrarily high levels.
-/

namespace Halbeisen

universe u

open Set OrderTree

/-! ### General facts about trees -/

section TreeFacts

variable {T : Type u} {lt : T → T → Prop}

/-- A strict order whose predecessor sets are well-ordered: a tree without the root requirement. -/
private abbrev TreeLike (lt : T → T → Prop) : Prop :=
  IsStrictOrder T lt ∧ ∀ x : T, IsWellOrder {y // lt y x} (fun a b => lt a.1 b.1)

private theorem treeLike_of_isOrderTree (h : IsOrderTree lt) : TreeLike lt := ⟨h.1, h.2.1⟩

private theorem tl_trans (h : TreeLike lt) {a b c : T} (h1 : lt a b) (h2 : lt b c) : lt a c :=
  h.1.toIsTrans.trans _ _ _ h1 h2

private theorem tl_irrefl (h : TreeLike lt) (a : T) : ¬ lt a a :=
  h.1.toIrrefl.irrefl a

/-- The order type of a predecessor `z` of `y` is its position among the predecessors of `y`. -/
private theorem ht_eq_typein (h : TreeLike lt) {z y : T} (hzy : lt z y) :
    treeOrderType lt z =
      @Ordinal.typein {w // lt w y} (fun a b => lt a.1 b.1) (h.2 y) ⟨z, hzy⟩ := by
  have := h.2 y
  have := h.2 z
  rw [treeOrderType_eq lt z (h.2 z), ← Ordinal.type_subrel]
  exact RelIso.ordinalType_congr
    { toFun := fun w => ⟨⟨w.1, tl_trans h w.2 hzy⟩, w.2⟩
      invFun := fun w => ⟨w.1.1, w.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_rel_iff' := Iff.rfl }

private theorem ht_lt (h : TreeLike lt) {x y : T} (hxy : lt x y) :
    treeOrderType lt x < treeOrderType lt y := by
  have := h.2 y
  rw [ht_eq_typein h hxy, treeOrderType_eq lt y (h.2 y)]
  exact Ordinal.typein_lt_type _ _

private theorem exists_pred_ht (h : TreeLike lt) {y : T} {δ : Ordinal.{u}}
    (hδ : δ < treeOrderType lt y) : ∃ w, lt w y ∧ treeOrderType lt w = δ := by
  have := h.2 y
  rw [treeOrderType_eq lt y (h.2 y)] at hδ
  refine ⟨(Ordinal.enum (fun a b : {w // lt w y} => lt a.1 b.1) ⟨δ, hδ⟩).1,
    (Ordinal.enum (fun a b : {w // lt w y} => lt a.1 b.1) ⟨δ, hδ⟩).2, ?_⟩
  rw [ht_eq_typein h (Ordinal.enum (fun a b : {w // lt w y} => lt a.1 b.1) ⟨δ, hδ⟩).2]
  exact Ordinal.typein_enum _ hδ

private theorem preds_trich (h : TreeLike lt) {a b y : T} (ha : lt a y) (hb : lt b y) :
    lt a b ∨ a = b ∨ lt b a := by
  have := h.2 y
  rcases trichotomous_of (fun a b : {w // lt w y} => lt a.1 b.1) ⟨a, ha⟩ ⟨b, hb⟩ with h1 | h1 | h1
  · exact Or.inl h1
  · exact Or.inr (Or.inl (congrArg Subtype.val h1))
  · exact Or.inr (Or.inr h1)

/-- Two elements below or equal to a common element, of smaller and larger order type. -/
private theorem lt_of_le_le_ht (h : TreeLike lt) {a b y : T} (ha : a = y ∨ lt a y)
    (hb : b = y ∨ lt b y) (hab : treeOrderType lt a < treeOrderType lt b) : lt a b := by
  rcases ha with rfl | ha
  · rcases hb with rfl | hb
    · exact absurd hab (lt_irrefl _)
    · exact absurd (ht_lt h hb) (not_lt.2 hab.le)
  · rcases hb with rfl | hb
    · exact ha
    · rcases preds_trich h ha hb with h1 | rfl | h1
      · exact h1
      · exact absurd hab (lt_irrefl _)
      · exact absurd (ht_lt h h1) (not_lt.2 hab.le)

private theorem eq_of_le_le_ht (h : TreeLike lt) {a b y : T} (ha : a = y ∨ lt a y)
    (hb : b = y ∨ lt b y) (hab : treeOrderType lt a = treeOrderType lt b) : a = b := by
  rcases ha with rfl | ha
  · rcases hb with rfl | hb
    · rfl
    · exact absurd hab (ht_lt h hb).ne'
  · rcases hb with rfl | hb
    · exact absurd hab (ht_lt h ha).ne
    · rcases preds_trich h ha hb with h1 | h1 | h1
      · exact absurd hab (ht_lt h h1).ne
      · exact h1
      · exact absurd hab (ht_lt h h1).ne'

private theorem tl_wf (h : TreeLike lt) : WellFounded lt :=
  Subrelation.wf (fun hxy => ht_lt h hxy) (InvImage.wf (treeOrderType lt) wellFounded_lt)

private theorem level_isAntichain (h : TreeLike lt) (α : Ordinal.{u}) :
    IsAntichain lt (level lt α) := fun x hx y hy _ hxy => by
  have hx' : treeOrderType lt x = α := hx
  have hy' : treeOrderType lt y = α := hy
  exact (ht_lt h hxy).ne (hx'.trans hy'.symm)

private theorem ht_lt_height (x : T) : treeOrderType lt x < height lt :=
  lt_of_lt_of_le (lt_add_one _) (le_ciSup Ordinal.bddAbove_of_small x)

/-- A countable linearly ordered subset of a tree is a countable branch in the sense of its
length. -/
private theorem isCountableBranch_of_countable (h : TreeLike lt) {b : Set T}
    (hb : IsLinearSubset lt b) (hc : b.Countable) : IsCountableBranch lt b := by
  have : IsWellOrder ↥b (fun x y : ↥b => lt x y) :=
    { trichotomous := fun x y h1 h2 => by
        by_contra hne
        rcases hb x.1 x.2 y.1 y.2 (fun e => hne (Subtype.ext e)) with h3 | h3
        · exact h1 h3
        · exact h2 h3
      wf := InvImage.wf Subtype.val (tl_wf h) }
  exact (isCountableBranch_iff_countable ⟨inferInstance, rfl⟩).2 hc

end TreeFacts

/-! ### The first uncountable ordinal -/

section OmegaOne

private theorem countable_Iio_of_lt_I20_2 {α : Ordinal.{u}} (hα : α < omegaOneAt.{u}) :
    (Iio α).Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable, Ordinal.cardinalMk_Iio]
  exact Cardinal.lift_le_aleph0.2 (Cardinal.lt_aleph_one_iff.1 (Cardinal.lt_ord.1 hα))

private theorem not_countable_Iio_omegaOneAt : ¬ (Iio omegaOneAt.{u}).Countable := by
  intro h
  rw [← Cardinal.le_aleph0_iff_set_countable, Ordinal.cardinalMk_Iio, Cardinal.lift_le_aleph0,
    omegaOneAt, Cardinal.card_ord] at h
  exact absurd h (not_le.2 Cardinal.aleph0_lt_aleph_one)

private theorem type_lt_omegaOneAt {α : Type u} (r : α → α → Prop) [IsWellOrder α r]
    [Countable α] : Ordinal.type r < omegaOneAt.{u} :=
  Cardinal.lt_ord.2 (by rw [Ordinal.card_type]; exact Cardinal.lt_aleph_one_iff.2 Cardinal.mk_le_aleph0)

private theorem add_one_lt_omegaOneAt {α : Ordinal.{u}} (hα : α < omegaOneAt.{u}) :
    α + 1 < omegaOneAt.{u} := by
  rw [← Order.succ_eq_add_one]
  exact (Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)).succ_lt hα

private theorem iSup_lt_omegaOneAt {ι : Type u} [Countable ι] (f : ι → Ordinal.{u})
    (hf : ∀ i, f i < omegaOneAt.{u}) : ⨆ i, f i < omegaOneAt.{u} :=
  Ordinal.iSup_lt_of_lt_cof (by
    rw [omegaOneAt, Cardinal.isRegular_aleph_one.cof_ord]
    exact Cardinal.lt_aleph_one_iff.2 Cardinal.mk_le_aleph0) hf

end OmegaOne

/-! ### From a Suslin tree to a Suslin line

The points of the line are the predecessor sets shared by two distinct nodes, each with uncountably
many nodes above it. Each node carries a non-zero integer label, injective on each level; at every
such shared set one of the two nodes is labelled positively and the other negatively. A point is
coded by the function sending a level to the label of its node at that level (zero past its end),
and points are ordered lexicographically by their codes. -/

section TreeToLine

variable {T : Type u} {lt : T → T → Prop}

/-- A node with uncountably many nodes above it. -/
private def Big (lt : T → T → Prop) (x : T) : Prop :=
  ¬ (treeAbove lt x).Countable

private theorem big_of_le (h : TreeLike lt) {w x : T} (hwx : w = x ∨ lt w x) (hx : Big lt x) :
    Big lt w := by
  rcases hwx with rfl | hwx
  · exact hx
  · exact fun hc => hx (hc.mono fun y (hy : lt x y) => (show lt w y from tl_trans h hwx hy))

private theorem ht_lt_omegaOne (hT : IsSuslinTree lt) (x : T) :
    treeOrderType lt x < omegaOneAt.{u} :=
  hT.2.1 ▸ ht_lt_height x

private theorem level_countable_I20_2 (hT : IsSuslinTree lt) (α : Ordinal.{u}) :
    (level lt α).Countable :=
  hT.2.2.2 _ (level_isAntichain (treeLike_of_isOrderTree hT.1) α)

private theorem countable_ht_le (hT : IsSuslinTree lt) {α : Ordinal.{u}}
    (hα : α < omegaOneAt.{u}) : {w : T | treeOrderType lt w ≤ α}.Countable := by
  have hsub : {w : T | treeOrderType lt w ≤ α} ⊆ ⋃ β ∈ Iio (α + 1), level lt β := fun w hw =>
    mem_biUnion (show treeOrderType lt w ∈ Iio (α + 1) from mem_Iio.2 (Order.lt_add_one_iff.2 hw))
      (show w ∈ level lt (treeOrderType lt w) from rfl)
  exact ((countable_Iio_of_lt_I20_2 (add_one_lt_omegaOneAt hα)).biUnion
    fun β _ => level_countable_I20_2 hT β).mono hsub

/-- Above a node with uncountably many successors there is such a node on every higher level
below `ω₁`. -/
private theorem exists_big_above (hT : IsSuslinTree lt) {x : T} (hx : Big lt x)
    {α : Ordinal.{u}} (hxα : treeOrderType lt x < α) (hα : α < omegaOneAt.{u}) :
    ∃ y, lt x y ∧ treeOrderType lt y = α ∧ Big lt y := by
  have h := treeLike_of_isOrderTree hT.1
  by_contra hno
  apply hx
  have hsub : treeAbove lt x ⊆ {w | treeOrderType lt w ≤ α} ∪
      ⋃ y ∈ level lt α ∩ treeAbove lt x, treeAbove lt y := by
    intro w (hw : lt x w)
    by_cases hwα : treeOrderType lt w ≤ α
    · exact Or.inl hwα
    · obtain ⟨y, hyw, hy⟩ := exists_pred_ht h (not_le.1 hwα)
      have hxy : lt x y := lt_of_le_le_ht h (Or.inr hw) (Or.inr hyw) (by rw [hy]; exact hxα)
      exact Or.inr (mem_biUnion (show y ∈ level lt α ∩ treeAbove lt x from ⟨hy, hxy⟩) hyw)
  refine ((countable_ht_le hT hα).union ?_).mono hsub
  refine ((level_countable_I20_2 hT α).mono inter_subset_left).biUnion fun y hy => ?_
  by_contra hc
  exact hno ⟨y, hy.2, hy.1, hc⟩

private theorem root_big (hT : IsSuslinTree lt) {r : T} (hr : level lt 0 = {r}) : Big lt r := by
  have h := treeLike_of_isOrderTree hT.1
  intro hc
  have hall : (univ : Set T) ⊆ insert r (treeAbove lt r) := by
    intro x _
    by_cases hx : treeOrderType lt x = 0
    · left
      have hx' : x ∈ level lt 0 := hx
      rw [hr] at hx'
      exact hx'
    · right
      obtain ⟨w, hwx, hw⟩ := exists_pred_ht h (pos_iff_ne_zero.2 hx)
      have hw' : w ∈ level lt 0 := hw
      rw [hr, mem_singleton_iff] at hw'
      subst hw'
      exact hwx
  have : Countable T := countable_univ_iff.1 ((hc.insert r).mono hall)
  have hlt := iSup_lt_omegaOneAt (fun x : T => treeOrderType lt x + 1)
    fun x => add_one_lt_omegaOneAt (ht_lt_omegaOne hT x)
  exact (ne_of_lt hlt) hT.2.1

private theorem exists_big_gt (hT : IsSuslinTree lt) {α : Ordinal.{u}}
    (hα : α < omegaOneAt.{u}) : ∃ y, Big lt y ∧ α < treeOrderType lt y := by
  obtain ⟨r, hr⟩ := hT.1.2.2
  have hr0 : treeOrderType lt r = 0 := by
    have : r ∈ level lt 0 := by rw [hr]; exact mem_singleton r
    exact this
  obtain ⟨y, -, hy, hyb⟩ := exists_big_above hT (root_big hT hr)
    (show treeOrderType lt r < α + 1 by rw [hr0]; exact (zero_le).trans_lt (lt_add_one α))
    (add_one_lt_omegaOneAt hα)
  exact ⟨y, hyb, by rw [hy]; exact lt_add_one α⟩

/-- In a Suslin tree every linearly ordered set is countable, since it lies in a branch. -/
private theorem linear_countable (hT : IsSuslinTree lt) {K : Set T} (hK : IsLinearSubset lt K) :
    K.Countable := by
  obtain ⟨M, hM, hKM⟩ := IsChain.exists_maxChain (r := lt) (c := K)
    (fun x hx y hy hne => hK x hx y hy hne)
  have hb : IsBranch lt M := ⟨fun x hx y hy hne => hM.1 hx hy hne,
    fun c hc hMc => (hM.2 (fun x hx y hy hne => hc x hx y hy hne) hMc).ge⟩
  obtain ⟨α, hα, hc⟩ := hT.2.2.1 M hb
  exact ((countable_Iio_iff_of_isBranchLength hα).1 hc).mono hKM

private theorem exists_incomparable (hT : IsSuslinTree lt) {y : T} (hy : Big lt y) :
    ∃ u v, (y = u ∨ lt y u) ∧ (y = v ∨ lt y v) ∧ Big lt u ∧ Big lt v ∧ u ≠ v ∧ ¬ lt u v ∧
      ¬ lt v u := by
  by_contra hno
  let K : Set T := {w | (y = w ∨ lt y w) ∧ Big lt w}
  have hK : IsLinearSubset lt K := by
    intro u hu v hv hne
    by_contra hc
    push Not at hc
    exact hno ⟨u, v, hu.1, hv.1, hu.2, hv.2, hne, hc.1, hc.2⟩
  have : Countable ↥K := (linear_countable hT hK).to_subtype
  have hβ := iSup_lt_omegaOneAt (fun w : ↥K => treeOrderType lt w.1)
    fun w => ht_lt_omegaOne hT w.1
  have hyβ : treeOrderType lt y ≤ ⨆ w : ↥K, treeOrderType lt w.1 :=
    le_ciSup (f := fun w : ↥K => treeOrderType lt w.1) Ordinal.bddAbove_of_small
      ⟨y, Or.inl rfl, hy⟩
  obtain ⟨w, hyw, hw, hwb⟩ := exists_big_above hT hy
    (hyβ.trans_lt (lt_add_one _)) (add_one_lt_omegaOneAt hβ)
  have hwβ : treeOrderType lt w ≤ ⨆ w : ↥K, treeOrderType lt w.1 :=
    le_ciSup (f := fun w : ↥K => treeOrderType lt w.1) Ordinal.bddAbove_of_small
      ⟨w, Or.inr hyw, hwb⟩
  rw [hw] at hwβ
  exact absurd hwβ (not_le.2 (lt_add_one _))

private theorem le_trans' (h : TreeLike lt) {a b c : T} (h1 : a = b ∨ lt a b)
    (h2 : b = c ∨ lt b c) : a = c ∨ lt a c := by
  rcases h1 with rfl | h1
  · exact h2
  · rcases h2 with rfl | h2
    · exact Or.inr h1
    · exact Or.inr (tl_trans h h1 h2)

private theorem split_aux (h : TreeLike lt) {y u v w₀ : T} (huv : u ≠ v) (hvu : ¬ lt v u)
    (hyu : y = u ∨ lt y u) (hyv : y = v ∨ lt y v) (hbu : Big lt u) (hbv : Big lt v)
    (hw₀u : w₀ = u ∨ lt w₀ u) (hw₀v : ¬ (w₀ = v ∨ lt w₀ v))
    (hmin : ∀ w, treeOrderType lt w < treeOrderType lt w₀ →
      ((w = u ∨ lt w u) ↔ (w = v ∨ lt w v))) :
    ∃ a b, a ≠ b ∧ Big lt a ∧ Big lt b ∧ predecessors lt a = predecessors lt b ∧ lt y a := by
  have hle : treeOrderType lt w₀ ≤ treeOrderType lt v := by
    by_contra hlt
    rcases (hmin v (not_le.1 hlt)).2 (Or.inl rfl) with h1 | h1
    · exact huv h1.symm
    · exact hvu h1
  obtain ⟨v', hv'v, hv'⟩ : ∃ v', (v' = v ∨ lt v' v) ∧
      treeOrderType lt v' = treeOrderType lt w₀ := by
    rcases hle.lt_or_eq with hlt | heq
    · obtain ⟨v', h1, h2⟩ := exists_pred_ht h hlt
      exact ⟨v', Or.inr h1, h2⟩
    · exact ⟨v, Or.inl rfl, heq.symm⟩
  refine ⟨w₀, v', ?_, big_of_le h hw₀u hbu, big_of_le h hv'v hbv, ?_, ?_⟩
  · rintro rfl
    exact hw₀v hv'v
  · ext w
    constructor
    · intro hw
      have hw' : lt w w₀ := hw
      have hwht := ht_lt h hw'
      have hwv := (hmin w hwht).1 (le_trans' h (Or.inr hw') hw₀u)
      exact lt_of_le_le_ht h hwv hv'v (by rw [hv']; exact hwht)
    · intro hw
      have hw' : lt w v' := hw
      have hwht : treeOrderType lt w < treeOrderType lt w₀ := by
        rw [← hv']; exact ht_lt h hw'
      have hwu := (hmin w hwht).2 (le_trans' h (Or.inr hw') hv'v)
      exact lt_of_le_le_ht h hwu hw₀u hwht
  · have hyht : treeOrderType lt y < treeOrderType lt w₀ := by
      by_contra hge
      rcases (not_lt.1 hge).lt_or_eq with hlt | heq
      · exact hw₀v (le_trans' h (Or.inr (lt_of_le_le_ht h hw₀u hyu hlt)) hyv)
      · have := eq_of_le_le_ht h hw₀u hyu heq
        subst this
        exact hw₀v hyv
    exact lt_of_le_le_ht h hyu hw₀u hyht

/-- Above every node with uncountably many successors, two distinct such nodes share their
predecessors. -/
private theorem exists_split (hT : IsSuslinTree lt) {y : T} (hy : Big lt y) :
    ∃ a b, a ≠ b ∧ Big lt a ∧ Big lt b ∧ predecessors lt a = predecessors lt b ∧ lt y a := by
  have h := treeLike_of_isOrderTree hT.1
  obtain ⟨u, v, hyu, hyv, hbu, hbv, huv, huv', hvu⟩ := exists_incomparable hT hy
  let D : Set Ordinal.{u} := {δ | ∃ w, treeOrderType lt w = δ ∧
    (((w = u ∨ lt w u) ∧ ¬ (w = v ∨ lt w v)) ∨ ((w = v ∨ lt w v) ∧ ¬ (w = u ∨ lt w u)))}
  have hD : D.Nonempty := ⟨_, u, rfl, Or.inl ⟨Or.inl rfl, by
    rintro (h1 | h1)
    · exact huv h1
    · exact huv' h1⟩⟩
  obtain ⟨w₀, hw₀, hw₀'⟩ := csInf_mem hD
  have hmin : ∀ w, treeOrderType lt w < treeOrderType lt w₀ →
      ((w = u ∨ lt w u) ↔ (w = v ∨ lt w v)) := by
    intro w hw
    have hnot : treeOrderType lt w ∉ D :=
      notMem_of_lt_csInf (by rw [← hw₀]; exact hw) (OrderBot.bddBelow D)
    by_contra hne
    exact hnot ⟨w, rfl, by tauto⟩
  rcases hw₀' with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact split_aux h huv hvu hyu hyv hbu hbv h1 h2 hmin
  · exact split_aux h (Ne.symm huv) huv' hyv hyu hbv hbu h1 h2 fun w hw => (hmin w hw).symm

/-- The points of the line: predecessor sets of two distinct nodes with uncountably many nodes
above each. -/
private def lineSet (lt : T → T → Prop) : Set (Set T) :=
  {p | ∃ a b, a ≠ b ∧ Big lt a ∧ Big lt b ∧ predecessors lt a = p ∧ predecessors lt b = p}

/-- The points of the line, as a type. -/
@[ext]
private structure Line (lt : T → T → Prop) : Type u where
  /-- The predecessor set of the point. -/
  val : Set T
  /-- The predecessor set is shared by two suitable nodes. -/
  prop : val ∈ lineSet lt

/-- The node above a point that will be labelled positively. -/
private noncomputable def posExt (p : Line lt) : T :=
  Classical.choose p.2

/-- The node above a point that will be labelled negatively. -/
private noncomputable def negExt (p : Line lt) : T :=
  Classical.choose (Classical.choose_spec p.2)

private theorem ext_spec (p : Line lt) :
    posExt p ≠ negExt p ∧ Big lt (posExt p) ∧ Big lt (negExt p) ∧
      predecessors lt (posExt p) = p.1 ∧ predecessors lt (negExt p) = p.1 :=
  Classical.choose_spec (Classical.choose_spec p.2)

/-- An enumeration of a level by natural numbers, injective when the level is countable. -/
private noncomputable def levelEnum (lt : T → T → Prop) (α : Ordinal.{u}) : T → ℕ :=
  open Classical in
  if h : ∃ f : T → ℕ, InjOn f (level lt α) then Classical.choose h else fun _ => 0

private theorem levelEnum_injOn (hT : IsSuslinTree lt) (α : Ordinal.{u}) :
    InjOn (levelEnum lt α) (level lt α) := by
  have hex := countable_iff_exists_injOn.1 (level_countable_I20_2 hT α)
  unfold levelEnum
  rw [dite_eq_left hex]
  exact Classical.choose_spec hex

/-- The label of a node: non-zero, injective on each level, negative exactly at the nodes chosen
as `negExt`. -/
private noncomputable def label (lt : T → T → Prop) (x : T) : ℤ :=
  open Classical in
  if ∃ hp : predecessors lt x ∈ lineSet lt, negExt (lt := lt) ⟨predecessors lt x, hp⟩ = x then
    -((levelEnum lt (treeOrderType lt x) x : ℤ) + 1)
  else (levelEnum lt (treeOrderType lt x) x : ℤ) + 1

private theorem label_ne_zero (x : T) : label lt x ≠ 0 := by
  unfold label
  split_ifs <;> omega

private theorem label_inj (hT : IsSuslinTree lt) {x y : T}
    (hht : treeOrderType lt x = treeOrderType lt y) (hl : label lt x = label lt y) : x = y := by
  have hc : levelEnum lt (treeOrderType lt x) x = levelEnum lt (treeOrderType lt y) y := by
    unfold label at hl
    split_ifs at hl <;> omega
  rw [← hht] at hc
  exact levelEnum_injOn hT _ (show treeOrderType lt x = treeOrderType lt x from rfl) hht.symm hc

private theorem label_neg (p : Line lt) : label lt (negExt p) < 0 := by
  have hs := ext_spec p
  have hp : predecessors lt (negExt p) ∈ lineSet lt := by rw [hs.2.2.2.2]; exact p.2
  have hq : (⟨predecessors lt (negExt p), hp⟩ : Line lt) = p := Line.ext hs.2.2.2.2
  have hex : ∃ hp : predecessors lt (negExt p) ∈ lineSet lt,
      negExt (lt := lt) ⟨predecessors lt (negExt p), hp⟩ = negExt p := ⟨hp, by rw [hq]⟩
  unfold label
  rw [ite_eq_left hex]
  omega

private theorem label_pos (p : Line lt) : 0 < label lt (posExt p) := by
  have hs := ext_spec p
  have hex : ¬ ∃ hp : predecessors lt (posExt p) ∈ lineSet lt,
      negExt (lt := lt) ⟨predecessors lt (posExt p), hp⟩ = posExt p := by
    rintro ⟨hp, hq⟩
    have hq' : (⟨predecessors lt (posExt p), hp⟩ : Line lt) = p := Line.ext hs.2.2.2.1
    rw [hq'] at hq
    exact hs.1 hq.symm
  unfold label
  rw [ite_eq_right hex]
  omega

/-- The code of a set of nodes: at each level, the label of its node there, or zero. -/
private noncomputable def keyFn (lt : T → T → Prop) (p : Set T) (δ : Ordinal.{u}) : ℤ :=
  open Classical in
  if h : ∃ w ∈ p, treeOrderType lt w = δ then label lt (Classical.choose h) else 0

private theorem keyFn_pred_of_lt (h : TreeLike lt) {w y : T} (hwy : lt w y) :
    keyFn lt (predecessors lt y) (treeOrderType lt w) = label lt w := by
  have hex : ∃ w' ∈ predecessors lt y, treeOrderType lt w' = treeOrderType lt w := ⟨w, hwy, rfl⟩
  unfold keyFn
  rw [dite_eq_left hex]
  obtain ⟨h1, h2⟩ := Classical.choose_spec hex
  rw [eq_of_le_le_ht h (Or.inr h1) (Or.inr hwy) h2]

private theorem keyFn_pred_eq_zero (h : TreeLike lt) {y : T} {δ : Ordinal.{u}}
    (hδ : treeOrderType lt y ≤ δ) : keyFn lt (predecessors lt y) δ = 0 := by
  unfold keyFn
  rw [dite_eq_right]
  rintro ⟨w, hw, rfl⟩
  exact absurd hδ (not_le.2 (ht_lt h hw))

private theorem keyFn_pred_ne_zero_iff (h : TreeLike lt) {y : T} {δ : Ordinal.{u}} :
    keyFn lt (predecessors lt y) δ ≠ 0 ↔ δ < treeOrderType lt y := by
  constructor
  · intro hne
    by_contra hle
    exact hne (keyFn_pred_eq_zero h (not_lt.1 hle))
  · intro hδ
    obtain ⟨w, hw, rfl⟩ := exists_pred_ht h hδ
    rw [keyFn_pred_of_lt h hw]
    exact label_ne_zero w

private theorem keyFn_pred_below (h : TreeLike lt) {z y : T} (hzy : lt z y) {γ : Ordinal.{u}}
    (hγ : γ < treeOrderType lt z) :
    keyFn lt (predecessors lt y) γ = keyFn lt (predecessors lt z) γ := by
  obtain ⟨w, hw, rfl⟩ := exists_pred_ht h hγ
  rw [keyFn_pred_of_lt h hw, keyFn_pred_of_lt h (tl_trans h hw hzy)]

private theorem keyFn_inj (hT : IsSuslinTree lt) {a b : T}
    (hk : keyFn lt (predecessors lt a) = keyFn lt (predecessors lt b)) :
    predecessors lt a = predecessors lt b := by
  have h := treeLike_of_isOrderTree hT.1
  have aux : ∀ {a b : T}, keyFn lt (predecessors lt a) = keyFn lt (predecessors lt b) →
      predecessors lt a ⊆ predecessors lt b := by
    intro a b hk w hw
    have h1 := keyFn_pred_of_lt h (show lt w a from hw)
    rw [hk] at h1
    have hne : keyFn lt (predecessors lt b) (treeOrderType lt w) ≠ 0 := by
      rw [h1]; exact label_ne_zero w
    obtain ⟨w', hw', hht⟩ := exists_pred_ht h ((keyFn_pred_ne_zero_iff h).1 hne)
    rw [← hht, keyFn_pred_of_lt h hw'] at h1
    rw [label_inj hT hht h1] at hw'
    exact hw'
  exact Subset.antisymm (aux hk) (aux hk.symm)

private theorem key_injective_I20_2 (hT : IsSuslinTree lt) :
    Function.Injective (fun p : Line lt => toLex (keyFn lt p.1)) := by
  intro p q hpq
  have hk : keyFn lt p.1 = keyFn lt q.1 := toLex.injective hpq
  apply Line.ext
  rw [← (ext_spec p).2.2.2.1, ← (ext_spec q).2.2.2.1] at hk ⊢
  exact keyFn_inj hT hk

private theorem lex_lt_iff {f g : Ordinal.{u} → ℤ} :
    toLex f < toLex g ↔ ∃ i, (∀ j, j < i → f j = g j) ∧ f i < g i :=
  Iff.rfl

private theorem lex_sandwich {f g k : Ordinal.{u} → ℤ} {ε : Ordinal.{u}}
    (hfk : ∀ j ≤ ε, f j = k j) (h1 : toLex f < toLex g) (h2 : toLex g < toLex k) :
    g ε = f ε := by
  obtain ⟨i, hi, hfg⟩ := lex_lt_iff.1 h1
  obtain ⟨l, hl, hgk⟩ := lex_lt_iff.1 h2
  have hεi : ε < i := by
    by_contra hie
    have hie : i ≤ ε := not_lt.1 hie
    rcases lt_trichotomy l i with hli | rfl | hil
    · rw [← hi l hli, hfk l (hli.le.trans hie)] at hgk
      exact lt_irrefl _ hgk
    · rw [← hfk l hie] at hgk
      exact lt_irrefl _ (hfg.trans hgk)
    · rw [hl i hil, ← hfk i hie] at hfg
      exact lt_irrefl _ hfg
  exact (hi ε hεi).symm

private theorem mem_iff (r : Line lt) (z : T) : z ∈ r.1 ↔ lt z (posExt r) := by
  rw [← (ext_spec r).2.2.2.1]
  rfl

private theorem cone_mono (h : TreeLike lt) {r : Line lt} {z z' : T} (hzz' : lt z z')
    (hz' : z' ∈ r.1) : z ∈ r.1 :=
  (mem_iff r z).2 (tl_trans h hzz' ((mem_iff r z').1 hz'))

private theorem keyFn_of_mem (h : TreeLike lt) {r : Line lt} {z : T} (hz : z ∈ r.1) :
    (∀ γ < treeOrderType lt z, keyFn lt r.1 γ = keyFn lt (predecessors lt z) γ) ∧
      keyFn lt r.1 (treeOrderType lt z) = label lt z := by
  rw [← (ext_spec r).2.2.2.1] at hz ⊢
  exact ⟨fun γ hγ => keyFn_pred_below h hz hγ, keyFn_pred_of_lt h hz⟩

private theorem cone_gt (h : TreeLike lt) (p r : Line lt) (hr : posExt p ∈ r.1) :
    toLex (keyFn lt p.1) < toLex (keyFn lt r.1) := by
  obtain ⟨h1, h2⟩ := keyFn_of_mem h hr
  have hp := (ext_spec p).2.2.2.1
  refine ⟨treeOrderType lt (posExt p), fun j hj => ?_, ?_⟩
  · show keyFn lt p.1 j = keyFn lt r.1 j
    rw [h1 j hj, hp]
  · show keyFn lt p.1 _ < keyFn lt r.1 _
    rw [h2, ← hp, keyFn_pred_eq_zero h le_rfl]
    exact label_pos p

private theorem cone_lt (h : TreeLike lt) (p r : Line lt) (hr : negExt p ∈ r.1) :
    toLex (keyFn lt r.1) < toLex (keyFn lt p.1) := by
  obtain ⟨h1, h2⟩ := keyFn_of_mem h hr
  have hp := (ext_spec p).2.2.2.2
  refine ⟨treeOrderType lt (negExt p), fun j hj => ?_, ?_⟩
  · show keyFn lt r.1 j = keyFn lt p.1 j
    rw [h1 j hj, hp]
  · show keyFn lt r.1 _ < keyFn lt p.1 _
    rw [h2, ← hp, keyFn_pred_eq_zero h le_rfl]
    exact label_neg p

/-- Every non-empty open interval contains all points through some node with uncountably many
nodes above it. -/
private theorem interval_cone (hT : IsSuslinTree lt) {p q : Line lt}
    (hpq : toLex (keyFn lt p.1) < toLex (keyFn lt q.1)) :
    ∃ z, Big lt z ∧ ∀ r : Line lt, z ∈ r.1 →
      toLex (keyFn lt p.1) < toLex (keyFn lt r.1) ∧ toLex (keyFn lt r.1) < toLex (keyFn lt q.1) := by
  have h := treeLike_of_isOrderTree hT.1
  obtain ⟨δ, hδ, hlt⟩ := lex_lt_iff.1 hpq
  by_cases h0 : keyFn lt p.1 δ = 0
  · have hq := (ext_spec q).2.2.2.2
    have hδq : δ < treeOrderType lt (negExt q) := by
      rw [← keyFn_pred_ne_zero_iff h, hq]
      rw [h0] at hlt
      exact hlt.ne'
    refine ⟨negExt q, (ext_spec q).2.2.1, fun r hr => ⟨?_, cone_lt h q r hr⟩⟩
    obtain ⟨h1, -⟩ := keyFn_of_mem h hr
    refine ⟨δ, fun j hj => ?_, ?_⟩
    · show keyFn lt p.1 j = keyFn lt r.1 j
      rw [hδ j hj, h1 j (hj.trans hδq), hq]
    · show keyFn lt p.1 δ < keyFn lt r.1 δ
      rw [h1 δ hδq, hq]
      exact hlt
  · have hp := (ext_spec p).2.2.2.1
    have hδp : δ < treeOrderType lt (posExt p) := by
      rw [← keyFn_pred_ne_zero_iff h, hp]
      exact h0
    refine ⟨posExt p, (ext_spec p).2.1, fun r hr => ⟨cone_gt h p r hr, ?_⟩⟩
    obtain ⟨h1, -⟩ := keyFn_of_mem h hr
    refine ⟨δ, fun j hj => ?_, ?_⟩
    · show keyFn lt r.1 j = keyFn lt q.1 j
      rw [h1 j (hj.trans hδp), hp, hδ j hj]
    · show keyFn lt r.1 δ < keyFn lt q.1 δ
      rw [h1 δ hδp, hp]
      exact hlt

private theorem cone_nonempty (hT : IsSuslinTree lt) {z : T} (hz : Big lt z) :
    ∃ r : Line lt, z ∈ r.1 := by
  obtain ⟨a, b, hab, ha, hb, hpred, hza⟩ := exists_split hT hz
  exact ⟨⟨predecessors lt a, a, b, hab, ha, hb, rfl, hpred.symm⟩, hza⟩

/-- The points through a node form a convex set. -/
private theorem mem_of_between (hT : IsSuslinTree lt) {p q r : Line lt} {z : T} (hp : z ∈ p.1)
    (hq : z ∈ q.1) (h1 : toLex (keyFn lt p.1) < toLex (keyFn lt r.1))
    (h2 : toLex (keyFn lt r.1) < toLex (keyFn lt q.1)) : z ∈ r.1 := by
  have h := treeLike_of_isOrderTree hT.1
  obtain ⟨hp1, hp2⟩ := keyFn_of_mem h hp
  obtain ⟨hq1, hq2⟩ := keyFn_of_mem h hq
  have hagree : ∀ j ≤ treeOrderType lt z, keyFn lt p.1 j = keyFn lt q.1 j := by
    intro j hj
    rcases hj.lt_or_eq with hj | rfl
    · rw [hp1 j hj, hq1 j hj]
    · rw [hp2, hq2]
  have hr := lex_sandwich hagree h1 h2
  rw [hp2] at hr
  rw [← (ext_spec r).2.2.2.1] at hr ⊢
  have hne : keyFn lt (predecessors lt (posExt r)) (treeOrderType lt z) ≠ 0 := by
    rw [hr]; exact label_ne_zero z
  obtain ⟨w, hw, hht⟩ := exists_pred_ht h ((keyFn_pred_ne_zero_iff h).1 hne)
  rw [← hht, keyFn_pred_of_lt h hw] at hr
  rw [← label_inj hT hht hr]
  exact hw

/-- The (⇐) direction: a Suslin tree yields a Suslin line. -/
private theorem exists_suslinLine_of_suslinTree (hT : IsSuslinTree lt) :
    ∃ (P : Type u) (_ : LinearOrder P), IsSuslinLine P := by
  have h := treeLike_of_isOrderTree hT.1
  obtain ⟨r₀, -⟩ := hT.1.2.2
  have : Nonempty T := ⟨r₀⟩
  let _ : LinearOrder (Line lt) :=
    LinearOrder.lift' (fun p => toLex (keyFn lt p.1)) (key_injective_I20_2 hT)
  have hlt : ∀ p q : Line lt, p < q ↔ toLex (keyFn lt p.1) < toLex (keyFn lt q.1) :=
    fun _ _ => Iff.rfl
  have hdense : DenselyOrdered (Line lt) := ⟨fun p q hpq => by
    obtain ⟨z, hz, hcone⟩ := interval_cone hT ((hlt p q).1 hpq)
    obtain ⟨r, hr⟩ := cone_nonempty hT hz
    exact ⟨r, (hlt _ _).2 (hcone r hr).1, (hlt _ _).2 (hcone r hr).2⟩⟩
  have hunb : IsUnboundedLinOrder (Line lt) := fun p => by
    obtain ⟨r₁, hr₁⟩ := cone_nonempty hT (ext_spec p).2.2.1
    obtain ⟨r₂, hr₂⟩ := cone_nonempty hT (ext_spec p).2.1
    exact ⟨⟨r₁, (hlt _ _).2 (cone_lt h p r₁ hr₁)⟩, ⟨r₂, (hlt _ _).2 (cone_gt h p r₂ hr₂)⟩⟩
  have hccc : LinOrderCCC (Line lt) := by
    intro F hF hdisj
    have hsel : ∀ I ∈ F, ∃ z, Big lt z ∧ ∀ r : Line lt, z ∈ r.1 → r ∈ I := by
      intro I hI
      obtain ⟨⟨a, b, rfl⟩, ⟨c, hc⟩⟩ := hF I hI
      obtain ⟨z, hz, hcone⟩ := interval_cone hT ((hlt a b).1 (hc.1.trans hc.2))
      exact ⟨z, hz, fun r hr => ⟨(hlt _ _).2 (hcone r hr).1, (hlt _ _).2 (hcone r hr).2⟩⟩
    choose! φ hφb hφ using hsel
    have key : ∀ I ∈ F, ∀ J ∈ F, (φ I = φ J ∨ lt (φ I) (φ J)) → I = J := by
      intro I hI J hJ hle
      obtain ⟨r, hr⟩ := cone_nonempty hT (hφb J hJ)
      have hrI : r ∈ I := by
        refine hφ I hI r ?_
        rcases hle with he | hl
        · rw [he]; exact hr
        · exact cone_mono h hl hr
      by_contra hne
      exact Set.disjoint_left.1 (hdisj hI hJ hne) hrI (hφ J hJ r hr)
    have hinj : InjOn φ F := fun I hI J hJ he => key I hI J hJ (Or.inl he)
    have hanti : IsAntichain lt (φ '' F) := by
      rintro _ ⟨I, hI, rfl⟩ _ ⟨J, hJ, rfl⟩ hne hl
      exact hne (congrArg φ (key I hI J hJ (Or.inr hl)))
    exact countable_of_injective_of_countable_image hinj (hT.2.2.2 _ hanti)
  have hns : ¬ IsSeparableLinOrder (Line lt) := by
    rintro ⟨C, hC, hCd⟩
    have : Countable ↥C := hC.to_subtype
    have hβ := iSup_lt_omegaOneAt (fun c : ↥C => treeOrderType lt (posExt c.1))
      fun c => ht_lt_omegaOne hT _
    obtain ⟨z, hz, hzβ⟩ := exists_big_gt hT hβ
    obtain ⟨p, hp⟩ := cone_nonempty hT hz
    obtain ⟨q, hq⟩ := cone_nonempty hT (ext_spec p).2.1
    have hpq := cone_gt h p q hq
    have hzq : z ∈ q.1 :=
      (mem_iff q z).2 (tl_trans h ((mem_iff p z).1 hp) ((mem_iff q _).1 hq))
    obtain ⟨c, hcC, hpc, hcq⟩ := hCd p q ((hlt p q).2 hpq)
    have hzc : z ∈ c.1 := mem_of_between hT hp hzq ((hlt _ _).1 hpc) ((hlt _ _).1 hcq)
    have hle : treeOrderType lt (posExt c) ≤ ⨆ c : ↥C, treeOrderType lt (posExt c.1) :=
      le_ciSup (f := fun c : ↥C => treeOrderType lt (posExt c.1)) Ordinal.bddAbove_of_small
        ⟨c, hcC⟩
    exact lt_irrefl _ ((hzβ.trans (ht_lt h ((mem_iff c z).1 hzc))).trans_le hle)
  obtain ⟨P, i, hc, hd, hu, -, hcccP, hnsP⟩ :=
    exists_complete_dense_unbounded_extension_ccc_nonseparable (Line lt) hdense hunb hccc hns
  exact ⟨P, i, hd, hu, hc, hcccP, hnsP⟩

end TreeToLine

/-! ### From a Suslin line to a Suslin tree

Non-degenerate closed intervals are chosen by recursion along `ω₁`, each avoiding the endpoints of
all earlier ones, which is possible because the line is not separable. Ordered so that an interval
lies below the intervals contained in its interior, and with an extra root below all of them, they
form a Suslin tree. -/

section LineToTree

variable {P : Type u} [LinearOrder P]

/-- One step of the recursion: a pair `a < b` whose closed interval avoids all earlier
endpoints, when there is one. -/
private noncomputable def ivStep (x₀ : P) (α : Ordinal.{u})
    (rec : ∀ β : Ordinal.{u}, β < α → P × P) : P × P :=
  open Classical in
  if h : ∃ ab : P × P, ab.1 < ab.2 ∧ ∀ β (hβ : β < α),
      (rec β hβ).1 ∉ Icc ab.1 ab.2 ∧ (rec β hβ).2 ∉ Icc ab.1 ab.2 then
    Classical.choose h
  else (x₀, x₀)

/-- The recursively chosen intervals. -/
private noncomputable def ivSeq (x₀ : P) : Ordinal.{u} → P × P :=
  wellFounded_lt.fix (C := fun _ => P × P) (ivStep x₀)

private theorem ivSeq_eq (x₀ : P) (α : Ordinal.{u}) :
    ivSeq x₀ α = ivStep x₀ α (fun β _ => ivSeq x₀ β) :=
  WellFounded.fix_eq _ _ _

variable [DenselyOrdered P]

private theorem ivSeq_spec (hns : ¬ IsSeparableLinOrder P) (x₀ : P) {α : Ordinal.{u}}
    (hα : α < omegaOneAt.{u}) :
    (ivSeq x₀ α).1 < (ivSeq x₀ α).2 ∧ ∀ β < α,
      (ivSeq x₀ β).1 ∉ Icc (ivSeq x₀ α).1 (ivSeq x₀ α).2 ∧
        (ivSeq x₀ β).2 ∉ Icc (ivSeq x₀ α).1 (ivSeq x₀ α).2 := by
  have hex : ∃ ab : P × P, ab.1 < ab.2 ∧ ∀ β (hβ : β < α),
      (ivSeq x₀ β).1 ∉ Icc ab.1 ab.2 ∧ (ivSeq x₀ β).2 ∉ Icc ab.1 ab.2 := by
    let C : Set P := (fun β => (ivSeq x₀ β).1) '' Iio α ∪ (fun β => (ivSeq x₀ β).2) '' Iio α
    have hC : C.Countable :=
      ((countable_Iio_of_lt_I20_2 hα).image _).union ((countable_Iio_of_lt_I20_2 hα).image _)
    have : ∃ x y : P, x < y ∧ ∀ c ∈ C, ¬ (x < c ∧ c < y) := by
      by_contra hno
      apply hns
      refine ⟨C, hC, fun x y hxy => ?_⟩
      by_contra hc
      exact hno ⟨x, y, hxy, fun c hcC hcxy => hc ⟨c, hcC, hcxy⟩⟩
    obtain ⟨x, y, hxy, hC'⟩ := this
    obtain ⟨a, hxa, hay⟩ := exists_between hxy
    obtain ⟨b, hab, hby⟩ := exists_between hay
    exact ⟨(a, b), hab, fun β hβ =>
      ⟨fun hm => hC' _ (Or.inl ⟨β, hβ, rfl⟩) ⟨hxa.trans_le hm.1, hm.2.trans_lt hby⟩,
        fun hm => hC' _ (Or.inr ⟨β, hβ, rfl⟩) ⟨hxa.trans_le hm.1, hm.2.trans_lt hby⟩⟩⟩
  rw [ivSeq_eq]
  unfold ivStep
  beta_reduce
  rw [dite_eq_left hex]
  exact ⟨(Classical.choose_spec hex).1, fun β hβ => (Classical.choose_spec hex).2 β hβ⟩

/-- A later interval lies in the interior of an earlier one or is disjoint from it. -/
private theorem ivSeq_cases (hns : ¬ IsSeparableLinOrder P) (x₀ : P) {α β : Ordinal.{u}}
    (hα : α < omegaOneAt.{u}) (hβα : β < α) :
    Icc (ivSeq x₀ α).1 (ivSeq x₀ α).2 ⊆ Ioo (ivSeq x₀ β).1 (ivSeq x₀ β).2 ∨
      Disjoint (Icc (ivSeq x₀ α).1 (ivSeq x₀ α).2) (Icc (ivSeq x₀ β).1 (ivSeq x₀ β).2) := by
  obtain ⟨h1, h2⟩ := (ivSeq_spec hns x₀ hα).2 β hβα
  by_cases hd : Disjoint (Icc (ivSeq x₀ α).1 (ivSeq x₀ α).2) (Icc (ivSeq x₀ β).1 (ivSeq x₀ β).2)
  · exact Or.inr hd
  · left
    obtain ⟨e, ⟨hae, heb⟩, ⟨hce, hed⟩⟩ := Set.not_disjoint_iff.1 hd
    have hca : (ivSeq x₀ β).1 < (ivSeq x₀ α).1 := by
      by_contra hac
      exact h1 ⟨not_lt.1 hac, hce.trans heb⟩
    have hbd : (ivSeq x₀ α).2 < (ivSeq x₀ β).2 := by
      by_contra hdb
      exact h2 ⟨hae.trans hed, not_lt.1 hdb⟩
    intro x hx
    exact ⟨hca.trans_le hx.1, hx.2.trans_lt hbd⟩

/-- The chosen intervals, at stages below `ω₁`. -/
private def ivNodes (x₀ : P) : Set (P × P) :=
  {ab | ∃ α < omegaOneAt.{u}, ivSeq x₀ α = ab}

/-- The nodes of the tree: the chosen intervals and an extra root (`none`). -/
private abbrev Node (x₀ : P) : Type u :=
  Option ↥(ivNodes x₀)

/-- The tree order: the root lies below every interval, and an interval lies below the intervals
contained in its interior. -/
private def nodeLt (x₀ : P) : Node x₀ → Node x₀ → Prop
  | none, some _ => True
  | some x, some y => Icc y.1.1 y.1.2 ⊆ Ioo x.1.1 x.1.2
  | _, none => False

/-- The stage at which an interval was chosen. -/
private noncomputable def idx {x₀ : P} (x : ↥(ivNodes x₀)) : Ordinal.{u} :=
  Classical.choose x.2

omit [DenselyOrdered P] in
private theorem idx_spec {x₀ : P} (x : ↥(ivNodes x₀)) :
    idx x < omegaOneAt.{u} ∧ ivSeq x₀ (idx x) = x.1 :=
  Classical.choose_spec x.2

omit [DenselyOrdered P] in
private theorem idx_injective {x₀ : P} : Function.Injective (idx (x₀ := x₀)) := fun x y h =>
  Subtype.ext ((idx_spec x).2.symm.trans (h ▸ (idx_spec y).2))

private theorem node_lt (hns : ¬ IsSeparableLinOrder P) {x₀ : P} (x : ↥(ivNodes x₀)) :
    x.1.1 < x.1.2 := by
  have h := (ivSeq_spec hns x₀ (idx_spec x).1).1
  rwa [(idx_spec x).2] at h

private theorem node_not_sub (hns : ¬ IsSeparableLinOrder P) {x₀ : P} (x : ↥(ivNodes x₀)) :
    ¬ Icc x.1.1 x.1.2 ⊆ Ioo x.1.1 x.1.2 := fun h =>
  lt_irrefl _ (h ⟨le_rfl, (node_lt hns x).le⟩).1

private theorem node_cases (hns : ¬ IsSeparableLinOrder P) {x₀ : P} {x y : ↥(ivNodes x₀)}
    (hxy : x ≠ y) :
    Icc y.1.1 y.1.2 ⊆ Ioo x.1.1 x.1.2 ∨ Icc x.1.1 x.1.2 ⊆ Ioo y.1.1 y.1.2 ∨
      Disjoint (Icc x.1.1 x.1.2) (Icc y.1.1 y.1.2) := by
  have hne : idx x ≠ idx y := fun h => hxy (idx_injective h)
  rcases hne.lt_or_gt with h | h
  · rcases ivSeq_cases hns x₀ (idx_spec y).1 h with h1 | h1
    · rw [(idx_spec x).2, (idx_spec y).2] at h1
      exact Or.inl h1
    · rw [(idx_spec x).2, (idx_spec y).2] at h1
      exact Or.inr (Or.inr h1.symm)
  · rcases ivSeq_cases hns x₀ (idx_spec x).1 h with h1 | h1
    · rw [(idx_spec x).2, (idx_spec y).2] at h1
      exact Or.inr (Or.inl h1)
    · rw [(idx_spec x).2, (idx_spec y).2] at h1
      exact Or.inr (Or.inr h1)

/-- Below in the tree means chosen earlier. -/
private theorem idx_lt_of_nodeLt (hns : ¬ IsSeparableLinOrder P) {x₀ : P}
    {x y : ↥(ivNodes x₀)} (h : nodeLt x₀ (some x) (some y)) : idx x < idx y := by
  have h' : Icc y.1.1 y.1.2 ⊆ Ioo x.1.1 x.1.2 := h
  have hy : y.1.1 ∈ Icc y.1.1 y.1.2 := ⟨le_rfl, (node_lt hns y).le⟩
  rcases lt_trichotomy (idx x) (idx y) with hlt | heq | hgt
  · exact hlt
  · rw [idx_injective heq] at h'
    exact absurd h' (node_not_sub hns y)
  · rcases ivSeq_cases hns x₀ (idx_spec x).1 hgt with h1 | h1
    · rw [(idx_spec x).2, (idx_spec y).2] at h1
      exact absurd (h'.trans (Ioo_subset_Icc_self.trans h1)) (node_not_sub hns y)
    · rw [(idx_spec x).2, (idx_spec y).2] at h1
      exact absurd (Ioo_subset_Icc_self (h' hy)) (Set.disjoint_right.1 h1 hy)

/-- The rank of a node: `⊥` for the root, the stage for an interval. -/
private noncomputable def rk {x₀ : P} : Node x₀ → WithBot Ordinal.{u}
  | none => ⊥
  | some x => (idx x : WithBot Ordinal.{u})

private theorem rk_lt (hns : ¬ IsSeparableLinOrder P) {x₀ : P} {a b : Node x₀}
    (h : nodeLt x₀ a b) : rk a < rk b := by
  rcases a with _ | x <;> rcases b with _ | y
  · exact absurd h id
  · exact WithBot.bot_lt_coe _
  · exact absurd h id
  · exact WithBot.coe_lt_coe.2 (idx_lt_of_nodeLt hns h)

omit [DenselyOrdered P] in
private theorem nodeLt_trans {x₀ : P} {a b c : Node x₀} (h1 : nodeLt x₀ a b)
    (h2 : nodeLt x₀ b c) : nodeLt x₀ a c := by
  rcases a with _ | x <;> rcases b with _ | y <;> rcases c with _ | z
  all_goals first
    | exact trivial
    | exact absurd h1 id
    | exact absurd h2 id
    | exact (show Icc z.1.1 z.1.2 ⊆ Ioo x.1.1 x.1.2 from
        (show Icc z.1.1 z.1.2 ⊆ Ioo y.1.1 y.1.2 from h2).trans
          (Ioo_subset_Icc_self.trans (show Icc y.1.1 y.1.2 ⊆ Ioo x.1.1 x.1.2 from h1)))

private theorem nodeLt_treeLike (hns : ¬ IsSeparableLinOrder P) (x₀ : P) :
    TreeLike (nodeLt x₀) := by
  have hirr : ∀ a : Node x₀, ¬ nodeLt x₀ a a := by
    rintro (_ | x) h
    · exact h
    · exact node_not_sub hns x h
  have hwf : WellFounded (nodeLt x₀) :=
    Subrelation.wf (fun h => rk_lt hns h) (InvImage.wf rk wellFounded_lt)
  refine ⟨{ irrefl := hirr, trans := fun _ _ _ => nodeLt_trans }, fun c => ?_⟩
  refine { trichotomous := fun a b hab hba => ?_, wf := InvImage.wf Subtype.val hwf }
  obtain ⟨a, ha⟩ := a
  obtain ⟨b, hb⟩ := b
  apply Subtype.ext
  change a = b
  rcases c with _ | z
  · exact absurd ha (by rcases a with _ | _ <;> exact id)
  rcases a with _ | x <;> rcases b with _ | y
  · rfl
  · exact absurd trivial hab
  · exact absurd trivial hba
  · by_contra hxy
    have hxy' : x ≠ y := fun e => hxy (e ▸ rfl)
    have hza : Icc z.1.1 z.1.2 ⊆ Ioo x.1.1 x.1.2 := ha
    have hzb : Icc z.1.1 z.1.2 ⊆ Ioo y.1.1 y.1.2 := hb
    have hz : z.1.1 ∈ Icc z.1.1 z.1.2 := ⟨le_rfl, (node_lt hns z).le⟩
    rcases node_cases hns hxy' with h1 | h1 | h1
    · exact hab h1
    · exact hba h1
    · exact Set.disjoint_left.1 h1 (Ioo_subset_Icc_self (hza hz)) (Ioo_subset_Icc_self (hzb hz))

/-- Pairwise disjoint open intervals of interval nodes: countably many, by the chain
condition. -/
private theorem countable_of_disjoint (hccc : LinOrderCCC P)
    {x₀ : P} {S : Set ↥(ivNodes x₀)} (U : ↥(ivNodes x₀) → P × P)
    (hU : ∀ x ∈ S, (U x).1 < (U x).2)
    (hdisj : ∀ x ∈ S, ∀ y ∈ S, x ≠ y → Disjoint (Ioo (U x).1 (U x).2) (Ioo (U y).1 (U y).2)) :
    S.Countable := by
  have hne : ∀ x ∈ S, (Ioo (U x).1 (U x).2).Nonempty := fun x hx => nonempty_Ioo.2 (hU x hx)
  have hinj : InjOn (fun x => Ioo (U x).1 (U x).2) S := by
    intro x hx y hy he
    by_contra hxy
    obtain ⟨p, hp⟩ := hne x hx
    have he' : Ioo (U x).1 (U x).2 = Ioo (U y).1 (U y).2 := he
    exact Set.disjoint_left.1 (hdisj x hx y hy hxy) hp (he' ▸ hp)
  refine countable_of_injective_of_countable_image hinj (hccc _ ?_ ?_)
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨⟨_, _, rfl⟩, hne x hx⟩
  · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne'
    exact hdisj x hx y hy fun e => hne' (e ▸ rfl)

private theorem nodeLt_antichain (hns : ¬ IsSeparableLinOrder P) (hccc : LinOrderCCC P)
    {x₀ : P} {A : Set (Node x₀)} (hA : IsAntichain (nodeLt x₀) A) : A.Countable := by
  let S : Set ↥(ivNodes x₀) := {x | some x ∈ A}
  have hS : S.Countable := by
    refine countable_of_disjoint hccc (fun x => x.1) (fun x _ => node_lt hns x) ?_
    intro x hx y hy hxy
    have hsxy : (some x : Node x₀) ≠ some y := fun e => hxy (Option.some_injective _ e)
    rcases node_cases hns hxy with h1 | h1 | h1
    · exact absurd h1 (hA hx hy hsxy)
    · exact absurd h1 (hA hy hx hsxy.symm)
    · exact h1.mono Ioo_subset_Icc_self Ioo_subset_Icc_self
  refine ((hS.image some).insert none).mono ?_
  rintro (_ | x) ha
  · exact mem_insert _ _
  · exact mem_insert_of_mem _ ⟨x, ha, rfl⟩

private theorem nodeLt_branch (hns : ¬ IsSeparableLinOrder P) (hccc : LinOrderCCC P)
    {x₀ : P} {b : Set (Node x₀)} (hb : IsLinearSubset (nodeLt x₀) b) : b.Countable := by
  have hT := nodeLt_treeLike hns x₀
  have hwfX : WellFounded (fun y y' : ↥(ivNodes x₀) => nodeLt x₀ (some y) (some y')) :=
    InvImage.wf some (tl_wf hT)
  let B : Set ↥(ivNodes x₀) := {x | some x ∈ b}
  let above : ↥(ivNodes x₀) → Set ↥(ivNodes x₀) := fun x => {y | y ∈ B ∧ nodeLt x₀ (some x) (some y)}
  let Bn : Set ↥(ivNodes x₀) := {x | x ∈ B ∧ (above x).Nonempty}
  let Bm : Set ↥(ivNodes x₀) := {x | x ∈ B ∧ ¬ (above x).Nonempty}
  classical
  let nxt : ↥(ivNodes x₀) → ↥(ivNodes x₀) := fun x =>
    if h : (above x).Nonempty then hwfX.min _ h else x
  have hnxt : ∀ x ∈ Bn, nxt x ∈ above x ∧ ∀ y ∈ above x, ¬ nodeLt x₀ (some y) (some (nxt x)) := by
    intro x hx
    have h1 : nxt x = hwfX.min _ hx.2 := dite_eq_left hx.2
    rw [h1]
    exact ⟨hwfX.min_mem _ hx.2, fun y hy => hwfX.not_lt_min _ hy⟩
  -- the left endpoint of the next node is at most that of any node above
  have hle : ∀ x ∈ Bn, ∀ y ∈ above x, (nxt x).1.1 ≤ y.1.1 := by
    intro x hx y hy
    obtain ⟨⟨hnB, -⟩, hmin⟩ := hnxt x hx
    by_cases he : nxt x = y
    · rw [he]
    · rcases hb _ hnB _ hy.1 (fun e => he (Option.some_injective _ e)) with h1 | h1
      · exact ((show Icc y.1.1 y.1.2 ⊆ Ioo (nxt x).1.1 (nxt x).1.2 from h1)
          ⟨le_rfl, (node_lt hns y).le⟩).1.le
      · exact absurd h1 (hmin y hy)
  have hdisj : ∀ x ∈ Bn, ∀ y ∈ Bn, nodeLt x₀ (some x) (some y) →
      Disjoint (Ioo x.1.1 (nxt x).1.1) (Ioo y.1.1 (nxt y).1.1) := by
    intro x hx y hy hxy
    refine Set.disjoint_left.2 fun p hp hq => ?_
    exact lt_irrefl _ (hp.2.trans_le (hle x hx y ⟨hy.1, hxy⟩) |>.trans hq.1)
  have hBn : Bn.Countable := by
    refine countable_of_disjoint hccc (fun x => (x.1.1, (nxt x).1.1)) ?_ ?_
    · intro x hx
      have h1 := (hnxt x hx).1.2
      exact ((show Icc (nxt x).1.1 (nxt x).1.2 ⊆ Ioo x.1.1 x.1.2 from h1)
        ⟨le_rfl, (node_lt hns _).le⟩).1
    · intro x hx y hy hxy
      rcases hb _ hx.1 _ hy.1 (fun e => hxy (Option.some_injective _ e)) with h1 | h1
      · exact hdisj x hx y hy h1
      · exact (hdisj y hy x hx h1).symm
  have hBm : Bm.Subsingleton := by
    intro x hx y hy
    by_contra hxy
    rcases hb _ hx.1 _ hy.1 (fun e => hxy (Option.some_injective _ e)) with h1 | h1
    · exact hx.2 ⟨y, hy.1, h1⟩
    · exact hy.2 ⟨x, hx.1, h1⟩
  refine (((hBn.union hBm.countable).image some).insert none).mono ?_
  rintro (_ | x) ha
  · exact mem_insert _ _
  · refine mem_insert_of_mem _ ⟨x, ?_, rfl⟩
    by_cases hx : (above x).Nonempty
    · exact Or.inl ⟨ha, hx⟩
    · exact Or.inr ⟨ha, hx⟩

/-- The (⇒) direction: a Suslin line yields a Suslin tree. -/
private theorem exists_suslinTree_of_suslinLine' (hns : ¬ IsSeparableLinOrder P)
    (hccc : LinOrderCCC P) (x₀ : P) : IsSuslinTree (nodeLt x₀) := by
  have hT := nodeLt_treeLike hns x₀
  -- the root
  have hnone : treeOrderType (nodeLt x₀) none = 0 := by
    have := hT.2 none
    rw [treeOrderType_eq _ _ (hT.2 none), Ordinal.type_eq_zero_iff_isEmpty]
    exact ⟨fun y => by rcases y with ⟨_ | _, hy⟩ <;> exact hy⟩
  have hroot : level (nodeLt x₀) 0 = {none} := by
    ext a
    rcases a with _ | x
    · exact ⟨fun _ => rfl, fun _ => hnone⟩
    · refine ⟨fun h => ?_, fun h => absurd h (Option.some_ne_none x)⟩
      have h' : treeOrderType (nodeLt x₀) (some x) = 0 := h
      have := ht_lt hT (show nodeLt x₀ none (some x) from trivial)
      rw [hnone, h'] at this
      exact absurd this (lt_irrefl _)
  -- every node has countably many predecessors
  have hpred : ∀ a : Node x₀, treeOrderType (nodeLt x₀) a < omegaOneAt.{u} := by
    intro a
    have hc : (predecessors (nodeLt x₀) a).Countable := by
      rcases a with _ | x
      · refine (countable_empty (α := Node x₀)).mono ?_
        rintro (_ | _) h <;> exact h
      · have hidx : {y : ↥(ivNodes x₀) | idx y < idx x}.Countable :=
          (MapsTo.countable_of_injOn (f := idx) (t := Iio (idx x)) (fun y hy => hy)
            idx_injective.injOn (countable_Iio_of_lt_I20_2 (idx_spec x).1))
        refine ((hidx.image some).insert none).mono ?_
        rintro (_ | y) h
        · exact mem_insert _ _
        · exact mem_insert_of_mem _ ⟨y, idx_lt_of_nodeLt hns h, rfl⟩
    have := hT.2 a
    have : Countable {y // nodeLt x₀ y a} := hc.to_subtype
    rw [treeOrderType_eq _ _ (hT.2 a)]
    exact type_lt_omegaOneAt _
  -- the height
  have hheight : height (nodeLt x₀) = omegaOneAt.{u} := by
    have hle : height (nodeLt x₀) ≤ omegaOneAt.{u} :=
      ciSup_le' fun a => Order.add_one_le_iff.2 (hpred a)
    refine le_antisymm hle (not_lt.1 fun hlt => ?_)
    apply not_countable_Iio_omegaOneAt.{u}
    have huniv : (univ : Set (Node x₀)).Countable := by
      have hsub : (univ : Set (Node x₀)) ⊆ ⋃ β ∈ Iio (height (nodeLt x₀)), level (nodeLt x₀) β :=
        fun a _ => mem_biUnion (show treeOrderType (nodeLt x₀) a ∈ Iio (height (nodeLt x₀)) from
          ht_lt_height a) (show a ∈ level (nodeLt x₀) (treeOrderType (nodeLt x₀) a) from rfl)
      exact ((countable_Iio_of_lt_I20_2 hlt).biUnion fun β _ =>
        nodeLt_antichain hns hccc (level_isAntichain hT β)).mono hsub
    refine MapsTo.countable_of_injOn (f := fun α => if h : α < omegaOneAt.{u} then
      (some ⟨ivSeq x₀ α, α, h, rfl⟩ : Node x₀) else none) (mapsTo_univ _ _) ?_ huniv
    intro α hα β hβ he
    have hα' : α < omegaOneAt.{u} := hα
    have hβ' : β < omegaOneAt.{u} := hβ
    simp only [dite_eq_left hα', dite_eq_left hβ', Option.some.injEq] at he
    have he' : ivSeq x₀ α = ivSeq x₀ β := congrArg Subtype.val he
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · refine ((ivSeq_spec hns x₀ hβ').2 α h).1 ?_
      rw [he']
      exact ⟨le_rfl, (ivSeq_spec hns x₀ hβ').1.le⟩
    · refine ((ivSeq_spec hns x₀ hα').2 β h).1 ?_
      rw [← he']
      exact ⟨le_rfl, (ivSeq_spec hns x₀ hα').1.le⟩
  exact ⟨⟨hT.1, hT.2, none, hroot⟩, hheight,
    fun b hb => isCountableBranch_of_countable hT hb.1 (nodeLt_branch hns hccc hb.1),
    fun A hA => nodeLt_antichain hns hccc hA⟩

end LineToTree

/-- Halbeisen 20.2. A Suslin line exists if and only if a Suslin tree exists. -/
theorem exists_suslinLine_iff_exists_suslinTree :
    (∃ (P : Type u) (_ : LinearOrder P), IsSuslinLine P) ↔
      ∃ (T : Type u) (lt : T → T → Prop), OrderTree.IsSuslinTree lt := by
  constructor
  · rintro ⟨P, _, hd, -, -, hccc, hns⟩
    have : Nonempty P := by
      by_contra hne
      exact hns ⟨∅, countable_empty, fun a _ _ => absurd ⟨a⟩ hne⟩
    obtain ⟨x₀⟩ := this
    exact ⟨_, _, exists_suslinTree_of_suslinLine' hns hccc x₀⟩
  · rintro ⟨T, lt, hT⟩
    exact exists_suslinLine_of_suslinTree hT

end Halbeisen

end I20_2

section S_ma_omega1_no_suslin_tree

/-!
## Halbeisen 20.S.ma_omega1_no_suslin_tree: Martin's Axiom for ℵ₁ excludes Suslin trees

This unnumbered remark of Chapter 20 says that Martin's Axiom for ℵ₁ implies that there is no Suslin
tree. It is stated for trees in the universe `u`, through the glossary's `OrderTree.IsSuslinTree`
(including the root requirement of the chapter) and the glossary's `MAκ` at the cardinal `ℵ₁`,
which is taken as an explicit hypothesis. The remark is a claim the book makes in passing, with
its own proof route through Lemma 20.2 and Proposition 20.3 (items 20.2 and 20.3), and this file
does not restate those items. Nothing in the item is deferred, and no hypothesis is added beyond
the glossary's form of Martin's Axiom.

The proof follows the book's idea: force with the tree itself and meet ℵ₁ dense sets, one for each
level, so that a generic filter is an uncountable chain, which no Suslin tree has. A Suslin tree need
not have extensions of every height, so the forcing is restricted to the nodes that have extensions
of every height below `ω₁`; the argument that these nodes are dense is carried out in full.
-/

namespace Halbeisen

open scoped Cardinal
open OrderTree

universe u

section Helpers

variable {T : Type u}

/-- The tree order with equality added: `maLe lt x y` says that `y` is `x` or lies above it. -/
private def maLe (lt : T → T → Prop) (x y : T) : Prop := x = y ∨ lt x y

private theorem maLe_trans {lt : T → T → Prop} (htr : ∀ a b c, lt a b → lt b c → lt a c)
    {a b c : T} (h1 : maLe lt a b) (h2 : maLe lt b c) : maLe lt a c := by
  rcases h1 with rfl | h1
  · exact h2
  rcases h2 with rfl | h2
  · exact Or.inr h1
  exact Or.inr (htr _ _ _ h1 h2)

/-- The preorder on a type `P` pulled back along a map `f` to the tree order. -/
abbrev maForcing {P : Type} {lt : T → T → Prop} (htr : ∀ a b c, lt a b → lt b c → lt a c)
    (f : P → T) : Preorder P where
  le p q := maLe lt (f p) (f q)
  le_refl _ := Or.inl rfl
  le_trans _ _ _ h1 h2 := maLe_trans htr h1 h2

/-- The order type of the predecessors of `x` is strictly below that of any element above `x`. -/
private theorem maOt_lt {lt : T → T → Prop} (hso : IsStrictOrder T lt)
    (hwo : ∀ x : T, IsWellOrder {y // lt y x} (fun a b => lt a.1 b.1)) {x y : T} (h : lt x y) :
    treeOrderType lt x < treeOrderType lt y := by
  have htr : ∀ a b c, lt a b → lt b c → lt a c := fun a b c => hso.trans a b c
  have := hwo y
  have key : Ordinal.typein (fun a b : {z // lt z y} => lt a.1 b.1) ⟨x, h⟩ = treeOrderType lt x := by
    rw [treeOrderType_eq lt x (hwo x), ← Ordinal.type_subrel]
    exact RelIso.ordinalType_congr
      { toFun := fun z => ⟨z.1.1, z.2⟩
        invFun := fun z => ⟨⟨z.1, htr _ _ _ z.2 h⟩, z.2⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl
        map_rel_iff' := Iff.rfl }
  rw [treeOrderType_eq lt y (hwo y), ← key]
  exact Ordinal.typein_lt_type _ _

/-- Two elements below a common element are comparable in the tree order. -/
private theorem maLe_comparable {lt : T → T → Prop}
    (hwo : ∀ x : T, IsWellOrder {y // lt y x} (fun a b => lt a.1 b.1)) {a b c : T}
    (ha : maLe lt a c) (hb : maLe lt b c) : a = b ∨ lt a b ∨ lt b a := by
  rcases ha with ha | ha <;> rcases hb with hb | hb
  · exact Or.inl (ha.trans hb.symm)
  · exact Or.inr (Or.inr (by rw [ha]; exact hb))
  · exact Or.inr (Or.inl (by rw [hb]; exact ha))
  · have := hwo c
    rcases trichotomous_of (fun x y : {y // lt y c} => lt x.1 y.1) ⟨a, ha⟩ ⟨b, hb⟩ with h | h | h
    · exact Or.inr (Or.inl h)
    · exact Or.inl (congrArg Subtype.val h)
    · exact Or.inr (Or.inr h)

/-- A countable set of nodes admits a labelling into `ℕ` that is injective on the set. -/
private theorem maExists_injOn {S : Set T} (hS : S.Countable) :
    ∃ f : T → ℕ, Set.InjOn f S := by
  have : Countable S := hS.to_subtype
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat S
  classical
  refine ⟨fun x => if h : x ∈ S then g ⟨x, h⟩ else 0, fun x hx y hy hxy => ?_⟩
  have hxy' : g ⟨x, hx⟩ = g ⟨y, hy⟩ := by simpa [hx, hy] using hxy
  exact congrArg Subtype.val (hg hxy')

/-- A countable set of ordinals below `ω₁` is bounded below `ω₁`. -/
private theorem maExists_bound {S : Set Ordinal.{u}} (hS : S.Countable)
    (hO : ∀ s ∈ S, s < omegaOneAt.{u}) : ∃ σ < omegaOneAt.{u}, ∀ s ∈ S, s ≤ σ := by
  have : Countable S := hS.to_subtype
  have hcard : Cardinal.lift.{u} #S < (Ordinal.lift.{u+1} omegaOneAt.{u}).cof := by
    rw [← Ordinal.lift_cof]
    unfold omegaOneAt
    rw [Cardinal.isRegular_aleph_one.cof_ord, Cardinal.lift_aleph, Ordinal.lift_one]
    have h1 : Cardinal.lift.{u} #S ≤ Cardinal.lift.{u} Cardinal.aleph0 :=
      Cardinal.lift_le.2 Cardinal.mk_le_aleph0
    rw [Cardinal.lift_aleph0] at h1
    exact lt_of_le_of_lt h1 Cardinal.aleph0_lt_aleph_one
  have hlt := Ordinal.lift_iSup_lt_of_lt_cof hcard (fun i : S => hO i.1 i.2)
  have hbdd : BddAbove (Set.range fun i : S => (i : Ordinal.{u})) := by
    show BddAbove (Set.range Subtype.val)
    rw [Subtype.range_coe]
    exact Ordinal.bddAbove_of_small
  refine ⟨⨆ i : S, (i : Ordinal.{u}), hlt, fun s hs => ?_⟩
  exact le_ciSup hbdd (⟨s, hs⟩ : S)

end Helpers

section Tree

variable {T : Type u} {lt : T → T → Prop}

/-- Every node of a tree has order type below `ω₁`. -/
private theorem maOt_lt_O (hT : IsSuslinTree lt) (x : T) :
    treeOrderType lt x < omegaOneAt.{u} := by
  have h1 : treeOrderType lt x + 1 ≤ height lt := le_ciSup Ordinal.bddAbove_of_small x
  rw [hT.2.1] at h1
  exact Order.add_one_le_iff.mp h1

/-- Every level below `ω₁` is non-empty. -/
private theorem maExists_lev (hT : IsSuslinTree lt) {α : Ordinal.{u}} (hα : α < omegaOneAt.{u}) :
    ∃ y, treeOrderType lt y = α := by
  by_contra hne
  push Not at hne
  have hempty : level lt α = ∅ := by
    ext y
    simp only [level, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false]
    exact hne y
  have h1 : α ∈ {β : Ordinal.{u} | level lt β = ∅} := hempty
  have h2 := csInf_le' h1
  rw [← height_eq_sInf hT.1, hT.2.1] at h2
  exact absurd hα (not_lt.mpr h2)

/-- The levels of a Suslin tree are antichains, hence countable. -/
private theorem maLevel_countable (hT : IsSuslinTree lt) (α : Ordinal.{u}) :
    (level lt α).Countable := by
  apply hT.2.2.2
  refine (isAntichain_book_def lt _).2 fun x hx y hy _ => ?_
  have hx' : treeOrderType lt x = α := hx
  have hy' : treeOrderType lt y = α := hy
  constructor
  · intro h
    have := maOt_lt hT.1.1 hT.1.2.1 h
    rw [hx', hy'] at this
    exact lt_irrefl _ this
  · intro h
    have := maOt_lt hT.1.1 hT.1.2.1 h
    rw [hx', hy'] at this
    exact lt_irrefl _ this

/-- The root is below every node. -/
private theorem maRoot_le (hT : IsSuslinTree lt) {r : T} (hr : level lt 0 = {r}) (y : T) :
    maLe lt r y := by
  have htr : ∀ a b c, lt a b → lt b c → lt a c := fun a b c => hT.1.1.trans a b c
  by_cases hyr : y = r
  · exact Or.inl hyr.symm
  refine Or.inr ?_
  have hne : treeOrderType lt y ≠ 0 := by
    intro h0
    have hmem : y ∈ level lt 0 := h0
    rw [hr] at hmem
    exact hyr (Set.mem_singleton_iff.mp hmem)
  have hex : ∃ z, lt z y := by
    by_contra hno
    push Not at hno
    apply hne
    have := hT.1.2.1 y
    have : IsEmpty {z // lt z y} := ⟨fun ⟨z, hz⟩ => hno z hz⟩
    rw [treeOrderType_eq lt y (hT.1.2.1 y)]
    exact Ordinal.type_of_isEmpty _
  obtain ⟨z, hz⟩ := hex
  obtain ⟨⟨w, hwy⟩, -, hmin⟩ :=
    WellFounded.has_min (hT.1.2.1 y).wf Set.univ ⟨⟨z, hz⟩, trivial⟩
  have hw0 : treeOrderType lt w = 0 := by
    have := hT.1.2.1 w
    rw [treeOrderType_eq lt w (hT.1.2.1 w)]
    have : IsEmpty {v // lt v w} :=
      ⟨fun ⟨v, hv⟩ => hmin ⟨v, htr v w y hv hwy⟩ (Set.mem_univ _) hv⟩
    exact Ordinal.type_of_isEmpty _
  have hwr : w ∈ level lt 0 := hw0
  rw [hr] at hwr
  rw [Set.mem_singleton_iff.mp hwr] at hwy
  exact hwy

/-- A node is alive when it has extensions of arbitrarily large order type below `ω₁`. -/
private def maAlive (lt : T → T → Prop) (x : T) : Prop :=
  ∀ β : Ordinal.{u}, β < omegaOneAt.{u} → ∃ y, maLe lt x y ∧ β < treeOrderType lt y

/-- The root of a Suslin tree is alive. -/
private theorem maAlive_root (hT : IsSuslinTree lt) {r : T} (hr : level lt 0 = {r}) :
    maAlive lt r := by
  intro β hβ
  have hlim : Order.IsSuccLimit omegaOneAt.{u} :=
    Cardinal.isSuccLimit_ord Cardinal.aleph0_lt_aleph_one.le
  obtain ⟨y, hy⟩ := maExists_lev hT (hlim.succ_lt hβ)
  refine ⟨y, maRoot_le hT hr y, ?_⟩
  rw [hy]
  exact Order.lt_succ β

/-- Every alive node has alive extensions of every height below `ω₁`: the alive nodes are dense
above each alive node. -/
private theorem maAlive_dense (hT : IsSuslinTree lt) {p : T} (hp : maAlive lt p)
    (β : Ordinal.{u}) (hβ : β < omegaOneAt.{u}) :
    ∃ q, maAlive lt q ∧ maLe lt p q ∧ β < treeOrderType lt q := by
  have htr : ∀ a b c, lt a b → lt b c → lt a c := fun a b c => hT.1.1.trans a b c
  by_contra H
  push Not at H
  -- Each node above `p` of height above `β` that is not alive has a bound on its heights.
  have hcl : ∀ y, maLe lt p y → β < treeOrderType lt y → ¬ maAlive lt y :=
    fun y hpy hβy hal => absurd (H y hal hpy) (not_le.mpr hβy)
  -- Every such node lies above a minimal such node.
  have claim2 : ∀ α : Ordinal.{u}, ∀ y : T, maLe lt p y → β < treeOrderType lt y →
      treeOrderType lt y = α → ∃ m, maLe lt p m ∧ β < treeOrderType lt m ∧
        (∀ z, maLe lt p z → β < treeOrderType lt z → ¬ lt z m) ∧ maLe lt m y := by
    intro α
    induction' α using WellFoundedLT.induction with α ih
    intro y hpy hβy hα
    by_cases hmin : ∀ z, maLe lt p z → β < treeOrderType lt z → ¬ lt z y
    · exact ⟨y, hpy, hβy, hmin, Or.inl rfl⟩
    · push Not at hmin
      obtain ⟨z, hpz, hβz, hzy⟩ := hmin
      have hlt : treeOrderType lt z < α := by
        rw [← hα]
        exact maOt_lt hT.1.1 hT.1.2.1 hzy
      obtain ⟨m, hpm, hβm, hmmin, hmz⟩ := ih _ hlt z hpz hβz rfl
      exact ⟨m, hpm, hβm, hmmin, maLe_trans htr hmz (Or.inr hzy)⟩
  -- The minimal such nodes form a countable antichain.
  let M : Set T := {m | (maLe lt p m ∧ β < treeOrderType lt m) ∧
    ∀ z, maLe lt p z → β < treeOrderType lt z → ¬ lt z m}
  have hanti : IsAntichain lt M := by
    refine (isAntichain_book_def lt M).2 fun x hx y hy _ => ⟨fun h => ?_, fun h => ?_⟩
    · exact hy.2 x hx.1.1 hx.1.2 h
    · exact hx.2 y hy.1.1 hy.1.2 h
  have hMc : M.Countable := hT.2.2.2 M hanti
  have := hMc.to_subtype
  -- Each minimal node is not alive, so it has a bound on the heights above it.
  have hbd : ∀ m : M, ∃ b : Ordinal.{u}, b < omegaOneAt.{u} ∧
      ∀ y, maLe lt m.1 y → treeOrderType lt y ≤ b := by
    rintro ⟨m, hm⟩
    have hnot : ¬ maAlive lt m := hcl m hm.1.1 hm.1.2
    unfold maAlive at hnot
    push Not at hnot
    obtain ⟨b, hb, hb'⟩ := hnot
    exact ⟨b, hb, hb'⟩
  choose bd hbO hbdle using hbd
  obtain ⟨σ, hσ, hσb⟩ := maExists_bound (Set.countable_range bd)
    (by rintro _ ⟨m, rfl⟩; exact hbO m)
  obtain ⟨y, hpy, hyl⟩ := hp (max σ β) (max_lt hσ hβ)
  have hβy : β < treeOrderType lt y := lt_of_le_of_lt (le_max_right σ β) hyl
  have hσy : σ < treeOrderType lt y := lt_of_le_of_lt (le_max_left σ β) hyl
  obtain ⟨m, hpm, hβm, hmmin, hmy⟩ := claim2 _ y hpy hβy rfl
  have hmM : m ∈ M := ⟨⟨hpm, hβm⟩, hmmin⟩
  have h1 := hbdle ⟨m, hmM⟩ y hmy
  have h2 := hσb (bd ⟨m, hmM⟩) ⟨⟨m, hmM⟩, rfl⟩
  exact absurd (h1.trans h2) (not_le.mpr hσy)

end Tree

section Forcing

variable {T : Type u} {lt : T → T → Prop}

/-- The countable-level cardinality bound: a Suslin tree has at most `ℵ₁` nodes. -/
private theorem maCard_le (hT : IsSuslinTree lt) : #T ≤ Cardinal.aleph.{u} 1 := by
  choose F hF using fun α : Ordinal.{u} => maExists_injOn (maLevel_countable hT α)
  have hψ : Function.Injective (fun x : T =>
      ((⟨treeOrderType lt x, maOt_lt_O hT x⟩ : Set.Iio (omegaOneAt.{u})), F (treeOrderType lt x) x)) := by
    intro x y hxy
    simp only [Prod.mk.injEq, Subtype.mk.injEq] at hxy
    obtain ⟨h1, h2⟩ := hxy
    rw [← h1] at h2
    exact hF _ (show x ∈ level lt (treeOrderType lt x) from rfl)
      (show y ∈ level lt (treeOrderType lt x) from h1.symm) h2
  have hO : Ordinal.card omegaOneAt.{u} = Cardinal.aleph.{u} 1 := Cardinal.card_ord _
  have h := Cardinal.lift_mk_le_lift_mk_of_injective hψ
  have key : Cardinal.lift.{u+1} #T ≤ Cardinal.lift.{u+1} (Cardinal.aleph.{u} 1) := by
    refine h.trans ?_
    rw [Cardinal.mk_prod, Ordinal.cardinalMk_Iio, hO, Cardinal.mk_nat, Cardinal.lift_aleph0]
    simp only [Cardinal.lift_lift, Cardinal.lift_mul, Cardinal.lift_aleph0]
    have h1 : Cardinal.lift.{u+1} (Cardinal.aleph0.{u}) ≤ Cardinal.lift.{u+1} (Cardinal.aleph.{u} 1) :=
      Cardinal.lift_le.2 (Cardinal.aleph0_lt_aleph_one.{u}).le
    rw [Cardinal.lift_aleph0] at h1
    exact le_of_eq (Cardinal.mul_eq_left h1 h1 (Cardinal.aleph0_pos).ne')
  exact Cardinal.lift_le.1 key

/-- The tree is small, so that its nodes can be transported into `Type`. -/
private theorem maSmall (hT : IsSuslinTree lt) : Small.{0} T := by
  apply Cardinal.small_of_lift_mk_le_lift (c := Cardinal.aleph.{0} 1)
  rw [Cardinal.lift_uzero, Cardinal.lift_aleph, Ordinal.lift_one]
  exact maCard_le hT

/-- The poset of alive nodes, as a type in `Type`. -/
abbrev maPoset (lt : T → T → Prop) [Small.{0} T] : Type :=
  {a : Shrink.{0} T // maAlive lt ((equivShrink.{0} T).symm a)}

end Forcing

section Main

variable {T : Type u}

/-- Martin's Axiom for `ℵ₁` excludes a Suslin tree. The alive nodes of the tree form a ccc poset
(its forcing antichains are antichains of the tree); for each level `β < ω₁` the nodes above level
`β` are an open dense set; a generic filter is then a chain meeting unboundedly many levels, which
lies in a countable branch, a contradiction. -/
private theorem maNoSuslin (h : MAκ (Cardinal.aleph 1)) {lt : T → T → Prop}
    (hT : IsSuslinTree lt) : False := by
  have hso : IsStrictOrder T lt := hT.1.1
  have hwo := hT.1.2.1
  have htr : ∀ a b c, lt a b → lt b c → lt a c := fun a b c => hso.trans a b c
  obtain ⟨r, hr⟩ : ∃ r : T, level lt 0 = {r} := hT.1.2.2
  have hSmall : Small.{0} T := maSmall hT
  obtain ⟨g, hg⟩ : ∃ g : maPoset lt → T, ∀ p, g p = (equivShrink.{0} T).symm p.1 :=
    ⟨_, fun p => rfl⟩
  have hginj : Function.Injective g := fun p q hpq =>
    Subtype.ext ((equivShrink.{0} T).symm.injective (by rw [← hg, ← hg]; exact hpq))
  let _ : Preorder (maPoset lt) := maForcing htr g
  have hne : Nonempty (maPoset lt) :=
    ⟨⟨equivShrink.{0} T r, by simpa using maAlive_root hT hr⟩⟩
  -- The dense sets: the nodes above level `β`.
  obtain ⟨D, hD⟩ : ∃ D : Set (Set (maPoset lt)),
      D = Set.range (fun β : Set.Iio omegaOneAt.{u} =>
        {p : maPoset lt | β.1 < treeOrderType lt (g p)}) := ⟨_, rfl⟩
  have hDmem : ∀ β : Set.Iio omegaOneAt.{u}, {p : maPoset lt | β.1 < treeOrderType lt (g p)} ∈ D := by
    intro β
    rw [hD]
    exact Set.mem_range_self β
  have hDforall : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d := by
    intro d hd
    rw [hD] at hd
    obtain ⟨β, rfl⟩ := hd
    refine ⟨?_, ?_⟩
    · intro a b hab ha
      have ha' : β.1 < treeOrderType lt (g a) := ha
      show β.1 < treeOrderType lt (g b)
      rcases hab with h' | h'
      · rw [← h']
        exact ha'
      · exact lt_trans ha' (maOt_lt hso hwo h')
    · intro a
      have haA : maAlive lt (g a) := by
        rw [hg]
        exact a.2
      obtain ⟨q, hq, hpq, hβq⟩ := maAlive_dense hT haA β.1 β.2
      have hqa : maAlive lt ((equivShrink.{0} T).symm ((equivShrink.{0} T) q)) := by
        simpa using hq
      have hgb : g ⟨(equivShrink.{0} T) q, hqa⟩ = q := by
        rw [hg]
        simp
      refine ⟨⟨(equivShrink.{0} T) q, hqa⟩, ?_, ?_⟩
      · show β.1 < treeOrderType lt (g ⟨(equivShrink.{0} T) q, hqa⟩)
        rw [hgb]
        exact hβq
      · show maLe lt (g a) (g ⟨(equivShrink.{0} T) q, hqa⟩)
        rw [hgb]
        exact hpq
  -- The dense sets are indexed by `ω₁`, so there are at most `ℵ₁` of them.
  have hcardD : #D ≤ Cardinal.aleph.{0} 1 := by
    have h1 := Cardinal.mk_range_le_lift
      (f := fun β : Set.Iio omegaOneAt.{u} => ({p : maPoset lt | β.1 < treeOrderType lt (g p)} : Set (maPoset lt)))
    have hO : Ordinal.card omegaOneAt.{u} = Cardinal.aleph.{u} 1 := Cardinal.card_ord _
    rw [← hD, Ordinal.cardinalMk_Iio, hO] at h1
    have h3 : Cardinal.lift.{0, u+1} (Cardinal.lift.{u+1, u} (Cardinal.aleph.{u} 1)) =
        Cardinal.lift.{u+1} (Cardinal.aleph.{0} 1) := by
      simp [Cardinal.lift_aleph]
    exact Cardinal.lift_le.1 (h1.trans (le_of_eq h3))
  -- The poset of alive nodes satisfies the countable chain condition.
  have hccc : CCC (maPoset lt) := by
    intro A hA
    have hanti : IsAntichain lt (g '' A) := by
      refine (isAntichain_book_def lt _).2 fun x hx y hy hxy => ?_
      obtain ⟨p, hp, rfl⟩ := hx
      obtain ⟨q, hq, rfl⟩ := hy
      have hpq : p ≠ q := fun e => hxy (by rw [e])
      constructor
      · intro hlt
        exact hA p hp q hq hpq ⟨q, Or.inr hlt, Or.inl rfl⟩
      · intro hlt
        exact hA q hq p hp (Ne.symm hpq) ⟨p, Or.inr hlt, Or.inl rfl⟩
    exact Set.Countable.mono (Set.subset_preimage_image g A)
      ((hT.2.2.2 _ hanti).preimage hginj)
  obtain ⟨G, ⟨⟨-, hdir, -⟩, hmeet⟩⟩ := h (maPoset lt) hccc D hDforall hcardD
  -- Any two elements of the generic filter are comparable.
  have hcomp : ∀ x ∈ G, ∀ y ∈ G, g x = g y ∨ lt (g x) (g y) ∨ lt (g y) (g x) := by
    intro x hx y hy
    obtain ⟨z, _, hxz, hyz⟩ := hdir x hx y hy
    exact maLe_comparable hwo (a := g x) (b := g y) (c := g z) hxz hyz
  have hlin : IsLinearSubset lt (g '' G) := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne'
    rcases hcomp x hx y hy with e | h' | h'
    · exact absurd e hne'
    · exact Or.inl h'
    · exact Or.inr h'
  -- The image of `G` extends to a maximal linear subset, which is a branch.
  have H : ∀ c ⊆ {s : Set T | IsLinearSubset lt s}, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ {s : Set T | IsLinearSubset lt s}, ∀ s ∈ c, s ⊆ ub := by
    intro c hc hchain _
    have lin : ∀ s ∈ c, IsLinearSubset lt s := fun s hs => hc hs
    refine ⟨⋃₀ c, ?_, fun s hs => Set.subset_sUnion_of_mem hs⟩
    show IsLinearSubset lt (⋃₀ c)
    intro x hx y hy hxy
    obtain ⟨s1, hs1, hxs1⟩ := hx
    obtain ⟨s2, hs2, hys2⟩ := hy
    rcases hchain.total hs1 hs2 with h12 | h21
    · exact lin s2 hs2 x (h12 hxs1) y hys2 hxy
    · exact lin s1 hs1 x hxs1 y (h21 hys2) hxy
  obtain ⟨m, hm_sub, hm_max⟩ :=
    zorn_subset_nonempty {s : Set T | IsLinearSubset lt s} H (g '' G) hlin
  have hBr : IsBranch lt m := ⟨hm_max.1, fun c hc hmc => hm_max.2 hc hmc⟩
  obtain ⟨α, hα, hcnt⟩ := hT.2.2.1 m hBr
  have hmc : m.Countable := (countable_Iio_iff_of_isBranchLength hα).1 hcnt
  have hGc : (g '' G).Countable := hmc.mono hm_sub
  -- The levels met by `G` are countable, hence bounded below `ω₁`.
  have hSc : ((fun x : T => treeOrderType lt x) '' (g '' G)).Countable := hGc.image _
  have hSlt : ∀ s ∈ (fun x : T => treeOrderType lt x) '' (g '' G), s < omegaOneAt.{u} := by
    rintro _ ⟨x, _, rfl⟩
    exact maOt_lt_O hT x
  obtain ⟨σ, hσ, hσb⟩ := maExists_bound hSc hSlt
  obtain ⟨x, hxG, hxd⟩ := hmeet _ (hDmem ⟨σ, hσ⟩)
  have hxS : treeOrderType lt (g x) ∈ (fun x : T => treeOrderType lt x) '' (g '' G) :=
    ⟨g x, ⟨x, hxG, rfl⟩, rfl⟩
  exact absurd (hσb _ hxS) (not_le.mpr hxd)

end Main

/-- Halbeisen 20.S.ma_omega1_no_suslin_tree. Under Martin's Axiom for ℵ₁ there is no Suslin tree:
no tree on a type in universe `u` satisfies `OrderTree.IsSuslinTree`. -/
theorem no_suslinTree_of_maKappa_aleph_one (h : MAκ (Cardinal.aleph 1)) :
    ¬ ∃ (T : Type u) (lt : T → T → Prop), OrderTree.IsSuslinTree lt := by
  rintro ⟨T, lt, hT⟩
  exact maNoSuslin h hT

end Halbeisen

end S_ma_omega1_no_suslin_tree

section I20_3

/-!
## Halbeisen 20.3: Martin's Axiom for ℵ₁ excludes Suslin lines

Item 20.3 says that MA(ω₁) implies there is no Suslin line. The statement takes MA(ω₁) as an explicit
hypothesis, in the glossary form `MAκ (Cardinal.aleph 1)`, and asserts that no linear order in the
universe is a Suslin line, as in `IsSuslinLine` from Chapter 20. The proof passes through item 20.2, which
converts a Suslin line into a Suslin tree, and then through the forcing argument that Martin's Axiom for
ℵ₁ excludes Suslin trees, proved in the chapter's remark file imported here. Nothing is
omitted and no hypothesis is added. The Suslin line is quantified over `Type u` for an arbitrary universe,
since the book's linear orders are arbitrary sets.
-/

namespace Halbeisen

open Set
open scoped Cardinal

universe u

/-- Halbeisen 20.3. Under Martin's Axiom for ℵ₁ there is no Suslin line: no linear order on a type
in universe `u` is a dense, unbounded, complete, ccc order that is not separable. -/
theorem not_isSuslinLine_of_maKappa_aleph_one (h : MAκ (Cardinal.aleph 1)) :
    ¬ ∃ (P : Type u) (i : LinearOrder P), @IsSuslinLine P i := by
  rintro ⟨P, i, hS⟩
  obtain ⟨T, lt, hT⟩ := exists_suslinLine_iff_exists_suslinTree.mp ⟨P, i, hS⟩
  exact no_suslinTree_of_maKappa_aleph_one h ⟨T, lt, hT⟩

end Halbeisen

end I20_3

section S_ma_implies_real_line

/-!
## Halbeisen 20.S.ma_implies_real_line: MA(ω₁) forces every complete ccc dense order to be the real line

The item says that under MA(ω₁), every dense, unbounded, complete linear order with the chain condition
is isomorphic to the real line. The Lean renders MA(ω₁) as `MAκ (Cardinal.aleph 1)` from Chapter 14, and
the linear-order notions as the Chapter 20 glossary. The book obtains the claim from Proposition 20.3
(under MA(ω₁) there is no Suslin line, so such an order is separable) together with Cantor's
characterisation of the real line, which the book cites as well known. The Cantor characterisation is
taken as an explicit hypothesis, the cited proposition `Halbeisen.Cited.cantor_characterisation` (item
20.S.cantor_characterisation), at universe zero.

Two conventions are fixed here. The order is taken over `Type` (universe zero), since MA(κ) and the real
line are both there. The order is assumed non-empty: the empty order satisfies the four hypotheses
vacuously but is not isomorphic to the real line, so the claim is read for non-empty orders. This is the
degenerate-case hypothesis of the formalization, the same reading as in the glossary's `SuslinProblem`.
Proposition 20.3 is not stated here; it is not needed for the statement, and the proof stage will use its
formalization.
-/

namespace Halbeisen

open Set

/-- Halbeisen 20.S.ma_implies_real_line, assuming Halbeisen 20.S.cantor_characterisation (cited). Under
MA(ℵ₁), every non-empty dense, unbounded, complete linear order over `Type` that satisfies the chain
condition is order-isomorphic to the real line. hypothesis_added: the non-emptiness of the order. -/
theorem ma_implies_real_line
    (hMA : MAκ (Cardinal.aleph 1)) (hCantor : Halbeisen.Cited.cantor_characterisation.{0})
    (P : Type) [LinearOrder P] [Nonempty P]
    (hdense : DenselyOrdered P) (hunb : IsUnboundedLinOrder P) (hcomp : IsCompleteLinOrder P)
    (hccc : LinOrderCCC P) :
    Nonempty (P ≃o ℝ) := by
  -- Under MA(ℵ₁) there is no Suslin line (Proposition 20.3), so a dense, unbounded, complete ccc
  -- order is separable; the cited Cantor characterisation then gives the isomorphism with ℝ.
  have hsep : IsSeparableLinOrder P := by
    by_contra hns
    exact not_isSuslinLine_of_maKappa_aleph_one hMA
      ⟨P, inferInstance, hdense, hunb, hcomp, hccc, hns⟩
  obtain ⟨-, hiso⟩ := hCantor
  exact hiso P ‹Nonempty P› hdense hunb hcomp hsep

end Halbeisen

end S_ma_implies_real_line

section I20_5

/-!
## Halbeisen 20.5: a coherent sequence of injections of the countable ordinals

The statement asserts the existence of a sequence `⟨e_α : α < ω₁⟩` of functions, with `e α` a function from
`α` into `ω = ℕ` (the value of `e α ξ` matters only for `ξ < α < ω₁`), with three properties: each `e α`
is injective on `α`; for `α < β < ω₁` the functions `e α` and `e β` disagree at only finitely many points
of `α`; and the set of naturals missed by `e α` on `α` is infinite. This is the glossary's predicate
`IsLemma205Sequence`, the notion used by the later items on the tree `T_ω₁`.

The book's statement omits the infinite ordinals from the third clause: it is printed for `α ∈ ω`, where
it holds for every function because the image of a finite set is finite. The proof uses the clause at
infinite countable ordinals (at successors `γ + 1` and at the cofinal ordinals `γ_k` of a limit), and the
later construction of `T_ω₁` needs it there, so we assume the clause for every `α ∈ ω₁` (an erratum).
The repaired statement implies the literal one.

The sequence is a total function `Ordinal.{0} → Ordinal.{0} → ℕ`, as in the glossary's convention for
Chapter 20. The sequence is built by transfinite recursion: at each `α < ω₁` a function on `α` is chosen
that agrees with all earlier members up to finitely many points, is injective, and misses infinitely many
naturals. Successor steps add one point with a fresh value. At a limit, the values are repaired piece by
piece along a cofinal `ω`-sequence, with fresh values drawn from an infinite set that is almost disjoint from
all earlier ranges.
-/

namespace Halbeisen

open Set
open scoped Classical

/-! ### Small rewriting facts -/

private lemma ite_of_pos {c : Prop} [Decidable c] {α : Type*} {a b : α} (h : c) :
    (if c then a else b) = a :=
  by simp [h]

private lemma ite_of_neg {c : Prop} [Decidable c] {α : Type*} {a b : α} (h : ¬c) :
    (if c then a else b) = b :=
  by simp [h]

private lemma dite_of_pos {c : Prop} [Decidable c] {α : Sort*} {t : c → α} {e : ¬c → α} (h : c) :
    dite c t e = t h := by
  simp [h]

private lemma not_lt_zero_ord_I20_5 (ξ : Ordinal.{0}) : ¬ ξ < 0 :=
  not_lt.2 bot_le

/-! ### Finite sets arising from coherence -/

private lemma finite_image_diff {f g : Ordinal.{0} → ℕ} {γ δ : Ordinal.{0}} (hle : γ ≤ δ)
    (hD : {ξ | ξ < γ ∧ f ξ ≠ g ξ}.Finite) : (f '' Iio γ \ g '' Iio δ).Finite := by
  refine (hD.image f).subset ?_
  rintro y ⟨⟨ξ, hξ, rfl⟩, hy⟩
  exact ⟨ξ, ⟨hξ, fun h => hy ⟨ξ, lt_of_lt_of_le hξ hle, h.symm⟩⟩, rfl⟩

/-- The points of `I` whose `g`-value lies in `T`. -/
private abbrev pieceBad (I : Set Ordinal.{0}) (g : Ordinal.{0} → ℕ) (T : Set ℕ) : Set Ordinal.{0} :=
  {ξ | ξ ∈ I ∧ g ξ ∈ T}

private lemma finite_pieceBad {g : Ordinal.{0} → ℕ} {I : Set Ordinal.{0}}
    (hg : InjOn g I) {T : Set ℕ} (hT : (T ∩ g '' I).Finite) : (pieceBad I g T).Finite := by
  have hinj : InjOn g (pieceBad I g T) := hg.mono (fun x hx => hx.1)
  refine Set.Finite.of_finite_image (hT.subset ?_) hinj
  rintro y ⟨x, hx, rfl⟩
  exact ⟨hx.2, x, hx.1, rfl⟩

/-- An injection of a finite set into an infinite set of naturals. -/
private lemma exists_injOn_finite_into {ι : Type*} {s : Set ι} (hs : s.Finite) {S : Set ℕ}
    (hS : S.Infinite) : ∃ φ : ι → ℕ, (∀ x ∈ s, φ x ∈ S) ∧ InjOn φ s := by
  classical
  obtain ⟨t, hts, htc⟩ := hS.exists_subset_card_eq hs.toFinset.card
  have e : hs.toFinset ≃ t := Fintype.equivOfCardEq (by simp [htc])
  refine ⟨fun x => if h : x ∈ hs.toFinset then ((e ⟨x, h⟩ : t) : ℕ) else 0, ?_, ?_⟩
  · intro x hx
    have hx' : x ∈ hs.toFinset := hs.mem_toFinset.2 hx
    simp only [dite_of_pos hx']
    exact hts (e ⟨x, hx'⟩).2
  · intro x hx y hy hxy
    have hx' : x ∈ hs.toFinset := hs.mem_toFinset.2 hx
    have hy' : y ∈ hs.toFinset := hs.mem_toFinset.2 hy
    simp only [dite_of_pos hx', dite_of_pos hy'] at hxy
    have h2 : (⟨x, hx'⟩ : hs.toFinset) = ⟨y, hy'⟩ := e.injective (Subtype.ext hxy)
    exact congrArg Subtype.val h2

/-! ### A diagonal set almost disjoint from a chain of sets -/

private def diagSet_I20_5 (B : ℕ → Set ℕ) (n : ℕ) : Set ℕ := (⋃ j ∈ Set.Iic n, B j)ᶜ

private lemma diagSet_infinite {B : ℕ → Set ℕ} (hco : ∀ n, (univ \ B n).Infinite)
    (hfin : ∀ j n, j ≤ n → (B j \ B n).Finite) (n : ℕ) : (diagSet_I20_5 B n).Infinite := by
  have hfu : (⋃ j ∈ Set.Iic n, (B j \ B n)).Finite :=
    (Set.finite_Iic n).biUnion fun j hj => hfin j n (Set.mem_Iic.1 hj)
  refine Set.Infinite.mono ?_ ((hco n).sdiff hfu)
  intro x hx
  obtain ⟨hx1, hx2⟩ := hx
  unfold diagSet_I20_5
  intro hmem
  obtain ⟨j, hj, hxj⟩ := Set.mem_iUnion₂.1 hmem
  exact hx2 (Set.mem_iUnion₂.2 ⟨j, hj, hxj, hx1.2⟩)

open scoped Classical in
private noncomputable def diagStep (B : ℕ → Set ℕ) (n prev : ℕ) : ℕ :=
  if h : ∃ x, x ∈ diagSet_I20_5 B n ∧ prev < x then Classical.choose h else 0

open scoped Classical in
private noncomputable def diagSeq_I20_5 (B : ℕ → Set ℕ) : ℕ → ℕ
  | 0 => diagStep B 0 0
  | n + 1 => diagStep B (n + 1) (diagSeq_I20_5 B n)

private lemma diagStep_spec {B : ℕ → Set ℕ} (hco : ∀ n, (univ \ B n).Infinite)
    (hfin : ∀ j n, j ≤ n → (B j \ B n).Finite) (n prev : ℕ) :
    diagStep B n prev ∈ diagSet_I20_5 B n ∧ prev < diagStep B n prev := by
  have h : ∃ x, x ∈ diagSet_I20_5 B n ∧ prev < x := by
    obtain ⟨x, hx, hlt⟩ := (diagSet_infinite hco hfin n).exists_gt prev
    exact ⟨x, hx, hlt⟩
  unfold diagStep
  rw [dite_of_pos h]
  exact Classical.choose_spec h

private lemma exists_diagonal_I20_5 (B : ℕ → Set ℕ) (hco : ∀ n, (univ \ B n).Infinite)
    (hfin : ∀ j n, j ≤ n → (B j \ B n).Finite) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ j, (range a ∩ B j).Finite := by
  have hspec := diagStep_spec hco hfin
  have ha_mem : ∀ n, diagSeq_I20_5 B n ∈ diagSet_I20_5 B n := by
    intro n
    cases n with
    | zero => exact (hspec 0 0).1
    | succ m => exact (hspec (m + 1) (diagSeq_I20_5 B m)).1
  have hmono : StrictMono (diagSeq_I20_5 B) := by
    apply strictMono_nat_of_lt_succ
    intro n
    exact (hspec (n + 1) (diagSeq_I20_5 B n)).2
  refine ⟨diagSeq_I20_5 B, hmono, fun j => ?_⟩
  refine ((Set.finite_Iio j).image (diagSeq_I20_5 B)).subset ?_
  rintro y ⟨⟨n, rfl⟩, hy⟩
  refine ⟨n, ?_, rfl⟩
  by_contra hnj
  have hjn : j ≤ n := le_of_not_gt hnj
  exact (show diagSeq_I20_5 B n ∉ ⋃ j' ∈ Set.Iic n, B j' from ha_mem n)
    (Set.mem_iUnion₂.2 ⟨j, Set.mem_Iic.2 hjn, hy⟩)

/-! ### The piece lemma: repairing a finite part of a function -/

open scoped Classical in
private lemma exists_piece_I20_5 (I : Set Ordinal.{0}) (g : Ordinal.{0} → ℕ) (hg : InjOn g I)
    (T S : Set ℕ) (hS : S.Infinite) (hT : (T ∩ g '' I).Finite) (hST : (S ∩ T).Finite)
    (hSg : (S ∩ g '' I).Finite) :
    ∃ Q : Ordinal.{0} → ℕ, (∀ ξ ∈ I, Q ξ ∉ T) ∧ InjOn Q I ∧
      {ξ | ξ ∈ I ∧ Q ξ ≠ g ξ}.Finite := by
  have hbadf : (pieceBad I g T).Finite := finite_pieceBad hg hT
  have hS'inf : (S \ ((S ∩ T) ∪ (S ∩ g '' I))).Infinite := hS.sdiff (hST.union hSg)
  obtain ⟨φ, hφS, hφinj⟩ := exists_injOn_finite_into hbadf hS'inf
  have hS'notT : ∀ x ∈ S \ ((S ∩ T) ∪ (S ∩ g '' I)), x ∉ T := fun x hx hxT =>
    hx.2 (Or.inl ⟨hx.1, hxT⟩)
  have hS'notg : ∀ x ∈ S \ ((S ∩ T) ∪ (S ∩ g '' I)), ∀ ξ ∈ I, x ≠ g ξ :=
    fun x hx ξ hξ hxg => hx.2 (Or.inr ⟨hx.1, ξ, hξ, hxg.symm⟩)
  refine ⟨fun ξ => if ξ ∈ pieceBad I g T then φ ξ else g ξ, ?_, ?_, ?_⟩
  · intro ξ hξ
    show (if ξ ∈ pieceBad I g T then φ ξ else g ξ) ∉ T
    by_cases hb : ξ ∈ pieceBad I g T
    · rw [ite_of_pos hb]
      exact hS'notT _ (hφS ξ hb)
    · rw [ite_of_neg hb]
      exact fun h => hb ⟨hξ, h⟩
  · intro ξ hξ η hη heq
    have heq' : (if ξ ∈ pieceBad I g T then φ ξ else g ξ) =
        (if η ∈ pieceBad I g T then φ η else g η) := heq
    by_cases hb1 : ξ ∈ pieceBad I g T <;> by_cases hb2 : η ∈ pieceBad I g T
    · rw [ite_of_pos hb1, ite_of_pos hb2] at heq'
      exact hφinj hb1 hb2 heq'
    · rw [ite_of_pos hb1, ite_of_neg hb2] at heq'
      exact absurd heq' (hS'notg _ (hφS ξ hb1) η hη)
    · rw [ite_of_neg hb1, ite_of_pos hb2] at heq'
      exact absurd heq'.symm (hS'notg _ (hφS η hb2) ξ hξ)
    · rw [ite_of_neg hb1, ite_of_neg hb2] at heq'
      exact hg hξ hη heq'
  · refine hbadf.subset ?_
    rintro ξ ⟨hξ, hne⟩
    by_cases hb : ξ ∈ pieceBad I g T
    · exact hb
    · exact absurd (show (if ξ ∈ pieceBad I g T then φ ξ else g ξ) = g ξ from ite_of_neg hb) hne

/-! ### The hypotheses of the construction -/

/-- The hypothesis on a family `E` of functions on the ordinals below `α`: each member is injective
on its domain with infinite range complement, and any two members agree off finitely many points. -/
abbrev HypSeq (α : Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ) : Prop :=
  (∀ γ < α, InjOn (E γ) (Iio γ) ∧ (univ \ E γ '' Iio γ).Infinite) ∧
    ∀ γ δ, γ ≤ δ → δ < α → {ξ | ξ < γ ∧ E γ ξ ≠ E δ ξ}.Finite

/-- A function `f` is a good extension at `α` of the family `E`. -/
abbrev OkExt (α : Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ) (f : Ordinal.{0} → ℕ) : Prop :=
  InjOn f (Iio α) ∧ (∀ γ < α, {ξ | ξ < γ ∧ f ξ ≠ E γ ξ}.Finite) ∧ (univ \ f '' Iio α).Infinite

private lemma okExt_congr {α : Ordinal.{0}} {E E' : Ordinal.{0} → Ordinal.{0} → ℕ}
    (h : ∀ γ < α, E γ = E' γ) {f : Ordinal.{0} → ℕ} (hf : OkExt α E f) : OkExt α E' f := by
  refine ⟨hf.1, fun γ hγ => ?_, hf.2.2⟩
  rw [← h γ hγ]
  exact hf.2.1 γ hγ

/-! ### Successor step -/

open scoped Classical in
private lemma ok_succ (γ : Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ)
    (hE : HypSeq (Order.succ γ) E) : ∃ f, OkExt (Order.succ γ) E f := by
  have hγ : γ < Order.succ γ := Order.lt_succ γ
  obtain ⟨hinj, hco⟩ := hE.1 γ hγ
  obtain ⟨n, hn⟩ := hco.nonempty
  have hnot : n ∉ E γ '' Iio γ := hn.2
  have hle : ∀ ξ, ξ < Order.succ γ → ξ = γ ∨ ξ < γ :=
    fun ξ hξ => (Order.le_of_lt_succ hξ).eq_or_lt
  set f : Ordinal.{0} → ℕ := fun ξ => if ξ = γ then n else E γ ξ with hf
  have hf_lt : ∀ ξ, ξ < γ → f ξ = E γ ξ := fun ξ hξ => ite_of_neg (ne_of_lt hξ)
  have hf_γ : f γ = n := ite_of_pos rfl
  refine ⟨f, ?_, ?_, ?_⟩
  · intro ξ hξ η hη h
    rcases hle ξ hξ with h1 | h1 <;> rcases hle η hη with h2 | h2
    · exact h1.trans h2.symm
    · rw [h1, hf_γ, hf_lt η h2] at h
      exact (hnot ⟨η, h2, h.symm⟩).elim
    · rw [h2, hf_γ, hf_lt ξ h1] at h
      exact (hnot ⟨ξ, h1, h⟩).elim
    · rw [hf_lt ξ h1, hf_lt η h2] at h
      exact hinj h1 h2 h
  · intro δ hδ
    have hδγ : δ ≤ γ := Order.le_of_lt_succ hδ
    refine (hE.2 δ γ hδγ hγ).subset ?_
    rintro ξ ⟨hξδ, hne⟩
    have hξγ : ξ < γ := lt_of_lt_of_le hξδ hδγ
    exact ⟨hξδ, fun h => hne (by rw [hf_lt ξ hξγ, h])⟩
  · have hsub : (univ \ E γ '' Iio γ) \ {n} ⊆ univ \ f '' Iio (Order.succ γ) := by
      rintro x ⟨⟨_, hx⟩, hxn⟩
      refine ⟨mem_univ _, ?_⟩
      rintro ⟨ξ, hξ, hfx⟩
      rcases hle ξ hξ with h1 | h1
      · exact hxn (by rw [mem_singleton_iff, ← hfx, h1, hf_γ])
      · exact hx ⟨ξ, h1, by rw [← hfx, hf_lt ξ h1]⟩
    exact Set.Infinite.mono hsub (hco.sdiff (Set.finite_singleton n))

/-! ### Cofinal sequences in countable limits -/

private noncomputable def cofSeq (g : ℕ → Ordinal.{0}) : ℕ → Ordinal.{0}
  | 0 => 0
  | k + 1 => Order.succ (max (cofSeq g k) (g k))

private lemma exists_cofinal (α : Ordinal.{0}) (hα : α < omegaOne) (hlim : Order.IsSuccLimit α) :
    ∃ γ : ℕ → Ordinal.{0}, γ 0 = 0 ∧ Monotone γ ∧ (∀ k, γ k < α) ∧ ∀ ξ < α, ∃ k, ξ < γ k := by
  have hα' : α < Ordinal.omega 1 := by
    unfold omegaOne at hα
    rwa [Cardinal.ord_aleph] at hα
  have hc : (Iio α).Countable := Cardinal.countable_Iio_of_lt_omega_one hα'

  have hpos : (0 : Ordinal.{0}) < α := lt_trans zero_lt_one (Ordinal.one_lt_of_isSuccLimit hlim)
  have : Countable (Iio α) := hc.to_subtype
  have : Nonempty (Iio α) := ⟨⟨0, hpos⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Iio α)
  have hg : ∀ k, (e k : Ordinal.{0}) < α := fun k => (e k).2
  have hcov : ∀ ξ < α, ∃ k, ξ = (e k : Ordinal.{0}) := by
    intro ξ hξ
    obtain ⟨k, hk⟩ := he ⟨ξ, hξ⟩
    exact ⟨k, by rw [hk]⟩
  have hlt : ∀ k, cofSeq (fun k => (e k : Ordinal.{0})) k < α := by
    intro k
    induction k with
    | zero => exact hpos
    | succ k ih => exact hlim.succ_lt (max_lt ih (hg k))
  refine ⟨cofSeq (fun k => (e k : Ordinal.{0})), rfl, monotone_nat_of_le_succ fun k => ?_,
    hlt, fun ξ hξ => ?_⟩
  · show cofSeq (fun k => (e k : Ordinal.{0})) k ≤
      Order.succ (max (cofSeq (fun k => (e k : Ordinal.{0})) k) (e k : Ordinal.{0}))
    exact le_trans (le_max_left _ _) (Order.le_succ _)
  · obtain ⟨k, rfl⟩ := hcov ξ hξ
    exact ⟨k + 1, lt_of_le_of_lt (le_max_right _ _) (Order.lt_succ _)⟩

/-! ### The repaired sequence along a cofinal chain -/

/-- The pieces `[γ_k, γ_{k+1})` of the limit step. -/
abbrev pieceSet (γs : ℕ → Ordinal.{0}) (k : ℕ) : Set Ordinal.{0} :=
  {ξ | γs k ≤ ξ ∧ ξ < γs (k + 1)}

/-- The forbidden values of the piece `k`: the values already used below `γ_k`, and `A1`. -/
abbrev pieceT (γs : ℕ → Ordinal.{0}) (A1 : Set ℕ) (k : ℕ) (F : Ordinal.{0} → ℕ) : Set ℕ :=
  (F '' Iio (γs k)) ∪ A1

private def pieceSpec (γs : ℕ → Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ) (A1 : Set ℕ)
    (k : ℕ) (F Q : Ordinal.{0} → ℕ) : Prop :=
  (∀ ξ ∈ pieceSet γs k, Q ξ ∉ pieceT γs A1 k F) ∧ InjOn Q (pieceSet γs k) ∧
    {ξ | ξ ∈ pieceSet γs k ∧ Q ξ ≠ E (γs (k + 1)) ξ}.Finite

open scoped Classical in
private noncomputable def pieceChoice (γs : ℕ → Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ)
    (A1 : Set ℕ) (k : ℕ) (F : Ordinal.{0} → ℕ) : Ordinal.{0} → ℕ :=
  if h : ∃ Q, pieceSpec γs E A1 k F Q then Classical.choose h else F

open scoped Classical in
private noncomputable def seqF (γs : ℕ → Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ)
    (A1 : Set ℕ) : ℕ → Ordinal.{0} → ℕ
  | 0 => fun _ => 0
  | k + 1 => fun ξ =>
    if ξ ∈ pieceSet γs k then pieceChoice γs E A1 k (seqF γs E A1 k) ξ else seqF γs E A1 k ξ

private lemma seqF_succ (γs : ℕ → Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ) (A1 : Set ℕ)
    (k : ℕ) (ξ : Ordinal.{0}) :
    seqF γs E A1 (k + 1) ξ = if ξ ∈ pieceSet γs k then
      pieceChoice γs E A1 k (seqF γs E A1 k) ξ else seqF γs E A1 k ξ := rfl

private lemma seqF_succ_lt (γs : ℕ → Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ) (A1 : Set ℕ)
    (k : ℕ) (ξ : Ordinal.{0}) (hξ : ξ < γs k) :
    seqF γs E A1 (k + 1) ξ = seqF γs E A1 k ξ := by
  have hn : ¬ (ξ ∈ pieceSet γs k) := fun h => not_le.2 hξ h.1
  rw [seqF_succ, ite_of_neg hn]

private lemma seqF_stable (γs : ℕ → Ordinal.{0}) (hmono : Monotone γs)
    (E : Ordinal.{0} → Ordinal.{0} → ℕ) (A1 : Set ℕ) (k : ℕ) (ξ : Ordinal.{0}) (hξ : ξ < γs k)
    (m : ℕ) (hm : k ≤ m) : seqF γs E A1 m ξ = seqF γs E A1 k ξ := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hm
  clear hm
  induction d with
  | zero => rfl
  | succ d ih =>
    show seqF γs E A1 (k + d + 1) ξ = _
    rw [seqF_succ_lt γs E A1 (k + d) ξ (lt_of_lt_of_le hξ (hmono (Nat.le_add_right k d)))]
    exact ih

/-- The invariant of the stage `k`: injective on `γ_k`, values avoid `A1`, and eventually equal to
`E γ_k`. -/
abbrev SeqInv (γs : ℕ → Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ) (A1 : Set ℕ) (k : ℕ)
    (F : Ordinal.{0} → ℕ) : Prop :=
  InjOn F (Iio (γs k)) ∧ (∀ ξ < γs k, F ξ ∉ A1) ∧ {ξ | ξ < γs k ∧ F ξ ≠ E (γs k) ξ}.Finite

open scoped Classical in
private lemma seqF_inv (γs : ℕ → Ordinal.{0}) (α : Ordinal.{0})
    (E : Ordinal.{0} → Ordinal.{0} → ℕ) (A1 A2 : Set ℕ) (h0 : γs 0 = 0) (hmono : Monotone γs)
    (hlt : ∀ k, γs k < α) (hE : HypSeq α E)
    (hA1fin : ∀ j, (A1 ∩ E (γs j) '' Iio (γs j)).Finite)
    (hA2fin : ∀ j, (A2 ∩ E (γs j) '' Iio (γs j)).Finite)
    (hdisj : ∀ x ∈ A2, x ∉ A1) (hA2inf : A2.Infinite) (k : ℕ) :
    SeqInv γs E A1 k (seqF γs E A1 k) := by
  induction k with
  | zero =>
    have hz : ∀ ξ, ¬ ξ < γs 0 := fun ξ hξ => by
      rw [h0] at hξ
      exact not_lt_zero_ord_I20_5 ξ hξ
    refine ⟨?_, ?_, ?_⟩
    · intro ξ hξ
      exact absurd hξ (hz ξ)
    · intro ξ hξ
      exact absurd hξ (hz ξ)
    · exact Set.Finite.subset Set.finite_empty (fun ξ hξ => absurd hξ.1 (hz ξ))
  | succ k ih =>
    obtain ⟨hinjk, hA1k, hfink⟩ := ih
    have hlt1 : ∀ ξ, ξ < γs (k + 1) → ξ < γs k ∨ ξ ∈ pieceSet γs k := by
      intro ξ hξ
      by_cases h : ξ < γs k
      · exact Or.inl h
      · exact Or.inr ⟨not_lt.1 h, hξ⟩
    have hgI : InjOn (E (γs (k + 1))) (pieceSet γs k) :=
      (hE.1 _ (hlt (k + 1))).1.mono (fun ξ hξ => hξ.2)
    have hDfin : {η | η < γs k ∧ seqF γs E A1 k η ≠ E (γs (k + 1)) η}.Finite := by
      refine ((hfink.union (hE.2 (γs k) (γs (k + 1)) (hmono (Nat.le_succ k))
        (hlt (k + 1)))).subset ?_)
      rintro η ⟨hη, hne⟩
      by_cases h : seqF γs E A1 k η = E (γs k) η
      · exact Or.inr ⟨hη, fun h' => hne (h.trans h')⟩
      · exact Or.inl ⟨hη, h⟩
    set F := seqF γs E A1 k with hF
    have hRg : ((F '' Iio (γs k)) ∩ (E (γs (k + 1)) '' pieceSet γs k)).Finite := by
      refine (hDfin.image F).subset ?_
      rintro y ⟨⟨η, hη, rfl⟩, ⟨ξ, hξ, hgx⟩⟩
      refine ⟨η, ⟨hη, ?_⟩, rfl⟩
      intro hFg
      have hηlt : η < γs (k + 1) := lt_of_lt_of_le hη (hmono (Nat.le_succ k))
      have heq : η = ξ := (hE.1 _ (hlt (k + 1))).1 hηlt hξ.2 (hFg.symm.trans hgx.symm)
      rw [heq] at hη
      exact absurd hξ.1 (not_le.2 hη)
    have hT : ((pieceT γs A1 k F) ∩ (E (γs (k + 1)) '' pieceSet γs k)).Finite := by
      refine (hRg.union (hA1fin (k + 1))).subset ?_
      rintro y ⟨hyT, ⟨ξ, hξ, hgy⟩⟩
      rcases hyT with hyR | hyA
      · exact Or.inl ⟨hyR, ⟨ξ, hξ, hgy⟩⟩
      · exact Or.inr ⟨hyA, ξ, hξ.2, hgy⟩
    have hST : (A2 ∩ pieceT γs A1 k F).Finite := by
      refine ((hA2fin k).union (hfink.image F)).subset ?_
      rintro y ⟨hyA2, hyT⟩
      rcases hyT with ⟨η, hη, rfl⟩ | hyA1
      · by_cases h : F η = E (γs k) η
        · exact Or.inl ⟨hyA2, η, hη, h.symm⟩
        · exact Or.inr ⟨η, ⟨hη, h⟩, rfl⟩
      · exact absurd hyA1 (hdisj _ hyA2)
    have hSg : (A2 ∩ E (γs (k + 1)) '' pieceSet γs k).Finite := by
      refine (hA2fin (k + 1)).subset ?_
      rintro y ⟨hyA, ⟨ξ, hξ, hgy⟩⟩
      exact ⟨hyA, ξ, hξ.2, hgy⟩
    have hex : ∃ Q, pieceSpec γs E A1 k F Q := by
      obtain ⟨Q, hQ1, hQ2, hQ3⟩ := exists_piece_I20_5 (pieceSet γs k) (E (γs (k + 1))) hgI
        (pieceT γs A1 k F) A2 hA2inf hT hST hSg
      exact ⟨Q, hQ1, hQ2, hQ3⟩
    have hP : pieceSpec γs E A1 k F (pieceChoice γs E A1 k F) := by
      unfold pieceChoice
      rw [dite_of_pos hex]
      exact Classical.choose_spec hex
    obtain ⟨hP1, hP2, hP3⟩ := hP
    have hG_lt : ∀ ξ, ξ < γs k → seqF γs E A1 (k + 1) ξ = F ξ :=
      fun ξ hξ => seqF_succ_lt γs E A1 k ξ hξ
    have hG_pc : ∀ ξ ∈ pieceSet γs k,
        seqF γs E A1 (k + 1) ξ = pieceChoice γs E A1 k F ξ := fun ξ hξ => by
      rw [seqF_succ, ite_of_pos hξ]
    refine ⟨?_, ?_, ?_⟩
    · intro ξ hξ η hη heq
      rcases hlt1 ξ hξ with h1 | h1 <;> rcases hlt1 η hη with h2 | h2
      · rw [hG_lt ξ h1, hG_lt η h2] at heq
        exact hinjk h1 h2 heq
      · rw [hG_lt ξ h1, hG_pc η h2] at heq
        exact (hP1 η h2 (Or.inl ⟨ξ, h1, heq⟩)).elim
      · rw [hG_pc ξ h1, hG_lt η h2] at heq
        exact (hP1 ξ h1 (Or.inl ⟨η, h2, heq.symm⟩)).elim
      · rw [hG_pc ξ h1, hG_pc η h2] at heq
        exact hP2 h1 h2 heq
    · intro ξ hξ hA
      rcases hlt1 ξ hξ with h1 | h1
      · rw [hG_lt ξ h1] at hA
        exact hA1k ξ h1 hA
      · rw [hG_pc ξ h1] at hA
        exact hP1 ξ h1 (Or.inr hA)
    · refine (((hfink.union (hE.2 (γs k) (γs (k + 1)) (hmono (Nat.le_succ k)) (hlt (k + 1)))).union
        hP3).subset ?_)
      rintro ξ ⟨hξ, hne⟩
      rcases hlt1 ξ hξ with h1 | h1
      · rw [hG_lt ξ h1] at hne
        by_cases h2 : F ξ = E (γs k) ξ
        · exact Or.inl (Or.inr ⟨h1, fun h' => hne (by rw [h2, h'])⟩)
        · exact Or.inl (Or.inl ⟨h1, h2⟩)
      · rw [hG_pc ξ h1] at hne
        exact Or.inr ⟨h1, hne⟩

/-- The sequence `f ξ = seqF k ξ` for any stage `k` with `ξ < γ_k`. -/
private noncomputable def limitFn (γs : ℕ → Ordinal.{0}) (E : Ordinal.{0} → Ordinal.{0} → ℕ)
    (A1 : Set ℕ) (ξ : Ordinal.{0}) : ℕ :=
  if h : ∃ k, ξ < γs k then seqF γs E A1 (Nat.find h) ξ else 0

private lemma limitFn_eq (γs : ℕ → Ordinal.{0}) (hmono : Monotone γs)
    (E : Ordinal.{0} → Ordinal.{0} → ℕ) (A1 : Set ℕ) (m : ℕ) (ξ : Ordinal.{0}) (hξ : ξ < γs m) :
    limitFn γs E A1 ξ = seqF γs E A1 m ξ := by
  have h : ∃ k, ξ < γs k := ⟨m, hξ⟩
  unfold limitFn
  rw [dite_of_pos h]
  exact (seqF_stable γs hmono E A1 (Nat.find h) ξ (Nat.find_spec h) m
    (Nat.find_min' h hξ)).symm

/-- The limit step: a good extension at a countable limit. -/
private lemma ok_limit (α : Ordinal.{0}) (hα : α < omegaOne) (hlim : Order.IsSuccLimit α)
    (E : Ordinal.{0} → Ordinal.{0} → ℕ) (hE : HypSeq α E) : ∃ f, OkExt α E f := by
  obtain ⟨γs, h0, hmono, hlt, hcof⟩ := exists_cofinal α hα hlim
  have hcoh : ∀ j n, j ≤ n → {ξ | ξ < γs j ∧ E (γs j) ξ ≠ E (γs n) ξ}.Finite :=
    fun j n h => hE.2 _ _ (hmono h) (hlt n)
  obtain ⟨a, hamono, hadiag⟩ := exists_diagonal_I20_5 (fun j => E (γs j) '' Iio (γs j))
    (fun j => (hE.1 _ (hlt j)).2) (fun j n h => finite_image_diff (hmono h) (hcoh j n h))
  set A1 : Set ℕ := range (fun n => a (2 * n)) with hA1
  set A2 : Set ℕ := range (fun n => a (2 * n + 1)) with hA2
  have hA1inf : A1.Infinite := Set.infinite_range_of_injective (fun m n h => by
    have := hamono.injective h
    omega)
  have hA2inf : A2.Infinite := Set.infinite_range_of_injective (fun m n h => by
    have := hamono.injective h
    omega)
  have hdisj : ∀ x ∈ A2, x ∉ A1 := by
    rintro x ⟨m, rfl⟩ ⟨n, hn⟩
    have := hamono.injective hn
    omega
  have hA1fin : ∀ j, (A1 ∩ E (γs j) '' Iio (γs j)).Finite := fun j =>
    (hadiag j).subset (fun x hx => by
      obtain ⟨⟨n, hn⟩, hxB⟩ := hx
      exact ⟨⟨2 * n, hn⟩, hxB⟩)
  have hA2fin : ∀ j, (A2 ∩ E (γs j) '' Iio (γs j)).Finite := fun j =>
    (hadiag j).subset (fun x hx => by
      obtain ⟨⟨n, hn⟩, hxB⟩ := hx
      exact ⟨⟨2 * n + 1, hn⟩, hxB⟩)
  have hinv : ∀ k, SeqInv γs E A1 k (seqF γs E A1 k) := fun k =>
    seqF_inv γs α E A1 A2 h0 hmono hlt hE hA1fin hA2fin hdisj hA2inf k
  refine ⟨limitFn γs E A1, ?_, ?_, ?_⟩
  · intro ξ hξ η hη heq
    obtain ⟨k1, hk1⟩ := hcof ξ hξ
    obtain ⟨k2, hk2⟩ := hcof η hη
    have hm1 : ξ < γs (max k1 k2) := lt_of_lt_of_le hk1 (hmono (le_max_left _ _))
    have hm2 : η < γs (max k1 k2) := lt_of_lt_of_le hk2 (hmono (le_max_right _ _))
    rw [limitFn_eq γs hmono E A1 _ ξ hm1, limitFn_eq γs hmono E A1 _ η hm2] at heq
    exact (hinv (max k1 k2)).1 hm1 hm2 heq
  · intro γ' hγ'
    obtain ⟨k, hk⟩ := hcof γ' hγ'
    have hflip : {ξ | ξ < γ' ∧ E (γs k) ξ ≠ E γ' ξ}.Finite :=
      (hE.2 γ' (γs k) hk.le (hlt k)).subset (fun ξ hξ => ⟨hξ.1, fun h => hξ.2 h.symm⟩)
    refine (((hinv k).2.2).union hflip).subset ?_
    rintro ξ ⟨hξ, hne⟩
    have hξk : ξ < γs k := lt_trans hξ hk
    rw [limitFn_eq γs hmono E A1 k ξ hξk] at hne
    by_cases h : seqF γs E A1 k ξ = E (γs k) ξ
    · exact Or.inr ⟨hξ, fun h' => hne (by rw [h, h'])⟩
    · exact Or.inl ⟨hξk, h⟩
  · refine Set.Infinite.mono ?_ hA1inf
    intro x hx
    refine ⟨mem_univ _, ?_⟩
    rintro ⟨ξ, hξ, hfx⟩
    obtain ⟨k, hk⟩ := hcof ξ hξ
    rw [limitFn_eq γs hmono E A1 k ξ hk] at hfx
    exact (hinv k).2.1 ξ hk (by rw [hfx]; exact hx)

/-- Every countable stage has a good extension. -/
private lemma ok_exists (α : Ordinal.{0}) (hα : α < omegaOne)
    (E : Ordinal.{0} → Ordinal.{0} → ℕ) (hE : HypSeq α E) : ∃ f, OkExt α E f := by
  rcases Ordinal.zero_or_succ_or_isSuccLimit α with h0 | ⟨γ, rfl⟩ | hlim
  · subst h0
    refine ⟨fun _ => 0, ?_, ?_, ?_⟩
    · intro ξ hξ
      exact absurd hξ (not_lt_zero_ord_I20_5 ξ)
    · intro γ hγ
      exact absurd hγ (not_lt_zero_ord_I20_5 γ)
    · have hI : Iio (0 : Ordinal.{0}) = ∅ := by
        ext ξ
        exact ⟨fun h => absurd h (not_lt_zero_ord_I20_5 ξ), fun h => False.elim h⟩
      rw [hI, Set.image_empty, Set.sdiff_empty]
      exact Set.infinite_univ
  · exact ok_succ γ E hE
  · exact ok_limit α hα hlim E hE

/-! ### The transfinite recursion -/

/-- One recursion step: a good extension of the family below `α`, chosen when one exists. -/
private noncomputable def stepFn (α : Ordinal.{0})
    (R : ∀ y : Ordinal.{0}, y < α → (Ordinal.{0} → ℕ)) : Ordinal.{0} → ℕ :=
  if h : ∃ f, OkExt α (fun γ => if hγ : γ < α then R γ hγ else fun _ => 0) f then
    Classical.choose h else fun _ => 0

/-- The sequence of functions, by well-founded recursion on the ordinals. -/
private noncomputable def seqE : Ordinal.{0} → Ordinal.{0} → ℕ :=
  fun α => WellFounded.fix (C := fun _ => Ordinal.{0} → ℕ) wellFounded_lt
    (fun α R => stepFn α R) α

private lemma seqE_eq (α : Ordinal.{0}) : seqE α = stepFn α (fun y _ => seqE y) :=
  WellFounded.fix_eq _ _ α

private lemma seqE_ok (α : Ordinal.{0}) : α < omegaOne → OkExt α seqE (seqE α) := by
  refine WellFoundedLT.induction (motive := fun α => α < omegaOne → OkExt α seqE (seqE α)) α ?_
  intro α ih hα
  have hok : ∀ γ < α, OkExt γ seqE (seqE γ) := fun γ hγ => ih γ hγ (lt_trans hγ hα)
  have hyp : HypSeq α seqE := by
    refine ⟨fun γ hγ => ⟨(hok γ hγ).1, (hok γ hγ).2.2⟩, fun γ δ hγδ hδ => ?_⟩
    rcases eq_or_lt_of_le hγδ with h | h
    · rw [h]
      exact Set.finite_empty.subset (fun ξ hξ => absurd rfl hξ.2)
    · exact ((hok δ hδ).2.1 γ h).subset (fun ξ hξ => ⟨hξ.1, fun h' => hξ.2 h'.symm⟩)
  have key : ∀ (R : ∀ y : Ordinal.{0}, y < α → (Ordinal.{0} → ℕ)),
      (∀ γ (hγ : γ < α), R γ hγ = seqE γ) → OkExt α seqE (stepFn α R) := by
    intro R hR
    obtain ⟨f0, hf0⟩ := ok_exists α hα seqE hyp
    have hex : ∃ f, OkExt α (fun γ => if hγ : γ < α then R γ hγ else fun _ => 0) f :=
      ⟨f0, okExt_congr (fun γ hγ => by simp [hγ, hR γ hγ]) hf0⟩
    unfold stepFn
    rw [dite_of_pos hex]
    exact okExt_congr (fun γ hγ => by simp [hγ, hR γ hγ]) (Classical.choose_spec hex)
  rw [seqE_eq α]
  exact key _ (fun γ hγ => rfl)

/-- Halbeisen 20.5. There is a sequence `e` of functions on the ordinals below `ω₁` such that: each
`e α` is injective on `α`; for `α < β < ω₁`, the functions `e α` and `e β` agree on all but finitely
many points of `α`; and for each `α < ω₁`, infinitely many naturals are outside the image of `α`
under `e α`. The third clause is printed for `α ∈ ω` in the book (an erratum; see the module
docstring). -/
theorem exists_sequence_lemma_20_5 :
    ∃ e : Ordinal.{0} → Ordinal.{0} → ℕ,
      (∀ α < omegaOne, Set.InjOn (e α) (Set.Iio α)) ∧
      (∀ α β : Ordinal.{0}, α < β → β < omegaOne → {ξ | ξ < α ∧ e α ξ ≠ e β ξ}.Finite) ∧
      ∀ α < omegaOne, ((Set.univ : Set ℕ) \ e α '' Set.Iio α).Infinite := by
  refine ⟨seqE, fun α hα => (seqE_ok α hα).1, fun α β hαβ hβ => ?_,
    fun α hα => (seqE_ok α hα).2.2⟩
  exact ((seqE_ok β hβ).2.1 α hαβ).subset (fun ξ hξ => ⟨hξ.1, fun h => hξ.2 h.symm⟩)

/-- Halbeisen 20.5, in the glossary's terms: some sequence satisfies `IsLemma205Sequence`. -/
theorem exists_isLemma205Sequence : ∃ e : Ordinal.{0} → Ordinal.{0} → ℕ, IsLemma205Sequence e :=
  exists_sequence_lemma_20_5

end Halbeisen

end I20_5

section S_t_omega1_aronszajn

/-!
## Halbeisen 20.S.t_omega1_aronszajn: the tree T_ω₁ has height ω₁ and countable branches and levels

The item states that, for the sequence of Lemma 20.5, the ordered set `(T_ω₁, <)` is a tree of height
`ω₁`, all of whose branches and all of whose levels are countable. The Lean takes the sequence as a
hypothesis `he : IsLemma205Sequence e`, and states the four clauses as four theorems about the
glossary's `TOmega1 e` with its order `tOmega1Lt e`: the tree property `OrderTree.IsOrderTree` (which
includes the chapter's standing root requirement), the height `OrderTree.height` being `omegaOneAt`,
the countability of every branch, and the countability of every level `OrderTree.level` (for every
ordinal index, as in the glossary's notion of an Aronszajn tree).

The book leaves the claim that `T_ω₁` is a tree to the reader; it is part of the statement and is
formalized here as well. Nothing is deferred. No degenerate-case hypothesis is added.

The proofs work with the first coordinate `α` of a node `(α, η)` and its function `η`. Two nodes are
comparable when one first coordinate is below the other and the functions agree below it, so the
predecessors of a node are a chain indexed by the ordinals below its first coordinate. A branch is a
chain, so its first coordinates are strictly increasing and its functions glue to one injection on the
union of their domains; that union is countable, which bounds the branch. A level is countable because a
node on a fixed level is determined by the finite set of places where its function departs from the
sequence.
-/

namespace Halbeisen

open Set

/-! ### Basic facts about the nodes of `T_ω₁` -/

private theorem tOmega1_lt_omegaOne (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x : TOmega1 e) :
    x.1.1 < omegaOne :=
  x.2.1

private theorem tOmega1_zero_out (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x : TOmega1 e) :
    ∀ ξ, x.1.1 ≤ ξ → x.1.2 ξ = 0 :=
  x.2.2.1

private theorem tOmega1_injOn (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x : TOmega1 e) :
    Set.InjOn x.1.2 (Set.Iio x.1.1) :=
  x.2.2.2.1

private theorem tOmega1_fin (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x : TOmega1 e) :
    {ξ | ξ < x.1.1 ∧ x.1.2 ξ ≠ e x.1.1 ξ}.Finite :=
  x.2.2.2.2

private theorem tOmega1_ext (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x y : TOmega1 e)
    (h : x.1 = y.1) : x = y :=
  Subtype.ext h

private theorem tOmega1Lt_iff (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x y : TOmega1 e) :
    tOmega1Lt e x y ↔ x.1.1 < y.1.1 ∧ ∀ ξ, ξ < x.1.1 → y.1.2 ξ = x.1.2 ξ :=
  Iff.rfl

private theorem tOmega1Lt_trans (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x y z : TOmega1 e)
    (h1 : tOmega1Lt e x y) (h2 : tOmega1Lt e y z) : tOmega1Lt e x z := by
  obtain ⟨h1a, h1b⟩ := (tOmega1Lt_iff e x y).1 h1
  obtain ⟨h2a, h2b⟩ := (tOmega1Lt_iff e y z).1 h2
  refine (tOmega1Lt_iff e x z).2 ⟨h1a.trans h2a, fun ξ hξ => ?_⟩
  rw [h2b ξ (hξ.trans h1a), h1b ξ hξ]

private theorem tOmega1Lt_irrefl (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x : TOmega1 e) :
    ¬ tOmega1Lt e x x :=
  fun h => lt_irrefl _ ((tOmega1Lt_iff e x x).1 h).1

private theorem isStrictOrder_tOmega1 (e : Ordinal.{0} → Ordinal.{0} → ℕ) :
    IsStrictOrder (TOmega1 e) (tOmega1Lt e) where
  irrefl := fun x => tOmega1Lt_irrefl e x
  trans := fun a b c h1 h2 => tOmega1Lt_trans e a b c h1 h2

private theorem not_lt_zero_ord_S_t_omega1_aronszajn (a : Ordinal.{0}) : ¬ a < 0 := by
  simp

/-- A relation whose source strictly increases a rank into the ordinals is well-founded. -/
private theorem wf_of_rank {S : Type 1} (r : S → S → Prop) (f : S → Ordinal.{0})
    (h : ∀ a b, r a b → f a < f b) : WellFounded r :=
  Subrelation.wf (fun {a b} hab => h a b hab) (InvImage.wf f Ordinal.lt_wf)

/-- Any set of nodes that is a chain is well-ordered by the order of `T_ω₁`. -/
private theorem isWellOrder_of_linear (e : Ordinal.{0} → Ordinal.{0} → ℕ) (s : Set (TOmega1 e))
    (hs : ∀ x ∈ s, ∀ y ∈ s, x ≠ y → tOmega1Lt e x y ∨ tOmega1Lt e y x) :
    IsWellOrder ↥s (fun x y : ↥s => tOmega1Lt e x y) where
  trichotomous := fun a b hab hba => by
    by_contra hne
    rcases hs a a.2 b b.2 (fun h => hne (Subtype.ext h)) with h | h
    · exact hab h
    · exact hba h
  wf := wf_of_rank _ (fun a : ↥s => a.1.1.1)
    (fun a b h => ((tOmega1Lt_iff e a.1 b.1).1 h).1)

/-- Two predecessors of a node are comparable, and the one with the smaller first coordinate is
below the other. -/
private theorem lt_of_pred_lt (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x y z : TOmega1 e)
    (hy : tOmega1Lt e y x) (hz : tOmega1Lt e z x) (h : y.1.1 < z.1.1) :
    tOmega1Lt e y z := by
  refine (tOmega1Lt_iff e y z).2 ⟨h, fun ξ hξ => ?_⟩
  have a1 := ((tOmega1Lt_iff e z x).1 hz).2 ξ (hξ.trans h)
  have a2 := ((tOmega1Lt_iff e y x).1 hy).2 ξ hξ
  exact a1.symm.trans a2

/-- The predecessors of a node form a chain. -/
private theorem pred_linear (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x y z : TOmega1 e)
    (hy : tOmega1Lt e y x) (hz : tOmega1Lt e z x) :
    y = z ∨ tOmega1Lt e y z ∨ tOmega1Lt e z y := by
  rcases lt_trichotomy y.1.1 z.1.1 with h | h | h
  · exact Or.inr (Or.inl (lt_of_pred_lt e x y z hy hz h))
  · left
    apply tOmega1_ext e
    apply Prod.ext h
    funext ξ
    by_cases hξ : ξ < y.1.1
    · have a1 := ((tOmega1Lt_iff e z x).1 hz).2 ξ (hξ.trans_eq h)
      have a2 := ((tOmega1Lt_iff e y x).1 hy).2 ξ hξ
      exact a2.symm.trans a1
    · rw [tOmega1_zero_out e y ξ (not_lt.1 hξ),
        tOmega1_zero_out e z ξ (by rw [← h]; exact not_lt.1 hξ)]
  · exact Or.inr (Or.inr (lt_of_pred_lt e x z y hz hy h))

private theorem pred_lt_iff (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x a b : TOmega1 e)
    (ha : tOmega1Lt e a x) (hb : tOmega1Lt e b x) :
    tOmega1Lt e a b ↔ a.1.1 < b.1.1 := by
  refine ⟨fun h => ((tOmega1Lt_iff e a b).1 h).1, fun h => ?_⟩
  rcases pred_linear e x a b ha hb with h' | h' | h'
  · subst h'
    exact absurd h (lt_irrefl _)
  · exact h'
  · exact absurd ((tOmega1Lt_iff e b a).1 h').1 (lt_asymm h)

private theorem predWO (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x : TOmega1 e) :
    IsWellOrder {y : TOmega1 e // tOmega1Lt e y x} (fun a b => tOmega1Lt e a.1 b.1) :=
  isWellOrder_of_linear e {y | tOmega1Lt e y x} fun a ha b hb hab =>
    (pred_linear e x a b ha hb).elim (fun h => absurd h hab) id

/-! ### The restriction of a node to a smaller ordinal -/

private theorem mem_restr (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (x : TOmega1 e) (β : Ordinal.{0}) (hβ : β < x.1.1) :
    (β, fun ξ => if ξ < β then x.1.2 ξ else 0) ∈ tOmega1Set e := by
  have hxω := tOmega1_lt_omegaOne e x
  have hβω : β < omegaOne := hβ.trans hxω
  refine ⟨hβω, fun ξ hξ => ?_, fun a ha b hb hab => ?_, ?_⟩
  · have hξ' : ¬ ξ < β := not_lt.2 hξ
    show (if ξ < β then x.1.2 ξ else 0) = 0
    simp [hξ']
  · have ha' : a < β := ha
    have hb' : b < β := hb
    have hab' : x.1.2 a = x.1.2 b := by
      simpa [ha', hb'] using hab
    exact tOmega1_injOn e x (Set.mem_Iio.2 (ha'.trans hβ)) (Set.mem_Iio.2 (hb'.trans hβ)) hab'
  · have hfin2 := he.2.1 β x.1.1 hβ hxω
    refine ((tOmega1_fin e x).union hfin2).subset ?_
    rintro ξ ⟨hξβ, hne⟩
    have hne' : x.1.2 ξ ≠ e β ξ := by
      simpa [hξβ] using hne
    by_cases h : x.1.2 ξ = e x.1.1 ξ
    · right
      exact ⟨hξβ, fun h2 => hne' (h.trans h2.symm)⟩
    · left
      exact ⟨hξβ.trans hβ, h⟩

private noncomputable def restrT (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (x : TOmega1 e) (β : Ordinal.{0}) (hβ : β < x.1.1) : TOmega1 e :=
  ⟨(β, fun ξ => if ξ < β then x.1.2 ξ else 0), mem_restr e he x β hβ⟩

private theorem restr_lt (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (x : TOmega1 e) (β : Ordinal.{0}) (hβ : β < x.1.1) :
    tOmega1Lt e (restrT e he x β hβ) x := by
  refine (tOmega1Lt_iff e _ x).2 ⟨hβ, fun ξ hξ => ?_⟩
  have hξ' : ξ < β := hξ
  show x.1.2 ξ = if ξ < β then x.1.2 ξ else 0
  simp [hξ']

private theorem restr_eq (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x y : TOmega1 e)
    (hy : tOmega1Lt e y x) (ξ : Ordinal.{0}) :
    (if ξ < y.1.1 then x.1.2 ξ else 0) = y.1.2 ξ := by
  by_cases h : ξ < y.1.1
  · have h1 : (if ξ < y.1.1 then x.1.2 ξ else 0) = x.1.2 ξ := by simp [h]
    rw [h1]
    exact ((tOmega1Lt_iff e y x).1 hy).2 ξ h
  · have h1 : (if ξ < y.1.1 then x.1.2 ξ else 0) = 0 := by simp [h]
    rw [h1]
    exact (tOmega1_zero_out e y ξ (not_lt.1 h)).symm

/-- The nodes below `x` are in bijection with the ordinals below `x`'s first coordinate. -/
private noncomputable def predEquiv (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (x : TOmega1 e) : {y : TOmega1 e // tOmega1Lt e y x} ≃ ↥(Set.Iio x.1.1) where
  toFun y := ⟨y.1.1.1, ((tOmega1Lt_iff e y.1 x).1 y.2).1⟩
  invFun β := ⟨restrT e he x β.1 β.2, restr_lt e he x β.1 β.2⟩
  left_inv y := Subtype.ext
    (tOmega1_ext e _ _ (Prod.ext rfl (funext fun ξ => restr_eq e x y.1 y.2 ξ)))
  right_inv β := Subtype.ext (show (restrT e he x β.1 β.2).1.1 = β.1 from rfl)

private noncomputable def predRelIso (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (x : TOmega1 e) :
    RelIso (fun a b : {y : TOmega1 e // tOmega1Lt e y x} => tOmega1Lt e a.1 b.1)
      (fun a b : ↥(Set.Iio x.1.1) => a.1 < b.1) where
  toEquiv := predEquiv e he x
  map_rel_iff' := fun {a b} => (pred_lt_iff e x a.1 b.1 a.2 b.2).symm

/-- The order type of the predecessors of a node is its first coordinate, lifted to universe one. -/
private theorem treeOrderType_tOmega1 (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (x : TOmega1 e) :
    OrderTree.treeOrderType (tOmega1Lt e) x = Ordinal.lift.{1} x.1.1 := by
  have := predWO e x
  rw [OrderTree.treeOrderType_eq (tOmega1Lt e) x (predWO e x), ← Ordinal.typein_ordinal,
    ← Ordinal.type_Iio_lt]
  exact Ordinal.type_eq.2 ⟨predRelIso e he x⟩

/-! ### The root and the height -/

private theorem zero_lt_omegaOne : (0 : Ordinal.{0}) < omegaOne := by
  unfold omegaOne
  rw [Cardinal.lt_ord, Ordinal.card_zero]
  exact Cardinal.aleph_pos 1

private theorem mem_zero (e : Ordinal.{0} → Ordinal.{0} → ℕ) :
    ((0 : Ordinal.{0}), fun _ => (0 : ℕ)) ∈ tOmega1Set e := by
  refine ⟨zero_lt_omegaOne, fun ξ _ => rfl, fun a ha => absurd ha (not_lt_zero_ord_S_t_omega1_aronszajn a), ?_⟩
  exact Set.Finite.subset Set.finite_empty fun ξ hξ => absurd hξ.1 (not_lt_zero_ord_S_t_omega1_aronszajn ξ)

private theorem hasRoot_tOmega1 (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    OrderTree.HasRoot (tOmega1Lt e) := by
  refine ⟨⟨((0 : Ordinal.{0}), fun _ => (0 : ℕ)), mem_zero e⟩, ?_⟩
  ext x
  simp only [OrderTree.level, Set.mem_ofPred_eq, treeOrderType_tOmega1 e he]
  constructor
  · intro hx
    have h0 : x.1.1 = 0 := Ordinal.lift_inj.1 (hx.trans Ordinal.lift_zero.symm)
    apply Subtype.ext
    apply Prod.ext h0
    funext ξ
    exact tOmega1_zero_out e x ξ (by rw [h0]; exact zero_le)
  · intro hx
    rw [hx]
    simp

private theorem lift_omegaOne : Ordinal.lift.{1} omegaOne = omegaOneAt.{1} := by
  unfold omegaOne omegaOneAt
  rw [Cardinal.lift_ord, Cardinal.lift_aleph, Ordinal.lift_one]

/-- The node `(β, e_β)` with `β < ω₁`, the initial part of the sequence. -/
private theorem mem_elem (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (β : Ordinal.{0}) (hβ : β < omegaOne) :
    (β, fun ξ => if ξ < β then e β ξ else 0) ∈ tOmega1Set e := by
  refine ⟨hβ, fun ξ hξ => ?_, fun a ha b hb hab => ?_, ?_⟩
  · have hξ' : ¬ ξ < β := not_lt.2 hξ
    show (if ξ < β then e β ξ else 0) = 0
    simp [hξ']
  · have ha' : a < β := ha
    have hb' : b < β := hb
    have hab' : e β a = e β b := by
      simpa [ha', hb'] using hab
    exact (he.1 β hβ) ha hb hab'
  · refine Set.Finite.subset Set.finite_empty ?_
    rintro ξ ⟨hξ, hne⟩
    exact absurd (by simp [hξ]) hne

private noncomputable def elemT (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (β : Ordinal.{0}) (hβ : β < omegaOne) : TOmega1 e :=
  ⟨(β, fun ξ => if ξ < β then e β ξ else 0), mem_elem e he β hβ⟩

private theorem tOmega1_height_aux (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    OrderTree.height (tOmega1Lt e) = omegaOneAt := by
  unfold OrderTree.height
  apply le_antisymm
  · apply ciSup_le'
    intro x
    rw [treeOrderType_tOmega1 e he x, Order.add_one_le_iff, ← lift_omegaOne]
    exact Ordinal.lift_lt.2 (tOmega1_lt_omegaOne e x)
  · apply le_of_forall_lt
    intro γ hγ
    rw [← lift_omegaOne] at hγ
    obtain ⟨β, hβ, rfl⟩ := Ordinal.lt_lift_iff.1 hγ
    have hx : OrderTree.treeOrderType (tOmega1Lt e) (elemT e he β hβ) + 1 ≤
        ⨆ x : TOmega1 e, OrderTree.treeOrderType (tOmega1Lt e) x + 1 :=
      le_ciSup Ordinal.bddAbove_of_small (elemT e he β hβ)
    rw [treeOrderType_tOmega1 e he] at hx
    exact lt_of_lt_of_le (lt_add_one _) hx

/-! ### Branches -/

/-- A chain of nodes has countably many first coordinates, so it is countable. -/
private theorem branch_countable (e : Ordinal.{0} → Ordinal.{0} → ℕ) (b : Set (TOmega1 e))
    (hc : ∀ x ∈ b, ∀ y ∈ b, x ≠ y → tOmega1Lt e x y ∨ tOmega1Lt e y x) : b.Countable := by
  have agree : ∀ x ∈ b, ∀ y ∈ b, ∀ ξ, ξ < x.1.1 → ξ < y.1.1 → x.1.2 ξ = y.1.2 ξ := by
    intro x hx y hy ξ hxξ hyξ
    by_cases hxy : x = y
    · subst hxy
      rfl
    · rcases hc x hx y hy hxy with h | h
      · exact (((tOmega1Lt_iff e x y).1 h).2 ξ hxξ).symm
      · exact ((tOmega1Lt_iff e y x).1 h).2 ξ hyξ
  have hf : ∀ ξ : Ordinal.{0}, ∃ n : ℕ, ∀ x ∈ b, ξ < x.1.1 → x.1.2 ξ = n := by
    intro ξ
    by_cases h : ∃ x ∈ b, ξ < x.1.1
    · obtain ⟨x0, hx0, hξ0⟩ := h
      exact ⟨x0.1.2 ξ, fun y hy hξy => agree y hy x0 hx0 ξ hξy hξ0⟩
    · exact ⟨0, fun y hy hξy => absurd ⟨y, hy, hξy⟩ h⟩
  choose f hf using hf
  have hD : {ξ : Ordinal.{0} | ∃ x ∈ b, ξ < x.1.1}.Countable := by
    refine Set.countable_iff_exists_injOn.2 ⟨f, ?_⟩
    rintro ξ ⟨x, hx, hξx⟩ ζ ⟨y, hy, hζy⟩ hfξζ
    rcases le_total x.1.1 y.1.1 with hle | hle
    · have h1 := hf ξ y hy (hξx.trans_le hle)
      have h2 := hf ζ y hy hζy
      exact tOmega1_injOn e y (Set.mem_Iio.2 (hξx.trans_le hle)) (Set.mem_Iio.2 hζy)
        (h1.trans (hfξζ.trans h2.symm))
    · have h1 := hf ξ x hx hξx
      have h2 := hf ζ x hx (hζy.trans_le hle)
      exact tOmega1_injOn e x (Set.mem_Iio.2 hξx) (Set.mem_Iio.2 (hζy.trans_le hle))
        (h1.trans (hfξζ.trans h2.symm))
  have hW : {ξ : Ordinal.{0} | (∀ z ∈ b, z.1.1 ≤ ξ) ∧ ∃ x ∈ b, x.1.1 = ξ}.Subsingleton := by
    rintro a ⟨ha, x, hx, rfl⟩ c ⟨hc', y, hy, rfl⟩
    exact le_antisymm (hc' x hx) (ha y hy)
  have hS := hD.union hW.countable
  refine Set.MapsTo.countable_of_injOn (f := fun x : TOmega1 e => x.1.1)
    (t := {ξ : Ordinal.{0} | ∃ x ∈ b, ξ < x.1.1} ∪
      {ξ : Ordinal.{0} | (∀ z ∈ b, z.1.1 ≤ ξ) ∧ ∃ x ∈ b, x.1.1 = ξ}) ?_ ?_ hS
  · intro x hx
    by_cases h : ∃ y ∈ b, x.1.1 < y.1.1
    · obtain ⟨y, hy, hxy⟩ := h
      exact Set.mem_union_left _ ⟨y, hy, hxy⟩
    · exact Set.mem_union_right _
        ⟨fun z hz => not_lt.1 (fun hlt => h ⟨z, hz, hlt⟩), x, hx, rfl⟩
  · intro x hx y hy hxy
    by_contra hne
    rcases hc x hx y hy hne with h | h
    · exact ((tOmega1Lt_iff e x y).1 h).1.ne hxy
    · exact ((tOmega1Lt_iff e y x).1 h).1.ne' hxy

/-! ### Levels -/

/-- The set of finite pieces where a node departs from `e β`. -/
private def pTrace (e : Ordinal.{0} → Ordinal.{0} → ℕ) (β : Ordinal.{0})
    (f : Ordinal.{0} → ℕ) : Set (Ordinal.{0} × ℕ) :=
  (fun ξ => (ξ, f ξ)) '' {ξ | ξ < β ∧ f ξ ≠ e β ξ}

private theorem mem_pTrace_iff (e : Ordinal.{0} → Ordinal.{0} → ℕ) (β : Ordinal.{0})
    (f : Ordinal.{0} → ℕ) (ξ : Ordinal.{0}) (v : ℕ) :
    (ξ, v) ∈ pTrace e β f ↔ ξ < β ∧ f ξ ≠ e β ξ ∧ f ξ = v := by
  constructor
  · rintro ⟨ξ', ⟨h1, h2⟩, heq⟩
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl⟩ := heq
    exact ⟨h1, h2, rfl⟩
  · rintro ⟨h1, h2, rfl⟩
    exact ⟨ξ, ⟨h1, h2⟩, rfl⟩

/-- A function vanishing from `β` on is determined by the finite pieces of its departures. -/
private theorem pTrace_inj (e : Ordinal.{0} → Ordinal.{0} → ℕ) (β : Ordinal.{0})
    (f g : Ordinal.{0} → ℕ) (hf : ∀ ξ, β ≤ ξ → f ξ = 0) (hg : ∀ ξ, β ≤ ξ → g ξ = 0)
    (h : pTrace e β f = pTrace e β g) : f = g := by
  funext ξ
  by_cases hξ : ξ < β
  · have hA : (ξ, f ξ) ∈ pTrace e β f ↔ (ξ, f ξ) ∈ pTrace e β g := by rw [h]
    have hB : (ξ, g ξ) ∈ pTrace e β f ↔ (ξ, g ξ) ∈ pTrace e β g := by rw [h]
    rw [mem_pTrace_iff, mem_pTrace_iff] at hA
    rw [mem_pTrace_iff, mem_pTrace_iff] at hB
    by_cases hfE : f ξ = e β ξ
    · have hgE : g ξ = e β ξ := by
        by_contra hgE
        exact (hB.2 ⟨hξ, hgE, rfl⟩).2.1 hfE
      rw [hfE, hgE]
    · exact (hA.1 ⟨hξ, hfE, rfl⟩).2.2.symm
  · rw [hf ξ (not_lt.1 hξ), hg ξ (not_lt.1 hξ)]

/-- The countable ordinals below a point of `ω₁`. -/
private theorem countable_Iio_of_lt_omegaOne {β : Ordinal.{0}} (h : β < omegaOne) :
    (Set.Iio β).Countable := by
  have hω : omegaOne = Ordinal.omega 1 := Cardinal.ord_aleph 1
  exact Cardinal.countable_Iio_of_lt_omega_one (by rw [← hω]; exact h)

/-- The departure data of the nodes on one level determine the nodes. -/
private theorem level_countable_S_t_omega1_aronszajn (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (α : Ordinal.{1}) : (OrderTree.level (tOmega1Lt e) α).Countable := by
  rcases (OrderTree.level (tOmega1Lt e) α).eq_empty_or_nonempty with hemp | ⟨x0, hx0⟩
  · rw [hemp]
    exact Set.countable_empty
  · have hx0' : OrderTree.treeOrderType (tOmega1Lt e) x0 = α := hx0
    have hsame : ∀ y ∈ OrderTree.level (tOmega1Lt e) α, y.1.1 = x0.1.1 := by
      intro y hy
      have hy' : OrderTree.treeOrderType (tOmega1Lt e) y = α := hy
      rw [treeOrderType_tOmega1 e he] at hy' hx0'
      exact Ordinal.lift_inj.1 (hy'.trans hx0'.symm)
    have hcount : (Set.Iio x0.1.1 ×ˢ (Set.univ : Set ℕ)).Countable :=
      (countable_Iio_of_lt_omegaOne (tOmega1_lt_omegaOne e x0)).prod Set.countable_univ
    refine Set.MapsTo.countable_of_injOn (f := fun y : TOmega1 e => pTrace e x0.1.1 y.1.2)
      (t := {t | t.Finite ∧ t ⊆ Set.Iio x0.1.1 ×ˢ Set.univ})
      ?_ ?_ (Set.countable_ofPred_finite_subset hcount)
    · intro y hy
      have hyβ : y.1.1 = x0.1.1 := hsame y hy
      have hfin : {ξ | ξ < x0.1.1 ∧ y.1.2 ξ ≠ e x0.1.1 ξ}.Finite := by
        have := tOmega1_fin e y
        rw [hyβ] at this
        exact this
      show (pTrace e x0.1.1 y.1.2).Finite ∧ pTrace e x0.1.1 y.1.2 ⊆ Set.Iio x0.1.1 ×ˢ Set.univ
      refine ⟨?_, ?_⟩
      · unfold pTrace
        exact hfin.image _
      · rintro ⟨ξ, v⟩ hp
        exact ⟨((mem_pTrace_iff e x0.1.1 y.1.2 ξ v).1 hp).1, Set.mem_univ _⟩
    · intro y hy z hz hPyz
      have hyβ : y.1.1 = x0.1.1 := hsame y hy
      have hzβ : z.1.1 = x0.1.1 := hsame z hz
      have hfun : y.1.2 = z.1.2 := pTrace_inj e x0.1.1 y.1.2 z.1.2
        (fun ξ hξ => tOmega1_zero_out e y ξ (by rw [hyβ]; exact hξ))
        (fun ξ hξ => tOmega1_zero_out e z ξ (by rw [hzβ]; exact hξ)) hPyz
      exact tOmega1_ext e y z (Prod.ext (hyβ.trans hzβ.symm) hfun)

/-- Halbeisen 20.S.t_omega1_aronszajn. For the sequence of Lemma 20.5, `(T_ω₁, <)` is a tree. -/
theorem tOmega1_isOrderTree (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    OrderTree.IsOrderTree (tOmega1Lt e) :=
  ⟨isStrictOrder_tOmega1 e, fun x => predWO e x, hasRoot_tOmega1 e he⟩

/-- Halbeisen 20.S.t_omega1_aronszajn. For the sequence of Lemma 20.5, the tree `(T_ω₁, <)` has
height `ω₁`. -/
theorem tOmega1_height (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    OrderTree.height (tOmega1Lt e) = omegaOneAt :=
  tOmega1_height_aux e he

/-- Halbeisen 20.S.t_omega1_aronszajn. For the sequence of Lemma 20.5, every branch of `(T_ω₁, <)` is
countable. -/
theorem tOmega1_branches_countable (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    ∀ b : Set (TOmega1 e), OrderTree.IsBranch (tOmega1Lt e) b →
      OrderTree.IsCountableBranch (tOmega1Lt e) b := by
  have _he' : IsLemma205Sequence e := he
  intro b hb
  have hc : ∀ x ∈ b, ∀ y ∈ b, x ≠ y → tOmega1Lt e x y ∨ tOmega1Lt e y x := hb.1
  exact (OrderTree.isCountableBranch_iff_countable ⟨isWellOrder_of_linear e b hc, rfl⟩).2
    (branch_countable e b hc)

/-- Halbeisen 20.S.t_omega1_aronszajn. For the sequence of Lemma 20.5, every level of `(T_ω₁, <)` is
countable. -/
theorem tOmega1_levels_countable (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    ∀ α : Ordinal.{1}, (OrderTree.level (tOmega1Lt e) α).Countable :=
  fun α => level_countable_S_t_omega1_aronszajn e he α

end Halbeisen

end S_t_omega1_aronszajn

section S_aronszajn_provable

/-!
## Halbeisen 20.S.aronszajn_provable: the existence of Aronszajn trees is a ZFC theorem

The remark asserts a ZFC-provable existence result for Aronszajn trees. The in-scope claim is the
existence theorem itself: some tree of height `ω₁` with countable branches and countable levels
exists, that is, a type with a relation satisfying the glossary's `OrderTree.IsAronszajnTree`. The
statement is taken in `Type`, since the glossary's ordinal `ω₁` is `Ordinal.{0}`. Provability in
ZFC is a metamathematical notion, and the Lean theorem is its formal counterpart: a proof of
this theorem is a proof from the foundations used by the formalization.

The remark also contrasts this with the status of Suslin trees, and mentions consistency results
about them. Both are claims about provability and consistency, so they are deferred parts of the
item and are not formalized here. Suslin trees are not stated in this file either.

No hypothesis is added, and the statement is not weakened. The tree is the tree `T_ω₁` built from
the sequence of Lemma 20.5 (formalized in `Ch20/I20_5.lean`, with its tree properties in
`Ch20/S_t_omega1_aronszajn.lean`). Its nodes live in `Type 1`, so the proof transports the tree
along an equivalence with a `Type` (the shrinking of the node type, which is small because its
nodes are determined by countable initial segments of sequences of naturals). The transport
preserves the tree, height, branch and level properties.
-/

namespace Halbeisen

open Set

/-! ### Small helpers -/

/-- The lift of `ω₁` to universe one is the universe-polymorphic copy `omegaOneAt`. -/
private theorem lift_omegaOne_eq : Ordinal.lift.{1} omegaOne = omegaOneAt.{1} := by
  unfold omegaOne omegaOneAt
  rw [Cardinal.lift_ord, Cardinal.lift_aleph, Ordinal.lift_one]

/-- The nodes of `T_ω₁` form a small type: a node is determined by its first coordinate below `ω₁`
and by its function on that initial segment. -/
private theorem small_tOmega1 (e : Ordinal.{0} → Ordinal.{0} → ℕ) : Small.{0} (TOmega1 e) := by
  refine small_of_injective (f := fun p : TOmega1 e =>
    (⟨⟨p.1.1, p.2.1⟩, fun ξ => p.1.2 ξ.1⟩ :
      Σ a : Set.Iio omegaOne, (Set.Iio (a : Ordinal.{0}) → ℕ))) ?_
  rintro ⟨⟨a, g⟩, hp⟩ ⟨⟨c, k⟩, hq⟩ h
  dsimp only at h
  obtain ⟨h1, h2⟩ := Sigma.mk.inj_iff.1 h
  have hac : a = c := congrArg Subtype.val h1
  subst hac
  have hgk : g = k := by
    funext ξ
    by_cases hξ : ξ < a
    · exact congrFun (heq_iff_eq.1 h2) ⟨ξ, hξ⟩
    · have h0 : g ξ = 0 := hp.2.1 ξ (not_lt.1 hξ)
      have h0' : k ξ = 0 := hq.2.1 ξ (not_lt.1 hξ)
      rw [h0, h0']
  exact Subtype.ext (Prod.ext rfl hgk)

/-! ### Transport of trees along an equivalence -/

/-- The relation `R` on `S`, transported along `f : S ≃ T` to `T`. -/
private def pushRel {S : Type 1} {T : Type} (f : S ≃ T) (R : S → S → Prop) : T → T → Prop :=
  fun a b => R (f.symm a) (f.symm b)

private def pushIso {S : Type 1} {T : Type} (f : S ≃ T) (R : S → S → Prop) :
    RelIso R (pushRel f R) :=
  { toEquiv := f
    map_rel_iff' := fun {a b} => by simp [pushRel] }

/-- The predecessors of `x` correspond to the predecessors of `f x`. -/
private def predIso {S : Type 1} {T : Type} (f : S ≃ T) (R : S → S → Prop) (x : S) :
    RelIso (fun a b : {y : S // R y x} => R a.1 b.1)
      (fun a b : {y : T // pushRel f R y (f x)} => pushRel f R a.1 b.1) :=
  { toEquiv := f.subtypeEquiv (p := fun y => R y x) (q := fun y => pushRel f R y (f x))
      (fun a => by simp [pushRel])
    map_rel_iff' := fun {a b} => by show R (f.symm (f a.1)) (f.symm (f b.1)) ↔ R a.1 b.1; rw [f.symm_apply_apply, f.symm_apply_apply] }

/-- Restricting to the members of a set corresponds to restricting the transported relation. -/
private def subIso {S : Type 1} {T : Type} (f : S ≃ T) (R : S → S → Prop) (s : Set T) :
    RelIso (fun a b : {x : S // f x ∈ s} => R a.1 b.1)
      (fun a b : {y : T // y ∈ s} => pushRel f R a.1 b.1) :=
  { toEquiv := f.subtypeEquiv (p := fun x => f x ∈ s) (q := fun y => y ∈ s) (fun _ => Iff.rfl)
    map_rel_iff' := fun {a b} => by simp [pushRel] }

private theorem treeOrderType_push {S : Type 1} {T : Type} (f : S ≃ T) (R : S → S → Prop)
    (x : S) :
    OrderTree.treeOrderType R x =
      Ordinal.lift.{1} (OrderTree.treeOrderType (pushRel f R) (f x)) := by
  unfold OrderTree.treeOrderType
  by_cases hw : IsWellOrder {y : S // R y x} (fun a b => R a.1 b.1)
  · have := hw
    have hw' : IsWellOrder {y : T // pushRel f R y (f x)}
        (fun a b => pushRel f R a.1 b.1) :=
      (predIso f R x).symm.toRelEmbedding.isWellOrder
    have := hw'
    simp only [hw, hw', reduceDIte]
    have h := (predIso f R x).ordinal_lift_type_eq
    rw [Ordinal.lift_id'] at h
    exact h
  · have hw' : ¬ IsWellOrder {y : T // pushRel f R y (f x)}
        (fun a b => pushRel f R a.1 b.1) := by
      intro h
      have := h
      exact hw (predIso f R x).toRelEmbedding.isWellOrder
    simp only [hw, hw', reduceDIte]
    simp

private theorem mem_level_push {S : Type 1} {T : Type} (f : S ≃ T) (R : S → S → Prop)
    (α : Ordinal.{0}) (x : T) :
    x ∈ OrderTree.level (pushRel f R) α ↔ f.symm x ∈ OrderTree.level R (Ordinal.lift.{1} α) := by
  unfold OrderTree.level
  simp only [Set.mem_ofPred_eq]
  rw [treeOrderType_push f R (f.symm x), f.apply_symm_apply, Ordinal.lift_inj]

private theorem isAronszajnTree_push {S : Type 1} {T : Type} (f : S ≃ T) (R : S → S → Prop)
    (h : OrderTree.IsAronszajnTree R) : OrderTree.IsAronszajnTree (pushRel f R) := by
  obtain ⟨hR, hht, hbr, hlev⟩ := h
  have hRtree : OrderTree.IsOrderTree R := hR
  obtain ⟨hso, hwoS, hroot⟩ := hR
  have := hso
  -- the order is a strict order
  have hso' : IsStrictOrder T (pushRel f R) := (pushIso f R).symm.toRelEmbedding.isStrictOrder
  -- predecessors are well-ordered
  have hwo' : ∀ x : T, IsWellOrder {y : T // pushRel f R y x} (fun a b => pushRel f R a.1 b.1) := by
    intro x
    obtain ⟨x', rfl⟩ : ∃ x', f x' = x := ⟨f.symm x, f.apply_symm_apply x⟩
    have := hwoS x'
    exact (predIso f R x').symm.toRelEmbedding.isWellOrder
  -- the root
  obtain ⟨r0, hr0⟩ := hroot
  have hroot' : OrderTree.HasRoot (pushRel f R) := by
    refine ⟨f r0, ?_⟩
    ext x
    rw [mem_level_push, Ordinal.lift_zero, hr0, Set.mem_singleton_iff, Set.mem_singleton_iff,
      f.symm_apply_eq]
  have hIsO : OrderTree.IsOrderTree (pushRel f R) := ⟨hso', hwo', hroot'⟩
  -- the height
  have hHeight : OrderTree.height R = Ordinal.lift.{1} omegaOne := hht.trans lift_omegaOne_eq.symm
  have hw1 : OrderTree.level R (Ordinal.lift.{1} omegaOne) = ∅ := by
    have := OrderTree.level_height_eq_empty R
    rwa [hHeight] at this
  have hsInfS : sInf {β : Ordinal.{1} | OrderTree.level R β = ∅} = Ordinal.lift.{1} omegaOne := by
    rw [← OrderTree.height_eq_sInf hRtree, hHeight]
  have hsetEq : {α : Ordinal.{0} | OrderTree.level (pushRel f R) α = ∅} =
      {α : Ordinal.{0} | OrderTree.level R (Ordinal.lift.{1} α) = ∅} := by
    ext α
    simp only [Set.mem_ofPred_eq]
    constructor
    · intro h
      ext y
      simp only [Set.mem_empty_iff_false, iff_false]
      intro hy
      have hfy : f y ∈ OrderTree.level (pushRel f R) α := by
        rw [mem_level_push, f.symm_apply_apply]
        exact hy
      rw [h] at hfy
      simp at hfy
    · intro h
      ext x
      simp only [Set.mem_empty_iff_false, iff_false]
      intro hx
      rw [mem_level_push, h] at hx
      simp at hx
  -- branches and levels
  refine ⟨hIsO, ?_, ?_, ?_⟩
  · rw [OrderTree.height_eq_sInf hIsO, hsetEq, omegaOneAt_zero]
    apply le_antisymm
    · exact csInf_le' (show omegaOne ∈
        {α : Ordinal.{0} | OrderTree.level R (Ordinal.lift.{1} α) = ∅} from hw1)
    · apply le_csInf ⟨omegaOne, hw1⟩
      intro α hα
      have hα' : Ordinal.lift.{1} α ∈ {β : Ordinal.{1} | OrderTree.level R β = ∅} := hα
      have h1 : sInf {β : Ordinal.{1} | OrderTree.level R β = ∅} ≤ Ordinal.lift.{1} α :=
        csInf_le' hα'
      rw [hsInfS] at h1
      exact Ordinal.lift_le.1 h1
  · intro b' hb'
    obtain ⟨hlin', hmax'⟩ := hb'
    have hlin : OrderTree.IsLinearSubset R (f ⁻¹' b') := by
      intro x hx y hy hxy
      simpa [pushRel] using hlin' (f x) hx (f y) hy (fun h => hxy (f.injective h))
    have hmax : ∀ c : Set S, OrderTree.IsLinearSubset R c → f ⁻¹' b' ⊆ c → c ⊆ f ⁻¹' b' := by
      intro c hc hbc
      have hc' : OrderTree.IsLinearSubset (pushRel f R) (f '' c) := by
        rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hxy
        simpa [pushRel] using hc x hx y hy (fun h => hxy (congrArg f h))
      have hsub : b' ⊆ f '' c := by
        intro z hz
        exact ⟨f.symm z, hbc (by simpa using hz), f.apply_symm_apply z⟩
      exact fun x hx => hmax' (f '' c) hc' hsub ⟨x, hx, rfl⟩
    obtain ⟨α, hα, hcount⟩ := hbr (f ⁻¹' b') ⟨hlin, hmax⟩
    have hcS : (f ⁻¹' b').Countable := (OrderTree.countable_Iio_iff_of_isBranchLength hα).1 hcount
    obtain ⟨hw, -⟩ := hα
    have hw0 : IsWellOrder {x : S // f x ∈ b'} (fun a b => R a.1 b.1) := hw
    have := hw0
    have hwT : IsWellOrder {y : T // y ∈ b'} (fun a b => pushRel f R a.1 b.1) :=
      (subIso f R b').symm.toRelEmbedding.isWellOrder
    have := hwT
    have hcT : b'.Countable := by
      have h := hcS.image f
      rwa [Set.image_preimage_eq b' f.surjective] at h
    exact (OrderTree.isCountableBranch_iff_countable
      (⟨hwT, rfl⟩ : OrderTree.IsBranchLength (pushRel f R) b'
        (Ordinal.type (fun a b : {y : T // y ∈ b'} => pushRel f R a.1 b.1)))).2 hcT
  · intro α
    refine Set.Countable.mono ?_ ((hlev (Ordinal.lift.{1} α)).image f)
    intro x hx
    exact ⟨f.symm x, (mem_level_push f R α x).1 hx, f.apply_symm_apply x⟩

/-- Halbeisen 20.S.aronszajn_provable. There exists an Aronszajn tree: a tree of height `ω₁` in
which every branch and every level is countable. -/
theorem exists_aronszajnTree :
    ∃ (T : Type) (lt : T → T → Prop), OrderTree.IsAronszajnTree lt := by
  obtain ⟨e, he⟩ := exists_isLemma205Sequence
  have := small_tOmega1 e
  exact ⟨Shrink.{0} (TOmega1 e), pushRel (equivShrink (TOmega1 e)) (tOmega1Lt e),
    isAronszajnTree_push (equivShrink (TOmega1 e)) (tOmega1Lt e)
      ⟨tOmega1_isOrderTree e he, tOmega1_height e he, tOmega1_branches_countable e he,
        tOmega1_levels_countable e he⟩⟩

end Halbeisen

end S_aronszajn_provable

section RR143

/-!
## Halbeisen, Related Result 143: the diamond principle yields a Suslin line

Related Result 143 records two claims: that Jensen's combinatorial principle ◇ implies the existence of a
Suslin line, and that ◇ holds in Gödel's constructible universe, so that a Suslin line exists there. Only
the first claim is stated here, as `RelatedResult.diamond_implies_suslin_line`. The second concerns an inner
model and is a deferred part of the item. The glossary has no entry for ◇, so the file defines it
(`DiamondPrinciple`) in the standard form, using the glossary's `omegaOne`. Stationarity in ω₁ is Mathlib's
`IsStationary` on the linearly ordered type of ordinals below ω₁, whose club sets are closed under suprema of
directed sets and cofinal.
-/

namespace Halbeisen

-- LOCAL DEF
/-- The diamond principle ◇ on ω₁ (Jensen's principle, as used in the Related Result). It asserts that
there is a sequence `A α` (α < ω₁) with `A α ⊆ α`, such that for every set `X ⊆ ω₁` the set of
`α < ω₁` with `X ∩ α = A α` is stationary in ω₁. -/
def DiamondPrinciple : Prop :=
  ∃ A : Ordinal.{0} → Set Ordinal.{0},
    (∀ α < omegaOne, A α ⊆ Set.Iio α) ∧
    ∀ X : Set Ordinal.{0}, X ⊆ Set.Iio omegaOne →
      IsStationary {α : ↥(Set.Iio omegaOne) | X ∩ Set.Iio (α : Ordinal.{0}) = A α}

/-- Halbeisen, Related Result 143. If the diamond principle holds, then there is a Suslin line. -/
def RelatedResult.diamond_implies_suslin_line : Prop :=
  DiamondPrinciple → ∃ (P : Type) (_ : LinearOrder P), IsSuslinLine P

end Halbeisen

end RR143

section RR144

/-!
## Halbeisen, Related Result 144: the square of a Suslin line does not satisfy the chain condition

Related Result 144 makes two claims about a Suslin line `S`, a dense, unbounded, complete linear order
with the chain condition that is not separable. The first claim is that `S` satisfies the chain
condition and is not separable; this is exactly what `IsSuslinLine` asserts, so it is recorded as the
definition `RelatedResult.suslin_line_ccc_and_not_separable`. The second claim is that the product
space `S × S`, with the product of the order topology, carries a collection of open sets, each
non-empty, that are pairwise disjoint yet not countable, and so fails the chain condition. The book derives this from non-separability and
cites Kunen for the construction; the construction is not reproduced here. Both claims are stated as
Related Result definitions (`RelatedResult.suslin_line_square_uncountable_disjoint_family` and
`RelatedResult.suslin_line_square_not_ccc`). No hypothesis is added or dropped.

The chain condition of a topological space is not in the glossary, which only has the linear-order
version. It is defined below as a local notion, and it is used only for the product `S × S`.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 144 (local notion). A topological space satisfies the chain condition
when every family of pairwise disjoint non-empty open sets is countable. The glossary's `LinOrderCCC`
is the same condition for linear orders with their intervals, and `CCC` is about forcing posets. -/
def TopologicalCCC (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set (Set X), (∀ U ∈ F, IsOpen U ∧ U.Nonempty) → F.PairwiseDisjoint id → F.Countable

/-- Halbeisen, Related Result 144, first claim. Every Suslin line satisfies the chain condition and is
not separable. -/
def RelatedResult.suslin_line_ccc_and_not_separable : Prop :=
  ∀ (S : Type u) [LinearOrder S], IsSuslinLine S → LinOrderCCC S ∧ ¬ IsSeparableLinOrder S

/-- Halbeisen, Related Result 144, construction. For a Suslin line with its order topology, the
product space carries a collection of open sets, each non-empty, that are pairwise disjoint yet not
countable. -/
def RelatedResult.suslin_line_square_uncountable_disjoint_family : Prop :=
  ∀ (S : Type u) [LinearOrder S] [TopologicalSpace S] [OrderTopology S], IsSuslinLine S →
    ∃ F : Set (Set (S × S)), (∀ U ∈ F, IsOpen U ∧ U.Nonempty) ∧ F.PairwiseDisjoint id ∧
      ¬ F.Countable

/-- Halbeisen, Related Result 144, conclusion. For a Suslin line with its order topology, the product
space does not satisfy the chain condition. -/
def RelatedResult.suslin_line_square_not_ccc : Prop :=
  ∀ (S : Type u) [LinearOrder S] [TopologicalSpace S] [OrderTopology S], IsSuslinLine S →
    ¬ TopologicalCCC (S × S)

end Halbeisen

end RR144
