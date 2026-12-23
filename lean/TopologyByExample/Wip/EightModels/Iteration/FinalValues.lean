/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Wip.EightModels.Iteration.EarlierStages
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.JointProfiles.FiniteSupport
import TopologyByExample.Forcing.Layer028

/-!
# Cardinal characteristics in the last extension

We consider an iteration of length `ω₂` over a model of CH in which cofinally many iterands consist
of trees guided by ultrafilters. In the last extension the continuum is `ℵ₂`, and no family of `ℵ₁`
functions is unbounded and no family of `ℵ₁` sets is splitting.

* `exists_stage_family`: a small family of subsets of a countable set belongs to an earlier stage.
* `TreeStage.isGeneric`, `TreeStage.subset`: the generic filter at a stage with trees.
* `CofinalTrees`: cofinally many iterands consist of trees guided by ultrafilters.
* `CofinalTrees.not_bounding`, `CofinalTrees.not_splitting`, `CofinalTrees.continuum`: the values.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler IndependentSplitting

variable {N : CTM.{u}} {i j K E W : ZFSet.{u}} {G : Set ZFSet.{u}} {D : GuideData N.carrier}
  {F : Frame N.carrier} {P Q : ForcingPoset N.carrier}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- **Small families appear at earlier stages.** -/
