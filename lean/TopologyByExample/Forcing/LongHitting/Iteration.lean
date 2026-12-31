/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongHitting.Hits
public import TopologyByExample.Forcing.LongHitting.Successor
import TopologyByExample.Forcing.IndependentSplitting.StageBook

/-!
# Countable tests through the long iteration

Induct on proper initial segments. At a limit the possible values form a definable decreasing
chain in the current extension. Countably many of its sets suffice. As every real belongs to
a proper initial segment, the conclusion also holds at the last stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.LongHitting

open Forcing Forcing.TransitiveModel

open IndependentSplitting

namespace Schedule

variable {M : CTM.{u}} {B α β R : ZFSet.{u}} (s : Schedule M B) {G : Set ZFSet.{u}}
  (hG : IsGeneric s.poset G)

private theorem at_limit (hα : α ∈ (frame M).L) (hβ : β ∈ (frame M).L) (ha : α ∈ β)
    (hl : IsLim β) (hR : R ∈ (s.model hG hα).carrier)
    (ih : ∀ δ, ∀ hd : δ ∈ β, α ∈ δ →
      Tested (s.model hG ((frame M).L_ord.isTransitive.mem_trans hd hβ)).carrier R) :
    Tested (s.model hG hβ).carrier R := by
  let I := frame M
  have hr := s.mono hG hα hβ ha hR
  refine ⟨hr, fun A hA hi ↦ ?_⟩
  obtain ⟨D, hD, ht⟩ := (s.extension hG hβ).exists_table hA
  let J := ZFSet.sep (fun δ ↦ α ∈ δ) β
  have hJ : J ∈ (s.model hG hβ).carrier := by
    have haM := trans I.L_mem hα
    exact (s.extension hG hβ).subset_model (sep_mem_of_definable (by zfdef) (trans I.L_mem hβ))
  let W := s.possibleAt G hβ D
  have hw : ∀ δ ∈ J, IsInfiniteSubOmega (W δ) :=
    fun _ hd ↦ s.possibleAt_infinite hG (ZFSet.mem_sep.mp hd).1 hi ht
  have hc : ∀ δ ∈ J, ∀ ξ ∈ J, W δ ⊆ W ξ ∨ W ξ ⊆ W δ := by
    intro δ hδ ξ hξ
    have hd := (ZFSet.mem_sep.mp hδ).1
    have hx := (ZFSet.mem_sep.mp hξ).1
    have ho := I.L_ord.mem hβ
    rcases (ho.mem hd).mem_trichotomous (ho.mem hx) with h | rfl | h
    · exact .inr (s.possibleAt_anti hG hx h)
    · exact .inl fun _ h ↦ h
    · exact .inl (s.possibleAt_anti hG hd h)
  have he : ∀ δ ∈ J, ∃ T ∈ cntSubsetsIn (s.model hG hβ).carrier R, Tests R T (W δ) := by
    intro δ hδ
    obtain ⟨hd, had⟩ := ZFSet.mem_sep.mp hδ
    have h := ih δ hd had
    obtain ⟨T, hT, ht⟩ := h.test _ (s.possibleAt_mem hG hd hD) (hw _ hδ)
    exact ⟨T, extend_tests (s.mono hG _ hβ hd) h.reals hT, ht⟩
  obtain ⟨T, hT, ht'⟩ := tests_chain hr hJ (s.possibleAt_def hG hβ hD) hw hc he
  exact ⟨T, hT, fun X hX hP ↦ s.hits_limit hG hα hβ ha hl hD ht (trans hR hX)
    fun δ hd had ↦ ht' δ (ZFSet.mem_sep.mpr ⟨hd, had⟩) X hX hP⟩

/-- At any later proper stage, all new infinite sets still have tests from `R`. -/
theorem later (hα : α ∈ (frame M).L) (h : Tested (s.model hG hα).carrier R)
    (hβ : β ∈ (frame M).L) (hs : α ⊆ β) : Tested (s.model hG hβ).carrier R := by
  induction β using ZFSet.inductionOn with
  | _ β ih =>
  have ho := (frame M).L_ord.mem hβ
  rcases ((frame M).L_ord.mem hα).mem_trichotomous ho with ha | rfl | ha
  · rcases isLim_or_succ ho with hl | ⟨δ, hd, rfl⟩
    · exact s.at_limit hG hα hβ ha hl h.reals fun δ hd had ↦
        ih δ hd _ ((ho.mem hd).isTransitive _ had)
    · have hδ := (frame M).L_ord.isTransitive.mem_trans hd hβ
      refine s.successor hG hδ hβ (ih δ hd hδ ?_)
      rcases ZFSet.mem_insert_iff.mp ha with rfl | h
      · exact fun _ h ↦ h
      · exact (ho.mem hd).isTransitive _ h
  · exact h
  · exact (ZFSet.mem_irrefl _ (hs ha)).elim

/-- Every subset of the natural numbers in the extension belongs to an earlier stage. -/
theorem early_real {A : ZFSet.{u}} (hA : A ∈ (M.extend _ hG).carrier) (ha : A ⊆ ZFSet.omega) :
    ∃ β, ∃ hβ : β ∈ (frame M).L, A ∈ (s.model hG hβ).carrier := by
  let I := frame M
  obtain ⟨β, hβ, _, h⟩ := I.no_new_limit (hb := s.mem) (hbf := s.func) (ZFSet.mem_insert _ _)
    s.ccc Tall.limit.2.1 Tall.limit.2.2 aleph2In_mem (omega_subset_alephNatIn 2)
    Tall.bound hG omega_mem (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2)) hA ha
  exact ⟨β, hβ, h⟩

/-- The old reals at any proper stage test all infinite sets in the final extension. -/
theorem tested (hα : α ∈ (frame M).L) :
    Tested (M.extend _ hG).carrier (powersetIn (s.model hG hα).carrier ZFSet.omega) := by
  have h := self_tested (s.model hG hα).carrier
  refine ⟨s.subset hG hα h.reals, fun A hA hi ↦ ?_⟩
  obtain ⟨β, hβ, hAB⟩ := s.early_real hG hA hi.1
  let R := powersetIn (s.model hG hα).carrier ZFSet.omega
  have get (δ) (hd : δ ∈ (frame M).L) (hs : α ⊆ δ) (hA' : A ∈ (s.model hG hd).carrier) :
      ∃ T ∈ cntSubsetsIn (M.extend _ hG).carrier R, Tests R T A := by
    have ht := s.later hG hα h hd hs
    obtain ⟨T, ht', hT⟩ := ht.test A hA' hi
    exact ⟨T, extend_tests (s.subset hG hd) ht.reals ht', hT⟩
  rcases ((frame M).L_ord.mem hα).mem_trichotomous ((frame M).L_ord.mem hβ) with ha | rfl | ha
  · exact get _ hβ (((frame M).L_ord.mem hβ).isTransitive _ ha) hAB
  · exact get _ hα subset_rfl hAB
  · exact get _ hα subset_rfl (s.mono hG hβ hα ha hAB)

end Schedule

end TopologyByExample.LongHitting
