/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.PilotAlgebra
import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.PolishSpacesClassic1

/-!
# A projective plane attached by an interval

Torsion at any point of a retract survives the attachment. The fixed-point
property of the projective plane leaves the fixed-point choice free. The
Sierpiński piece is attached first to rule out arcs in the final space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy PilotBridge PolishSpaces

/-- Free parameters a,b,z,p,w,m,g and the ordered pair (c,s). -/
abbrev ProjectiveIndex := Bool × Bool × Bool × Bool × Bool × Bool × Bool × OrderedBits

/-- Attach a projective plane and optionally add countably many points. -/
def projectiveSigns : ProjectiveIndex → Signs
  | (a, b, z, p, w, m, g, k) => algebraSigns a b z p g false m k.val.2 k.val.1 false false w

/-- The projective plane gives torsion, and discrete naturals control finite generation. -/
theorem projectiveWitness (i : ProjectiveIndex) :
    ∃ (X : Type) (_ : TopologicalSpace X), (projectiveSigns i).Matches X := by
  obtain ⟨a, b, z, p, w, m, g, ⟨⟨c, s⟩, hc⟩⟩ := i
  cases g
  · exact algebraRows (D' := False) (by simp) hc (by simpa using projectiveSummand.add natSummand)
      (by simp)
  · exact algebraRows (D' := False) (by simp) hc (by simpa using projectiveSummand) (by simp)

/-- Reuse the projective index, with F in place of g. The cut point and finite
generation signs are always positive. -/
def projectiveBridgeSigns : ProjectiveIndex → Signs
  | (a, b, z, p, w, m, F, k) =>
    ⟨a, b, z, p, true, false, false, m, k.val.2, k.val.1, false, false, w, false, F, true⟩

/-- Attach the projective plane to a bridge with no local or global arc connectedness. -/
theorem projectiveBridgeWitness (i : ProjectiveIndex) :
    ∃ (X : Type) (_ : TopologicalSpace X), (projectiveBridgeSigns i).Matches X := by
  obtain ⟨a, b, z, p, w, m, F, ⟨⟨c, s⟩, hc⟩⟩ := i
  have u : Supply a b z p False m s c w F := combine False.elim hc (chooseWeight w)
  obtain ⟨Z, top, hZ⟩ := u
  obtain ⟨z₀, hz₀⟩ := hZ.point
  let q : Unit × Prop := ((), False)
  have hq : IsClosed {q} := PilotSierpinski.closed_bottom isClosed_singleton
  have hj : Factor (Space z₀ q) a b z p False m s c w F := by
    simpa only [and_true] using hZ.bridge hub hz₀ hq
  obtain ⟨ha, hb, hz, hp, _, hm, hs, hc', hw, hsc, hag, hf, ⟨x, hx⟩⟩ := hj
  obtain ⟨⟨y⟩, ka, kb, kz, kp, kg, kd, km, ks, kc, kt, kh, kw⟩ := projectiveSummand
  have := RealProjectivePlane.metrizableSpace
  have := RealProjectivePlane.pathPreconnectedSpace
  have hy : IsClosed {y} := isClosed_singleton
  refine ⟨Space x y, inferInstance, ?_⟩
  simp only [Signs.Matches, projectiveBridgeSigns, Bool.false_eq_true,
    iff_true, iff_false]
  exact ⟨alphaOne_iff.symm.trans ((alpha_iff hx hy).trans
      ((and_iff_left (alphaOne_iff.mpr ka)).trans ha)),
    (baire_iff hx hy).trans ((and_iff_left kb).trans hb),
    (countableDimensional_iff hx hy).trans ((and_iff_left kz).trans hz),
    (pi_iff hx hy).trans ((and_iff_left kp).trans hp),
    (finitelyGeneratedHomology_iff x y).mpr ⟨acyclic_finitelyGeneratedHomology, kg.mpr trivial⟩,
    fun h ↦ kd.mp ((hasCountableDispersionSet_iff hx hy).mp h).2,
    fun h ↦ PilotSierpinski.not_locallyArcConnectedSpace
      ((local_iff hz₀ hq).mp ((local_iff hx hy).mp h).1).2,
    (semiContractible_iff hx hy).trans ((and_iff_left km).trans hm),
    (strong_iff hx hy).trans ((and_iff_left ks).trans hs),
    (subpara_iff hx hy).trans ((and_iff_left kc).trans hc'),
    fun _ ↦ kt.mp (torsionFree_of_bridge x y).2,
    fun h ↦ kh.mp ((trivialFirstHomology_iff x y).mp h).2,
    (weight_iff hx hy).trans ((and_iff_left kw).trans hw),
    fun h ↦ PilotSierpinski.not_arcConnectedSpace
      ((arc_iff hz₀ hq).mp ((arc_iff hx hy).mp h).1).2,
    (fixedPointProperty_iff x y).trans
      ((and_iff_left realProjectivePlane_fixedPointProperty).trans hf),
    (hasCutPoint_iff hx hy).mpr ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.Pilot