theorem exists_stage_family (hD : D.IsIteration) (hκ2 : D.κ = aleph2In N.carrier)
    (hbκ : D.b ⊆ D.κ) (hP : D.IsStage D.κ P) (hG : IsGeneric P G) (hW : W ∈ N.carrier)
    (hWc : IsCountableIn N.carrier W) (hE : E ∈ (N.extend P hG).carrier)
    (hEs : HasInjectionIn (N.extend P hG).carrier E (aleph1In (N.extend P hG).carrier))
    (hEW : ∀ x ∈ E, x ⊆ W) : ∃ β ∈ D.κ, ∀ j ∈ D.κ, β ⊆ j → ∀ Q : ForcingPoset N.carrier,
      D.IsStage j Q → ∀ hQG : IsGeneric Q (cutGen G j), ∀ x ∈ E,
        x ∈ (N.extend Q hQG).carrier := by
  have hsub : N.carrier ⊆ (N.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := aleph1In_mem (M := N.carrier)
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  rw [ccc_aleph1In_eq N P (hD.hasCCC D.cut_top hbκ hP) hG] at hEs
  obtain ⟨g, hg, hgi⟩ := hEs
  have hW₀ := hsub hW
  have h1₀ := hsub h1
  have hY : ZFSet.pairSep (fun ξ w ↦ ∃ x ∈ E, ZFSet.pair x ξ ∈ g ∧ w ∈ x) (aleph1In N.carrier) W ∈
      (N.extend P hG).carrier := pairSep_mem (by zfdef) h1₀ hW₀
  obtain ⟨β, hβ, h⟩ := exists_stage_mem hD hκ2 hbκ hP hG (prod_mem h1 hW)
    (hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In h1 hW
      (hasInjectionIn_of_subset h1 fun _ h ↦ h) (hasInjectionIn_trans hW hw h1 hWc
        (hasInjectionIn_of_subset hw omega_subset_aleph1In))) hY pairSep_subset
  refine ⟨β, hβ, fun j hj hβj Q hQ hQG x hx ↦ ?_⟩
  have hYj := h j hj hβj Q hQ hQG
  have hsubj : N.carrier ⊆ (N.extend Q hQG).carrier := subset_genericExtension _ hQG.one_mem
  obtain ⟨ξ, hξ⟩ : ∃ ξ, ZFSet.pair x ξ ∈ g :=
    ⟨_, pair_apply_mem (isFunction_of_isFunc hgi.1) ((dom_eq_of_isFunc hgi.1).symm ▸ hx)⟩
  have hξ1 := (ZFSet.pair_mem_prod.mp (hgi.1.1 hξ)).2
  have hξM := hsubj (trans h1 hξ1)
  have hs := sep_mem_of_definable (M := (N.extend Q hQG).carrier)
    (P := fun w ↦ ZFSet.pair ξ w ∈ ZFSet.pairSep (fun ξ w ↦ ∃ x ∈ E, ZFSet.pair x ξ ∈ g ∧ w ∈ x)
      (aleph1In N.carrier) W) (by zfdef) (hsubj hW)
  convert hs using 1
  ext w
  rw [ZFSet.mem_sep, pair_mem_pairSep]
  constructor
  · exact fun hw ↦ ⟨hEW x hx hw, hξ1, hEW x hx hw, x, hx, hξ, hw⟩
  · rintro ⟨-, -, -, y, hy, hyξ, hw⟩
    exact hgi.2 _ hx _ hy _ hξ1 hξ hyξ ▸ hw

/-- The iterand at the stage `j` above the base consists of trees guided by the ultrafilter named
by `K`. -/
structure TreeStage (D : GuideData N.carrier) (j : ZFSet.{u}) (Q : ForcingPoset N.carrier)
    (K : ZFSet.{u}) : Prop where
  stage : D.IsStage j Q
  mem : j ∈ D.κ
  base : j ∉ D.b
  names : NamesUltrafilter Q K
  entry : ∀ x, D.Ent j x ↔ Entry N.carrier Q.P Q.le K x
  rel : ∀ p x' x, D.Rel j p x' x ↔ EntryLe N.carrier Q.P Q.le K p x' x

namespace TreeStage

variable (h : TreeStage D j Q K) (hD : D.IsIteration) (hP : D.IsStage D.κ P) (hG : IsGeneric P G)

include h hD hP hG in
/-- The filter of the earlier stage is generic. -/
theorem cut : IsGeneric Q (cutGen G j) :=
  isGeneric_cutGen D.cut_top h.mem (GuideData.base_subset (D.κ_ord.mem h.mem) h.base)
    (hD.good D.cut_top) hP h.stage hG

include hD hP hG in
/-- The filter of trees at the stage is generic. -/
theorem isGeneric : IsGeneric (treePoset (N.extend Q (h.cut hD hP hG)).carrier
    (h.names.2 _ (h.cut hD hP hG))) (treeGen (N.extend Q (h.cut hD hP hG)).carrier
      (family N Q (h.cut hD hP hG) K) G j) :=
  isGeneric_treeGen D.cut_top h.mem (GuideData.base_subset (D.κ_ord.mem h.mem) h.base)
    (hD.good D.cut_top) hP h.stage h.names h.entry h.rel (hD.guide j h.mem h.base) hG _

include hD hP in
/-- The extension by the trees at the stage is contained in the last extension. -/
theorem subset : ((N.extend Q (h.cut hD hP hG)).extend _ (h.isGeneric hD hP hG)).carrier ⊆
    (N.extend P hG).carrier :=
  extend_tree_subset D.cut_top h.mem h.names hG _ _

end TreeStage

/-- Cofinally many iterands consist of trees guided by ultrafilters. -/
@[expose] def CofinalTrees (D : GuideData N.carrier) : Prop :=
  ∀ i ∈ D.κ, ∃ j, i ⊆ j ∧ ∃ Q K, TreeStage D j Q K

/-- The set of thin conditions has size at most `ℵ₂`. -/
theorem Follows.thin_top (hF : Follows D F R)
    (hD : D.IsIteration) (hκ2 : D.κ = aleph2In N.carrier) (hCH : CHIn N.carrier)
    (hZ : HasInjectionIn N.carrier F.Z.P (aleph1In N.carrier)) :
    HasInjectionIn N.carrier (D.thin D.κ) (aleph2In N.carrier) := by
  have hκM := D.κ_mem
  have hT := D.thin_mem hκM
  have hTP := powersetIn_mem hT
  have h1 := aleph1In_mem (M := N.carrier)
  have h2 := aleph2In_mem (M := N.carrier)
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hdef : Definable2 N.carrier fun j y ↦ y = D.thin j := by
    have h : Definable2 N.carrier fun j y ↦ (∀ p ∈ y, p ∈ D.conds j ∧ D.IsThin p) ∧
        ∀ p ∈ N.carrier, p ∈ D.conds j → D.IsThin p → p ∈ y := by
      zfdef [D.definable_mem_conds, D.definable_isThin]
    refine h.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun p ↦ ?_, fun h ↦ ?_⟩
    · rw [GuideData.mem_thin]
      exact ⟨h.1 p, fun hp ↦ h.2 p (D.mem_conds.mp hp.1).1.mem hp.1 hp.2⟩
    · rw [h]
      exact ⟨fun p hp ↦ D.mem_thin.mp hp, fun p _ hp hp' ↦ D.mem_thin.mpr ⟨hp, hp'⟩⟩
  have hthin {j : ZFSet.{u}} (hj : j ∈ D.κ) : D.thin j ∈ powersetIn N.carrier (D.thin D.κ) :=
    (mem_powersetIn hT).mpr ⟨D.thin_mem (D.stage_mem hj), fun p hp ↦ D.mem_thin.mpr
      ⟨D.conds_mono (D.κ_ord.isTransitive _ hj) (D.mem_thin.mp hp).1, (D.mem_thin.mp hp).2⟩⟩
  let f := ZFSet.pairSep (fun j y ↦ y = D.thin j) D.κ (powersetIn N.carrier (D.thin D.κ))
  have hf : f ∈ N.carrier := pairSep_mem hdef hκM hTP
  have hfm {j y : ZFSet.{u}} : ZFSet.pair j y ∈ f ↔ j ∈ D.κ ∧ y = D.thin j :=
    pair_mem_pairSep.trans ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, h.2 ▸ hthin h.1, h.2⟩⟩
  have hfn : IsFunction f := ⟨fun z hz ↦ by
      obtain ⟨a, -, b, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨a, b, rfl⟩, fun a b c hb hc ↦ (hfm.mp hb).2.trans (hfm.mp hc).2.symm⟩
  have hfd : dom f = D.κ := by
    ext j
    rw [mem_dom]
    exact ⟨fun ⟨y, hy⟩ ↦ (hfm.mp hy).1, fun hj ↦ ⟨_, hfm.mpr ⟨hj, rfl⟩⟩⟩
  have h := hasInjectionIn_sUnion_of_indexed_card h2 isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) hκM (hasInjectionIn_of_subset hκM (hκ2 ▸ fun _ h ↦ h)) hf hfn hfd
    fun j hj ↦ by
      have hjf := (hfm.mp (pair_apply_mem hfn (hfd.symm ▸ hj))).2
      rw [hjf]
      exact hasInjectionIn_trans (D.thin_mem (D.stage_mem hj)) h1 h2
        (hF.thin_small hD hCH (D.cut_top.of_mem hj) (hasInjectionIn_of_mem_cardSuccIn h1
          (show j ∈ aleph2In N.carrier from hκ2 ▸ hj)) hZ).1 (hasInjectionIn_of_subset h1
            (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  refine hasInjectionIn_trans hT (sUnion_mem (ran_mem hf)) h2
    (hasInjectionIn_of_subset hT fun p hp ↦ ?_) h
  obtain ⟨hp, hp'⟩ := D.mem_thin.mp hp
  have hc := (D.mem_conds.mp hp).1
  have hd := dom_mem hc.mem
  obtain ⟨β, hβ, hpβ⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hd (hκ2 ▸ hc.dom_subset)
    (hasInjectionIn_trans hd hω h1 hc.countable (hasInjectionIn_of_subset hω omega_subset_aleph1In))
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨β, hfm.mpr ⟨hκ2 ▸ hβ, rfl⟩⟩,
    D.mem_thin.mpr ⟨D.mem_conds.mpr ⟨hc, hpβ⟩, hp'⟩⟩

namespace CofinalTrees

variable (h : CofinalTrees D) (hD : D.IsIteration) (hκ2 : D.κ = aleph2In N.carrier)
  (hbκ : D.b ⊆ D.κ) (hP : D.IsStage D.κ P) (hG : IsGeneric P G)

include h hD hκ2 hbκ hP in
/-- **The bounding number is not `ℵ₁`.** -/
theorem not_bounding : ¬ BoundingNumberEqAleph1In (N.extend P hG).carrier := by
  rintro ⟨E, hE, hEs, hEf, hEu⟩
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hfun {f : ZFSet.{u}} (hf : f ∈ E) := mem_omegaFunsIn.mp (hEf hf)
  obtain ⟨β, hβ, h1⟩ := exists_stage_family hD hκ2 hbκ hP hG (prod_mem hw hw)
    hasInjectionIn_omega_prod_omega hE hEs fun f hf ↦ (hfun hf).2.1
  obtain ⟨j, hβj, Q, K, ht⟩ := h β hβ
  have hT := ht.isGeneric hD hP hG
  have hl := isFunc_genericReal hT
  obtain ⟨f, hf, hn⟩ := hEu _ (mem_omegaFunsIn.mpr
    ⟨ht.subset hD hP hG (genericReal_mem hT), hl⟩)
  obtain ⟨c, hc, h2⟩ := genericReal_dominates hT (h1 j ht.mem hβj Q ht.stage _ f hf) (hfun hf).2
  exact hn ⟨c, hc, fun n hnω hcn ↦ (isOrdinal_omega.mem (apply_mem_codomain hl hnω)).isTransitive _
    (h2 n hnω fun hnc ↦ ZFSet.mem_irrefl n (hcn hnc))⟩

include h hD hκ2 hbκ hP in
/-- **The splitting number is not `ℵ₁`.** -/
theorem not_splitting : ¬ SplittingNumberEqAleph1In (N.extend P hG).carrier := by
  rintro ⟨E, hE, hEi, hEs, hEu⟩
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  obtain ⟨β, hβ, h1⟩ := exists_stage_family hD hκ2 hbκ hP hG hw isCountableIn_omega hE hEs
    fun S hS ↦ (hEi S hS).1
  obtain ⟨j, hβj, Q, K, ht⟩ := h β hβ
  have hT := ht.isGeneric hD hP hG
  have hl := isFunc_genericReal hT
  have hA := ran_mem (ht.subset hD hP hG (genericReal_mem hT))
  have hAω : ran (genericReal (treeGen (N.extend Q (ht.cut hD hP hG)).carrier
      (family N Q (ht.cut hD hP hG) K) G j)) ⊆ ZFSet.omega := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hl.1 hx)).2
  obtain ⟨S, hS, h2, h3⟩ := hEu _ ((mem_powersetIn omega_mem).mpr ⟨hA, hAω⟩) ⟨hAω, fun m hm ↦ by
    obtain ⟨k, -, h2, h3⟩ := often_ran_genericReal hT m hm
    exact ⟨k, h3, h2⟩⟩
  refine ran_genericReal_unsplit hT (h1 j ht.mem hβj Q ht.stage _ S hS)
    ⟨fun m hm ↦ ?_, fun m hm ↦ ?_⟩
  · obtain ⟨k, hk, h4⟩ := h2.2 m hm
    exact ⟨k, h2.1 hk, h4, ZFSet.mem_inter.mp hk⟩
  · obtain ⟨k, hk, h4⟩ := h3.2 m hm
    exact ⟨k, h3.1 hk, h4, ZFSet.mem_sdiff.mp hk⟩

