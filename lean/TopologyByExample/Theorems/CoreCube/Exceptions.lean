/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Tubes
public import TopologyByExample.Theorems.CoreCube.RowBounds
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Compact sets differ from their compulsory tails by finitely many row points

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- Include all compulsory tails and a single additional row. -/
def patch (f : A.D → ℕ) (r : A.Index) : Set (Space A S T) :=
  {x | ∀ t i, x = row t i → (t.1 ∈ A.active ∧ f t.1 ≤ t.2) ∨ t = r}

theorem open_patch {f : A.D → ℕ} (hf : Allowed A f) (r : A.Index) :
    IsOpen (patch f r : Set (Space A S T)) := by
  have ho : IsOpen (base ⁻¹' (patch f r : Set (Space A S T))) := by
    rw [show base ⁻¹' (patch f r : Set (Space A S T)) = univ by ext; simp [patch]]
    exact isOpen_univ
  refine open_iff.mpr ⟨ho, ?_, ?_, ?_, ?_, tails_of_cut ho hf ?_⟩
  · rw [show left ⁻¹' (patch f r : Set (Space A S T)) = univ by ext; simp [patch]]
    exact isOpen_univ
  · rw [show right ⁻¹' (patch f r : Set (Space A S T)) = univ by ext; simp [patch]]
    exact isOpen_univ
  · simp [patch]
  · intro s i j _ hj t k he
    obtain ⟨rfl, rfl⟩ := row.inj he
    exact hj _ j rfl
  · intro d hd _ j hj i t k he
    obtain ⟨rfl, rfl⟩ := row.inj he
    exact Or.inl ⟨hd, hj⟩

variable {K : Set (Space A S T)}

/-- Only finitely many occupied rows can miss the compulsory tails. -/
theorem few_rows (hk : IsCompact K) {f : A.D → ℕ} (hf : Allowed A f) :
    {r : A.Index | (∃ i, row r i ∈ K) ∧ ¬(r.1 ∈ A.active ∧ f r.1 ≤ r.2)}.Finite := by
  have hc : K ⊆ ⋃ r, patch f r := by
    intro x _
    cases x with
    | row r i => exact mem_iUnion.mpr ⟨r, fun t _ he ↦ Or.inr (row.inj he).1.symm⟩
    | _ => exact mem_iUnion.mpr ⟨(A.p, 0), by simp [patch]⟩
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover _ (open_patch hf) hc
  refine F.finite_toSet.subset ?_
  rintro r ⟨⟨i, hi⟩, hn⟩
  obtain ⟨s, hs, hx⟩ := mem_iUnion₂.mp (hF hi)
  exact (hx r i rfl).resolve_left hn ▸ hs

/-- Sites of rows meeting a specified set. -/
def occupied (K : Set (Space A S T)) : Set A.D :=
  {d | ∃ j i, row (d, j) i ∈ K}

/-- For pointwise cutoffs, a compact set meets rows at only finitely many sites. -/
theorem finite_occupied (ha : A.uniform = false) (hk : IsCompact K) :
    (occupied K).Finite := by
  classical
  have h : ∀ d : A.D, ∃ j, d ∈ occupied K → ∃ i, row (d, j) i ∈ K := by
    intro d
    by_cases hd : d ∈ occupied K
    · obtain ⟨j, hj⟩ := hd
      exact ⟨j, fun _ ↦ hj⟩
    · exact ⟨0, fun h ↦ (hd h).elim⟩
  choose j hj using h
  have hf : Allowed A (fun d ↦ j d + 1) := fun ht ↦ by simp [ha] at ht
  exact ((few_rows hk hf).image Prod.fst).subset fun d hd ↦
    ⟨(d, j d), ⟨hj d hd, fun h ↦ Nat.not_succ_le_self _ h.2⟩, rfl⟩

/-- All the exceptional row points of a compact set form a finite set. -/
theorem finite_exceptions (hk : IsCompact K) (n : ℕ) :
    ∃ E : Set (Space A S T), E.Finite ∧ E ⊆ K ∧
      (∀ x ∈ E, ∃ r i, x = row r i) ∧
      ∀ r i, row r i ∈ K → (r.1 ∈ A.active ∧ n ≤ r.2) ∨ row r i ∈ E := by
  classical
  let R := {r : A.Index | (∃ i, row r i ∈ K) ∧ ¬(r.1 ∈ A.active ∧ n ≤ r.2)}
  have hR : R.Finite := few_rows hk (allowed_const _ n)
  let F (r : A.Index) : Set (Space A S T) := row r '' {i | row r i ∈ K}
  refine ⟨⋃ r ∈ R, F r, hR.biUnion fun r _ ↦ (compact_row hk r).image _, ?_, ?_, ?_⟩
  · refine iUnion₂_subset fun r _ ↦ ?_
    rintro _ ⟨i, hi, rfl⟩
    exact hi
  · intro x hx
    obtain ⟨r, _, i, _, rfl⟩ := mem_iUnion₂.mp hx
    exact ⟨r, i, rfl⟩
  · intro r i hi
    exact or_iff_not_imp_left.mpr fun hn ↦
      mem_iUnion₂.mpr ⟨r, ⟨⟨i, hi⟩, hn⟩, i, hi, rfl⟩

end Space

end TopologyByExample.CoreCube
