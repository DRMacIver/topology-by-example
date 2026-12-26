/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.StageFormula
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.SouslinExtension.Basic
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerIteration.Poset

/-!
# The iteration

Under the continuum hypothesis there is a finite support iteration of length `ω₂` whose iterands
have the property of the previous file at all stages. Each iterand is a `σ`-centred partial order.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Hechler CccPrecaliber

variable {M : CTM.{u}} {S : Setup M} {N : Set ZFSet.{u}} [TransitiveModel N]
  {R g a b α β O I W : ZFSet.{u}}

/-! ### The kinds of stages -/

theorem succ_inj (h : insert a a = (insert b b : ZFSet.{u})) : a = b := by
  rcases ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert a a) with h1 | h1
  · exact h1
  rcases ZFSet.mem_insert_iff.mp (h.symm ▸ ZFSet.mem_insert b b) with h2 | h2
  · exact h2.symm
  exact (ZFSet.mem_asymm h1 h2).elim

theorem not_isLim_succ : ¬ IsLim (insert a a) := fun h ↦
  ZFSet.mem_irrefl _ (h a (ZFSet.mem_insert _ _))

theorem isLim_or_succ (ho : ZFSet.IsOrdinal α) : IsLim α ∨ ∃ a ∈ α, α = insert a a := by
  by_cases h : IsLim α
  · exact .inl h
  unfold IsLim at h
  push Not at h
  obtain ⟨a, ha, h⟩ := h
  refine .inr ⟨a, ha, (ZFSet.ext fun x ↦ ZFSet.mem_insert_iff.trans
    ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩).symm⟩
  · exact hx.elim (· ▸ ha) (ho.isTransitive _ ha ·)
  · rcases (ho.mem hx).mem_trichotomous (ho.mem ha) with h1 | h1 | h1
    · exact .inr h1
    · exact .inl h1
    · refine (h ?_).elim
      have hs : insert a a ⊆ x := fun y hy ↦ (ZFSet.mem_insert_iff.mp hy).elim (· ▸ h1)
        ((ho.mem hx).isTransitive _ h1 ·)
      have ho' : ZFSet.IsOrdinal (insert a a) := ZFSet.isOrdinal_succ (ho.mem ha)
      rcases ho'.mem_trichotomous (ho.mem hx) with h2 | h2 | h2
      · exact ho.isTransitive _ hx h2
      · exact h2 ▸ hx
      · exact (ZFSet.mem_irrefl _ (hs h2)).elim

namespace IsStage

theorem of_lim (h : IsStage S N g α R) (hl : IsLim α) : IsCohenOrder M S.c R := by
  rcases h with ⟨-, h⟩ | ⟨a, -, rfl, -⟩ | ⟨b, -, a, -, rfl, -⟩
  exacts [h, (not_isLim_succ hl).elim, (not_isLim_succ hl).elim]

theorem of_succ_lim (h : IsStage S N g (insert a a) R) (hl : IsLim a) :
    IsLimitCopy M N S.e S.d S.c g a R := by
  rcases h with ⟨h, -⟩ | ⟨b, -, h1, -, h⟩ | ⟨b, -, c, -, h1, h2, -⟩
  · exact (not_isLim_succ h).elim
  · exact succ_inj h1 ▸ h
  · exact (not_isLim_succ (h2 ▸ succ_inj h1 ▸ hl)).elim

theorem of_succ_succ (h : IsStage S N g (insert (insert a a) (insert a a)) R) :
    ∃ F₀ ∈ N, ZFSet.pair a F₀ ∈ S.raw ∧ ∃ k ∈ N, Avoid.IsCopy
      (Avoid.small N S.fam (fsEvalRel M.carrier F₀ g)) R (aleph1In M.carrier) k := by
  rcases h with ⟨h, -⟩ | ⟨b, -, h1, h2, -⟩ | ⟨b, -, c, -, h1, h2, h⟩
  · exact (not_isLim_succ h).elim
  · exact (not_isLim_succ (succ_inj h1 ▸ h2)).elim
  · obtain rfl := succ_inj ((succ_inj h1).trans h2)
    exact h

end IsStage

/-! ### The iterands are centred partial orders -/

