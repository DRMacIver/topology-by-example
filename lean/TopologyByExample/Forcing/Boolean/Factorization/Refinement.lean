/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Reading

/-!
# Lifting common extensions of second coordinates

An inequality in the second forcing holds already at some prefix in the
first generic filter. This lifts common extensions to genuine conditions
of the two-step iteration whose prefixes still lie in that filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TwoStep

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {D : ForcedPosetData M P}
  {p q r σ τ : ZFSet.{u}}

theorem strengthen (hs : ZFSet.pair p σ ∈ twoStepP M P D) (hr : P.Le r p) :
    (twoStepPoset M P D).Le (ZFSet.pair r σ) (ZFSet.pair p σ) := by
  obtain ⟨-, ht, hf⟩ := mem_twoStepP.mp hs
  have hl := (twoStepPoset M P D).le_refl _ hs
  exact twoStepPoset_le_iff.mpr ⟨mem_twoStepP.mpr ⟨hr.mem_left, ht, hf.mono hr⟩,
    hs, hr, (twoStepPoset_le_iff.mp hl).2.2.2.mono hr⟩

variable {G : Set ZFSet.{u}} (hG : IsGeneric P G)

theorem lift_le (hs : ZFSet.pair p σ ∈ twoStepP M P D) (hp : p ∈ G)
    (ht : ZFSet.pair q τ ∈ twoStepP M P D) (hq : q ∈ G)
    (hl : (D.eval hG).Le (val G σ) (val G τ)) :
    ∃ r ∈ G, (twoStepPoset M P D).Le (ZFSet.pair r σ) (ZFSet.pair q τ) := by
  obtain ⟨r, hr, hf⟩ := (eval_le_iff hG (mem_twoStepP.mp hs).2.1
    (mem_twoStepP.mp ht).2.1).mp hl
  obtain ⟨t, htG, htp, htq⟩ := hG.directed hp hq
  obtain ⟨u, hu, hut, hur⟩ := hG.directed htG hr
  exact ⟨u, hu, twoStepPoset_le_iff.mpr ⟨(strengthen hs (hut.trans htp)).mem_left,
    ht, hut.trans htq, hf.mono hur⟩⟩

theorem lift_compat (hs : ZFSet.pair p σ ∈ twoStepP M P D) (hp : p ∈ G)
    (ht : ZFSet.pair q τ ∈ twoStepP M P D) (hq : q ∈ G)
    (hc : (D.eval hG).Compat (val G σ) (val G τ)) :
    ∃ r ∈ G, ∃ ν, (twoStepPoset M P D).Le (ZFSet.pair r ν) (ZFSet.pair p σ) ∧
      (twoStepPoset M P D).Le (ZFSet.pair r ν) (ZFSet.pair q τ) := by
  obtain ⟨w, hw, hws, hwt⟩ := hc
  obtain ⟨a, ha, ν, hv, rfl⟩ := exists_pair_of_eval_mem hG hw
  obtain ⟨b, hb, hbs⟩ := lift_le hG hv ha hs hp hws
  obtain ⟨c, hc, hct⟩ := lift_le hG hv ha ht hq hwt
  obtain ⟨r, hr, hrb, hrc⟩ := hG.directed hb hc
  exact ⟨r, hr, ν, (strengthen hbs.mem_left hrb).trans hbs,
    (strengthen hct.mem_left hrc).trans hct⟩

end TopologyByExample.Forcing.TwoStep
