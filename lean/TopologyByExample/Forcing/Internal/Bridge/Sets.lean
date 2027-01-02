/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.Coding
public import TopologyByExample.Forcing.Internal.Basic
import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Interpreting bounded quantifiers over sets

These rules turn membership in internal power sets, finite parts and spaces
of functions in the full universe into quantification over ordinary sets
and functions. They work for iterated power sets too, for instance open covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.UniverseCode

open Set TransitiveModel

variable {α β : Type} {X Y : ZFSet.{0}} (c : UniverseCode α X) (d : UniverseCode β Y)
  {P : ZFSet.{0} → Prop} {s t : Set α}

/-- Restrict a code to a subtype. -/
def restrict (s : Set α) : UniverseCode s (c.subsetCode s) where
  enc a := c.enc a
  inj _ _ h := Subtype.ext (c.inj h)
  mem_iff _ := ZFSet.mem_range

/-- Quantify over the power set, writing its elements as subset codes. -/
theorem all_pow :
    (∀ z ∈ powersetIn univ X, P z) ↔ ∀ a, P (c.subsetCode a) := c.pow.all_iff

/-- Find a subset of the representing set. -/
theorem ex_pow :
    (∃ z ∈ powersetIn univ X, P z) ↔ ∃ a, P (c.subsetCode a) := c.pow.ex_iff

/-- A subfamily can be quantified over the original type. -/
theorem all_below :
    (∀ z ∈ powersetIn univ (c.subsetCode s), P z) ↔ ∀ a ⊆ s, P (c.subsetCode a) := by
  refine ⟨fun h _ ha ↦ h _ (mem_powersetIn_univ.mpr
    (c.subsetCode_subset_iff.mpr ha)), fun h z hz ↦ ?_⟩
  have hs := mem_powersetIn_univ.mp hz
  have he := c.subsetCode_preim (z := z) (fun _ hx ↦ c.subsetCode_subset s (hs hx))
  have hsub : c.subsetCode (c.preim z) ⊆ c.subsetCode s := he.symm ▸ hs
  exact he ▸ h _ (c.subsetCode_subset_iff.mp hsub)

/-- An existential over a subfamily can be read over the original type. -/
theorem ex_below :
    (∃ z ∈ powersetIn univ (c.subsetCode s), P z) ↔ ∃ a ⊆ s, P (c.subsetCode a) := by
  exact not_iff_not.mp (by simp only [not_exists, not_and, c.all_below])

/-- Translate functions between the representing sets. -/
theorem all_maps :
    (∀ z ∈ funsIn univ X Y, P z) ↔ ∀ f, P (c.graph d f) := (c.maps d).all_iff

/-- Translate existence of a function between the representing sets. -/
theorem ex_maps :
    (∃ z ∈ funsIn univ X Y, P z) ↔ ∃ f, P (c.graph d f) := (c.maps d).ex_iff

/-- The whole type codes the entire representing set. -/
theorem subsetCode_univ : c.subsetCode univ = X := by
  ext z
  simp only [c.mem_subsetCode, mem_univ, true_and, c.mem_iff]

/-- Code intersections by intersections. -/
theorem subsetCode_inter (s t : Set α) :
    c.subsetCode (s ∩ t) = c.subsetCode s ∩ c.subsetCode t := by
  ext z
  rw [ZFSet.mem_inter]
  by_cases h : z ∈ X
  · obtain ⟨a, rfl⟩ := (c.mem_iff _).mp h
    simp only [c.enc_mem, Set.mem_inter_iff]
  exact iff_of_false (fun hz ↦ h (c.subsetCode_subset _ hz))
    (fun hz ↦ h (c.subsetCode_subset _ hz.1))

/-- Code differences by differences. -/
theorem subsetCode_sdiff (s t : Set α) :
    c.subsetCode (s \ t) = c.subsetCode s \ c.subsetCode t := by
  ext z
  rw [ZFSet.mem_sdiff]
  by_cases h : z ∈ X
  · obtain ⟨a, rfl⟩ := (c.mem_iff _).mp h
    simp only [c.enc_mem, Set.mem_sdiff]
  exact iff_of_false (fun hz ↦ h (c.subsetCode_subset _ hz))
    (fun hz ↦ h (c.subsetCode_subset _ hz.1))

/-- Code complements relative to the representing set. -/
theorem subsetCode_compl (s : Set α) : c.subsetCode sᶜ = X \ c.subsetCode s := by
  rw [show sᶜ = univ \ s by ext; simp, c.subsetCode_sdiff, c.subsetCode_univ]

/-- The union of a family of codes codes its union. -/
theorem subsetCode_sUnion (S : Set (Set α)) :
    c.subsetCode (⋃₀ S) = ZFSet.sUnion (c.pow.subsetCode S) := by
  ext z
  rw [c.mem_subsetCode, ZFSet.mem_sUnion, c.pow.ex_subset_iff]
  exact ⟨fun ⟨a, ha, hz⟩ ↦
    let ⟨s, hs, h⟩ := Set.mem_sUnion.mp ha
    ⟨s, hs, c.mem_subsetCode.mpr ⟨a, h, hz⟩⟩, fun ⟨s, hs, hz⟩ ↦
    let ⟨a, ha, h⟩ := c.mem_subsetCode.mp hz
    ⟨a, Set.mem_sUnion.mpr ⟨s, hs, ha⟩, h⟩⟩

/-- The coding of a set of sets applies the power set coding. -/
theorem pow_enc (s : Set α) : c.pow.enc s = c.subsetCode s := rfl

/-- Countability in the full universe. -/
theorem isCountable_iff : IsCountableIn univ (c.subsetCode s) ↔ s.Countable := c.countable_iff

/-- Finiteness in the full universe. -/
theorem isFinite_iff : IsFiniteIn univ (c.subsetCode s) ↔ s.Finite := by
  rw [isFiniteIn_iff_exists_hasInjectionIn_omega (mem_univ _), ← c.finitePart_iff,
    FinitePartIn, and_iff_right (c.subsetCode_subset s)]

/-- Find a finite subfamily. -/
theorem ex_finite_below :
    (∃ z ∈ finSubsetsIn univ (c.subsetCode s), P z) ↔
      ∃ a ⊆ s, a.Finite ∧ P (c.subsetCode a) := by
  have h := c.ex_below (s := s) (P := fun z ↦ IsFiniteIn univ z ∧ P z)
  simpa only [mem_finSubsetsIn (mem_univ _), mem_univ, true_and, and_assoc, mem_powersetIn_univ,
    c.isFinite_iff] using h

end TopologyByExample.Forcing.UniverseCode
