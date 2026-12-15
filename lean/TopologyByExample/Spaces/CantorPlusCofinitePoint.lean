/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.Order.T5

/-!
# The Cantor set with a cofinite extra point

The space `TopologyByExample.CantorPlusCofinitePoint`.

Add to the Cantor set `ℕ → Bool` a point `p` whose neighbourhoods are the cofinite sets. The space
is `T₁`, and since nonempty open subsets of the Cantor set are infinite, every neighbourhood of `p`
meets every nonempty open set.

* If a continuous self-map `f` moves `p` to a Cantor point `c`, then `f` is constant: another
  Cantor value would give disjoint open preimages, one of them containing `p`; and the value `p`
  would give a nonempty open preimage of the complement of `{c}`, which meets the open preimage
  of the Cantor part (a neighbourhood of `p`) and so produces another Cantor value. So `f` fixes
  `c`, and every continuous self-map has a fixed point.
* Along a path, the set where the path takes a given Cantor value is closed, and open because on an
  interval mapped into the (open, totally disconnected) Cantor part the path is constant. So every
  path is constant.
* The sequence of unit vectors converges both to the zero sequence and to `p`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The Cantor set with one extra point `none`. -/
def CantorPlusCofinitePoint : Type := Option (ℕ → Bool)

namespace CantorPlusCofinitePoint

/-- The extra point. -/
def extraPoint : CantorPlusCofinitePoint := none

/-- The inclusion of the Cantor set. -/
def ofCantor (a : ℕ → Bool) : CantorPlusCofinitePoint := some a

/-- The Cantor part of a set. -/
def cantorPart (U : Set CantorPlusCofinitePoint) : Set (ℕ → Bool) := ofCantor ⁻¹' U

/-- A set is open when its Cantor part is open, and cofinite if the set contains `extraPoint`. -/
instance : TopologicalSpace CantorPlusCofinitePoint where
  IsOpen U := IsOpen (cantorPart U) ∧ (extraPoint ∈ U → (cantorPart U)ᶜ.Finite)
  isOpen_univ := ⟨isOpen_univ, fun _ => by simp [cantorPart]⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h => ?_⟩
    have : (cantorPart (U ∩ V))ᶜ = (cantorPart U)ᶜ ∪ (cantorPart V)ᶜ := by
      simp [cantorPart, preimage_inter]
    rw [this]
    exact (hU.2 h.1).union (hV.2 h.2)
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h => ?_⟩
    · have : cantorPart (⋃₀ S) = ⋃ U ∈ S, cantorPart U := by simp [cantorPart, preimage_sUnion]
      rw [this]
      exact isOpen_biUnion fun U hU => (hS U hU).1
    · obtain ⟨U, hU, hpU⟩ := mem_sUnion.1 h
      exact (hS U hU).2 hpU |>.subset (compl_subset_compl.2
        (preimage_mono (subset_sUnion_of_mem hU)))

/-- The open sets of the space. -/
theorem isOpen_iff (U : Set CantorPlusCofinitePoint) :
    IsOpen U ↔ IsOpen (cantorPart U) ∧ (extraPoint ∈ U → (cantorPart U)ᶜ.Finite) := Iff.rfl

/-- The inclusion of the Cantor set is injective. -/
theorem ofCantor_injective : Function.Injective ofCantor := Option.some_injective _

/-- The Cantor set is an open subspace. -/
theorem isOpenEmbedding_ofCantor : IsOpenEmbedding ofCantor := by
  refine .of_continuous_injective_isOpenMap ?_ ofCantor_injective ?_
  · exact continuous_def.2 fun U hU => hU.1
  · intro V hV
    refine (isOpen_iff _).2 ⟨?_, fun h => ?_⟩
    · rw [cantorPart, preimage_image_eq _ ofCantor_injective]
      exact hV
    · obtain ⟨a, -, ha⟩ := h
      cases ha

/-- The complement of `extraPoint` is open. -/
theorem isOpen_compl_extraPoint : IsOpen ({extraPoint}ᶜ : Set CantorPlusCofinitePoint) := by
  refine (isOpen_iff _).2 ⟨?_, fun h => absurd rfl h⟩
  have : cantorPart {extraPoint}ᶜ = univ := by
    ext b
    simp only [cantorPart, mem_preimage, mem_compl_iff, mem_singleton_iff, mem_univ, iff_true]
    exact Option.some_ne_none b
  rw [this]
  exact isOpen_univ

