/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.MixChoices
import TopologyByExample.Operators.AlphaTransfers
import TopologyByExample.Operators.SumRetractProperties
import TopologyByExample.Theorems.BinaryHomology
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.TinyBundle013

/-!
# Choosing finite generation in a disjoint sum

Add a separate singleton or countably many isolated points to a bridge.
The first choice retains finite generation, the second destroys it in degree
zero. Both remove cut points and the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy PolishSpaces PilotBridge

private theorem isolated_choice (g : Prop) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Summand Y g True True True := by
  by_cases hg : g
  · rw [eq_true hg]
    obtain ⟨-, _, ha, hb, hz, hp, hg, hd, hm, hs, hc, ht, hh, hw, _⟩ := pointBlock.factor.part
    exact ⟨Unit, inferInstance, inferInstance, alphaOne_iff.mp (ha.mpr trivial), hb.mpr trivial,
      hz.mpr trivial, hp.mpr trivial, hg, hd, hm.mpr trivial, hs.mpr trivial,
      hc.mpr trivial, ht, hh, hw.mpr trivial⟩
  exact ⟨ℕ, inferInstance, by simpa only [hg] using natSummand⟩

/-- Add the hub and the selected isolated summand. -/
theorem Mix.disjoint {r : Signs}
    (u : Mix r.a r.b r.z r.p True r.D r.m r.s r.c r.t r.h r.w r.F)
    (hl : r.l = false) (hA : r.A = false) (hf : r.F = false) (hk : r.C = false) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  obtain ⟨X, top, hu⟩ := u
  obtain ⟨x, hx⟩ := hu.2.1
  let y : Unit × Prop := ((), False)
  have hy : IsClosed {y} := PilotSierpinski.closed_bottom isClosed_singleton
  have v : Part (Space x y) r.a r.b r.z r.p True r.D r.m r.s r.c r.t r.h r.w r.F := by
    simpa only [and_true] using hu.join hub.part hx hy
  obtain ⟨-, ⟨q, -⟩, ha, hb, hz, hp, hg, hd, hm, hs, hc, ht, hh, hw, -⟩ := v
  have : Nonempty (Space x y) := ⟨q⟩
  obtain ⟨Y, ty, ny, ka, kb, kz, kp, kg, kd, km, ks, kc, kt, kh, kw⟩ := isolated_choice r.g
  have hdis : ¬PreconnectedSpace (Space x y ⊕ Y) := not_preconnectedSpace_sum
  refine ⟨Space x y ⊕ Y, inferInstance, ?_⟩
  simp only [Signs.Matches, hl, hA, hf, hk, Bool.false_eq_true, iff_false]
  exact ⟨Alpha.one_sum_iff.trans ((and_iff_left ka).trans (alphaOne_iff.symm.trans ha)),
    baireSpace_sum_iff.trans ((and_iff_left kb).trans hb),
    sum_countableDimensional_iff.trans ((and_iff_left kz).trans hz),
    (PilotSum.pi_add kp).trans hp,
    sum_finitelyGeneratedHomology_iff.trans ((and_iff_right (hg.mpr trivial)).trans kg),
    sum_hasCountableDispersionSet_iff.trans ((and_iff_left (kd.mpr trivial)).trans hd),
    fun he ↦ PilotSierpinski.not_locallyArcConnectedSpace
      ((local_iff hx hy).mp (PilotSum.local_of_add he)).2,
    semiContractible_sum_iff.trans ((and_iff_left km).trans hm),
    (PilotSum.strong_add q ks).trans hs, (PilotSum.subpara_add q kc).trans hc,
    sum_torsionFreeFundamentalGroup_iff.trans ((and_iff_left (kt.mpr trivial)).trans ht),
    sum_trivialFirstHomology_iff.trans ((and_iff_left (kh.mpr trivial)).trans hh),
    CompactHausdorff.weightAtMostContinuum_sum_iff.trans ((and_iff_left kw).trans hw),
    fun _ ↦ hdis inferInstance, fun _ ↦ hdis fixedPointProperty_preconnected,
    fun h' ↦ hdis h'.toPreconnectedSpace⟩

end TopologyByExample.Pilot
