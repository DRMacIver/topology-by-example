/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.SetTheory.Cardinal.Basic

/-!
# Distinguishing orbits by sizes of neighbourhoods

The least cardinality of an open neighbourhood is preserved by open embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The least size of an open neighbourhood at a point. -/
def NeighbourhoodSize (x : X) (κ : Cardinal.{u}) : Prop :=
  (∃ U : Set X, IsOpen U ∧ x ∈ U ∧ #U ≤ κ) ∧ ∀ U : Set X, IsOpen U → x ∈ U → κ ≤ #U

theorem NeighbourhoodSize.map {x : X} {κ : Cardinal.{u}} (h : NeighbourhoodSize x κ)
    {f : X → Y} (hf : IsOpenEmbedding f) : NeighbourhoodSize (f x) κ := by
  obtain ⟨U, ho, hx, hu⟩ := h.1
  refine ⟨⟨_, hf.isOpenMap _ ho, mem_image_of_mem _ hx, mk_image_le.trans hu⟩, ?_⟩
  intro V hv hm
  exact (h.2 _ (hv.preimage hf.continuous) hm).trans
    (mk_le_of_injective (show Function.Injective
      (fun p : f ⁻¹' V ↦ (⟨f p.val, p.property⟩ : V)) from
        fun _ _ h ↦ Subtype.ext (hf.injective (congrArg Subtype.val h))))

/-- Injectively labelled neighbourhood cardinalities distinguish infinitely many orbits. -/
theorem NeighbourhoodSize.infinite_orbits {p : ℕ → X} {κ : ℕ → Cardinal.{u}}
    (hk : Function.Injective κ) (h : ∀ n, NeighbourhoodSize (p n) (κ n)) :
    ¬ FinitelyManyOrbitsSpace X := by
  intro hf
  have := hf.out
  apply Infinite.not_finite (α := ℕ)
  apply Finite.of_injective (fun n ↦ Quotient.mk (homeoOrbitSetoid X) (p n))
  intro i j hij
  obtain ⟨e, he⟩ : ∃ e : X ≃ₜ X, e (p i) = p j := Quotient.exact hij
  have hi := (h i).map e.isOpenEmbedding
  rw [he] at hi
  obtain ⟨U, hu, hx, hs⟩ := hi.1
  obtain ⟨V, hv, hy, ht⟩ := (h j).1
  exact hk (le_antisymm ((hi.2 V hv hy).trans ht) (((h j).2 U hu hx).trans hs))

end TopologyByExample
