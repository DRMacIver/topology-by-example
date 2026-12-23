/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.HechlerSouslin.Traces
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.EfimovSpace.Bridge
public import TopologyByExample.Forcing.EfimovSpace.Avoiding
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TreeSplittingRule
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.HechlerQSet.Preserve
import TopologyByExample.Forcing.IndependentSplitting.Reals
import TopologyByExample.Forcing.JointProfiles.FiniteSupport
import TopologyByExample.Forcing.MixedIteration.Basic
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Ground
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.IndependentSplitting.Rows

/-!
# A hereditarily separable compact space without convergent sequences where `𝔰 = ℵ₁ < 𝔟`

Add Cohen reals at the limit stages and use at the successor stages the posets which avoid the
ideals given by the subsets of a fixed set of `ℵ₁` reals. The last model has an uncountable `Q`-set
and a Souslin tree, and in it `𝔰 = ℵ₁`, `𝔟`, `cov(ℳ)` and `non(ℳ)` are larger, and there is a system
of nodes with refinements. So the properties `A`, `B` and `K` fail there.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel Book Hechler UniverseProfile CccPrecaliber IndependentSplitting

variable {M : CTM.{u}} {S : Setup M} {B : Book M} {G : Set ZFSet.{u}}

/-! ### The traces of the finite partial functions -/

/-- Compatibility of coded finite partial functions. -/
private theorem meets_iff {R κ ζ p q : ZFSet.{u}} (h : IsCohenOrder M S.c R)
    (hκ : κ ∈ aleph1In M.carrier) (hζ : ζ ∈ aleph1In M.carrier) (hp : p ∈ cohen M.carrier)
    (hq : q ∈ cohen M.carrier) (h1 : ZFSet.pair κ p ∈ S.c) (h2 : ZFSet.pair ζ q ∈ S.c) :
    Meets (aleph1In M.carrier) R κ ζ ↔ ∃ r ∈ cohen M.carrier, p ⊆ r ∧ q ⊆ r := by
  constructor
  · rintro ⟨ρ, hρ, h3, h4⟩
    obtain ⟨r, hr, h5⟩ := S.code.total ρ hρ
    exact ⟨r, hr, (h.le_iff hρ hκ hr hp h5 h1).mp h3, (h.le_iff hρ hζ hr hq h5 h2).mp h4⟩
  · rintro ⟨r, hr, h3, h4⟩
    obtain ⟨ρ, hρ, h5⟩ := S.code.surj r hr
    exact ⟨ρ, hρ, (h.le_iff hρ hκ hr hp h5 h1).mpr h3, (h.le_iff hρ hζ hr hq h5 h2).mpr h4⟩

