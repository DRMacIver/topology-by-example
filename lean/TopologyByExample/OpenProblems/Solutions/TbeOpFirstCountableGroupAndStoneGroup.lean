/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Homotopy.Contractible
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.FirstCountableGroup
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.StoneFactors

/-!
# Solutions to 10 frontier problems on topological groups (`TBE-OP-7775`..`9823`)

1. By the Birkhoff–Kakutani theorem
   (`TopologyByExample.pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable`), every
   first-countable topological group is pseudometrizable, hence normal, perfectly normal,
   paracompact, hereditarily paracompact, fully `T₄`, metacompact, countably paracompact,
   countably metacompact, and admits a `σ`-locally finite base. This refutes `TBE-OP-7775`,
   `7805`, `8010`, `8097`, `8141`, `8594`, `8940`, and `9029` in ZFC.
2. The uncountable power `ℝ ^ ω₁` is a contractible (hence simply connected) abelian topological
   group that is not normal by Stone's factor obstruction (`TopologyByExample.StoneFactors`). This
   resolves `TBE-OP-9201` and `TBE-OP-9823` positively in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpFirstCountableGroupAndStoneGroup

private theorem fullyT4_of_pseudoMetrizable {X : Type*} [TopologicalSpace X]
    [PseudoMetrizableSpace X] : FullyT4Space X := by
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  refine ⟨fun U hU hcov ↦ ?_⟩
  have hrad : ∀ x : X, ∃ u ∈ U, ∃ r : ℝ, 0 < r ∧ Metric.ball x (3 * r) ⊆ u := by
    intro x
    have hx : x ∈ ⋃₀ U := hcov ▸ mem_univ x
    rcases mem_sUnion.mp hx with ⟨u, huU, hxu⟩
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hU u huU) x hxu
    refine ⟨u, huU, ε / 3, by positivity, ?_⟩
    simpa [mul_div_cancel₀ _ (by norm_num : (3 : ℝ) ≠ 0)] using hball
  let r : X → ℝ := fun x ↦ (hrad x).choose_spec.2.choose
  have hr_pos : ∀ x, 0 < r x := fun x ↦ (hrad x).choose_spec.2.choose_spec.1
  have hr_sub : ∀ x, Metric.ball x (3 * r x) ⊆ (hrad x).choose :=
    fun x ↦ (hrad x).choose_spec.2.choose_spec.2
  have hcovB : ⋃ x : X, Metric.ball x (r x) = univ := by
    rw [eq_univ_iff_forall]
    intro x
    exact mem_iUnion.mpr ⟨x, Metric.mem_ball_self (hr_pos x)⟩
  obtain ⟨V, hVopen, hVcov, hVlf, hVsub⟩ :=
    precise_refinement (fun x : X ↦ Metric.ball x (r x)) (fun _ ↦ Metric.isOpen_ball) hcovB
  refine ⟨range V, ?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩; exact hVopen i
  · rw [sUnion_range]; exact hVcov
  · intro x
    obtain ⟨W, hW, hfin⟩ := hVlf x
    let S : Set X := {i | x ∈ V i}
    have hSfin : S.Finite := (Set.finite_coe_iff.mp hfin).subset
      fun i hi ↦ ⟨x, hi, mem_of_mem_nhds hW⟩
    have hSne : S.Nonempty := by
      have hx : x ∈ ⋃ i, V i := hVcov ▸ mem_univ x
      rcases mem_iUnion.mp hx with ⟨i, hi⟩
      exact ⟨i, hi⟩
    obtain ⟨i₀, hi₀S', hi₀max⟩ :=
      Finset.exists_max_image hSfin.toFinset r (hSfin.toFinset_nonempty.mpr hSne)
    have hi₀S : i₀ ∈ S := hSfin.mem_toFinset.mp hi₀S'
    refine ⟨(hrad i₀).choose, (hrad i₀).choose_spec.1, ?_⟩
    rintro _ ⟨j, rfl⟩ hxj y hyj
    apply hr_sub i₀
    rw [Metric.mem_ball]
    have h1 : dist y j < r j := Metric.mem_ball.mp (hVsub j hyj)
    have h2 : dist x j < r j := Metric.mem_ball.mp (hVsub j hxj)
    have h3 : dist x i₀ < r i₀ := Metric.mem_ball.mp (hVsub i₀ hi₀S)
    have h4 : r j ≤ r i₀ := hi₀max j (hSfin.mem_toFinset.mpr hxj)
    calc dist y i₀ ≤ dist y j + dist j i₀ := dist_triangle y j i₀
      _ ≤ dist y j + (dist j x + dist x i₀) := add_le_add le_rfl (dist_triangle j x i₀)
      _ = dist y j + dist x j + dist x i₀ := by rw [dist_comm j x, add_assoc]
      _ < r j + r j + r i₀ := add_lt_add (add_lt_add h1 h2) h3
      _ ≤ 3 * r i₀ := by linarith

/-- Refutation of `TBE-OP-7775`: every first-countable topological group is pseudometrizable, hence
paracompact and countably metacompact. -/
theorem not_curated100Frontier7775 : ¬ Curated100Frontier7775 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7805`: every first-countable topological group is pseudometrizable, hence
paracompact and countably paracompact. -/
theorem not_curated100Frontier7805 : ¬ Curated100Frontier7805 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8010`: every first-countable topological group is pseudometrizable, hence
fully `T₄`. -/
theorem not_curated100Frontier8010 : ¬ Curated100Frontier8010 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  exact hnot fullyT4_of_pseudoMetrizable

