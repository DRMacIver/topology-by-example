/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.Deep1HomeoProjectiveCoLine

/-!
# Solution to TBE-OP-5050

Resolves `HomeomorphismGroupsRowMUA3x037BihomogeneousAndHomeomorphismFixedPointPropHFAFAC7` in the
affirmative using `RealProjectiveCoLine.RP2`, the real projective plane with the co-line topology.

* `RP2` is `T1` (hence `T0`), bihomogeneous (`RealProjectiveCoLine.bihomogeneous`), and has the
  homeomorphism fixed-point property (`RealProjectiveCoLine.hfpp`).
* `RP2` is not countable dense homogeneous: the parabola `D₂ = {[n : n² : 1] | n : ℕ}` is
  countable dense with no three distinct collinear points, while `D₁ = D₂ ∪ {[0:0:1], [1:0:1],
  [2:0:1]}` is countable dense and contains three distinct collinear points; every homeomorphism
  preserves projective lines (`RealProjectiveCoLine.isLine_image_homeo`).

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5050

open Set Function
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.RealProjectiveCoLine

/-- Points `[n : n² : 1]` along the standard parabola in `RP2`. -/
def parabPt (n : ℕ) : RP2 :=
  aff (n : ℝ) ((n : ℝ) ^ 2)

private theorem parabPt_injective : Injective parabPt := fun m n h ↦ by
  obtain ⟨c, _, hc⟩ := mkPt_eq_iff.1 h
  have h2 : (1 : ℝ) = c * 1 := by simpa [Pi.smul_apply] using congrFun hc 2
  have hc1 : c = 1 := by linarith
  subst hc1
  have h0 : (m : ℝ) = 1 * (n : ℝ) := by simpa [Pi.smul_apply] using congrFun hc 0
  exact Nat.cast_injective (by linarith : (m : ℝ) = (n : ℝ))

private theorem parabPt_not_collinear {m n k : ℕ} (hmn : m ≠ n) (hmk : m ≠ k) (hnk : n ≠ k)
    {L : Set RP2} (hL : IsLine L) (hm : parabPt m ∈ L) (hn : parabPt n ∈ L) :
    parabPt k ∉ L := by
  intro hk
  obtain ⟨a, ha, rfl⟩ := hL
  have hm' : a 0 * (m : ℝ) + a 1 * (m : ℝ) ^ 2 + a 2 = 0 := by
    have : dot3 a ![((m : ℝ)), (m : ℝ) ^ 2, 1] = 0 := hm
    simpa [dot3] using this
  have hn' : a 0 * (n : ℝ) + a 1 * (n : ℝ) ^ 2 + a 2 = 0 := by
    have : dot3 a ![((n : ℝ)), (n : ℝ) ^ 2, 1] = 0 := hn
    simpa [dot3] using this
  have hk' : a 0 * (k : ℝ) + a 1 * (k : ℝ) ^ 2 + a 2 = 0 := by
    have : dot3 a ![((k : ℝ)), (k : ℝ) ^ 2, 1] = 0 := hk
    simpa [dot3] using this
  have hmnr : (m : ℝ) - (n : ℝ) ≠ 0 := sub_ne_zero.2 (Nat.cast_injective.ne hmn)
  have hmkr : (m : ℝ) - (k : ℝ) ≠ 0 := sub_ne_zero.2 (Nat.cast_injective.ne hmk)
  have hnkr : (n : ℝ) - (k : ℝ) ≠ 0 := sub_ne_zero.2 (Nat.cast_injective.ne hnk)
  have h1 : ((m : ℝ) - (n : ℝ)) * (a 0 + a 1 * ((m : ℝ) + (n : ℝ))) = 0 := by
    linear_combination hm' - hn'
  have h2 : ((m : ℝ) - (k : ℝ)) * (a 0 + a 1 * ((m : ℝ) + (k : ℝ))) = 0 := by
    linear_combination hm' - hk'
  have h1' : a 0 + a 1 * ((m : ℝ) + (n : ℝ)) = 0 := (mul_eq_zero.1 h1).resolve_left hmnr
  have h2' : a 0 + a 1 * ((m : ℝ) + (k : ℝ)) = 0 := (mul_eq_zero.1 h2).resolve_left hmkr
  have h3 : a 1 * ((n : ℝ) - (k : ℝ)) = 0 := by linear_combination h1' - h2'
  have ha1 : a 1 = 0 := (mul_eq_zero.1 h3).resolve_right hnkr
  have ha0 : a 0 = 0 := by rw [ha1] at h1'; linarith
  have ha2 : a 2 = 0 := by rw [ha0, ha1] at hm'; linarith
  apply ha
  funext i
  fin_cases i <;> assumption

