/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductCombineNetworks
public import TopologyByExample.Theorems.WeakProductMonolithicity
public import TopologyByExample.Theorems.Consolidated.TbeOp0219
public import TopologyByExample.Theorems.SparseTwin062

/-!
# Closed discrete kernels for a prescribed family of subsets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Kernel

open Patrakeev
open Cardinal hiding univ

variable {X : Type}

/-- The part covered by the selected centres. -/
def covered (U : X → Set X) (D : Set X) : Set X := ⋃ d ∈ D, U d

/-- A request P asks for every x in P with P contained in its assigned neighbourhood. -/
def solves (U : X → Set X) (Y : Set X) (R : Set (Set X)) (D : Set X) : Prop :=
  ∀ P ∈ R, ∀ x ∈ Y, x ∈ P → P ⊆ U x → x ∈ covered U D

variable [TopologicalSpace X] {U : X → Set X} {Y : Set X}

/-- Solve all requests within a cardinal bound using a closed discrete selection. -/
def CanSolve (U : X → Set X) (κ : Cardinal.{0}) : Prop :=
  ∀ Y : Set X, IsClosed Y → ∀ R : Set (Set X), #R ≤ κ →
    ∃ D ⊆ Y, #D ≤ κ ∧ IsClosedDiscrete D ∧ solves U Y R D

omit [TopologicalSpace X] in
theorem covered_mono (U : X → Set X) : Monotone (covered U) :=
  fun _ _ h ↦ biUnion_subset_biUnion_left h

theorem open_covered (ho : ∀ x, IsOpen (U x)) (D : Set X) : IsOpen (covered U D) :=
  isOpen_biUnion fun _ _ ↦ ho _

theorem one_request [T1Space X] (U : X → Set X) (Y P : Set X) :
    ∃ D ⊆ Y, #D ≤ 1 ∧ IsClosedDiscrete D ∧ solves U Y {P} D := by
  by_cases h : ∃ x ∈ Y, x ∈ P ∧ P ⊆ U x
  · obtain ⟨y, hy, -, hs⟩ := h
    refine ⟨{y}, singleton_subset_iff.mpr hy, by simp, isClosedDiscrete_singleton y, ?_⟩
    rintro _ rfl x _ hx _
    exact mem_iUnion₂.mpr ⟨y, mem_singleton _, hs hx⟩
  refine ⟨∅, empty_subset _, by simp, isClosedDiscrete_empty, ?_⟩
  rintro _ rfl x hx hxp hs
  exact (h ⟨x, hx, hxp, hs⟩).elim

theorem vanDouwen_of_solve (h : ∀ κ : Cardinal.{0}, ℵ₀ ≤ κ → CanSolve U κ)
    (hu : ∀ x, x ∈ U x) : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ covered U D = univ := by
  obtain ⟨D, -, -, hd, hs⟩ := h (max #X ℵ₀) (le_max_right _ _) univ isClosed_univ
    (range fun x : X ↦ {x}) (mk_range_le.trans (le_max_left _ _))
  have hc := hd.isClosed_and_isDiscrete
  exact ⟨D, hc.1, hc.2, eq_univ_of_forall fun x ↦ hs {x} (mem_range_self x) x (mem_univ _)
    (mem_singleton _) (singleton_subset_iff.mpr (hu x))⟩

end Kernel

end TopologyByExample.WeakProduct
