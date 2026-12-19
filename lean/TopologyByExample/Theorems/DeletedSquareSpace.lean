/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.SparseTwin024
import Mathlib.Topology.Metrizable.Real
public import Mathlib.Order.Filter.Cocardinal

/-!
# Compactifying an almost disjoint family on an arbitrary discrete set

The isolated points can form an uncountable set. Each member of the family is
compactified separately by its tip. At the final point one may omit finitely
many entire blocks and finitely many isolated points. This yields two different
convergence statements there, one for the tips and one for the isolated points.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
This file was extracted and adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.DeletedSquare.PsiCompact

variable {D : Type}

/-- The discrete set, its family of tips and the final compactifying point. -/
inductive Space (𝒜 : Set (Set D)) where
  /-- An isolated point. -/
  | pt (x : D)
  /-- A point at infinity for one set. -/
  | tip (a : 𝒜)
  /-- The point at infinity of the entire space. -/
  | star

open Space

variable {𝒜 : Set (Set D)}

/-- A member of the family together with its own point at infinity. -/
def block (a : 𝒜) : Set (Space 𝒜) := insert (tip a) (pt '' a.val)

@[simp] theorem pt_mem_block {a : 𝒜} {x : D} : pt x ∈ block a ↔ x ∈ a.val := by
  simp [block]

@[simp] theorem tip_mem_block {a b : 𝒜} : tip a ∈ block b ↔ a = b := by
  simp [block]

@[simp] theorem star_notMem_block (a : 𝒜) : star ∉ block a := by
  simp [block]

/-- The possible exceptions to a neighbourhood of the final point. -/
def box (F : Set 𝒜) (G : Set D) : Set (Space 𝒜) :=
  (⋃ a ∈ F, block a) ∪ pt '' G

