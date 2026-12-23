/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.QSetIteration.Ground
public import TopologyByExample.Forcing.TightnessKept.Iterate
import TopologyByExample.Forcing.TightnessKept.Continuum
import all TopologyByExample.Forcing.JointProfiles.Continuum

/-!
# Inseparable steps with an uncountable `Q`-set

In the finite support iteration which makes the reals of a model of `GCH` a `Q`-set and keeps
`non(ℳ) = ℵ₁`, each iterand is linked or is a Souslin tree. A linked poset is locally
compatible: the countably many sets of conditions are given by a colour and a finite set which is
disjoint from the label. So in the final model every increasing `ω₁`-tower has inseparable steps.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- Linked relations are locally compatible. -/
theorem Linked.exists_locallyCompatible {N : Set ZFSet.{u}} [TransitiveModel N]
    {d : EscapeData.{u}} {R c e : ZFSet.{u}} (h : Linked d R c e) (hd : d.In N) (hc : c ∈ N)
    (he : e ∈ N) (hF : IsCountableIn N d.F) : ∃ J ∈ N, ∃ V ∈ N, IsCountableIn N J ∧
      LocallyCompatible d.W R J V := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hdW := hd.W
  have hdZ := hd.Z
  have hdF := hd.F
  have hJ := prod_mem hω hdF
  let V := ZFSet.pairSep (fun ξ j ↦ ∃ n ∈ ZFSet.omega, ∃ O ∈ d.F, j = ZFSet.pair n O ∧
    ZFSet.pair ξ n ∈ c ∧ ∃ z ∈ d.Z, ZFSet.pair ξ z ∈ e ∧ ∀ i ∈ O, i ∉ z) d.W
      (ZFSet.prod ZFSet.omega d.F)
  have hV {ξ n O : ZFSet.{u}} : ZFSet.pair ξ (ZFSet.pair n O) ∈ V ↔
      ξ ∈ d.W ∧ n ∈ ZFSet.omega ∧ O ∈ d.F ∧ ZFSet.pair ξ n ∈ c ∧
        ∃ z ∈ d.Z, ZFSet.pair ξ z ∈ e ∧ Avoids O z := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, j, -, hj, n', hn', O', hO', hj', h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hj
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hj'
      exact ⟨ha, hn', hO', h⟩
    · rintro ⟨hξ, hn, hO, h⟩
      exact ⟨ξ, hξ, _, ZFSet.pair_mem_prod.mpr ⟨hn, hO⟩, rfl, n, hn, O, hO, rfl, h⟩
  refine ⟨_, hJ, V, pairSep_mem (by zfdef) hdW hJ,
    isCountableIn_prod hω hdF isCountableIn_omega hF, fun ζ hζ η hη hζη ↦ ?_⟩
  obtain ⟨n, hn, -⟩ := h.colour.2 η hη
  obtain ⟨z, hz, -⟩ := h.label.2 η hη
  have hn' := (ZFSet.pair_mem_prod.mp (h.colour.1 hn)).2
  have hz' := (ZFSet.pair_mem_prod.mp (h.label.1 hz)).2
  obtain ⟨O, hO, hOz, hcomp⟩ := h.compat ζ hζ η hη hζη n hn' hn z hz' hz
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hn', hO⟩, hV.mpr ⟨hη, hn', hO, hn, z, hz', hz, hOz⟩,
    fun ξ hξ hξV ↦ ?_⟩
  obtain ⟨-, -, -, hξn, z', hz', hξz, hOz'⟩ := hV.mp hξV
  exact hcomp ξ hξ hξn z' hz' hξz hOz'

/-- The natural numbers inject into the pairs of a finite sequence and a finite set. -/
theorem omega_injects_neighbourhoods {N : Set ZFSet.{u}} [TransitiveModel N] :
    HasInjectionIn N ZFSet.omega
      (ZFSet.prod rndBinSeqs (b3FinSubsetsIn N ZFSet.omega)) := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hF := b3FinSubsetsIn_mem hω
  have hmF {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : n ∈ b3FinSubsetsIn N ZFSet.omega := by
    refine (mem_finSubsetsIn_iff hω).mpr ⟨isOrdinal_omega.isTransitive _ hn, ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact (Set.finite_range fun i : Fin k ↦ zfNat.{u} i).subset fun x hx ↦ by
      obtain ⟨m, hm, rfl⟩ := mem_zfNat_nat_iff.mp hx
      exact ⟨⟨m, hm⟩, rfl⟩
  have h0 : (∅ : ZFSet.{u}) ∈ rndBinSeqs := empty_mem_rndBinSeqs
  have h0N := empty_mem N
  have hm {n j : ZFSet.{u}} : ZFSet.pair n j ∈ ZFSet.pairSep (fun n j ↦ j = ZFSet.pair ∅ n)
      ZFSet.omega (ZFSet.prod rndBinSeqs (b3FinSubsetsIn N ZFSet.omega)) ↔
        n ∈ ZFSet.omega ∧ j = ZFSet.pair ∅ n := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, b, -, he, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, rfl⟩
    · rintro ⟨hn, rfl⟩
      exact ⟨n, hn, _, ZFSet.pair_mem_prod.mpr ⟨h0, hmF hn⟩, rfl, rfl⟩
  refine ⟨_, pairSep_mem (by zfdef) hω (prod_mem rndBinSeqs_mem hF), ⟨fun z hz ↦ ?_,
    fun n hn ↦ ⟨_, hm.mpr ⟨hn, rfl⟩, fun j hj ↦ (hm.mp hj).2⟩⟩, fun n _ m _ j _ h h' ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · exact (ZFSet.pair_inj.mp ((hm.mp h).2.symm.trans (hm.mp h').2)).2

