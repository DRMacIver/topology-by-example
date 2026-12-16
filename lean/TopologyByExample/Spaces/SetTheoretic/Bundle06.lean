/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle05
public import TopologyByExample.Spaces.DomainTheory.Bundle01
public import TopologyByExample.Spaces.Polish.Bundle11
public import TopologyByExample.Spaces.Polish.Bundle12
public import TopologyByExample.Spaces.RealAndMetric.Bundle01
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Theorems.Compactness.Bundle02
import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Polish.Bundle03
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.T1BiconnectedTPD

/-!
# `TopologyByExample.Spaces.SetTheoretic.Bundle06`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.KModifiedMiller
section _Consolidated_001

/-!
# Biconnectedness-preserving refinements of Miller's planar biconnected set

This file establishes the core reusable infrastructure for modifying Miller's planar biconnected
set (`TopologyByExample.MillerBiconnectedSet`, under CH) while preserving biconnectedness without
a dispersion point, total path disconnectedness, and countable metacompactness:

* `millerOffSeedPoint`: a distinguished point `p₀` of `MillerBiconnectedSet` lying outside the
  countable dense seed `MillerCH.seed`.
* `biconnectedSpace_of_continuous_to_miller`: any connected space admitting a continuous map into
  `MillerBiconnectedSet` that is injective over `MillerCH.seed` and has totally disconnected fibres
  is automatically biconnected.
* `totallyPathDisconnectedSpace_of_continuous_to_miller` and
  `not_stronglyConnectedSpace_of_nontrivial_range_to_miller`: corresponding transfers of total path
  disconnectedness and failure of strong connectedness.
* `MetricAnnuli`: pairwise disjoint concentric open annuli and nested closed balls converging to
  any basepoint in a nontrivial connected metric space, built directly by the intermediate value
  theorem on distance.
* `KModifiedMiller`: the Smirnov / `K`-modification of `MillerBiconnectedSet` along a converging
  sequence, giving a functionally Hausdorff, non-regular, biconnected, dispersion-free, totally
  path disconnected, countably metacompact space under CH.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.S2MillerRefinements

/-! ### Strong biconnectedness of Miller's space off its countable seed -/

/-- A distinguished point of `MillerBiconnectedSet` lying outside `MillerCH.seed`. -/
def millerOffSeedPoint (hCH : continuum.{0} = aleph 1) : MillerBiconnectedSet :=
  let enumSep := (MillerCH.exists_separator_enumeration hCH).choose
  let enumTrace := (MillerCH.exists_trace_enumeration hCH).choose
  let _ : OrderBot OmegaOne := WellFoundedLT.toOrderBot OmegaOne
  ⟨(MillerCH.stages enumSep enumTrace ⊥).point, by
    change (MillerCH.stages enumSep enumTrace ⊥).point ∈ millerBiconnectedSet
    rw [MillerBiconnectedSet.millerBiconnectedSet_eq hCH, MillerCH.constructedSet,
      MillerCH.millerSetOf]
    exact Or.inr (mem_range_self ⊥)⟩

/-- The distinguished point `millerOffSeedPoint hCH` lies outside `MillerCH.seed`. -/
theorem millerOffSeedPoint_notMem_seed (hCH : continuum.{0} = aleph 1) :
    (millerOffSeedPoint hCH).val ∉ MillerCH.seed := by
  unfold millerOffSeedPoint
  exact (MillerCH.stages _ _ _).point_notMem_seed

/-- Every pair of nondegenerate preconnected subsets of `MillerBiconnectedSet` must intersect
inside `MillerCH.seed`. Equivalently, no two nondegenerate preconnected subsets can have
intersection disjoint from `MillerCH.seed`. -/
theorem exists_inter_seed_of_preconnected (hCH : continuum.{0} = aleph 1)
    {A B : Set MillerBiconnectedSet}
    (hAc : IsPreconnected A) (hAn : ¬A.Subsingleton)
    (hBc : IsPreconnected B) (hBn : ¬B.Subsingleton) :
    ∃ x ∈ A ∩ B, x.val ∈ MillerCH.seed := by
  by_contra hno
  push Not at hno
  let enumSep := (MillerCH.exists_separator_enumeration hCH).choose
  let enumTrace := (MillerCH.exists_trace_enumeration hCH).choose
  have hTrace : Function.Surjective enumTrace :=
    (MillerCH.exists_trace_enumeration hCH).choose_spec
  let _ : WidelyConnectedSpace MillerBiconnectedSet := MillerBiconnectedSet.widelyConnectedSpace hCH
  have hMd : Dense millerBiconnectedSet := MillerBiconnectedSet.dense hCH
  have hAd : Dense A := WidelyConnectedSpace.dense_of_preconnected A hAc hAn
  have hBd : Dense B := WidelyConnectedSpace.dense_of_preconnected B hBc hBn
  have hM_eq : millerBiconnectedSet = MillerCH.millerSetOf enumSep enumTrace :=
    MillerBiconnectedSet.millerBiconnectedSet_eq hCH
  have hcurve_meets : ∀ a : OmegaOne,
      let S : Set MillerBiconnectedSet :=
        (Subtype.val : MillerBiconnectedSet → MillerPlane.carrier) ⁻¹'
          ((Subtype.val : MillerPlane.carrier → ℝ × ℝ) ⁻¹'
            (MillerCH.stages enumSep enumTrace a).curve.curve)
      (S ∩ A).Nonempty ∧ (S ∩ B).Nonempty := fun a ↦ by
    have hsep : MillerTheory.SeparatingSet
        ((Subtype.val : MillerBiconnectedSet → MillerPlane.carrier) ⁻¹'
          ((Subtype.val : MillerPlane.carrier → ℝ × ℝ) ⁻¹'
            (MillerCH.stages enumSep enumTrace a).curve.curve)) :=
      (MillerCH.stages enumSep enumTrace a).curve.separating_carrier.preimage_subtype hMd
    exact ⟨hsep.inter_nonempty hAc hAd, hsep.inter_nonempty hBc hBd⟩
  have hmem_trace : ∀ (a : OmegaOne) (z : MillerBiconnectedSet),
      z.val.val ∈ (MillerCH.stages enumSep enumTrace a).curve.curve →
        z.val ∈ (enumTrace a).val := fun a z hz ↦ by
    have hzM : z.val ∈ MillerCH.millerSetOf enumSep enumTrace := hM_eq ▸ z.property
    exact MillerCH.mem_trace_of_mem_curve enumSep enumTrace a hzM hz
  let D₁ : Set MillerPlane.carrier :=
    {p : MillerPlane.carrier | ∃ hp : p ∈ millerBiconnectedSet, p ∈ MillerCH.seed ∧
      (⟨p, hp⟩ : MillerBiconnectedSet) ∈ A}
  have hD₁ : D₁ ⊆ MillerCH.seed := fun _ ⟨_, hS, _⟩ ↦ hS
  rcases MillerCH.exists_locallyDense_of_seed_partition D₁ hD₁ with hloc₁ | hloc₂
  · obtain ⟨a, ha⟩ := hTrace ⟨D₁, hD₁, hloc₁⟩
    obtain ⟨z, hzS, hzB⟩ := (hcurve_meets a).2
    have hzD₁ : z.val ∈ D₁ := by
      have h := hmem_trace a z hzS
      rwa [ha] at h
    obtain ⟨hpM, hpS, hpA⟩ := hzD₁
    have heq : (⟨z.val, hpM⟩ : MillerBiconnectedSet) = z := Subtype.ext rfl
    exact hno z ⟨heq ▸ hpA, hzB⟩ hpS
  · obtain ⟨a, ha⟩ := hTrace ⟨MillerCH.seed \ D₁, sdiff_subset, hloc₂⟩
    obtain ⟨z, hzS, hzA⟩ := (hcurve_meets a).1
    have hzD₂ : z.val ∈ MillerCH.seed \ D₁ := by
      have h := hmem_trace a z hzS
      rwa [ha] at h
    exact hzD₂.2 ⟨z.property, hzD₂.1, hzA⟩

