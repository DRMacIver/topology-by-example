/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Twist
import all TopologyByExample.Forcing.CoherentTree.Twist
import all TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Internal.Selector

/-!
# Bookkeeping for iterations with restricted iterands

For every definable condition on the names for posets there is a bookkeeping function such that all
the nontrivial stages of the iteration satisfy the condition, and all names satisfying the condition
at the late stages are used. We apply this to the condition that the product of the poset with a
fixed poset `T` is ccc. This is expressed by a name for the twist of the preorder.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The validity of a stage is definable. -/
theorem definable3_fsStageGood : Definable3 M (fun α leα F ↦
    α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ FSStageGood M α leα F) := by
  have h2 := aleph2In_mem (M := M)
  have h := (((((b3_pureDelta0_toDefinablePred (M := M) pureDelta0_fsStageGood.{u}).reindex
    (fun | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 0 | 4 => 1 | 5 => 2 | _ => 3)).spec
      aleph1In_mem).spec (fsDomain_mem h2)).spec fsCntFuns_mem).spec (empty_mem M)
  refine ((Delta0Pred.mem_const h2 0).toDefinable.and
    ((Delta0Pred.mem_const fsNicePreorders_mem 2).toDefinable.and h)).of_iff fun ρ hρ ↦ ?_
  refine and_congr_right fun hα ↦ and_congr_right fun hF ↦ ?_
  exact (fsStageGood_iff_raw (trans h2 hα) (isOrdinal_aleph2In.isTransitive _ hα) hF).symm

