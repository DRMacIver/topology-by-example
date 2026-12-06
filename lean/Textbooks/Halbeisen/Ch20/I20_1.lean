/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.1: completing a dense unbounded linear order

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
private abbrev DedekindCut (Q : Type u) [LinearOrder Q] : Type u := {A : Set Q // LowerCut A}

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
private def cutOf [DenselyOrdered Q] [NoMinOrder Q] (q : Q) : DedekindCut Q :=
  ⟨Set.Iio q, lowerCut_iio q⟩

/-- If `u` lies in the lower part of `B`-side, the cut at `u` lies strictly below `B`. -/
private theorem cutOf_lt_of_mem [DenselyOrdered Q] [NoMinOrder Q] {B : DedekindCut Q} {u : Q}
    (hu : u ∈ B.1) : cutOf u < B := by
  refine lt_iff_le_not_ge.2 ⟨?_, ?_⟩
  · show Set.Iio u ⊆ B.1
    intro z hz
    exact B.2.lower z u (le_of_lt hz) hu
  · intro h
    have h' : B.1 ⊆ Set.Iio u := h
    exact lt_irrefl u (h' hu)

/-- If `x` is not in the cut `A` and `x < u`, the cut at `u` lies strictly above `A`. -/
private theorem lt_cutOf_of_not_mem [DenselyOrdered Q] [NoMinOrder Q] {A : DedekindCut Q} {x u : Q}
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
    {A B : DedekindCut Q} (h : A < B) : ∃ u : Q, A < cutOf u ∧ cutOf u < B := by
  obtain ⟨-, hBA⟩ := lt_iff_le_not_ge.1 h
  have hBA' : ¬ B.1 ⊆ A.1 := hBA
  obtain ⟨x, hxB, hxA⟩ := Set.not_subset.1 hBA'
  obtain ⟨u, hu, hxu⟩ := B.2.no_max x hxB
  exact ⟨u, lt_cutOf_of_not_mem hxA hxu, cutOf_lt_of_mem hu⟩

/-- Totality of the inclusion order on Dedekind cuts. -/
private theorem dedekind_le_total (A B : DedekindCut Q) : A ≤ B ∨ B ≤ A := by
  by_contra hcon
  have h1 : ¬ A.1 ⊆ B.1 := fun h => hcon (Or.inl h)
  have h2 : ¬ B.1 ⊆ A.1 := fun h => hcon (Or.inr h)
  obtain ⟨a, ha, haB⟩ := Set.not_subset.1 h1
  obtain ⟨b, hb, hbA⟩ := Set.not_subset.1 h2
  rcases le_total a b with hab | hab
  · exact haB (B.2.lower a b hab hb)
  · exact hbA (A.2.lower b a hab ha)

/-- The Dedekind cuts form a linear order under inclusion of lower parts. -/
private noncomputable instance dedekindLinearOrder : LinearOrder (DedekindCut Q) :=
  { (inferInstance : PartialOrder (DedekindCut Q)) with
    le_total := dedekind_le_total
    toDecidableLE := Classical.decRel _ }

/-- The cut at `q` is an order embedding of `Q` into the cuts. -/
private noncomputable def cutEmbedding [DenselyOrdered Q] [NoMinOrder Q] :
    Q ↪o DedekindCut Q :=
  OrderEmbedding.ofStrictMono cutOf (fun a b hab => cutOf_lt_of_mem (show a ∈ Set.Iio b from hab))

private theorem cutOf_lt_cutOf_iff [DenselyOrdered Q] [NoMinOrder Q] {a b : Q} :
    cutOf a < cutOf b ↔ a < b :=
  cutEmbedding.lt_iff_lt

private theorem cutOf_le_cutOf_iff [DenselyOrdered Q] [NoMinOrder Q] {a b : Q} :
    cutOf a ≤ cutOf b ↔ a ≤ b :=
  cutEmbedding.le_iff_le

private theorem cutOf_injective [DenselyOrdered Q] [NoMinOrder Q] :
    Function.Injective (cutOf : Q → DedekindCut Q) :=
  cutEmbedding.injective

/-- The cut embedding as an order isomorphism onto its range. -/
private noncomputable def cutIso [DenselyOrdered Q] [NoMinOrder Q] :
    Q ≃o Set.range (cutOf : Q → DedekindCut Q) :=
  { Equiv.ofInjective (cutOf : Q → DedekindCut Q) cutOf_injective with
    map_rel_iff' := cutOf_le_cutOf_iff }

/-- The image of the cut embedding is order-dense in the cuts. -/
private theorem range_cutOf_dense [DenselyOrdered Q] [NoMinOrder Q] [NoMaxOrder Q] :
    IsOrderDenseSubset (Set.range (cutOf : Q → DedekindCut Q)) := by
  intro x y hxy
  obtain ⟨u, hxu, huy⟩ := exists_cutOf_between hxy
  exact ⟨cutOf u, ⟨u, rfl⟩, hxu, huy⟩

/-- The Dedekind cuts are densely ordered. -/
private instance dedekindDenselyOrdered [DenselyOrdered Q] [NoMinOrder Q] [NoMaxOrder Q] :
    DenselyOrdered (DedekindCut Q) :=
  ⟨fun _ _ h => by
    obtain ⟨u, hu⟩ := exists_cutOf_between h
    exact ⟨cutOf u, hu⟩⟩

/-- The Dedekind cuts are unbounded. -/
private theorem dedekind_unbounded [DenselyOrdered Q] [NoMinOrder Q] [NoMaxOrder Q] :
    IsUnboundedLinOrder (DedekindCut Q) := by
  intro A
  constructor
  · obtain ⟨a, ha⟩ := A.2.nonempty
    exact ⟨cutOf a, cutOf_lt_of_mem ha⟩
  · obtain ⟨x, hx⟩ := A.2.co_nonempty
    obtain ⟨u, hxu⟩ := exists_gt x
    exact ⟨cutOf u, lt_cutOf_of_not_mem hx hxu⟩

/-- The Dedekind cuts are complete. -/
private theorem dedekind_complete : IsCompleteLinOrder (DedekindCut Q) := by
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
    have hcut : LowerCut (⋃ L ∈ {L : DedekindCut Q | ∀ A ∈ S, L ≤ A}, L.1) := by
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
    refine ⟨⟨⋃ L ∈ {L : DedekindCut Q | ∀ A ∈ S, L ≤ A}, L.1, hcut⟩, ?_⟩
    refine ⟨fun A hA => ?_, fun M hM => ?_⟩
    · show (⋃ L ∈ {L : DedekindCut Q | ∀ B ∈ S, L ≤ B}, L.1) ⊆ A.1
      intro x hx
      obtain ⟨L, hL, hxL⟩ := Set.mem_iUnion₂.1 hx
      have hsub : L.1 ⊆ A.1 := hL A hA
      exact hsub hxL
    · show M.1 ⊆ ⋃ L ∈ {L : DedekindCut Q | ∀ B ∈ S, L ≤ B}, L.1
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
    [NoMaxOrder Q] [Nonempty Q] (hccc : LinOrderCCC Q) : LinOrderCCC (DedekindCut Q) := by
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
    ¬ IsSeparableLinOrder (DedekindCut Q) := by
  rintro ⟨C, hC, hdense⟩
  have hpair : ∀ c1 c2 : DedekindCut Q, ∃ u : Q, c1 < c2 → c1 < cutOf u ∧ cutOf u < c2 := by
    intro c1 c2
    by_cases h : c1 < c2
    · obtain ⟨u, hu⟩ := exists_cutOf_between h
      exact ⟨u, fun _ => hu⟩
    · exact ⟨Classical.arbitrary Q, fun h' => absurd h' h⟩
  choose! g hg using hpair
  let D0 : Set (DedekindCut Q) :=
    (fun p : DedekindCut Q × DedekindCut Q => cutOf (g p.1 p.2)) '' (C ×ˢ C)
  have hD0 : D0.Countable := (hC.prod hC).image _
  have hD0dense : ∀ a b : DedekindCut Q, a < b → ∃ d ∈ D0, a < d ∧ d < b := by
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
  exact ⟨DedekindCut Q, inferInstance, dedekind_complete, inferInstance, dedekind_unbounded,
    Set.range (cutOf : Q → DedekindCut Q), ⟨cutIso⟩, range_cutOf_dense⟩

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
  exact ⟨DedekindCut Q, inferInstance, dedekind_complete, inferInstance, dedekind_unbounded,
    ⟨Set.range (cutOf : Q → DedekindCut Q), ⟨cutIso⟩, range_cutOf_dense⟩,
    dedekind_ccc hccc, dedekind_not_separable hns⟩

end Halbeisen
