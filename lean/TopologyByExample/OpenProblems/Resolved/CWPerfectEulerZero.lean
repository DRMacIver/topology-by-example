/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Spaces.CWFrameZero

/-!
# An Euler-zero fixed-point complex with infinite perfect fundamental group

Adjoin the acyclic wedge of two binary icosahedral complexes to the simply
connected fixed-point complex of Euler characteristic zero. The new summand
has Euler characteristic one, so the common vertex cancels its contribution.
The fundamental group of the summand survives by retraction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.CWPerfectEulerZero

open CWComplexes CWFrame

attribute [local instance] positive_nonempty

/-- Adjoining a rationally acyclic summand preserves Euler characteristic zero. -/
public theorem join_zero (b : Wedge.Based) (hr : RationallyAcyclicSpace b.X) :
    EulerCharacteristicZeroSpace ((Wedge.bouquet P).join b).X := by
  have := zero_cw
  have := zero_compact
  obtain ⟨z, hz⟩ := cw_compact_hasEuler_all ZeroSpace
  obtain rfl := (HasEulerOver.zero_iff (hz ℚ)).mp zero_euler
  have he : HasEuler b.X 1 := HasEulerOver.of_acyclic
  exact HasEulerOver.euler_zero ((Wedge.bouquet P).join_euler b (hz ℚ) he)

/-- TBE-OP-11737 has a witness with the acyclic two-complex as a retract. -/
public theorem op11737 : FrontierMined.CWObstructionRowMUA11737 := by
  let b := @Wedge.initial WedgeTwoIcosahedral.WedgePoset (specializationOrder _)
    (Fintype.ofFinite _) (inferInstanceAs (Nonempty WedgeTwoIcosahedral.Space))
  let a := Wedge.bouquet P
  have hac : AcyclicSpace b.X := WedgeTwoIcosahedral.acyclic
  have hr : RationallyAcyclicSpace b.X := acyclic_rationallyAcyclic
  have hb : CWComplexSpace b.X := b.cw
  have hcon : PathConnectedSpace b.X := hac.pathConnected
  have : SimplyConnectedSpace a.X := zero_simple
  refine ⟨(a.join b).X, inferInstance, (a.join b).cw,
    WedgeAt.preconnectedSpace_iff.mpr ⟨zero_connected, inferInstanceAs (PreconnectedSpace b.X)⟩,
    (a.join b).compact, ?_, ?_, join_zero b hr,
    a.join_fpp b zero_fixed cw_compact_rationallyAcyclic_fixedPointProperty⟩
  · let i : C(b.X, (a.join b).X) := ⟨WedgeAt.inr, WedgeAt.continuous_inr⟩
    let r : C((a.join b).X, b.X) := ⟨WedgeAt.retractRight, WedgeAt.continuous_retractRight⟩
    exact fun h ↦ WedgeTwoIcosahedral.not_finiteFundamentalGroup
      (finiteFundamentalGroupSpace_of_retract i r WedgeAt.retractRight_inr h)
  · exact WedgeAt.trivialFirstHomologySpace_of_contractions
      simplyConnected_trivialFirstHomology acyclic_trivialFirstHomology
      a.opened b.opened a.mem b.mem a.contraction b.contraction

end TopologyByExample.OpenProblems.Resolved.CWPerfectEulerZero
