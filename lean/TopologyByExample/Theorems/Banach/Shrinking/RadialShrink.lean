/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.LocalShrink

/-!
# A radial change shrinking the fibres near the boundary

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

universe u

variable {X E : Type u} [NormedAddCommGroup X] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [Nontrivial E] {f : FibreMap X (Disk E)}

/-- A radial homeomorphism does one of two things in a neighbourhood
of each fibre. Either all images are close, or they all land inside
the prescribed central balls. -/
theorem exists_radial_shrinking (hf : CoversBoundary f)
    {V : Set ((X × Disk E) × X × Disk E)} (ho : IsOpen V) (hd : ∀ p, (p, p) ∈ V)
    {α : X → ℝ} (hc : Continuous α) (ha : ∀ x, 0 < α x ∧ α x ≤ 1) :
    ∃ m : X × Disk E ≃ₜ X × Disk E, (∀ p, (m p).1 = p.1) ∧
      ∀ x, SmallAt (m ∘ f.g) V x ∨
        ∃ T ∈ 𝓝 x, ∀ p : X × Disk E, p.1 ∈ T → ‖(m (f.g p)).2.val‖ ≤ α (m (f.g p)).1 := by
  obtain ⟨d, hd'⟩ := exists_controlled_steps ho hd hc ha
  obtain ⟨L, hL⟩ := exists_controlled_layers hf d hd'
  obtain ⟨m, hm, hr⟩ := (d.asRamp L.r).exists_radial hc ha
  let s (p : X × Disk E) :=
    (d.asRamp L.r).blend (α := α ∘ Prod.fst) (fun w ↦ ha w.1) (coords (f.g p))
  have he (p) : m (f.g p) = ray (tip (f.g p)) (s p) := by
    have h := hr (tip (f.g p)) (radius (f.g p))
    rw [ray_tip] at h
    exact h
  refine ⟨m, hm, fun x ↦ ?_⟩
  by_cases hx : x ∈ f.edge
  · exact Or.inl (smallAt_of_mem_edge hf ho hd hx m)
  by_cases hx' : x ∈ closure (L.P 0)
  · left
    obtain ⟨U, hu, hs⟩ := hL x hx'
    obtain ⟨n, W, hw, h⟩ := L.exists_band d hx
    let T := {z | ∀ b, coords (f.g (z, b)) ∈ U}
    have hb (p : X × Disk E) (hp : p.1 ∈ W) :
        d.Between α (coords (f.g p)) n (s p) :=
      ⟨d.mix L.r (coords (f.g p)), (h p hp).1, (h p hp).2, rfl⟩
    refine ⟨W ∩ T, inter_mem hw hs, fun p q hp hq ↦ ?_⟩
    rw [Function.comp_apply, Function.comp_apply, he, he]
    exact hu _ (hp.2 p.2) _ (hq.2 q.2) n _ _ (hb p hp.1) (hb q hq.1)
  right
  refine ⟨_, isClosed_closure.isOpen_compl.mem_nhds hx', fun p hp ↦ ?_⟩
  rw [hm, he, norm_ray]
  change α (f.g p).1 * (radius (f.g p) : ℝ) +
    (1 - α (f.g p).1) * d.mix L.r (coords (f.g p)) ≤ _
  rw [L.mix_eq_zero d p (fun h ↦ hp (subset_closure h)), mul_zero, add_zero]
  exact mul_le_of_le_one_right (ha _).1.le (radius (f.g p)).property.2

end TopologyByExample.Banach.Shrinking
