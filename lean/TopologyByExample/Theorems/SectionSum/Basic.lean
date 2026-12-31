/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.KCSquare
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# A disjoint sum seen along an ultrafilter on a section

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SectionSum

noncomputable section

variable {K : Type} {p : Ultrafilter ℕ} {a : ℕ → K}

/-- Row $n$ is a copy of $K$ with a marked point $a_n$. -/
def Space (_p : Ultrafilter ℕ) (_a : ℕ → K) : Type := ℕ × K

/-- A point of the ordinary sum as a point of the marked sum. -/
def put (p : Ultrafilter ℕ) (a : ℕ → K) (x : ℕ × K) : Space p a := x

/-- The underlying point of the ordinary sum. -/
def val (x : Space p a) : ℕ × K := x

/-- The index of the row containing a point. -/
def row (x : Space p a) : ℕ := (val x).1

/-- The marked point of a row. -/
def mark (p : Ultrafilter ℕ) (a : ℕ → K) (n : ℕ) : Space p a := put p a (n, a n)

/-- The marked sum and the ordinary sum have the same points. -/
def equiv : Space p a ≃ ℕ × K where
  toFun := val
  invFun := put p a
  left_inv _ := rfl
  right_inv _ := rfl

instance : Nonempty (Space p a) := ⟨mark p a 0⟩
instance : Nontrivial (Space p a) :=
  ⟨mark p a 0, mark p a 1, fun h ↦ Nat.zero_ne_one (congrArg row h)⟩

variable [TopologicalSpace K]

/-- Every nonempty open set must contain the marks on a large set of rows. -/
instance : TopologicalSpace (Space p a) where
  IsOpen U := IsOpen (put p a ⁻¹' U) ∧ (U.Nonempty → mark p a ⁻¹' U ∈ p)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ univ_mem⟩
  isOpen_inter := by
    rintro s t ⟨hs, hs'⟩ ⟨ht, ht'⟩
    exact ⟨hs.inter ht, fun ⟨x, hx, hy⟩ ↦ inter_mem (hs' ⟨x, hx⟩) (ht' ⟨x, hy⟩)⟩
  isOpen_sUnion := by
    intro S hS
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    rintro ⟨x, hx⟩
    obtain ⟨s, h, hx⟩ := mem_sUnion.mp hx
    exact mem_of_superset ((hS s h).2 ⟨x, hx⟩) (preimage_mono (subset_sUnion_of_mem h))

theorem open_iff {U : Set (Space p a)} :
    IsOpen U ↔ IsOpen (put p a ⁻¹' U) ∧ (U.Nonempty → mark p a ⁻¹' U ∈ p) := Iff.rfl

theorem continuous_put : Continuous (put p a) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

theorem hyperconnected : PreirreducibleSpace (Space p a) := by
  refine ⟨fun U V hU hV hu hv ↦ ?_⟩
  obtain ⟨n, hn, hm⟩ := Ultrafilter.nonempty_of_mem
    (inter_mem ((open_iff.mp hU).2 (hu.mono inter_subset_right))
      ((open_iff.mp hV).2 (hv.mono inter_subset_right)))
  exact ⟨mark p a n, trivial, hn, hm⟩

theorem open_rows {S : Set ℕ} (h : S ∈ p) : IsOpen (row ⁻¹' S : Set (Space p a)) :=
  open_iff.mpr ⟨(isOpen_discrete S).preimage continuous_fst, fun _ ↦ h⟩

end

end TopologyByExample.SectionSum
