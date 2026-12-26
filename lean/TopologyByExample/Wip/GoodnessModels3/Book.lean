/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.StageBook
public import TopologyByExample.Wip.GoodnessModels3.Reading
public import TopologyByExample.Wip.GoodnessModels3.Successor
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# The iteration with ultrafilters

Under the continuum hypothesis there is a finite-support iteration of length `ω₂` with the following
iterands. At limit stages the iterand is the order of the finite partial functions. At each other
stage it is a copy of the Mathias–Prikry forcing of an ultrafilter which treats all guessed
proposals at the good places, where the guesses are read from the generic filter. All iterands are
`σ`-centred.

* `StageSetup.IsBook`, `StageSetup.exists_isBook`: the iteration;
* `StageSetup.IsBook.good`, `StageSetup.IsBook.cohenAt`: the stages use their iterands;
* `StageSetup.IsBook.exists_ultrafilter`: the ultrafilter of a stage which is not a limit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel IndependentSplitting

namespace StageSetup

variable {M : CTM.{u}} {S : StageSetup M} {N : Set ZFSet.{u}} [TransitiveModel N]
variable {R g α : ZFSet.{u}}

theorem IsTreating.exists_order (h : S.IsTreating N g α R) (hMN : M.carrier ⊆ N) :
    ∃ D e, IsUltrafilterIn N D ∧ D ⊆ powersetIn N ZFSet.omega ∧ ZFSet.omega ∈ D ∧ e ∈ N ∧
      IsOrder N (aleph1In M.carrier) ZFSet.omega (fins ZFSet.omega) D e R := by
  obtain ⟨_, -, _, -, B, hB, h1, D, hD, hDs, hBD, -, e, he, h2⟩ := h.exists_ultrafilter hMN
  exact ⟨D, e, hD, hDs, hD.upward _ (hBD ((h1.base hB).2.1 ∅ ZFSet.omega_zero)) _ omega_mem
    (fun _ h ↦ h) fun x hx ↦ (ZFSet.mem_sdiff.mp hx).1, he, h2⟩

/-- The order of the finite partial functions has the form which was used for another
iteration. -/
theorem cohen_le_iff (h : IsCohenOrder M S.c R) {ξ η p q : ZFSet.{u}}
    (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) (hp : p ∈ cohen M.carrier)
    (hq : q ∈ cohen M.carrier) (h1 : ZFSet.pair ξ p ∈ S.c) (h2 : ZFSet.pair η q ∈ S.c) :
    ZFSet.pair ξ η ∈ R ↔ q ⊆ p := by
  refine (h ξ hξ η hη).trans ⟨?_, fun h ↦ ⟨p, hp, q, hq, h1, h2, h⟩⟩
  rintro ⟨p', -, q', -, h3, h4, h5⟩
  exact S.code_unique _ _ _ h1 h3 ▸ S.code_unique _ _ _ h2 h4 ▸ h5

/-- The iterands are preorders with largest element `∅`. -/
theorem IsStage.preorder (h : S.IsStage N g α R) (hMN : M.carrier ⊆ N)
    (hR : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ R) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ R) ∧
      ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R := by
  rcases h with ⟨-, h⟩ | ⟨-, h⟩
  · have hz : (∅ : ZFSet.{u}) ∈ cohen M.carrier := mem_cohen.mpr ⟨by simp, ZFSet.empty_subset _,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    refine ⟨fun ξ hξ ↦ ?_, fun ξ hξ ↦ ?_, fun ξ η ζ h1 h2 ↦ ?_⟩
    · obtain ⟨p, hp, h1⟩ := S.code.total ξ hξ
      exact (cohen_le_iff h hξ hξ hp hp h1 h1).mpr fun _ h ↦ h
    · obtain ⟨p, hp, h1⟩ := S.code.total ξ hξ
      exact (cohen_le_iff h hξ zero_mem_aleph1 hp hz h1 S.code_zero).mpr (ZFSet.empty_subset _)
    · obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (hR h1)
      have hζ := (ZFSet.pair_mem_prod.mp (hR h2)).2
      obtain ⟨p, hp, h3⟩ := S.code.total ξ hξ
      obtain ⟨q, hq, h4⟩ := S.code.total η hη
      obtain ⟨r, hr, h5⟩ := S.code.total ζ hζ
      exact (cohen_le_iff h hξ hζ hp hr h3 h5).mpr fun _ hx ↦
        (cohen_le_iff h hξ hη hp hq h3 h4).mp h1
          ((cohen_le_iff h hη hζ hq hr h4 h5).mp h2 hx)
  · obtain ⟨D, e, hD, hDs, -, -, h1⟩ := h.exists_order hMN
    exact h1.preorder (fun t ht ↦ (mem_fins.mp ht).1)
      (fun A hA ↦ ((mem_powersetIn omega_mem).mp (hDs hA)).2) hR

