/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.QSetIteration.Preserve
public import TopologyByExample.Forcing.RandomSplitting.Covering
public import TopologyByExample.Forcing.RandomSplitting.Reals
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.LargeCovering
import TopologyByExample.Forcing.IndependentSplitting.Rows
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.QSetIteration.Start
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# The independent splitting principle with `non(ℳ) = ℵ₁` and an uncountable `Q`-set

Start with a model of `GCH` with a Souslin tree, add `ω₁` Cohen reals, and iterate `ω₂` times with
finite supports, with Cohen reals at the limit stages and with almost disjoint coding at the other
stages. In the last model the independent splitting principle holds, the coded reals of the first
model form an uncountable `Q`-set, `non(ℳ) = ℵ₁`, `cov(ℳ) = 𝔠 = 2^ℵ₁ = ℵ₂` and there is a
Souslin tree.

* `exists_ctm_codingIteration`: the iteration with its data;
* `exists_ctm_codingIteration_profile`: the same with the full profile of the last model;
* `exists_ctm_independentSplitting_nonMeagre_qSet`: the row.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book Forcing.UniverseProfile CccPrecaliber

/-! ### The parameters -/

section Lists

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The finite partial functions can be listed in the type `ω₁`. -/
private theorem exists_cohenList : ∃ c ∈ V, ZFSet.IsFunc (aleph1In V) (cohen V) c ∧
    (∀ p ∈ cohen V, ∃ ξ ∈ aleph1In V, ZFSet.pair ξ p ∈ c) ∧ ZFSet.pair ∅ ∅ ∈ c := by
  have hO := aleph1In_mem (M := V)
  have hOt := prod_two_mem (N := V)
  have hOti : HasInjectionIn V (ZFSet.prod (aleph1In V) two) (aleph1In V) := by
    refine hasInjectionIn_trans hOt (prod_mem hO hO) hO (hasInjectionIn_of_subset hOt fun z hz ↦ ?_)
      (hasInjectionIn_card_prod_self hO isCardinalIn_aleph1In omega_subset_aleph1In)
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    refine ZFSet.pair_mem_prod.mpr ⟨ha, omega_subset_aleph1In ?_⟩
    rcases ZFSet.mem_pair.mp hb with rfl | rfl
    · exact ZFSet.omega_zero
    · exact (ZFSet.ext fun x ↦ by simp : insert ∅ ∅ = ({∅} : ZFSet.{u})) ▸
        ZFSet.omega_succ ZFSet.omega_zero
  have hcs : cohen V ⊆ finSubsetsIn V (ZFSet.prod (aleph1In V) two) := ZFSet.sep_subset
  have hci : HasInjectionIn V (cohen V) (aleph1In V) :=
    hasInjectionIn_trans cohen_mem (finSubsetsIn_mem hOt) hO
      (hasInjectionIn_of_subset cohen_mem hcs) (hasInjectionIn_finSubsetsIn hOt hO
        isCardinalIn_aleph1In omega_subset_aleph1In hOti)
  have h0 : ∅ ∈ cohen V := mem_cohen.mpr
    ⟨by simp, ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  exact Hechler.exists_pointed hO (cohen_mem (N := V)) (omega_subset_aleph1In ZFSet.omega_zero) h0
    (hasSurjectionIn_of_hasInjectionIn cohen_mem hO h0 hci)

