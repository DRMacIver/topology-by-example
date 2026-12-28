/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Compact

/-!
# Closed sets with no finite basic cover

We construct the closed filter base by recursion under CH. The two
operations needed at a step are to take a countable decreasing
intersection and to decide a closure. Neither destroys the absence
of a finite basic cover.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace BasicSpace

variable {D A B U W K S F H E a c f g x y w α β γ δ κ : ZFSet.{u}}

open SpaceData

/-- A descending intersection cannot acquire a finite basic cover. -/
theorem big_meet (h : BasicSpace V D) (hv : D ∈ V) (hd : δ ∈ aleph1In V)
    (hg : g ∈ V) (hf : ZFSet.IsFunc δ (sections V) g)
    (hc : ∀ i ∈ δ, Shut (aleph1In V) D (apply g i))
    (hb : ∀ i ∈ δ, Big V D (apply g i))
    (hm : ∀ i ∈ δ, ∀ j ∈ δ, i ∈ j → apply g j ⊆ apply g i) :
    Big V D (meet (aleph1In V) δ g) := by
  intro a ha
  by_cases he : δ = ∅
  · obtain ⟨y, hy, h⟩ := h.noncompact a ha
    exact ⟨y, (mem_meet hf).mpr ⟨hy, fun i hi ↦ (ZFSet.notMem_empty i (he ▸ hi)).elim⟩, h⟩
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hs : sections V ∈ V := sections_mem
  have ha' := trans (b3FinSubsetsIn_mem hv) ha
  let P (i x : ZFSet.{u}) := (∃ K ∈ sections V, ZFSet.pair i K ∈ g ∧ x ∈ K) ∧ ∀ U ∈ a, x ∉ U
  have hp : Definable2 V P := by unfold P; zfdef
  obtain ⟨f, hfv, hff, ht⟩ := exists_selector_of_definable (trans ho hd) ho hp fun i hi ↦ by
    obtain ⟨x, hx, hn⟩ := hb i hi a ha
    have hi' := apply_mem_codomain hf hi
    exact ⟨x, ((mem_powersetIn ho).mp hi').2 hx, ⟨_, hi', edge hf hi, hx⟩, hn⟩
  obtain ⟨w, hw, hw'⟩ := h.cluster hd he hfv hff
  refine ⟨w, (mem_meet hf).mpr ⟨hw, fun i hi ↦ ?_⟩, fun U hu hwu ↦ ?_⟩
  · by_contra hn
    obtain ⟨U, hu, hwu, h'⟩ := hc i hi _ hw hn
    obtain ⟨j, hj, hij, hx⟩ := hw' U hu hwu i hi
    obtain ⟨K, _, heq, hk⟩ := (ht j hj).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hf) heq] at hk
    exact h' _ hx (hij.elim (fun he ↦ hm i hi j hj he hk) fun e ↦ e.symm ▸ hk)
  obtain ⟨i, hi⟩ := (ZFSet.eq_empty_or_nonempty δ).resolve_left he
  obtain ⟨j, hj, _, hx⟩ := hw' U (((mem_finSubsetsIn_iff hv).mp ha).1 hu) hwu i hi
  exact (ht j hj).2 U hu hx

/-- Intersections of closed sets are closed. -/
theorem shut_meet (hf : ZFSet.IsFunc δ S g) (hc : ∀ i ∈ δ, Shut κ D (apply g i)) :
    Shut κ D (meet κ δ g) := by
  intro x hx hn
  rw [mem_meet hf, and_iff_right hx] at hn
  push Not at hn
  obtain ⟨i, hi, h⟩ := hn
  obtain ⟨U, hu, hx', he⟩ := hc i hi x hx h
  exact ⟨U, hu, hx', fun _ hy hm ↦ he _ hy (((mem_meet hf).mp hm).2 i hi)⟩

/-- Closed positive sets used during the recursion. -/
def Positive (V : Set ZFSet.{u}) [TransitiveModel V] (D K : ZFSet.{u}) : Prop :=
  K ∈ sections V ∧ Shut (aleph1In V) D K ∧ Big V D K

