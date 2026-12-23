/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParameterizedHL.AnalyticPsi
public import TopologyByExample.Theorems.CpTightness
import TopologyByExample.Theorems.TinyBundle009
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Analytic codes and pointwise convergence on a Mrówka space

Any family of continuous real functions with analytic codes is nowhere dense
in the pointwise topology. On the MAD space constructed using binary branches,
the codes can form a Cantor set even when the family itself is closed discrete
and has size continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ParameterizedHL

open Set Filter Topology TopologicalSpace MeasureTheory PsiSpace
open OpenProblems.Solutions.TbeOp0201 CardinalCharacteristics

variable {𝒜 : Set (Set ℕ)}

/-- Restriction of a continuous real function to the isolated points. -/
def cpCode (F : PointwiseFunctionSpace (PsiSpace 𝒜) ℝ) : ℕ → ℝ := isolatedCode F.toFun

/-- Coding is continuous in the pointwise topology. -/
theorem continuous_cpCode : Continuous (cpCode (𝒜 := 𝒜)) :=
  continuous_pi fun n ↦ PointwiseFunctionSpace.continuous_eval (nat n)

/-- Distinct functions have distinct codes when every family member is infinite. -/
theorem injective_cpCode (hi : ∀ A ∈ 𝒜, A.Infinite) :
    Function.Injective (cpCode (𝒜 := 𝒜)) :=
  fun F G he ↦ PointwiseFunctionSpace.isEmbedding_toFun.injective
    ((denseRange_nat hi).equalizer F.toContinuousMap.continuous G.toContinuousMap.continuous he)

private def spike (ha : 𝒜.Pairwise fun A B ↦ (A ∩ B).Finite) (M : 𝒜) :
    PointwiseFunctionSpace (PsiSpace 𝒜) ℝ :=
  ⟨⟨(basic M ∅).indicator (fun _ ↦ 1),
    (isClopen_basic ha M ∅).continuous_indicator continuous_const⟩⟩

private theorem spike_self (ha : 𝒜.Pairwise fun A B ↦ (A ∩ B).Finite) (M : 𝒜) :
    (spike ha M).toFun (point M) = 1 :=
  indicator_of_mem (mem_basic M ∅) (fun _ ↦ (1 : ℝ))

private theorem spike_other (ha : 𝒜.Pairwise fun A B ↦ (A ∩ B).Finite)
    {M N : 𝒜} (hne : M ≠ N) : (spike ha M).toFun (point N) = 0 :=
  indicator_of_notMem (s := basic M ∅) (a := point N)
    (fun hh ↦ hne (inr_mem_basic_iff.mp hh).symm) (fun _ ↦ (1 : ℝ))

