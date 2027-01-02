/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.Traces
public import TopologyByExample.Theorems.AlphaProductsNoethJoinLocal
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Realising all five local α-properties at once

The stages ensure a basis of principal upper sets. Uncountably many labels
prevent the stages from creating extra selection problems at the apex.
Repeating each test once for every subset of ℕ works in every universe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.Alpha.ScottModel

open Point

variable {X J : Type*} [TopologicalSpace X] {V : J → Set X} {k : Kind} {x : X}

/-- For an uncountably indexed neighbourhood basis, the Scott model
has each α-property exactly when the given point has it. -/
theorem space_iff_selects [Uncountable J] (h : (𝓝 x).HasBasis (fun _ : J ↦ True) V) :
    Space k (Point V) ↔ Selects k x := by
  rw [← remainder_iff h]
  refine ⟨fun _ ↦ of_embedding IsEmbedding.subtypeVal, fun hk ↦ ⟨?_⟩⟩
  intro q
  rcases cases_point q with ⟨F, rfl⟩ | rfl | hi
  · apply selects_of_countable
    rw [nhds_stage]
    exact isCountablyGenerated_principal _
  · intro s hs hd
    refine of_embedding_at IsEmbedding.subtypeVal hk (tip V) s hs hd (fun n ↦ ?_)
    exact (few_stages (hs n).1 (hs n).2.2).subset fun p hp ↦
      ⟨hp.1, fun he ↦ hp.2 ⟨⟨p, he⟩, rfl⟩⟩
  apply selects_of_countable
  rw [(isOpen_singleton_iff_nhds_eq_pure _).mp hi]
  exact isCountablyGenerated_pure _

/-- Repeat every neighbourhood uncountably many times. -/
abbrev Labels (x : X) := {U : Set X // U ∈ 𝓝 x} × Set ℕ

instance (x : X) : Uncountable (Labels x) := by
  have : Nonempty {U : Set X // U ∈ 𝓝 x} := ⟨⟨univ, univ_mem⟩⟩
  have : Uncountable (Set ℕ) := uncountable_iff_forall_not_surjective.mpr cantor_surjective
  unfold Labels
  infer_instance

/-- Each label tests membership in its neighbourhood. -/
def tests (x : X) (j : Labels x) : Set X := j.1.val

/-- The family of tests is a neighbourhood basis at `x`. -/
theorem tests_basis (x : X) : (𝓝 x).HasBasis (fun _ : Labels x ↦ True) (tests x) := by
  refine ⟨fun {U} ↦ ⟨fun hu ↦ ⟨(⟨U, hu⟩, ∅), trivial, Subset.rfl⟩, ?_⟩⟩
  rintro ⟨j, -, hj⟩
  exact mem_of_superset j.1.property hj

/-- A Scott space built from a point and its neighbourhoods. -/
abbrev Model (x : X) := Point (tests x)

/-- The global profile of the model is the local profile of the chosen point. -/
theorem model_iff (x : X) (k : Kind) : Space k (Model x) ↔ Selects k x :=
  space_iff_selects (tests_basis x)

end TopologyByExample.Alpha.ScottModel
