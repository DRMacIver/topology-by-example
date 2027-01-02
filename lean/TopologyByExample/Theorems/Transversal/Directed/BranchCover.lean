/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Reduction.Capture
public import TopologyByExample.Theorems.AlphaCollapse.Laws
public import TopologyByExample.Theorems.AlphaRowSpectrum.Supports
import TopologyByExample.Cardinals.SpacesAdvanced
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Selection on finitely many branches

Every converging set is covered by finitely many branches and finitely
many extra points. Such a subspace inherits any one of the five α
properties shared by the original factors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Reduction

open Cardinal hiding univ
open CardinalCharacteristics

namespace Branches

variable {I : Type} (B : Branches I) {T : I → TopologicalSpace ℕ} {a : ℕ}

/-- A single converging set lives on finitely many branches, apart from
finitely many exceptions. Apply the array lemma to a constant array. -/
theorem support (hi : #I < boundingNumber) {A : Set ℕ}
    (ha : @Converges ℕ (B.top T a) 0 A) :
    ∃ F : Set I, F.Finite ∧ (A \ ⋃ i ∈ F, range (B.code i)).Finite := by
  let := B.top T a
  rcases A.finite_or_infinite with h | h
  · exact ⟨∅, finite_empty, h.sdiff⟩
  have hp : ∀ S, B.prescribed T a S → ∃ i, S ⊆ range (B.code i) := by
    rintro _ ⟨i, S, -, rfl⟩
    exact ⟨i, image_subset_range _ _⟩
  have hr : Rows 0 (fun _ ↦ A) := fun _ ↦ ⟨to_countable _, h, ha⟩
  have ht : HasFull 0 (fun _ ↦ A) :=
    fun t hs hi ↦ ⟨A, ha, fun n _ ↦ (hi n).nonempty.mono (subset_inter Subset.rfl (hs n))⟩
  obtain ⟨F, hf, he⟩ := B.finite_support hi hp hr ht
  exact ⟨F, hf, he 0⟩

/-- All five levels of selection work on finite unions of branches
whenever they work at the given points in the original spaces. -/
theorem selectsOn_union {k : Kind} (h : ∀ i, @Selects ℕ (T i) k a) {F : Set I} (hf : F.Finite) :
    @SelectsOn ℕ (B.top T a) k 0 (⋃ i ∈ F, range (B.code i)) := by
  let := B.top T a
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    rw [biUnion_empty]
    exact fun _ hs hd ↦ ((hs 0).2.1 (finite_empty.subset (hd 0))).elim
  | @insert i F _ _ ih =>
    rw [biUnion_insert]
    have he := (@selectsOn_image_iff ℕ ℕ (T i) (B.top T a) a 0 k (B.code i) (B.inj i)
      univ (fun A _ ↦ B.converges_code_iff T a i A)).mpr (@Selects.on ℕ (T i) k a (h i) univ)
    rw [image_univ] at he
    exact he.union ih

theorem space_union {k : Kind} (h : ∀ i, @Selects ℕ (T i) k a) {F : Set I} (hf : F.Finite)
    {K : Set ℕ} (he : (K \ ⋃ i ∈ F, range (B.code i)).Finite) :
    let := B.top T a
    Space k K := by
  let := B.top T a
  constructor
  intro y
  by_cases hy : y.val = 0
  · exact ((B.selectsOn_union h hf).enlarge he).of_embedding IsEmbedding.subtypeVal hy
      (range_subset_iff.mpr fun z ↦ z.property)
  have ho := Apex.isolated 0 (B.prescribed T a) y.val hy
  have hm : Selects k y.val := by
    intro s hs
    exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff
      (finite_singleton _))).elim
  exact hm.of_embedding IsEmbedding.subtypeVal rfl

/-- Every converging set in the sum is covered by a member of a small
directed family of subspaces with the prescribed selection property. -/
theorem cover {k : Kind} (hi : #I < boundingNumber) (h : ∀ i, @Selects ℕ (T i) k a) (x : ℕ) :
    let := B.top T a
    ∃ L : Set (Set ℕ), #L < boundingNumber ∧
      (∀ K ∈ L, x ∈ K ∧ Space k K) ∧
      (∀ K ∈ L, ∀ N ∈ L, ∃ M ∈ L, K ∪ N ⊆ M) ∧
      ∀ A, A.Countable → Converges x A → ∃ K ∈ L, A ⊆ K := by
  classical
  let := B.top T a
  let R (F : Finset I) := ⋃ i ∈ (F : Set I), range (B.code i)
  let D (p : Finset I × Finset ℕ) : Set ℕ := insert x ((p.2 : Set ℕ) ∪ R p.1)
  refine ⟨range D, mk_range_le.trans_lt ?_, ?_, ?_, ?_⟩
  · have hf := (Cardinals.mk_finset_le_max_aleph0 I).trans_lt
      (max_lt aleph0_lt_boundingNumber hi)
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt aleph0_lt_boundingNumber.le hf
      (mk_le_aleph0.trans_lt aleph0_lt_boundingNumber)
  · rintro _ ⟨⟨F, E⟩, rfl⟩
    refine ⟨mem_insert _ _, B.space_union h F.finite_toSet ((E.finite_toSet.insert x).subset ?_)⟩
    exact fun _ he ↦ (mem_insert_iff.mp he.1).imp_right fun hz ↦ hz.resolve_right he.2
  · have hm {p q : Finset I × Finset ℕ} (h : p ≤ q) : D p ⊆ D q :=
      insert_subset_insert (union_subset_union (Finset.coe_subset.mpr h.2)
        (iUnion₂_mono' fun i hi ↦ ⟨i, h.1 hi, Subset.rfl⟩))
    rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩
    exact ⟨D (p ⊔ q), mem_range_self _, union_subset (hm le_sup_left) (hm le_sup_right)⟩
  intro A _ ha
  obtain ⟨F, hf, he⟩ : ∃ F : Set I, F.Finite ∧ (A \ ⋃ i ∈ F, range (B.code i)).Finite := by
    by_cases hx : x = 0
    · subst x
      exact B.support hi ha
    have ho := Apex.isolated 0 (B.prescribed T a) x hx
    exact ⟨∅, finite_empty, ((ha _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton _)).sdiff⟩
  refine ⟨_, mem_range_self (f := D) (hf.toFinset, he.toFinset), fun y hy ↦ .inr ?_⟩
  apply or_iff_not_imp_right.mpr
  intro hn
  exact he.mem_toFinset.mpr ⟨hy, by simpa only [R, Set.Finite.coe_toFinset] using hn⟩

end Branches

end TopologyByExample.Alpha.Transversal.Reduction