private theorem dense_range_parabPt : Dense (range parabPt) := by
  rw [dense_iff_inter_open]
  intro U hUo hUne
  have hFc : IsClosed Uᶜ := hUo.isClosed_compl
  have hFne : Uᶜ ≠ univ := by
    intro h
    obtain ⟨x, hx⟩ := hUne
    have : x ∈ Uᶜ := by rw [h]; trivial
    exact this hx
  obtain ⟨Ls, S, hLs, hL, hS, hUceq⟩ :=
    (isClosed_iff_isCoLineClosed.1 hFc).resolve_left hFne
  have hpre_line : ∀ L ∈ Ls, {n : ℕ | parabPt n ∈ L}.Finite := fun L hLLs ↦ by
    by_contra hinf
    have hInf : {n : ℕ | parabPt n ∈ L}.Infinite := hinf
    obtain ⟨m, hm⟩ := hInf.nonempty
    obtain ⟨n, hn, hnm⟩ := (hInf.sdiff (finite_singleton m)).nonempty
    obtain ⟨k, hk, hknm⟩ := (hInf.sdiff ((finite_singleton m).union (finite_singleton n))).nonempty
    have hmn : m ≠ n := fun h ↦ hnm (by simp [h])
    have hmk : m ≠ k := fun h ↦ hknm (by simp [h])
    have hnk : n ≠ k := fun h ↦ hknm (by simp [h])
    exact parabPt_not_collinear hmn hmk hnk (hL L hLLs) hm hn hk
  have hpre_all : {n : ℕ | parabPt n ∈ Uᶜ}.Finite := by
    have hsub : {n : ℕ | parabPt n ∈ Uᶜ} ⊆
        (⋃ L ∈ Ls, {n : ℕ | parabPt n ∈ L}) ∪ (parabPt ⁻¹' S) := by
      intro n hn
      rw [hUceq] at hn
      rcases hn with hL' | hS'
      · obtain ⟨L, hLLs, hnL⟩ := mem_iUnion₂.1 hL'
        exact Or.inl (mem_iUnion₂.2 ⟨L, hLLs, hnL⟩)
      · exact Or.inr hS'
    exact ((hLs.biUnion hpre_line).union (hS.preimage parabPt_injective.injOn)).subset hsub
  obtain ⟨n, hn⟩ := (infinite_univ.sdiff hpre_all).nonempty
  have hnU : parabPt n ∈ U := by
    by_contra hnot
    exact hn.2 hnot
  exact ⟨parabPt n, hnU, n, rfl⟩

/-- `RealProjectiveCoLine.RP2` is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace RP2 := by
  intro hcdh
  let D2 : Set RP2 := range parabPt
  let p0 : RP2 := aff 0 0
  let p1 : RP2 := aff 1 0
  let p2 : RP2 := aff 2 0
  let D1 : Set RP2 := insert p0 (insert p1 (insert p2 D2))
  have hD2c : D2.Countable := countable_range _
  have hD2d : Dense D2 := dense_range_parabPt
  have hD1c : D1.Countable := ((hD2c.insert p2).insert p1).insert p0
  have hD1d : Dense D1 := hD2d.mono fun x hx ↦ Or.inr (Or.inr (Or.inr hx))
  obtain ⟨h, hh⟩ := hcdh.out D1 D2 hD1c hD1d hD2c hD2d
  let L0 : Set RP2 := lineSet ![0, 1, 0]
  have hL0 : IsLine L0 := ⟨![0, 1, 0], fun h' ↦ by
    have := congrFun h' 1; norm_num at this, rfl⟩
  have hL' : IsLine (h '' L0) := isLine_image_homeo h hL0
  have hp0L : p0 ∈ L0 := by change dot3 ![0, 1, 0] ![0, 0, 1] = 0; simp [dot3]
  have hp1L : p1 ∈ L0 := by change dot3 ![0, 1, 0] ![1, 0, 1] = 0; simp [dot3]
  have hp2L : p2 ∈ L0 := by change dot3 ![0, 1, 0] ![2, 0, 1] = 0; simp [dot3]
  have hp0_mem : h p0 ∈ D2 := hh ▸ ⟨p0, mem_insert p0 _, rfl⟩
  have hp1_mem : h p1 ∈ D2 := hh ▸ ⟨p1, mem_insert_of_mem _ (mem_insert p1 _), rfl⟩
  have hp2_mem : h p2 ∈ D2 :=
    hh ▸ ⟨p2, mem_insert_of_mem _ (mem_insert_of_mem _ (mem_insert p2 _)), rfl⟩
  obtain ⟨m, hm⟩ := hp0_mem
  obtain ⟨n, hn⟩ := hp1_mem
  obtain ⟨k, hk⟩ := hp2_mem
  have haff_ne : ∀ x y : ℝ, x ≠ y → aff x 0 ≠ aff y 0 := fun x y hxy heq ↦ by
    obtain ⟨c, _, hc⟩ := mkPt_eq_iff.1 heq
    have h2 : (1 : ℝ) = c * 1 := by simpa [Pi.smul_apply] using congrFun hc 2
    have hc1 : c = 1 := by linarith
    subst hc1
    have h0 : x = 1 * y := by simpa [Pi.smul_apply] using congrFun hc 0
    exact hxy (by linarith)
  have hmn : m ≠ n := fun h' ↦ haff_ne 0 1 (by norm_num) (h.injective (by rw [← hm, ← hn, h']))
  have hmk : m ≠ k := fun h' ↦ haff_ne 0 2 (by norm_num) (h.injective (by rw [← hm, ← hk, h']))
  have hnk : n ≠ k := fun h' ↦ haff_ne 1 2 (by norm_num) (h.injective (by rw [← hn, ← hk, h']))
  exact parabPt_not_collinear hmn hmk hnk hL' (hm ▸ ⟨p0, hp0L, rfl⟩)
    (hn ▸ ⟨p1, hp1L, rfl⟩) (hk ▸ ⟨p2, hp2L, rfl⟩)

/-- TBE-OP-5050 holds: `RealProjectiveCoLine.RP2` is a `T0`, bihomogeneous space with the
homeomorphism fixed-point property that is not countable dense homogeneous. -/
theorem proved :
    HomeomorphismGroupsRowMUA3x037BihomogeneousAndHomeomorphismFixedPointPropHFAFAC7 :=
  ⟨RP2, inferInstance, bihomogeneous, not_cdh, hfpp, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5050
