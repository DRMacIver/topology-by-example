/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IdealChains.Agreement
public import TopologyByExample.Forcing.IdealChains.Reflect
public import TopologyByExample.Forcing.IdealChains.Transport
public import TopologyByExample.Forcing.IdealChains.Run

/-!
# Common names for conditions of the order on ideals

Run the construction once, in a chosen extension of the prefix. Take all old names
in the smaller submodel whose values appear in that run. In each other suitable
extension every relevant promise has a table in the larger ground submodel, and
the run has dealt with all those tables. Thus the values of the same names have
a common lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset


open NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G G' : Set ZFSet.{u}}
  {θ θ' K N C g E F Y T σ : ZFSet.{u}}

/-- The same names supply a lower bound in every suitable realisation. -/
theorem Setup.exists_common (h : Setup P C θ θ' K N g) (s : Suits P K N g G)
    (hσ : σ ∈ names P K) (hp : val G σ ∈ idealConds (M.extend P s.generic).carrier) :
    ∃ W ∈ M.carrier, W ⊆ names P K ∧ σ ∈ W ∧
      (∀ τ ∈ W, val G τ ∈ idealConds (M.extend P s.generic).carrier) ∧
      (∀ D ∈ genericSubmodel P K G, D ⊆ idealConds (M.extend P s.generic).carrier →
        (idealPoset (M.extend P s.generic).carrier).IsDense D → ∃ τ ∈ W, val G τ ∈ D) ∧
      ∀ G' (t : Suits P K N g G'), ∃ q ∈ idealConds (M.extend P t.generic).carrier,
        ∀ τ ∈ W, CondLe q (val G' τ) := by
  let V := (M.extend P s.generic).carrier
  have : TransitiveModel V := (M.extend P s.generic).model
  obtain ⟨E, hE, hv⟩ := h.exists_view s
  have hU := h.smallModel s
  have hP := h.smallOrder s
  have hm := h.largeModel s
  have hA := hm.trans (h.names_large s)
  have hEV := hm.trans hE
  have hN : N ∈ V := subset_genericExtension P s.generic.one_mem h.large.model.elem.1
  obtain ⟨L, hL, x, S, hl, hc, he, hx, hs, -, hd, hr⟩ := exists_sequence hU.elem.1
    (inter_mem (idealConds_mem (V := V)) hU.elem.1) (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
    hU.elem.1 hU.elem.2.1 hN (Setup.countable s N h.large.model.elem.2.1)
    definable_meets (definable_row hA hEV hU.elem.1) (step_meets hU hP)
    (ZFSet.mem_inter.mpr ⟨hp, hv.maps hσ⟩) Mask.empty
  let W := ZFSet.sep (fun τ ↦ ∃ p ∈ L, ZFSet.pair τ p ∈ E) (names P K)
  have hw (τ) : τ ∈ W ↔ τ ∈ names P K ∧ ∃ n, val G τ = ZFSet.pair (x n) (S n) := by
    rw [ZFSet.mem_sep]
    refine and_congr_right fun hτ ↦ ⟨?_, ?_⟩
    · rintro ⟨p, hp, h⟩
      rw [← ((hv.graph _ _).mp h).2]
      exact (hl _).mp hp
    · exact fun h ↦ ⟨_, (hl _).mpr h, (hv.graph _ _).mpr ⟨hτ, rfl⟩⟩
  have hWV : W ∈ V := sep_mem_of_definable (((PureDelta0.bex 1
    (PureDelta0.pair_mem 1 0 3)).toDefinable1 (M := V) [L, E]
      (by simp [V, hL, hEV])).of_iff fun _ _ ↦ Iff.rfl) hA
  have hW : W ∈ M.carrier := by
    have hs : W ⊆ K := fun τ hτ ↦ (mem_names.mp ((hw τ).mp hτ).1).1
    have hK := h.small.model.elem
    exact h.noNew G s.generic K hK.1 W hWV hs (isCountableIn_of_subset hWV
      (subset_genericExtension P s.generic.one_mem hK.1) hs (Setup.countable s K hK.2.1))
  have hn (n) : ∃ τ ∈ W, val G τ = ZFSet.pair (x n) (S n) := by
    obtain ⟨τ, hτ, he⟩ := (hv.image _).mp (ZFSet.mem_inter.mp (hc n)).2
    exact ⟨τ, (hw τ).mpr ⟨hτ, n, he.symm⟩, he.symm⟩
  refine ⟨W, hW, ZFSet.sep_subset, (hw _).mpr ⟨hσ, 0, he⟩, fun τ hτ ↦ ?_,
    fun D hD hDs hDd ↦ ?_, fun G' t ↦ ?_⟩
  · obtain ⟨-, n, e⟩ := (hw τ).mp hτ
    rw [e]
    exact (ZFSet.mem_inter.mp (hc n)).1
  · obtain ⟨n, hd'⟩ := hd D hD
    obtain ⟨τ, hτ, e⟩ := hn n
    exact ⟨τ, hτ, e ▸ hd' hDs hDd⟩
  · obtain ⟨E', hE', hv'⟩ := h.exists_view t
    obtain ⟨f, hmir, hf⟩ := h.exists_mirror s t hv hv'
    obtain ⟨L', hL', hl'⟩ := exists_values hW
      (fun τ hτ ↦ (mem_names.mp ((hw τ).mp hτ).1).2) t.generic
    have hlf (p) : p ∈ L' ↔ ∃ n, p = f (ZFSet.pair (x n) (S n)) := by
      rw [hl']
      constructor
      · rintro ⟨τ, hτ, rfl⟩
        obtain ⟨hτ', n, e⟩ := (hw τ).mp hτ
        exact ⟨n, by rw [← e, hf _ hτ']⟩
      · rintro ⟨n, rfl⟩
        obtain ⟨τ, hτ, e⟩ := hn n
        exact ⟨τ, hτ, by rw [← e, hf _ ((hw τ).mp hτ).1]⟩
    obtain ⟨q, hq, hle⟩ := hmir.exists_lower hv hv' hf hA hEV hN
      (fun _ _ ↦ h.reflected t hE' hv') hL' hlf hc hx hs hr
    exact ⟨q, hq, fun τ hτ ↦ hle _ ((hl' _).mpr ⟨τ, hτ, rfl⟩)⟩

/-- The common-names property required in the countable support argument. -/
theorem commonNames (P : ForcingPoset M.carrier)
    (h₁ : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    CommonNames P (fun _ hG ↦ idealPoset (M.extend P hG).carrier) CondLe := by
  intro C θ θ' K N g G σ hn hc he hk hN hi ht hd s hσ hp
  have h : Setup P C θ θ' K N g := ⟨hn, h₁, hc, he, hk, hN, hi, ht, hd⟩
  exact h.exists_common s hσ hp

end TopologyByExample.Forcing.RandomTrees.IdealChains
