/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteInvariants
public import TopologyByExample.Cardinals.StandardCompact
public import TopologyByExample.Theorems.TinyBundle033
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import all TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems

/-!
# The weight threshold for copies of the Stone–Čech compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal Cardinals Cardinals.Standard Filter

variable {I X : Type} [TopologicalSpace X]

/-- Even the remainder requires a basis of size at least continuum. -/
theorem beta_weight (h : ContainsBetaNat X) : 𝔠 ≤ weight X := by
  obtain ⟨f, hf⟩ := h.out
  obtain ⟨_, hb, hs⟩ := exists_basis_mk_le_weight StoneCechRemainder
  have he : IsEmbedding (fun p : StoneCechRemainder ↦ f p.val) :=
    hf.comp IsEmbedding.subtypeVal
  exact (StoneCechRemainder.continuum_le_cardinal_basis hb).trans
    (hs.trans (weight_le_of_embedding he))

/-- Use two positions to distinguish the two symbols in both directions. -/
theorem pair {a b : X} {V : Set X} (ho : IsOpen V) (ha : a ∈ V) (hb : b ∉ V) :
    ∃ u : Bool → Bool → X, IsEmbedding u := by
  let u (i j : Bool) := if i = j then a else b
  refine ⟨u, IsInducing.isEmbedding (isInducing_iff_nhds.mpr fun i ↦ ?_)⟩
  refine le_antisymm (map_le_iff_le_comap.mp (continuous_of_discreteTopology.tendsto i)) ?_
  intro S hs
  refine mem_comap.mpr ⟨(fun k : Bool → X ↦ k i) ⁻¹' V,
    (ho.preimage (continuous_apply i)).mem_nhds (show u i i ∈ V by simpa [u]), ?_⟩
  intro j hj
  by_cases h : j = i
  · exact h.symm ▸ mem_of_mem_nhds hs
  change u j i ∈ V at hj
  exact False.elim (hb (by simpa [u, h] using hj))

/-- A doubled binary alphabet works for any nontrivial T₀ factor. -/
theorem beta [Nontrivial X] [T0Space X] (hi : 𝔠 ≤ #I) : ContainsBetaNat (I → X) := by
  have : Infinite I := aleph0_le_mk_iff.mp (aleph0_le_continuum.trans hi)
  obtain ⟨e⟩ : Nonempty (I × Bool ≃ I) := by
    rw [← Cardinal.eq, mk_prod, lift_id, lift_id]
    exact mul_eq_left (aleph0_le_mk _) ((mk_le_aleph0 (α := Bool)).trans
      (aleph0_le_mk _)) (mk_ne_zero_iff.mpr inferInstance)
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨V, ho, hs⟩ := exists_isOpen_xor_mem hab
  have hu : ∃ u : Bool → Bool → X, IsEmbedding u := by
    rcases hs with ⟨ha, hb⟩ | ⟨hb, ha⟩
    · exact pair ho ha hb
    exact pair ho hb ha
  obtain ⟨u, he⟩ := hu
  have hg : IsEmbedding (fun t : I → Bool ↦ fun i ↦ u (t i)) :=
    IsEmbedding.piMap fun _ ↦ he
  let c : (I × Bool → X) ≃ₜ (I → Bool → X) := Homeomorph.piCurry
  let r := Homeomorph.piCongrLeft (Y := fun _ ↦ X) e
  exact CompactHausdorff.containsBetaNat_of_cantorCube_embedding hi
    (r.isEmbedding.comp (c.symm.isEmbedding.comp hg))

theorem beta_iff [Nontrivial X] [T0Space X] [Infinite I] [SecondCountableTopology X] :
    ContainsBetaNat (I → X) ↔ 𝔠 ≤ #I :=
  ⟨fun h ↦ (beta_weight h).trans (weight_power_le le_rfl
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le (aleph0_le_mk _))), beta⟩

end TopologyByExample.WideDiscrete