instance (𝒜 : Set (Set D)) : TopologicalSpace (Space 𝒜) where
  IsOpen U := (∀ a : 𝒜, tip a ∈ U → (a.val \ pt ⁻¹' U).Finite) ∧
    (star ∈ U → ∃ F : Set 𝒜, ∃ G : Set D, F.Finite ∧ G.Finite ∧ Uᶜ ⊆ box F G)
  isOpen_univ := ⟨by simp, fun _ ↦ ⟨∅, ∅, finite_empty, finite_empty, by simp⟩⟩
  isOpen_inter U V hu hv := by
    constructor
    · intro a h
      exact ((hu.1 a h.1).union (hv.1 a h.2)).subset (by grind)
    · intro h
      obtain ⟨F, G, hf, hg, hs⟩ := hu.2 h.1
      obtain ⟨H, K, hh, hk, ht⟩ := hv.2 h.2
      refine ⟨F ∪ H, G ∪ K, hf.union hh, hg.union hk, ?_⟩
      rw [compl_inter]
      simp only [box, biUnion_union, image_union] at *
      grind
  isOpen_sUnion S hs := by
    constructor
    · intro a ha
      obtain ⟨U, hU, hu⟩ := mem_sUnion.mp ha
      exact ((hs U hU).1 a hu).subset
        (fun _ hx ↦ ⟨hx.1, fun h ↦ hx.2 (subset_sUnion_of_mem hU h)⟩)
    · intro h
      obtain ⟨U, hU, hu⟩ := mem_sUnion.mp h
      obtain ⟨F, G, hf, hg, hfg⟩ := (hs U hU).2 hu
      exact ⟨F, G, hf, hg, (compl_subset_compl.mpr (subset_sUnion_of_mem hU)).trans hfg⟩

/-- Every member converges cofinitely to its own tip. -/
theorem tendsto_pt (a : 𝒜) :
    Tendsto (fun x : a.val ↦ pt (𝒜 := 𝒜) x.val) cofinite (𝓝 (tip a)) := by
  refine tendsto_nhds.mpr fun U hU ha ↦ mem_cofinite.mpr ?_
  exact ((hU.1 a ha).preimage Subtype.val_injective.injOn).subset fun x hx ↦
    ⟨x.property, hx⟩

/-- All but finitely many tips belong to any neighbourhood of the final point. -/
theorem tendsto_tip (𝒜 : Set (Set D)) :
    Tendsto (tip (𝒜 := 𝒜)) cofinite (𝓝 star) := by
  refine tendsto_nhds.mpr fun U hU ha ↦ mem_cofinite.mpr ?_
  obtain ⟨F, G, hf, _, hs⟩ := hU.2 ha
  apply hf.subset
  intro a h
  rcases hs (show tip a ∈ Uᶜ from h) with hb | ⟨x, _, he⟩
  · obtain ⟨b, hb', hab⟩ := mem_iUnion₂.mp hb
    exact (tip_mem_block.mp hab).symm ▸ hb'
  · cases he

/-- For countable members, all but countably many isolated points belong to every
neighbourhood of the final point. -/
theorem tendsto_star (hc : ∀ a : 𝒜, a.val.Countable) :
    Tendsto (pt (𝒜 := 𝒜)) cocountable (𝓝 star) := by
  refine tendsto_nhds.mpr fun U hU ha ↦ mem_cocountable.mpr ?_
  obtain ⟨F, G, hf, hg, hs⟩ := hU.2 ha
  have ht : (⋃ a ∈ F, a.val).Countable := hf.countable.biUnion fun a _ ↦ hc a
  exact (ht.union hg.countable).mono fun x h ↦ by
    simpa [box] using hs (show pt x ∈ Uᶜ from h)

/-- Every neighbourhood at infinity has countable complement whenever the
blocks are countable. -/
theorem tendsto_id_star (hc : ∀ a : 𝒜, a.val.Countable) :
    Tendsto (id : Space 𝒜 → Space 𝒜) cocountable (𝓝 star) := by
  refine tendsto_nhds.mpr fun U hU ha ↦ mem_cocountable.mpr ?_
  obtain ⟨F, G, hf, hg, hs⟩ := hU.2 ha
  have ht : (⋃ a ∈ F, block a).Countable :=
    hf.countable.biUnion fun a _ ↦ ((hc a).image pt).insert (tip a)
  exact (ht.union (hg.image pt).countable).mono hs

/-- With uncountably many isolated points and countably infinite members, every
point is adherent to the original discrete set. -/
theorem dense_pt [Uncountable D] (hc : ∀ a : 𝒜, a.val.Countable)
    (hi : ∀ a : 𝒜, a.val.Infinite) : Dense (range (pt (𝒜 := 𝒜))) := by
  rintro (x | a | _empty)
  · exact subset_closure (mem_range_self x)
  · have : Infinite a.val := (hi a).to_subtype
    exact mem_closure_of_tendsto (tendsto_pt a)
      (Eventually.of_forall fun x ↦ mem_range_self x.val)
  · have : (cocountable : Filter D).NeBot := by
      rw [neBot_iff]
      intro h
      have he : (∅ : Set D) ∈ cocountable := h.symm ▸ (show (∅ : Set D) ∈ (⊥ : Filter D) by simp)
      exact not_countable_univ (by simpa using mem_cocountable.mp he)
    exact mem_closure_of_tendsto (tendsto_star hc) (Eventually.of_forall mem_range_self)

/-- Each block is compact in its own right. -/
theorem compact_block (a : 𝒜) : IsCompact (block a) := by
  have hr : range (fun x : a.val ↦ pt (𝒜 := 𝒜) x.val) = pt '' a.val := by
    ext x
    simp [Subtype.exists]
  rw [block, ← hr]
  exact (tendsto_pt a).isCompact_insert_range_of_cofinite

instance (𝒜 : Set (Set D)) : CompactSpace (Space 𝒜) where
  isCompact_univ := by
    classical
    refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ star))
    obtain ⟨F, G, hf, hg, hs⟩ := (ho i).2 hi
    have hk : IsCompact (box F G) :=
      (hf.isCompact_biUnion fun a _ ↦ compact_block a).union (hg.image _).isCompact
    obtain ⟨t, ht⟩ := hk.elim_finite_subcover U ho ((subset_univ _).trans hc)
    refine ⟨insert i t, fun x _ ↦ ?_⟩
    by_cases hx : x ∈ U i
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hx⟩
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp (ht (hs hx))
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hy⟩

/-- All original points are isolated. -/
theorem isOpen_pt (x : D) : IsOpen ({pt x} : Set (Space 𝒜)) :=
  ⟨by simp, by simp⟩

private theorem clopen_pt (x : D) : IsClopen ({pt x} : Set (Space 𝒜)) := by
  refine ⟨?_, isOpen_pt _⟩
  rw [← isOpen_compl_iff]
  constructor
  · intro a _
    exact (finite_singleton x).subset fun y h ↦ by simpa using h.2
  · intro _
    exact ⟨∅, {x}, finite_empty, finite_singleton _, by simp [box]⟩

