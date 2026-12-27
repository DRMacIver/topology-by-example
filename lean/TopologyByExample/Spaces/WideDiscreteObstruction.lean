/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscretePadding
public import TopologyByExample.Spaces.RankedSupportSize
public import TopologyByExample.Theorems.DowkerTransfers
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Non-D products indexed by sets at least as large as the continuum

The failure of the D-property is inherited upwards along closed embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal

variable {I Y : Type} [TopologicalSpace Y]

/-- A closed copy of the ranked support example inside a natural-number
power, using the first failed test coordinates. -/
theorem ranked (hi : 𝔠 ≤ #I) :
    ∃ f : RankedSupports.Space → I → ℕ, IsClosedEmbedding f := by
  have : LindelofSpace RankedSupports.Space := RankedSupports.lindelof
  let u : Bool → ℕ := fun b ↦ if b then 1 else 0
  have h : LeftInverse (fun n : ℕ ↦ decide (n = 1)) u := by
    intro b
    cases b <;> rfl
  have he : IsClosedEmbedding u :=
    h.isClosedEmbedding (continuous_of_discreteTopology) (continuous_of_discreteTopology)
  have hE : IsClosedEmbedding (fun x : RankedSupports.Label → Bool ↦ fun i ↦ u (x i)) :=
    IsClosedEmbedding.piMap fun _ ↦ he
  exact into_power (hE.isEmbedding.comp IsEmbedding.subtypeVal)
    RankedSupports.labels_le_continuum hi

/-- A closed copy of the discrete naturals in each factor suffices. -/
theorem not_d {g : ℕ → Y} (hg : IsClosedEmbedding g) (hi : 𝔠 ≤ #I) :
    ¬ VanDouwenDSpace (I → Y) := by
  obtain ⟨f, hf⟩ := ranked hi
  have he : IsClosedEmbedding (fun x : I → ℕ ↦ fun i ↦ g (x i)) :=
    IsClosedEmbedding.piMap fun _ ↦ hg
  exact fun h ↦ RankedSupports.not_vanDouwenDSpace (h.of_closedEmbedding (he.comp hf))

theorem naturals (hi : 𝔠 ≤ #I) : ¬ VanDouwenDSpace (I → ℕ) :=
  not_d IsClosedEmbedding.id hi

theorem reals (hi : 𝔠 ≤ #I) : ¬ VanDouwenDSpace (I → ℝ) := by
  have he : Isometry ((↑) : ℕ → ℝ) := Isometry.of_dist_eq fun a b ↦ by simp [Nat.dist_eq]
  exact not_d he.isClosedEmbedding hi

end TopologyByExample.WideDiscrete
