/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.SiteExtension
public import TopologyByExample.Theorems.CoreCube.Separation
public import TopologyByExample.Theorems.LocalAttachment

/-!
# Attaching an arbitrary family of spaces at marked points

A continuous assignment of a mark to each attached point suffices.
In particular, on a disjoint sum we may choose a mark independently
for each summand.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.CoreCube

variable {A : Design} {W : Type} [TopologicalSpace W]

/-- The enlargement of the row space with prescribed sites for the new points. -/
abbrev Attached (f : W → A.D) :=
  LocalAttachment (fun w ↦ (Space.base (f w).val : Bare A))

/-- A continuous site assignment realizes a site extension. -/
def attach {f : W → A.D} (hf : Continuous f) : SiteExtension A (Attached f) where
  i := LocalAttachment.old
  r := LocalAttachment.proj
  emb := LocalAttachment.embedding_old
  cont := LocalAttachment.continuous_proj
    (Space.continuous_base.comp (continuous_subtypeVal.comp hf))
  left _ := rfl
  gen := LocalAttachment.specializes
  sites := range f
  over x hx := by
    cases x with
    | old b => exact (hx ⟨b, rfl⟩).elim
    | added w => exact ⟨_, mem_range_self w, rfl⟩

/-- One arbitrary space at each of a family of marked sites, allowing repetition. -/
def attachFamily {ι : Type} (W : ι → Type) [∀ i, TopologicalSpace (W i)] (s : ι → A.D) :
    SiteExtension A (Attached (fun x : Σ i, W i ↦ s x.1)) :=
  attach (continuous_sigma_iff.mpr fun i ↦ continuous_const (y := s i))

end TopologyByExample.CoreCube
