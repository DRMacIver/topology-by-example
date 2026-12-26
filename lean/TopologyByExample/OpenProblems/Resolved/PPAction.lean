/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PPGauge

/-!
# Two-sided translations have small orbits and a common modulus

For translations x ↦ h x k with h,k in H, one pseudometric controls
changes in h uniformly in k. A second controls changes in k uniformly
in h. Composing the two controls also bounds variations of x uniformly
in both translators.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Resolved.PPCompletion

@[expose] public section

variable {G : Type} [TopologicalSpace G] [Group G] [ContinuousMul G] [RegularSpace G]

theorem double_control (A : Tower G) (D : Gauge G) :
    ∃ E : Gauge G, ∀ h k : A.H, ∀ x y : G,
      D.d (h.val * x * k.val) (h.val * y * k.val) ≤ E.d x y := by
  obtain ⟨R, hR⟩ := Gauge.control A backward D
  obtain ⟨E, hE⟩ := Gauge.control A forward R
  exact ⟨E, fun h k x y ↦ (hR k.val k.property (h.val * x) (h.val * y)).trans
    (hE h.val h.property x y)⟩

theorem double_small (A : Tower G) (D : Gauge G) {I : Type} (p : Ultrafilter I)
    (a b : I → A.H) (x : G) (ε : ℝ) (he : 0 < ε) :
    ∃ s ∈ p, ∀ i ∈ s, ∀ j ∈ s,
      D.d ((a i).val * x * (b i).val) ((a j).val * x * (b j).val) < ε := by
  obtain ⟨R, hR⟩ := Gauge.control A backward D
  obtain ⟨L, hL⟩ := Gauge.control A forward D
  obtain ⟨U, hu, hu'⟩ := Gauge.small A (R.pull (· * x) (continuous_id.mul continuous_const))
    p a (ε / 2) (by positivity)
  obtain ⟨V, hv, hv'⟩ := Gauge.small A (L.pull (x * ·) (continuous_const.mul continuous_id))
    p b (ε / 2) (by positivity)
  refine ⟨U ∩ V, inter_mem hu hv, ?_⟩
  intro i hi j hj
  have h₁ : D.d ((a i).val * x * (b i).val) ((a i).val * x * (b j).val) < ε / 2 := by
    rw [mul_assoc, mul_assoc]
    exact (hL _ (a i).property _ _).trans_lt (hv' i hi.2 j hj.2)
  have h₂ : D.d ((a i).val * x * (b j).val) ((a j).val * x * (b j).val) < ε / 2 :=
    (hR _ (b j).property _ _).trans_lt (hu' i hi.1 j hj.1)
  exact (D.tri _ _ _).trans_lt ((add_lt_add h₁ h₂).trans_eq (add_halves _))

end

end TopologyByExample.OpenProblems.Resolved.PPCompletion
