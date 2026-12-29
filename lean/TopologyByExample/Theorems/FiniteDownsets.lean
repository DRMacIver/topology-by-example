/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Tactic.TypeStar

/-!
# Compact-open group operations from finite point closures

Open principal upper sets based at points with finite closure give
neighbourhoods on which inverse evaluation is controlled by an open
condition on a single forward evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem reverse_of_finite_closure {a : X} (ha : (closure {a}).Finite)
    (k : X ≃ₜ X) (hk : k a ⤳ a) : a ⤳ k a := by
  have hs : closure {a} ⊆ k '' closure {a} := by
    rw [k.image_closure, image_singleton]
    exact closure_minimal (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hk))
      isClosed_closure
  have he := eq_of_subset_of_ncard_le hs (ncard_image_of_injective _ k.injective).le (ha.image k)
  exact specializes_iff_mem_closure.mpr (he.symm ▸
    (show k a ∈ k '' closure {a} from mem_image_of_mem _ (subset_closure (mem_singleton _))))

/-- Compact-open group operations are continuous if the open principal
upper sets based at points with finite closure form a basis. -/
theorem compactOpen_of_finite_downsets
    (h : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ a ∈ U, x ⤳ a ∧ IsOpen (saturation {a}) ∧ (closure {a}).Finite) :
    CompactOpenHomeoGroup X := by
  have mem {x a : X} : x ∈ saturation {a} ↔ x ⤳ a := by
    rw [saturation_singleton_eq]
    exact specLE_iff_specializes
  have : LocallyCompactSpace X := by
    constructor
    intro x N hn
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨a, ha, hxa, hv, -⟩ := h x U ho hx
    exact ⟨saturation {a}, hv.mem_nhds (mem.mpr hxa),
      fun _ hy ↦ hu ((mem.mp hy).mem_open ho ha), isCompact_saturation_singleton a⟩
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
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
  obtain ⟨a, ha, hxa, hv, hf⟩ := h x _ (hu.preimage f.symm.continuous) hx
  have he : Continuous (fun g : X ≃ₜ X ↦ g (f.symm a)) :=
    (continuous_eval_const (f.symm a) (F := C(X, X))).comp
      (show Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
        continuous_induced_dom)
  refine ⟨_, _, hv.preimage he, hv, ?_, mem.mpr hxa, ?_⟩
  · change f (f.symm a) ∈ saturation {a}
    rw [f.apply_symm_apply]
    exact mem_saturation_singleton _
  rintro ⟨g, y⟩ ⟨hg, hy⟩
  have hs : a ⤳ g (f.symm a) :=
    reverse_of_finite_closure hf (f.symm.trans g) (mem.mp hg)
  have ht := ((mem.mp hy).trans hs).map g.symm.continuous
  rw [g.symm_apply_apply] at ht
  exact ht.mem_open hu ha

/-- In an Alexandrov space it suffices that each point has finite closure. -/
theorem compactOpen_of_finite_closures [AlexandrovDiscrete X]
    (h : ∀ x : X, (closure {x}).Finite) : CompactOpenHomeoGroup X := by
  refine compactOpen_of_finite_downsets fun x _ _ hx ↦ ⟨x, hx, specializes_rfl, ?_, h x⟩
  rw [saturation, ← nhdsKer_def]
  exact isOpen_nhdsKer

end TopologyByExample
