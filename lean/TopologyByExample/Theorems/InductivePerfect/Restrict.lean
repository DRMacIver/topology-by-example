/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MichaelMaps.Projection

/-!
# Pulling back compact lifts to a subspace

A compact lift stays compact when the base is restricted to a subspace
containing its projection. Countable-compact-covering therefore passes
to every subspace in the base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps

variable {A B : Type}

/-- Restrict a relation to a subspace of its horizontal coordinate. -/
def restrictBase (R : Set (A × B)) (Y : Set A) : Set (Y × B) :=
  Prod.map Subtype.val id ⁻¹' R

variable [TopologicalSpace A] [TopologicalSpace B] {R : Set (A × B)} {Y : Set A}

theorem Lifts.restrictBase {K : Set Y} (h : Lifts R (Subtype.val '' K)) :
    Lifts (MichaelMaps.restrictBase R Y) K := by
  obtain ⟨L, hl, hs, he⟩ := h
  let v := Prod.map (Subtype.val : Y → A) (id : B → B)
  have hv : IsInducing v := IsInducing.subtypeVal.prodMap IsInducing.id
  have hr : L ⊆ range v := by
    rintro ⟨a, b⟩ hab
    obtain ⟨y, _, hy⟩ := he.subset ⟨(a, b), hab, rfl⟩
    exact ⟨(y, b), Prod.ext hy rfl⟩
  refine ⟨v ⁻¹' L, hv.isCompact_preimage' hl hr, preimage_mono hs, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨⟨y, b⟩, hy, rfl⟩
    obtain ⟨z, hz, hez⟩ := he.subset ⟨(y.val, b), hy, rfl⟩
    exact (show z = y from Subtype.ext hez) ▸ hz
  · intro y hy
    obtain ⟨⟨a, b⟩, hab, ha⟩ := he.symm.subset (mem_image_of_mem Subtype.val hy)
    change a = y.val at ha
    subst a
    exact ⟨(y, b), hab, rfl⟩

theorem CountableLifts.restrictBase (h : CountableLifts R) (Y : Set A) :
    CountableLifts (MichaelMaps.restrictBase R Y) :=
  fun _ hk hc ↦ (h _ (hk.image continuous_subtypeVal) (hc.image Subtype.val)).restrictBase

end TopologyByExample.MichaelMaps
