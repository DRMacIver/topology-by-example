/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCountableBases
public import TopologyByExample.Theorems.AlphaFilterTraces

/-!
# Finite fan strategies leave only the third α-gap

For Fréchet–Urysohn spaces a Markov strategy with finite responses gives
Ramsey selection. The upper tier holds precisely when the countable
subspaces all have countable bases. On a countable space the third gap
therefore separates finite and singleton winning strategies whenever II
can win the finite game at all points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

open Games

variable {X : Type*} [TopologicalSpace X] {f : ℕ → X}

/-- The countably many compact families of opens yield a winning
strategy even if the space is not Fréchet–Urysohn. -/
theorem fanMarkov_of_sigmaCompact_opens (hf : Surjective f)
    (ha : IsSigmaCompact (openCodes f)) (x : X) : FanMarkov .fin x :=
  fanMarkov_fin_iff.mpr (sigmaCompact_neighbourhoodCodes_of_opens hf ha x)

variable [FrechetUrysohnSpace X]

/-- The lower tier follows, and the upper tier can be recognized by
countable subspaces. -/
theorem fanMarkov_profile (h : ∀ x : X, FanMarkov .fin x) :
    Ramsey X ∧ Space .three X ∧
    List.TFAE [Space .one X, Space .half X, Space .two X, StrictlyFrechetUrysohn X,
      ∀ D : Set X, D.Countable → SecondCountableTopology D] := by
  obtain ⟨hu, hl⟩ := analytic_supports (X := X) fun x f _ ↦ Or.inr ((h x).analytic_avoidance f)
  have hr : Ramsey X := (hl.out 2 4).mp (fanTightness h).alphaFour
  exact ⟨hr, hr.three, hu⟩

/-- On a countable Fréchet–Urysohn space with finite winning strategies,
the third gap occurs precisely when a singleton strategy fails somewhere. -/
theorem fanHistory_profile [Countable X] (h : ∀ x : X, FanHistory .fin x) :
    Ramsey X ∧ Space .three X ∧
    List.TFAE [Space .one X, Space .half X, Space .two X, StrictlyFrechetUrysohn X,
      FirstCountableTopology X, SecondCountableTopology X, ∀ x : X, FanHistory .one x] := by
  obtain ⟨hr, ht, hu⟩ := fanMarkov_profile fun x ↦ fanHistory_iff.mp (h x)
  refine ⟨hr, ht, ?_⟩
  tfae_have 1 → 2 := one_half
  tfae_have 2 → 3 := half_two
  tfae_have 3 ↔ 4 := hu.out 3 4
  tfae_have 3 → 6 := fun h ↦ by
    have h' : ∀ D : Set X, D.Countable → SecondCountableTopology D := (hu.out 3 5).mp h
    have := h' univ (to_countable _)
    exact (Homeomorph.Set.univ X).symm.isEmbedding.secondCountableTopology
  tfae_have 6 → 5 := fun _ ↦ inferInstance
  tfae_have 5 → 1 := fun _ ↦ firstCountable
  tfae_have 5 ↔ 7 := ⟨fun _ _ ↦ fanHistory_one_iff.mpr (by infer_instance),
    fun h ↦ ⟨fun x ↦ fanHistory_one_iff.mp (h x)⟩⟩
  tfae_finish

/-- In particular every countable Fréchet–Urysohn space with Fσ topology
is Ramsey and hence α₃. -/
theorem ramsey_of_sigmaCompact_opens (hf : Surjective f) (ha : IsSigmaCompact (openCodes f)) :
    Ramsey X :=
  (fanMarkov_profile (fanMarkov_of_sigmaCompact_opens hf ha)).1

end TopologyByExample.Alpha
