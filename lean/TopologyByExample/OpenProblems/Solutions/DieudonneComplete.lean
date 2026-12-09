/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.PartitionOfUnity
public import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.Theorems.Submetrizable

/-!
# Dieudonné completeness of paracompact, submetrizable, and locally Dieudonné-complete spaces

We define the fine (universal) uniformity `fineUniformSpace X` of a topological space `X` as the
infimum of all uniformities inducing a topology coarser than or equal to the given topology, and
establish three general Dieudonné-completeness theorems in ZFC:

1. `completeSpace_fineUniformSpace_of_paracompact_t2`: every paracompact Hausdorff space is
   Dieudonné complete (using a subordinate locally finite partition of unity to build a continuous
   `ℓ¹`-pseudometric).
2. `completeSpace_fineUniformSpace_of_submetrizable`: every submetrizable Tychonoff space is
   Dieudonné complete (embedding into `unitInterval × (X, tM)` for a coarser metrizable topology
   `tM` and applying (1) to the metrizable range).
3. `completeSpace_fineUniformSpace_of_locally_dieudonne_group`: every locally Dieudonné-complete
   Hausdorff topological group is Dieudonné complete (extending every bounded continuous
   pseudometric on a Dieudonné-complete closed neighborhood `closure U` of `1` to a continuous
   pseudometric on `G` dominating it on a smaller closed neighborhood `closure W₁`).