/-- Almost disjointness makes each compact block clopen. -/
theorem clopen_block (h : ∀ a b : 𝒜, a ≠ b → (a.val ∩ b.val).Finite)
    (a : 𝒜) : IsClopen (block a) := by
  constructor
  · rw [← isOpen_compl_iff]
    constructor
    · intro b hb
      exact (h b a (by simpa using hb)).subset fun x hx ↦
        ⟨hx.1, by simpa using hx.2⟩
    · intro _
      exact ⟨{a}, ∅, finite_singleton _, finite_empty, by simp [box]⟩
  · constructor
    · intro b hb
      obtain rfl := tip_mem_block.mp hb
      exact finite_empty.subset fun _ hx ↦ (hx.2 (pt_mem_block.mpr hx.1)).elim
    · simp

/-- Clopen points and blocks distinguish every pair. -/
theorem hausdorff (h : ∀ a b : 𝒜, a ≠ b → (a.val ∩ b.val).Finite) :
    T2Space (Space 𝒜) where
  t2 x y hxy := by
    have sep {x y : Space 𝒜} {U : Set (Space 𝒜)} (hu : IsClopen U) (hx : x ∈ U)
        (hy : y ∉ U) : ∃ u v, IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧ Disjoint u v :=
      ⟨U, Uᶜ, hu.isOpen, hu.isClosed.isOpen_compl, hx, hy, disjoint_compl_right⟩
    match x, y with
    | pt d, y => exact sep (clopen_pt d) rfl (by simpa using Ne.symm hxy)
    | x, pt d => exact sep (clopen_pt d).compl (by simpa using hxy) (by simp)
    | tip a, tip b => exact sep (clopen_block h a) (by simp) (by simpa using Ne.symm hxy)
    | tip a, Space.star => exact sep (clopen_block h a) (by simp) (by simp)
    | Space.star, tip b => exact sep (clopen_block h b).compl (by simp) (by simp)
    | Space.star, Space.star => exact (hxy rfl).elim

theorem isDiscrete_pt (𝒜 : Set (Set D)) : IsDiscrete (range (pt (𝒜 := 𝒜))) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨x, rfl⟩
  exact ⟨_, isOpen_pt x, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self _))⟩

theorem not_separable [Uncountable D] (𝒜 : Set (Set D)) : ¬ SeparableSpace (Space 𝒜) := by
  intro hs
  obtain ⟨B, hb, hd⟩ := exists_countable_dense (Space 𝒜)
  have hr : range (pt (𝒜 := 𝒜)) ⊆ B := by
    rintro _ ⟨x, rfl⟩
    obtain ⟨_, hy, hyB⟩ := hd.inter_open_nonempty _ (isOpen_pt x) (singleton_nonempty _)
    exact mem_singleton_iff.mp hy ▸ hyB
  exact not_countable_univ (countable_of_injective_of_countable_image
    (show Function.Injective (pt (𝒜 := 𝒜)) from fun _ _ h ↦ pt.inj h).injOn
    (by rw [image_univ]; exact hb.mono hr))

theorem nonmetrizable [Uncountable D] (𝒜 : Set (Set D)) : ¬ MetrizableSpace (Space 𝒜) := by
  intro hm
  let := TopologicalSpace.metrizableSpaceMetric (Space 𝒜)
  exact not_separable 𝒜 inferInstance

theorem not_ccc [Uncountable D] (𝒜 : Set (Set D)) :
    ¬ OpenProblems.topCellularity (Space 𝒜) ≤ ℵ₀ := by
  intro h
  let U (x : D) : Set (Space 𝒜) := {pt x}
  have hi : Function.Injective U := fun _ _ e ↦ pt.inj (singleton_injective e)
  have hd : (range U).PairwiseDisjoint id := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
    exact Set.disjoint_singleton.mpr (fun e ↦ hxy (congrArg singleton e))
  have hb : BddAbove {κ : Cardinal | ∃ 𝒰 : Set (Set (Space 𝒜)),
      (∀ V ∈ 𝒰, IsOpen V ∧ V.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ} :=
    ⟨#(Set (Space 𝒜)), by rintro _ ⟨𝒰, _, _, rfl⟩; exact mk_set_le _⟩
  have hc : #(range U) ≤ ℵ₀ :=
    (le_csSup hb ⟨range U, by rintro _ ⟨x, rfl⟩; exact ⟨isOpen_pt x, singleton_nonempty _⟩,
      hd, rfl⟩).trans h
  rw [mk_range_eq _ hi] at hc
  exact not_countable_iff.mpr ‹Uncountable D› (mk_le_aleph0_iff.mp hc)

end TopologyByExample.DeletedSquare.PsiCompact
