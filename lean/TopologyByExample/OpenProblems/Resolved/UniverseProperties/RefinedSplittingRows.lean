/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.IndependentSplitting.Rows
public import TopologyByExample.Forcing.EfimovSpace.Bridge
public import TopologyByExample.Forcing.EfimovSpace.Persist
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TreeSplittingRule
import TopologyByExample.Forcing.JointProfiles.FiniteSupport
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.EfimovSpace.Model
import all TopologyByExample.Forcing.IndependentSplitting.Rows
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# A hereditarily separable compact space without convergent sequences in three rows

The three models of the independent splitting principle have systems of nodes with refinements. A
closed sentence expresses the existence of such a system. If it holds in the universe, then some
infinite hereditarily separable, completely normal compact Hausdorff space has no nontrivial
convergent sequences, and so the properties `A`, `B` and `K` of the universe fail.

* `exists_ctm_refinedSplitting_tree`, `exists_ctm_refinedSplitting_qSet`: the models, with their
  profiles;
* `exists_sentence_refutes`: one sentence which holds in the three models and refutes `A`, `B`
  and `K`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Book UniverseProfile CccPrecaliber IndependentSplitting

/-- If a last step changes the value of `2^ℵ₁ = 𝔠`, then it is the collapse, and the system of nodes
keeps its refinements. -/
private theorem refined_of_lastStep {W N : CTM.{u}} (h : LastStep W N)
    (hW : ¬ PowerAleph1EqContinuumIn W.carrier) (hN : PowerAleph1EqContinuumIn N.carrier)
    (hI : RefinedSplittingIn W.carrier) : RefinedSplittingIn N.carrier := by
  cases h with
  | refl => exact hI
  | souslinTree hS hT hG =>
    exact (hW ((souslinTree_powerAleph1EqContinuumIn_iff W hS hT hG).mp hN)).elim
  | collapse hG =>
    exact hI.of_noNewAleph1Sequences (collapseAleph2_noNewAleph1Sequences W _ hG)

/-- **Systems of nodes with refinements, a Souslin tree and no uncountable `Q`-set.** There is a
model with the full profile of the row, for either value of `2^ℵ₁ > 𝔠`, in which `𝔠 = ℵ₂`, the
independent splitting principle holds and there is a system of nodes with refinements. -/
theorem exists_ctm_refinedSplitting_tree (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ IndependentSplittingIn N.carrier ∧
        RefinedSplittingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have h2 := aleph2In_mem (M := M.carrier)
  have hbN := trans (fsNicePreorders_mem (M := M.carrier)) (bad_mem (M := M))
  let raw : ZFSet.{u} := ZFSet.prod (aleph2In M.carrier) {bad M}
  have hrm {a : ZFSet.{u}} (ha : a ∈ aleph2In M.carrier) : ZFSet.pair a (bad M) ∈ raw :=
    ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mpr rfl⟩
  obtain ⟨S, hS⟩ := exists_setup M (raw := raw) (prod_mem h2 (singleton_mem hbN))
    ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ bad_mem⟩,
    fun a ha ↦ ⟨_, hrm ha, fun b hb ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hb).2⟩⟩
  obtain ⟨B, hB⟩ := exists_isBook hM.ch S
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (ForcingPoset.one_mem_P _)
  have h := result hB hM.diamond (fun α₀ hα ↦ ⟨_, succ_mem_aleph2In hα, ZFSet.mem_insert _ _,
    hS ▸ hrm (succ_mem_aleph2In hα)⟩) hG
  have hR := hB.refinedSplittingIn hM.ch hM.diamond hG
  have hccc := fsIter_hasCCC M B.mem B.func _ B.index_top
  have hp := mt (hM.power_iff_of_ccc hccc hasInjectionIn_fsDomain_aleph2 hG h.continuum).mp
    (hM.large rfl)
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hTG : ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
    ⟨T, subset_genericExtension _ hG.one_mem hT, h.trees T hT hTS⟩
  have hcell := h.values.cell_withTree true h.continuum (iff_of_true rfl hp)
  cases power
  · obtain ⟨N, hN, hv⟩ := exists_withTree_of_power false _ hcell hTG h.continuum
    refine ⟨N, hv, hN.continuumEqAleph2In h.continuum, of_lastStep hN hp ?_ h.principle,
      refined_of_lastStep hN hp ?_ hR⟩ <;>
    · by_contra hno
      exact Bool.false_ne_true (hv.largePower.mpr hno)
  · exact ⟨_, holds_of_power hcell hTG, h.continuum, h.principle, hR⟩

