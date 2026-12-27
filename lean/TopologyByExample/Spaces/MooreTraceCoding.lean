/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceRecursion
public import TopologyByExample.Spaces.TransversalFanRequirements

/-!
# Representation on at most the first uncountable cardinal

Index the family by an initial part of the first uncountable
ordinal and restrict an integer representation back to the
chosen coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Function Filter Cardinal TransversalFans.Thinning

variable {X I J : Type} {B : I → Set X} {A : I → Set ℕ}

theorem Represents.reindex (h : Represents B A univ) (e : J → I) :
    Represents (B ∘ e) (A ∘ e) univ := by
  constructor
  · intro T _ ht
    filter_upwards [h.models (e '' T) (subset_univ _) (ht.image _)] with n hn
    obtain ⟨x, hx⟩ := hn
    exact ⟨x, fun i hi ↦ hx (e i) (mem_image_of_mem _ hi)⟩
  intro T _ ht x m
  obtain ⟨n, hn, hx⟩ := h.repeats (e '' T) (subset_univ _) (ht.image _) x m
  exact ⟨n, hn, fun i hi ↦ hx (e i) (mem_image_of_mem _ hi)⟩

theorem representation [Nonempty X] (B : I → Set X) (hs : #I ≤ ℵ₁) :
    ∃ A : I → Set ℕ, Represents B A univ := by
  obtain ⟨e⟩ : Nonempty (I ↪ First) := hs.trans_eq first_size.symm
  let C : First → Set X := extend e B (fun _ ↦ ∅)
  have he : C ∘ e = B := funext fun i ↦ e.injective.extend_apply B (fun _ ↦ ∅) i
  have h := (assigned_represents C countable_initial).reindex e
  rw [he] at h
  exact ⟨_, h⟩

end TopologyByExample.MooreTraces
