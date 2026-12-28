/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaStabilityTubes

/-!
# Continuous maps with only countably many slices

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SigmaStability

variable {X H Y : Type} [TopologicalSpace X] [TopologicalSpace H] [TopologicalSpace Y]
  [PSpace H] {f : X × H → Y}

/-- Slices form a locally constant family on the parameter space. -/
def ConstantSlices (f : X × H → Y) : Prop :=
  ∀ h : H, {k | ∀ x, f (x, k) = f (x, h)} ∈ 𝓝 h

theorem inter_nhds {I : Type} [Countable I] {h : H} (s : I → Set H)
    (hs : ∀ i, s i ∈ 𝓝 h) : (⋂ i, s i) ∈ 𝓝 h := by
  have h₀ := PSpace.isOpen_iInter (fun i ↦ interior (s i)) (fun _ ↦ isOpen_interior)
  exact mem_of_superset (h₀.mem_nhds (mem_iInter.mpr fun i ↦ mem_interior_iff_mem_nhds.mpr
    (hs i))) (iInter_mono fun _ ↦ interior_subset)

/-- A Gδ diagonal suffices when the first factor is Lindelöf. -/
theorem of_diagonal [LindelofSpace X] (hd : IsGδ (diagonal Y)) (hf : Continuous f) :
    ConstantSlices f := by
  intro h
  let g (p : X × H) := (f p, f (p.1, h))
  have hg : Continuous g := hf.prodMk (hf.comp (continuous_fst.prodMk continuous_const))
  obtain ⟨V, ho, he⟩ := hd.eq_iInter_nat
  have hm (n : ℕ) : {k | ∀ x, (x, k) ∈ g ⁻¹' V n} ∈ 𝓝 h :=
    open_tube ((ho n).preimage hg) fun x ↦
      iInter_subset V n (he ▸ (show g (x, h) ∈ diagonal Y from rfl))
  refine mem_of_superset (inter_nhds _ hm) fun k hk x ↦ ?_
  change g (x, k) ∈ diagonal Y
  rw [he]
  exact mem_iInter.mpr fun n ↦ mem_iInter.mp hk n x

omit [TopologicalSpace X] [TopologicalSpace Y] [PSpace H] in
theorem countable_slices [LindelofSpace H] (h : ConstantSlices f) :
    ∃ C : Set H, C.Countable ∧ ∀ k : H, ∃ c ∈ C, ∀ x, f (x, k) = f (x, c) := by
  obtain ⟨C, hc, hm⟩ := LindelofSpace.elim_nhds_subcover _ h
  refine ⟨C, hc, fun k ↦ ?_⟩
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (hm.symm ▸ mem_univ k)
  exact ⟨i, hi, hi'⟩

end TopologyByExample.SigmaStability