private theorem separate_of_interior (ha : 𝒜.Pairwise fun A B ↦ (A ∩ B).Finite)
    {E : Set (PointwiseFunctionSpace (PsiSpace 𝒜) ℝ)} (hi : (interior (closure E)).Nonempty)
    (M N : 𝒜) (hne : M ≠ N) :
    ∃ F ∈ E, F.toFun (point M) ≠ F.toFun (point N) := by
  by_contra! hn
  let H := {F : PointwiseFunctionSpace (PsiSpace 𝒜) ℝ | F.toFun (point M) = F.toFun (point N)}
  have hc : closure E ⊆ H := closure_minimal hn (isClosed_eq
    (PointwiseFunctionSpace.continuous_eval _) (PointwiseFunctionSpace.continuous_eval _))
  obtain ⟨G, hg⟩ := hi
  let u := spike ha M
  let line (t : ℝ) : PointwiseFunctionSpace (PsiSpace 𝒜) ℝ :=
    ⟨⟨fun p ↦ G.toFun p + t * u.toFun p,
      G.toContinuousMap.continuous.add (continuous_const.mul u.toContinuousMap.continuous)⟩⟩
  have hline : Continuous line := by
    apply PointwiseFunctionSpace.isEmbedding_toFun.continuous_iff.mpr
    exact continuous_pi fun p ↦ continuous_const.add (continuous_id.mul continuous_const)
  have hzero : line 0 = G := by
    apply PointwiseFunctionSpace.isEmbedding_toFun.injective
    exact funext fun p ↦ show G.toFun p + 0 * u.toFun p = G.toFun p by
      rw [zero_mul, add_zero]
  have ht : line ⁻¹' closure E ∈ 𝓝 0 :=
    hline.continuousAt (mem_interior_iff_mem_nhds.mp (hzero.symm ▸ hg))
  obtain ⟨t, ht', hne'⟩ := (infinite_of_mem_nhds 0 ht).nontrivial.exists_ne 0
  have hg' : G.toFun (point M) = G.toFun (point N) := hc (interior_subset hg)
  have he : G.toFun (point M) + t * (spike ha M).toFun (point M) =
      G.toFun (point N) + t * (spike ha M).toFun (point N) := hc ht'
  rw [spike_self, spike_other ha hne, hg', mul_one, mul_zero] at he
  exact hne' (add_left_cancel he)

/-- Every family of continuous real functions on an infinite MAD space with
analytic isolated-point codes is nowhere dense in the pointwise topology. -/
theorem cp_nowhere_dense (hm : IsMADFamily 𝒜) {E : Set (PointwiseFunctionSpace (PsiSpace 𝒜) ℝ)}
    (he : AnalyticSet (cpCode '' E)) : IsNowhereDense E := by
  apply eq_empty_iff_forall_notMem.mpr
  intro F hf
  have hc : ∀ G ∈ PointwiseFunctionSpace.toFun '' E, Continuous G := by
    rintro _ ⟨G, _, rfl⟩
    exact G.toContinuousMap.continuous
  have hsep : ∀ M N : 𝒜, M ≠ N →
      ∃ G ∈ PointwiseFunctionSpace.toFun '' E, G (point M) ≠ G (point N) := by
    intro M N hne
    obtain ⟨G, hg, hne'⟩ := separate_of_interior (mad_pairwiseAD hm) ⟨F, hf⟩ M N hne
    exact ⟨_, mem_image_of_mem _ hg, hne'⟩
  apply not_analytic_of_separates hm hc hsep
  rw [image_image]
  exact he

/-- The nowhere density conclusion on the fixed MAD space. -/
theorem madPsiSpace_cp_nowhere_dense {E : Set (PointwiseFunctionSpace MADPsiSpace ℝ)}
    (he : AnalyticSet (cpCode '' E)) : IsNowhereDense E :=
  cp_nowhere_dense (mad_of_maximal infinite_infiniteMADFamily maximal_infiniteMADFamily) he

private def branchMember (x : Path) : infiniteMADFamily :=
  ⟨(Ellentuck.branch x).val, binaryBranchFamily_subset_infiniteMADFamily (mem_range_self x)⟩

private theorem branch_inj : Function.Injective branchMember :=
  fun _ _ h ↦ injective_binaryBranch (congrArg (fun A : infiniteMADFamily ↦ A.val) h)

private theorem branch_clopen (n : ℕ) : IsClopen {x : Path | n ∈ (branchMember x).val} := by
  rcases eq_empty_or_nonempty {x : Path | n ∈ (branchMember x).val} with he | ⟨x, hx⟩
  · rw [he]
    exact isClopen_empty
  obtain ⟨m, rfl⟩ := hx
  have he : {y : Path | Ellentuck.prefixCode x m ∈ (branchMember y).val} = cone (node x m) := by
    ext y
    constructor
    · rintro ⟨k, hk⟩
      exact PiNat.mem_cylinder_iff.mpr fun i hi ↦
        (Ellentuck.prefixCode_agree hk.symm hi).symm
    intro hy
    refine ⟨m, ?_⟩
    apply congrArg Encodable.encode
    apply congrArg List.ofFn
    exact funext fun i ↦ PiNat.mem_cylinder_iff.mp hy i i.isLt
  rw [he]
  exact ⟨cone_closed _, cone_open _⟩

private def branchSpike (x : Path) : PointwiseFunctionSpace MADPsiSpace ℝ :=
  spike maximal_infiniteMADFamily.finite_inter (branchMember x)

private theorem continuous_branch_code : Continuous (cpCode ∘ branchSpike) := by
  apply continuous_pi
  intro n
  have he : (fun x ↦ (cpCode ∘ branchSpike) x n) =
      {x : Path | n ∈ (branchMember x).val}.indicator (fun _ ↦ (1 : ℝ)) := by
    classical
    ext x
    change (basic (branchMember x) ∅).indicator (fun _ ↦ (1 : ℝ)) (nat n) = _
    simp only [Set.indicator, inl_mem_basic_iff, Finset.notMem_empty, not_false_eq_true,
      and_true, mem_ofPred_eq]
  rw [he]
  exact (branch_clopen n).continuous_indicator continuous_const

private theorem spike_inj : Function.Injective branchSpike := by
  intro x y he
  by_contra hn
  have h := congrArg
    (fun F : PointwiseFunctionSpace MADPsiSpace ℝ ↦ F.toFun (point (branchMember y))) he
  exact zero_ne_one ((spike_other maximal_infiniteMADFamily.finite_inter
    (M := branchMember x) (N := branchMember y)
    (fun h ↦ hn (branch_inj h))).symm.trans (h.trans (spike_self _ _)))

private theorem spike_discrete : IsDiscrete (range branchSpike) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨x, rfl⟩
  let p := point (branchMember x)
  refine ⟨{F : PointwiseFunctionSpace MADPsiSpace ℝ | F.toFun p ≠ 0},
    isOpen_ne_fun (PointwiseFunctionSpace.continuous_eval _) continuous_const,
    Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨?_, mem_range_self x⟩)⟩
  · rintro _ ⟨hm, y, rfl⟩
    by_cases he : y = x
    · rw [he]
      exact mem_singleton _
    exact (hm (spike_other _ (fun h ↦ he (branch_inj h)))).elim
  exact (spike_self maximal_infiniteMADFamily.finite_inter (branchMember x)).trans_ne one_ne_zero

