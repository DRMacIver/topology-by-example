/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Distribution
public import TopologyByExample.Theorems.CellLike.Split
public import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Primitive classes and the product expansion

For a simplicial multiplication, a class is primitive when its value
on the product is the sum of the two coordinate values. For a product
of primitive classes the value distributes over complementary subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {X : SSet.{0}} {I : Type*} {n : ℕ}

/-- Additivity of a class with respect to a simplicial multiplication. -/
def Primitive (m : X ⊗ X ⟶ X) (a : H X) : Prop :=
  act m a = act (fst X X) a + act (snd X X) a

namespace Family

open Distribution

variable (U : Family X I) {s : Finset I} {u : Finset (Finset I)}

/-- Product family used to detect all terms. -/
abbrev mixed : Family (X ⊗ X) (Finset I × Finset I) :=
  (U.simple.pull (fst X X)).times (U.simple.pull (snd X X))

theorem mixed_val (z : Finset I × Finset I) :
    U.mixed.val z = act (fst X X) (U.simple.val z.1) * act (snd X X) (U.simple.val z.2) := rfl

theorem mixed_deg (z : Finset I × Finset I) :
    U.mixed.deg z = U.simple.deg z.1 + U.simple.deg z.2 := rfl

theorem mixed_basis (hf : U.LocallyFinite) (hb : U.simple.Basis) : U.mixed.Basis :=
  (joint_product _ _).basis hb hb hf.simple

variable [DecidableEq I]

theorem term_deg {z : Finset I × Finset I} (h : z ∈ terms s) :
    U.mixed.deg z = U.simple.deg s := by
  obtain ⟨hz, he⟩ := mem_terms.mp h
  rw [mixed_deg, he, add_comm]
  exact sum_sdiff hz

theorem expand_deg (hu : U.simple.At n u) : U.mixed.At n (expand u) := by
  intro z hz
  obtain ⟨s, hs, h⟩ := mem_biUnion.mp hz
  exact (U.term_deg h).trans (hu _ hs)

theorem axes_deg (hu : U.simple.At n u) : U.mixed.At n (axes u) := by
  intro z hz
  rw [mixed_deg]
  rcases mem_symmDiff.mp hz with h | h
  · obtain ⟨s, hs, rfl⟩ := mem_map.mp h.1
    change U.simple.deg s + U.simple.deg ∅ = _
    rw [U.simple_deg_empty, add_zero, hu _ hs]
  · obtain ⟨s, hs, rfl⟩ := mem_map.mp h.1
    change U.simple.deg ∅ + U.simple.deg s = _
    rw [U.simple_deg_empty, zero_add, hu _ hs]

theorem term_total (m : X ⊗ X ⟶ X) (h : ∀ i, Primitive m (U.val i)) (s : Finset I) :
    U.mixed.total (terms s) = act m (U.simple.val s) := by
  have he (f : X ⊗ X ⟶ X) (t : Finset I) :
      act f (U.simple.val t) = ∏ i ∈ t, act f (U.val i) := map_prod (actAlg f) U.val t
  rw [he, total, terms, sum_map]
  simp_rw [show ∀ i, act m (U.val i) = _ from h]
  rw [Finset.prod_add]
  refine sum_congr rfl fun t _ ↦ ?_
  rw [mixed_val, show Distribution.pair s t = (t, s \ t) from rfl]
  dsimp only
  rw [he, he]

theorem expand_total (m : X ⊗ X ⟶ X) (h : ∀ i, Primitive m (U.val i)) (u : Finset (Finset I)) :
    U.mixed.total (expand u) = act m (U.simple.total u) := by
  rw [total, expand, sum_biUnion (fun _ _ _ _ e ↦ Distribution.disjoint e), total, map_sum]
  exact sum_congr rfl fun s _ ↦ U.term_total m h s

theorem axes_total (u : Finset (Finset I)) :
    U.mixed.total (axes u) =
      act (fst X X) (U.simple.total u) + act (snd X X) (U.simple.total u) := by
  rw [axes, total_add, total, total, total, sum_map, sum_map, map_sum, map_sum]
  refine congrArg₂ (· + ·) ?_ ?_
  · refine sum_congr rfl fun s _ ↦ ?_
    rw [mixed_val, show horizontal I s = (s, ∅) from rfl]
    dsimp only
    rw [U.simple_val_empty, act_one, mul_one]
  · refine sum_congr rfl fun s _ ↦ ?_
    rw [mixed_val, show vertical I s = (∅, s) from rfl]
    dsimp only
    rw [U.simple_val_empty, act_one, one_mul]

end Family

end TopologyByExample.CellLike
