/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermObstructions
public import TopologyByExample.Theorems.ClosedRefinements
public import TopologyByExample.Theorems.PairVectors
public import TopologyByExample.Spaces.NaturalsContinuumPower

/-!
# Point-countable refinements and closed subpowers

In the full symmetric group use the separable nonnormal subpower of
weight ℵ₁. In the countably supported group both point-countable and
submetacompact refinements would contradict noncompactness of the
closed countably compact subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal Function

theorem restrict_power {J I : Type} [Nonempty J] (e : J ↪ I) :
    ∃ (i : (J → ℕ) → (I → ℕ)) (r : (I → ℕ) → (J → ℕ)),
      IsClosedEmbedding i ∧ Continuous r ∧ LeftInverse r i := by
  let i (f : J → ℕ) := f ∘ invFun e
  let r (g : I → ℕ) := g ∘ e
  have hi : Continuous i := continuous_pi fun _ ↦ continuous_apply _
  have hr : Continuous r := continuous_pi fun _ ↦ continuous_apply _
  have hl : LeftInverse r i := fun f ↦ funext fun j ↦ congrArg f (leftInverse_invFun e.injective j)
  exact ⟨i, r, hl.isClosedEmbedding hr hi, hr, hl⟩

theorem naturals_not_meta {I : Type} (h : ¬ Countable I) : ¬ MetaLindelofSpace (I → ℕ) := by
  let J := (ℵ₁ : Cardinal.{0}).out
  have hj : #J = ℵ₁ := mk_out _
  have ht : ℵ₀ < #J := aleph_one_le_iff.mp hj.ge
  have := aleph0_lt_mk_iff.mp ht
  obtain ⟨e⟩ : Nonempty (J ↪ unitInterval) := hj.le.trans
    (aleph_one_le_continuum.trans mk_unitInterval.ge)
  obtain ⟨_, r, _, hr, hl⟩ := restrict_power e
  have := NaturalsContinuumPower.separableSpace
  have : SeparableSpace (J → ℕ) := hl.surjective.denseRange.separableSpace hr
  obtain ⟨j⟩ : Nonempty (J ↪ I) :=
    hj.le.trans (aleph_one_le_iff.mpr (lt_of_not_ge fun he ↦ h (mk_le_aleph0_iff.mp he)))
  obtain ⟨_, _, he, -⟩ := restrict_power j
  intro hm
  have := he.metaLindelofSpace
  have := lindelof_of_separable_metaLindelof (X := J → ℕ)
  exact StoneProduct.not_normalSpace (ι := J) (fun h ↦ ht.not_ge mk_le_aleph0) inferInstance

namespace Data

variable (d : Data)

theorem full_not_meta (h : d.Full) (hi : ¬Countable d.I) :
    ¬MetaLindelofSpace d.Space := by
  obtain ⟨e⟩ : Nonempty (d.I × ℕ ≃ d.I) := by
    rw [← Cardinal.eq, mk_prod, lift_id, lift_id, mk_nat, mk_mul_aleph0_eq]
  obtain ⟨_, _, he, -⟩ := d.full_retract e 0 h
  intro hn
  exact naturals_not_meta hi he.metaLindelofSpace

theorem restricted_not_meta (hs : d.Supported) (hc : d.ContainsCountable)
    (hi : ¬Countable d.I) : ¬MetaLindelofSpace d.Space := by
  obtain ⟨X, _, _, he, _, hn⟩ := d.restricted_obstruction hs hc hi
  intro hp
  have := he.metaLindelofSpace
  exact hn compactSpace_of_meta

theorem restricted_not_submeta (hs : d.Supported) (hc : d.ContainsCountable)
    (hi : ¬Countable d.I) : ¬SubmetacompactSpace d.Space := by
  obtain ⟨X, _, _, he, _, hn⟩ := d.restricted_obstruction hs hc hi
  intro hp
  have := he.submetacompactSpace
  exact hn compactSpace_of_submeta

end Data

end TopologyByExample.PointwisePerm
