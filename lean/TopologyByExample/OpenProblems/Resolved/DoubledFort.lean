/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02

/-!
# An uncountable discrete set with two points at infinity

Take an uncountable discrete set and two more points, whose neighbourhoods are the sets containing
all but countably many points of the discrete set. Compact sets are finite, so the space and its
square are KC. The two points have no disjoint neighbourhoods, and mapping one of them to the other
is a retraction onto a set that is not closed. Every finite open cover has an open shrinking in
which each point lies in at most two members.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DoubledFort

/-- The points: an uncountable set and two points at infinity. -/
private def Space : Type := ℝ ⊕ Bool

private instance : TopologicalSpace Space where
  IsOpen U := ∀ b : Bool, .inr b ∈ U → {x : ℝ | (.inl x : ℝ ⊕ Bool) ∉ U}.Countable
  isOpen_univ := fun _ _ ↦ countable_empty.mono fun _ hx ↦ hx trivial
  isOpen_inter U V hU hV := fun b hb ↦ ((hU b hb.1).union (hV b hb.2)).mono fun x hx ↦ by
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact hx h
  isOpen_sUnion S hS := fun b ⟨U, hU, hb⟩ ↦ by
    refine Set.Countable.mono ?_ (hS U hU b hb)
    exact fun x hx h ↦ hx ⟨U, hU, h⟩

private theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∀ b : Bool, .inr b ∈ U → {x : ℝ | (.inl x : ℝ ⊕ Bool) ∉ U}.Countable := Iff.rfl

private theorem isClosed_of_countable {E : Set ℝ} (hE : E.Countable) :
    IsClosed (Sum.inl '' E : Set Space) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  refine fun _ _ ↦ hE.mono fun x hx ↦ ?_
  obtain ⟨y, hy, h⟩ := not_not.mp hx
  exact Sum.inl_injective h ▸ hy

private theorem isOpen_inl (E : Set ℝ) : IsOpen (Sum.inl '' E : Set Space) := by
  rw [isOpen_iff]
  rintro b ⟨x, -, h⟩
  exact (Sum.inl_ne_inr h).elim

private instance : T1Space Space := by
  refine ⟨fun x ↦ ?_⟩
  obtain x | b := x
  · have := isClosed_of_countable (countable_singleton x)
    exact (image_singleton (f := (Sum.inl : ℝ → Space))) ▸ this
  · rw [← isOpen_compl_iff, isOpen_iff]
    refine fun _ _ ↦ countable_empty.mono fun x hx ↦ hx (fun h ↦ Sum.inl_ne_inr h)

