/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.BorelFamilies

/-!
# Transferring selection principles between Borel and open covers

Each Borel selection property is equivalent to its open version in all second countable
topologies whose opens are Borel in the given topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

open CoverKind

variable {X : Type} [t : TopologicalSpace X] {i j : CoverKind}

/-- Single selections transfer in both directions using auxiliary topologies. -/
theorem sOne_borel_iff :
    SOne (borels (X := X) i) (borels j) ↔
      ∀ s : TopologicalSpace X, @SecondCountableTopology X s → @borel X s ≤ @borel X t →
        SOne (@opens X s i) (@opens X s j) := by
  constructor
  · intro h s _ hs U hu
    choose V hv hv' using fun n ↦ thin (t := t) hs (hu n)
    obtain ⟨f, hf, hc⟩ := h V hv'
    have hmem (n) := hv n (hf n)
    refine ⟨f, hmem, mem_opens_iff.mpr ⟨hc.1, ?_⟩⟩
    rintro _ ⟨n, rfl⟩
    exact (isOpenCover (hu n)).isOpen _ (hmem n)
  · intro h U hu
    obtain ⟨s, hsc, hs, ho⟩ := auxiliary hu
    obtain ⟨f, hf, hc⟩ := h s hsc hs U ho
    exact ⟨f, hf, to_borels (t := t) hs hc (countable_range _)⟩

/-- Finite selections transfer in both directions using auxiliary topologies. -/
theorem sFinite_borel_iff :
    SFinite (borels (X := X) i) (borels j) ↔
      ∀ s : TopologicalSpace X, @SecondCountableTopology X s → @borel X s ≤ @borel X t →
        SFinite (@opens X s i) (@opens X s j) := by
  constructor
  · intro h s _ hs U hu
    choose V hv hv' using fun n ↦ thin (t := t) hs (hu n)
    obtain ⟨F, hf, hc⟩ := h V hv'
    have hmem (n) := (hf n).trans (hv n)
    refine ⟨F, hmem, mem_opens_iff.mpr ⟨hc.1, ?_⟩⟩
    intro u h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact (isOpenCover (hu n)).isOpen _ (hmem n hn)
  · intro h U hu
    obtain ⟨s, hsc, hs, ho⟩ := auxiliary hu
    obtain ⟨F, hf, hc⟩ := h s hsc hs U ho
    exact ⟨F, hf, to_borels (t := t) hs hc (countable_iUnion fun n ↦ (F n).countable_toSet)⟩

/-- Finite unions from covers lacking finite subcovers transfer in both directions. -/
theorem uFinite_borel_iff :
    UFinite (borels (X := X) i) (borels j) ↔
      ∀ s : TopologicalSpace X, @SecondCountableTopology X s → @borel X s ≤ @borel X t →
        UFinite (@opens X s i) (@opens X s j) := by
  constructor
  · intro h s _ hs U hu hn
    choose V hv hv' using fun n ↦ thin (t := t) hs (hu n)
    obtain ⟨F, hf, hc⟩ := h V hv' (fun n G hg ↦ hn n G (hg.trans (hv n)))
    have hmem (n) := (hf n).trans (hv n)
    refine ⟨F, hmem, mem_opens_iff.mpr ⟨hc.1, ?_⟩⟩
    rintro _ ⟨n, rfl⟩
    exact isOpen_sUnion_selection (isOpenCover (hu n)) (hmem n)
  · intro h U hu hn
    obtain ⟨s, hsc, hs, ho⟩ := auxiliary hu
    obtain ⟨F, hf, hc⟩ := h s hsc hs U ho hn
    exact ⟨F, hf, to_borels (t := t) hs hc (countable_range _)⟩

variable [SecondCountableTopology X]

/-- A Borel single-selection principle implies its open version. -/
theorem SOne.of_borel (h : SOne (borels (X := X) i) (borels j)) :
    SOne (opens (X := X) i) (opens j) :=
  sOne_borel_iff.mp h t inferInstance le_rfl

/-- A Borel finite-selection principle implies its open version. -/
theorem SFinite.of_borel (h : SFinite (borels (X := X) i) (borels j)) :
    SFinite (opens (X := X) i) (opens j) :=
  sFinite_borel_iff.mp h t inferInstance le_rfl

/-- A Borel finite-union principle implies its open version. -/
theorem UFinite.of_borel (h : UFinite (borels (X := X) i) (borels j)) :
    UFinite (opens (X := X) i) (opens j) :=
  uFinite_borel_iff.mp h t inferInstance le_rfl

end TopologyByExample.SelectionPrinciples
