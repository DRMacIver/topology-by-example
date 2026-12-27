/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Tips
public import TopologyByExample.Spaces.GateRigid.Rigidity
public import TopologyByExample.Theorems.UnstablePoint
import Mathlib.Topology.Piecewise
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# An instantaneous push must pass through the gates

Restrict the homotopy to the lower tips. A relatively clopen locus off
the trunk retains the initial parameter by rigidity. Follow the height
there, using height one elsewhere. All tips with sufficiently large
first parameter end outside the locus.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Gate

open scoped unitInterval NNReal

open GateSpace GateRigid UnstablePoint

/-- The gate space built from the rigid parameter projection. -/
abbrev Model := X projection

private theorem away {f : Model → Model} (hc : Continuous f)
    (hn : f (apex projection) ≠ apex projection) :
    ∃ R : ℝ≥0, 1 < R ∧ ∀ b, R ≤ projection b 0 →
      1 / (1 + (R : ℝ)) < radius (f (tip projection b)) := by
  let d := radius (f (apex projection)) / 2
  have hd : 0 < d := half_pos ((radius_pos_iff _).mpr hn)
  obtain ⟨δ, hδ, hh⟩ := nhds_apex projection
    (((continuous_radius projection).comp hc).continuousAt.preimage_mem_nhds
      (Ioi_mem_nhds (show d < radius (f (apex projection)) from
        half_lt_self ((radius_pos_iff _).mpr hn))))
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min hδ hd)
  let R := (n : ℝ≥0) + 2
  have hr : 1 < R := one_lt_two.trans_le (le_add_of_nonneg_left (by positivity))
  have he : (n : ℝ) + 1 ≤ 1 + (R : ℝ) := by
    simp only [R, NNReal.coe_add, NNReal.coe_natCast, NNReal.coe_ofNat]
    linarith
  refine ⟨R, hr, fun b hb ↦ ?_⟩
  have hv : 1 / (1 + (R : ℝ)) < min δ d :=
    (one_div_le_one_div_of_le (by positivity) he).trans_lt hn
  refine (lt_of_lt_of_le hv (min_le_right _ _)).trans (hh (tip projection b) ?_)
  rw [radius_tip]
  exact (one_div_le_one_div_of_le (by positivity)
    (add_le_add_right (NNReal.coe_le_coe.mpr hb) _)).trans_lt
    (hv.trans_le (min_le_left _ _))


private def lower : Set Model := {x | x ≠ apex projection ∧ height x < 1}

private theorem isOpen_lower : IsOpen lower := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  exact inter_mem (isClosed_singleton.isOpen_compl.mem_nhds hx.1)
    ((continuousAt_height hx.1).preimage_mem_nhds (Iio_mem_nhds hx.2))

private def forgetHeight : C(lower, B) where
  toFun := fun x ↦ base x.val
  continuous_toFun := continuous_iff_continuousAt.mpr fun x ↦
    (continuousAt_base x.property.1 x.property.2).comp continuous_subtypeVal.continuousAt

private theorem adjust_height (P : C(Parameters × I, Model))
    (hp : ∀ w, P w ≠ apex projection) (W : Set (Parameters × I)) (hw : IsOpen W)
    (hc : IsClosed ({w | P w ∈ lower}ᶜ ∪ W)) :
    ∃ z : C(Parameters × I, ℝ), (∀ w ∈ W, z w = height (P w)) ∧ ∀ w ∉ W, z w = 1 := by
  classical
  have hh : Continuous (height ∘ P) := continuous_iff_continuousAt.mpr
    fun w ↦ (continuousAt_height (hp w)).comp P.continuous.continuousAt
  have he (w) (h : w ∈ frontier W) : height (P w) = 1 := by
    have h' := closure_minimal (subset_union_right (s := {w | P w ∈ lower}ᶜ)) hc h.1
    have h₀ : w ∉ W := by simpa [hw.interior_eq] using h.2
    have hn : P w ∉ lower := h'.resolve_right h₀
    exact le_antisymm (height_mem _).2 (le_of_not_gt fun h₁ ↦ hn ⟨hp w, h₁⟩)
  exact ⟨⟨W.piecewise (height ∘ P) (fun _ ↦ 1), hh.piecewise he continuous_const⟩,
    fun _ h ↦ piecewise_eq_of_mem _ (height ∘ P) (fun _ ↦ 1) h,
    fun _ h ↦ piecewise_eq_of_notMem _ (height ∘ P) (fun _ ↦ 1) h⟩