/-- The complement of a Cantor point is open. -/
theorem isOpen_compl_ofCantor (a : ℕ → Bool) :
    IsOpen ({ofCantor a}ᶜ : Set CantorPlusCofinitePoint) := by
  have h1 : cantorPart {ofCantor a}ᶜ = {a}ᶜ := by
    ext b
    simp only [cantorPart, mem_preimage, mem_compl_iff, mem_singleton_iff,
      ofCantor_injective.eq_iff]
  refine (isOpen_iff _).2 ⟨?_, fun _ => ?_⟩
  · rw [h1]
    exact isClosed_singleton.isOpen_compl
  · rw [h1, compl_compl]
    exact finite_singleton a

/-- The space is `T₁`. -/
instance : T1Space CantorPlusCofinitePoint := by
  refine ⟨fun x => ⟨?_⟩⟩
  cases x with
  | none => exact isOpen_compl_extraPoint
  | some a => exact isOpen_compl_ofCantor a

/-- Nonempty open subsets of the Cantor set are infinite. -/
theorem infinite_of_isOpen {V : Set (ℕ → Bool)} (hV : IsOpen V) (hne : V.Nonempty) :
    V.Infinite := by
  obtain ⟨q, hq⟩ := hne
  obtain ⟨t, ⟨x, n, rfl⟩, hqt, htV⟩ :=
    (PiNat.isTopologicalBasis_cylinders fun _ : ℕ => Bool).mem_nhds_iff.1 (hV.mem_nhds hq)
  let ψ : (ℕ → Bool) → (ℕ → Bool) := fun w k => if k < n then q k else w (k - n)
  have hψ : Function.Injective ψ := by
    intro w w' h
    funext m
    have := congrFun h (m + n)
    simpa [ψ] using this
  have hψV : range ψ ⊆ V := by
    rintro _ ⟨w, rfl⟩
    refine htV fun i hi => ?_
    simp only [ψ, hi, ite_true]
    exact hqt i hi
  intro hfin
  have : Finite (ℕ → Bool) := by
    have := (hfin.subset hψV).preimage hψ.injOn
    rw [preimage_range] at this
    exact finite_univ_iff.1 this
  exact not_finite (ℕ → Bool)

/-- Every neighbourhood of `extraPoint` meets every nonempty open set. -/
theorem inter_nonempty {U V : Set CantorPlusCofinitePoint} (hU : IsOpen U) (hpU : extraPoint ∈ U)
    (hV : IsOpen V) (hne : V.Nonempty) : (U ∩ V).Nonempty := by
  by_cases hpV : extraPoint ∈ V
  · exact ⟨extraPoint, hpU, hpV⟩
  obtain ⟨x, hx⟩ := hne
  cases x with
  | none => exact absurd hx hpV
  | some a =>
    obtain ⟨b, hbV, hbU⟩ := ((infinite_of_isOpen hV.1 ⟨a, hx⟩).sdiff (hU.2 hpU)).nonempty
    exact ⟨ofCantor b, not_not.1 hbU, hbV⟩

/-- The space has the fixed-point property. -/
instance : FixedPointProperty CantorPlusCofinitePoint := by
  refine ⟨fun f hf => ?_⟩
  cases hfp : f extraPoint with
  | none => exact ⟨extraPoint, hfp⟩
  | some c₀ =>
    have hA : ∀ y d, f y = ofCantor d → d = c₀ := by
      intro y d hy
      by_contra hdc
      obtain ⟨V, W, hV, hW, hcV, hdW, hVW⟩ := t2_separation (Ne.symm hdc)
      obtain ⟨z, hzV, hzW⟩ := inter_nonempty
        ((isOpenEmbedding_ofCantor.isOpenMap V hV).preimage hf)
        (show f extraPoint ∈ ofCantor '' V from ⟨c₀, hcV, hfp.symm⟩)
        ((isOpenEmbedding_ofCantor.isOpenMap W hW).preimage hf) ⟨y, d, hdW, hy.symm⟩
      obtain ⟨v, hv, hv'⟩ := hzV
      obtain ⟨w, hw, hw'⟩ := hzW
      exact hVW.ne_of_mem hv hw (ofCantor_injective (hv'.trans hw'.symm))
    have hB : ∀ y, f y ≠ extraPoint := by
      intro y hy
      obtain ⟨z, hz1, hz2⟩ := inter_nonempty
        ((isOpenEmbedding_ofCantor.isOpenMap univ isOpen_univ).preimage hf)
        (show f extraPoint ∈ ofCantor '' univ from ⟨c₀, mem_univ _, hfp.symm⟩)
        ((isClosed_singleton (x := ofCantor c₀)).isOpen_compl.preimage hf)
        ⟨y, by simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, hy]; exact
          (Option.some_ne_none c₀).symm⟩
      obtain ⟨d, -, hd⟩ := hz1
      exact hz2 (by rw [← hd, hA z d hd.symm]; rfl)
    refine ⟨ofCantor c₀, ?_⟩
    cases h : f (ofCantor c₀) with
    | none => exact absurd h (hB _)
    | some d => rw [hA _ d h]; rfl

