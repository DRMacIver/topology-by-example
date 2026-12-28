/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceDefect
public import TopologyByExample.Cardinals.Inequalities
public import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# Large character at a missing limit

To exclude all placements of the defect, a local base must account for continuum many
possible slopes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

open Cardinal Cardinals

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem character_lower (hr : Continuous r) (hn : ¬ CompactSpace X) :
    𝔠 ≤ character (Space r) := by
  obtain ⟨F, hf, t, ht, h⟩ := defect hr hn
  let x : Space r := out.symm t
  let κ := character (Space r)
  have hκ := aleph0_le_character (Space r)
  obtain ⟨B, hb, hs, hc⟩ := (character_le_iff hκ).mp le_rfl x
  choose U hu hx E he _ hs' using fun i : B ↦ open_iff.mp (hb _ i.property).1 x (hb _ i.property).2
  choose G hg hm using fun i ↦ (he i).cover
  let g (d : ℝ) := Motion.affine t t (Real.exp d) (Real.exp_pos d).ne'
  have hg' (d : ℝ) : (g d).val t = t := Motion.affine_center _ _ _ (Real.exp_pos _).ne'
  have hmem (d : ℝ) : g d ∈ ⋃ i, G i := by
    have hne : t ∉ place r (g d) '' F := by
      rintro ⟨y, hy, hy'⟩
      exact h ⟨y, hy, (g d).val.injective (hy'.trans (hg' d).symm)⟩
    obtain ⟨W, hw, hw'⟩ := hs _ (Deleted.image (g d) F hf (r := r)).closed.isOpen_compl hne
    let i : B := ⟨W, hw⟩
    refine mem_iUnion.mpr ⟨i, detected ht h (g d) (hu i) ?_ (hg i) ?_⟩
    · rw [hg' d]; exact hx i
    rintro y ⟨hy, hy'⟩
    exact hm i (by_contra fun hyE ↦ hw' (hs' i (a := out.symm y) ⟨hy, hyE⟩) hy')
  rw [← mk_real]
  calc
    _ ≤ #(⋃ i, G i) := mk_le_of_injective (f := fun d ↦ ⟨g d, hmem d⟩) fun a b he ↦
      Real.exp_injective (Motion.affine_eq (ht := (Real.exp_pos a).ne')
        (hu := (Real.exp_pos b).ne') (congrArg Subtype.val he))
    _ ≤ κ := (mk_iUnion_le G).trans (Cardinal.mul_le_of_le hκ hc
      (ciSup_le' fun i ↦ (le_aleph0_iff_set_countable.mpr (hg i).countable).trans hκ))

theorem no_first (hr : Continuous r) (hn : ¬ CompactSpace X) :
    ¬FirstCountableTopology (Space r) := by
  intro h
  exact aleph0_lt_continuum.not_ge ((character_lower hr hn).trans_eq
    (character_eq_aleph0_iff.mpr h))

end TopologyByExample.RankedTrace
