/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure

/-!
# Measure preserving maps of coin tosses

The product measure on sequences of coin tosses is preserved by injective changes of the indices,
and by the maps which add to the tosses with index in a set `A` a function of the tosses with index
outside `A`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing MeasureTheory

/-- The product measure of a finite box. -/
theorem coinMeasure_pi {s : Finset ZFSet.{u}} (t : ZFSet.{u} → Set Bool) :
    coinMeasure (Set.pi s t) = ∏ i ∈ s, fairCoin (t i) :=
  Measure.infinitePi_pi _ fun _ _ ↦ .of_discrete

/-- The measure is determined by the measures of the finite boxes. -/
theorem eq_coinMeasure {ν : Measure (ZFSet.{u} → Bool)}
    (h : ∀ (s : Finset ZFSet.{u}) (t : ZFSet.{u} → Set Bool),
      ν (Set.pi s t) = ∏ i ∈ s, fairCoin (t i)) : ν = coinMeasure :=
  Measure.eq_infinitePi _ fun s t _ ↦ h s t

private theorem measurableSet_box (s : Finset ZFSet.{u}) (t : ZFSet.{u} → Set Bool) :
    MeasurableSet (Set.pi (s : Set ZFSet.{u}) t) :=
  .pi s.countable_toSet fun _ _ ↦ .of_discrete

/-- A change of the indices preserves the measure. -/
theorem measurePreserving_comp {φ : ZFSet.{u} → ZFSet.{u}} (hφ : Function.Injective φ) :
    MeasurePreserving (fun x : ZFSet.{u} → Bool ↦ x ∘ φ) coinMeasure coinMeasure := by
  classical
  have hm : Measurable fun x : ZFSet.{u} → Bool ↦ x ∘ φ :=
    measurable_pi_iff.mpr fun i ↦ measurable_pi_apply (φ i)
  refine ⟨hm, eq_coinMeasure fun s t ↦ ?_⟩
  rw [Measure.map_apply hm (measurableSet_box s t)]
  have h : (fun x : ZFSet.{u} → Bool ↦ x ∘ φ) ⁻¹' Set.pi s t =
      Set.pi (s.image φ : Finset ZFSet.{u}) fun j ↦ t (Function.invFun φ j) := by
    ext x
    simp [Set.mem_pi, Function.leftInverse_invFun hφ _]
  rw [h, coinMeasure_pi, Finset.prod_image hφ.injOn]
  exact Finset.prod_congr rfl fun i _ ↦ by rw [Function.leftInverse_invFun hφ i]

private theorem map_xor_fairCoin (b : Bool) : fairCoin.map (fun a ↦ a ^^ b) = fairCoin := by
  refine Measure.ext_of_singleton fun a ↦ ?_
  have h : (fun a ↦ a ^^ b) ⁻¹' {a} = {a ^^ b} := by
    ext c
    cases a <;> cases b <;> cases c <;> simp
  rw [Measure.map_apply .of_discrete .of_discrete, h, fairCoin_singleton, fairCoin_singleton]

/-- Adding a fixed sequence preserves the measure. -/
theorem map_xor (h : ZFSet.{u} → Bool) :
    coinMeasure.map (fun x i ↦ x i ^^ h i) = coinMeasure := by
  unfold coinMeasure
  rw [Measure.infinitePi_map_pi (f := fun i a ↦ a ^^ h i) _ fun i ↦ .of_discrete]
  simp only [map_xor_fairCoin]

open scoped Classical in
/-- Use the first sequence on `A` and the second one outside `A`. -/
@[expose] noncomputable def merge (A : Set ZFSet.{u})
    (p : (ZFSet.{u} → Bool) × (ZFSet.{u} → Bool)) (i : ZFSet.{u}) : Bool :=
  if i ∈ A then p.2 i else p.1 i

