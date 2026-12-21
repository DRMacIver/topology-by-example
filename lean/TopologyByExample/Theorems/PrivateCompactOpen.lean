/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateAlex
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Theorems.PrivateGroup

/-!
# Compact-open group operations on Alexandrov private extensions

Fixing a leaf forces the original point below it to specialize to its
image. This gives an open test for inverse evaluation at the original
point. The least open neighbourhood extends the test to nearby points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

attribute [local instance] compactOpenHomeoTopology

variable {X : Type*} [TopologicalSpace X]

/-- On an Alexandrov space, inverse evaluation is continuous if each point
specializes to all its images under the stabilizer of some isolated point. -/
theorem compactOpen_of_isolated_stabilizers [AlexandrovDiscrete X]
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
  obtain ⟨a, ha, hs⟩ := h x
  have ev : Continuous (fun g : C(X, X) ↦ g (f.symm a)) := continuous_eval_const _
  have he : Continuous (fun g : X ≃ₜ X ↦ g (f.symm a)) :=
    ev.comp (show Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
      continuous_induced_dom)
  refine ⟨_, nhdsKer {x}, ha.preimage he, isOpen_nhdsKer, f.apply_symm_apply a,
    subset_nhdsKer rfl, ?_⟩
  rintro ⟨g, y⟩ ⟨hg, hy⟩
  have hxy : y ⤳ g (f.symm x) :=
    (mem_nhdsKer_singleton.mp hy).trans (hs (f.symm.trans g) hg)
  have hi := hxy.map g.symm.continuous
  rw [g.symm_apply_apply] at hi
  exact hi.mem_open hu hx

namespace PrivateExtension

/-- A private extension of any Alexandrov space has continuous compact-open
group operations. Each original point uses one of its two isolated leaves. -/
theorem compactOpen_of_alexandrov [AlexandrovDiscrete X] :
    CompactOpenHomeoGroup (PrivateExtension X) := by
  have : AlexandrovDiscrete (PrivateExtension X) := alexandrov
  apply compactOpen_of_isolated_stabilizers
  rintro (x | ⟨x, i⟩)
  · refine ⟨leaf x false, open_leaf x false, fun k hk ↦ ?_⟩
    have hl : leaf x false ⤳ base x :=
      specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.2 x hx false
    have h := hl.map k.continuous
    rw [hk] at h
    have hb := (h.map continuous_proj).map embedding.continuous
    rwa [maps_base] at hb
  · exact ⟨leaf x i, open_leaf x i, fun k hk ↦ by rw [hk]⟩

end PrivateExtension

end TopologyByExample
