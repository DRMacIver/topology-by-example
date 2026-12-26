/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.ENat.Lattice
public import Mathlib.Topology.Instances.ENat
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Compact columns and sequences with prescribed positions and heights

Place a copy of (ω + 1)ⁿ in each column n. Each added tip has its own
convergent sequence of isolated points, one in each column. Clopen sets
in the finite products control which traces can enter given neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ColumnSequences

open Set Topology TopologicalSpace

/-- The compact space used in column n. -/
abbrev Cube (n : ℕ) := Fin n → ℕ∞

/-- The order topology on the extended naturals has a countable subbasis. -/
theorem enat_secondCountable : SecondCountableTopology ℕ∞ := by
  apply SecondCountableTopology.mk'
  refine ((countable_range (@Ioi ℕ∞ _)).union (countable_range (@Iio ℕ∞ _))).mono ?_
  rintro _ ⟨x, rfl | rfl⟩
  · exact Or.inl (mem_range_self _)
  exact Or.inr (mem_range_self _)

/-- The column spaces are metrizable. -/
theorem metrizable_cube (n : ℕ) : MetrizableSpace (Cube n) := by
  have := enat_secondCountable
  infer_instance

/-- The columns are compact. -/
theorem compact_cube (n : ℕ) : CompactSpace (Cube n) := by infer_instance

/-- The columns have bases of clopen sets. -/
theorem clopen_cube (n : ℕ) : ZeroDimensionalSpace (Cube n) := by
  have := metrizable_cube n
  infer_instance

/-- For each label and column prescribe a position in the compact space and a height. -/
structure Data (I : Type) where
  /-- Position of the isolated point relative to the compact space. -/
  pos : I → (n : ℕ) → Cube n
  /-- A natural number controlling proximity to the compact space. -/
  height : I → ℕ → ℕ

namespace Data

variable {I : Type} (A : Data I)

/-- Compact columns, tips, and isolated points of the private sequences. -/
inductive Space (A : Data I) where
  /-- A point of a compact column. -/
  | base (n : ℕ) (x : Cube n)
  /-- The limit point of a private sequence. -/
  | tip (i : I)
  /-- The point of a private sequence in a given column. -/
  | term (i : I) (n : ℕ)

open Space

/-- The band over U, containing those isolated points above height k
whose positions lie in U. -/
def band (n : ℕ) (U : Set (Cube n)) (k : ℕ) : Set A.Space :=
  base n '' U ∪ (fun i ↦ term i n) '' {i | A.pos i n ∈ U ∧ k < A.height i n}

/-- A tip and its tail beginning at k. -/
def tail (i : I) (k : ℕ) : Set A.Space := insert (tip i) (term i '' Ici k)

variable {A} {n m k l : ℕ} {U V : Set (Cube n)} {x : Cube n} {i j : I}

@[simp] theorem base_mem_band : base n x ∈ A.band n U k ↔ x ∈ U := by
  simp [band]

@[simp] theorem term_mem_band :
    term i n ∈ A.band n U k ↔ A.pos i n ∈ U ∧ k < A.height i n := by
  simp [band]

@[simp] theorem tip_notMem_band : tip i ∉ A.band n U k := by simp [band]

theorem column_of_base_mem {x : Cube m} (h : base m x ∈ A.band n U k) : m = n := by
  rcases h with ⟨_, _, e⟩ | ⟨_, _, e⟩ <;> cases e
  rfl

theorem column_of_term_mem (h : term i m ∈ A.band n U k) : m = n := by
  rcases h with ⟨_, _, e⟩ | ⟨_, _, e⟩ <;> cases e
  rfl

@[simp] theorem base_notMem_tail : base n x ∉ A.tail i k := by simp [tail]

@[simp] theorem tip_mem_tail : tip j ∈ A.tail i k ↔ j = i := by simp [tail]

@[simp] theorem term_mem_tail : term j n ∈ A.tail i k ↔ j = i ∧ k ≤ n := by
  simp [tail, and_comm, eq_comm]

theorem band_mono (hu : U ⊆ V) (hk : k ≤ l) :
    A.band n U l ⊆ A.band n V k := by
  rintro _ (⟨x, hx, rfl⟩ | ⟨i, ⟨hi, hh⟩, rfl⟩)
  · exact base_mem_band.mpr (hu hx)
  exact term_mem_band.mpr ⟨hu hi, hk.trans_lt hh⟩

theorem tail_anti (hk : k ≤ l) : A.tail i l ⊆ A.tail i k :=
  insert_subset_insert (image_mono (Ici_subset_Ici.mpr hk))

end Data

end TopologyByExample.ColumnSequences