/-- **Strong biconnectedness transfer:** any connected space admitting a continuous map to
`MillerBiconnectedSet` that is injective over `MillerCH.seed` and has totally disconnected fibres
is biconnected. -/
theorem biconnectedSpace_of_continuous_to_miller (hCH : continuum.{0} = aleph 1)
    {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    {π : X → MillerBiconnectedSet} (hπ : Continuous π)
    (hseed : ∀ x y : X, π x = π y → (π x).val ∈ MillerCH.seed → x = y)
    (hfiber : ∀ m : MillerBiconnectedSet, IsTotallyDisconnected (π ⁻¹' {m})) :
    BiconnectedSpace X where
  isPreconnected_univ := isPreconnected_univ
  partition_subsingleton A B hAc hBc hdisj _ := by
    by_cases hAs : A.Subsingleton
    · exact Or.inl hAs
    by_cases hBs : B.Subsingleton
    · exact Or.inr hBs
    exfalso
    have hπA_ns : ¬(π '' A).Subsingleton := by
      intro hs
      obtain ⟨a, haA⟩ := Set.not_subsingleton_iff.mp hAs |>.nonempty
      have hAsub : A ⊆ π ⁻¹' {π a} := fun x hxA ↦ hs ⟨x, hxA, rfl⟩ ⟨a, haA, rfl⟩
      exact hAs (fun x hx y hy ↦ hfiber (π a) A hAsub hAc hx hy)
    have hπB_ns : ¬(π '' B).Subsingleton := by
      intro hs
      obtain ⟨b, hbB⟩ := Set.not_subsingleton_iff.mp hBs |>.nonempty
      have hBsub : B ⊆ π ⁻¹' {π b} := fun x hxB ↦ hs ⟨x, hxB, rfl⟩ ⟨b, hbB, rfl⟩
      exact hBs (fun x hx y hy ↦ hfiber (π b) B hBsub hBc hx hy)
    obtain ⟨m, ⟨⟨a, haA, rfl⟩, ⟨b, hbB, hba⟩⟩, hmS⟩ :=
      exists_inter_seed_of_preconnected hCH
        (hAc.image π hπ.continuousOn) hπA_ns
        (hBc.image π hπ.continuousOn) hπB_ns
    have hab : a = b := hseed a b hba.symm hmS
    exact disjoint_left.mp hdisj haA (hab ▸ hbB)

/-- Any space admitting a continuous map to `MillerBiconnectedSet` with totally disconnected fibres
is totally path disconnected. -/
theorem totallyPathDisconnectedSpace_of_continuous_to_miller (hCH : continuum.{0} = aleph 1)
    {X : Type*} [TopologicalSpace X]
    {π : X → MillerBiconnectedSet} (hπ : Continuous π)
    (hfiber : ∀ m : MillerBiconnectedSet, IsTotallyDisconnected (π ⁻¹' {m})) :
    TotallyPathDisconnectedSpace X := by
  let _ : BiconnectedSpace MillerBiconnectedSet := MillerBiconnectedSet.biconnectedSpace hCH
  let _ : TotallyPathDisconnectedSpace MillerBiconnectedSet :=
    totallyPathDisconnectedSpace_of_t1Space_of_biconnectedSpace
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ⟩ := hxy
  have hconst : ∀ t : unitInterval, π (γ t) = π x := fun t ↦ by
    have hjoin : Joined (π x) (π (γ t)) := by
      refine ⟨{
        toFun := fun s ↦ π (γ ⟨s.val * t.val, by
          constructor
          · exact mul_nonneg s.property.1 t.property.1
          · exact (mul_le_mul_of_nonneg_right s.property.2 t.property.1).trans
              (by simpa using t.property.2)⟩)
        continuous_toFun := by
          refine hπ.comp (γ.continuous.comp ?_)
          exact (continuous_subtypeVal.mul continuous_const).subtype_mk _
        source' := by simp [γ.source]
        target' := by simp
      }⟩
    exact (TotallyPathDisconnectedSpace.eq_of_joined _ _ hjoin).symm
  have hrange_sub : range γ ⊆ π ⁻¹' {π x} := by
    rintro _ ⟨t, rfl⟩
    exact hconst t
  have hrange_conn : IsPreconnected (range γ) := isPreconnected_range γ.continuous
  exact hfiber (π x) (range γ) hrange_sub hrange_conn ⟨0, γ.source⟩ ⟨1, γ.target⟩

/-- Any space admitting a continuous map to `MillerBiconnectedSet` with nontrivial range is not
strongly connected. -/
theorem not_stronglyConnectedSpace_of_nontrivial_range_to_miller
    {X : Type*} [TopologicalSpace X]
    {π : X → MillerBiconnectedSet} (hπ : Continuous π) (hnt : (range π).Nontrivial) :
    ¬StronglyConnectedSpace X := by
  intro hsc
  obtain ⟨_, ⟨x, rfl⟩, _, ⟨y, rfl⟩, hne⟩ := hnt
  let f : C(X, ℝ) := ⟨fun z ↦ dist (π z) (π x),
    (continuous_dist.comp (hπ.prodMk continuous_const))⟩
  have heq : f x = f y := StronglyConnectedSpace.apply_eq_apply f x y
  dsimp [f] at heq
  rw [dist_self] at heq
  exact hne (dist_eq_zero.mp heq.symm).symm

/-- A finer topology on `MillerBiconnectedSet` that remains connected is automatically biconnected,
functionally Hausdorff, totally path disconnected, and not strongly connected. -/
theorem finer_miller_properties (hCH : continuum.{0} = aleph 1)
    {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    {toMiller : X → MillerBiconnectedSet} (hcont : Continuous toMiller)
    (hinj : Function.Injective toMiller) (hsurj : Function.Surjective toMiller) :
    BiconnectedSpace X ∧ FunctionallyHausdorffSpace X ∧
      TotallyPathDisconnectedSpace X ∧ ¬StronglyConnectedSpace X := by
  have hfiber : ∀ m : MillerBiconnectedSet, IsTotallyDisconnected (toMiller ⁻¹' {m}) := by
    intro m s hs _ x hx y hy
    exact hinj ((hs hx).trans (hs hy).symm)
  have hbic : BiconnectedSpace X :=
    biconnectedSpace_of_continuous_to_miller hCH hcont (fun _ _ h _ ↦ hinj h) hfiber
  have hfh : FunctionallyHausdorffSpace X :=
    FunctionallyHausdorffSpace.of_injective_continuous hinj hcont
  have htpd : TotallyPathDisconnectedSpace X :=
    totallyPathDisconnectedSpace_of_continuous_to_miller hCH hcont hfiber
  have hnt : (range toMiller).Nontrivial := by
    rw [hsurj.range_eq]
    have := MillerBiconnectedSet.nontrivial hCH
    exact Set.nontrivial_univ
  have hnsc : ¬StronglyConnectedSpace X :=
    not_stronglyConnectedSpace_of_nontrivial_range_to_miller hcont hnt
  exact ⟨hbic, hfh, htpd, hnsc⟩

/-! ### Concentric annuli and nested closed balls in a connected metric space -/

/-- Concentric open annuli and nested closed balls converging to a basepoint `p₀` in a connected
nontrivial metric space `M`. -/
structure MetricAnnuli (M : Type*) [MetricSpace M] where
  /-- The accumulation point. -/
  base : M
  /-- A second point distinct from `base`. -/
  other : M
  /-- Distinctness of `base` and `other`. -/
  other_ne : other ≠ base
  /-- The `n`-th centre inside the `n`-th annulus. -/
  center : ℕ → M
  /-- Exact distance of `center n` from `base`. -/
  dist_center : ∀ n : ℕ,
    dist (center n) base =
      (dist other base / (2 * (n : ℝ) + 4) + dist other base / (2 * (n : ℝ) + 3)) / 2

namespace MetricAnnuli

variable {M : Type*} [MetricSpace M]

/-- Build `MetricAnnuli` around any point `p₀` in a connected nontrivial metric space. -/
def ofConnected [PreconnectedSpace M] [Nontrivial M] (p₀ : M) : MetricAnnuli M :=
  let q₀ : M := (exists_ne p₀).choose
  have hq₀ : q₀ ≠ p₀ := (exists_ne p₀).choose_spec
  have hd₀ : 0 < dist q₀ p₀ := dist_pos.mpr hq₀
  have hex : ∀ n : ℕ, ∃ z : M,
      dist z p₀ = (dist q₀ p₀ / (2 * (n : ℝ) + 4) + dist q₀ p₀ / (2 * (n : ℝ) + 3)) / 2 := by
    intro n
    set t : ℝ := (dist q₀ p₀ / (2 * (n : ℝ) + 4) + dist q₀ p₀ / (2 * (n : ℝ) + 3)) / 2
    have h0 : 0 ≤ t := by positivity
    have h1 : t ≤ dist q₀ p₀ := by
      have ha : dist q₀ p₀ / (2 * (n : ℝ) + 4) ≤ dist q₀ p₀ :=
        div_le_self hd₀.le (by linarith)
      have hb : dist q₀ p₀ / (2 * (n : ℝ) + 3) ≤ dist q₀ p₀ :=
        div_le_self hd₀.le (by linarith)
      dsimp [t]
      linarith
    have hcont : Continuous (fun z : M ↦ dist z p₀) :=
      continuous_id.dist continuous_const
    have hconn : IsPreconnected (range (fun z : M ↦ dist z p₀)) :=
      isPreconnected_range hcont
    have hmem0 : (0 : ℝ) ∈ range (fun z : M ↦ dist z p₀) := ⟨p₀, dist_self p₀⟩
    have hmem1 : dist q₀ p₀ ∈ range (fun z : M ↦ dist z p₀) := ⟨q₀, rfl⟩
    exact hconn.ordConnected.out hmem0 hmem1 ⟨h0, h1⟩
  { base := p₀
    other := q₀
    other_ne := hq₀
    center := fun n ↦ (hex n).choose
    dist_center := fun n ↦ (hex n).choose_spec }

@[simp]
theorem ofConnected_base [PreconnectedSpace M] [Nontrivial M] (p₀ : M) :
    (ofConnected p₀).base = p₀ := rfl

variable (A : MetricAnnuli M)

/-- Positive reference distance `dist other base`. -/
def d0 : ℝ := dist A.other A.base

/-- `d0 > 0`. -/
theorem d0_pos : 0 < A.d0 := dist_pos.mpr A.other_ne

/-- Inner radius of the `n`-th open annulus. -/
def innerRad (n : ℕ) : ℝ := A.d0 / (2 * (n : ℝ) + 4)

/-- Outer radius of the `n`-th open annulus. -/
def outerRad (n : ℕ) : ℝ := A.d0 / (2 * (n : ℝ) + 3)

/-- Basic ball radius inside the `n`-th annulus (so `closedBall (center n) (2 * rad n)` stays
inside `annulus n`). -/
def rad (n : ℕ) : ℝ := (A.outerRad n - A.innerRad n) / 6

/-- The `n`-th open annulus around `A.base`. -/
def annulus (n : ℕ) : Set M :=
  {z : M | A.innerRad n < dist z A.base ∧ dist z A.base < A.outerRad n}

theorem innerRad_pos (n : ℕ) : 0 < A.innerRad n :=
  div_pos A.d0_pos (by positivity)

theorem outerRad_pos (n : ℕ) : 0 < A.outerRad n :=
  div_pos A.d0_pos (by positivity)

theorem innerRad_lt_outerRad (n : ℕ) : A.innerRad n < A.outerRad n := by
  unfold innerRad outerRad
  exact div_lt_div_of_pos_left A.d0_pos (by positivity) (by linarith)

theorem rad_pos (n : ℕ) : 0 < A.rad n := by
  unfold rad
  linarith [A.innerRad_lt_outerRad n]

theorem outerRad_succ_lt_innerRad (n : ℕ) : A.outerRad (n + 1) < A.innerRad n := by
  unfold outerRad innerRad
  apply div_lt_div_of_pos_left A.d0_pos (by positivity)
  push_cast
  linarith

theorem outerRad_antitone : Antitone A.outerRad := by
  intro m n hmn
  unfold outerRad
  apply div_le_div_of_nonneg_left A.d0_pos.le (by positivity)
  have h : (m : ℝ) ≤ (n : ℝ) := by exact_mod_cast hmn
  linarith

theorem innerRad_antitone : Antitone A.innerRad := by
  intro m n hmn
  unfold innerRad
  apply div_le_div_of_nonneg_left A.d0_pos.le (by positivity)
  have h : (m : ℝ) ≤ (n : ℝ) := by exact_mod_cast hmn
  linarith

/-- Ratio control: `2 * outerRad n < 3 * innerRad n`, ensuring that any annulus meeting
`ball base (ε / 2)` lies entirely inside `ball base ε`. -/
theorem two_mul_outerRad_lt_three_mul_innerRad (n : ℕ) :
    2 * A.outerRad n < 3 * A.innerRad n := by
  unfold outerRad innerRad
  have hpos1 : (0 : ℝ) < 2 * (n : ℝ) + 3 := by positivity
  have hpos2 : (0 : ℝ) < 2 * (n : ℝ) + 4 := by positivity
  rw [mul_div_assoc', mul_div_assoc', div_lt_div_iff₀ hpos1 hpos2]
  have hd : 0 < A.d0 := A.d0_pos
  nlinarith

theorem isOpen_annulus (n : ℕ) : IsOpen (A.annulus n) :=
  (isOpen_lt continuous_const (continuous_id.dist continuous_const)).inter
    (isOpen_lt (continuous_id.dist continuous_const) continuous_const)

theorem pairwise_disjoint_annulus : Pairwise fun m n ↦ Disjoint (A.annulus m) (A.annulus n) := by
  intro m n hmn
  refine disjoint_left.mpr fun z hzm hzn ↦ ?_
  rcases lt_or_gt_of_ne hmn with hlt | hgt
  · have h1 : A.outerRad n ≤ A.outerRad (m + 1) := A.outerRad_antitone (Nat.succ_le_of_lt hlt)
    have h2 : A.outerRad (m + 1) < A.innerRad m := A.outerRad_succ_lt_innerRad m
    linarith [hzm.1, hzn.2]
  · have h1 : A.outerRad m ≤ A.outerRad (n + 1) := A.outerRad_antitone (Nat.succ_le_of_lt hgt)
    have h2 : A.outerRad (n + 1) < A.innerRad n := A.outerRad_succ_lt_innerRad n
    linarith [hzn.1, hzm.2]

theorem closedBall_two_rad_subset_annulus (n : ℕ) :
    Metric.closedBall (A.center n) (2 * A.rad n) ⊆ A.annulus n := by
  intro z hz
  have hd : dist z (A.center n) ≤ 2 * A.rad n := Metric.mem_closedBall.mp hz
  have hmid : dist (A.center n) A.base = (A.innerRad n + A.outerRad n) / 2 := A.dist_center n
  have hrad : 2 * A.rad n = (A.outerRad n - A.innerRad n) / 3 := by unfold rad; ring
  have hlt : A.innerRad n < A.outerRad n := A.innerRad_lt_outerRad n
  have htri1 : dist (A.center n) A.base ≤ dist (A.center n) z + dist z A.base :=
    dist_triangle (A.center n) z A.base
  have htri2 : dist z A.base ≤ dist z (A.center n) + dist (A.center n) A.base :=
    dist_triangle z (A.center n) A.base
  rw [dist_comm (A.center n) z] at htri1
  exact ⟨by linarith, by linarith⟩

theorem ball_two_rad_subset_annulus (n : ℕ) :
    Metric.ball (A.center n) (2 * A.rad n) ⊆ A.annulus n :=
  Metric.ball_subset_closedBall.trans (A.closedBall_two_rad_subset_annulus n)

theorem center_mem_annulus (n : ℕ) : A.center n ∈ A.annulus n :=
  A.closedBall_two_rad_subset_annulus n (Metric.mem_closedBall_self (by linarith [A.rad_pos n]))

theorem center_ne_base (n : ℕ) : A.center n ≠ A.base := by
  intro h
  have h1 : A.innerRad n < dist (A.center n) A.base := (A.center_mem_annulus n).1
  rw [h, dist_self] at h1
  linarith [A.innerRad_pos n]

theorem center_injective : Function.Injective A.center := by
  intro m n h
  by_contra hne
  exact disjoint_left.mp (A.pairwise_disjoint_annulus hne)
    (A.center_mem_annulus m) (h ▸ A.center_mem_annulus n)

theorem tendsto_outerRad : Tendsto A.outerRad atTop (𝓝 0) := by
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (div_pos hε A.d0_pos)
  refine ⟨N, fun n hn ↦ ?_⟩
  rw [Real.dist_eq, sub_zero, abs_of_pos (A.outerRad_pos n)]
  have h1 : A.outerRad n < A.d0 / ((N : ℝ) + 1) := by
    unfold outerRad
    apply div_lt_div_of_pos_left A.d0_pos (by positivity)
    have hNn : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    linarith
  have h2 : A.d0 / ((N : ℝ) + 1) < ε := by
    rw [div_eq_mul_one_div]
    calc A.d0 * (1 / ((N : ℝ) + 1)) < A.d0 * (ε / A.d0) :=
          mul_lt_mul_of_pos_left hN A.d0_pos
      _ = ε := mul_div_cancel₀ ε A.d0_pos.ne'
  exact h1.trans h2

theorem tendsto_center : Tendsto A.center atTop (𝓝 A.base) := by
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp A.tendsto_outerRad ε hε
  refine ⟨N, fun n hn ↦ ?_⟩
  have hout : A.outerRad n < ε := by
    have := hN n hn
    rwa [Real.dist_eq, sub_zero, abs_of_pos (A.outerRad_pos n)] at this
  exact (A.center_mem_annulus n).2.trans hout

/-- Every point `z ≠ A.base` has an open neighbourhood meeting only finitely many annuli. -/
theorem eventually_disjoint_annulus {z : M} (hz : z ≠ A.base) :
    ∃ δ > 0, ∃ N : ℕ, ∀ n ≥ N, Disjoint (Metric.ball z δ) (A.annulus n) := by
  let δ : ℝ := dist z A.base / 2
  have hδ : 0 < δ := half_pos (dist_pos.mpr hz)
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp A.tendsto_outerRad δ hδ
  refine ⟨δ, hδ, N, fun n hn ↦ disjoint_left.mpr fun w hwB hwA ↦ ?_⟩
  have hout : A.outerRad n < δ := by
    have := hN n hn
    rwa [Real.dist_eq, sub_zero, abs_of_pos (A.outerRad_pos n)] at this
  have htri : dist z A.base ≤ dist z w + dist w A.base := dist_triangle z w A.base
  have hzw : dist z w < δ := by simpa [dist_comm] using Metric.mem_ball.mp hwB
  dsimp [δ] at hzw hout
  linarith [hwA.2]

/-- If `A.annulus n` meets `Metric.ball A.base (ε / 2)`, then
`A.annulus n ⊆ Metric.ball A.base ε`. -/
theorem annulus_subset_ball_of_inter_half {n : ℕ} {ε : ℝ}
    (hne : (A.annulus n ∩ Metric.ball A.base (ε / 2)).Nonempty) :
    A.annulus n ⊆ Metric.ball A.base ε := by
  obtain ⟨w, hwA, hwB⟩ := hne
  have hinner : A.innerRad n < ε / 2 := hwA.1.trans (Metric.mem_ball.mp hwB)
  have hratio : 2 * A.outerRad n < 3 * A.innerRad n := A.two_mul_outerRad_lt_three_mul_innerRad n
  have hε : 0 < ε := by linarith [A.innerRad_pos n]
  intro z hzA
  exact Metric.mem_ball.mpr (hzA.2.trans (by linarith))

end MetricAnnuli

/-! ### Row 7: K-modified Miller biconnected set (`FH ∧ ¬Regular ∧ CM` under CH) -/

namespace KModifiedMiller

/-- The concentric annuli around `millerOffSeedPoint hCH` inside `MillerBiconnectedSet`. -/
def annuli (hCH : continuum.{0} = aleph 1) : MetricAnnuli MillerBiconnectedSet :=
  let _ : PreconnectedSpace MillerBiconnectedSet :=
    (MillerBiconnectedSet.connectedSpace hCH).toPreconnectedSpace
  let _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  MetricAnnuli.ofConnected (millerOffSeedPoint hCH)

@[simp]
theorem annuli_base (hCH : continuum.{0} = aleph 1) :
    (annuli hCH).base = millerOffSeedPoint hCH := rfl

/-- The converging sequence `K = {center n | n : ℕ}` in `MillerBiconnectedSet`. -/
def seqSet (hCH : continuum.{0} = aleph 1) : Set MillerBiconnectedSet :=
  range (annuli hCH).center

/-- `seqSet` has empty interior in `MillerBiconnectedSet` (its complement is dense). -/
theorem dense_compl_seqSet (hCH : continuum.{0} = aleph 1) :
    Dense (seqSet hCH)ᶜ := by
  let _ : PreconnectedSpace MillerBiconnectedSet :=
    (MillerBiconnectedSet.connectedSpace hCH).toPreconnectedSpace
  let _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  refine dense_iff_inter_open.mpr fun U hU ⟨x, hxU⟩ ↦ ?_
  by_cases hxK : x ∈ seqSet hCH
  · obtain ⟨n, rfl⟩ := hxK
    let V : Set MillerBiconnectedSet := U ∩ (annuli hCH).annulus n
    have hVo : IsOpen V := hU.inter ((annuli hCH).isOpen_annulus n)
    have hcV : (annuli hCH).center n ∈ V := ⟨hxU, (annuli hCH).center_mem_annulus n⟩
    have hnt : V.Nontrivial := by
      by_contra hnot
      have hsub : V.Subsingleton := Set.not_nontrivial_iff.mp hnot
      have hVeq : V = {(annuli hCH).center n} :=
        Set.Subset.antisymm (fun y hy ↦ hsub hy hcV) (singleton_subset_iff.mpr hcV)
      have hclop : IsClopen ({(annuli hCH).center n} : Set MillerBiconnectedSet) :=
        ⟨isClosed_singleton, hVeq ▸ hVo⟩
      have huniv : ({(annuli hCH).center n} : Set MillerBiconnectedSet) = Set.univ :=
        hclop.eq_univ (singleton_nonempty _)
      obtain ⟨y, hy⟩ := exists_ne ((annuli hCH).center n)
      exact hy (show y ∈ ({(annuli hCH).center n} : Set MillerBiconnectedSet) from huniv ▸ trivial)
    obtain ⟨y, hyV, hyne⟩ := hnt.exists_ne ((annuli hCH).center n)
    refine ⟨y, hyV.1, ?_⟩
    rintro ⟨m, rfl⟩
    have hmn : m = n := by
      by_contra hne
      exact disjoint_left.mp ((annuli hCH).pairwise_disjoint_annulus hne)
        ((annuli hCH).center_mem_annulus m) hyV.2
    exact hyne (congrArg (annuli hCH).center hmn)
  · exact ⟨x, hxU, hxK⟩

/-- The `K`-modified Miller space under CH: the underlying type of `MillerBiconnectedSet`
equipped with the finer topology in which `seqSet hCH` is closed. -/
@[ext]
structure Space (hCH : continuum.{0} = aleph 1) where
  /-- The underlying point of `MillerBiconnectedSet`. -/
  toMiller : MillerBiconnectedSet

/-- The projection `toMiller` is injective. -/
theorem toMiller_injective (hCH : continuum.{0} = aleph 1) :
    Function.Injective (Space.toMiller (hCH := hCH)) :=
  fun _ _ h ↦ Space.ext h

/-- The projection `toMiller` is surjective. -/
theorem toMiller_surjective (hCH : continuum.{0} = aleph 1) :
    Function.Surjective (Space.toMiller (hCH := hCH)) :=
  fun x ↦ ⟨⟨x⟩, rfl⟩

instance instTopologicalSpace (hCH : continuum.{0} = aleph 1) : TopologicalSpace (Space hCH) where
  IsOpen U := ∃ V W : Set MillerBiconnectedSet, IsOpen V ∧ IsOpen W ∧
    Space.mk ⁻¹' U = V ∪ (W \ seqSet hCH)
  isOpen_univ := ⟨univ, ∅, isOpen_univ, isOpen_empty, by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    obtain ⟨V₁, W₁, hV₁, hW₁, he₁⟩ := h₁
    obtain ⟨V₂, W₂, hV₂, hW₂, he₂⟩ := h₂
    refine ⟨V₁ ∩ V₂, (V₁ ∩ W₂) ∪ (W₁ ∩ V₂) ∪ (W₁ ∩ W₂),
      hV₁.inter hV₂, ((hV₁.inter hW₂).union (hW₁.inter hV₂)).union (hW₁.inter hW₂), ?_⟩
    rw [preimage_inter, he₁, he₂]
    ext x
    simp only [mem_inter_iff, mem_union, Set.mem_sdiff]
    tauto
  isOpen_sUnion S hS := by
    choose V W hV hW he using fun s : S ↦ hS s.val s.property
    refine ⟨⋃ s : S, V s, ⋃ s : S, W s, isOpen_iUnion hV, isOpen_iUnion hW, ?_⟩
    ext x
    simp only [mem_preimage, mem_sUnion, mem_union, Set.mem_sdiff, mem_iUnion]
    constructor
    · rintro ⟨s, hs, hx⟩
      have hx' : x ∈ V ⟨s, hs⟩ ∪ (W ⟨s, hs⟩ \ seqSet hCH) := he ⟨s, hs⟩ ▸ hx
      rcases hx' with h | ⟨hw, hnot⟩
      · exact Or.inl ⟨⟨s, hs⟩, h⟩
      · exact Or.inr ⟨⟨⟨s, hs⟩, hw⟩, hnot⟩
    · rintro (⟨s, h⟩ | ⟨⟨s, hw⟩, hnot⟩)
      · have hmem : x ∈ Space.mk ⁻¹' s.val := (he s).symm ▸ Or.inl h
        exact ⟨s.val, s.property, hmem⟩
      · have hmem : x ∈ Space.mk ⁻¹' s.val := (he s).symm ▸ Or.inr ⟨hw, hnot⟩
        exact ⟨s.val, s.property, hmem⟩

/-- Characterisation of open sets in `KModifiedMiller.Space hCH`. -/
theorem isOpen_iff {hCH : continuum.{0} = aleph 1} {U : Set (Space hCH)} :
    IsOpen U ↔ ∃ V W : Set MillerBiconnectedSet, IsOpen V ∧ IsOpen W ∧
      Space.mk ⁻¹' U = V ∪ (W \ seqSet hCH) := Iff.rfl

/-- The identity map to `MillerBiconnectedSet` is continuous. -/
theorem continuous_toMiller (hCH : continuum.{0} = aleph 1) :
    Continuous (Space.toMiller (hCH := hCH)) :=
  continuous_def.mpr fun V hV ↦ ⟨V, ∅, hV, isOpen_empty, by ext x; simp⟩

/-- `KModifiedMiller.Space hCH` is nontrivial. -/
theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial (Space hCH) := by
  obtain ⟨x, y, hxy⟩ := MillerBiconnectedSet.nontrivial hCH
  exact ⟨⟨⟨x⟩, ⟨y⟩, fun h ↦ hxy (congrArg Space.toMiller h)⟩⟩

/-- `KModifiedMiller.Space hCH` is nonempty. -/
theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty (Space hCH) := by
  have := nontrivial hCH
  infer_instance

/-- Any open preconnected subset `S` of `MillerBiconnectedSet` remains preconnected in the
`K`-modified topology. -/
theorem isPreconnected_preimage_of_isOpen {hCH : continuum.{0} = aleph 1}
    {S : Set MillerBiconnectedSet} (hSo : IsOpen S) (hSc : IsPreconnected S) :
    IsPreconnected (Space.toMiller (hCH := hCH) ⁻¹' S) := by
  intro U₁ U₂ hU₁ hU₂ hcov hne₁ hne₂
  obtain ⟨V₁, W₁, hV₁, hW₁, he₁⟩ := isOpen_iff.mp hU₁
  obtain ⟨V₂, W₂, hV₂, hW₂, he₂⟩ := isOpen_iff.mp hU₂
  let O₁ : Set MillerBiconnectedSet := V₁ ∪ W₁
  let O₂ : Set MillerBiconnectedSet := V₂ ∪ W₂
  have hO₁ : IsOpen O₁ := hV₁.union hW₁
  have hO₂ : IsOpen O₂ := hV₂.union hW₂
  have hsub₁ : Space.mk ⁻¹' U₁ ⊆ O₁ := by
    rw [he₁]
    exact union_subset_union_right V₁ Set.sdiff_subset
  have hsub₂ : Space.mk ⁻¹' U₂ ⊆ O₂ := by
    rw [he₂]
    exact union_subset_union_right V₂ Set.sdiff_subset
  have hScov : S ⊆ O₁ ∪ O₂ := fun x hxS ↦ by
    rcases hcov (show (⟨x⟩ : Space hCH) ∈ Space.toMiller ⁻¹' S from hxS) with h1 | h2
    · exact Or.inl (hsub₁ h1)
    · exact Or.inr (hsub₂ h2)
  have hSne₁ : (S ∩ O₁).Nonempty := by
    obtain ⟨⟨x⟩, hxS, hxU⟩ := hne₁
    exact ⟨x, hxS, hsub₁ hxU⟩
  have hSne₂ : (S ∩ O₂).Nonempty := by
    obtain ⟨⟨x⟩, hxS, hxU⟩ := hne₂
    exact ⟨x, hxS, hsub₂ hxU⟩
  obtain ⟨x, hxS, hxO₁, hxO₂⟩ := hSc O₁ O₂ hO₁ hO₂ hScov hSne₁ hSne₂
  obtain ⟨y, ⟨hyS, hyO₁, hyO₂⟩, hyNotK⟩ :=
    (dense_compl_seqSet hCH).inter_open_nonempty (S ∩ (O₁ ∩ O₂)) (hSo.inter (hO₁.inter hO₂))
      ⟨x, hxS, hxO₁, hxO₂⟩
  have hyU₁ : (⟨y⟩ : Space hCH) ∈ U₁ := by
    change y ∈ Space.mk ⁻¹' U₁
    rw [he₁]
    exact hyO₁.elim Or.inl fun hw ↦ Or.inr ⟨hw, hyNotK⟩
  have hyU₂ : (⟨y⟩ : Space hCH) ∈ U₂ := by
    change y ∈ Space.mk ⁻¹' U₂
    rw [he₂]
    exact hyO₂.elim Or.inl fun hw ↦ Or.inr ⟨hw, hyNotK⟩
  exact ⟨⟨y⟩, hyS, hyU₁, hyU₂⟩

/-- `KModifiedMiller.Space hCH` is preconnected. -/
theorem preconnectedSpace (hCH : continuum.{0} = aleph 1) : PreconnectedSpace (Space hCH) := by
  let _ : ConnectedSpace MillerBiconnectedSet := MillerBiconnectedSet.connectedSpace hCH
  refine ⟨?_⟩
  have h := isPreconnected_preimage_of_isOpen (hCH := hCH) isOpen_univ isPreconnected_univ
  simpa using h

/-- `KModifiedMiller.Space hCH` is biconnected. -/
theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) : BiconnectedSpace (Space hCH) := by
  let _ : PreconnectedSpace (Space hCH) := preconnectedSpace hCH
  exact (finer_miller_properties hCH (continuous_toMiller hCH)
    (toMiller_injective hCH) (toMiller_surjective hCH)).1

/-- `KModifiedMiller.Space hCH` is functionally Hausdorff. -/
theorem functionallyHausdorffSpace (hCH : continuum.{0} = aleph 1) :
    FunctionallyHausdorffSpace (Space hCH) := by
  let _ : PreconnectedSpace (Space hCH) := preconnectedSpace hCH
  exact (finer_miller_properties hCH (continuous_toMiller hCH)
    (toMiller_injective hCH) (toMiller_surjective hCH)).2.1

/-- `KModifiedMiller.Space hCH` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace (hCH : continuum.{0} = aleph 1) :
    TotallyPathDisconnectedSpace (Space hCH) := by
  let _ : PreconnectedSpace (Space hCH) := preconnectedSpace hCH
  exact (finer_miller_properties hCH (continuous_toMiller hCH)
    (toMiller_injective hCH) (toMiller_surjective hCH)).2.2.1

/-- `KModifiedMiller.Space hCH` is not strongly connected. -/
theorem not_stronglyConnectedSpace (hCH : continuum.{0} = aleph 1) :
    ¬StronglyConnectedSpace (Space hCH) := by
  let _ : PreconnectedSpace (Space hCH) := preconnectedSpace hCH
  exact (finer_miller_properties hCH (continuous_toMiller hCH)
    (toMiller_injective hCH) (toMiller_surjective hCH)).2.2.2

/-- `KModifiedMiller.Space hCH` has no dispersion point. -/
theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (Space hCH) := by
  intro hd
  obtain ⟨p, hp⟩ := hd.exists_point
  let _ : BiconnectedSpace MillerBiconnectedSet := MillerBiconnectedSet.biconnectedSpace hCH
  let _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  have hcomp_conn : IsPreconnected ({p.toMiller}ᶜ : Set MillerBiconnectedSet) :=
    isPreconnected_compl_singleton_of_biconnected_not_dispersion
      (MillerBiconnectedSet.not_hasDispersionPoint hCH) p.toMiller
  have hpre : IsPreconnected ({p}ᶜ : Set (Space hCH)) := by
    have heq : Space.toMiller (hCH := hCH) ⁻¹' ({p.toMiller}ᶜ : Set MillerBiconnectedSet) =
        {p}ᶜ := by
      ext ⟨x⟩
      simp [Space.ext_iff]
    rw [← heq]
    exact isPreconnected_preimage_of_isOpen isOpen_compl_singleton hcomp_conn
  have hinf : Infinite MillerBiconnectedSet := by
    let _ : PreconnectedSpace MillerBiconnectedSet :=
      (MillerBiconnectedSet.connectedSpace hCH).toPreconnectedSpace
    exact infinite_of_t1_nontrivial_preconnected
  have hnt : ({p}ᶜ : Set (Space hCH)).Nontrivial := by
    have hinf' : Infinite (Space hCH) :=
      Infinite.of_surjective (Space.toMiller (hCH := hCH)) (toMiller_surjective hCH)
    exact (Set.finite_singleton p).infinite_compl.nontrivial
  obtain ⟨x, hx, y, hy, hxy⟩ := hnt
  exact hxy (hp ({p}ᶜ) subset_rfl hpre hx hy)

/-- `KModifiedMiller.Space hCH` is not regular: `Space.mk '' seqSet hCH` is closed and excludes
`⟨millerOffSeedPoint hCH⟩`, yet every pair of open neighbourhoods of the two meet. -/
theorem not_regularSpace (hCH : continuum.{0} = aleph 1) : ¬RegularSpace (Space hCH) := by
  intro hreg
  let p₀ : Space hCH := ⟨millerOffSeedPoint hCH⟩
  let K : Set (Space hCH) := Space.mk '' seqSet hCH
  have hK_cl : IsClosed K := by
    rw [← isOpen_compl_iff]
    refine ⟨∅, univ, isOpen_empty, isOpen_univ, ?_⟩
    ext x
    simp [K]
  have hp₀_notK : p₀ ∉ K := by
    rintro ⟨y, ⟨n, rfl⟩, heq⟩
    exact (annuli hCH).center_ne_base n
      (by simpa [annuli_base, p₀] using congrArg Space.toMiller heq)
  obtain ⟨C, hCnhds, hCcl, hCK⟩ :=
    exists_mem_nhds_isClosed_subset (hK_cl.isOpen_compl.mem_nhds hp₀_notK)
  obtain ⟨U, hUC, hUo, hp₀U⟩ := mem_nhds_iff.mp hCnhds
  obtain ⟨V₁, V₂, hV₁, hV₂, hUeq⟩ := isOpen_iff.mp hUo
  obtain ⟨W₁, W₂, hW₁, hW₂, hVeq⟩ := isOpen_iff.mp hCcl.isOpen_compl
  have hp₀V : millerOffSeedPoint hCH ∈ V₁ ∪ V₂ := by
    have hmem : millerOffSeedPoint hCH ∈ V₁ ∪ (V₂ \ seqSet hCH) := hUeq ▸ hp₀U
    exact hmem.elim Or.inl fun h ↦ Or.inr h.1
  have hKW₁ : seqSet hCH ⊆ W₁ := by
    intro y hy
    have hyC : (⟨y⟩ : Space hCH) ∈ Cᶜ := fun h ↦ hCK h ⟨y, hy, rfl⟩
    have hmem : y ∈ W₁ ∪ (W₂ \ seqSet hCH) := hVeq ▸ hyC
    exact hmem.elim id fun h ↦ (h.2 hy).elim
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    ((annuli hCH).tendsto_center.eventually ((hV₁.union hV₂).mem_nhds
      (by simpa [annuli_base] using hp₀V)))
  have hN_V : (annuli hCH).center N ∈ V₁ ∪ V₂ := hN N le_rfl
  have hN_W₁ : (annuli hCH).center N ∈ W₁ := hKW₁ ⟨N, rfl⟩
  obtain ⟨y, ⟨hyV, hyW₁⟩, hyNotK⟩ :=
    (dense_compl_seqSet hCH).inter_open_nonempty ((V₁ ∪ V₂) ∩ W₁) ((hV₁.union hV₂).inter hW₁)
      ⟨(annuli hCH).center N, hN_V, hN_W₁⟩
  have hyU : (⟨y⟩ : Space hCH) ∈ U := by
    change y ∈ Space.mk ⁻¹' U
    rw [hUeq]
    exact hyV.elim Or.inl fun h ↦ Or.inr ⟨h, hyNotK⟩
  have hyVc : (⟨y⟩ : Space hCH) ∈ Cᶜ := by
    change y ∈ Space.mk ⁻¹' Cᶜ
    rw [hVeq]
    exact Or.inl hyW₁
  exact hyVc (hUC hyU)

/-- Off `⟨millerOffSeedPoint hCH⟩`, `KModifiedMiller.Space hCH` is homeomorphic to the open
metrizable subspace `{y : MillerBiconnectedSet // y ≠ millerOffSeedPoint hCH}`. -/
def complBaseHomeomorph (hCH : continuum.{0} = aleph 1) :
    {x : Space hCH // x ≠ ⟨millerOffSeedPoint hCH⟩} ≃ₜ
      {y : MillerBiconnectedSet // y ≠ millerOffSeedPoint hCH} where
  toFun x := ⟨x.val.toMiller, fun h ↦ x.property (Space.ext h)⟩
  invFun y := ⟨⟨y.val⟩, fun h ↦ y.property (congrArg Space.toMiller h)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := ((continuous_toMiller hCH).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := by
    refine continuous_induced_rng.mpr (continuous_def.mpr fun U hU ↦ ?_)
    obtain ⟨V, W, hV, hW, hUeq⟩ := isOpen_iff.mp hU
    have hKcl : IsClosed (insert (millerOffSeedPoint hCH) (seqSet hCH)) := by
      simpa [annuli_base, seqSet] using
        ((annuli hCH).tendsto_center.isCompact_insert_range).isClosed
    have hsub : (fun y : {y : MillerBiconnectedSet // y ≠ millerOffSeedPoint hCH} ↦
        (⟨y.val⟩ : Space hCH)) ⁻¹' U =
        Subtype.val ⁻¹' (V ∪ (W \ insert (millerOffSeedPoint hCH) (seqSet hCH))) := by
      ext ⟨y, hy⟩
      change y ∈ Space.mk ⁻¹' U ↔ y ∈ V ∪ (W \ insert (millerOffSeedPoint hCH) (seqSet hCH))
      rw [hUeq]
      simp [mem_insert_iff, hy]
    change IsOpen ((fun y : {y : MillerBiconnectedSet // y ≠ millerOffSeedPoint hCH} ↦
      (⟨y.val⟩ : Space hCH)) ⁻¹' U)
    rw [hsub]
    exact (hV.union (hW.sdiff hKcl)).preimage continuous_subtypeVal

/-- `KModifiedMiller.Space hCH` is countably metacompact: removing the single point
`⟨millerOffSeedPoint hCH⟩` leaves an open metrizable subspace. -/
theorem countablyMetacompactSpace (hCH : continuum.{0} = aleph 1) :
    CountablyMetacompactSpace (Space hCH) := by
  let _ : FunctionallyHausdorffSpace (Space hCH) := functionallyHausdorffSpace hCH
  let p₀ : Space hCH := ⟨millerOffSeedPoint hCH⟩
  let O : Set (Space hCH) := {p₀}ᶜ
  have hO : IsOpen O := isOpen_compl_singleton
  have hcmO : CountablyMetacompactSpace O := by
    let e : O ≃ₜ {y : MillerBiconnectedSet // y ≠ millerOffSeedPoint hCH} :=
      complBaseHomeomorph hCH
    exact (Homeomorph.countablyMetacompactSpace_iff e).mpr inferInstance
  have hK : IsCountablyCompact Oᶜ := by
    have heq : Oᶜ = {p₀} := compl_compl {p₀}
    rw [heq]
    exact isCompact_singleton.isCountablyCompact
  exact countablyMetacompactSpace_of_open_of_countablyCompact_compl hO hK

end KModifiedMiller

end TopologyByExample.S2MillerRefinements

end
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.MillerAttachmentSpaces
section _Consolidated_002

/-!
# The Miller separable-remainder attachment functor

Given `hCH : continuum.{0} = aleph 1` and a nonempty separable topological space `D`,
`MillerAttach hCH D` replaces the distinguished off-seed point `p₀ = millerOffSeedPoint hCH`
of `MillerBiconnectedSet` with a closed embedded copy of `D`. Using a dense sequence
`denseSeq D : ℕ → D` and the concentric open annuli `MetricAnnuli` around `p₀`, each pair
`(n, k) : ℕ × ℕ` is assigned a pairwise disjoint open ball `B(c_{pair n k}, r_{pair n k})`
inside the `Nat.pair n k`-th annulus. Basic collar neighbourhoods of `rem d` (`d : D`) have
the form `collar U ε s`, taking `U ⊆ D` together with all balls of scaled radius `s * r`
belonging to indices `n` with `denseSeq D n ∈ U` inside `B(p₀, ε)`.

## Main properties of `MillerAttach hCH D`

* `isOpenEmbedding_old`, `isClosedEmbedding_rem`, `denseRange_old`: the punctured Miller set
  embeds as an open dense metrizable subspace with closed complement homeomorphic to `D`.
* `connectedSpace`, `not_hasDispersionPoint`, `not_stronglyConnectedSpace`: always hold.
* `biconnectedSpace`, `totallyPathDisconnectedSpace`: hold whenever `D` is totally disconnected
  (using strong biconnectedness of `MillerBiconnectedSet` off `MillerCH.seed`).
* Exact preservation and reflection of the separation hierarchy: `T2Space`, `T25Space`,
  `FunctionallyHausdorffSpace`, `RegularSpace`, `CompletelyRegularSpace`, `NormalSpace`,
  `CompletelyNormalSpace`, and `PerfectlyNormalSpace` (for countable regular `D`).
* `countablyMetacompactSpace`: holds whenever `D` is countably metacompact.

## Concrete instantiations (all under CH, dispersion-free biconnected TPD countably metacompact)

* `MillerArensFort`: perfectly normal, non-metrizable (`D = ArensFort`).
* `MillerFranklinPower`: normal, non-completely-normal (`D = ℕ → FranklinRajagopalan`).
* `MillerMADPsi`: completely regular, non-normal (`D = MADPsiSpace`).
* `MillerScottArens`: Urysohn, non-functionally-Hausdorff, non-regular (`D = ScottArensSquare`).
* `MillerArensSquare`: Hausdorff, non-Urysohn (`D = ArensSquare`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.S2MillerRefinements

/-- Every countable T₁ space is countably metacompact. -/
theorem countablyMetacompactSpace_of_countable_t1 {X : Type*} [TopologicalSpace X]
    [Countable X] [T1Space X] : CountablyMetacompactSpace X := by
  classical
  refine ⟨fun U _ hUo hU ↦ ?_⟩
  rcases isEmpty_or_nonempty X with hE | hNE
  · refine ⟨∅, fun _ h ↦ h.elim, ?_, fun x ↦ isEmptyElim x, fun _ h ↦ h.elim⟩
    ext x
    exact isEmptyElim x
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have hex (k : ℕ) : ∃ u ∈ U, e k ∈ u := mem_sUnion.mp (hU ▸ mem_univ (e k))
  let chosen (k : ℕ) : Set X := (hex k).choose
  have hchosen_mem (k : ℕ) : chosen k ∈ U := (hex k).choose_spec.1
  have hchosen_pt (k : ℕ) : e k ∈ chosen k := (hex k).choose_spec.2
  let V (k : ℕ) : Set X := chosen k \ (e '' (Finset.range k : Set ℕ))
  have hVo (k : ℕ) : IsOpen (V k) :=
    (hUo _ (hchosen_mem k)).sdiff ((Finset.finite_toSet (Finset.range k)).image e).isClosed
  refine ⟨range V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨k, rfl⟩
    exact hVo k
  · apply eq_univ_of_forall
    intro x
    let k := Nat.find (he x)
    have hk : e k = x := Nat.find_spec (he x)
    refine mem_sUnion.mpr ⟨V k, mem_range_self k, hk ▸ hchosen_pt k, ?_⟩
    rintro ⟨j, hj, hje⟩
    have hjlt : j < k := Finset.mem_range.mp hj
    exact Nat.find_min (he x) hjlt hje
  · intro x
    obtain ⟨m, hm⟩ := he x
    let g : ℕ → range V := fun k ↦ ⟨V k, mem_range_self k⟩
    have hsub : {v : range V | x ∈ (v : Set X)} ⊆
        g '' (Finset.range (m + 1) : Set ℕ) := by
      rintro ⟨v, ⟨k, rfl⟩⟩ hxv
      have hkm : k ≤ m := by
        by_contra hlt
        have hmlt : m < k := Nat.lt_of_not_ge hlt
        exact hxv.2 ⟨m, Finset.mem_range.mpr hmlt, hm⟩
      exact ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkm), rfl⟩
    exact ((Finset.finite_toSet (Finset.range (m + 1))).image g).subset hsub
  · rintro _ ⟨k, rfl⟩
    exact ⟨chosen k, hchosen_mem k, Set.sdiff_subset⟩

/-! ### The punctured Miller set and the `MillerAttach` carrier -/

/-- `MillerBiconnectedSet` with `millerOffSeedPoint hCH` removed. -/
abbrev Punctured (hCH : continuum.{0} = aleph 1) : Type :=
  {x : MillerBiconnectedSet // x ≠ millerOffSeedPoint hCH}

/-- The carrier of the Miller separable-remainder attachment over `D`: the punctured Miller set
together with a copy of `D`. -/
inductive MillerAttach (hCH : continuum.{0} = aleph 1) (D : Type*) : Type _
  | old (x : Punctured hCH)
  | rem (d : D)

namespace MillerAttach

variable {hCH : continuum.{0} = aleph 1} {D : Type*}

/-- The concentric annuli around `millerOffSeedPoint hCH` used to attach `D`. -/
def ann (hCH : continuum.{0} = aleph 1) : MetricAnnuli MillerBiconnectedSet :=
  KModifiedMiller.annuli hCH

@[simp]
theorem ann_base (hCH : continuum.{0} = aleph 1) :
    (ann hCH).base = millerOffSeedPoint hCH := rfl

/-- A fixed dense sequence in a separable space `D`, returning `Option D` (`none` when `D` is
empty) so `TopologicalSpace (MillerAttach hCH D)` requires no `[Nonempty D]` instance. -/
def denseSeq (D : Type*) [TopologicalSpace D] [SeparableSpace D] : ℕ → Option D := by
  classical
  exact if h : Nonempty D then fun n ↦ some ((TopologicalSpace.exists_dense_seq D).choose n)
    else fun _ ↦ none

/-- Every nonempty open set in a separable space `D` contains `some d` for some term of
`denseSeq D`. -/
theorem exists_denseSeq_mem_open {D : Type*} [TopologicalSpace D] [SeparableSpace D]
    {U : Set D} (hU : IsOpen U) (hUne : U.Nonempty) :
    ∃ n : ℕ, ∃ d ∈ U, denseSeq D n = some d := by
  classical
  have hne : Nonempty D := ⟨hUne.some⟩
  obtain ⟨n, hnU⟩ :=
    (TopologicalSpace.exists_dense_seq D).choose_spec.exists_mem_open hU hUne
  refine ⟨n, (TopologicalSpace.exists_dense_seq D).choose n, hnU, ?_⟩
  unfold denseSeq
  rw [dite_eq_left hne]

/-- The open ball in `MillerBiconnectedSet` assigned to `(n, k)` at scale `s`. -/
def slotBall (hCH : continuum.{0} = aleph 1) (n k : ℕ) (s : ℝ) : Set MillerBiconnectedSet :=
  Metric.ball ((ann hCH).center (Nat.pair n k)) (s * (ann hCH).rad (Nat.pair n k))

/-- The closed ball in `MillerBiconnectedSet` assigned to `(n, k)` at scale `s`. -/
def slotClosedBall (hCH : continuum.{0} = aleph 1) (n k : ℕ) (s : ℝ) : Set MillerBiconnectedSet :=
  Metric.closedBall ((ann hCH).center (Nat.pair n k)) (s * (ann hCH).rad (Nat.pair n k))

theorem slotBall_subset_annulus {n k : ℕ} {s : ℝ} (hs : s ≤ 2) :
    slotBall hCH n k s ⊆ (ann hCH).annulus (Nat.pair n k) := by
  have hle : s * (ann hCH).rad (Nat.pair n k) ≤ 2 * (ann hCH).rad (Nat.pair n k) :=
    mul_le_mul_of_nonneg_right hs ((ann hCH).rad_pos _).le
  exact (Metric.ball_subset_ball hle).trans ((ann hCH).ball_two_rad_subset_annulus _)

theorem slotClosedBall_subset_annulus {n k : ℕ} {s : ℝ} (hs : s ≤ 2) :
    slotClosedBall hCH n k s ⊆ (ann hCH).annulus (Nat.pair n k) := by
  have hle : s * (ann hCH).rad (Nat.pair n k) ≤ 2 * (ann hCH).rad (Nat.pair n k) :=
    mul_le_mul_of_nonneg_right hs ((ann hCH).rad_pos _).le
  exact (Metric.closedBall_subset_closedBall hle).trans
    ((ann hCH).closedBall_two_rad_subset_annulus _)

theorem eq_of_mem_annulus_pair {n₁ k₁ n₂ k₂ : ℕ} {z : MillerBiconnectedSet}
    (h1 : z ∈ (ann hCH).annulus (Nat.pair n₁ k₁))
    (h2 : z ∈ (ann hCH).annulus (Nat.pair n₂ k₂)) :
    n₁ = n₂ ∧ k₁ = k₂ := by
  have hpair : Nat.pair n₁ k₁ = Nat.pair n₂ k₂ := by
    by_contra hne
    exact disjoint_left.mp ((ann hCH).pairwise_disjoint_annulus hne) h1 h2
  have hunp := congrArg Nat.unpair hpair
  simpa only [Nat.unpair_pair, Prod.mk.injEq] using hunp

section TopologyDef

variable [TopologicalSpace D] [SeparableSpace D]

/-- Membership of the `n`-th dense sequence term in `U ⊆ D`. -/
def denseMem (U : Set D) (n : ℕ) : Prop :=
  ∃ d ∈ U, denseSeq D n = some d

/-- Evaluate `f : D → ℝ` on the `n`-th dense sequence term (or `0` when `D` is empty). -/
def evalDense (f : D → ℝ) (n : ℕ) : ℝ :=
  match denseSeq D n with
  | some d => f d
  | none => 0

/-- The collar set around `U ⊆ D` with ambient radius `ε` and ball scale `s`. -/
def collar (U : Set D) (ε s : ℝ) : Set (MillerAttach hCH D) :=
  {w | match w with
    | .rem d => d ∈ U
    | .old z =>
        z.val ∈ Metric.ball (millerOffSeedPoint hCH) ε ∧
        ∃ n k : ℕ, denseMem U n ∧ z.val ∈ slotBall hCH n k s}

theorem mem_collar_rem {U : Set D} {ε s : ℝ} {d : D} :
    MillerAttach.rem d ∈ collar (hCH := hCH) U ε s ↔ d ∈ U := Iff.rfl

theorem mem_collar_old {U : Set D} {ε s : ℝ} {z : Punctured hCH} :
    MillerAttach.old z ∈ collar (hCH := hCH) U ε s ↔
      z.val ∈ Metric.ball (millerOffSeedPoint hCH) ε ∧
        ∃ n k : ℕ, denseMem U n ∧ z.val ∈ slotBall hCH n k s := Iff.rfl

theorem collar_mono {U₁ U₂ : Set D} {ε₁ ε₂ s₁ s₂ : ℝ}
    (hU : U₁ ⊆ U₂) (hε : ε₁ ≤ ε₂) (hs : s₁ ≤ s₂) :
    collar (hCH := hCH) U₁ ε₁ s₁ ⊆ collar (hCH := hCH) U₂ ε₂ s₂ := by
  intro w hw
  cases w with
  | rem d => exact hU hw
  | old z =>
    obtain ⟨hzB, n, k, ⟨d, hdU, hseq⟩, hzb⟩ := hw
    refine ⟨Metric.ball_subset_ball hε hzB, n, k, ⟨d, hU hdU, hseq⟩, ?_⟩
    exact Metric.ball_subset_ball
      (mul_le_mul_of_nonneg_right hs ((ann hCH).rad_pos _).le) hzb

theorem collar_inter {U₁ U₂ : Set D} {ε₁ ε₂ s₁ s₂ : ℝ}
    (hs₁ : s₁ ≤ 1) (hs₂ : s₂ ≤ 1) :
    collar (hCH := hCH) U₁ ε₁ s₁ ∩ collar (hCH := hCH) U₂ ε₂ s₂ =
      collar (hCH := hCH) (U₁ ∩ U₂) (min ε₁ ε₂) (min s₁ s₂) := by
  ext w
  cases w with
  | rem d => simp [collar]
  | old z =>
    simp only [mem_inter_iff, mem_collar_old, Metric.mem_ball, lt_min_iff]
    constructor
    · rintro ⟨⟨hε1, n₁, k₁, ⟨d₁, hd1, hs1⟩, hb1⟩, ⟨hε2, n₂, k₂, ⟨d₂, hd2, hs2⟩, hb2⟩⟩
      obtain ⟨rfl, rfl⟩ := eq_of_mem_annulus_pair
        (slotBall_subset_annulus (hs₁.trans (by norm_num)) hb1)
        (slotBall_subset_annulus (hs₂.trans (by norm_num)) hb2)
      have hd12 : d₁ = d₂ := Option.some.inj (hs1.symm.trans hs2)
      subst hd12
      refine ⟨⟨hε1, hε2⟩, n₁, k₁, ⟨d₁, ⟨hd1, hd2⟩, hs1⟩, ?_⟩
      change dist z.val _ < min s₁ s₂ * (ann hCH).rad (Nat.pair n₁ k₁)
      rw [min_mul_of_nonneg _ _ ((ann hCH).rad_pos _).le]
      exact lt_min hb1 hb2
    · rintro ⟨⟨hε1, hε2⟩, n, k, ⟨d, ⟨hd1, hd2⟩, hseq⟩, hb⟩
      change dist z.val _ < min s₁ s₂ * (ann hCH).rad (Nat.pair n k) at hb
      rw [min_mul_of_nonneg _ _ ((ann hCH).rad_pos _).le, lt_min_iff] at hb
      exact ⟨⟨hε1, n, k, ⟨d, hd1, hseq⟩, hb.1⟩, ⟨hε2, n, k, ⟨d, hd2, hseq⟩, hb.2⟩⟩

theorem isOpen_old_preimage_collar (U : Set D) (ε s : ℝ) :
    IsOpen (MillerAttach.old ⁻¹' collar (hCH := hCH) U ε s) := by
  have heq : MillerAttach.old ⁻¹' collar (hCH := hCH) U ε s =
      Subtype.val ⁻¹' (Metric.ball (millerOffSeedPoint hCH) ε ∩
        ⋃ n : ℕ, ⋃ (_ : denseMem U n), ⋃ k : ℕ, slotBall hCH n k s) := by
    ext z
    simp [collar, mem_iUnion]
  rw [heq]
  refine (Metric.isOpen_ball.inter ?_).preimage continuous_subtypeVal
  exact isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun k ↦ Metric.isOpen_ball

instance instTopologicalSpace : TopologicalSpace (MillerAttach hCH D) where
  IsOpen W :=
    IsOpen (MillerAttach.old ⁻¹' W) ∧
    ∀ d : D, MillerAttach.rem d ∈ W →
      ∃ (U : Set D) (ε s : ℝ), IsOpen U ∧ d ∈ U ∧ 0 < ε ∧ 0 < s ∧ s ≤ 1 ∧
        collar (hCH := hCH) U ε s ⊆ W
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦
    ⟨Set.univ, 1, 1, isOpen_univ, trivial, zero_lt_one, zero_lt_one, le_rfl, subset_univ _⟩⟩
  isOpen_inter W₁ W₂ h₁ h₂ := by
    refine ⟨h₁.1.inter h₂.1, fun d ⟨hd₁, hd₂⟩ ↦ ?_⟩
    obtain ⟨U₁, ε₁, s₁, hU₁, hdU₁, hε₁, hs₁, hs₁le, hsub₁⟩ := h₁.2 d hd₁
    obtain ⟨U₂, ε₂, s₂, hU₂, hdU₂, hε₂, hs₂, hs₂le, hsub₂⟩ := h₂.2 d hd₂
    refine ⟨U₁ ∩ U₂, min ε₁ ε₂, min s₁ s₂, hU₁.inter hU₂, ⟨hdU₁, hdU₂⟩,
      lt_min hε₁ hε₂, lt_min hs₁ hs₂, (min_le_left _ _).trans hs₁le, ?_⟩
    rw [← collar_inter hs₁le hs₂le]
    exact inter_subset_inter hsub₁ hsub₂
  isOpen_sUnion S hS := by
    refine ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun W hW ↦ (hS W hW).1, ?_⟩
    rintro d ⟨W, hWS, hdW⟩
    obtain ⟨U, ε, s, hU, hdU, hε, hs, hsle, hsub⟩ := (hS W hWS).2 d hdW
    exact ⟨U, ε, s, hU, hdU, hε, hs, hsle, hsub.trans (subset_sUnion_of_mem hWS)⟩

/-- Characterisation of open sets in `MillerAttach hCH D`. -/
theorem isOpen_iff {W : Set (MillerAttach hCH D)} :
    IsOpen W ↔
      IsOpen (MillerAttach.old ⁻¹' W) ∧
      ∀ d : D, MillerAttach.rem d ∈ W →
        ∃ (U : Set D) (ε s : ℝ), IsOpen U ∧ d ∈ U ∧ 0 < ε ∧ 0 < s ∧ s ≤ 1 ∧
          collar (hCH := hCH) U ε s ⊆ W := Iff.rfl

/-- Every collar `collar U ε s` with `U` open, `0 < ε`, `0 < s ≤ 1` is open. -/
theorem isOpen_collar {U : Set D} {ε s : ℝ}
    (hU : IsOpen U) (hε : 0 < ε) (hs : 0 < s) (hsle : s ≤ 1) :
    IsOpen (collar (hCH := hCH) U ε s) :=
  isOpen_iff.mpr ⟨isOpen_old_preimage_collar U ε s,
    fun _ hd ↦ ⟨U, ε, s, hU, hd, hε, hs, hsle, subset_rfl⟩⟩

/-- `MillerAttach.old` is an open embedding of `Punctured hCH`. -/
theorem isOpenEmbedding_old : IsOpenEmbedding (MillerAttach.old (hCH := hCH) (D := D)) := by
  refine .of_continuous_injective_isOpenMap ?_ ?_ ?_
  · exact continuous_def.mpr fun _ hW ↦ (isOpen_iff.mp hW).1
  · intro x y h; cases h; rfl
  · intro V hV
    refine isOpen_iff.mpr ⟨?_, fun _ hd ↦ by rcases hd with ⟨x, -, hx⟩; cases hx⟩
    convert hV
    ext x; simp

/-- `MillerAttach.rem` is a closed embedding of `D`. -/
theorem isClosedEmbedding_rem : IsClosedEmbedding (MillerAttach.rem (hCH := hCH) (D := D)) := by
  have hinj : Function.Injective (MillerAttach.rem (hCH := hCH) (D := D)) := by
    intro a b h; cases h; rfl
  have hind : IsInducing (MillerAttach.rem (hCH := hCH) (D := D)) := by
    rw [isInducing_iff]
    ext V
    constructor
    · intro hV
      refine ⟨collar (hCH := hCH) V 1 1, isOpen_collar hV zero_lt_one zero_lt_one le_rfl, ?_⟩
      ext _; rfl
    · rintro ⟨W, hW, rfl⟩
      rw [isOpen_iff_forall_mem_open]
      intro d hd
      obtain ⟨U, ε, s, hU, hdU, -, -, -, hsub⟩ := (isOpen_iff.mp hW).2 d hd
      exact ⟨U, fun y hy ↦ hsub (show MillerAttach.rem y ∈ collar U ε s from hy), hU, hdU⟩
  refine ⟨⟨hind, hinj⟩, ?_⟩
  have hcompl : (range (MillerAttach.rem (hCH := hCH) (D := D)))ᶜ =
      range (MillerAttach.old (hCH := hCH) (D := D)) := by
    ext w
    cases w <;> simp
  rw [← isOpen_compl_iff, hcompl]
  exact isOpenEmbedding_old.isOpen_range

theorem continuous_old : Continuous (MillerAttach.old (hCH := hCH) (D := D)) :=
  isOpenEmbedding_old.continuous

theorem continuous_rem : Continuous (MillerAttach.rem (hCH := hCH) (D := D)) :=
  isClosedEmbedding_rem.continuous

/-- Every nonempty collar meets `range MillerAttach.old`. -/
theorem exists_old_mem_collar {U : Set D} {ε s : ℝ}
    (hU : IsOpen U) (hUne : U.Nonempty) (hε : 0 < ε) (hs : 0 < s) :
    ∃ z : Punctured hCH, MillerAttach.old z ∈ collar (hCH := hCH) U ε s := by
  obtain ⟨n, d, hdU, hseq⟩ := exists_denseSeq_mem_open hU hUne
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp (ann hCH).tendsto_outerRad ε hε
  have hmem_ball : (ann hCH).center (Nat.pair n N) ∈ Metric.ball (millerOffSeedPoint hCH) ε := by
    have hout : (ann hCH).outerRad (Nat.pair n N) < ε := by
      have h := hN (Nat.pair n N) (Nat.right_le_pair n N)
      rwa [Real.dist_eq, sub_zero, abs_of_pos ((ann hCH).outerRad_pos _)] at h
    exact Metric.mem_ball.mpr (((ann hCH).center_mem_annulus _).2.trans hout)
  let z : Punctured hCH := ⟨(ann hCH).center (Nat.pair n N), (ann hCH).center_ne_base _⟩
  refine ⟨z, hmem_ball, n, N, ⟨d, hdU, hseq⟩, ?_⟩
  exact Metric.mem_ball_self (mul_pos hs ((ann hCH).rad_pos _))

/-- `range MillerAttach.old` is dense in `MillerAttach hCH D`. -/
theorem denseRange_old : DenseRange (MillerAttach.old (hCH := hCH) (D := D)) := by
  refine dense_iff_inter_open.mpr fun W hW ⟨w, hwW⟩ ↦ ?_
  cases w with
  | old z => exact ⟨MillerAttach.old z, hwW, z, rfl⟩
  | rem d =>
    obtain ⟨U, ε, s, hU, hdU, hε, hs, -, hsub⟩ := (isOpen_iff.mp hW).2 d hwW
    obtain ⟨z, hzC⟩ := exists_old_mem_collar hU ⟨d, hdU⟩ hε hs
    exact ⟨MillerAttach.old z, hsub hzC, z, rfl⟩

/-- `MillerAttach hCH D` is nonempty. -/
instance instNonempty : Nonempty (MillerAttach hCH D) :=
  ⟨MillerAttach.old ⟨(ann hCH).center 0, (ann hCH).center_ne_base 0⟩⟩

omit [TopologicalSpace D] [SeparableSpace D] in
/-- `MillerAttach hCH D` is nontrivial. -/
theorem nontrivial : Nontrivial (MillerAttach hCH D) :=
  ⟨⟨MillerAttach.old ⟨(ann hCH).center 0, (ann hCH).center_ne_base 0⟩,
    MillerAttach.old ⟨(ann hCH).center 1, (ann hCH).center_ne_base 1⟩,
    fun h ↦ by
      have h01 : (ann hCH).center 0 = (ann hCH).center 1 := by
        injection h with h'
        exact congrArg Subtype.val h'
      exact Nat.zero_ne_one ((ann hCH).center_injective h01)⟩⟩

/-! ### Projection to `MillerBiconnectedSet`, connectedness, biconnectedness, TPD, `¬SC` -/

/-- The canonical projection collapsing `D` to `millerOffSeedPoint hCH`. -/
def proj : MillerAttach hCH D → MillerBiconnectedSet
  | .old x => x.val
  | .rem _ => millerOffSeedPoint hCH

/-- `proj` is continuous. -/
theorem continuous_proj : Continuous (proj (hCH := hCH) (D := D)) := by
  refine continuous_def.mpr fun V hV ↦ isOpen_iff.mpr ⟨?_, fun d hd ↦ ?_⟩
  · exact hV.preimage continuous_subtypeVal
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hV (millerOffSeedPoint hCH) hd
    refine ⟨Set.univ, ε, 1, isOpen_univ, trivial, hε, zero_lt_one, le_rfl, fun w hw ↦ ?_⟩
    cases w with
    | rem _ => exact hd
    | old z => exact hball hw.1

/-- `MillerAttach hCH D` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace (MillerAttach hCH D) := by
  let _ : BiconnectedSpace MillerBiconnectedSet := MillerBiconnectedSet.biconnectedSpace hCH
  let _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  have hcomp : IsPreconnected ({millerOffSeedPoint hCH}ᶜ : Set MillerBiconnectedSet) :=
    isPreconnected_compl_singleton_of_biconnected_not_dispersion
      (MillerBiconnectedSet.not_hasDispersionPoint hCH) (millerOffSeedPoint hCH)
  let _ : PreconnectedSpace (Punctured hCH) := isPreconnected_iff_preconnectedSpace.mp hcomp
  have hrange : IsPreconnected (range (MillerAttach.old (hCH := hCH) (D := D))) :=
    isPreconnected_range continuous_old
  refine ⟨?_⟩
  rw [← denseRange_old.closure_eq]
  exact hrange.closure

/-- `MillerAttach hCH D` is connected. -/
theorem connectedSpace : ConnectedSpace (MillerAttach hCH D) :=
  let _ := preconnectedSpace (hCH := hCH) (D := D)
  ⟨instNonempty⟩

/-- `MillerAttach hCH D` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint (MillerAttach hCH D) := by
  intro hd
  obtain ⟨p, hp⟩ := hd.exists_point
  let _ : BiconnectedSpace MillerBiconnectedSet := MillerBiconnectedSet.biconnectedSpace hCH
  let _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  let _ : PreconnectedSpace MillerBiconnectedSet :=
    (MillerBiconnectedSet.connectedSpace hCH).toPreconnectedSpace
  have hinf : Infinite MillerBiconnectedSet := infinite_of_t1_nontrivial_preconnected
  cases p with
  | rem d =>
    have hcomp : IsPreconnected ({millerOffSeedPoint hCH}ᶜ : Set MillerBiconnectedSet) :=
      isPreconnected_compl_singleton_of_biconnected_not_dispersion
        (MillerBiconnectedSet.not_hasDispersionPoint hCH) (millerOffSeedPoint hCH)
    let _ : PreconnectedSpace (Punctured hCH) := isPreconnected_iff_preconnectedSpace.mp hcomp
    have hsub : range (MillerAttach.old (hCH := hCH) (D := D)) ⊆ {MillerAttach.rem d}ᶜ := by
      rintro _ ⟨x, rfl⟩ h
      cases h
    have hconn : IsPreconnected (range (MillerAttach.old (hCH := hCH) (D := D))) :=
      isPreconnected_range continuous_old
    have hnt : (range (MillerAttach.old (hCH := hCH) (D := D))).Nontrivial := by
      obtain ⟨x, hx, y, hy, hxy⟩ :=
        (Set.finite_singleton (millerOffSeedPoint hCH)).infinite_compl.nontrivial
      exact ⟨MillerAttach.old ⟨x, hx⟩, ⟨⟨x, hx⟩, rfl⟩, MillerAttach.old ⟨y, hy⟩, ⟨⟨y, hy⟩, rfl⟩,
        fun h ↦ hxy (by cases h; rfl)⟩
    obtain ⟨u, hu, v, hv, huv⟩ := hnt
    exact huv (hp _ hsub hconn hu hv)
  | old z =>
    let F : Set MillerBiconnectedSet := {millerOffSeedPoint hCH, z.val}
    have hFfin : F.Finite := (Set.finite_singleton z.val).insert _
    have hFconn : IsPreconnected Fᶜ :=
      isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
        (MillerBiconnectedSet.not_hasDispersionPoint hCH) hFfin
    let S : Set (Punctured hCH) := {w : Punctured hCH | w ≠ z}
    have hSconn : IsPreconnected S := by
      have himg : Subtype.val '' S = Fᶜ := by
        ext x
        simp only [mem_image, mem_ofPred_eq, mem_compl_iff, mem_insert_iff, mem_singleton_iff, F, S]
        constructor
        · rintro ⟨w, hw, rfl⟩ (h1 | h2)
          · exact w.property h1
          · exact hw (Subtype.ext h2)
        · intro hx
          push Not at hx
          exact ⟨⟨x, hx.1⟩, fun h ↦ hx.2 (congrArg Subtype.val h), rfl⟩
      have hind : IsInducing (Subtype.val : Punctured hCH → MillerBiconnectedSet) := ⟨rfl⟩
      exact hind.isPreconnected_image.mp (himg ▸ hFconn)
    have himg_conn : IsPreconnected (MillerAttach.old '' S : Set (MillerAttach hCH D)) :=
      hSconn.image MillerAttach.old continuous_old.continuousOn
    have himg_sub : (MillerAttach.old '' S : Set (MillerAttach hCH D)) ⊆ {MillerAttach.old z}ᶜ := by
      rintro _ ⟨w, hw, rfl⟩ h
      cases h
      exact hw rfl
    obtain ⟨x, hx, y, hy, hxy⟩ := hFfin.infinite_compl.nontrivial
    have hx' : x ≠ millerOffSeedPoint hCH ∧ x ≠ z.val := by
      simpa [F, not_or] using hx
    have hy' : y ≠ millerOffSeedPoint hCH ∧ y ≠ z.val := by
      simpa [F, not_or] using hy
    have hux : MillerAttach.old ⟨x, hx'.1⟩ ∈ (MillerAttach.old '' S : Set (MillerAttach hCH D)) :=
      ⟨⟨x, hx'.1⟩, fun h ↦ hx'.2 (congrArg Subtype.val h), rfl⟩
    have huy : MillerAttach.old ⟨y, hy'.1⟩ ∈ (MillerAttach.old '' S : Set (MillerAttach hCH D)) :=
      ⟨⟨y, hy'.1⟩, fun h ↦ hy'.2 (congrArg Subtype.val h), rfl⟩
    exact hxy (by
      have heq := hp _ himg_sub himg_conn hux huy
      cases heq
      rfl)

/-- `MillerAttach hCH D` is never strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace (MillerAttach hCH D) := by
  have hnt : (range (proj (hCH := hCH) (D := D))).Nontrivial :=
    ⟨(ann hCH).center 0, ⟨MillerAttach.old ⟨(ann hCH).center 0, (ann hCH).center_ne_base 0⟩, rfl⟩,
      (ann hCH).center 1, ⟨MillerAttach.old ⟨(ann hCH).center 1, (ann hCH).center_ne_base 1⟩, rfl⟩,
      fun h ↦ Nat.zero_ne_one ((ann hCH).center_injective h)⟩
  exact not_stronglyConnectedSpace_of_nontrivial_range_to_miller continuous_proj hnt

/-- Fibres of `proj` are totally disconnected whenever `D` is totally disconnected. -/
theorem isTotallyDisconnected_proj_fiber [TotallyDisconnectedSpace D] (m : MillerBiconnectedSet) :
    IsTotallyDisconnected (proj (hCH := hCH) (D := D) ⁻¹' {m}) := by
  by_cases hm : m = millerOffSeedPoint hCH
  · subst hm
    have hfib : proj (hCH := hCH) (D := D) ⁻¹' {millerOffSeedPoint hCH} =
        range MillerAttach.rem := by
      ext w
      cases w with
      | old x => simp [proj, x.property]
      | rem _ => simp [proj]
    rw [hfib]
    intro s hs hsc x hx y hy
    let t : Set D := MillerAttach.rem ⁻¹' s
    have htc : IsPreconnected t := by
      have himg : MillerAttach.rem '' t = s := image_preimage_eq_of_subset hs
      exact isClosedEmbedding_rem.isInducing.isPreconnected_image.mp (himg ▸ hsc)
    obtain ⟨dx, rfl⟩ := hs hx
    obtain ⟨dy, rfl⟩ := hs hy
    exact congrArg MillerAttach.rem
      (TotallyDisconnectedSpace.isTotallyDisconnected_univ t (subset_univ t) htc hx hy)
  · intro s hs _ x hx y hy
    have hx' : proj x = m := hs hx
    have hy' : proj y = m := hs hy
    cases x with
    | rem _ => exact (hm hx'.symm).elim
    | old x =>
      cases y with
      | rem _ => exact (hm hy'.symm).elim
      | old y =>
        exact congrArg MillerAttach.old (Subtype.ext (hx'.trans hy'.symm))

/-- `MillerAttach hCH D` is biconnected whenever `D` is totally disconnected. -/
theorem biconnectedSpace [TotallyDisconnectedSpace D] :
    BiconnectedSpace (MillerAttach hCH D) := by
  let _ : PreconnectedSpace (MillerAttach hCH D) := preconnectedSpace
  refine biconnectedSpace_of_continuous_to_miller hCH continuous_proj ?_
    isTotallyDisconnected_proj_fiber
  intro x y hxy hseed
  cases x with
  | rem _ => exact (millerOffSeedPoint_notMem_seed hCH hseed).elim
  | old x =>
    cases y with
    | rem _ =>
      rw [hxy] at hseed
      exact (millerOffSeedPoint_notMem_seed hCH hseed).elim
    | old y => exact congrArg MillerAttach.old (Subtype.ext hxy)

/-- `MillerAttach hCH D` is totally path disconnected whenever `D` is totally disconnected. -/
theorem totallyPathDisconnectedSpace [TotallyDisconnectedSpace D] :
    TotallyPathDisconnectedSpace (MillerAttach hCH D) :=
  totallyPathDisconnectedSpace_of_continuous_to_miller hCH continuous_proj
    isTotallyDisconnected_proj_fiber

/-! ### Closure formulas for collars -/

theorem preimage_rem_closure_collar {U : Set D} {ε s : ℝ} (hsle : s ≤ 1) :
    MillerAttach.rem ⁻¹' closure (collar (hCH := hCH) U ε s) = closure U := by
  ext d
  simp only [mem_preimage, mem_closure_iff]
  constructor
  · intro hd V hV hdV
    obtain ⟨w, hwV, hwC⟩ := hd (collar (hCH := hCH) V 1 1)
      (isOpen_collar hV zero_lt_one zero_lt_one le_rfl) hdV
    cases w with
    | rem y => exact ⟨y, hwV, hwC⟩
    | old z =>
      obtain ⟨-, n, k, ⟨d₁, hd1, hs1⟩, hzb1⟩ := hwV
      obtain ⟨-, n', k', ⟨d₂, hd2, hs2⟩, hzb2⟩ := hwC
      obtain ⟨rfl, rfl⟩ := eq_of_mem_annulus_pair
        (slotBall_subset_annulus (by norm_num) hzb1)
        (slotBall_subset_annulus (hsle.trans (by norm_num)) hzb2)
      have h12 : d₁ = d₂ := Option.some.inj (hs1.symm.trans hs2)
      exact ⟨d₁, hd1, h12 ▸ hd2⟩
  · intro hd W hW hdW
    obtain ⟨V, δ, t, hV, hdV, hδ, ht, htle, hsub⟩ := (isOpen_iff.mp hW).2 d hdW
    obtain ⟨y, hyV, hyU⟩ := hd V hV hdV
    exact ⟨MillerAttach.rem y, hsub (show MillerAttach.rem y ∈ collar V δ t from hyV), hyU⟩

theorem old_mem_closure_collar {U : Set D} {ε s : ℝ}
    (hsle : s ≤ 1) {z : Punctured hCH}
    (hz : MillerAttach.old z ∈ closure (collar (hCH := hCH) U ε s)) :
    dist z.val (millerOffSeedPoint hCH) ≤ ε ∧
      ∃ n k : ℕ, denseMem U n ∧ z.val ∈ slotClosedBall hCH n k s := by
  have hdist : dist z.val (millerOffSeedPoint hCH) ≤ ε := by
    by_contra hgt
    push Not at hgt
    let G : Set (Punctured hCH) :=
      Subtype.val ⁻¹' {w : MillerBiconnectedSet | ε < dist w (millerOffSeedPoint hCH)}
    have hGo : IsOpen G :=
      (isOpen_lt continuous_const (continuous_id.dist continuous_const)).preimage
        continuous_subtypeVal
    obtain ⟨w, ⟨v, hvG, rfl⟩, hvC⟩ :=
      mem_closure_iff.mp hz (MillerAttach.old '' G) (isOpenEmbedding_old.isOpenMap _ hGo)
        ⟨z, hgt, rfl⟩
    exact not_lt_of_gt hvG (Metric.mem_ball.mp hvC.1)
  refine ⟨hdist, ?_⟩
  obtain ⟨δ, hδ, N, hN⟩ := (ann hCH).eventually_disjoint_annulus z.property
  let I : Finset ℕ := Finset.range N
  have hex : ∃ m ∈ I, z.val ∈ closure
      (⋃ (n : ℕ) (k : ℕ) (_ : Nat.pair n k = m) (_ : denseMem U n), slotBall hCH n k s) := by
    by_contra hnone
    push Not at hnone
    let F : Set MillerBiconnectedSet :=
      ⋃ m ∈ I, closure
        (⋃ (n : ℕ) (k : ℕ) (_ : Nat.pair n k = m) (_ : denseMem U n), slotBall hCH n k s)
    have hFcl : IsClosed F :=
      (Finset.finite_toSet I).isClosed_biUnion fun _ _ ↦ isClosed_closure
    let G : Set (Punctured hCH) :=
      Subtype.val ⁻¹' (Metric.ball z.val δ \ F)
    have hGo : IsOpen G := (Metric.isOpen_ball.sdiff hFcl).preimage continuous_subtypeVal
    have hzG : z ∈ G := by
      refine ⟨Metric.mem_ball_self hδ, ?_⟩
      simp only [F, mem_iUnion, exists_prop, not_exists, not_and]
      exact hnone
    obtain ⟨w, ⟨v, hvG, rfl⟩, hvC⟩ :=
      mem_closure_iff.mp hz (MillerAttach.old '' G) (isOpenEmbedding_old.isOpenMap _ hGo)
        ⟨z, hzG, rfl⟩
    obtain ⟨-, n, k, hnU, hvb⟩ := hvC
    by_cases hlt : Nat.pair n k < N
    · apply hvG.2
      refine mem_iUnion₂.mpr ⟨Nat.pair n k, Finset.mem_range.mpr hlt, subset_closure ?_⟩
      exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨k, mem_iUnion.mpr ⟨rfl, mem_iUnion.mpr ⟨hnU, hvb⟩⟩⟩⟩
    · exact disjoint_left.mp (hN (Nat.pair n k) (Nat.le_of_not_lt hlt)) hvG.1
        (slotBall_subset_annulus (hsle.trans (by norm_num)) hvb)
  obtain ⟨m, -, hm⟩ := hex
  let nk := Nat.unpair m
  refine ⟨nk.1, nk.2, ?_⟩
  have hsub : (⋃ (n : ℕ) (k : ℕ) (_ : Nat.pair n k = m) (_ : denseMem U n),
      slotBall hCH n k s) ⊆
      ⋃ (_ : denseMem U nk.1), slotBall hCH nk.1 nk.2 s := by
    intro w hw
    simp only [mem_iUnion, exists_prop] at hw ⊢
    obtain ⟨n, k, hnk, hnU, hwb⟩ := hw
    have hunp : (n, k) = nk := by
      simpa only [nk, Nat.unpair_pair] using congrArg Nat.unpair hnk
    have h1 : n = nk.1 := congrArg Prod.fst hunp
    have h2 : k = nk.2 := congrArg Prod.snd hunp
    subst h1; subst h2
    exact ⟨hnU, hwb⟩
  have hm' := closure_mono hsub hm
  by_cases hnU : denseMem U nk.1
  · refine ⟨hnU, ?_⟩
    have heq : (⋃ (_ : denseMem U nk.1), slotBall hCH nk.1 nk.2 s) =
        slotBall hCH nk.1 nk.2 s := by simp [hnU]
    rw [heq] at hm'
    exact closure_minimal Metric.ball_subset_closedBall Metric.isClosed_closedBall hm'
  · have hemp : (⋃ (_ : denseMem U nk.1), slotBall hCH nk.1 nk.2 s) = ∅ := by simp [hnU]
    rw [hemp, closure_empty] at hm'
    exact hm'.elim

/-! ### Separation axioms: T₂, T₂½, FH, Regular, Completely Regular, Normal, CN, PN -/

/-- `MillerAttach hCH D` is Hausdorff whenever `D` is Hausdorff. -/
theorem t2Space [T2Space D] : T2Space (MillerAttach hCH D) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hsep_old_rem (z : Punctured hCH) (d : D) :
      ∃ U V : Set (MillerAttach hCH D), IsOpen U ∧ IsOpen V ∧
        MillerAttach.old z ∈ U ∧ MillerAttach.rem d ∈ V ∧ Disjoint U V := by
    let ε : ℝ := dist z.val (millerOffSeedPoint hCH) / 2
    have hε : 0 < ε := half_pos (dist_pos.mpr z.property)
    let U : Set (MillerAttach hCH D) :=
      MillerAttach.old '' (Subtype.val ⁻¹' Metric.ball z.val ε)
    let V : Set (MillerAttach hCH D) := collar (hCH := hCH) Set.univ ε 1
    refine ⟨U, V,
      isOpenEmbedding_old.isOpenMap _ (Metric.isOpen_ball.preimage continuous_subtypeVal),
      isOpen_collar isOpen_univ hε zero_lt_one le_rfl,
      ⟨z, Metric.mem_ball_self hε, rfl⟩, trivial, ?_⟩
    refine disjoint_left.mpr fun w hwU hwV ↦ ?_
    obtain ⟨v, hvB, rfl⟩ := hwU
    have htri := dist_triangle z.val v.val (millerOffSeedPoint hCH)
    have h1 : dist z.val v.val < ε := by
      have hv : dist v.val z.val < ε := Metric.mem_ball.mp hvB
      rwa [dist_comm] at hv
    have h2 : dist v.val (millerOffSeedPoint hCH) < ε := Metric.mem_ball.mp hwV.1
    dsimp [ε] at h1 h2
    linarith
  cases x with
  | old z₁ =>
    cases y with
    | old z₂ =>
      have hne : z₁ ≠ z₂ := fun h ↦ hxy (congrArg MillerAttach.old h)
      obtain ⟨U, V, hU, hV, hz₁, hz₂, hdis⟩ := t2_separation hne
      exact ⟨MillerAttach.old '' U, MillerAttach.old '' V,
        isOpenEmbedding_old.isOpenMap _ hU, isOpenEmbedding_old.isOpenMap _ hV,
        ⟨z₁, hz₁, rfl⟩, ⟨z₂, hz₂, rfl⟩,
        disjoint_image_of_injective isOpenEmbedding_old.injective hdis⟩
    | rem d => exact hsep_old_rem z₁ d
  | rem d₁ =>
    cases y with
    | old z₂ =>
      obtain ⟨U, V, hU, hV, hz, hd, hdis⟩ := hsep_old_rem z₂ d₁
      exact ⟨V, U, hV, hU, hd, hz, hdis.symm⟩
    | rem d₂ =>
      have hne : d₁ ≠ d₂ := fun h ↦ hxy (congrArg MillerAttach.rem h)
      obtain ⟨U, V, hU, hV, hd₁, hd₂, hdis⟩ := t2_separation hne
      refine ⟨collar (hCH := hCH) U 1 1, collar (hCH := hCH) V 1 1,
        isOpen_collar hU zero_lt_one zero_lt_one le_rfl,
        isOpen_collar hV zero_lt_one zero_lt_one le_rfl, hd₁, hd₂, ?_⟩
      rw [Set.disjoint_iff_inter_eq_empty, collar_inter le_rfl le_rfl, hdis.inter_eq]
      ext w
      cases w with
      | rem d => simp [collar]
      | old z => simp [collar, denseMem]

/-- `MillerAttach hCH D` is Urysohn whenever `D` is Urysohn. -/
theorem t25Space [T25Space D] : T25Space (MillerAttach hCH D) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hdisj_of {U V : Set (MillerAttach hCH D)} (hUo : IsOpen U) (hVo : IsOpen V)
      (hx : x ∈ U) (hy : y ∈ V) (hdis : Disjoint (closure U) (closure V)) :
      Disjoint ((𝓝 x).lift' closure) ((𝓝 y).lift' closure) :=
    Filter.disjoint_iff.mpr ⟨closure U, Filter.mem_lift' (hUo.mem_nhds hx),
      closure V, Filter.mem_lift' (hVo.mem_nhds hy), hdis⟩
  have hsep_old_rem (z : Punctured hCH) (d : D) :
      ∃ U V : Set (MillerAttach hCH D), IsOpen U ∧ IsOpen V ∧
        MillerAttach.old z ∈ U ∧ MillerAttach.rem d ∈ V ∧
        Disjoint (closure U) (closure V) := by
    let ε : ℝ := dist z.val (millerOffSeedPoint hCH) / 3
    have hε : 0 < ε := by positivity [dist_pos.mpr z.property]
    let U : Set (MillerAttach hCH D) :=
      MillerAttach.old '' (Subtype.val ⁻¹' Metric.ball z.val ε)
    let V : Set (MillerAttach hCH D) := collar (hCH := hCH) Set.univ ε 1
    refine ⟨U, V,
      isOpenEmbedding_old.isOpenMap _ (Metric.isOpen_ball.preimage continuous_subtypeVal),
      isOpen_collar isOpen_univ hε zero_lt_one le_rfl,
      ⟨z, Metric.mem_ball_self hε, rfl⟩, trivial, ?_⟩
    refine disjoint_left.mpr fun w hwU hwV ↦ ?_
    cases w with
    | rem d' =>
      obtain ⟨v, hvC, ⟨u, huB, rfl⟩⟩ :=
        mem_closure_iff.mp hwU (collar (hCH := hCH) Set.univ ε 1)
          (isOpen_collar isOpen_univ hε zero_lt_one le_rfl) trivial
      have htri := dist_triangle z.val u.val (millerOffSeedPoint hCH)
      have h1 : dist z.val u.val < ε := by
        have hu : dist u.val z.val < ε := Metric.mem_ball.mp huB
        rwa [dist_comm] at hu
      have h2 : dist u.val (millerOffSeedPoint hCH) < ε := Metric.mem_ball.mp hvC.1
      dsimp [ε] at h1 h2
      linarith [dist_pos.mpr z.property]
    | old v =>
      have hvV : dist v.val (millerOffSeedPoint hCH) ≤ ε :=
        (old_mem_closure_collar le_rfl hwV).1
      have hvU : dist v.val z.val ≤ ε := by
        by_contra hgt
        push Not at hgt
        let G : Set (Punctured hCH) :=
          Subtype.val ⁻¹' {u : MillerBiconnectedSet | ε < dist u z.val}
        have hGo : IsOpen G :=
          (isOpen_lt continuous_const (continuous_id.dist continuous_const)).preimage
            continuous_subtypeVal
        obtain ⟨w, ⟨u, huG, rfl⟩, ⟨u', hu'B, hu'eq⟩⟩ :=
          mem_closure_iff.mp hwU (MillerAttach.old '' G)
            (isOpenEmbedding_old.isOpenMap _ hGo) ⟨v, hgt, rfl⟩
        cases hu'eq
        exact not_lt_of_gt huG (Metric.mem_ball.mp hu'B)
      have htri := dist_triangle z.val v.val (millerOffSeedPoint hCH)
      rw [dist_comm z.val v.val] at htri
      dsimp [ε] at hvU hvV
      linarith [dist_pos.mpr z.property]
  cases x with
  | old z₁ =>
    cases y with
    | old z₂ =>
      have hne : z₁ ≠ z₂ := fun h ↦ hxy (congrArg MillerAttach.old h)
      have hne' : z₁.val ≠ z₂.val := fun h ↦ hne (Subtype.ext h)
      have hdisj : Disjoint ((𝓝 z₁.val).lift' closure) ((𝓝 z₂.val).lift' closure) :=
        disjoint_lift'_closure_nhds.mpr hne'
      exact (tendsto_lift'_closure_nhds continuous_proj (MillerAttach.old z₁)).disjoint hdisj
        (tendsto_lift'_closure_nhds continuous_proj (MillerAttach.old z₂))
    | rem d =>
      obtain ⟨U, V, hU, hV, hz, hd, hdis⟩ := hsep_old_rem z₁ d
      exact hdisj_of hU hV hz hd hdis
  | rem d₁ =>
    cases y with
    | old z₂ =>
      obtain ⟨U, V, hU, hV, hz, hd, hdis⟩ := hsep_old_rem z₂ d₁
      exact hdisj_of hV hU hd hz hdis.symm
    | rem d₂ =>
      have hne : d₁ ≠ d₂ := fun h ↦ hxy (congrArg MillerAttach.rem h)
      obtain ⟨A, hA, B, hB, hAB⟩ := Filter.disjoint_iff.mp (disjoint_lift'_closure_nhds.mpr hne)
      obtain ⟨U₀, hU₀nhds, hU₀cl⟩ := (Filter.mem_lift'_sets (monotone_closure D)).mp hA
      obtain ⟨V₀, hV₀nhds, hV₀cl⟩ := (Filter.mem_lift'_sets (monotone_closure D)).mp hB
      obtain ⟨U, hUU₀, hUo, hd₁U⟩ := mem_nhds_iff.mp hU₀nhds
      obtain ⟨V, hVV₀, hVo, hd₂V⟩ := mem_nhds_iff.mp hV₀nhds
      have hclUV : Disjoint (closure U) (closure V) :=
        hAB.mono ((closure_mono hUU₀).trans hU₀cl) ((closure_mono hVV₀).trans hV₀cl)
      have hUV : Disjoint U V := hclUV.mono subset_closure subset_closure
      refine hdisj_of (isOpen_collar hUo zero_lt_one zero_lt_one le_rfl)
        (isOpen_collar hVo zero_lt_one zero_lt_one le_rfl) hd₁U hd₂V ?_
      refine disjoint_left.mpr fun w hwU hwV ↦ ?_
      cases w with
      | rem d =>
        have h1 : d ∈ closure U := by
          rwa [← preimage_rem_closure_collar (hCH := hCH) (ε := 1) le_rfl]
        have h2 : d ∈ closure V := by
          rwa [← preimage_rem_closure_collar (hCH := hCH) (ε := 1) le_rfl]
        exact disjoint_left.mp hclUV h1 h2
      | old z =>
        obtain ⟨-, n₁, k₁, ⟨d₁, hd1, hs1⟩, hzb₁⟩ := old_mem_closure_collar le_rfl hwU
        obtain ⟨-, n₂, k₂, ⟨d₂, hd2, hs2⟩, hzb₂⟩ := old_mem_closure_collar le_rfl hwV
        obtain ⟨rfl, rfl⟩ := eq_of_mem_annulus_pair
          (slotClosedBall_subset_annulus (by norm_num) hzb₁)
          (slotClosedBall_subset_annulus (by norm_num) hzb₂)
        have h12 : d₁ = d₂ := Option.some.inj (hs1.symm.trans hs2)
        exact disjoint_left.mp hUV hd1 (h12 ▸ hd2)

/-- `MillerAttach hCH D` is regular whenever `D` is regular. -/
theorem regularSpace [RegularSpace D] : RegularSpace (MillerAttach hCH D) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun w U hU ↦ ?_
  obtain ⟨W, hWU, hWo, hwW⟩ := mem_nhds_iff.mp hU
  cases w with
  | old z =>
    have hzW : z ∈ MillerAttach.old ⁻¹' W := hwW
    obtain ⟨O, hOo, hOeq⟩ := isOpen_induced_iff.mp (isOpen_iff.mp hWo).1
    have hzO : z.val ∈ O := by
      have : z ∈ Subtype.val ⁻¹' O := hOeq.symm ▸ hzW
      exact this
    obtain ⟨δ, hδ, hδO⟩ := Metric.isOpen_iff.mp hOo z.val hzO
    let r : ℝ := min (δ / 2) (dist z.val (millerOffSeedPoint hCH) / 3)
    have hr : 0 < r := lt_min (half_pos hδ) (by positivity [dist_pos.mpr z.property])
    let B : Set (MillerAttach hCH D) :=
      MillerAttach.old '' (Subtype.val ⁻¹' Metric.ball z.val r)
    have hBo : IsOpen B :=
      isOpenEmbedding_old.isOpenMap _ (Metric.isOpen_ball.preimage continuous_subtypeVal)
    have hBnhds : B ∈ 𝓝 (MillerAttach.old z) := hBo.mem_nhds ⟨z, Metric.mem_ball_self hr, rfl⟩
    refine ⟨closure B, Filter.mem_of_superset hBnhds subset_closure, isClosed_closure, ?_⟩
    intro x hx
    apply hWU
    cases x with
    | rem d =>
      exfalso
      obtain ⟨v, hvC, ⟨u, huB, rfl⟩⟩ :=
        mem_closure_iff.mp hx (collar (hCH := hCH) Set.univ r 1)
          (isOpen_collar isOpen_univ hr zero_lt_one le_rfl) trivial
      have htri := dist_triangle z.val u.val (millerOffSeedPoint hCH)
      have h1 : dist z.val u.val < r := by
        have hu : dist u.val z.val < r := Metric.mem_ball.mp huB
        rwa [dist_comm] at hu
      have h2 : dist u.val (millerOffSeedPoint hCH) < r := Metric.mem_ball.mp hvC.1
      have hrle : r ≤ dist z.val (millerOffSeedPoint hCH) / 3 := min_le_right _ _
      linarith [dist_pos.mpr z.property]
    | old v =>
      have hv_le : dist v.val z.val ≤ r := by
        by_contra hgt
        push Not at hgt
        let G : Set (Punctured hCH) :=
          Subtype.val ⁻¹' {u : MillerBiconnectedSet | r < dist u z.val}
        have hGo : IsOpen G :=
          (isOpen_lt continuous_const (continuous_id.dist continuous_const)).preimage
            continuous_subtypeVal
        obtain ⟨w', ⟨u, huG, rfl⟩, ⟨u', hu'B, hu'eq⟩⟩ :=
          mem_closure_iff.mp hx (MillerAttach.old '' G)
            (isOpenEmbedding_old.isOpenMap _ hGo) ⟨v, hgt, rfl⟩
        cases hu'eq
        exact not_lt_of_gt huG (Metric.mem_ball.mp hu'B)
      have hvδ : dist v.val z.val < δ :=
        hv_le.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hδ))
      have hvO := hδO (Metric.mem_ball.mpr hvδ)
      exact (Set.ext_iff.mp hOeq v).mp hvO
  | rem d =>
    obtain ⟨V, ε, s, hVo, hdV, hε, hs, hsle, hsub⟩ := (isOpen_iff.mp hWo).2 d hwW
    obtain ⟨C, hCnhds, hCcl, hCV⟩ := exists_mem_nhds_isClosed_subset (hVo.mem_nhds hdV)
    obtain ⟨V', hV'C, hV'o, hdV'⟩ := mem_nhds_iff.mp hCnhds
    have hV'cl : closure V' ⊆ V := (closure_minimal hV'C hCcl).trans hCV
    let B : Set (MillerAttach hCH D) := collar (hCH := hCH) V' (ε / 2) (s / 2)
    have hBo : IsOpen B :=
      isOpen_collar hV'o (half_pos hε) (half_pos hs) ((half_le_self hs.le).trans hsle)
    refine ⟨closure B, Filter.mem_of_superset (hBo.mem_nhds hdV') subset_closure,
      isClosed_closure, ?_⟩
    intro x hx
    apply hWU
    apply hsub
    cases x with
    | rem y =>
      have hy : y ∈ closure V' := by
        rwa [← preimage_rem_closure_collar (hCH := hCH) (ε := ε / 2)
          ((half_le_self hs.le).trans hsle)]
      exact hV'cl hy
    | old z =>
      obtain ⟨hdle, n, k, ⟨y, hyV', hseq⟩, hzb⟩ :=
        old_mem_closure_collar ((half_le_self hs.le).trans hsle) hx
      refine ⟨Metric.mem_ball.mpr (hdle.trans_lt (half_lt_self hε)), n, k,
        ⟨y, hV'cl (subset_closure hyV'), hseq⟩, ?_⟩
      have hlt : (s / 2) * (ann hCH).rad (Nat.pair n k) < s * (ann hCH).rad (Nat.pair n k) :=
        mul_lt_mul_of_pos_right (half_lt_self hs) ((ann hCH).rad_pos _)
      exact Metric.mem_ball.mpr ((Metric.mem_closedBall.mp hzb).trans_lt hlt)

/-- Extend a continuous bounded function `f : D → ℝ` to a continuous function on
`MillerAttach hCH D`, vanishing outside `collar Set.univ ε s` and agreeing with `f` on `D`. -/
def bumpLift (f : C(D, ℝ)) (ε s : ℝ) : MillerAttach hCH D → ℝ
  | .rem d => f d
  | .old z => by
    classical
    exact if h : ∃ n k : ℕ, z.val ∈ (ann hCH).annulus (Nat.pair n k) then
      let n := h.choose
      let k := h.choose_spec.choose
      let r := s * (ann hCH).rad (Nat.pair n k)
      let bump := max 0 (min 1 (2 - 2 * dist z.val ((ann hCH).center (Nat.pair n k)) / r))
      let radCut := max 0 (1 - dist z.val (millerOffSeedPoint hCH) / ε)
      evalDense f n * bump * radCut
    else 0

omit [SeparableSpace D] in
theorem bumpLift_rem [SeparableSpace D] (f : C(D, ℝ)) (ε s : ℝ) (d : D) :
    bumpLift (hCH := hCH) f ε s (MillerAttach.rem d) = f d := rfl

theorem bumpLift_old_of_mem_annulus (f : C(D, ℝ)) (ε s : ℝ) {z : Punctured hCH} {n k : ℕ}
    (hz : z.val ∈ (ann hCH).annulus (Nat.pair n k)) :
    bumpLift (hCH := hCH) f ε s (MillerAttach.old z) =
      evalDense f n *
        max 0 (min 1 (2 - 2 * dist z.val ((ann hCH).center (Nat.pair n k)) /
          (s * (ann hCH).rad (Nat.pair n k)))) *
        max 0 (1 - dist z.val (millerOffSeedPoint hCH) / ε) := by
  classical
  have hex : ∃ n' k' : ℕ, z.val ∈ (ann hCH).annulus (Nat.pair n' k') := ⟨n, k, hz⟩
  dsimp only [bumpLift]
  rw [dite_eq_left hex]
  obtain ⟨h1, h2⟩ := eq_of_mem_annulus_pair hex.choose_spec.choose_spec hz
  rw [h2, h1]

theorem bumpLift_old_of_not_annulus (f : C(D, ℝ)) (ε s : ℝ) {z : Punctured hCH}
    (hnot : ∀ n k : ℕ, z.val ∉ (ann hCH).annulus (Nat.pair n k)) :
    bumpLift (hCH := hCH) f ε s (MillerAttach.old z) = 0 := by
  classical
  dsimp only [bumpLift]
  apply dite_eq_right
  rintro ⟨n, k, h⟩
  exact hnot n k h

theorem bumpLift_old_eq_zero_of_not_slotBall (f : C(D, ℝ)) (ε s : ℝ) (hs : 0 < s)
    {z : Punctured hCH} (hnot : ∀ n k : ℕ, z.val ∉ slotBall hCH n k s) :
    bumpLift (hCH := hCH) f ε s (MillerAttach.old z) = 0 := by
  by_cases hex : ∃ n k : ℕ, z.val ∈ (ann hCH).annulus (Nat.pair n k)
  · obtain ⟨n, k, hzA⟩ := hex
    rw [bumpLift_old_of_mem_annulus f ε s hzA]
    have hge : s * (ann hCH).rad (Nat.pair n k) ≤
        dist z.val ((ann hCH).center (Nat.pair n k)) := by
      have h := hnot n k
      exact not_lt.mp h
    have hrpos : 0 < s * (ann hCH).rad (Nat.pair n k) := mul_pos hs ((ann hCH).rad_pos _)
    have hdiv : 2 ≤ 2 * dist z.val ((ann hCH).center (Nat.pair n k)) /
        (s * (ann hCH).rad (Nat.pair n k)) := by
      rw [le_div_iff₀ hrpos]
      linarith
    have hle0 : 2 - 2 * dist z.val ((ann hCH).center (Nat.pair n k)) /
        (s * (ann hCH).rad (Nat.pair n k)) ≤ 0 := by linarith
    have hmin : min 1 (2 - 2 * dist z.val ((ann hCH).center (Nat.pair n k)) /
        (s * (ann hCH).rad (Nat.pair n k))) ≤ 0 := (min_le_right _ _).trans hle0
    rw [max_eq_left hmin, mul_zero, zero_mul]
  · push Not at hex
    exact bumpLift_old_of_not_annulus f ε s hex

theorem continuous_bumpLift (f : C(D, ℝ)) {ε s : ℝ} (hε : 0 < ε) (hs : 0 < s) (hsle : s ≤ 1) :
    Continuous (bumpLift (hCH := hCH) f ε s) := by
  rw [continuous_iff_continuousAt]
  intro w
  cases w with
  | old z =>
    by_cases hex : ∃ n k : ℕ, z.val ∈ (ann hCH).annulus (Nat.pair n k)
    · obtain ⟨n, k, hzA⟩ := hex
      let G : Set (MillerAttach hCH D) :=
        MillerAttach.old '' (Subtype.val ⁻¹' (ann hCH).annulus (Nat.pair n k))
      have hGo : IsOpen G := isOpenEmbedding_old.isOpenMap _
        (((ann hCH).isOpen_annulus _).preimage continuous_subtypeVal)
      have hzG : MillerAttach.old z ∈ G := ⟨z, hzA, rfl⟩
      let g : MillerAttach hCH D → ℝ := fun u ↦
        evalDense f n *
          max 0 (min 1 (2 - 2 * dist (proj u) ((ann hCH).center (Nat.pair n k)) /
            (s * (ann hCH).rad (Nat.pair n k)))) *
          max 0 (1 - dist (proj u) (millerOffSeedPoint hCH) / ε)
      have hg : Continuous g := by
        unfold g
        refine Continuous.mul (Continuous.mul continuous_const ?_) ?_
        · exact continuous_const.max (continuous_const.min (continuous_const.sub
            ((continuous_const.mul (continuous_proj.dist continuous_const)).div_const _)))
        · exact continuous_const.max (continuous_const.sub
            ((continuous_proj.dist continuous_const).div_const _))
      refine hg.continuousAt.congr (Filter.eventuallyEq_of_mem (hGo.mem_nhds hzG) ?_)
      rintro _ ⟨v, hvA, rfl⟩
      exact (bumpLift_old_of_mem_annulus f ε s hvA).symm
    · push Not at hex
      obtain ⟨δ, hδ, N, hN⟩ := (ann hCH).eventually_disjoint_annulus z.property
      let F : Set MillerBiconnectedSet :=
        ⋃ m ∈ Finset.range N, Metric.closedBall ((ann hCH).center m) (s * (ann hCH).rad m)
      have hFcl : IsClosed F :=
        (Finset.finite_toSet _).isClosed_biUnion fun _ _ ↦ Metric.isClosed_closedBall
      have hzF : z.val ∉ F := by
        intro hmem
        obtain ⟨m, -, hm⟩ := mem_iUnion₂.mp hmem
        have hA : z.val ∈ (ann hCH).annulus m :=
          (ann hCH).closedBall_two_rad_subset_annulus m
            (Metric.closedBall_subset_closedBall
              (mul_le_mul_of_nonneg_right (hsle.trans (by norm_num)) ((ann hCH).rad_pos m).le) hm)
        exact hex (Nat.unpair m).1 (Nat.unpair m).2 (by simpa [Nat.pair_unpair] using hA)
      let G : Set (MillerAttach hCH D) :=
        MillerAttach.old '' (Subtype.val ⁻¹' (Metric.ball z.val δ \ F))
      have hGo : IsOpen G := isOpenEmbedding_old.isOpenMap _
        ((Metric.isOpen_ball.sdiff hFcl).preimage continuous_subtypeVal)
      have hzG : MillerAttach.old z ∈ G := ⟨z, ⟨Metric.mem_ball_self hδ, hzF⟩, rfl⟩
      refine (continuousAt_const (y := (0 : ℝ))).congr
        (Filter.eventuallyEq_of_mem (hGo.mem_nhds hzG) ?_)
      rintro _ ⟨v, ⟨hvδ, hvF⟩, rfl⟩
      symm
      apply bumpLift_old_eq_zero_of_not_slotBall f ε s hs
      intro n k hvb
      by_cases hlt : Nat.pair n k < N
      · exact hvF (mem_iUnion₂.mpr ⟨Nat.pair n k, Finset.mem_range.mpr hlt,
          Metric.ball_subset_closedBall hvb⟩)
      · exact disjoint_left.mp (hN (Nat.pair n k) (Nat.le_of_not_lt hlt)) hvδ
          (slotBall_subset_annulus (hsle.trans (by norm_num)) hvb)
  | rem d =>
    rw [Metric.continuousAt_iff']
    intro η hη
    have hVopen : IsOpen (f ⁻¹' Metric.ball (f d) (η / 2)) :=
      Metric.isOpen_ball.preimage f.continuous
    have hdV : d ∈ f ⁻¹' Metric.ball (f d) (η / 2) := Metric.mem_ball_self (half_pos hη)
    let M : ℝ := |f d| + η / 2 + 1
    have hMpos : 0 < M := by positivity
    let δ : ℝ := min ε (ε * (η / (2 * M)))
    have hδ : 0 < δ := lt_min hε (mul_pos hε (div_pos hη (mul_pos two_pos hMpos)))
    let C : Set (MillerAttach hCH D) :=
      collar (hCH := hCH) (f ⁻¹' Metric.ball (f d) (η / 2)) δ (s / 2)
    have hCo : IsOpen C :=
      isOpen_collar hVopen hδ (half_pos hs) ((half_le_self hs.le).trans hsle)
    refine Filter.mem_of_superset (hCo.mem_nhds hdV) fun w hw ↦ ?_
    cases w with
    | rem y =>
      have hy : dist (f y) (f d) < η / 2 := hw
      exact hy.trans (half_lt_self hη)
    | old z =>
      change dist (bumpLift (hCH := hCH) f ε s (MillerAttach.old z))
        (bumpLift (hCH := hCH) f ε s (MillerAttach.rem d)) < η
      obtain ⟨hzδ, n, k, ⟨y, hyV, hseq⟩, hzb⟩ := hw
      have hzA : z.val ∈ (ann hCH).annulus (Nat.pair n k) :=
        slotBall_subset_annulus (((half_le_self hs.le).trans hsle).trans (by norm_num)) hzb
      rw [bumpLift_old_of_mem_annulus f ε s hzA, bumpLift_rem]
      have heval : evalDense f n = f y := by simp [evalDense, hseq]
      rw [heval]
      have hrpos : 0 < s * (ann hCH).rad (Nat.pair n k) := mul_pos hs ((ann hCH).rad_pos _)
      have hdiv_lt : 2 * dist z.val ((ann hCH).center (Nat.pair n k)) /
          (s * (ann hCH).rad (Nat.pair n k)) < 1 := by
        rw [div_lt_one hrpos]
        have h1 : dist z.val ((ann hCH).center (Nat.pair n k)) <
            (s / 2) * (ann hCH).rad (Nat.pair n k) := Metric.mem_ball.mp hzb
        linarith
      have hbump : max 0 (min 1 (2 - 2 * dist z.val ((ann hCH).center (Nat.pair n k)) /
          (s * (ann hCH).rad (Nat.pair n k)))) = 1 := by
        rw [min_eq_left (by linarith), max_eq_right zero_le_one]
      have hz_lt_ε : dist z.val (millerOffSeedPoint hCH) < ε :=
        (Metric.mem_ball.mp hzδ).trans_le (min_le_left _ _)
      have hcut_nonneg : 0 ≤ 1 - dist z.val (millerOffSeedPoint hCH) / ε := by
        have h1 : dist z.val (millerOffSeedPoint hCH) / ε ≤ 1 :=
          (div_le_one hε).mpr hz_lt_ε.le
        linarith
      have hcut_eq : max 0 (1 - dist z.val (millerOffSeedPoint hCH) / ε) =
          1 - dist z.val (millerOffSeedPoint hCH) / ε := max_eq_right hcut_nonneg
      rw [hbump, mul_one, hcut_eq]
      have hfn_diff : |f y - f d| < η / 2 := by
        simpa [Real.dist_eq] using (Metric.mem_ball.mp hyV)
      have hfn_bound : |f y| ≤ M := by
        have htri : |f y| ≤ |f y - f d| + |f d| := by
          simpa [sub_add_cancel] using abs_add_le (f y - f d) (f d)
        dsimp [M]
        linarith
      have hratio : dist z.val (millerOffSeedPoint hCH) / ε < η / (2 * M) := by
        rw [div_lt_iff₀ hε]
        have h1 : dist z.val (millerOffSeedPoint hCH) < ε * (η / (2 * M)) :=
          (Metric.mem_ball.mp hzδ).trans_le (min_le_right _ _)
        linarith
      have hprod : |f y| * (dist z.val (millerOffSeedPoint hCH) / ε) < η / 2 := by
        calc |f y| * (dist z.val (millerOffSeedPoint hCH) / ε)
            ≤ M * (dist z.val (millerOffSeedPoint hCH) / ε) :=
              mul_le_mul_of_nonneg_right hfn_bound (div_nonneg dist_nonneg hε.le)
          _ < M * (η / (2 * M)) := mul_lt_mul_of_pos_left hratio hMpos
          _ = η / 2 := by field_simp [hMpos.ne']
      rw [Real.dist_eq]
      have heq : f y * (1 - dist z.val (millerOffSeedPoint hCH) / ε) - f d =
          (f y - f d) -
            f y * (dist z.val (millerOffSeedPoint hCH) / ε) := by ring
      rw [heq]
      have htri := abs_sub (f y - f d)
        (f y * (dist z.val (millerOffSeedPoint hCH) / ε))
      rw [abs_mul, abs_of_nonneg (div_nonneg dist_nonneg hε.le)] at htri
      linarith

/-- `MillerAttach hCH D` is functionally Hausdorff whenever `D` is functionally Hausdorff. -/
theorem functionallyHausdorffSpace [FunctionallyHausdorffSpace D] :
    FunctionallyHausdorffSpace (MillerAttach hCH D) := by
  rw [functionallyHausdorffSpace_iff_real]
  intro x y hxy
  cases x with
  | old z₁ =>
    cases y with
    | old z₂ =>
      have hne : z₁.val ≠ z₂.val := fun h ↦ hxy (congrArg MillerAttach.old (Subtype.ext h))
      refine ⟨⟨fun w ↦ dist (proj w) z₁.val, continuous_proj.dist continuous_const⟩, ?_⟩
      change dist z₁.val z₁.val ≠ dist z₂.val z₁.val
      rw [dist_self]
      exact (dist_pos.mpr hne.symm).ne
    | rem d =>
      refine ⟨⟨fun w ↦ dist (proj w) (millerOffSeedPoint hCH),
        continuous_proj.dist continuous_const⟩, ?_⟩
      change dist z₁.val (millerOffSeedPoint hCH) ≠
        dist (millerOffSeedPoint hCH) (millerOffSeedPoint hCH)
      rw [dist_self]
      exact (dist_pos.mpr z₁.property).ne'
  | rem d₁ =>
    cases y with
    | old z₂ =>
      refine ⟨⟨fun w ↦ dist (proj w) (millerOffSeedPoint hCH),
        continuous_proj.dist continuous_const⟩, ?_⟩
      change dist (millerOffSeedPoint hCH) (millerOffSeedPoint hCH) ≠
        dist z₂.val (millerOffSeedPoint hCH)
      rw [dist_self]
      exact (dist_pos.mpr z₂.property).ne
    | rem d₂ =>
      have hne : d₁ ≠ d₂ := fun h ↦ hxy (congrArg MillerAttach.rem h)
      obtain ⟨f, hfd⟩ := functionallyHausdorffSpace_iff_real.mp ‹_› d₁ d₂ hne
      exact ⟨⟨bumpLift f 1 1, continuous_bumpLift f zero_lt_one zero_lt_one le_rfl⟩, hfd⟩

/-- `MillerAttach hCH D` is completely regular whenever `D` is completely regular. -/
theorem completelyRegularSpace [CompletelyRegularSpace D] :
    CompletelyRegularSpace (MillerAttach hCH D) where
  completely_regular x F hF hxF := by
    have hopen : IsOpen Fᶜ := hF.isOpen_compl
    cases x with
    | old z =>
      have hzF : z ∈ MillerAttach.old ⁻¹' Fᶜ := hxF
      obtain ⟨O, hOo, hOeq⟩ := isOpen_induced_iff.mp (isOpen_iff.mp hopen).1
      have hzO : z.val ∈ O := by
        have : z ∈ Subtype.val ⁻¹' O := hOeq.symm ▸ hzF
        exact this
      obtain ⟨δ, hδ, hδO⟩ := Metric.isOpen_iff.mp hOo z.val hzO
      let r : ℝ := min δ (dist z.val (millerOffSeedPoint hCH) / 2)
      have hr : 0 < r := lt_min hδ (half_pos (dist_pos.mpr z.property))
      let g : MillerAttach hCH D → ℝ := fun w ↦ min 1 (dist (proj w) z.val / r)
      have hg_cont : Continuous g :=
        continuous_const.min ((continuous_proj.dist continuous_const).div_const r)
      have hg_I (w : MillerAttach hCH D) : g w ∈ Set.Icc (0 : ℝ) 1 :=
        ⟨le_min zero_le_one (div_nonneg dist_nonneg hr.le), min_le_left _ _⟩
      refine ⟨fun w ↦ ⟨g w, hg_I w⟩, hg_cont.subtype_mk _, Subtype.ext ?_,
        fun y hyF ↦ Subtype.ext ?_⟩
      · change min 1 (dist z.val z.val / r) = 0
        rw [dist_self, zero_div, min_eq_right zero_le_one]
      · change min 1 (dist (proj y) z.val / r) = 1
        refine min_eq_left ((one_le_div hr).mpr ?_)
        cases y with
        | rem d =>
          change r ≤ dist (millerOffSeedPoint hCH) z.val
          rw [dist_comm]
          exact (min_le_right _ _).trans (half_le_self dist_nonneg)
        | old v =>
          by_contra hlt
          push Not at hlt
          have hvO : v.val ∈ O := hδO (Metric.mem_ball.mpr (hlt.trans_le (min_le_left _ _)))
          have hvFc : MillerAttach.old v ∈ Fᶜ := (Set.ext_iff.mp hOeq v).mp hvO
          exact hvFc hyF
    | rem d =>
      obtain ⟨U, ε, s, hUo, hdU, hε, hs, hsle, hsub⟩ := (isOpen_iff.mp hopen).2 d hxF
      obtain ⟨f₀, hf₀c, hf₀d, hf₀Uc⟩ :=
        CompletelyRegularSpace.completely_regular d Uᶜ hUo.isClosed_compl (not_not.mpr hdU)
      let f : C(D, ℝ) :=
        ⟨fun y ↦ 1 - (f₀ y : ℝ), continuous_const.sub (continuous_subtypeVal.comp hf₀c)⟩
      let h : MillerAttach hCH D → ℝ := fun w ↦ 1 - bumpLift f ε s w
      have hh_cont : Continuous h :=
        continuous_const.sub (continuous_bumpLift f hε hs hsle)
      have hbump_I (w : MillerAttach hCH D) :
          bumpLift (hCH := hCH) f ε s w ∈ Set.Icc (0 : ℝ) 1 := by
        cases w with
        | rem y =>
          change 1 - (f₀ y : ℝ) ∈ Set.Icc (0 : ℝ) 1
          exact ⟨sub_nonneg.mpr (f₀ y).property.2, by linarith [(f₀ y).property.1]⟩
        | old z =>
          by_cases hex : ∃ n k : ℕ, z.val ∈ (ann hCH).annulus (Nat.pair n k)
          · obtain ⟨n, k, hzA⟩ := hex
            rw [bumpLift_old_of_mem_annulus f ε s hzA]
            have hf_I : evalDense f n ∈ Set.Icc (0 : ℝ) 1 := by
              unfold evalDense
              cases hseq : denseSeq D n with
              | none => exact ⟨le_rfl, zero_le_one⟩
              | some y =>
                change 1 - (f₀ y : ℝ) ∈ Set.Icc (0 : ℝ) 1
                exact ⟨sub_nonneg.mpr (f₀ y).property.2, by linarith [(f₀ y).property.1]⟩
            have hb0 : 0 ≤ max 0 (min 1 (2 - 2 * dist z.val ((ann hCH).center (Nat.pair n k)) /
                (s * (ann hCH).rad (Nat.pair n k)))) := le_max_left _ _
            have hb1 : max 0 (min 1 (2 - 2 * dist z.val ((ann hCH).center (Nat.pair n k)) /
                (s * (ann hCH).rad (Nat.pair n k)))) ≤ 1 := max_le zero_le_one (min_le_left _ _)
            have hc0 : 0 ≤ max 0 (1 - dist z.val (millerOffSeedPoint hCH) / ε) := le_max_left _ _
            have hc1 : max 0 (1 - dist z.val (millerOffSeedPoint hCH) / ε) ≤ 1 :=
              max_le zero_le_one (by linarith [div_nonneg (dist_nonneg (x := z.val)
                (y := millerOffSeedPoint hCH)) hε.le])
            constructor
            · exact mul_nonneg (mul_nonneg hf_I.1 hb0) hc0
            · calc evalDense f n * _ * _ ≤ 1 * 1 * 1 :=
                    mul_le_mul (mul_le_mul hf_I.2 hb1 hb0 zero_le_one) hc1 hc0 (by norm_num)
                _ = 1 := by norm_num
          · push Not at hex
            rw [bumpLift_old_of_not_annulus f ε s hex]
            exact ⟨le_rfl, zero_le_one⟩
      have hh_I (w : MillerAttach hCH D) : h w ∈ Set.Icc (0 : ℝ) 1 :=
        ⟨sub_nonneg.mpr (hbump_I w).2, by linarith [(hbump_I w).1]⟩
      refine ⟨fun w ↦ ⟨h w, hh_I w⟩, hh_cont.subtype_mk _, Subtype.ext ?_,
        fun y hyF ↦ Subtype.ext ?_⟩
      · change 1 - (1 - (f₀ d : ℝ)) = 0
        have : (f₀ d : ℝ) = 0 := congrArg Subtype.val hf₀d
        linarith
      · change 1 - bumpLift f ε s y = 1
        suffices hb0 : bumpLift (hCH := hCH) f ε s y = 0 by linarith
        cases y with
        | rem d' =>
          have hd'U : d' ∉ U := fun hmem ↦
            hsub (show MillerAttach.rem d' ∈ collar U ε s from hmem) hyF
          have h1 : (f₀ d' : ℝ) = 1 := congrArg Subtype.val (hf₀Uc hd'U)
          change 1 - (f₀ d' : ℝ) = 0
          linarith
        | old z =>
          by_cases hball : z.val ∈ Metric.ball (millerOffSeedPoint hCH) ε
          · by_cases hslot : ∃ n k : ℕ, z.val ∈ slotBall hCH n k s
            · obtain ⟨n, k, hzb⟩ := hslot
              have hzA : z.val ∈ (ann hCH).annulus (Nat.pair n k) :=
                slotBall_subset_annulus (hsle.trans (by norm_num)) hzb
              rw [bumpLift_old_of_mem_annulus f ε s hzA]
              have hf0 : evalDense f n = 0 := by
                unfold evalDense
                cases hseq : denseSeq D n with
                | none => rfl
                | some y =>
                  have hyU : y ∉ U := fun hy ↦
                    hsub (show MillerAttach.old z ∈ collar U ε s from
                      ⟨hball, n, k, ⟨y, hy, hseq⟩, hzb⟩) hyF
                  have h1 : (f₀ y : ℝ) = 1 := congrArg Subtype.val (hf₀Uc hyU)
                  change 1 - (f₀ y : ℝ) = 0
                  linarith
              rw [hf0, zero_mul, zero_mul]
            · push Not at hslot
              exact bumpLift_old_eq_zero_of_not_slotBall f ε s hs hslot
          · by_cases hex : ∃ n k : ℕ, z.val ∈ (ann hCH).annulus (Nat.pair n k)
            · obtain ⟨n, k, hzA⟩ := hex
              rw [bumpLift_old_of_mem_annulus f ε s hzA]
              have hge : ε ≤ dist z.val (millerOffSeedPoint hCH) := not_lt.mp hball
              have hdiv : 1 ≤ dist z.val (millerOffSeedPoint hCH) / ε := (one_le_div hε).mpr hge
              have hcut0 : max 0 (1 - dist z.val (millerOffSeedPoint hCH) / ε) = 0 :=
                max_eq_left (by linarith)
              rw [hcut0, mul_zero]
            · push Not at hex
              exact bumpLift_old_of_not_annulus f ε s hex

/-! ### Shared separation step for `NormalSpace` and `CompletelyNormalSpace` -/

/-- Given separated sets `A, B` in `MillerAttach hCH D` whose traces on `D` have disjoint open
neighbourhoods `U₀, V₀` in `D`, there is an open `W ⊇ A ∩ range rem` with
`Disjoint (closure W) B`. -/
private theorem exists_open_cover_rem_disjoint_closure {A B : Set (MillerAttach hCH D)}
    (hAB : Disjoint A (closure B))
    {U₀ V₀ : Set D} (hU₀ : IsOpen U₀) (hV₀ : IsOpen V₀) (hUV₀ : Disjoint U₀ V₀)
    (hAU₀ : MillerAttach.rem ⁻¹' A ⊆ U₀) (hBV₀ : MillerAttach.rem ⁻¹' B ⊆ V₀) :
    ∃ W : Set (MillerAttach hCH D), IsOpen W ∧ A ∩ range MillerAttach.rem ⊆ W ∧
      Disjoint (closure W) B := by
  have hclU₀ : Disjoint (closure U₀) V₀ := hUV₀.closure_left hV₀
  have hex : ∀ d ∈ MillerAttach.rem ⁻¹' A,
      ∃ (V : Set D) (ε s : ℝ), IsOpen V ∧ d ∈ V ∧ V ⊆ U₀ ∧ 0 < ε ∧ 0 < s ∧ s ≤ 1 ∧
        Disjoint (collar (hCH := hCH) V ε s) (closure B) := by
    intro d hdA
    have hdnot : MillerAttach.rem d ∈ (closure B)ᶜ := disjoint_left.mp hAB hdA
    obtain ⟨V, ε, s, hVo, hdV, hε, hs, hsle, hsub⟩ :=
      (isOpen_iff.mp isClosed_closure.isOpen_compl).2 d hdnot
    refine ⟨V ∩ U₀, ε, s, hVo.inter hU₀, ⟨hdV, hAU₀ hdA⟩, inter_subset_right, hε, hs, hsle, ?_⟩
    exact disjoint_compl_left.mono_left
      ((collar_mono inter_subset_left le_rfl le_rfl).trans hsub)
  choose V ε s hVo hdV hVU₀ hε hs hsle hdisj using hex
  let W : Set (MillerAttach hCH D) :=
    ⋃ (d : D) (hd : d ∈ MillerAttach.rem ⁻¹' A),
      collar (hCH := hCH) (V d hd) (ε d hd / 2) (s d hd / 2)
  have hWo : IsOpen W := isOpen_iUnion fun d ↦ isOpen_iUnion fun hd ↦
    isOpen_collar (hVo d hd) (half_pos (hε d hd)) (half_pos (hs d hd))
      ((half_le_self (hs d hd).le).trans (hsle d hd))
  have hAW : A ∩ range MillerAttach.rem ⊆ W := by
    rintro _ ⟨hwA, d, rfl⟩
    exact mem_iUnion.mpr ⟨d, mem_iUnion.mpr ⟨hwA, hdV d hwA⟩⟩
  refine ⟨W, hWo, hAW, disjoint_left.mpr fun w hwcl hwB ↦ ?_⟩
  cases w with
  | rem y =>
    obtain ⟨x, hxV₀, hxW⟩ := mem_closure_iff.mp hwcl (collar (hCH := hCH) V₀ 1 1)
      (isOpen_collar hV₀ zero_lt_one zero_lt_one le_rfl) (hBV₀ hwB)
    obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.mp hxW
    cases x with
    | rem y' => exact disjoint_left.mp hUV₀ (hVU₀ d hd hxd) hxV₀
    | old z =>
      obtain ⟨-, n₁, k₁, ⟨y₁, hy₁, hs₁⟩, hzb₁⟩ := hxV₀
      obtain ⟨-, n₂, k₂, ⟨y₂, hy₂, hs₂⟩, hzb₂⟩ := hxd
      obtain ⟨rfl, rfl⟩ := eq_of_mem_annulus_pair
        (slotBall_subset_annulus (by norm_num) hzb₁)
        (slotBall_subset_annulus
          (((half_le_self (hs d hd).le).trans (hsle d hd)).trans (by norm_num)) hzb₂)
      have h12 : y₁ = y₂ := Option.some.inj (hs₁.symm.trans hs₂)
      exact disjoint_left.mp hUV₀ (hVU₀ d hd (h12 ▸ hy₂)) hy₁
  | old z =>
    by_cases hexA : ∃ n k : ℕ, z.val ∈ (ann hCH).annulus (Nat.pair n k)
    · obtain ⟨n, k, hzA⟩ := hexA
      have hfar : ∃ ρ > 0, ∀ d (hd : d ∈ MillerAttach.rem ⁻¹' A),
          ∀ v : Punctured hCH,
            MillerAttach.old v ∈ collar (hCH := hCH) (V d hd) (ε d hd / 2) (s d hd / 2) →
            v.val ∈ (ann hCH).annulus (Nat.pair n k) →
            ρ ≤ dist z.val v.val := by
        by_cases hcenter : z.val = (ann hCH).center (Nat.pair n k)
        · refine ⟨1, zero_lt_one, fun d hd v hvC hvA ↦ ?_⟩
          exfalso
          obtain ⟨hvB, n', k', hn'V, hvb⟩ := hvC
          obtain ⟨rfl, rfl⟩ := eq_of_mem_annulus_pair hvA
            (slotBall_subset_annulus
              (((half_le_self (hs d hd).le).trans (hsle d hd)).trans (by norm_num)) hvb)
          have hzB : z.val ∈ Metric.ball (millerOffSeedPoint hCH) (ε d hd) :=
            (ann hCH).annulus_subset_ball_of_inter_half ⟨v.val, hvA, hvB⟩ hzA
          have hzb : z.val ∈ slotBall hCH n k (s d hd) := by
            rw [hcenter]
            exact Metric.mem_ball_self (mul_pos (hs d hd) ((ann hCH).rad_pos _))
          exact disjoint_left.mp (hdisj d hd)
            (show MillerAttach.old z ∈ collar (V d hd) (ε d hd) (s d hd) from
              ⟨hzB, n, k, hn'V, hzb⟩) (subset_closure hwB)
        · let ρ : ℝ := dist z.val ((ann hCH).center (Nat.pair n k)) / 2
          have hρ : 0 < ρ := half_pos (dist_pos.mpr hcenter)
          refine ⟨ρ, hρ, fun d hd v hvC hvA ↦ ?_⟩
          obtain ⟨hvB, n', k', hn'V, hvb⟩ := hvC
          obtain ⟨rfl, rfl⟩ := eq_of_mem_annulus_pair hvA
            (slotBall_subset_annulus
              (((half_le_self (hs d hd).le).trans (hsle d hd)).trans (by norm_num)) hvb)
          have hzB : z.val ∈ Metric.ball (millerOffSeedPoint hCH) (ε d hd) :=
            (ann hCH).annulus_subset_ball_of_inter_half ⟨v.val, hvA, hvB⟩ hzA
          have hnot_in : z.val ∉ slotBall hCH n k (s d hd) := fun hzb ↦
            disjoint_left.mp (hdisj d hd)
              (show MillerAttach.old z ∈ collar (V d hd) (ε d hd) (s d hd) from
                ⟨hzB, n, k, hn'V, hzb⟩) (subset_closure hwB)
          have hge : s d hd * (ann hCH).rad (Nat.pair n k) ≤
              dist z.val ((ann hCH).center (Nat.pair n k)) := not_lt.mp hnot_in
          have hvlt : dist v.val ((ann hCH).center (Nat.pair n k)) <
              (s d hd / 2) * (ann hCH).rad (Nat.pair n k) := Metric.mem_ball.mp hvb
          have htri := dist_triangle z.val v.val ((ann hCH).center (Nat.pair n k))
          dsimp [ρ]
          linarith
      obtain ⟨ρ, hρ, hρfar⟩ := hfar
      let G : Set (MillerAttach hCH D) :=
        MillerAttach.old ''
          (Subtype.val ⁻¹' ((ann hCH).annulus (Nat.pair n k) ∩ Metric.ball z.val ρ))
      have hGo : IsOpen G := isOpenEmbedding_old.isOpenMap _
        ((((ann hCH).isOpen_annulus _).inter Metric.isOpen_ball).preimage continuous_subtypeVal)
      obtain ⟨w, ⟨v, ⟨hvA, hvρ⟩, rfl⟩, hvW⟩ :=
        mem_closure_iff.mp hwcl G hGo ⟨z, ⟨hzA, Metric.mem_ball_self hρ⟩, rfl⟩
      obtain ⟨d, hd, hvd⟩ := mem_iUnion₂.mp hvW
      have h1 := hρfar d hd v hvd hvA
      have h2 : dist z.val v.val < ρ := by simpa [dist_comm] using Metric.mem_ball.mp hvρ
      linarith
    · push Not at hexA
      obtain ⟨δ, hδ, N, hN⟩ := (ann hCH).eventually_disjoint_annulus z.property
      let F : Set MillerBiconnectedSet :=
        ⋃ m ∈ Finset.range N, Metric.closedBall ((ann hCH).center m) ((ann hCH).rad m)
      have hFcl : IsClosed F :=
        (Finset.finite_toSet _).isClosed_biUnion fun _ _ ↦ Metric.isClosed_closedBall
      have hzF : z.val ∉ F := by
        intro hmem
        obtain ⟨m, -, hm⟩ := mem_iUnion₂.mp hmem
        have hA : z.val ∈ (ann hCH).annulus m :=
          (ann hCH).closedBall_two_rad_subset_annulus m
            (Metric.closedBall_subset_closedBall (by linarith [(ann hCH).rad_pos m]) hm)
        exact hexA (Nat.unpair m).1 (Nat.unpair m).2 (by simpa [Nat.pair_unpair] using hA)
      let G : Set (MillerAttach hCH D) :=
        MillerAttach.old '' (Subtype.val ⁻¹' (Metric.ball z.val δ \ F))
      have hGo : IsOpen G := isOpenEmbedding_old.isOpenMap _
        ((Metric.isOpen_ball.sdiff hFcl).preimage continuous_subtypeVal)
      obtain ⟨w, ⟨v, ⟨hvδ, hvF⟩, rfl⟩, hvW⟩ :=
        mem_closure_iff.mp hwcl G hGo ⟨z, ⟨Metric.mem_ball_self hδ, hzF⟩, rfl⟩
      obtain ⟨d, hd, -, n, k, -, hvb⟩ := mem_iUnion₂.mp hvW
      have hvb1 : v.val ∈ Metric.closedBall ((ann hCH).center (Nat.pair n k))
          ((ann hCH).rad (Nat.pair n k)) := by
        have h1 : v.val ∈ Metric.ball ((ann hCH).center (Nat.pair n k))
            (1 * (ann hCH).rad (Nat.pair n k)) :=
          Metric.ball_subset_ball
            (mul_le_mul_of_nonneg_right ((half_le_self (hs d hd).le).trans (hsle d hd))
              ((ann hCH).rad_pos _).le) hvb
        rw [one_mul] at h1
        exact Metric.ball_subset_closedBall h1
      by_cases hlt : Nat.pair n k < N
      · exact hvF (mem_iUnion₂.mpr ⟨Nat.pair n k, Finset.mem_range.mpr hlt, hvb1⟩)
      · exact disjoint_left.mp (hN (Nat.pair n k) (Nat.le_of_not_lt hlt)) hvδ
          ((ann hCH).closedBall_two_rad_subset_annulus _
            (Metric.closedBall_subset_closedBall (by linarith [(ann hCH).rad_pos (Nat.pair n k)])
              hvb1))

/-- Standard countable interleaving separating `A` and `B` from countable open covers whose
closures miss the opposite set. -/
private theorem exists_disjoint_open_of_countable_covers {X : Type*} [TopologicalSpace X]
    {A B : Set X} {U V : ℕ → Set X}
    (hUo : ∀ n, IsOpen (U n)) (hVo : ∀ n, IsOpen (V n))
    (hAU : A ⊆ ⋃ n, U n) (hBV : B ⊆ ⋃ n, V n)
    (hUB : ∀ n, Disjoint (closure (U n)) B) (hVA : ∀ n, Disjoint (closure (V n)) A) :
    ∃ G H : Set X, IsOpen G ∧ IsOpen H ∧ A ⊆ G ∧ B ⊆ H ∧ Disjoint G H := by
  let G : Set X := ⋃ n : ℕ, U n \ ⋃ k ≤ n, closure (V k)
  let H : Set X := ⋃ n : ℕ, V n \ ⋃ k ≤ n, closure (U k)
  have hGo : IsOpen G := isOpen_iUnion fun n ↦
    (hUo n).sdiff (isClosed_biUnion_finset (s := Finset.range (n + 1))
      (f := fun k ↦ closure (V k)) (fun _ _ ↦ isClosed_closure) |> fun hc ↦ by
        convert hc using 1
        ext x; simp)
  have hHo : IsOpen H := isOpen_iUnion fun n ↦
    (hVo n).sdiff (isClosed_biUnion_finset (s := Finset.range (n + 1))
      (f := fun k ↦ closure (U k)) (fun _ _ ↦ isClosed_closure) |> fun hc ↦ by
        convert hc using 1
        ext x; simp)
  refine ⟨G, H, hGo, hHo, ?_, ?_, ?_⟩
  · intro a ha
    obtain ⟨n, han⟩ := mem_iUnion.mp (hAU ha)
    refine mem_iUnion.mpr ⟨n, han, ?_⟩
    simp only [mem_iUnion, exists_prop, not_exists, not_and]
    intro k _ hcl
    exact disjoint_left.mp (hVA k) hcl ha
  · intro b hb
    obtain ⟨n, hbn⟩ := mem_iUnion.mp (hBV hb)
    refine mem_iUnion.mpr ⟨n, hbn, ?_⟩
    simp only [mem_iUnion, exists_prop, not_exists, not_and]
    intro k _ hcl
    exact disjoint_left.mp (hUB k) hcl hb
  · refine disjoint_left.mpr fun x hxG hxH ↦ ?_
    obtain ⟨n, hxn, hxnotV⟩ := mem_iUnion.mp hxG
    obtain ⟨m, hxm, hxnotU⟩ := mem_iUnion.mp hxH
    rcases le_total m n with hmn | hnm
    · exact hxnotV (mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨hmn, subset_closure hxm⟩⟩)
    · exact hxnotU (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨hnm, subset_closure hxn⟩⟩)

/-- Countable open cover of `A ∩ range old` with closures missing `B`, whenever
`Disjoint A (closure B)`. -/
private theorem exists_countable_cover_old_disjoint_closure {A B : Set (MillerAttach hCH D)}
    (hAB : Disjoint A (closure B)) :
    ∃ U : ℕ → Set (MillerAttach hCH D), (∀ n, IsOpen (U n)) ∧
      A ∩ range MillerAttach.old ⊆ ⋃ n, U n ∧ ∀ n, Disjoint (closure (U n)) B := by
  classical
  have hpt : ∀ z ∈ MillerAttach.old ⁻¹' A,
      ∃ r > 0, r < dist z.val (millerOffSeedPoint hCH) / 3 ∧
        Disjoint (closure (MillerAttach.old '' (Subtype.val ⁻¹' Metric.ball z.val r) :
          Set (MillerAttach hCH D))) B := by
    intro z hzA
    have hznot : MillerAttach.old z ∈ (closure B)ᶜ := disjoint_left.mp hAB hzA
    obtain ⟨O, hOo, hOeq⟩ :=
      isOpen_induced_iff.mp (isOpen_iff (hCH := hCH) (D := D) |>.mp isClosed_closure.isOpen_compl).1
    have hzO : z.val ∈ O := by
      have : z ∈ Subtype.val ⁻¹' O := hOeq.symm ▸ hznot
      exact this
    obtain ⟨δ, hδ, hδO⟩ := Metric.isOpen_iff.mp hOo z.val hzO
    let r : ℝ := min (δ / 2) (dist z.val (millerOffSeedPoint hCH) / 4)
    have hr : 0 < r := lt_min (half_pos hδ) (by positivity [dist_pos.mpr z.property])
    have hrlt : r < dist z.val (millerOffSeedPoint hCH) / 3 := by
      have h1 : r ≤ dist z.val (millerOffSeedPoint hCH) / 4 := min_le_right _ _
      linarith [dist_pos.mpr z.property]
    refine ⟨r, hr, hrlt, disjoint_left.mpr fun w hwcl hwB ↦ ?_⟩
    cases w with
    | rem d =>
      obtain ⟨v, hvC, ⟨u, huB, rfl⟩⟩ :=
        mem_closure_iff.mp hwcl (collar (hCH := hCH) Set.univ r 1)
          (isOpen_collar isOpen_univ hr zero_lt_one le_rfl) trivial
      have htri := dist_triangle z.val u.val (millerOffSeedPoint hCH)
      have h1 : dist z.val u.val < r := by
        have hu : dist u.val z.val < r := Metric.mem_ball.mp huB
        rwa [dist_comm] at hu
      have h2 : dist u.val (millerOffSeedPoint hCH) < r := Metric.mem_ball.mp hvC.1
      linarith
    | old v =>
      have hvle : dist v.val z.val ≤ r := by
        by_contra hgt
        push Not at hgt
        let G : Set (Punctured hCH) :=
          Subtype.val ⁻¹' {u : MillerBiconnectedSet | r < dist u z.val}
        have hGo : IsOpen G :=
          (isOpen_lt continuous_const (continuous_id.dist continuous_const)).preimage
            continuous_subtypeVal
        obtain ⟨w', ⟨u, huG, rfl⟩, ⟨u', hu'B, hu'eq⟩⟩ :=
          mem_closure_iff.mp hwcl (MillerAttach.old '' G)
            (isOpenEmbedding_old.isOpenMap _ hGo) ⟨v, hgt, rfl⟩
        cases hu'eq
        exact not_lt_of_gt huG (Metric.mem_ball.mp hu'B)
      have hvO : v.val ∈ O :=
        hδO (Metric.mem_ball.mpr (hvle.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hδ))))
      have hvnot : MillerAttach.old v ∈ (closure B)ᶜ := (Set.ext_iff.mp hOeq v).mp hvO
      exact hvnot (subset_closure hwB)
  let _ : SecondCountableTopology (Punctured hCH) := inferInstance
  let ℬ : Set (Set (Punctured hCH)) :=
    {V | IsOpen V ∧ Disjoint (closure (MillerAttach.old '' V : Set (MillerAttach hCH D))) B}
  have hcov : MillerAttach.old ⁻¹' A ⊆ ⋃₀ ℬ := by
    intro z hzA
    obtain ⟨r, hr, -, hdis⟩ := hpt z hzA
    exact ⟨Subtype.val ⁻¹' Metric.ball z.val r,
      ⟨Metric.isOpen_ball.preimage continuous_subtypeVal, hdis⟩, Metric.mem_ball_self hr⟩
  obtain ⟨𝒞, h𝒞cnt, h𝒞sub, h𝒞eq⟩ :=
    TopologicalSpace.isOpen_sUnion_countable ℬ (fun _ h ↦ h.1)
  rcases 𝒞.eq_empty_or_nonempty with rfl | h𝒞ne
  · refine ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, ?_, fun _ ↦ by simp⟩
    rintro _ ⟨hwA, z, rfl⟩
    have hz : z ∈ ⋃₀ ℬ := hcov hwA
    rw [← h𝒞eq, sUnion_empty] at hz
    exact hz.elim
  · obtain ⟨f, hf⟩ := h𝒞cnt.exists_eq_range h𝒞ne
    refine ⟨fun n ↦ MillerAttach.old '' f n,
      fun n ↦ isOpenEmbedding_old.isOpenMap _ (h𝒞sub (hf ▸ mem_range_self n)).1, ?_,
      fun n ↦ (h𝒞sub (hf ▸ mem_range_self n)).2⟩
    rintro _ ⟨hwA, z, rfl⟩
    have hz : z ∈ ⋃₀ 𝒞 := h𝒞eq ▸ hcov hwA
    rw [hf] at hz
    obtain ⟨_, ⟨n, rfl⟩, hzf⟩ := mem_sUnion.mp hz
    exact mem_iUnion.mpr ⟨n, z, hzf, rfl⟩

/-- Combined separation lemma yielding both `NormalSpace` and `CompletelyNormalSpace`. -/
private theorem exists_disjoint_open_of_separated_and_rem_sep {A B : Set (MillerAttach hCH D)}
    (hAB : Disjoint A (closure B)) (hBA : Disjoint (closure A) B)
    {U₀ V₀ : Set D} (hU₀ : IsOpen U₀) (hV₀ : IsOpen V₀) (hUV₀ : Disjoint U₀ V₀)
    (hAU₀ : MillerAttach.rem ⁻¹' A ⊆ U₀) (hBV₀ : MillerAttach.rem ⁻¹' B ⊆ V₀) :
    ∃ G H : Set (MillerAttach hCH D), IsOpen G ∧ IsOpen H ∧ A ⊆ G ∧ B ⊆ H ∧ Disjoint G H := by
  obtain ⟨W_A, hW_Ao, hAW, hW_AB⟩ :=
    exists_open_cover_rem_disjoint_closure hAB hU₀ hV₀ hUV₀ hAU₀ hBV₀
  obtain ⟨W_B, hW_Bo, hBW, hW_BA⟩ :=
    exists_open_cover_rem_disjoint_closure hBA.symm hV₀ hU₀ hUV₀.symm hBV₀ hAU₀
  obtain ⟨U, hUo, hAU, hUB⟩ := exists_countable_cover_old_disjoint_closure hAB
  obtain ⟨V, hVo, hBV, hVA⟩ := exists_countable_cover_old_disjoint_closure hBA.symm
  let U' : ℕ → Set (MillerAttach hCH D) := fun n ↦ match n with | 0 => W_A | k + 1 => U k
  let V' : ℕ → Set (MillerAttach hCH D) := fun n ↦ match n with | 0 => W_B | k + 1 => V k
  refine exists_disjoint_open_of_countable_covers (U := U') (V := V')
    (fun n ↦ by cases n with | zero => exact hW_Ao | succ k => exact hUo k)
    (fun n ↦ by cases n with | zero => exact hW_Bo | succ k => exact hVo k) ?_ ?_
    (fun n ↦ by cases n with | zero => exact hW_AB | succ k => exact hUB k)
    (fun n ↦ by cases n with | zero => exact hW_BA | succ k => exact hVA k)
  · intro a ha
    cases a with
    | rem d => exact mem_iUnion.mpr ⟨0, hAW ⟨ha, d, rfl⟩⟩
    | old z =>
      obtain ⟨k, hk⟩ := mem_iUnion.mp (hAU ⟨ha, z, rfl⟩)
      exact mem_iUnion.mpr ⟨k + 1, hk⟩
  · intro b hb
    cases b with
    | rem d => exact mem_iUnion.mpr ⟨0, hBW ⟨hb, d, rfl⟩⟩
    | old z =>
      obtain ⟨k, hk⟩ := mem_iUnion.mp (hBV ⟨hb, z, rfl⟩)
      exact mem_iUnion.mpr ⟨k + 1, hk⟩

/-- `MillerAttach hCH D` is normal whenever `D` is normal. -/
theorem normalSpace [NormalSpace D] : NormalSpace (MillerAttach hCH D) where
  normal A B hA hB hAB := by
    obtain ⟨U₀, V₀, hU₀, hV₀, hAU₀, hBV₀, hUV₀⟩ :=
      normal_separation (hA.preimage continuous_rem) (hB.preimage continuous_rem)
        (hAB.preimage MillerAttach.rem)
    exact exists_disjoint_open_of_separated_and_rem_sep
      (by rwa [hB.closure_eq]) (by rwa [hA.closure_eq]) hU₀ hV₀ hUV₀ hAU₀ hBV₀

/-- `MillerAttach hCH D` is completely normal whenever `D` is completely normal. -/
theorem completelyNormalSpace [CompletelyNormalSpace D] :
    CompletelyNormalSpace (MillerAttach hCH D) where
  completely_normal A B hAB hBA := by
    have h1 : Disjoint (closure (MillerAttach.rem ⁻¹' A)) (MillerAttach.rem ⁻¹' B) :=
      (hAB.preimage MillerAttach.rem).mono_left (continuous_rem.closure_preimage_subset A)
    have h2 : Disjoint (MillerAttach.rem ⁻¹' A) (closure (MillerAttach.rem ⁻¹' B)) :=
      (hBA.preimage MillerAttach.rem).mono_right (continuous_rem.closure_preimage_subset B)
    obtain ⟨U₀, V₀, hU₀, hV₀, hAU₀, hBV₀, hUV₀⟩ :=
      separatedNhds_iff_disjoint.mpr (completely_normal h1 h2)
    exact separatedNhds_iff_disjoint.mp
      (exists_disjoint_open_of_separated_and_rem_sep hBA hAB hU₀ hV₀ hUV₀ hAU₀ hBV₀)

/-- `MillerAttach hCH D` is perfectly normal whenever `D` is countable and regular. -/
theorem perfectlyNormalSpace_of_countable [Countable D] [RegularSpace D] :
    PerfectlyNormalSpace (MillerAttach hCH D) := by
  classical
  let _ : RegularSpace (MillerAttach hCH D) := regularSpace
  let _ : NormalSpace D := by
    have _ : LindelofSpace D := inferInstance
    infer_instance
  let _ : NormalSpace (MillerAttach hCH D) := normalSpace
  refine ⟨fun F hF ↦ ?_⟩
  have hopen : IsOpen Fᶜ := hF.isOpen_compl
  obtain ⟨U, hUo, hFU, hUF⟩ :=
    exists_countable_cover_old_disjoint_closure (hCH := hCH) (D := D) (A := Fᶜ) (B := F)
      (by rw [hF.closure_eq]; exact disjoint_compl_left)
  have hpt_rem : ∀ d ∈ MillerAttach.rem ⁻¹' Fᶜ,
      ∃ C : Set (MillerAttach hCH D), IsClosed C ∧ MillerAttach.rem d ∈ C ∧ C ⊆ Fᶜ := by
    intro d hd
    obtain ⟨C, hCnhds, hCcl, hCF⟩ := exists_mem_nhds_isClosed_subset (hopen.mem_nhds hd)
    exact ⟨C, hCcl, mem_of_mem_nhds hCnhds, hCF⟩
  choose C hCcl hdC hCF using hpt_rem
  have hG1 : IsGδ (⋂ n : ℕ, (closure (U n))ᶜ) :=
    IsGδ.iInter_of_isOpen fun _ ↦ isClosed_closure.isOpen_compl
  have hG2 : IsGδ (⋂ d ∈ MillerAttach.rem ⁻¹' Fᶜ,
      if hd : d ∈ MillerAttach.rem ⁻¹' Fᶜ then (C d hd)ᶜ else Set.univ) :=
    IsGδ.biInter_of_isOpen (Set.to_countable _) fun d hd ↦ by
      rw [dite_eq_left hd]
      exact (hCcl d hd).isOpen_compl
  have heq : F = (⋂ n : ℕ, (closure (U n))ᶜ) ∩
      (⋂ d ∈ MillerAttach.rem ⁻¹' Fᶜ,
        if hd : d ∈ MillerAttach.rem ⁻¹' Fᶜ then (C d hd)ᶜ else Set.univ) := by
    ext w
    simp only [mem_inter_iff, mem_iInter, mem_compl_iff]
    constructor
    · intro hwF
      refine ⟨fun n hcl ↦ disjoint_left.mp (hUF n) hcl hwF, fun d hd ↦ ?_⟩
      rw [dite_eq_left hd]
      exact fun hwC ↦ hCF d hd hwC hwF
    · rintro ⟨h1, h2⟩
      by_contra hwFc
      cases w with
      | old z =>
        obtain ⟨n, hn⟩ := mem_iUnion.mp (hFU ⟨hwFc, z, rfl⟩)
        exact h1 n (subset_closure hn)
      | rem d =>
        have hrem : d ∈ MillerAttach.rem ⁻¹' Fᶜ := hwFc
        have h2d := h2 d hrem
        rw [dite_eq_left hrem] at h2d
        exact h2d (hdC d hrem)
  rw [heq]
  exact hG1.inter hG2

/-! ### Countable metacompactness -/

/-- `MillerAttach hCH D` is countably metacompact whenever `D` is countably metacompact. -/
theorem countablyMetacompactSpace [CountablyMetacompactSpace D] :
    CountablyMetacompactSpace (MillerAttach hCH D) := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hUne
  · exfalso
    have h := hU ▸ mem_univ
      (MillerAttach.old ⟨(ann hCH).center 0, (ann hCH).center_ne_base 0⟩ : MillerAttach hCH D)
    simp at h
  obtain ⟨u, hu⟩ := hUc.exists_eq_range hUne
  have hu_mem (n : ℕ) : u n ∈ U := hu ▸ mem_range_self n
  have hu_open (n : ℕ) : IsOpen (u n) := hUo _ (hu_mem n)
  -- Step 1: Refine the countable open cover `{rem ⁻¹' u n}` on `D`.
  obtain ⟨W, hWo, hWcov, hWfin, hWref⟩ :=
    CountablyMetacompactSpace.pointFinite_refinement
      ((fun s ↦ MillerAttach.rem ⁻¹' s) '' U) (hUc.image _)
      (by rintro _ ⟨s, hs, rfl⟩; exact (hUo s hs).preimage continuous_rem)
      (eq_univ_of_forall fun d ↦ by
        obtain ⟨s, hs, hd⟩ := mem_sUnion.mp (hU ▸ mem_univ (MillerAttach.rem d))
        exact mem_sUnion.mpr ⟨MillerAttach.rem ⁻¹' s, mem_image_of_mem _ hs, hd⟩)
  -- Assign each `w ∈ W` to an index `idx w : ℕ` with `w ⊆ rem ⁻¹' (u (idx w))`.
  have hidx : ∀ w : W, ∃ n : ℕ, (w : Set D) ⊆ MillerAttach.rem ⁻¹' u n := by
    intro w
    obtain ⟨_, ⟨s, hs, rfl⟩, hws⟩ := hWref w w.property
    rw [hu] at hs
    obtain ⟨n, rfl⟩ := hs
    exact ⟨n, hws⟩
  choose idx hidx_sub using hidx
  -- Group by index `n : ℕ` into `G n ⊆ rem ⁻¹' u n`.
  let G (n : ℕ) : Set D := ⋃ (w : W) (_ : idx w = n), (w : Set D)
  have hGo (n : ℕ) : IsOpen (G n) := isOpen_iUnion fun w ↦ isOpen_iUnion fun _ ↦ hWo w w.property
  have hGsub (n : ℕ) : G n ⊆ MillerAttach.rem ⁻¹' u n :=
    iUnion₂_subset fun w hw ↦ hw ▸ hidx_sub w
  have hGfin (d : D) : {n : ℕ | d ∈ G n}.Finite := by
    have hsub : {n : ℕ | d ∈ G n} ⊆ idx '' {w : W | d ∈ (w : Set D)} := by
      intro n hn
      obtain ⟨w, rfl, hdw⟩ := mem_iUnion₂.mp hn
      exact ⟨w, hdw, rfl⟩
    exact ((hWfin d).image idx).subset hsub
  -- Lift each `G n` to an open set `L n ⊆ u n` with radius `1 / (n + 1)`.
  let L (n : ℕ) : Set (MillerAttach hCH D) :=
    u n ∩ collar (hCH := hCH) (G n) (1 / ((n : ℝ) + 1)) 1
  have hLo (n : ℕ) : IsOpen (L n) :=
    (hu_open n).inter (isOpen_collar (hGo n) (by positivity) zero_lt_one le_rfl)
  -- Step 2: Refine the countable open cover on the open metrizable subspace `Punctured hCH`.
  obtain ⟨V, hVo, hVcov, hVfin, hVref⟩ :=
    CountablyMetacompactSpace.pointFinite_refinement
      ((fun s ↦ MillerAttach.old ⁻¹' s) '' U) (hUc.image _)
      (by rintro _ ⟨s, hs, rfl⟩; exact (hUo s hs).preimage continuous_old)
      (eq_univ_of_forall fun z ↦ by
        obtain ⟨s, hs, hz⟩ := mem_sUnion.mp (hU ▸ mem_univ (MillerAttach.old z))
        exact mem_sUnion.mpr ⟨MillerAttach.old ⁻¹' s, mem_image_of_mem _ hs, hz⟩)
  let ℱ : Set (Set (MillerAttach hCH D)) :=
    range L ∪ (fun v ↦ MillerAttach.old '' v) '' V
  refine ⟨ℱ, ?_, ?_, ?_, ?_⟩
  · rintro s (⟨n, rfl⟩ | ⟨v, hv, rfl⟩)
    · exact hLo n
    · exact isOpenEmbedding_old.isOpenMap v (hVo v hv)
  · apply eq_univ_of_forall
    intro x
    cases x with
    | rem d =>
      obtain ⟨w, hwW, hdw⟩ := mem_sUnion.mp (hWcov ▸ mem_univ d)
      let n := idx ⟨w, hwW⟩
      have hdG : d ∈ G n := mem_iUnion₂.mpr ⟨⟨w, hwW⟩, rfl, hdw⟩
      exact mem_sUnion.mpr ⟨L n, Or.inl (mem_range_self n), hGsub n hdG, hdG⟩
    | old z =>
      obtain ⟨v, hvV, hzv⟩ := mem_sUnion.mp (hVcov ▸ mem_univ z)
      exact mem_sUnion.mpr ⟨MillerAttach.old '' v, Or.inr ⟨v, hvV, rfl⟩, ⟨z, hzv, rfl⟩⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    cases x with
    | rem d =>
      have hsub : Subtype.val '' {s : ℱ | MillerAttach.rem d ∈ (s : Set (MillerAttach hCH D))} ⊆
          L '' {n : ℕ | d ∈ G n} := by
        rintro _ ⟨⟨s, hsF⟩, hds, rfl⟩
        rcases hsF with ⟨n, rfl⟩ | ⟨v, _, rfl⟩
        · exact ⟨n, hds.2, rfl⟩
        · obtain ⟨z, _, hz⟩ := hds
          cases hz
      exact ((hGfin d).image L).subset hsub
    | old z =>
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt (dist_pos.mpr z.property)
      have hsub : Subtype.val '' {s : ℱ | MillerAttach.old z ∈ (s : Set (MillerAttach hCH D))} ⊆
          (L '' (Finset.range N : Set ℕ)) ∪
            (fun v : V ↦ MillerAttach.old '' (v : Set (Punctured hCH))) ''
              {v : V | z ∈ (v : Set (Punctured hCH))} := by
        rintro _ ⟨⟨s, hsF⟩, hzs, rfl⟩
        rcases hsF with ⟨n, rfl⟩ | ⟨v, hvV, rfl⟩
        · left
          refine ⟨n, Finset.mem_range.mpr ?_, rfl⟩
          by_contra hge
          have hle : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by
            apply one_div_le_one_div_of_le (by positivity)
            have : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast not_lt.mp hge
            linarith
          have hlt : dist z.val (millerOffSeedPoint hCH) < 1 / ((n : ℝ) + 1) :=
            Metric.mem_ball.mp hzs.2.1
          linarith
        · right
          obtain ⟨z', hz'v, hz'eq⟩ := hzs
          cases hz'eq
          exact ⟨⟨v, hvV⟩, hz'v, rfl⟩
      exact (((Finset.finite_toSet _).image L).union ((hVfin z).image _)).subset hsub
  · rintro s (⟨n, rfl⟩ | ⟨v, hvV, rfl⟩)
    · exact ⟨u n, hu_mem n, inter_subset_left⟩
    · obtain ⟨_, ⟨u₀, hu₀, rfl⟩, hvu⟩ := hVref v hvV
      exact ⟨u₀, hu₀, image_subset_iff.mpr hvu⟩

/-! ### Reflection of negative properties from `D` via the closed embedding `rem` -/

theorem not_t25Space (h : ¬T25Space D) : ¬T25Space (MillerAttach hCH D) := fun _ ↦
  h ⟨fun x y hxy ↦
    (tendsto_lift'_closure_nhds continuous_rem x).disjoint
      (disjoint_lift'_closure_nhds.mpr fun heq ↦ hxy (isClosedEmbedding_rem.injective heq))
      (tendsto_lift'_closure_nhds continuous_rem y)⟩

theorem not_functionallyHausdorffSpace (h : ¬FunctionallyHausdorffSpace D) :
    ¬FunctionallyHausdorffSpace (MillerAttach hCH D) := fun _ ↦
  h (FunctionallyHausdorffSpace.of_injective_continuous isClosedEmbedding_rem.injective
    continuous_rem)

theorem not_regularSpace (h : ¬RegularSpace D) : ¬RegularSpace (MillerAttach hCH D) := fun _ ↦
  h isClosedEmbedding_rem.isInducing.regularSpace

theorem not_completelyRegularSpace (h : ¬CompletelyRegularSpace D) :
    ¬CompletelyRegularSpace (MillerAttach hCH D) := fun _ ↦
  h isClosedEmbedding_rem.isInducing.completelyRegularSpace

theorem not_normalSpace (h : ¬NormalSpace D) : ¬NormalSpace (MillerAttach hCH D) := fun _ ↦
  h isClosedEmbedding_rem.normalSpace

theorem not_completelyNormalSpace (h : ¬CompletelyNormalSpace D) :
    ¬CompletelyNormalSpace (MillerAttach hCH D) := fun _ ↦
  h isClosedEmbedding_rem.isInducing.completelyNormalSpace

theorem not_perfectlyNormalSpace (h : ¬PerfectlyNormalSpace D) :
    ¬PerfectlyNormalSpace (MillerAttach hCH D) := fun _ ↦
  h isClosedEmbedding_rem.isInducing.perfectlyNormalSpace

theorem not_metrizableSpace_of_not_firstCountable (h : ¬FirstCountableTopology D) :
    ¬MetrizableSpace (MillerAttach hCH D) := fun _ ↦
  h isClosedEmbedding_rem.isInducing.firstCountableTopology

end TopologyDef

end MillerAttach

/-! ### Concrete staged spaces: Rows 1, 3, 4, 8, and 9 (all under CH) -/

/-- Row 1 (`PerfectlyNormal ∧ ¬Metrizable ∧ CM` under CH): Miller attachment of Arens–Fort. -/
abbrev MillerArensFort (hCH : continuum.{0} = aleph 1) : Type :=
  MillerAttach hCH ArensFort

namespace MillerArensFort

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty (MillerArensFort hCH) :=
  inferInstance

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial (MillerArensFort hCH) :=
  MillerAttach.nontrivial

theorem t2Space (hCH : continuum.{0} = aleph 1) : T2Space (MillerArensFort hCH) :=
  MillerAttach.t2Space

theorem perfectlyNormalSpace (hCH : continuum.{0} = aleph 1) :
    PerfectlyNormalSpace (MillerArensFort hCH) :=
  MillerAttach.perfectlyNormalSpace_of_countable

theorem not_metrizableSpace (hCH : continuum.{0} = aleph 1) :
    ¬MetrizableSpace (MillerArensFort hCH) :=
  MillerAttach.not_metrizableSpace_of_not_firstCountable ArensFort.not_firstCountableTopology

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerArensFort hCH) := by
  let _ : ScatteredSpace ArensFort := ArensFort.scatteredSpace
  let _ : TotallyDisconnectedSpace ArensFort := inferInstance
  exact MillerAttach.biconnectedSpace

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerArensFort hCH) :=
  MillerAttach.not_hasDispersionPoint

theorem countablyMetacompactSpace (hCH : continuum.{0} = aleph 1) :
    CountablyMetacompactSpace (MillerArensFort hCH) := by
  let _ : CountablyMetacompactSpace ArensFort := countablyMetacompactSpace_of_countable_t1
  exact MillerAttach.countablyMetacompactSpace

end MillerArensFort

/-- Row 3 (`Normal ∧ ¬CompletelyNormal ∧ CM` under CH): Miller attachment of the countable power
of the Franklin–Rajagopalan space. -/
abbrev MillerFranklinPower (hCH : continuum.{0} = aleph 1) : Type :=
  MillerAttach hCH (ℕ → FranklinRajagopalan)

namespace MillerFranklinPower

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty (MillerFranklinPower hCH) :=
  inferInstance

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial (MillerFranklinPower hCH) :=
  MillerAttach.nontrivial

theorem t2Space (hCH : continuum.{0} = aleph 1) : T2Space (MillerFranklinPower hCH) :=
  MillerAttach.t2Space

theorem normalSpace (hCH : continuum.{0} = aleph 1) : NormalSpace (MillerFranklinPower hCH) := by
  let _ : NormalSpace (ℕ → FranklinRajagopalan) := FranklinRajagopalanPower.instNormalSpace
  exact MillerAttach.normalSpace

theorem not_completelyNormalSpace (hCH : continuum.{0} = aleph 1) :
    ¬CompletelyNormalSpace (MillerFranklinPower hCH) :=
  MillerAttach.not_completelyNormalSpace FranklinRajagopalanPower.not_completelyNormalSpace

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerFranklinPower hCH) :=
  MillerAttach.biconnectedSpace

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerFranklinPower hCH) :=
  MillerAttach.not_hasDispersionPoint

theorem countablyMetacompactSpace (hCH : continuum.{0} = aleph 1) :
    CountablyMetacompactSpace (MillerFranklinPower hCH) :=
  MillerAttach.countablyMetacompactSpace

end MillerFranklinPower

/-- Row 4 (`CompletelyRegular ∧ ¬Normal ∧ CM` under CH): Miller attachment of the MAD Ψ-space. -/
abbrev MillerMADPsi (hCH : continuum.{0} = aleph 1) : Type :=
  MillerAttach hCH MADPsiSpace

namespace MillerMADPsi

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty (MillerMADPsi hCH) :=
  inferInstance

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial (MillerMADPsi hCH) :=
  MillerAttach.nontrivial

theorem t2Space (hCH : continuum.{0} = aleph 1) : T2Space (MillerMADPsi hCH) :=
  MillerAttach.t2Space

theorem completelyRegularSpace (hCH : continuum.{0} = aleph 1) :
    CompletelyRegularSpace (MillerMADPsi hCH) :=
  MillerAttach.completelyRegularSpace

theorem not_normalSpace (hCH : continuum.{0} = aleph 1) : ¬NormalSpace (MillerMADPsi hCH) :=
  MillerAttach.not_normalSpace MADPsiSpace.not_normalSpace

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) : BiconnectedSpace (MillerMADPsi hCH) :=
  MillerAttach.biconnectedSpace

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerMADPsi hCH) :=
  MillerAttach.not_hasDispersionPoint

theorem countablyMetacompactSpace (hCH : continuum.{0} = aleph 1) :
    CountablyMetacompactSpace (MillerMADPsi hCH) :=
  MillerAttach.countablyMetacompactSpace

end MillerMADPsi

/-- Row 8 (`Urysohn ∧ ¬FH ∧ ¬SC ∧ CM` under CH): Miller attachment of Scott's modified Arens
square. -/
abbrev MillerScottArens (hCH : continuum.{0} = aleph 1) : Type :=
  MillerAttach hCH ScottArensSquare

namespace MillerScottArens

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty (MillerScottArens hCH) :=
  inferInstance

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial (MillerScottArens hCH) :=
  MillerAttach.nontrivial

theorem t25Space (hCH : continuum.{0} = aleph 1) : T25Space (MillerScottArens hCH) :=
  MillerAttach.t25Space

theorem not_functionallyHausdorffSpace (hCH : continuum.{0} = aleph 1) :
    ¬FunctionallyHausdorffSpace (MillerScottArens hCH) :=
  MillerAttach.not_functionallyHausdorffSpace ScottArensSquare.not_functionallyHausdorffSpace

theorem not_regularSpace (hCH : continuum.{0} = aleph 1) : ¬RegularSpace (MillerScottArens hCH) :=
  fun _ ↦ by
    let _ : RegularSpace ScottArensSquare :=
      MillerAttach.isClosedEmbedding_rem (hCH := hCH) (D := ScottArensSquare)
        |>.isInducing.regularSpace
    let _ : NormalSpace ScottArensSquare := inferInstance
    let _ : CompletelyRegularSpace ScottArensSquare := inferInstance
    exact ScottArensSquare.not_functionallyHausdorffSpace inferInstance

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerScottArens hCH) :=
  MillerAttach.biconnectedSpace

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerScottArens hCH) :=
  MillerAttach.not_hasDispersionPoint

theorem not_stronglyConnectedSpace (hCH : continuum.{0} = aleph 1) :
    ¬StronglyConnectedSpace (MillerScottArens hCH) :=
  MillerAttach.not_stronglyConnectedSpace

theorem countablyMetacompactSpace (hCH : continuum.{0} = aleph 1) :
    CountablyMetacompactSpace (MillerScottArens hCH) :=
  let _ : CountablyMetacompactSpace ScottArensSquare := countablyMetacompactSpace_of_countable_t1
  MillerAttach.countablyMetacompactSpace

end MillerScottArens

/-- Row 9 (`T₂ ∧ ¬Urysohn ∧ ¬SC ∧ CM` under CH): Miller attachment of the Arens square. -/
abbrev MillerArensSquare (hCH : continuum.{0} = aleph 1) : Type :=
  MillerAttach hCH ArensSquare

namespace MillerArensSquare

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty (MillerArensSquare hCH) :=
  inferInstance

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial (MillerArensSquare hCH) :=
  MillerAttach.nontrivial

theorem t2Space (hCH : continuum.{0} = aleph 1) : T2Space (MillerArensSquare hCH) :=
  MillerAttach.t2Space

theorem not_t25Space (hCH : continuum.{0} = aleph 1) : ¬T25Space (MillerArensSquare hCH) :=
  MillerAttach.not_t25Space ArensSquare.not_t25Space

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerArensSquare hCH) :=
  MillerAttach.biconnectedSpace

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerArensSquare hCH) :=
  MillerAttach.not_hasDispersionPoint

theorem not_stronglyConnectedSpace (hCH : continuum.{0} = aleph 1) :
    ¬StronglyConnectedSpace (MillerArensSquare hCH) :=
  MillerAttach.not_stronglyConnectedSpace

theorem countablyMetacompactSpace (hCH : continuum.{0} = aleph 1) :
    CountablyMetacompactSpace (MillerArensSquare hCH) :=
  let _ : CountablyMetacompactSpace ArensSquare := countablyMetacompactSpace_of_countable_t1
  MillerAttach.countablyMetacompactSpace

end MillerArensSquare

end TopologyByExample.S2MillerRefinements

end
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.MillerCorkscrewAttachments
section _Consolidated_003

/-!
# Rational Bernstein–Niemytzki corkscrews and Miller attachments (Rows 5 and 6)

Restricting the Niemytzki plane to the subspace `RatNiemytzki` consisting of the full real
`x`-axis together with all rational points `(q₁, q₂) ∈ ℚ × ℚ` with `q₂ > 0` yields a separable,
completely regular, Hausdorff, countably metacompact space whose upper half-plane is countable
and dense. Applying the alternating Bernstein double-Jones gluing along the same Bernstein
partition `H = axis '' bernstein` and `K = axis '' bernsteinᶜ` from `BernsteinNiemytzkiCorkscrew`
produces two **separable, totally disconnected, regular, countably metacompact** spaces:

* `RatNiemytzkiCorkscrew`: regular, non-functionally-Hausdorff;
* `DeletedRatNiemytzkiCorkscrew`: regular, functionally Hausdorff, non-completely-regular.

Attaching them via `MillerAttach hCH` clears under CH:

* **Row 5** (`MillerDeletedRatNiemytzki`): regular, functionally Hausdorff, not completely regular,
  biconnected, dispersion-free, totally path disconnected, countably metacompact;
* **Row 6** (`MillerRatNiemytzki`): regular, not functionally Hausdorff, not strongly connected,
  biconnected, dispersion-free, totally path disconnected, countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.S2MillerRefinements

/-! ### The rational-upper-half-plane Niemytzki subspace -/

/-- The subset of the Niemytzki plane consisting of the full `x`-axis and all rational points in
the open upper half-plane. -/
def ratNiemytzkiSet : Set Niemytzki :=
  {p : Niemytzki | p.toPlane.2 = 0 ∨ ∃ q₁ q₂ : ℚ, p.toPlane.1 = q₁ ∧ p.toPlane.2 = q₂}

/-- The rational-upper-half-plane Niemytzki subspace. -/
abbrev RatNiemytzki : Type := ratNiemytzkiSet

namespace RatNiemytzki

/-- Embed a real number `x` as an `x`-axis point of `RatNiemytzki`. -/
def axisPt (x : ℝ) : RatNiemytzki :=
  ⟨Niemytzki.axisPt x, Or.inl (by simp [Niemytzki.toPlane_axisPt])⟩

instance : Nonempty RatNiemytzki := ⟨axisPt 0⟩

@[simp]
theorem toPlane_axisPt (x : ℝ) : (axisPt x).val.toPlane = (x, 0) :=
  Niemytzki.toPlane_axisPt x

/-- Embed a rational pair `(q₁, q₂)` with `0 < q₂` into `RatNiemytzki`. -/
def ratPt (q₁ q₂ : ℚ) (hq : (0 : ℚ) < q₂) : RatNiemytzki :=
  ⟨Niemytzki.ofPlane ((q₁ : ℝ), (q₂ : ℝ)), Or.inr ⟨q₁, q₂, by
    have hq' : (0 : ℝ) ≤ (q₂ : ℝ) := by exact_mod_cast hq.le
    rw [Niemytzki.toPlane_ofPlane (q := ((q₁ : ℝ), (q₂ : ℝ))) hq']
    exact ⟨rfl, rfl⟩⟩⟩

theorem toPlane_ratPt (q₁ q₂ : ℚ) (hq : (0 : ℚ) < q₂) :
    (ratPt q₁ q₂ hq).val.toPlane = ((q₁ : ℝ), (q₂ : ℝ)) := by
  have hq' : (0 : ℝ) ≤ (q₂ : ℝ) := by exact_mod_cast hq.le
  exact Niemytzki.toPlane_ofPlane (q := ((q₁ : ℝ), (q₂ : ℝ))) hq'

theorem axisPt_injective : Function.Injective axisPt := fun _ _ h ↦
  BernsteinNiemytzkiCorkscrew.axisPt_injective (congrArg Subtype.val h)

theorem isClosed_axisPt_image (A : Set ℝ) : IsClosed (axisPt '' A) := by
  have heq : axisPt '' A = Subtype.val ⁻¹' (Niemytzki.axisPt '' A) := by
    ext ⟨p, hp⟩
    simp only [mem_image, mem_preimage, axisPt]
    constructor
    · rintro ⟨x, hx, h⟩
      exact ⟨x, hx, congrArg Subtype.val h⟩
    · rintro ⟨x, hx, h⟩
      exact ⟨x, hx, Subtype.ext h⟩
  rw [heq]
  exact (BernsteinNiemytzkiCorkscrew.isClosed_axisPt_image A).preimage continuous_subtypeVal

/-- The countable set of upper rational points in `RatNiemytzki`. -/
def upperRat : Set RatNiemytzki :=
  {p : RatNiemytzki | 0 < p.val.toPlane.2}

theorem countable_upperRat : upperRat.Countable := by
  let f : upperRat → ℚ × ℚ := fun p ↦ by
    classical
    have hex : ∃ q₁ q₂ : ℚ, p.val.val.toPlane.1 = q₁ ∧ p.val.val.toPlane.2 = q₂ :=
      p.val.property.resolve_left (ne_of_gt p.property)
    exact (hex.choose, hex.choose_spec.choose)
  have hf : Function.Injective f := by
    intro a b hab
    classical
    have ha : ∃ q₁ q₂ : ℚ, a.val.val.toPlane.1 = q₁ ∧ a.val.val.toPlane.2 = q₂ :=
      a.val.property.resolve_left (ne_of_gt a.property)
    have hb : ∃ q₁ q₂ : ℚ, b.val.val.toPlane.1 = q₁ ∧ b.val.val.toPlane.2 = q₂ :=
      b.val.property.resolve_left (ne_of_gt b.property)
    have h1 : ha.choose = hb.choose := congrArg Prod.fst hab
    have h2 : ha.choose_spec.choose = hb.choose_spec.choose := congrArg Prod.snd hab
    apply Subtype.ext
    apply Subtype.ext
    apply Niemytzki.toPlane_injective
    apply Prod.ext
    · rw [ha.choose_spec.choose_spec.1, hb.choose_spec.choose_spec.1, h1]
    · rw [ha.choose_spec.choose_spec.2, hb.choose_spec.choose_spec.2, h2]
  have : Countable upperRat := Function.Injective.countable hf
  exact Set.to_countable upperRat

theorem dense_upperRat : Dense upperRat := by
  refine dense_iff_inter_open.mpr fun U hU ⟨p, hpU⟩ ↦ ?_
  obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp hU
  have hpV : p.val ∈ V := by
    have : p ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ hpU
    exact this
  by_cases h0 : p.val.toPlane.2 = 0
  · obtain ⟨x, hx⟩ : ∃ x, p.val = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt h0⟩
    rw [hx] at hpV
    obtain ⟨r, hr, hrsub⟩ := (Niemytzki.hasBasis_nhds_axisPt x).mem_iff.mp (hVo.mem_nhds hpV)
    obtain ⟨q₂, hq₂0, hq₂r⟩ := exists_rat_btwn (show (0 : ℝ) < r by exact hr)
    have hq₂pos : (0 : ℚ) < q₂ := by exact_mod_cast hq₂0
    let δ : ℝ := min 1 ((q₂ : ℝ) * r / 2)
    have hδ : 0 < δ := lt_min zero_lt_one (by positivity)
    obtain ⟨q₁, hq₁lo, hq₁hi⟩ := exists_rat_btwn (show x - δ < x + δ by linarith)
    have hdisc : (ratPt q₁ q₂ hq₂pos).val ∈ Niemytzki.disc x r := by
      change ((ratPt q₁ q₂ hq₂pos).val.toPlane.1 - x) ^ 2 +
        (ratPt q₁ q₂ hq₂pos).val.toPlane.2 ^ 2 < 2 * r * (ratPt q₁ q₂ hq₂pos).val.toPlane.2
      rw [toPlane_ratPt]
      have habs : |(q₁ : ℝ) - x| < δ := abs_lt.mpr ⟨by linarith, by linarith⟩
      have habs1 : |(q₁ : ℝ) - x| ≤ 1 := habs.le.trans (min_le_left _ _)
      have habs2 : |(q₁ : ℝ) - x| < (q₂ : ℝ) * r / 2 := habs.trans_le (min_le_right _ _)
      have hsq : ((q₁ : ℝ) - x) ^ 2 < (q₂ : ℝ) * r := by
        rw [← sq_abs]
        have hnn : 0 ≤ |(q₁ : ℝ) - x| := abs_nonneg _
        nlinarith [mul_le_mul_of_nonneg_left habs1 hnn]
      nlinarith
    have hmemU : ratPt q₁ q₂ hq₂pos ∈ U := (Set.ext_iff.mp hVeq _).mp (hrsub (Or.inr hdisc))
    have hmemRat : ratPt q₁ q₂ hq₂pos ∈ upperRat := by
      change 0 < (ratPt q₁ q₂ hq₂pos).val.toPlane.2
      rw [toPlane_ratPt]
      exact hq₂0
    exact ⟨ratPt q₁ q₂ hq₂pos, hmemU, hmemRat⟩
  · have hpos : 0 < p.val.toPlane.2 := lt_of_le_of_ne p.val.snd_nonneg (Ne.symm h0)
    have hmemRat : p ∈ upperRat := hpos
    exact ⟨p, hpU, hmemRat⟩

instance instSeparableSpace : SeparableSpace RatNiemytzki :=
  ⟨⟨upperRat, countable_upperRat, dense_upperRat⟩⟩

/-- `RatNiemytzki` is countably metacompact: its `x`-axis is closed and discrete, and its
complement `upperRat` is countable. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace RatNiemytzki := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hUne
  · exfalso
    have h := hU ▸ mem_univ (axisPt 0)
    simp at h
  obtain ⟨u, hu⟩ := hUc.exists_eq_range hUne
  have hu_mem (n : ℕ) : u n ∈ U := hu ▸ mem_range_self n
  have hu_open (n : ℕ) : IsOpen (u n) := hUo _ (hu_mem n)
  let A : Set RatNiemytzki := {p | p.val.toPlane.2 = 0}
  have hA_cl : IsClosed A := by
    have heq : A = Subtype.val ⁻¹' Niemytzki.axis := by ext p; rfl
    rw [heq]
    exact Niemytzki.isClosed_axis.preimage continuous_subtypeVal
  have hAx_open (x : ℝ) :
      ∃ W : Set RatNiemytzki, IsOpen W ∧ axisPt x ∈ W ∧ W ∩ A = {axisPt x} := by
    let W : Set RatNiemytzki := Subtype.val ⁻¹' (insert (Niemytzki.axisPt x) (Niemytzki.disc x 1))
    have hWo : IsOpen W :=
      (Niemytzki.isOpen_insert_disc x one_pos).preimage continuous_subtypeVal
    refine ⟨W, hWo, Or.inl rfl, ?_⟩
    ext p
    simp only [mem_inter_iff, mem_preimage, mem_insert_iff, mem_singleton_iff, W, A]
    constructor
    · rintro ⟨h1 | h2, hp0⟩
      · exact Subtype.ext h1
      · exact (Niemytzki.notMem_disc_of_mem_axis hp0 h2).elim
    · rintro rfl
      exact ⟨Or.inl rfl, by simp [toPlane_axisPt]⟩
  -- For each `x : ℝ`, pick the first `n` with `axisPt x ∈ u n`.
  have hfirst (x : ℝ) : ∃ n : ℕ, axisPt x ∈ u n := by
    obtain ⟨s, hsU, hxs⟩ := mem_sUnion.mp (hU ▸ mem_univ (axisPt x))
    rw [hu] at hsU
    obtain ⟨n, rfl⟩ := hsU
    exact ⟨n, hxs⟩
  let idx (x : ℝ) : ℕ := Nat.find (hfirst x)
  have hidx_mem (x : ℝ) : axisPt x ∈ u (idx x) := Nat.find_spec (hfirst x)
  let slab (n : ℕ) : Set RatNiemytzki :=
    {p | p.val.toPlane.2 < 1 / ((n : ℝ) + 1)}
  have hslab_open (n : ℕ) : IsOpen (slab n) :=
    isOpen_Iio.preimage
      ((continuous_snd.comp Niemytzki.continuous_toPlane).comp continuous_subtypeVal)
  let G (n : ℕ) : Set RatNiemytzki :=
    ⋃ (x : ℝ) (_ : idx x = n), (u n ∩ (hAx_open x).choose) ∩ slab n
  have hGo (n : ℕ) : IsOpen (G n) :=
    isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦
      ((hu_open n).inter (hAx_open x).choose_spec.1).inter (hslab_open n)
  have hGsub (n : ℕ) : G n ⊆ u n :=
    iUnion₂_subset fun _ _ ↦ inter_subset_left.trans inter_subset_left
  -- Cover `upperRat` (open, countable, T₁) using `countablyMetacompactSpace_of_countable_t1`.
  have hupper_open : IsOpen upperRat := by
    have heq : upperRat = Subtype.val ⁻¹' Niemytzki.axisᶜ := by
      ext p
      change 0 < p.val.toPlane.2 ↔ p.val.toPlane.2 ≠ 0
      exact ⟨ne_of_gt, fun h ↦ lt_of_le_of_ne p.val.snd_nonneg (Ne.symm h)⟩
    rw [heq]
    exact Niemytzki.isClosed_axis.isOpen_compl.preimage continuous_subtypeVal
  have : Countable upperRat := countable_upperRat.to_subtype
  have : CountablyMetacompactSpace upperRat := countablyMetacompactSpace_of_countable_t1
  obtain ⟨V, hVo, hVcov, hVfin, hVref⟩ :=
    CountablyMetacompactSpace.pointFinite_refinement
      ((fun s ↦ (Subtype.val : upperRat → RatNiemytzki) ⁻¹' s) '' U) (hUc.image _)
      (by rintro _ ⟨s, hs, rfl⟩; exact (hUo s hs).preimage continuous_subtypeVal)
      (eq_univ_of_forall fun p ↦ by
        obtain ⟨s, hs, hp⟩ := mem_sUnion.mp (hU ▸ mem_univ p.val)
        exact mem_sUnion.mpr ⟨Subtype.val ⁻¹' s, mem_image_of_mem _ hs, hp⟩)
  let ℱ : Set (Set RatNiemytzki) :=
    range G ∪ (fun v ↦ (Subtype.val : upperRat → RatNiemytzki) '' v) '' V
  refine ⟨ℱ, ?_, ?_, ?_, ?_⟩
  · rintro s (⟨n, rfl⟩ | ⟨v, hv, rfl⟩)
    · exact hGo n
    · exact hupper_open.isOpenEmbedding_subtypeVal.isOpenMap v (hVo v hv)
  · apply eq_univ_of_forall
    intro p
    by_cases h0 : p.val.toPlane.2 = 0
    · obtain ⟨x, hx⟩ : ∃ x, p.val = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt h0⟩
      have hpeq : p = axisPt x := Subtype.ext hx
      rw [hpeq]
      refine mem_sUnion.mpr ⟨G (idx x), Or.inl (mem_range_self _),
        mem_iUnion₂.mpr ⟨x, rfl, ⟨hidx_mem x, (hAx_open x).choose_spec.2.1⟩, ?_⟩⟩
      change (axisPt x).val.toPlane.2 < 1 / ((idx x : ℝ) + 1)
      rw [toPlane_axisPt]
      positivity
    · have hpup : p ∈ upperRat := lt_of_le_of_ne p.val.snd_nonneg (Ne.symm h0)
      obtain ⟨v, hvV, hpv⟩ := mem_sUnion.mp (hVcov ▸ mem_univ (⟨p, hpup⟩ : upperRat))
      exact mem_sUnion.mpr ⟨Subtype.val '' v, Or.inr ⟨v, hvV, rfl⟩, ⟨⟨p, hpup⟩, hpv, rfl⟩⟩
  · intro p
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    by_cases h0 : p.val.toPlane.2 = 0
    · obtain ⟨x, hx⟩ : ∃ x, p.val = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt h0⟩
      have hpeq : p = axisPt x := Subtype.ext hx
      rw [hpeq]
      have hsub : Subtype.val '' {s : ℱ | axisPt x ∈ (s : Set RatNiemytzki)} ⊆ {G (idx x)} := by
        rintro _ ⟨⟨s, hsF⟩, hxs, rfl⟩
        change axisPt x ∈ s at hxs
        rcases hsF with ⟨n, rfl⟩ | ⟨v, -, rfl⟩
        · obtain ⟨y, rfl, ⟨-, hyW⟩, -⟩ := mem_iUnion₂.mp hxs
          have hy_eq : axisPt x = axisPt y := by
            have hmem : axisPt x ∈ (hAx_open y).choose ∩ A :=
              ⟨hyW, by simp [A, toPlane_axisPt]⟩
            rw [(hAx_open y).choose_spec.2.2] at hmem
            exact hmem
          have hxy : x = y := axisPt_injective hy_eq
          rw [hxy]
          rfl
        · rcases hxs with ⟨q, -, hq⟩
          have hq0 : q.val.val.toPlane.2 = 0 := by
            rw [hq, toPlane_axisPt]
          exact (ne_of_gt q.property hq0).elim
      exact (Set.finite_singleton _).subset hsub
    · have hpup : p ∈ upperRat := lt_of_le_of_ne p.val.snd_nonneg (Ne.symm h0)
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt (show 0 < p.val.toPlane.2 from hpup)
      have hsub : Subtype.val '' {s : ℱ | p ∈ (s : Set RatNiemytzki)} ⊆
          (G '' (Finset.range N : Set ℕ)) ∪
            (fun v : V ↦ (Subtype.val : upperRat → RatNiemytzki) '' (v : Set upperRat)) ''
              {v : V | (⟨p, hpup⟩ : upperRat) ∈ (v : Set upperRat)} := by
        rintro _ ⟨⟨s, hsF⟩, hps, rfl⟩
        rcases hsF with ⟨n, rfl⟩ | ⟨v, hvV, rfl⟩
        · left
          obtain ⟨x, -, -, hpslab⟩ := mem_iUnion₂.mp hps
          refine ⟨n, Finset.mem_range.mpr ?_, rfl⟩
          by_contra hge
          have hle : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by
            apply one_div_le_one_div_of_le (by positivity)
            have : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast not_lt.mp hge
            linarith
          have hlt : p.val.toPlane.2 < 1 / ((n : ℝ) + 1) := hpslab
          linarith
        · right
          obtain ⟨q, hqv, hqp⟩ := hps
          have hqeq : q = ⟨p, hpup⟩ := Subtype.ext hqp
          exact ⟨⟨v, hvV⟩, hqeq ▸ hqv, rfl⟩
      exact (((Finset.finite_toSet _).image G).union ((hVfin ⟨p, hpup⟩).image _)).subset hsub
  · rintro s (⟨n, rfl⟩ | ⟨v, hvV, rfl⟩)
    · exact ⟨u n, hu_mem n, hGsub n⟩
    · obtain ⟨_, ⟨u₀, hu₀, rfl⟩, hvu⟩ := hVref v hvV
      exact ⟨u₀, hu₀, image_subset_iff.mpr hvu⟩

/-- Rational-upper-half-plane Niemytzki Baire propagation: exact analogue of
`BernsteinNiemytzkiCorkscrew.exists_dense_open_iInter_le` on `RatNiemytzki`. -/
theorem exists_dense_open_iInter_le (g : C(RatNiemytzki, ℝ)) (a : ℝ) {S : Set ℝ} (hS : Dense S)
    (hSa : ∀ x ∈ S, g (axisPt x) ≤ a) :
    ∃ U : ℕ → Set ℝ, (∀ k, IsOpen (U k) ∧ Dense (U k)) ∧
      (⋂ k, U k) ⊆ {x : ℝ | g (axisPt x) ≤ a} := by
  let E (m k : ℕ) : Set ℝ :=
    {x : ℝ | ∀ p : RatNiemytzki, p.val ∈ Niemytzki.disc x (1 / ((k : ℝ) + 1)) →
      a + 1 / ((m : ℝ) + 1) < g p}
  have hcover : ∀ x : ℝ, a < g (axisPt x) → ∃ m k, x ∈ E m k := by
    intro x hx
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.mpr hx)
    have hga : a + 1 / ((m : ℝ) + 1) < g (axisPt x) := by linarith
    have hopen : IsOpen (g ⁻¹' Ioi (a + 1 / ((m : ℝ) + 1))) := isOpen_Ioi.preimage g.continuous
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp hopen
    have hxV : Niemytzki.axisPt x ∈ V := by
      have : axisPt x ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ hga
      exact this
    obtain ⟨r, hr, hrsub⟩ := (Niemytzki.hasBasis_nhds_axisPt x).mem_iff.mp (hVo.mem_nhds hxV)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr
    refine ⟨m, k, fun p hp ↦ ?_⟩
    have hpV : p.val ∈ V := hrsub (Or.inr (Niemytzki.disc_mono hk.le hp))
    exact (Set.ext_iff.mp hVeq p).mp hpV
  have hdense (m k : ℕ) : Dense (closure (E m k))ᶜ := by
    rw [← interior_eq_empty_iff_dense_compl]
    apply eq_empty_of_forall_notMem
    intro x₀ hx₀
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior x₀ hx₀
    let u := x₀ - ε
    let v := x₀ + ε
    have huv_sub : Ioo u v ⊆ closure (E m k) := by
      intro x hx
      refine interior_subset (hball ?_)
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      exact ⟨by linarith [hx.1, show u = x₀ - ε from rfl],
        by linarith [hx.2, show v = x₀ + ε from rfl]⟩
    let u' := (2 * u + v) / 3
    let v' := (u + 2 * v) / 3
    have hu_lt : u < u' := by dsimp only [u', u, v]; linarith
    have hv_lt : v' < v := by dsimp only [v', u, v]; linarith
    have hu'v' : u' < v' := by dsimp only [u', v', u, v]; linarith
    let r : ℝ := 1 / ((k : ℝ) + 1)
    have hr : 0 < r := by dsimp only [r]; positivity
    have hstrip : ∀ p : RatNiemytzki, p.val.toPlane.1 ∈ Ioo u' v' →
        0 < p.val.toPlane.2 → p.val.toPlane.2 < r → a + 1 / ((m : ℝ) + 1) < g p := by
      intro p hpx hpy0 hpyr
      have hpx_uv : p.val.toPlane.1 ∈ Ioo u v :=
        ⟨hu_lt.trans hpx.1, hpx.2.trans hv_lt⟩
      let δ := min (min (p.val.toPlane.1 - u) (v - p.val.toPlane.1))
        (min 1 (r * p.val.toPlane.2 / 2))
      have hδ : 0 < δ := lt_min (lt_min (sub_pos.mpr hpx_uv.1) (sub_pos.mpr hpx_uv.2))
        (lt_min zero_lt_one (by positivity))
      obtain ⟨x, hxE, hxd⟩ := Metric.mem_closure_iff.mp (huv_sub hpx_uv) δ hδ
      rw [Real.dist_eq] at hxd
      have habs1 : |p.val.toPlane.1 - x| ≤ 1 :=
        hxd.le.trans ((min_le_right _ _).trans (min_le_left _ _))
      have habs2 : |p.val.toPlane.1 - x| < r * p.val.toPlane.2 / 2 :=
        hxd.trans_le ((min_le_right _ _).trans (min_le_right _ _))
      have hsq : (p.val.toPlane.1 - x) ^ 2 < r * p.val.toPlane.2 := by
        rw [← sq_abs]
        have hnn : 0 ≤ |p.val.toPlane.1 - x| := abs_nonneg _
        nlinarith [mul_le_mul_of_nonneg_left habs1 hnn]
      have hdisc : p.val ∈ Niemytzki.disc x r := by
        change (p.val.toPlane.1 - x) ^ 2 + p.val.toPlane.2 ^ 2 < 2 * r * p.val.toPlane.2
        nlinarith
      exact hxE p hdisc
    obtain ⟨s, hsI, hsS⟩ := hS.inter_open_nonempty (Ioo u' v') isOpen_Ioo
      ⟨(u' + v') / 2, by linarith, by linarith⟩
    have hgs : g (axisPt s) < a + 1 / ((m : ℝ) + 1) := by
      have : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
      linarith [hSa s hsS]
    have hopen : IsOpen (g ⁻¹' Iio (a + 1 / ((m : ℝ) + 1))) := isOpen_Iio.preimage g.continuous
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp hopen
    have hsV : Niemytzki.axisPt s ∈ V := by
      have : axisPt s ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ hgs
      exact this
    obtain ⟨ρ, hρ, hρsub⟩ := (Niemytzki.hasBasis_nhds_axisPt s).mem_iff.mp (hVo.mem_nhds hsV)
    obtain ⟨q₂, hq₂0, hq₂t⟩ := exists_rat_btwn (show (0 : ℝ) < min (r / 2) ρ by
      exact lt_min (half_pos hr) hρ)
    have hq₂pos : (0 : ℚ) < q₂ := by exact_mod_cast hq₂0
    have hq₂r : (q₂ : ℝ) < r := hq₂t.trans_le ((min_le_left _ _).trans (half_le_self hr.le))
    have hq₂ρ : (q₂ : ℝ) < ρ := hq₂t.trans_le (min_le_right _ _)
    let η : ℝ := min (min (s - u') (v' - s)) (min 1 ((q₂ : ℝ) * ρ / 2))
    have hη : 0 < η := lt_min (lt_min (sub_pos.mpr hsI.1) (sub_pos.mpr hsI.2))
      (lt_min zero_lt_one (by positivity))
    obtain ⟨q₁, hq₁lo, hq₁hi⟩ := exists_rat_btwn (show s - η < s + η by linarith)
    let p : RatNiemytzki := ratPt q₁ q₂ hq₂pos
    have hq₁_uv : (q₁ : ℝ) ∈ Ioo u' v' := by
      have h1 : η ≤ s - u' := (min_le_left _ _).trans (min_le_left _ _)
      have h2 : η ≤ v' - s := (min_le_left _ _).trans (min_le_right _ _)
      exact ⟨by linarith, by linarith⟩
    have hgt : a + 1 / ((m : ℝ) + 1) < g p := by
      apply hstrip p
      · simpa [p, toPlane_ratPt] using hq₁_uv
      · simpa [p, toPlane_ratPt] using hq₂0
      · simpa [p, toPlane_ratPt] using hq₂r
    have hdisc : p.val ∈ Niemytzki.disc s ρ := by
      change (p.val.toPlane.1 - s) ^ 2 + p.val.toPlane.2 ^ 2 < 2 * ρ * p.val.toPlane.2
      rw [toPlane_ratPt]
      have habs : |(q₁ : ℝ) - s| < η := abs_lt.mpr ⟨by linarith, by linarith⟩
      have habs1 : |(q₁ : ℝ) - s| ≤ 1 := habs.le.trans ((min_le_right _ _).trans (min_le_left _ _))
      have habs2 : |(q₁ : ℝ) - s| < (q₂ : ℝ) * ρ / 2 :=
        habs.trans_le ((min_le_right _ _).trans (min_le_right _ _))
      have hsq : ((q₁ : ℝ) - s) ^ 2 < (q₂ : ℝ) * ρ := by
        rw [← sq_abs]
        have hnn : 0 ≤ |(q₁ : ℝ) - s| := abs_nonneg _
        nlinarith [mul_le_mul_of_nonneg_left habs1 hnn]
      nlinarith
    have hlt : g p < a + 1 / ((m : ℝ) + 1) := (Set.ext_iff.mp hVeq p).mp (hρsub (Or.inr hdisc))
    linarith
  refine ⟨fun n ↦ (closure (E (Nat.unpair n).1 (Nat.unpair n).2))ᶜ,
    fun n ↦ ⟨isClosed_closure.isOpen_compl, hdense _ _⟩, fun x hx ↦ ?_⟩
  by_contra hlt
  have hgt : a < g (axisPt x) := not_le.mp hlt
  obtain ⟨m, k, hmk⟩ := hcover x hgt
  have hmem := mem_iInter.mp hx (Nat.pair m k)
  rw [Nat.unpair_pair] at hmem
  exact hmem (subset_closure hmk)

end RatNiemytzki

/-! ### The rational Bernstein–Niemytzki corkscrew and its deleted variant -/

/-- Alternating Bernstein gluing data on `RatNiemytzki`. -/
def ratNiemytzkiGluing : DoubleJones.Data RatNiemytzki where
  H := RatNiemytzki.axisPt '' BernsteinNiemytzkiCorkscrew.bernstein
  K := RatNiemytzki.axisPt '' BernsteinNiemytzkiCorkscrew.bernsteinᶜ
  closedH := RatNiemytzki.isClosed_axisPt_image BernsteinNiemytzkiCorkscrew.bernstein
  closedK := RatNiemytzki.isClosed_axisPt_image BernsteinNiemytzkiCorkscrew.bernsteinᶜ
  disjoint := disjoint_left.mpr fun _ ⟨_, hx, hpx⟩ ⟨_, hy, hpy⟩ ↦
    hy (RatNiemytzki.axisPt_injective (hpy.trans hpx.symm) ▸ hx)

/-- The rational Bernstein–Niemytzki corkscrew (both ideal ends): separable, totally disconnected,
regular, countably metacompact, and not functionally Hausdorff. -/
abbrev RatNiemytzkiCorkscrew : Type := DoubleJones.Space ratNiemytzkiGluing

/-- The deleted rational Bernstein–Niemytzki corkscrew (lower ideal end removed): separable,
totally disconnected, regular, functionally Hausdorff, countably metacompact, and not completely
regular. -/
abbrev DeletedRatNiemytzkiCorkscrew : Type :=
  DoubleJones.Data.DeletedSpace ratNiemytzkiGluing

namespace RatNiemytzkiCorkscrew

private theorem ideal_values_le (f : C(RatNiemytzkiCorkscrew, ℝ)) : f .pos ≤ f .neg := by
  by_contra hlt
  have hgt : f .neg < f .pos := not_le.mp hlt
  let c : ℝ := (f .neg + f .pos) / 2
  have hneg : f .neg < c := by dsimp only [c]; linarith
  have hpos : c < f .pos := by dsimp only [c]; linarith
  obtain ⟨N₁, hN₁⟩ := (ratNiemytzkiGluing.isOpen_iff.mp (isOpen_Iio.preimage f.continuous)).2.1 hneg
  obtain ⟨N₂, hN₂⟩ := (ratNiemytzkiGluing.isOpen_iff.mp (isOpen_Ioi.preimage f.continuous)).2.2 hpos
  have hind : ∀ k : ℕ, ∃ U : ℕ → Set ℝ, (∀ j, IsOpen (U j) ∧ Dense (U j)) ∧
      (⋂ j, U j) ⊆ {x : ℝ | f (ratNiemytzkiGluing.chart (N₁ + k) (RatNiemytzki.axisPt x)) ≤ c} := by
    intro k
    induction k with
    | zero =>
      refine ⟨fun _ ↦ Set.univ, fun _ ↦ ⟨isOpen_univ, dense_univ⟩, fun x _ ↦ ?_⟩
      simpa using (hN₁ N₁ le_rfl (RatNiemytzki.axisPt x)).le
    | succ k ih =>
      obtain ⟨U, hU, hUsub⟩ := ih
      let g : C(RatNiemytzki, ℝ) :=
        ⟨fun p ↦ f (ratNiemytzkiGluing.chart (N₁ + ((k + 1 : ℕ) : ℤ)) p),
          f.continuous.comp (ratNiemytzkiGluing.continuous_chart _)⟩
      have hsucc : N₁ + ((k + 1 : ℕ) : ℤ) = (N₁ + k) + 1 := by omega
      by_cases hp : (N₁ + (k : ℤ)) % 2 = 0
      · refine RatNiemytzki.exists_dense_open_iInter_le g c
          (BernsteinNiemytzkiCorkscrew.dense_inter_bernstein hU) fun x ⟨hxU, hxB⟩ ↦ ?_
        change f (ratNiemytzkiGluing.chart (N₁ + ((k + 1 : ℕ) : ℤ)) (RatNiemytzki.axisPt x)) ≤ c
        rw [hsucc, ← ratNiemytzkiGluing.chart_add_one_of_even hp ⟨x, hxB, rfl⟩]
        exact hUsub hxU
      · refine RatNiemytzki.exists_dense_open_iInter_le g c
          (BernsteinNiemytzkiCorkscrew.dense_inter_compl_bernstein hU) fun x ⟨hxU, hxB⟩ ↦ ?_
        change f (ratNiemytzkiGluing.chart (N₁ + ((k + 1 : ℕ) : ℤ)) (RatNiemytzki.axisPt x)) ≤ c
        rw [hsucc, ← ratNiemytzkiGluing.chart_add_one_of_odd hp ⟨x, hxB, rfl⟩]
        exact hUsub hxU
  let k : ℕ := Int.toNat (N₂ - N₁)
  have hk : N₂ ≤ N₁ + k := by omega
  obtain ⟨U, hU, hUsub⟩ := hind k
  obtain ⟨x, hxU, -⟩ := (BernsteinNiemytzkiCorkscrew.dense_inter_bernstein hU).nonempty
  have hle : f (ratNiemytzkiGluing.chart (N₁ + k) (RatNiemytzki.axisPt x)) ≤ c := hUsub hxU
  have hgt2 : c < f (ratNiemytzkiGluing.chart (N₁ + k) (RatNiemytzki.axisPt x)) := hN₂ _ hk _
  linarith

/-- Every continuous real-valued function takes the same value at both ideal ends. -/
theorem ideal_values_eq (f : C(RatNiemytzkiCorkscrew, ℝ)) : f .neg = f .pos := by
  have h1 := ideal_values_le f
  have h2 := ideal_values_le ⟨fun x ↦ -f x, f.continuous.neg⟩
  change -f .pos ≤ -f .neg at h2
  linarith

/-- Every continuous `[0, 1]`-valued function takes the same value at both ideal ends. -/
theorem ideal_values_eq_unitInterval (f : C(RatNiemytzkiCorkscrew, unitInterval)) :
    f .neg = f .pos :=
  Subtype.ext (ideal_values_eq ⟨fun x ↦ (f x : ℝ), continuous_subtypeVal.comp f.continuous⟩)

/-- `RatNiemytzkiCorkscrew` is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace RatNiemytzkiCorkscrew := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h .neg .pos (by intro h; cases h)
  exact hf (ideal_values_eq f)

/-- `RatNiemytzkiCorkscrew` is separable: the images of `upperRat` across all integer levels form
a countable dense set. -/
theorem dense_upperRat_union :
    Dense (⋃ n : ℤ, ratNiemytzkiGluing.chart n '' RatNiemytzki.upperRat) := by
  refine dense_iff_inter_open.mpr fun U hU ⟨w, hwU⟩ ↦ ?_
  cases w with
  | point k p =>
    obtain ⟨r, hr⟩ := ratNiemytzkiGluing.surjective_quotient (.point k p)
    cases r with
    | neg => cases hr
    | pos => cases hr
    | layer j q =>
      have hpre : IsOpen (ratNiemytzkiGluing.chart j ⁻¹' U) :=
        hU.preimage (ratNiemytzkiGluing.continuous_chart j)
      have hqU : q ∈ ratNiemytzkiGluing.chart j ⁻¹' U := by
        change ratNiemytzkiGluing.chart j q ∈ U
        have hch : ratNiemytzkiGluing.chart j q = DoubleJones.Space.point k p := hr
        rwa [hch]
      obtain ⟨q', hq'U, hq'Rat⟩ :=
        RatNiemytzki.dense_upperRat.inter_open_nonempty _ hpre ⟨q, hqU⟩
      exact ⟨ratNiemytzkiGluing.chart j q', hq'U, mem_iUnion.mpr ⟨j, q', hq'Rat, rfl⟩⟩
  | neg =>
    obtain ⟨N, hN⟩ := (ratNiemytzkiGluing.isOpen_iff.mp hU).2.1 hwU
    obtain ⟨q, hqRat⟩ := RatNiemytzki.dense_upperRat.nonempty
    exact ⟨ratNiemytzkiGluing.chart N q, hN N le_rfl q, mem_iUnion.mpr ⟨N, q, hqRat, rfl⟩⟩
  | pos =>
    obtain ⟨N, hN⟩ := (ratNiemytzkiGluing.isOpen_iff.mp hU).2.2 hwU
    obtain ⟨q, hqRat⟩ := RatNiemytzki.dense_upperRat.nonempty
    exact ⟨ratNiemytzkiGluing.chart N q, hN N le_rfl q, mem_iUnion.mpr ⟨N, q, hqRat, rfl⟩⟩

/-- `RatNiemytzkiCorkscrew` is separable. -/
instance instSeparableSpace : SeparableSpace RatNiemytzkiCorkscrew :=
  ⟨⟨⋃ n : ℤ, ratNiemytzkiGluing.chart n '' RatNiemytzki.upperRat,
    countable_iUnion fun _ ↦ RatNiemytzki.countable_upperRat.image _,
    dense_upperRat_union⟩⟩

/-- `DeletedRatNiemytzkiCorkscrew` is separable. -/
instance instSeparableSpaceDeleted : SeparableSpace DeletedRatNiemytzkiCorkscrew := by
  let E : Set DeletedRatNiemytzkiCorkscrew :=
    ⋃ n : ℤ, DoubleJones.Data.DeletedSpace.chart ratNiemytzkiGluing n '' RatNiemytzki.upperRat
  have hEc : E.Countable :=
    countable_iUnion fun _ ↦ RatNiemytzki.countable_upperRat.image _
  have hEd : Dense E := by
    refine dense_iff_inter_open.mpr fun U hU ⟨w, hwU⟩ ↦ ?_
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp hU
    have hwV : w.val ∈ V := by
      have : w ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ hwU
      exact this
    obtain ⟨x, hxV, hxE⟩ := dense_upperRat_union.inter_open_nonempty V hVo ⟨w.val, hwV⟩
    obtain ⟨n, q, hqRat, rfl⟩ := mem_iUnion.mp hxE
    refine ⟨DoubleJones.Data.DeletedSpace.chart ratNiemytzkiGluing n q, ?_,
      mem_iUnion.mpr ⟨n, q, hqRat, rfl⟩⟩
    exact (Set.ext_iff.mp hVeq _).mp hxV
  exact ⟨⟨E, hEc, hEd⟩⟩

/-- Continuous height function collapsing the `x`-axis and ideal ends to `0` and taking countable
values on `RatNiemytzkiCorkscrew`. -/
def heightMap : RatNiemytzkiCorkscrew → ℝ
  | .neg => 0
  | .pos => 0
  | .point k p => min p.val.toPlane.2 1 / ((|k| : ℝ) + 1)

theorem heightMap_chart (n : ℤ) (p : RatNiemytzki) :
    heightMap (ratNiemytzkiGluing.chart n p) = min p.val.toPlane.2 1 / ((|n| : ℝ) + 1) := by
  change min p.val.toPlane.2 1 / ((|ratNiemytzkiGluing.slot n p| : ℝ) + 1) = _
  by_cases hpH : p ∈ ratNiemytzkiGluing.H
  · obtain ⟨x, -, rfl⟩ := hpH
    simp
  · by_cases hpK : p ∈ ratNiemytzkiGluing.K
    · obtain ⟨x, -, rfl⟩ := hpK
      simp
    · simp [DoubleJones.Data.slot, hpH, hpK]

theorem continuous_heightMap : Continuous heightMap := by
  refine continuous_def.mpr fun U hU ↦ ratNiemytzkiGluing.isOpen_iff.mpr ⟨fun n ↦ ?_, ?_, ?_⟩
  · have hc : Continuous (fun p : RatNiemytzki ↦ min p.val.toPlane.2 1 / ((|n| : ℝ) + 1)) :=
      (((continuous_snd.comp Niemytzki.continuous_toPlane).comp continuous_subtypeVal).min
        continuous_const).div_const _
    have heq : heightMap ∘ ratNiemytzkiGluing.chart n =
        fun p : RatNiemytzki ↦ min p.val.toPlane.2 1 / ((|n| : ℝ) + 1) :=
      funext (heightMap_chart n)
    change IsOpen ((heightMap ∘ ratNiemytzkiGluing.chart n) ⁻¹' U)
    rw [heq]
    exact hU.preimage hc
  · intro h0
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU 0 h0
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨-((N : ℤ) + 1), fun j hj p ↦ ?_⟩
    change heightMap (ratNiemytzkiGluing.chart j p) ∈ U
    rw [heightMap_chart]
    apply hball
    rw [Metric.mem_ball, Real.dist_eq, sub_zero]
    have hnn : 0 ≤ min p.val.toPlane.2 1 := le_min p.val.snd_nonneg zero_le_one
    have hden : (0 : ℝ) < (|j| : ℝ) + 1 := by positivity
    rw [abs_of_nonneg (div_nonneg hnn hden.le)]
    have hle1 : min p.val.toPlane.2 1 / ((|j| : ℝ) + 1) ≤ 1 / ((|j| : ℝ) + 1) :=
      div_le_div_of_nonneg_right (min_le_right _ _) hden.le
    have hjabs : (N : ℝ) + 1 ≤ (|j| : ℝ) := by
      have : ((N : ℤ) + 1 : ℤ) ≤ |j| := (by omega : ((N : ℤ) + 1 : ℤ) ≤ -j).trans (neg_le_abs j)
      exact_mod_cast this
    have hle2 : 1 / ((|j| : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    exact (hle1.trans hle2).trans_lt hN
  · intro h0
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU 0 h0
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨(N : ℤ) + 1, fun j hj p ↦ ?_⟩
    change heightMap (ratNiemytzkiGluing.chart j p) ∈ U
    rw [heightMap_chart]
    apply hball
    rw [Metric.mem_ball, Real.dist_eq, sub_zero]
    have hnn : 0 ≤ min p.val.toPlane.2 1 := le_min p.val.snd_nonneg zero_le_one
    have hden : (0 : ℝ) < (|j| : ℝ) + 1 := by positivity
    rw [abs_of_nonneg (div_nonneg hnn hden.le)]
    have hle1 : min p.val.toPlane.2 1 / ((|j| : ℝ) + 1) ≤ 1 / ((|j| : ℝ) + 1) :=
      div_le_div_of_nonneg_right (min_le_right _ _) hden.le
    have hjabs : (N : ℝ) + 1 ≤ (|j| : ℝ) := by
      have : ((N : ℤ) + 1 : ℤ) ≤ |j| := hj.trans (le_abs_self j)
      exact_mod_cast this
    have hle2 : 1 / ((|j| : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    exact (hle1.trans hle2).trans_lt hN

theorem countable_range_heightMap : (range heightMap).Countable := by
  have hsub : range heightMap ⊆
      insert (0 : ℝ)
        (⋃ n : ℤ, heightMap '' (ratNiemytzkiGluing.chart n '' RatNiemytzki.upperRat)) := by
    rintro _ ⟨w, rfl⟩
    cases w with
    | neg => exact Or.inl rfl
    | pos => exact Or.inl rfl
    | point k p =>
      by_cases h0 : p.val.toPlane.2 = 0
      · left; simp [heightMap, h0]
      · right
        have hpup : p ∈ RatNiemytzki.upperRat :=
          lt_of_le_of_ne p.val.snd_nonneg (Ne.symm h0)
        have hslot : ratNiemytzkiGluing.chart k p = DoubleJones.Space.point k p := by
          have hnH : p ∉ ratNiemytzkiGluing.H := by
            rintro ⟨x, -, rfl⟩
            exact h0 (by simp [RatNiemytzki.toPlane_axisPt])
          have hnK : p ∉ ratNiemytzkiGluing.K := by
            rintro ⟨x, -, rfl⟩
            exact h0 (by simp [RatNiemytzki.toPlane_axisPt])
          simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hnH, hnK]
        exact mem_iUnion.mpr ⟨k, DoubleJones.Space.point k p, ⟨p, hpup, hslot⟩, rfl⟩
  exact ((countable_iUnion fun _ ↦
    (RatNiemytzki.countable_upperRat.image _).image _).insert 0).mono hsub

private theorem axis_isolated_in_heightZero (k : ℤ) (r : ℝ) :
    ∃ U : Set RatNiemytzkiCorkscrew, IsOpen U ∧
      DoubleJones.Space.point k (RatNiemytzki.axisPt r) ∈ U ∧
      ∀ w ∈ U, heightMap w = 0 → w = DoubleJones.Space.point k (RatNiemytzki.axisPt r) := by
  let U : Set RatNiemytzkiCorkscrew :=
    insert (DoubleJones.Space.point k (RatNiemytzki.axisPt r))
      {w | match w with
        | .point j q => q.val ∈ Niemytzki.disc r 1 ∧
            (j = 2 * k - 1 ∨ j = 2 * k ∨ j = 2 * k + 1)
        | _ => False}
  have hUo : IsOpen U := by
    refine ratNiemytzkiGluing.isOpen_iff.mpr ⟨fun j ↦ ?_, fun h ↦ by cases h with
      | inl h => cases h
      | inr h => exact h.elim, fun h ↦ by cases h with
      | inl h => cases h
      | inr h => exact h.elim⟩
    have hnot_axis_slot : ∀ q : RatNiemytzki, q.val ∈ Niemytzki.disc r 1 →
        ratNiemytzkiGluing.slot j q = j := fun q hqd ↦ by
      have hnH : q ∉ ratNiemytzkiGluing.H := by
        rintro ⟨t, -, rfl⟩
        exact Niemytzki.notMem_disc_of_mem_axis
          (by simp [RatNiemytzki.axisPt, Niemytzki.axis]) hqd
      have hnK : q ∉ ratNiemytzkiGluing.K := by
        rintro ⟨t, -, rfl⟩
        exact Niemytzki.notMem_disc_of_mem_axis
          (by simp [RatNiemytzki.axisPt, Niemytzki.axis]) hqd
      simp [DoubleJones.Data.slot, hnH, hnK]
    have hslot_axis : ratNiemytzkiGluing.slot j (RatNiemytzki.axisPt r) = k →
        j = 2 * k - 1 ∨ j = 2 * k ∨ j = 2 * k + 1 := by
      intro hs
      by_cases hrB : r ∈ BernsteinNiemytzkiCorkscrew.bernstein
      · have hH : RatNiemytzki.axisPt r ∈ ratNiemytzkiGluing.H := ⟨r, hrB, rfl⟩
        simp [DoubleJones.Data.slot, hH] at hs
        omega
      · have hK : RatNiemytzki.axisPt r ∈ ratNiemytzkiGluing.K := ⟨r, hrB, rfl⟩
        have hnH : RatNiemytzki.axisPt r ∉ ratNiemytzkiGluing.H :=
          disjoint_right.mp ratNiemytzkiGluing.disjoint hK
        simp [DoubleJones.Data.slot, hnH, hK] at hs
        omega
    by_cases hj : j = 2 * k - 1 ∨ j = 2 * k ∨ j = 2 * k + 1
    · by_cases hs : ratNiemytzkiGluing.slot j (RatNiemytzki.axisPt r) = k
      · have heq : ratNiemytzkiGluing.chart j ⁻¹' U =
            Subtype.val ⁻¹' (insert (Niemytzki.axisPt r) (Niemytzki.disc r 1)) := by
          ext q
          simp only [mem_preimage, mem_insert_iff, U, DoubleJones.Data.chart]
          constructor
          · rintro (hpt | ⟨hqd, -⟩)
            · obtain ⟨-, rfl⟩ := DoubleJones.Space.point.inj hpt
              exact Or.inl rfl
            · exact Or.inr hqd
          · rintro (hqeq | hqd)
            · left
              have hq : q = RatNiemytzki.axisPt r := Subtype.ext hqeq
              subst hq
              rw [hs]
            · right
              exact ⟨hqd, by rwa [hnot_axis_slot q hqd]⟩
        rw [heq]
        exact (Niemytzki.isOpen_insert_disc r one_pos).preimage continuous_subtypeVal
      · have heq : ratNiemytzkiGluing.chart j ⁻¹' U =
            Subtype.val ⁻¹' Niemytzki.disc r 1 := by
          ext q
          simp only [mem_preimage, mem_insert_iff, U, DoubleJones.Data.chart]
          constructor
          · rintro (hpt | ⟨hqd, -⟩)
            · obtain ⟨hsl, hq⟩ := DoubleJones.Space.point.inj hpt
              subst hq
              exact (hs hsl).elim
            · exact hqd
          · intro hqd
            right
            exact ⟨hqd, by rwa [hnot_axis_slot q hqd]⟩
        rw [heq]
        exact (Niemytzki.isOpen_disc r 1).preimage continuous_subtypeVal
    · have heq : ratNiemytzkiGluing.chart j ⁻¹' U = ∅ := by
        ext q
        simp only [mem_preimage, mem_insert_iff, mem_empty_iff_false, iff_false, U,
          DoubleJones.Data.chart]
        rintro (hpt | ⟨hqd, hslot⟩)
        · obtain ⟨hsl, hq⟩ := DoubleJones.Space.point.inj hpt
          subst hq
          exact hj (hslot_axis hsl)
        · rw [hnot_axis_slot q hqd] at hslot
          exact hj hslot
      rw [heq]
      exact isOpen_empty
  refine ⟨U, hUo, Or.inl rfl, fun w hwU hw0 ↦ ?_⟩
  rcases hwU with rfl | hw
  · rfl
  · cases w with
    | neg => exact hw.elim
    | pos => exact hw.elim
    | point j q =>
      exfalso
      have hpos : 0 < q.val.toPlane.2 := Niemytzki.pos_of_mem_disc hw.1
      have hmin : 0 < min q.val.toPlane.2 1 := lt_min hpos zero_lt_one
      have hden : (0 : ℝ) < (|j| : ℝ) + 1 := by positivity
      exact (div_pos hmin hden).ne' hw0

/-- `RatNiemytzkiCorkscrew` is totally disconnected. -/
instance instTotallyDisconnectedSpace : TotallyDisconnectedSpace RatNiemytzkiCorkscrew := by
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  -- Since `heightMap '' s` is preconnected and countable in `ℝ`, it is a subsingleton.
  have himg_c : (heightMap '' s).Countable :=
    countable_range_heightMap.mono (image_subset_range _ _)
  have himg_sub : (heightMap '' s).Subsingleton :=
    himg_c.isTotallyDisconnected _ subset_rfl
      (hs.image heightMap continuous_heightMap.continuousOn)
  have hconst : ∀ z ∈ s, heightMap z = heightMap x := fun z hz ↦
    himg_sub ⟨z, hz, rfl⟩ ⟨x, hx, rfl⟩
  by_cases hx0 : heightMap x = 0
  · -- Every point of `s` has height `0` (so lies on `{.neg, .pos}` or an `x`-axis).
    have hpt_sub : ∀ (k : ℤ) (p : RatNiemytzki),
        DoubleJones.Space.point k p ∈ s → ∀ z ∈ s, z = DoubleJones.Space.point k p := by
      intro k p hkp z hz
      have hkp0 : heightMap (DoubleJones.Space.point k p) = 0 := (hconst _ hkp).trans hx0
      have hp0 : p.val.toPlane.2 = 0 := by
        by_contra hne
        have hpos : 0 < p.val.toPlane.2 := lt_of_le_of_ne p.val.snd_nonneg (Ne.symm hne)
        have hmin : 0 < min p.val.toPlane.2 1 := lt_min hpos zero_lt_one
        have hden : (0 : ℝ) < (|k| : ℝ) + 1 := by positivity
        exact (div_pos hmin hden).ne' hkp0
      obtain ⟨r, hr⟩ : ∃ r, p.val = Niemytzki.axisPt r := ⟨_, Niemytzki.eq_axisPt hp0⟩
      have hpeq : p = RatNiemytzki.axisPt r := Subtype.ext hr
      subst hpeq
      obtain ⟨U, hUo, hmemU, huniq⟩ := axis_isolated_in_heightZero k r
      have hsub : s ⊆ U ∪ ({DoubleJones.Space.point k (RatNiemytzki.axisPt r)}ᶜ :
          Set RatNiemytzkiCorkscrew) := fun w _ ↦ by
        by_cases hweq : w = DoubleJones.Space.point k (RatNiemytzki.axisPt r)
        · exact Or.inl (hweq ▸ hmemU)
        · exact Or.inr hweq
      have hdis : s ∩ (U ∩ {DoubleJones.Space.point k (RatNiemytzki.axisPt r)}ᶜ) = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        rintro w ⟨hws, hwU, hwne⟩
        exact hwne (huniq w hwU ((hconst w hws).trans hx0))
      rcases isPreconnected_iff_subset_of_disjoint.mp hs U _ hUo isOpen_compl_singleton
          hsub hdis with h1 | h2
      · exact huniq z (h1 hz) ((hconst z hz).trans hx0)
      · exact (h2 hkp rfl).elim
    cases x with
    | point k p => exact (hpt_sub k p hx y hy).symm
    | neg =>
      cases y with
      | point k p => exact hpt_sub k p hy .neg hx
      | neg => rfl
      | pos =>
        exfalso
        have hsub : s ⊆ ({DoubleJones.Space.neg} : Set RatNiemytzkiCorkscrew)ᶜ ∪
            ({DoubleJones.Space.pos} : Set RatNiemytzkiCorkscrew)ᶜ := fun w _ ↦ by
          by_cases h : w = .neg
          · right; rw [h]; intro h'; cases h'
          · left; exact h
        obtain ⟨U, V, hUo, hVo, hnegU, hposV, hUV⟩ :=
          t2_separation (show (DoubleJones.Space.neg : RatNiemytzkiCorkscrew) ≠ .pos by
            intro h; cases h)
        have hscov : s ⊆ U ∪ V := fun w hw ↦ by
          cases w with
          | neg => exact Or.inl hnegU
          | pos => exact Or.inr hposV
          | point k p => exact (by cases hpt_sub k p hw .neg hx)
        obtain ⟨w, -, hwU, hwV⟩ :=
          hs U V hUo hVo hscov ⟨.neg, hx, hnegU⟩ ⟨.pos, hy, hposV⟩
        exact disjoint_left.mp hUV hwU hwV
    | pos =>
      cases y with
      | point k p => exact hpt_sub k p hy .pos hx
      | pos => rfl
      | neg =>
        exfalso
        obtain ⟨U, V, hUo, hVo, hnegU, hposV, hUV⟩ :=
          t2_separation (show (DoubleJones.Space.neg : RatNiemytzkiCorkscrew) ≠ .pos by
            intro h; cases h)
        have hscov : s ⊆ U ∪ V := fun w hw ↦ by
          cases w with
          | neg => exact Or.inl hnegU
          | pos => exact Or.inr hposV
          | point k p => exact (by cases hpt_sub k p hw .pos hx)
        obtain ⟨w, -, hwU, hwV⟩ :=
          hs U V hUo hVo hscov ⟨.neg, hy, hnegU⟩ ⟨.pos, hx, hposV⟩
        exact disjoint_left.mp hUV hwU hwV
  · -- `heightMap x > 0`: `s` lies inside the countable Hausdorff subspace `{w | heightMap w ≠ 0}`.
    -- In fact `RatNiemytzkiCorkscrew` is `RegularSpace` and `T2Space`, so any countable subspace
    -- is regular Hausdorff and Lindelöf, hence normal, hence totally disconnected!
    let P : Set RatNiemytzkiCorkscrew := {w | heightMap w ≠ 0}
    have hPcnt : P.Countable := by
      have hsub : P ⊆ ⋃ n : ℤ, ratNiemytzkiGluing.chart n '' RatNiemytzki.upperRat := by
        intro w hw
        cases w with
        | neg => exact (hw rfl).elim
        | pos => exact (hw rfl).elim
        | point k p =>
          have h0 : p.val.toPlane.2 ≠ 0 := fun h ↦ hw (by simp [heightMap, h])
          have hpup : p ∈ RatNiemytzki.upperRat :=
            lt_of_le_of_ne p.val.snd_nonneg (Ne.symm h0)
          have hslot : ratNiemytzkiGluing.chart k p = DoubleJones.Space.point k p := by
            have hnH : p ∉ ratNiemytzkiGluing.H := by
              rintro ⟨r, -, rfl⟩
              exact h0 (by simp [RatNiemytzki.toPlane_axisPt])
            have hnK : p ∉ ratNiemytzkiGluing.K := by
              rintro ⟨r, -, rfl⟩
              exact h0 (by simp [RatNiemytzki.toPlane_axisPt])
            simp [DoubleJones.Data.chart, DoubleJones.Data.slot, hnH, hnK]
          exact mem_iUnion.mpr ⟨k, p, hpup, hslot⟩
      exact (countable_iUnion fun _ ↦ RatNiemytzki.countable_upperRat.image _).mono hsub
    have hsP : s ⊆ P := fun z hz ↦ by change heightMap z ≠ 0; rwa [hconst z hz]
    have : Countable P := hPcnt.to_subtype
    have : RegularSpace P := inferInstance
    have : T2Space P := inferInstance
    have : LindelofSpace P := inferInstance
    have : NormalSpace P := inferInstance
    have : CompletelyRegularSpace P := inferInstance
    have : FunctionallyHausdorffSpace P := inferInstance
    by_contra hxy
    obtain ⟨f, hfx, hfy⟩ := FunctionallyHausdorffSpace.exists_continuousMap
      (⟨x, hsP hx⟩ : P) (⟨y, hsP hy⟩ : P) (fun h ↦ hxy (congrArg Subtype.val h))
    let t : Set P := Subtype.val ⁻¹' s
    have htc : IsPreconnected t :=
      IsInducing.subtypeVal.isPreconnected_image.mp (by
        rwa [image_preimage_eq_inter_range, Subtype.range_coe, inter_eq_left.mpr hsP])
    have hfc : (f '' t).Countable := (Set.to_countable t).image f
    have hfsub : (f '' t).Subsingleton :=
      hfc.isTotallyDisconnected _ subset_rfl (htc.image f f.continuous.continuousOn)
    have heq : f ⟨x, hsP hx⟩ = f ⟨y, hsP hy⟩ := hfsub ⟨⟨x, hsP hx⟩, hx, rfl⟩ ⟨⟨y, hsP hy⟩, hy, rfl⟩
    rw [hfx, hfy] at heq
    exact zero_ne_one (congrArg Subtype.val heq)

/-- `RatNiemytzkiCorkscrew` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace RatNiemytzkiCorkscrew := by
  let _ : CountablyMetacompactSpace RatNiemytzki := RatNiemytzki.countablyMetacompactSpace
  exact ratNiemytzkiGluing.countablyMetacompactSpace

end RatNiemytzkiCorkscrew

namespace DeletedRatNiemytzkiCorkscrew

/-- `DeletedRatNiemytzkiCorkscrew` is functionally Hausdorff. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace DeletedRatNiemytzkiCorkscrew :=
  DoubleJones.Data.DeletedSpace.functionallyHausdorffSpace ratNiemytzkiGluing

/-- `DeletedRatNiemytzkiCorkscrew` is not completely regular. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace DeletedRatNiemytzkiCorkscrew :=
  DoubleJones.Data.DeletedSpace.not_completelyRegularSpace ratNiemytzkiGluing
    RatNiemytzkiCorkscrew.ideal_values_eq_unitInterval

/-- `DeletedRatNiemytzkiCorkscrew` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace DeletedRatNiemytzkiCorkscrew := by
  let _ : CountablyMetacompactSpace RatNiemytzki := RatNiemytzki.countablyMetacompactSpace
  exact DoubleJones.Data.DeletedSpace.countablyMetacompactSpace ratNiemytzkiGluing

end DeletedRatNiemytzkiCorkscrew

/-! ### Concrete staged spaces: Rows 5 and 6 (both under CH) -/

/-- Row 5 (`Regular ∧ FH ∧ ¬CompletelyRegular ∧ CM` under CH): Miller attachment of the deleted
rational Bernstein–Niemytzki corkscrew. -/
abbrev MillerDeletedRatNiemytzki (hCH : continuum.{0} = aleph 1) : Type :=
  MillerAttach hCH DeletedRatNiemytzkiCorkscrew

namespace MillerDeletedRatNiemytzki

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty (MillerDeletedRatNiemytzki hCH) :=
  inferInstance

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial (MillerDeletedRatNiemytzki hCH) :=
  MillerAttach.nontrivial

theorem regularSpace (hCH : continuum.{0} = aleph 1) :
    RegularSpace (MillerDeletedRatNiemytzki hCH) :=
  MillerAttach.regularSpace

theorem t2Space (hCH : continuum.{0} = aleph 1) : T2Space (MillerDeletedRatNiemytzki hCH) :=
  MillerAttach.t2Space

theorem functionallyHausdorffSpace (hCH : continuum.{0} = aleph 1) :
    FunctionallyHausdorffSpace (MillerDeletedRatNiemytzki hCH) := by
  let _ := DeletedRatNiemytzkiCorkscrew.functionallyHausdorffSpace
  exact MillerAttach.functionallyHausdorffSpace

theorem not_completelyRegularSpace (hCH : continuum.{0} = aleph 1) :
    ¬CompletelyRegularSpace (MillerDeletedRatNiemytzki hCH) :=
  MillerAttach.not_completelyRegularSpace DeletedRatNiemytzkiCorkscrew.not_completelyRegularSpace

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerDeletedRatNiemytzki hCH) :=
  MillerAttach.biconnectedSpace

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerDeletedRatNiemytzki hCH) :=
  MillerAttach.not_hasDispersionPoint

theorem countablyMetacompactSpace (hCH : continuum.{0} = aleph 1) :
    CountablyMetacompactSpace (MillerDeletedRatNiemytzki hCH) := by
  let _ := DeletedRatNiemytzkiCorkscrew.countablyMetacompactSpace
  exact MillerAttach.countablyMetacompactSpace

end MillerDeletedRatNiemytzki

/-- Row 6 (`Regular ∧ ¬FH ∧ ¬SC ∧ CM` under CH): Miller attachment of the rational
Bernstein–Niemytzki corkscrew. -/
abbrev MillerRatNiemytzki (hCH : continuum.{0} = aleph 1) : Type :=
  MillerAttach hCH RatNiemytzkiCorkscrew

namespace MillerRatNiemytzki

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty (MillerRatNiemytzki hCH) :=
  inferInstance

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial (MillerRatNiemytzki hCH) :=
  MillerAttach.nontrivial

theorem regularSpace (hCH : continuum.{0} = aleph 1) : RegularSpace (MillerRatNiemytzki hCH) :=
  MillerAttach.regularSpace

theorem t2Space (hCH : continuum.{0} = aleph 1) : T2Space (MillerRatNiemytzki hCH) :=
  MillerAttach.t2Space

theorem not_functionallyHausdorffSpace (hCH : continuum.{0} = aleph 1) :
    ¬FunctionallyHausdorffSpace (MillerRatNiemytzki hCH) :=
  MillerAttach.not_functionallyHausdorffSpace RatNiemytzkiCorkscrew.not_functionallyHausdorffSpace

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerRatNiemytzki hCH) :=
  MillerAttach.biconnectedSpace

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerRatNiemytzki hCH) :=
  MillerAttach.not_hasDispersionPoint

theorem not_stronglyConnectedSpace (hCH : continuum.{0} = aleph 1) :
    ¬StronglyConnectedSpace (MillerRatNiemytzki hCH) :=
  MillerAttach.not_stronglyConnectedSpace

theorem countablyMetacompactSpace (hCH : continuum.{0} = aleph 1) :
    CountablyMetacompactSpace (MillerRatNiemytzki hCH) := by
  let _ := RatNiemytzkiCorkscrew.countablyMetacompactSpace
  exact MillerAttach.countablyMetacompactSpace

end MillerRatNiemytzki

end TopologyByExample.S2MillerRefinements

end
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.MillerDiamondCompactAttachment
section _Consolidated_004

/-!
# Diamond compactification attachment to Miller's biconnected set

Under `Diamond`, we show that the locally compact, Hausdorff, scattered, perfectly normal space
`Conj3ScatteredNormalZD.SpaceOf D` is separable and noncompact, and that its one-point
compactification `OnePoint (SpaceOf D)` is a compact, Hausdorff, separable, totally disconnected,
completely normal, countably metacompact space that is not perfectly normal (its point at infinity
is not `G_δ`).

Attaching `OnePoint (SpaceOf D)` at an off-seed point of Miller's biconnected set via
`MillerAttach` yields `MillerDiamondCompact`: under `Diamond`, a completely normal,
non-perfectly-normal, biconnected, dispersion-free, totally path-disconnected,
non-strongly-connected, countably metacompact space.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace Function
open scoped Cardinal unitInterval

namespace TopologyByExample.S2MillerRefinements

open Conj3ScatteredNormalZD OrdinalCombinatorics

/-- Alias for `OrdinalCombinatorics.OmegaOne` to avoid shadowing `TopologyByExample.OmegaOne`. -/
abbrev Ω₁ : Type := OrdinalCombinatorics.OmegaOne

/-- Bottom element on `Ω₁` from its well-founded linear order. -/
local instance : OrderBot Ω₁ := WellFoundedLT.toOrderBot Ω₁
/-- Successor order on `Ω₁` from its well-founded linear order. -/
local instance : SuccOrder Ω₁ := SuccOrder.ofLinearWellFoundedLT Ω₁

namespace DiamondCompact

/-- `SpaceOf D` is locally compact because every point has a basis of compact clopen sets. -/
instance instLocallyCompactSpaceSpaceOf (D : DiamondData) : LocallyCompactSpace (SpaceOf D) :=
  LocallyCompactSpace.of_hasBasis (nhds_hasBasis_nhdSet D) fun p k _ ↦ isCompact_nhdSet D p k

/-- Persistence of `NonCompactNear` for `belowOf D γ₀` upward to every level `α ≥ γ₀`. -/
private theorem persist_below_dense (D : DiamondData) {γ₀ : Ω₁}
    (hγ₀ne : γ₀ ≠ ⊥)
    (hbase : ∀ t : I, NonCompactNear D (N D) γ₀ (closureBelow (N D) γ₀ (D.guess γ₀)) t)
    (hdense : ∀ t : I, ∀ ε > 0, ∃ ζ < γ₀, dist (D.coord ζ) t < ε) :
    ∀ α : Ω₁, γ₀ ≤ α →
      (∀ t : I, NonCompactNear D (N D) α (closureBelow (N D) α (D.guess γ₀)) t) ∧
      (∀ p : Point, p.level = α → (p : SpaceOf D) ∈ closure (setOf D (D.guess γ₀))) := by
  intro α
  refine wellFounded_lt.induction (C := fun α ↦ γ₀ ≤ α →
    (∀ t : I, NonCompactNear D (N D) α (closureBelow (N D) α (D.guess γ₀)) t) ∧
    (∀ p : Point, p.level = α → (p : SpaceOf D) ∈ closure (setOf D (D.guess γ₀))))
    α fun α ih hγα ↦ ?_
  have hαne : α ≠ ⊥ := ne_of_gt (lt_of_lt_of_le (bot_lt_iff_ne_bot.2 hγ₀ne) hγα)
  have hnc_all : ∀ t : I, NonCompactNear D (N D) α (closureBelow (N D) α (D.guess γ₀)) t := by
    intro t s k hs
    rcases eq_or_lt_of_le hγα with rfl | hγlt
    · exact hbase t s k hs
    · obtain ⟨ζ, hζγ, hζDist⟩ := hdense t (1 / (k + 1 : ℝ)) (by positivity)
      by_cases hlim : IsSuccLimit α
      · obtain ⟨δ, hδγ, hδα, hδs⟩ : ∃ δ, γ₀ ≤ δ ∧ δ < α ∧ ∀ w ∈ s, w.level < δ := by
          rcases s.eq_empty_or_nonempty with rfl | hsne
          · exact ⟨γ₀, le_rfl, hγlt, by simp⟩
          · let m := max γ₀ (Order.succ (s.sup' hsne Point.level))
            have hmα : m < α :=
              max_lt hγlt (hlim.succ_lt ((Finset.sup'_lt_iff hsne).2 fun w hw ↦ hs w hw))
            exact ⟨m, le_max_left _ _, hmα, fun w hw ↦
              (Order.lt_succ_of_le (Finset.le_sup' Point.level hw)).trans_le (le_max_right _ _)⟩
        let a : Point := ⟨δ, ζ, 0, le_of_lt (hζγ.trans_le hδγ)⟩
        have ha_cl : (a : SpaceOf D) ∈ closure (setOf D (D.guess γ₀)) :=
          (ih δ hδα hδγ).2 a rfl
        have ha_mem : a ∈ closureBelow (N D) α (D.guess γ₀) := by
          have heq := closureBelow_eq_closure_inter_below D α (D.guess γ₀)
          change (a : SpaceOf D) ∈ setOf D (closureBelow (N D) α (D.guess γ₀))
          rw [heq]
          exact ⟨ha_cl, hδα⟩
        have ha_not : a ∉ ⋃ w ∈ s, N D w 0 := by
          intro hmem
          obtain ⟨w, hws, haw⟩ := mem_iUnion₂.1 hmem
          have hle : a.level ≤ w.level := by
            rcases sub_below_N D w 0 haw with hlt | rfl
            · exact le_of_lt hlt
            · exact le_rfl
          exact not_lt.2 hle (hδs w hws)
        exact ⟨a, ha_mem, ha_not, hζDist⟩
      · have hnotmin : ¬ IsMin α := fun hmin ↦ hαne (le_antisymm (hmin bot_le) bot_le)
        have hex : ∃ β, CovBy β α := by
          by_contra hall
          push Not at hall
          exact hlim ⟨hnotmin, fun β hβα ↦ hall β hβα⟩
        obtain ⟨β, hβα⟩ := hex
        have hβlt : β < α := hβα.lt
        have hγβ : γ₀ ≤ β := by
          by_contra h
          exact hβα.2 (not_le.1 h) hγlt
        let n : ℕ := s.sup Point.copy + 1
        let a : Point := ⟨β, ζ, n, le_of_lt (hζγ.trans_le hγβ)⟩
        have ha_cl : (a : SpaceOf D) ∈ closure (setOf D (D.guess γ₀)) :=
          (ih β hβlt hγβ).2 a rfl
        have ha_mem : a ∈ closureBelow (N D) α (D.guess γ₀) := by
          have heq := closureBelow_eq_closure_inter_below D α (D.guess γ₀)
          change (a : SpaceOf D) ∈ setOf D (closureBelow (N D) α (D.guess γ₀))
          rw [heq]
          exact ⟨ha_cl, hβlt⟩
        have ha_not : a ∉ ⋃ w ∈ s, N D w 0 := by
          intro hmem
          obtain ⟨w, hws, haw⟩ := mem_iUnion₂.1 hmem
          have hwβ : w.level ≤ β := hβα.le_of_lt (hs w hws)
          rcases sub_below_N D w 0 haw with hlt | rfl
          · exact not_lt.2 hwβ hlt
          · have hle : a.copy ≤ s.sup Point.copy := Finset.le_sup (f := Point.copy) hws
            dsimp only [a, n] at hle
            omega
        exact ⟨a, ha_mem, ha_not, hζDist⟩
  refine ⟨hnc_all, fun p hp ↦ ?_⟩
  exact mem_closure_of_hits_closureBelow D fun k ↦
    hits_closureBelow D hαne hγα hp (hnc_all (D.proj p)) k

/-- `SpaceOf D` is separable: at a limit stage `γ₀` where `D.guess γ₀ = below γ₀` and the first
`γ₀` coordinates are dense in `[0, 1]`, the countable set `belowOf D γ₀` is dense. -/
instance instSeparableSpaceSpaceOf (D : DiamondData) : SeparableSpace (SpaceOf D) := by
  obtain ⟨Q, hQc, hQd⟩ := TopologicalSpace.exists_countable_dense I
  obtain ⟨β₀, hβ₀⟩ := exists_bound_of_countable (hQc.image D.coord.symm)
  have hclub : IsClub {α : Ω₁ | IsSuccLimit α ∧ β₀ < α} :=
    isClub_limitStages.inter cof_omegaOne_ne_aleph0 (isClub_Ioi β₀)
  obtain ⟨γ₀, hγ₀g, hγ₀lim, hβ₀γ₀⟩ := D.stationary univ hclub
  have hguess : D.guess γ₀ = below γ₀ := by
    simpa [univ_inter] using hγ₀g
  have hγ₀ne : γ₀ ≠ ⊥ := ne_of_gt (bot_le.trans_lt hβ₀γ₀)
  have hdense : ∀ t : I, ∀ ε > 0, ∃ ζ < γ₀, dist (D.coord ζ) t < ε := by
    intro t ε hε
    obtain ⟨q, hqball, hqQ⟩ := hQd.inter_open_nonempty (Metric.ball t ε) Metric.isOpen_ball
      ⟨t, Metric.mem_ball_self hε⟩
    refine ⟨D.coord.symm q, (hβ₀ (mem_image_of_mem _ hqQ)).trans hβ₀γ₀, ?_⟩
    rw [D.coord.apply_symm_apply]
    exact Metric.mem_ball.mp hqball
  have hbase : ∀ t : I, NonCompactNear D (N D) γ₀ (closureBelow (N D) γ₀ (D.guess γ₀)) t := by
    intro t s k hs
    obtain ⟨ζ, hζγ, hζDist⟩ := hdense t (1 / (k + 1 : ℝ)) (by positivity)
    obtain ⟨δ, hζδ, hδγ, hδs⟩ : ∃ δ, ζ < δ ∧ δ < γ₀ ∧ ∀ w ∈ s, w.level < δ := by
      rcases s.eq_empty_or_nonempty with rfl | hsne
      · exact ⟨Order.succ ζ, Order.lt_succ ζ, hγ₀lim.succ_lt hζγ, by simp⟩
      · let m := max (Order.succ ζ) (Order.succ (s.sup' hsne Point.level))
        have hmγ : m < γ₀ := max_lt (hγ₀lim.succ_lt hζγ)
          (hγ₀lim.succ_lt ((Finset.sup'_lt_iff hsne).2 fun w hw ↦ hs w hw))
        exact ⟨m, (Order.lt_succ ζ).trans_le (le_max_left _ _), hmγ, fun w hw ↦
          (Order.lt_succ_of_le (Finset.le_sup' Point.level hw)).trans_le (le_max_right _ _)⟩
    let a : Point := ⟨δ, ζ, 0, le_of_lt hζδ⟩
    have ha_mem : a ∈ closureBelow (N D) γ₀ (D.guess γ₀) := by
      refine ⟨hδγ, fun m ↦ ⟨a, mem_N D a m, ?_⟩⟩
      rw [hguess]
      exact hδγ
    have ha_not : a ∉ ⋃ w ∈ s, N D w 0 := by
      intro hmem
      obtain ⟨w, hws, haw⟩ := mem_iUnion₂.1 hmem
      have hle : a.level ≤ w.level := by
        rcases sub_below_N D w 0 haw with hlt | rfl
        · exact le_of_lt hlt
        · exact le_rfl
      exact not_lt.2 hle (hδs w hws)
    exact ⟨a, ha_mem, ha_not, hζDist⟩
  have hpers := persist_below_dense D hγ₀ne hbase hdense
  refine ⟨⟨belowOf D γ₀, countable_below γ₀,
    dense_iff_closure_eq.mpr (eq_univ_of_forall fun p ↦ ?_)⟩⟩
  by_cases hlt : p.level < γ₀
  · exact subset_closure hlt
  · have hmem := (hpers p.level (not_lt.mp hlt)).2 p rfl
    have heq : setOf D (D.guess γ₀) = belowOf D γ₀ := hguess
    rwa [heq] at hmem

/-- Every compact subset of `SpaceOf D` is bounded below some countable ordinal level. -/
theorem exists_subset_belowOf_of_isCompact (D : DiamondData) {K : Set (SpaceOf D)}
    (hK : IsCompact K) : ∃ α : Ω₁, K ⊆ belowOf D α := by
  have hcov : K ⊆ ⋃ α : Ω₁, belowOf D α := fun p _ ↦
    mem_iUnion.mpr ⟨Order.succ p.level, Order.lt_succ p.level⟩
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun α ↦ belowOf D α) (fun α ↦ isOpen_belowOf D α) hcov
  rcases s.eq_empty_or_nonempty with rfl | hsne
  · exact ⟨⊥, fun p hp ↦ by simpa using hs hp⟩
  · refine ⟨s.sup' hsne id, fun p hp ↦ ?_⟩
    obtain ⟨α, hαs, hpα⟩ := mem_iUnion₂.mp (hs hp)
    exact lt_of_lt_of_le hpα (Finset.le_sup' id hαs)

/-- The one-point compactification of `SpaceOf D` is separable. -/
instance instSeparableSpaceOnePoint (D : DiamondData) : SeparableSpace (OnePoint (SpaceOf D)) := by
  obtain ⟨E, hEc, hEd⟩ := TopologicalSpace.exists_countable_dense (SpaceOf D)
  refine ⟨⟨insert OnePoint.infty ((OnePoint.some : SpaceOf D → OnePoint (SpaceOf D)) '' E),
    (hEc.image _).insert _, ?_⟩⟩
  refine dense_iff_inter_open.mpr fun U hUo ⟨x, hxU⟩ ↦ ?_
  by_cases hinf : OnePoint.infty ∈ U
  · exact ⟨OnePoint.infty, hinf, Or.inl rfl⟩
  · obtain ⟨p, rfl⟩ := OnePoint.ne_infty_iff_exists.mp (fun h ↦ hinf (h ▸ hxU))
    have hpre : IsOpen ((OnePoint.some : SpaceOf D → OnePoint (SpaceOf D)) ⁻¹' U) :=
      hUo.preimage OnePoint.continuous_coe
    obtain ⟨q, hqU, hqE⟩ := hEd.inter_open_nonempty _ hpre ⟨p, hxU⟩
    exact ⟨OnePoint.some q, hqU, Or.inr ⟨q, hqE, rfl⟩⟩

/-- The one-point compactification of `SpaceOf D` is totally disconnected. -/
instance instTotallyDisconnectedSpaceOnePoint (D : DiamondData) :
    TotallyDisconnectedSpace (OnePoint (SpaceOf D)) := by
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  by_contra hxy
  have hsep : ∀ (p : SpaceOf D) (z : OnePoint (SpaceOf D)),
      OnePoint.some p ∈ s → z ∈ s → OnePoint.some p ≠ z → False := by
    intro p z hpz hzs hne
    obtain ⟨k, hk⟩ : ∃ k : ℕ, z ∉ (OnePoint.some : SpaceOf D → OnePoint (SpaceOf D)) ''
        nhdSet D p k := by
      cases z using OnePoint.rec with
      | infty => exact ⟨0, OnePoint.infty_notMem_image_coe⟩
      | coe q =>
        have hpq : p ≠ q := fun h ↦ hne (congrArg OnePoint.some h)
        obtain ⟨U, hUo, hpU, hqU⟩ := t1Space_iff_exists_open.mp inferInstance hpq
        obtain ⟨k, -, hk⟩ := (nhds_hasBasis_nhdSet D p).mem_iff.mp (hUo.mem_nhds hpU)
        refine ⟨k, fun h ↦ ?_⟩
        obtain ⟨r, hrk, hrq⟩ := h
        exact hqU (hk (OnePoint.coe_injective hrq ▸ hrk))
    let U : Set (OnePoint (SpaceOf D)) :=
      (OnePoint.some : SpaceOf D → OnePoint (SpaceOf D)) '' nhdSet D p k
    have hUo : IsOpen U := OnePoint.isOpen_image_coe.mpr (isOpen_nhdSet D p k)
    have hUc : IsClosed U :=
      ((isCompact_nhdSet D p k).image OnePoint.continuous_coe).isClosed
    obtain ⟨w, -, hwU, hwUc⟩ := hs U Uᶜ hUo hUc.isOpen_compl (fun w _ ↦ em (w ∈ U))
      ⟨OnePoint.some p, hpz, ⟨p, mem_N D p k, rfl⟩⟩ ⟨z, hzs, hk⟩
    exact hwUc hwU
  cases x using OnePoint.rec with
  | coe p => exact hsep p y hx hy hxy
  | infty =>
    cases y using OnePoint.rec with
    | infty => exact hxy rfl
    | coe q => exact hsep q OnePoint.infty hy hx (Ne.symm hxy)

/-- The one-point compactification of `SpaceOf D` is completely normal. -/
instance instCompletelyNormalSpaceOnePoint (D : DiamondData) :
    CompletelyNormalSpace (OnePoint (SpaceOf D)) := by
  have hhalf : ∀ A B : Set (OnePoint (SpaceOf D)),
      Disjoint (closure A) B → Disjoint A (closure B) → OnePoint.infty ∉ B →
      ∃ U V : Set (OnePoint (SpaceOf D)), IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
    intro A B hAB hBA hinfB
    let coe : SpaceOf D → OnePoint (SpaceOf D) := OnePoint.some
    have hcoe_open : IsOpenEmbedding coe := OnePoint.isOpenEmbedding_coe
    let A' : Set (SpaceOf D) := coe ⁻¹' A
    let B' : Set (SpaceOf D) := coe ⁻¹' B
    have hclA' : closure A' ⊆ coe ⁻¹' closure A :=
      hcoe_open.continuous.closure_preimage_subset A
    have hclB' : closure B' ⊆ coe ⁻¹' closure B :=
      hcoe_open.continuous.closure_preimage_subset B
    have hA'B' : Disjoint (closure A') B' :=
      (hAB.preimage coe).mono_left hclA'
    have hB'A' : Disjoint A' (closure B') :=
      (hBA.preimage coe).mono_right hclB'
    obtain ⟨U', V', hU'o, hV'o, hA'U', hB'V', hU'V'⟩ :=
      separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal hA'B' hB'A')
    by_cases hinfA : OnePoint.infty ∈ A
    · have hinfClB : OnePoint.infty ∉ closure B := fun h ↦ disjoint_left.mp hBA hinfA h
      have hopenCompl : IsOpen (closure B)ᶜ := isClosed_closure.isOpen_compl
      have hKcomp : IsCompact (coe ⁻¹' closure B) := by
        have heq : (coe '' (coe ⁻¹' closure B))ᶜ = (closure B)ᶜ := by
          congr 1
          ext x
          cases x using OnePoint.rec with
          | infty =>
            exact ⟨fun h ↦ (OnePoint.infty_notMem_image_coe h).elim, fun h ↦ (hinfClB h).elim⟩
          | coe p =>
            exact ⟨fun ⟨q, hq, hqp⟩ ↦ OnePoint.coe_injective hqp ▸ hq, fun hp ↦ ⟨p, hp, rfl⟩⟩
        rw [← heq] at hopenCompl
        exact (OnePoint.isOpen_compl_image_coe.mp hopenCompl).2
      have hKcov : coe ⁻¹' closure B ⊆ ⋃ p : SpaceOf D, nhdSet D p 0 := fun p _ ↦
        mem_iUnion.mpr ⟨p, mem_N D p 0⟩
      obtain ⟨s, hs⟩ := hKcomp.elim_finite_subcover (fun p ↦ nhdSet D p 0)
        (fun p ↦ isOpen_nhdSet D p 0) hKcov
      let C : Set (SpaceOf D) := ⋃ p ∈ s, nhdSet D p 0
      have hCo : IsOpen C := isOpen_biUnion fun p _ ↦ isOpen_nhdSet D p 0
      have hCcomp : IsCompact C := (Finset.finite_toSet s).isCompact_biUnion fun p _ ↦
        isCompact_nhdSet D p 0
      have hCimg_open : IsOpen (coe '' C) := OnePoint.isOpen_image_coe.mpr hCo
      have hCimg_cl : IsClosed (coe '' C) := (hCcomp.image OnePoint.continuous_coe).isClosed
      let U : Set (OnePoint (SpaceOf D)) := (coe '' U') ∪ (coe '' C)ᶜ
      let V : Set (OnePoint (SpaceOf D)) := (coe '' V') ∩ (coe '' C)
      refine ⟨U, V, (OnePoint.isOpen_image_coe.mpr hU'o).union hCimg_cl.isOpen_compl,
        (OnePoint.isOpen_image_coe.mpr hV'o).inter hCimg_open, ?_, ?_, ?_⟩
      · intro x hxA
        cases x using OnePoint.rec with
        | infty => exact Or.inr OnePoint.infty_notMem_image_coe
        | coe p => exact Or.inl ⟨p, hA'U' hxA, rfl⟩
      · intro x hxB
        cases x using OnePoint.rec with
        | infty => exact (hinfB hxB).elim
        | coe p =>
          have hpC : p ∈ C := hs (subset_closure hxB)
          exact ⟨⟨p, hB'V' hxB, rfl⟩, ⟨p, hpC, rfl⟩⟩
      · refine disjoint_left.mpr fun x hxU hxV ↦ ?_
        rcases hxU with ⟨p, hpU', rfl⟩ | hxnotC
        · obtain ⟨⟨q, hqV', hqp⟩, -⟩ := hxV
          have hpq : q = p := OnePoint.coe_injective hqp
          exact disjoint_left.mp hU'V' hpU' (hpq ▸ hqV')
        · exact hxnotC hxV.2
    · refine ⟨coe '' U', coe '' V', OnePoint.isOpen_image_coe.mpr hU'o,
        OnePoint.isOpen_image_coe.mpr hV'o, ?_, ?_,
        disjoint_image_of_injective OnePoint.coe_injective hU'V'⟩
      · intro x hxA
        cases x using OnePoint.rec with
        | infty => exact (hinfA hxA).elim
        | coe p => exact ⟨p, hA'U' hxA, rfl⟩
      · intro x hxB
        cases x using OnePoint.rec with
        | infty => exact (hinfB hxB).elim
        | coe p => exact ⟨p, hB'V' hxB, rfl⟩
  refine ⟨fun A B hAB hBA ↦ separatedNhds_iff_disjoint.mp ?_⟩
  by_cases hinfB : OnePoint.infty ∈ B
  · have hinfA : OnePoint.infty ∉ A := fun h ↦ disjoint_left.mp hAB (subset_closure h) hinfB
    obtain ⟨V, U, hVo, hUo, hBV, hAU, hVU⟩ := hhalf B A hBA.symm hAB.symm hinfA
    exact ⟨U, V, hUo, hVo, hAU, hBV, hVU.symm⟩
  · exact hhalf A B hAB hBA hinfB

/-- The point at infinity of `OnePoint (SpaceOf D)` is not `G_δ`, so `OnePoint (SpaceOf D)` is not
perfectly normal. -/
theorem not_perfectlyNormalSpaceOnePoint (D : DiamondData) :
    ¬ PerfectlyNormalSpace (OnePoint (SpaceOf D)) := by
  intro hPN
  have hcl : IsClosed ({OnePoint.infty} : Set (OnePoint (SpaceOf D))) := isClosed_singleton
  obtain ⟨U, hUo, hUeq⟩ := isGδ_iff_eq_iInter_nat.mp hcl.isGδ
  have hcomp (n : ℕ) :
      IsCompact ((OnePoint.some : SpaceOf D → OnePoint (SpaceOf D)) ⁻¹' (U n)ᶜ) := by
    have hinf : OnePoint.infty ∈ U n := by
      have : OnePoint.infty ∈ ⋂ m, U m := hUeq ▸ mem_singleton OnePoint.infty
      exact mem_iInter.mp this n
    have hUn : IsOpen (U n) := hUo n
    have heq : ((OnePoint.some : SpaceOf D → OnePoint (SpaceOf D)) ''
        ((OnePoint.some : SpaceOf D → OnePoint (SpaceOf D)) ⁻¹' (U n)ᶜ))ᶜ = U n := by
      ext x
      cases x using OnePoint.rec with
      | infty => exact ⟨fun _ ↦ hinf, fun _ ↦ OnePoint.infty_notMem_image_coe⟩
      | coe p =>
        exact ⟨fun h ↦ by_contra fun hp ↦ h ⟨p, hp, rfl⟩,
          fun hp ⟨q, hq, hqp⟩ ↦ hq (OnePoint.coe_injective hqp ▸ hp)⟩
    rw [← heq] at hUn
    exact (OnePoint.isOpen_compl_image_coe.mp hUn).2
  have hbdd (n : ℕ) : ∃ α : Ω₁,
      (OnePoint.some : SpaceOf D → OnePoint (SpaceOf D)) ⁻¹' (U n)ᶜ ⊆ belowOf D α :=
    exists_subset_belowOf_of_isCompact D (hcomp n)
  choose α hα using hbdd
  obtain ⟨β, hβ⟩ := exists_bound_of_countable (countable_range α)
  let p0 : Point := ⟨β, β, 0, le_rfl⟩
  let p : SpaceOf D := p0
  have hnotmem : (OnePoint.some p : OnePoint (SpaceOf D)) ∉ ⋂ n, U n := by
    rw [← hUeq]
    intro h
    exact OnePoint.coe_ne_infty p h
  simp only [mem_iInter, not_forall] at hnotmem
  obtain ⟨n, hnp⟩ := hnotmem
  have hp_lt : p.level < α n := hα n hnp
  have hα_lt : α n < β := hβ (mem_range_self n)
  exact lt_irrefl β (hp_lt.trans hα_lt)

/-- `OnePoint (SpaceOf D)` is compact, hence countably metacompact. -/
instance instCountablyMetacompactSpaceOnePoint (D : DiamondData) :
    CountablyMetacompactSpace (OnePoint (SpaceOf D)) := by
  refine ⟨fun U _ hUo hU ↦ ?_⟩
  have hcov : (univ : Set (OnePoint (SpaceOf D))) ⊆ ⋃ s ∈ U, s := by
    rw [← sUnion_eq_biUnion, hU]
  obtain ⟨F, hFU, hFfin, hFcov⟩ := isCompact_univ.elim_finite_subcover_image hUo hcov
  have : Finite F := hFfin.to_subtype
  refine ⟨F, fun s hs ↦ hUo s (hFU hs), eq_univ_of_forall fun x ↦ ?_,
    fun _ ↦ Set.toFinite _, fun s hs ↦ ⟨s, hFU hs, subset_rfl⟩⟩
  obtain ⟨s, hsF, hxs⟩ := mem_iUnion₂.mp (hFcov (mem_univ x))
  exact mem_sUnion.mpr ⟨s, hsF, hxs⟩

end DiamondCompact

/-! ### Row 2: Completely normal, non-perfectly-normal, biconnected, CM (under `diamond`) -/

/-- Attachment of `OnePoint (SpaceOf D)` at an off-seed point of Miller's biconnected set under
`Diamond`. -/
def MillerDiamondCompact (hdiam : OrdinalCombinatorics.Diamond) : Type :=
  MillerAttach (Diamond.continuum_hypothesis hdiam)
    (OnePoint (SpaceOf (Classical.choice (Diamond.exists_diamondData hdiam))))

namespace MillerDiamondCompact

instance instTopologicalSpace (hdiam : OrdinalCombinatorics.Diamond) :
    TopologicalSpace (MillerDiamondCompact hdiam) :=
  inferInstanceAs (TopologicalSpace (MillerAttach _ _))

theorem nonempty (hdiam : OrdinalCombinatorics.Diamond) :
    Nonempty (MillerDiamondCompact hdiam) :=
  MillerAttach.instNonempty

theorem nontrivial (hdiam : OrdinalCombinatorics.Diamond) :
    Nontrivial (MillerDiamondCompact hdiam) :=
  MillerAttach.nontrivial

theorem t2Space (hdiam : OrdinalCombinatorics.Diamond) :
    T2Space (MillerDiamondCompact hdiam) :=
  MillerAttach.t2Space

theorem completelyNormalSpace (hdiam : OrdinalCombinatorics.Diamond) :
    CompletelyNormalSpace (MillerDiamondCompact hdiam) :=
  MillerAttach.completelyNormalSpace

theorem not_perfectlyNormalSpace (hdiam : OrdinalCombinatorics.Diamond) :
    ¬ PerfectlyNormalSpace (MillerDiamondCompact hdiam) :=
  MillerAttach.not_perfectlyNormalSpace
    (DiamondCompact.not_perfectlyNormalSpaceOnePoint _)

theorem biconnectedSpace (hdiam : OrdinalCombinatorics.Diamond) :
    BiconnectedSpace (MillerDiamondCompact hdiam) :=
  MillerAttach.biconnectedSpace

theorem not_hasDispersionPoint (hdiam : OrdinalCombinatorics.Diamond) :
    ¬ HasDispersionPoint (MillerDiamondCompact hdiam) :=
  MillerAttach.not_hasDispersionPoint

theorem totallyPathDisconnectedSpace (hdiam : OrdinalCombinatorics.Diamond) :
    TotallyPathDisconnectedSpace (MillerDiamondCompact hdiam) :=
  MillerAttach.totallyPathDisconnectedSpace

theorem not_stronglyConnectedSpace (hdiam : OrdinalCombinatorics.Diamond) :
    ¬ StronglyConnectedSpace (MillerDiamondCompact hdiam) :=
  MillerAttach.not_stronglyConnectedSpace

theorem countablyMetacompactSpace (hdiam : OrdinalCombinatorics.Diamond) :
    CountablyMetacompactSpace (MillerDiamondCompact hdiam) :=
  MillerAttach.countablyMetacompactSpace

end MillerDiamondCompact

end TopologyByExample.S2MillerRefinements

end

end _Consolidated_004
