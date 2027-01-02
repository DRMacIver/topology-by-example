/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.CohenProfile
public import TopologyByExample.Forcing.Internal.Compacta.DiamondSigns
public import TopologyByExample.Forcing.Symmetric.Closed
public import TopologyByExample.Forcing.Internal.Comparison

/-!
# Choice, countable tightness and sequentiality

The three model constructions below have different choice profiles.
The closed symmetric model distinguishes DC from full Choice even
while its Cantor space remains Fréchet–Urysohn. The finite-support
model separates sequential compactness from sequentiality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open Internal InternalCube TransitiveModel

/-- Starting at diamond, a high symmetric extension keeps the six signs
while losing full Choice. We do not need diamond in the middle model. -/
theorem diamond_signs_without_choice {M : CTM.{u}} (hd : DiamondIn M.carrier) :
    ∃ W : CTMOf.{u} DependentChoiceIn, M.carrier ⊆ W.carrier ∧ ¬ ChoiceIn W.carrier ∧
      CHIn W.carrier ∧ ¬ A W.carrier ∧ ¬ B W.carrier ∧ ¬ K W.carrier ∧
      J W.carrier ∧ T W.carrier ∧ ¬ V W.carrier := by
  obtain ⟨ha, hb, hk, hj, ht, hv⟩ := diamond_signs hd
  obtain ⟨W, hs, hn, h⟩ := Comparison.exists_extension M
  exact ⟨W, hs, hn, h.ch.mpr (diamondIn_implies_chIn hd), (not_congr h.a).mpr ha,
    (not_congr h.b).mpr hb, (not_congr h.k).mpr hk, h.j.mpr hj, h.t.mpr ht, (not_congr h.v).mpr hv⟩

/-- Even after fixing the failure of Choice, both J and DC are independent.
The two positive signs hold in the same model and so do the two negative ones. -/
theorem independent_J_and_DC_without_choice :
    AxiomSystem.zfNotChoice.Independent J.statement.{0}.sentence ∧
    AxiomSystem.zfNotChoice.Independent dependentChoice := by
  obtain ⟨M, hd⟩ := exists_ctm_diamond.{0}
  obtain ⟨W, _, hc, _, _, _, _, hj, _⟩ := diamond_signs_without_choice hd
  have hw := (AxiomSystem.zfNotChoice.trueIn_iff TransitiveZF.nonempty).mpr
    ((TransitiveZF.models_zfNotChoice_iff _).mpr hc)
  obtain ⟨G, hg, _⟩ := exists_generic_of_countable M.countable (Symmetric.Cohen.forcing M.carrier)
    (Symmetric.Cohen.forcing M.carrier).one_mem_P
  have hn := Symmetric.Cohen.models M hg
  exact ⟨J.statement.independent hw hj hn (Symmetric.Cohen.not_J M hg),
    DependentChoiceIn.statement.independent hw W.holds hn
      (Symmetric.Cohen.not_dependentChoice M hg)⟩

/-- The assertion J is independent over ZF for this fixed first-order sentence. -/
theorem independent_J_zf :
    AxiomSystem.zf.Independent J.statement.{0}.sentence := by
  obtain ⟨M, _, _, _, h, _⟩ := exists_ctm_diamond_signs.{0}
  obtain ⟨N, _, _, hn, _⟩ := Symmetric.Cohen.exists_countermodel M
  exact J.statement.independent_zf h hn

end TopologyByExample.Forcing
