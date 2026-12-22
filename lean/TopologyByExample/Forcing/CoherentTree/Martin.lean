/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Iteration
public import TopologyByExample.Forcing.CoherentTree.Poset
import all TopologyByExample.Forcing.CoherentTree.Twist
import all TopologyByExample.Forcing.CoherentTree.Book
import all TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.Examples.MartinAxiom
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# Martin's axiom for the posets whose product with a fixed poset is ccc

Let `T` be a ccc poset of size at most ℵ₁. We consider a finite support iteration of length ω₂
whose products with `T` are ccc, such that every name which is forced to be a poset on ω₁ with a
ccc product with `T` is used at some late stage. In the extension by the iteration, Martin's axiom
at ℵ₁ holds for the posets whose product with `T` is ccc.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

/-- `R` is a preorder on `W` with the largest element `∅` and has no uncountable antichain. -/
private def GoodRel (N : Set ZFSet.{u}) [TransitiveModel N] (W R : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ W, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ W, ZFSet.pair ξ ∅ ∈ R) ∧
    (∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) ∧ RelThin N W R

section Transfer

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- A family of at most ℵ₁ dense sets is coded by a relation on ω₁. -/
private theorem exists_dense_code (Q : ForcingPoset N) {π 𝒟 : ZFSet.{u}} (hπ : π ∈ N)
    (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p) (h𝒟 : 𝒟 ∈ N)
    (hi : HasInjectionIn N 𝒟 (aleph1In N)) (hd : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ E ∈ N, E ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
      (∀ γ ∈ aleph1In N, ∀ ξ ∈ aleph1In N, ∃ η ∈ aleph1In N,
        ZFSet.pair γ η ∈ E ∧ Q.Le (apply π η) (apply π ξ)) ∧
      ∀ D ∈ 𝒟, ∃ γ ∈ aleph1In N, ∀ ξ ∈ aleph1In N, ZFSet.pair γ ξ ∈ E → apply π ξ ∈ D := by
  obtain ⟨i, hiN, hii⟩ := hi
  have h1 := aleph1In_mem (M := N)
  have hπn := isFunction_of_isFunc hπf
  let R (γ ξ : ZFSet.{u}) := ∃ p ∈ Q.P, ZFSet.pair ξ p ∈ π ∧ ∀ D ∈ 𝒟, ZFSet.pair D γ ∈ i → p ∈ D
  have hR : Definable2 N R := ((Delta0Pred.bex_const trans Q.P_mem
    ((Delta0Pred.pair_mem_const trans nonempty hπ 2 0).and (Delta0Pred.ball_const trans h𝒟
      ((Delta0Pred.pair_mem_const trans nonempty hiN 0 2).imp
        (Delta0Pred.mem nonempty 1 0))))).toDefinable).of_iff fun _ _ ↦ Iff.rfl
  have hm (γ ξ) : ZFSet.pair γ ξ ∈ ZFSet.pairSep R (aleph1In N) (aleph1In N) ↔
      γ ∈ aleph1In N ∧ ξ ∈ aleph1In N ∧ R γ ξ := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨_, ha, _, hb, rfl, h⟩⟩
  have hπp {ξ} (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ (apply π ξ) ∈ π :=
    pair_apply_mem hπn ((dom_eq_of_isFunc hπf).symm ▸ hξ)
  refine ⟨_, pairSep_mem hR h1 h1, fun z hz ↦ ?_, fun γ hγ ξ hξ ↦ ?_, fun D hD ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · by_cases hex : ∃ D ∈ 𝒟, ZFSet.pair D γ ∈ i
    · obtain ⟨D, hD, hDγ⟩ := hex
      obtain ⟨p, hp, hle⟩ := hd D hD _ (apply_mem_codomain hπf hξ)
      have hpP := (ZFSet.pair_mem_prod.mp (Q.le_subset hle)).1
      obtain ⟨η, hη, rfl⟩ := hs p hpP
      refine ⟨η, hη, (hm _ _).mpr ⟨hγ, hη, _, hpP, hπp hη, fun D' hD' h ↦ ?_⟩, hle⟩
      rwa [hii.2 D' hD' D hD γ hγ h hDγ]
    · exact ⟨ξ, hξ, (hm _ _).mpr ⟨hγ, hξ, _, apply_mem_codomain hπf hξ, hπp hξ,
        fun D hD h ↦ (hex ⟨D, hD, h⟩).elim⟩, Q.le_refl _ (apply_mem_codomain hπf hξ)⟩
  · obtain ⟨γ, hγ, -⟩ := hii.1.2 D hD
    refine ⟨γ, (ZFSet.pair_mem_prod.mp (hii.1.1 hγ)).2, fun ξ hξ h ↦ ?_⟩
    obtain ⟨-, -, p, -, hp, h⟩ := (hm _ _).mp h
    rw [apply_eq_of_mem hπn hp]
    exact h D hD hγ

end Transfer

/-- The first factor of a ccc product is ccc. -/
private theorem thinIn_fst_of_prod {N : Set ZFSet.{u}} [TransitiveModel N] {Q T : ForcingPoset N}
    (h : HasCCC N (b3ProdPoset Q T)) : ThinIn N Q := by
  intro A hA hAQ ha
  let R (q x : ZFSet.{u}) := ∃ t ∈ ({T.one} : ZFSet.{u}), x = ZFSet.pair q t
  have hone := singleton_mem T.one_mem
  have hR : Definable2 N R := ((Delta0Pred.bex_const trans hone
    (Delta0Pred.isPair trans nonempty 1 0 2)).toDefinable).of_iff fun _ _ ↦ Iff.rfl
  refine SouslinPair.countable_of_relation hA (prod_mem hA hone)
    (h _ (prod_mem hA hone) ⟨fun x hx ↦ ?_, fun x hx y hy hne hc ↦ ?_⟩) hR
    (fun q hq ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hq, ZFSet.mem_singleton.mpr rfl⟩, _,
      ZFSet.mem_singleton.mpr rfl, rfl⟩) fun p _ q _ x _ h1 h2 ↦ ?_
  · obtain ⟨q, hq, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hAQ hq, ZFSet.mem_singleton.mp ht ▸ T.one_mem_P⟩
  · obtain ⟨q, hq, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨p, hp, s, hs, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain rfl := ZFSet.mem_singleton.mp ht
    obtain rfl := ZFSet.mem_singleton.mp hs
    exact ha q hq p hp (fun he ↦ hne (he ▸ rfl)) ((b3ProdPoset_compat_iff (hAQ hq) T.one_mem_P
      (hAQ hp) T.one_mem_P).mp hc).1
  · obtain ⟨t, -, rfl⟩ := h1
    obtain ⟨s, -, he⟩ := h2
    exact (ZFSet.pair_inj.mp he).1

variable {M : CTM.{u}} {book : ZFSet.{u}} (hB : book ∈ M.carrier)
  (hf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- Every relation on ω₁ in the extension has a nice name. -/
private theorem exists_nice_name {α : ZFSet.{u}} (hα) {G : Set ZFSet.{u}}
    (hα' : α = aleph2In M.carrier) (hG : IsGeneric (fsIterPoset M.carrier book hB hf α hα) G)
    {X : ZFSet.{u}} (hX : X ∈ (M.extend _ hG).carrier)
    (hXs : X ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ F ∈ fsNicePreorders M.carrier,
      fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hB hf α hα) G) = X := by
  subst hα'
  let P := fsIterPoset M.carrier book hB hf _ hα
  have h1 := aleph1In_mem (M := M.carrier)
  have hc : HasCCC M.carrier P := fsIter_hasCCC M hB hf _ hα
  obtain ⟨τ, hτ, hτn, rfl⟩ := hX
  obtain ⟨F, hF, -, hFi⟩ := ccc_nice_antichain_map M P (prod_mem h1 h1) hτ hτn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn (prod_mem h1 h1)
    (antichainsIn_mem (M := M.carrier) (poset := P))).mp hF
  refine ⟨F, (mem_funsIn (prod_mem h1 h1) (cntSubsetsIn_mem P.P_mem)).mpr
    ⟨hFM, fun x hx ↦ ?_, hFf.2⟩, ZFSet.ext fun z ↦ ?_⟩
  · obtain ⟨z, hz, S, hS, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hx)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := P)).mp hS
    exact ZFSet.pair_mem_prod.mpr
      ⟨hz, (mem_cntSubsetsIn P.P_mem).mpr ⟨hSM, hSA.1, hc S hSM hSA⟩⟩
  · simp only [fsEvalRel, ZFSet.mem_sep]
    constructor
    · rintro ⟨hz, t, ht, htG⟩
      exact (hFi z hz G hG).mpr ⟨t, ht, (mem_genericSet hG.subset).mp htG⟩
    · intro hz
      obtain ⟨t, ht, htG⟩ := (hFi z (hXs hz) G hG).mp hz
      exact ⟨hXs hz, t, ht, (mem_genericSet hG.subset).mpr htG⟩