/-- The binary branches in the fixed MAD family give a closed discrete
family in the pointwise topology with a Cantor set of codes. -/
theorem madPsiSpace_discrete_cantor_codes :
    ∃ F : Path → PointwiseFunctionSpace MADPsiSpace ℝ, Function.Injective F ∧
      IsClosedEmbedding (cpCode ∘ F) ∧ IsClosed (range F) ∧ IsDiscrete (range F) ∧
      AnalyticSet (cpCode '' range F) ∧ IsNowhereDense (range F) := by
  have hi := injective_cpCode maximal_infiniteMADFamily.infinite_members
  have he := continuous_branch_code.isClosedEmbedding (hi.comp spike_inj)
  have ha : AnalyticSet (cpCode '' range branchSpike) := by
    rw [← range_comp]
    exact he.isClosed_range.analyticSet
  refine ⟨branchSpike, spike_inj, he, ?_, spike_discrete, ha, madPsiSpace_cp_nowhere_dense ha⟩
  have hpre : cpCode ⁻¹' range (cpCode ∘ branchSpike) = range branchSpike := by
    rw [range_comp, preimage_image_eq _ hi]
  exact hpre ▸ he.isClosed_range.preimage continuous_cpCode

/-- A countable family has an analytic set of codes and hence cannot be dense. -/
theorem cp_not_separable (hm : IsMADFamily 𝒜) :
    ¬ SeparableSpace (PointwiseFunctionSpace (PsiSpace 𝒜) ℝ) := by
  intro hs
  obtain ⟨E, he, hd⟩ := exists_countable_dense (PointwiseFunctionSpace (PsiSpace 𝒜) ℝ)
  have hn : interior (closure E) = ∅ :=
    cp_nowhere_dense hm (he.image cpCode).measurableSet.analyticSet
  rw [hd.closure_eq, interior_univ] at hn
  let F : PointwiseFunctionSpace (PsiSpace 𝒜) ℝ := ⟨ContinuousMap.const _ 0⟩
  exact notMem_empty F (hn ▸ mem_univ F)

