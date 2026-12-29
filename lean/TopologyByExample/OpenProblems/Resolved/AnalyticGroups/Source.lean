/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Result

/-!
# The ordinary analytic and sequential formulations

Use Baire space with its usual topology in the parametrization.
When the group is sequential, the sequential coreflection is just
the original topology. This specializes the result to the sequential
groups in Hrušák and Shibakov, Question 23.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.AnalyticGroups

variable {X : Type} [TopologicalSpace X]

open QagtPartQ3

/-- A countable Hausdorff sequential space is remotely sequential. -/
theorem remote_of_sequential [T2Space X] [Countable X] [SequentialSpace X] :
    IsRemotelySequentialSpace X := by
  intro A ha
  have hn : ¬ IsSeqClosed A := fun h ↦ ha h.isClosed
  unfold IsSeqClosed at hn
  push Not at hn
  obtain ⟨s, x, hs, ht, hx⟩ := hn
  have hi : (range s).Infinite := by
    intro hf
    exact hx ((range_subset_iff.mpr hs) (hf.isClosed.mem_of_tendsto ht
      (.of_forall fun n ↦ mem_range_self _)))
  obtain ⟨u, y, hu, hm, hl⟩ := RemoteBoolean.convergent_of_infinite hi
    ht.isCompact_insert_range (subset_insert _ _)
  exact ⟨u, y, hu, fun n ↦ (range_subset_iff.mpr hs) (hm n), hl⟩

/-- The sequential coreflection fixes a sequential space. -/
theorem core_eq [SequentialSpace X] : seqCoreflectionTop X = ‹TopologicalSpace X› := by
  refine le_antisymm (fun A ha ↦ isOpen_generateFrom_of_mem ?_) (le_generateFrom ?_)
  · intro s x hs ht
    exact ha.isClosed_compl.mem_of_tendsto ht (.of_forall hs)
  intro A ha
  exact isClosed_compl_iff.mp (IsSeqClosed.isClosed (fun {_ _} hs ht ↦ ha _ _ hs ht))

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [Countable G] [T2Space G]

/-- The classification with the standard Baire-space coding of analytic topologies. -/
theorem of_codes (φ : (ℕ → ℕ) → G → Bool) (hc : Continuous φ)
    (he : range φ = {f | IsOpen {i | f i = true}}) (hr : IsRemotelySequentialSpace G) :
    FirstCountableTopology G ∨ @IsKOmegaSpace G (seqCoreflectionTop G) :=
  classification hr (parametric φ hc he _)

/-- In the sequential case the original group is first countable or kω. -/
theorem of_sequential [SequentialSpace G] (φ : (ℕ → ℕ) → G → Bool) (hc : Continuous φ)
    (he : range φ = {f | IsOpen {i | f i = true}}) :
    FirstCountableTopology G ∨ IsKOmegaSpace G := by
  have h := of_codes φ hc he remote_of_sequential
  rwa [core_eq] at h

end TopologyByExample.OpenProblems.Resolved.AnalyticGroups
