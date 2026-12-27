/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Random.Bounding
public import TopologyByExample.Forcing.Random.BoundingTree
public import TopologyByExample.Forcing.Random.ChainCondition
public import TopologyByExample.Forcing.Random.Counting
public import TopologyByExample.Forcing.Random.Definable
public import TopologyByExample.Forcing.Random.Exhaustion
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.Merge
public import TopologyByExample.Forcing.Random.Model
public import TopologyByExample.Forcing.Random.Poset
public import TopologyByExample.Forcing.Random.Pullback
public import TopologyByExample.Forcing.Random.Reals
public import TopologyByExample.Forcing.Random.Supports
public import TopologyByExample.Forcing.Random.TreeMeasure
import TopologyByExample.Forcing.Definability.Choice

/-!
# Bounding and dominating families in a random extension

Let `P` have the countable chain condition, and suppose every new function from `ω` to `ω` is
eventually dominated by an old one. Then any new family of `ℵ₁` functions is dominated by an
old family of size `ℵ₁`. Choose an old bound for each member of the family. The countable chain
condition covers this choice by an old function with countable values, and the union of its
values is the required family. So neither `𝔟 = ℵ₁` nor `𝔡 = ℵ₁` changes its truth value.

Random forcing satisfies both hypotheses.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Eventual domination is transitive on functions from `ω` to `ω`. -/
theorem EventuallyLe.trans_of {f g h : ZFSet.{u}} (h1 : EventuallyLe f g)
    (h2 : EventuallyLe g h) : EventuallyLe f h := by
  obtain ⟨a, ha, ha'⟩ := h1
  obtain ⟨b, hb, hb'⟩ := h2
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  exact ⟨_, zfNat_mem_omega (max a b), fun n hn hle x hx ↦
    hb' n hn (fun _ h ↦ hle (zfNat_subset_iff.mpr (le_max_right a b) h))
      (ha' n hn (fun _ h ↦ hle (zfNat_subset_iff.mpr (le_max_left a b) h)) hx)⟩

/-- Eventual domination, stated through the graphs of the two functions. -/
@[expose] def GraphLe (f g : ZFSet.{u}) : Prop :=
  ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n → ∀ a ∈ ZFSet.omega, ∀ b ∈ ZFSet.omega,
    ZFSet.pair n a ∈ f → ZFSet.pair n b ∈ g → a ⊆ b

theorem graphLe_iff {f g : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    (hg : ZFSet.IsFunc ZFSet.omega ZFSet.omega g) : GraphLe f g ↔ EventuallyLe f g := by
  refine exists_congr fun N ↦ and_congr_right fun _ ↦ forall_congr' fun n ↦
    imp_congr_right fun hn ↦ imp_congr_right fun _ ↦ ?_
  have hf' := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn)
  have hg' := pair_apply_mem (isFunction_of_isFunc hg) ((dom_eq_of_isFunc hg).symm ▸ hn)
  constructor
  · exact fun h ↦ h _ (apply_mem_codomain hf hn) _ (apply_mem_codomain hg hn) hf' hg'
  · intro h a _ b _ ha hb
    rwa [apply_eq_of_mem (isFunction_of_isFunc hf) ha,
      apply_eq_of_mem (isFunction_of_isFunc hg) hb] at h

theorem definable2_graphLe {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable2 M GraphLe := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ N ∈ ρ 2, ∀ n ∈ ρ 2, N ⊆ n →
      ∀ a ∈ ρ 2, ∀ b ∈ ρ 2, ZFSet.pair n a ∈ ρ 0 → ZFSet.pair n b ∈ ρ 1 → a ⊆ b) :=
    PureDelta0.bex 2 (PureDelta0.ball 3 ((PureDelta0.subset 1 0).imp
      (PureDelta0.ball 4 (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 1 4).imp
        ((PureDelta0.pair_mem 2 0 5).imp (PureDelta0.subset 1 0)))))))
  exact (h.toDefinable2 (M := M) [ZFSet.omega] (by simp [omega_mem (M := M)])).of_iff fun _ _ ↦ by
    simp only [GraphLe, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]

