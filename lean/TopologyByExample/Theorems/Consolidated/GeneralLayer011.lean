/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, David R. MacIver,
  Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Logic.Function.DependsOn
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.ProductMeasure
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.PartitionOfUnity
public import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Moves
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SparseTwin012
public import TopologyByExample.Spaces.SparseTwin013
public import TopologyByExample.Spaces.SparseTwin043
public import TopologyByExample.Theorems.DeLaVega.GdeltaDensity
public import TopologyByExample.Theorems.DowkerAlephTwo.Space
public import TopologyByExample.Theorems.RemainderParovicenko
public import TopologyByExample.Theorems.SparseTwin049
public import TopologyByExample.Theorems.SparseTwin051
public import TopologyByExample.Theorems.SparseTwin089
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer011`

DAG-level domain-clustered bundle of 14 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CountableCofinalityOrdinals.lean
section _Consolidated_001

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.CountableCofinalityOrdinals`
-/

end _Consolidated_001

-- Source: CpLindelofDegree/CardinalBounds.lean
section _Consolidated_002

/-!
# Infinite cardinal bounds for covers

An open cover of a product of a space with a compact set is reduced first to finite
subcovers of individual compact fibres. The Lindelöf degree of the space bounds the
number of fibres whose open neighborhoods suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Topology
open TopologyByExample.OpenProblems
namespace TopologyByExample.OpenProblems.Solutions.CpLindelofDegree

