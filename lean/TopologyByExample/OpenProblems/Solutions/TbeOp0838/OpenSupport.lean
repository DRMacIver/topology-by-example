/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# Countably many coordinates detecting open sets up to closure

At each step project the open set onto the coordinates retained so far. Pick a
countable dense subset of that projection, lift its members, and adjoin finite
supports for open boxes about the lifts. The union of the resulting coordinate
sets detects membership up to closure.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

variable {J A : Type} [TopologicalSpace A] [SecondCountableTopology A]

/-- Enlarge a countable set of coordinates, keeping enough boxes in the open set
to meet every finitely specified open condition on the old coordinates that it meets. -/
private theorem enlarge_open {O : Set (J → A)} (ho : IsOpen O)
    (D : Set J) (hd : D.Countable) :
    ∃ B : Set J, B.Countable ∧ D ⊆ B ∧
      ∀ (y : J → A), y ∈ O → ∀ (F : Finset J) (u : J → Set A),
        (∀ j ∈ F, j ∈ D → IsOpen (u j) ∧ y j ∈ u j) →
        ∃ z : J → A, (∀ j ∈ F, j ∈ D → z j ∈ u j) ∧
          ∀ v, EqOn v z B → v ∈ O := by
  classical
  have := hd.to_subtype
  let π : (J → A) → D → A := fun z j ↦ z j
  obtain ⟨E, he, hE, he'⟩ := exists_countable_dense_subset (π '' O)
  have := he.to_subtype
  choose z hz hπ using fun e : E ↦ hE e.property
  choose G V hV hG using fun e : E ↦ isOpen_pi_iff.mp ho _ (hz e)
  refine ⟨D ∪ ⋃ e : E, (G e : Set J),
    hd.union (countable_iUnion fun e ↦ (G e).finite_toSet.countable),
    subset_union_left, ?_⟩
  intro y hy F u hu
  let H : Set D := {j | j.val ∈ F}
  have hh : H.Finite := F.finite_toSet.preimage Subtype.val_injective.injOn
  have hopen : IsOpen (H.pi fun j ↦ u j.val) :=
    isOpen_set_pi hh fun j hj ↦ (hu j hj j.property).1
  have hy' : π y ∈ H.pi (fun j ↦ u j.val) :=
    fun j hj ↦ (hu j hj j.property).2
  obtain ⟨f, hf, hfe⟩ := mem_closure_iff.mp
    (he' (mem_image_of_mem π hy)) _ hopen hy'
  let e : E := ⟨f, hfe⟩
  refine ⟨z e, ?_, fun v hv ↦ hG e ?_⟩
  · intro j hj hD
    have h : π (z e) ∈ H.pi (fun j ↦ u j.val) := (hπ e).symm ▸ hf
    exact h ⟨j, hD⟩ hj
  · intro j hj
    rw [hv (Or.inr (mem_iUnion.mpr ⟨e, hj⟩))]
    exact (hV e j hj).2

/-- Agreement with a point of an open set on a suitable countable set of
coordinates puts the other point in the closure. -/
theorem support_open {O : Set (J → A)} (ho : IsOpen O) :
    ∃ D : Set J, D.Countable ∧ ∀ y ∈ O, ∀ z, EqOn z y D → z ∈ closure O := by
  classical
  let C := {D : Set J // D.Countable}
  choose B hc he hb using fun s : C ↦ enlarge_open ho s s.property
  let s : ℕ → C := Nat.rec ⟨∅, countable_empty⟩ fun _ a ↦ ⟨B a, hc a⟩
  let F : ℕ → Set J := fun n ↦ (s n).val
  have hmono : Monotone F := monotone_nat_of_le_succ fun n ↦ he (s n)
  let D := ⋃ n, F n
  refine ⟨D, countable_iUnion fun n ↦ (s n).property, ?_⟩
  intro y hy z hzy
  rw [mem_closure_iff]
  intro W hw hz
  obtain ⟨G, u, hu, hG⟩ := isOpen_pi_iff.mp hw z hz
  obtain ⟨n, hn⟩ := hmono.directed_le.exists_mem_subset_of_finset_subset_biUnion
    (s := G.filter (· ∈ D)) (fun j hj ↦ (Finset.mem_filter.mp hj).2)
  obtain ⟨v, hv, hv'⟩ := hb (s n) y hy G u (by
    intro j hj hd
    have hd' : j ∈ D := mem_iUnion.mpr ⟨n, hd⟩
    rw [← hzy hd']
    exact hu j hj)
  refine ⟨D.piecewise v z, hG ?_, hv' _ ?_⟩
  · intro j hj
    by_cases hd : j ∈ D
    · rw [piecewise_eq_of_mem _ _ _ hd]
      exact hv j hj (hn (Finset.mem_filter.mpr ⟨hj, hd⟩))
    rw [piecewise_eq_of_notMem _ _ _ hd]
    exact (hu j hj).2
  · intro j hj
    have h : j ∈ D := mem_iUnion.mpr ⟨n + 1, hj⟩
    exact piecewise_eq_of_mem _ _ _ h

end TopologyByExample.OpenProblems.Solutions.TbeOp0838
