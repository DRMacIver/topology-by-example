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
# Attaching an arbitrary family of spaces along the base

A continuous assignment of a mark to each attached point suffices.
On a disjoint sum we may choose any base point independently for each
summand, even if unmarked, and even for an uncountable sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.CoreCube

variable {A : Design} {W : Type} [TopologicalSpace W]

/-- The enlargement of the row space with prescribed sites for the new points. -/
abbrev AttachedAt (A : Design) (f : W → A.B) :=
  LocalAttachment (fun w ↦ (Space.base (f w) : Bare A))

/-- A continuous site assignment with countable image on Lindelöf sets suffices. -/
def attachAt {f : W → A.B} (hf : Continuous f)
    (hs : ∀ K, IsLindelof K → (f '' K).Countable) :
    SiteExtension A (AttachedAt A f) where
  i := LocalAttachment.old
  r := LocalAttachment.proj
  emb := LocalAttachment.embedding_old
  cont := LocalAttachment.continuous_proj (Space.continuous_base.comp hf)
  left _ := rfl
  gen := LocalAttachment.specializes
  over x hx := by
    cases x with
    | old b => exact (hx ⟨b, rfl⟩).elim
    | added w => exact ⟨f w, rfl⟩
  small K hk := by
    refine (hs _ (LocalAttachment.embedding_added.isLindelof_preimage hk)).mono ?_
    rintro _ ⟨x, hx, rfl⟩
    cases x with
    | old b => exact (hx.2 ⟨b, rfl⟩).elim
    | added w => exact ⟨w, hx.1, rfl⟩

/-- Attach any family, without a countability bound on the number of sites. -/
def attachFamilyAt {ι : Type} (W : ι → Type) [∀ i, TopologicalSpace (W i)] (s : ι → A.B) :
    SiteExtension A (AttachedAt A (fun x : Σ i, W i ↦ s x.1)) := by
  refine attachAt (continuous_sigma_iff.mpr fun i ↦ continuous_const (y := s i)) ?_
  intro K hk
  let : TopologicalSpace ι := ⊥
  have : DiscreteTopology ι := ⟨rfl⟩
  have hp : Continuous (Sigma.fst : (Σ i, W i) → ι) :=
    continuous_sigma_iff.mpr fun i ↦ continuous_const (y := i)
  refine ((hk.image hp).countable_of_discrete.image s).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨x.1, mem_image_of_mem _ hx, rfl⟩

/-- An assignment taking values in the marks. -/
abbrev Attached (f : W → A.D) := AttachedAt A (Subtype.val ∘ f)

/-- A continuous assignment into the marks has countable image. -/
def attach {f : W → A.D} (hf : Continuous f) : SiteExtension A (Attached f) :=
  attachAt (continuous_subtypeVal.comp hf) fun _ _ ↦
    A.count.mono (by rintro _ ⟨w, _, rfl⟩; exact (f w).property)

/-- One arbitrary space at each of a family of marked sites, allowing repetition. -/
def attachFamily {ι : Type} (W : ι → Type) [∀ i, TopologicalSpace (W i)] (s : ι → A.D) :
    SiteExtension A (Attached (fun x : Σ i, W i ↦ s x.1)) :=
  attach (continuous_sigma_iff.mpr fun i ↦ continuous_const (y := s i))

end TopologyByExample.CoreCube
