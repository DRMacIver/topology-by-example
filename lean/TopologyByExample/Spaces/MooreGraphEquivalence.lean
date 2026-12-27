/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphMetricReflection
public import TopologyByExample.Spaces.MooreGraphCharacterReflection

/-!
# Equivalent forms of reflection at every infinite cardinal

A graph recording the failure of collectionwise Hausdorffness transfers
it to a nonmetrizable Moore space with small metrizable subspaces.
Conversely bipartite graphs encode both first countability and a strong
development.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set Topology TopologicalSpace Cardinal

/-- Metrizability reflects among first countable Hausdorff spaces. -/
def FirstMetricReflection (κ : Cardinal.{0}) : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T2Space X] [FirstCountableTopology X],
    MetricUpTo κ X → MetrizableSpace X

/-- Metrizability reflects among countably tight regular T₁ spaces. -/
def TightMetricReflection (κ : Cardinal.{0}) : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [RegularSpace X] [T1Space X] [CountablyTightSpace X],
    MetricUpTo κ X → MetrizableSpace X

/-- A Moore space in which small sets separate, but not every closed discrete set does. -/
def MooreFailure (κ : Cardinal.{0}) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), Develop.Moore X ∧
    ¬CollectionwiseHausdorffSpace X ∧ ExpandsUpTo κ X

variable {κ : Cardinal.{0}}

/-- The reflection principle fails exactly when it fails for a Moore space. -/
theorem mooreFailure_iff (hk : ℵ₀ ≤ κ) : MooreFailure κ ↔ ¬Reflection κ := by
  constructor
  · rintro ⟨X, t, hm, hn, hs⟩ h
    have := hm.out.1.2
    have := hm.out.2
    have := Develop.first (X := X)
    exact hn (h _ hs)
  intro h
  by_contra ht
  apply h
  intro X t _ _ hs
  by_contra hn
  obtain ⟨_, A, hex, _, hbad, _⟩ := exists_graph hk hs hn
  exact ht ⟨A.Space, inferInstance, A.moore, hbad, hex⟩

/-- Reflection of metrizability among first countable spaces is equivalent
to reflection of collectionwise Hausdorffness. -/
theorem firstMetricReflection_iff (hk : ℵ₀ ≤ κ) :
    FirstMetricReflection κ ↔ Reflection κ := by
  refine ⟨?_, fun h _ _ _ _ hx ↦ h.metrizable hk hx⟩
  intro h X t _ _ hs
  by_contra hn
  obtain ⟨_, A, _, hm, _, hbad⟩ := exists_graph hk hs hn
  have := A.t2
  have := A.firstCountable
  exact hbad (h _ hm)

/-- Countably tight regular spaces give the same reflection principle. -/
theorem tightMetricReflection_iff (hk : ℵ₀ ≤ κ) :
    TightMetricReflection κ ↔ Reflection κ := by
  constructor
  · intro h X t _ _ hs
    by_contra hn
    obtain ⟨_, A, _, hm, _, hbad⟩ := exists_graph hk hs hn
    have := A.firstCountable
    have : CountablyTightSpace A.Space := CompactHausdorff.sequential_countablyTight
    exact hbad (h _ hm)
  intro h X t _ _ _ hx
  have := h.firstCountable hk hx
  exact h.metrizable hk hx

end TopologyByExample.MooreGraphs
