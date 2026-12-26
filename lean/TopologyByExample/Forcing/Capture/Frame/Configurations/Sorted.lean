/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.TupleTests

/-!
# Canonical tuples for finite supports

List each finite support in increasing lexicographic order. Two such
tuples of the same length and with the same range agree in every position.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S m t u i j x : ZFSet.{u}}

/-- A strictly increasing tuple. -/
def Sorted (m t : ZFSet.{u}) : Prop :=
  Distinct m t ∧ ∀ j ∈ m, ∀ i ∈ j, Before (apply t i) (apply t j)

/-- Increasing order is expressed by first-order conditions. -/
theorem def_sorted : Definable2 V Sorted := by
  unfold Sorted Before
  zfdef [definable_distinct, def_same, def_app, app_mem]

/-- A tuple with exactly the prescribed entries and in increasing order. -/
def Lists (V : Set ZFSet.{u}) [TransitiveModel V] (X m t : ZFSet.{u}) (H : Set ZFSet.{u}) :
    Prop := t ∈ tuples V X m ∧ Sorted m t ∧ ∀ x, x ∈ H ↔ ∃ i ∈ m, apply t i = x

/-- The empty tuple lists the empty set. -/
theorem lists_empty (hx : X ∈ V) : Lists V X ∅ ∅ ∅ := by
  have ht := (mem_tuples hx (zfNat_mem_omega 0)).mpr
    (tuple_func (f := fun i : Fin 0 ↦ Fin.elim0 i) (fun i ↦ Fin.elim0 i))
  refine ⟨ht, ⟨fun _ he ↦ (ZFSet.notMem_empty _ he).elim,
    fun _ he ↦ (ZFSet.notMem_empty _ he).elim⟩, fun _ ↦ ?_⟩
  simp

/-- Append a new largest element to a list of its predecessors. -/
theorem Lists.append {H : Set ZFSet.{u}} (h : Lists V X m t (H \ {x}))
    (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hs : x ∈ X) (he : x ∈ H)
    (hmax : ∀ y ∈ H, Le X y x) : Lists V X (more m) (CaptureTraces.append m t x) H := by
  have ht := (mem_tuples hx hm).mp h.1
  have hv {i} (hi : i ∈ m) : apply t i ∈ H ∧ apply t i ≠ x :=
    (h.2.2 _).mpr ⟨_, hi, rfl⟩
  have hr : Same m t (CaptureTraces.append m t x) := fun _ hi ↦ (old_append ht hs hi).symm
  refine ⟨(mem_tuples hx (ZFSet.omega_succ hm)).mpr (append_func ht hs),
    ⟨distinct_more (hr.distinct h.2.1.1) (fun _ hi ↦ ?_), fun j hj i hi ↦ ?_⟩, fun y ↦ ?_⟩
  · rw [last_append ht hs, old_append ht hs hi]
    exact (hv hi).2.symm
  · rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
    · rw [last_append ht hs, old_append ht hs hi]
      exact (hmax _ (hv hi).1).2.2
    have hi' := (isOrdinal_omega.mem hm).isTransitive.mem_trans hi hj
    rw [old_append ht hs hi', old_append ht hs hj]
    exact h.2.1.2 _ hj _ hi
  constructor
  · intro hy
    by_cases hxy : y = x
    · exact ⟨_, ZFSet.mem_insert _ _, (last_append ht hs).trans hxy.symm⟩
    obtain ⟨i, hi, hi'⟩ := (h.2.2 _).mp ⟨hy, hxy⟩
    exact ⟨_, old_index _ hi, (old_append ht hs hi).trans hi'⟩
  rintro ⟨i, hi, rfl⟩
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  · rwa [last_append ht hs]
  rw [old_append ht hs hi]
  exact (hv hi).1

/-- Every finite set of vertices can be listed in increasing order. -/
theorem lists_exists (hx : X ∈ V) (hr : X ⊆ omegaFunsIn V)
    {H : Set ZFSet.{u}} (hf : H.Finite) (hs : ∀ x ∈ H, x ∈ X) :
    ∃ m ∈ ZFSet.omega.{u}, ∃ t, Lists V X m t H := by
  suffices ∀ n, H.ncard ≤ n → ∃ m ∈ ZFSet.omega.{u}, ∃ t, Lists V X m t H from
    this _ le_rfl
  intro n
  induction n generalizing H with
  | zero =>
    intro h
    obtain rfl := (Set.ncard_eq_zero hf).mp (Nat.eq_zero_of_le_zero h)
    exact ⟨_, ZFSet.omega_zero, _, lists_empty hx⟩
  | succ n ih =>
    intro h
    rcases H.eq_empty_or_nonempty with rfl | hne
    · exact ⟨_, ZFSet.omega_zero, _, lists_empty hx⟩
    obtain ⟨x, he, hmax⟩ := greatest hr H hf hne hs
    have hlt : (H \ {x}).ncard ≤ n := by
      rw [Set.ncard_sdiff_singleton_of_mem he]
      omega
    obtain ⟨m, hm, t, ht⟩ := ih hf.sdiff (fun _ h ↦ hs _ h.1) hlt
    exact ⟨_, ZFSet.omega_succ hm, _, ht.append hx hm (hs _ he) he hmax⟩

/-- An element not in any earlier position is at least the current element. -/
theorem Sorted.before (h : Sorted m t) (hm : m ∈ ZFSet.omega)
    (hi : i ∈ m) (hj : j ∈ m) (hne : ∀ k ∈ i, apply t k ≠ apply t j) :
    Before (apply t i) (apply t j) := by
  have ho := isOrdinal_omega.mem hm
  rcases (ho.mem hi).mem_trichotomous (ho.mem hj) with hlt | rfl | hlt
  · exact h.2 _ hj _ hlt
  · exact Before.refl _
  exact (hne _ hlt rfl).elim

/-- Strictly increasing lists of the same set are unique. -/
theorem Lists.unique {H : Set ZFSet.{u}} (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (h : Lists V X m t H) (h' : Lists V X m u H) : t = u := by
  refine func_ext ((mem_tuples hx hm).mp h.1) ((mem_tuples hx hm).mp h'.1) fun i hi ↦ ?_
  induction i using ZFSet.inductionOn with
  | _ i ih =>
    have hk {k} (he : k ∈ i) := (isOrdinal_omega.mem hm).isTransitive.mem_trans he hi
    obtain ⟨j, hj, hj'⟩ := (h.2.2 _).mp ((h'.2.2 _).mpr ⟨_, hi, rfl⟩)
    obtain ⟨l, hl, hl'⟩ := (h'.2.2 _).mp ((h.2.2 _).mpr ⟨_, hi, rfl⟩)
    refine Before.antisymm ?_ ?_
    · rw [← hj']
      refine h.2.1.before hm hi hj fun k he hke ↦ ?_
      have eq := h'.2.1.1 k (hk he) i hi ((ih k he (hk he)).symm.trans (hke.trans hj'))
      exact ZFSet.mem_irrefl _ (eq ▸ he)
    rw [← hl']
    refine h'.2.1.before hm hi hl fun k he hke ↦ ?_
    have eq := h.2.1.1 k (hk he) i hi ((ih k he (hk he)).trans (hke.trans hl'))
    exact ZFSet.mem_irrefl _ (eq ▸ he)

end TopologyByExample.Forcing.CaptureFrame
