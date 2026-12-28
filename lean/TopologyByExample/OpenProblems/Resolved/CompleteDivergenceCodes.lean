/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceStage
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Ground-model coding of all the promise orders

For A. Dow's *Compact C-closed spaces need not be sequential*, the bound on the
allowed exits may be read from the earlier generic. One ground function determines
the coding for every possible bound.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Promise

open TopologyByExample.Forcing TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {O d e p q R L : ZFSet.{u}}

private def Valid (O F d e : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc O (ZFSet.prod F F) e ∧ ZFSet.pair ∅ (ZFSet.pair ∅ ∅) ∈ e ∧
    (∀ p ∈ O, ∀ s ∈ F, ∀ H ∈ F, At e p s H → s ⊆ d) ∧
    (∀ s ∈ F, s ⊆ d → ∀ H ∈ F, ∃ p ∈ O, At e p s H)

private theorem valid_iff (hd : d ∈ aleph1In V) (he : e ∈ V) :
    Valid (aleph1In V) (b3FinSubsetsIn V (aleph1In V)) d e ↔ Codes V (aleph1In V) d e := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hm := trans ho hd
  have hs {s} : s ∈ b3FinSubsetsIn V d ↔ s ∈ b3FinSubsetsIn V (aleph1In V) ∧ s ⊆ d := by
    rw [mem_finSubsetsIn_iff ho, mem_finSubsetsIn_iff hm]
    exact ⟨fun ⟨h, hf⟩ ↦ ⟨⟨fun _ hx ↦ isOrdinal_aleph1In.isTransitive _ hd (h hx), hf⟩, h⟩,
      fun ⟨⟨_, hf⟩, h⟩ ↦ ⟨h, hf⟩⟩
  constructor
  · rintro ⟨hf, hz, hsub, hon⟩
    refine ⟨he, ⟨⟨?_, hf.2⟩, ?_⟩, hz⟩
    · intro z h
      obtain ⟨p, hp, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hf.1 h)
      obtain ⟨s, h1, H, h2, rfl⟩ := ZFSet.mem_prod.mp ha
      exact ZFSet.pair_mem_prod.mpr ⟨hp,
        ZFSet.pair_mem_prod.mpr ⟨hs.mpr ⟨h1, hsub _ hp _ h1 _ h2 h⟩, h2⟩⟩
    · intro a ha
      obtain ⟨s, h1, H, h2, rfl⟩ := ZFSet.mem_prod.mp ha
      exact hon s (hs.mp h1).1 (hs.mp h1).2 H h2
  · intro h
    refine ⟨⟨?_, h.onto.1.2⟩, h.zero, fun _ _ _ _ _ _ ha ↦ (hs.mp (h.parts ha).1).2,
      fun _ h1 h2 _ h3 ↦ h.code (hs.mpr ⟨h1, h2⟩) h3⟩
    intro z hz
    obtain ⟨p, hp, a, ha, rfl⟩ := ZFSet.mem_prod.mp (h.onto.1.1 hz)
    obtain ⟨s, h1, H, h2, rfl⟩ := ZFSet.mem_prod.mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨(hs.mp h1).1, h2⟩⟩

/-- One ground-model table covers all possible countable bounds. -/
theorem all_codes (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ E ∈ V, IsFunction E ∧ dom E = aleph1In V ∧
      ∀ d ∈ aleph1In V, Codes V (aleph1In V) d (apply E d) := by
  have ho := aleph1In_mem (M := V)
  have hf := b3FinSubsetsIn_mem ho
  have hp := prod_mem hf hf
  have hb := prod_mem ho hp
  have hv : Definable2 V (Valid (aleph1In V) (b3FinSubsetsIn V (aleph1In V))) := by
    unfold Valid At
    zfdef
  obtain ⟨E, he, hE, ht⟩ := exists_selector_of_definable ho (powersetIn_mem hb) hv (by
    intro d hd
    obtain ⟨e, h⟩ := exists_codes hd
    have hv' := (valid_iff hd h.mem).mpr h
    exact ⟨e, (mem_powersetIn hb).mpr ⟨h.mem, hv'.1.1⟩, hv'⟩)
  exact ⟨E, he, isFunction_of_isFunc hE, dom_eq_of_isFunc hE, fun d hd ↦
    (valid_iff hd (apply_mem he (trans ho hd))).mp (ht d hd)⟩

/-- Comparison on codes, with the graph of passing pairs as a parameter. -/
def Compare (e R p q : ZFSet.{u}) :=
  ∃ a ∈ ran e, ∃ b ∈ ran e, ZFSet.pair p a ∈ e ∧ ZFSet.pair q b ∈ e ∧
    ∃ s H, a = ZFSet.pair s H ∧ ∃ t J, b = ZFSet.pair t J ∧ Extends R s H t J

/-- The order condition in terms of the comparison formula. -/
theorem order_of_compare (h : Codes V O d e)
    (hl : ∀ p ∈ O, ∀ q ∈ O, ZFSet.pair p q ∈ L ↔ Compare e R p q) : Order e L R := by
  intro p s H q t J h1 h2
  rw [hl p (ZFSet.pair_mem_prod.mp (h.onto.1.1 h1)).1 q (ZFSet.pair_mem_prod.mp (h.onto.1.1 h2)).1]
  constructor
  · rintro ⟨a, -, b, -, ha, hb, s', H', rfl, t', J', rfl, hm⟩
    obtain ⟨rfl, rfl⟩ := h.unique h1 ha
    obtain ⟨rfl, rfl⟩ := h.unique h2 hb
    exact hm
  · exact fun hm ↦ ⟨_, mem_ran.mpr ⟨_, h1⟩, _, mem_ran.mpr ⟨_, h2⟩, h1, h2,
      s, H, rfl, t, J, rfl, hm⟩

/-- Bounded definition of the computed promise comparison. -/
theorem delta_compare (e R p q : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Compare (ρ e) (ρ R) (ρ p) (ρ q) := by
  have hx : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Extends (ρ (R+6)) (ρ 3) (ρ 2) (ρ 1) (ρ 0) :=
    (PureDelta0.subset 1 3).and ((PureDelta0.subset 0 2).and
      (PureDelta0.ball 3 ((PureDelta0.mem 0 2).not.imp
        (PureDelta0.ball 1 (PureDelta0.pair_mem 1 0 (R+8))))))
  exact PureDelta0.bex_ran e (PureDelta0.bex_ran (e+1)
    ((PureDelta0.pair_mem (p+2) 1 (e+2)).and ((PureDelta0.pair_mem (q+2) 0 (e+2)).and
      (PureDelta0.bex_pair 1 (PureDelta0.bex_pair 2 hx)))))

end TopologyByExample.OpenProblems.Resolved.Dow.Promise
