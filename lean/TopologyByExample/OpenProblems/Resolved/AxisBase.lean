/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.AxisClopen
import TopologyByExample.OpenProblems.Resolved.SigmaCommute

/-!
# A small base at an original point of the completion

The identity has a base indexed by finite subsets of ω₁. Taking the closures
in any regular space containing the group as a dense subspace still gives a
local base there.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

noncomputable section
open Set Filter Topology
open TopologyByExample.OpenProblems.Resolved.Marker
open TopologyByExample.OpenProblems.Resolved.Amplifier

namespace TopologyByExample.OpenProblems.Resolved.Axis

private def test (F : Finset OmegaOne) : Set X :=
  N label F ×ˢ {s : S OmegaOne | ∀ i ∈ F, s.val i = (1 : S OmegaOne).val i}

private theorem test_mem (F : Finset OmegaOne) : test F ∈ 𝓝 (1 : X) := by
  refine prod_mem_nhds ?_ ((open_test 1 F).mem_nhds (x := 1) (fun _ _ ↦ rfl))
  exact (basis label).nhds_one_hasBasis.mem_iff.mpr ⟨_, ⟨F, rfl⟩, Subset.rfl⟩

private theorem test_sub {W : Set X} (hw : W ∈ 𝓝 (1 : X)) :
    ∃ F : Finset OmegaOne, test F ⊆ W := by
  classical
  obtain ⟨U, hu, V, hv, huv⟩ := mem_nhds_prod_iff.mp hw
  obtain ⟨_, ⟨F, rfl⟩, hf⟩ := (basis label).nhds_one_hasBasis.mem_iff.mp hu
  obtain ⟨D, hd⟩ := small_test hv
  refine ⟨F ∪ D, fun p hp ↦ huv ⟨hf ?_, hd _ ?_⟩⟩
  · exact fun i hi x hx ↦ hp.1 i hi (Finset.mem_union_left _ hx)
  · exact fun i hi ↦ hp.2 i (Finset.mem_union_right _ hi)

/-- A homeomorphic image of the identity in the completion still has
a neighborhood base indexed by the countable ordinals. -/
public theorem base_at {M : Type} [TopologicalSpace M] [RegularSpace M]
    {e : X → M} (he : IsDenseInducing e) (h : M ≃ₜ M) :
    ∃ V : OmegaOne → Set M, (∀ ξ, V ξ ∈ 𝓝 (h (e 1))) ∧
      ∀ U ∈ 𝓝 (h (e 1)), ∃ ξ, V ξ ⊆ U := by
  obtain ⟨a⟩ : Nonempty (Finset OmegaOne ≃ OmegaOne) :=
    Cardinal.eq.mp (Cardinal.mk_finset_of_infinite OmegaOne)
  refine ⟨fun ξ ↦ h '' closure (e '' test (a.symm ξ)), ?_, ?_⟩
  · intro ξ
    exact h.isOpenMap.image_mem_nhds (he.closure_image_mem_nhds (test_mem _))
  · intro U hu
    obtain ⟨C, hc, hC, hsub⟩ := exists_mem_nhds_isClosed_subset
      (h.continuous.continuousAt.preimage_mem_nhds hu)
    obtain ⟨F, hf⟩ := test_sub (he.continuous.continuousAt.preimage_mem_nhds hc)
    refine ⟨a F, ?_⟩
    simp only [a.symm_apply_apply]
    exact image_subset_iff.mpr ((closure_minimal (image_subset_iff.mpr hf) hC).trans hsub)

end TopologyByExample.OpenProblems.Resolved.Axis
