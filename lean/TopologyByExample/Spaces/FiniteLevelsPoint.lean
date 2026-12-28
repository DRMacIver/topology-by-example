/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Data.Finset.Card

/-!
# Finite subsets of bounded size in a Cantor cube

We use the topology of pointwise convergence of membership functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

/-- A finite subset with lower and upper bounds on its cardinality.
For lower bound zero these are the spaces σₙ(D). -/
@[ext] structure Point (D : Type) (k n : ℕ) where
  /-- The underlying finite subset. -/
  val : Finset D
  /-- Its cardinality is at least the lower bound. -/
  lower : k ≤ val.card
  /-- Its cardinality is at most the upper bound. -/
  upper : val.card ≤ n

namespace Point

variable {D : Type} {k n : ℕ}

open Classical in
/-- The binary membership function of a finite subset. -/
def code (x : Point D k n) (i : D) : Bool := decide (i ∈ x.val)

@[simp] theorem code_true {x : Point D k n} {i : D} : x.code i = true ↔ i ∈ x.val := by
  simp [code]

instance : TopologicalSpace (Point D k n) := induced code inferInstance

theorem embedding : IsEmbedding (code (D := D) (k := k) (n := n)) := by
  refine ⟨⟨rfl⟩, fun x y he ↦ Point.ext ?_⟩
  exact Finset.ext fun i ↦ by rw [← code_true, he, code_true]

instance : T2Space (Point D k n) := embedding.t2Space

theorem bit (i : D) : Continuous fun x : Point D k n ↦ x.code i :=
  (continuous_apply _).comp embedding.continuous

/-- A finite list of bit tests suffices to stay in a given neighbourhood. -/
theorem control {W : Set (Point D k n)} {x : Point D k n} (h : W ∈ 𝓝 x) :
    ∃ F : Finset D, ∀ y : Point D k n, (∀ i ∈ F, i ∈ y.val ↔ i ∈ x.val) → y ∈ W := by
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨V, hv, rfl⟩ := embedding.isInducing.isOpen_iff.mp ho
  obtain ⟨F, O, hO, hs⟩ := isOpen_pi_iff.mp hv x.code hx
  refine ⟨F, fun y he ↦ hu (hs ?_)⟩
  intro i hi
  have eq : y.code i = x.code i := by simp [code, he i hi]
  rw [eq]
  exact (hO i hi).2

/-- The clopen star of a finite set. -/
def star (s : Finset D) : Set (Point D k n) := {x | s ⊆ x.val}

theorem clopen (s : Finset D) : IsClopen (star s : Set (Point D k n)) := by
  have he : (star s : Set (Point D k n)) =
      ⋂ i ∈ s, (fun x : Point D k n ↦ x.code i) ⁻¹' {true} := by
    ext x
    simp [star, Finset.subset_iff]
  rw [he]
  exact isClopen_biInter_finset fun i _ ↦
    (isClopen_discrete _).preimage (bit i)

end Point

end TopologyByExample.FiniteLevels
