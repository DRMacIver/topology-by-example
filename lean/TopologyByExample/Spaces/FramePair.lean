/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.FrameAttachment
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.Consolidated.Sweep30Part03
import Mathlib.Topology.Separation.Connected

/-!
# A disconnected rigid sum of two trees of frames

Every puncture of the first tree has only finitely many components. In its attachment,
deleting the first attachment point leaves infinitely many disjoint nonempty clopen sets,
one for each copy attached there. A homeomorphism from the tree to the attachment would
therefore give infinitely many components in one of its punctures.

Both summands are rigid continua. No homeomorphism of their disjoint sum can exchange
the summands, so it must fix each point. Both summands have countable dispersion sets
and only constant paths.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.FramePair

open ArclessAttachment AttachmentModel

/-- The marked tree of sine frames and its repeated attachment as a disjoint sum. -/
abbrev Space := SineTree.Space ⊕ FrameAttachment SineTree.Space

private theorem not_homeomorphic_attach (M : AttachmentModel)
    {X : Type*} [TopologicalSpace X] [PolishSpace X] (hn : ¬Subsingleton X)
    (hfin : ∀ x : X, Finite (ConnectedComponents ({x}ᶜ : Set X))) :
    ¬Nonempty (X ≃ₜ M.attach X) := by
  let : PolishSpace M.carrier := M.polish
  let : Nontrivial M.carrier := M.nontrivial
  refine M.transfer (fun Y ↦ ¬Nonempty (X ≃ₜ Y)) hn ?_
  rintro d _ ⟨e⟩
  let D := repeatSeq d
  let x := e.symm (core D M.roots (d 0))
  let f : ({x}ᶜ : Set X) → ArclessAttachment.Space D M.roots := fun y ↦ e y.val
  let j (k : ℕ) := Nat.pair 0 k
  have hj (k : ℕ) : repeatSeq d (j k) = d 0 := by simp [j, repeatSeq]
  have hc (k : ℕ) : IsClopen (f ⁻¹' active D M.roots (j k)) := by
    refine clopen_active (e.continuous.comp continuous_subtypeVal) ?_
    intro y hy
    rw [comp_apply, hj] at hy
    exact y.property (e.injective (hy.trans (e.apply_symm_apply _).symm))
  have hex (k : ℕ) : ∃ y, f y ∈ active D M.roots (j k) := by
    obtain ⟨t, ht⟩ := exists_ne (M.roots (j k))
    let z := leaf D M.roots (j k) t
    have hz : z ∈ active D M.roots (j k) := active_leaf ht
    have hne : e.symm z ≠ x := fun he ↦
      not_core_of_active hz ⟨d 0, (e.symm.injective he).symm⟩
    exact ⟨⟨e.symm z, hne⟩, by simpa only [f, Homeomorph.apply_symm_apply] using hz⟩
  choose y hy using hex
  let g : ℕ → ConnectedComponents ({x}ᶜ : Set X) := fun k ↦ ConnectedComponents.mk (y k)
  have hg : Injective g := by
    intro i k hik
    have h : y i ∈ connectedComponent (y k) := ConnectedComponents.coe_eq_coe'.mp hik
    have hjik : j i = j k := active_unique (hy i) ((hc k).connectedComponent_subset (hy k) h)
    simpa only [j, Nat.unpair_pair] using congrArg (fun n ↦ (Nat.unpair n).2) hjik
  let := hfin x
  exact not_finite_iff_infinite.mpr (inferInstance : Infinite ℕ) (Finite.of_injective g hg)

attribute [local instance] SineTree.polish SineTree.connected SineTree.nontrivial
  SineTree.compact SineTree.rigid

private theorem hn : ¬Subsingleton SineTree.Space :=
  not_subsingleton_iff_nontrivial.mpr SineTree.nontrivial

/-- The summands are distinguished by the numbers of components of point complements. -/
theorem not_homeomorphic : ¬Nonempty (SineTree.Space ≃ₜ FrameAttachment SineTree.Space) :=
  not_homeomorphic_attach frameModel hn SineTree.finite_puncture

local instance : PolishSpace (FrameAttachment SineTree.Space) := frameModel.polish_of_polish hn
local instance : CompactSpace (FrameAttachment SineTree.Space) :=
  (frameModel.compact_iff hn).mpr SineTree.compact
local instance : Nontrivial (FrameAttachment SineTree.Space) := by
  apply not_subsingleton_iff_nontrivial.mp
  exact fun _ ↦ frameModel.not_punctiform hn PolishSpaces.punctiform_of_subsingleton
local instance : ConnectedSpace (FrameAttachment SineTree.Space) :=
  { (frameModel.connected_iff hn).mpr SineTree.connected.toPreconnectedSpace with
    toNonempty := inferInstance }

/-- A finite disjoint sum of compact spaces is compact. -/
theorem compact : CompactSpace Space := by unfold Space; infer_instance

/-- The two Polish summands give a metrizable sum. -/
theorem metrizable : MetrizableSpace Space := by unfold Space; infer_instance

/-- Every path is contained in one summand and constant there. -/
theorem tpd : TotallyPathDisconnectedSpace Space :=
  totallyPathDisconnectedSpace_sum_iff.mpr ⟨SineTree.tpd, (frameModel.tpd_iff hn).mpr SineTree.tpd⟩

/-- Countable dispersion sets in both summands give one in the sum. -/
theorem dispersion : HasCountableDispersionSet Space :=
  PolishSpaces.sum_hasCountableDispersionSet_iff.mpr
    ⟨SineTree.dispersion, (FrameAttachment.dispersion_iff hn).mpr SineTree.dispersion⟩

/-- The two summands separate the space. -/
theorem not_connected : ¬PreconnectedSpace Space := not_preconnectedSpace_sum

/-- The disjoint sum contains distinct points. -/
theorem nontrivial : Nontrivial Space := by unfold Space; infer_instance

/-- The first summand is nonempty. -/
theorem nonempty : Nonempty Space := nontrivial.to_nonempty

/-- The first summand is a nondegenerate continuum. -/
theorem not_punctiform : ¬PunctiformSpace Space := by
  intro h
  let i : SineTree.Space → Space := Sum.inl
  have hi : Continuous i := continuous_inl
  have hs := h.out (range i) (isCompact_range hi) (isPreconnected_range hi)
  obtain ⟨x, y, hxy⟩ := exists_pair_ne SineTree.Space
  exact hxy (Sum.inl_injective (hs (mem_range_self x) (mem_range_self y)))

private theorem no_isolated_in_component {X : Type*} [TopologicalSpace X] [T1Space X]
    [Nontrivial X] [ConnectedSpace X] : ¬HasIsolatedPoint X := by
  rintro ⟨x, hx⟩
  exact dense_compl_singleton_iff_not_open.mp (dense_compl_singleton x) hx

/-- An isolated point would be isolated in a nondegenerate continuum. -/
theorem no_isolated : ¬HasIsolatedPoint Space :=
  fun h ↦ (PolishSpaces.sum_hasIsolatedPoint_iff.mp h).elim
    no_isolated_in_component no_isolated_in_component

/-- Homeomorphisms preserve the two distinct components and are trivial on each. -/
theorem rigid : RigidSpace Space := by
  let := frameModel.rigid_of_polish hn
  exact OpenProblems.Solutions.Sweep30F2Toolkit.rigid_sum_of_connected_not_homeomorph
    not_homeomorphic

end TopologyByExample.FramePair
