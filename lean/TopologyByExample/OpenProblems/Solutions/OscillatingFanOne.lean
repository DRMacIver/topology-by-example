/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import all TopologyByExample.OpenProblems.Solutions.OscillatingFanRigid
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanDimension
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanRays
import all TopologyByExample.OpenProblems.Solutions.OscillatingFan
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanCone
import TopologyByExample.OpenProblems.Solutions.OscillatingFanPinch
import TopologyByExample.OpenProblems.Solutions.OscillatingFanThinRigid
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.OpenProblems.PolishProfiles

/-!
# A rigid one-dimensional Polish dispersion space without the fixed-point property

The exceptional part of the fan consists of countably many heights. Each
quasicomponent still accumulates at each of its points after those heights
are omitted. Thus the dimension reduction preserves the marker argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.MarkerSpace TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Solutions.OscillatingFan

noncomputable section

open PolishProfiles

/-- TBE-OP-6556. Removing one exceptional rectangle preserves rigidity and
leaves a one-dimensional space. -/
public theorem op6556 : PolishProfile1001110000011000001000001001111 := by
  let := upgradeIsCompletelyMetrizable Keep
  have : PolishSpace Z := isClosed_singleton.isOpen_compl.isGδ.polishSpace
  have : PolishSpace (W ℕ) := by
    have := (isGδ_W ℕ).isCompletelyMetrizableSpace
    exact ⟨⟩
  have := z_nonempty
  have : TotallyDisconnectedSpace Z := totallyDisconnectedSpace_subtype_iff.mpr disp
  obtain ⟨D, hD, h₁, h₂⟩ := keep_pieces
  let B := {x : Z | (inj x).ht ∈ D}
  have hb : Split B :=
    ⟨hD.isGδ_compl.preimage (cont_height.comp inj_emb.continuous),
      zeroDimensionalSpace_preimage h₁ fun _ h ↦ h.2,
      zeroDimensionalSpace_preimage h₂ fun _ h ↦ h.2⟩
  obtain ⟨S, T, hs, hr, hd, ht, U, V, huv, hu, hv⟩ := thin_one hb (crowded_avoid hD)
  let j := @Subtype.val _ (· ∈ (data ℕ).carrier)
  have hj : IsEmbedding j := isEmbedding_val ℕ
  let X := Pinch.space j S
  have : PolishSpace X := Pinch.polish j S hj hs
  have : PreconnectedSpace X := Pinch.connected j S ht hj hd
  have : HasDispersionPoint X := { exists_point := ⟨_, Pinch.dispersion j S hj⟩ }
  have nf : ¬FixedPointProperty X := Pinch.no_fpp j S ht hd.nonempty no_fixed
  have nh : ¬HomogeneousSpace X := by
    intro h
    have : Subsingleton X := homogeneous_hasDispersionPoint_t1_subsingleton
    obtain ⟨x, -⟩ := HasDispersionPoint.exists_point (X := X)
    exact nf ⟨fun _ _ ↦ ⟨x, Subsingleton.elim _ _⟩⟩
  refine ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ?_, hasDispersionPoint_hasCountableDispersionSet, nf, nh, ?_, ?_, ?_,
    Pinch.rigid j S hj hr, ?_⟩
  · exact ⟨fun _ hk ↦ isTotallyDisconnected_of_isCompact_of_biconnectedSpace hk _ Subset.rfl⟩
  · exact fun h ↦ nh ⟨fun x y ↦ let ⟨e, he, _⟩ := h.out x y; ⟨e, he⟩⟩
  · exact fun _ ↦ nh connected_secondCountable_baire_countableDenseHomogeneous_homogeneous
  · rintro ⟨_, _⟩
    exact nh ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩⟩
  · let p : X := Pinch.apex j S
    have hcov : ∃ A B : Set ({p}ᶜ : Set X),
        A ∪ B = univ ∧ ZeroDimensionalSpace A ∧ ZeroDimensionalSpace B := by
      unfold p
      rw [← Pinch.range_incl]
      let e := (Pinch.embedding_incl j S hj).toHomeomorph
      exact ⟨e '' U, e '' V, by rw [← image_union, huv, image_univ, e.surjective.range_eq],
        zeroDimensionalSpace_image e.isInducing hu, zeroDimensionalSpace_image e.isInducing hv⟩
    obtain ⟨A, B, hab, _, _⟩ := exists_two_zeroDimensional_cover_insert_point p hcov
    exact dimAtMostOne_of_union_two_zeroDimensional A B hab

end

end TopologyByExample.OpenProblems.Solutions.OscillatingFan
