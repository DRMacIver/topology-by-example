/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.OpenI0.Localization
public import TopologyByExample.Theorems.OpenI0.Correction

/-!
# Approximating on an arbitrary nonempty open set

Replace each term of a global approximation by a local approximation
of the corresponding character. Translation by a point of the open set
removes the need for the identity to belong to it.


This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section


variable {E : Set ℤ} {V U : Set Circle}

theorem Raw.localStep (h : Raw E) (hv : V ∈ 𝓝 (1 : Circle)) :
    ∃ C, Step (univ : Set E) V C := by
  obtain ⟨A, ha, hA⟩ := h.uniform
  obtain ⟨B, hb, hB⟩ := h.characters hv
  obtain ⟨ε, hε, he⟩ := exists_pos_mul_lt (by norm_num : 0 < (1 / 4 : ℝ)) A
  refine ⟨A * B, mul_nonneg ha hb, fun f hf ↦ ?_⟩
  obtain ⟨p, hp, hpe⟩ := hA f (fun n ↦ hf n (mem_univ _))
  choose Q hq hqm hqe using fun i ↦ hB (p.z i) ε hε
  refine ⟨Trig.combine p.c Q, Trig.inside_combine _ hq, ?_, fun n hn ↦ ?_⟩
  · exact (Trig.combine_bound p.c hqm).trans (mul_le_mul_of_nonneg_right hp hb)
  have hq' : ‖p.eval n.val - (Trig.combine p.c Q).eval n.val‖ ≤ 1 / 4 :=
    (Trig.combine_error p.c Q n.val (fun i ↦ wave (p.z i) n.val)
      (fun i ↦ hqe i n hn)).trans ((mul_le_mul_of_nonneg_right hp hε.le).trans he.le)
  exact (norm_sub_le_norm_sub_add_norm_sub _ _ _).trans
    ((add_le_add (hpe n) hq').trans (by norm_num))

theorem Raw.openStep (h : Raw E) (hu : IsOpen U) {w : Circle} (hw : w ∈ U) :
    ∃ C, Step (univ : Set E) U C := by
  let V := {z | w * z ∈ U}
  have hv : V ∈ 𝓝 (1 : Circle) :=
    (hu.preimage (continuous_const.mul continuous_id)).mem_nhds (by simpa using hw)
  obtain ⟨C, hc, hC⟩ := h.localStep hv
  refine ⟨C, hc, fun f hf ↦ ?_⟩
  let g (n : E) := f n / wave w n.val
  have hg (n : E) (hn : n ∈ (univ : Set E)) : ‖g n‖ ≤ 1 := by
    simpa only [g, norm_div, norm_wave, div_one] using hf n hn
  obtain ⟨p, hp, hm, he⟩ := hC g hg
  refine ⟨(Trig.atom w).mul p, fun i ↦ hp i.2, ?_, fun n hn ↦ ?_⟩
  · rw [Trig.mass_mul, Trig.mass_atom, one_mul]
    exact hm
  have ha : f n - wave w n.val * p.eval n.val = wave w n.val * (g n - p.eval n.val) := by
    rw [mul_sub]
    unfold g
    rw [mul_div_cancel₀ _ (wave_ne_zero _ _)]
  rw [Trig.eval_mul, Trig.eval_atom, ha, norm_mul, norm_wave, one_mul]
  exact he n hn

end
end TopologyByExample.OpenI0
