/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.TightnessKept.Iterate
import TopologyByExample.Forcing.TightnessKept.QSets
import all TopologyByExample.Forcing.JointProfiles.Continuum
import all TopologyByExample.Forcing.RandomTreeIteration.QSet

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

/-- The natural numbers inject into the pairs of a pair of natural numbers and a member of a
nonempty set. -/
private theorem omega_injects_labelled {N : Set ZFSet.{u}} [TransitiveModel N] {F : ZFSet.{u}}
    (hF : F ∈ N) (h0 : ∅ ∈ F) : HasInjectionIn N ZFSet.omega
      (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) F) := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h0N := empty_mem N
  have hm {n j : ZFSet.{u}} : ZFSet.pair n j ∈
      ZFSet.pairSep (fun n j ↦ j = ZFSet.pair (ZFSet.pair n n) ∅) ZFSet.omega
        (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) F) ↔
          n ∈ ZFSet.omega ∧ j = ZFSet.pair (ZFSet.pair n n) ∅ := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, b, -, he, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, rfl⟩
    · rintro ⟨hn, rfl⟩
      exact ⟨n, hn, _, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hn⟩, h0⟩, rfl, rfl⟩
  refine ⟨_, pairSep_mem (by zfdef) hω (prod_mem (prod_mem hω hω) hF), ⟨fun z hz ↦ ?_,
    fun n hn ↦ ⟨_, hm.mpr ⟨hn, rfl⟩, fun j hj ↦ (hm.mp hj).2⟩⟩, fun n _ m _ j _ h h' ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp ((hm.mp h).2.symm.trans (hm.mp h').2)).1).1

/-- The iteration of nice and locally compatible posets gives a model with inseparable steps. -/
private theorem exists_narrow_model (s : Prop) (M₀ : CTM.{u}) (hGCH₀ : GCHIn M₀.carrier) :
    ∃ N : CTM.{u}, M₀.carrier ⊆ N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier ∧
      ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ (s → ¬ ExistsBinarySouslinTreeIn N.carrier) ∧
      (¬ s → ∀ T ∈ M₀.carrier, IsBinarySouslinTreeIn M₀.carrier T →
        IsBinarySouslinTreeIn N.carrier T) := by
  obtain ⟨M, d, B, G, hG, hGCH, hd, hW, hF, h0, hB, hsub, hc, -, h⟩ :=
    exists_qset_model s M₀ hGCH₀
  have hKeeps : B.KeepsSteps (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) := by
    intro β hβ _ K hK
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    rcases hB β hβ K hK with ⟨c, hc, e, he, -, h⟩ | h
    · refine h.imp (fun h ↦ ?_) fun h ↦ .inr (hW ▸ h.2)
      obtain ⟨J, hJ, V, hV, hJc, hL⟩ := h.1.exists_locallyCompatible (hd.mono hMK) hc he
        (hF.in_larger_model hMK)
      exact ⟨J, hJ, V, hV, hJc, hW ▸ hL⟩
    · exact .inl h
  exact ⟨M.extend _ hG, hsub, hc, hKeeps.inseparableStepsIn
    (prod_mem (prod_mem omega_mem omega_mem) hd.F) (omega_injects_labelled hd.F h0)
    (gchIn_implies_chIn hGCH) hG, h⟩

/-- The profile of a model with an uncountable `Q`-set in which `𝔟 = 𝔰 = ℵ₁` and
`cov(ℳ), non(ℳ) > ℵ₁`. -/
private theorem holds_smallBounding {N : CTM.{u}} {sh : Bool}
    (hc : ContinuumEqAleph2In N.carrier) (hQ : ExistsQSetIn N.carrier)
    (hcov : ¬ MeagreCoveringEqAleph1In N.carrier) (hn : ¬ MeagreUniformityEqAleph1In N.carrier)
    (hb : BoundingNumberEqAleph1In N.carrier) (hs : SplittingNumberEqAleph1In N.carrier)
    (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) :
    (withQSet true false true true true false false sh).Holds N.carrier :=
  (InvariantValues.of_large (iff_of_true rfl hs)
    (iff_of_false Bool.false_ne_true (not_not_intro hb)) (iff_of_true rfl hcov)
    (iff_of_true rfl hn) (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)).holds_withQSet hc hQ
      (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb) hT

/-- **A `Q`-set and a Souslin tree with `𝔟 = 𝔰 = ℵ₁` and inseparable steps.** In one model
`𝔰, 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and a Souslin tree, `𝔠 = ℵ₂`,
and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_qset_narrow_tree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet true false true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier := by
  obtain ⟨M₀, hGCH, T, hT, hST, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨N, hsub, hc, hI, hQ, hcov, hn, hb, hs, -, h⟩ := exists_narrow_model False M₀ hGCH
  exact ⟨N, holds_smallBounding hc hQ hcov hn hb hs (iff_of_false Bool.false_ne_true
    (not_not_intro ⟨T, hsub hT, h id T hT hST⟩)), hc, hI⟩

/-- **A `Q`-set without Souslin trees with `𝔟 = 𝔰 = ℵ₁` and inseparable steps.** In one model
`𝔰, 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with an uncountable `Q`-set and no Souslin trees,
`𝔠 = ℵ₂`, and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_qset_narrow_noTree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet true false true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier := by
  obtain ⟨M₀, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨N, -, hc, hI, hQ, hcov, hn, hb, hs, h, -⟩ := exists_narrow_model True M₀ hGCH
  exact ⟨N, holds_smallBounding hc hQ hcov hn hb hs (iff_of_true rfl (h trivial)), hc, hI⟩

assert_standard_axioms realised_qset_narrow_tree_inseparableSteps
assert_standard_axioms realised_qset_narrow_noTree_inseparableSteps

end TopologyByExample.Forcing
