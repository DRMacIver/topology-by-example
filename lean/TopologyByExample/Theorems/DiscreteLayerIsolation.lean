/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.VolterraSpaces
import Mathlib.Tactic.TypeStar

/-!
# Isolated points in σ-discrete spaces

Every nonmeagre subset of a σ-discrete space contains a point in the interior
of its own closure. In a T₀ space such a point is isolated under quasi-regularity
or semiregularity. Under σ-discreteness it is a Gδ point, so the almost P
property also suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a quasi-regular or semiregular T₀ space, any point in the interior of
its own closure is isolated. -/
theorem isOpen_singleton_of_mem_interior_closure [T0Space X]
    (h : QuasiRegularSpace X ∨ SemiregularSpace X) (x : X)
    (hx : x ∈ interior (closure ({x} : Set X))) : IsOpen ({x} : Set X) := by
  suffices he : interior (closure ({x} : Set X)) = {x} by
    rw [← he]
    exact isOpen_interior
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr hx)
  intro y hy
  have hxy : x ⤳ y := specializes_iff_mem_closure.mpr (interior_subset hy)
  have hyx : y ⤳ x := by
    refine specializes_iff_forall_open.mpr fun U hu hxu ↦ ?_
    rcases h with hq | hs
    · obtain ⟨W, hw, ⟨z, hz⟩, hsub⟩ :=
        hq _ (hu.inter isOpen_interior) ⟨x, hxu, hx⟩
      have hxz : x ⤳ z :=
        specializes_iff_mem_closure.mpr (interior_subset (hsub (subset_closure hz)).2)
      have hwx : {x} ⊆ W := singleton_subset_iff.mpr (hxz.mem_open hw hz)
      exact (hsub (closure_mono hwx (interior_subset hy))).1
    obtain ⟨W, hw, hxw, hsub⟩ := hs.isTopologicalBasis.mem_nhds_iff.mp (hu.mem_nhds hxu)
    have he : interior (closure W) = W := hw
    exact hsub (he.subset (interior_mono (closure_mono (singleton_subset_iff.mpr hxw)) hy))
  exact (hyx.antisymm hxy).eq

namespace SigmaDiscreteSpace

variable [SigmaDiscreteSpace X]

/-- A nonmeagre set meets the interior of the closure of one of its own points. -/
theorem exists_mem_interior_closure_singleton {A : Set X} (ha : ¬ IsMeagre A) :
    ∃ x ∈ A, x ∈ interior (closure ({x} : Set X)) := by
  obtain ⟨D, he, hd⟩ := out (X := X)
  by_contra hn
  have h (n : ℕ) : IsNowhereDense (A ∩ D n) := by
    rw [IsNowhereDense]
    refine eq_empty_of_forall_notMem fun y hy ↦ ?_
    obtain ⟨x, hx, hxd⟩ := mem_closure_iff.mp (interior_subset hy) _ isOpen_interior hy
    have hdis : IsDiscrete (A ∩ D n) := (hd n).mono inter_subset_right
    obtain ⟨W, hw, hwx⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hdis x hxd
    refine hn ⟨x, hxd.1, mem_interior.mpr ⟨W ∩ interior (closure (A ∩ D n)), ?_,
      hw.inter isOpen_interior, (hwx.ge rfl).1, hx⟩⟩
    rw [← hwx]
    exact fun _ hz ↦ hw.inter_closure ⟨hz.1, interior_subset hz.2⟩
  apply ha
  have hm := isMeagre_iUnion fun n ↦ (h n).isMeagre
  rwa [← inter_iUnion, he, inter_univ] at hm

private theorem isolated_of_interior_closure
    (h : ∀ x : X, x ∈ interior (closure ({x} : Set X)) → IsOpen ({x} : Set X))
    (hm : ¬ IsMeagre (univ : Set X)) : HasIsolatedPoint X := by
  obtain ⟨x, -, hx⟩ := exists_mem_interior_closure_singleton hm
  exact ⟨x, h x hx⟩

private theorem dense_isolated_of_interior_closure [BaireSpace X]
    (h : ∀ x : X, x ∈ interior (closure ({x} : Set X)) → IsOpen ({x} : Set X)) :
    DenseIsolatedPoints X := by
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨x, hx, hxc⟩ := exists_mem_interior_closure_singleton (not_isMeagre_of_isOpen hu hn)
  exact ⟨x, hx, h x hxc⟩

