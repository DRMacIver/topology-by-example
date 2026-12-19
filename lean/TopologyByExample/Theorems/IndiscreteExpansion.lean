/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
import Mathlib.Tactic.TypeStar

/-!
# Expanding closed families in products with an indiscrete space

Closed sets in such a product are determined by one section whenever
the indiscrete factor is nonempty.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CollectionwiseNormalSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [CollectionwiseNormalSpace X] [IndiscreteTopology Y]

/-- Multiplication by an indiscrete space preserves collectionwise normality. -/
theorem prod_indiscrete : CollectionwiseNormalSpace (X × Y) := by
  constructor
  intro A hc hd
  cases isEmpty_or_nonempty Y with
  | inl h =>
    exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ p ↦ isEmptyElim p.2,
      fun _ _ _ ↦ by simp⟩
  | inr h =>
    obtain ⟨y⟩ := h
    let i (x : X) := (x, y)
    have hi : Continuous i := continuous_id.prodMk continuous_const
    let F (s : A) := i ⁻¹' (s : Set (X × Y))
    have hf : IsDiscreteFamily F := by
      intro x
      obtain ⟨U, ho, hx, hu⟩ := hd (i x)
      refine ⟨_, ho.preimage hi, hx, ?_⟩
      rintro a b ⟨u, h₁, h₂⟩ ⟨v, h₃, h₄⟩
      exact hu a b ⟨i u, h₁, h₂⟩ ⟨i v, h₃, h₄⟩
    obtain ⟨V, ho, hv, hp⟩ := disjoint_open_expansion F
      (fun s ↦ (hc _ s.property).preimage hi) hf
    refine ⟨fun s ↦ Prod.fst ⁻¹' V s, fun s ↦ (ho s).preimage continuous_fst, ?_,
      fun _ _ h ↦ (hp h).preimage _⟩
    intro s p hs
    have he : Inseparable p (i p.1) :=
      Inseparable.prod (Inseparable.refl _) (indiscrete_iff_forall_inseparable.mp ‹_› _ _)
    exact hv s ((he.mem_closed_iff (hc _ s.property)).mp hs)

/-- The indiscrete factor can also be placed first. -/
theorem indiscrete_prod : CollectionwiseNormalSpace (Y × X) :=
  (Homeomorph.collectionwiseNormal_iff (Homeomorph.prodComm X Y)).mp prod_indiscrete

end TopologyByExample.CollectionwiseNormalSpace
