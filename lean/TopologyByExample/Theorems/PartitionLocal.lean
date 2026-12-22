/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInflationPoints
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.PseudoProperties

/-!
# Local injective paths and countable dispersion in partition spaces

The blocks are open indiscrete sets. Each must be a singleton or large
enough for an injective path if the space is locally injectively path
connected. A dispersion set leaves at most one point of each block.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.IndiscreteFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X} (h : IndiscreteFibres m p) [DiscreteTopology X]

include h

/-- Local injective paths exist exactly when every nonsingleton block has at
least continuum many points. -/
theorem partition_paths :
    LocallyInjectivelyPathConnectedSpace Y ↔ ∀ x, m x ≠ 1 → 𝔠 ≤ m x := by
  constructor
  · intro hy x hx
    obtain ⟨y, rfl⟩ := h.surjective x
    refine le_of_not_gt fun hs ↦ hx ?_
    rw [← h.size] at hs
    have ho := (isOpen_discrete ({p y} : Set X)).preimage h.inducing.continuous
    have hc := hy.isClopen_singleton_of_small_open ho hs (show y ∈ p ⁻¹' {p y} from rfl)
    exact ((h.isOpen_singleton_iff y).mp hc.2).2
  intro hm
  have : PartitionTopologySpace X := PartitionTopologySpace.of_discrete
  have : PartitionTopologySpace Y := PartitionTopologySpace.of_inducing h.inducing
  have : AlexandrovDiscrete Y := PartitionTopologySpace.alexandrov
  apply locallyInjectivelyPathConnected_of_indiscrete_generizations
  intro y hy
  refine ⟨p ⁻¹' {p y}, ?_, ?_, ?_⟩
  · intro z hz
    exact mem_nhdsKer_singleton.mpr (h.inseparable_iff.mpr hz).specializes
  · refine IndiscreteTopology.of_forall_inseparable fun z w ↦ ?_
    exact (subtype_inseparable_iff z w).mpr (h.inseparable_iff.mpr
      ((show p z = p y from z.property).trans (show p w = p y from w.property).symm))
  · change 𝔠 ≤ #{z // p z = p y}
    rw [h.size]
    refine hm _ fun he ↦ hy ?_
    exact ⟨(h.isClosed_singleton_iff _).mpr ⟨isClosed_discrete _, he⟩,
      (h.isOpen_singleton_iff _).mpr ⟨isOpen_discrete _, he⟩⟩

/-- A partition space has a countable dispersion set exactly when every block
is countable and only countably many blocks are nonsingletons. -/
theorem partition_dispersion :
    HasCountableDispersionSet Y ↔ (∀ x, m x ≤ ℵ₀) ∧ #{x // m x ≠ 1} ≤ ℵ₀ := by
  constructor
  · intro hy
    obtain ⟨D, hc, hd⟩ := hy.exists_set
    have hsub (x : X) : (p ⁻¹' {x} \ D).Subsingleton := by
      apply hd (p ⁻¹' {x} \ D) (fun _ hz ↦ hz.2)
      apply h.inducing.isPreconnected_image.mp
      exact (subsingleton_singleton.anti (image_subset_iff.mpr sdiff_subset)).isPreconnected
    constructor
    · intro x
      exact (h.countable_fibre x).mp ((hsub x).countable.of_sdiff hc)
    · change #({x | m x ≠ 1} : Set X) ≤ ℵ₀
      apply le_aleph0_iff_set_countable.mpr
      apply (hc.image p).mono
      intro x hx
      by_contra hmiss
      apply hx
      refine (h.singleton_iff _).mpr ⟨fun z w ↦ Subtype.ext (hsub x ?_ ?_)⟩
      · exact ⟨z.property, fun hz ↦ hmiss ⟨_, hz, z.property⟩⟩
      · exact ⟨w.property, fun hw ↦ hmiss ⟨_, hw, w.property⟩⟩
  rintro ⟨hm, hn⟩
  let D := p ⁻¹' {x | m x ≠ 1}
  have hc : D.Countable := by
    have hs : {x | m x ≠ 1}.Countable := le_aleph0_iff_set_countable.mp hn
    unfold D
    rw [← biUnion_of_singleton {x | m x ≠ 1}, preimage_iUnion₂]
    exact hs.biUnion fun x _ ↦ (h.countable_fibre x).mpr (hm x)
  refine ⟨D, hc, ?_⟩
  intro A hA ha y hy z hz
  have he : p y = p z :=
    (ha.image p h.inducing.continuous.continuousOn).subsingleton
      (mem_image_of_mem p hy) (mem_image_of_mem p hz)
  have hs : m (p z) = 1 := not_ne_iff.mp (hA hz)
  exact mem_singleton_iff.mp
    (((h.preimage_singleton_iff z).mpr hs) ▸ (show y ∈ p ⁻¹' {p z} from he))

end TopologyByExample.IndiscreteFibres
