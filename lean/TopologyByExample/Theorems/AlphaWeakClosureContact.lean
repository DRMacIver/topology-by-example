/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakClosureTrace
public import TopologyByExample.Theorems.AlphaWeakClusterCharacter
public import TopologyByExample.Theorems.AlphaWeakClusterAbsorb
public import TopologyByExample.Theorems.ContactWeight
import TopologyByExample.Theorems.GDeltaProperties

/-!
# Closed neighbourhoods with countable intersection

In a hereditarily paracompact space with Gδ points, shrink each
neighbourhood in the definition of countable pseudocharacter up to
a Noetherian remainder. These remainders are countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Countable pseudocharacter gives closed neighbourhoods with countable
intersection under hereditary paracompactness. -/
theorem HereditarilyParacompactSpace.countable_intersection [HereditarilyParacompactSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) (x : X) :
    ∃ V : ℕ → Set X, (∀ n, V n ∈ 𝓝 x) ∧ {y | ∀ n, y ∈ closure (V n)}.Countable := by
  obtain ⟨U, hu, he⟩ := (hg x).eq_iInter_nat
  have hx : x ∈ ⋂ n, U n := he ▸ mem_singleton _
  choose V hv hxv hn using fun n ↦ shrink (hu n) (mem_iInter.mp hx n)
  have hc (n : ℕ) : (closure (V n) \ U n).Countable := by
    have := hn n
    exact countable_coe_iff.mp (countable_of_gdelta
      (gdeltaPoints_of_injective continuous_subtypeVal Subtype.val_injective hg))
  refine ⟨V, fun n ↦ (hv n).mem_nhds (hxv n), ((countable_iUnion hc).insert x).mono ?_⟩
  intro y hy
  by_cases h : y ∈ ⋂ n, U n
  · exact .inl (show y ∈ ({x} : Set X) from he.symm ▸ h)
  obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr h)
  exact .inr (mem_iUnion.mpr ⟨n, hy n, hn⟩)

namespace RadialMore.Weak

variable [Weak X]

/-- A test for countable cs*-character at points of small closed
pseudocharacter, allowing countably many extra nonisolated points. -/
theorem csStar_of_intersections
    (h : ∀ x : X, ∃ V : ℕ → Set X, (∀ n, V n ∈ 𝓝 x) ∧
      {y | (∀ n, y ∈ closure (V n)) ∧ ¬IsOpen ({y} : Set X)}.Countable) :
    Alpha.CountableCsStar X := by
  apply Alpha.CountableCsStar.of_clusterPt
  intro x
  obtain ⟨V, hv, hc⟩ := h x
  apply hc.mono
  exact fun _ hy ↦ ⟨fun n ↦ clusterPt_iff_forall_mem_closure.mp hy.1 _ (hv n), hy.2⟩

/-- Hereditary paracompactness and Gδ points make the countable
intersection test available at every point. -/
theorem of_paracompact_gdelta [HereditarilyParacompactSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    (FanTightness .fin X → FirstCountableTopology X) ∧
      (Alpha.Space .four X → Alpha.Space .one X) := by
  have h (x : X) : ∃ V : ℕ → Set X, (∀ n, V n ∈ 𝓝 x) ∧
      {y | (∀ n, y ∈ closure (V n)) ∧ ¬IsOpen ({y} : Set X)}.Countable := by
    obtain ⟨V, hv, hc⟩ := HereditarilyParacompactSpace.countable_intersection hg x
    exact ⟨V, hv, hc.mono fun _ he ↦ he.1⟩
  exact ⟨fun _ ↦ first_of_intersections h, fun _ ↦ (csStar_of_intersections h).unrestricted.1⟩

end RadialMore.Weak

end TopologyByExample
