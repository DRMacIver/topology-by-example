/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakSaturation
public import TopologyByExample.Theorems.THalfClosedPoints
import all TopologyByExample.Theorems.WeakBaseLimits
import all TopologyByExample.Theorems.WeakFiniteLimits

/-!
# Closed limits under weak separation

A limit of an infinite converging set cannot be isolated. Thus in
a T₁⁄₂ space the usual finite dimension argument needs only finitely
many closed singletons. The weak base is replaced by its saturation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.WeakLimits

variable {X : Type*} [TopologicalSpace X]


/-- Each limit of an infinite set is a closed point. -/
theorem closed_of_half (h : THalfSpace X) {x : X} {S : Set X} (hi : S.Infinite)
    (hx : Alpha.Converges x S) : IsClosed ({x} : Set X) :=
  (h x).resolve_left fun ho ↦ (hi.sdiff (finite_singleton x)) (hx _ (ho.mem_nhds rfl))

/-- Finiteness lets one discard all other limits after passing to a stable subset. -/
theorem isolates_half_of_finite (h : THalfSpace X) (hf : FiniteLimits X) :
    IsolatesLimits X := by
  intro x S hi _ _
  obtain ⟨T, ht, ht', hs⟩ := hf.stable hi
  let F := {y | Alpha.Converges y T} \ {x}
  have hh : IsClosed F := by
    have he : F = ⋃ y ∈ F, ({y} : Set X) := by simp
    rw [he]
    exact ((hf T ht').sdiff (t := {x})).isClosed_biUnion fun y hy ↦
      closed_of_half h ht' hy.1
  exact ⟨T, ht, ht', Fᶜ, hh.isOpen_compl, fun hn ↦ hn.2 rfl, fun y hy V hv hv' hc ↦
    by_contra fun hn ↦ hy ⟨hs V hv hv' y hc, hn⟩⟩

/-- A finite dimensional space has bounded multiplicity among its closed limits. -/
theorem bounded_half [FiniteDimensionalSpace X] (h : THalfSpace X) : Bounded X := by
  classical
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  refine ⟨n + 2, fun T p ht hp hc ↦ ?_⟩
  let U : Fin (n + 2) → Set X := fun i ↦ (p '' {i}ᶜ)ᶜ
  have ho (i) : IsOpen (U i) := by
    suffices hh : IsClosed (p '' {i}ᶜ) from hh.isOpen_compl
    have he : p '' {i}ᶜ = ⋃ j ∈ ({i}ᶜ : Set (Fin (n + 2))), ({p j} : Set X) := by
      ext x
      simp [eq_comm]
    rw [he]
    exact (toFinite _).isClosed_biUnion fun j _ ↦ closed_of_half h ht (hc j)
  have hcov : ⋃ i, U i = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ range p
    · obtain ⟨i, rfl⟩ := hx
      exact mem_iUnion.mpr ⟨i, fun ⟨j, hj, e⟩ ↦ hj (hp e)⟩
    exact mem_iUnion.mpr ⟨0, fun h ↦ hx (image_subset_range _ _ h)⟩
  obtain ⟨V, hv, hs, he, hord⟩ := hn _ U ho hcov
  have hm (i) : p i ∈ V i := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (he.symm ▸ mem_univ (p i))
    have e : i = j := by_contra fun h ↦ hs j hj ⟨i, h, rfl⟩
    exact e.symm ▸ hj
  have hf : (⋃ i, T \ V i).Finite :=
    finite_iUnion fun i ↦ hc i _ ((hv i).mem_nhds (hm i))
  obtain ⟨z, hz, hne⟩ := (ht.sdiff hf).nonempty
  have hall : {i | z ∈ V i} = univ :=
    eq_univ_of_forall fun i ↦ by_contra fun h ↦ hne (mem_iUnion.mpr ⟨i, hz, h⟩)
  simpa [hall] using hord z

/-- The thinning criterion holds in finite dimension under T₁⁄₂. -/
theorem isolates_half_of_dimension [FiniteDimensionalSpace X] (h : THalfSpace X) :
    IsolatesLimits X :=
  isolates_half_of_finite h (bounded_half h).finiteLimits

end TopologyByExample.WeakLimits
