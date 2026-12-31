/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfilePlankBase
import Mathlib.Tactic

/-!
# Bounded sets miss the jump at the top

The ordinary points of a bounded set use only finitely many values of
each coordinate. Otherwise countably many witnesses lie below a common
countable ordinal. Reading the coordinate below that bound and putting
zero elsewhere contradicts boundedness.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BoundedPlank


open _root_.OnePoint QagtPartQ1

private noncomputable def test (a : OmegaOne) (i : I) (x : X) : ℝ :=
  if height x ≤ ↑a then (base x i).elim 0 Nat.cast else 0

private theorem testCont (a : OmegaOne) (i : I) : Continuous (test a i) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  rcases points x with ⟨u,rfl⟩ | ⟨y,rfl⟩
  · apply lowEmb.continuousAt_iff.mp
    have he : test a i ∘ low = (Prod.snd ⁻¹' Iic a : Set (S × OmegaOne)).indicator
        (fun z => (z.1 i : ℝ)) := by
      funext z
      change (if (↑z.2 : WithTop OmegaOne) ≤ ↑a then (OnePoint.some (z.1 i)).elim
        0 Nat.cast else 0) = _
      simp only [WithTop.coe_le_coe]
      by_cases h : z.2 ≤ a
      · rw [indicator_of_mem (show z ∈ Prod.snd ⁻¹' Iic a from h),ite_eq_left h]
        rfl
      rw [indicator_of_notMem (show z ∉ Prod.snd ⁻¹' Iic a from h),ite_eq_right h]
    rw [he]
    have hc : IsClopen (Iic a) := ⟨isClosed_Iic,OmegaOne.isOpen_Iic _⟩
    exact ((hc.preimage continuous_snd).continuous_indicator
      ((continuous_of_discreteTopology (f := (Nat.cast : ℕ → ℝ))).comp
        ((continuous_apply i).comp continuous_fst))).continuousAt
  have hh : ∀ᶠ x in 𝓝 (high y), (a : WithTop OmegaOne) < height x :=
    (heightCont.tendsto _).eventually_const_lt (WithTop.coe_lt_top _)
  apply (continuousAt_const (y := (0:ℝ))).congr_of_eventuallyEq
  filter_upwards [hh] with x hx
  simp [test,hx.not_ge]

private theorem coordBound {B : Set X} (hb : IsBoundedSubset B) (i : I) :
    ∃ N : ℕ, ∀ u : S × OmegaOne, low u ∈ B → u.1 i ≤ N := by
  by_contra! hn
  choose u hu h using hn
  obtain ⟨a,ha⟩ := OmegaOne.bddAbove_of_countable (countable_range (fun n => (u n).2))
  obtain ⟨M,hM⟩ := hb ⟨test a i, testCont _ _⟩
  obtain ⟨n,hn⟩ := exists_nat_gt M
  have hk : |test a i (low (u n))| ≤ M := hM _ (hu n)
  have hh : height (low (u n)) ≤ (a : WithTop OmegaOne) :=
    WithTop.coe_le_coe.mpr (ha (mem_range_self n))
  rw [test,ite_eq_left hh] at hk
  change |((u n).1 i : ℝ)| ≤ M at hk
  exact (hn.trans (by exact_mod_cast h n : (n : ℝ) < (u n).1 i)).not_ge
    ((le_abs_self _).trans hk)

private theorem clopen {B : Set X} (hb : IsBoundedSubset B) :
    IsClopen ((Subtype.val : B → X) ⁻¹' range low) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_),
    lowEmb.isOpen_range.preimage continuous_subtypeVal⟩
  rintro ⟨x,hx⟩ hx'
  obtain ⟨y,rfl⟩ := (points x).resolve_left hx'
  obtain ⟨i,hi⟩ := y.property
  obtain ⟨N,hN⟩ := coordBound hb i
  let A := OnePoint.some '' Iic N
  have ho : IsOpen Aᶜ := ((finite_Iic N).image _).isClosed.isOpen_compl
  have h : y.val i ∉ A := by
    rw [hi]
    rintro ⟨n,_,hn⟩
    exact OnePoint.coe_ne_infty n hn
  have hc : Continuous (fun z : B => base z.val i) :=
    (continuous_apply _).comp (baseCont.comp continuous_subtypeVal)
  filter_upwards [(hc.tendsto ⟨high y,hx⟩).eventually (ho.mem_nhds h)] with z hz hxz
  obtain ⟨u,hu⟩ := hxz
  apply hz
  rw [← hu]
  exact ⟨_,hN u (hu.symm ▸ z.property),rfl⟩

/-- The indicator of the ordinary levels witnesses failure of the
bounded restriction test for continuity. -/
public theorem notBr : ¬ IsBrSpace X := by
  classical
  intro h
  let f := (range low).indicator (fun _ => (1 : ℝ))
  have hf := h.2 f fun B hb => (clopen hb).continuous_indicator continuous_const
  have he : f = (fun _ => 1) := lowDense.equalizer hf continuous_const
    (funext fun u => indicator_of_mem (mem_range_self (f := low) u) (fun _ => (1:ℝ)))
  let y : Y := ⟨fun _ => ∞,fun _ => false,rfl⟩
  have hy : high y ∉ range low := (lowAt _).not.mpr (lt_irrefl _)
  exact zero_ne_one ((indicator_of_notMem hy (fun _ => (1:ℝ))).symm.trans
    (congrFun he (high y)))

end TopologyByExample.OpenProblems.Resolved.BoundedPlank
