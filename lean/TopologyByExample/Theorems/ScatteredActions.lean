/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.Separation
import Mathlib.Tactic.TypeStar

/-!
# Permuting isolated points

In a T₁ space transpositions of isolated points are homeomorphisms.
An infinite regular scattered space contains an infinite set of isolated
points on which even arbitrary permutations extend by the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private theorem scattered_dense [ScatteredSpace X] :
    Dense {x : X | IsOpen ({x} : Set X)} := by
  apply dense_iff_inter_open.mpr
  intro U hu hn
  obtain ⟨x, hx, V, hv, hs⟩ := ScatteredSpace.exists_isolated hn
  refine ⟨x, hx, isOpen_iff_mem_nhds.mpr ?_⟩
  rintro _ (rfl : _ = x)
  exact mem_of_superset (inter_mem hv (hu.mem_nhds hx)) hs

private theorem countable_baire_dense [Countable X] [T1Space X] [BaireSpace X] :
    Dense {x : X | IsOpen ({x} : Set X)} := by
  let I := {x : X // ¬ IsOpen ({x} : Set X)}
  have hd (i : I) : Dense ({i.val}ᶜ : Set X) := by
    apply dense_iff_inter_open.mpr
    intro U hu hn
    by_contra he
    have hs : U ⊆ {i.val} := fun x hx ↦ by_contra fun h ↦ he ⟨x, hx, h⟩
    obtain ⟨x, hx⟩ := hn
    have heq := Subset.antisymm hs (singleton_subset_iff.mpr ((show x = i.val from hs hx) ▸ hx))
    exact i.property (heq ▸ hu)
  refine (dense_iInter_of_isOpen (fun _ : I ↦ isOpen_compl_singleton) hd).mono ?_
  exact fun x hx ↦ by_contra fun h ↦ mem_iInter.mp hx (⟨x, h⟩ : I) rfl

private theorem finite_of_finite_isolated [T1Space X]
    (hd : Dense {x : X | IsOpen ({x} : Set X)})
    (hf : {x : X | IsOpen ({x} : Set X)}.Finite) : Finite X := by
  rw [← finite_univ_iff, ← hd.closure_eq, hf.isClosed.closure_eq]
  exact hf

private theorem swap_isolated [T1Space X] {a b : X} (ha : IsOpen ({a} : Set X))
    (hb : IsOpen ({b} : Set X)) :
    ∃ h : X ≃ₜ X, h a = b ∧ ∀ y, y ≠ a → y ≠ b → h y = y := by
  classical
  let e := Equiv.swap a b
  have hc : Continuous e := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    by_cases h : x ∈ ({a, b} : Set X)
    · have ho : IsOpen ({x} : Set X) := by
        rcases h with rfl | h
        · exact ha
        exact (show x = b from h).symm ▸ hb
      exact mem_of_superset (ho.mem_nhds (mem_singleton x)) (singleton_subset_iff.mpr hx)
    have he (y : X) (hy : y ∉ ({a, b} : Set X)) : e y = y :=
      Equiv.swap_apply_of_ne_of_ne (fun h ↦ hy (.inl h)) (fun h ↦ hy (.inr h))
    have hU : x ∈ U := (he x h) ▸ (show e x ∈ U from hx)
    filter_upwards [hu.mem_nhds hU, (isClosed_singleton.union
      isClosed_singleton).isOpen_compl.mem_nhds h] with y hy hy'
    exact show e y ∈ U by rwa [he y hy']
  exact ⟨⟨e, hc, by simpa [e] using hc⟩, Equiv.swap_apply_left _ _,
    fun _ ha hb ↦ Equiv.swap_apply_of_ne_of_ne ha hb⟩

private theorem abelian_dense_finite [T1Space X] [AbelianHomeomorphismGroup X]
    (hd : Dense {x : X | IsOpen ({x} : Set X)}) : Finite X := by
  apply finite_of_finite_isolated hd
  by_contra hi
  have hi' : {x : X | IsOpen ({x} : Set X)}.Infinite := hi
  obtain ⟨a, ha⟩ := hi'.nonempty
  obtain ⟨b, hb, hba⟩ := (hi'.sdiff (finite_singleton a)).nonempty
  obtain ⟨c, hc, hcab⟩ := (hi'.sdiff ((finite_singleton b).insert a)).nonempty
  have hca : c ≠ a := fun h ↦ hcab (.inl h)
  have hcb : c ≠ b := fun h ↦ hcab (.inr h)
  obtain ⟨f, hf, hf'⟩ := swap_isolated ha hb
  obtain ⟨g, hg, hg'⟩ := swap_isolated ha hc
  have he : g (f a) = f (g a) :=
    congrArg (fun k : X ≃ₜ X ↦ k a) (AbelianHomeomorphismGroup.out f g)
  rw [hf, hg, hg' b hba hcb.symm, hf' c hca hcb] at he
  exact hcb he.symm

private theorem finite_dense_finite [T1Space X] [FiniteHomeomorphismGroup X]
    (hd : Dense {x : X | IsOpen ({x} : Set X)}) : Finite X := by
  apply finite_of_finite_isolated hd
  rcases eq_empty_or_nonempty {x : X | IsOpen ({x} : Set X)} with h | ⟨x, hx⟩
  · rw [h]
    exact finite_empty
  have := FiniteHomeomorphismGroup.out (X := X)
  refine (finite_range fun f : X ≃ₜ X ↦ f x).subset ?_
  intro y hy
  obtain ⟨f, hf, _⟩ := swap_isolated hx hy
  exact ⟨f, hf⟩

/-- A scattered T₁ space with abelian homeomorphism group is finite. -/
theorem scattered_t1_abelian_finite [ScatteredSpace X] [T1Space X] [AbelianHomeomorphismGroup X] :
    Finite X := abelian_dense_finite scattered_dense

/-- A scattered T₁ space with finite homeomorphism group is finite. -/
theorem scattered_t1_finiteHomeo_finite [ScatteredSpace X] [T1Space X]
    [FiniteHomeomorphismGroup X] : Finite X := finite_dense_finite scattered_dense

/-- A countable Baire T₁ space with abelian homeomorphism group is finite. -/
theorem countable_baire_t1_abelian_finite [Countable X] [BaireSpace X] [T1Space X]
    [AbelianHomeomorphismGroup X] : Finite X := abelian_dense_finite countable_baire_dense

/-- A countable Baire T₁ space with finite homeomorphism group is finite. -/
theorem countable_baire_t1_finiteHomeo_finite [Countable X] [BaireSpace X] [T1Space X]
    [FiniteHomeomorphismGroup X] : Finite X := finite_dense_finite countable_baire_dense

private theorem unrestricted [RegularSpace X] [ScatteredSpace X] [Infinite X] :
    ∃ D : Set X, D.Infinite ∧ (∀ x ∈ D, IsOpen ({x} : Set X)) ∧
      ∀ x ∉ D, ∀ U : Set X, IsOpen U → x ∈ U → Dᶜ ∈ 𝓝 x ∨ (D \ U).Finite := by
  let I := {x : X | IsOpen ({x} : Set X)}
  by_cases hex : ∃ D : Set X, D ⊆ I ∧ D.Infinite ∧ IsClosed D
  · obtain ⟨D, hs, hi, hc⟩ := hex
    exact ⟨D, hi, fun _ hx ↦ hs hx, fun _ hx _ _ _ ↦ .inl (hc.isOpen_compl.mem_nhds hx)⟩
  have hn : Iᶜ.Nonempty := by
    by_contra h
    exact hex ⟨univ, fun x _ ↦ by_contra fun hx ↦ h ⟨x, hx⟩, infinite_univ, isClosed_univ⟩
  obtain ⟨p, hp, V, hv, hsub⟩ := ScatteredSpace.exists_isolated hn
  obtain ⟨C, hn, hc, hcv⟩ := exists_mem_nhds_isClosed_subset hv
  have hs : C \ {p} ⊆ I := fun x hx ↦
    by_contra fun h ↦ hx.2 (hsub ⟨hcv hx.1, h⟩)
  have hi : (C \ {p}).Infinite := by
    intro hf
    apply hp
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    rw [show y = p from hy]
    refine mem_of_superset (inter_mem hn (hf.isClosed.isOpen_compl.mem_nhds
      (show p ∈ (C \ {p})ᶜ by simp))) ?_
    exact fun x hx ↦ by_contra fun h ↦ hx.2 ⟨hx.1, h⟩
  refine ⟨_, hi, fun _ hx ↦ hs hx, fun x hx U hu hxu ↦ ?_⟩
  by_cases h : x ∈ C
  · have he : x = p := by_contra fun h' ↦ hx ⟨h, h'⟩
    subst x
    right
    have hf : (C \ U).Finite := by
      by_contra hinf
      exact hex ⟨_, (show C \ U ⊆ C \ {p} from sdiff_subset_sdiff_right
        (singleton_subset_iff.mpr hxu)).trans hs, hinf, hc.sdiff hu⟩
    exact hf.subset (sdiff_subset_sdiff_left sdiff_subset)
  exact .inl (mem_of_superset (hc.isOpen_compl.mem_nhds h) (compl_subset_compl.mpr sdiff_subset))

private theorem extend_isolated [T1Space X] {D : Set X}
    (ho : ∀ x ∈ D, IsOpen ({x} : Set X))
    (hb : ∀ x ∉ D, ∀ U : Set X, IsOpen U → x ∈ U → Dᶜ ∈ 𝓝 x ∨ (D \ U).Finite)
    (e : D ≃ₜ D) : ∃ f : X ≃ₜ X, ∀ x : D, f x = (e x).val := by
  classical
  let ext (σ : Equiv.Perm D) := σ.extendDomain (Equiv.refl D)
  have onD (σ : Equiv.Perm D) (x : D) : ext σ x = (σ x).val :=
    σ.extendDomain_apply_image (Equiv.refl D) x
  have offD (σ : Equiv.Perm D) {x : X} (hx : x ∉ D) : ext σ x = x :=
    σ.extendDomain_apply_not_subtype (Equiv.refl D) hx
  have cont (σ : Equiv.Perm D) : Continuous (ext σ) := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    by_cases hd : x ∈ D
    · exact mem_of_superset ((ho x hd).mem_nhds (mem_singleton x)) (singleton_subset_iff.mpr hx)
    have hxu : x ∈ U := offD σ hd ▸ (show ext σ x ∈ U from hx)
    rcases hb x hd U hu hxu with h | h
    · filter_upwards [h, hu.mem_nhds hxu] with y hy hy'
      exact show ext σ y ∈ U by rwa [offD σ hy]
    have hf := h.preimage (ext σ).injective.injOn
    have hm : x ∈ (ext σ ⁻¹' (D \ U))ᶜ := fun h ↦ h.2 hx
    filter_upwards [hf.isClosed.isOpen_compl.mem_nhds hm, hu.mem_nhds hxu] with y hy hy'
    by_cases hdy : y ∈ D
    · have hs : ext σ y ∈ D := (onD σ ⟨y, hdy⟩).symm ▸ (σ ⟨y, hdy⟩).property
      exact by_contra fun h ↦ hy ⟨hs, h⟩
    exact show ext σ y ∈ U by rwa [offD σ hdy]
  exact ⟨⟨ext e.toEquiv, cont _, cont e.symm.toEquiv⟩, onD _⟩

/-- An infinite regular scattered space contains an infinite discrete set of isolated points
whose permutations all extend to homeomorphisms. -/
theorem extend_permutations_of_regular_scattered [RegularSpace X] [ScatteredSpace X] [Infinite X] :
    ∃ D : Set X, D.Infinite ∧ (∀ x ∈ D, IsOpen ({x} : Set X)) ∧ DiscreteTopology D ∧
      ∀ e : D ≃ₜ D, ∃ f : X ≃ₜ X, ∀ x : D, f x = (e x).val := by
  obtain ⟨D, hi, ho, hb⟩ := unrestricted (X := X)
  have hd : IsDiscrete D := isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, ho x hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  exact ⟨D, hi, ho, isDiscrete_iff_discreteTopology.mp hd, extend_isolated ho hb⟩

/-- In a regular scattered space a countable homeomorphism group forces finiteness. -/
theorem regular_scattered_countableHomeo_finite [RegularSpace X] [ScatteredSpace X]
    [CountableHomeomorphismGroup X] : Finite X := by
  by_contra h
  have : Infinite X := not_finite_iff_infinite.mp h
  obtain ⟨D, hi, _, hd, he⟩ := extend_permutations_of_regular_scattered (X := X)
  choose f hf using he
  have hinj : Function.Injective f := by
    intro e g heg
    ext x
    rw [← hf, heg, hf]
  have := CountableHomeomorphismGroup.out (X := X)
  have : CountableHomeomorphismGroup D := ⟨hinj.countable⟩
  exact hi (finite_coe_iff.mp discrete_countableHomeo_finite)

/-- In a regular scattered space a torsion homeomorphism group forces finiteness. -/
theorem regular_scattered_torsion_finite [RegularSpace X] [ScatteredSpace X]
    [TorsionHomeomorphismGroup X] : Finite X := by
  by_contra h
  have : Infinite X := not_finite_iff_infinite.mp h
  obtain ⟨D, hi, _, hd, he⟩ := extend_permutations_of_regular_scattered (X := X)
  have : TorsionHomeomorphismGroup D := by
    constructor
    intro e
    obtain ⟨f, hf⟩ := he e
    obtain ⟨n, hn, hn'⟩ := TorsionHomeomorphismGroup.out f
    have hs : Function.Semiconj (Subtype.val : D → X) e f := fun x ↦ (hf x).symm
    exact ⟨n, hn, funext fun x ↦ Subtype.ext ((hs.iterate_right n x).trans (congrFun hn' _))⟩
  exact hi (finite_coe_iff.mp discrete_torsionHomeo_finite)

end TopologyByExample.HomeoGroups
