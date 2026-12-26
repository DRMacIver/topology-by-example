/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferLambda
public import TopologyByExample.Spaces.PrueferExpansion

/-!
# Pseudonormality of a partially Prüferised half-plane

Separate the part in a countable subatlas by metrizability. Outside
that region use separation of whole boundary lines and a thickening of
the interior points which preserves boundary limits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology TopologicalSpace

variable {A : Set ℝ}

/-- The centres of the boundary lines meeting F. -/
def centres (F : Set (Space A)) : Set A := {a | ∃ s, edge a s ∈ F}

/-- A countable set meets only countably many boundary lines. -/
theorem countable_centres {F : Set (Space A)} (hc : F.Countable) :
    (centres F).Countable := by
  let L (p : Space A) := {a : A | ∃ s, p = edge a s}
  have hs (p : Space A) : (L p).Subsingleton := by
    rintro a ⟨s, ha⟩ b ⟨t, hb⟩
    exact (patch_eq_edge (((patch_zero a s).trans ha.symm).trans hb)).1
  apply (hc.biUnion fun p _ ↦ (hs p).countable).mono
  rintro a ⟨s, hs⟩
  exact mem_iUnion₂.mpr ⟨edge a s, hs, s, rfl⟩

private theorem separated_in_region {F K : Set (Space A)} (hf : IsClosed F)
    (hk : IsClosed K) (hd : Disjoint F K) (hc : (centres F).Countable) :
    SeparatedNhds F (K ∩ region (centres F)) := by
  have := metrizable_region hc
  let i : region (centres F) → Space A := Subtype.val
  have hi : IsOpenEmbedding i := (isOpen_region _).isOpenEmbedding_subtypeVal
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ := normal_separation
    (hf.preimage hi.continuous) (hk.preimage hi.continuous) (hd.preimage i)
  refine ⟨i '' U, i '' V, hi.isOpenMap _ hu, hi.isOpenMap _ hv, ?_, ?_,
    disjoint_image_of_injective hi.injective huv⟩
  · intro p hp
    have hr : p ∈ region (centres F) := by
      rcases cases_space p with ⟨x, rfl⟩ | ⟨a, s, rfl⟩
      · exact sky_mem_region _ _
      exact edge_mem_region.mpr ⟨s, hp⟩
    exact ⟨⟨p, hr⟩, hU hp, rfl⟩
  rintro p ⟨hp, hr⟩
  exact ⟨⟨p, hr⟩, hV hp, rfl⟩

private theorem separated_outside_region {F K : Set (Space A)} (hf : IsClosed F)
    (hd : Disjoint F K) (hc : (centres F).Countable) (hg : IsGδ (centres F)) :
    SeparatedNhds F (K \ region (centres F)) := by
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ := separated_fibres hg hc.isGδ_compl
  refine ⟨U ∪ expansion F, V \ closure (expansion F), hu.union (isOpen_expansion _),
    hv.sdiff isClosed_closure, ?_, ?_, disjoint_left.mpr ?_⟩
  · intro p hp
    rcases cases_space p with ⟨x, rfl⟩ | ⟨a, s, rfl⟩
    · exact .inr (sky_mem_expansion hp)
    exact .inl (hU (edge_mem_portion.mpr ⟨⟨s, hp⟩, mem_univ _⟩))
  · rintro p ⟨hp, hr⟩
    rcases cases_space p with ⟨x, rfl⟩ | ⟨a, s, rfl⟩
    · exact (hr (sky_mem_region _ _)).elim
    exact ⟨hV (edge_mem_portion.mpr ⟨mt edge_mem_region.mpr hr, mem_univ _⟩),
      fun h ↦ disjoint_left.mp hd (edge_mem_of_mem_closure_expansion hf h) hp⟩
  rintro p (hp | hp) ⟨hv, hh⟩
  · exact disjoint_left.mp huv hp hv
  exact hh (subset_closure hp)

/-- When the countably many boundary lines meeting F have a relatively Gδ
set of centres, F separates from every disjoint closed set. -/
theorem separated_of_centres {F K : Set (Space A)} (hf : IsClosed F)
    (hk : IsClosed K) (hd : Disjoint F K) (hc : (centres F).Countable)
    (hg : IsGδ (centres F)) : SeparatedNhds F K := by
  have h := (separated_in_region hf hk hd hc).union_right
    (separated_outside_region hf hd hc hg)
  rwa [inter_union_sdiff] at h

/-- Pseudonormality is exactly the λ-set property for the set of centres. -/
theorem pseudonormalSpace_iff : PseudonormalSpace (Space A) ↔ Lambda A := by
  refine ⟨lambda_of_pseudonormal, fun h ↦ ⟨?_⟩⟩
  intro F K hc hf hk hd
  exact separated_of_centres hf hk hd (countable_centres hc) (h _ (countable_centres hc))

end TopologyByExample.Pruefer
