/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBasic

/-!
# Markers at a point

A family of open sets bounded away from a point is useful for
recording a value by finitely many bits. We require point finiteness
and a finite cover of the complement of each neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

/-- Open sets marking values away from a chosen point. -/
structure Markers {Y : Type} [TopologicalSpace Y] (b : Y) (L : Type) where
  /-- The open set at the given label. -/
  patch : L → Set Y
  isOpen : ∀ l, IsOpen (patch l)
  away : ∀ l, (patch l)ᶜ ∈ 𝓝 b
  finite : ∀ y, {l | y ∈ patch l}.Finite
  detects : ∀ U ∈ 𝓝 b, ∃ F : Finset L, ∀ y, (∀ l ∈ F, y ∉ patch l) → y ∈ U

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable {L : Type} (M : ∀ i, Markers (b i) L)

/-- Which tests record a hit, with the coordinate included in the label. -/
def hits (x : Space b) : Set (I × L) :=
  {p | x.val p.1 ∈ (M p.1).patch p.2}

theorem hit_supp {x : Space b} {p : I × L} (h : p ∈ hits M x) : p.1 ∈ supp x := by
  intro he
  have hn := mem_of_mem_nhds ((M p.1).away p.2)
  exact hn (show b p.1 ∈ (M p.1).patch p.2 from (congrArg (fun t ↦ t ∈ (M p.1).patch p.2) he).mp h)

theorem finite_hits (x : Space b) : (hits M x).Finite := by
  have hp := (supp_finite x).biUnion fun i _ ↦
    ((M i).finite (x.val i)).image (Prod.mk i)
  exact hp.subset fun p h ↦ mem_iUnion₂.mpr ⟨p.1, hit_supp M h, p.2, h, rfl⟩

theorem retain (x : Space b) : ∀ᶠ z in 𝓝 x, hits M x ⊆ hits M z := by
  apply (eventually_all_finite (finite_hits M x)).mpr
  intro p hp
  exact (continuous_coord (b := b) p.1).continuousAt.preimage_mem_nhds
    (((M p.1).isOpen p.2).mem_nhds hp)

theorem omit_at_base {x : Space b} {p : I × L} (h : p.1 ∉ supp x) :
    ∀ᶠ z in 𝓝 x, p ∉ hits M z := by
  have he : x.val p.1 = b p.1 := not_not.mp h
  exact (continuous_coord (b := b) p.1).continuousAt.preimage_mem_nhds
    (show ((M p.1).patch p.2)ᶜ ∈ 𝓝 (x.val p.1) from he.symm ▸ (M p.1).away p.2)

end TopologyByExample.WeakProduct
