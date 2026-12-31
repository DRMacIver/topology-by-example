/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Order

/-!
# Unions and restrictions in the pseudo-product

Countably many conditions agreeing wherever they are both defined have their union
as a common pure extension. In the opposite direction, a simultaneous extension of
two conditions extends any condition contained in their union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ p q r t i A : ZFSet.{u}} {hk : κ ∈ M}

theorem cond_mem (hp : p ∈ (poset hk).P) : p ∈ M :=
  trans (poset hk).P_mem hp

theorem cond_subset (hp : p ∈ (poset hk).P) : p ⊆ prod κ (words M) :=
  ((mem_poset hk).mp hp).2.1

theorem cond_countable (hp : p ∈ (poset hk).P) : IsCountableIn M p :=
  Reflection.graph_countable (cond_mem hp) (func hp) (cnt hp)

theorem cond_of_subset (hp : p ∈ (poset hk).P) (hq : q ∈ M) (h : q ⊆ p) :
    q ∈ (poset hk).P := by
  have hm := cond_mem hp
  exact (mem_poset hk).mpr ⟨hq, fun _ hz ↦ cond_subset hp (h hz),
    ⟨fun z hz ↦ (func hp).1 z (h hz), fun i v w hv hw ↦ (func hp).2 i v w (h hv) (h hw)⟩,
    isCountableIn_of_subset (dom_mem hq) (dom_mem hm) (finSeqs_subset_dom_of_subset h) (cnt hp)⟩

theorem restrict_cond (hp : p ∈ (poset hk).P) (ha : A ∈ M) :
    restrict p A ∈ (poset hk).P :=
  cond_of_subset hp (restrict_mem (cond_mem hp) ha) (fun _ hz ↦ (mem_restrict.mp hz).1)

/-- Agreement on the common domain. -/
def Agree (p q : ZFSet.{u}) : Prop :=
  ∀ i ∈ dom p, i ∈ dom q → apply p i = apply q i

theorem Agree.symm (h : Agree p q) : Agree q p :=
  fun i hi hj ↦ (h i hj hi).symm

theorem Agree.mono (hp : p ∈ (poset hk).P) (hq : q ∈ (poset hk).P)
    (hr : r ∈ (poset hk).P) (ht : t ∈ (poset hk).P)
    (h : Agree p q) (hrp : r ⊆ p) (htq : t ⊆ q) : Agree r t :=
  fun i hi hj ↦ (value_eq hp hrp (func hr) hi).symm.trans
    ((h i (finSeqs_subset_dom_of_subset hrp hi) (finSeqs_subset_dom_of_subset htq hj)).trans
      (value_eq hq htq (func ht) hj))

theorem Agree.of_subset (hp : p ∈ (poset hk).P) (hq : q ∈ (poset hk).P) (h : p ⊆ q) :
    Agree p q :=
  fun _ hi _ ↦ (value_eq hq h (func hp) hi).symm

theorem pair_eq (hp : p ∈ (poset hk).P) (hq : q ∈ (poset hk).P) (h : Agree p q)
    {u v : ZFSet.{u}} (hu : pair i u ∈ p) (hv : pair i v ∈ q) : u = v :=
  (apply_eq_of_mem (func hp) hu).symm.trans
    ((h i (mem_dom.mpr ⟨u, hu⟩) (mem_dom.mpr ⟨v, hv⟩)).trans
      (apply_eq_of_mem (func hq) hv))

/-- The union of a countable family of conditions agreeing on overlaps. -/
theorem sUnion_cond (ha : A ∈ M) (hc : IsCountableIn M A) (hp : A ⊆ (poset hk).P)
    (h : ∀ p ∈ A, ∀ q ∈ A, Agree p q) : sUnion A ∈ (poset hk).P := by
  refine (mem_poset hk).mpr ⟨sUnion_mem ha, ?_, ⟨?_, ?_⟩,
    hasInjectionIn_dom_sUnion omega_mem isCardinalIn_omega subset_rfl ha hc
      (fun _ hq ↦ cnt (hp hq))⟩
  · intro z hz
    obtain ⟨p, h₁, h₂⟩ := mem_sUnion.mp hz
    exact cond_subset (hp h₁) h₂
  · intro z hz
    obtain ⟨p, h₁, h₂⟩ := mem_sUnion.mp hz
    exact (func (hp h₁)).1 z h₂
  · intro i u v hu hv
    obtain ⟨p, hp', hu⟩ := mem_sUnion.mp hu
    obtain ⟨q, hq', hv⟩ := mem_sUnion.mp hv
    exact pair_eq (hp hp') (hp hq') (h p hp' q hq') hu hv

