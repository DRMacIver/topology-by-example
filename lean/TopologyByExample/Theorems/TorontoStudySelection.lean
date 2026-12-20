/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoStudyWeak
public import TopologyByExample.Theorems.TorontoStudyT1
import TopologyByExample.Theorems.TorontoOrder
import Mathlib.Order.OrderIsoNat

/-!
# The Ginsburg–Sands theorem and weak quasi-minimality

As in Ginsburg and Sands (1979), first thin a sequence according to the
two directions of specialization. We use two applications of the transitive
subsequence lemma. A T₁ subspace can be thinned once more. Combined with
the countable classification, the conclusion gives one of the five models.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology

namespace TopologyByExample

universe u

namespace TorontoStudy

section Sequence

open scoped Ordinal

private theorem tails (t : TopologicalSpace ℕ) : letI := t
    (∀ i j : ℕ, i ≤ j ↔ j ⤳ i) → Topology.IsUpperSet ℕ := by
  let := t
  intro h
  constructor
  ext U
  change IsOpen U ↔ _root_.IsUpperSet U
  refine ⟨fun hu _ _ hle hx ↦ ((h _ _).mp hle).mem_open hu hx, fun hu ↦ ?_⟩
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  cases x with
  | zero => exact ⟨Set.univ, fun _ _ ↦ hu (Nat.zero_le _) hx, isOpen_univ, trivial⟩
  | succ n =>
    have he : Ici (n + 1) = (closure ({n} : Set ℕ))ᶜ := by
      ext y
      change n + 1 ≤ y ↔ ¬y ∈ closure ({n} : Set ℕ)
      rw [← specializes_iff_mem_closure, ← h, not_le]
      rfl
    exact ⟨Ici (n + 1), fun _ hy ↦ hu hy hx, he.symm ▸ isClosed_closure.isOpen_compl, by simp⟩

private theorem segments (t : TopologicalSpace ℕ) : letI := t
    (∀ i j : ℕ, i ≤ j ↔ i ⤳ j) → Topology.IsLowerSet ℕ := by
  let := t
  intro h
  constructor
  ext U
  change IsOpen U ↔ _root_.IsLowerSet U
  refine ⟨fun hu _ _ hle hx ↦ ((h _ _).mp hle).mem_open hu hx, fun hu ↦ ?_⟩
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  have he : Iic x = (closure ({x + 1} : Set ℕ))ᶜ := by
    ext y
    change y ≤ x ↔ ¬y ∈ closure ({x + 1} : Set ℕ)
    rw [← specializes_iff_mem_closure, ← h, not_le, Nat.lt_succ_iff]
  exact ⟨Iic x, fun _ hy ↦ hu hy hx, he.symm ▸ isClosed_closure.isOpen_compl, by simp⟩

