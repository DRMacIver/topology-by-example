/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.TightnessKept.Stems
import TopologyByExample.Forcing.JointProfiles.Continuum
import TopologyByExample.Forcing.JointProfiles.Values
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.TowerQSet.Model
import TopologyByExample.Forcing.Universe.Borel

/-!
# Inseparable steps with a `Q`-set and `𝔱 = ℵ₁ < 𝔰, 𝔟`

Iterate Hechler forcing, the posets which avoid the ideals given by subsets of a fixed set of `ℵ₁`
reals, and Laver-Prikry forcing for ultrafilters chosen for a tower of the ground model, with or
without the ccc posets with countable traces. All iterands keep inseparable steps, so in the final
model every increasing `ω₁`-tower has inseparable steps.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

namespace Tower

/-- The profile of the final model together with inseparable steps. -/
private theorem realised (sh : Bool) : ∃ N : CTM.{u},
    (withQSet false true true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨B, hU, h⟩ := exists_stems_extension (sh = true) M hGCH ⟨W, hW, hWT⟩
  obtain ⟨G, hG, -⟩ := exists_generic M _ (B.poset B.index_top).one_mem_P
  obtain ⟨hc, -, ht, hs, hb, hcov, hQ, hT⟩ := h G hG
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  exact ⟨M.extend _ hG, (InvariantValues.of_large (iff_of_false Bool.false_ne_true hs)
    (iff_of_true rfl hb) (iff_of_true rfl hcov) (iff_of_true rfl hn) hd
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)).holds_withQSet hc hQ
      ht hT, hc,
    hU.inseparableStepsIn (gchIn_implies_chIn hGCH) hG⟩

end Tower

/-- **A `Q`-set and a Souslin tree with `𝔱 = ℵ₁ < 𝔰, 𝔟` and inseparable steps.** In one model
`𝔱 = ℵ₁` and `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and a Souslin tree,
`𝔠 = ℵ₂`, and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_tower_qset_tree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet false true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier :=
  Tower.realised false

/-- **A `Q`-set without Souslin trees with `𝔱 = ℵ₁ < 𝔰, 𝔟` and inseparable steps.** In one model
`𝔱 = ℵ₁` and `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and no Souslin trees,
`𝔠 = ℵ₂`, and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_tower_qset_noTree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet false true true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier :=
  Tower.realised true

assert_standard_axioms realised_tower_qset_tree_inseparableSteps
assert_standard_axioms realised_tower_qset_noTree_inseparableSteps

end TopologyByExample.Forcing