/-- **Systems of nodes with refinements, an uncountable `Q`-set and a Souslin tree.** There is a
model with the full profile of the row in which `𝔠 = ℵ₂`, the independent splitting principle holds
and there is a system of nodes with refinements. -/
theorem exists_ctm_refinedSplitting_qSet :
    ∃ N : CTM.{u}, (withQSet false true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ IndependentSplittingIn N.carrier ∧
        RefinedSplittingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨raw, hr, hrf, hhit⟩ := exists_fsBookkeeping_of_gch (hM.gch rfl)
  have hhit' (F₀) (hF₀ : F₀ ∈ fsNicePreorders M.carrier) (α₀) (hα : α₀ ∈ aleph2In M.carrier) :
      ∃ a ∈ aleph2In M.carrier, α₀ ∈ a ∧ ZFSet.pair a F₀ ∈ raw := by
    obtain ⟨a, ha, h1, rfl⟩ := hhit F₀ hF₀ α₀ hα
    exact ⟨a, ha, h1, pair_apply_mem (isFunction_of_isFunc hrf)
      ((dom_eq_of_isFunc hrf).symm ▸ ha)⟩
  obtain ⟨S, rfl⟩ := exists_setup M hr hrf
  obtain ⟨B, hB⟩ := exists_isBook hM.ch S
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (ForcingPoset.one_mem_P _)
  have h := result hB hM.diamond (hhit' _ bad_mem) hG
  have hQ : ExistsQSetIn (M.extend _ hG).carrier :=
    Avoid.existsQSetIn M B.mem B.func S.codes (Ψ := fun _ _ ↦ False) (p := ∅)
      (fun _ _ h ↦ h.elim) (fun F₀ hF₀ α₀ hα _ ↦ by
        obtain ⟨a, ha, h1, h2⟩ := hhit' F₀ hF₀ α₀ hα
        exact ⟨_, _, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ h1),
          hB.alwaysCopy ha h2⟩) hG
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  exact ⟨_, h.values.holds_withQSet h.continuum hQ h.principle.towerNumberEqAleph1In
    (iff_of_false Bool.false_ne_true (not_not_intro
      ⟨T, subset_genericExtension _ hG.one_mem hT, h.trees T hT hTS⟩)), h.continuum, h.principle,
    hB.refinedSplittingIn hM.ch hM.diamond hG⟩

/-- **The failure of `A`, `B` and `K` in three rows.** Some closed sentence refutes `A`, `B` and `K`
if it holds in the universe, and it holds in models with a Souslin tree in which `𝔱 = ℵ₁`, `𝔠 = ℵ₂`
and `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`: without uncountable `Q`-sets for both values of `2^ℵ₁ > 𝔠`, and
with an uncountable `Q`-set. -/
theorem exists_sentence_refutes : ∃ φ : ZFFormula, φ.IsSentence ∧
    (Satisfies (Set.univ : Set ZFSet.{0}) φ →
      ¬ UniverseProperty.A ∧ ¬ UniverseProperty.B ∧ ¬ UniverseProperty.K) ∧
    (∀ power, ∃ N : CTM.{0},
      (withTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Satisfies N.carrier φ) ∧
    ∃ N : CTM.{0}, (withQSet false true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Satisfies N.carrier φ := by
  obtain ⟨φ, hφ, h⟩ := RefinedSplittingIn.exists_sentence
  refine ⟨φ, hφ, fun hu ↦ ?_, fun power ↦ ?_, ?_⟩
  · have ht := ((h _).mp hu).treeSplitting
    exact ⟨UniverseRules.treeSplitting_imp_not_A ht, UniverseRules.treeSplitting_imp_not_B ht,
      UniverseRules.treeSplitting_imp_not_K ht⟩
  · obtain ⟨N, hN, hc, -, hR⟩ := exists_ctm_refinedSplitting_tree.{0} power
    exact ⟨N, hN, hc, (h _).mpr hR⟩
  · obtain ⟨N, hN, hc, -, hR⟩ := exists_ctm_refinedSplitting_qSet.{0}
    exact ⟨N, hN, hc, (h _).mpr hR⟩

assert_standard_axioms exists_ctm_refinedSplitting_tree
assert_standard_axioms exists_ctm_refinedSplitting_qSet
assert_standard_axioms exists_sentence_refutes

end TopologyByExample.Forcing.EfimovSpace
