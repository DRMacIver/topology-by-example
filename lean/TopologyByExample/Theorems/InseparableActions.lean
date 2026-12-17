/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableOpenOrbits
import all TopologyByExample.Theorems.CountableOpenOrbits

/-!
# Homeomorphisms within indistinguishability classes

Any family of permutations of the fibres of the neighbourhood filter map
gives a homeomorphism. Countability restricts the sizes and number of the
nonsingleton fibres. The fixed-point property requires a singleton fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Topology Function

variable {X : Type*} [TopologicalSpace X]

private abbrev Fiber (q : Filter X) := {x : X // 𝓝 x = q}

private def fiberPerm (g : ∀ q : Filter X, Equiv.Perm (Fiber q)) : X ≃ₜ X :=
  let e := Equiv.sigmaFiberEquiv (𝓝 : X → Filter X)
  let f := e.symm.trans ((Equiv.sigmaCongrRight g).trans e)
  ⟨f, continuous_same_nhds (fun x ↦ (g (𝓝 x) ⟨x, rfl⟩).property),
    continuous_same_nhds (fun x ↦ ((g (𝓝 x)).symm ⟨x, rfl⟩).property)⟩

private theorem fiberPerm_apply (g : ∀ q : Filter X, Equiv.Perm (Fiber q))
    (q : Filter X) (x : Fiber q) :
    fiberPerm g x = (g q x).val := by
  rcases x with ⟨x, rfl⟩
  rfl

private theorem finite_fiber [CountableHomeomorphismGroup X] (q : Filter X) :
    Finite (Fiber q) := by
  classical
  let f (e : Equiv.Perm (Fiber q)) := update (fun t ↦ Equiv.refl (Fiber t)) q e
  have hi : Injective (fun e ↦ fiberPerm (f e)) := by
    intro e d h
    ext x
    have hh := congrArg (fun g : X ≃ₜ X ↦ g x) h
    simpa only [fiberPerm_apply, f, update_self] using hh
  have := CountableHomeomorphismGroup.out (X := X)
  have := hi.countable
  exact finite_of_countable_perm _

private theorem finite_nonsingleton_fibers [CountableHomeomorphismGroup X] :
    {q : Filter X | Nontrivial (Fiber q)}.Finite := by
  classical
  by_contra hi
  let a := Set.Infinite.natEmbedding _ hi
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨g, hg⟩ := exists_surjective_nat (X ≃ₜ X)
  have aux (q : Filter X) : ∃ e : Equiv.Perm (Fiber q),
      ∀ n, (a n).val = q → ∃ x : Fiber q, (e x).val ≠ g n x := by
    by_cases h : ∃ n, (a n).val = q
    · obtain ⟨i, rfl⟩ := h
      have : Nontrivial (Fiber (a i).val) := (a i).property
      obtain ⟨x, y, hxy⟩ := exists_pair_ne (Fiber (a i).val)
      by_cases hx : g i x = x.val
      · refine ⟨Equiv.swap x y, fun n hn ↦ ?_⟩
        obtain rfl := a.injective (Subtype.ext hn)
        exact ⟨x, by rw [Equiv.swap_apply_left, hx]; exact fun e ↦ hxy (Subtype.ext e.symm)⟩
      refine ⟨Equiv.refl _, fun n hn ↦ ?_⟩
      obtain rfl := a.injective (Subtype.ext hn)
      exact ⟨x, Ne.symm hx⟩
    exact ⟨Equiv.refl _, fun n hn ↦ (h ⟨n, hn⟩).elim⟩
  choose e he using aux
  obtain ⟨n, hn⟩ := hg (fiberPerm e)
  obtain ⟨x, hx⟩ := he (a n).val n rfl
  exact hx (by rw [hn, fiberPerm_apply])

/-- Only finitely many points have an indistinguishable partner when the
homeomorphism group is countable. -/
theorem finite_inseparable_points [CountableHomeomorphismGroup X] :
    {x : X | ∃ y ≠ x, Inseparable x y}.Finite := by
  refine (finite_nonsingleton_fibers.biUnion (fun q _ ↦
    (finite_coe_iff.mp (finite_fiber q) : {x : X | 𝓝 x = q}.Finite))).subset ?_
  rintro x ⟨y, hy, hxy⟩
  have h : Nontrivial (Fiber (𝓝 x)) :=
    ⟨⟨⟨y, hxy.symm⟩, ⟨x, rfl⟩, fun e ↦ hy (congrArg Subtype.val e)⟩⟩
  exact mem_iUnion₂.mpr ⟨𝓝 x, h, rfl⟩

private theorem partners [HomogeneousSpace X] (h : ¬ T0Space X) (z : X) :
    ∃ y ≠ z, Inseparable z y := by
  rw [t0Space_iff_inseparable] at h
  push Not at h
  obtain ⟨x, y, hxy, hn⟩ := h
  obtain ⟨g, rfl⟩ := HomogeneousSpace.out x z
  exact ⟨g y, fun e ↦ hn (g.injective e.symm), hxy.map g.continuous⟩

/-- A homogeneous non-T₀ space with countably many homeomorphisms is finite. -/
theorem finite_of_homogeneous_not_t0_countableHomeo [HomogeneousSpace X]
    [CountableHomeomorphismGroup X] (h : ¬ T0Space X) : Finite X :=
  finite_univ_iff.mp (finite_inseparable_points.subset fun x _ ↦ partners h x)

private theorem exists_derangement (Y : Type*) [Nontrivial Y] :
    ∃ e : Equiv.Perm Y, ∀ y, e y ≠ y := by
  by_contra! h
  let _ : TopologicalSpace Y := ⊥
  have : DiscreteTopology Y := ⟨rfl⟩
  have : HomeomorphismFixedPointProperty Y := ⟨fun g ↦ h g.toEquiv⟩
  exact not_subsingleton Y discrete_hfpp_subsingleton

/-- The homeomorphism fixed-point property forces T₀ in a homogeneous space. -/
theorem t0_of_homogeneous_hfpp [HomogeneousSpace X] [HomeomorphismFixedPointProperty X] :
    T0Space X := by
  by_contra h
  have aux (q : Filter X) : ∃ e : Equiv.Perm (Fiber q), ∀ x, e x ≠ x := by
    cases isEmpty_or_nonempty (Fiber q) with
    | inl he => exact ⟨Equiv.refl _, fun x ↦ isEmptyElim x⟩
    | inr hne =>
      obtain ⟨⟨x, rfl⟩⟩ := hne
      obtain ⟨y, hy, hxy⟩ := partners h x
      have : Nontrivial (Fiber (𝓝 x)) :=
        ⟨⟨⟨y, hxy.symm⟩, ⟨x, rfl⟩, fun e ↦ hy (congrArg Subtype.val e)⟩⟩
      exact exists_derangement _
  choose e he using aux
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out (fiberPerm e)
  exact he (𝓝 x) ⟨x, rfl⟩ (Subtype.ext hx)

end TopologyByExample.HomeoGroups