/-- The order of the finite partial functions has countable traces. -/
theorem countableTraces_cohen {R : ZFSet.{u}} (h : IsCohenOrder M S.c R) :
    CountableTraces (aleph1In M.carrier) R := by
  intro δ hδ
  have hO := aleph1In_mem (M := M.carrier)
  have hOo := isOrdinal_aleph1In (M := M.carrier)
  have hc := S.code.mem
  have hQ := cohen_mem (N := M.carrier)
  have h2 := two_mem M.carrier
  -- a bound for the domains of the functions coded below `δ`
  obtain ⟨α, hα, hb⟩ := exists_countable_bound (trans hO hδ) (isCountableIn_of_mem_aleph1In hδ)
    (R := fun κ γ ↦ ∀ p ∈ cohen M.carrier, ZFSet.pair κ p ∈ S.c → ∀ ξ ∈ aleph1In M.carrier,
      ∀ i ∈ two, ZFSet.pair ξ i ∈ p → ξ ∈ γ) (by
        generalize cohen M.carrier = Q, aleph1In M.carrier = O, S.c = c, two = t at *
        tvdef) fun κ hκ ↦ by
    obtain ⟨p, hp, h1⟩ := S.code.total κ (hOo.isTransitive _ hδ hκ)
    obtain ⟨γ, hγ, h3⟩ := exists_finite_bound (N := M.carrier)
      (s := {ξ | ξ ∈ aleph1In M.carrier ∧ ∃ i ∈ two, ZFSet.pair ξ i ∈ p}) (by
        refine ((mem_cohen.mp hp).1.biUnion fun z _ ↦ (Set.Subsingleton.finite
          (s := {ξ | ∃ i, z = ZFSet.pair ξ i}) fun ξ ⟨i, h⟩ η ⟨j, h'⟩ ↦
            (ZFSet.pair_inj.mp (h.symm.trans h')).1)).subset ?_
        rintro ξ ⟨-, i, -, h⟩
        exact Set.mem_biUnion h ⟨i, rfl⟩) fun ξ h ↦ h.1
    refine ⟨γ, hγ, fun p' _ h1' ξ hξ i hi h4 ↦ h3 ξ ⟨hξ, i, hi, ?_⟩⟩
    exact S.code_unique _ _ _ h1 h1' ▸ h4
  have hb' {κ p : ZFSet.{u}} (hκ : κ ∈ δ) (hp : p ∈ cohen M.carrier) (h1 : ZFSet.pair κ p ∈ S.c)
      {ξ i : ZFSet.{u}} (h3 : ZFSet.pair ξ i ∈ p) : ξ ∈ α := by
    obtain ⟨γ, hγ, h4⟩ := hb κ hκ
    obtain ⟨hξ, hi⟩ := ZFSet.pair_mem_prod.mp ((mem_cohen.mp hp).2.1 h3)
    exact (hOo.mem hα).isTransitive _ hγ (h4 p hp h1 ξ hξ i hi h3)
  -- a bound for codes of the functions on subsets of `α`
  have hαt := prod_mem (trans hO hα) h2
  have hct : IsCountableIn M.carrier (b3FinSubsetsIn M.carrier (ZFSet.prod α two)) :=
    b3_hasInjectionIn_finSubsetsIn hαt omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (isCountableIn_prod (trans hO hα) h2 (isCountableIn_of_mem_aleph1In hα)
        (isCountableIn_of_finite h2 (((Set.finite_singleton _).insert _).subset
          fun x hx ↦ mem_two.mp hx)))
  obtain ⟨δ', hδ', hb₁⟩ := exists_countable_bound (b3FinSubsetsIn_mem hαt) hct
    (R := fun q γ ↦ q ∈ cohen M.carrier → ZFSet.pair γ q ∈ S.c) (by
      generalize cohen M.carrier = Q, S.c = c at *
      tvdef) fun q _ ↦ by
    by_cases hq : q ∈ cohen M.carrier
    · obtain ⟨γ, hγ, h1⟩ := S.code.surj q hq
      exact ⟨γ, hγ, fun _ ↦ h1⟩
    · exact ⟨α, hα, fun h ↦ (hq h).elim⟩
  refine ⟨δ', hδ', fun ζ hζ ↦ ?_⟩
  obtain ⟨q, hq, h1⟩ := S.code.total ζ hζ
  obtain ⟨hqf, hqs, hqu⟩ := mem_cohen.mp hq
  have hqq : q ∩ ZFSet.prod α two ⊆ q := fun z hz ↦ (ZFSet.mem_inter.mp hz).1
  have hq' : q ∩ ZFSet.prod α two ∈ cohen M.carrier := mem_cohen.mpr
    ⟨hqf.subset fun z hz ↦ hqq hz, fun z hz ↦ hqs (hqq hz), fun ξ h3 h4 ↦ hqu ξ (hqq h3) (hqq h4)⟩
  obtain ⟨ζ', hζ', h3⟩ := hb₁ _ (fin_of_subset hαt (hqf.subset fun z hz ↦ hqq hz)
    fun z hz ↦ (ZFSet.mem_inter.mp hz).2)
  replace h3 := h3 hq'
  refine ⟨ζ', hζ', fun κ hκ ↦ ?_⟩
  have hκO := hOo.isTransitive _ hδ hκ
  obtain ⟨p, hp, h4⟩ := S.code.total κ hκO
  rw [meets_iff h hκO hζ hp hq h4 h1,
    meets_iff h hκO (hOo.isTransitive _ hδ' hζ') hp hq' h4 h3]
  refine ⟨fun ⟨r, hr, h5, h6⟩ ↦ ⟨r, hr, h5, fun z hz ↦ h6 (hqq hz)⟩, fun ⟨r, hr, h5, h6⟩ ↦
    ⟨_, union_mem_cohen hp hq fun ξ j hj l hl h7 h8 ↦ ?_, fun z hz ↦ ZFSet.mem_union.mpr (.inl hz),
      fun z hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩⟩
  have h9 := h5 h7
  have h10 := h6 (ZFSet.mem_inter.mpr ⟨h8, ZFSet.pair_mem_prod.mpr ⟨hb' hκ hp h4 h7, hl⟩⟩)
  have hru := (mem_cohen.mp hr).2.2 ξ
  rcases mem_two.mp hj with rfl | rfl <;> rcases mem_two.mp hl with rfl | rfl
  exacts [rfl, (hru h9 h10).elim, (hru h10 h9).elim, rfl]

/-! ### The model -/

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
