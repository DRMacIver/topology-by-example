/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Ramp
public import TopologyByExample.Theorems.Banach.Shrinking.Radial

/-!
# Homeomorphisms from ramps

Choosing the positive coefficient of the identity to depend only on the
base point gives a uniform estimate for the inverse on each fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

variable {X E : Type*} [TopologicalSpace X] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [Nontrivial E] {α : X → ℝ}

/-- The induced homeomorphism is described on every segment, including
its centre. -/
theorem Ramp.exists_radial (r : Ramp (Tip X E)) (hc : Continuous α)
    (ha : ∀ x, 0 < α x ∧ α x ≤ 1) :
    ∃ m : X × Disk E ≃ₜ X × Disk E, (∀ p, (m p).1 = p.1) ∧
      ∀ w t, m (ray w t) = ray w (r.blend (α := α ∘ Prod.fst) (fun u ↦ ha u.1) (w, t)) := by
  let hα (w : Tip X E) : 0 < α w.1 ∧ α w.1 ≤ 1 := ha w.1
  let T := r.blend (α := α ∘ Prod.fst) hα
  have ht : Continuous T := r.continuous_blend _ (hc.comp continuous_fst)
  have hz : ∀ w, T (w, 0) = 0 := r.blend_zero _
  obtain ⟨S, hs, htS, hsT⟩ := exists_interval_inverse ht hz (r.blend_one _) (r.strictMono_blend _)
  have hs₀ (w) : S (w, 0) = 0 := by simpa only [hz] using hsT w 0
  have he : Continuous (radial T) :=
    continuous_radial ht hz (K := fun _ ↦ 2) continuous_const
      (fun w s ↦ (r.bounds (α := α ∘ Prod.fst) hα w s).2)
  have hu : Continuous (radial S) := by
    refine continuous_radial hs hs₀ (K := fun x ↦ (α x)⁻¹)
      (hc.inv₀ fun x ↦ (ha x).1.ne') fun w t ↦ ?_
    rw [le_inv_mul_iff₀ (ha w.1).1]
    exact (r.bounds (α := α ∘ Prod.fst) hα w (S (w, t))).1.trans_eq
      (congrArg Subtype.val (htS w t))
  exact ⟨⟨⟨radial T, radial S, radial_leftInverse hs₀ hsT, radial_leftInverse hz htS⟩, he, hu⟩,
    fun _ ↦ rfl, radial_ray hz⟩

end TopologyByExample.Banach.Shrinking