/-- The conditions of the almost disjoint coding can be listed in the type `ω₁`. -/
theorem exists_isCodingList : ∃ s, IsCodingList V s := by
  have hO := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  have hF := finSubsetsIn_mem hw
  have hF' := finSubsetsIn_mem hO
  have hi1 : HasInjectionIn V (finSubsetsIn V ZFSet.omega) (aleph1In V) :=
    hasInjectionIn_trans hF hw hO (hasInjectionIn_finSubsetsIn hw hw (isCardinalIn_alephNatIn 0)
      (fun _ h ↦ h) isCountableIn_omega) (hasInjectionIn_of_subset hw omega_subset_aleph1In)
  have hi2 : HasInjectionIn V (finSubsetsIn V (aleph1In V)) (aleph1In V) :=
    hasInjectionIn_finSubsetsIn hO hO isCardinalIn_aleph1In omega_subset_aleph1In
      (hasInjectionIn_refl hO)
  have hi := hasInjectionIn_prod_of_bounds hO isCardinalIn_aleph1In omega_subset_aleph1In hF hF'
    hi1 hi2
  have h0 : ZFSet.pair ∅ ∅ ∈ coding V := ZFSet.pair_mem_prod.mpr
    ⟨empty_mem_finSubsetsIn hw, empty_mem_finSubsetsIn hO⟩
  obtain ⟨s, h1, h2, h3, h4⟩ := Hechler.exists_pointed hO (prod_mem hF hF')
    (omega_subset_aleph1In ZFSet.omega_zero) h0
      (hasSurjectionIn_of_hasInjectionIn (prod_mem hF hF') hO h0 hi)
  exact ⟨s, h1, h2, h3, h4⟩

end Lists

/-- The parameters of the iteration exist for each function `raw`. -/
theorem exists_isCodingSetup (M₀ M : CTM.{u}) (hs : M₀.carrier ⊆ M.carrier)
    (hO : aleph1In M.carrier = aleph1In M₀.carrier) {raw x i fam s : ZFSet.{u}}
    (hr : raw ∈ M.carrier)
    (hrf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) raw)
    (hY : Avoid.Codes M₀.carrier x i fam) (hl : IsCodingList M₀.carrier s) :
    ∃ e d c C, IsCodingSetup M M₀.carrier e d c raw C (codingRel M₀.carrier fam s)
      (codingSup M₀.carrier s) := by
  obtain ⟨e, he, hi⟩ := exists_isIndexing (N := M.carrier)
  obtain ⟨d, hd⟩ := IsBlocks.exists_isBlocks (N := M.carrier)
  obtain ⟨c, hc, hcf, hcs, hc0⟩ := exists_cohenList (V := M₀.carrier)
  have hcF := isFunction_of_isFunc hcf
  have hQ : cohen M.carrier = cohen M₀.carrier := cohen_eq hO
  obtain ⟨k, z, hT⟩ := exists_cohenTable hY hc hcf hcs hc0
  rw [show codeSupp (aleph1In M₀.carrier) c (fun _ _ ↦ False) = ∅ from
    (ZFSet.eq_empty _).mpr fun y hy ↦ by
      obtain ⟨_, _, _, _, _, h⟩ := ZFSet.mem_pairSep.mp hy
      exact h] at hT
  obtain ⟨k', z', hT', hT''⟩ := exists_codingTable hY.B_mem hl.mem hl.func hl.surj hl.zero
  exact ⟨e, d, c, _, {
    ground := hs
    aleph1 := hO
    indexing := hi
    e_mem := he
    blocks := hd
    code := by
      refine ⟨hs hc, fun ξ hξ ↦ ?_, fun q hq ↦ ?_⟩
      · obtain ⟨q, hq, -⟩ := hcf.2 ξ (hO ▸ hξ)
        exact ⟨q, hQ ▸ (ZFSet.pair_mem_prod.mp (hcf.1 hq)).2, hq⟩
      · rw [hO]
        exact hcs q (hQ ▸ hq)
    code_unique := fun ξ p q h1 h2 ↦ hcF.2 _ _ _ h1 h2
    raw_mem := hr
    raw_func := hrf
    cohen_order := by
      intro ξ hξ η hη
      rw [hO] at hξ hη
      rw [hQ]
      refine pair_mem_pairSep.trans ⟨fun ⟨_, _, h⟩ ↦ ?_, ?_⟩
      · obtain ⟨p, hp, -⟩ := hcf.2 ξ hξ
        obtain ⟨q, hq, -⟩ := hcf.2 η hη
        rw [apply_eq_of_mem hcF hp, apply_eq_of_mem hcF hq] at h
        exact ⟨p, (ZFSet.pair_mem_prod.mp (hcf.1 hp)).2, q,
          (ZFSet.pair_mem_prod.mp (hcf.1 hq)).2, hp, hq, h⟩
      · rintro ⟨p, -, q, -, hp, hq, h⟩
        rw [apply_eq_of_mem hcF hp, apply_eq_of_mem hcF hq]
        exact ⟨hξ, hη, h⟩
    cohen_sub := Filling.pairSep_subset
    cohen_table := ⟨k, z, hT⟩
    table := ⟨k', z', hT', hT''⟩
    support := Filling.pairSep_subset }⟩

/-! ### The models -/

/-- The iterands are linked in the sense of the iterations for `Q`-sets. -/
theorem IsCodingSetup.tame {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] {B : Book M}
    {e d c raw C L D : ZFSet.{u}} (S : IsCodingSetup M V e d c raw C L D)
    (hB : IsCodingBook raw C L D B) {E : EscapeData.{u}} (hW : E.W = aleph1In V)
    (hZ : E.Z = powersetIn V ZFSet.omega) (hF : E.F = finSubsetsIn V ZFSet.omega)
    (I : ZFSet.{u}) : B.Tame E I := by
  intro β hβ _ K hK
  have hN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hVN := S.ground.trans hN
  obtain ⟨L', D', k, z, hT, hD, v, hv, hR⟩ := S.exists_twist (N := (M.extend _ hK).carrier)
    (hB β hβ K hK) hN (genericSet_mem_genericExtension _ hK.toIsFilter)
  have hO := hVN (aleph1In_mem (M := V))
  have hw := omega_mem (M := (M.extend _ hK).carrier)
  exact .inl ⟨_, pull_mem hO (hVN hT.D_mem) hv (hVN hT.c_mem) hw, _,
    pull_mem hO (hVN hT.D_mem) hv (hVN hT.z_mem) (hVN (powersetIn_mem omega_mem)),
      hR ▸ hT.linked hD hW hZ hF⟩

/-- **The iteration with its data.** The model `M` is the extension of the model `M₀` of `GCH` by
`ω₁` Cohen reals, and `B` is an iteration over `M` with coding for a table of `M₀`. -/
theorem exists_ctm_codingIteration (M₀ : CTM.{u}) (hGCH₀ : GCHIn M₀.carrier) :
    ∃ (M : CTM.{u}) (e d c raw C L D : ZFSet.{u}) (B : Book M) (G : Set ZFSet.{u})
      (hG : IsGeneric (B.poset B.index_top) G),
      IsCodingSetup M M₀.carrier e d c raw C L D ∧ IsCodingBook raw C L D B ∧
      CHIn M₀.carrier ∧ GCHIn M.carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧ ExistsQSetIn (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
      ∀ T ∈ M₀.carrier, IsBinarySouslinTreeIn M₀.carrier T →
        IsBinarySouslinTreeIn (M.extend _ hG).carrier T := by
  obtain ⟨M, E, h₀, hTree₀⟩ := exists_cohenStart M₀ hGCH₀
  have hFc := h₀.isCountableIn_prod_finite rndBinSeqs_mem isCountableIn_rndBinSeqs
  obtain ⟨⟨hsub₀, h1₀, hd, hesc, ⟨j, hj, hJ⟩, hW, hdL, hdZ, hdF⟩, hCH₀, hGCH⟩ := h₀
  have hω₀ : ZFSet.omega.{u} ∈ M₀.carrier := omega_mem
  obtain ⟨raw, hr, hrf, hhit⟩ := exists_fsBookkeeping_of_gch hGCH
  obtain ⟨x, i, fam, hY⟩ := Avoid.exists_codes (N := M₀.carrier)
  obtain ⟨s, hs⟩ := exists_isCodingList (V := M₀.carrier)
  obtain ⟨e, d, c, C, S⟩ := exists_isCodingSetup M₀ M hsub₀ h1₀ hr hrf hY hs
  obtain ⟨B, hB⟩ := S.exists_isCodingBook
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hccc := fsIter_hasCCC M B.mem B.func _ B.index_top
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hG
  have hcov := S.not_meagreCoveringEqAleph1In hB hG
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M _ hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  have hP := powersetIn_mem (omega_mem (M := (M.extend _ hG).carrier))
  have h2 : HasInjectionIn (M.extend _ hG).carrier (aleph2In (M.extend _ hG).carrier)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hP aleph1In_mem fun h ↦
      hcov (chIn_implies_meagreCoveringEqAleph1In h)
  refine ⟨M, e, d, c, raw, C, _, _, B, G, hG, S, hB, hCH₀, hGCH, ⟨h2, h0⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem hP h1 h2,
      S.existsQSetIn hs hY hB (fun F₀ hF₀ α₀ hα₀ ↦ ?_) hG, hcov, ?_, fun T hT hST ↦ ?_⟩
  · obtain ⟨a, ha, h3, rfl⟩ := hhit F₀ hF₀ α₀ hα₀
    exact ⟨a, ha, h3, pair_apply_mem (isFunction_of_isFunc hrf)
      ((dom_eq_of_isFunc hrf).symm ▸ ha)⟩
  · have h := Book.escapes_extend hd hW hj hJ hFc
      (S.tame hB (hW.trans h1₀) hdZ hdF _) hesc _ B.index_top G hG
    refine h.meagreUniformityEqAleph1In (hd.mono hMN) (hW.trans h1N.symm) ?_ ?_ ?_
    · rw [hdL]
      exact fun x hx ↦ have h := mem_cantorRealsIn.mp hx; mem_cantorRealsIn.mpr ⟨hMN h.1, h.2⟩
    · rw [hdZ]
      exact (mem_powersetIn hω₀).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
    · rw [hdF]
      exact empty_mem_finSubsetsIn hω₀
  · exact fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
      (fun β hβ _ K hK ↦ S.isSigmaCentredIn hB hβ hK) B.index_top hG (hsub₀ hT) (hTree₀ T hT hST)

/-- The iteration with coding, with the full profile of the last model. -/
theorem exists_ctm_codingIteration_profile :
    ∃ (M₀ M : CTM.{u}) (e d c raw C L D : ZFSet.{u}) (B : Book M) (G : Set ZFSet.{u})
      (hG : IsGeneric (B.poset B.index_top) G),
      IsCodingSetup M M₀.carrier e d c raw C L D ∧ IsCodingBook raw C L D B ∧
      CHIn M₀.carrier ∧ GCHIn M.carrier ∧
      (withQSet true false true true false false false false).Holds (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier := by
  obtain ⟨M₀, hGCH, T, hT, hST, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨M, e, d, c, raw, C, L, D, B, G, hG, S, hB, hCH, hGCH', h, hp, hQ, hc, hn, hTr⟩ :=
    exists_ctm_codingIteration M₀ hGCH
  refine ⟨M₀, M, e, d, c, raw, C, L, D, B, G, hG, S, hB, hCH, hGCH', ?_, h⟩
  have hTN : ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
    ⟨T, subset_genericExtension _ hG.one_mem (S.ground hT), hTr T hT hST⟩
  have hs := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn
  have h0 := continuumEqAleph2In_implies_not_chIn h
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hc
  have hBo := not_borelIn_of_not_meagreCoveringEqAleph1In hc
  have hPa := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine holds_of_cell ?_ (by simp [withQSet, hTN]) (by simp [withQSet, hQ])
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) rfl rfl
  constructor <;> simp [withQSet, withTree, *]

/-- **The independent splitting principle, `non(ℳ) = ℵ₁`, a `Q`-set and a Souslin tree.** There is a
model with the full profile of the row in which `𝔠 = ℵ₂` and the independent splitting principle
holds. -/
theorem exists_ctm_independentSplitting_nonMeagre_qSet :
    ∃ N : CTM.{u}, (withQSet true false true true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ IndependentSplittingIn N.carrier := by
  obtain ⟨M₀, M, e, d, c, raw, C, L, D, B, G, hG, S, hB, hCH, -, hN, hc⟩ :=
    exists_ctm_codingIteration_profile.{u}
  exact ⟨_, hN, hc, S.independentSplittingIn hB hCH hG⟩

end TopologyByExample.IndependentSplitting
