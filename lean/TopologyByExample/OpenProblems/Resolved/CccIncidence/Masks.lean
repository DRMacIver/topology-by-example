/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Outer

/-!
# The directed restrictions for the space forcing

A restriction is a forbidden set with finite support that late inner
tests respect on the tail of a domain of the outer expansion. Taking
unions preserves this condition. The complements of tail neighbourhoods
on an individual coordinate are examples.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit

/-- Two thresholds in an ordinal can be replaced by one. -/
theorem threshold {δ α β : ZFSet.{u}} (hd : ZFSet.IsOrdinal δ) (ha : α ∈ δ) (hb : β ∈ δ) :
    ∃ γ ∈ δ, ∀ ε ∈ δ, γ ∈ ε → α ∈ ε ∧ β ∈ ε := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (hd.mem ha) (hd.mem hb) with h | rfl | h
  · exact ⟨β, hb, fun _ he hk ↦ ⟨(hd.mem he).isTransitive.mem_trans h hk, hk⟩⟩
  · exact ⟨α, ha, fun _ _ hk ↦ ⟨hk, hk⟩⟩
  exact ⟨α, ha, fun _ he hk ↦ ⟨hk, (hd.mem he).isTransitive.mem_trans h hk⟩⟩

/-- Two natural numbers have a strict common upper bound. -/
theorem later_nat {a b : ZFSet.{u}} (ha : a ∈ ZFSet.omega) (hb : b ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, a ∈ n ∧ b ∈ n := by
  obtain ⟨m, hm, h⟩ := threshold isOrdinal_omega ha hb
  exact ⟨_, ZFSet.omega_succ hm, h _ (ZFSet.omega_succ hm) (ZFSet.mem_insert _ _)⟩

namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {A B W R θ K L h : ZFSet.{u}}

/-- On support u every sufficiently late inner test at β covers z. -/
def Covers (z β u : ZFSet.{u}) : Prop :=
  ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n → ∀ r ∈ T.scheme.sets, T.Inner u β n r →
    ∀ i ∈ u, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ z → ZFSet.pair i x ∈ r

/-- The family of restrictions. -/
def masks (δ R : ZFSet.{u}) := ZFSet.sep (fun z ↦
  (∃ v ∈ T.supports, T.On v z) ∧ ∃ A ∈ R, ∃ ε ∈ δ, ∀ β ∈ A, ε ∈ β →
    ∀ u ∈ T.supports, T.Covers z β u) T.scheme.sets

/-- The family of restrictions is a set of the model. -/
theorem masks_mem (hd : δ ∈ V) (hr : R ∈ V) : T.masks δ R ∈ V := by
  have hi := T.labels
  have hu := T.supports_mem
  have ht := T.inner_mem
  have hs := T.scheme.sets_mem
  have ho : aleph1In V ∈ V := aleph1In_mem
  refine sep_mem_of_definable ?_ hs
  unfold On Covers Inner
  zfdef

/-- Membership criterion for the family of restrictions. -/
theorem mem_masks : z ∈ T.masks δ R ↔ z ∈ T.scheme.sets ∧
    (∃ v ∈ T.supports, T.On v z) ∧ ∃ A ∈ R, ∃ ε ∈ δ, ∀ β ∈ A, ε ∈ β →
      ∀ u ∈ T.supports, T.Covers z β u := ZFSet.mem_sep

/-- There is no obstruction to starting with the empty restriction. -/
theorem empty_mask (C : T.Chain K L δ R) (he : ε ∈ δ) : ∅ ∈ T.masks δ R := by
  obtain ⟨A, ha⟩ := C.nonempty
  exact T.mem_masks.mpr ⟨T.scheme.mem_sets.mpr ⟨empty_mem _, ZFSet.empty_subset _⟩,
    ⟨_, empty_mem_finSubsetsIn T.labels, fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
    A, ha, ε, he, fun _ _ _ _ _ ↦ ⟨_, ZFSet.omega_zero,
      fun _ _ _ _ _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩

/-- Sufficiently late inner tests handle two requirements at once. -/
theorem covers_union (ha : T.Covers a β u) (hb : T.Covers b β u) :
    T.Covers (a ∪ b) β u := by
  obtain ⟨k, hk, h₁⟩ := ha
  obtain ⟨l, hl, h₂⟩ := hb
  obtain ⟨m, hm, ht⟩ := threshold isOrdinal_omega hk hl
  refine ⟨m, hm, fun n hn hmn r hr h i hi x hx h' ↦ ?_⟩
  obtain ⟨hkn, hln⟩ := ht n hn hmn
  exact (ZFSet.mem_union.mp h').elim (h₁ n hn hkn r hr h i hi x hx)
    (h₂ n hn hln r hr h i hi x hx)

/-- Unions of two restrictions are restrictions. -/
theorem union_mask (hd : δ ∈ aleph1In V) (C : T.Chain K L δ R)
    (ha : a ∈ T.masks δ R) (hb : b ∈ T.masks δ R) : a ∪ b ∈ T.masks δ R := by
  obtain ⟨ha', ⟨u, hu, h₁⟩, A, ha, α, hα, h₃⟩ := T.mem_masks.mp ha
  obtain ⟨hb', ⟨v, hv, h₂⟩, B, hb, β, hβ, h₄⟩ := T.mem_masks.mp hb
  obtain ⟨hva, hsa⟩ := T.scheme.mem_sets.mp ha'
  obtain ⟨hvb, hsb⟩ := T.scheme.mem_sets.mp hb'
  obtain ⟨D, hD, hdA, hdB⟩ := C.refine A ha B hb
  obtain ⟨γ, hγ, ht⟩ := threshold (isOrdinal_aleph1In.mem hd) hα hβ
  refine T.mem_masks.mpr ⟨T.scheme.mem_sets.mpr ⟨union_mem hva hvb, fun _ h ↦
    (ZFSet.mem_union.mp h).elim (fun h ↦ hsa h) (fun h ↦ hsb h)⟩,
    ⟨_, fin_union T.labels hu hv, fun i hi x hx h ↦ ZFSet.mem_union.mpr
      ((ZFSet.mem_union.mp h).imp (h₁ i hi x hx) (h₂ i hi x hx))⟩,
    D, hD, γ, hγ, fun ε he hγε s hs ↦ ?_⟩
  have hεδ := ((mem_powersetIn (trans aleph1In_mem hd)).mp (ZFSet.mem_sep.mp (C.cof hD)).1).2 he
  obtain ⟨hαε, hβε⟩ := ht ε hεδ hγε
  exact T.covers_union (h₃ ε (hdA he) hαε s hs) (h₄ ε (hdB he) hβε s hs)

/-- The forbidden complement of one coordinate's tail neighbourhood. -/
def outside (i W ε : ZFSet.{u}) :=
  ZFSet.pairSep (fun j x ↦ j = i ∧ ZFSet.pair ε x ∉ W) T.I (aleph1In V)

/-- Pointwise description of the complement. -/
theorem mem_outside : ZFSet.pair j x ∈ T.outside i W ε ↔
    j ∈ T.I ∧ x ∈ aleph1In V ∧ j = i ∧ ZFSet.pair ε x ∉ W := TreePoset.pair_mem_sep

/-- Requiring all future points at i to lie in the ε-th tail gives a restriction. -/
theorem outside_mask (hd : δ ∈ aleph1In V) (hi : i ∈ T.I) (ha : A ∈ R)
    (hw : W ∈ tails V δ) (h : T.Outer i δ A w W) (he : ε ∈ δ) :
    T.outside i W ε ∈ T.masks δ R := by
  have hi' := trans T.labels hi
  have hv := trans aleph1In_mem hd
  have he' := trans hv he
  have hw' := trans (tails_mem hv) hw
  have hs : ({i} : ZFSet.{u}) ∈ T.supports := by
    refine (mem_finSubsetsIn_iff T.labels).mpr ⟨?_, ?_⟩
    · intro x hx
      rwa [ZFSet.mem_singleton.mp hx]
    simp
  refine T.mem_masks.mpr ⟨T.scheme.mem_sets.mpr
    ⟨pairSep_mem (by zfdef) T.labels aleph1In_mem, ?_⟩, ⟨_, hs, ?_⟩, A, ha, ε, he,
    fun β hb hεβ u hu ↦ ?_⟩
  · intro y hy
    obtain ⟨j, hj, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hj, hx⟩
  · exact fun _ _ _ _ ht ↦ ZFSet.mem_singleton.mpr (T.mem_outside.mp ht).2.2.1
  by_cases hiu : i ∈ u
  · obtain ⟨m, hm, h'⟩ := h.2.2.2.2 ε he β hb hεβ u hu hiu
    refine ⟨m, hm, fun n hn hl z hz htz j hj x hx ht ↦ ?_⟩
    obtain ⟨-, -, rfl, hxx⟩ := T.mem_outside.mp ht
    exact h' n hn hl z hz htz x hx hxx
  refine ⟨_, ZFSet.omega_zero, fun _ _ _ _ _ _ j hj _ _ ht ↦ ?_⟩
  exact (hiu ((T.mem_outside.mp ht).2.2.1 ▸ hj)).elim

end SpaceData

end TopologyByExample.Forcing.ENS