theorem union_cond (hp : p ∈ (poset hk).P) (hq : q ∈ (poset hk).P) (h : Agree p q) :
    p ∪ q ∈ (poset hk).P := by
  have hpM := cond_mem hp
  have hqM := cond_mem hq
  have hm := union_mem hpM hqM
  refine (mem_poset hk).mpr ⟨hm, fun _ hz ↦
    (mem_union.mp hz).elim (cond_subset hp ·) (cond_subset hq ·), ⟨?_, ?_⟩,
    isCountableIn_of_hasInjectionIn (dom_mem hm) hm (hasInjectionIn_domain hm)
      (isCountableIn_union hpM hqM (cond_countable hp) (cond_countable hq))⟩
  · intro z hz
    exact (mem_union.mp hz).elim ((func hp).1 z) ((func hq).1 z)
  · intro i u v hu hv
    rcases mem_union.mp hu with hu | hu <;> rcases mem_union.mp hv with hv | hv
    · exact (func hp).2 i u v hu hv
    · exact pair_eq hp hq h hu hv
    · exact pair_eq hq hp h.symm hu hv
    · exact (func hq).2 i u v hu hv

theorem union_le (hp : p ∈ (poset hk).P) (hq : q ∈ (poset hk).P) (h : Agree p q) :
    (poset hk).Le (p ∪ q) p ∧ (poset hk).Le (p ∪ q) q := by
  have hu := union_cond hp hq h
  exact ⟨le_of_pure hu hp fun _ hz ↦ mem_union.mpr (.inl hz),
    le_of_pure hu hq fun _ hz ↦ mem_union.mpr (.inr hz)⟩

/-- A simultaneous extension of two pieces extends the condition they cover. -/
theorem le_pieces (ht : t ∈ (poset hk).P) (hrp : (poset hk).Le r p)
    (hrq : (poset hk).Le r q) (h : t ⊆ p ∪ q) : (poset hk).Le r t := by
  obtain ⟨hr, hp, h₁, h₂, s, hs, hs'⟩ := (le_poset hk).mp hrp
  obtain ⟨-, hq, k₁, k₂, u, hu, hu'⟩ := (le_poset hk).mp hrq
  have cases (i) (hi : i ∈ dom t) : (i ∈ dom p ∧ apply t i = apply p i) ∨
      (i ∈ dom q ∧ apply t i = apply q i) := by
    rcases mem_union.mp (h (pair_apply_mem (func ht) hi)) with h | h
    · exact .inl ⟨mem_dom.mpr ⟨_, h⟩, (apply_eq_of_mem (func hp) h).symm⟩
    · exact .inr ⟨mem_dom.mpr ⟨_, h⟩, (apply_eq_of_mem (func hq) h).symm⟩
  refine (le_poset hk).mpr ⟨hr, ht,
    fun i hi ↦ (cases i hi).elim (fun h ↦ h₁ h.1) (fun h ↦ k₁ h.1),
    ?_, s ∪ u, union_mem_finSubsetsIn hk hs hu, ?_⟩
  · intro i hi
    rcases cases i hi with ⟨hi, e⟩ | ⟨hi, e⟩
    · rw [e]
      exact h₂ i hi
    · rw [e]
      exact k₂ i hi
  · intro i hi hnot
    rcases cases i hi with ⟨hi, e⟩ | ⟨hi, e⟩
    · exact (hs' i hi fun h ↦ hnot (mem_union.mpr (.inl h))).trans e.symm
    · exact (hu' i hi fun h ↦ hnot (mem_union.mpr (.inr h))).trans e.symm

end TopologyByExample.Forcing.CohenPseudoProduct
