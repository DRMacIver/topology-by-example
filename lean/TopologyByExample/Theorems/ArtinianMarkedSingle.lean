/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedSparseDouble
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Doubling a closed point of a rigid infinite space

A single doubled closed point prevents the D-space property. The other
closed points still detect collectionwise Hausdorffness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X : Type u} [TopologicalSpace X] [T0Space X] [ArtinianSpace X] [Infinite X]

/-- Double one closed point of a rigid infinite quotient. There is a
trivial point stabilizer, and the remaining closed points are exactly
those which test collectionwise Hausdorffness. -/
theorem double_closed [RigidSpace X] {d : X} (hd : IsClosed ({d} : Set X))
    (hc : ∀ x y z : X, x ⤳ y → x ⤳ z → IsClosed ({y} : Set X) → y ≠ d →
      IsClosed ({z} : Set X) → z ≠ d → y = z) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Sparse X Y 2 ∧
      HasIsolatedPoint Y ∧
      (HasClosedPoint Y ↔ ∃ x : X, IsClosed ({x} : Set X) ∧ x ≠ d) ∧
      ¬VanDouwenDSpace Y ∧ CollectionwiseHausdorffSpace Y ∧
      (HasCutPoint Y ↔ PreconnectedSpace X ∧
        ∃ x : X, ¬IsPreconnected ({x}ᶜ : Set X) ∧ x ≠ d) ∧
      (¬∀ y : Y, ∃ f : Y ≃ₜ Y, f y = y ∧ f ≠ Homeomorph.refl Y) ∧
      HomeomorphismFixedPointProperty Y := by
  classical
  have : FiniteHomeomorphismGroup X := HomeoGroups.rigid_finiteHomeomorphismGroup
  obtain ⟨Y, t, p, m, h, hs, hr, -⟩ :=
    with_marks (fun x ↦ x ≠ d) (show (1 : Cardinal.{u}) < 2 from Cardinal.one_lt_two)
  have hne : m d ≠ 1 := fun he ↦ (hs _).mp he rfl
  have hfin : {x | m x ≠ 1}.Finite := (finite_singleton d).subset fun x hx ↦ by_contra
    fun he ↦ hx ((hs _).mpr he)
  refine ⟨Y, t, sparse h (n := 2) le_rfl (by simpa using hr) hfin hne, ?_, ?_, ?_, ?_, ?_,
    one_doubleton h (hr _ hne) fun x hx ↦ (hs x).mpr hx, ?_⟩
  · obtain ⟨y, _, _, hy, -⟩ := two_middle (X := X)
    obtain ⟨a, ha, hay⟩ := isolated y
    refine h.endpoints.1.mpr ⟨a, ha, (hs a).mpr ?_⟩
    intro he
    have he' : y = d := hay.mem_closed hd he
    exact hy (he' ▸ hd)
  · rw [h.endpoints.2]
    simp only [hs]
  · intro hv
    obtain ⟨y, hy, -, hm⟩ := h.dSpace_iff.mp hv d
    exact (hs y).mp hm (hy.mem_closed hd (mem_singleton d))
  · exact h.collectionwiseHausdorff_iff.mpr fun x y z hy hz h₁ h₂ h₃ h₄ ↦
      hc x y z hy hz h₁ ((hs _).mp h₂) h₃ ((hs _).mp h₄)
  · rw [h.cut_iff]
    simp only [hs]
  obtain ⟨x, hx⟩ := exists_ne d
  exact fixed_rigid h ((hs x).mpr hx) inferInstance

end TopologyByExample.MarkedFibres.InfiniteBase
