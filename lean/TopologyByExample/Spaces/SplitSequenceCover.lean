/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitSequenceOrder

/-!
# Point-finite covers with discrete fibres

Choose one row tail at every tip and one ray tail at each limit,
adding the uncovered singletons. Separate patches give order at most two.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences.Data

open Set Space

variable {X F : Type} [TopologicalSpace F] [DiscreteTopology F] (M : Data X F)

theorem singleton_open (u : X × ℕ) (a : F) :
    IsOpen ({site u a} : Set M.Space) := by
  rw [← image_singleton]
  exact M.site_open u _ (isOpen_discrete _)

theorem complete_open (f : X → ℕ) (g : Direction X → ℕ) :
    ∀ V ∈ M.complete f g, IsOpen V := by
  rintro _ ((⟨x, rfl⟩ | ⟨d, rfl⟩) | ⟨p, hp, rfl⟩)
  · exact (M.row_clopen x _).2
  · exact (M.ray_clopen d _).2
  cases p with
  | tip x => exact (hp ⟨_, Or.inl (mem_range_self x), rfl⟩).elim
  | limit d => exact (hp ⟨_, Or.inr (mem_range_self d), rfl⟩).elim
  | site u a => exact M.singleton_open u a

theorem refinement {U : Set (Set M.Space)} (ho : ∀ V ∈ U, IsOpen V)
    (hc : ⋃₀ U = univ) : ∃ f g, OpenRefinement U (M.complete f g) := by
  choose V hv hp using Refinements.member hc
  choose f hf using fun x ↦ row_of_open (ho _ (hv (tip x))) (hp (tip x))
  choose g hg using fun d ↦ ray_of_open (ho _ (hv (limit d))) (hp (limit d))
  refine ⟨f, g, M.complete_open f g, eq_univ_of_forall fun p ↦ ?_, ?_⟩
  · by_cases h : p ∈ ⋃₀ (M.rows f ∪ M.rays g)
    · obtain ⟨W, hw, hpw⟩ := h
      exact ⟨W, Or.inl hw, hpw⟩
    exact ⟨{p}, Or.inr (mem_image_of_mem _ h), rfl⟩
  rintro _ ((⟨x, rfl⟩ | ⟨d, rfl⟩) | ⟨p, _, rfl⟩)
  · exact ⟨_, hv _, hf x⟩
  · exact ⟨_, hv _, hg d⟩
  exact ⟨_, hv _, singleton_subset_iff.mpr (hp p)⟩

variable {M}

theorem SeparatePatches.metacompact (h : M.SeparatePatches) : MetacompactSpace M.Space := by
  constructor
  intro U ho hc
  obtain ⟨f, g, hv⟩ := M.refinement ho hc
  refine ⟨_, hv.isOpen, hv.cover, fun p ↦ ?_, hv.refines⟩
  obtain ⟨V, W, hw⟩ := M.order_two f g h p
  have hf := ((finite_singleton W).insert V).subset hw
  exact (hf.preimage Subtype.val_injective.injOn).subset fun v hv ↦ ⟨v.property, hv⟩

end TopologyByExample.SplitSequences.Data
