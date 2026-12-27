/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.Bases
import Mathlib.Topology.Instances.Nat

/-!
# Countable products of σ-compact spaces

Code a point of the product by the indices of compact sets covering its
coordinates. A filter with the countable intersection property has a cluster
point in the space of codes. Along an ultrafilter witnessing this, each
coordinate stays in a fixed compact set and hence has a limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Banach

/-- Any countable product of σ-compact spaces is Lindelöf. -/
theorem lindelofSpace_pi_of_sigmaCompact {ι : Type*} [Countable ι] (X : ι → Type*)
    [∀ i, TopologicalSpace (X i)] [∀ i, SigmaCompactSpace (X i)] :
    LindelofSpace (∀ i, X i) := by
  classical
  choose n hn using fun (i : ι) (x : X i) ↦ exists_mem_compactCovering x
  let code (x : ∀ i, X i) (i : ι) := n i (x i)
  constructor
  intro F _ _ _
  have : SecondCountableTopology (ι → ℕ) := inferInstance
  obtain ⟨a, _, ha⟩ := isLindelof_univ (show map code F ≤ 𝓟 univ by simp)
  obtain ⟨U, hU, hu⟩ := mapClusterPt_iff_ultrafilter.mp ha
  have hlim (i : ι) : ∃ x, Tendsto (Function.eval i) U (𝓝 (x : X i)) := by
    have he : ∀ᶠ y in (U : Filter _), code y i = a i :=
      (tendsto_pi_nhds.mp hu i).eventually
        (show ∀ᶠ m in 𝓝 (a i), m = a i by simp [nhds_discrete])
    have hm : compactCovering (X i) (a i) ∈ U.map (Function.eval i) := by
      apply Filter.mem_map.mpr
      filter_upwards [he] with y hy
      rw [← hy]
      exact hn i (y i)
    obtain ⟨x, _, hx⟩ := (isCompact_compactCovering (X i) (a i)).ultrafilter_le_nhds' _ hm
    exact ⟨x, hx⟩
  choose x hx using hlim
  exact ⟨x, mem_univ _, clusterPt_iff_ultrafilter.mpr
    ⟨U, hU, by rw [nhds_pi, le_pi]; exact hx⟩⟩

/-- Countable powers of a continuous image of a closed subspace of a sequence
space over a σ-compact space are Lindelöf. -/
theorem lindelofSpace_powers_of_closed_sequence_image {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [SigmaCompactSpace Y] {C : Set (ℕ → Y)} (hc : IsClosed C)
    {f : C → X} (hf : Continuous f) (hs : Function.Surjective f) (ι : Type*) [Countable ι] :
    LindelofSpace (ι → X) := by
  have : LindelofSpace (ι × ℕ → Y) := lindelofSpace_pi_of_sigmaCompact fun _ ↦ Y
  have : LindelofSpace (ι → ℕ → Y) :=
    LindelofSpace.of_continuous_surjective (f := @Function.curry ι ℕ Y)
      (continuous_pi fun i ↦ continuous_pi fun n ↦ continuous_apply (i, n))
      (fun y ↦ ⟨Function.uncurry y, rfl⟩)
  have : LindelofSpace (ι → C) :=
    (IsClosedEmbedding.piMap (fun _ : ι ↦ hc.isClosedEmbedding_subtypeVal)).LindelofSpace
  refine LindelofSpace.of_continuous_surjective (f := fun y : ι → C ↦ f ∘ y)
    (continuous_pi fun i ↦ hf.comp (continuous_apply i)) fun x ↦ ?_
  choose y hy using fun i ↦ hs (x i)
  exact ⟨y, funext hy⟩

end TopologyByExample.Banach