/-- A family of size `ℵ₁` in a ccc extension without unbounded reals is dominated by a
ground-model family of size `ℵ₁`. -/
theorem exists_ground_dominating_family (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hb : ∀ g ∈ omegaFunsIn (M.extend P hG).carrier, ∃ f ∈ omegaFunsIn M.carrier,
      EventuallyLe g f) {F : ZFSet.{u}} (hF : F ∈ (M.extend P hG).carrier)
    (hs : F ⊆ omegaFunsIn (M.extend P hG).carrier)
    (h1 : HasInjectionIn (M.extend P hG).carrier F (aleph1In (M.extend P hG).carrier)) :
    ∃ C ∈ M.carrier, HasInjectionIn M.carrier C (aleph1In M.carrier) ∧
      C ⊆ omegaFunsIn M.carrier ∧ ∀ f ∈ F, ∃ c ∈ C, EventuallyLe f c := by
  let N := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have he : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M P hc hG
  have hw1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hO : omegaFunsIn M.carrier ∈ M.carrier := omegaFunsIn_mem
  by_cases hne : ∃ f, f ∈ F
  swap
  · exact ⟨∅, empty_mem _, ⟨∅, empty_mem _, ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun f hf ↦ (hne ⟨f, hf⟩).elim⟩
  obtain ⟨f₀, hf₀⟩ := hne
  obtain ⟨c₀, hc₀, -⟩ := hb f₀ (hs hf₀)
  obtain ⟨e, heN, hei⟩ := h1
  change IsInjection F (aleph1In N) e at hei
  rw [he] at hei
  let R (ξ c : ZFSet.{u}) := ∀ f ∈ F, ZFSet.pair f ξ ∈ e → GraphLe f c
  have hR : Definable2 N R := DefinablePred.ball_const trans hF
    ((Delta0Pred.pair_mem_const trans nonempty heN 0 1).toDefinable.imp
      (definable2_graphLe.reindex fun | 0 => 0 | _ => 2))
  have hle (f c) (hf : f ∈ F) (hc : c ∈ omegaFunsIn M.carrier) :
      GraphLe f c ↔ EventuallyLe f c :=
    graphLe_iff (mem_omegaFunsIn.mp (hs hf)).2 (mem_omegaFunsIn.mp hc).2
  obtain ⟨φ, hφ, hφf, hφs⟩ := exists_selector_of_definable (hsub hw1) (hsub hO) hR (by
    intro ξ hξ
    by_cases h : ∃ f ∈ F, ZFSet.pair f ξ ∈ e
    · obtain ⟨f, hf, hfξ⟩ := h
      obtain ⟨c, hc, hfc⟩ := hb f (hs hf)
      exact ⟨c, hc, fun g hg hgξ ↦ hei.2 f hf g hg ξ hξ hfξ hgξ ▸ (hle f c hf hc).mpr hfc⟩
    · push Not at h
      exact ⟨c₀, hc₀, fun f hf hfξ ↦ (h f hf hfξ).elim⟩)
  obtain ⟨Φ, hΦ, hΦf, hΦd, hΦc, hΦm⟩ := ccc_countable_approx M P hc hG hw1 hO hφ hφf
  refine ⟨ZFSet.sUnion (ran Φ), sUnion_mem (ran_mem hΦ),
    hasInjectionIn_sUnion_of_indexed_countable hw1
      (hasInjectionIn_infinite_ord_prod_omega hw1 isOrdinal_aleph1In omega_subset_aleph1In)
      hΦ hΦf hΦd fun x hx ↦ (hΦc x hx).2, fun c hc ↦ ?_, fun f hf ↦ ?_⟩
  · obtain ⟨B, hB, hcB⟩ := ZFSet.mem_sUnion.mp hc
    obtain ⟨x, hx⟩ := mem_ran.mp hB
    have hxd : x ∈ aleph1In M.carrier := hΦd ▸ mem_dom.mpr ⟨B, hx⟩
    exact (hΦc x hxd).1 ((apply_eq_of_mem hΦf hx).symm ▸ hcB)
  · obtain ⟨ξ, hξ, -⟩ := hei.1.2 f hf
    have hξ1 := (ZFSet.pair_mem_prod.mp (hei.1.1 hξ)).2
    exact ⟨apply φ ξ, ZFSet.mem_sUnion.mpr ⟨apply Φ ξ,
      mem_ran.mpr ⟨ξ, pair_apply_mem hΦf (hΦd.symm ▸ hξ1)⟩, hΦm ξ hξ1⟩, 
      (hle f _ hf (apply_mem_codomain hφf hξ1)).mp (hφs ξ hξ1 f hf hξ)⟩

