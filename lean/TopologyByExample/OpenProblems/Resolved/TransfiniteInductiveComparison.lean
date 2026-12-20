/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Comparing two formulations of the transfinite inductive dimensions

One formulation works in a fixed ambient space, reserving zero for the empty set.
The other uses induction over the spaces given by relative frontiers. An embedding
identifies a relative frontier with the corresponding ambient boundary. The ordinal
shift is addition of one on the left, which preserves strict inequalities.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TransfiniteInductiveComparison

open Set Topology

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {e : Y → X} {a : Ordinal.{0}}

private theorem boundary (he : IsEmbedding e) {V : Set X} (ho : IsOpen V) :
    range (e ∘ (Subtype.val : ↥(frontier (e ⁻¹' V)) → Y)) =
      (range e ∩ closure (range e ∩ V)) \ V := by
  rw [range_comp, Subtype.range_coe, frontier,
    (ho.preimage he.continuous).interior_eq,
    he.isInducing.closure_eq_preimage_closure_image,
    image_preimage_eq_inter_range, inter_comm V, ← preimage_sdiff,
    image_preimage_eq_inter_range]
  ext
  simp only [mem_inter_iff, mem_sdiff]
  tauto

private theorem decrease {b : Ordinal.{0}} (hn : b ≠ 0) (h : b < 1 + a) :
    ∃ c < a, b = 1 + c := by
  have he := Ordinal.add_sub_cancel_of_le (show 1 ≤ b from Order.one_le_iff_ne_zero.mpr hn)
  exact ⟨b - 1, (add_lt_add_iff_left 1).mp (by rw [he]; exact h), he.symm⟩

private def Tag (D : Ordinal.{0} → ∀ (Y : Type) [TopologicalSpace Y], Prop)
    (a : Ordinal.{0}) (S : Set X) : Prop :=
  (a = 0 ∧ S = ∅) ∨ ∃ b, a = 1 + b ∧ ∃ (Y : Type) (_ : TopologicalSpace Y)
    (e : Y → X), IsEmbedding e ∧ S = range e ∧ D b Y

private theorem tag_zero {D : Ordinal.{0} → ∀ (Y : Type) [TopologicalSpace Y], Prop}
    (S : Set X) (h : Tag D 0 S) : S = ∅ := by
  rcases h with ⟨_, rfl⟩ | ⟨b, h, _⟩
  · rfl
  · exact ((show (0 : Ordinal) < 1 + b from add_pos_of_pos_of_nonneg
      (by simp) (by simp)).ne h).elim

private theorem smaller {D : Ordinal.{0} → ∀ (Y : Type) [TopologicalSpace Y], Prop}
    (he : IsEmbedding e) {V : Set X} (ho : IsOpen V)
    (h : frontier (e ⁻¹' V) = ∅ ∨ ∃ c < a, D c (frontier (e ⁻¹' V))) :
    ∃ b < 1 + a, Tag D b ((range e ∩ closure (range e ∩ V)) \ V) := by
  rw [← boundary he ho]
  rcases h with h | ⟨c, hc, hd⟩
  · exact ⟨0, add_pos_of_pos_of_nonneg (by simp) (by simp), Or.inl ⟨rfl,
      by rw [range_comp, Subtype.range_coe, h, image_empty]⟩⟩
  exact ⟨1 + c, (add_lt_add_iff_left 1).mpr hc, Or.inr ⟨c, rfl, _, _, _,
    he.comp IsEmbedding.subtypeVal, rfl, hd⟩⟩

private theorem frontier_step {P : Ordinal.{0} → ∀ (Y : Type) [TopologicalSpace Y], Prop}
    {R : Ordinal.{0} → Set X → Prop} (he : IsEmbedding e) {V : Set X} (ho : IsOpen V)
    (zero : ∀ S, R 0 S → S = ∅)
    (ih : ∀ c < a, ∀ (Z : Type) [TopologicalSpace Z] (f : Z → X),
      IsEmbedding f → R (1 + c) (range f) → P c Z)
    (h : ∃ b < 1 + a, R b ((range e ∩ closure (range e ∩ V)) \ V)) :
    frontier (e ⁻¹' V) = ∅ ∨ ∃ c < a, P c (frontier (e ⁻¹' V)) := by
  obtain ⟨b, hb, hr⟩ := h
  rw [← boundary he ho] at hr
  by_cases hz : b = 0
  · subst b
    left
    apply eq_empty_of_forall_notMem
    intro x hx
    exact (zero _ hr).subset (mem_range_self (f := e ∘ Subtype.val) ⟨x, hx⟩)
  obtain ⟨c, hc, rfl⟩ := decrease hz hb
  exact Or.inr ⟨c, hc, ih c hc _ _ (he.comp IsEmbedding.subtypeVal) hr⟩

private def SmallStep (a : Ordinal.{0}) (Y : Type) [TopologicalSpace Y] : Prop :=
  IsEmpty Y ∨ ∀ y : Y, ∀ U : Set Y, IsOpen U → y ∈ U →
    ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ V ⊆ U ∧
      (frontier V = ∅ ∨ ∃ c < a, RecentProgress2.TransfiniteSmallIndLe c (frontier V))

private theorem small_step (h : RecentProgress2.TransfiniteSmallIndLe a Y) :
    SmallStep a Y := by
  apply h SmallStep
  intro b Z _ hz
  rcases hz with hz | hz
  · exact Or.inl hz
  right
  intro z U hu hd
  obtain ⟨V, hv, hV, hVU, hp⟩ := hz z U hu hd
  refine ⟨V, hv, hV, hVU, hp.imp_right ?_⟩
  rintro ⟨c, hc, h⟩
  refine ⟨c, hc, ?_⟩
  intro P hP
  apply hP
  rcases h with h | h
  · exact Or.inl h
  right
  intro x A ha hx
  obtain ⟨B, hb, hB, hs, hh⟩ := h x A ha hx
  refine ⟨B, hb, hB, hs, hh.imp_right ?_⟩
  rintro ⟨d, hd, h'⟩
  exact ⟨d, hd, h' P hP⟩

/-- Ambient certificates and induction over relative frontiers give the same small bound. -/
theorem small_iff :
    Opit2Ch57To70.TransfiniteSmallIndLe a X ↔ RecentProgress2.TransfiniteSmallIndLe a X := by
  constructor
  · rintro ⟨R, hu, hz, hr⟩ P hP
    suffices h : ∀ b, ∀ (Z : Type) [TopologicalSpace Z] (f : Z → X),
        IsEmbedding f → R (1 + b) (range f) → P b Z from
      h a X id IsEmbedding.id (by simpa only [range_id] using hu)
    intro b
    induction b using WellFoundedLT.induction with
    | ind b ih =>
      intro Z _ f hf h
      apply hP
      right
      intro z U ho hm
      obtain ⟨A, ha, rfl⟩ := hf.isInducing.isOpen_iff.mp ho
      obtain ⟨V, hv, hx, hs, hp⟩ := hr _ _ (add_pos_of_pos_of_nonneg (by simp) (by simp))
        h (f z) (mem_range_self _) A ha hm
      exact ⟨_, hv.preimage hf.continuous, hx, preimage_mono hs, frontier_step hf hv hz ih hp⟩
  intro h
  refine ⟨Tag RecentProgress2.TransfiniteSmallIndLe,
    Or.inr ⟨a, rfl, X, _, id, IsEmbedding.id, range_id.symm, h⟩, tag_zero, ?_⟩
  rintro b S hb (⟨rfl, _⟩ | ⟨c, rfl, Z, _, f, hf, rfl, hd⟩)
  · exact (lt_irrefl _ hb).elim
  rintro _ ⟨z, rfl⟩ U ho hm
  rcases small_step hd with hem | hh
  · exact isEmptyElim z
  obtain ⟨V, hv, hz, hs, hp⟩ := hh z _ (ho.preimage hf.continuous) hm
  obtain ⟨A, ha, rfl⟩ := hf.isInducing.isOpen_iff.mp hv
  refine ⟨A ∩ U, ha.inter ho, ⟨hz, hm⟩, inter_subset_right, smaller hf (ha.inter ho) ?_⟩
  rwa [preimage_inter, inter_eq_left.mpr hs]

private def LargeStep (a : Ordinal.{0}) (Y : Type) [TopologicalSpace Y] : Prop :=
  IsEmpty Y ∨ ∀ F U : Set Y, IsClosed F → IsOpen U → F ⊆ U →
    ∃ V : Set Y, IsOpen V ∧ F ⊆ V ∧ V ⊆ U ∧
      (frontier V = ∅ ∨ ∃ c < a, RecentProgress2.TransfiniteLargeIndLe c (frontier V))

private theorem large_step (h : RecentProgress2.TransfiniteLargeIndLe a Y) :
    LargeStep a Y := by
  apply h LargeStep
  intro b Z _ hz
  rcases hz with hz | hz
  · exact Or.inl hz
  right
  intro F U hf hu hd
  obtain ⟨V, hv, hV, hVU, hp⟩ := hz F U hf hu hd
  refine ⟨V, hv, hV, hVU, hp.imp_right ?_⟩
  rintro ⟨c, hc, h⟩
  refine ⟨c, hc, ?_⟩
  intro P hP
  apply hP
  rcases h with h | h
  · exact Or.inl h
  right
  intro K A hk ha hx
  obtain ⟨B, hb, hB, hs, hh⟩ := h K A hk ha hx
  refine ⟨B, hb, hB, hs, hh.imp_right ?_⟩
  rintro ⟨d, hd, h'⟩
  exact ⟨d, hd, h' P hP⟩

/-- The same comparison holds for large inductive dimension. -/
theorem large_iff :
    Opit2Ch57To70.TransfiniteLargeIndLe a X ↔ RecentProgress2.TransfiniteLargeIndLe a X := by
  constructor
  · rintro ⟨R, hu, hz, hr⟩ P hP
    suffices h : ∀ b, ∀ (Z : Type) [TopologicalSpace Z] (f : Z → X),
        IsEmbedding f → R (1 + b) (range f) → P b Z from
      h a X id IsEmbedding.id (by simpa only [range_id] using hu)
    intro b
    induction b using WellFoundedLT.induction with
    | ind b ih =>
      intro Z _ f hf h
      apply hP
      right
      intro F U hF ho hm
      obtain ⟨A, ha, rfl⟩ := hf.isInducing.isOpen_iff.mp ho
      obtain ⟨K, hk, rfl⟩ := hf.isInducing.isClosed_iff.mp hF
      have hi : range f ∩ K ⊆ A := by
        rintro _ ⟨⟨x, rfl⟩, hx⟩
        exact hm hx
      obtain ⟨V, hv, hx, hs, hp⟩ := hr _ _ (add_pos_of_pos_of_nonneg (by simp) (by simp))
        h K A hk ha hi
      exact ⟨_, hv.preimage hf.continuous, fun x h' ↦ hx ⟨mem_range_self x, h'⟩,
        preimage_mono hs, frontier_step hf hv hz ih hp⟩
  intro h
  refine ⟨Tag RecentProgress2.TransfiniteLargeIndLe,
    Or.inr ⟨a, rfl, X, _, id, IsEmbedding.id, range_id.symm, h⟩, tag_zero, ?_⟩
  rintro b S hb (⟨rfl, _⟩ | ⟨c, rfl, Z, _, f, hf, rfl, hd⟩)
  · exact (lt_irrefl _ hb).elim
  intro F U hF ho hm
  rcases large_step hd with hem | hh
  · refine ⟨∅, isOpen_empty, ?_, empty_subset _, 0,
      add_pos_of_pos_of_nonneg (by simp) (by simp), Or.inl ⟨rfl, by simp⟩⟩
    rintro _ ⟨⟨x, rfl⟩, _⟩
    exact isEmptyElim x
  have hi : f ⁻¹' F ⊆ f ⁻¹' U := fun z hz ↦ hm ⟨mem_range_self z, hz⟩
  obtain ⟨V, hv, hz, hs, hp⟩ :=
    hh _ _ (hF.preimage hf.continuous) (ho.preimage hf.continuous) hi
  obtain ⟨A, ha, rfl⟩ := hf.isInducing.isOpen_iff.mp hv
  refine ⟨A ∩ U, ha.inter ho, ?_, inter_subset_right, smaller hf (ha.inter ho) ?_⟩
  · rintro _ ⟨⟨z, rfl⟩, hk⟩
    exact ⟨hz hk, hi hk⟩
  rwa [preimage_inter, inter_eq_left.mpr hs]

/-- Both questions ask for coinciding exact dimensions at every countable ordinal. -/
theorem compact_iff :
    Opit2Ch57To70.ChatyrkoCompactMetricEqualTransfiniteInd ↔
      RecentProgress2.PolTorunczykCompactumEveryCountableOrdinalEqualTransfiniteInd := by
  unfold Opit2Ch57To70.ChatyrkoCompactMetricEqualTransfiniteInd
    RecentProgress2.PolTorunczykCompactumEveryCountableOrdinalEqualTransfiniteInd
  simp only [Cardinal.ord_aleph, small_iff, large_iff]

end TopologyByExample.OpenProblems.Resolved.TransfiniteInductiveComparison