/-- An instantaneous push forces the lower tips with large first
coordinate to cross the middle height without changing parameters. -/
theorem transition (h : InstantPush (apex projection)) :
    ∃ R : ℝ≥0, 1 < R ∧ ∃ (P : C(Parameters × I, Model)) (z : C(Parameters × I, ℝ)),
      (∀ w, P w ≠ apex projection) ∧ (∀ x, z (x, 0) = 0) ∧
      (∀ x : Parameters, R ≤ x 0 → z (x, 1) = 1) ∧
      ∀ w, z w = 1 / 2 → height (P w) = 1 / 2 ∧ projection (base (P w)) = w.1 := by
  obtain ⟨H, hH, h₀, hh⟩ := h
  obtain ⟨R, hr, ha⟩ := away (f := fun y ↦ H (y, 1))
    (hH.comp (continuous_id.prodMk continuous_const)) (hh _ 1 zero_lt_one)
  let F : C(B × I, Model) :=
    ⟨fun w ↦ H (tip projection w.1, w.2),
      hH.comp (((continuous_tip projection).comp continuous_fst).prodMk continuous_snd)⟩
  have hf (b : B) : F (b, 0) = tip projection b := h₀ _
  have hf₀ (b : B) : F (b, 0) ∈ lower := by
    rw [hf]
    exact ⟨tip_ne_apex _ _, by simp⟩
  have he (b : B) : forgetHeight ⟨F (b, 0), hf₀ b⟩ = b := by
    change base (F (b, 0)) = b
    rw [hf, base_tip]
  obtain ⟨W, hw, hc, hi, hw'⟩ := exists_locus isOpen_lower forgetHeight F hf₀ he
  let P : C(Parameters × I, Model) :=
    ⟨fun w ↦ F (sectionMap w.1, w.2),
      F.continuous.comp ((sectionMap.continuous.comp continuous_fst).prodMk continuous_snd)⟩
  have hp (w) : P w ≠ apex projection := by
    rcases w with ⟨x, t⟩
    by_cases ht : t = 0
    · subst t
      exact (hf₀ (sectionMap x)).1
    exact hh _ _ (unitInterval.pos_iff_ne_zero.mpr ht)
  obtain ⟨z, hz, hz'⟩ := adjust_height P hp W hw hc
  refine ⟨R, hr, P, z, hp, fun x ↦ ?_, fun x hx ↦ hz' _ ?_, fun w hmid ↦ ?_⟩
  · rw [hz _ (hi x)]
    change height (F (sectionMap x, 0)) = 0
    rw [hf, height_tip]
  · intro hm
    obtain ⟨hD, hproj⟩ := hw' (x, 1) hm
    change projection (base (P (x, 1))) = x at hproj
    have hb := radius_bound (P (x, 1)) hD.2
    rw [hproj] at hb
    have hlt : 1 / (1 + (R : ℝ)) < radius (P (x, 1)) := ha (sectionMap x) hx
    exact hlt.not_ge (hb.trans (one_div_le_one_div_of_le (by positivity)
      (add_le_add_right (NNReal.coe_le_coe.mpr hx) _)))
  · have hm : w ∈ W := by_contra fun hn ↦
      (show (1 : ℝ) ≠ 1 / 2 by linarith) ((hz' w hn).symm.trans hmid)
    obtain ⟨_, hproj⟩ := hw' w hm
    exact ⟨(hz w hm).symm.trans hmid, hproj⟩

end TopologyByExample.Gate
