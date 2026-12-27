/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
import Mathlib.Tactic.TypeStar

/-!
# Normality at a retract with isolated complement

Disjoint neighbourhoods of traces lift to disjoint neighbourhoods of
the original separated sets by deleting opposite closures and adding
the remaining isolated points on the correct side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample.IsolatedComplement

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {p : Y → X} {s : X → Y} (hp : Continuous p) (hs : IsClosedEmbedding s)
  (he : LeftInverse p s) (hi : ∀ y ∉ range s, IsOpen ({y} : Set Y))

include hp he hi

private theorem lift_separated {A B : Set Y} (ha : Disjoint (closure A) B)
    (hb : Disjoint A (closure B)) (h : SeparatedNhds (s ⁻¹' A) (s ⁻¹' B)) :
    SeparatedNhds A B := by
  obtain ⟨U, V, hu, hv, hsu, hsv, hd⟩ := h
  let W (A B : Set Y) (U : Set X) := (p ⁻¹' U \ closure B) ∪ (A \ range s)
  have ho (A B : Set Y) {U : Set X} (hu : IsOpen U) : IsOpen (W A B U) := by
    refine ((hu.preimage hp).sdiff isClosed_closure).union
      (isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_)
    exact ⟨_, singleton_subset_iff.mpr hy, hi _ hy.2, rfl⟩
  have sub {A B : Set Y} {U : Set X} (ha : Disjoint A (closure B)) (hs : s ⁻¹' A ⊆ U) :
      A ⊆ W A B U := by
    intro y hy
    by_cases h : y ∈ range s
    · obtain ⟨x, rfl⟩ := h
      exact Or.inl ⟨show p (s x) ∈ U from (he x).symm ▸ hs hy, disjoint_left.mp ha hy⟩
    exact Or.inr ⟨hy, h⟩
  refine ⟨W A B U, W B A V, ho _ _ hu, ho _ _ hv, sub hb hsu, sub ha.symm hsv,
    disjoint_left.mpr ?_⟩
  rintro _ (⟨h₁, h₂⟩ | ⟨h₁, _⟩) (⟨h₃, h₄⟩ | ⟨h₃, _⟩)
  · exact disjoint_left.mp hd h₁ h₃
  · exact h₂ (subset_closure h₃)
  · exact h₄ (subset_closure h₁)
  exact disjoint_left.mp ha (subset_closure h₁) h₃

include hs

/-- A closed retract with isolated complement agrees with the ambient space
on normality and complete normality. -/
theorem normality_iff :
    (NormalSpace Y ↔ NormalSpace X) ∧ (CompletelyNormalSpace Y ↔ CompletelyNormalSpace X) := by
  constructor
  · refine ⟨fun _ ↦ hs.normalSpace, fun _ ↦ ⟨fun A B ha hb hd ↦ ?_⟩⟩
    exact lift_separated hp he hi (by rwa [ha.closure_eq]) (by rwa [hb.closure_eq])
      (normal_separation (ha.preimage hs.continuous) (hb.preimage hs.continuous)
        (hd.preimage s))
  refine ⟨fun _ ↦ hs.isInducing.completelyNormalSpace,
    fun _ ↦ ⟨fun {A B} ha hb ↦ separatedNhds_iff_disjoint.mp ?_⟩⟩
  exact lift_separated hp he hi ha hb (separatedNhds_iff_disjoint.mpr
    (completely_normal ((ha.preimage s).mono_left (hs.continuous.closure_preimage_subset _))
      ((hb.preimage s).mono_right (hs.continuous.closure_preimage_subset _))))

end TopologyByExample.IsolatedComplement