/-- Every iterand of a tame iteration is locally compatible or settles all questions. -/
theorem Book.Tame.keepsSteps {M : CTM.{u}} {B : Book M} {d : EscapeData.{u}} {I : ZFSet.{u}}
    (hB : B.Tame d I) (hd : d.In M.carrier) (hW : d.W = aleph1In M.carrier)
    (hF : IsCountableIn M.carrier d.F) : B.KeepsSteps I := by
  intro β hβ hg K hK
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  refine (hB β hβ hg K hK).imp (fun ⟨c, hc, e, he, h⟩ ↦ ?_) .inr
  obtain ⟨J, hJ, V, hV, hJc, hL⟩ :=
    h.exists_locallyCompatible (hd.mono hMK) hc he (hF.in_larger_model hMK)
  exact ⟨J, hJ, V, hV, hJc, hW ▸ hL⟩

/-- In the last model of the iteration increasing `ω₁`-towers have inseparable steps. -/
private theorem inseparableStepsIn_of_ready {M₀ M : CTM.{u}} {d : EscapeData.{u}} {B : Book M}
    {s : Prop} {G : Set ZFSet.{u}} {hG : IsGeneric (B.poset B.index_top) G}
    (h : M₀.carrier ⊆ M.carrier ∧ GCHIn M.carrier ∧ d.Z = powersetIn M₀.carrier ZFSet.omega ∧
      d.F = b3FinSubsetsIn M₀.carrier ZFSet.omega ∧ (∃ j ∈ M.carrier, IsJoin d j) ∧
      B.Ready d (ZFSet.prod rndBinSeqs d.F) s ∧ B.Tame d (ZFSet.prod rndBinSeqs d.F)) :
    InseparableStepsIn (M.extend _ hG).carrier := by
  obtain ⟨hsub, hGCH, -, hF, -, hr, hTame⟩ := h
  have hω₀ : ZFSet.omega.{u} ∈ M₀.carrier := omega_mem
  have hFc : IsCountableIn M₀.carrier (b3FinSubsetsIn M₀.carrier ZFSet.omega) :=
    b3_hasInjectionIn_finSubsetsIn hω₀ hω₀ (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega
  refine (hTame.keepsSteps hr.data hr.index (hF ▸ hFc.in_larger_model hsub)).inseparableStepsIn
    hr.questions ?_ (gchIn_implies_chIn hGCH) hG
  rw [hF]
  exact omega_injects_neighbourhoods.in_larger_model hsub

/-- The profile of a model with an uncountable `Q`-set in which `cov(ℳ) > ℵ₁ = non(ℳ)`. -/
private theorem holds {N : CTM.{u}} {sh : Bool} (hc : ContinuumEqAleph2In N.carrier)
    (hQ : ExistsQSetIn N.carrier) (hcov : ¬ MeagreCoveringEqAleph1In N.carrier)
    (hn : MeagreUniformityEqAleph1In N.carrier)
    (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) :
    (withQSet true false true true false false false sh).Holds N.carrier := by
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  exact (InvariantValues.of_large
    (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
    (iff_of_false Bool.false_ne_true (not_not_intro hb)) (iff_of_true rfl hcov)
    (iff_of_false Bool.false_ne_true (not_not_intro hn))
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov)
    (not_borelIn_of_not_meagreCoveringEqAleph1In hcov)).holds_withQSet hc hQ
      (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hb) hT

/-- **An uncountable `Q`-set and a Souslin tree with inseparable steps.** In one model
`𝔰, 𝔟, non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with an uncountable `Q`-set and a Souslin tree, `𝔠 = ℵ₂`,
and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_qset_tree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet true false true true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier := by
  obtain ⟨M₀, hGCH, T, hT, hST, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨M, d, B, G, hG, hd, hc, -, hQ, hcov, hn, -, h⟩ := exists_qset_iteration False M₀ hGCH
  exact ⟨_, holds hc hQ hcov hn (iff_of_false Bool.false_ne_true (not_not_intro
    ⟨T, subset_genericExtension _ hG.one_mem (hd.1 hT), h id T hT hST⟩)), hc,
    inseparableStepsIn_of_ready hd⟩

/-- **An uncountable `Q`-set without Souslin trees with inseparable steps.** In one model
`𝔰, 𝔟, non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with an uncountable `Q`-set and no Souslin trees,
`𝔠 = ℵ₂`, and increasing `ω₁`-towers have inseparable steps. -/
theorem realised_qset_noTree_inseparableSteps : ∃ N : CTM.{u},
    (withQSet true false true true false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ InseparableStepsIn N.carrier := by
  obtain ⟨M₀, hGCH, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨M, d, B, G, hG, hd, hc, -, hQ, hcov, hn, h, -⟩ := exists_qset_iteration True M₀ hGCH
  exact ⟨_, holds hc hQ hcov hn (iff_of_true rfl (h trivial)), hc,
    inseparableStepsIn_of_ready hd⟩

assert_standard_axioms InseparableSteps.separableCompletelyNormalTightness
assert_standard_axioms InseparableStepsIn.univ_iff
assert_standard_axioms InseparableStepsIn.exists_sentence
assert_standard_axioms inseparableStepsIn_of_chIn
assert_standard_axioms Book.KeepsSteps.inseparableStepsIn
assert_standard_axioms realised_qset_tree_inseparableSteps
assert_standard_axioms realised_qset_noTree_inseparableSteps

end TopologyByExample.Forcing
