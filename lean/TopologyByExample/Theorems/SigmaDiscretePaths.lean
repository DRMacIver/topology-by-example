/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Compactness.Lindelof
import TopologyByExample.Theorems.ForcingBaseTwin092
import Mathlib.Analysis.Real.Cardinality

/-!
# Paths in σ-discrete spaces

Continuous maps from hereditarily Lindelöf spaces to σ-discrete spaces have
countable range. In particular, each path has countable range. Under R₀
the projection of the path to the Kolmogorov quotient must then be constant.
Every based cube can therefore be contracted relative to its boundary by
moving the whole image to the basepoint at once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.SigmaDiscreteSpace

variable {X : Type*} [TopologicalSpace X] [SigmaDiscreteSpace X]

/-- Each discrete layer meets the image of a hereditarily Lindelöf space in a countable set. -/
theorem countable_range {Y : Type*} [TopologicalSpace Y] [HereditarilyLindelofSpace Y]
    {f : Y → X} (hf : Continuous f) : (range f).Countable := by
  obtain ⟨D, hc, hd⟩ := out (X := X)
  have he : (⋃ n, f '' (f ⁻¹' D n)) = range f := by
    rw [← image_iUnion, ← preimage_iUnion, hc, preimage_univ, image_univ]
  rw [← he]
  exact countable_iUnion fun n ↦
    ((HereditarilyLindelofSpace.isLindelof _).image hf).countable_of_isDiscrete
      ((hd n).mono (image_preimage_subset _ _))

/-- The uncountable interval cannot inject continuously into a σ-discrete space. -/
theorem subsingleton_of_injectivelyPathConnected [InjectivelyPathConnectedSpace X] :
    Subsingleton X := by
  constructor
  intro x y
  by_contra h
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y h
  have hc : Countable I := countable_univ_iff.mp (by
    simpa using (countable_range p.continuous).preimage hp)
  exact Cardinal.aleph0_lt_continuum.not_ge (Cardinal.mk_unitInterval ▸
    Cardinal.mk_le_aleph0_iff.mpr hc)

/-- In an R₀ space the projected path has countable T₁ image, hence is constant. -/
theorem inseparable_of_joined [R0Space X] {x y : X} (h : Joined x y) : Inseparable x y := by
  obtain ⟨p⟩ := h
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  let q := SeparationQuotient.mk ∘ p
  have hq : Continuous q := SeparationQuotient.continuous_mk.comp p.continuous
  have : Countable (range q) := by
    rw [show range q = _ from range_comp SeparationQuotient.mk p]
    exact ((countable_range p.continuous).image _).to_subtype
  have he : q 0 = q 1 := congrArg Subtype.val
    (PreconnectedSpace.constant_of_countable (X := I)
      inferInstance hq.rangeFactorization (x := 0) (y := 1))
  apply SeparationQuotient.mk_eq_mk.mp
  simpa only [q, Function.comp_apply, p.source, p.target] using he

/-- All paths in a σ-discrete T₁ space are constant. -/
theorem totallyPathDisconnected [T1Space X] : TotallyPathDisconnectedSpace X :=
  ⟨fun _ _ h ↦ (inseparable_of_joined h).eq⟩

/-- In a path connected σ-discrete R₀ space all points are indistinguishable. -/
theorem indiscrete [R0Space X] [PathPreconnectedSpace X] : IndiscreteTopology X :=
  .of_forall_inseparable fun x y ↦ inseparable_of_joined (PathPreconnectedSpace.joined x y)

/-- Every based cube in a σ-discrete R₀ space takes all its values in the
indistinguishability class of the basepoint. -/
theorem aspherical [R0Space X] : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  have trivial (f : GenLoop (Fin n) X x) : GenLoop.Homotopic f GenLoop.const := by
    have hi (z : Fin n → I) : Inseparable (f z) x := by
      have hj := (PathConnectedSpace.joined z 0).map f.val.continuous
      rw [f.property 0 ⟨⟨0, by omega⟩, .inl rfl⟩] at hj
      exact inseparable_of_joined hj
    refine ⟨{
      toFun := fun u ↦ if u.1 = 0 then f u.2 else x
      continuous_toFun := ?_
      map_zero_left := fun _ ↦ ite_eq_left rfl
      map_one_left := fun _ ↦ ite_eq_right one_ne_zero
      prop' := ?_ }⟩
    · refine (continuous_congr_of_inseparable (g := fun _ ↦ x) ?_).mpr continuous_const
      intro u
      split
      · exact hi u.2
      exact .refl _
    intro t z hz
    exact ite_eq_left_iff.mpr fun _ ↦ (f.property z hz).symm
  exact ⟨fun a b ↦ Quotient.inductionOn₂ a b fun f g ↦
    Quotient.sound ((trivial f).trans (trivial g).symm)⟩

end TopologyByExample.SigmaDiscreteSpace
