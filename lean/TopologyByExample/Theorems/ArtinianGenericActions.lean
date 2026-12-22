/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianGenericRoot
public import TopologyByExample.Theorems.ArtinianMarkedCommutingSet
import TopologyByExample.Theorems.ArtinianMarkedInfinite
import all TopologyByExample.Theorems.ArtinianEndActions

/-!
# Actions above a rigid lower summand

All homeomorphisms of the upper part extend uniquely. Its points
are no longer isolated, so the only controls that need to be
supplied are those for its closed points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.GenericRoot

open ArtinianEnds End

universe u

open MarkedFibres.InfiniteBase
open ChainAttachment (Stabilizers)

variable {Z T : Type u} [TopologicalSpace Z] [TopologicalSpace T]

/-- Control of each closed point by some nonclosed point. -/
@[expose] def ClosedControl (T : Type u) [TopologicalSpace T] : Prop :=
  ∀ t : T, IsClosed ({t} : Set T) → ∃ a : T, ¬IsClosed ({a} : Set T) ∧
    ∀ f : T ≃ₜ T, f a = a → f t = t

variable [ArtinianSpace Z] [ArtinianSpace T] [RigidSpace Z]

/-- With a rigid lower summand the entire group acts on the upper summand. -/
theorem actions :
    ∃ e : (T ≃ₜ T) ≃* (End Z T ≃ₜ End Z T),
      (∀ f z, e f (low z) = low z) ∧ ∀ f t, e f (high t) = high (f t) := by
  let E := actionEquiv (Z := Z) (T := T)
  let L := E.toMonoidHom.comp (MonoidHom.inr (Z ≃ₜ Z) (T ≃ₜ T))
  have hb : Function.Bijective L := by
    refine ⟨fun a b h ↦ congrArg Prod.snd (E.injective h), fun e ↦ ?_⟩
    obtain ⟨f, g, rfl⟩ := split e
    rw [RigidSpace.out f]
    exact ⟨g, rfl⟩
  exact ⟨MulEquiv.ofBijective L hb, fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩

/-- Every point has a nontrivial stabiliser precisely when this holds on the upper part. -/
theorem stabilizers_iff [Nonempty T] : Stabilizers (End Z T) ↔ Stabilizers T := by
  obtain ⟨e, hl, hh⟩ := actions (Z := Z) (T := T)
  constructor
  · intro h t
    obtain ⟨f, hf, hn⟩ := h (high t)
    obtain ⟨g, rfl⟩ := e.surjective f
    rw [hh] at hf
    refine ⟨g, high.inj hf, fun he ↦ hn ?_⟩
    rw [he]
    exact e.map_one
  rintro h (z | t)
  · obtain ⟨f, -, hn⟩ := h (Classical.arbitrary T)
    exact ⟨e f, hl f z, fun he ↦ hn (e.injective (he.trans e.map_one.symm))⟩
  obtain ⟨f, hf, hn⟩ := h t
  exact ⟨e f, (hh f t).trans (congrArg _ hf), fun he ↦ hn (e.injective (he.trans e.map_one.symm))⟩

/-- Every point fixed by every homeomorphism has a control in an infinite Artinian space. -/
theorem control_of_fixed [Infinite T] (h : ∀ t : T, IsClosed ({t} : Set T) →
    ∀ f : T ≃ₜ T, f t = t) : ClosedControl T := by
  obtain ⟨a, _, _, ha, _⟩ := two_middle (X := T)
  exact fun t ht ↦ ⟨a, ha, fun f _ ↦ h t ht f⟩

/-- Closed-point controls in the upper part suffice for controls throughout the sum. -/
theorem controlled [Infinite T] [Nonempty Z] (h : ClosedControl T) :
    Controlled (univ : Set (End Z T)) := by
  have hm (t : T) (ht : ¬IsClosed ({t} : Set T)) : Middle (high t : End Z T) := by
    constructor
    · intro ho
      have := (across (Classical.arbitrary Z) t).mem_open ho (mem_singleton _)
      contradiction
    intro hc
    have hu := hc.preimage high_closed.continuous
    rw [show high ⁻¹' ({high t} : Set (End Z T)) = {t} by ext; simp] at hu
    exact ht hu
  obtain ⟨e, hl, hh⟩ := actions (Z := Z) (T := T)
  rintro (z | t) _
  · obtain ⟨a, _, _, ha, _⟩ := two_middle (X := T)
    refine ⟨_, hm a ha, fun f _ ↦ ?_⟩
    obtain ⟨g, rfl⟩ := e.surjective f
    exact hl g z
  by_cases ht : IsClosed ({t} : Set T)
  · obtain ⟨a, ha, hf⟩ := h t ht
    refine ⟨_, hm a ha, fun f he ↦ ?_⟩
    obtain ⟨g, rfl⟩ := e.surjective f
    rw [hh] at he
    rw [hh, hf g (high.inj he)]
  exact ⟨_, hm t ht, fun _ ↦ id⟩

end TopologyByExample.GenericRoot
