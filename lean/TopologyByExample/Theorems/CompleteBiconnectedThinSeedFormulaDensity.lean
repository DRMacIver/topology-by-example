/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedFormulaRows
public import Mathlib.Topology.Order.IntermediateValue

/-!
# Vertical density of the completed rows

The completed transformation covers every vertical line by a connectedness
argument applied to its two semicontinuous envelopes. Dense input levels then
meet every open output interval, provided all singular input levels are retained.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.Conj5ThinSeed

variable {ι : Type*}

/-- Every output height belongs to a completed vertical interval. -/
theorem exists_completed_preimage (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (x y : ℝ) :
    ∃ t, lowerHeight z a (x, t) ≤ y ∧ y ≤ upperHeight z a (x, t) := by
  let L : ℝ → ℝ := fun t ↦ lowerHeight z a (x, t)
  let U : ℝ → ℝ := fun t ↦ upperHeight z a (x, t)
  have hL : LowerSemicontinuous L :=
    (lowerSemicontinuous_lowerHeight z ha hs).comp (continuous_const.prodMk continuous_id)
  have hU : UpperSemicontinuous U :=
    (upperSemicontinuous_upperHeight z ha hs).comp (continuous_const.prodMk continuous_id)
  have hcover : (univ : Set ℝ) ⊆ {t | L t ≤ y} ∪ {t | y ≤ U t} := by
    intro t _
    rcases le_total (L t) y with h | h
    · exact Or.inl h
    · exact Or.inr (h.trans (lowerHeight_le_upperHeight z ha hs (x, t)))
  have hleft : (univ ∩ {t | L t ≤ y}).Nonempty := by
    refine ⟨y - ∑' j, a j, mem_univ _, ?_⟩
    have h := (abs_le.mp (lowerHeight_displacement z ha hs (x, y - ∑' j, a j))).2
    dsimp [L]
    linarith
  have hright : (univ ∩ {t | y ≤ U t}).Nonempty := by
    refine ⟨y + ∑' j, a j, mem_univ _, ?_⟩
    have h := (abs_le.mp (upperHeight_displacement z ha hs (x, y + ∑' j, a j))).1
    dsimp [U]
    linarith
  obtain ⟨t, _, ht⟩ := isPreconnected_closed_iff.mp isPreconnected_univ
    {t | L t ≤ y} {t | y ≤ U t} (hL.isClosed_preimage y)
      (hU.isClosed_preimage y) hcover hleft hright
  exact ⟨t, ht⟩

/-- Dense row input levels meet every open vertical output interval. -/
theorem completed_vertical_dense (z : ι → ℝ × ℝ) {a : ι → ℝ}
    (ha : ∀ j, 0 ≤ a j) (hs : Summable a) (x : ℝ)
    (q : ℕ → ℝ) (hq : DenseRange q)
    (hcenters : ∀ j, (z j).1 = x → (z j).2 ∈ range q)
    {l u : ℝ} (hlu : l < u) :
    ∃ n t, t ∈ Ioo l u ∧ lowerHeight z a (x, q n) ≤ t ∧
      t ≤ upperHeight z a (x, q n) := by
  obtain ⟨y, hly, hyu⟩ := exists_between hlu
  obtain ⟨t, htL, htU⟩ := exists_completed_preimage z ha hs x y
  by_cases hsing : ∃ j, (x, t) = z j
  · obtain ⟨j, hj⟩ := hsing
    obtain ⟨n, hn⟩ := hcenters j (congrArg Prod.fst hj).symm
    have htn : t = q n := (congrArg Prod.snd hj).trans hn.symm
    exact ⟨n, y, ⟨hly, hyu⟩, htn ▸ htL, htn ▸ htU⟩
  · push Not at hsing
    have hEq := (lowerHeight_eq_of_ne z a hsing).trans
      (upperHeight_eq_of_ne z a hsing).symm
    have hty : lowerHeight z a (x, t) = y := le_antisymm htL (hEq ▸ htU)
    have hc : ContinuousAt (fun s : ℝ ↦ lowerHeight z a (x, s)) t :=
      (continuousAt_lowerHeight z ha hs (fun j ↦ Or.inr (hsing j))).comp
        (continuous_const.prodMk continuous_id).continuousAt
    have hmem : {s | lowerHeight z a (x, s) ∈ Ioo l u} ∈ 𝓝 t :=
      hc.preimage_mem_nhds (isOpen_Ioo.mem_nhds (hty ▸ ⟨hly, hyu⟩))
    obtain ⟨s, ⟨n, rfl⟩, hsn⟩ := hq.inter_nhds_nonempty hmem
    exact ⟨n, lowerHeight z a (x, q n), hsn, le_rfl,
      lowerHeight_le_upperHeight z ha hs (x, q n)⟩

end TopologyByExample.Conj5ThinSeed
