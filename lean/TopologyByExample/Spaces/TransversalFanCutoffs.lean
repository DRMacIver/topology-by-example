/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanTopology
public import TopologyByExample.Theorems.Refinements

/-!
# Covering tests from retained tips

An open refinement of the initial cover chooses distinct open
neighbourhoods at the tips. A node through which many of the
tips pass must lie in just as many members of the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set TopologicalSpace Space

variable {K : Type} (M : Data K)

/-- Tips still using the node after the indicated cutoffs. -/
def retained (f : (ℕ → K) → ℕ) (u : M.Node) : Set (ℕ → K) :=
  {x | f x ≤ u.n ∧ x ∈ u.points}

/-- A cutoff making the remaining incidences finite at each node. -/
def FiniteCuts : Prop := ∃ f, ∀ u, (M.retained f u).Finite

/-- A cutoff making the remaining incidences countable at each node. -/
def CountableCuts : Prop := ∃ f, ∀ u, (M.retained f u).Countable

theorem initial_open : ∀ U ∈ range (M.cell 0), IsOpen U := by
  rintro _ ⟨p, rfl⟩
  exact (M.cell_open 0 p).1

theorem initial_cover : ⋃₀ range (M.cell 0) = univ :=
  eq_univ_of_forall fun p ↦ ⟨_, mem_range_self p, (M.cell_open 0 p).2⟩

theorem refinement_cut {V : Set (Set M.Space)}
    (h : OpenRefinement (range (M.cell 0)) V) :
    ∃ f g, Function.Injective g ∧
      ∀ u : M.Node, M.retained f u ⊆ g ⁻¹' {v ∈ V | node u ∈ v} := by
  choose g hg hp using fun x : ℕ → K ↦ Refinements.member h.cover (tip x)
  choose f hf using fun x ↦ basic_of_open (h.isOpen _ (hg x)) (hp x)
  refine ⟨f, g, ?_, fun u x hx ↦ ⟨hg x, hf x (node_mem_basic.mpr hx)⟩⟩
  intro x y he
  obtain ⟨_, ⟨p, rfl⟩, hs⟩ := h.refines _ (hg x)
  have hx := hs (hp x)
  have hy := hs (show tip y ∈ g x by rw [he]; exact hp y)
  cases p with
  | tip z => exact (tip_mem_basic.mp hx).trans (tip_mem_basic.mp hy).symm
  | node u => cases mem_singleton_iff.mp hx

theorem finiteCuts_of_metacompact (h : MetacompactSpace M.Space) : M.FiniteCuts := by
  obtain ⟨V, hv, hf⟩ := finite_refinement M.initial_open M.initial_cover
  obtain ⟨f, g, hg, hs⟩ := M.refinement_cut hv
  exact ⟨f, fun u ↦ ((hf _).preimage hg.injOn).subset (hs u)⟩

theorem countableCuts_of_metaLindelof (h : MetaLindelofSpace M.Space) :
    M.CountableCuts := by
  obtain ⟨V, hv, hc⟩ := h.refineCover _ M.initial_open M.initial_cover
  obtain ⟨f, g, hg, hs⟩ := M.refinement_cut (hv 0)
  exact ⟨f, fun u ↦ ((hc _).preimage hg).mono (hs u)⟩

/-- Existence of a point-countable basis. -/
def PointCountable : Prop :=
  ∃ B : Set (Set M.Space), IsTopologicalBasis B ∧ ∀ p, {v ∈ B | p ∈ v}.Countable

theorem countableCuts_of_pointCountable (h : M.PointCountable) : M.CountableCuts := by
  obtain ⟨B, hb, hc⟩ := h
  let V := {v ∈ B | ∃ p, v ⊆ M.cell 0 p}
  have hv : OpenRefinement (range (M.cell 0)) V := by
    refine ⟨fun v h ↦ hb.isOpen h.1, eq_univ_of_forall fun p ↦ ?_, ?_⟩
    · obtain ⟨v, h, hp, hs⟩ := hb.exists_subset_of_mem_open
        (M.cell_open 0 p).2 (M.cell_open 0 p).1
      exact ⟨v, ⟨h, p, hs⟩, hp⟩
    rintro v ⟨_, p, hs⟩
    exact ⟨_, mem_range_self p, hs⟩
  obtain ⟨f, g, hg, hs⟩ := M.refinement_cut hv
  refine ⟨f, fun u ↦ ((hc (node u)).preimage hg).mono fun x hx ↦ ?_⟩
  exact ⟨(hs u hx).1.1, (hs u hx).2⟩

end TopologyByExample.TransversalFans.Data
