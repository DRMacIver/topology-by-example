/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.BridgeTorsion
public import TopologyByExample.Slices.Dispersion.Indices

/-!
# Joining pieces with arbitrary algebraic signs

Retain all thirteen signs which distribute over an interval bridge, including
finite generation in degree zero for spaces with many path components. The last
operation determines the two arc signs and the cut point sign.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy PilotBridge

/-- A connected space with a closed attachment point, recording all signs
except the two arc signs and the cut point sign. -/
def Part (X : Type) [TopologicalSpace X] (a b z p g D m s c t h w F : Prop) : Prop :=
  PreconnectedSpace X ∧ (∃ x : X, IsClosed {x}) ∧
    (AlphaOne X ↔ a) ∧ (BaireSpace X ↔ b) ∧ (CountableDimensionalSpace X ↔ z) ∧
    (CountablePiWeight X ↔ p) ∧ (FinitelyGeneratedHomologySpace X ↔ g) ∧
    (HasCountableDispersionSet X ↔ D) ∧ (SemiContractible X ↔ m) ∧
    (StronglyParacompactSpace X ↔ s) ∧ (SubparacompactSpace X ↔ c) ∧
    (TorsionFreeFundamentalGroupSpace X ↔ t) ∧ (TrivialFirstHomologySpace X ↔ h) ∧
    (WeightAtMostContinuum X ↔ w) ∧ (FixedPointProperty X ↔ F)