end TopologyByExample.ParameterizedHL

namespace TopologyByExample.MADPsiSpace

open Set Filter Topology TopologicalSpace ParameterizedHL
open Cardinal hiding univ

/-- The continuous real functions on the fixed MAD space are not separable
for pointwise convergence. -/
theorem cp_not_separable : ¬ SeparableSpace (PointwiseFunctionSpace MADPsiSpace ℝ) :=
  ParameterizedHL.cp_not_separable
    (mad_of_maximal infinite_infiniteMADFamily maximal_infiniteMADFamily)

private theorem mk_paths : #(ℕ → Bool) = 𝔠 := by
  rw [mk_arrow, lift_id, lift_id, mk_nat, mk_bool, two_power_aleph0]

/-- Closed discrete functions indexed by the binary branches. -/
theorem cp_closed_discrete_continuum :
    ∃ s : Set (PointwiseFunctionSpace MADPsiSpace ℝ), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨F, hi, -, hc, hd, -⟩ := madPsiSpace_discrete_cantor_codes
  refine ⟨_, hc, hd, ?_⟩
  rw [mk_range_eq _ hi]
  exact mk_paths.ge

/-- The codes give the upper bound and the closed discrete family gives the lower bound. -/
theorem cp_cardinality_continuum : #(PointwiseFunctionSpace MADPsiSpace ℝ) = 𝔠 := by
  obtain ⟨s, -, -, hs⟩ := cp_closed_discrete_continuum
  refine le_antisymm ((mk_le_of_injective
    (injective_cpCode maximal_infiniteMADFamily.infinite_members)).trans_eq ?_)
    (hs.trans (mk_subtype_le _))
  rw [mk_arrow, lift_id, lift_id, mk_nat, mk_real, continuum_power_aleph0]

/-- Singletons are preimages of singletons in the space of real sequences. -/
theorem cp_gdelta_points (F : PointwiseFunctionSpace MADPsiSpace ℝ) :
    IsGδ ({F} : Set (PointwiseFunctionSpace MADPsiSpace ℝ)) := by
  have hi := injective_cpCode maximal_infiniteMADFamily.infinite_members
  have he : cpCode ⁻¹' {cpCode F} = {F} := by
    ext G
    exact hi.eq_iff
  exact he ▸ (IsGδ.singleton (cpCode F)).preimage continuous_cpCode

/-- The branch functions obstruct the Lindelöf property. -/
theorem cp_not_lindelof : ¬ LindelofSpace (PointwiseFunctionSpace MADPsiSpace ℝ) :=
  fun _ ↦ not_countableExtent_of_exists_closed_discrete_continuum_le
    cp_closed_discrete_continuum countableExtent_of_lindelofSpace

/-- Even the first power of the domain fails to be Lindelöf. -/
theorem cp_not_countably_tight :
    ¬ CountablyTightSpace (PointwiseFunctionSpace MADPsiSpace ℝ) := by
  intro h
  have : LindelofSpace (Fin 1 → MADPsiSpace) :=
    PointwiseFunctionSpace.countablyTight_iff_lindelof_fin.mp h 1
  have : LindelofSpace MADPsiSpace := LindelofSpace.of_continuous_surjective
    (continuous_apply (0 : Fin 1)) (fun x ↦ ⟨fun _ ↦ x, rfl⟩)
  exact not_countableExtent_of_exists_closed_discrete_continuum_le
    ⟨_, PsiSpace.isClosed_addedPoints, isDiscrete_iff_discreteTopology.mpr inferInstance,
      continuum_le_mk_addedPoints⟩ countableExtent_of_lindelofSpace

end TopologyByExample.MADPsiSpace
