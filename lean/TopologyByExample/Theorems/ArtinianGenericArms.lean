/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianGenericActions
public import TopologyByExample.Theorems.ArtinianSumActions
import TopologyByExample.Theorems.HomeomorphismGroupSums

/-!
# Distinguishing the arms by a generic point

A nonempty open subspace of a space with a generic point
inherits that point. A connected arm without such a point is
therefore preserved by every homeomorphism when the other arm
has one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.GenericRoot

open ArtinianEnds End

universe u

open HomeoGroups

variable {U V : Type u} [TopologicalSpace U] [TopologicalSpace V]

/-- A generic point in just the second arm prevents exchange with
the connected first arm. -/
theorem invariant [ConnectedSpace U] [hg : HasGenericPoint V] (hn : ¬HasGenericPoint U)
    (e : U ⊕ V ≃ₜ U ⊕ V) : e '' range Sum.inl = range Sum.inl := by
  refine sum_preserves_inl_of_preconnected_left (fun g _ ho ↦ hn ?_) e
  obtain ⟨p, hp⟩ := hg.out
  have hi : p ∈ range g :=
    (hp _).mem_open ho.isOpen_range (mem_range_self (Classical.arbitrary U))
  obtain ⟨u, rfl⟩ := hi
  exact ⟨u, fun x ↦ ho.isEmbedding.isInducing.specializes_iff.mp (hp (g x))⟩

/-- For invariant arms, fixed closed points on each side are fixed on their sum. -/
theorem fixed_closed (h : ∀ e : U ⊕ V ≃ₜ U ⊕ V, e '' range Sum.inl = range Sum.inl)
    (hu : ∀ u : U, IsClosed ({u} : Set U) → ∀ f : U ≃ₜ U, f u = u)
    (hv : ∀ v : V, IsClosed ({v} : Set V) → ∀ f : V ≃ₜ V, f v = v) :
    ∀ t : U ⊕ V, IsClosed ({t} : Set (U ⊕ V)) → ∀ f : U ⊕ V ≃ₜ U ⊕ V, f t = t := by
  intro t ht e
  obtain ⟨f, g, rfl⟩ := sum_exists_sumCongr_of_inv h e
  cases t with
  | inl u =>
    have hf := ht.preimage continuous_inl
    rw [show (Sum.inl : U → U ⊕ V) ⁻¹' {Sum.inl u} = {u} by ext; simp] at hf
    exact congrArg Sum.inl (hu u hf f)
  | inr v =>
    have hg := ht.preimage continuous_inr
    rw [show (Sum.inr : V → U ⊕ V) ⁻¹' {Sum.inr v} = {v} by ext; simp] at hg
    exact congrArg Sum.inr (hv v hg g)

/-- The only closed point, if there is one, is fixed. -/
theorem fixed_unique [Subsingleton (closedPoints U)] (u : U)
    (hu : IsClosed ({u} : Set U)) (f : U ≃ₜ U) : f u = u := by
  have hf := f.isClosedMap _ hu
  rw [image_singleton] at hf
  exact congrArg Subtype.val (Subsingleton.elim (⟨f u, hf⟩ : closedPoints U) ⟨u, hu⟩)

/-- Invariant arms with at most one closed point on the first side
and a rigid second side have closed-point controls. -/
theorem arm_control [ArtinianSpace U] [ArtinianSpace V] [Infinite (U ⊕ V)]
    [Subsingleton (closedPoints U)] [RigidSpace V]
    (h : ∀ e : U ⊕ V ≃ₜ U ⊕ V, e '' range Sum.inl = range Sum.inl) : ClosedControl (U ⊕ V) := by
  have : ArtinianSpace (U ⊕ V) := ArtinianSpace.sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact control_of_fixed (fixed_closed h fixed_unique fun v _ g ↦ by rw [RigidSpace.out g]; rfl)

end TopologyByExample.GenericRoot