/-- An infinite cardinal bounding the sizes of the chosen families. -/
abbrev Bound := {κ : Cardinal.{0} // ℵ₀ ≤ κ}
variable (κ : Bound)

/-- The given set has cardinality at most the indicated bound. -/
def Small {α : Type} (S : Set α) : Prop := #S ≤ κ.val

/-- A countable set satisfies every infinite cardinal bound. -/
theorem Small.of_countable {α : Type} {S : Set α} (h : S.Countable) : Small κ S :=
  (le_aleph0_iff_set_countable.mpr h).trans κ.property

/-- Images preserve the cardinal bound. -/
theorem Small.image {α β : Type} {S : Set α} (h : Small κ S) (f : α → β) :
    Small κ (f '' S) := mk_image_le.trans h

/-- A union satisfies the bound when both the index set and each member do. -/
theorem Small.iUnion {ι α : Type} (F : ι → Set α) (H : #ι ≤ κ.val)
    (h : ∀ i, Small κ (F i)) : Small κ (⋃ i, F i) :=
  (mk_iUnion_le F).trans ((mul_le_mul' H (ciSup_le' h)).trans (mul_eq_self κ.prop).le)

/-- A union of two sets satisfying the bound satisfies it too. -/
theorem Small.union {α : Type} {S T : Set α} (hs : Small κ S) (ht : Small κ T) :
    Small κ (S ∪ T) :=
  (mk_union_le S T).trans ((add_le_add hs ht).trans (add_eq_self κ.prop).le)

/-- Images of pairs of elements from bounded families satisfy the same bound. -/
theorem Small.image2 {α β γ : Type} {S : Set α} {T : Set β} (hs : Small κ S) (ht : Small κ T)
    (f : α → β → γ) : Small κ (image2 f S T) := by
  have eq : Set.image2 f S T = ⋃ a : S, f a.val '' T := by ext; simp [mem_image2]
  rw [eq]
  exact Small.iUnion κ _ hs (fun a => Small.image κ ht (f a.val))

/-- Inverse images under an injection preserve the bound. -/
theorem Small.preimage_inj {α β : Type} {S : Set β} (hs : Small κ S) (f : α → β)
    (hf : Function.Injective f) : Small κ (f ⁻¹' S) :=
  (mk_le_of_injective (f := fun x : (f ⁻¹' S) => (⟨f x.val, x.property⟩ : S))
    (fun _ _ e => Subtype.ext (hf (congrArg Subtype.val e)))).trans hs

/-- Select a subcover from an indexed open cover using the Lindelöf degree. -/
theorem index_cover {X J : Type} [TopologicalSpace X] (hd : topLindelofDegree X ≤ κ.val)
    (U : J → Set X) (ho : ∀ j, IsOpen (U j)) (hc : Set.univ ⊆ ⋃ j, U j) :
    ∃ S : Set J, Small κ S ∧ (univ : Set X) ⊆ ⋃ j ∈ S, U j := by
  classical
  obtain ⟨V, hv, hs, hcV⟩ :=
    Solutions.TbeOp0521.exists_subcover_le_topLindelofDegree
    (range U) (fun _ ⟨j, hj⟩ => hj ▸ ho j)
    (by simpa only [sUnion_range] using eq_univ_of_univ_subset hc)
  choose r hr using (fun v : V => hv v.property)
  refine ⟨range r, mk_range_le.trans (hs.trans hd), ?_⟩
  intro x _
  have hmem : x ∈ ⋃₀ V := hcV ▸ mem_univ x
  obtain ⟨v, hv, hx⟩ := hmem
  exact mem_iUnion₂.mpr ⟨r ⟨v, hv⟩, mem_range_self _, (hr ⟨v, hv⟩).symm ▸ hx⟩

/-- A compact factor preserves an infinite bound on open subcovers. -/
theorem product_cover {X Y J : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hd : topLindelofDegree X ≤ κ.val) (K : Set Y) (hK : IsCompact K)
    (U : J → Set (X × Y)) (ho : ∀ j, IsOpen (U j)) (hc : (univ : Set X) ×ˢ K ⊆ ⋃ j, U j) :
    ∃ S : Set J, Small κ S ∧ (univ : Set X) ×ˢ K ⊆ ⋃ j ∈ S, U j := by
  classical
  have select (x : X) : ∃ (F : Finset J) (V : Set X), IsOpen V ∧ x ∈ V ∧
      V ×ˢ K ⊆ ⋃ j ∈ F, U j := by
    have comp : IsCompact ({x} ×ˢ K) := isCompact_singleton.prod hK
    obtain ⟨F, hF⟩ := comp.elim_finite_subcover U ho (fun p hp => hc ⟨trivial, hp.2⟩)
    obtain ⟨V, W, hV, -, hx, hw, hVW⟩ := generalized_tube_lemma isCompact_singleton hK
      (isOpen_iUnion fun j => isOpen_iUnion fun _ => ho j) hF
    exact ⟨F, V, hV, hx rfl, fun p hp => hVW ⟨hp.1, hw hp.2⟩⟩
  choose F V hV hx hcov using select
  obtain ⟨S, hs, hS⟩ := index_cover κ hd V hV (fun x _ => mem_iUnion.mpr ⟨x, hx x⟩)
  refine ⟨⋃ x : S, (F x.val : Set J), Small.iUnion κ _ hs (fun x =>
    Small.of_countable κ (F x.val).finite_toSet.countable), ?_⟩
  rintro ⟨x, y⟩ ⟨-, hy⟩
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (hS (mem_univ x))
  obtain ⟨j, hj, hxy⟩ := mem_iUnion₂.mp (hcov z (show (x, y) ∈ V z ×ˢ K from ⟨hxz, hy⟩))
  exact mem_iUnion₂.mpr ⟨j, mem_iUnion.mpr ⟨⟨z, hz⟩, hj⟩, hxy⟩

end TopologyByExample.OpenProblems.Solutions.CpLindelofDegree

end

end _Consolidated_002

-- Source: DieudonneComplete.lean
section _Consolidated_003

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

This infrastructure is used to resolve `TBE-OP-1914` (Arhangel'skii–Tkachenko Open Problem 3.2.2).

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

end

end _Consolidated_003

-- Source: DowkerAlephTwo/Space.lean
section _Consolidated_004

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DowkerAlephTwo.Space`
-/

end _Consolidated_004

-- Source: Kulesza/Metrizable.lean
section _Consolidated_005

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.Kulesza.Metrizable`
-/

end _Consolidated_005

-- Source: ScottBool/Bridge.lean
section _Consolidated_006

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.ScottBoolBridge`
-/

end _Consolidated_006

-- Source: TbeOp0080/GdeltaDensity.lean
section _Consolidated_007

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DeLaVega.GdeltaDensity`
-/

end _Consolidated_007

-- Source: TbeOp0265/RegularOpenStone.lean
section _Consolidated_008

/-!
# Compatibility shim

Re-exports `TopologyByExample.Spaces.DowVanMillEDDowker.RegularOpenStone`
-/

end _Consolidated_008

-- Source: TbeOp0688/OneSided.lean
section _Consolidated_009

/-!
# The two real orientations of a free ultrafilter on the Sorgenfrey line

If an ultrafilter on `ℝ` contains no singleton and converges in the usual topology to `a`, then
exactly one of `t` and `-t` converges in the Sorgenfrey line along it (to `a`, respectively
`-a`). This is a helper for TBE-OP-0688.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology
open TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0688

private theorem lift_iff {F : Filter ℝ} [F.NeBot] (g : ℝ → ℝ) {a : ℝ}
    (ha : Tendsto g F (𝓝 a)) (b : SorgenfreyLine) :
    Tendsto (fun x => toReal.symm (g x)) F (𝓝 b) ↔
      toReal b = a ∧ ∀ᶠ x in F, a ≤ g x := by
  rw [nhds_eq_comap, tendsto_comap_iff]
  simp only [Function.comp_def, RingEquiv.apply_symm_apply, nhdsWithin, tendsto_inf,
    tendsto_principal, mem_Ici]
  constructor
  · rintro ⟨hb, hF⟩
    obtain rfl := tendsto_nhds_unique ha hb
    exact ⟨rfl, hF⟩
  · rintro ⟨he, hF⟩
    rw [he]
    exact ⟨ha, hF⟩

/-- Of the increasing and decreasing real parametrizations of the Sorgenfrey line,
exactly one converges along a free ultrafilter having a usual real limit. -/
theorem one_sided (F : Ultrafilter ℝ) (a : ℝ) (ha : (F : Filter ℝ) ≤ 𝓝 a)
    (hfree : ∀ x : ℝ, ({x}ᶜ : Set ℝ) ∈ (F : Filter ℝ)) :
    (Tendsto (fun x : ℝ => toReal.symm x) F (𝓝 (toReal.symm a)) ∧
      ∀ z : SorgenfreyLine, ¬ Tendsto (fun x : ℝ => toReal.symm (-x)) F (𝓝 z)) ∨
    (Tendsto (fun x : ℝ => toReal.symm (-x)) F (𝓝 (toReal.symm (-a))) ∧
      ∀ z : SorgenfreyLine, ¬ Tendsto (fun x : ℝ => toReal.symm x) F (𝓝 z)) := by
  have h₁ : Tendsto (fun x : ℝ => x) F (𝓝 a) := tendsto_id'.mpr ha
  have h₂ : Tendsto (fun x : ℝ => -x) F (𝓝 (-a)) := h₁.neg
  have hn : ∀ᶠ x in (F : Filter ℝ), x ≠ a := hfree a
  rcases F.mem_or_compl_mem (Ici a) with hp | hm
  · refine .inl ⟨(lift_iff _ h₁ _).mpr ⟨by simp, hp⟩, ?_⟩
    intro z hz
    have hl := ((lift_iff _ h₂ z).mp hz).2
    have hr : ∀ᶠ x in (F : Filter ℝ), a ≤ x := hp
    obtain ⟨x, hx, hx', hx''⟩ := (hn.and (hr.and hl)).exists
    exact hx (hx'.antisymm' (neg_le_neg_iff.mp hx''))
  · have hn' : ∀ᶠ x in (F : Filter ℝ), x < a := by
      filter_upwards [show (Ici a)ᶜ ∈ (F : Filter ℝ) from hm] with x hx
      exact lt_of_not_ge hx
    refine .inr ⟨(lift_iff _ h₂ _).mpr ⟨by simp, hn'.mono fun x hx => neg_le_neg hx.le⟩, ?_⟩
    intro z hz
    have hl := ((lift_iff _ h₁ z).mp hz).2
    obtain ⟨x, hx, hx'⟩ := (hn'.and hl).exists
    exact hx.not_ge hx'

end TopologyByExample.OpenProblems.Solutions.TbeOp0688

end

end _Consolidated_009

-- Source: TbeOp1491/CountableDependence.lean
section _Consolidated_010

/-!
# Countable dependence on powers of the Sorgenfrey line

Every power `J → ℝₗ` of the Sorgenfrey line satisfies the countable chain condition. Instead of
the usual `Δ`-system argument for products of separable spaces, we use the product of Gaussian
probability measures: every nonempty open set contains a basic cylinder `∏_{j ∈ F} [a j, b j)`,
which has positive measure, and a disjoint family of sets of positive measure is countable.
Consequently every clopen subset of `J → ℝₗ` depends on countably many coordinates, and so does
every continuous map `(J → ℝₗ) → ℝₗ`. Coordinate-dependence arguments of this kind underlie
Ridderbos's reduction of group structures on powers to powers of exponent the `π`-weight.

## Main results

* `countable_of_pairwise_disjoint`: the countable chain condition for `J → ℝₗ`.
* `exists_countable_dependsOn_of_isClopen`: a clopen set depends on countably many coordinates.
* `exists_countable_dependsOn_of_continuous`: so does a continuous map `(J → ℝₗ) → ℝₗ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function MeasureTheory ProbabilityTheory
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1491

open TopologyByExample.SorgenfreyLine


variable {J : Type*}

/-- The basic cylinder of the points `x` with `x j ∈ [a j, b j)` for every `j ∈ F`. -/
noncomputable def basicCylinder (F : Finset J) (a b : J → ℝₗ) : Set (J → ℝₗ) :=
  (F : Set J).pi fun j => Ico (a j) (b j)

/-- Every open set contains a basic cylinder around each of its points. -/
theorem exists_basicCylinder_subset {U : Set (J → ℝₗ)} (hU : IsOpen U) {x : J → ℝₗ}
    (hx : x ∈ U) :
    ∃ F : Finset J, ∃ b : J → ℝₗ, (∀ j, x j < b j) ∧ basicCylinder F x b ⊆ U := by
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU x hx
  have : ∀ j, ∃ y, x j < y ∧ (j ∈ I → Ico (x j) y ⊆ u j) := by
    intro j
    by_cases hj : j ∈ I
    · obtain ⟨y, hy, h⟩ := SorgenfreyLine.isOpen_iff.1 (hu j hj).1 (x j) (hu j hj).2
      exact ⟨y, hy, fun _ => h⟩
    · obtain ⟨y, hy⟩ := exists_gt (x j)
      exact ⟨y, hy, fun h => absurd h hj⟩
  choose b hb hbu using this
  exact ⟨I, b, hb, fun z hz => hsub fun j hj => hbu j hj (hz j hj)⟩

/-- The Borel `σ`-algebra of the real line, transported to the Sorgenfrey line (it is only used
as an auxiliary measurable structure). -/
@[instance_reducible] noncomputable def sorgenfreyMeasurableSpace : MeasurableSpace ℝₗ :=
  inferInstanceAs (MeasurableSpace ℝ)

attribute [local instance] sorgenfreyMeasurableSpace

/-- Half-open intervals are measurable for `sorgenfreyMeasurableSpace`. -/
theorem measurableSet_Ico_sorgenfrey (a b : ℝₗ) : MeasurableSet (Ico a b) :=
  (measurableSet_Ico : MeasurableSet (Ico (toReal a) (toReal b)))

/-- The standard Gaussian measure, as a probability measure on the Sorgenfrey line. -/
noncomputable def gaussianMeasure : Measure ℝₗ := gaussianReal 0 1

local instance : IsProbabilityMeasure gaussianMeasure :=
  inferInstanceAs (IsProbabilityMeasure (gaussianReal 0 1))

/-- A nondegenerate half-open interval has positive Gaussian measure. -/
theorem gaussianMeasure_Ico_pos {a b : ℝₗ} (h : a < b) : 0 < gaussianMeasure (Ico a b) := by
  have hv : (volume : Measure ℝ) (Ico (toReal a) (toReal b)) ≠ 0 := by
    rw [Real.volume_Ico]; simpa using (toReal_lt_toReal.2 h)
  exact pos_iff_ne_zero.2 fun h0 => hv (gaussianReal_absolutelyContinuous' 0 one_ne_zero h0)

/-- A basic cylinder has positive measure for the product of Gaussian measures. -/
theorem infinitePi_basicCylinder_pos (F : Finset J) {a b : J → ℝₗ} (h : ∀ j, a j < b j) :
    0 < Measure.infinitePi (fun _ : J => gaussianMeasure) (basicCylinder F a b) := by
  have := Measure.infinitePi_pi (μ := fun _ : J => gaussianMeasure) (s := F)
    (t := fun j => Ico (a j) (b j)) (fun j _ => measurableSet_Ico_sorgenfrey _ _)
  rw [basicCylinder, this]
  exact pos_iff_ne_zero.2
    (Finset.prod_ne_zero_iff.2 fun j _ => (gaussianMeasure_Ico_pos (h j)).ne')

/-- Basic cylinders are measurable for the product `σ`-algebra. -/
theorem measurableSet_basicCylinder (F : Finset J) (a b : J → ℝₗ) :
    MeasurableSet (basicCylinder F a b) :=
  MeasurableSet.pi F.countable_toSet fun _ _ => measurableSet_Ico_sorgenfrey _ _

/-- Every power of the Sorgenfrey line satisfies the countable chain condition: a family of
pairwise disjoint nonempty open sets is countable. Each member contains a basic cylinder, and
basic cylinders have positive measure for the product of Gaussian measures. -/
theorem countable_of_pairwise_disjoint {ι : Type*} (U : ι → Set (J → ℝₗ))
    (hU : ∀ i, IsOpen (U i)) (hne : ∀ i, (U i).Nonempty) (hd : Pairwise (Disjoint on U)) :
    Countable ι := by
  have h : ∀ i, ∃ F : Finset J, ∃ a b : J → ℝₗ,
      (∀ j, a j < b j) ∧ basicCylinder F a b ⊆ U i := by
    intro i
    obtain ⟨x, hx⟩ := hne i
    obtain ⟨F, b, hb, hs⟩ := exists_basicCylinder_subset (hU i) hx
    exact ⟨F, x, b, hb, hs⟩
  choose F a b hab hs using h
  have := Measure.countable_meas_pos_of_disjoint_iUnion
    (μ := Measure.infinitePi (fun _ : J => gaussianMeasure))
    (fun i => measurableSet_basicCylinder (F i) (a i) (b i))
    (fun i k hik => (hd hik).mono (hs i) (hs k))
  exact countable_univ_iff.1 (this.mono fun i _ => infinitePi_basicCylinder_pos (F i) (hab i))

/-- Basic cylinders are open. -/
theorem isOpen_basicCylinder (F : Finset J) (a b : J → ℝₗ) : IsOpen (basicCylinder F a b) :=
  isOpen_set_pi F.finite_toSet fun _ _ => isOpen_Ico _ _

/-- The corner `a` belongs to the basic cylinder `basicCylinder F a b` when `a < b`. -/
theorem self_mem_basicCylinder (F : Finset J) {a b : J → ℝₗ} (h : ∀ j, a j < b j) :
    a ∈ basicCylinder F a b :=
  fun j _ => ⟨le_rfl, h j⟩

/-- Every clopen subset of a power of the Sorgenfrey line depends on countably many
coordinates: it is the closure of the union of a maximal disjoint family of basic cylinders
inside it, which is countable by the countable chain condition. -/
theorem exists_countable_dependsOn_of_isClopen {C : Set (J → ℝₗ)} (hC : IsClopen C) :
    ∃ A : Set J, A.Countable ∧ DependsOn (· ∈ C) A := by
  classical
  -- a maximal disjoint family of basic cylinders inside `C`
  let B : Set (Set (J → ℝₗ)) :=
    {V | ∃ F : Finset J, ∃ a b : J → ℝₗ, (∀ j, a j < b j) ∧ V = basicCylinder F a b ∧ V ⊆ C}
  let S : Set (Set (Set (J → ℝₗ))) := {𝓕 | 𝓕 ⊆ B ∧ 𝓕.PairwiseDisjoint id}
  obtain ⟨𝓕, h𝓕⟩ := zorn_subset S fun c hcS hc => by
    refine ⟨⋃₀ c, ⟨sUnion_subset fun 𝓖 h𝓖 => (hcS h𝓖).1, ?_⟩, fun _ => subset_sUnion_of_mem⟩
    rintro V ⟨𝓖, h𝓖, hV⟩ W ⟨𝓗, h𝓗, hW⟩ hVW
    rcases hc.total h𝓖 h𝓗 with h | h
    · exact (hcS h𝓗).2 (h hV) hW hVW
    · exact (hcS h𝓖).2 hV (h hW) hVW
  have hB : ∀ V ∈ 𝓕, ∃ F : Finset J, ∃ a b : J → ℝₗ,
      (∀ j, a j < b j) ∧ V = basicCylinder F a b ∧ V ⊆ C :=
    fun V hV => h𝓕.prop.1 hV
  choose! F a b hab hV hVC using hB
  have hcount : 𝓕.Countable := by
    have := countable_of_pairwise_disjoint (fun V : 𝓕 => (V : Set (J → ℝₗ)))
      (fun V => (hV V V.prop).symm ▸ isOpen_basicCylinder _ _ _)
      (fun V => (hV V V.prop).symm ▸ ⟨_, self_mem_basicCylinder _ (hab V V.prop)⟩)
      (fun V W hVW => h𝓕.prop.2 V.prop W.prop (Subtype.coe_ne_coe.2 hVW))
    exact countable_coe_iff.1 this
  refine ⟨⋃ V ∈ 𝓕, (F V : Set J), hcount.biUnion fun V _ => (F V).countable_toSet, ?_⟩
  set A := ⋃ V ∈ 𝓕, (F V : Set J)
  -- the union `W` of the family depends on `A`
  have hW : ∀ z z' : J → ℝₗ, (∀ j ∈ A, z j = z' j) → z ∈ ⋃₀ 𝓕 → z' ∈ ⋃₀ 𝓕 := by
    rintro z z' hzz' ⟨V, hV𝓕, hzV⟩
    refine ⟨V, hV𝓕, ?_⟩
    rw [hV V hV𝓕] at hzV ⊢
    intro j hj
    rw [← hzz' j (mem_biUnion hV𝓕 hj)]
    exact hzV j hj
  -- `W` is dense in `C`
  have hdense : C ⊆ closure (⋃₀ 𝓕) := by
    intro x hx
    rw [mem_closure_iff]
    intro o ho hxo
    obtain ⟨G, c, hc, hGc⟩ := exists_basicCylinder_subset (ho.inter hC.isOpen) ⟨hxo, hx⟩
    by_contra hdisj
    have hmem : basicCylinder G x c ∈ B := ⟨G, x, c, hc, rfl, hGc.trans inter_subset_right⟩
    have hnot : basicCylinder G x c ∉ 𝓕 := fun h => hdisj
      ⟨x, hGc (self_mem_basicCylinder G hc) |>.1, ⟨_, h, self_mem_basicCylinder G hc⟩⟩
    have hins : insert (basicCylinder G x c) 𝓕 ∈ S := by
      refine ⟨insert_subset hmem h𝓕.prop.1, h𝓕.prop.2.insert fun V hV _ => ?_⟩
      refine disjoint_left.2 fun z hz hzV => hdisj ⟨z, (hGc hz).1, ⟨V, hV, hzV⟩⟩
    exact hnot (h𝓕.2 hins (subset_insert _ _) (mem_insert _ _))
  intro x y hxy
  apply propext
  suffices ∀ x y : J → ℝₗ, (∀ j ∈ A, x j = y j) → x ∈ C → y ∈ C from
    ⟨this x y hxy, this y x fun j hj => (hxy j hj).symm⟩
  intro x y hxy hx
  rw [← hC.isClosed.closure_eq]
  refine closure_mono (sUnion_subset fun V hV => hVC V hV) ?_
  rw [mem_closure_iff]
  intro o ho hyo
  obtain ⟨G, c, hc, hGc⟩ := exists_basicCylinder_subset ho hyo
  obtain ⟨z, hzN, hzW⟩ := mem_closure_iff.1 (hdense hx)
    (basicCylinder (G.filter (· ∈ A)) y c) (isOpen_basicCylinder _ _ _) fun j hj => by
      rw [Finset.coe_filter] at hj
      rw [hxy j hj.2]
      exact ⟨le_rfl, hc j⟩
  refine ⟨fun j => if j ∈ A then z j else y j, hGc fun j hj => ?_,
    hW z _ (fun j hj => by simp [hj]) hzW⟩
  by_cases hjA : j ∈ A
  · simp only [hjA, ite_true]
    exact hzN j (Finset.mem_coe.2 (Finset.mem_filter.2 ⟨Finset.mem_coe.1 hj, hjA⟩))
  · simp only [hjA, ite_false]
    exact ⟨le_rfl, hc j⟩

/-- Every continuous map from a power of the Sorgenfrey line to the Sorgenfrey line depends on
countably many coordinates: the clopen rays `(-∞, q)`, `q` rational, separate points. -/
theorem exists_countable_dependsOn_of_continuous {f : (J → ℝₗ) → ℝₗ} (hf : Continuous f) :
    ∃ A : Set J, A.Countable ∧ DependsOn f A := by
  have h := fun q : ℚ =>
    exists_countable_dependsOn_of_isClopen ((isClopen_Iio (q : ℝₗ)).preimage hf)
  choose A hA hdep using h
  refine ⟨⋃ q, A q, countable_iUnion hA, ?_⟩
  have key : ∀ x y : J → ℝₗ, (∀ j ∈ ⋃ q, A q, x j = y j) → ¬ f x < f y := by
    intro x y hxy hlt
    obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hlt
    have : (x ∈ f ⁻¹' Iio (q : ℝₗ)) = (y ∈ f ⁻¹' Iio (q : ℝₗ)) :=
      hdep q fun j hj => hxy j (mem_iUnion_of_mem q hj)
    exact (lt_asymm hqy) (this ▸ hxq : y ∈ f ⁻¹' Iio (q : ℝₗ))
  intro x y hxy
  exact le_antisymm (not_lt.1 (key y x fun j hj => (hxy j hj).symm)) (not_lt.1 (key x y hxy))

end TopologyByExample.OpenProblems.Solutions.TbeOp1491

end

end _Consolidated_010

-- Source: TbeOp1778/Moves.lean
section _Consolidated_011

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Moves`
-/

end _Consolidated_011

-- Source: TbeOp2203/Local.lean
section _Consolidated_012

/-!
# Local dependence of maps into the remainder

We prove the two-factor case with target ℕ* of Theorem 4 of I. Farah,
*Nonhomogeneity in products with βℕ-spaces* (doi:10.1016/j.topol.2007.02.012).
Each clopen test of the values of a map on a compact product admits an infinite
subsequence of identical rows along any sequence of first coordinates. Countable
clopen separation in ℕ* allows us to test infinitely many disjoint regions at once.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2203

local notation "S" => StoneCechRemainder

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
variable {f : A × B → S}

/-- A clopen test is constant along an infinite subsequence of rows, uniformly in
the column. At a cluster point a single neighborhood works for every column. -/
private theorem equal_rows [CompactSpace A] [CompactSpace B]
    (hf : Continuous f) (C : Clopens S) (x : ℕ → A) :
    ∃ k : ℕ → ℕ, StrictMono k ∧
      ∀ i j y, f (x (k i), y) ∈ C ↔ f (x (k j), y) ∈ C := by
  obtain ⟨a, ha⟩ := exists_clusterPt_of_compactSpace (map x atTop)
  let g : A × B → S := fun p ↦ f (a, p.2)
  have hg : Continuous g := hf.comp (continuous_const.prodMk continuous_snd)
  have ho : IsOpen {p | f p ∈ C ↔ g p ∈ C} := by
    have h := C.isClopen.preimage hf
    have h' := C.isClopen.preimage hg
    convert ((h.inter h').union (h.compl.inter h'.compl)).isOpen using 1
    ext p
    simp only [mem_ofPred_eq, mem_union, mem_inter_iff, mem_compl_iff, mem_preimage]
    tauto
  obtain ⟨u, v, hu, -, hau, hv, huv⟩ :=
    generalized_tube_lemma (isCompact_singleton (x := a)) isCompact_univ ho (by
      rintro ⟨z, y⟩ ⟨hz : z = a, -⟩
      subst z
      exact Iff.rfl)
  have hfreq : ∃ᶠ z in map x atTop, z ∈ u :=
    ha.frequently (hu.mem_nhds (hau (mem_singleton a)))
  obtain ⟨k, hk, hk'⟩ := extraction_of_frequently_atTop (frequently_map.mp hfreq)
  have hrow (i : ℕ) (y : B) : f (x (k i), y) ∈ C ↔ f (a, y) ∈ C :=
    huv (show (x (k i), y) ∈ u ×ˢ v from ⟨hk' i, hv (mem_univ _)⟩)
  exact ⟨k, hk, fun i j y ↦ (hrow i y).trans (hrow j y).symm⟩

/-- Two disjoint countable families can be tested simultaneously. -/
private theorem separate (U V : ℕ → Clopens S)
    (h : ∀ i j, Disjoint (U i : Set S) (V j)) :
    ∃ C : Clopens S, (∀ i, (U i : Set S) ⊆ C) ∧ (∀ i, (V i : Set S) ⊆ (C : Set S)ᶜ) := by
  obtain ⟨C, hC, hC'⟩ := StoneCechRemainder.countableSeparation U V
    (disjoint_iUnion_left.mpr fun i ↦ disjoint_iUnion_right.mpr (h i))
  exact ⟨C, fun i ↦ (subset_iUnion _ i).trans hC, fun i ↦ (subset_iUnion _ i).trans hC'⟩

/-- Separate the even and odd shells. -/
private theorem alternate {U : ℕ → Clopens S}
    (h : ∀ i j, i ≠ j → Disjoint (U i : Set S) (U j)) :
    ∃ C : Clopens S, (∀ i, (U (2 * i) : Set S) ⊆ C) ∧
      (∀ i, (U (2 * i + 1) : Set S) ⊆ (C : Set S)ᶜ) :=
  separate (fun i ↦ U (2 * i)) (fun i ↦ U (2 * i + 1)) fun i j ↦ h _ _ (by omega)

/-- Retain infinitely many shells inside one clopen set missing a prescribed point. -/
private theorem thin (s : S) {U : ℕ → Clopens S}
    (h : ∀ i j, i ≠ j → Disjoint (U i : Set S) (U j)) :
    ∃ (k : ℕ → ℕ) (C : Clopens S), StrictMono k ∧ s ∉ C ∧ ∀ i, (U (k i) : Set S) ⊆ C := by
  obtain ⟨C, h₀, h₁⟩ := alternate h
  by_cases hs : s ∈ C
  · exact ⟨fun i ↦ 2 * i + 1, ⟨_, C.isClopen.compl⟩, by intro i j hij; dsimp; omega,
      fun h' ↦ h' hs, h₁⟩
  · exact ⟨fun i ↦ 2 * i, C, by intro i j hij; dsimp; omega, hs, h₀⟩

/-- Within a clopen set collect finitely many prescribed values, except for the
distinguished point, into a clopen set avoiding that point. -/
private theorem collect (s : S) {V : Set S} (hV : IsClopen V) {F : Set S} (hF : F.Finite) :
    ∃ T : Clopens S, s ∉ T ∧ (T : Set S) ⊆ V ∧ ∀ z ∈ F, z ∈ V → z ≠ s → z ∈ T := by
  obtain ⟨H, hH, hs, h⟩ := exists_isClopen_mem_of_isOpen
    (hF.sdiff (t := {s})).isClosed.isOpen_compl (show s ∈ (F \ {s})ᶜ from fun hz ↦ hz.2 rfl)
  exact ⟨⟨_, hV.inter hH.compl⟩, fun hz ↦ hz.2 hs, inter_subset_left,
    fun z hz hzV hne ↦ ⟨hzV, fun hzH ↦ h hzH ⟨hz, hne⟩⟩⟩

/-- Independently of any variation in the second axis, values on the first axis
distinct from the base value force the values in the corresponding rows locally. -/
private theorem axis [CompactSpace A] [CompactSpace B] (hf : Continuous f) (a : A) (b : B) :
    ∀ᶠ p in 𝓝 (a, b), f (p.1, b) ≠ f (a, b) → f p = f (p.1, b) := by
  by_contra hn
  have hbad : ∃ᶠ p in 𝓝 (a, b), f (p.1, b) ≠ f (a, b) ∧ f p ≠ f (p.1, b) :=
    (not_eventually.mp hn).mono fun _ h ↦ not_imp.mp h
  let s := f (a, b)
  let W := (A × B) × Clopens S × Clopens S
  let U (w : W) : Set S := (w.2.1 : Set S) ∪ w.2.2
  let P (w : W) := s ∉ U w ∧ Disjoint (w.2.1 : Set S) w.2.2 ∧
    f (w.1.1, b) ∈ w.2.1 ∧ (f w.1 ≠ s → f w.1 ∈ w.2.2)
  let r (v w : W) := Disjoint (U v) (U w) ∧ f (v.1.1, w.1.2) ∈ v.2.1
  have step (F : Finset W) (hF : ∀ w ∈ F, P w) :
      ∃ w, P w ∧ ∀ v ∈ F, r v w := by
    let V := (⋃ w ∈ F, U w)ᶜ
    have hV : IsClopen V := (isClopen_biUnion_finset
      fun w _ ↦ w.2.1.isClopen.union w.2.2.isClopen).compl
    have hs : s ∈ V := fun h ↦ by
      obtain ⟨w, hw, hsw⟩ := mem_iUnion₂.mp h
      exact (hF w hw).1 hsw
    have hrow : ∀ᶠ p in 𝓝 (a, b), ∀ v ∈ F, f (v.1.1, p.2) ∈ v.2.1 := by
      apply F.eventually_all.mpr
      intro v hv
      exact ((v.2.1.isClopen.isOpen.preimage
        (hf.comp (continuous_const.prodMk continuous_snd))).mem_nhds (hF v hv).2.2.1)
    have hx : ∀ᶠ p in 𝓝 (a, b), f (p.1, b) ∈ V :=
      (hV.isOpen.preimage (hf.comp (continuous_fst.prodMk continuous_const))).mem_nhds hs
    obtain ⟨p, ⟨hne, hd⟩, hp, hpx, hpr⟩ := (hbad.and_eventually
      (((hV.isOpen.preimage hf).eventually_mem hs).and (hx.and hrow))).exists
    obtain ⟨R, hR, hR₁, hR₂⟩ := exists_isClopen_mem_of_isOpen
      (hV.isOpen.inter ((isClosed_singleton (x := s)).union
        (isClosed_singleton (x := f p))).isOpen_compl)
      (show f (p.1, b) ∈ V ∩ ({s} ∪ {f p})ᶜ from ⟨hpx, fun h ↦ h.elim hne hd.symm⟩)
    have hsR : s ∉ R := fun h ↦ (hR₂ h).2 (Or.inl rfl)
    have hdR : f p ∉ R := fun h ↦ (hR₂ h).2 (Or.inr rfl)
    obtain ⟨T, hsT, hT, hdT⟩ := collect s (hV.inter hR.compl) (finite_singleton (f p))
    refine ⟨(p, ⟨R, hR⟩, T), ⟨fun h ↦ h.elim hsR hsT, disjoint_left.mpr
      (fun _ hz hz' ↦ (hT hz').2 hz), hR₁, hdT _ rfl ⟨hp, hdR⟩⟩, ?_⟩
    intro v hv
    refine ⟨disjoint_left.mpr ?_, hpr v hv⟩
    intro z hz hz'
    have hzV : z ∈ V := hz'.elim (fun h ↦ (hR₂ h).1) (fun h ↦ (hT h).1)
    exact hzV (mem_iUnion₂.mpr ⟨v, hv, hz⟩)
  obtain ⟨w, hw, hr⟩ := exists_seq_of_forall_finset_exists P r step
  have hd (i j : ℕ) (hij : i ≠ j) : Disjoint (U (w i)) (U (w j)) := by
    rcases lt_or_gt_of_ne hij with h | h
    · exact (hr i j h).1
    · exact (hr j i h).1.symm
  obtain ⟨C, hC, hC'⟩ := separate (fun i ↦ (w i).2.1) (fun i ↦ (w i).2.2) (by
    intro i j
    by_cases hij : i = j
    · subst j
      exact (hw i).2.1
    · exact (hd i j hij).mono subset_union_left subset_union_right)
  obtain ⟨k, D, hk, hs, hD⟩ := thin s (U := fun i ↦ (w i).2.1)
    (fun i j hij ↦ (hd i j hij).mono subset_union_left subset_union_left)
  obtain ⟨l, hl, he⟩ := equal_rows hf (C ⊓ D) (fun i ↦ (w (k i)).1.1)
  have hcross := (hr _ _ (hk (hl (Nat.zero_lt_one)))).2
  have hdiag : f (w (k (l 1))).1 ∈ C ⊓ D :=
    (he 0 1 (w (k (l 1))).1.2).mp ⟨hC _ hcross, hD _ hcross⟩
  have hne : f (w (k (l 1))).1 ≠ s := fun h ↦ hs (h ▸ hdiag.2)
  exact hC' _ ((hw _).2.2.2 hne) hdiag.1

/-- When both axes take the base value, the product must do so as well locally.
Choose disjoint shells indexed by the later entry of a pair. A first clopen test
eliminates all occurrences of the base value on a submatrix. A second, alternating
test then distinguishes any two even rows. -/
private theorem axes_base [CompactSpace A] [CompactSpace B]
    (hf : Continuous f) (a : A) (b : B) :
    ∀ᶠ p in 𝓝 (a, b), f (p.1, b) = f (a, b) ∧ f (a, p.2) = f (a, b) → f p = f (a, b) := by
  by_contra hn
  let s := f (a, b)
  have hbad : ∃ᶠ p in 𝓝 (a, b), (f (p.1, b) = s ∧ f (a, p.2) = s) ∧ f p ≠ s :=
    (not_eventually.mp hn).mono fun _ h ↦ not_imp.mp h
  let W := (A × B) × Clopens S
  let P (w : W) := s ∉ w.2 ∧ (f (w.1.1, b) = s ∧ f (a, w.1.2) = s) ∧ f w.1 ∈ w.2
  let r (v w : W) := Disjoint (v.2 : Set S) w.2 ∧
    (f (v.1.1, w.1.2) ≠ s → f (v.1.1, w.1.2) ∈ w.2) ∧
    (f (w.1.1, v.1.2) ≠ s → f (w.1.1, v.1.2) ∈ w.2)
  have step (F : Finset W) (hF : ∀ w ∈ F, P w) :
      ∃ w, P w ∧ ∀ v ∈ F, r v w := by
    let V := (⋃ w ∈ F, (w.2 : Set S))ᶜ
    have hV : IsClopen V := (isClopen_biUnion_finset fun w _ ↦ w.2.isClopen).compl
    have hs : s ∈ V := fun h ↦ by
      obtain ⟨w, hw, hsw⟩ := mem_iUnion₂.mp h
      exact (hF w hw).1 hsw
    have hrow : ∀ᶠ p in 𝓝 (a, b), ∀ v ∈ F, f (v.1.1, p.2) ∈ V ∧ f (p.1, v.1.2) ∈ V := by
      apply F.eventually_all.mpr
      intro v hv
      have h₁ : f (v.1.1, b) ∈ V := (hF v hv).2.1.1.symm ▸ hs
      have h₂ : f (a, v.1.2) ∈ V := (hF v hv).2.1.2.symm ▸ hs
      exact Eventually.and
        ((hV.isOpen.preimage (hf.comp (continuous_const.prodMk continuous_snd))).mem_nhds h₁)
        ((hV.isOpen.preimage (hf.comp (continuous_fst.prodMk continuous_const))).mem_nhds h₂)
    obtain ⟨p, ⟨heq, hne⟩, hp, hpr⟩ := (hbad.and_eventually
      (((hV.isOpen.preimage hf).eventually_mem hs).and hrow)).exists
    obtain ⟨T, hsT, hT, hmem⟩ := collect s hV
      (((F.finite_toSet.image fun v ↦ f (v.1.1, p.2)).union
        (F.finite_toSet.image fun v ↦ f (p.1, v.1.2))).insert (f p))
    refine ⟨(p, T), ⟨hsT, heq, hmem _ (mem_insert _ _) hp hne⟩, ?_⟩
    intro v hv
    refine ⟨disjoint_left.mpr (fun _ hz hz' ↦ hT hz' (mem_iUnion₂.mpr ⟨v, hv, hz⟩)),
      hmem _ (Or.inr (Or.inl ⟨v, hv, rfl⟩)) (hpr v hv).1,
      hmem _ (Or.inr (Or.inr ⟨v, hv, rfl⟩)) (hpr v hv).2⟩
  obtain ⟨w, hw, hr⟩ := exists_seq_of_forall_finset_exists P r step
  have hd (i j : ℕ) (hij : i ≠ j) : Disjoint ((w i).2 : Set S) (w j).2 := by
    rcases lt_or_gt_of_ne hij with h | h
    · exact (hr i j h).1
    · exact (hr j i h).1.symm
  obtain ⟨k, D, hk, hs, hD⟩ := thin s (U := fun i ↦ (w i).2) hd
  obtain ⟨l, hl, he⟩ := equal_rows hf D (fun i ↦ (w (k i)).1.1)
  let u := k ∘ l
  have hu : StrictMono u := hk.comp hl
  let x (i : ℕ) := (w (u i)).1.1
  let y (j : ℕ) := (w (u j)).1.2
  have hne (i j : ℕ) : f (x i, y j) ≠ s := by
    have hmem : f (x i, y j) ∈ D := (he i j (y j)).mpr (hD (l j) (hw _).2.2)
    exact fun h ↦ hs (h ▸ hmem)
  obtain ⟨C, h₀, h₁⟩ := alternate (U := fun i ↦ (w (u i)).2)
    (fun i j hij ↦ hd _ _ (hu.injective.ne hij))
  obtain ⟨m, hm, he'⟩ := equal_rows hf C (fun i ↦ x (2 * i))
  have hlt := hm Nat.zero_lt_one
  have hlo : 2 * m 0 < 2 * m 0 + 1 := by omega
  have hhi : 2 * m 0 + 1 < 2 * m 1 := by omega
  have hout := h₁ (m 0) ((hr _ _ (hu hlo)).2.1 (hne _ _))
  have hin := h₀ (m 1) ((hr _ _ (hu hhi)).2.2 (hne _ _))
  exact hout ((he' 0 1 (y (2 * m 0 + 1))).mpr hin)

/-- The two axes cannot both vary arbitrarily close to the base point. Otherwise
their values can be chosen distinct and each must equal the value at the opposite
corner of the rectangle. -/
private theorem constant_axis [CompactSpace A] [CompactSpace B]
    (hf : Continuous f) (a : A) (b : B) :
    (∀ᶠ x in 𝓝 a, f (x, b) = f (a, b)) ∨ (∀ᶠ y in 𝓝 b, f (a, y) = f (a, b)) := by
  by_contra hn
  obtain ⟨hx, hy⟩ := not_or.mp hn
  have h := (axis hf a b).and ((continuous_swap.tendsto (a, b)).eventually
    (axis (hf.comp continuous_swap) b a))
  rw [eventually_iff, nhds_prod_eq, mem_prod_iff] at h
  obtain ⟨U, hU, V, hV, hUV⟩ := h
  obtain ⟨x, hne, hxu⟩ :=
    ((not_eventually.mp hx).and_eventually (eventually_mem_set.mpr hU)).exists
  have hdiff : ∀ᶠ y in 𝓝 b, f (a, y) ≠ f (x, b) :=
    ((isClosed_singleton (x := f (x, b))).isOpen_compl.preimage
      (hf.comp (Continuous.prodMk_right a))).mem_nhds (Ne.symm hne)
  obtain ⟨y, hne', hyv, hd⟩ :=
    ((not_eventually.mp hy).and_eventually ((eventually_mem_set.mpr hV).and hdiff)).exists
  obtain ⟨h₁, h₂⟩ := hUV (show (x, y) ∈ U ×ˢ V from ⟨hxu, hyv⟩)
  exact hd ((h₂ hne').symm.trans (h₁ hne))

/-- Every continuous map from a product of two compact spaces to ℕ* depends
on at most one coordinate on a neighborhood of each point. -/
theorem local_factor {A B : Type} [TopologicalSpace A] [CompactSpace A]
    [TopologicalSpace B] [CompactSpace B] {f : A × B → S} (hf : Continuous f) (a : A) (b : B) :
    (∀ᶠ p in 𝓝 (a, b), f p = f (p.1, b)) ∨ (∀ᶠ p in 𝓝 (a, b), f p = f (a, p.2)) := by
  have h := axes_base hf a b
  rcases constant_axis hf a b with hx | hy
  · right
    have h' := (continuous_swap.tendsto (a, b)).eventually (axis (hf.comp continuous_swap) b a)
    filter_upwards [h, h', (continuous_fst.tendsto (a, b)).eventually hx] with p hp hp' h₁
    by_cases h₂ : f (a, p.2) = f (a, b)
    · exact (hp ⟨h₁, h₂⟩).trans h₂.symm
    · exact hp' h₂
  · left
    filter_upwards [h, axis hf a b, (continuous_snd.tendsto (a, b)).eventually hy]
      with p hp hp' h₂
    by_cases h₁ : f (p.1, b) = f (a, b)
    · exact (hp ⟨h₁, h₂⟩).trans h₁.symm
    · exact hp' h₁

end TopologyByExample.OpenProblems.Solutions.TbeOp2203

end

end _Consolidated_012

-- Source: TbeOp2339/Circle.lean
section _Consolidated_013

/-!
# The Sorgenfrey circle

The *Sorgenfrey circle* is the quotient of the Sorgenfrey line `ℝₗ` by the subgroup `ℤ`, with the
quotient topology. It is a Hausdorff abelian group with jointly continuous addition, in which the
images of the half-open intervals `[a, a + ε)` form a neighbourhood base at the image of `a`.

We record the facts used for TBE-OP-2339:

* addition is jointly continuous and the space is Hausdorff;
* the arcs `[0, 1/n)` form an antitone neighbourhood base at `0`, and every point lies in a
  translate of the arc `[0, 1/n)` by one of the rational points `j / n`, `0 ≤ j < n`;
* the antidiagonal `{(u, v) | u + v = 0}` of the square is closed and discrete: the box
  `[a, a + 1/2) × [-a, -a + 1/2)` meets it only at the image of `(a, -a)`.

This is the circle of M. Tkachenko's construction (Topol. Algebra Appl. 1 (2013), Theorem 6),
as described in a reconstruction of that proof written with OpenAI Codex; the paper itself was
not read. The arguments here are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2339

/-- The Sorgenfrey circle: the Sorgenfrey line modulo the integers. -/
abbrev SorgenfreyCircle : Type := ℝₗ ⧸ AddSubgroup.zmultiples (1 : ℝₗ)

namespace SorgenfreyCircle

/-- The quotient map from the Sorgenfrey line. -/
abbrev mk (x : ℝₗ) : SorgenfreyCircle := (x : SorgenfreyCircle)

/-- The quotient map is surjective. -/
theorem mk_surjective : Function.Surjective mk := QuotientAddGroup.mk_surjective

/-- The quotient map is continuous. -/
theorem continuous_mk : Continuous mk := QuotientAddGroup.continuous_mk

/-- The quotient map is open. -/
theorem isOpenMap_mk : IsOpenMap mk := QuotientAddGroup.isOpenMap_coe

/-- A point of the Sorgenfrey line maps to `0` exactly when it is an integer. -/
theorem mk_eq_zero_iff {x : ℝₗ} : mk x = 0 ↔ ∃ k : ℤ, (k : ℝₗ) = x := by
  simp [mk, QuotientAddGroup.eq_zero_iff, AddSubgroup.mem_zmultiples_iff]

/-- Addition on the Sorgenfrey circle is jointly continuous. -/
instance instContinuousAdd : ContinuousAdd SorgenfreyCircle where
  continuous_add := by
    rw [← (QuotientAddGroup.isOpenQuotientMap_mk.prodMap
      QuotientAddGroup.isOpenQuotientMap_mk).continuous_comp_iff]
    exact QuotientAddGroup.continuous_mk.comp continuous_add

/-- The comparison map to the usual circle. -/
def toAddCircle : SorgenfreyCircle →+ AddCircle (1 : ℝ) :=
  QuotientAddGroup.map _ _ SorgenfreyLine.toReal.toAddMonoidHom
    ((AddSubgroup.zmultiples_le (G := ℝₗ)).2 (AddSubgroup.mem_comap.2 (by
      change SorgenfreyLine.toReal (1 : ℝₗ) ∈ AddSubgroup.zmultiples (1 : ℝ)
      rw [map_one]
      exact AddSubgroup.mem_zmultiples _)))

/-- The comparison map on the image of a point. -/
theorem toAddCircle_mk (a : ℝₗ) :
    toAddCircle (mk a) = ((SorgenfreyLine.toReal a : ℝ) : AddCircle (1 : ℝ)) :=
  rfl

/-- The comparison map to the usual circle is injective. -/
theorem toAddCircle_injective : Function.Injective toAddCircle := by
  intro x y hxy
  obtain ⟨a, rfl⟩ := mk_surjective x
  obtain ⟨b, rfl⟩ := mk_surjective y
  rw [toAddCircle_mk, toAddCircle_mk, QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff] at hxy
  obtain ⟨k, hk⟩ := hxy
  refine (QuotientAddGroup.eq).2 (AddSubgroup.mem_zmultiples_iff.2 ⟨k, ?_⟩)
  apply SorgenfreyLine.toReal.injective
  rw [map_zsmul, map_one, map_add, map_neg, hk]

/-- The comparison map to the usual circle is continuous. -/
theorem continuous_toAddCircle : Continuous toAddCircle := by
  refine (QuotientAddGroup.isQuotientMap_mk _).continuous_iff.2 ?_
  have : (toAddCircle ∘ QuotientAddGroup.mk) =
      ((↑) : ℝ → AddCircle (1 : ℝ)) ∘ SorgenfreyLine.toReal := rfl
  rw [this]
  exact QuotientAddGroup.continuous_mk.comp SorgenfreyLine.continuous_toReal

/-- The Sorgenfrey circle is Hausdorff (its topology is finer than the usual one). -/
instance instT2Space : T2Space SorgenfreyCircle :=
  .of_injective_continuous toAddCircle_injective continuous_toAddCircle

/-- The arc `[0, 1/n)`. -/
def arc (n : ℕ+) : Set SorgenfreyCircle := mk '' Ico 0 (0 + (n : ℝₗ)⁻¹)

/-- The arcs `[0, 1/n)` form an antitone neighbourhood base at `0`. -/
theorem nhds_zero_hasAntitoneBasis : (𝓝 (0 : SorgenfreyCircle)).HasAntitoneBasis arc := by
  have h := (SorgenfreyLine.nhds_antitone_basis_Ico_inv_pnat (0 : ℝₗ)).map mk
  rwa [← QuotientAddGroup.nhds_eq, QuotientAddGroup.mk_zero] at h

/-- Every point of the circle lies in a translate of `[0, 1/n)` by some `j / n`, `j < n`. -/
theorem exists_sub_mem_arc (n : ℕ+) (x : SorgenfreyCircle) :
    ∃ j : ℕ, j < n ∧ x - mk ((j : ℝₗ) / (n : ℝₗ)) ∈ arc n := by
  let _ : FloorRing ℝₗ := Archimedean.floorRing ℝₗ
  obtain ⟨r, rfl⟩ := mk_surjective x
  set f := Int.fract r with hf
  have hn : (0 : ℝₗ) < n := by exact_mod_cast n.pos
  have hf0 : 0 ≤ f := Int.fract_nonneg r
  have hf1 : f < 1 := Int.fract_lt_one r
  set k := ⌊f * n⌋ with hk
  have hk0 : 0 ≤ k := Int.floor_nonneg.2 (mul_nonneg hf0 hn.le)
  have hkn : k < (n : ℤ) := by
    rw [hk, Int.floor_lt]
    push_cast
    nlinarith
  have hk1 : (k : ℝₗ) ≤ f * n := Int.floor_le _
  have hk2 : f * n < k + 1 := Int.lt_floor_add_one _
  refine ⟨k.toNat, by omega, ?_⟩
  have hkc : ((k.toNat : ℕ) : ℝₗ) = (k : ℝₗ) := by exact_mod_cast Int.toNat_of_nonneg hk0
  rw [hkc]
  refine ⟨f - k / n, ⟨?_, ?_⟩, ?_⟩
  · rw [sub_nonneg, div_le_iff₀ hn]; exact hk1
  · rw [zero_add, sub_lt_iff_lt_add, inv_eq_one_div, ← add_div, lt_div_iff₀ hn]
    linarith
  · change ((f - k / n : ℝₗ) : SorgenfreyCircle) = ((r : ℝₗ) : SorgenfreyCircle) - _
    rw [← QuotientAddGroup.mk_sub, QuotientAddGroup.eq_iff_sub_mem]
    refine AddSubgroup.mem_zmultiples_iff.2 ⟨-⌊r⌋, ?_⟩
    rw [zsmul_eq_mul, mul_one, hf, Int.fract]
    push_cast
    ring

/-- The antidiagonal of the square of the Sorgenfrey circle. -/
def antidiag : Set (SorgenfreyCircle × SorgenfreyCircle) := {p | p.1 + p.2 = 0}

/-- The antidiagonal is closed. -/
theorem isClosed_antidiag : IsClosed antidiag :=
  isClosed_singleton.preimage continuous_add

/-- The antidiagonal is discrete: each of its points has an open neighbourhood meeting it only
at that point. -/
theorem exists_isOpen_inter_antidiag (d : SorgenfreyCircle × SorgenfreyCircle)
    (hd : d ∈ antidiag) : ∃ V, IsOpen V ∧ d ∈ V ∧ V ∩ antidiag ⊆ {d} := by
  obtain ⟨u, v⟩ := d
  obtain ⟨a, rfl⟩ := mk_surjective u
  have hv : v = mk (-a) := by
    have : mk a + v = 0 := hd
    change v = ((-a : ℝₗ) : SorgenfreyCircle)
    rw [QuotientAddGroup.mk_neg]
    exact eq_neg_iff_add_eq_zero.2 (by rw [add_comm]; exact this)
  subst hv
  refine ⟨(mk '' Ico a (a + 2⁻¹)) ×ˢ (mk '' Ico (-a) (-a + 2⁻¹)),
    (isOpenMap_mk _ (SorgenfreyLine.isOpen_Ico _ _)).prod
      (isOpenMap_mk _ (SorgenfreyLine.isOpen_Ico _ _)),
    ⟨⟨a, ⟨le_rfl, by norm_num⟩, rfl⟩, ⟨-a, ⟨le_rfl, by norm_num⟩, rfl⟩⟩, ?_⟩
  rintro ⟨_, _⟩ ⟨⟨⟨x, ⟨hx1, hx2⟩, rfl⟩, ⟨y, ⟨hy1, hy2⟩, rfl⟩⟩, hxy⟩
  have h0 : mk (x + y) = 0 := by
    change (mk x + mk y) = 0 at hxy
    simpa [mk] using hxy
  obtain ⟨k, hk⟩ := mk_eq_zero_iff.1 h0
  have hk0 : (0 : ℝₗ) ≤ k := by rw [hk]; linarith
  have hk1 : (k : ℝₗ) < 1 := by rw [hk]; linarith
  have hk' : k = 0 := by
    have h1 : (0 : ℤ) ≤ k := by exact_mod_cast hk0
    have h2 : k < 1 := by exact_mod_cast hk1
    omega
  rw [hk', Int.cast_zero] at hk
  have hxa : x = a := by linarith
  have hya : y = -a := by linarith
  simp [hxa, hya]

end SorgenfreyCircle

end TopologyByExample.OpenProblems.Solutions.TbeOp2339

end

end _Consolidated_013

-- Source: TbeOp4890/Sober.lean
section _Consolidated_014

/-!
# Thin wrapper re-exporting `FirstCountableWellFilteredSober` for TBE-OP-4890
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4890

/-- Every first-countable well-filtered space is quasi-sober. -/
theorem quasiSober_of_firstCountable_of_wellFiltered {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] [WellFilteredSpace X] : QuasiSober X :=
  TopologyByExample.FirstCountableWellFilteredSober.quasiSober_of_firstCountable_of_wellFiltered

end TopologyByExample.OpenProblems.Solutions.TbeOp4890

end

end _Consolidated_014
