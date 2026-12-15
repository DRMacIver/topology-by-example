/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Open contractible neighbourhoods in C-spaces

A descending sequence of approximations gives a contraction of the union of the
interiors of their principal upper sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.LocalHomotopy

/-- In a C-space every neighbourhood contains an open contractible neighbourhood. -/
theorem local_of_cSpace {X : Type*} [TopologicalSpace X] [h : CSpace X] :
    LocalContractible X := by
  classical
  intro x S hs
  obtain ⟨U, hus, hu, hx⟩ := mem_nhds_iff.mp hs
  have hstep (z : U) : ∃ w : U, z.val ∈ interior (saturation ({w.val} : Set X)) := by
    obtain ⟨w, hw, h⟩ := h.exists_mem_interior_saturation U hu z z.property
    exact ⟨⟨w, hw⟩, h⟩
  choose g hg using hstep
  let y (n : ℕ) : U := g^[n] ⟨x, hx⟩
  let A (n : ℕ) := interior (saturation ({(y n).val} : Set X))
  have hy (n : ℕ) : (y n).val ∈ A (n + 1) := by
    simp only [A, y, Function.iterate_succ_apply']
    exact hg _
  have ha (n : ℕ) {z : X} (hz : z ∈ A n) : SpecLE (y n).val z := by
    simpa only [saturation_singleton_eq, mem_ofPred_eq] using interior_subset hz
  have antitone {m n : ℕ} (h : m ≤ n) : SpecLE (y n).val (y m).val := by
    induction h with
    | refl => exact specLE_refl _
    | @step k _ ih => exact (ha _ (hy k)).trans ih
  let V := ⋃ n, A n
  have hv : IsOpen V := isOpen_iUnion fun _ ↦ isOpen_interior
  have hyV (n : ℕ) : (y n).val ∈ V := mem_iUnion.mpr ⟨_, hy n⟩
  refine ⟨V, hv.mem_nhds (hyV 0), hv, ?_, ?_⟩
  · intro z hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz
    exact hus (specLE_iff_forall_isOpen.mp (ha n hn) U hu (y n).property)
  have hex (z : V) : ∃ n, z.val ∈ A n := mem_iUnion.mp z.property
  let k (z : V) := Nat.find (hex z)
  let F (z : V) : X := y (k z)
  have hc : Continuous F := by
    apply continuous_def.mpr
    intro T ht
    apply isOpen_iff_mem_nhds.mpr
    intro z hz
    have ho : IsOpen (A (k z)) := isOpen_interior
    have hn : (Subtype.val : V → X) ⁻¹' A (k z) ∈ 𝓝 z :=
      (ho.preimage continuous_subtypeVal).mem_nhds (Nat.find_spec (hex z))
    exact Filter.mem_of_superset hn fun w hw ↦
      specLE_iff_forall_isOpen.mp (antitone (Nat.find_min' (hex w) hw)) T ht hz
  let f : C(V, V) := ⟨fun z ↦ ⟨F z, hyV (k z)⟩, hc.subtype_mk _⟩
  let a : V := ⟨(y 0).val, hyV 0⟩
  have h₁ : (ContinuousMap.id V).Homotopic f :=
    SpecializationContractions.homotopic_of_specializes fun z ↦
      (subtype_specializes_iff _ _).mpr (specLE_iff_specializes.mp (ha _ (Nat.find_spec (hex z))))
  have h₂ : (ContinuousMap.const V a).Homotopic f :=
    SpecializationContractions.homotopic_of_specializes fun z ↦
      (subtype_specializes_iff _ _).mpr (specLE_iff_specializes.mp (antitone (Nat.zero_le (k z))))
  exact (contractible_iff_id_nullhomotopic V).mpr ⟨a, h₁.trans h₂.symm⟩

end TopologyByExample.LocalHomotopy
