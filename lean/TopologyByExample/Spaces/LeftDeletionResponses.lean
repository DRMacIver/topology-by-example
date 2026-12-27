/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.GDelta.Basic

/-!
# Approximating marked neighbourhoods by open sets

A continuous injection with a local base of Gδ images lets the
second player schedule finitely many open conditions in a locally
compact range. Later responses obey every earlier condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.GDeltaResponses

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- A local base of neighbourhoods with specified open approximations. -/
structure Plan (f : X → Y) where
  /-- A neighbourhood chosen for each marked move. -/
  part : X × Set X → Set X
  /-- Open approximations in the target. -/
  approx : X × Set X → ℕ → Set Y
  mem : ∀ p, p.2 ∈ 𝓝 p.1 → part p ∈ 𝓝 p.1
  sub : ∀ p, part p ⊆ p.2
  opened : ∀ p j, IsOpen (approx p j)
  image : ∀ p, f '' part p = ⋂ j, approx p j

theorem plan_exists
    (h : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, V ⊆ U ∧ IsGδ (f '' V)) :
    Nonempty (Plan f) := by
  classical
  have hs (p : X × Set X) : ∃ V : Set X, (p.2 ∈ 𝓝 p.1 → V ∈ 𝓝 p.1) ∧
      V ⊆ p.2 ∧ IsGδ (f '' V) := by
    by_cases hp : p.2 ∈ 𝓝 p.1
    · obtain ⟨V, hm, ht, hg⟩ := h p.1 p.2 hp
      exact ⟨V, fun _ ↦ hm, ht, hg⟩
    exact ⟨∅, fun he ↦ (hp he).elim, empty_subset _, by rw [image_empty]; exact IsGδ.empty⟩
  choose V hm ht hg using hs
  choose W ho he using fun p ↦ (hg p).eq_iInter_nat
  exact ⟨⟨V, W, hm, ht, ho, he⟩⟩

namespace Plan

variable (L : Plan f)

/-- The rectangular list of conditions due on turn n. -/
def due (n : ℕ) (t : Fin n → X × Set X) : Set Y :=
  ⋂ i, ⋂ j : Fin n, L.approx (t i) j

theorem open_due (n : ℕ) (t : Fin n → X × Set X) : IsOpen (L.due n t) :=
  isOpen_iInter_of_finite fun _ ↦ isOpen_iInter_of_finite fun _ ↦ L.opened _ _

variable [LocallyCompactSpace Y] [T2Space Y]

/-- Choose a compact neighbourhood inside all conditions when the
history allows it, with an arbitrary legal fallback otherwise. -/
theorem replies (hf : Continuous f) (n : ℕ) (t : Fin n → X × Set X) (p : X × Set X) :
    ∃ R : Set X, (p.2 ∈ 𝓝 p.1 → R ∈ 𝓝 p.1) ∧ R ⊆ L.part p ∧
      (f p.1 ∈ L.due n t → IsCompact (closure (f '' R)) ∧ closure (f '' R) ⊆ L.due n t) := by
  by_cases h : f p.1 ∈ L.due n t
  · obtain ⟨K, hc, hk, hs⟩ := exists_compact_subset (L.open_due n t) h
    have hi : closure (f '' (L.part p ∩ f ⁻¹' K)) ⊆ K :=
      closure_minimal (image_subset_iff.mpr inter_subset_right) hc.isClosed
    refine ⟨_, fun hm ↦ inter_mem (L.mem p hm)
      (hf.continuousAt (mem_interior_iff_mem_nhds.mp hk)), inter_subset_left, fun _ ↦ ?_⟩
    exact ⟨hc.of_isClosed_subset isClosed_closure hi, hi.trans hs⟩
  exact ⟨L.part p, L.mem p, Subset.rfl, fun hm ↦ (h hm).elim⟩

end Plan

end TopologyByExample.GDeltaResponses
