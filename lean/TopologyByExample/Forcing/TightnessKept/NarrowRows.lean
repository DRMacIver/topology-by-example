/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TightnessKept.Internal
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.RandomTreeIteration.QSet
import TopologyByExample.Forcing.TightnessKept.QSets

/-!
# Inseparable steps with a `Q`-set, small `𝔟`, `𝔰` and large covering and uniformity numbers

Consider the finite support iteration which makes the reals of a model of `GCH` a `Q`-set and also
uses the posets of sequences that avoid narrow sets, with or without all Souslin trees. Each iterand
is linked, is locally compatible or is a Souslin tree. So in the final model every increasing
`ω₁`-tower has inseparable steps.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- The iteration of nice and locally compatible posets gives a model with inseparable steps. -/
private theorem exists_narrow_model (sh : Bool) : ∃ N : CTM.{u},
    (withQSet true false true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier := by
  obtain ⟨M₀, M, d, hP⟩ := Pattern.exists_prepared.{u}
  obtain ⟨B, hB, hc, hN⟩ := exists_narrow_book hP sh
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hd := hP.data
  have hW := hP.index
  have hKeeps : B.KeepsSteps (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) := by
    intro β hβ _ K hK
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    rcases hB β hβ K hK with ⟨c, hc, e, he, -, h⟩ | h
    · refine h.imp (fun h ↦ ?_) fun h ↦ .inr (hW ▸ h.2)
      obtain ⟨J, hJ, V, hV, hJc, hL⟩ := h.1.exists_locallyCompatible (hd.mono hMK) hc he
        (hP.isCountableIn_finite.in_larger_model hMK)
      exact ⟨J, hJ, V, hV, hJc, hW ▸ hL⟩
    · exact .inl h
  exact ⟨M.extend _ hG, hN.holds hG, hc G hG, hKeeps.inseparableStepsIn
    (prod_mem (prod_mem omega_mem omega_mem) hd.F)
    (omega_injects_labelled hd.F hP.zero_finite) (gchIn_implies_chIn hP.gch) hG⟩

/-- **A `Q`-set and a Souslin tree with `𝔟 = 𝔰 = ℵ₁` and inseparable steps.** In one model
`𝔰, 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and a Souslin tree, `𝔠 = ℵ₂`,
and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_qset_narrow_tree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet true false true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier :=
  exists_narrow_model false

/-- **A `Q`-set without Souslin trees with `𝔟 = 𝔰 = ℵ₁` and inseparable steps.** In one model
`𝔰, 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and no Souslin trees,
`𝔠 = ℵ₂`, and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_qset_narrow_noTree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet true false true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier :=
  exists_narrow_model true

assert_standard_axioms realised_qset_narrow_tree_inseparableSteps
assert_standard_axioms realised_qset_narrow_noTree_inseparableSteps

end TopologyByExample.Forcing
