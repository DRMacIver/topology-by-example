/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCompactSelection
public import TopologyByExample.Theorems.AlphaProductsCompactFinite

/-!
# Fréchet–Urysohn countable products of α₃ spaces

Three different hypotheses supply the clustering condition on a
Fréchet–Urysohn factor. They can be combined in a countable product.
Once each finite subproduct is known to be
Fréchet–Urysohn, the countable product theorem applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]
  [∀ i, FrechetUrysohnSpace (Y i)] [∀ i, Space .three (Y i)]

private theorem finite_frechet [Finite I] (h : ∀ i, Clusters (Y i)) :
    FrechetUrysohnSpace (∀ i, Y i) ∧ Space .three (∀ i, Y i) := by
  refine finite_products (fun Z [_] ↦ FrechetUrysohnSpace Z ∧ Space .three Z) ?_
    (fun e ⟨_, ha⟩ ↦ ⟨e.symm.isInducing.frechetUrysohnSpace, (space_iff e).mp ha⟩) (Y := Y) ?_
  · intro Z _ _
    exact ⟨inferInstance, ⟨fun _ _ hs _ ↦ ((hs 0).2.1 (toFinite _)).elim⟩⟩
  rintro i Z _ ⟨_, ha⟩
  exact ⟨frechet_of_clusters (h i),
    three_prod inferInstance ha⟩

/-- Countable products of Fréchet–Urysohn α₃ spaces with the
clustering condition are strongly Fréchet–Urysohn. -/
theorem strong_pi [Countable I] (h : ∀ i, Clusters (Y i)) :
    StronglyFrechetUrysohn (∀ i, Y i) := by
  refine strong_pi_three (fun i ↦ inferInstance) fun J hJ ↦ ?_
  have : Finite J := hJ.to_subtype
  exact (finite_frechet (Y := fun i : J ↦ Y i) (fun i ↦ h i)).1

/-- The clustering condition can come from different hypotheses
on different factors. -/
theorem strong_mixed [Countable I]
    (h : ∀ i, CoreCompactSpace (Y i) ∨
      (RegularSpace (Y i) ∧ CountablyCompactSpace (Y i)) ∨
      (R1Space (Y i) ∧ PointwiseCountableType (Y i))) :
    StronglyFrechetUrysohn (∀ i, Y i) := by
  refine strong_pi fun i ↦ ?_
  rcases h i with h | ⟨_, _⟩ | ⟨_, ht⟩
  · exact clusters_core
  · exact clusters_regular
  exact clusters_type ht

variable {X : Type*} [TopologicalSpace X] [FrechetUrysohnSpace X] [Space .three X]

/-- The regular countably compact case for countable powers. -/
theorem power [RegularSpace X] [CountablyCompactSpace X] :
    StronglyFrechetUrysohn (ℕ → X) :=
  strong_pi fun _ ↦ clusters_regular

/-- The core-compact case for countable powers. -/
theorem power_core [CoreCompactSpace X] : StronglyFrechetUrysohn (ℕ → X) :=
  strong_pi fun _ ↦ clusters_core

/-- The preregular case of pointwise countable type for countable powers. -/
theorem power_type [R1Space X] (h : PointwiseCountableType X) :
    StronglyFrechetUrysohn (ℕ → X) :=
  strong_pi fun _ ↦ clusters_type h

end TopologyByExample.Alpha.CompactProducts
