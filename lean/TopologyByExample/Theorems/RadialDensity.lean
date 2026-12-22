/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# The cardinality of radial semiregular spaces

In a radial semiregular `T₀` space, a point is determined by the transfinite sequences in a dense
set that converge to it. If the dense set has at most `κ` points and `κ` is singular, sequences of
length less than `κ` suffice. So the space has at most `2 ^ (κ ^< κ)` points, and at most
`2 ^ (2 ^< 𝔠)` points if `κ = 𝔠`.

A sequence is coded by the order relation on its set of terms.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal

universe u

namespace TopologyByExample.RadialDensity

variable {X : Type u}

/-- Some final segment of the relation `R` lies in `V`. -/
def Tail (R : Set (X × X)) (V : Set X) : Prop :=
  ∃ a, (a, a) ∈ R ∧ ∀ b, (a, b) ∈ R → b ∈ V

/-- Every neighbourhood of `x` contains a final segment of the relation `R`. -/
def Conv [TopologicalSpace X] (R : Set (X × X)) (x : X) : Prop :=
  ∀ V ∈ 𝓝 x, Tail R V

/-- A closure point of a small subset of a radial space is the limit of a short sequence. -/
theorem exists_conv [TopologicalSpace X] [RadialSpace X] {κ : Cardinal.{u}} (hk : κ.IsSingular)
    {A : Set X} (hA : #A ≤ κ) {x : X} (hx : x ∈ closure A) :
    ∃ R ⊆ A ×ˢ A, #R < κ ∧ Conv R x := by
  obtain ⟨S, _, _, _, hS, ht⟩ := RadialSpace.out A x hx
  obtain ⟨E, hE, hc⟩ := Order.exists_cof_eq S
  have hEk : #E < κ := by
    rw [hc]
    refine (((Order.cof_le_cardinalMk S).trans (mk_le_mk_of_subset hS)).trans hA).lt_of_ne ?_
    intro h
    exact hk.cof_ord_ne (h ▸ Order.cof_ord_cof S)
  let g : E × E → X × X := fun p ↦ (p.1.val, p.2.val)
  refine ⟨g '' {p | p.1 ≤ p.2}, ?_, ?_, ?_⟩
  · rintro _ ⟨p, -, rfl⟩
    exact ⟨hS p.1.val.property, hS p.2.val.property⟩
  · refine (mk_image_le.trans (mk_set_le _)).trans_lt ?_
    rw [← mul_def]
    exact mul_lt_of_lt hk.aleph0_le hEk hEk
  · intro V hV
    obtain ⟨s, hs⟩ := eventually_atTop.mp (ht hV)
    obtain ⟨e, he, hse⟩ := hE s
    refine ⟨e, ⟨(⟨e, he⟩, ⟨e, he⟩), le_rfl, rfl⟩, ?_⟩
    rintro b ⟨⟨p, q⟩, hpq, hg⟩
    obtain ⟨h1, rfl⟩ := Prod.ext_iff.mp hg
    have hp : p.val = e := Subtype.ext h1
    exact hs q.val (hse.trans (hp ▸ hpq))

/-- A set of size at most `κ` has at most `κ ^< κ` subsets of size less than `κ`. -/
theorem mk_small_subsets_le {α : Type u} {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (ha : #α ≤ κ) :
    #{s : Set α // #s < κ} ≤ κ ^< κ := by
  have hself : κ ≤ κ ^< κ := by
    simpa using le_powerlt κ (one_lt_aleph0.trans_le hk)
  let I := κ.ord.ToType
  have hI : #I = κ := by simp [I]
  let c : I → Cardinal.{u} := fun i ↦ #(Iio i)
  have hc (i : I) : c i < κ := by
    simpa only [hI] using mk_Iio_lt i (by simp [I])
  have hex (s : {s : Set α // #s < κ}) : ∃ i, #s.val ≤ c i := by
    have h : (#s.val).ord < Ordinal.type (α := I) (· < ·) := by
      simpa [I] using ord_lt_ord.mpr s.property
    refine ⟨Ordinal.enum (α := I) (· < ·) ⟨_, h⟩, ?_⟩
    have := Ordinal.typein_enum (α := I) (· < ·) h
    have := congrArg Ordinal.card this
    simp only [card_ord] at this
    exact this.ge
  choose i hi using hex
  let f : {s : Set α // #s < κ} → Σ j, {s : Set α // #s ≤ c j} := fun s ↦ ⟨i s, s.val, hi s⟩
  have hf : Function.Injective f := by
    intro s t h
    have := congrArg (fun p : Σ j, {s : Set α // #s ≤ c j} ↦ p.2.val) h
    exact Subtype.ext this
  refine (mk_le_of_injective hf).trans ?_
  rw [mk_sigma]
  refine (sum_le_sum _ (fun _ ↦ κ ^< κ) fun j ↦ ?_).trans ?_
  · refine (mk_bounded_set_le α (c j)).trans ?_
    exact (power_le_power_right (max_le ha hk)).trans (le_powerlt κ (hc j))
  · rw [sum_const, lift_id, lift_id, hI]
    exact mul_le_of_le (hk.trans hself) hself le_rfl

/-- A radial semiregular `T₀` space with a dense set of size at most a singular cardinal `κ` has
at most `2 ^ (κ ^< κ)` points. -/
theorem mk_le [TopologicalSpace X] [T0Space X] [SemiregularSpace X] [RadialSpace X]
    {κ : Cardinal.{u}} (hk : κ.IsSingular) {D : Set X} (hD : Dense D) (hc : #D ≤ κ) :
    #X ≤ 2 ^ (κ ^< κ) := by
  let P := {R : Set (D × D) // #R < κ}
  let v : D × D → X × X := Prod.map (↑) (↑)
  let f : X → Set P := fun x ↦ {R | Conv (v '' R.val) x}
  have key (U : Set X) (hU : interior (closure U) = U) (x : X) :
      x ∈ U ↔ ∀ R ∈ f x, Tail (v '' R.val) U := by
    have ho : IsOpen U := hU ▸ isOpen_interior
    refine ⟨fun hx R hR ↦ hR U (ho.mem_nhds hx), fun h ↦ ?_⟩
    by_contra hx
    rw [← hU, ← mem_compl_iff, ← closure_compl] at hx
    have hx' := closure_minimal (hD.open_subset_closure_inter
      isClosed_closure.isOpen_compl) isClosed_closure hx
    obtain ⟨R, hR, hRk, hRx⟩ := exists_conv hk
      ((mk_le_mk_of_subset inter_subset_right).trans hc) hx'
    have hv : Function.Injective v := Subtype.val_injective.prodMap Subtype.val_injective
    have hi : v '' (v ⁻¹' R) = R := by
      refine image_preimage_eq_of_subset fun p hp ↦ ?_
      exact ⟨(⟨p.1, (hR hp).1.right⟩, ⟨p.2, (hR hp).2.right⟩), rfl⟩
    have hs : #(v ⁻¹' R) < κ := (mk_preimage_of_injective _ _ hv).trans_lt hRk
    obtain ⟨a, ha, hb⟩ := h ⟨v ⁻¹' R, hs⟩ (by simpa only [f, mem_ofPred_eq, hi] using hRx)
    rw [hi] at ha hb
    exact (hR ha).1.left (subset_closure (hb a ha))
  have hf : Function.Injective f := by
    intro x y h
    refine SemiregularSpace.isTopologicalBasis.inseparable_iff.mpr (fun U hU ↦ ?_) |>.eq
    rw [key U hU x, key U hU y, h]
  refine (mk_le_of_injective hf).trans ?_
  rw [mk_set]
  refine power_le_power_left two_ne_zero (mk_small_subsets_le hk.aleph0_le ?_)
  rw [← mul_def]
  exact mul_le_of_le hk.aleph0_le hc hc

/-- Short powers of `𝔠` are short powers of two. -/
theorem continuum_powerlt : (𝔠 : Cardinal.{u}) ^< 𝔠 ≤ 2 ^< 𝔠 := by
  refine powerlt_le.mpr fun ν hν ↦ ?_
  have h : (𝔠 : Cardinal.{u}) ^ ν = 2 ^ (ℵ₀ * ν) := by rw [power_mul, two_power_aleph0]
  rw [h]
  exact le_powerlt 2 (mul_lt_of_lt aleph0_le_continuum aleph0_lt_continuum hν)

/-- If the continuum is singular, a radial semiregular `T₀` space of density at most `𝔠` has at
most `2 ^ (2 ^< 𝔠)` points. -/
theorem mk_le_of_continuum_singular [TopologicalSpace X] [T0Space X] [SemiregularSpace X]
    [RadialSpace X] (hs : (𝔠 : Cardinal.{u}).IsSingular) (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 2 ^ (2 ^< (𝔠 : Cardinal.{u})) := by
  obtain ⟨D, hD, hc⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp hd
  exact (mk_le hs hD hc).trans
    (power_le_power_left two_ne_zero continuum_powerlt)

/-- If the continuum is singular and `2 ^ (2 ^< 𝔠) = 2 ^ 𝔠`, a radial semiregular `T₀` space of
density at most `𝔠` has at most `2 ^ 𝔠` points. -/
theorem mk_le_two_power_continuum [TopologicalSpace X] [T0Space X] [SemiregularSpace X]
    [RadialSpace X] (hs : (𝔠 : Cardinal.{u}).IsSingular)
    (hp : (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^< 𝔠) = 2 ^ 𝔠)
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 2 ^ 𝔠 :=
  hp ▸ mk_le_of_continuum_singular hs hd

end TopologyByExample.RadialDensity
