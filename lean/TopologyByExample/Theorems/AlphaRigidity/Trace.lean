/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Promises
public import TopologyByExample.Theorems.PseudoIntersectionCompactness
import all TopologyByExample.Theorems.AlphaProductsPlans

/-!
# Choosing traces with distinct Cantor limits

A set that cannot be added as a promise supplies an infinite trace. It
can be confined to any prescribed union of row tails and orthogonal to
all earlier promises. A fresh limit of the labels ensures almost
disjointness. The selection uses fewer than 𝔭 conditions on the points
of a countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.BranchPromises

open PsiPartitions CardinalCharacteristics

/-- All the row tails prescribed by a height function. -/
def tails (g : ℕ → ℕ) := {p : ℕ | g (Nat.unpair p).1 < (Nat.unpair p).2}

/-- Each row lies almost entirely in the tails. -/
theorem finite_below (g : ℕ → ℕ) (m : ℕ) : (row m \ tails g).Finite := by
  refine ((finite_Iic (g m)).image (Nat.pair m)).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, mem_Iic.mpr (by simpa only [tails, mem_ofPred, Nat.unpair_pair, not_lt] using hn), rfl⟩

variable {I : Type} {P : I → Set ℕ} {C : Set ℕ}

private theorem fresh_label (hi : #I < 𝔠) (v : I → Bits) {U : Set Bits}
    (ho : IsOpen U) (hu : U.Nonempty) : ∃ x ∈ U, x ∉ range v := by
  obtain ⟨y, hy⟩ := hu
  obtain ⟨_, ⟨z, k, rfl⟩, _, hs⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hy ho
  let f (x : Bits) (j : ℕ) := if j < k then z j else x (j - k)
  have hf (x : Bits) : f x ∈ U := hs (PiNat.mem_cylinder_iff.mpr fun i hi ↦ ite_eq_left hi)
  have he : Injective f := by
    intro x y h
    funext i
    simpa [f] using congrFun h (i + k)
  by_contra hn
  have h (x : Bits) : ∃ i, v i = f x := by
    by_contra h'
    exact hn ⟨f x, hf x, h'⟩
  choose a ha using h
  have ha' : Injective a := fun x y e ↦ he ((ha x).symm.trans ((congrArg v e).trans (ha y)))
  exact ((mk_le_of_injective ha').trans_lt hi).ne
    (by simpa only [mk_univ] using cardinality_fullTree)

/-- The requirements on a new trace, beyond being contained in a chosen
target set. The fresh limit takes care of almost disjointness. -/
structure NewTrace (P : I → Set ℕ) (v : I → Bits) (g : ℕ → ℕ) (C : Set ℕ)
    (x : Bits) (A : Set ℕ) : Prop where
  /-- The new limit of labels was not previously used. -/
  fresh : x ∉ range v
  /-- This trace witnesses the failure of a proposed amalgamation. -/
  below : A ⊆ tails g
  /-- The trace is infinite. -/
  infinite : A.Infinite
  /-- No vertical row captures infinitely many of its points. -/
  rows : ∀ m, (row m ∩ A).Finite
  /-- Convergence of labels on the trace. -/
  limit : ∀ U, IsOpen U → x ∈ U → (A \ label ⁻¹' U).Finite
  /-- The new promise and trace are orthogonal. -/
  current : (C ∩ A).Finite
  /-- Previous promises and the new trace are orthogonal. -/
  previous : ∀ i, (P i ∩ A).Finite

private theorem point_in_target (hr : Rich P C) (g : ℕ → ℕ) {T : Set ℕ}
    {U : Set Bits} (ho : IsOpen U) {x : Bits} (hx : x ∈ U) {J : Finset I} {k : ℕ}
    (hf : ∀ m ≥ k, (residual P T U J m).Finite) (H : Finset I) (n : ℕ) :
    ∃ p ∈ (T ∩ tails g) \ C, p ∉ block P H ∧ n ≤ (Nat.unpair p).1 ∧
      label p ∈ PiNat.cylinder x n := by
  classical
  obtain ⟨m, hm, hR⟩ := hr (U ∩ PiNat.cylinder x n)
    (ho.inter (PiNat.isOpen_cylinder _ x n)) ⟨x, hx, PiNat.self_mem_cylinder _ _⟩
    (J ∪ H) (max k n)
  obtain ⟨p, ⟨⟨hp, hu, hn⟩, hc⟩, hp'⟩ :=
    (hR.sdiff ((hf m (le_of_max_le_left hm)).union (finite_below g m))).nonempty
  have ht : p ∈ T := by
    by_contra h
    refine hp' (.inl ⟨⟨hp, hu⟩, fun h' ↦ ?_⟩)
    obtain ⟨j, hj, hz⟩ := mem_iUnion₂.mp (h'.resolve_left h)
    exact hc (.inr (mem_iUnion₂.mpr ⟨j, Finset.mem_union_left _ hj, hz⟩))
  have hg : p ∈ tails g := by_contra fun h ↦ hp' (.inr ⟨hp, h⟩)
  refine ⟨p, ⟨⟨ht, hg⟩, fun h ↦ hc (.inl h)⟩, ?_, ?_, hn⟩
  · intro h
    obtain ⟨j, hj, hz⟩ := mem_iUnion₂.mp h
    exact hc (.inr (mem_iUnion₂.mpr ⟨j, Finset.mem_union_right _ hj, hz⟩))
  obtain ⟨j, rfl⟩ := hp
  rw [Nat.unpair_pair]
  exact le_of_max_le_right hm

/-- Choose a trace approaching a prescribed fresh label whenever an
open neighbourhood, with the old exclusions, forces the target on
all sufficiently late rows modulo finite sets. -/
theorem trace_at_label (hi : #I < pseudoIntersectionNumber) (hr : Rich P C)
    (v : I → Bits) (g : ℕ → ℕ) {T : Set ℕ} {U : Set Bits} (ho : IsOpen U)
    {x : Bits} (hx : x ∈ U) (hv : x ∉ range v) {J : Finset I} {k : ℕ}
    (hf : ∀ m ≥ k, (residual P T U J m).Finite) :
    ∃ A, A ⊆ T ∧ NewTrace P v g C x A := by
  classical
  let Z := (T ∩ tails g) \ C
  let R : I ⊕ ℕ → Z → Prop := Sum.elim (fun i p ↦ p.val ∉ P i)
    (fun n p ↦ n ≤ (Nat.unpair p.val).1 ∧ label p.val ∈ PiNat.cylinder x n)
  have test (F : Finset (I ⊕ ℕ)) : ∃ p : Z, ∀ i ∈ F, R i p := by
    obtain ⟨p, hp, hP, hn, hL⟩ :=
      point_in_target hr g ho hx hf F.toLeft (F.toRight.sup id)
    refine ⟨⟨p, hp⟩, ?_⟩
    rintro (i|n) hi'
    · exact fun hz ↦ hP (mem_iUnion₂.mpr ⟨i, Finset.mem_toLeft.mpr hi', hz⟩)
    have h : n ≤ F.toRight.sup id := Finset.le_sup (f := id) (Finset.mem_toRight.mpr hi')
    exact ⟨h.trans hn, PiNat.cylinder_anti x h hL⟩
  obtain ⟨u, hu⟩ := exists_eventually_of_lt_pseudoIntersectionNumber
    (PowerMatrices.add_countable hi) R test
  let f (n) := (u n).val
  have hu' (m : ℕ) : ∀ᶠ n in atTop,
      m ≤ (Nat.unpair (f n)).1 ∧ label (f n) ∈ PiNat.cylinder x m := hu (.inr m)
  have ht : Tendsto (label ∘ f) atTop (𝓝 x) := by
    refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [hu' (j + 1)] with n hn
    exact (PiNat.mem_cylinder_iff.mp hn.2 j (Nat.lt_succ_self j)).symm
  have bound (S : Set ℕ) (h : ∀ᶠ n in atTop, f n ∉ S) : (S ∩ range f).Finite := by
    obtain ⟨N, hN⟩ := eventually_atTop.mp h
    apply ((finite_Iio N).image f).subset
    rintro _ ⟨hz, n, rfl⟩
    exact ⟨n, show n < N from lt_of_not_ge fun hn ↦ hN n hn hz, rfl⟩
  have rows (m : ℕ) : (row m ∩ range f).Finite := by
    apply bound
    filter_upwards [hu' (m + 1)] with n hn
    rintro ⟨j, hj⟩
    have hm := hn.1
    rw [← hj, Nat.unpair_pair] at hm
    exact Nat.lt_irrefl m hm
  refine ⟨range f, range_subset_iff.mpr fun n ↦ (u n).property.1.1, hv,
    range_subset_iff.mpr fun n ↦ (u n).property.1.2, ?_, rows, ?_,
    bound C (.of_forall fun n ↦ (u n).property.2), fun i ↦ bound _ (hu (.inl i))⟩
  · intro ha
    obtain ⟨n, hn⟩ := (ha.eventually_all.mpr
      fun p _ ↦ hu' ((Nat.unpair p).1 + 1)).exists
    exact Nat.lt_irrefl _ (hn (f n) (mem_range_self n)).1
  intro V hV hz
  have he : ∀ᶠ n in atTop, f n ∉ (label ⁻¹' V)ᶜ :=
    (ht.eventually (hV.mem_nhds hz)).mono fun _ h ↦ not_not.mpr h
  exact (bound _ he).subset fun _ h ↦ ⟨h.2, h.1⟩

/-- Choose a trace inside any set whose addition as a promise would
violate the invariant. -/
theorem exists_new_trace (hi : #I < pseudoIntersectionNumber) (hr : Rich P C)
    (v : I → Bits) (g : ℕ → ℕ) {T : Set ℕ} (hT : ¬ Rich P T) :
    ∃ x A, A ⊆ T ∧ NewTrace P v g C x A := by
  unfold Rich at hT
  push Not at hT
  obtain ⟨U, ho, hu, J, k, hf⟩ := hT
  obtain ⟨x, hx, hv⟩ := fresh_label (hi.trans_le pseudoIntersectionNumber_le_continuum) v ho hu
  exact ⟨x, trace_at_label hi hr v g ho hx hv hf⟩

/-- Without a further target constraint we can arrange any prescribed
label that has not already been used. -/
theorem exists_trace_with_request (hi : #I < pseudoIntersectionNumber) (hr : Rich P C)
    (v : I → Bits) (g : ℕ → ℕ) (y : Bits) :
    ∃ x A, NewTrace P v g C x A ∧ (y ∉ range v → x = y) := by
  obtain ⟨x, hv, hy⟩ : ∃ x ∉ range v, y ∉ range v → x = y := by
    by_cases h : y ∈ range v
    · obtain ⟨x, _, hx⟩ := fresh_label (hi.trans_le pseudoIntersectionNumber_le_continuum)
        v isOpen_univ univ_nonempty
      exact ⟨x, hx, fun h' ↦ (h' h).elim⟩
    exact ⟨y, h, fun _ ↦ rfl⟩
  obtain ⟨A, _, ha⟩ := trace_at_label hi hr v g (T := univ) isOpen_univ (mem_univ x)
    hv (J := ∅) (k := 0) (by simp [residual])
  exact ⟨x, A, ha, hy⟩

end TopologyByExample.Alpha.BranchPromises
