/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaPytkeev
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Theorems.LeafBundle031

/-!
# Basic properties of Pytkeev spaces

In T₁ spaces the Pytkeev property lies between the Fréchet–Urysohn
property and countable tightness. It passes to subspaces, hence from
a pointwise function space on a nonempty domain to its target.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The Pytkeev property is invariant under homeomorphisms. -/
theorem Homeomorph.pytkeevSpace_iff (e : X ≃ₜ Y) : PytkeevSpace X ↔ PytkeevSpace Y :=
  ⟨fun h ↦ h.of_homeomorph e, fun h ↦ h.of_homeomorph e.symm⟩

/-- In a Fréchet–Urysohn T₁ space the tails of a convergent sequence
at an external closure point have infinite range. -/
theorem pytkeev_of_frechet [T1Space X] [h : FrechetUrysohnSpace X] : PytkeevSpace X := by
  constructor
  intro A x hx hn
  obtain ⟨u, hu, ht⟩ := h.closure_subset_seqClosure A hx
  let B (n : ℕ) := u '' Ici n
  have hs (n) : B n ⊆ A := image_subset_iff.mpr fun k _ ↦ hu k
  have hi (n) : (B n).Infinite := by
    intro hf
    have hw := hf.isClosed.isOpen_compl.mem_nhds (show x ∈ (B n)ᶜ from fun e ↦ hn (hs n e))
    obtain ⟨k, hk, he⟩ := ((eventually_ge_atTop n).and (ht.eventually hw)).exists
    exact he (mem_image_of_mem u hk)
  refine ⟨B, fun n ↦ ⟨hs n, hi n⟩, fun U ho hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := eventually_atTop.mp (ht.eventually (ho.mem_nhds hu))
  exact ⟨n, image_subset_iff.mpr hn⟩

/-- A singleton has no infinite subsets, so it must be closed in a
Pytkeev space. -/
theorem PytkeevSpace.t1Space [h : PytkeevSpace X] : T1Space X := by
  constructor
  intro x
  refine isClosed_of_closure_subset fun y hy ↦ ?_
  by_contra hn
  obtain ⟨B, hb, _⟩ := h.out {x} y hy hn
  exact (hb 0).2 ((finite_singleton x).subset (hb 0).1)

/-- A transversal of the witnessing family gives countable tightness. -/
theorem PytkeevSpace.countablyTight [h : PytkeevSpace X] : CountablyTightSpace X := by
  constructor
  intro A x hx
  by_cases he : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.mpr he, countable_singleton x, subset_closure rfl⟩
  obtain ⟨B, hb, hp⟩ := h.out A x hx he
  choose u hu using fun n ↦ (hb n).2.nonempty
  refine ⟨range u, range_subset_iff.mpr fun n ↦ (hb n).1 (hu n), countable_range _,
    mem_closure_iff.mpr fun U ho hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp U ho hx
  exact ⟨_, hn (hu n), mem_range_self n⟩

/-- The Pytkeev property is hereditary. -/
theorem PytkeevSpace.of_embedding (h : PytkeevSpace Y) {f : X → Y}
    (hf : IsEmbedding f) : PytkeevSpace X := by
  constructor
  intro A x hx hn
  rw [hf.closure_eq_preimage_closure_image] at hx
  obtain ⟨B, hb, hp⟩ := h.out (f '' A) (f x) hx (by simpa [hf.injective.mem_set_image] using hn)
  have hr (n) : B n ⊆ range f := (hb n).1.trans (image_subset_range _ _)
  refine ⟨fun n ↦ f ⁻¹' B n, fun n ↦ ⟨?_, (hb n).2.preimage (hr n)⟩, ?_⟩
  · exact (preimage_mono (hb n).1).trans (preimage_image_eq _ hf.injective).subset
  intro U ho hu
  obtain ⟨V, hv, rfl⟩ := hf.isInducing.isOpen_iff.mp ho
  obtain ⟨n, hn⟩ := hp _ hv hu
  exact ⟨n, preimage_mono hn⟩

private theorem pytkeev_at_open (h : PytkeevSpace X) {f : X → Y} (hf : IsOpenEmbedding f)
    (A : Set Y) (x : X) (hx : f x ∈ closure A) (hn : f x ∉ A) :
    ∃ B : ℕ → Set Y, (∀ n, B n ⊆ A ∧ (B n).Infinite) ∧
      ∀ U : Set Y, IsOpen U → f x ∈ U → ∃ n, B n ⊆ U := by
  obtain ⟨B, hb, hp⟩ := h.out (f ⁻¹' A) x
    (hf.isOpenMap.preimage_closure_subset_closure_preimage hx) hn
  refine ⟨fun n ↦ f '' B n, fun n ↦ ⟨image_subset_iff.mpr (hb n).1,
    (hb n).2.image hf.injective.injOn⟩, fun U ho hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp _ (ho.preimage hf.continuous) hu
  exact ⟨n, image_subset_iff.mpr hn⟩

/-- A sum has the Pytkeev property exactly when each summand does. -/
theorem pytkeev_sum_iff : PytkeevSpace (X ⊕ Y) ↔ PytkeevSpace X ∧ PytkeevSpace Y := by
  refine ⟨fun h ↦ ⟨h.of_embedding .inl, h.of_embedding .inr⟩, fun h ↦ ⟨?_⟩⟩
  rintro A (x | y)
  · exact pytkeev_at_open h.1 .inl A x
  exact pytkeev_at_open h.2 .inr A y

/-- Each factor of a nonempty product inherits the Pytkeev property. -/
theorem PytkeevSpace.factors [Nonempty X] [Nonempty Y] :
    (PytkeevSpace (X × Y) → PytkeevSpace X) ∧
    (PytkeevSpace (X × Y) → PytkeevSpace Y) :=
  ⟨fun h ↦ h.of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    fun h ↦ h.of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩

/-- A space inherits the Pytkeev property of its one-point compactification. -/
theorem PytkeevSpace.onePoint (h : PytkeevSpace (OnePoint X)) : PytkeevSpace X :=
  h.of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding

/-- The constant functions form a copy of the target on a nonempty domain. -/
theorem PointwiseFunctionSpace.reflect_pytkeev [Nonempty X]
    (h : PytkeevSpace (PointwiseFunctionSpace X Y)) : PytkeevSpace Y :=
  h.of_embedding isEmbedding_constants

end TopologyByExample