theorem IsCentring.up {N' : Set ZFSet.{u}} [TransitiveModel N'] (h : IsCentring N O R I W)
    (hs : N ⊆ N') : IsCentring N' O R I W where
  index_mem := hs h.index_mem
  mem := hs h.mem
  countable := let ⟨f, hf, h1⟩ := h.countable; ⟨f, hs hf, h1⟩
  total := h.total
  nonempty := h.nonempty
  directed := h.directed

theorem IsCohenOrder.le_iff (h : IsCohenOrder M S.c R) {ξ η p q : ZFSet.{u}}
    (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) (hp : p ∈ cohen M.carrier)
    (hq : q ∈ cohen M.carrier) (h1 : ZFSet.pair ξ p ∈ S.c) (h2 : ZFSet.pair η q ∈ S.c) :
    ZFSet.pair ξ η ∈ R ↔ q ⊆ p := by
  refine (h ξ hξ η hη).trans ⟨?_, fun h ↦ ⟨p, hp, q, hq, h1, h2, h⟩⟩
  rintro ⟨p', -, q', -, h3, h4, h5⟩
  exact S.code_unique _ _ _ h1 h3 ▸ S.code_unique _ _ _ h2 h4 ▸ h5

/-- The orders used by the iteration are preorders with largest element `∅`. -/
theorem IsStage.preorder (h : IsStage S N g α R)
    (hR : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ R) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ R) ∧
      ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R := by
  have copy {F k : ZFSet.{u}} (h : Avoid.IsCopy F R (aleph1In M.carrier) k) :
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ R) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ R) ∧
      ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R := by
    refine ⟨fun ξ hξ ↦ h.refl hξ, fun ξ hξ ↦ h.le_zero hξ, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (hR h1)
    exact h.trans hξ hη (ZFSet.pair_mem_prod.mp (hR h2)).2 h1 h2
  rcases h with ⟨-, h⟩ | ⟨_, -, -, -, _, -, -, -, -, -, _, -, h⟩ |
    ⟨_, -, _, -, -, -, _, -, -, _, -, h⟩
  · have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
    have hz : (∅ : ZFSet.{u}) ∈ cohen M.carrier := mem_cohen.mpr ⟨by simp, ZFSet.empty_subset _,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    refine ⟨fun ξ hξ ↦ ?_, fun ξ hξ ↦ ?_, fun ξ η ζ h1 h2 ↦ ?_⟩
    · obtain ⟨p, hp, h1⟩ := S.code.total ξ hξ
      exact (h.le_iff hξ hξ hp hp h1 h1).mpr fun _ h ↦ h
    · obtain ⟨p, hp, h1⟩ := S.code.total ξ hξ
      exact (h.le_iff hξ h0 hp hz h1 S.code_zero).mpr (ZFSet.empty_subset _)
    · obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (hR h1)
      have hζ := (ZFSet.pair_mem_prod.mp (hR h2)).2
      obtain ⟨p, hp, h3⟩ := S.code.total ξ hξ
      obtain ⟨q, hq, h4⟩ := S.code.total η hη
      obtain ⟨r, hr, h5⟩ := S.code.total ζ hζ
      exact (h.le_iff hξ hζ hp hr h3 h5).mpr fun _ hx ↦
        (h.le_iff hξ hη hp hq h3 h4).mp h1 ((h.le_iff hη hζ hq hr h4 h5).mp h2 hx)
  · exact copy h
  · exact copy h