/-- The iterands are centred. -/
theorem IsStage.exists_centring (h : S.IsStage N g α R) (hMN : M.carrier ⊆ N) :
    ∃ I W, IsCentring N (aleph1In M.carrier) R I W := by
  rcases h with ⟨-, h⟩ | ⟨-, h⟩
  · obtain ⟨x, i, fam, hY⟩ := Avoid.exists_codes (N := M.carrier)
    obtain ⟨I, W, h⟩ := isCentring_cohen hY S.code.mem S.code.total S.code.surj h
    exact ⟨I, W, h.up hMN⟩
  · obtain ⟨D, e, hD, -, hω, he, h1⟩ := h.exists_order hMN
    have hωN : ZFSet.omega.{u} ∈ N := omega_mem
    refine ⟨_, _, h1.isCentring (fins_mem hωN) ?_ (hMN aleph1In_mem) hD.mem he hω hD.inter⟩
    rw [fins_eq hωN]
    exact b3_hasInjectionIn_finSubsetsIn hωN hωN (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega

/-! ### Existence -/

variable (S) in
/-- There is an iterand with the property at each stage. -/
theorem exists_stage (hCH : CHIn M.carrier) (B : Book M) (hα : α ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
    ∃ R ∈ (M.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      S.IsStage (M.extend _ hK).carrier (genericSet (B.poset (B.index_lt hα)) K) α R := by
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  by_cases hl : IsLim α
  · have h1 := aleph1In_mem (M := M.carrier)
    have hc := S.code.mem
    have hQ := cohen_mem (N := M.carrier)
    refine ⟨ZFSet.pairSep (fun ξ η ↦ ∃ p ∈ cohen M.carrier, ∃ q ∈ cohen M.carrier,
      ZFSet.pair ξ p ∈ S.c ∧ ZFSet.pair η q ∈ S.c ∧ q ⊆ p) (aleph1In M.carrier)
        (aleph1In M.carrier), hMN (pairSep_mem ?_ h1 h1), Filling.pairSep_subset,
          .inl ⟨hl, fun ξ hξ η hη ↦ Filling.pair_mem_pairSep.trans
            (by simp only [hξ, hη, true_and])⟩⟩
    generalize cohen M.carrier = Q, S.c = c at *
    tvdef
  · obtain ⟨R, hR, hRs, h⟩ := S.exists_isTreating hMN
      (ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func α (B.index_lt hα)) hK)
        (chIn_stage hCH B hα hK) (genericSet_mem_genericExtension _ hK.toIsFilter) hα
    exact ⟨R, hR, hRs, .inr ⟨hl, h⟩⟩

variable (S) in
/-- All iterands of the iteration have the property. -/
def IsBook (B : Book M) : Prop :=
  ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
    (hK : IsGeneric (B.poset (B.index_lt hα)) K), S.IsStage (M.extend _ hK).carrier
      (genericSet (B.poset (B.index_lt hα)) K) α (B.rel hα K)

theorem params_mem : tuple S.params ∈ M.carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hO := aleph1In_mem (M := M.carrier)
  have hp := patterns_mem_model hO
  have hi := items_mem_model hO
  refine tuple_mem fun x hx ↦ ?_
  simp only [params, List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl
  exacts [hω, fins_mem hω, prod_mem (fins_mem hω) hi, prod_mem hω (fins_mem hω), fins_mem hp,
    fins_mem hO, hp, sUnion_mem (sUnion_mem hi), sUnion_mem (sUnion_mem S.ind_mem), S.lab_mem,
    S.ind_mem, S.mis_mem, S.sh_mem, S.gr_mem, S.ind₁_mem, S.ind₂_mem, S.code.mem, cohen_mem,
    S.dat_mem]

variable (S) in
/-- **Under the continuum hypothesis there is an iteration of this kind.** -/
theorem exists_isBook (hCH : CHIn M.carrier) : ∃ B : Book M, S.IsBook B := by
  obtain ⟨Φ, hΦ, hspec⟩ := exists_setup_formula M
  obtain ⟨B, hB⟩ := exists_generic_book M hΦ S.params_mem fun B α hα K hK ↦ by
    obtain ⟨R, hR, hRs, h⟩ := S.exists_stage hCH B hα hK
    exact ⟨R, hR, hRs, (hspec S _ R _ α).mpr h⟩
  exact ⟨B, fun α hα K hK ↦ (hspec S _ _ _ α).mp (hB α hα K hK)⟩

/-! ### The stages -/

namespace IsBook

variable {B : Book M} (hB : S.IsBook B)
include hB

theorem isPreorder (hα : α ∈ aleph2In M.carrier) :
    FSIsPreorder M.carrier α (fsIterLe M.carrier B.f α) (apply B.f α) :=
  (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hα) (Book.name_mem hα)).mpr fun K hK ↦
    (hB α hα K hK).preorder (subset_genericExtension _ hK.one_mem) (rel_subset B hα K)

theorem exists_centring (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hα)) K) : ∃ I W, IsCentring (M.extend _ hK).carrier
      (aleph1In M.carrier) (B.rel hα K) I W :=
  (hB α hα K hK).exists_centring (subset_genericExtension _ hK.one_mem)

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

