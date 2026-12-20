/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Indices
public import TopologyByExample.Slices.Dispersion.SumLaws
public import TopologyByExample.Slices.Dispersion.Nat
public import TopologyByExample.Slices.Dispersion.Circle
public import TopologyByExample.Slices.Dispersion.Projective
import TopologyByExample.Operators.AlphaTransfers
import TopologyByExample.Operators.SumRetractProperties
import TopologyByExample.Theorems.BinaryHomology
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.TinyBundle013

/-!
# Adding homology to bridge witnesses

Take a disjoint union with a nonempty summand. Its algebraic signs determine those
of the sum, while the original bridge supplies failures of the other properties.
For a positive dispersion sign both sides must admit countable dispersion sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy PolishSpaces

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]

/-- Combine the effects of two summands. -/
theorem Summand.add {g D t h g' D' t' h' : Prop} (i : Summand Y g D t h)
    (j : Summand Z g' D' t' h') : Summand (Y ⊕ Z) (g ∧ g') (D ∧ D') (t ∧ t') (h ∧ h') := by
  obtain ⟨⟨y⟩, ha, hb, hz, hp, hg, hd, hm, hs, hc, ht, hh, hw⟩ := i
  obtain ⟨_, ka, kb, kz, kp, kg, kd, km, ks, kc, kt, kh, kw⟩ := j
  exact ⟨⟨Sum.inl y⟩, Alpha.one_sum_iff.mpr ⟨ha, ka⟩, baireSpace_sum_iff.mpr ⟨hb, kb⟩,
    sum_countableDimensional_iff.mpr ⟨hz, kz⟩, (PilotSum.pi_add kp).mpr hp,
    sum_finitelyGeneratedHomology_iff.trans (and_congr hg kg),
    sum_hasCountableDispersionSet_iff.trans (and_congr hd kd),
    semiContractible_sum_iff.mpr ⟨hm, km⟩,
    (PilotSum.strong_add y ks).mpr hs, (PilotSum.subpara_add y kc).mpr hc,
    sum_torsionFreeFundamentalGroup_iff.trans (and_congr ht kt),
    sum_trivialFirstHomology_iff.trans (and_congr hh kh),
    CompactHausdorff.weightAtMostContinuum_sum_iff.mpr ⟨hw, kw⟩⟩

/-- Signs of a disconnected witness with a chosen algebraic profile. -/
def algebraSigns (a b z p g D m s c t h w : Bool) : Signs :=
  ⟨a, b, z, p, g, D, false, m, s, c, t, h, w, false, false, false⟩

/-- Extend a connected bridge by a summand with specified algebraic signs. -/
theorem algebraRows {a b z p g D m s c t h w : Bool} {D' : Prop}
    (hc : c → s) (k : Summand Y g D' t h) (hD : D → D') :
    ∃ (X : Type) (_ : TopologicalSpace X), (algebraSigns a b z p g D m s c t h w).Matches X := by
  obtain ⟨X, top, j⟩ := flexibleRows (D := D) (m := m)
    (a := a) (b := b) (z := z) (p := p) (w := w) (F := True) hc
  obtain ⟨ha, hb, hz, hp, hg, hd', hl, hm, hs, hc', ht, hh, hw, _, _, hC⟩ := j
  obtain ⟨x, _⟩ := (hC.mpr trivial).exists_point
  have : Nonempty X := ⟨x⟩
  obtain ⟨ny, ka, kb, kz, kp, kg, kd, km, ks, kc, kt, kh, kw⟩ := k
  have hdis : ¬PreconnectedSpace (X ⊕ Y) := not_preconnectedSpace_sum
  refine ⟨X ⊕ Y, inferInstance, ?_⟩
  simp only [Signs.Matches, algebraSigns, Bool.false_eq_true, iff_false]
  exact ⟨Alpha.one_sum_iff.trans ((and_iff_left ka).trans ha),
    baireSpace_sum_iff.trans ((and_iff_left kb).trans hb),
    sum_countableDimensional_iff.trans ((and_iff_left kz).trans hz),
    (PilotSum.pi_add kp).trans hp,
    sum_finitelyGeneratedHomology_iff.trans ((and_iff_right hg).trans kg),
    sum_hasCountableDispersionSet_iff.trans ((and_congr hd' kd).trans
      ⟨And.left, fun h' ↦ ⟨h', hD h'⟩⟩),
    fun h' ↦ hl (PilotSum.local_of_add h'),
    semiContractible_sum_iff.trans ((and_iff_left km).trans hm),
    (PilotSum.strong_add x ks).trans hs, (PilotSum.subpara_add x kc).trans hc',
    sum_torsionFreeFundamentalGroup_iff.trans ((and_iff_right ht).trans kt),
    sum_trivialFirstHomology_iff.trans ((and_iff_right hh).trans kh),
    CompactHausdorff.weightAtMostContinuum_sum_iff.trans ((and_iff_left kw).trans hw),
    fun _ ↦ hdis inferInstance, fun _ ↦ hdis fixedPointProperty_preconnected,
    fun h' ↦ hdis h'.toPreconnectedSpace⟩

end TopologyByExample.Pilot