include h hD hκ2 hbκ hP in
/-- **CH fails.** -/
theorem not_chIn : ¬ CHIn (N.extend P hG).carrier := fun hCH ↦
  h.not_bounding hD hκ2 hbκ hP hG (chIn_implies_boundingNumberEqAleph1In hCH)

include h hD hκ2 hbκ hP in
/-- **The continuum is `ℵ₂`.** -/
theorem continuum (hF : Follows D F R) (hCH : CHIn N.carrier)
    (hZ : HasInjectionIn N.carrier F.Z.P (aleph1In N.carrier)) :
    ContinuumEqAleph2In (N.extend P hG).carrier := by
  have hT := D.thin_mem D.κ_mem
  have hd := hF.coreDense_thin hD D.cut_top hP
  have hn := h.not_chIn hD hκ2 hbκ hP hG
  rw [← extend_corePoset_eq (hB := hT) (h := hd) hG] at hn ⊢
  exact continuumEqAleph2In_of_ccc hCH (hasCCC_corePoset (hD.hasCCC D.cut_top hbκ hP))
    (hasInjectionIn_trans (corePoset P _ hT hd).P_mem hT aleph2In_mem
      (hasInjectionIn_of_subset (corePoset P _ hT hd).P_mem fun p hp ↦ (mem_corePoset.mp hp).2)
      (hF.thin_top hD hκ2 hCH hZ)) _ hn

end CofinalTrees

end TopologyByExample.Forcing.EightModels

end
