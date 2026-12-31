/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Sites
import Mathlib.Topology.Algebra.Group.Basic

/-!
# Placing sites along an open part of the axis

Countably many translates of a Luzin set meet every open interval
uncountably. Intersect with the chosen region to obtain the sites.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E U : Set ℝ}

/-- The Luzin condition means that every closed nowhere dense set
meets only countably many sites. -/
theorem thin_iff : Thin E ↔
    ∀ F : Set ℝ, IsClosed F → interior F = ∅ → (E ∩ F).Countable := by
  constructor
  · intro h F hf he
    let S : Set E := Subtype.val ⁻¹' F
    have hsub : closure (Subtype.val '' S) ⊆ F :=
      closure_minimal (image_preimage_subset _ _) hf
    refine ((h S).image Subtype.val).mono ?_
    rintro x ⟨hx, hx'⟩
    refine ⟨⟨x, hx⟩, ⟨hx', ?_⟩, rfl⟩
    intro hs
    have h' : x ∈ interior F := interior_mono hsub hs
    rw [he] at h'
    exact h'
  intro h S
  let F := closure (Subtype.val '' S)
  have hf := h (frontier F) isClosed_frontier (interior_frontier isClosed_closure)
  refine (hf.preimage Subtype.val_injective).mono ?_
  rintro x ⟨hx, hn⟩
  exact ⟨x.property, subset_closure (subset_closure (mem_image_of_mem _ hx)), hn⟩

/-- A set of sites concentrated on an open set, with uncountably
many sites in each of its nonempty open subsets. -/
structure Placed (E U : Set ℝ) : Prop where
  /-- The target region is open. -/
  isOpen : IsOpen U
  /-- All sites lie inside. -/
  sub : E ⊆ U
  /-- The region stays within the axis interval. -/
  bound : closure U ⊆ Icc (-1 : ℝ) 1
  /-- Nonempty open subsets meet uncountably many sites. -/
  many : ∀ V ⊆ U, IsOpen V → V.Nonempty → ¬(E ∩ V).Countable

/-- Place sites in a prescribed open set by a countable family of
translations of a single uncountable Luzin set. -/
theorem place (h : SetTheory.ExistsLuzinSet)
    (hu : IsOpen U) (hb : closure U ⊆ Icc (-1 : ℝ) 1) :
    ∃ E, Thin E ∧ Placed E U := by
  obtain ⟨L, hl, hl', -⟩ := thin_uncountable h
  let e (n) := Homeomorph.addRight (denseSeq ℝ n)
  let T := ⋃ n, e n '' L
  refine ⟨U ∩ T, thin_iff.mpr ?_, hu, inter_subset_left, hb, ?_⟩
  · intro F hf he
    have hcount (n : ℕ) : (L ∩ e n ⁻¹' F).Countable := by
      apply thin_iff.mp hl _ (hf.preimage (e n).continuous)
      rw [← (e n).preimage_interior, he, preimage_empty]
    refine (countable_iUnion (fun n ↦ (hcount n).image (e n))).mono ?_
    rintro y ⟨⟨-, hy⟩, hy'⟩
    obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨n, x, ⟨hx, hy'⟩, rfl⟩
  intro V hv ho hn hc
  apply hl'
  refine (countable_iUnion fun n ↦ hc.preimage (e n).injective).mono ?_
  intro x hx
  let g := Homeomorph.addLeft x
  obtain ⟨n, hn⟩ := (denseRange_denseSeq ℝ).exists_mem_open (ho.preimage g.continuous)
    (hn.preimage g.surjective)
  exact mem_iUnion.mpr ⟨n, ⟨hv hn, mem_iUnion.mpr ⟨n, x, hx, rfl⟩⟩, hn⟩

end TopologyByExample.LuzinResolution
