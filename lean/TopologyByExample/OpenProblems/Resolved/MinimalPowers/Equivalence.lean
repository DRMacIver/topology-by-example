/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Positive
public import TopologyByExample.Theorems.MinimalPowers.Diagonal
public import TopologyByExample.Theorems.MinimalPowers.Essential
public import TopologyByExample.OpenProblems.Resolved.MinimalPowers.Criterion
public import TopologyByExample.OpenProblems.TopologicalGroups

/-!
# Minimal countable powers and countably complete ultrafilters

Dikranjan and Uspenskij, *Countably compact groups having minimal infinite powers*,
Corollary 1.6. We give a direct proof for countably compact groups. The forward
implication uses the universal solenoid and the converse allows arbitrary powers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.MinimalPowers

open Set Topology TopologyByExample.MinimalPowers TopologicalGroups

/-- Every power is minimal in the absence of measurable cardinals. -/
theorem minimal_powers (h : ∀ J : Type, BelowMeasurable J)
    (D : Type) [CommGroup D] [TopologicalSpace D] (hm : IsMinimalGroup D)
    (hc : CountablyCompactSpace D) (I : Type) : IsMinimalGroup (I → D) := by
  have : IsTopologicalGroup D := hm.1
  have : T2Space D := hm.2.1
  obtain ⟨K, kg, kt, hk, hK, ht, f, hf, hd⟩ := completion D
  have hcc : IsCountablyCompact (f.range : Set K) := by
    rw [MonoidHom.coe_range]
    simpa only [image_univ] using
      (hc.isCountablyCompact_univ.image hf.continuous : IsCountablyCompact (f '' univ))
  exact (power_iff hf hd I).mpr (all_powers hcc hd ((minimal_iff hf hd).mp hm) h I)

/-- A free countably complete ultrafilter gives a counterexample already for the countable
power. -/
theorem fails_of_ultrafilter {I : Type} (u : Ultrafilter I)
    (hu : CountableInterFilter (u : Filter I)) (hf : ∀ i, {i} ∉ u) :
    ¬DikranjanHePengMinimalCountablyCompactOmegaPowerMinimal := by
  let G := kernel u
  have hr : G.subtype.range = G := by ext; simp
  have hd : DenseRange G.subtype := by
    rw [DenseRange, ← MonoidHom.coe_range, hr]
    exact dense_kernel u hf
  have he : IsEmbedding G.subtype := IsEmbedding.subtypeVal
  have hm : IsMinimalGroup G := (minimal_iff he hd).mpr (hr.symm ▸ essential_kernel u hu)
  intro h
  have hc : CountablyCompactSpace G := isCountablyCompact_iff_countablyCompactSpace.mp
    (compact_kernel u hu)
  have hh := (power_iff he hd ℕ).mp (h G hm hc)
  rw [hr] at hh
  exact not_essential_kernel_power u hh

/-- The catalogue statement is equivalent in ZFC to the absence of measurable cardinals. -/
theorem op0479_iff :
    DikranjanHePengMinimalCountablyCompactOmegaPowerMinimal ↔ ∀ I : Type, BelowMeasurable I := by
  refine ⟨fun h I ↦ ⟨fun u hu ↦ ?_⟩, fun h D _ _ hm hc ↦ minimal_powers h D hm hc ℕ⟩
  by_contra! hf
  exact fails_of_ultrafilter u hu hf h

end TopologyByExample.OpenProblems.Solutions.MinimalPowers
