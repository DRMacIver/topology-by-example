/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Uniform

/-!
# Paired contractions on a transitive sphere

Unless the norm comes from an inner product, paired contractions for
a positive power of the norm act isometrically on each other's ranges.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {p : ℝ} {T S : E →ₗ[ℝ] E}

private theorem shrink (ht : SphereTransitive E) (h : Paired (energy p) T S)
    (hs : ∀ u, ‖S u‖ ≤ ‖u‖) (v : E) (hv : 0 < ‖T v‖) (x y z : E) :
    ∃ a b c : E, ‖a‖ ≤ ‖x‖ ∧ ‖b‖ ≤ ‖y‖ ∧
      ‖c‖ = ‖z‖ * (‖S (T v)‖ / ‖T v‖) ∧
      third (energy p) a b c = third (energy p) x y z := by
  let r := ‖z‖ / ‖T v‖
  have hr : 0 ≤ r := by unfold r; positivity
  have he : ‖z‖ = ‖T (r • v)‖ := by
    rw [map_smul, norm_smul, Real.norm_of_nonneg hr, div_mul_cancel₀ _ hv.ne']
  obtain ⟨g, hg⟩ := ht.move he
  refine ⟨S (g x), S (g y), S (T (r • v)), (hs _).trans_eq (g.norm_map _),
    (hs _).trans_eq (g.norm_map _), ?_, ?_⟩
  · rw [map_smul, map_smul, norm_smul, Real.norm_of_nonneg hr]
    unfold r
    ring
  · rw [← h.third_eq, ← hg, third_isometry]

/-- A strict contraction in the range of the other operator would allow
any third difference to persist unchanged down to arbitrarily small scales. -/
theorem Paired.norm_on_range (h : Paired (energy p) T S) (hp : 0 < p)
    (ht : SphereTransitive E) (he : ¬ InnerProductSpaceable E)
    (hs : ∀ u, ‖S u‖ ≤ ‖u‖) (v : E) : ‖S (T v)‖ = ‖T v‖ := by
  by_contra hne
  have hlt := lt_of_le_of_ne (hs (T v)) hne
  have hv := (norm_nonneg _).trans_lt hlt
  let q := ‖S (T v)‖ / ‖T v‖
  have hq : q < 1 := (div_lt_one hv).mpr hlt
  have hq₀ : 0 ≤ q := div_nonneg (norm_nonneg _) hv.le
  apply he
  apply innerProductSpaceable_of_third hp
  intro x y z
  by_contra hn
  obtain ⟨δ, hδ, hc⟩ := small_third (E := E) hp
    ((norm_nonneg x).trans (le_max_left _ ‖y‖)) (abs_pos.mpr hn)
  have aux (n : ℕ) : ∃ a b c : E, ‖a‖ ≤ ‖x‖ ∧ ‖b‖ ≤ ‖y‖ ∧ ‖c‖ = ‖z‖ * q ^ n ∧
      third (energy p) a b c = third (energy p) x y z := by
    induction n with
    | zero => exact ⟨x, y, z, le_rfl, le_rfl, by simp, rfl⟩
    | succ n ih =>
      obtain ⟨a, b, c, ha, hb, hc, he⟩ := ih
      obtain ⟨a', b', c', ha', hb', hc', he'⟩ := shrink ht h hs v hv a b c
      exact ⟨a', b', c', ha'.trans ha, hb'.trans hb,
        hc'.trans (by rw [hc, pow_succ, ← mul_assoc]), he'.trans he⟩
  have hlim : Tendsto (fun n : ℕ ↦ ‖z‖ * q ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hq₀ hq).const_mul ‖z‖
  obtain ⟨n, hn⟩ := (hlim.eventually (gt_mem_nhds hδ)).exists
  obtain ⟨a, b, c, ha, hb, hcn, heq⟩ := aux n
  exact (hc a b c (ha.trans (le_max_left _ _)) (hb.trans (le_max_right _ _))
    (hcn.trans_lt hn)).ne (congrArg abs heq)

end TopologyByExample.Banach.Rotation