/-- Availability of a part, with no restriction on its path components. -/
def Mix (a b z p g D m s c t h w F : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Part X a b z p g D m s c t h w F

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {a b z p g D m s c t h w F a' b' z' p' g' D' m' s' c' t' h' w' F' : Prop}

/-- Every simply connected acyclic factor has three positive algebraic signs. -/
theorem Factor.part (u : Factor X a b z p D m s c w F) :
    Part X a b z p True D m s c True True w F := by
  obtain ⟨ha, hb, hz, hp, hd, hm, hs, hc, hw, hsc, hag, hf, hx⟩ := u
  exact ⟨inferInstance, hx, ha, hb, hz, hp, iff_true_intro acyclic_finitelyGeneratedHomology,
    hd, hm, hs, hc, iff_true_intro simplyConnected_torsionFreeFundamentalGroup,
    iff_true_intro acyclic_trivialFirstHomology, hw, hf⟩

/-- Start an assembly with the earlier ten-parameter construction. -/
theorem Supply.mix (u : Supply a b z p D m s c w F) :
    Mix a b z p True D m s c True True w F := by
  obtain ⟨X, top, hu⟩ := u
  exact ⟨X, top, hu.part⟩

/-- Each sign in the bridge is the conjunction of the corresponding signs. -/
theorem Part.join (u : Part X a b z p g D m s c t h w F)
    (v : Part Y a' b' z' p' g' D' m' s' c' t' h' w' F')
    {x : X} {y : Y} (hx : IsClosed {x}) (hy : IsClosed {y}) :
    Part (Space x y) (a ∧ a') (b ∧ b') (z ∧ z') (p ∧ p') (g ∧ g') (D ∧ D')
      (m ∧ m') (s ∧ s') (c ∧ c') (t ∧ t') (h ∧ h') (w ∧ w') (F ∧ F') := by
  obtain ⟨hu, -, ha, hb, hz, hp, hg, hd, hm, hs, hc, ht, hh, hw, hf⟩ := u
  obtain ⟨hv, -, ka, kb, kz, kp, kg, kd, km, ks, kc, kt, kh, kw, kf⟩ := v
  exact ⟨(preconnected_iff x y).mpr ⟨hu, hv⟩, ⟨_, closed_midpoint hx hy⟩,
    (alpha_iff hx hy).trans (and_congr ha ka), (baire_iff hx hy).trans (and_congr hb kb),
    (countableDimensional_iff hx hy).trans (and_congr hz kz),
    (pi_iff hx hy).trans (and_congr hp kp),
    (finitelyGeneratedHomology_iff x y).trans (and_congr hg kg),
    (hasCountableDispersionSet_iff hx hy).trans (and_congr hd kd),
    (semiContractible_iff hx hy).trans (and_congr hm km),
    (strong_iff hx hy).trans (and_congr hs ks), (subpara_iff hx hy).trans (and_congr hc kc),
    (torsionFree_iff x y).trans (and_congr ht kt),
    (trivialFirstHomology_iff x y).trans (and_congr hh kh),
    (weight_iff hx hy).trans (and_congr hw kw),
    (fixedPointProperty_iff x y).trans (and_congr hf kf)⟩

/-- Available signatures are closed under coordinatewise conjunction. -/
theorem Mix.join (u : Mix a b z p g D m s c t h w F)
    (v : Mix a' b' z' p' g' D' m' s' c' t' h' w' F') :
    Mix (a ∧ a') (b ∧ b') (z ∧ z') (p ∧ p') (g ∧ g') (D ∧ D')
      (m ∧ m') (s ∧ s') (c ∧ c') (t ∧ t') (h ∧ h') (w ∧ w') (F ∧ F') := by
  obtain ⟨X, top, hu⟩ := u
  obtain ⟨Y, top', hv⟩ := v
  obtain ⟨x, hx⟩ := hu.2.1
  obtain ⟨y, hy⟩ := hv.2.1
  exact ⟨Space x y, inferInstance, hu.join hv hx hy⟩

/-- Attach the Sierpiński hub at a closed point to get a cut point and lose both arcs. -/
theorem Mix.cut {r : Signs} (u : Mix r.a r.b r.z r.p r.g r.D r.m r.s r.c r.t r.h r.w r.F)
    (hl : r.l = false) (hA : r.A = false) (hC : r.C = true) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  obtain ⟨X, top, hu⟩ := u
  obtain ⟨x, hx⟩ := hu.2.1
  let y : Unit × Prop := ((), False)
  have hy : IsClosed {y} := PilotSierpinski.closed_bottom isClosed_singleton
  have v : Part (Space x y) r.a r.b r.z r.p r.g r.D r.m r.s r.c r.t r.h r.w r.F := by
    simpa only [and_true] using hu.join hub.part hx hy
  obtain ⟨-, -, ha, hb, hz, hp, hg, hd, hm, hs, hc, ht, hh, hw, hf⟩ := v
  refine ⟨Space x y, inferInstance, ?_⟩
  simp only [Signs.Matches, hl, hA, hC, Bool.false_eq_true, iff_false, iff_true]
  exact ⟨alphaOne_iff.symm.trans ha, hb, hz, hp, hg, hd,
    fun he ↦ PilotSierpinski.not_locallyArcConnectedSpace ((local_iff hx hy).mp he).2,
    hm, hs, hc, ht, hh, hw,
    fun he ↦ PilotSierpinski.not_arcConnectedSpace ((arc_iff hx hy).mp he).2, hf,
    (hasCutPoint_iff hx hy).mpr ⟨hu.1, hub.part.1⟩⟩

/-- With negative dispersion the Sierpiński product removes all cuts while
retaining all thirteen signs. -/
theorem Mix.noCut {r : Signs} (u : Mix r.a r.b r.z r.p r.g False r.m r.s r.c r.t r.h r.w r.F)
    (hd : r.D = false) (hl : r.l = false) (hA : r.A = false) (hC : r.C = false) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  obtain ⟨X, top, -, ⟨x, -⟩, ha, hb, hz, hp, hg, hD, hm, hs, hc, ht, hh, hw, hf⟩ := u
  have : Nonempty X := ⟨x⟩
  refine ⟨X × Prop, inferInstance, ?_⟩
  simp only [Signs.Matches, hd, hl, hA, hC, Bool.false_eq_true, iff_false]
  exact ⟨alphaOne_iff.symm.trans (PilotSierpinski.alphaOne_iff.trans ha),
    PilotSierpinski.baireSpace_iff.trans hb, PilotSierpinski.countableDimensionalSpace_iff.trans hz,
    PilotSierpinski.countablePiWeight_iff.trans hp,
    PilotSierpinski.finitelyGeneratedHomologySpace_iff.trans hg,
    PilotSierpinski.not_hasCountableDispersionSet hD.mp,
    PilotSierpinski.not_locallyArcConnectedSpace, PilotSierpinski.semiContractible_iff.trans hm,
    PilotSierpinski.stronglyParacompactSpace_iff.trans hs,
    PilotSierpinski.subparacompactSpace_iff.trans hc,
    PilotSierpinski.torsionFreeFundamentalGroupSpace_iff.trans ht,
    PilotSierpinski.trivialFirstHomologySpace_iff.trans hh,
    PilotSierpinski.weightAtMostContinuum_iff.trans hw, PilotSierpinski.not_arcConnectedSpace,
    PilotSierpinski.fixedPointProperty_iff.trans hf, PilotSierpinski.not_hasCutPoint⟩

end TopologyByExample.Pilot
