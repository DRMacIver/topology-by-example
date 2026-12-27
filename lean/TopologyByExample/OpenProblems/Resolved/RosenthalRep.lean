/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Theorems.Banach.Asplund.Rosenthal
public import TopologyByExample.Theorems.Banach.Reflexivity.Separable

/-!
# From reflexive to Asplund and Rosenthal representations

Strong isometric embeddings on reflexive Banach spaces provide Asplund
representations. All Asplund representations supply Rosenthal
representations as in TBE-OP-0637.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace
open TopologyByExample.Banach TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Resolved.RosenthalRepresentations

variable {E G H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H]

/-- A reflexive space satisfies the Asplund criterion for complete subspaces. -/
theorem asplund_of_reflexive (h : IsReflexiveBanach E) : IsAsplundBanach E := by
  have hE : IsReflexive E := isReflexive_iff_forall_exists.mpr h.2
  refine ⟨h.1, fun W _ _ i _ hi _ ↦ ?_⟩
  exact hE.isAsplund.separableSpace_dual { i.toLinearMap with norm_map' := hi }

/-- The Asplund hypothesis suffices for the Rosenthal criterion. -/
theorem rosenthal_of_asplund (h : IsAsplundBanach E) : IsRosenthalBanach E := by
  have : CompleteSpace E := h.1
  have hE : IsAsplund E :=
    fun W hw ↦ h.2 W W.subtypeL hw.completeSpace_coe (fun _ ↦ rfl)
  exact ⟨h.1, hE.isRosenthal⟩

/-- Reflexively representable groups are Asplund representable. -/
theorem asplundRepresentable_of_reflexive (h : IsReflexivelyRepresentable G) :
    IsAsplundRepresentable G := by
  obtain ⟨V, i, j, π, hV, hπ⟩ := h
  exact ⟨V, i, j, π, asplund_of_reflexive hV, hπ⟩

/-- The conclusion of TBE-OP-0637 holds for all Asplund representable groups. -/
theorem op0637_of_asplundRepresentable (h : IsAsplundRepresentable G) :
    IsRosenthalRepresentable G := by
  obtain ⟨V, i, j, π, hV, hπ⟩ := h
  exact ⟨V, i, j, π, rosenthal_of_asplund hV, hπ⟩

/-- Rosenthal representability passes to topologically embedded subgroups. -/
theorem rosenthalRepresentable_of_embedding (f : G →* H) (hf : IsEmbedding f)
    (h : IsRosenthalRepresentable H) : IsRosenthalRepresentable G := by
  obtain ⟨V, i, j, π, hV, ⟨hiso, h1, hm, hc⟩, hi, hu⟩ := h
  refine ⟨V, i, j, π ∘ f, hV, ⟨fun g ↦ hiso (f g), ?_, ?_, fun x ↦ (hc x).comp hf.continuous⟩,
    hi.comp hf.injective, ?_⟩
  · simpa only [Function.comp_apply, map_one] using h1
  · intro g k x
    simp only [Function.comp_apply, map_mul, hm]
  · intro U hU he
    obtain ⟨W, hw, rfl⟩ := hf.isInducing.isOpen_iff.mp hU
    obtain ⟨F, ε, hε, hF⟩ := hu W hw (by simpa using he)
    exact ⟨F, ε, hε, fun g ↦ hF (f g)⟩

end TopologyByExample.OpenProblems.Resolved.RosenthalRepresentations
