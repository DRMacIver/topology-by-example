/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.RestrictedNorm
public import TopologyByExample.Theorems.ConnectedCuts.Unions
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Norm tests on all unions of a disjoint family

If every union passes at least one restricted norm test, then one fixed
test works for all sufficiently late members of the family. This follows
by toggling one choice at a time inside a cylinder in Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open scoped Function

variable {A : ℕ → Set Coordinate}

theorem toggle_single (hA : Pairwise (Disjoint on A)) (c : ℕ → Bool) (n : ℕ) :
    assemble A c + assemble A (toggle {n} c) = mark (A n) := by
  funext x
  rw [Pi.add_apply, mark_apply]
  by_cases hn : x ∈ A n
  · rw [assemble_at hA hn, assemble_at hA hn, ite_eq_left hn]
    cases hc : c n <;> simp [toggle, hc]
  rw [ite_eq_right hn]
  by_cases h : ∃ i, x ∈ A i
  · obtain ⟨i, hi⟩ := h
    have hne : i ∉ ({n} : Finset ℕ) := fun he ↦ hn ((Finset.mem_singleton.mp he) ▸ hi)
    rw [assemble_at hA hi, assemble_at hA hi, toggle, ite_eq_right hne]
    exact ZModModule.add_self _
  · push Not at h
    rw [assemble_outside h, assemble_outside h, zero_add]

theorem norm_tail (hA : Pairwise (Disjoint on A))
    (h : ∀ J : Set ℕ, mark (⋃ i ∈ J, A i) ∈ covered) :
    ∃ W : Window, ∃ k, ∀ n ≥ k, W.record (mark (A n)) = 0 := by
  let U := fun W : Window ↦ {c | W.record (assemble A c) = 0}
  have hu : ⋃ W, U W = univ := eq_univ_of_forall fun c ↦
    mem_iUnion.mpr (h {i | c i = true})
  have hc : ∀ W, IsClosed (U W) := fun W ↦
    isClosed_eq (W.continuous_record.comp (assemble_continuous hA)) continuous_const
  obtain ⟨W, d, hd⟩ := nonempty_interior_of_iUnion_of_closed hc hu
  obtain ⟨_, ⟨c, k, rfl⟩, _, hs⟩ := (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool))
    |>.exists_subset_of_mem_open hd isOpen_interior
  have hz : ∀ b : ℕ → Bool, (∀ i < k, b i = c i) → W.record (assemble A b) = 0 :=
    fun _ hb ↦ (hs.trans interior_subset) (PiNat.mem_cylinder_iff.mpr hb)
  refine ⟨W, k, fun n hn ↦ ?_⟩
  have he : ∀ i < k, toggle {n} c i = c i := fun i hi ↦ ite_eq_right
    (show i ∉ ({n} : Finset ℕ) from fun h ↦ (hi.trans_le hn).ne (Finset.mem_singleton.mp h))
  rw [← toggle_single hA c, map_add, hz _ he, hz c (fun _ _ ↦ rfl), zero_add]

end TopologyByExample.ConnectedCuts.Boolean