/-- A preconnected set of Cantor points has at most one point. -/
theorem subsingleton_of_subset_range {T : Set CantorPlusCofinitePoint} (hT : IsPreconnected T)
    (hTc : T ⊆ range ofCantor) : T.Subsingleton := by
  have h : IsPreconnected (ofCantor ⁻¹' T) := by
    rw [← isOpenEmbedding_ofCantor.isInducing.isPreconnected_image, image_preimage_eq_of_subset hTc]
    exact hT
  intro x hx y hy
  obtain ⟨a, rfl⟩ := hTc hx
  obtain ⟨b, rfl⟩ := hTc hy
  rw [h.subsingleton hx hy]

/-- The space is totally path-disconnected. -/
instance : TotallyPathDisconnectedSpace CantorPlusCofinitePoint := by
  refine ⟨fun x y ⟨γ⟩ => ?_⟩
  by_cases hex : ∃ t a, γ t = ofCantor a
  · obtain ⟨t₀, a, ht₀⟩ := hex
    let S : Set unitInterval := γ ⁻¹' {ofCantor a}
    have hclosed : IsClosed S := isClosed_singleton.preimage γ.continuous
    have hopen : IsOpen S := by
      refine isOpen_iff_mem_nhds.2 fun t ht => ?_
      have hR : γ ⁻¹' range ofCantor ∈ 𝓝 t :=
        (isOpenEmbedding_ofCantor.isOpen_range.preimage γ.continuous).mem_nhds ⟨a, ht.symm⟩
      refine mem_of_superset (ordConnectedComponent_mem_nhds.2 hR) fun s hs => ?_
      have hT : IsPreconnected (γ '' uIcc t s) :=
        isPreconnected_uIcc.image γ γ.continuous.continuousOn
      exact (subsingleton_of_subset_range hT (image_subset_iff.2 hs)
        (mem_image_of_mem γ right_mem_uIcc) (mem_image_of_mem γ left_mem_uIcc)).trans ht
    have hS := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨t₀, ht₀⟩
    have h0 : γ 0 = ofCantor a := (hS ▸ mem_univ (0 : unitInterval) : (0 : unitInterval) ∈ S)
    have h1 : γ 1 = ofCantor a := (hS ▸ mem_univ (1 : unitInterval) : (1 : unitInterval) ∈ S)
    rw [γ.source] at h0
    rw [γ.target] at h1
    rw [h0, h1]
  · push Not at hex
    have hn : ∀ t, γ t = extraPoint := fun t => by
      cases h : γ t with
      | none => rfl
      | some a => exact absurd h (hex t a)
    exact γ.source.symm.trans ((hn 0).trans ((hn 1).symm.trans γ.target))

/-- The unit vectors converge both to the zero sequence and to `extraPoint`. -/
theorem not_uniqueSequentialLimitsSpace :
    ¬ UniqueSequentialLimitsSpace CantorPlusCofinitePoint := by
  intro h
  let e : ℕ → ℕ → Bool := fun n k => decide (k = n)
  have he : Function.Injective e := fun n m hnm => by
    have := congrFun hnm n
    simpa [e, eq_comm] using this
  have h0 : Tendsto e atTop (𝓝 fun _ => false) := by
    refine tendsto_pi_nhds.2 fun k => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [e, hn.ne]
  have h1 : Tendsto (fun n => ofCantor (e n)) atTop (𝓝 (ofCantor fun _ => false)) :=
    (isOpenEmbedding_ofCantor.continuous.tendsto _).comp h0
  have h2 : Tendsto (fun n => ofCantor (e n)) atTop (𝓝 extraPoint) := by
    refine tendsto_nhds.2 fun U hU hpU => ?_
    have hfin := ((isOpen_iff U).1 hU).2 hpU
    rw [← Nat.cofinite_eq_atTop]
    exact Filter.eventually_cofinite.2 (hfin.preimage he.injOn)
  exact Option.some_ne_none _ (h.eq_of_tendsto h1 h2)

end CantorPlusCofinitePoint

end TopologyByExample
