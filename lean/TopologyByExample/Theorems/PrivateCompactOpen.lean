/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateAlex
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.PrivateConvergence
import all TopologyByExample.Theorems.PrivateGroup

/-!
# Compact-open group operations on private extensions

Fixing a leaf forces the original point below it to specialize to its
image. This gives an open test for inverse evaluation at the original
point. This test controls all its generalisations at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

attribute [local instance] compactOpenHomeoTopology

variable {X : Type*} [TopologicalSpace X]

/-- To test inverse evaluation in an open set, it suffices to control
one point of that set whose generalisations contain a neighbourhood. -/
theorem compactOpen_of_neighbourhood_stabilizers [LocallyCompactSpace X]
    (hb : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ z ∈ U, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y ⤳ z)
    (h : ∀ x : X, ∃ a : X, IsOpen {a} ∧ ∀ k : X ≃ₜ X, k a = a → x ⤳ k x) :
    CompactOpenHomeoGroup X := by
  constructor
  · rw [continuous_induced_rng]
    have hc : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦
        (p.1.toContinuousMap, p.2.toContinuousMap)) :=
      (continuous_induced_dom.comp continuous_fst).prodMk
        (continuous_induced_dom.comp continuous_snd)
    exact ContinuousMap.continuous_comp'.comp hc
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  refine continuous_def.mpr fun U hu ↦ isOpen_prod_iff.mpr ?_
  intro f x hx
  obtain ⟨z, hz, V, hv, hxv, hyz⟩ := hb x _ (hu.preimage f.symm.continuous) hx
  obtain ⟨a, ha, hs⟩ := h z
  have ev : Continuous (fun g : C(X, X) ↦ g (f.symm a)) := continuous_eval_const _
  have he : Continuous (fun g : X ≃ₜ X ↦ g (f.symm a)) :=
    ev.comp (show Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
      continuous_induced_dom)
  refine ⟨_, V, ha.preimage he, hv, f.apply_symm_apply a, hxv, ?_⟩
  rintro ⟨g, y⟩ ⟨hg, hy⟩
  have hxy : y ⤳ g (f.symm z) := (hyz y hy).trans (hs (f.symm.trans g) hg)
  have hi := hxy.map g.symm.continuous
  rw [g.symm_apply_apply] at hi
  exact hi.mem_open hu hz

/-- On an Alexandrov space, inverse evaluation is continuous if each point
specializes to all its images under the stabilizer of some isolated point. -/
theorem compactOpen_of_isolated_stabilizers [AlexandrovDiscrete X]
    (h : ∀ x : X, ∃ a : X, IsOpen {a} ∧ ∀ k : X ≃ₜ X, k a = a → x ⤳ k x) :
    CompactOpenHomeoGroup X :=
  compactOpen_of_neighbourhood_stabilizers (fun x _ _ hx ↦
    ⟨x, hx, nhdsKer {x}, isOpen_nhdsKer, subset_nhdsKer rfl,
      fun _ hy ↦ mem_nhdsKer_singleton.mp hy⟩) h

namespace PrivateExtension

private theorem leaf_stabilizers :
    ∀ z : PrivateExtension X, ∃ a : PrivateExtension X, IsOpen {a} ∧
      ∀ k : PrivateExtension X ≃ₜ PrivateExtension X, k a = a → z ⤳ k z := by
  rintro (x | ⟨x, i⟩)
  · refine ⟨leaf x false, open_leaf x false, fun k hk ↦ ?_⟩
    have hl : leaf x false ⤳ base x :=
      specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.2 x hx false
    have h := hl.map k.continuous
    rw [hk] at h
    have hb := (h.map continuous_proj).map embedding.continuous
    rwa [maps_base] at hb
  · exact ⟨leaf x i, open_leaf x i, fun k hk ↦ by rw [hk]⟩

/-- A private extension of any Alexandrov space has continuous compact-open
group operations. Each original point uses one of its two isolated leaves. -/
theorem compactOpen_of_alexandrov [AlexandrovDiscrete X] :
    CompactOpenHomeoGroup (PrivateExtension X) := by
  have : AlexandrovDiscrete (PrivateExtension X) := alexandrov
  exact compactOpen_of_isolated_stabilizers leaf_stabilizers

/-- A basis of open principal upsets suffices even when some points
have no least open neighbourhood. -/
theorem compactOpen_of_principal_basis [LocallyCompactSpace X]
    (hb : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ a : X, IsOpen (nhdsKer {a}) ∧ x ∈ nhdsKer {a} ∧ nhdsKer {a} ⊆ U) :
    CompactOpenHomeoGroup (PrivateExtension X) := by
  have : LocallyCompactSpace (PrivateExtension X) := locallyCompact_iff.mpr inferInstance
  refine compactOpen_of_neighbourhood_stabilizers ?_ leaf_stabilizers
  rintro (x | ⟨x, i⟩) U hu hx
  · obtain ⟨a, ho, hxa, hsub⟩ := hb x _ hu.1 hx
    refine ⟨base a, hsub (subset_nhdsKer rfl), expand (nhdsKer {a}), open_expand ho,
      hxa, fun y hy ↦ ?_⟩
    have hs : proj y ⤳ a := mem_nhdsKer_singleton.mp hy
    exact specializes_iff_forall_open.mpr fun _ hw ha ↦
      expand_subset hw (hs.mem_open hw.1 ha)
  · exact ⟨leaf x i, hx, {leaf x i}, open_leaf x i, rfl, by simp [specializes_rfl]⟩

end PrivateExtension

end TopologyByExample