private theorem homogeneous (t : TopologicalSpace ℕ) : letI := t
    ((∀ i j : ℕ, i < j → i ⤳ j) ∨ (∀ i j : ℕ, i < j → ¬i ⤳ j))
    → ((∀ i j : ℕ, i < j → j ⤳ i) ∨ (∀ i j : ℕ, i < j → ¬j ⤳ i)) →
    ∃ S : Set ℕ, S.Infinite ∧ TorontoSpace S := by
  let := t
  intro h g
  have H (ht : TorontoSpace ℕ) : ∃ S : Set ℕ, S.Infinite ∧ TorontoSpace S :=
    ⟨Set.univ, infinite_univ, (TorontoSpace.invariant (Homeomorph.Set.univ ℕ)).mpr ht⟩
  have hω : (#ℕ).ord = typeLT ℕ := by
    rw [Cardinal.mk_nat, Cardinal.ord_aleph0, Ordinal.type_nat_lt]
  rcases h with h | h <;> rcases g with g | g
  · apply H
    have h' (i j : ℕ) : i ⤳ j := by
      rcases lt_trichotomy i j with hl | rfl | hl
      · exact h i j hl
      · exact specializes_rfl
      · exact g j i hl
    have : IndiscreteTopology ℕ := IndiscreteTopology.of_forall_inseparable fun i j ↦
      inseparable_iff_specializes_and.mpr ⟨h' i j, h' j i⟩
    exact TorontoSpace.of_indiscrete
  · refine H (TorontoOrder.of_initial hω (.inr (segments t ?_)))
    intro i j
    exact ⟨fun hij ↦ hij.eq_or_lt.elim (fun he ↦ he ▸ specializes_rfl) (h i j),
      fun hs ↦ le_of_not_gt (fun hj ↦ g j i hj hs)⟩
  · refine H (TorontoOrder.of_initial hω (.inl (tails t ?_)))
    intro i j
    exact ⟨fun hij ↦ hij.eq_or_lt.elim (fun he ↦ he ▸ specializes_rfl) (g i j),
      fun hs ↦ le_of_not_gt (fun hj ↦ h j i hj hs)⟩
  · have : T1Space ℕ := t1Space_iff_specializes_imp_eq.mpr fun i j hs ↦
      le_antisymm (le_of_not_gt (fun hj ↦ g j i hj hs)) (le_of_not_gt (fun hi ↦ h i j hi hs))
    obtain ⟨S, hi, hd | hc⟩ := discrete_or_cofinite ℕ
    · exact ⟨S, hi, TorontoSpace.of_discrete⟩
    · exact ⟨S, hi, HasCofiniteTopology.toronto⟩

end Sequence

/-- The Ginsburg–Sands selection theorem in terms of Toronto spaces.
The countable Toronto classification identifies the five possibilities. -/
public theorem exists_countable_toronto (X : Type u) [TopologicalSpace X] [Infinite X] :
    ∃ S : Set X, S.Countable ∧ S.Infinite ∧ TorontoSpace S := by
  let a := Infinite.natEmbedding X
  have : IsTrans X (fun x y : X ↦ x ⤳ y) := ⟨fun _ _ _ ha hb ↦ ha.trans hb⟩
  obtain ⟨g, hg⟩ := exists_increasing_or_nonincreasing_subseq (fun x y : X ↦ x ⤳ y) a
  have : IsTrans X (fun x y : X ↦ y ⤳ x) := ⟨fun _ _ _ ha hb ↦ hb.trans ha⟩
  obtain ⟨k, hk⟩ := exists_increasing_or_nonincreasing_subseq (fun x y : X ↦ y ⤳ x) (a ∘ g)
  let f : ℕ → X := a ∘ g ∘ k
  let t : TopologicalSpace ℕ := TopologicalSpace.induced f ‹TopologicalSpace X›
  have hf : IsEmbedding f := ⟨⟨rfl⟩, a.injective.comp (g.injective.comp k.injective)⟩
  obtain ⟨S, hi, ht⟩ := homogeneous t
    (hg.imp (fun h i j hij ↦ hf.isInducing.specializes_iff.mp (h _ _ (k.strictMono hij)))
      (fun h i j hij hs ↦ h _ _ (k.strictMono hij) (hf.isInducing.specializes_iff.mpr hs)))
    (hk.imp (fun h i j hij ↦ hf.isInducing.specializes_iff.mp (h i j hij))
      (fun h i j hij hs ↦ h i j hij (hf.isInducing.specializes_iff.mpr hs)))
  have : Infinite S := infinite_coe_iff.mpr hi
  have he : IsEmbedding (f ∘ (Subtype.val : S → ℕ)) := hf.comp IsEmbedding.subtypeVal
  exact ⟨_, countable_range _, infinite_range_of_injective he.injective,
    (TorontoSpace.invariant he.toHomeomorph).mp ht⟩

end TorontoStudy

/-- On countably infinite spaces weak and strong quasi-minimality agree. -/
public theorem WeaklyQuasiMinimal.countable_iff {X : Type u} [TopologicalSpace X]
    [Infinite X] [Countable X] : WeaklyQuasiMinimal X ↔ TorontoSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ TorontoSpace.weaklyQuasiMinimal⟩
  obtain ⟨S, _, hi, ht⟩ := TorontoStudy.exists_countable_toronto X
  have : Infinite S := infinite_coe_iff.mpr hi
  exact h.toronto_of_subset (mk_le_aleph0.trans (aleph0_le_mk S)) ht

end TopologyByExample
