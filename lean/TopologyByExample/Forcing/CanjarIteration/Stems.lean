/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Stage
public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
public import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# Finite sets with a finite sequence

The stems used in the iteration are the pairs of a finite set of natural numbers and a finite
sequence of zeros and ones, ordered by extension in both coordinates. Under the continuum hypothesis
they give a stage for every unbounded family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {B : ZFSet.{u}}

private theorem exists_stems : ∃ S L E r K : ZFSet.{u}, K ∈ N ∧ Stems N S L E r ∧
    StemOrder S L E r rndBinSeqs K := by
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have hQ : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  let F := finSubsetsIn N ZFSet.omega
  have hF : F ∈ N := finSubsetsIn_mem hωN
  have hFm {a} : a ∈ F ↔ a ∈ N ∧ a ⊆ ZFSet.omega ∧ IsFiniteIn N a := mem_finSubsetsIn hωN
  let S := ZFSet.prod F rndBinSeqs
  have hS : S ∈ N := prod_mem hF hQ
  let L := ZFSet.sep (fun p ↦ ∃ a ∈ F, ∃ c ∈ rndBinSeqs, ∃ a' ∈ F, ∃ c' ∈ rndBinSeqs,
    p = ZFSet.pair (ZFSet.pair a c) (ZFSet.pair a' c') ∧ a ⊆ a' ∧ c ⊆ c') (ZFSet.prod S S)
  let E := ZFSet.sep (fun p ↦ ∃ a ∈ F, ∃ c ∈ rndBinSeqs, ∃ a' ∈ F, ∃ c' ∈ rndBinSeqs,
    ∃ k ∈ ZFSet.omega, p = ZFSet.pair (ZFSet.pair a c) (ZFSet.pair (ZFSet.pair a' c') k) ∧
      k ∈ a' ∧ ¬ k ∈ a) (ZFSet.prod S (ZFSet.prod S ZFSet.omega))
  let K := ZFSet.sep (fun p ↦ ∃ a ∈ F, ∃ c ∈ rndBinSeqs, p = ZFSet.pair (ZFSet.pair a c) c)
    (ZFSet.prod S rndBinSeqs)
  have hLN : L ∈ N := by
    refine sep_mem' (prod_mem hS hS) ?_
    zfdef
  have hEN : E ∈ N := by
    refine sep_mem' (prod_mem hS (prod_mem hS hωN)) ?_
    zfdef
  have hKN : K ∈ N := by
    refine sep_mem' (prod_mem hS hQ) ?_
    zfdef
  have hSm {a c} : ZFSet.pair a c ∈ S ↔ a ∈ F ∧ c ∈ rndBinSeqs := ZFSet.pair_mem_prod
  have hL {a c a' c'} (h : ZFSet.pair a c ∈ S) (h' : ZFSet.pair a' c' ∈ S) :
      ZFSet.pair (ZFSet.pair a c) (ZFSet.pair a' c') ∈ L ↔ a ⊆ a' ∧ c ⊆ c' := by
    constructor
    · intro hp
      obtain ⟨-, _, _, _, _, _, _, _, _, hp, h⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
      exact h
    · exact fun hh ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h, h'⟩, a, (hSm.mp h).1, c,
        (hSm.mp h).2, a', (hSm.mp h').1, c', (hSm.mp h').2, rfl, hh⟩
  have hE {a c a' c' k} (h : ZFSet.pair a c ∈ S) (h' : ZFSet.pair a' c' ∈ S)
      (hk : k ∈ ZFSet.omega) :
      ZFSet.pair (ZFSet.pair a c) (ZFSet.pair (ZFSet.pair a' c') k) ∈ E ↔ k ∈ a' ∧ k ∉ a := by
    constructor
    · intro hp
      obtain ⟨-, _, _, _, _, _, _, _, _, _, _, hp, h⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
      obtain ⟨h₃, rfl⟩ := ZFSet.pair_inj.mp h₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₃
      exact h
    · exact fun hh ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h, ZFSet.pair_mem_prod.mpr
        ⟨h', hk⟩⟩, a, (hSm.mp h).1, c, (hSm.mp h).2, a', (hSm.mp h').1, c', (hSm.mp h').2, k, hk,
          rfl, hh⟩
  have hK {a c q} (h : ZFSet.pair a c ∈ S) : ZFSet.pair (ZFSet.pair a c) q ∈ K ↔ q = c := by
    constructor
    · intro hp
      obtain ⟨-, _, _, _, _, hp⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (ZFSet.pair_inj.mp h₁).2.symm
    · rintro rfl
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h, (hSm.mp h).2⟩, a, (hSm.mp h).1, _,
        (hSm.mp h).2, rfl⟩
  have hS' : ∀ s ∈ S, ∃ a c, s = ZFSet.pair a c := fun s hs ↦ by
    obtain ⟨a, _, c, _, rfl⟩ := ZFSet.mem_prod.mp hs
    exact ⟨a, c, rfl⟩
  have h0 : (∅ : ZFSet.{u}) ∈ F := hFm.mpr
    ⟨empty_mem N, fun _ h ↦ (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩
  have h0Q : (∅ : ZFSet.{u}) ∈ rndBinSeqs := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  have hr : ZFSet.pair ∅ ∅ ∈ S := hSm.mpr ⟨h0, h0Q⟩
  have hcount : IsCountableIn N S := isCountableIn_prod hF hQ
    (hasInjectionIn_finSubsetsIn hωN hωN (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (hasInjectionIn_refl hωN)) isCountableIn_rndBinSeqs
  refine ⟨S, L, E, ZFSet.pair ∅ ∅, K, hKN, ⟨hS, hLN, hEN, hr, hcount, ?_, ?_⟩, ?_⟩
  · intro s hs t ht _
    obtain ⟨a, c, rfl⟩ := hS' s hs
    obtain ⟨a', c', rfl⟩ := hS' t ht
    obtain ⟨b, hb, hbd⟩ := finSubset_omega_bounded (hSm.mp ht).1
    exact ⟨b, hb, fun k hk he ↦ hbd k ((hE hs ht hk).mp he).1⟩
  · intro s hs k hk
    obtain ⟨a, c, rfl⟩ := hS' s hs
    obtain ⟨ha, hc⟩ := hSm.mp hs
    obtain ⟨haN, haω, haf⟩ := hFm.mp ha
    have hkN := TransitiveModel.trans hωN hk
    have ht : ZFSet.pair (insert k a) c ∈ S := hSm.mpr ⟨hFm.mpr ⟨insert_mem hkN haN,
      fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hk) (fun h ↦ haω h),
      isFiniteIn_insert hkN haN haf⟩, hc⟩
    refine ⟨_, ht, (hL hs ht).mpr ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h⟩,
      fun j hj he ↦ ?_, (hE hr ht hk).mpr ⟨ZFSet.mem_insert _ _, ZFSet.notMem_empty _⟩⟩
    obtain ⟨h₁, h₂⟩ := (hE hs ht hj).mp he
    exact (ZFSet.mem_insert_iff.mp h₁).resolve_right h₂
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro s hs
    obtain ⟨a, c, rfl⟩ := hS' s hs
    exact (hL hs hs).mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩
  · intro s hs k hk he
    obtain ⟨a, c, rfl⟩ := hS' s hs
    obtain ⟨h₁, h₂⟩ := (hE hs hs hk).mp he
    exact h₂ h₁
  · intro s hs
    obtain ⟨a, c, rfl⟩ := hS' s hs
    exact (hL hr hs).mpr ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  · intro s hs t ht w hw h h'
    obtain ⟨a, c, rfl⟩ := hS' s hs
    obtain ⟨a', c', rfl⟩ := hS' t ht
    obtain ⟨a'', c'', rfl⟩ := hS' w hw
    obtain ⟨h₁, h₂⟩ := (hL hs ht).mp h
    obtain ⟨h₃, h₄⟩ := (hL ht hw).mp h'
    exact (hL hs hw).mpr ⟨fun _ h ↦ h₃ (h₁ h), fun _ h ↦ h₄ (h₂ h)⟩
  · intro s hs t ht w hw k hk _ _ he
    obtain ⟨a, c, rfl⟩ := hS' s hs
    obtain ⟨a', c', rfl⟩ := hS' t ht
    obtain ⟨a'', c'', rfl⟩ := hS' w hw
    obtain ⟨h₁, h₂⟩ := (hE hs hw hk).mp he
    by_cases h : k ∈ a'
    · exact .inl ((hE hs ht hk).mpr ⟨h, h₂⟩)
    · exact .inr ((hE ht hw hk).mpr ⟨h₁, h⟩)
  · intro s hs t ht k hk h he
    obtain ⟨a, c, rfl⟩ := hS' s hs
    obtain ⟨a', c', rfl⟩ := hS' t ht
    exact (hE hr ht hk).mpr ⟨((hL hs ht).mp h).1 ((hE hr hs hk).mp he).1, ZFSet.notMem_empty _⟩
  · intro s hs t ht h p _ q _ hp hq
    obtain ⟨a, c, rfl⟩ := hS' s hs
    obtain ⟨a', c', rfl⟩ := hS' t ht
    obtain rfl := (hK hs).mp hp
    obtain rfl := (hK ht).mp hq
    exact ((hL hs ht).mp h).2
  · intro T hT s hs
    obtain ⟨a, c, rfl⟩ := hS' s hs
    obtain ⟨ha, hc⟩ := hSm.mp hs
    obtain ⟨q, hq, hcq, hqT⟩ := hT c hc
    have ht : ZFSet.pair a q ∈ S := hSm.mpr ⟨ha, hq⟩
    exact ⟨_, ht, (hL hs ht).mpr ⟨fun _ h ↦ h, hcq⟩, fun k hk he ↦
      ((hE hs ht hk).mp he).2 ((hE hs ht hk).mp he).1, q, hq, (hK ht).mpr rfl, hqT⟩

/-- Under the continuum hypothesis there is a stage for every unbounded family. -/
theorem exists_stage (hch : CHIn N) (hB : B ∈ N) (hu : Unbounded N (aleph1In N) B)
    (hdown : ∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
      ZFSet.pair ξ (ZFSet.pair n w) ∈ B) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
      Stage N (aleph1In N) ZFSet.omega rndBinSeqs B R := by
  obtain ⟨S, L, E, r, K, hK, hst, ho⟩ := exists_stems (N := N)
  obtain ⟨U, hU⟩ := exists_preserving hch hst hB hu hdown
  exact hU.exists_stage hch hst ho hK rndBinSeqs_mem

end TopologyByExample.Forcing.CanjarIteration
