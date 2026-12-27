/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BellamyMonotone.Jones
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.TinyBundle020
public import Mathlib.Topology.Metrizable.Urysohn

/-!
# A discontinuity criterion for Jones's set function after a collapse

Collapse a closed connected set met by every continuum with interior. A connected
set crossing the collapsed set witnesses discontinuity at the resulting point if some
disjoint continuum has an interior point outside the collapsed set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {A : Set X}

namespace Collapse

/-- Collapsing a connected set gives a monotone map. -/
theorem isConnected_fiber (ha : IsConnected A) (z : Collapse A) :
    IsConnected (mk A ⁻¹' {z}) := by
  obtain ⟨x, rfl⟩ := surjective_mk z
  by_cases hx : x ∈ A
  · have he : mk A ⁻¹' {mk A x} = A :=
      Set.ext fun _ ↦ ⟨fun h ↦ mem_of_mk_eq_mk_of_mem h hx, fun h ↦ mk_eq_mk_of_mem h hx⟩
    rw [he]
    exact ha
  · have he : mk A ⁻¹' {mk A x} = {x} := by
      ext y
      change mk A y = mk A x ↔ y = x
      exact ⟨fun h ↦ (eq_of_mk_eq_mk_of_notMem h.symm hx).symm, congrArg (mk A)⟩
    rw [he]
    exact isConnected_singleton

/-- A closed-set collapse of a compact Hausdorff space is Hausdorff. -/
theorem hausdorff [CompactSpace X] [T2Space X] (ha : IsClosed A) : T2Space (Collapse A) := by
  have := t1Space ha
  have := normalSpace ha
  have : T4Space (Collapse A) := ⟨⟩
  infer_instance

/-- A closed-set collapse of a compact metrizable space is metrizable. -/
theorem metrizable [CompactSpace X] [MetrizableSpace X] (ha : IsClosed A) :
    MetrizableSpace (Collapse A) := by
  let _ := metrizableSpaceMetric X
  have := hausdorff ha
  have : SecondCountableTopology (Collapse A) :=
    secondCountable_of_compact_surjection continuous_mk surjective_mk
  exact metrizableSpace_of_t3_secondCountable _

end Collapse

namespace Jones

open Collapse

variable [CompactSpace X] [T2Space X]

/-- Every continuum neighborhood of the quotient contains the collapsed point if
every continuum neighborhood upstairs meets the collapsed set. -/
theorem T_collapse_point (ha : IsClosed A) (hc : IsConnected A) (ht : T A = univ)
    {e : X} (he : e ∈ A) : T {mk A e} = univ := by
  have := hausdorff ha
  apply eq_univ_of_forall
  intro z K hK hconn hz
  obtain ⟨x, rfl⟩ := surjective_mk z
  have hx : x ∈ interior (mk A ⁻¹' K) :=
    mem_interior_iff_mem_nhds.mpr (continuous_mk.continuousAt.preimage_mem_nhds
      (mem_interior_iff_mem_nhds.mp hz))
  have hp : IsPreconnected (mk A ⁻¹' K) :=
    isPreconnected_preimage_of_connectedFibers (isClosedMap_mk ha)
      (fun y ↦ (isConnected_fiber hc y).isPreconnected)
      hconn.isPreconnected (fun _ _ ↦ surjective_mk _)
  obtain ⟨a, haK, haA⟩ := (show x ∈ T A by rw [ht]; trivial) _
    (hK.isClosed.preimage continuous_mk).isCompact ⟨⟨x, interior_subset hx⟩, hp⟩ hx
  exact ⟨mk A a, haK, mk_eq_mk_of_mem haA he⟩

/-- A connected set meeting the collapsed set and its complement witnesses a failure
of lower Vietoris continuity if a disjoint continuum has interior off the collapse. -/
theorem not_continuous_collapse (ha : IsClosed A) (hc : IsConnected A) (ht : T A = univ)
    {P K : Set X} (hp : IsPreconnected P) (he : (P ∩ A).Nonempty) (hx : (P \ A).Nonempty)
    (hk : IsCompact K) (hn : IsConnected K) (hy : (interior K \ A).Nonempty)
    (hd : Disjoint P K) : ¬ Continuous (hyperspace (X := Collapse A)) := by
  intro h
  obtain ⟨e, heP, heA⟩ := he
  let L := mk A '' K
  let H := {z : Collapse A | (T {z} ∩ interior L).Nonempty}
  have ho : IsOpen H := isOpen_hit_singleton h isOpen_interior
  have hw : (interior L).Nonempty := by
    have hu : IsOpen (mk A '' (interior K \ A)) :=
      isOpen_image_mk (isOpen_interior.sdiff ha) (fun _ hu hf ↦ (hu.2 hf).elim)
    exact (hy.image _).mono (interior_maximal
      (image_mono (show interior K \ A ⊆ K from fun _ hz ↦ interior_subset hz.1)) hu)
  have hmem : mk A e ∈ H := by
    change (T {mk A e} ∩ interior L).Nonempty
    rw [T_collapse_point ha hc ht heA, univ_inter]
    exact hw
  obtain ⟨b, hb, hbH, hbA⟩ := hp (mk A ⁻¹' H) Aᶜ (ho.preimage continuous_mk)
    ha.isOpen_compl (fun x _ ↦ by
      by_cases hxA : x ∈ A
      · exact Or.inl (show mk A x ∈ H by rw [mk_eq_mk_of_mem hxA heA]; exact hmem)
      · exact Or.inr hxA) ⟨e, heP, hmem⟩ hx
  obtain ⟨w, hwT, hwL⟩ := (show mk A b ∈ H from hbH)
  obtain ⟨z, ⟨k, hkK, hke⟩, hzb⟩ :=
    hwT L (hk.image continuous_mk) (hn.image _ continuous_mk.continuousOn) hwL
  have heq : b = k := eq_of_mk_eq_mk_of_notMem
    (hke.trans (mem_singleton_iff.mp hzb)).symm hbA
  exact Set.disjoint_left.mp hd hb (heq.symm ▸ hkK)

end Jones
end TopologyByExample
