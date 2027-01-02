/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.UniformPieces
public import TopologyByExample.Theorems.AlphaMoving.Sequence
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Disjoint families of arrays with moving limits

The first index numbers the disjoint inputs. Each input has a
piece converging at each moving limit. As these limits tend to
the final limit the pieces of any one input converge uniformly.
Seek a single such list of pieces covering, modulo finite per
piece, infinitely many of the inputs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Motion

variable {X : Type*} [TopologicalSpace X] {x : X} {z : ℕ → X}

/-- Countably many disjoint inputs, each itself an array along z. -/
structure DisjointArrays (x : X) (z : ℕ → X) (B : ℕ → ℕ → Set X) : Prop where
  /-- Disjointness is required between inputs. -/
  separate : Pairwise (Disjoint on fun n ↦ ⋃ i, B n i)
  /-- The individual pieces are countable. -/
  count : ∀ n i, (B n i).Countable
  /-- Only the moving part is used. -/
  empty : ∀ n i, z i = x → B n i = ∅
  /-- Each piece converges to the corresponding term. -/
  converges : ∀ n i, Converges (z i) (B n i)
  /-- Uniformity in the second index for each separate input. -/
  uniform : ∀ n, Uniform x (B n)

/-- A uniform list of converging pieces that covers infinitely many
inputs up to finitely many points per piece. -/
def HalfAlong (x : X) (z : ℕ → X) : Prop :=
  ∀ B, DisjointArrays x z B → ∃ D : ℕ → Set X, Uniform x D ∧
    (∀ i, Converges (z i) (D i)) ∧ {n | ∀ i, (B n i \ D i).Finite}.Infinite

variable [T2Space X]

/-- Uniform refinement specialized to a convergent sequence. -/
theorem Approaches.trim_sequence {A : Set X} {B : ℕ → Set X}
    (ha : Approaches (insert x (range z)) A) (hz : Tendsto z atTop (𝓝 x))
    (hc : ∀ i, (B i).Countable) (hb : ∀ i, B i ⊆ A)
    (ht : ∀ i, Converges (z i) (B i)) :
    ∃ D : ℕ → Set X, Uniform x D ∧ ∀ i, D i ⊆ B i ∧ (B i \ D i).Finite := by
  have ha' : Approaches
      (Collapse.mk (insert x (range z)) ⁻¹' {Collapse.mk (insert x (range z)) x}) A := by
    rwa [collapse_fibre (mem_insert x (range z))]
  exact ha'.trim (FirstFibres.collapse hz) rfl hz
    (fun i ↦ Collapse.mk_eq_mk_of_mem (.inr (mem_range_self i)) (mem_insert _ _)) hc hb ht

/-- Decompose the inputs by the individual terms. Finite losses in
each separate piece are permitted. -/
theorem exists_arrays (hz : Tendsto z atTop (𝓝 x)) {t : ℕ → Set X}
    (hd : Pairwise (Disjoint on t))
    (ht : ∀ n, (t n).Countable ∧ Approaches (insert x (range z)) (t n)) :
    ∃ B, DisjointArrays x z B ∧ ∀ n A, (∀ i, (B n i \ A).Finite) →
      Converges x (t n \ A) := by
  have hp (i : ℕ) : ∃ V : Set X, IsOpen V ∧ (z i ≠ x → z i ∈ V) ∧
      closure V ∩ insert x (range z) ⊆ {z i} ∧ (z i = x → V = ∅) := by
    by_cases he : z i = x
    · exact ⟨∅, isOpen_empty, fun hn ↦ (hn he).elim, by
        rw [closure_empty, empty_inter]
        exact empty_subset _, fun _ ↦ rfl⟩
    obtain ⟨V, hv, hm, hc⟩ := patches hz i
    exact ⟨V, hv, hm, hc, fun h ↦ (he h).elim⟩
  choose V hv hm hc he using hp
  choose B hu hf using fun n ↦ (ht n).2.trim_sequence (B := fun i ↦ t n ∩ V i) hz
    (fun i ↦ (ht n).1.mono inter_subset_left) (fun _ ↦ inter_subset_left)
    (fun i ↦ (ht n).2.piece (hc i))
  have hs (n) : (⋃ i, B n i) ⊆ t n := iUnion_subset fun i ↦ (hf n i).1.trans inter_subset_left
  refine ⟨B, ⟨fun n m h ↦ (hd h).mono (hs n) (hs m),
    fun n i ↦ (ht n).1.mono ((hf n i).1.trans inter_subset_left), ?_,
    fun n i ↦ ((ht n).2.piece (hc i)).subset (hf n i).1, hu⟩, ?_⟩
  · intro n i hi
    apply eq_empty_of_subset_empty
    exact ((hf n i).1.trans inter_subset_right).trans (he i hi).subset
  intro n A hA
  refine (ht n).2.remainder hz hv hm fun i ↦ ?_
  apply ((hf n i).2.union (hA i)).subset
  exact fun p hp ↦ or_iff_not_imp_right.mpr fun hn ↦ ⟨hp.1, fun he ↦ hn ⟨he, hp.2⟩⟩

end TopologyByExample.Alpha.Motion
