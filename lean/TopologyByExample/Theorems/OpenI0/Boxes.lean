/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.OpenI0.Baire
public import TopologyByExample.Theorems.OpenI0.Circle


/-!
# Restricting the positions of atoms

A finite cover of the parameter space by small closed balls gives another
cylinder of targets. The number of atoms and the bound on their coefficients
stay fixed as these balls shrink.


This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section


open Metric

variable {E : Set ℤ} {m : ℕ} {K : ℝ} {V : Set Circle}

theorem good_box (hi : (interior (good E m K univ)).Nonempty)
    (hv : V ∈ 𝓝 (1 : Circle)) :
    ∃ c : Fin m → Circle, (interior (good E m K {z | ∀ i, z i / c i ∈ V})).Nonempty := by
  obtain ⟨W, hw, hc, hs⟩ := exists_mem_nhds_isClosed_subset hv
  let Q (D : Set Circle) (c : Fin m → Circle) :=
    ⋂ i, (fun z : Fin m → Circle ↦ z i / c i) ⁻¹' D
  have ho (c) : IsOpen (Q (interior W) c) :=
    isOpen_iInter_of_finite fun i ↦
      isOpen_interior.preimage ((continuous_apply i).div' continuous_const)
  have hall : univ ⊆ ⋃ c, Q (interior W) c := by
    intro z _
    refine mem_iUnion.mpr ⟨z, mem_iInter.mpr fun i ↦ ?_⟩
    change z i / z i ∈ interior W
    rw [div_self']
    exact mem_interior_iff_mem_nhds.mpr hw
  obtain ⟨B, hb⟩ := isCompact_univ.elim_finite_subcover _ ho hall
  have hcov : univ ⊆ ⋃ c : B, Q W c.val := by
    intro z hz
    obtain ⟨c, hcb, hzc⟩ := mem_iUnion₂.mp (hb hz)
    exact mem_iUnion.mpr ⟨⟨c, hcb⟩, mem_iInter.mpr fun i ↦ interior_subset (s := W)
      (show z i / c i ∈ interior W from mem_iInter.mp hzc i)⟩
  have hcl (c : B) : IsClosed (Q W c.val) := isClosed_iInter
    fun i ↦ hc.preimage ((continuous_apply i).div' continuous_const)
  obtain ⟨c, hh⟩ := good_interior hcl hcov hi
  refine ⟨c.val, hh.mono (interior_mono ?_)⟩
  rintro f ⟨a, ha, z, hz, he⟩
  exact ⟨a, ha, z, fun i ↦ hs (mem_iInter.mp hz i), he⟩

theorem localized (hi : (interior (good E m K univ)).Nonempty)
    (hv : V ∈ 𝓝 (1 : Circle)) :
    ∃ (F : Finset E) (c : Fin m → Circle), ∀ S : Set E, (∀ n ∈ S, n ∉ F) →
      ∀ f : E → ℂ, (∀ n ∈ S, ‖f n‖ ≤ 1) →
        ∃ a : Fin m → ℂ, (∀ i, ‖a i‖ ≤ K) ∧ ∃ z : Fin m → Circle,
          (∀ i, z i / c i ∈ V) ∧ ∀ n ∈ S, ‖f n - (tuple a z).eval n.val‖ ≤ 1 / 8 := by
  classical
  obtain ⟨c, hc⟩ := good_box hi hv
  obtain ⟨F, g, hg⟩ := finite_coordinates hc
  refine ⟨F, c, fun S hS f hf ↦ ?_⟩
  let u (n : E) : Disk := if h : n ∈ S then ⟨f n, disk_mem (hf n h)⟩ else g n
  have hu (n : E) (hn : n ∈ F) : u n = g n := by
    have hh : n ∉ S := fun h ↦ hS n h hn
    simp [u, hh]
  obtain ⟨a, ha, z, hz, he⟩ := hg u hu
  refine ⟨a, ha, z, hz, fun n hn ↦ ?_⟩
  simpa only [u, dite_eq_left hn] using he n

end
end TopologyByExample.OpenI0
