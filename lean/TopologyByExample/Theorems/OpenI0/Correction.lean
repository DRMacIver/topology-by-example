/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.OpenI0.Baire
public import TopologyByExample.Theorems.OpenI0.Approximation
import Mathlib.Tactic.Linarith

/-!
# A uniform mass bound for global approximation

Correcting the finite set on which a product neighbourhood imposes
constraints costs only a bounded amount. Use fixed approximations of
the singleton indicators and take a linear combination of them.


This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section


variable {E : Set ℤ}

theorem Raw.correction (h : Raw E) (F : Finset E) :
    ∃ C ≥ (0 : ℝ), ∀ f : E → ℂ, (∀ n, ‖f n‖ ≤ 2) → (∀ n ∉ F, f n = 0) →
      ∃ p : Trig, p.mass ≤ C ∧ ∀ n : E, ‖f n - p.eval n.val‖ ≤ 1 / 8 := by
  classical
  obtain ⟨ε, hε, hδ⟩ := exists_pos_mul_lt (by norm_num : 0 < (1 / 8 : ℝ))
    (Fintype.card F * 2 : ℝ)
  let b (i : F) (n : E) : ℂ := if i.val = n then 1 else 0
  have aux (i : F) : ∃ p : Trig, ∀ n : E, ‖b i n - p.eval n.val‖ ≤ ε := by
    obtain ⟨m, c, z, he⟩ := h (b i) (fun n ↦ by unfold b; split <;> simp) ε hε
    exact ⟨tuple c z, he⟩
  choose P hP using aux
  refine ⟨∑ i, 2 * (P i).mass, Finset.sum_nonneg fun i _ ↦
    mul_nonneg zero_le_two (P i).mass_nonneg, fun f hf hF ↦ ?_⟩
  let a (i : F) := f i.val
  refine ⟨Trig.combine a P, ?_, fun n ↦ ?_⟩
  · rw [Trig.mass_combine]
    exact Finset.sum_le_sum fun i _ ↦
      mul_le_mul_of_nonneg_right (hf _) (P i).mass_nonneg
  have ha : ∑ i, ‖a i‖ ≤ Fintype.card F * (2 : ℝ) := by
    simpa using Finset.sum_le_sum (s := Finset.univ) (fun i _ ↦ show ‖a i‖ ≤ 2 from hf _)
  have he : ∑ i, a i * b i n = f n := by
    by_cases hn : n ∈ F
    · rw [Finset.sum_eq_single (⟨n, hn⟩ : F)]
      · simp [a, b]
      · intro i _ hi
        have hne : i.val ≠ n := fun e ↦ hi (Subtype.ext e)
        simp [b, hne]
      · simp
    · rw [hF n hn]
      exact Finset.sum_eq_zero fun i _ ↦ by
        have hne : i.val ≠ n := fun e ↦ hn (e ▸ i.property)
        simp [b, hne]
  rw [← he]
  exact (Trig.combine_error _ _ _ _ (fun i ↦ hP i n)).trans
    ((mul_le_mul_of_nonneg_right ha hε.le).trans hδ.le)

theorem Raw.uniform (h : Raw E) :
    ∃ C ≥ (0 : ℝ), ∀ f : E → ℂ, (∀ n, ‖f n‖ ≤ 1) →
      ∃ p : Trig, p.mass ≤ C ∧ ∀ n : E, ‖f n - p.eval n.val‖ ≤ 1 / 4 := by
  classical
  obtain ⟨m, K, hk, hi⟩ := h.interior
  obtain ⟨F, g, hg⟩ := finite_coordinates hi
  obtain ⟨D, hd, hD⟩ := h.correction F
  refine ⟨m * K + D, by positivity, fun f hf ↦ ?_⟩
  let u (n : E) : Disk := if n ∈ F then g n else ⟨f n, disk_mem (hf n)⟩
  obtain ⟨c, hc, z, -, he⟩ := hg u (fun n hn ↦ ite_eq_left hn)
  have hu (n : E) : ‖f n - (u n).val‖ ≤ 2 :=
    (norm_sub_le _ _).trans (by linarith [hf n, norm_of_disk (u n)])
  obtain ⟨p, hp, hpe⟩ := hD (fun n ↦ f n - (u n).val) hu (fun n hn ↦ by simp [u, hn])
  refine ⟨(tuple c z).append p, ?_, fun n ↦ ?_⟩
  · rw [Trig.mass_append]
    exact add_le_add (tuple_mass _ hc) hp
  rw [Trig.eval_append]
  have ha : f n - ((tuple c z).eval n.val + p.eval n.val) =
      ((u n).val - (tuple c z).eval n.val) + (f n - (u n).val - p.eval n.val) := by ring
  rw [ha]
  exact (norm_add_le _ _).trans ((add_le_add (he n) (hpe n)).trans (by norm_num))

end
end TopologyByExample.OpenI0
