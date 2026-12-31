/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchingFence
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.FiniteCellularity
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.StarCovering

/-!
# The branching fence without its endpoint

Every point of the open fence has a finite neighbourhood. The isolated
edges form an infinite discrete dense set. Consecutive edges have a
common specialization, so all continuous real functions are constant.
No countable closed set contains any point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.BranchingFence

open Space

/-- Remove the endpoint from the branching fence. -/
abbrev OpenFence := {x : Space // x ≠ tip}

namespace OpenFence

/-- The isolated edges. -/
def e (n : ℕ) : OpenFence := ⟨edge n, by intro h; cases h⟩

/-- The vertices between consecutive edges. -/
def v (n : ℕ) (w : List ℝ) : OpenFence := ⟨vertex n w, by intro h; cases h⟩

theorem e_injective : Function.Injective e :=
  fun _ _ h ↦ edge.inj (congrArg Subtype.val h)

instance : Nontrivial OpenFence :=
  ⟨_, _, e_injective.ne Nat.zero_ne_one⟩

theorem isOpen_e (n : ℕ) : IsOpen ({e n} : Set OpenFence) := by
  have he : ({e n} : Set OpenFence) = Subtype.val ⁻¹' {edge n} := by
    ext x
    exact Subtype.ext_iff
  exact he.symm ▸ (isOpen_edge n).preimage continuous_subtypeVal

instance : LocallyFiniteSpace OpenFence where
  out := by
    rintro ⟨x, hx⟩
    cases x with
    | edge n => exact ⟨_, (isOpen_e n).mem_nhds (mem_singleton _), finite_singleton _⟩
    | vertex n w =>
      exact ⟨_, ((isOpen_block n w).preimage continuous_subtypeVal).mem_nhds (mem_block n w),
        (finite_block n w).preimage Subtype.val_injective.injOn⟩
    | endpoint => exact (hx rfl).elim

theorem only_empty {F : Set OpenFence} (hc : F.Countable) (hf : IsClosed F) : F = ∅ := by
  obtain ⟨A, ha, he⟩ := isClosed_induced_iff.mp hf
  have hsub : A ⊆ insert tip (Subtype.val '' F) := by
    intro x hx
    by_cases ht : x = tip
    · exact Or.inl ht
    right
    refine ⟨⟨x, ht⟩, ?_, rfl⟩
    rw [← he]
    exact hx
  have hk := only_tip (((hc.image Subtype.val).insert tip).mono hsub) ha
  rw [← he]
  exact eq_empty_of_forall_notMem fun x h ↦ x.property (hk h)

theorem not_hasClosedPoint : ¬ HasClosedPoint OpenFence := by
  rintro ⟨x, hx⟩
  exact (singleton_nonempty x).ne_empty (only_empty (countable_singleton _) hx)

instance : PseudonormalSpace OpenFence where
  out _ _ hc hf _ _ := by
    rw [only_empty hc hf]
    exact SeparatedNhds.empty_left _

theorem left (n : ℕ) (w : List ℝ) : e n ⤳ v n w :=
  (subtype_specializes_iff _ _).mpr
    (specializes_vertex (show edge n ∈ block n w from Or.inl rfl))

theorem right (n : ℕ) (w : List ℝ) : e (n + 1) ⤳ v n w :=
  (subtype_specializes_iff _ _).mpr
    (specializes_vertex (show edge (n + 1) ∈ block n w from Or.inr rfl))

theorem dense : Dense (range e) := by
  rintro ⟨x, hx⟩
  cases x with
  | edge n => exact subset_closure (mem_range_self n)
  | vertex n w => exact (left n w).mem_closed isClosed_closure (subset_closure (mem_range_self n))
  | endpoint => exact (hx rfl).elim

theorem denseIsolatedPoints : DenseIsolatedPoints OpenFence :=
  dense.mono (range_subset_iff.mpr isOpen_e)

instance : StronglyConnectedSpace OpenFence where
  apply_eq_apply f x y := by
    have he (n : ℕ) : f (e n) = f (e 0) := by
      induction n with
      | zero => rfl
      | succ n ih =>
        exact ((right n []).map f.continuous).eq.trans
          (((left n []).map f.continuous).eq.symm.trans ih)
    have hc : IsClosed {z | f z = f (e 0)} := isClosed_eq f.continuous continuous_const
    have h (z : OpenFence) : f z = f (e 0) :=
      closure_minimal (range_subset_iff.mpr he) hc (dense z)
    exact (h x).trans (h y).symm

theorem not_countablyManyRegularOpenSets : ¬ CountablyManyRegularOpenSets OpenFence := by
  intro h
  apply CountablyManyRegularOpenSets.noCellularSequence (fun n ↦ {e n}) isOpen_e
    (fun n ↦ singleton_nonempty _)
  exact fun _ _ hne ↦ disjoint_singleton.mpr (e_injective.ne hne)

private def level : Space → ℕ
  | edge n | vertex n _ => n
  | endpoint => 0

private theorem le_level {n : ℕ} {w : List ℝ} {x : Space} (h : x ∈ block n w) :
    n ≤ level x := by
  cases x with
  | edge m =>
    rcases (show m = n ∨ m = n + 1 from h) with rfl | rfl
    · exact le_rfl
    exact Nat.le_succ _
  | vertex m u => exact le_of_eq h.1.symm
  | endpoint => exact False.elim h

/-- No finite family of blocks reaches the whole fence in one star. -/
theorem not_starCompact : ¬ StarCover.StarCompact OpenFence := by
  let U (p : ℕ × List ℝ) : Set OpenFence := Subtype.val ⁻¹' block p.1 p.2
  have ho : ∀ W ∈ range U, IsOpen W := by
    rintro _ ⟨p, rfl⟩
    exact (isOpen_block _ _).preimage continuous_subtypeVal
  have hu : ⋃₀ range U = univ := by
    apply eq_univ_of_forall
    rintro ⟨x, hx⟩
    cases x with
    | edge n =>
      exact mem_sUnion.mpr ⟨_, mem_range_self (n, []), show edge n ∈ block n [] from Or.inl rfl⟩
    | vertex n w => exact mem_sUnion.mpr ⟨_, mem_range_self (n, w), mem_block n w⟩
    | endpoint => exact (hx rfl).elim
  intro h
  obtain ⟨F, hs, hf, he⟩ := h (range U) ho hu
  have ht : (⋃₀ F).Finite := by
    apply Set.Finite.sUnion (show F.Finite from hf)
    intro W hw
    obtain ⟨p, rfl⟩ := hs hw
    exact (finite_block _ _).preimage Subtype.val_injective.injOn
  obtain ⟨m, hm⟩ := (ht.image (fun x ↦ level x.val)).bddAbove
  have hh : v (m + 1) [] ∈ StarCover.star (⋃₀ F) (range U) := he ▸ mem_univ _
  obtain ⟨W, ⟨⟨p, rfl⟩, x, hx, hx'⟩, hv⟩ := mem_sUnion.mp hh
  have hi : m + 1 = p.1 := hv.1
  exact (Nat.not_succ_le_self m) (hi.le.trans ((le_level hx').trans (hm ⟨x, hx, rfl⟩)))

end OpenFence

end TopologyByExample.BranchingFence
