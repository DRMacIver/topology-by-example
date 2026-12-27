/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Tuples
import Mathlib.Tactic.TypeStar

/-!
# Tuples whose individual regions have at most one conflict with each other tuple

Refine near each point by avoiding the finitely many retained closed regions
missing that point. A member of a new tuple can then meet at most one region of
any given retained tuple. This persists on passing to the refined tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X T ι κ : Type*} [TopologicalSpace X] [TopologicalSpace T] [Finite ι] [Finite κ]

/-- A small closed neighborhood meeting only closed regions containing its centre. -/
theorem fine_region [RegularSpace X] (D : ι → κ → Set X) (hc : ∀ i j, IsClosed (D i j))
    {x : X} {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, IsClosed V ∧ V ⊆ U ∧ ∀ i j, (V ∩ D i j).Nonempty → x ∈ D i j := by
  let W := ⋂ i, ⋂ j, {y | y ∈ D i j → x ∈ D i j}
  have ho : IsOpen W := by
    refine isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun j ↦ ?_
    by_cases hx : x ∈ D i j
    · simp [hx]
    · simp only [hx, imp_false]
      exact (hc i j).isOpen_compl
  have hw : x ∈ W := mem_iInter₂.mpr fun _ _ ↦ id
  obtain ⟨V, hv, hcl, hs⟩ := exists_mem_nhds_isClosed_subset (inter_mem hu (ho.mem_nhds hw))
  refine ⟨V, hv, hcl, hs.trans inter_subset_left, fun i j h ↦ ?_⟩
  obtain ⟨y, hy, hj⟩ := h
  exact mem_iInter₂.mp (hs hy).2 i j hj

/-- Simultaneous choice of fine tuples for a compact family. -/
theorem fine_hits [CompactSpace T] [T2Space X] [RegularSpace X]
    (κ : Type*) [Finite κ] (K : T → Set X)
    (hi : ∀ t, (K t).Infinite) (hk : ∀ U, IsOpen U → IsOpen {t | (K t ∩ U).Nonempty})
    (U : X → Set X) (hu : ∀ x, U x ∈ 𝓝 x) :
    ∃ B : T → κ → Set X, (∀ t j, IsClosed (B t j)) ∧ (∀ t j, ∃ x, B t j ⊆ U x) ∧
      (∀ t, t ∈ hits K (B t)) ∧
      ∀ s t i j k, (B s i ∩ B t j).Nonempty → (B s i ∩ B t k).Nonempty → j = k := by
  obtain ⟨m, D, hc, hd, hD⟩ := retained_hits κ K hi hk
  choose a ha using hD
  choose p hp hp' using fun t j ↦ mem_iInter.mp (ha t) j
  choose V hv hv' hs hw using fun x ↦ fine_region D hc (hu x)
  let B := fun t j ↦ V (p t j) ∩ D (a t) j
  refine ⟨B, fun t j ↦ (hv' _).inter (hc _ _),
    fun t j ↦ ⟨p t j, inter_subset_left.trans (hs _)⟩, ?_, ?_⟩
  · intro t
    refine mem_iInter.mpr fun j ↦ ⟨p t j, hp t j, mem_interior_iff_mem_nhds.mpr ?_⟩
    exact inter_mem (hv _) (mem_interior_iff_mem_nhds.mp (hp' t j))
  · intro s t i j k hj hk'
    obtain ⟨y, hy, hy'⟩ := hj
    obtain ⟨z, hz, hz'⟩ := hk'
    by_contra hne
    exact disjoint_left.mp (hd (a t) hne)
      (hw (p s i) (a t) j ⟨y, hy.1, hy'.2⟩) (hw _ _ k ⟨z, hz.1, hz'.2⟩)

end TopologyByExample.HyperspaceDimension
