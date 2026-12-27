/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Doubling by punctured neighbourhoods

Work with a pointed space. There is a continuous map to the first copy,
and a point of the second copy sees punctured neighbourhoods on the first.
At the distinguished point on the first copy impose the further condition
that a neighbourhood contain cofinitely many points on the second copy.

For second countable inputs, every neighbourhood of the distinguished
point in the double has countable complement. Compactness passes to the
double since in addition to the compact first copy one needs only the
second copy with its cofinite limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Two copies of a space with a distinguished point in the first copy. -/
inductive PuncturedDouble {X : Type*} (p : X) where
  /-- The first copy. -/
  | core : X → PuncturedDouble p
  /-- The point attached along punctured neighbourhoods. -/
  | tip : X → PuncturedDouble p

namespace PuncturedDouble

variable {X : Type*} {p : X}

/-- The coordinate in the original space. -/
def coord : PuncturedDouble p → X
  | core x | tip x => x

variable [TopologicalSpace X]

instance : TopologicalSpace (PuncturedDouble p) where
  IsOpen U := IsOpen (core ⁻¹' U) ∧
    (∀ x, tip x ∈ U → core ⁻¹' U ∈ 𝓝[≠] x) ∧
    (core p ∈ U → tip ⁻¹' U ∈ cofinite)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ univ_mem, fun _ ↦ univ_mem⟩
  isOpen_inter _ _ h k :=
    ⟨h.1.inter k.1, fun x hx ↦ inter_mem (h.2.1 x hx.1) (k.2.1 x hx.2),
      fun hx ↦ inter_mem (h.2.2 hx.1) (k.2.2 hx.2)⟩
  isOpen_sUnion S h := by
    refine ⟨?_, fun x hx ↦ ?_, fun hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).1
    · obtain ⟨s, hs, hxs⟩ := hx
      exact mem_of_superset ((h s hs).2.1 x hxs) (preimage_mono (subset_sUnion_of_mem hs))
    · obtain ⟨s, hs, hxs⟩ := hx
      exact mem_of_superset ((h s hs).2.2 hxs) (preimage_mono (subset_sUnion_of_mem hs))

/-- The first copy is a continuous image of the original space. -/
theorem continuous_core : Continuous (core : X → PuncturedDouble p) :=
  continuous_def.mpr fun _ h ↦ h.1

/-- The second copy converges cofinitely to the distinguished point. -/
theorem tendsto_tip : Tendsto (tip : X → PuncturedDouble p) cofinite (𝓝 (core p)) :=
  tendsto_nhds.mpr fun _ hu h ↦ hu.2.2 h

/-- A punctured neighbourhood approaches a point on the second copy. -/
theorem tendsto_core (x : X) :
    Tendsto (core : X → PuncturedDouble p) (𝓝[≠] x) (𝓝 (tip x)) :=
  tendsto_nhds.mpr fun _ hu h ↦ hu.2.1 x h

/-- The three tests for openness. -/
theorem isOpen_iff {U : Set (PuncturedDouble p)} :
    IsOpen U ↔ IsOpen (core ⁻¹' U) ∧
      (∀ x ∈ tip ⁻¹' U, core ⁻¹' U ∈ 𝓝[≠] x) ∧
      (p ∈ core ⁻¹' U → tip ⁻¹' U ∈ cofinite) := Iff.rfl

/-- Prescribing the traces on the two copies. -/
theorem isOpen_union {U V : Set X} (hu : IsOpen U)
    (hv : ∀ x ∈ V, U ∈ 𝓝[≠] x) (hp : p ∈ U → V ∈ cofinite) :
    IsOpen ((core '' U ∪ tip '' V : Set (PuncturedDouble p))) := by
  have hc : (core : X → PuncturedDouble p) ⁻¹' (core '' U ∪ tip '' V) = U := by
    ext x
    simp
  have ht : (tip : X → PuncturedDouble p) ⁻¹' (core '' U ∪ tip '' V) = V := by
    ext x
    simp
  rw [isOpen_iff, hc, ht]
  exact ⟨hu, hv, hp⟩

/-- Open sets avoiding the distinguished point remain open on the first copy. -/
theorem isOpen_core {U : Set X} (hu : IsOpen U) (hp : p ∉ U) :
    IsOpen ((core : X → PuncturedDouble p) '' U) := by
  rw [isOpen_iff]
  refine ⟨?_, ?_, ?_⟩
  · rwa [preimage_image_eq _ (fun _ _ h ↦ core.inj h)]
  · rintro _ ⟨_, _, h⟩
    cases h
  · rintro ⟨_, h, he⟩
    exact (hp (core.inj he ▸ h)).elim

instance [T1Space X] : T1Space (PuncturedDouble p) where
  t1 x := by
    apply isOpen_compl_iff.mp
    rw [isOpen_iff]
    cases x with
    | core a =>
      have h : (core : X → PuncturedDouble p) ⁻¹' {core a} = {a} := by ext; simp
      have e : (tip : X → PuncturedDouble p) ⁻¹' {core a} = ∅ := by ext; simp
      rw [preimage_compl, preimage_compl, h, e, compl_empty]
      refine ⟨isClosed_singleton.isOpen_compl, fun y _ ↦ ?_, fun _ ↦ univ_mem⟩
      by_cases he : y = a
      · subst a
        exact self_mem_nhdsWithin
      exact mem_nhdsWithin_of_mem_nhds (isClosed_singleton.isOpen_compl.mem_nhds he)
    | tip a =>
      have h : (core : X → PuncturedDouble p) ⁻¹' {tip a} = ∅ := by ext; simp
      have e : (tip : X → PuncturedDouble p) ⁻¹' {tip a} = {a} := by ext; simp
      rw [preimage_compl, preimage_compl, h, e, compl_empty]
      exact ⟨isOpen_univ, fun _ _ ↦ univ_mem, fun _ ↦ (finite_singleton a).compl_mem_cofinite⟩

instance [CompactSpace X] : CompactSpace (PuncturedDouble p) where
  isCompact_univ := by
    have hc := (isCompact_range (continuous_core (p := p))).union
      (tendsto_tip (p := p)).isCompact_insert_range_of_cofinite
    have he : range (core : X → PuncturedDouble p) ∪ insert (core p) (range tip) = univ := by
      ext x
      cases x <;> simp
    rwa [he] at hc

/-- A missed point of the first copy is relatively isolated in the complement
when the corresponding point of the second copy is covered. -/
theorem isDiscrete_missed {U : Set (PuncturedDouble p)} (h : IsOpen U) :
    IsDiscrete (tip ⁻¹' U \ core ⁻¹' U) := by
  rw [isDiscrete_iff_nhdsNE]
  intro x hx
  exact inf_principal_eq_bot.mpr (mem_of_superset (h.2.1 x hx.1) fun _ hy he ↦ he.2 hy)

/-- Neighbourhoods of the distinguished point have countable complement. -/
theorem countable_compl [SecondCountableTopology X] {U : Set (PuncturedDouble p)}
    (h : IsOpen U) (hp : core p ∈ U) : Uᶜ.Countable := by
  have hf : (tip ⁻¹' U)ᶜ.Finite := h.2.2 hp
  have hd := (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete (isDiscrete_missed h)
  apply (((hf.countable.union hd).image core).union (hf.countable.image tip)).mono
  rintro (x | x) hx
  · refine Or.inl ⟨x, ?_, rfl⟩
    by_cases ht : (tip x : PuncturedDouble p) ∈ U
    · exact Or.inr ⟨ht, hx⟩
    exact Or.inl ht
  · exact Or.inr ⟨x, hx, rfl⟩

end PuncturedDouble

end TopologyByExample
