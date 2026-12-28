/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.Resolved.UniversalClass
public import TopologyByExample.Cardinals.ProductWeight
public import TopologyByExample.Cardinals.StandardCompact

/-!
# Compacta of weight at most the continuum

A compact Hausdorff space of weight at most 𝔠 carries at most 𝔠 continuous real-valued functions:
a function is determined by countably many finite unions of basic sets, one between each pair of
its rational sublevel sets. A family of at most 𝔠 subsets of a set N gives a compact Hausdorff
space of weight at most 𝔠 with a map from N having dense range, on which all the sets of the
family have continuous characteristic functions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UniversalCompacta

/-- A compact Hausdorff space of weight at most 𝔠 has at most 𝔠 continuous real functions. -/
theorem mk_continuousMap_le (K : Type) [TopologicalSpace K] [CompactSpace K]
    (h : topWeight K ≤ 𝔠) : #C(K, ℝ) ≤ 𝔠 := by
  classical
  obtain ⟨B, hB, hb⟩ := UniversalT0.exists_base (I := (𝔠 : Cardinal.{0}).out) aleph0_le_continuum
    (mk_out _).ge h
  let U (F : Finset (𝔠 : Cardinal.{0}).out) : Set K := ⋃ i ∈ F, B i
  have hex (f : C(K, ℝ)) (p q : ℚ) (hpq : p < q) :
      ∃ F, f ⁻¹' Iic (p : ℝ) ⊆ U F ∧ U F ⊆ f ⁻¹' Iio (q : ℝ) := by
    have hc : IsCompact (f ⁻¹' Iic (p : ℝ)) := (isClosed_Iic.preimage f.continuous).isCompact
    have ho : IsOpen (f ⁻¹' Iio (q : ℝ)) := isOpen_Iio.preimage f.continuous
    have hsub : f ⁻¹' Iic (p : ℝ) ⊆ f ⁻¹' Iio (q : ℝ) := fun x hx ↦
      lt_of_le_of_lt hx (by exact_mod_cast hpq)
    let J : Set (𝔠 : Cardinal.{0}).out := {i | B i ⊆ f ⁻¹' Iio (q : ℝ)}
    obtain ⟨F, hF⟩ := hc.elim_finite_subcover (fun i : J ↦ B i) (fun i ↦ hB i) fun x hx ↦ by
      obtain ⟨i, h1, h2⟩ := hb x _ ho (hsub hx)
      exact mem_iUnion.mpr ⟨⟨i, h2⟩, h1⟩
    refine ⟨F.image Subtype.val, fun x hx ↦ ?_, iUnion₂_subset fun i hi ↦ ?_⟩
    · obtain ⟨i, hi, hx'⟩ := mem_iUnion₂.mp (hF hx)
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_image_of_mem _ hi, hx'⟩
    · obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hi
      exact j.property
  let c (f : C(K, ℝ)) (r : {r : ℚ × ℚ // r.1 < r.2}) : Finset (𝔠 : Cardinal.{0}).out :=
    (hex f r.val.1 r.val.2 r.property).choose
  have hc (f : C(K, ℝ)) (r : {r : ℚ × ℚ // r.1 < r.2}) :=
    (hex f r.val.1 r.val.2 r.property).choose_spec
  have hle {f g : C(K, ℝ)} (hfg : c f = c g) (x : K) : g x ≤ f x := by
    by_contra! hlt
    obtain ⟨p, hp, hp'⟩ := exists_rat_btwn hlt
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hp'
    have hpq : p < q := by exact_mod_cast hq
    have h1 := (hc f ⟨(p, q), hpq⟩).1 (show f x ≤ p from hp.le)
    have h2 := (hc g ⟨(p, q), hpq⟩).2 (show x ∈ U (c g ⟨(p, q), hpq⟩) by rw [← hfg]; exact h1)
    exact lt_asymm h2 hq'
  have hinj : Function.Injective c := fun f g h ↦
    ContinuousMap.ext fun x ↦ le_antisymm (hle h.symm x) (hle h x)
  refine (mk_le_of_injective hinj).trans ?_
  have hF : #(Finset (𝔠 : Cardinal.{0}).out) = 𝔠 := by
    have : Infinite (𝔠 : Cardinal.{0}).out :=
      infinite_iff.mpr (by rw [mk_out]; exact aleph0_le_continuum)
    rw [mk_finset_of_infinite, mk_out]
  rw [mk_pi, prod_const, lift_id, lift_id, hF]
  exact (power_le_power_left continuum_ne_zero mk_le_aleph0).trans continuum_power_aleph0.le

/-- A family of at most 𝔠 subsets of a set is realised by continuous characteristic functions on
a compact Hausdorff space of weight at most 𝔠, along a map with dense range. -/
theorem exists_compact {N J : Type} (hJ : #J ≤ 𝔠) (S : J → Set N) :
    ∃ (L : Type) (_ : TopologicalSpace L), CompactSpace L ∧ T2Space L ∧ topWeight L ≤ 𝔠 ∧
      ∃ (d : N → L) (χ : J → C(L, ℝ)), DenseRange d ∧
        ∀ j n, χ j (d n) = (S j).indicator (fun _ ↦ 1) n := by
  classical
  let p (n : N) (j : J) : Bool := decide (n ∈ S j)
  let L := closure (range p)
  have : CompactSpace L := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  refine ⟨L, inferInstance, this, inferInstance, ?_, fun n ↦ ⟨p n, subset_closure ⟨n, rfl⟩⟩,
    fun j ↦ ⟨fun x ↦ if x.val j then 1 else 0, ?_⟩, ?_, fun j n ↦ ?_⟩
  · have h1 : Cardinals.weight L ≤ Cardinals.weight (J → Bool) :=
      Cardinals.weight_subtype_le _
    have h2 : Cardinals.weight (J → Bool) ≤ 𝔠 := by
      refine Cardinals.weight_pi_le aleph0_le_continuum (by simpa using hJ) fun _ ↦ ?_
      rw [lift_id, Cardinals.weight]
      have h3 : #(countableBasis Bool) ∈
          {κ : Cardinal.{0} | ∃ B : Set (Set Bool), IsTopologicalBasis B ∧ #B = κ} :=
        ⟨_, isBasis_countableBasis Bool, rfl⟩
      exact max_le aleph0_le_continuum ((csInf_le' h3).trans
        ((countable_countableBasis Bool).le_aleph0.trans aleph0_le_continuum))
    exact (le_max_right _ _).trans (h1.trans h2)
  · exact (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then (1 : ℝ) else 0)).comp
      ((continuous_apply j).comp continuous_subtypeVal)
  · intro x
    rw [closure_subtype, ← range_comp]
    exact x.property
  · simp [p, indicator_apply]

end TopologyByExample.OpenProblems.Resolved.UniversalCompacta
