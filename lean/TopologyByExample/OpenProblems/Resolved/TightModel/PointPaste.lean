/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.PointChoice

/-!
# Mixing names on countable levels

First read the choice of a point name, then read the selected
name. The resulting information can be read on a single level.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises CoherentTree CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Reading

variable (D : Reading V) {M : CTM.{u}} (E : Reading M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The chart of all level names supports arbitrary pasting along a level. -/
theorem paste : E.chart.Paste := by
  intro δ hδ g hg hf
  change ZFSet.IsFunc (level E.T δ) E.codes g at hf
  let P (s x : ZFSet.{u}) := ∃ t ∈ level E.T δ, t ⊆ s ∧
    ∃ y ∈ E.codes, ZFSet.pair t y ∈ g ∧ ∃ r ∈ E.T, r ⊆ s ∧ ZFSet.pair r x ∈ y
  have ht := E.tree
  have hy := E.codes_mem
  have hl := level_mem ht hδ
  have hd : Definable2 M.carrier P := by unfold P; zfdef
  have hm (s) (_ : s ∈ E.T) (u) (_ : u ∈ E.T) (hsu : s ⊆ u) (x) (_ : x ∈ E.X) :
      P s x → P u x := by
    rintro ⟨t, ht, hts, y, hy, he, r, hr, hrs, hh⟩
    exact ⟨t, ht, fun _ h ↦ hsu (hts h), y, hy, he, r, hr, fun _ h ↦ hsu (hrs h), hh⟩
  have he (s) (hs : s ∈ E.T) : ∃ t ∈ E.T, s ⊆ t ∧ ∃ x ∈ E.X, P t x := by
    obtain ⟨r, hr, hsr, t, ht, htr⟩ := E.longer hs hδ
    have hyv := apply_mem_codomain hf ht
    obtain ⟨-, _, hβ, hF⟩ := E.mem_codes.mp hyv
    obtain ⟨u, hu, hru, v, hv, hvu⟩ := E.longer hr hβ
    exact ⟨u, hu, fun _ h ↦ hru (hsr h), _, apply_mem_codomain hF hv,
      t, ht, fun _ h ↦ hru (htr h), _, hyv, graph hf ht, v, (ZFSet.mem_sep.mp hv).1,
      hvu, graph hF hv⟩
  obtain ⟨w, hw, h⟩ := E.choose hd hm he
  refine ⟨w, hw, fun G hG ↦ ?_⟩
  have hb := isBranch_of_isGeneric E.tree E.souslin hG
  obtain ⟨s, hs, x, hx, hwx, t, ht, hts, y, hy, he, r, hr, hrs, hh⟩ := h G hG
  have hv : Value G y x := ⟨r, hb.down s hs r hr hrs, hh⟩
  refine ⟨t, ht, hb.down s hs t (ZFSet.mem_sep.mp ht).1 hts, fun i hi ↦ ?_⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) he]
  exact (E.member hG hw hx hwx hi).trans (E.member hG hy hx hv hi).symm

end Reading

end TopologyByExample.Forcing.LevelSelection