section Random

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hω : ZFSet.omega.{u} ⊆ κ)
  {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G)

include hG

private theorem omegaFunsIn_subset_extension :
    omegaFunsIn M.carrier ⊆
      omegaFunsIn (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier := fun _ hf ↦
  let ⟨h1, h2⟩ := mem_omegaFunsIn.mp hf
  mem_omegaFunsIn.mpr ⟨subset_genericExtension _ hG.one_mem h1, h2⟩

/-- Adding random reals does not change whether `𝔡 = ℵ₁`. -/
theorem randomPoset_dominatingNumberEqAleph1In_iff :
    DominatingNumberEqAleph1In (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier ↔
      DominatingNumberEqAleph1In M.carrier := by
  refine ⟨fun ⟨D, hD, hi, hs, hd⟩ ↦ ?_,
    randomPoset_preserves_dominatingNumberEqAleph1 M hκ hω hG⟩
  obtain ⟨C, hC, hCi, hCs, hCd⟩ := exists_ground_dominating_family M _
    (randomPoset_hasCCC hκ hω) hG (randomPoset_omega_omega_bounding M hκ hω hG) hD hs hi
  refine ⟨C, hC, hCi, hCs, fun g hg ↦ ?_⟩
  obtain ⟨f, hf, hgf⟩ := hd g (omegaFunsIn_subset_extension M hκ hω hG hg)
  obtain ⟨c, hc, hfc⟩ := hCd f hf
  exact ⟨c, hc, hgf.trans_of hfc⟩

/-- Adding random reals does not change whether `𝔟 = ℵ₁`. -/
theorem randomPoset_boundingNumberEqAleph1In_iff :
    BoundingNumberEqAleph1In (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier ↔
      BoundingNumberEqAleph1In M.carrier := by
  have hbd := randomPoset_omega_omega_bounding M hκ hω hG
  have hsub := omegaFunsIn_subset_extension M hκ hω hG
  constructor
  · rintro ⟨F, hF, hi, hs, hu⟩
    obtain ⟨C, hC, hCi, hCs, hCd⟩ := exists_ground_dominating_family M _
      (randomPoset_hasCCC hκ hω) hG hbd hF hs hi
    refine ⟨C, hC, hCi, hCs, fun g hg ↦ ?_⟩
    obtain ⟨f, hf, hfg⟩ := hu g (hsub hg)
    obtain ⟨c, hc, hfc⟩ := hCd f hf
    exact ⟨c, hc, fun h ↦ hfg (hfc.trans_of h)⟩
  · rintro ⟨F, hF, ⟨e, he, hei⟩, hs, hu⟩
    have hsM := subset_genericExtension (randomPoset M.carrier κ hκ hω) hG.one_mem
    refine ⟨F, hsM hF, ⟨e, hsM he, ?_⟩, fun _ h ↦ hsub (hs h), fun g hg ↦ ?_⟩
    · exact (ccc_aleph1In_eq M _ (randomPoset_hasCCC hκ hω) hG).symm ▸ hei
    obtain ⟨g', hg', hgg'⟩ := hbd g hg
    obtain ⟨f, hf, hfg⟩ := hu g' hg'
    exact ⟨f, hf, fun h ↦ hfg (h.trans_of hgg')⟩

end Random

end TopologyByExample.Forcing