/-- The orders used by the iteration are centred. -/
theorem IsStage.exists_centring (h : IsStage S N g α R) (hs : M.carrier ⊆ N)
    (hg : g ∈ N) :
    ∃ I W, IsCentring N (aleph1In M.carrier) R I W := by
  have hON : aleph1In M.carrier ∈ N := hs aleph1In_mem
  rcases h with ⟨-, h⟩ | ⟨_, -, -, -, U, hU, h1, -, h2, -, k, hk, h⟩ |
    ⟨_, -, _, -, -, -, F₀, -, h1, k, hk, h⟩
  · obtain ⟨I, W, h⟩ := isCentring_cohen S.codes S.code.mem S.code.total S.code.surj h
    exact ⟨I, W, h.up hs⟩
  · exact ⟨_, _, isCentring_of_copy h (Tower.dual_mem hU) (Tower.empty_dual h1)
      (fun _ h _ h' ↦ Tower.union_dual h2 h h') hON hk⟩
  · have hF₀ := (ZFSet.pair_mem_prod.mp (S.raw_func.1 h1)).2
    exact ⟨_, _, isCentring_of_copy h (Avoid.small_mem (hs S.codes.B_mem)
      (fsEvalRel_mem_ext (N := N) hs hF₀ hg)) Avoid.empty_small (fun _ h _ h' ↦
        Avoid.union_small h h') hON hk⟩

/-! ### Existence -/

variable (hCH : CHIn M.carrier)

include hCH in
/-- The continuum hypothesis holds at all stages before the last one. -/
theorem chIn_stage (B : Book M) (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) : CHIn (M.extend _ hK).carrier := by
  have hccc := fsIter_hasCCC M B.mem B.func α (B.index_lt hα)
  have := b3_ch_ccc_powerset_omega_bound M _ hccc aleph1In_mem omega_subset_aleph1In
    (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hCH) (b3_hasInjectionIn_fsDomain_aleph1 hα) hK
  change HasInjectionIn _ (powersetIn _ ZFSet.omega) (aleph1In _)
  rwa [ccc_aleph1In_eq M _ hccc hK]

include hCH in
/-- There is an iterand with the property at each stage. -/
theorem exists_stage (S : Setup M) (B : Book M) (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) : ∃ R ∈ (M.extend _ hK).carrier,
      R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      IsStage S (M.extend _ hK).carrier (genericSet (B.poset (B.index_lt hα)) K) α R := by
  have hO := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func α (B.index_lt hα)) hK
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hCH := chIn_stage hCH B hα hK
  have hg : genericSet (B.poset (B.index_lt hα)) K ∈ (M.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have h1M := aleph1In_mem (M := M.carrier)
  generalize genericSet (B.poset (B.index_lt hα)) K = g at *
  generalize M.extend _ hK = N at *
  have ho := isOrdinal_aleph2In.mem hα
  rcases isLim_or_succ ho with hl | ⟨b, hb, rfl⟩
  · have hc := S.code.mem
    have hQ := cohen_mem (N := M.carrier)
    refine ⟨ZFSet.pairSep (fun ξ η ↦ ∃ p ∈ cohen M.carrier, ∃ q ∈ cohen M.carrier,
      ZFSet.pair ξ p ∈ S.c ∧ ZFSet.pair η q ∈ S.c ∧ q ⊆ p) (aleph1In M.carrier)
        (aleph1In M.carrier),
        hsub (pairSep_mem ?_ h1M h1M), Filling.pairSep_subset, .inl ⟨hl, fun ξ hξ η hη ↦
          Filling.pair_mem_pairSep.trans (by simp only [hξ, hη, true_and])⟩⟩
    generalize cohen M.carrier = Q, S.c = c at *
    tvdef
  rcases isLim_or_succ (ho.mem hb) with hl | ⟨a, ha, rfl⟩
  · obtain ⟨U, hU, h1, h2, h3, h4⟩ : ∃ U ∈ N.carrier, (∃ D, D ∈ U) ∧ (∀ D ∈ U, D ⊆ ZFSet.omega) ∧
        (∀ D ∈ U, ∀ D' ∈ U, ∃ E ∈ U, E ⊆ D ∧ E ⊆ D') ∧
        ((∃ U' ∈ N.carrier, IsStageBase M N.carrier S.e S.d S.c g b U') →
          IsStageBase M N.carrier S.e S.d S.c g b U) := by
      by_cases h : ∃ U ∈ N.carrier, IsStageBase M N.carrier S.e S.d S.c g b U
      · obtain ⟨U, hU, h⟩ := h
        exact ⟨U, hU, h.ultra.nonempty, fun D hD ↦ (h.ultra.infinite D hD).1, h.ultra.directed,
          fun _ ↦ h⟩
      · refine ⟨{ZFSet.omega}, singleton_mem omega_mem, ⟨_, ZFSet.mem_singleton.mpr rfl⟩,
          fun D hD ↦ by rw [ZFSet.mem_singleton.mp hD], fun D hD D' hD' ↦ ⟨D, hD, fun _ h ↦ h, ?_⟩,
            fun h' ↦ (h h').elim⟩
        rw [ZFSet.mem_singleton.mp hD, ZFSet.mem_singleton.mp hD']
    obtain ⟨R, hR, hRs, h⟩ := Tower.exists_isCopy hCH (Tower.dual_mem hU) ZFSet.sep_subset
      (Tower.empty_dual h1)
    rw [hO] at hRs h
    exact ⟨R, hR, hRs, .inr (.inl ⟨b, hb, rfl, hl, U, hU, h1, h2, h3, h4, h⟩)⟩
  · have ha2 := isOrdinal_aleph2In.isTransitive _ (isOrdinal_aleph2In.isTransitive _ hα hb) ha
    have hF := pair_apply_mem (isFunction_of_isFunc S.raw_func)
      ((dom_eq_of_isFunc S.raw_func).symm ▸ ha2)
    have hF₀ := apply_mem_codomain S.raw_func ha2
    obtain ⟨R, hR, hRs, h⟩ := Avoid.exists_isCopy hCH (hsub S.codes.B_mem)
      (fsEvalRel_mem_ext (N := N.carrier) hsub hF₀ hg)
    rw [hO] at hRs h
    exact ⟨R, hR, hRs, .inr (.inr ⟨_, hb, a, ha, rfl, rfl, _,
      hsub (trans fsNicePreorders_mem hF₀), hF, h⟩)⟩

/-- All iterands of the iteration have the property. -/
@[expose] def IsBook (S : Setup M) (B : Book M) : Prop :=
  ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (B.poset (B.index_lt hα)) K), IsStage S (M.extend _ hK).carrier
      (genericSet (B.poset (B.index_lt hα)) K) α (B.rel hα K)

