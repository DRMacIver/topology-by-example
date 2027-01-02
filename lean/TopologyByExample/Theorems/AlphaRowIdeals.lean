/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBreaks
public import TopologyByExample.Vendor.TallIdealPart01
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Three ideals on the indices of a converging matrix

Ask on which sets of indices a single converging set can meet a chosen
requirement in each row. The requirements are cofinite capture, infinite
intersection, and nonempty intersection. Each family contains the finite
sets and is closed downwards and under finite unions. We allow the full
power set as well as proper ideals.

The five α-properties test fullness and tallness of these ideals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha

/-- How much of a single row is required? -/
inductive Portion
  /-- All but finitely many terms. -/
  | cofinite
  /-- Infinitely many terms. -/
  | infinite
  /-- At least one term. -/
  | hit

variable {X : Type*} {q : Portion}

/-- The test on row S for the converging set A. -/
def Portion.Takes (q : Portion) (S A : Set X) : Prop :=
  match q with
  | .cofinite => (S \ A).Finite
  | .infinite => (S ∩ A).Infinite
  | .hit => (S ∩ A).Nonempty

/-- The requirement on a row is preserved when A grows. -/
theorem Portion.Takes.mono {S A B : Set X} (h : q.Takes S A) (ha : A ⊆ B) :
    q.Takes S B := by
  cases q <;> simp only [Takes] at h ⊢
  · exact h.subset (sdiff_subset_sdiff Subset.rfl ha)
  · exact h.mono (inter_subset_inter Subset.rfl ha)
  · exact h.mono (inter_subset_inter Subset.rfl ha)

/-- Each requirement is met by taking the whole infinite row. -/
theorem Portion.takes_self (q : Portion) {S : Set X} (h : S.Infinite) :
    q.Takes S S := by
  cases q <;> simp only [Takes, sdiff_self, inter_self]
  · exact finite_empty
  · exact h
  · exact h.nonempty

variable [TopologicalSpace X] {x : X} {s : ℕ → Set X} {I J : Set ℕ}

/-- Convergence in the finite-exception sense is hereditary. -/
theorem Converges.subset {A B : Set X} (h : Converges x B) (hs : A ⊆ B) : Converges x A :=
  fun _ hu ↦ (h _ hu).subset (sdiff_subset_sdiff hs Subset.rfl)

/-- Converging sets at a common limit are closed under finite unions. -/
theorem Converges.union {A B : Set X} (ha : Converges x A) (hb : Converges x B) :
    Converges x (A ∪ B) := by
  intro U hu
  rw [union_sdiff_distrib]
  exact (ha U hu).union (hb U hu)

/-- Reindexing, possibly with repetitions. -/
theorem Rows.reindex (hs : Rows x s) (f : ℕ → ℕ) : Rows x (s ∘ f) := fun _ ↦ hs _

/-- Finite blocks of rows can be joined. -/
theorem Rows.finite_union (hs : Rows x s) (hi : I.Finite) :
    Converges x (⋃ i ∈ I, s i) := by
  intro U hu
  simp only [iUnion_sdiff]
  exact hi.biUnion fun i _ ↦ (hs i).2.2 _ hu

/-- Sets of row indices on which a single converging set meets the requirement. -/
def rowIdeal (q : Portion) (x : X) (s : ℕ → Set X) : Set (Set ℕ) :=
  {I | ∃ A, Converges x A ∧ ∀ i ∈ I, q.Takes (s i) A}

namespace rowIdeal

/-- Every subfamily of a successful family is successful. -/
theorem lower (h : I ⊆ J) (hj : J ∈ rowIdeal q x s) : I ∈ rowIdeal q x s := by
  obtain ⟨A, ha, ht⟩ := hj
  exact ⟨A, ha, fun i hi ↦ ht i (h hi)⟩

/-- Two successful families can be covered by the union of their witnesses. -/
theorem union (hi : I ∈ rowIdeal q x s) (hj : J ∈ rowIdeal q x s) :
    I ∪ J ∈ rowIdeal q x s := by
  obtain ⟨A, ha, ht⟩ := hi
  obtain ⟨B, hb, hu⟩ := hj
  exact ⟨A ∪ B, ha.union hb, fun i h ↦ h.elim (fun h ↦ (ht i h).mono subset_union_left)
    fun h ↦ (hu i h).mono subset_union_right⟩

/-- Finitely many rows pose no obstruction. -/
theorem finite (hs : Rows x s) (hi : I.Finite) : I ∈ rowIdeal q x s :=
  ⟨_, hs.finite_union hi, fun i h ↦ (q.takes_self (hs i).2.1).mono
    fun _ hz ↦ mem_iUnion₂.mpr ⟨i, h, hz⟩⟩

/-- Outside the full case the family is a proper ideal containing Fin. -/
theorem law (hs : Rows x s) (hp : univ ∉ rowIdeal q x s) : Law (rowIdeal q x s) :=
  ⟨hp, lower, union, finite hs⟩

/-- Containment between the first two ideals. -/
theorem cofinite_subset (hs : Rows x s) : rowIdeal .cofinite x s ⊆ rowIdeal .infinite x s := by
  rintro I ⟨A, ha, ht⟩
  refine ⟨A, ha, fun i hi ↦ ?_⟩
  have hf : (s i \ A).Finite := ht i hi
  simpa only [Portion.Takes, _root_.sdiff_sdiff_right_self] using (hs i).2.1.sdiff hf

/-- Containment between the last two ideals. -/
theorem infinite_subset : rowIdeal .infinite x s ⊆ rowIdeal .hit x s := by
  rintro I ⟨A, ha, ht⟩
  exact ⟨A, ha, fun i hi ↦ (show (s i ∩ A).Infinite from ht i hi).nonempty⟩

/-- Fullness can be checked just on the whole index set. -/
theorem full_iff : rowIdeal q x s = univ ↔ univ ∈ rowIdeal q x s :=
  ⟨fun he ↦ he.symm ▸ mem_univ _, fun h ↦ eq_univ_of_forall fun _ ↦ lower (subset_univ _) h⟩

/-- A single candidate meeting the requirement on every row. -/
theorem full_iff_takes :
    rowIdeal q x s = univ ↔ ∃ A, Converges x A ∧ ∀ i, q.Takes (s i) A := by
  rw [full_iff]
  simp only [rowIdeal, mem_ofPred, mem_univ, forall_const]

/-- The opposite extreme. A single candidate can succeed only finitely often. -/
theorem fin_iff (hs : Rows x s) :
    rowIdeal q x s = {I | I.Finite} ↔
      ∀ A, Converges x A → {i | q.Takes (s i) A}.Finite := by
  constructor
  · intro he A ha
    have hm : {i | q.Takes (s i) A} ∈ rowIdeal q x s := ⟨A, ha, fun _ hi ↦ hi⟩
    rw [he] at hm
    exact hm
  intro h
  refine Subset.antisymm ?_ (fun _ hi ↦ finite hs hi)
  rintro I ⟨A, ha, ht⟩
  exact (h A ha).subset fun i hi ↦ ht i hi

end rowIdeal

end TopologyByExample.Alpha