theorem cohenAt (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) : CohenAt B S.c hα := by
  intro K hK _ hξ _ hη _ hp _ hq h1 h2
  rcases hB α hα K hK with ⟨-, h⟩ | ⟨h, -⟩
  exacts [cohen_le_iff h hξ hη hp hq h1 h2, (h hl).elim]

variable {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)

/-- **The iterand at a stage which is not a limit** is the Mathias–Prikry forcing of an ultrafilter
which contains the sets that are read from the generic filter and treats all guessed proposals at
the good places. -/
theorem exists_ultrafilter (hα : α ∈ aleph2In M.carrier) (hl : ¬ IsLim α) :
    ∃ fam ∈ St hG (B.index_lt hα), ∃ hit ∈ St hG (B.index_lt hα), ∃ A ∈ St hG (B.index_lt hα),
      S.IsReading (St hG (B.index_lt hα)) (gs (G := G) (B.index_lt hα)) α fam hit A ∧
      ∃ D, IsUltrafilterIn (St hG (B.index_lt hα)) D ∧ A ⊆ D ∧
        (∀ δ ∈ aleph1In M.carrier, (S.data fam hit).GoodAtPlace A δ →
          (S.data fam hit).TreatedBy D δ) ∧
        ∃ e ∈ St hG (B.index_lt hα), IsMathias (iterand hG hα (hB.good hα)) D e := by
  rcases hB α hα _ (res_gen hG (B.index_lt hα)) with ⟨h, -⟩ | ⟨-, h⟩
  · exact (hl h).elim
  obtain ⟨fam, hfam, hit, hhit, A, hA, h1, D, hD, -, hAD, hDt, e, he, h2⟩ :=
    h.exists_ultrafilter (ground_subset hG (B.index_lt hα))
  exact ⟨fam, hfam, hit, hhit, A, hA, h1, D, hD, hAD, hDt, e, he,
    h2.isMathias (iterand_P hG hα _) (iterand_le hG hα _)⟩

end IsBook

end StageSetup

end TopologyByExample.GoodnessModels