/-- **Bookkeeping for restricted iterands.** Let `Acc` be a definable condition on the names at the
stages of an iteration. There is a bookkeeping function such that all nontrivial stages satisfy
`Acc`, and every name which satisfies `Acc` at all late stages is used at some late stage. -/
theorem exists_restricted_book (hGCH : GCHIn M) {Acc : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hAcc : Definable3 M (fun α leα F ↦
      α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ Acc α leα F)) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      (∀ β ∈ aleph2In M, FSStageGood M β (fsIterLe M book β) (apply book β) →
        Acc β (fsIterLe M book β) (apply book β)) ∧
      ∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        (∀ α ∈ aleph2In M, α₀ ∈ α → Acc α (fsIterLe M book α) F) →
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F := by
  obtain ⟨raw, hraw, hrf, hhit⟩ := exists_fsBookkeeping_of_gch (M := M) hGCH
  have h2 := aleph2In_mem (M := M)
  have hN := fsNicePreorders_mem (M := M)
  have hb := b3FBad_mem_fsNicePreorders (M := M)
  have hrn := isFunction_of_isFunc hrf
  let Good (α leα F : ZFSet.{u}) := ZFSet.pair α F ∈ raw ∧ Acc α leα F
  have hin {α F} (h : ZFSet.pair α F ∈ raw) := ZFSet.pair_mem_prod.mp (hrf.1 h)
  have hGood : Definable3 M Good :=
    ((Delta0Pred.pair_mem_const trans nonempty hraw 0 2).toDefinable.and hAcc).of_iff
      fun ρ _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2.2⟩, fun h ↦ ⟨h.1, (hin h.1).1, (hin h.1).2, h.2⟩⟩
  let Choose (α leα F : ZFSet.{u}) := Good α leα F ∨ (¬ ∃ F' ∈ M, Good α leα F') ∧ F = b3FBad M
  have hCh : Definable3 M Choose := hGood.or
    (((hGood.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).ex.of_iff fun _ _ ↦ Iff.rfl).not.and
      (DefinablePred.eq_const (i := 2) (trans hN hb)))
  have huniq : ∀ α ∈ M, ∀ leα ∈ M, ∃! F, F ∈ fsNicePreorders M ∧ Choose α leα F := by
    intro α _ leα _
    by_cases hex : ∃ F ∈ M, Good α leα F
    · obtain ⟨F, hF, hg⟩ := hex
      refine ⟨F, ⟨(hin hg.1).2, .inl hg⟩, fun F' ⟨_, h⟩ ↦ ?_⟩
      rcases h with h | h
      · exact hrn.2 _ _ _ h.1 hg.1
      · exact (h.1 ⟨F, hF, hg⟩).elim
    · refine ⟨_, ⟨hb, .inr ⟨hex, rfl⟩⟩, fun F ⟨hF, h⟩ ↦ ?_⟩
      rcases h with h | h
      · exact (hex ⟨F, trans hN hF, h⟩).elim
      · exact h.2
  obtain ⟨book, hB, hBf, hBs⟩ := b3_exists_dynamic_fsBook hCh huniq
  refine ⟨book, hB, hBf, fun β hβ hg ↦ ?_, fun F hF α₀ hα₀ hall ↦ ?_⟩
  · rcases hBs β hβ with h | h
    · exact h.2
    · let P := fsIterPoset M book hB hBf β (ZFSet.mem_insert_of_mem _ hβ)
      rw [h.2] at hg
      exact (b3_not_fsIsPreorder_fBad P.one_mem_P (P.le_refl ∅ P.one_mem_P) hg.1).elim
  · obtain ⟨α, hα, h0, h⟩ := hhit F hF α₀ hα₀
    have hp : ZFSet.pair α F ∈ raw :=
      h ▸ pair_apply_mem hrn ((dom_eq_of_isFunc hrf).symm ▸ hα)
    refine ⟨α, hα, h0, ?_⟩
    rcases hBs α hα with h' | h'
    · exact hrn.2 _ _ _ h'.1 hp
    · exact (h'.1 ⟨F, trans hN hF, hp, hall α hα h0⟩).elim

/-- `F₂` is the name for the twist of the relation named by `F`. -/
def IsTwistName (M : Set ZFSet.{u}) [TransitiveModel M] (Λ F F₂ : ZFSet.{u}) : Prop :=
  ∀ z ∈ ZFSet.prod (aleph1In M) (aleph1In M), ∀ u, u ∈ apply F₂ z ↔
    ∃ w ∈ ZFSet.prod (aleph1In M) (aleph1In M), ZFSet.pair z w ∈ Λ ∧ u ∈ apply F w

private theorem mem_apply_nice {F z u : ZFSet.{u}} (hF : F ∈ fsNicePreorders M)
    (hz : z ∈ ZFSet.prod (aleph1In M) (aleph1In M)) :
    u ∈ apply F z ↔ ∃ S ∈ cntSubsetsIn M (fsDomain M (aleph2In M)), ZFSet.pair z S ∈ F ∧ u ∈ S := by
  have h1 := aleph1In_mem (M := M)
  have hf := ((mem_funsIn (prod_mem h1 h1)
    (cntSubsetsIn_mem (fsDomain_mem (aleph2In_mem (M := M))))).mp hF).2
  have hn := isFunction_of_isFunc hf
  have hp := pair_apply_mem hn ((dom_eq_of_isFunc hf).symm ▸ hz)
  refine ⟨fun h ↦ ⟨_, (ZFSet.pair_mem_prod.mp (hf.1 hp)).2, hp, h⟩, ?_⟩
  rintro ⟨S, -, hS, h⟩
  rwa [apply_eq_of_mem hn hS]

private theorem isTwistName_iff {Λ F F₂ : ZFSet.{u}} (hF : F ∈ fsNicePreorders M)
    (hF₂ : F₂ ∈ fsNicePreorders M) : IsTwistName M Λ F F₂ ↔
      ∀ z ∈ ZFSet.prod (aleph1In M) (aleph1In M), ∀ u ∈ fsDomain M (aleph2In M),
        (∃ S ∈ cntSubsetsIn M (fsDomain M (aleph2In M)), ZFSet.pair z S ∈ F₂ ∧ u ∈ S) ↔
          ∃ w ∈ ZFSet.prod (aleph1In M) (aleph1In M), ZFSet.pair z w ∈ Λ ∧
            ∃ S ∈ cntSubsetsIn M (fsDomain M (aleph2In M)), ZFSet.pair w S ∈ F ∧ u ∈ S := by
  have h2 := fsDomain_mem (aleph2In_mem (M := M))
  have hr (z u) : (∃ w ∈ ZFSet.prod (aleph1In M) (aleph1In M), ZFSet.pair z w ∈ Λ ∧
      u ∈ apply F w) ↔ ∃ w ∈ ZFSet.prod (aleph1In M) (aleph1In M), ZFSet.pair z w ∈ Λ ∧
        ∃ S ∈ cntSubsetsIn M (fsDomain M (aleph2In M)), ZFSet.pair w S ∈ F ∧ u ∈ S :=
    exists_congr fun w ↦ and_congr_right fun hw ↦ and_congr_right fun _ ↦ mem_apply_nice hF hw
  refine forall₂_congr fun z hz ↦ ⟨fun h u _ ↦ ?_, fun h u ↦ ?_⟩
  · rw [← mem_apply_nice hF₂ hz, h, hr]
  · rw [mem_apply_nice hF₂ hz, hr]
    by_cases hu : u ∈ fsDomain M (aleph2In M)
    · exact h u hu
    · refine iff_of_false ?_ ?_
      · rintro ⟨S, hS, -, h'⟩
        exact hu (((mem_cntSubsetsIn h2).mp hS).2.1 h')
      · rintro ⟨w, -, -, S, hS, -, h'⟩
        exact hu (((mem_cntSubsetsIn h2).mp hS).2.1 h')

/-- Being the name for the twist is definable. -/
theorem definable2_isTwistName {Λ : ZFSet.{u}} (hΛ : Λ ∈ M) : Definable2 M (fun F F₂ ↦
    F ∈ fsNicePreorders M ∧ F₂ ∈ fsNicePreorders M ∧ IsTwistName M Λ F F₂) := by
  have h1 := aleph1In_mem (M := M)
  have h2 := fsDomain_mem (aleph2In_mem (M := M))
  have hc := cntSubsetsIn_mem h2
  have hin (z u F : ℕ) : Delta0Pred M (fun ρ ↦ ∃ S ∈ cntSubsetsIn M (fsDomain M (aleph2In M)),
      ZFSet.pair (ρ z) S ∈ ρ F ∧ ρ u ∈ S) := Delta0Pred.bex_const trans hc
    ((Delta0Pred.pair_mem trans nonempty (z + 1) 0 (F + 1)).and
      (Delta0Pred.mem nonempty (u + 1) 0))
  have hd := Delta0Pred.ball_const trans (prod_mem h1 h1) (Delta0Pred.ball_const trans h2
    ((hin 1 0 3).iff (Delta0Pred.bex_const trans (prod_mem h1 h1)
      ((Delta0Pred.pair_mem_const trans nonempty hΛ 2 0).and (hin 0 1 3)))))
  refine ((Delta0Pred.mem_const fsNicePreorders_mem 0).and
    ((Delta0Pred.mem_const fsNicePreorders_mem 1).and hd)).toDefinable.of_iff fun ρ _ ↦ ?_
  exact and_congr_right fun hF ↦ and_congr_right fun hF₂ ↦ (isTwistName_iff hF hF₂).symm

/-- Every name for a relation has a name for its twist. -/
theorem exists_isTwistName {T : ForcingPoset M} {θ Λ : ZFSet.{u}} {f g : ZFSet.{u} → ZFSet.{u}}
    (hC : IsCode T θ Λ f g) {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M) :
    ∃ F₂ ∈ fsNicePreorders M, IsTwistName M Λ F F₂ := by
  have h1 := aleph1In_mem (M := M)
  have h2 := fsDomain_mem (aleph2In_mem (M := M))
  have hc := cntSubsetsIn_mem h2
  let R (z S : ZFSet.{u}) := ∀ u ∈ fsDomain M (aleph2In M), u ∈ S ↔
    ∃ w ∈ ZFSet.prod (aleph1In M) (aleph1In M), ZFSet.pair z w ∈ Λ ∧
      ∃ S ∈ cntSubsetsIn M (fsDomain M (aleph2In M)), ZFSet.pair w S ∈ F ∧ u ∈ S
  have hR : Definable2 M R := by
    refine (Delta0Pred.ball_const trans h2 ((Delta0Pred.mem nonempty 0 2).iff
      (Delta0Pred.bex_const trans (prod_mem h1 h1)
        ((Delta0Pred.pair_mem_const trans nonempty hC.mem' 2 0).and
          (Delta0Pred.bex_const trans hc ((Delta0Pred.pair_mem_const trans nonempty
            (trans fsNicePreorders_mem hF) 1 0).and
              (Delta0Pred.mem nonempty 2 0))))))).toDefinable.of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨F₂, hF₂, hf, hs⟩ := exists_selector_of_definable (prod_mem h1 h1) hc hR fun z hz ↦ by
    obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp hz
    have hfs := ((mem_funsIn (prod_mem h1 h1) hc).mp hF).2
    by_cases hle : T.Le (g ξ) (g η)
    · have hw := ZFSet.pair_mem_prod.mpr ⟨hC.fst ξ hξ, hC.fst η hη⟩
      refine ⟨_, apply_mem_codomain hfs hw, fun u _ ↦ ?_⟩
      rw [mem_apply_nice hF hw]
      constructor
      · exact fun h ↦ ⟨_, hw, (hC.twist ξ hξ η hη _).mpr ⟨rfl, hle⟩, h⟩
      · rintro ⟨w, -, h, h'⟩
        rwa [((hC.twist ξ hξ η hη _).mp h).1] at h'
    · refine ⟨∅, (mem_cntSubsetsIn h2).mpr ⟨empty_mem M, ZFSet.empty_subset _,
        isCountableIn_empty⟩, fun u _ ↦ iff_of_false (ZFSet.notMem_empty u) ?_⟩
      rintro ⟨w, -, h, -⟩
      exact hle ((hC.twist ξ hξ η hη _).mp h).2
  have hN : F₂ ∈ fsNicePreorders M := (mem_funsIn (prod_mem h1 h1) hc).mpr ⟨hF₂, hf⟩
  refine ⟨F₂, hN, (isTwistName_iff hF hN).mpr fun z hz u hu ↦ ?_⟩
  rw [← mem_apply_nice hN hz]
  exact hs z hz u hu

/-- The name for the twist is evaluated to the twist. -/
theorem fsEvalRel_isTwistName {Λ F F₂ G : ZFSet.{u}} (h : IsTwistName M Λ F F₂) :
    fsEvalRel M F₂ G = twistRel (aleph1In M) Λ (fsEvalRel M F G) := by
  ext z
  simp only [fsEvalRel, twistRel, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ ⟨?_, ?_⟩
  · rintro ⟨t, ht, hG⟩
    obtain ⟨w, hw, hz, h'⟩ := (h z hz t).mp ht
    exact ⟨w, ⟨hw, t, h', hG⟩, hz⟩
  · rintro ⟨w, ⟨hw, t, h', hG⟩, hz'⟩
    exact ⟨t, (h z hz t).mpr ⟨w, hw, hz', h'⟩, hG⟩

/-- The name `F` and the name for its twist are valid at the stage `α`. For the names of preorders
this says that the product with the coded poset is ccc. -/
def TwistGood (M : Set ZFSet.{u}) [TransitiveModel M] (Λ α leα F : ZFSet.{u}) : Prop :=
  FSStageGood M α leα F ∧
    ∃ F₂ ∈ fsNicePreorders M, IsTwistName M Λ F F₂ ∧ FSStageGood M α leα F₂

/-- The condition on the names in the bookkeeping is definable. -/
theorem definable3_twistGood {Λ : ZFSet.{u}} (hΛ : Λ ∈ M) : Definable3 M (fun α leα F ↦
    α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ TwistGood M Λ α leα F) := by
  have hg := definable3_fsStageGood (M := M)
  refine (hg.and (((definable2_isTwistName hΛ).reindex (fun | 0 => 3 | _ => 0)).and
    (hg.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))).ex).of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨⟨hα, hF, h⟩, F₂, -, ⟨-, h2, ht⟩, -, -, h'⟩
    exact ⟨hα, hF, h, F₂, h2, ht, h'⟩
  · rintro ⟨hα, hF, h, F₂, h2, ht, h'⟩
    exact ⟨⟨hα, hF, h⟩, F₂, trans fsNicePreorders_mem h2, ⟨hF, h2, ht⟩, hα, h2, h'⟩

end TopologyByExample.Forcing.CoherentTree
