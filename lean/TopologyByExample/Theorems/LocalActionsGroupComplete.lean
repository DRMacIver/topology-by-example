/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Tactic.TypeStar

/-!
# Compact separators in topological groups

In a locally connected group, a compact set separating two points of the
same component forces completeness of the left uniformity. A Cauchy
ultrafilter without a limit would translate the separation to a clopen
partition separating two points of a connected set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter TopologicalSpace Topology
open scoped Uniformity

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [Group X] [IsTopologicalGroup X]
  [LocallyConnectedSpace X]

private theorem misses {F : Filter X} (hn : ∀ x, ¬ ClusterPt x F)
    {K : Set X} (hk : IsCompact K) (a x : X) :
    ∃ V ∈ 𝓝 x, IsPreconnected V ∧ ∀ᶠ t in F, ∀ z ∈ V, a⁻¹ * t * z ∉ K := by
  have hcomp : IsCompact ((fun k ↦ a * k / x) '' K) :=
    hk.image ((continuous_const.mul continuous_id).div' continuous_const)
  have hd : Disjoint (𝓝ˢ ((fun k ↦ a * k / x) '' K)) F :=
    hcomp.disjoint_nhdsSet_left.mpr
      fun y _ ↦ disjoint_iff.mpr (not_neBot.mp (hn y))
  obtain ⟨W, ⟨hw, hs⟩, hf⟩ := (hasBasis_nhdsSet _).disjoint_iff_left.mp hd
  let N := (fun p : X × X ↦ a * p.1 / p.2) ⁻¹' W
  have ho : IsOpen N := hw.preimage ((continuous_const.mul continuous_fst).div' continuous_snd)
  have hsub : K ×ˢ ({x} : Set X) ⊆ N := by
    rintro ⟨k, z⟩ ⟨hk', hz⟩
    change z = x at hz
    subst z
    exact hs (mem_image_of_mem _ hk')
  obtain ⟨U, V, _, hv, hu, hx, h⟩ := generalized_tube_lemma hk isCompact_singleton ho hsub
  refine ⟨connectedComponentIn V x, connectedComponentIn_mem_nhds
    (hv.mem_nhds (hx rfl)), isPreconnected_connectedComponentIn, ?_⟩
  filter_upwards [hf] with t ht
  intro z hz hh
  apply ht
  have ht' : a * (a⁻¹ * t * z) / z ∈ W :=
    h (show (a⁻¹ * t * z, z) ∈ U ×ˢ V from ⟨hu hh, connectedComponentIn_subset _ _ hz⟩)
  simpa only [← mul_assoc, mul_inv_cancel, one_mul, mul_div_cancel_right] using ht'

private theorem open_side (F : Ultrafilter X) (hn : ∀ x : X, ¬ ClusterPt x ↑F) (a : X)
    {K A B : Set X} (hk : IsCompact K) (ha : IsOpen A) (hb : IsOpen B)
    (hd : Disjoint A B) (hsub : Kᶜ ⊆ A ∪ B) :
    IsOpen {z : X | ∀ᶠ t in F, a⁻¹ * t * z ∈ A} := by
  rw [isOpen_iff_mem_nhds]
  intro z hz
  obtain ⟨V, hv, hc, ht⟩ := misses hn hk a z
  apply mem_of_superset hv
  intro y hy
  change ∀ᶠ t in F, a⁻¹ * t * y ∈ A
  filter_upwards [ht, (show ∀ᶠ t in F, a⁻¹ * t * z ∈ A from hz)] with t ht' hz'
  let D := (fun u ↦ a⁻¹ * t * u) '' V
  have hD : IsPreconnected D := hc.image _ (continuous_const.mul continuous_id).continuousOn
  have hs : D ⊆ A ∪ B := by
    rintro _ ⟨u, hu, rfl⟩
    exact hsub (ht' u hu)
  by_contra h
  have hj := (hsub (ht' y hy)).resolve_left h
  obtain ⟨_, _, h₁, h₂⟩ := hD A B ha hb hs
    ⟨_, ⟨z, mem_of_mem_nhds hv, rfl⟩, hz'⟩ ⟨_, ⟨y, hy, rfl⟩, hj⟩
  exact disjoint_left.mp hd h₁ h₂

/-- In a locally connected topological group, a compact separator between two
points of a connected set forces completeness for the left uniformity. -/
theorem complete_of_compact_separator {K A B C : Set X} (hk : IsCompact K)
    (ha : IsOpen A) (hb : IsOpen B) (hd : Disjoint A B) (hs : Kᶜ ⊆ A ∪ B)
    (hc : IsPreconnected C) (hx : (C ∩ A).Nonempty) (hy : (C ∩ B).Nonempty) :
    let : UniformSpace X := IsTopologicalGroup.leftUniformSpace X
    CompleteSpace X := by
  let : UniformSpace X := IsTopologicalGroup.leftUniformSpace X
  apply completeSpace_iff_ultrafilter.mpr
  intro F hf
  by_contra! hn
  have hnc : ∀ x, ¬ ClusterPt x ↑F := fun x h ↦ hn x (le_nhds_of_cauchy_adhp hf h)
  obtain ⟨x, hxc, hxa⟩ := hx
  obtain ⟨y, hyc, hyb⟩ := hy
  let U : Set X := {u | u * x ∈ A ∧ u * y ∈ B}
  have hu : U ∈ 𝓝 1 := inter_mem
    ((ha.preimage (continuous_id.mul continuous_const)).mem_nhds (by simpa using hxa))
    ((hb.preimage (continuous_id.mul continuous_const)).mem_nhds (by simpa using hyb))
  have he : {p : X × X | p.1⁻¹ * p.2 ∈ U} ∈ 𝓤 X := preimage_mem_comap hu
  obtain ⟨P, hp, Q, hq, hpq⟩ := Filter.mem_prod_iff.mp (hf.2 he)
  obtain ⟨a, hap⟩ := Filter.nonempty_of_mem hp
  let side (D : Set X) := {z : X | ∀ᶠ t in F, a⁻¹ * t * z ∈ D}
  have hm : ∀ᶠ t in F, a⁻¹ * t ∈ U :=
    mem_of_superset hq fun t ht ↦ hpq (show (a, t) ∈ P ×ˢ Q from ⟨hap, ht⟩)
  have hcov : C ⊆ side A ∪ side B := by
    intro z _
    rcases F.em (fun t ↦ a⁻¹ * t * z ∈ A) with h | h
    · exact Or.inl h
    right
    obtain ⟨V, hv, _, ht⟩ := misses hnc hk a z
    change ∀ᶠ t in F, a⁻¹ * t * z ∈ B
    filter_upwards [ht, h] with t ht' hn'
    exact (hs (ht' z (mem_of_mem_nhds hv))).resolve_left hn'
  obtain ⟨z, _, hz, hz'⟩ := hc (side A) (side B) (open_side F hnc a hk ha hb hd hs)
    (open_side F hnc a hk hb ha hd.symm (by rwa [union_comm])) hcov
    ⟨x, hxc, hm.mono fun _ h ↦ h.1⟩ ⟨y, hyc, hm.mono fun _ h ↦ h.2⟩
  obtain ⟨t, hit, hit'⟩ := (show ∀ᶠ t in F, a⁻¹ * t * z ∈ A ∧ a⁻¹ * t * z ∈ B from
    Filter.Eventually.and hz hz').exists
  exact disjoint_left.mp hd hit hit'

/-- In a metrizable locally connected topological group a compact separator
of a connected set gives complete metrizability. -/
theorem completelyMetrizable_of_compact_separator [MetrizableSpace X]
    {K A B C : Set X} (hk : IsCompact K) (ha : IsOpen A) (hb : IsOpen B)
    (hd : Disjoint A B) (hs : Kᶜ ⊆ A ∪ B) (hc : IsPreconnected C)
    (hx : (C ∩ A).Nonempty) (hy : (C ∩ B).Nonempty) : IsCompletelyMetrizableSpace X := by
  let : UniformSpace X := IsTopologicalGroup.leftUniformSpace X
  have : CompleteSpace X := complete_of_compact_separator hk ha hb hd hs hc hx hy
  have : (𝓤 X).IsCountablyGenerated := by
    change (comap (fun p : X × X ↦ p.1⁻¹ * p.2) (𝓝 (1 : X))).IsCountablyGenerated
    infer_instance
  infer_instance

end TopologyByExample.HomeoGroups