/-- A stage is valid if the name is evaluated to a preorder without uncountable antichains by all
generic filters. -/
private theorem stageGood_of_forall {α F : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hF : F ∈ fsNicePreorders M.carrier)
    (h : ∀ K (hK : IsGeneric (fsIterPoset M.carrier book hB hf α hα) K),
      GoodRel (M.extend _ hK).carrier (aleph1In M.carrier)
        (fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hB hf α hα) K))) :
    FSStageGood M.carrier α (fsIterLe M.carrier book α) F := by
  have hp : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F :=
    (fsIter_isPreorder_iff M hB hf hα hF).mpr fun K hK ↦
      ⟨(h K hK).1, (h K hK).2.1, (h K hK).2.2.1⟩
  refine ⟨hp, (fsIter_isCCC_iff M hB hf hα hF hp (fsIter_hasCCC M hB hf α hα)).mpr
    fun K hK A hA ha ↦ (h K hK).2.2.2 A hA ha.1 fun ξ hξ η hη hne ζ hζ h' ↦
      ha.2 ξ hξ η hη hne ⟨ζ, hζ, h'⟩⟩

/-- A relation without uncountable antichains in the extension by the whole iteration has none in
the extension by an initial stage. -/
private theorem relThin_descend {α R : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {K K' : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hB hf α (ZFSet.mem_insert_of_mem _ hα)) K)
    (hK' : IsGeneric (fsIterPoset M.carrier book hB hf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) K')
    (hi : {p | p ∈ K' ∧ p ∈ fsDomain M.carrier α} = K)
    (h : RelThin (M.extend _ hK').carrier (aleph1In M.carrier) R) :
    RelThin (M.extend _ hK).carrier (aleph1In M.carrier) R := by
  intro A hA hAs ha
  have hA' := fsIter_extend_subset hB hf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hα)
    (isOrdinal_aleph2In.isTransitive _ hα) hK hK' hi hA
  by_contra hu
  have hb := (unbounded_aleph1_iff_not_isCountableIn_ext M _ (fsIter_hasCCC M hB hf _ _) hK hA
    hAs).mpr hu
  exact (unbounded_aleph1_iff_not_isCountableIn_ext M _ (fsIter_hasCCC M hB hf _ _) hK' hA'
    hAs).mp hb (h A hA' hAs ha)

/-- A property of preorders without uncountable antichains is forced. -/
private theorem exists_condition {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hB hf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (h : GoodRel (M.extend _ hG).carrier (aleph1In M.carrier) (fsEvalRel M.carrier F
      (genericSet (fsIterPoset M.carrier book hB hf (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) G))) :
    ∃ p ∈ G, ∀ H (hH : IsGeneric (fsIterPoset M.carrier book hB hf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) H), p ∈ H →
        GoodRel (M.extend _ hH).carrier (aleph1In M.carrier) (fsEvalRel M.carrier F
          (genericSet (fsIterPoset M.carrier book hB hf (aleph2In M.carrier)
            (ZFSet.mem_insert _ _)) H)) :=
  fsIter_condition_ccc_preorder M hB hf hF hG h.1 h.2.1 h.2.2.1 h.2.2.2

/-- The evaluation of a name supported by a stage only depends on the restriction of the filter. -/
private theorem fsEvalRel_restrict {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {K K' : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hB hf α (ZFSet.mem_insert_of_mem _ hα)) K)
    (hK' : IsGeneric (fsIterPoset M.carrier book hB hf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) K')
    (hi : {p | p ∈ K' ∧ p ∈ fsDomain M.carrier α} = K)
    (hs : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier), ∀ t ∈ apply F z,
      t ∈ fsDomain M.carrier α) :
    fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hB hf α
        (ZFSet.mem_insert_of_mem _ hα)) K) =
      fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hB hf (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) K') := by
  ext z
  simp only [fsEvalRel, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ exists_congr fun t ↦ and_congr_right fun ht ↦ ?_
  rw [mem_genericSet hK.subset, mem_genericSet hK'.subset, ← hi]
  exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, hs z hz t ht⟩⟩

variable {T : ForcingPoset M.carrier} {θ Λ : ZFSet.{u}} {f g : ZFSet.{u} → ZFSet.{u}}

/-- The full relation is a preorder without uncountable antichains. -/
private theorem goodRel_prod {N : Set ZFSet.{u}} [TransitiveModel N] {W : ZFSet.{u}}
    (h0 : ∅ ∈ W) : GoodRel N W (ZFSet.prod W W) := by
  refine ⟨fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩, fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, h0⟩,
    fun ξ η ζ h h' ↦ ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp h).1, (ZFSet.pair_mem_prod.mp h').2⟩, fun A hA hAs ha ↦ ?_⟩
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨ξ, hξ⟩
  · exact isCountableIn_empty
  refine isCountableIn_of_subset hA (singleton_mem (trans hA hξ)) (fun η hη ↦ ?_)
    (isCountableIn_singleton (trans hA hξ))
  by_contra hne
  exact ha η hη ξ hξ (fun h ↦ hne (ZFSet.mem_singleton.mpr h)) ∅ h0
    ⟨ZFSet.pair_mem_prod.mpr ⟨h0, hAs hη⟩, ZFSet.pair_mem_prod.mpr ⟨h0, hAs hξ⟩⟩

/-- A condition forcing that `F` and its twist are preorders without uncountable antichains gives
a name which is valid together with its twist at all late stages, and is evaluated as `F` by the
filters containing the condition. -/
private theorem exists_conditioned (hC : IsCode T θ Λ f g) (hT : HasCCC M.carrier T)
    (hst : StagesProdCCC hB hf T) {F p α₃ : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier)
    (hα₃ : α₃ ∈ aleph2In M.carrier) (hp : p ∈ fsDomain M.carrier α₃)
    (hs : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier), ∀ t ∈ apply F z,
      t ∈ fsDomain M.carrier α₃)
    (h : ∀ H (hH : IsGeneric (fsIterPoset M.carrier book hB hf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) H), p ∈ H → ∀ R, R = fsEvalRel M.carrier F (genericSet
        (fsIterPoset M.carrier book hB hf (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H) →
          GoodRel (M.extend _ hH).carrier (aleph1In M.carrier) R ∧
          GoodRel (M.extend _ hH).carrier (aleph1In M.carrier)
            (twistRel (aleph1In M.carrier) Λ R)) :
    ∃ F' ∈ fsNicePreorders M.carrier, ∀ α (hα : α ∈ aleph2In M.carrier), α₃ ⊆ α →
      TwistGood M.carrier Λ α (fsIterLe M.carrier book α) F' ∧
      ∀ K, IsGeneric (fsIterPoset M.carrier book hB hf α (ZFSet.mem_insert_of_mem _ hα)) K →
        p ∈ K → fsEvalRel M.carrier F' (genericSet (fsIterPoset M.carrier book hB hf α
            (ZFSet.mem_insert_of_mem _ hα)) K) =
          fsEvalRel M.carrier F (genericSet (fsIterPoset M.carrier book hB hf α
            (ZFSet.mem_insert_of_mem _ hα)) K) := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨F', hF', hd⟩ := fsIter_conditioned_build M hB hf hF hα₃ hp
  refine ⟨F', hF', fun α hα hs₃ ↦ ⟨?_, fun K hK hpK ↦ (hd α hα hs₃ K hK).1 hpK⟩⟩
  have hαi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hα₃M := M.model.trans h2 hα₃
  have hαM := M.model.trans h2 hα
  have hαs : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα
  have hmono := fsDomain_mono hα₃M hαM hs₃
  let P := fsIterPoset M.carrier book hB hf α hαi
  have hmain (K) (hK : IsGeneric P K) :
      GoodRel (M.extend P hK).carrier (aleph1In M.carrier)
        (fsEvalRel M.carrier F' (genericSet P K)) ∧
      GoodRel (M.extend P hK).carrier (aleph1In M.carrier)
        (twistRel (aleph1In M.carrier) Λ (fsEvalRel M.carrier F' (genericSet P K))) := by
    by_cases hpK : p ∈ K
    · obtain ⟨K', hK', hpK', hi⟩ := fsIter_generic_extend M hB hf (ZFSet.mem_insert _ _) hαi hαs hK
        (fsDomain_mono hαM h2 hαs (hmono hp))
        (by rwa [restrict_eq_self_of_mem_fsDomain hαM (hmono hp)])
      rw [(hd α hα hs₃ K hK).1 hpK]
      obtain ⟨⟨h1, h2, h3, h4⟩, h5, h6, h7, h8⟩ := h K' hK' hpK' _
        (fsEvalRel_restrict hB hf hα hK hK' hi fun z hz t ht ↦ hmono (hs z hz t ht))
      exact ⟨⟨h1, h2, h3, relThin_descend hB hf hα hK hK' hi h4⟩, h5, h6, h7,
        relThin_descend hB hf hα hK hK' hi h8⟩
    · rw [(hd α hα hs₃ K hK).2 hpK]
      have hMK : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension P hK.one_mem
      have hg := goodRel_prod (N := (M.extend P hK).carrier) h0
      obtain ⟨h3, h4, h5⟩ := hC.twistRel_preorder hg.1 hg.2.1 hg.2.2.1
      exact ⟨hg, h3, h4, h5, hC.relThin_twistRel_prod hMK (thinIn_of_prod_hasCCC
        (fsIter_hasCCC M hB hf α hαi) (prod_hasCCC_comm (fsIter_prod_hasCCC hB hf hT hst α hαi))
        hK)⟩
  obtain ⟨F₂, hF₂, ht⟩ := exists_isTwistName hC hF'
  refine ⟨stageGood_of_forall hB hf hαi hF' fun K hK ↦ (hmain K hK).1, F₂, hF₂, ht,
    stageGood_of_forall hB hf hαi hF₂ fun K hK ↦ ?_⟩
  rw [fsEvalRel_isTwistName ht]
  exact (hmain K hK).2

/-- **Martin's axiom in the extension.** Let `T` be a ccc poset with a code. Suppose that the
products with `T` of the nontrivial iterands are ccc, and that every name which is valid together
with its twist at all late stages is used at some late stage. Then Martin's axiom at ℵ₁ holds in
the extension for the posets whose product with `T` is ccc. -/
theorem martinAxiomFor_extension (hC : IsCode T θ Λ f g) (hT : HasCCC M.carrier T)
    (hst : StagesProdCCC hB hf T)
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ α ∈ aleph2In M.carrier, α₀ ∈ α →
        TwistGood M.carrier Λ α (fsIterLe M.carrier book α) F) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hB hf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    MartinAxiomFor (M.extend _ hG).carrier
      (T.lift (subset_genericExtension _ hG.one_mem)) := by
  let P := fsIterPoset M.carrier book hB hf (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  let N := (M.extend P hG).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hc : HasCCC M.carrier P := fsIter_hasCCC M hB hf _ _
  have hω : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M P hc hG
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  intro Q hQ hQi 𝒟 h𝒟 h𝒟i h𝒟d
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := b3_transfer_sc_surj Q hQi
  obtain ⟨le, hle, hles, hlei⟩ := b3_transfer_sc_pullback_le Q hπ hπf
  obtain ⟨E, hE, hEs, hEd, hEc⟩ := exists_dense_code Q hπ hπf hπs h𝒟 h𝒟i h𝒟d
  rw [hω] at hπf hπs hles hlei hEs hEd hEc
  have hv {ξ} (hξ : ξ ∈ aleph1In M.carrier) := apply_mem_codomain hπf hξ
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hprod {ξ η} (h : ZFSet.pair ξ η ∈ le) := ZFSet.pair_mem_prod.mp (hles h)
  have hpre₁ : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ le :=
    fun ξ hξ ↦ (hlei ξ hξ ξ hξ).mpr (Q.le_refl _ (hv hξ))
  have hpre₂ : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ le :=
    fun ξ hξ ↦ (hlei ξ hξ ∅ h0).mpr (hπ0 ▸ Q.le_one _ (hv hξ))
  have hpre₃ : ∀ ξ η ζ, ZFSet.pair ξ η ∈ le → ZFSet.pair η ζ ∈ le → ZFSet.pair ξ ζ ∈ le :=
    fun ξ η ζ h h' ↦ (hlei ξ (hprod h).1 ζ (hprod h').2).mpr
      (Q.le_trans ((hlei ξ (hprod h).1 η (hprod h).2).mp h)
        ((hlei η (hprod h').1 ζ (hprod h').2).mp h'))
  have htw : RelThin N (aleph1In M.carrier) (twistRel (aleph1In M.carrier) Λ le) :=
    hC.relThin_twistRel hMN hπ hπf hπs hlei hQ
  have hth : RelThin N (aleph1In M.carrier) le := by
    refine relThin_of_thinIn (Q := Q) (fun A hA hAQ ha ↦ ?_) Q.P_mem hπ hπf
      fun ξ hξ η hη p q hp hq ⟨r, hr, hrp, hrq⟩ ↦ ?_
    · exact thinIn_fst_of_prod hQ A hA hAQ ha
    · have hn := isFunction_of_isFunc hπf
      obtain ⟨ζ, hζ, rfl⟩ := hπs r hr
      rw [← apply_eq_of_mem hn hp] at hrp
      rw [← apply_eq_of_mem hn hq] at hrq
      exact ⟨ζ, hζ, (hlei ζ hζ ξ hξ).mpr hrp, (hlei ζ hζ η hη).mpr hrq⟩
  obtain ⟨F, hF, hFe⟩ := exists_nice_name hB hf _ rfl hG hle hles
  obtain ⟨F₂, hF₂, ht⟩ := exists_isTwistName hC hF
  obtain ⟨FE, hFE, hFEe⟩ := exists_nice_name hB hf _ rfl hG hE hEs
  obtain ⟨p₁, hp₁, hf₁⟩ := exists_condition hB hf hF hG
    (hFe.symm ▸ ⟨hpre₁, hpre₂, hpre₃, hth⟩)
  obtain ⟨p₂, hp₂, hf₂⟩ := exists_condition hB hf hF₂ hG (by
    rw [fsEvalRel_isTwistName ht, hFe]
    obtain ⟨h3, h4, h5⟩ := hC.twistRel_preorder hpre₁ hpre₂ hpre₃
    exact ⟨h3, h4, h5, htw⟩)
  obtain ⟨p, hp, hpp₁, hpp₂⟩ := hG.directed hp₁ hp₂
  have hpP := hG.subset hp
  -- a stage which contains the supports of all names, and the condition
  obtain ⟨a, ha, hsa⟩ := fsNicePreorder_support_bound hF
  obtain ⟨b, hb, hsb⟩ := fsNicePreorder_support_bound hFE
  have hpM := M.model.trans P.P_mem hpP
  obtain ⟨c, hcc, hsc⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (dom_mem hpM)
    ((mem_fsDomain_iff_dom_subset h2 h2 fun _ h ↦ h).mp hpP).2
    (hasInjectionIn_trans (dom_mem hpM) omega_mem h1
      (isCountableIn_of_isFiniteIn (dom_mem hpM) ((mem_fsDomain h2).mp hpP).2.2.2)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  have hmax {a b} (ha : a ∈ aleph2In M.carrier) (hb : b ∈ aleph2In M.carrier) :
      ∃ c ∈ aleph2In M.carrier, a ⊆ c ∧ b ⊆ c := by
    rcases (isOrdinal_aleph2In.mem ha).mem_trichotomous (isOrdinal_aleph2In.mem hb) with h | h | h
    · exact ⟨b, hb, (isOrdinal_aleph2In.mem hb).isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨b, hb, h ▸ fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨a, ha, fun _ h ↦ h, (isOrdinal_aleph2In.mem ha).isTransitive _ h⟩
  obtain ⟨d, hd, had, hbd⟩ := hmax ha hb
  obtain ⟨α₃, hα₃, hdα, hcα⟩ := hmax hd hcc
  have hin {a} (ha : a ∈ aleph2In M.carrier) := M.model.trans h2 ha
  have hsub {a} (ha : a ∈ aleph2In M.carrier) : a ⊆ aleph2In M.carrier :=
    isOrdinal_aleph2In.isTransitive _ ha
  obtain ⟨F', hF', hall⟩ := exists_conditioned hB hf hC hT hst hF hα₃
    ((mem_fsDomain_iff_dom_subset (hin hα₃) h2 (hsub hα₃)).mpr ⟨hpP, fun _ h ↦ hcα (hsc h)⟩)
    (fun z hz t ht ↦ fsDomain_mono (hin ha) (hin hα₃) (fun _ h ↦ hdα (had h)) (hsa z hz t ht))
    (fun H hH hpH R hR ↦ by
      subst hR
      refine ⟨hf₁ H hH (hH.upward hpH (hG.subset hp₁) hpp₁), ?_⟩
      rw [← fsEvalRel_isTwistName ht]
      exact hf₂ H hH (hH.upward hpH (hG.subset hp₂) hpp₂))
  obtain ⟨α, hα, hlt, hbα⟩ := hhit F' hF' α₃ hα₃ fun α hα h ↦
    (hall α hα ((isOrdinal_aleph2In.mem hα).isTransitive _ h)).1
  have h3α : α₃ ⊆ α := (isOrdinal_aleph2In.mem hα).isTransitive _ hlt
  obtain ⟨⟨hgood, -⟩, heq⟩ := hall α hα h3α
  have hαi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  let Gα : Set ZFSet.{u} := {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}
  have hGα : IsGeneric (fsIterPoset M.carrier book hB hf α hαi) Gα :=
    fsIter_generic_restrict hB hf (ZFSet.mem_insert _ _) hαi (hsub hα) hG
  have hpα : p ∈ Gα := ⟨hp, (mem_fsDomain_iff_dom_subset (hin hα) h2 (hsub hα)).mpr
    ⟨hpP, fun _ h ↦ h3α (hcα (hsc h))⟩⟩
  have hR : fsEvalRel M.carrier (apply book α)
      (genericSet (fsIterPoset M.carrier book hB hf α hαi) Gα) = le := by
    rw [hbα, heq Gα hGα hpα, fsEvalRel_restrict hB hf hα hGα hG rfl fun z hz t ht ↦
      fsDomain_mono (hin ha) (hin hα) (fun _ h ↦ h3α (hdα (had h))) (hsa z hz t ht), hFe]
  let Nα := (M.extend _ hGα).carrier
  have hMα : M.carrier ⊆ Nα := subset_genericExtension _ hGα.one_mem
  have hEα : E ∈ Nα := by
    rw [← hFEe, ← fsEvalRel_restrict hB hf hα hGα hG rfl fun z hz t ht ↦
      fsDomain_mono (hin hb) (hin hα) (fun _ h ↦ h3α (hdα (hbd h))) (hsb z hz t ht)]
    exact fsEvalRel_mem_ext hMα hFE (genericSet_mem_genericExtension _ hGα.toIsFilter)
  obtain ⟨H', hH', hHs, hH0, -, hHd, hHD⟩ :=
    b3_fsIter_stage_generic_filter M hB hf hα (hbα.symm ▸ hgood) hG
  rw [hR] at hHd hHD
  refine b3_fsIter_ma_sc_push_filter Q hπ hπf hπ0 hlei hEc hH' hHs hH0 hHd fun γ hγ ↦ ?_
  have hEγ : ZFSet.sep (fun ξ ↦ ∃ s ∈ ({γ} : ZFSet.{u}), ZFSet.pair s ξ ∈ E) (aleph1In M.carrier) ∈
      Nα := sep_mem_of_definable ((Delta0Pred.bex_const trans
    (singleton_mem (hMα (M.model.trans h1 hγ))) (Delta0Pred.pair_mem_const trans nonempty hEα
      0 1)).toDefinable.of_iff fun _ _ ↦ Iff.rfl) (hMα h1)
  obtain ⟨η, hη, hηE⟩ := hHD _ hEγ fun ξ hξ ↦ by
    obtain ⟨η, hη, hγη, hηξ⟩ := hEd γ hγ ξ hξ
    exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, γ, ZFSet.mem_singleton.mpr rfl, hγη⟩, hη,
      (hlei η hη ξ hξ).mpr hηξ⟩
  obtain ⟨-, s, hs, h⟩ := ZFSet.mem_sep.mp hηE
  exact ⟨η, hη, ZFSet.mem_singleton.mp hs ▸ h⟩

end TopologyByExample.Forcing.CoherentTree
