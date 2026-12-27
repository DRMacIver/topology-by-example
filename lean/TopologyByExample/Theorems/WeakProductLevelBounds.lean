/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductCoverLevels
public import Mathlib.Topology.LocallyFinite

/-!
# Preserving bounds on the size and order of refinements

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Covers

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable {U : Set (Set (Space b))} {F : Finset I}
variable (s : ∀ F, Step b U F)

theorem level_countable (h : ∀ F, Countable (s F).J) (n : ℕ) (F : Finset I) :
    Countable (level s n F).J := by
  induction n generalizing F with
  | zero => exact h F
  | succ n ih =>
    let := h F
    change Countable (Σ j : (s F).J, (level s n ((s F).next j)).J)
    exact inferInstance

theorem level_point_countable (x : Space b)
    (h : ∀ F, {i | x ∈ (s F).part i}.Countable) (n : ℕ) (F : Finset I) :
    {i | x ∈ (level s n F).sets i}.Countable := by
  induction n generalizing F with
  | zero => exact (h F).mono fun i hi ↦ hi.1
  | succ n ih =>
    refine ((h F).biUnion fun j _ ↦ (ih ((s F).next j)).image
      (Sigma.mk (β := fun i ↦ (level s n ((s F).next i)).J) j)).mono ?_
    rintro ⟨j, k⟩ ⟨⟨hj, _⟩, hk⟩
    exact mem_iUnion₂.mpr ⟨j, hj, k, hk, rfl⟩

theorem level_point_finite (x : Space b)
    (h : ∀ F, {i | x ∈ (s F).part i}.Finite) (n : ℕ) (F : Finset I) :
    {i | x ∈ (level s n F).sets i}.Finite := by
  induction n generalizing F with
  | zero => exact (h F).subset fun i hi ↦ hi.1
  | succ n ih =>
    refine ((h F).biUnion fun j _ ↦ (ih ((s F).next j)).image
      (Sigma.mk (β := fun i ↦ (level s n ((s F).next i)).J) j)).subset ?_
    rintro ⟨j, k⟩ ⟨⟨hj, _⟩, hk⟩
    exact mem_iUnion₂.mpr ⟨j, hj, k, hk, rfl⟩

theorem level_locally_finite (h : ∀ F, LocallyFinite (s F).part) (n : ℕ) (F : Finset I) :
    LocallyFinite (level s n F).sets := by
  induction n generalizing F with
  | zero => exact (h F).subset fun _ ↦ inter_subset_left
  | succ n ih =>
    intro x
    obtain ⟨V, hv, hf⟩ := h F x
    choose W hw ht using fun j ↦ ih ((s F).next j) x
    let J := {j | ((s F).part j ∩ V).Nonempty}
    refine ⟨V ∩ ⋂ j ∈ J, W j, inter_mem hv ((biInter_mem hf).mpr fun j _ ↦ hw j), ?_⟩
    refine (hf.biUnion fun j _ ↦ (ht j).image
      (Sigma.mk (β := fun i ↦ (level s n ((s F).next i)).J) j)).subset ?_
    rintro ⟨j, k⟩ ⟨y, ⟨⟨hj, _⟩, hk⟩, hy, hy'⟩
    have hm : j ∈ J := ⟨y, hj, hy⟩
    exact mem_iUnion₂.mpr ⟨j, hm, k, ⟨y, hk, mem_iInter₂.mp hy' j hm⟩, rfl⟩

end Covers

end TopologyByExample.WeakProduct