include hCH in
/-- Under the continuum hypothesis there is an iteration of this kind. -/
theorem exists_isBook (S : Setup M) : ∃ B : Book M, IsBook S B := by
  obtain ⟨Φ, hΦ, hspec⟩ := exists_stage_formula M
  have key (B : Book M) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u}) :=
    hspec S (M.extend _ hK).carrier (subset_genericExtension _ hK.one_mem)
      (ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func α (B.index_lt hα)) hK) R _
        (genericSet_mem_genericExtension _ hK.toIsFilter) α
  have hp : tuple S.params ∈ M.carrier := by
    refine tuple_mem fun x hx ↦ ?_
    simp only [Setup.params, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    exacts [omega_mem, FS_mem, S.e_mem, S.blocks.mem, S.code.mem, nameSets_mem, cohen_mem,
      aleph2In_mem, S.raw_mem, pair_mem FS_mem S.codes.B_mem, one_mem _]
  obtain ⟨B, hB⟩ := exists_generic_book M hΦ hp fun B α hα K hK ↦ by
    obtain ⟨R, hR, hRs, h⟩ := exists_stage hCH S B hα hK
    exact ⟨R, hR, hRs, (key B hα hK R).mpr h⟩
  exact ⟨B, fun α hα K hK ↦ (key B hα hK _).mp (hB α hα K hK)⟩

/-! ### Goodness of the stages -/

theorem rel_subset (B : Book M) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u}) :
    B.rel hα K ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := fun z hz ↦ by
  obtain ⟨x, y, rfl⟩ : ∃ x y, z = ZFSet.pair x y := by
    obtain ⟨⟨x, _, y, _, h⟩, _⟩ := (FSBook.mem_evalRel_iff (Book.name_mem hα) z).mp hz
    exact ⟨x, y, h⟩
  obtain ⟨hx, hy, -⟩ := mem_fsEvalRel.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩

namespace IsBook

variable {B : Book M} (hB : IsBook S B)
include hB

theorem isPreorder (hα : α ∈ aleph2In M.carrier) :
    FSIsPreorder M.carrier α (fsIterLe M.carrier B.f α) (apply B.f α) :=
  (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hα) (Book.name_mem hα)).mpr fun K hK ↦
    (hB α hα K hK).preorder (rel_subset B hα K)

theorem exists_centring (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) : ∃ I W, IsCentring (M.extend _ hK).carrier
      (aleph1In M.carrier) (B.rel hα K) I W :=
  (hB α hα K hK).exists_centring (subset_genericExtension _ hK.one_mem)
    (genericSet_mem_genericExtension _ hK.toIsFilter)

/-- The iterands are `σ`-centred. -/
theorem isSigmaCentredIn (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) : IsSigmaCentredIn (M.extend _ hK).carrier
      (fsStagePoset M B.mem B.func (B.index_lt hα) (Book.name_mem hα) (hB.isPreorder hα) hK) :=
  let ⟨_, _, h⟩ := hB.exists_centring hα hK
  h.isSigmaCentredIn rfl rfl

/-- All stages use their iterands. -/
theorem good (hα : α ∈ aleph2In M.carrier) : B.Good α :=
  ⟨hB.isPreorder hα, (fsIter_isCCC_iff M B.mem B.func (B.index_lt hα) (Book.name_mem hα)
    (hB.isPreorder hα) (fsIter_hasCCC M B.mem B.func α (B.index_lt hα))).mpr fun _ hK ↦
      isSigmaCentredIn_implies_hasCCC _ (hB.isSigmaCentredIn hα hK)⟩

theorem centredAt {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)
    (hα : α ∈ aleph2In M.carrier) : CentredAt hG hα := by
  obtain ⟨_, _, h⟩ := hB.exists_centring hα (res_gen hG (B.index_lt hα))
  exact h.exists_map (ground_subset hG (B.index_lt hα) aleph1In_mem)

theorem cohenAt (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) : CohenAt B S.c hα :=
  fun K hK _ hξ _ hη _ hp _ hq h1 h2 ↦ ((hB α hα K hK).of_lim hl).le_iff hξ hη hp hq h1 h2

end IsBook

end TopologyByExample.IndependentSplitting
