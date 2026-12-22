/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedSparseSize
public import TopologyByExample.Theorems.ArtinianMarkedCutBase
import TopologyByExample.Theorems.HomeomorphismGroupCore
import Mathlib.Tactic.NormNum

/-!
# A single two-point fibre over an infinite rigid quotient

Doubling a point of an infinite rigid Artinian space leaves
a trivial point stabilizer. The doubled point can be a generic
or focal point, or it can have neither endpoint property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

variable [T0Space X] [ArtinianSpace X] [Infinite X]

omit [T0Space X] in
/-- Select a unique endpoint to be doubled, or choose a point of neither
kind to preserve the endpoints. -/
theorem select_double (G F : Prop) (hg : G → HasGenericPoint X) (hf : F → HasFocalPoint X)
    (hn : ¬(G ∧ F)) :
    ∃ d : X, (∀ x : X, IsOpen ({x} : Set X) → (x = d ↔ G)) ∧
      (∀ x : X, IsClosed ({x} : Set X) → (x = d ↔ F)) := by
  obtain ⟨y, _, hyo, hyc, -⟩ := two_middle (X := X)
  by_cases hG : G
  · obtain ⟨d, hd⟩ := (hg hG).out
    refine ⟨d, fun x hx ↦ iff_of_true ?_ hG, fun x hx ↦ iff_of_false ?_ (fun hF ↦ hn ⟨hG, hF⟩)⟩
    · exact (show d = x from (hd x).mem_open hx (mem_singleton x)).symm
    intro hxd
    have hy : y = x := (hd y).mem_closed hx (show d ∈ ({x} : Set X) from hxd.symm)
    exact hyc (hy.symm ▸ hx)
  by_cases hF : F
  · obtain ⟨d, hd⟩ := (hf hF).out
    refine ⟨d, fun x hx ↦ iff_of_false ?_ hG, fun x hx ↦ iff_of_true ?_ hF⟩
    · intro hxd
      have hy : y = x := (hd y).mem_open hx (show d ∈ ({x} : Set X) from hxd.symm)
      exact hyo (hy.symm ▸ hx)
    exact (show d = x from (hd x).mem_closed hx (mem_singleton x)).symm
  exact ⟨y, fun _ hx ↦ iff_of_false (fun he ↦ hyo (he ▸ hx)) hG,
    fun _ hx ↦ iff_of_false (fun he ↦ hyc (he ▸ hx)) hF⟩

/-- Double one point to obtain a trivial point stabilizer, preserving
all closed points and all isolated points except for the chosen deletion. -/
theorem realize_double [RigidSpace X] (G F : Prop) (hg : G → HasGenericPoint X)
    (hf : F → HasFocalPoint X) (hn : ¬(G ∧ F)) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Sparse X Y 2 ∧
      (¬G → IsolatedCuts X → HasCutPoint X → HasCutPoint Y) ∧
      (HasIsolatedPoint Y ↔ ¬G) ∧
      (HasClosedPoint Y ↔ ¬F ∧ HasClosedPoint X) ∧
      (VanDouwenDSpace Y ↔ ¬F ∧ VanDouwenDSpace X) ∧
      (CollectionwiseHausdorffSpace Y ↔ F ∨ CollectionwiseHausdorffSpace X) ∧
      (¬∀ y : Y, ∃ f : Y ≃ₜ Y, f y = y ∧ f ≠ Homeomorph.refl Y) ∧
      HomeomorphismFixedPointProperty Y := by
  classical
  have : FiniteHomeomorphismGroup X := HomeoGroups.rigid_finiteHomeomorphismGroup
  obtain ⟨d, ho, hc⟩ := select_double G F hg hf hn
  obtain ⟨Y, t, p, m, h, hs, hr, -⟩ :=
    with_marks (fun x ↦ x ≠ d) (show (1 : Cardinal.{u}) < 2 from Cardinal.one_lt_two)
  have hd : m d ≠ 1 := fun he ↦ (hs _).mp he rfl
  have hfin : {x | m x ≠ 1}.Finite := (finite_singleton d).subset fun x hx ↦ by_contra
    fun he ↦ hx ((hs _).mpr he)
  have hcl (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ ¬F :=
    (hs x).trans (not_congr (hc x hx))
  have hab := cwh_all h hcl
  rw [not_not] at hab
  refine ⟨Y, t, sparse h (n := 2) le_rfl (by simpa using hr) hfin hd,
    keep_isolated_cut h (fun x hG hx _ ↦ (hs x).mpr fun he ↦ hG ((ho x hx).mp he)), ?_, ?_,
    dSpace_all h hcl, hab, one_doubleton h (hr _ hd) fun x hx ↦ (hs x).mpr hx, ?_⟩
  · rw [h.endpoints.1]
    constructor
    · rintro ⟨x, hx, h₁⟩ hG
      exact (hs _).mp h₁ ((ho x hx).mpr hG)
    intro hG
    obtain ⟨a, ha, -⟩ := isolated d
    exact ⟨a, ha, (hs _).mpr fun he ↦ hG ((ho a ha).mp he)⟩
  · rw [h.endpoints.2]
    constructor
    · rintro ⟨x, hx, h₁⟩
      exact ⟨(hcl x hx).mp h₁, ⟨x, hx⟩⟩
    rintro ⟨hF, hX⟩
    obtain ⟨x, hx⟩ := hX.exists_isClosed
    exact ⟨x, hx, (hcl x hx).mpr hF⟩
  obtain ⟨x, hx⟩ := exists_ne d
  exact fixed_rigid h ((hs x).mpr hx) inferInstance

end TopologyByExample.MarkedFibres.InfiniteBase
