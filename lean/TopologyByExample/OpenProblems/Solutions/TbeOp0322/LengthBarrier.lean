/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.LengthPrice

/-!
# A positive lower bound for words leaving a neighborhood

Following the escape estimates in Tao, *Hilbert's Fifth Problem and Related Topics*,
§1.5, add a small constant to the prices of all letters and normalize by the
infimal cost of escape. The weighted trapping estimate would then keep a near
minimizer inside the original neighborhood for too many powers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

namespace NssLength

variable {G : Type} [Group G] {U W : Set G}

omit [Group G] in
private theorem raise_cost (f : G → ℝ) (l : List G) {r : ℝ} (hl : (l.map f).sum < r) :
    ∃ ε : ℝ, 0 < ε ∧ (l.map (fun x ↦ f x + ε)).sum < r := by
  let a := (l.map f).sum
  have hz : 0 < r - a := sub_pos.mpr hl
  refine ⟨(r - a) / (l.length + 1), by positivity, ?_⟩
  rw [List.sum_map_add, List.map_const', List.sum_replicate, nsmul_eq_mul]
  have h : 0 < (r - a) / (l.length + 1) := by positivity
  have he := (div_mul_cancel₀ (r - a) (show (l.length : ℝ) + 1 ≠ 0 by positivity))
  change a + _ < r
  linarith

private theorem normalize (hW : 1 ∈ W) {f : G → ℝ} (hf : ∀ x, 0 ≤ f x)
    {r : ℝ} (l : List G) (hl : (l.map f).sum < r) (hw : l.prod ∉ W) :
    ∃ ε d : ℝ, 0 < ε ∧ 0 < d ∧ d < r ∧
      (∀ p : List G, (p.map (fun x ↦ (f x + ε) / d)).sum < 1 → p.prod ∈ W) ∧
      (∃ p : List G, (p.map (fun x ↦ (f x + ε) / d)).sum < 2 ∧ p.prod ∉ W) := by
  obtain ⟨ε, hε, he⟩ := raise_cost f l hl
  let c := fun x ↦ f x + ε
  let S : Set ℝ := {s | ∃ p : List G, p.prod ∉ W ∧ (p.map c).sum = s}
  have hs : (l.map c).sum ∈ S := ⟨l, hw, rfl⟩
  have hn : S.Nonempty := ⟨_, hs⟩
  have hb : ε ∈ lowerBounds S := by
    rintro _ ⟨_ | ⟨x, p⟩, hp, rfl⟩
    · exact (hp hW).elim
    rw [List.map_cons, List.sum_cons]
    refine le_add_of_le_of_nonneg (le_add_of_nonneg_left (hf x)) (List.sum_nonneg ?_)
    intro a ha
    obtain ⟨y, _, rfl⟩ := List.mem_map.mp ha
    exact add_nonneg (hf y) hε.le
  let d := sInf S
  have hd : 0 < d := hε.trans_le (le_csInf hn fun _ ha ↦ hb ha)
  have hb' : BddBelow S := ⟨ε, hb⟩
  have eq (p : List G) : (p.map (fun x ↦ (f x + ε) / d)).sum = (p.map c).sum / d :=
    by simp only [c, div_eq_mul_inv, List.sum_map_mul_right]
  refine ⟨ε, d, hε, hd, (csInf_le hb' hs).trans_lt he, ?_, ?_⟩
  · intro p hp
    rw [eq, div_lt_iff₀ hd, one_mul] at hp
    exact by_contra fun h ↦ hp.not_ge (csInf_le hb' ⟨p, h, rfl⟩)
  · obtain ⟨_, ⟨p, hp, rfl⟩, ha⟩ := exists_lt_of_csInf_lt hn
      (show d < 2 * d by linarith)
    exact ⟨p, by rwa [eq, div_lt_iff₀ hd], hp⟩

variable [TopologicalSpace G]

/-- The word norm of the prices detects a fixed identity neighborhood. -/
theorem barrier (hw : Weighted G) (hU : 1 ∈ U) (hs : U⁻¹ = U)
    (hd : Detect U) (hn : W ∈ 𝓝 1) (hc : IsCompact W) (hi : W⁻¹ = W) (ht : W ^ 5 ⊆ U) :
    ∃ r : ℝ, 0 < r ∧ ∀ x, wordNorm (price U) x < r → x ∈ W := by
  obtain ⟨n, hn', hnW⟩ := hd W hn
  obtain ⟨k, V, hk, hv, trap⟩ := hw W hc hn hi (2 * n) (by omega)
  obtain ⟨b, hb, hbV⟩ := hd V hv
  refine ⟨1 / ((b : ℝ) * k), by positivity, fun x hx ↦ ?_⟩
  by_contra he
  obtain ⟨l, rfl, hl⟩ := exists_list_of_wordNorm_lt hx
  obtain ⟨ε, d, hε, hp, hd', hfirst, p, hcost, hesc⟩ :=
    normalize (mem_of_mem_nhds hn) (nonneg hU) l hl he
  let c := fun x ↦ (price U x + ε) / d
  have hpos (x) : 0 < c x := div_pos (add_pos_of_nonneg_of_pos (nonneg hU x) hε) hp
  have hinv (x) : c x⁻¹ = c x := by simp only [c, inv hs]
  have hpowers (x : G) (j : ℕ) (hj : j * c x ≤ k) : x ^ j ∈ V := by
    apply hbV
    intro i hi
    rw [← pow_mul]
    apply pow_mem hU
    have hle : (j : ℝ) * price U x ≤ k * d := by
      apply le_trans (mul_le_mul_of_nonneg_left
        (le_add_of_nonneg_right hε.le) (Nat.cast_nonneg j))
      rw [← div_le_iff₀ hp, mul_div_assoc]
      exact hj
    calc
      ((↑(j * i) : ℝ) * price U x) = i * ((j : ℝ) * price U x) := by push_cast; ring
      _ ≤ b * ((k : ℝ) * d) := mul_le_mul (by exact_mod_cast hi) hle
        (mul_nonneg (Nat.cast_nonneg _) (nonneg hU _)) (by positivity)
      _ < 1 := by
        rw [← mul_assoc]
        exact (lt_div_iff₀' (by positivity : 0 < (b : ℝ) * k)).mp hd'
  apply hesc
  apply hnW
  intro j hj
  have hdub : ((List.replicate j p).flatten.map c).sum ≤ (↑(2 * n) : ℝ) := by
    rw [List.map_flatten, List.map_replicate, List.sum_flatten, List.map_replicate,
      List.sum_replicate, nsmul_eq_mul]
    calc
      _ ≤ j * (2 : ℝ) := mul_le_mul_of_nonneg_left hcost.le (Nat.cast_nonneg _)
      _ ≤ (↑(2 * n) : ℝ) := by push_cast; linarith [(Nat.cast_le (α := ℝ)).mpr hj]
  have hh := ht (trap c hpos hinv hfirst hpowers _ hdub)
  rwa [List.prod_flatten, List.map_replicate, List.prod_replicate] at hh

end NssLength

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
