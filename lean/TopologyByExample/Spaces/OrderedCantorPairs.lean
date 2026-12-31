/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrderedCantorPairs.Blocks
public import TopologyByExample.Theorems.OrderedCantorPairs.Connected
public import TopologyByExample.Spaces.OrderedCantorPairs.Density
public import TopologyByExample.Spaces.OrderedCantorPairs.Motion
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalCountability
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# A homogeneous strongly Choquet W-space with only trivial compact continua

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

open Extension Cardinal

theorem model_strong : StronglyConnectedSpace Model := by
  have := punctured
  exact Extension.strong

theorem model_punctiform : PunctiformSpace Model := Extension.punctiform

theorem model_not_t2 : ¬T2Space Model := by
  intro h
  have := punctured
  obtain ⟨x, y, hn⟩ := exists_pair_ne Model
  exact hn (Extension.constant id continuous_id x y)

theorem model_not_compact : ¬CompactSpace Model := by
  intro h
  obtain ⟨D, hc, hd, he⟩ := many_tips
  exact aleph0_lt_continuum.not_ge
    (he.trans (mk_le_aleph0_iff.mpr (hc.isCompact.finite hd).countable))

/-- Countable supports indexed by real-labelled blocks, with infinitely
many new points among the entries. -/
abbrev Space := ↥(layer (ℝ × ℕ) origin marked)

instance : Nonempty Space :=
  Set.nonempty_coe_sort.mpr (Layer.nonempty origin marked_nonempty)

instance : Nontrivial Space := by
  obtain ⟨x⟩ := (inferInstance : Nonempty Space)
  obtain ⟨a, ha⟩ := exists_ne (x.val (0, 0))
  refine ⟨⟨Layer.line x (0, 0) a, x, fun he ↦ ha ?_⟩⟩
  exact (Layer.line_apply x (0, 0) a).symm.trans (congrArg (fun y : Space ↦ y.val (0, 0)) he)

theorem homogeneous : HomogeneousSpace Space :=
  Layer.homogeneous origin_old two_parts

theorem w : WSpace Space := by
  have := model_locally_metrizable
  have : FirstCountableTopology Model := LocallyMetrizableSpace.first_countable
  have : WSpace Model := WSpace.of_first
  exact Layer.w

theorem choquet : StronglyChoquetSpace Space := by
  have := model_choquet
  exact Layer.choquet marked_nonempty

theorem space_punctiform : PunctiformSpace Space :=
  punctiform _ (fun _ ↦ model_punctiform)

theorem space_strong : StronglyConnectedSpace Space :=
  (Layer.changes _ _ _).strong (fun _ ↦ model_strong)

/-- Even maps into arbitrary Hausdorff spaces are constant. -/
theorem constant {T : Type*} [TopologicalSpace T] [T2Space T]
    (f : Space → T) (hf : Continuous f) (x y : Space) : f x = f y := by
  have := punctured
  exact (Layer.changes _ _ _).constant (fun _ ↦ Extension.constant) f hf x y

theorem nowhere : NowhereLocallyCompactSpace Space := Layer.nowhere model_not_compact

theorem not_locally_hausdorff : ¬LocallyHausdorffSpace Space :=
  Layer.not_locally_hausdorff origin marked_nonempty model_not_t2

theorem not_pi : ¬CountablePiCharacter Space := Layer.not_pi origin marked_nonempty

theorem not_separable : ¬SeparableSpace Space := Layer.not_separable origin marked_nonempty

theorem ccc : ∀ S : Set (Set Space), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  have := model_separable
  exact Layer.ccc marked_nonempty

theorem not_dispersion : ¬HasCountableDispersionSet Space := by
  have := model_strong
  exact Layer.not_dispersion origin marked_nonempty

theorem motion : ¬HomeomorphismFixedPointProperty Space :=
  (Layer.changes _ _ _).motion (0, 0) move moved

theorem blocks : ∃ D : Set Space, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rw [← mk_real]
  exact Layer.blocks ℝ origin_old marked_nonempty

theorem model_local_order : LocallyOrderableSpace Model := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, ho, hx, ⟨e⟩⟩ := charts x
  exact ⟨U, ho.mem_nhds hx,
    (Homeomorph.linearlyOrderable_iff e).mpr CompactHausdorff.cantorSet_linearlyOrderable⟩

theorem model_local_second : LocallySecondCountableSpace Model := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, ho, hx, ⟨e⟩⟩ := charts x
  exact ⟨U, ho.mem_nhds hx, e.isEmbedding.secondCountableTopology⟩

theorem model_prespectral : PrespectralSpace Model := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x V hx hv ↦ ?_⟩
  obtain ⟨U, ho, hx', ⟨e⟩⟩ := charts x
  have := e.isEmbedding.t2Space
  have := e.symm.compactSpace
  have := e.symm.totallyDisconnectedSpace
  let z : U := ⟨x, hx'⟩
  obtain ⟨B, hb, hz, hs⟩ := exists_isClopen_mem_of_isOpen
    (hv.preimage continuous_subtypeVal) (show z.val ∈ V from hx)
  exact ⟨_, ⟨ho.isOpenMap_subtypeVal B hb.2, hb.1.isCompact.image continuous_subtypeVal⟩,
    ⟨z, hz, rfl⟩, image_subset_iff.mpr hs⟩

end TopologyByExample.OrderedCantorPairs