/-- Removing a finite union of basic sets leaves a closed positive subset. -/
theorem remove (hv : D ∈ V) (hk : Positive V D K) (ha : a ∈ b3FinSubsetsIn V D) :
    ∃ S, Positive V D S ∧ S ⊆ K ∧ ∀ x ∈ S, ∀ U ∈ a, x ∉ U := by
  let S := ZFSet.sep (fun x ↦ ∀ U ∈ a, x ∉ U) K
  have ha' := trans (b3FinSubsetsIn_mem hv) ha
  obtain ⟨hkv, hks⟩ := (mem_powersetIn aleph1In_mem).mp hk.1
  refine ⟨S, ⟨(mem_powersetIn aleph1In_mem).mpr ⟨sep_mem_of_definable (by zfdef) hkv,
    fun _ h ↦ hks (ZFSet.mem_sep.mp h).1⟩, ?_, ?_⟩, ZFSet.sep_subset,
    fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩
  · intro x hx hn
    by_cases hx' : x ∈ K
    · rw [show x ∈ S ↔ _ from ZFSet.mem_sep, and_iff_right hx'] at hn
      push Not at hn
      obtain ⟨U, hu, hu'⟩ := hn
      exact ⟨U, ((mem_finSubsetsIn_iff hv).mp ha).1 hu, hu',
        fun _ h h' ↦ (ZFSet.mem_sep.mp h').2 U hu h⟩
    obtain ⟨U, hu, h, ht⟩ := hk.2.1 x hx hx'
    exact ⟨U, hu, h, fun _ h' h'' ↦ ht _ h' (ZFSet.mem_sep.mp h'').1⟩
  intro b hb
  obtain ⟨x, hx, ht⟩ := hk.2.2 _ (fin_union hv ha hb)
  exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, fun _ h ↦ ht _ (ZFSet.mem_union.mpr (.inl h))⟩,
    fun _ h ↦ ht _ (ZFSet.mem_union.mpr (.inr h))⟩

/-- A positive subset can decide whether to lie in the closure of A. -/
theorem decide (hv : D ∈ V) (hk : Positive V D K) (ha : A ∈ V) :
    ∃ S, Positive V D S ∧ S ⊆ K ∧ ((∀ x ∈ S, Miss D A x) ∨ ∀ x ∈ S, ¬ Miss D A x) := by
  let B := ZFSet.sep (fun x ↦ ¬ Miss D A x) K
  by_cases hb : Big V D B
  · obtain ⟨hkv, hks⟩ := (mem_powersetIn aleph1In_mem).mp hk.1
    refine ⟨B, ⟨(mem_powersetIn aleph1In_mem).mpr ⟨sep_mem_of_definable ?_ hkv,
      fun _ h ↦ hks (ZFSet.mem_sep.mp h).1⟩, ?_, hb⟩, ZFSet.sep_subset,
      .inr fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩
    · unfold Miss
      zfdef
    intro x hx hn
    by_cases hx' : x ∈ K
    · have h : Miss D A x := Classical.byContradiction fun h ↦ hn (ZFSet.mem_sep.mpr ⟨hx', h⟩)
      obtain ⟨U, hu, hx', h⟩ := h
      exact ⟨U, hu, hx', fun _ hy h' ↦ (ZFSet.mem_sep.mp h').2 ⟨U, hu, hy, h⟩⟩
    obtain ⟨U, hu, h, ht⟩ := hk.2.1 x hx hx'
    exact ⟨U, hu, h, fun _ h' h'' ↦ ht _ h' (ZFSet.mem_sep.mp h'').1⟩
  unfold Big at hb
  push Not at hb
  obtain ⟨a, ha, ht⟩ := hb
  obtain ⟨S, hs, hsk, hx⟩ := remove hv hk ha
  refine ⟨S, hs, hsk, .inl fun x h ↦ ?_⟩
  by_contra hn
  obtain ⟨U, hu, hx'⟩ := ht x (ZFSet.mem_sep.mpr ⟨hsk h, hn⟩)
  exact hx x h U hu hx'

end BasicSpace

end TopologyByExample.Forcing.ENS
