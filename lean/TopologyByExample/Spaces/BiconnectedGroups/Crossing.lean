/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Recursion
import Mathlib.Tactic.Linarith

/-!
# Parallel segments through a cut in a power of the plane

For each essential coordinate an open family of parallel nonhorizontal segments
passes from one side of the cut to the other in that coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

private theorem tilted (C : Cut Coordinate (ℝ × ℝ)) (i : Coordinate)
    (hi : i ∈ C.essential) :
    ∃ x ∈ C.left, ∃ y ∈ C.right, (x i).2 ≠ (y i).2 ∧ ∀ j, j ≠ i → x j = y j := by
  classical
  obtain ⟨x, hx, y, hy, he⟩ := hi
  by_cases hn : (x i).2 = (y i).2
  · let g (t : ℝ) (j : Coordinate) := if j = i then ((x i).1, t) else x j
    have hgc : Continuous g := by
      apply continuous_pi
      intro j
      by_cases hji : j = i
      · simp only [g, hji, ↓reduceIte]
        exact continuous_const.prodMk continuous_id
      · simp [g, hji, continuous_const]
    have hg : g (x i).2 = x := by
      ext j <;> by_cases hji : j = i <;> simp [g, hji]
    obtain ⟨a, b, ⟨ha, hb⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
      (hgc.continuousAt.preimage_mem_nhds (C.left_open.mem_nhds (hg.symm ▸ hx)))
    obtain ⟨c, hc, hc'⟩ := exists_between ha
    exact ⟨g c, hsub ⟨hc, hc'.trans hb⟩, y, hy, by simp [g, ← hn, hc'.ne],
      fun j hj ↦ (show g c j = x j from ite_eq_right hj).trans (he j hj)⟩
  exact ⟨x, hx, y, hy, hn, he⟩

private theorem swap_essential {C : Cut Coordinate (ℝ × ℝ)} :
    C.swap.essential ⊆ C.essential := by
  rintro i ⟨x, hx, y, hy, he⟩
  exact ⟨y, hy, x, hx, fun j hj ↦ (he j hj).symm⟩

/-- An essential plane coordinate admits a family of nonhorizontal segments
crossing the cut, open in the transverse parameter and the other essential coordinates. -/
theorem crossing (C : Cut Coordinate (ℝ × ℝ)) (i : Coordinate) (hi : i ∈ C.essential) :
    ∃ (s a b : ℝ) (V : Set (ℝ × (↥(C.essential \ {i}) → ℝ × ℝ))),
      IsOpen V ∧ V.Nonempty ∧ ∀ z ∈ V, ∃ t ∈ Set.uIcc a b, ∀ x : Coordinate → ℝ × ℝ,
        x i = (z.1 + s * t, t) → (∀ j : ↥(C.essential \ {i}), x j.val = z.2 j) →
        x ∉ C.left ∧ x ∉ C.right := by
  classical
  obtain ⟨x, hx, y, hy, hne, hxy⟩ := tilted C i hi
  let J := C.essential \ {i}
  let a := (x i).2
  let b := (y i).2
  let s := ((x i).1 - (y i).1) / (a - b)
  let k := (x i).1 - s * a
  let z₀ : ℝ × (J → ℝ × ℝ) := (k, fun j ↦ x j)
  let g (v : (ℝ × ℝ) × (J → ℝ × ℝ)) (j : Coordinate) :=
    if j = i then v.1 else if h : j ∈ J then v.2 ⟨j, h⟩ else x j
  have hgc : Continuous g := by
    apply continuous_pi
    intro j
    by_cases hj : j = i
    · simp only [g, hj, ↓reduceIte]
      exact continuous_fst
    by_cases h : j ∈ J
    · simp only [g, hj, h, ↓reduceIte]
      exact (continuous_apply (⟨j, h⟩ : J)).comp continuous_snd
    simp [g, hj, h, continuous_const]
  let line (t : ℝ) (z : ℝ × (J → ℝ × ℝ)) := g ((z.1 + s * t, t), z.2)
  have hc (t : ℝ) : Continuous (line t) :=
    hgc.comp (((continuous_fst.add continuous_const).prodMk continuous_const).prodMk
      continuous_snd)
  have hca : line a z₀ = x := by
    ext j <;> by_cases hji : j = i <;> by_cases hj : j ∈ J <;>
      simp [line, z₀, g, hji, hj, k, a]
  have hkb : k + s * b = (y i).1 := by
    have h : s * (a - b) = (x i).1 - (y i).1 :=
      div_mul_cancel₀ _ (sub_ne_zero.mpr hne)
    dsimp [k]
    rw [mul_sub] at h
    linarith only [h]
  have hcb : line b z₀ = y := by
    funext j
    by_cases hji : j = i
    · simp [line, z₀, g, hji, hkb, b]
    by_cases hj : j ∈ J <;> simp [line, z₀, g, hji, hj, hxy j hji]
  refine ⟨s, a, b, line a ⁻¹' C.left ∩ line b ⁻¹' C.right,
    (C.left_open.preimage (hc a)).inter (C.right_open.preimage (hc b)),
    ⟨z₀, show line a z₀ ∈ C.left from hca.symm ▸ hx,
      show line b z₀ ∈ C.right from hcb.symm ▸ hy⟩, ?_⟩
  rintro z ⟨ha, hb⟩
  have hline : Continuous fun t ↦ line t z :=
    hgc.comp (((continuous_const.add (continuous_const.mul continuous_id)).prodMk
      continuous_id).prodMk continuous_const)
  have hex : ∃ t ∈ Set.uIcc a b, line t z ∉ C.left ∧ line t z ∉ C.right := by
    by_contra! hn
    obtain ⟨t, _, h₁, h₂⟩ := isPreconnected_uIcc _
      _ (C.left_open.preimage hline) (C.right_open.preimage hline)
      (fun t ht ↦ or_iff_not_imp_left.mpr (hn t ht))
      ⟨a, left_mem_uIcc, ha⟩ ⟨b, right_mem_uIcc, hb⟩
    exact disjoint_left.mp C.disjoint h₁ h₂
  obtain ⟨t, ht, hl, hr⟩ := hex
  refine ⟨t, ht, fun w hwi hw ↦ ?_⟩
  have he : EqOn w (line t z) C.essential := by
    intro j hj
    by_cases hji : j = i
    · subst j
      simpa [line, g] using hwi
    have hJ : j ∈ J := ⟨hj, hji⟩
    simpa [line, g, hji, hJ] using hw ⟨j, hJ⟩
  exact ⟨fun h ↦ hl (C.left_mem h he), fun h ↦ hr (C.swap.left_mem h (he.mono swap_essential))⟩

end TopologyByExample.BiconnectedGroups