/-- Two independent sequences give a random sequence. -/
theorem measurePreserving_merge (A : Set ZFSet.{u}) :
    MeasurePreserving (merge A) (coinMeasure.prod coinMeasure) coinMeasure := by
  classical
  have hm : Measurable (merge A) := measurable_pi_iff.mpr fun i ↦ by
    unfold merge
    split_ifs
    · exact (measurable_pi_apply i).comp measurable_snd
    · exact (measurable_pi_apply i).comp measurable_fst
  refine ⟨hm, eq_coinMeasure fun s t ↦ ?_⟩
  rw [Measure.map_apply hm (measurableSet_box s t)]
  have h : merge A ⁻¹' Set.pi s t = Set.pi (s.filter (· ∉ A) : Finset ZFSet.{u}) t ×ˢ
      Set.pi (s.filter (· ∈ A) : Finset ZFSet.{u}) t := by
    ext ⟨x, y⟩
    simp only [merge, Set.mem_preimage, Set.mem_pi, Set.mem_prod, Finset.mem_coe,
      Finset.mem_filter]
    constructor
    · refine fun h ↦ ⟨fun i hi ↦ ?_, fun i hi ↦ ?_⟩
      · simpa [hi.2] using h i hi.1
      · simpa [hi.2] using h i hi.1
    · rintro ⟨h1, h2⟩ i hi
      by_cases hA : i ∈ A
      · simpa [hA] using h2 i ⟨hi, hA⟩
      · simpa [hA] using h1 i ⟨hi, hA⟩
  rw [h, Measure.prod_prod, coinMeasure_pi, coinMeasure_pi, mul_comm,
    Finset.prod_filter_mul_prod_filter_not]

theorem merge_of_mem {A : Set ZFSet.{u}} {p : (ZFSet.{u} → Bool) × (ZFSet.{u} → Bool)}
    {i : ZFSet.{u}} (h : i ∈ A) : merge A p i = p.2 i := by simp [merge, h]

theorem merge_of_notMem {A : Set ZFSet.{u}} {p : (ZFSet.{u} → Bool) × (ZFSet.{u} → Bool)}
    {i : ZFSet.{u}} (h : i ∉ A) : merge A p i = p.1 i := by simp [merge, h]

/-- Let `h` depend only on the coordinates outside `A`, and let it vanish outside `A`. Then adding
`h` preserves the measure. -/
theorem measurePreserving_xor {A : Set ZFSet.{u}} {h : (ZFSet.{u} → Bool) → ZFSet.{u} → Bool}
    (hm : Measurable h) (hA : ∀ x y, (∀ i ∉ A, x i = y i) → h x = h y)
    (h0 : ∀ x, ∀ i ∉ A, h x i = false) :
    MeasurePreserving (fun x i ↦ x i ^^ h x i) coinMeasure coinMeasure := by
  have hxor : Measurable fun b : Bool × Bool ↦ b.1 ^^ b.2 := .of_discrete
  have hgm : Measurable (Function.uncurry fun (x y : ZFSet.{u} → Bool) i ↦ y i ^^ h x i) :=
    measurable_pi_iff.mpr fun i ↦ hxor.comp
      (f := fun p : (ZFSet.{u} → Bool) × (ZFSet.{u} → Bool) ↦ (p.2 i, h p.1 i))
      (((measurable_pi_apply i).comp measurable_snd).prodMk
        ((measurable_pi_apply i).comp (hm.comp measurable_fst)))
  have hs : MeasurePreserving
      (fun p : (ZFSet.{u} → Bool) × (ZFSet.{u} → Bool) ↦ (id p.1, fun i ↦ p.2 i ^^ h p.1 i))
        (coinMeasure.prod coinMeasure) (coinMeasure.prod coinMeasure) :=
    (MeasurePreserving.id coinMeasure).skew_product
      (g := fun (x y : ZFSet.{u} → Bool) i ↦ y i ^^ h x i) hgm
      (.of_forall fun x ↦ map_xor (h x))
  have hΘ : Measurable fun (x : ZFSet.{u} → Bool) i ↦ x i ^^ h x i :=
    measurable_pi_iff.mpr fun i ↦ hxor.comp
      ((measurable_pi_apply i).prodMk ((measurable_pi_apply i).comp hm))
  have hg := measurePreserving_merge A
  refine ⟨hΘ, ?_⟩
  have he : (fun (x : ZFSet.{u} → Bool) i ↦ x i ^^ h x i) ∘ merge A =
      merge A ∘ fun p ↦ (id p.1, fun i ↦ p.2 i ^^ h p.1 i) := by
    funext p i
    have h1 : h (merge A p) = h p.1 := hA _ _ fun i hi ↦ by simp [merge, hi]
    by_cases hi : i ∈ A
    · simp [merge, h1, hi]
    · simp [merge, hi, h0]
  calc coinMeasure.map (fun x i ↦ x i ^^ h x i)
      = ((coinMeasure.prod coinMeasure).map (merge A)).map fun x i ↦ x i ^^ h x i := by
        rw [hg.map_eq]
    _ = coinMeasure := by
        rw [Measure.map_map hΘ hg.measurable, he, (hg.comp hs).map_eq]

end TopologyByExample.RandomAutomorphisms
