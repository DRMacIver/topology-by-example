/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CompactnessVariants
import all TopologyByExample.Theorems.TinyBundle037
import TopologyByExample.Theorems.PseudocompactMeta
import TopologyByExample.Theorems.Paracompactness
import Mathlib.Tactic.TypeStar

/-!
# Orbits and real functions under periodic abelian actions

We apply the finite subgroup argument for clopen orbit closures to
the cozero sets. The compact space needed to select finitely many
translates is the image under all translates of a real function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups.AbelianOrbit

variable {X : Type*} [TopologicalSpace X]

private def orbitSupport (f : C(X, ℝ)) : Set (Quotient (homeoOrbitSetoid X)) :=
  Quotient.mk (homeoOrbitSetoid X) '' {x | f x ≠ 0}

private theorem orbitSupport_iff {x : X} {f : C(X, ℝ)} :
    Quotient.mk (homeoOrbitSetoid X) x ∈ orbitSupport f ↔ ∃ g : X ≃ₜ X, f (g x) ≠ 0 := by
  constructor
  · rintro ⟨y, hy, he⟩
    obtain ⟨g, hg⟩ := Quotient.exact he.symm
    exact ⟨g, hg.symm ▸ hy⟩
  rintro ⟨g, hg⟩
  exact ⟨g x, hg, Quotient.sound ⟨g.symm, g.symm_apply_apply x⟩⟩

variable [LindelofSpace X] [PseudocompactSpace X]

private theorem compact_range (f : C(X, ℝ)) :
    IsCompact (range fun x : X ↦ fun g : X ≃ₜ X ↦ f (g x)) := by
  let p (x : X) (g : X ≃ₜ X) := f (g x)
  have hp : Continuous p := continuous_pi fun g ↦ f.continuous.comp g.continuous
  have : PseudocompactSpace (range p) :=
    PseudocompactSpace.of_surjective hp.rangeFactorization rangeFactorization_surjective
  have : LindelofSpace (range p) := isLindelof_iff_lindelofSpace.mp (isLindelof_range hp)
  have : ParacompactSpace (range p) := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact isCompact_iff_compactSpace.mpr compactSpace_of_pseudocompact_metacompact

variable [PreconnectedSpace X] [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X]
  [FinitelyManyOrbitsSpace X]

/-- Every orbit meets every nonempty cozero set. -/
theorem meets_cozero (f : C(X, ℝ)) {a : X} (ha : f a ≠ 0) (y : X) :
    ∃ g : X ≃ₜ X, f (g y) ≠ 0 := by
  classical
  have : Finite (Quotient (homeoOrbitSetoid X)) := FinitelyManyOrbitsSpace.out
  let S := {s | ∃ u : C(X, ℝ), (∃ x, u x ≠ 0) ∧ s = orbitSupport u ∧ s ⊆ orbitSupport f}
  obtain ⟨s, ⟨u, ⟨x, hx⟩, rfl, hs⟩, hmin⟩ :=
    (toFinite S).exists_minimal ⟨_, f, ⟨a, ha⟩, rfl, Subset.rfl⟩
  obtain ⟨r, hr, hrx⟩ := exists_between (abs_pos.mpr hx)
  let v : C(X, ℝ) := ⟨fun z ↦ max (|u z| - r) 0,
    (u.continuous.abs.sub continuous_const).max continuous_const⟩
  have hv (z) : v z ≠ 0 ↔ r < |u z| := by
    change max (|u z| - r) 0 ≠ 0 ↔ _
    rw [ne_eq, max_eq_right_iff, not_le, sub_pos]
  have hsub : orbitSupport v ⊆ orbitSupport u := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨z, abs_pos.mp (hr.trans ((hv z).mp hz)), rfl⟩
  have hrev : orbitSupport u ⊆ orbitSupport v :=
    hmin ⟨v, ⟨x, (hv x).mpr hrx⟩, rfl, hsub.trans hs⟩ hsub
  let p (z : X) (g : X ≃ₜ X) := u (g z)
  let K := range p ∩ {w | r ≤ |w (Homeomorph.refl X)|}
  have hk : IsCompact K :=
    (compact_range u).inter_right (isClosed_le continuous_const (continuous_apply _).abs)
  let U (g : X ≃ₜ X) := {w : (X ≃ₜ X) → ℝ | r < |w g|}
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover U
    (fun g ↦ isOpen_lt continuous_const (continuous_apply g).abs) (by
      rintro _ ⟨⟨z, rfl⟩, hz⟩
      have hzu : u z ≠ 0 := abs_pos.mp (hr.trans_le hz)
      obtain ⟨g, hg⟩ := orbitSupport_iff.mp (hrev ⟨z, hzu, rfl⟩)
      exact mem_iUnion.mpr ⟨g, (hv _).mp hg⟩)
  let H := Subgroup.closure (t : Set (X ≃ₜ X))
  have : Finite H := finite_generated t
  let B := ⋃ g : H, {z | r < |u (g.val z)|}
  have he : B = ⋃ g : H, {z | r ≤ |u (g.val z)|} := by
    ext z
    constructor
    · intro hz
      obtain ⟨g, hg⟩ := mem_iUnion.mp hz
      exact mem_iUnion.mpr ⟨g, (show r < |u (g.val z)| from hg).le⟩
    intro hz
    obtain ⟨g, hg⟩ := mem_iUnion.mp hz
    have hK : p (g.val z) ∈ K := ⟨mem_range_self _, hg⟩
    obtain ⟨b, hb, hbg⟩ := mem_iUnion₂.mp (ht hK)
    have hb' : b ∈ H := Subgroup.subset_closure hb
    exact mem_iUnion.mpr ⟨(⟨b, hb'⟩ : H) * g, hbg⟩
  have hc : IsClopen B := by
    refine ⟨?_, isOpen_iUnion fun g ↦
      isOpen_lt continuous_const (u.continuous.comp g.val.continuous).abs⟩
    rw [he]
    exact isClosed_iUnion_of_finite fun g ↦
      isClosed_le continuous_const (u.continuous.comp g.val.continuous).abs
  have hn : B.Nonempty := ⟨x, mem_iUnion.mpr ⟨1, hrx⟩⟩
  have hall := (preconnectedSpace_iff_clopen.mp ‹PreconnectedSpace X› B hc).resolve_left hn.ne_empty
  obtain ⟨g, hg⟩ := mem_iUnion.mp (show y ∈ B from hall.symm ▸ mem_univ y)
  exact orbitSupport_iff.mp (hs (hsub (orbitSupport_iff.mpr ⟨g.val, (hv _).mpr hg⟩)))

/-- Fixed points give equality on an orbit for each pair of real functions
related by a homeomorphism, hence equality everywhere. -/
theorem stronglyConnected [HomeomorphismFixedPointProperty X] : StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  have invariant (g : X ≃ₜ X) (z : X) : f (g z) = f z := by
    obtain ⟨w, hw⟩ := HomeomorphismFixedPointProperty.out g
    by_contra h
    obtain ⟨b, hb⟩ := meets_cozero (f.comp g.toContinuousMap - f) (a := z) (sub_ne_zero.mpr h) w
    have he : g (b w) = b (g w) := DFunLike.congr_fun (AbelianHomeomorphismGroup.out b g) w
    rw [hw] at he
    exact hb (sub_eq_zero.mpr (congrArg f he))
  by_contra h
  obtain ⟨g, hg⟩ := meets_cozero (f - ContinuousMap.const X (f y)) (a := x) (sub_ne_zero.mpr h) y
  exact hg (sub_eq_zero.mpr (invariant g y))

end TopologyByExample.HomeoGroups.AbelianOrbit