/-- Refutation of `TBE-OP-8097`: every first-countable topological group is pseudometrizable, hence
normal. -/
theorem not_curated100Frontier8097 : ¬ Curated100Frontier8097 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8141`: every first-countable topological group is pseudometrizable, hence
metacompact. -/
theorem not_curated100Frontier8141 : ¬ Curated100Frontier8141 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8594`: every first-countable topological group is pseudometrizable, hence
perfectly normal. -/
theorem not_curated100Frontier8594 : ¬ Curated100Frontier8594 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8940`: every first-countable topological group is pseudometrizable, hence
hereditarily paracompact. -/
theorem not_curated100Frontier8940 : ¬ Curated100Frontier8940 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot ⟨fun _ ↦ inferInstance⟩

/-- Refutation of `TBE-OP-9029`: every first-countable topological group is pseudometrizable, hence
admits a `σ`-locally finite base. -/
theorem not_curated100Frontier9029 : ¬ Curated100Frontier9029 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  exact hnot sigmaLocallyFiniteBase_of_pseudoMetrizableSpace

private abbrev UncountableIndex : Type := (Cardinal.aleph 1).out

private abbrev RealUncountablePower : Type := UncountableIndex → ℝ

private theorem realUncountablePower_admitsGroup :
    AdmitsTopologicalGroupStructure RealUncountablePower := by
  let g : Group RealUncountablePower :=
    inferInstanceAs (Group (Multiplicative RealUncountablePower))
  have htg : @IsTopologicalGroup RealUncountablePower _ g :=
    @IsTopologicalGroup.mk RealUncountablePower _ g
      (@ContinuousMul.mk RealUncountablePower _ g.toMul
        (continuous_add (M := RealUncountablePower)))
      (@ContinuousInv.mk RealUncountablePower _ g.toInv
        (continuous_neg (G := RealUncountablePower)))
  exact ⟨g, htg⟩

private theorem realUncountablePower_contractible :
    ContractibleSpace RealUncountablePower := by
  refine ⟨⟨{
    toFun := ContinuousMap.const _ ()
    invFun := ContinuousMap.const _ (0 : RealUncountablePower)
    left_inv := ⟨{
      toFun := fun p ↦ (p.1 : ℝ) • p.2
      continuous_toFun := (continuous_subtypeVal.comp continuous_fst).smul continuous_snd
      map_zero_left := fun x ↦ by simp
      map_one_left := fun x ↦ by simp
    }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩
  }⟩⟩

private theorem realUncountablePower_not_normal :
    ¬ NormalSpace RealUncountablePower := by
  intro hnorm
  have hcount := countable_non_countablyCompact_factors_of_normal_pi
    (ι := UncountableIndex) (X := fun _ ↦ ℝ)
  have hR_not_cc : ¬ CountablyCompactSpace ℝ := by
    intro hcc
    have hcov : (univ : Set ℝ) ⊆ ⋃ n : ℕ, Ioo (-(n : ℝ)) (n : ℝ) := by
      intro x _
      obtain ⟨n, hn⟩ := exists_nat_gt |x|
      have h1 := abs_lt.mp hn
      exact mem_iUnion.mpr ⟨n, h1.1, h1.2⟩
    obtain ⟨t, ht⟩ := hcc.isCountablyCompact_univ.elim_finite_subcover
      (fun _ ↦ isOpen_Ioo) hcov
    let N : ℕ := t.sup id + 1
    have hmem := ht (mem_univ (N : ℝ))
    rcases mem_iUnion₂.mp hmem with ⟨n, hnt, _, hnlt⟩
    have hnle : (n : ℝ) ≤ (N : ℝ) := by
      exact_mod_cast le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
    linarith
  have hall : {i : UncountableIndex | ¬ CountablyCompactSpace ℝ} = univ :=
    eq_univ_iff_forall.mpr fun _ ↦ hR_not_cc
  rw [hall] at hcount
  have hle : Cardinal.mk UncountableIndex ≤ Cardinal.aleph0 := by
    rw [← Cardinal.mk_univ]
    exact Cardinal.le_aleph0_iff_set_countable.mpr hcount
  rw [Cardinal.mk_out] at hle
  exact not_lt_of_ge hle (by simp)

/-- Resolution of `TBE-OP-9201`: `ℝ ^ ω₁` is a contractible non-normal topological group. -/
theorem curated100Frontier9201 : Curated100Frontier9201 :=
  ⟨RealUncountablePower, inferInstance, realUncountablePower_admitsGroup,
    realUncountablePower_contractible, realUncountablePower_not_normal⟩

/-- Resolution of `TBE-OP-9823`: `ℝ ^ ω₁` is a simply connected non-normal topological group. -/
theorem curated100Frontier9823 : Curated100Frontier9823 := by
  have : ContractibleSpace RealUncountablePower := realUncountablePower_contractible
  exact ⟨RealUncountablePower, inferInstance, realUncountablePower_admitsGroup,
    inferInstance, realUncountablePower_not_normal⟩

end TopologyByExample.OpenProblems.Solutions.TbeOpFirstCountableGroupAndStoneGroup