These results resolve `TBE-OP-1914` (Arhangel'skii–Tkachenko Open Problem 3.2.2), `TBE-OP-2007`
(Tkachenko Problem 8.8), and `TBE-OP-2366` (Arhangel'skii–Tkachenko Open Problem 6.9.1).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Uniformity SetRel Pointwise

namespace TopologyByExample.OpenProblems.Solutions.DieudonneComplete

/-! ### The fine uniformity -/

/-- The fine (universal) uniformity on a topological space `X`: the finest uniformity whose
induced topology is coarser than or equal to `t`. -/
@[instance_reducible]
def fineUniformSpace (X : Type*) [t : TopologicalSpace X] : UniformSpace X :=
  sInf {u : UniformSpace X | t ≤ u.toTopologicalSpace}

theorem fineUniformSpace_le {X : Type*} [t : TopologicalSpace X] {u : UniformSpace X}
    (h : t ≤ u.toTopologicalSpace) : fineUniformSpace X ≤ u :=
  sInf_le h

/-- On a completely regular space, the fine uniformity induces the original topology. -/
theorem toTopologicalSpace_fineUniformSpace (X : Type*) [t : TopologicalSpace X]
    [CompletelyRegularSpace X] : (fineUniformSpace X).toTopologicalSpace = t := by
  rw [fineUniformSpace, UniformSpace.toTopologicalSpace_sInf]
  apply le_antisymm
  · obtain ⟨u₀, hu₀⟩ := CompletelyRegularSpace.exists_uniformSpace (X := X)
    exact (iInf_le_of_le u₀ (iInf_le_of_le (le_of_eq hu₀.symm) le_rfl)).trans hu₀.le
  · exact le_iInf fun _ ↦ le_iInf fun hu ↦ hu

/-- Every continuous map from `(X, t)` to a uniform space `(Y, uY)` is uniformly continuous from
`fineUniformSpace X`. -/
theorem uniformContinuous_of_continuous_fineUniformSpace {X Y : Type*} [t : TopologicalSpace X]
    [uY : UniformSpace Y] {f : X → Y} (hf : Continuous f) :
    @UniformContinuous X Y (fineUniformSpace X) uY f := by
  rw [@uniformContinuous_iff_le_comap X Y (fineUniformSpace X) uY]
  have hle : t ≤ (UniformSpace.comap f uY).toTopologicalSpace := by
    rw [UniformSpace.toTopologicalSpace_comap]
    exact continuous_iff_le_induced.mp hf
  exact fineUniformSpace_le hle

/-! ### Uniformity from a continuous pseudometric -/

theorem hasBasis_pseudometric_filter {X : Type*} (d : X → X → ℝ) :
    (⨅ ε : {r : ℝ // 0 < r}, 𝓟 {p : X × X | d p.1 p.2 < ε.val}).HasBasis
      (fun _ : {r : ℝ // 0 < r} ↦ True) (fun ε ↦ {p : X × X | d p.1 p.2 < ε.val}) := by
  have : Nonempty {r : ℝ // 0 < r} := ⟨⟨1, one_pos⟩⟩
  refine Filter.hasBasis_iInf_principal ?_
  intro a b
  refine ⟨⟨min a.val b.val, lt_min a.property b.property⟩,
    fun p hp ↦ show d p.1 p.2 < a.val from lt_of_lt_of_le hp (min_le_left _ _),
    fun p hp ↦ show d p.1 p.2 < b.val from lt_of_lt_of_le hp (min_le_right _ _)⟩

/-- Construct a `UniformSpace` from a pseudometric `d : X → X → ℝ`. -/
@[instance_reducible]
def uniformSpaceOfPseudometric {X : Type*} (d : X → X → ℝ)
    (hd_self : ∀ x, d x x = 0)
    (hd_symm : ∀ x y, d x y = d y x)
    (hd_tri : ∀ x y z, d x z ≤ d x y + d y z) : UniformSpace X :=
  UniformSpace.ofCore <| UniformSpace.Core.mk'
    (⨅ ε : {r : ℝ // 0 < r}, 𝓟 {p : X × X | d p.1 p.2 < ε.val})
    (fun s hs x ↦ by
      obtain ⟨ε, -, hε⟩ := (hasBasis_pseudometric_filter d).mem_iff.mp hs
      exact hε (by simp [hd_self, ε.property]))
    (fun s hs ↦ by
      obtain ⟨ε, -, hε⟩ := (hasBasis_pseudometric_filter d).mem_iff.mp hs
      refine (hasBasis_pseudometric_filter d).mem_iff.mpr ⟨ε, trivial, fun p hp ↦ hε ?_⟩
      change d p.2 p.1 < ε.val
      rwa [hd_symm])
    (fun s hs ↦ by
      obtain ⟨ε, -, hε⟩ := (hasBasis_pseudometric_filter d).mem_iff.mp hs
      refine ⟨{p : X × X | d p.1 p.2 < ε.val / 2},
        (hasBasis_pseudometric_filter d).mem_iff.mpr
          ⟨⟨ε.val / 2, half_pos ε.property⟩, trivial, subset_rfl⟩, ?_⟩
      rintro ⟨x, z⟩ ⟨y, hxy, hyz⟩
      have hxy' : d x y < ε.val / 2 := hxy
      have hyz' : d y z < ε.val / 2 := hyz
      exact hε (lt_of_le_of_lt (hd_tri x y z) (by linarith)))

theorem le_toTopologicalSpace_uniformSpaceOfPseudometric {X : Type*} [t : TopologicalSpace X]
    (d : X → X → ℝ)
    (hd_self : ∀ x, d x x = 0)
    (hd_symm : ∀ x y, d x y = d y x)
    (hd_tri : ∀ x y z, d x z ≤ d x y + d y z)
    (hd_cont : ∀ x : X, ∀ ε : ℝ, 0 < ε → {y : X | d x y < ε} ∈ 𝓝 x) :
    t ≤ (uniformSpaceOfPseudometric d hd_self hd_symm hd_tri).toTopologicalSpace := by
  rw [le_iff_nhds]
  intro x s hs
  rw [@UniformSpace.nhds_eq_comap_uniformity X
    (uniformSpaceOfPseudometric d hd_self hd_symm hd_tri) x] at hs
  obtain ⟨r, hr, hrs⟩ := mem_comap.mp hs
  obtain ⟨ε, -, hε⟩ := (hasBasis_pseudometric_filter d).mem_iff.mp hr
  exact mem_of_superset (hd_cont x ε.val ε.property) (fun y hy ↦ hrs (hε hy))

/-- A Cauchy filter for `fineUniformSpace X` has sets of arbitrarily small diameter for every
continuous pseudometric `d`. -/
theorem exists_mem_diameter_lt_of_cauchy_fine {X : Type*} [t : TopologicalSpace X]
    {ℱ : Filter X} (hℱ : @Cauchy X (fineUniformSpace X) ℱ)
    (d : X → X → ℝ)
    (hd_self : ∀ x, d x x = 0)
    (hd_symm : ∀ x y, d x y = d y x)
    (hd_tri : ∀ x y z, d x z ≤ d x y + d y z)
    (hd_cont : ∀ x : X, ∀ ε : ℝ, 0 < ε → {y : X | d x y < ε} ∈ 𝓝 x)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ A ∈ ℱ, ∀ x ∈ A, ∀ y ∈ A, d x y < ε := by
  let u := uniformSpaceOfPseudometric d hd_self hd_symm hd_tri
  have hle : fineUniformSpace X ≤ u :=
    fineUniformSpace_le (le_toTopologicalSpace_uniformSpaceOfPseudometric d hd_self hd_symm
      hd_tri hd_cont)
  have hmem : {p : X × X | d p.1 p.2 < ε} ∈ @uniformity X u :=
    Filter.mem_iInf_of_mem ⟨ε, hε⟩ (mem_principal_self _)
  have hprod : {p : X × X | d p.1 p.2 < ε} ∈ ℱ ×ˢ ℱ := hℱ.2 (hle hmem)
  obtain ⟨A, hA, hAA⟩ := mem_prod_self_iff.mp hprod
  exact ⟨A, hA, fun x hx y hy ↦ hAA (mk_mem_prod hx hy)⟩

/-! ### Part 1: Every paracompact Hausdorff space is Dieudonné complete -/

/-- Every paracompact Hausdorff space is complete in its fine uniformity. -/
theorem completeSpace_fineUniformSpace_of_paracompact_t2 (Y : Type*) [t : TopologicalSpace Y]
    [ParacompactSpace Y] [T2Space Y] : @CompleteSpace Y (fineUniformSpace Y) := by
  classical
  have ht_eq : (fineUniformSpace Y).toTopologicalSpace = t :=
    toTopologicalSpace_fineUniformSpace Y
  refine @CompleteSpace.mk Y (fineUniformSpace Y) fun {ℱ} hℱ ↦ ?_
  suffices hclust : ∃ y : Y, @ClusterPt Y t y ℱ by
    obtain ⟨y, hy⟩ := hclust
    refine ⟨y, ?_⟩
    have hy' : @ClusterPt Y (fineUniformSpace Y).toTopologicalSpace y ℱ := by
      rwa [ht_eq]
    exact @le_nhds_of_cauchy_adhp Y (fineUniformSpace Y) ℱ y hℱ hy'
  by_contra hno
  push Not at hno
  have hopen : ∀ y : Y, ∃ U : Set Y, IsOpen U ∧ y ∈ U ∧ Uᶜ ∈ ℱ := fun y ↦ by
    have hnot := hno y
    rw [ClusterPt, not_neBot, Filter.inf_eq_bot_iff] at hnot
    obtain ⟨A, hA, B, hB, hAB⟩ := hnot
    obtain ⟨U, hUA, hUo, hyU⟩ := mem_nhds_iff.mp hA
    refine ⟨U, hUo, hyU, mem_of_superset hB fun z hz hzU ↦ ?_⟩
    have : z ∈ A ∩ B := ⟨hUA hzU, hz⟩
    rw [hAB] at this
    exact this
  choose U hUo hyU hUcF using hopen
  obtain ⟨φ, hφsub⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ U hUo
    (fun y _ ↦ mem_iUnion.mpr ⟨y, hyU y⟩)
  let d : Y → Y → ℝ := fun x y ↦ ∑ᶠ i : Y, |φ i x - φ i y|
  have hsupp_fin : ∀ x y : Y, (Function.support fun i : Y ↦ |φ i x - φ i y|).Finite := fun x y ↦ by
    refine ((φ.locallyFinite.point_finite x).union (φ.locallyFinite.point_finite y)).subset ?_
    intro i hi
    simp only [Function.mem_support, ne_eq, abs_eq_zero, sub_eq_zero] at hi
    by_contra hnot
    simp only [mem_union, mem_ofPred_eq, not_or] at hnot
    have hx0 : φ i x = 0 := Function.notMem_support.mp hnot.1
    have hy0 : φ i y = 0 := Function.notMem_support.mp hnot.2
    exact hi (hx0.trans hy0.symm)
  have hd_self : ∀ x, d x x = 0 := fun x ↦ by simp [d]
  have hd_symm : ∀ x y, d x y = d y x := fun x y ↦ by simp only [d, abs_sub_comm]
  have hd_tri : ∀ x y z, d x z ≤ d x y + d y z := fun x y z ↦ by
    dsimp only [d]
    rw [← finsum_add_distrib (hsupp_fin x y) (hsupp_fin y z)]
    refine finsum_le_finsum (hsupp_fin x z)
      (((hsupp_fin x y).union (hsupp_fin y z)).subset fun i hi ↦ ?_)
      fun i ↦ abs_sub_le (φ i x) (φ i y) (φ i z)
    simp only [Function.mem_support, ne_eq] at hi
    by_contra hnot
    simp only [mem_union, Function.mem_support, ne_eq, not_or, not_not] at hnot
    exact hi (by simp [hnot.1, hnot.2])
  have hd_cont : ∀ x₀ : Y, ∀ ε : ℝ, 0 < ε → {y : Y | d x₀ y < ε} ∈ 𝓝 x₀ := by
    intro x₀ ε hε
    obtain ⟨F, hN⟩ := φ.exists_finset_nhds x₀
    have hcontF : Continuous (fun y : Y ↦ ∑ i ∈ F, |φ i x₀ - φ i y|) := by
      fun_prop
    have h0 : (∑ i ∈ F, |φ i x₀ - φ i x₀|) < ε := by simpa using hε
    have hNH : {y : Y | (∑ i ∈ F, |φ i x₀ - φ i y|) < ε} ∈ 𝓝 x₀ :=
      (isOpen_Iio.preimage hcontF).mem_nhds h0
    have hx₀_supp : Function.support (fun i : Y ↦ φ i x₀) ⊆ (F : Set Y) :=
      (hN.self_of_nhds).2
    filter_upwards [hN, hNH] with y hyN hyNH
    have hdeq : d x₀ y = ∑ i ∈ F, |φ i x₀ - φ i y| := by
      dsimp only [d]
      rw [finsum_eq_sum_of_support_subset _ fun i hi ↦ ?_]
      by_contra hiF
      simp only [Function.mem_support, ne_eq, abs_eq_zero, sub_eq_zero] at hi
      have hx0 : φ i x₀ = 0 := Function.notMem_support.mp fun h ↦ hiF (hx₀_supp h)
      have hy0 : φ i y = 0 := Function.notMem_support.mp fun h ↦ hiF (hyN.2 h)
      exact hi (hx0.trans hy0.symm)
    rwa [hdeq]
  obtain ⟨G, hGF, hGdiam⟩ := exists_mem_diameter_lt_of_cauchy_fine hℱ d hd_self hd_symm hd_tri
    hd_cont one_pos
  have : ℱ.NeBot := hℱ.1
  obtain ⟨x₀, hx₀G⟩ := Filter.nonempty_of_mem hGF
  let F : Finset Y := (φ.locallyFinite.point_finite x₀).toFinset
  have hsum1 : ∑ i ∈ F, φ i x₀ = 1 := by
    have h := φ.sum_eq_one (mem_univ x₀)
    rwa [finsum_eq_sum_of_support_subset _ fun i hi ↦ ?_] at h
    simp only [F, Finset.mem_coe, Finite.mem_toFinset]
    exact hi
  have hzeroF : ∀ i ∈ F, {y : Y | φ i y = 0} ∈ ℱ := fun i _ ↦ by
    refine mem_of_superset (hUcF i) fun y hyU ↦ ?_
    have hyT : y ∉ tsupport (φ i) := fun h ↦ hyU (hφsub i h)
    exact (notMem_tsupport_iff_eventuallyEq.mp hyT).self_of_nhds
  have hinter : G ∩ ⋂ i ∈ F, {y : Y | φ i y = 0} ∈ ℱ :=
    inter_mem hGF ((Filter.biInter_finset_mem F).mpr hzeroF)
  obtain ⟨y₀, hy₀G, hy₀zero⟩ := Filter.nonempty_of_mem hinter
  have hge1 : 1 ≤ d x₀ y₀ := by
    rw [← hsum1]
    have hle : ∑ i ∈ F, φ i x₀ ≤ ∑ i ∈ F, |φ i x₀ - φ i y₀| := by
      refine Finset.sum_le_sum fun i hiF ↦ ?_
      have hy0 : φ i y₀ = 0 := by simpa using mem_iInter₂.mp hy₀zero i hiF
      rw [hy0, sub_zero, abs_of_nonneg (φ.nonneg i x₀)]
    refine hle.trans ?_
    dsimp only [d]
    rw [finsum_eq_sum_of_support_subset _ (s := F ∪ (hsupp_fin x₀ y₀).toFinset) fun i hi ↦
      Finset.mem_union_right _ ((hsupp_fin x₀ y₀).mem_toFinset.mpr hi)]
    exact Finset.sum_le_sum_of_subset_of_nonneg Finset.subset_union_left
      fun i _ _ ↦ abs_nonneg _
  exact not_lt_of_ge hge1 (hGdiam x₀ hx₀G y₀ hy₀G)

/-! ### Part 2: Every submetrizable Tychonoff space is Dieudonné complete -/

/-- Every metrizable space is complete in its fine uniformity (with topology equal to the given
metrizable topology). -/
theorem completeSpace_fineUniformSpace_of_metrizable (Y : Type*) [t : TopologicalSpace Y]
    [MetrizableSpace Y] :
    (@fineUniformSpace Y t).toTopologicalSpace = t ∧
    @CompleteSpace Y (@fineUniformSpace Y t) := by
  let _ : MetricSpace Y := TopologicalSpace.metrizableSpaceMetric Y
  exact ⟨toTopologicalSpace_fineUniformSpace Y,
    completeSpace_fineUniformSpace_of_paracompact_t2 Y⟩

/-- Every submetrizable Tychonoff space is complete in its fine uniformity. -/
theorem completeSpace_fineUniformSpace_of_submetrizable (X : Type*) [t : TopologicalSpace X]
    [T35Space X] (hsub : SubmetrizableSpace X) : @CompleteSpace X (fineUniformSpace X) := by
  obtain ⟨⟨tM, hle, hmet⟩⟩ := hsub
  have ht_eq : (@fineUniformSpace X t).toTopologicalSpace = t :=
    @toTopologicalSpace_fineUniformSpace X t inferInstance
  obtain ⟨htM_eq, hCompM⟩ := @completeSpace_fineUniformSpace_of_metrizable X tM hmet
  have hT2M : @T2Space X tM := by
    let _ : MetricSpace X := @TopologicalSpace.metrizableSpaceMetric X tM hmet
    infer_instance
  refine @CompleteSpace.mk X (@fineUniformSpace X t) fun {ℱ} hℱ ↦ ?_
  have hid_uc : @UniformContinuous X X (@fineUniformSpace X t) (@fineUniformSpace X tM) id := by
    refine @uniformContinuous_of_continuous_fineUniformSpace X X t (@fineUniformSpace X tM) id ?_
    rw [htM_eq]
    exact continuous_id_of_le hle
  have hℱM : @Cauchy X (@fineUniformSpace X tM) ℱ := by
    have := @Cauchy.map X X (@fineUniformSpace X t) (@fineUniformSpace X tM) ℱ id hℱ hid_uc
    simpa [Filter.map_id] using this
  obtain ⟨x₀, hx₀M⟩ := @CompleteSpace.complete X (@fineUniformSpace X tM) hCompM ℱ hℱM
  rw [htM_eq] at hx₀M
  suffices hclust : @ClusterPt X t x₀ ℱ by
    refine ⟨x₀, ?_⟩
    have hy' : @ClusterPt X (@fineUniformSpace X t).toTopologicalSpace x₀ ℱ := by
      rwa [ht_eq]
    exact @le_nhds_of_cauchy_adhp X (@fineUniformSpace X t) ℱ x₀ hℱ hy'
  by_contra hnot
  change ¬ (@nhds X t x₀ ⊓ ℱ).NeBot at hnot
  rw [not_neBot, Filter.inf_eq_bot_iff] at hnot
  obtain ⟨A, hA, B, hB, hAB⟩ := hnot
  obtain ⟨U, hUA, hUo, hx₀U⟩ := (@mem_nhds_iff X t x₀ A).mp hA
  have hUcF : Uᶜ ∈ ℱ := mem_of_superset hB fun z hz hzU ↦ by
    have : z ∈ A ∩ B := ⟨hUA hzU, hz⟩
    rw [hAB] at this
    exact this
  obtain ⟨h, hh_cont, hh0, hh1⟩ :=
    @CompletelyRegularSpace.completely_regular_isOpen X t inferInstance x₀ U hUo hx₀U
  let tProd : TopologicalSpace (unitInterval × X) := @instTopologicalSpaceProd _ _ inferInstance tM
  have hMetProd : @MetrizableSpace (unitInterval × X) tProd := by
    let _ : MetricSpace X := @TopologicalSpace.metrizableSpaceMetric X tM hmet
    exact inferInstance
  let Ψ : X → unitInterval × X := fun x ↦ (h x, x)
  let Z : Type _ := Set.range Ψ
  let tZ : TopologicalSpace Z := @instTopologicalSpaceSubtype _ (· ∈ Set.range Ψ) tProd
  have hMetZ : @MetrizableSpace Z tZ :=
    @TopologicalSpace.MetrizableSpace.subtype _ tProd hMetProd (Set.range Ψ)
  obtain ⟨htZ_eq, hCompZ⟩ := @completeSpace_fineUniformSpace_of_metrizable Z tZ hMetZ
  let Ψ' : X → Z := Set.rangeFactorization Ψ
  have hΨ_cont : @Continuous X (unitInterval × X) t tProd Ψ :=
    @Continuous.prodMk _ _ _ inferInstance tM t _ _ hh_cont (continuous_id_of_le hle)
  have hΨ'_cont : @Continuous X Z t tZ Ψ' :=
    @Continuous.subtype_mk _ _ tProd t _ _ hΨ_cont _
  have hΨ'_uc : @UniformContinuous X Z (@fineUniformSpace X t) (@fineUniformSpace Z tZ) Ψ' := by
    refine @uniformContinuous_of_continuous_fineUniformSpace X Z t (@fineUniformSpace Z tZ) Ψ' ?_
    rwa [htZ_eq]
  have hℱZ : @Cauchy Z (@fineUniformSpace Z tZ) (Filter.map Ψ' ℱ) :=
    @Cauchy.map X Z (@fineUniformSpace X t) (@fineUniformSpace Z tZ) ℱ Ψ' hℱ hΨ'_uc
  obtain ⟨z₁, hz₁⟩ := @CompleteSpace.complete Z (@fineUniformSpace Z tZ) hCompZ _ hℱZ
  rw [htZ_eq] at hz₁
  obtain ⟨x₁, hx₁eq⟩ := z₁.property
  have hconv_prod : Tendsto Ψ ℱ (@nhds (unitInterval × X) tProd z₁.val) := by
    have hval : @Continuous Z (unitInterval × X) tZ tProd Subtype.val :=
      @continuous_subtypeVal _ tProd (· ∈ Set.range Ψ)
    have := (hval.tendsto z₁).comp hz₁
    simpa [Function.comp_def, Ψ'] using this
  have hconv_fst : Tendsto h ℱ (𝓝 z₁.val.1) := by
    have hfst : @Continuous (unitInterval × X) unitInterval tProd inferInstance Prod.fst :=
      @continuous_fst _ _ inferInstance tM
    exact (hfst.tendsto z₁.val).comp hconv_prod
  have hconv_snd : Tendsto id ℱ (@nhds X tM z₁.val.2) := by
    have hsnd : @Continuous (unitInterval × X) X tProd tM Prod.snd :=
      @continuous_snd _ _ inferInstance tM
    exact (hsnd.tendsto z₁.val).comp hconv_prod
  have : ℱ.NeBot := hℱ.1
  have hx₁_eq_x₀ : x₁ = x₀ := by
    have h1 : Tendsto id ℱ (@nhds X tM x₁) := by
      have : z₁.val.2 = x₁ := congrArg Prod.snd hx₁eq.symm
      rwa [← this]
    let _ := tM
    exact tendsto_nhds_unique h1 hx₀M
  have hh_tendsto_1 : Tendsto h ℱ (𝓝 (1 : unitInterval)) := by
    refine tendsto_nhds_of_eventually_eq ?_
    filter_upwards [hUcF] with x hx
    exact hh1 hx
  have hz1_eq_1 : z₁.val.1 = 1 := tendsto_nhds_unique hconv_fst hh_tendsto_1
  have hz1_eq_hx1 : z₁.val.1 = h x₁ := congrArg Prod.fst hx₁eq.symm
  have h01 : (0 : unitInterval) = 1 := by
    rw [← hh0, ← hx₁_eq_x₀, ← hz1_eq_hx1, hz1_eq_1]
  exact zero_ne_one h01

/-! ### Part 3: Bounded uniformly continuous pseudometric for any entourage -/

/-- For any uniform space `(X, u)` and entourage `E ∈ 𝓤 X`, there exists a bounded uniformly
continuous pseudometric `ρ : X → X → ℝ` with `0 ≤ ρ ≤ 1` such that `ρ x y < 1 → (x, y) ∈ E`. -/
theorem exists_bounded_pseudometric_of_mem_uniformity {X : Type*} [u : UniformSpace X]
    {E : Set (X × X)} (hE : E ∈ 𝓤 X) :
    ∃ ρ : X → X → ℝ,
      (∀ x, ρ x x = 0) ∧
      (∀ x y, ρ x y = ρ y x) ∧
      (∀ x y z, ρ x z ≤ ρ x y + ρ y z) ∧
      (∀ x y, 0 ≤ ρ x y ∧ ρ x y ≤ 1) ∧
      (∀ ε : ℝ, 0 < ε → {p : X × X | ρ p.1 p.2 < ε} ∈ 𝓤 X) ∧
      (∀ x y, ρ x y < 1 → (x, y) ∈ E) := by
  classical
  have hstep : ∀ s : SetRel X X, s ∈ 𝓤 X →
      ∃ t : SetRel X X, t ∈ 𝓤 X ∧ t.IsSymm ∧ t ○ t ⊆ s := fun s hs ↦ by
    obtain ⟨t, htU, htsymm, htt⟩ := comp_symm_mem_uniformity_sets hs
    exact ⟨t, htU, htsymm, htt⟩
  obtain ⟨V₀, hV₀U, hV₀symm, hV₀sub⟩ := comp_symm_mem_uniformity_sets hE
  have hV₀E : (V₀ : Set (X × X)) ⊆ E := fun p hp ↦
    hV₀sub (show p ∈ V₀ ○ V₀ from ⟨p.1, refl_mem_uniformity hV₀U, hp⟩)
  let seq : ℕ → {s : SetRel X X // s ∈ 𝓤 X ∧ s.IsSymm} :=
    Nat.rec ⟨V₀, hV₀U, hV₀symm⟩ fun _ cur ↦
      ⟨(hstep cur.val cur.property.1).choose,
        (hstep cur.val cur.property.1).choose_spec.1,
        (hstep cur.val cur.property.1).choose_spec.2.1⟩
  have hseq_comp : ∀ n : ℕ, (seq (n + 1)).val ○ (seq (n + 1)).val ⊆ (seq n).val := fun n ↦
    (hstep (seq n).val (seq n).property.1).choose_spec.2.2
  have hseq_anti : Antitone (fun n : ℕ ↦ ((seq n).val : Set (X × X))) := by
    refine antitone_nat_of_succ_le fun n p hp ↦
      hseq_comp n (show p ∈ (seq (n + 1)).val ○ (seq (n + 1)).val from
        ⟨p.1, refl_mem_uniformity (seq (n + 1)).property.1, hp⟩)
  have hseq_basis : (⨅ n : ℕ, 𝓟 ((seq n).val : Set (X × X))).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ ((seq n).val : Set (X × X))) :=
    Filter.hasBasis_iInf_principal hseq_anti.directed_ge
  let u' : UniformSpace X := UniformSpace.ofCore <| UniformSpace.Core.mk'
    (⨅ n : ℕ, 𝓟 ((seq n).val : Set (X × X)))
    (fun s hs x ↦ by
      obtain ⟨n, -, hn⟩ := hseq_basis.mem_iff.mp hs
      exact hn (refl_mem_uniformity (seq n).property.1))
    (fun s hs ↦ by
      obtain ⟨n, -, hn⟩ := hseq_basis.mem_iff.mp hs
      refine hseq_basis.mem_iff.mpr ⟨n, trivial, fun p hp ↦ hn ?_⟩
      exact (seq n).property.2.symm p.1 p.2 hp)
    (fun s hs ↦ by
      obtain ⟨n, -, hn⟩ := hseq_basis.mem_iff.mp hs
      refine ⟨(seq (n + 1)).val, hseq_basis.mem_iff.mpr ⟨n + 1, trivial, subset_rfl⟩,
        (hseq_comp n).trans hn⟩)
  have hu_le : u ≤ u' :=
    le_iInf fun n ↦ le_principal_iff.mpr (seq n).property.1
  have hcg : (@uniformity X u').IsCountablyGenerated := hseq_basis.isCountablyGenerated
  obtain ⟨I, hIu'⟩ := @UniformSpace.metrizable_uniformity X u' hcg
  have hEu' : E ∈ @uniformity X I.toUniformSpace := by
    rw [hIu']
    exact Filter.mem_iInf_of_mem 0 (mem_principal.mpr hV₀E)
  obtain ⟨δ, hδpos, hδsub⟩ := (@Metric.mem_uniformity_dist X I E).mp hEu'
  let ρ : X → X → ℝ := fun x y ↦ min (@dist X I.toDist x y / δ) 1
  refine ⟨ρ, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro x
    simp [ρ]
  · intro x y
    simp [ρ, @dist_comm X I x y]
  · intro x y z
    dsimp only [ρ]
    by_cases h1 : @dist X I.toDist x y / δ ≤ 1
    · by_cases h2 : @dist X I.toDist y z / δ ≤ 1
      · rw [min_eq_left h1, min_eq_left h2]
        refine (min_le_left _ _).trans ?_
        rw [← add_div]
        exact div_le_div_of_nonneg_right (@dist_triangle X I x y z) hδpos.le
      · rw [min_eq_right (le_of_not_ge h2)]
        exact (min_le_right _ _).trans (le_add_of_nonneg_left (le_min
          (div_nonneg (@dist_nonneg X I x y) hδpos.le) zero_le_one))
    · rw [min_eq_right (le_of_not_ge h1)]
      exact (min_le_right _ _).trans (le_add_of_nonneg_right (le_min
        (div_nonneg (@dist_nonneg X I y z) hδpos.le) zero_le_one))
  · intro x y
    exact ⟨le_min (div_nonneg (@dist_nonneg X I x y) hδpos.le) zero_le_one, min_le_right _ _⟩
  · intro ε hε
    have hmemI : {p : X × X | @dist X I.toDist p.1 p.2 < ε * δ} ∈
        @uniformity X I.toUniformSpace :=
      @Metric.dist_mem_uniformity X I (ε * δ) (mul_pos hε hδpos)
    rw [hIu'] at hmemI
    refine mem_of_superset (hu_le hmemI) fun p hp ↦ ?_
    change min (@dist X I.toDist p.1 p.2 / δ) 1 < ε
    exact lt_of_le_of_lt (min_le_left _ _) ((div_lt_iff₀ hδpos).mpr hp)
  · intro x y hlt
    have h1 : @dist X I.toDist x y / δ < 1 := by
      by_contra hge
      push Not at hge
      have hge' : (1 : ℝ) ≤ min (@dist X I.toDist x y / δ) 1 := le_min hge le_rfl
      exact not_lt_of_ge hge' hlt
    exact hδsub ((div_lt_one hδpos).mp h1)

/-! ### Part 4: Locally Dieudonné-complete Hausdorff topological groups -/

/-- Given a continuous bounded pseudometric `ρ ≤ 1` on `closure U` and a Lipschitz bump `χ`
supported inside `W₂` (`closure W₂ ⊆ U`) with `χ = 1` on `closure W₁ ⊆ closure U`, extend `ρ` to a
continuous pseudometric `ρ̃` on `G` dominating `ρ` on `closure W₁`. -/
theorem exists_extended_pseudometric {G : Type*} [TopologicalSpace G]
    {U W₁ W₂ : Set G} (hUo : IsOpen U) (hclosureW₂_sub_U : closure W₂ ⊆ U)
    (hclosureW₁_sub_U : closure W₁ ⊆ closure U) [Nonempty (closure W₁)]
    {d₀ : G → G → ℝ} (hd₀_bnd : ∀ x y, 0 ≤ d₀ x y ∧ d₀ x y ≤ 1)
    (hd₀_cont : ∀ x₀ : G, ∀ ε : ℝ, 0 < ε → {x : G | d₀ x₀ x < ε} ∈ 𝓝 x₀)
    {χ : G → ℝ} (hχ_lip : ∀ x y : G, |χ x - χ y| ≤ d₀ x y)
    (hχ_bnd : ∀ x : G, 0 ≤ χ x ∧ χ x ≤ 1)
    (hχ_one : ∀ x ∈ closure W₁, χ x = 1)
    (hχ_zero : ∀ x, x ∉ W₂ → χ x = 0)
    {u₀ : UniformSpace (closure U)} (hu₀_top : u₀.toTopologicalSpace = instTopologicalSpaceSubtype)
    {ρ : closure U → closure U → ℝ}
    (hρ_self : ∀ a, ρ a a = 0) (hρ_symm : ∀ a b, ρ a b = ρ b a)
    (hρ_tri : ∀ a b c, ρ a c ≤ ρ a b + ρ b c)
    (hρ_bnd : ∀ a b, 0 ≤ ρ a b ∧ ρ a b ≤ 1)
    (hρ_uc : ∀ ε : ℝ, 0 < ε → {p : closure U × closure U | ρ p.1 p.2 < ε} ∈ @uniformity _ u₀) :
    ∃ rhoTilde : G → G → ℝ,
      (∀ x, rhoTilde x x = 0) ∧
      (∀ x y, rhoTilde x y = rhoTilde y x) ∧
      (∀ x y w, rhoTilde x w ≤ rhoTilde x y + rhoTilde y w) ∧
      (∀ x₀ : G, ∀ ε : ℝ, 0 < ε → {x : G | rhoTilde x₀ x < ε} ∈ 𝓝 x₀) ∧
      (∀ a b : closure U, a.val ∈ closure W₁ → b.val ∈ closure W₁ →
        ρ a b ≤ rhoTilde a.val b.val) := by
  classical
  let f : closure W₁ → G → ℝ := fun z x ↦
    if hx : x ∈ closure U then χ x * ρ ⟨x, hx⟩ ⟨z.val, hclosureW₁_sub_U z.property⟩ else 0
  have hf_bnd : ∀ z x, 0 ≤ f z x ∧ f z x ≤ 1 := fun z x ↦ by
    dsimp only [f]
    split_ifs with hx
    · exact ⟨mul_nonneg (hχ_bnd x).1 (hρ_bnd _ _).1,
        (mul_le_of_le_one_left (hρ_bnd _ _).1 (hχ_bnd x).2).trans (hρ_bnd _ _).2⟩
    · exact ⟨le_rfl, zero_le_one⟩
  let rhoTilde : G → G → ℝ := fun x y ↦ ⨆ z : closure W₁, |f z x - f z y|
  have hrhoTilde_bdd : ∀ x y : G,
      BddAbove (range fun z : closure W₁ ↦ |f z x - f z y|) := fun x y ↦
    ⟨1, by
      rintro _ ⟨z, rfl⟩
      rw [abs_le]
      exact ⟨by linarith [(hf_bnd z x).1, (hf_bnd z y).2],
        by linarith [(hf_bnd z x).2, (hf_bnd z y).1]⟩⟩
  refine ⟨rhoTilde, fun x ↦ by simp [rhoTilde], fun x y ↦ by simp only [rhoTilde, abs_sub_comm],
    fun x y w ↦ ciSup_le fun z ↦
      (abs_sub_le (f z x) (f z y) (f z w)).trans
        (add_le_add (le_ciSup (hrhoTilde_bdd x y) z) (le_ciSup (hrhoTilde_bdd y w) z)),
    ?_, ?_⟩
  · intro x₀ ε hε
    by_cases hx₀U : x₀ ∈ U
    · have hρ_nhds : {a : closure U | ρ ⟨x₀, subset_closure hx₀U⟩ a < ε / 2} ∈
          @nhds (closure U) u₀.toTopologicalSpace ⟨x₀, subset_closure hx₀U⟩ := by
        rw [@UniformSpace.nhds_eq_comap_uniformity (closure U) u₀ ⟨x₀, subset_closure hx₀U⟩]
        exact Filter.mem_comap.mpr
          ⟨{p : closure U × closure U | ρ p.1 p.2 < ε / 2}, hρ_uc (ε / 2) (half_pos hε),
            subset_rfl⟩
      rw [hu₀_top, nhds_subtype_eq_comap] at hρ_nhds
      obtain ⟨O, hOnhds, hOsub⟩ := Filter.mem_comap.mp hρ_nhds
      have hnhds_d₀ : {x : G | d₀ x₀ x < ε / 2} ∈ 𝓝 x₀ := hd₀_cont x₀ (ε / 2) (half_pos hε)
      filter_upwards [hUo.mem_nhds hx₀U, hOnhds, hnhds_d₀] with x hxU hxO hxd₀
      have hle : rhoTilde x₀ x ≤
          d₀ x₀ x + ρ ⟨x₀, subset_closure hx₀U⟩ ⟨x, subset_closure hxU⟩ := by
        refine ciSup_le fun z ↦ ?_
        have hx₀cl : x₀ ∈ closure U := subset_closure hx₀U
        have hxcl : x ∈ closure U := subset_closure hxU
        simp only [f, dite_eq_left hx₀cl, dite_eq_left hxcl]
        let z' : closure U := ⟨z.val, hclosureW₁_sub_U z.property⟩
        calc |χ x₀ * ρ ⟨x₀, hx₀cl⟩ z' - χ x * ρ ⟨x, hxcl⟩ z'|
            = |(χ x₀ - χ x) * ρ ⟨x₀, hx₀cl⟩ z' +
                χ x * (ρ ⟨x₀, hx₀cl⟩ z' - ρ ⟨x, hxcl⟩ z')| := by ring_nf
          _ ≤ |(χ x₀ - χ x) * ρ ⟨x₀, hx₀cl⟩ z'| +
                |χ x * (ρ ⟨x₀, hx₀cl⟩ z' - ρ ⟨x, hxcl⟩ z')| := abs_add_le _ _
          _ = |χ x₀ - χ x| * |ρ ⟨x₀, hx₀cl⟩ z'| +
                |χ x| * |ρ ⟨x₀, hx₀cl⟩ z' - ρ ⟨x, hxcl⟩ z'| := by rw [abs_mul, abs_mul]
          _ ≤ d₀ x₀ x * 1 + 1 * ρ ⟨x₀, hx₀cl⟩ ⟨x, hxcl⟩ := by
              refine add_le_add ?_ ?_
              · exact mul_le_mul (hχ_lip x₀ x)
                  (by rw [abs_of_nonneg (hρ_bnd _ _).1]; exact (hρ_bnd _ _).2)
                  (abs_nonneg _) (hd₀_bnd x₀ x).1
              · have hdiff : |ρ ⟨x₀, hx₀cl⟩ z' - ρ ⟨x, hxcl⟩ z'| ≤
                    ρ ⟨x₀, hx₀cl⟩ ⟨x, hxcl⟩ := by
                  rw [abs_sub_le_iff]
                  exact ⟨by linarith [hρ_tri ⟨x₀, hx₀cl⟩ ⟨x, hxcl⟩ z'],
                    by linarith [hρ_tri ⟨x, hxcl⟩ ⟨x₀, hx₀cl⟩ z',
                      hρ_symm ⟨x, hxcl⟩ ⟨x₀, hx₀cl⟩]⟩
                exact mul_le_mul (by rw [abs_of_nonneg (hχ_bnd x).1]; exact (hχ_bnd x).2)
                  hdiff (abs_nonneg _) zero_le_one
          _ = d₀ x₀ x + ρ ⟨x₀, hx₀cl⟩ ⟨x, hxcl⟩ := by ring
      have hρlt : ρ ⟨x₀, subset_closure hx₀U⟩ ⟨x, subset_closure hxU⟩ < ε / 2 :=
        hOsub (show (⟨x, subset_closure hxU⟩ : closure U).val ∈ O from hxO)
      linarith [hle, hxd₀, hρlt]
    · have hx₀_not : x₀ ∉ closure W₂ := fun h ↦ hx₀U (hclosureW₂_sub_U h)
      filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hx₀_not] with x hx
      have h0 : rhoTilde x₀ x = 0 := by
        have hzero : ∀ z : closure W₁, |f z x₀ - f z x| = 0 := fun z ↦ by
          have h1 : f z x₀ = 0 := by
            dsimp only [f]
            split_ifs with h
            · rw [hχ_zero x₀ (fun hw ↦ hx₀_not (subset_closure hw)), zero_mul]
            · rfl
          have h2 : f z x = 0 := by
            dsimp only [f]
            split_ifs with h
            · rw [hχ_zero x (fun hw ↦ hx (subset_closure hw)), zero_mul]
            · rfl
          simp [h1, h2]
        simp [rhoTilde, hzero]
      exact h0.trans_lt hε
  · intro a b haW₁ hbW₁
    have h1 := le_ciSup (hrhoTilde_bdd a.val b.val) ⟨b.val, hbW₁⟩
    have hfa : f ⟨b.val, hbW₁⟩ a.val = ρ a b := by
      dsimp only [f]
      rw [dite_eq_left a.property, hχ_one a.val haW₁, one_mul]
    have hfb : f ⟨b.val, hbW₁⟩ b.val = 0 := by
      dsimp only [f]
      rw [dite_eq_left b.property, hχ_one b.val hbW₁, one_mul, hρ_self]
    rw [hfa, hfb, sub_zero, abs_of_nonneg (hρ_bnd a b).1] at h1
    exact h1

/-- Every topological group admitting an open neighborhood `U` of `1` whose closure is
Dieudonné complete is complete in its fine uniformity. -/
theorem completeSpace_fineUniformSpace_of_locally_dieudonne_group (G : Type*) [Group G]
    [t : TopologicalSpace G] [IsTopologicalGroup G]
    (hloc : ∃ U : Set G, IsOpen U ∧ (1 : G) ∈ U ∧
      ∃ u₀ : UniformSpace (closure U),
        u₀.toTopologicalSpace = instTopologicalSpaceSubtype ∧ @CompleteSpace (closure U) u₀) :
    @CompleteSpace G (fineUniformSpace G) := by
  classical
  let uR : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have huR_top : uR.toTopologicalSpace = t := rfl
  have : CompletelyRegularSpace G :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨uR, huR_top⟩
  have ht_eq : (fineUniformSpace G).toTopologicalSpace = t :=
    toTopologicalSpace_fineUniformSpace G
  obtain ⟨U, hUo, h1U, u₀, hu₀_top, hComp₀⟩ := hloc
  obtain ⟨V₁, hV₁o, h1V₁, hV₁mul⟩ := exists_open_nhds_one_mul_subset (hUo.mem_nhds h1U)
  obtain ⟨V₂, hV₂o, h1V₂, hV₂mul⟩ := exists_open_nhds_one_mul_subset (hV₁o.mem_nhds h1V₁)
  let V : Set G := V₂ ∩ V₂⁻¹
  have hVo : IsOpen V := hV₂o.inter hV₂o.inv
  have h1V : (1 : G) ∈ V := ⟨h1V₂, by simpa using h1V₂⟩
  have hVsymm : ∀ x ∈ V, x⁻¹ ∈ V := fun x hx ↦ ⟨hx.2, by simpa using hx.1⟩
  have hV4U : ∀ a ∈ V, ∀ b ∈ V, ∀ c ∈ V, ∀ d ∈ V, a * b * c * d ∈ U := fun a ha b hb c hc d hd ↦ by
    have hab : a * b ∈ V₁ := hV₂mul (Set.mul_mem_mul ha.1 hb.1)
    have hcd : c * d ∈ V₁ := hV₂mul (Set.mul_mem_mul hc.1 hd.1)
    simpa [mul_assoc] using hV₁mul (Set.mul_mem_mul hab hcd)
  let W₁ : Set G := V
  let W₂ : Set G := {g : G | ∃ a ∈ V, ∃ b ∈ V, ∃ c ∈ V, g = a * b * c}
  have hclosureW₁_sub : closure W₁ ⊆ {g : G | ∃ a ∈ V, ∃ b ∈ V, g = a * b} := by
    intro x hx
    have hnhds : (fun y : G ↦ y * x⁻¹) ⁻¹' V ∈ 𝓝 x :=
      (continuous_mul_const x⁻¹).continuousAt.preimage_mem_nhds (by simpa using hVo.mem_nhds h1V)
    obtain ⟨w, hwV, hwW₁⟩ := mem_closure_iff_nhds.mp hx _ hnhds
    refine ⟨(w * x⁻¹)⁻¹, hVsymm _ hwV, w, hwW₁, ?_⟩
    group
  have hV_closureW₁_sub_W₂ : ∀ v ∈ V, ∀ w ∈ closure W₁, v * w ∈ W₂ := by
    intro v hv w hw
    obtain ⟨a, ha, b, hb, rfl⟩ := hclosureW₁_sub hw
    exact ⟨v, hv, a, ha, b, hb, by group⟩
  have hclosureW₂_sub_U : closure W₂ ⊆ U := by
    intro x hx
    have hnhds : (fun y : G ↦ y * x⁻¹) ⁻¹' V ∈ 𝓝 x :=
      (continuous_mul_const x⁻¹).continuousAt.preimage_mem_nhds (by simpa using hVo.mem_nhds h1V)
    obtain ⟨w, hwV, a, ha, b, hb, c, hc, rfl⟩ := mem_closure_iff_nhds.mp hx _ hnhds
    have hEq : x = (a * b * c * x⁻¹)⁻¹ * a * b * c := by group
    rw [hEq]
    exact hV4U _ (hVsymm _ hwV) a ha b hb c hc
  have hclosureW₁_sub_U : closure W₁ ⊆ closure U := by
    have hsub : W₁ ⊆ U := fun w hw ↦
      hclosureW₂_sub_U (subset_closure ⟨1, h1V, 1, h1V, w, hw, by group⟩)
    exact closure_mono hsub
  have hE_uR : {p : G × G | p.2 * p.1⁻¹ ∈ V} ∈ @uniformity G uR := by
    change {p : G × G | p.2 * p.1⁻¹ ∈ V} ∈ Filter.comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 1)
    exact Filter.mem_comap.mpr ⟨V, hVo.mem_nhds h1V, subset_rfl⟩
  obtain ⟨d₀, hd₀_self, hd₀_symm, hd₀_tri, hd₀_bnd, hd₀_uc, hd₀_sep⟩ :=
    @exists_bounded_pseudometric_of_mem_uniformity G uR _ hE_uR
  have hd₀_cont : ∀ x₀ : G, ∀ ε : ℝ, 0 < ε → {x : G | d₀ x₀ x < ε} ∈ 𝓝 x₀ := by
    intro x₀ ε hε
    change {x : G | d₀ x₀ x < ε} ∈ @nhds G uR.toTopologicalSpace x₀
    rw [@UniformSpace.nhds_eq_comap_uniformity G uR x₀]
    exact Filter.mem_comap.mpr ⟨{p : G × G | d₀ p.1 p.2 < ε}, hd₀_uc ε hε, subset_rfl⟩
  have h1W₁ : (1 : G) ∈ closure W₁ := subset_closure h1V
  have : Nonempty (closure W₁) := ⟨⟨1, h1W₁⟩⟩
  let χ : G → ℝ := fun x ↦ max 0 (1 - ⨅ w : closure W₁, d₀ w.val x)
  have hχ_bdd : ∀ x : G, BddBelow (range fun w : closure W₁ ↦ d₀ w.val x) := fun x ↦
    ⟨0, by rintro _ ⟨w, rfl⟩; exact (hd₀_bnd w.val x).1⟩
  have hχ_lip : ∀ x y : G, |χ x - χ y| ≤ d₀ x y := fun x y ↦ by
    have hinf : |(⨅ w : closure W₁, d₀ w.val x) - (⨅ w : closure W₁, d₀ w.val y)| ≤ d₀ x y := by
      rw [abs_sub_le_iff]
      constructor
      · rw [sub_le_iff_le_add]
        have h1 : (⨅ w : closure W₁, d₀ w.val x) - d₀ x y ≤ ⨅ w : closure W₁, d₀ w.val y := by
          refine le_ciInf fun w ↦ ?_
          have h2 : ⨅ w' : closure W₁, d₀ w'.val x ≤ d₀ w.val x := ciInf_le (hχ_bdd x) w
          have h3 : d₀ w.val x ≤ d₀ w.val y + d₀ y x := hd₀_tri w.val y x
          rw [hd₀_symm y x] at h3
          linarith
        linarith
      · rw [sub_le_iff_le_add]
        have h1 : (⨅ w : closure W₁, d₀ w.val y) - d₀ x y ≤ ⨅ w : closure W₁, d₀ w.val x := by
          refine le_ciInf fun w ↦ ?_
          have h2 : ⨅ w' : closure W₁, d₀ w'.val y ≤ d₀ w.val y := ciInf_le (hχ_bdd y) w
          have h3 : d₀ w.val y ≤ d₀ w.val x + d₀ x y := hd₀_tri w.val x y
          linarith
        linarith
    dsimp only [χ]
    calc |max 0 (1 - ⨅ w : closure W₁, d₀ w.val x) - max 0 (1 - ⨅ w : closure W₁, d₀ w.val y)|
        = |max (1 - ⨅ w : closure W₁, d₀ w.val x) 0 - max (1 - ⨅ w : closure W₁, d₀ w.val y) 0| :=
          by rw [max_comm 0, max_comm 0]
      _ ≤ |(1 - ⨅ w : closure W₁, d₀ w.val x) - (1 - ⨅ w : closure W₁, d₀ w.val y)| :=
          abs_max_sub_max_le_abs _ _ _
      _ = |(⨅ w : closure W₁, d₀ w.val y) - (⨅ w : closure W₁, d₀ w.val x)| := by ring_nf
      _ = |(⨅ w : closure W₁, d₀ w.val x) - (⨅ w : closure W₁, d₀ w.val y)| := abs_sub_comm _ _
      _ ≤ d₀ x y := hinf
  have hχ_bnd : ∀ x : G, 0 ≤ χ x ∧ χ x ≤ 1 := fun x ↦ by
    refine ⟨le_max_left _ _, max_le zero_le_one ?_⟩
    have hnn : 0 ≤ ⨅ w : closure W₁, d₀ w.val x := le_ciInf fun w ↦ (hd₀_bnd w.val x).1
    linarith
  have hχ_one : ∀ x ∈ closure W₁, χ x = 1 := fun x hx ↦ by
    have hle : ⨅ w : closure W₁, d₀ w.val x ≤ 0 := by
      calc ⨅ w : closure W₁, d₀ w.val x ≤ d₀ x x := ciInf_le (hχ_bdd x) ⟨x, hx⟩
        _ = 0 := hd₀_self x
    have hge : 0 ≤ ⨅ w : closure W₁, d₀ w.val x := le_ciInf fun w ↦ (hd₀_bnd w.val x).1
    have h0 : ⨅ w : closure W₁, d₀ w.val x = 0 := le_antisymm hle hge
    simp [χ, h0]
  have hχ_zero : ∀ x, x ∉ W₂ → χ x = 0 := fun x hx ↦ by
    have hge : 1 ≤ ⨅ w : closure W₁, d₀ w.val x := by
      refine le_ciInf fun w ↦ ?_
      by_contra hlt
      push Not at hlt
      have hmemV : x * w.val⁻¹ ∈ V := hd₀_sep w.val x hlt
      have : x ∈ W₂ := by
        have := hV_closureW₁_sub_W₂ (x * w.val⁻¹) hmemV w.val w.property
        simpa [mul_assoc] using this
      exact hx this
    dsimp only [χ]
    exact max_eq_left (by linarith)
  refine @CompleteSpace.mk G (fineUniformSpace G) fun {ℱ} hℱ ↦ ?_
  have hℱR : @Cauchy G uR ℱ := ⟨hℱ.1, hℱ.2.trans (fineUniformSpace_le huR_top.ge)⟩
  have hprodV : {p : G × G | p.2 * p.1⁻¹ ∈ V} ∈ ℱ ×ˢ ℱ := hℱR.2 hE_uR
  obtain ⟨A, hAF, hAA⟩ := mem_prod_self_iff.mp hprodV
  have : ℱ.NeBot := hℱ.1
  obtain ⟨g₀, hg₀A⟩ := Filter.nonempty_of_mem hAF
  let 𝒢 : Filter G := Filter.map (· * g₀⁻¹) ℱ
  have h𝒢_cauchy : @Cauchy G (fineUniformSpace G) 𝒢 :=
    @Cauchy.map G G (fineUniformSpace G) (fineUniformSpace G) ℱ (· * g₀⁻¹) hℱ
      (uniformContinuous_of_continuous_fineUniformSpace (uY := fineUniformSpace G)
        (by rw [ht_eq]; exact continuous_mul_const g₀⁻¹))
  have hW₁G : closure W₁ ∈ 𝒢 := by
    rw [Filter.mem_map]
    refine mem_of_superset hAF fun x hxA ↦ subset_closure (hAA (mk_mem_prod hg₀A hxA))
  have hUG : closure U ∈ 𝒢 := mem_of_superset hW₁G hclosureW₁_sub_U
  let 𝒢₀ : Filter (closure U) := Filter.comap Subtype.val 𝒢
  have h𝒢₀_neBot : 𝒢₀.NeBot := Filter.comap_neBot fun s hs ↦ by
    have : 𝒢.NeBot := h𝒢_cauchy.1
    obtain ⟨x, hxS, hxU⟩ := Filter.nonempty_of_mem (inter_mem hs hUG)
    exact ⟨⟨x, hxU⟩, hxS⟩
  have h𝒢₀_cauchy : @Cauchy (closure U) u₀ 𝒢₀ := by
    refine ⟨h𝒢₀_neBot, ?_⟩
    intro E hE
    obtain ⟨ρ, hρ_self, hρ_symm, hρ_tri, hρ_bnd, hρ_uc, hρ_sep⟩ :=
      @exists_bounded_pseudometric_of_mem_uniformity (closure U) u₀ E hE
    obtain ⟨rhoTilde, hr_self, hr_symm, hr_tri, hr_cont, hr_dom⟩ :=
      exists_extended_pseudometric hUo hclosureW₂_sub_U hclosureW₁_sub_U hd₀_bnd hd₀_cont
        hχ_lip hχ_bnd hχ_one hχ_zero hu₀_top hρ_self hρ_symm hρ_tri hρ_bnd hρ_uc
    obtain ⟨B, hBG, hBdiam⟩ := exists_mem_diameter_lt_of_cauchy_fine h𝒢_cauchy rhoTilde
      hr_self hr_symm hr_tri hr_cont one_pos
    let B' : Set (closure U) := Subtype.val ⁻¹' (B ∩ closure W₁)
    have hB'mem : B' ∈ 𝒢₀ := Filter.preimage_mem_comap (inter_mem hBG hW₁G)
    refine Filter.mem_of_superset (Filter.prod_mem_prod hB'mem hB'mem) ?_
    rintro ⟨a, b⟩ ⟨⟨haB, haW₁⟩, ⟨hbB, hbW₁⟩⟩
    exact hρ_sep a b (lt_of_le_of_lt (hr_dom a b haW₁ hbW₁) (hBdiam a.val haB b.val hbB))
  obtain ⟨x₀, hx₀⟩ := @CompleteSpace.complete (closure U) u₀ hComp₀ 𝒢₀ h𝒢₀_cauchy
  rw [hu₀_top] at hx₀
  have h𝒢_conv : 𝒢 ≤ 𝓝 x₀.val := by
    have hval := continuous_subtypeVal.tendsto x₀
    have hmap : Filter.map Subtype.val 𝒢₀ = 𝒢 :=
      Filter.map_comap_of_mem (by simpa [Subtype.range_val] using hUG)
    rw [← hmap]
    exact hval.comp hx₀
  refine ⟨x₀.val * g₀, ?_⟩
  rw [ht_eq]
  have hmul := (continuous_mul_const g₀).tendsto x₀.val
  have hcomp : Tendsto ((· * g₀) ∘ (· * g₀⁻¹)) ℱ (𝓝 (x₀.val * g₀)) := hmul.comp h𝒢_conv
  have hfeq : ((· * g₀) ∘ (· * g₀⁻¹) : G → G) = id := by
    ext x; simp
  rwa [hfeq] at hcomp

end TopologyByExample.OpenProblems.Solutions.DieudonneComplete
