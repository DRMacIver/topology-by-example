/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCountSparse
public import TopologyByExample.Cardinals.StandardDominatingOne
public import Mathlib.Data.Nat.Pairing

/-!
# Coding compact sets in countable metric spaces

A code is a monotone family of compact sets indexed by sequences of
natural numbers. Countably many codes may be merged using finite
unions. Clipping each of a sequence of compact sets to a shrinking
ball about a centre and adjoining the centre gives a further code.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace CompactCodes

open Metric Filter

/-- A monotone family of compact subsets. -/
structure Code (X : Type) [MetricSpace X] where
  /-- Evaluation at a sequence of naturals. -/
  value : (ℕ → ℕ) → Set X
  monotone : Monotone value
  compact : ∀ f, IsCompact (value f)

variable {X I : Type} [MetricSpace X]

theorem exists_combine [Countable I] (C : I → Code X) :
    ∃ D : Code X, ∀ i f, ∃ g, (C i).value f ⊆ D.value g := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  let V (f : ℕ → ℕ) := ⋃ i ∈ e ⁻¹' Iic (f 0), (C i).value f
  refine ⟨⟨V, ?_, ?_⟩, ?_⟩
  · intro f g h
    exact iUnion₂_mono' fun i hi ↦ ⟨i, le_trans hi (h 0), (C i).monotone h⟩
  · intro f
    exact ((finite_Iic (f 0)).preimage he.injOn).isCompact_biUnion fun i _ ↦ (C i).compact f
  intro i f
  let g (n : ℕ) := max (f n) (e i)
  exact ⟨g, fun z h ↦ mem_iUnion₂.mpr
    ⟨i, le_max_right (f 0) (e i), (C i).monotone (show f ≤ g from fun n ↦ le_max_left _ _) h⟩⟩

/-- Merge countably many codes into one that covers all their values. -/
def combine [Countable I] (C : I → Code X) : Code X := (exists_combine C).choose

theorem subset_combine [Countable I] (C : I → Code X) (i : I) (f : ℕ → ℕ) :
    ∃ g, (C i).value f ⊆ (combine C).value g := (exists_combine C).choose_spec i f

/-- A sequence of positive radii shrinking to zero. -/
def radius (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

theorem radius_pos (n : ℕ) : 0 < radius n := by unfold radius; positivity

/-- Add the centre to the union of the clipped sets. -/
def assemble (x : X) (K : ℕ → Set X) :=
  insert x (⋃ n, K n ∩ closedBall x (radius n))

theorem assemble_mono (x : X) {K L : ℕ → Set X} (h : ∀ n, K n ⊆ L n) :
    assemble x K ⊆ assemble x L :=
  insert_subset_insert (iUnion_mono fun n ↦ inter_subset_inter_left _ (h n))

theorem compact_assemble (x : X) {K : ℕ → Set X} (h : ∀ n, IsCompact (K n)) :
    IsCompact (assemble x K) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_insert _ _))
  obtain ⟨ε, hp, he⟩ := Metric.isOpen_iff.mp (ho i) x hi
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hp)
  have hk := (finite_Iio N).isCompact_biUnion fun n _ ↦ (h n).inter_right
    (isClosed_closedBall (x := x) (ε := radius n))
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho (by
    intro y hy
    obtain ⟨n, -, hn⟩ := mem_iUnion₂.mp hy
    exact hc (Or.inr (mem_iUnion.mpr ⟨n, hn⟩)))
  refine ⟨insert i s, ?_⟩
  rintro y (rfl | hy)
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  rcases lt_or_ge n N with hl | hl
  · obtain ⟨j, hj, hU⟩ := mem_iUnion₂.mp (hs (mem_iUnion₂.mpr ⟨n, hl, hn⟩))
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hU⟩
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _,
    he (mem_ball.mpr ((mem_closedBall.mp hn.2).trans_lt (hN n hl)))⟩

/-- Use the rows of a two-dimensional array to choose compact sets independently. -/
def centres (C : Code X) (x : X) : Code X where
  value f := assemble x (fun n ↦ C.value (fun j ↦ f (Nat.pair n j)))
  monotone _ _ h := assemble_mono x fun _ ↦ C.monotone fun _ ↦ h _
  compact _ := compact_assemble x fun _ ↦ C.compact _

theorem subset_centres (C : Code X) (x : X) (f : ℕ → ℕ → ℕ) :
    ∃ g, assemble x (fun n ↦ C.value (f n)) ⊆ (centres C x).value g := by
  refine ⟨fun i ↦ f i.unpair.1 i.unpair.2, ?_⟩
  simp [centres]

end CompactCodes

end TopologyByExample.Cardinals.Standard
