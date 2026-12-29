/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Trimming finite requirements on a positive set

Call a set positive when every countable family of requirements has more
than ℵ₁ simultaneous witnesses in it. This notion is countably partition
regular. For finite sets attached to the witnesses one can pass to a
positive set with a fixed common part, after whose deletion each given
element occurs only on a nonpositive set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.DowkerFilter

open Set Function Cardinal

variable {I L S T : Type}

theorem small_biUnion {A : Set I} (ha : #A ≤ ℵ₁) {f : I → Set S}
    (hf : ∀ i ∈ A, #(f i) ≤ ℵ₁) : #(⋃ i ∈ A, f i) ≤ ℵ₁ :=
  (mk_biUnion_le f A).trans ((mul_le_mul' ha (ciSup_le' fun i : A ↦ hf i i.property)).trans_eq
    (Cardinal.mul_eq_self (aleph0_le_aleph _)))

theorem small_iUnion {f : I → Set S} (hi : #I ≤ ℵ₁) (hf : ∀ i, #(f i) ≤ ℵ₁) :
    #(⋃ i, f i) ≤ ℵ₁ :=
  (mk_iUnion_le f).trans ((mul_le_mul' hi (ciSup_le' hf)).trans_eq
    (Cardinal.mul_eq_self (aleph0_le_aleph _)))

theorem small_countable {A : Set S} (ha : A.Countable) : #A ≤ ℵ₁ :=
  (Cardinal.le_aleph0_iff_set_countable.mpr ha).trans (aleph0_le_aleph _)

theorem small_union {A B : Set S} (ha : #A ≤ ℵ₁) (hb : #B ≤ ℵ₁) : #↥(A ∪ B) ≤ ℵ₁ :=
  (mk_union_le A B).trans ((add_le_add ha hb).trans_eq (Cardinal.add_eq_self (aleph0_le_aleph _)))

/-- A set of witnesses surviving all countably many requirements and all
exclusions of size at most the first uncountable cardinal. -/
def Positive (R : L → S → Prop) (A : Set S) : Prop :=
  ∀ H : Set L, H.Countable → ∀ B : Set S, #B ≤ ℵ₁ →
    ∃ x ∈ A, x ∉ B ∧ ∀ l ∈ H, R l x

namespace Positive

variable {R : L → S → Prop} {A B : Set S}

theorem mono (ha : Positive R A) (hab : A ⊆ B) : Positive R B := by
  intro H hh C hc
  obtain ⟨x, hx, h⟩ := ha H hh C hc
  exact ⟨x, hab hx, h⟩

theorem nonempty (ha : Positive R A) : A.Nonempty :=
  let ⟨x, hx, _⟩ := ha ∅ countable_empty ∅ (small_countable countable_empty)
  ⟨x, hx⟩

theorem cover [Countable I] (ha : Positive R A) (f : I → Set S)
    (hc : ∀ x ∈ A, ∃ i, x ∈ f i) : ∃ i, Positive R (f i) := by
  by_contra! h
  unfold Positive at h
  push Not at h
  choose H hH C hC hn using h
  obtain ⟨x, hx, hxC, hxH⟩ := ha (⋃ i, H i) (countable_iUnion hH) (⋃ i, C i)
    (small_iUnion (Cardinal.mk_le_aleph0.trans (aleph0_le_aleph _)) hC)
  obtain ⟨i, hi⟩ := hc x hx
  obtain ⟨l, hl, hlx⟩ := hn i x hi (fun hx ↦ hxC (mem_iUnion_of_mem i hx))
  exact hlx (hxH l (mem_iUnion_of_mem i hl))

theorem colour [Countable I] (ha : Positive R A) (f : S → I) :
    ∃ i, Positive R {x ∈ A | f x = i} :=
  ha.cover _ fun x hx ↦ ⟨f x, hx, rfl⟩

theorem meet (ha : Positive R A) {D : Set L} (hd : D.Countable) :
    Positive R {x ∈ A | ∀ l ∈ D, R l x} := by
  intro H hh C hc
  obtain ⟨x, hx, hxc, h⟩ := ha (H ∪ D) (hh.union hd) C hc
  exact ⟨x, ⟨hx, fun _ hl ↦ h _ (.inr hl)⟩, hxc, fun _ hl ↦ h _ (.inl hl)⟩

theorem avoid (ha : Positive R A) {D : Set I} (hd : D.Countable) (f : S → Set I)
    (hn : ∀ i ∈ D, ¬ Positive R {x ∈ A | i ∈ f x}) :
    Positive R {x ∈ A | Disjoint (f x) D} := by
  classical
  have := hd.to_subtype
  let g : Option D → Set S
    | none => {x ∈ A | Disjoint (f x) D}
    | some i => {x ∈ A | i.val ∈ f x}
  have h (x : S) (hx : x ∈ A) : ∃ i, x ∈ g i := by
    by_cases he : Disjoint (f x) D
    · exact ⟨none, hx, he⟩
    · obtain ⟨i, hi, hid⟩ := Set.not_disjoint_iff.mp he
      exact ⟨some ⟨i, hid⟩, hx, hi⟩
  obtain ⟨_ | i, hi⟩ := ha.cover g h
  · exact hi
  · exact (hn i i.property hi).elim

theorem root (ha : Positive R A) (f : S → Finset T) :
    ∃ (K : Finset T) (B : Set S), B ⊆ A ∧ Positive R B ∧
      ∀ i ∉ K, ¬ Positive R {x ∈ B | i ∈ f x} := by
  classical
  obtain ⟨n, hn⟩ := ha.colour (fun x ↦ (f x).card)
  let C : Set S := {x ∈ A | (f x).card = n}
  let P (k : ℕ) := ∃ K : Finset T, K.card = k ∧ Positive R {x ∈ C | K ⊆ f x}
  have hz : P 0 := ⟨∅, rfl, hn.mono fun x hx ↦ ⟨hx, Finset.empty_subset _⟩⟩
  obtain ⟨K, hk, hp⟩ := Nat.findGreatest_spec (Nat.zero_le n) hz
  refine ⟨K, {x ∈ C | K ⊆ f x}, fun _ h ↦ h.1.1, hp, ?_⟩
  intro i hi hi'
  have hpi : Positive R {x ∈ C | insert i K ⊆ f x} :=
    hi'.mono fun _ h ↦ ⟨h.1.1, Finset.insert_subset h.2 h.1.2⟩
  obtain ⟨x, hx, hs⟩ := hpi.nonempty
  have ht : (insert i K).card ≤ n := (Finset.card_le_card hs).trans_eq hx.2
  exact Nat.findGreatest_is_greatest (by rw [Finset.card_insert_of_notMem hi, hk]; omega)
    ht (show P _ from ⟨_, rfl, hpi⟩)

end Positive

end TopologyByExample.Forcing.DowkerFilter