variable [T0Space X]

/-- In a σ-discrete T₀ space, a point in the interior of its closure is Gδ. -/
theorem isGδ_singleton_of_mem_interior_closure {x : X}
    (hx : x ∈ interior (closure ({x} : Set X))) : IsGδ ({x} : Set X) := by
  obtain ⟨D, he, hd⟩ := out (X := X)
  have hm (n : ℕ) : x ∉ closure (D n \ {x}) := by
    intro hn
    obtain ⟨y, hy, hyd⟩ := mem_closure_iff.mp hn _ isOpen_interior hx
    have hdis : IsDiscrete (D n \ {x}) := (hd n).mono sdiff_subset
    obtain ⟨W, hw, hwy⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hdis y hyd
    have hxy : x ⤳ y := specializes_iff_mem_closure.mpr (interior_subset hy)
    have hyx : y ⤳ x := by
      rw [specializes_iff_mem_closure, ← hwy]
      exact hw.inter_closure ⟨hxy.mem_open hw (hwy.ge rfl).1, hn⟩
    exact hyd.2 (hyx.antisymm hxy).eq
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ (closure (D n \ {x}))ᶜ,
    fun _ ↦ isClosed_closure.isOpen_compl, Subset.antisymm
      (singleton_subset_iff.mpr (mem_iInter.mpr hm)) ?_⟩
  intro y hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.ge (mem_univ y))
  by_contra h
  exact mem_iInter.mp hy n (subset_closure ⟨hn, h⟩)

private theorem isOpen_singleton_of_almostP (h : AlmostPSpace X) (x : X)
    (hx : x ∈ interior (closure ({x} : Set X))) : IsOpen ({x} : Set X) := by
  obtain ⟨y, hy⟩ := h _ (isGδ_singleton_of_mem_interior_closure hx) (singleton_nonempty x)
  obtain rfl : y = x := interior_subset hy
  exact subset_interior_iff_isOpen.mp (singleton_subset_iff.mpr hy)

/-- A quasi-regular σ-discrete T₀ space of second category has an isolated point. -/
theorem isolated_of_quasiRegular (h : QuasiRegularSpace X) (hm : ¬ IsMeagre (univ : Set X)) :
    HasIsolatedPoint X :=
  isolated_of_interior_closure (isOpen_singleton_of_mem_interior_closure (.inl h)) hm

/-- A semiregular σ-discrete T₀ space of second category has an isolated point. -/
theorem isolated_of_semiregular [SemiregularSpace X] (hm : ¬ IsMeagre (univ : Set X)) :
    HasIsolatedPoint X :=
  isolated_of_interior_closure (isOpen_singleton_of_mem_interior_closure (.inr inferInstance)) hm

/-- A σ-discrete almost P-space of second category satisfying T₀ has an isolated point. -/
theorem isolated_of_almostP (h : AlmostPSpace X) (hm : ¬ IsMeagre (univ : Set X)) :
    HasIsolatedPoint X :=
  isolated_of_interior_closure (isOpen_singleton_of_almostP h) hm

variable [BaireSpace X]

/-- In a quasi-regular σ-discrete T₀ Baire space, isolated points are dense. -/
theorem dense_isolated_of_quasiRegular (h : QuasiRegularSpace X) : DenseIsolatedPoints X :=
  dense_isolated_of_interior_closure (isOpen_singleton_of_mem_interior_closure (.inl h))

/-- In a semiregular σ-discrete T₀ Baire space, isolated points are dense. -/
theorem dense_isolated_of_semiregular [SemiregularSpace X] : DenseIsolatedPoints X :=
  dense_isolated_of_interior_closure (isOpen_singleton_of_mem_interior_closure (.inr inferInstance))

/-- In a σ-discrete almost P-space satisfying T₀ and Baire, isolated points are dense. -/
theorem dense_isolated_of_almostP (h : AlmostPSpace X) : DenseIsolatedPoints X :=
  dense_isolated_of_interior_closure (isOpen_singleton_of_almostP h)

end SigmaDiscreteSpace

end TopologyByExample
