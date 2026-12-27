/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Tactic.TypeStar

/-!
# Detecting open covers on a single factor

A directed family of continuous maps separating points of a compact
space detects any open cover. Otherwise a choice of points witnessing
failure in a common fibre for each map has a simultaneous witness by
compactness of the product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter


variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
variable {ι : Type*} [Nonempty ι] [SemilatticeSup ι]

/-- Projections to copies of `Y` with kernels decreasing to the diagonal. -/
structure System (f : ι → C(X, Y)) : Prop where
  onto : ∀ i, Surjective (f i)
  monotone : ∀ {i j}, i ≤ j → ∀ {x y}, f j x = f j y → f i x = f i y
  separates : ∀ {x y}, (∀ i, f i x = f i y) → x = y

namespace System

variable [CompactSpace X] [Nonempty X] [T2Space Y] {f : ι → C(X, Y)} (h : System f)

include h

/-- Every open cover contains every fibre of a sufficiently fine projection
in some member of the cover. -/
theorem small {α : Type*} (W : α → Set X) (hw : ∀ j, IsOpen (W j)) (hc : ⋃ j, W j = univ) :
    ∃ i, ∀ y, ∃ j, f i ⁻¹' {y} ⊆ W j := by
  by_contra! hn
  let S (i : ι) : Set (α → X) :=
    {z | (∀ j, z j ∉ W j) ∧ ∀ a b, f i (z a) = f i (z b)}
  have hs (i : ι) : IsClosed (S i) := by
    have h₁ : IsClosed {z : α → X | ∀ j, z j ∉ W j} := by
      simp only [ofPred_forall]
      exact isClosed_iInter fun j ↦ (hw j).isClosed_compl.preimage
        (show Continuous (fun z : α → X ↦ z j) from continuous_apply j)
    have h₂ : IsClosed {z : α → X | ∀ a b, f i (z a) = f i (z b)} := by
      simp only [ofPred_forall]
      exact isClosed_iInter fun a ↦ isClosed_iInter fun b ↦
        isClosed_eq ((f i).continuous.comp (continuous_apply a))
          ((f i).continuous.comp (continuous_apply b))
    exact h₁.inter h₂
  have he (i : ι) : (S i).Nonempty := by
    obtain ⟨y, hy⟩ := hn i
    choose z hz he using fun j ↦ not_subset.mp (hy j)
    exact ⟨z, he, fun a b ↦ (show f i (z a) = y from hz a).trans (hz b).symm⟩
  have hd : Directed (· ⊇ ·) S := fun i j ↦ ⟨i ⊔ j,
    fun _ hz ↦ ⟨hz.1, fun a b ↦ h.monotone le_sup_left (hz.2 a b)⟩,
    fun _ hz ↦ ⟨hz.1, fun a b ↦ h.monotone le_sup_right (hz.2 a b)⟩⟩
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed S hd he
    (fun i ↦ (hs i).isCompact) hs
  rw [mem_iInter] at hz
  obtain ⟨i⟩ := ‹Nonempty ι›
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨a, _⟩ := mem_iUnion.mp (show x ∈ ⋃ j, W j by rw [hc]; trivial)
  obtain ⟨b, hb⟩ := mem_iUnion.mp (show z a ∈ ⋃ j, W j by rw [hc]; trivial)
  exact (hz i).1 b ((h.separates (fun k ↦ (hz k).2 a b)) ▸ hb)

/-- Pullback refinement of a given open cover from an open cover of `Y`. -/
theorem refine {α : Type*} (W : α → Set X) (hw : ∀ j, IsOpen (W j)) (hc : ⋃ j, W j = univ) :
    ∃ i, ∃ V : α → Set Y, (∀ j, IsOpen (V j)) ∧ (⋃ j, V j = univ) ∧
      ∀ j, f i ⁻¹' V j ⊆ W j := by
  obtain ⟨i, hi⟩ := h.small W hw hc
  refine ⟨i, fun j ↦ (f i '' (W j)ᶜ)ᶜ, fun j ↦
    ((f i).continuous.isClosedMap _ (hw j).isClosed_compl).isOpen_compl, ?_, ?_⟩
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨j, hj⟩ := hi y
    exact mem_iUnion.mpr ⟨j, fun ⟨x, hx, he⟩ ↦ hx (hj he)⟩
  · exact fun j x hx ↦ by_contra fun he ↦ hx ⟨x, he, rfl⟩

end System

end TopologyByExample.SnakeDg
