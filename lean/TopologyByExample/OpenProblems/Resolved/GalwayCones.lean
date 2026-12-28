/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.GalwayScale
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Opposite cone topologies on a scale

In both copies a basic neighbourhood fixes a finite prefix. Beyond
that prefix all the coordinates may increase in the parameter space,
or all may decrease in the space being parametrized. In either
direction the basic sets are clopen.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Galway.ScaleData

open Set Topology TopologicalSpace

variable {μ : Cardinal.{0}}

/-- A row with a choice of one of the two topologies. -/
structure Point (S : ScaleData μ) (up : Bool) where
  /-- The function determining this point of the scale. -/
  row : S.Row

variable {S : ScaleData μ} {up : Bool}

instance : Nonempty (Point S up) :=
  ⟨⟨⟨S.f (Classical.arbitrary _), mem_range_self _⟩⟩⟩

/-- Fix a prefix and impose a one-sided bound on the remaining coordinates. -/
def cone (x : Point S up) (n : ℕ) : Set (Point S up) :=
  {y | S.cut n y.row = S.cut n x.row ∧
    (if up then x.row.val ≤ y.row.val else y.row.val ≤ x.row.val)}

theorem cone_mem (x : Point S up) (n : ℕ) : x ∈ cone x n :=
  ⟨rfl, by split <;> exact le_rfl⟩

theorem cone_mono (x : Point S up) {m n : ℕ} (h : m ≤ n) :
    cone x n ⊆ cone x m :=
  fun _ hy ↦ ⟨S.cut_mono h hy.1, hy.2⟩

instance : TopologicalSpace (Point S up) where
  IsOpen U := ∀ x ∈ U, ∃ n, cone x n ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hU hV x h := by
    obtain ⟨n, hn⟩ := hU x h.1
    obtain ⟨m, hm⟩ := hV x h.2
    exact ⟨max n m, subset_inter ((cone_mono x (le_max_left _ _)).trans hn)
      ((cone_mono x (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion U hU x hx := by
    obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := hU V hv x hxv
    exact ⟨n, hn.trans (subset_sUnion_of_mem hv)⟩

theorem cone_open (x : Point S up) (n : ℕ) : IsOpen (cone x n) := by
  intro y hy
  refine ⟨n, fun z hz ↦ ⟨hz.1.trans hy.1, ?_⟩⟩
  cases up
  · exact le_trans (show z.row.val ≤ y.row.val from hz.2) hy.2
  · exact le_trans (show x.row.val ≤ y.row.val from hy.2) hz.2

theorem cone_basis {U : Set (Point S up)} (ho : IsOpen U) {x : Point S up} (hx : x ∈ U) :
    ∃ n, cone x n ⊆ U := ho x hx

theorem cone_at {x y : Point S up} {n : ℕ} (h : y ∈ cone x n) : y.row.val n = x.row.val n :=
  congrFun h.1 ⟨n, Nat.lt_succ_self n⟩

theorem cone_closed (x : Point S up) (n : ℕ) : IsClosed (cone x n) := by
  refine closure_subset_iff_isClosed.mp fun y hy ↦ ?_
  have hh (k : ℕ) := mem_closure_iff.mp hy _ (cone_open y k) (cone_mem y k)
  refine ⟨?_, ?_⟩
  · obtain ⟨z, hz, hz'⟩ := hh n
    exact hz.1.symm.trans hz'.1
  cases up
  · intro k
    obtain ⟨z, hz, hz'⟩ := hh k
    exact (cone_at hz).symm.le.trans ((show z.row.val ≤ x.row.val from hz'.2) k)
  · intro k
    obtain ⟨z, hz, hz'⟩ := hh k
    exact ((show x.row.val ≤ z.row.val from hz'.2) k).trans (cone_at hz).le

instance : T0Space (Point S up) := by
  refine (t0Space_iff_inseparable _).mpr ?_
  rintro ⟨x⟩ ⟨y⟩ h
  exact congrArg Point.mk (Subtype.ext (funext fun k ↦
    (cone_at ((h.mem_open_iff (cone_open ⟨x⟩ k)).mp (cone_mem _ _))).symm))

instance : ZeroDimensionalSpace (Point S up) := by
  refine zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h) ?_)
  intro x U hx hu
  obtain ⟨n, hn⟩ := cone_basis hu hx
  exact ⟨cone x n, ⟨cone_closed _ _, cone_open _ _⟩, cone_mem _ _, hn⟩

instance : T35Space (Point S up) := ⟨⟩

end TopologyByExample.OpenProblems.Resolved.Galway.ScaleData
