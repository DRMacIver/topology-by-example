/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.EfimovSpace.Avoiding
public import TopologyByExample.Forcing.EfimovSpace.Bridge
public import TopologyByExample.Forcing.EfimovSpace.Cohen
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TreeSplittingRule
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.HechlerQSet.Preserve
import TopologyByExample.Forcing.IndependentSplitting.Reals
import TopologyByExample.Forcing.IndependentSplitting.Rows
import TopologyByExample.Forcing.JointProfiles.FiniteSupport

/-!
# A hereditarily separable compact space without convergent sequences where `𝔰 = ℵ₁ < 𝔟`

Add Cohen reals at the limit stages and use at the successor stages the posets which avoid the
ideals given by the subsets of a fixed set of `ℵ₁` reals. The last model has an uncountable `Q`-set
and a Souslin tree, and in it `𝔰 = ℵ₁`, `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger, and there is a system
of nodes with refinements. So the properties `A`, `B` and `K` fail there.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Book Hechler UniverseProfile CccPrecaliber IndependentSplitting

variable {M : CTM.{u}} {S : Setup M} {B : Book M} {G : Set ZFSet.{u}}

/-- The iterand at the successor stage after `a` is a copy of the poset given by the bookkeeping
function at `a`. -/
theorem IsAvoidingBook.alwaysCopy (hB : IsAvoidingBook S B) {a F₀ : ZFSet.{u}}
    (ha : a ∈ aleph2In M.carrier) (h : ZFSet.pair a F₀ ∈ S.raw) :
    Avoid.AlwaysCopy M B.mem B.func S.fam F₀ (apply B.f (insert a a)) (succ_mem_aleph2In ha) :=
  fun K hK ↦ by
  obtain ⟨F, -, h1, h2⟩ := (hB _ (succ_mem_aleph2In ha) K hK).of_succ
  obtain rfl := (isFunction_of_isFunc S.raw_func).2 _ _ _ h1 h
  exact h2

/-- An eventually splitting sequence of the ground model survives the iteration. -/
theorem IsAvoidingBook.splittingNumberEqAleph1In (hB : IsAvoidingBook S B) (hCH : CHIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  obtain ⟨A, hA, hs⟩ := exists_eventuallySplits hCH
  have h := Avoid.eventuallySplits_mixed M B.mem B.func hA hs (fun β hβ ↦
    ⟨hB.good hβ, fun K hK ↦ ?_⟩) _ B.index_top G hG
  · rw [← ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG] at h
    exact EventuallySplits.splittingNumberEqAleph1In (subset_genericExtension _ hG.one_mem hA) h
  · have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    rcases hB β hβ K hK with ⟨-, h⟩ | ⟨a, -, -, F₀, -, h1, h⟩
    · exact .inl (countableTraces_cohen h)
    · exact .inr (.inr ⟨_, hsub S.codes.B_mem, _, fsEvalRel_mem_ext hsub
        (ZFSet.pair_mem_prod.mp (S.raw_func.1 h1)).2
          (genericSet_mem_genericExtension _ hK.toIsFilter), h⟩)

/-- **Systems of nodes with refinements where `𝔰 = ℵ₁ < 𝔟`, with an uncountable `Q`-set and a
Souslin tree.** There is a model with the full profile of the row in which `𝔠 = ℵ₂` and there is a
system of nodes with refinements. -/
theorem exists_ctm_refinedSplitting_hechler_qSet :
    ∃ N : CTM.{u}, (withQSet true true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨raw, hr, hrf, hhit⟩ := exists_fsBookkeeping_of_gch (hM.gch rfl)
  have hhit' (F₀) (hF₀ : F₀ ∈ fsNicePreorders M.carrier) (α₀) (hα : α₀ ∈ aleph2In M.carrier) :
      ∃ a ∈ aleph2In M.carrier, α₀ ∈ a ∧ ZFSet.pair a F₀ ∈ raw := by
    obtain ⟨a, ha, h1, rfl⟩ := hhit F₀ hF₀ α₀ hα
    exact ⟨a, ha, h1, pair_apply_mem (isFunction_of_isFunc hrf)
      ((dom_eq_of_isFunc hrf).symm ▸ ha)⟩
  obtain ⟨S, rfl⟩ := exists_setup M hr hrf
  obtain ⟨B, hB⟩ := exists_isAvoidingBook hM.ch S
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (ForcingPoset.one_mem_P _)
  have hs := hB.splittingNumberEqAleph1In hM.ch hG
  have hcopy (F₀) (hF₀ : F₀ ∈ fsNicePreorders M.carrier) (α₀) (hα : α₀ ∈ aleph2In M.carrier) :
      ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
        Avoid.AlwaysCopy M B.mem B.func S.fam F₀ (apply B.f α) hα := by
    obtain ⟨a, ha, h1, h2⟩ := hhit' F₀ hF₀ α₀ hα
    exact ⟨_, _, ZFSet.mem_insert_of_mem _ h1, hB.alwaysCopy ha h2⟩
  obtain ⟨hb, hC⟩ := not_bounding_and_not_meagreCovering M B.mem B.func hM.ch S.codes.B_mem
    (hcopy _ bad_mem) hG
  have hc := continuumEqAleph2In_of_ccc hM.ch (fsIter_hasCCC M B.mem B.func _ B.index_top)
    hasInjectionIn_fsDomain_aleph2 hG fun h ↦ hb (chIn_implies_boundingNumberEqAleph1In h)
  have hQ : ExistsQSetIn (M.extend _ hG).carrier :=
    Avoid.existsQSetIn M B.mem B.func S.codes (Ψ := fun _ _ ↦ False) (p := ∅)
      (fun _ _ h ↦ h.elim) (fun F₀ hF₀ α₀ hα _ ↦ hcopy F₀ hF₀ α₀ hα) hG
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hTG := fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
    (fun β hβ _ K hK ↦ hB.isSigmaCentredIn hβ hK) B.index_top hG hT hTS
  exact ⟨_, (InvariantValues.of_large_bounding (iff_of_true rfl hs) hb hC).holds_withQSet hc hQ
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs)
    (iff_of_false Bool.false_ne_true (not_not_intro
      ⟨T, subset_genericExtension _ hG.one_mem hT, hTG⟩)), hc, hB.refinedSplittingIn hM.ch hG⟩

/-- **The failure of `A`, `B` and `K` where `𝔰 = ℵ₁ < 𝔟` with an uncountable `Q`-set.** Some closed
sentence refutes `A`, `B` and `K` if it holds in the universe, and it holds in a model with an
uncountable `Q`-set and a Souslin tree in which `𝔰 = ℵ₁`, `𝔠 = 2^ℵ₁ = ℵ₂` and
`𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`. -/
theorem exists_sentence_refutes_hechler_qSet : ∃ φ : ZFFormula, φ.IsSentence ∧
    (Satisfies (Set.univ : Set ZFSet.{0}) φ →
      ¬ UniverseProperty.A ∧ ¬ UniverseProperty.B ∧ ¬ UniverseProperty.K) ∧
    ∃ N : CTM.{0}, (withQSet true true true true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ Satisfies N.carrier φ := by
  obtain ⟨φ, hφ, h⟩ := RefinedSplittingIn.exists_sentence
  refine ⟨φ, hφ, fun hu ↦ ?_, ?_⟩
  · have ht := ((h _).mp hu).treeSplitting
    exact ⟨UniverseRules.treeSplitting_imp_not_A ht, UniverseRules.treeSplitting_imp_not_B ht,
      UniverseRules.treeSplitting_imp_not_K ht⟩
  · obtain ⟨N, hN, hc, hR⟩ := exists_ctm_refinedSplitting_hechler_qSet.{0}
    exact ⟨N, hN, hc, (h _).mpr hR⟩

assert_standard_axioms exists_ctm_refinedSplitting_hechler_qSet
assert_standard_axioms exists_sentence_refutes_hechler_qSet

end TopologyByExample.Forcing.EfimovSpace
