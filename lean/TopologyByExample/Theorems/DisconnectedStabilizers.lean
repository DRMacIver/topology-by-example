/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Theorems.OrbitCutPoint
import all TopologyByExample.Theorems.OrbitCutPoint
import TopologyByExample.Theorems.SparseTwin042
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Point stabilizers in disconnected spaces

If only the identity fixes a point, every clopen set missing that point meets
each orbit at most once. If the orbit of the point crosses a clopen partition,
the whole homeomorphism group has at most two elements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver. Codex factored out the bound on the group order under the direction
of Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.PointStabilizers

open OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X] {x : X} {U : Set X}

private theorem injective_of_trivial
    (h : ¬ ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    Function.Injective (fun e : X ≃ₜ X ↦ e x) := by
  intro e g he
  have hid : e.trans g.symm = Homeomorph.refl X := by
    by_contra hn
    exact h ⟨e.trans g.symm, g.symm_apply_eq.mpr he, hn⟩
  ext z
  have hz : g.symm (e z) = z := congrArg (fun f : X ≃ₜ X ↦ f z) hid
  exact g.symm_apply_eq.mp hz

private theorem crossing (hx : Function.Injective (fun e : X ≃ₜ X ↦ e x))
    (hu : IsClopen U) (hxu : x ∉ U) (e : X ≃ₜ X) :
    (∀ y ∈ U, e y ∈ U) ∨ (e.symm x ∈ U ∧ ∀ y ∈ U, e y ∈ U → e y = y) := by
  let A := U ∩ e ⁻¹' Uᶜ
  have ha : IsClopen A := hu.inter (hu.compl.preimage e.continuous)
  have hd : ∀ z ∈ A, e z ∉ A := fun _ hz h ↦ hz.2 h.1
  let k := clopenSwap e A ha hd
  by_cases hm : e.symm x ∈ U
  · have hk : k (e.symm x) = x :=
      (clopenSwap_apply_of_mem _ _ _ _ (show e.symm x ∈ A from
        ⟨hm, by simpa using hxu⟩)).trans (e.apply_symm_apply x)
    have he : k.symm = e.symm := hx (k.symm_apply_eq.mpr hk.symm)
    have he' : k = e := by simpa using congrArg Homeomorph.symm he
    right
    refine ⟨hm, fun y hy hey ↦ ?_⟩
    have hya : e.symm y ∉ A := fun h ↦ h.2 (by simpa using hy)
    exact (congrArg (fun f : X ≃ₜ X ↦ f y) he'.symm).trans
      (clopenSwap_apply_of_not_mem _ _ _ _ (fun h ↦ h.2 hey) hya)
  have hk : k = Homeomorph.refl X := hx
    (clopenSwap_apply_of_not_mem _ _ _ _ (fun h ↦ hxu h.1) (fun h ↦ hm h.1))
  left
  intro y hy
  by_contra hn
  have he : k y = e y := clopenSwap_apply_of_mem _ _ _ _ ⟨hy, hn⟩
  rw [hk] at he
  exact hn (he ▸ hy)

private theorem restricted (hx : Function.Injective (fun e : X ≃ₜ X ↦ e x))
    (hu : IsClopen U) (hxu : x ∉ U) (e : X ≃ₜ X)
    (he : ∀ y ∈ U, e y ∈ U) (he' : ∀ y ∈ U, e.symm y ∈ U) :
    ∀ y ∈ U, e y = y := by
  classical
  have cont (f : X ≃ₜ X) : Continuous (fun z ↦ if z ∈ U then f z else z) := by
    refine Continuous.if (fun z hz ↦ ?_) f.continuous continuous_id
    simp [hu.frontier_eq] at hz
  let k : X ≃ₜ X := {
    toFun := fun z ↦ if z ∈ U then e z else z
    invFun := fun z ↦ if z ∈ U then e.symm z else z
    left_inv := fun z ↦ by by_cases hz : z ∈ U <;> simp [hz, he]
    right_inv := fun z ↦ by by_cases hz : z ∈ U <;> simp [hz, he']
    continuous_toFun := cont e
    continuous_invFun := cont e.symm }
  have hk : k = Homeomorph.refl X := hx (ite_eq_right hxu)
  intro y hy
  have heq : k y = e y := ite_eq_left hy
  exact heq.symm.trans (congrArg (fun f : X ≃ₜ X ↦ f y) hk)

/-- If evaluation at a point is injective, every clopen set missing it
meets each homeomorphism orbit at most once. -/
theorem clopen_injOn (hx : Function.Injective (fun e : X ≃ₜ X ↦ e x))
    (hu : IsClopen U) (hxu : x ∉ U) : InjOn (Quotient.mk (homeoOrbitSetoid X)) U := by
  intro y hy z hz he
  obtain ⟨e, rfl⟩ := Quotient.exact he
  rcases crossing hx hu hxu e with h | h
  · rcases crossing hx hu hxu e.symm with h' | h'
    · exact (restricted hx hu hxu e h h' y hy).symm
    simpa using h'.2 _ hz (by simpa using hy)
  exact (h.2 _ hy hz).symm

private theorem away (hd : ¬ PreconnectedSpace X) (x : X) :
    ∃ U : Set X, IsClopen U ∧ x ∉ U ∧ U.Nonempty := by
  rw [preconnectedSpace_iff_clopen] at hd
  push Not at hd
  obtain ⟨V, hv, hn, hp⟩ := hd
  by_cases h : x ∈ V
  · exact ⟨Vᶜ, hv.compl, fun he ↦ he h, (ne_univ_iff_exists_notMem V).mp hp⟩
  exact ⟨V, hv, h, hn⟩

/-- Without isolated points, finitely many orbits in a disconnected space
force a nonidentity homeomorphism fixing any prescribed point. -/
theorem of_finitelyManyOrbits [FinitelyManyOrbitsSpace X] (hd : ¬ PreconnectedSpace X)
    (hi : ¬ HasIsolatedPoint X) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  intro x
  by_contra hn
  obtain ⟨U, hu, hxu, hne⟩ := away hd x
  exact hi (OrbitCutPoint.isolated_of_open hu.isOpen hne
    (clopen_injOn (injective_of_trivial hn) hu hxu))

/-- In a disconnected space with open orbits and no isolated points every
point stabilizer is nontrivial. -/
theorem of_openOrbits [OpenOrbitsSpace X] (hd : ¬ PreconnectedSpace X)
    (hi : ¬ HasIsolatedPoint X) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  intro x
  by_contra hn
  obtain ⟨U, hu, hxu, y, hy⟩ := away hd x
  have he : U ∩ {z | ∃ e : X ≃ₜ X, e y = z} = {y} := by
    refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr ⟨hy, Homeomorph.refl X, rfl⟩)
    exact (clopen_injOn (injective_of_trivial hn) hu hxu hy hz.1 (Quotient.sound hz.2)).symm
  exact hi ⟨y, he ▸ hu.isOpen.inter (OpenOrbitsSpace.out y)⟩

/-- When a point with trivial stabilizer moves across a clopen partition,
the only homeomorphisms are the identity and the given mover. -/
theorem two_of_crossing (hx : Function.Injective (fun e : X ≃ₜ X ↦ e x))
    (hu : IsClopen U) (hxu : x ∉ U) {g : X ≃ₜ X} (hg : g x ∈ U) (e : X ≃ₜ X) :
    e = Homeomorph.refl X ∨ e = g := by
  have hz : Function.Injective (fun f : X ≃ₜ X ↦ f (g x)) := by
    intro f k he
    have heq : g.trans f = g.trans k := hx he
    ext y
    simpa using congrArg (fun t : X ≃ₜ X ↦ t (g.symm y)) heq
  by_cases hm : e x ∈ U
  · right
    exact hx (clopen_injOn hx hu hxu hm hg
      (Quotient.sound ⟨e.symm.trans g, by simp⟩))
  left
  exact hx (clopen_injOn hz hu.compl (fun h ↦ h hg) hm hxu
    (Quotient.sound ⟨e.symm, e.symm_apply_apply x⟩))

private theorem finite_of_two {g : X ≃ₜ X} (h : ∀ e : X ≃ₜ X, e = Homeomorph.refl X ∨ e = g) :
    FiniteHomeomorphismGroup X := by
  have hs : (univ : Set (X ≃ₜ X)) ⊆ {Homeomorph.refl X, g} := fun e _ ↦ h e
  exact ⟨finite_univ_iff.mp (((finite_singleton g).insert _).subset hs)⟩

/-- A trivial stabilizer and a fixed-point-free map on a disconnected space
leave at most two possible homeomorphisms. -/
theorem atMostTwo_of_not_hfpp (hd : ¬ PreconnectedSpace X)
    (hf : ¬ HomeomorphismFixedPointProperty X)
    (hn : ¬ ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    ∃ g : X ≃ₜ X, ∀ e : X ≃ₜ X, e = Homeomorph.refl X ∨ e = g := by
  have hx := injective_of_trivial hn
  obtain ⟨U, hu, hxu, y, hy⟩ := away hd x
  by_cases hm : ∃ g : X ≃ₜ X, g x ∈ U
  · obtain ⟨g, hg⟩ := hm
    exact ⟨g, two_of_crossing hx hu hxu hg⟩
  exfalso
  apply hf
  constructor
  intro e
  have h (f : X ≃ₜ X) : ∀ z ∈ U, f z ∈ U :=
    (crossing hx hu hxu f).resolve_right fun hf ↦ hm ⟨f.symm, hf.1⟩
  exact ⟨y, restricted hx hu hxu e (h e) (h e.symm) y hy⟩

/-- If a disconnected space admits a fixed-point-free homeomorphism and has
an infinite homeomorphism group, every point stabilizer is nontrivial. -/
theorem of_not_hfpp (hd : ¬ PreconnectedSpace X)
    (hf : ¬ HomeomorphismFixedPointProperty X) (hi : ¬ FiniteHomeomorphismGroup X) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  intro x
  by_contra hn
  obtain ⟨_, hg⟩ := atMostTwo_of_not_hfpp hd hf hn
  exact hi (finite_of_two hg)

/-- An infinite homeomorphism group on a totally separated space has a
nontrivial stabilizer at every point. -/
theorem of_totallySeparated [TotallySeparatedSpace X] (hi : ¬ FiniteHomeomorphismGroup X) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  intro x
  by_contra hn
  have hx := injective_of_trivial hn
  apply hi
  by_cases hm : ∃ g : X ≃ₜ X, g x ≠ x
  · obtain ⟨g, hg⟩ := hm
    obtain ⟨U, hu, hg', hx'⟩ := exists_isClopen_of_totally_separated hg
    exact finite_of_two (two_of_crossing hx hu hx' hg')
  exact finite_of_two (g := Homeomorph.refl X) fun e ↦
    Or.inl (hx (show e x = x from by_contra fun h ↦ hm ⟨e, h⟩))

end TopologyByExample.PointStabilizers