private theorem finite_of_isCompact {K : Set Space} (hK : IsCompact K) : K.Finite := by
  have hfin : (Sum.inl ⁻¹' K : Set ℝ).Finite := by
    by_contra hinf
    obtain ⟨E, hEK, hEc, hE⟩ :=
      (show (Sum.inl ⁻¹' K : Set ℝ).Infinite from hinf).exists_subset_countable_infinite
    have hc : IsCompact (Sum.inl '' E : Set Space) :=
      hK.of_isClosed_subset (isClosed_of_countable hEc) (image_subset_iff.mpr hEK)
    have : DiscreteTopology (Sum.inl '' E : Set Space) := by
      refine discreteTopology_subtype_iff'.mpr fun x hx ↦ ?_
      obtain ⟨y, hy, rfl⟩ := hx
      refine ⟨Sum.inl '' {y}, isOpen_inl _, ?_⟩
      refine Subset.antisymm ?_ ?_
      · rintro _ ⟨⟨z, rfl, rfl⟩, -⟩
        rfl
      · rintro _ rfl
        exact ⟨⟨y, rfl, rfl⟩, y, hy, rfl⟩
    exact hE ((hc.finite ⟨this⟩).of_finite_image Sum.inl_injective.injOn)
  refine ((hfin.image Sum.inl).union (toFinite (range Sum.inr))).subset fun x hx ↦ ?_
  obtain x | b := x
  · exact Or.inl ⟨x, hx, rfl⟩
  · exact Or.inr ⟨b, rfl⟩

private theorem kc : KCSpace Space := ⟨fun _ hK ↦ (finite_of_isCompact hK).isClosed⟩

private theorem kcSquare : KCSquare Space := by
  refine ⟨⟨fun K hK ↦ ?_⟩⟩
  exact (((finite_of_isCompact (hK.image continuous_fst)).prod
    (finite_of_isCompact (hK.image continuous_snd))).subset
      fun x hx ↦ ⟨mem_image_of_mem _ hx, mem_image_of_mem _ hx⟩).isClosed

private theorem not_t2 : ¬ T2Space Space := by
  intro h
  obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation (X := Space)
    (show (.inr true : Space) ≠ .inr false from fun h ↦ Bool.noConfusion (Sum.inr_injective h))
  refine not_countable_univ (α := ℝ) (Set.Countable.mono (fun x _ ↦ ?_)
    ((isOpen_iff.mp hU _ hx).union (isOpen_iff.mp hV _ hy)))
  by_contra hn
  simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hn
  exact disjoint_left.mp hd hn.1 hn.2

private theorem finiteDimensional : FiniteDimensionalSpace Space := by
  classical
  refine ⟨1, fun m U hU hcov ↦ ?_⟩
  have hi : ∀ x : Space, ∃ i, x ∈ U i := fun x ↦ mem_iUnion.mp (hcov ▸ mem_univ x)
  choose i hi using hi
  -- a point covered by a member chosen for a point at infinity stays in the first such member
  let c : ℝ → Fin m := fun x ↦ if .inl x ∈ U (i (.inr true)) then i (.inr true) else
    if .inl x ∈ U (i (.inr false)) then i (.inr false) else i (.inl x)
  let V : Fin m → Set Space := fun j ↦ {z | z ∈ U j ∧ match z with
    | .inl x => j = c x ∨ j = i (.inr false) ∧ .inl x ∈ U (i (.inr false))
    | .inr b => j = i (.inr b)}
  have hc : ∀ x, .inl x ∈ U (c x) := by
    intro x
    dsimp only [c]
    split_ifs with h h'
    · exact h
    · exact h'
    · exact hi _
  refine ⟨V, fun j ↦ ?_, fun j z hz ↦ hz.1, eq_univ_of_forall fun z ↦ ?_, fun z ↦ ?_⟩
  · rw [isOpen_iff]
    intro b hb
    refine Set.Countable.mono ?_ (isOpen_iff.mp (hU j) b hb.1)
    refine fun x hx hxU ↦ hx ⟨hxU, ?_⟩
    have hj : j = i (.inr b) := hb.2
    cases b with
    | true => exact Or.inl (hj.trans (ite_eq_left (hj ▸ hxU)).symm)
    | false => exact Or.inr ⟨hj, hj ▸ hxU⟩
  · obtain x | b := z
    · exact mem_iUnion.mpr ⟨c x, hc x, Or.inl rfl⟩
    · exact mem_iUnion.mpr ⟨i (.inr b), hi _, rfl⟩
  · obtain x | b := z
    · refine (ncard_le_ncard (t := {c x, i (.inr false)}) ?_ (toFinite _)).trans
        ((ncard_insert_le _ _).trans (by simp))
      rintro j ⟨-, h | h⟩
      · exact Or.inl h
      · exact Or.inr h.1
    · have hs : {j | (.inr b : Space) ∈ V j} ⊆ {i (.inr b)} := fun j hj ↦ hj.2
      exact (ncard_le_ncard hs (toFinite _)).trans (by simp)

private theorem not_closedRetracts : ¬ ClosedRetracts Space := by
  intro h
  let f : Space → Space := Sum.map id fun _ ↦ true
  have hc := h.out {.inr false}ᶜ f (by
    refine continuous_def.mpr fun U hU ↦ isOpen_iff.mpr fun _ hb ↦ ?_
    have := (@isOpen_iff U).mp hU true hb
    exact this) (by
    rintro (x | b) h
    · exact Sum.inl_ne_inr h
    · exact Bool.noConfusion (Sum.inr_injective h)) (by
    rintro (x | b) hx
    · rfl
    · cases b
      · exact (hx rfl).elim
      · rfl)
  rw [← isOpen_compl_iff, compl_compl] at hc
  refine not_countable_univ (α := ℝ) (Set.Countable.mono ?_ (isOpen_iff.mp hc false rfl))
  exact fun x _ h ↦ Sum.inl_ne_inr h

open FrontierMined in
/-- A finite-dimensional space with KC square need not be Hausdorff. -/
theorem op11387 : RankedTriple0583 := ⟨Space, inferInstance, finiteDimensional, kcSquare, not_t2⟩

open FrontierMined in
/-- A finite-dimensional KC space can have a retract that is not closed. -/
theorem op11417 : RankedTriple0666 :=
  ⟨Space, inferInstance, not_closedRetracts, finiteDimensional, kc⟩

end TopologyByExample.OpenProblems.Resolved.DoubledFort
