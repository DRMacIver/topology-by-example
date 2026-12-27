/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Lattice
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
public import TopologyByExample.Forcing.Capture.Signs.Small.PointwiseLists
public import TopologyByExample.Forcing.Capture.Signs.Small.Pool
public import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.Capture.Frame.Base.Finite
import TopologyByExample.Forcing.PPoint.Recursion

/-!
# Finite sets of positions closed under a bounded number of answers

A list of possible answers to a question indexed by a natural
number can be used to pose the next question. We choose increasing
finite sets of positions. Every answer one may get at a position
in such a set belongs to the next set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e i j k t : ZFSet.{u}}

omit [TransitiveModel V] in
theorem finite_slice (h : Slim V Y Nat.succ L) (n : ℕ) : (slice L n).Finite :=
  Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (h.bound n))

/-- The finite set of questions available at a stage. -/
def room (D : ZFSet.{u}) (n : ℕ) : Set ZFSet.{u} := {x | x ∈ apply D (zfNat n)}

/-- A sequence of increasing finite sets, each allowing one further step. -/
structure Contours (V : Set ZFSet.{u}) (L D : ZFSet.{u}) : Prop where
  mem : D ∈ V
  func : ZFSet.IsFunc ZFSet.omega (pool ZFSet.omega) D
  start : ∀ n, zfNat n ∈ room D n
  mono : Monotone (room D)
  step : ∀ n, ∀ i ∈ room D n, ∀ j ∈ ZFSet.omega, row L i j → j ∈ room D (n + 1)

omit [TransitiveModel V] in
theorem Contours.finite (h : Contours V L D) (n : ℕ) : (room D n).Finite :=
  (mem_pool.mp (apply_mem_codomain h.func (zfNat_mem_omega _))).1

omit [TransitiveModel V] in
theorem Contours.nat (h : Contours V L D) {n : ℕ} (hi : i ∈ room D n) :
    i ∈ ZFSet.omega :=
  (mem_pool.mp (apply_mem_codomain h.func (zfNat_mem_omega _))).2 hi

theorem contours (h : Slim V ZFSet.omega Nat.succ L) : ∃ D, Contours V L D := by
  let R i T Q := i ∈ Q ∧ ∀ j ∈ i, apply T j ⊆ Q ∧
    ∀ k ∈ apply T j, ∀ x ∈ ZFSet.omega, row L k x → x ∈ Q
  have hl := h.mem
  have hr : Definable3 V R := by unfold R row; zfdef [def_app, app_mem]
  have h0 : (∅ : ZFSet.{u}) ∈ pool ZFSet.omega := mem_pool.mpr
    ⟨Set.finite_empty.subset fun _ he ↦ (ZFSet.notMem_empty _ he).elim,
      fun _ he ↦ (ZFSet.notMem_empty _ he).elim⟩
  obtain ⟨D, hd, hf, hh⟩ := exists_recursion_of_definable omega_mem isOrdinal_omega
    (pool_mem omega_mem) h0 hr
  have hex i (hi : i ∈ ZFSet.omega) : R i D (apply D i) := by
    have eQ Q : R i (restrict D i) Q ↔ R i D Q := by
      refine and_congr_right fun _ ↦ forall_congr' fun j ↦ forall_congr' fun hj ↦ ?_
      rw [apply_restrict (isFunction_of_isFunc hf)
        (by rw [dom_eq_of_isFunc hf]; exact isOrdinal_omega.isTransitive _ hi hj) hj]
    refine (eQ _).mp (hh i hi ?_)
    let U := ⋃ j ∈ {j | j ∈ i}, {k | k ∈ apply D j}
    have hu : U.Finite := (nat_finite hi).biUnion fun _ hj ↦
      (mem_pool.mp (apply_mem_codomain hf (isOrdinal_omega.isTransitive _ hi hj))).1
    have hb : U ⊆ {k | k ∈ ZFSet.omega} := by
      intro k hk
      obtain ⟨j, hj, hk⟩ := Set.mem_iUnion₂.mp hk
      exact (mem_pool.mp (apply_mem_codomain hf (isOrdinal_omega.isTransitive _ hi hj))).2 hk
    let A := ⋃ k ∈ U, {x | x ∈ ZFSet.omega ∧ row L k x}
    have ha : A.Finite := hu.biUnion fun k hk ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hb hk)
      exact (finite_slice h n).subset fun _ hx ↦ hx.2
    have hs : insert i (U ∪ A) ⊆ {k | k ∈ ZFSet.omega} := by
      rintro k (rfl | hk | hk)
      · exact hi
      · exact hb hk
      obtain ⟨_, _, hx⟩ := Set.mem_iUnion₂.mp hk
      exact hx.1
    have hfin := (hu.union ha).insert i
    obtain ⟨Q, _, hQ⟩ := finite_mem (V := V) hfin (fun _ hx ↦ trans omega_mem (hs hx))
    have hm : Q ∈ pool ZFSet.omega := mem_pool.mpr
      ⟨hfin.subset fun _ hx ↦ (hQ _).mp hx, fun _ hx ↦ hs ((hQ _).mp hx)⟩
    refine ⟨Q, hm, (eQ _).mpr ⟨(hQ _).mpr (.inl rfl), fun j hj ↦ ?_⟩⟩
    have hj' k (hk : k ∈ apply D j) : k ∈ U := Set.mem_iUnion₂.mpr ⟨_, hj, hk⟩
    exact ⟨fun _ hk ↦ (hQ _).mpr (.inr (.inl (hj' _ hk))),
      fun _ hk _ hx he ↦ (hQ _).mpr
        (.inr (.inr (Set.mem_iUnion₂.mpr ⟨_, hj' _ hk, hx, he⟩)))⟩
  refine ⟨_, hd, hf, fun _ ↦ (hex _ (zfNat_mem_omega _)).1,
    monotone_nat_of_le_succ fun n ↦ ?_, fun n ↦ ?_⟩
  · exact ((hex _ (zfNat_mem_omega (n + 1))).2 _ (ZFSet.mem_insert _ _)).1
  exact ((hex _ (zfNat_mem_omega (n + 1))).2 _ (ZFSet.mem_insert _ _)).2

end Origin

end TopologyByExample.Forcing.CaptureSmall
