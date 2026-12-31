/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.LadderRows.Poset

/-!
# Finite prescriptions in the ladder poset

When a condition is being made generic for several models it can be required
to realise finitely many prescribed values, even when their coordinates
are not all available in the first model.

This file was written by Codex (OpenAI's AI model), adapting work by Claude (Anthropic's AI model),
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E L p t s : ZFSet.{u}}

/-- No value already assigned by `p` disagrees with the prescriptions in `t`. -/
@[expose] def Respects (p t : ZFSet.{u}) : Prop :=
  ∀ f y k, cell f y k ∈ t → Def p f y → cell f y k ∈ p

/-- A finite partial function on pairs (colouring, ordinal). The bounds on
both coordinates are supplied when the values are prescribed. -/
structure Assignment (V : Set ZFSet.{u}) [TransitiveModel V] (t : ZFSet.{u}) : Prop where
  /-- The assignment belongs to the ground model. -/
  mem : t ∈ V
  /-- It prescribes only finitely many values. -/
  finite : Set.Finite {z | z ∈ t}
  /-- A countable set of colourings and a countable ordinal bound both coordinates. -/
  bounded : ∃ Φ ∈ V, IsCountableIn V Φ ∧ (∀ f ∈ Φ, Colour (aleph1In V) f) ∧
    ∃ β ∈ aleph1In V, t ⊆ ZFSet.prod Φ (ZFSet.prod β ZFSet.omega)
  /-- The assigned values are unique. -/
  uniq : ∀ f y k k', cell f y k ∈ t → cell f y k' ∈ t → k = k'

namespace Assignment

/-- No prescriptions. -/
theorem empty : Assignment V ∅ :=
  ⟨empty_mem _, by simp, ⟨∅, empty_mem _, isCountableIn_empty,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, ∅, zero_mem_aleph1, ZFSet.empty_subset _⟩,
    fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- Prescriptions visible in a given set. -/
theorem inter (h : Assignment V t) (hs : s ∈ V) : Assignment V (t ∩ s) := by
  obtain ⟨Φ, hΦ, hc, hf, β, hβ, hsub⟩ := h.bounded
  exact ⟨inter_mem h.mem hs, h.finite.subset fun _ h ↦ (ZFSet.mem_inter.mp h).1,
    ⟨Φ, hΦ, hc, hf, β, hβ, fun _ h ↦ hsub (ZFSet.mem_inter.mp h).1⟩,
    fun f y k k' ha hb ↦ h.uniq f y k k' (ZFSet.mem_inter.mp ha).1 (ZFSet.mem_inter.mp hb).1⟩

/-- Combine prescriptions on disjoint sets of coordinates. -/
theorem union (h : Assignment V t) (hs : Assignment V s)
    (hd : ∀ f y k, cell f y k ∈ s → ¬ Def t f y) : Assignment V (t ∪ s) := by
  obtain ⟨Φ, hΦ, hc, hf, β, hβ, hsub⟩ := h.bounded
  obtain ⟨Ψ, hΨ, hc', hf', γ, hγ, hsub'⟩ := hs.bounded
  obtain ⟨δ, hδ, hb, hg⟩ := exists_aleph1In_upper hβ hγ
  refine ⟨union_mem h.mem hs.mem, (h.finite.union hs.finite).subset
    (fun _ h ↦ ZFSet.mem_union.mp h), ⟨_, union_mem hΦ hΨ, isCountableIn_union hΦ hΨ hc hc',
    fun f h ↦ (ZFSet.mem_union.mp h).elim (hf f) (hf' f), δ, hδ, fun z hz ↦ ?_⟩, ?_⟩
  · rcases ZFSet.mem_union.mp hz with ht | hs
    · obtain ⟨f, hf, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hsub ht)
      obtain ⟨y, hy, k, hk, rfl⟩ := ZFSet.mem_prod.mp hc
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (.inl hf),
        ZFSet.pair_mem_prod.mpr ⟨hb hy, hk⟩⟩
    · obtain ⟨f, hf, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hsub' hs)
      obtain ⟨y, hy, k, hk, rfl⟩ := ZFSet.mem_prod.mp hc
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (.inr hf),
        ZFSet.pair_mem_prod.mpr ⟨hg hy, hk⟩⟩
  · have hdef {f y k : ZFSet.{u}} (ht : cell f y k ∈ t) : Def t f y :=
      ⟨k, (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hsub ht)).2).2, ht⟩
    intro f y k k' ha hb
    rcases ZFSet.mem_union.mp ha with ha | ha <;> rcases ZFSet.mem_union.mp hb with hb | hb
    exacts [h.uniq _ _ _ _ ha hb, (hd _ _ _ hb (hdef ha)).elim, (hd _ _ _ ha (hdef hb)).elim,
      hs.uniq _ _ _ _ ha hb]

/-- A condition respecting a finite assignment can be extended to realise all of it. -/
theorem extend (h : Assignment V t) (S : System V E L)
    (hp : p ∈ conds V (param (aleph1In V) E L)) (ht : Respects p t) :
    ∃ q ∈ conds V (param (aleph1In V) E L), p ⊆ q ∧ t ⊆ q := by
  obtain ⟨Φ, hΦ, hc, hf, β, hβ, hsub⟩ := h.bounded
  obtain ⟨hpV, hpg, -⟩ := S.mem_conds.mp hp
  obtain ⟨Ψ, hΨ, hc', hf', hm⟩ := S.exists_colours hp
  obtain ⟨γ, hγ, hh⟩ := S.exists_height hp
  obtain ⟨δ, hδ, hb, hg⟩ := exists_aleph1In_upper hβ hγ
  obtain ⟨q, hq, hqg, hqc, hpq, htq, -⟩ := exists_extend S hpV hpg hδ
    (fun f y k h ↦ hg (hh f y k h)) (union_mem hΦ hΨ) (isCountableIn_union hΦ hΨ hc hc')
    (fun f h ↦ (ZFSet.mem_union.mp h).elim (hf f) (hf' f))
    (fun f y k h ↦ ZFSet.mem_union.mpr (.inr ((hm f).mpr ⟨y, k, h⟩))) (sdiff_mem h.mem hpV)
    (h.finite.subset fun _ h ↦ (ZFSet.mem_sdiff.mp h).1) (fun z hz ↦ by
      obtain ⟨hz, hzp⟩ := ZFSet.mem_sdiff.mp hz
      obtain ⟨f, hf, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      obtain ⟨y, hy, k, hk, rfl⟩ := ZFSet.mem_prod.mp ha
      exact ⟨f, ZFSet.mem_union.mpr (.inl hf), y, hb hy, k, hk, rfl, fun hd ↦
        hzp (ht _ _ _ hz hd)⟩) fun f y k k' ha hb ↦
          h.uniq f y k k' (ZFSet.mem_sdiff.mp ha).1 (ZFSet.mem_sdiff.mp hb).1
  refine ⟨_, S.mem_conds.mpr ⟨hq, hqg, hqc⟩, hpq, fun z hz ↦ ?_⟩
  by_cases h : z ∈ p
  · exact hpq h
  · exact htq (ZFSet.mem_sdiff.mpr ⟨hz, h⟩)

end Assignment

end TopologyByExample.Forcing.LadderPoset
