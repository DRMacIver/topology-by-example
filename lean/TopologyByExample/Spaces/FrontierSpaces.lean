/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.Homotopy.Contractible
public import TopologyByExample.Spaces.CWManifoldBase
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CpExtraDensity
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.LeafBundle017
public import TopologyByExample.Theorems.LeafBundle020
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SizeTwoGapResolutions

/-!
# High-leverage frontier spaces

Adds verified properties and constructions closing the highest-impact gaps identified by frontier
mining:

1. Extra properties on `TychonoffCubeOmegaOne.Space` (`[0, 1]^{ω₁}`): contractible, locally
   contractible, not a `Gδ`-space, and not finite-dimensional (plus re-exporting its existing
   failure of countable tightness).
2. `SupercontinuumTwoSpheres := DiscreteSuperContinuum × EuclSphere 2`: metrizable, locally
   2-Euclidean, non-aspherical, not `ω`-bounded, cardinality `> 2 ^ 𝔠`, and weight `> 𝔠`.
3. `GiantCantorCube := DiscreteSuperContinuum → Bool`: compact Hausdorff, zero-dimensional,
   admits a topological group structure, bihomogeneous, ccc, density `> 𝔠`, cardinality `> 2 ^ 𝔠`,
   not countably tight, and not sequential.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample

/-! ### 1. Extra properties on `TychonoffCubeOmegaOne.Space` -/

namespace TychonoffCubeOmegaOne

/-- The Tychonoff cube `[0, 1]^{ω₁}` is contractible via straight-line retraction to `0`. -/
theorem contractibleSpace : ContractibleSpace Space := by
  let h : ContinuousMap.Homotopy (ContinuousMap.id Space) (ContinuousMap.const Space (fun _ ↦ 0)) :=
    { toFun := fun ⟨t, x⟩ i ↦ ⟨(1 - t.val) * (x i).val,
        mul_nonneg (sub_nonneg.mpr t.property.2) (x i).property.1,
        (mul_le_of_le_one_right (sub_nonneg.mpr t.property.2) (x i).property.2).trans
          (by linarith [t.property.1])⟩
      continuous_toFun := by
        refine continuous_pi fun i ↦ Continuous.subtype_mk ?_ _
        have h1 : Continuous (fun p : unitInterval × Space ↦ p.1.val) :=
          continuous_subtypeVal.comp continuous_fst
        have h2 : Continuous (fun p : unitInterval × Space ↦ (p.2 i).val) :=
          continuous_subtypeVal.comp ((continuous_apply i).comp continuous_snd)
        exact (continuous_const.sub h1).mul h2
      map_zero_left := fun x ↦ by
        funext i; apply Subtype.ext; change (1 - (0 : ℝ)) * (x i).val = _; simp
      map_one_left := fun x ↦ by
        funext i; apply Subtype.ext; change (1 - (1 : ℝ)) * (x i).val = _; simp }
  exact ⟨⟨{
    toFun := ContinuousMap.const Space ()
    invFun := ContinuousMap.const Unit (fun _ ↦ 0)
    left_inv := ⟨h.symm⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

/-- The Tychonoff cube `[0, 1]^{ω₁}` is locally contractible (open cylinder boxes are
coordinatewise convex, hence contractible). -/
theorem localContractible : LocalHomotopy.LocalContractible Space := by
  intro x U hU
  obtain ⟨S, hSU, hSo, hxS⟩ := mem_nhds_iff.mp hU
  rw [isOpen_pi_iff] at hSo
  obtain ⟨F, V, hV, hFV⟩ := hSo x hxS
  have hsub_int : ∀ i ∈ F, ∃ a b : ℝ, (x i).val ∈ Ioo a b ∧
      (Subtype.val ⁻¹' Ioo a b : Set unitInterval) ⊆ V i := fun i hi ↦ by
    obtain ⟨O, hOo, hOeq⟩ := isOpen_induced_iff.mp (hV i hi).1
    have hxiO : (x i).val ∈ O := by change x i ∈ Subtype.val ⁻¹' O; rw [hOeq]; exact (hV i hi).2
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hOo (x i).val hxiO
    refine ⟨(x i).val - ε, (x i).val + ε, ⟨by linarith, by linarith⟩, fun u hu ↦ ?_⟩
    rw [← hOeq]
    exact hball (by rw [Metric.mem_ball, Real.dist_eq, abs_lt]
                    exact ⟨by linarith [hu.1], by linarith [hu.2]⟩)
  choose a b hab hsubV using hsub_int
  let S (i : OmegaOne) : Set unitInterval :=
    if hi : i ∈ F then Subtype.val ⁻¹' Ioo (a i hi) (b i hi) else univ
  have hS_eq : ∀ (i : OmegaOne) (hi : i ∈ F), S i = Subtype.val ⁻¹' Ioo (a i hi) (b i hi) :=
    fun i hi ↦ dite_eq_left hi
  let W : Set Space := (F : Set OmegaOne).pi S
  have hWo : IsOpen W := isOpen_set_pi F.finite_toSet fun i hi ↦ by
    rw [hS_eq i hi]
    exact isOpen_Ioo.preimage continuous_subtypeVal
  have hxW : x ∈ W := fun i hi ↦ by
    rw [hS_eq i hi]
    exact hab i hi
  have hWU : W ⊆ U := fun y hy ↦ hSU (hFV fun i hi ↦ by
    have := hy i hi
    rw [hS_eq i hi] at this
    exact hsubV i hi this)
  have hWc : ContractibleSpace W := by
    let base : W := ⟨x, hxW⟩
    let h : ContinuousMap.Homotopy (ContinuousMap.id W) (ContinuousMap.const W base) :=
      { toFun := fun ⟨t, y⟩ ↦
          ⟨fun i ↦ ⟨(1 - t.val) * (y.val i).val + t.val * (x i).val,
            by nlinarith [t.property.1, t.property.2, (y.val i).property.1, (x i).property.1],
            by nlinarith [t.property.1, t.property.2, (y.val i).property.2, (x i).property.2]⟩,
           fun i hi ↦ by
            rw [hS_eq i hi]
            have hyi : (y.val i).val ∈ Ioo (a i hi) (b i hi) := by
              have := y.property i hi; rw [hS_eq i hi] at this; exact this
            have hxi : (x i).val ∈ Ioo (a i hi) (b i hi) := hab i hi
            change (1 - t.val) * (y.val i).val + t.val * (x i).val ∈ Ioo (a i hi) (b i hi)
            rcases eq_or_lt_of_le t.property.1 with h0 | h0
            · rw [← h0]; simpa using hyi
            · rcases eq_or_lt_of_le t.property.2 with h1 | h1
              · rw [h1]; simpa using hxi
              · constructor <;>
                  nlinarith [mul_pos (sub_pos.mpr h1) (sub_pos.mpr hyi.1),
                    mul_pos h0 (sub_pos.mpr hxi.1),
                    mul_pos (sub_pos.mpr h1) (sub_pos.mpr hyi.2),
                    mul_pos h0 (sub_pos.mpr hxi.2)]⟩
        continuous_toFun := by
          refine Continuous.subtype_mk (continuous_pi fun i ↦ Continuous.subtype_mk ?_ _) _
          have ht : Continuous (fun p : unitInterval × W ↦ p.1.val) :=
            continuous_subtypeVal.comp continuous_fst
          have hy : Continuous (fun p : unitInterval × W ↦ (p.2.val i).val) :=
            continuous_subtypeVal.comp ((continuous_apply i).comp
              (continuous_subtypeVal.comp continuous_snd))
          exact ((continuous_const.sub ht).mul hy).add (ht.mul continuous_const)
        map_zero_left := fun y ↦ by apply Subtype.ext; funext i; apply Subtype.ext; simp
        map_one_left := fun y ↦ by apply Subtype.ext; funext i; apply Subtype.ext; simp [base] }
    exact ⟨⟨{
      toFun := ContinuousMap.const W ()
      invFun := ContinuousMap.const Unit base
      left_inv := ⟨h.symm⟩
      right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩
  exact ⟨W, hWo.mem_nhds hxW, hWo, hWU, hWc⟩

/-- The Tychonoff cube `[0, 1]^{ω₁}` is not a `Gδ`-space (the singleton `{0}` is not `Gδ`). -/
theorem not_gDeltaSpace : ¬GDeltaSpace Space := by
  intro hG
  let z : Space := fun _ ↦ 0
  have hcl : IsClosed ({z} : Set Space) := isClosed_singleton
  have hgd : IsGδ ({z} : Set Space) := hG.out hcl
  obtain ⟨U, hUo, hEq⟩ := isGδ_iff_eq_iInter_nat.mp hgd
  have hcoord : ∀ n : ℕ, ∃ F : Finset OmegaOne,
      ∀ y : Space, (∀ i ∈ F, y i = 0) → y ∈ U n := by
    intro n
    have hzU : z ∈ U n := by
      have : z ∈ ⋂ k, U k := hEq.symm ▸ mem_singleton z
      exact mem_iInter.mp this n
    have hopen := isOpen_pi_iff.mp (hUo n) z hzU
    obtain ⟨F, V, hV, hFV⟩ := hopen
    refine ⟨F, fun y hy ↦ hFV fun i hi ↦ ?_⟩
    rw [hy i hi]; exact (hV i hi).2
  choose F hF using hcoord
  have hct : (⋃ n : ℕ, (F n : Set OmegaOne)).Countable :=
    countable_iUnion fun n ↦ (F n).finite_toSet.countable
  have hS_ne_univ : (⋃ n : ℕ, (F n : Set OmegaOne)) ≠ univ := fun hU ↦ by
    have hΩct : Countable OmegaOne := countable_univ_iff.mp (hU ▸ hct)
    have hlt : ℵ₀ < #OmegaOne := by
      change ℵ₀ < #(Ordinal.omega 1).ToType
      rw [Cardinal.mk_toType, Ordinal.card_omega]
      exact Cardinal.aleph0_lt_aleph_one
    exact not_le_of_gt hlt Cardinal.mk_le_aleph0
  obtain ⟨α, hα⟩ := Set.nonempty_compl.mpr hS_ne_univ
  classical
  let y : Space := fun i ↦ if i = α then 1 else 0
  have hy_in : y ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦ hF n y fun i hi ↦ by
    have hne : i ≠ α := fun h ↦ hα (mem_iUnion.mpr ⟨n, h ▸ hi⟩)
    simp [y, hne]
  have hy_eq : y = z := by
    rw [← hEq] at hy_in; exact mem_singleton_iff.mp hy_in
  have h10 : (1 : unitInterval) = 0 := by
    have := congrFun hy_eq α; simp [y, z] at this
  exact one_ne_zero (congrArg Subtype.val h10)

/-- The Tychonoff cube `[0, 1]^{ω₁}` is not finite-dimensional (it contains a closed copy of the
Hilbert cube `[0, 1]^ℕ`). -/
theorem not_finiteDimensionalSpace : ¬FiniteDimensionalSpace Space := by
  classical
  intro hFD
  have hnat_le : #(ℕ : Type) ≤ #OmegaOne := by
    rw [Cardinal.mk_nat]
    change ℵ₀ ≤ #(Ordinal.omega 1).ToType
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact Cardinal.aleph0_lt_aleph_one.le
  obtain ⟨emb⟩ := Cardinal.le_def ℕ OmegaOne |>.mp hnat_le
  let f : (ℕ → unitInterval) → Space := fun x i ↦
    if h : ∃ n : ℕ, emb n = i then x h.choose else 0
  have hf_cont : Continuous f := by
    refine continuous_pi fun i ↦ ?_
    by_cases h : ∃ n : ℕ, emb n = i
    · simpa [f, dite_eq_left h] using continuous_apply h.choose
    · simpa [f, dite_eq_right h] using continuous_const
  have hf_inj : Injective f := fun x y hEq ↦ by
    funext n
    have := congrFun hEq (emb n)
    have h : ∃ k : ℕ, emb k = emb n := ⟨n, rfl⟩
    simp only [f, dite_eq_left h] at this
    rwa [emb.injective h.choose_spec] at this
  have hce : IsClosedEmbedding f := hf_cont.isClosedEmbedding hf_inj
  exact PolishSpaces.not_finiteDimensionalSpace_hilbertCube
    (PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding hce)

/-- The Tychonoff cube `[0, 1]^{ω₁}` is not countably tight (it contains a closed copy of
`{0, 1}^{ω₁}`). -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space :=
  fun _ ↦ by
    let f : CantorCubeOmegaOne.Space → Space := fun x i ↦ if x i then 1 else 0
    have hf_cont : Continuous f := by
      refine continuous_pi fun i ↦ ?_
      have hc : Continuous (fun b : Bool ↦ (if b then (1 : unitInterval) else 0)) :=
        continuous_of_discreteTopology
      exact hc.comp (continuous_apply i)
    have hf_inj : Injective f := fun x y hEq ↦ by
      funext i
      have := congrFun hEq i
      cases hx : x i <;> cases hy : y i
      · rfl
      · simp [f, hx, hy] at this
      · simp [f, hx, hy] at this
      · rfl
    have hce : IsClosedEmbedding f := hf_cont.isClosedEmbedding hf_inj
    exact CantorCubeOmegaOne.not_countablyTightSpace
      (SatV3.countablyTightSpace_of_isEmbedding hce.isEmbedding)

end TychonoffCubeOmegaOne

/-! ### 2. `SupercontinuumTwoSpheres` (`bigspheres` & `sum`) -/

namespace SupercontinuumTwoSpheres

/-- The unit 2-sphere in `ℝ³`. -/
abbrev Sphere2 : Type := Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1
/-- Disjoint union of `DiscreteSuperContinuum`-many copies of the 2-sphere. -/
abbrev Space : Type := SizeTwoGapResolutions.DiscreteSuperContinuum × Sphere2

theorem nonempty : Nonempty Space :=
  let _ : Uncountable SizeTwoGapResolutions.DiscreteSuperContinuum :=
    SizeTwoGapResolutions.discreteSuperContinuum_uncountable
  ⟨(Classical.arbitrary _, ⟨EuclideanSpace.single 0 1, by simp⟩)⟩

theorem nontrivial : Nontrivial Space :=
  let _ : Uncountable SizeTwoGapResolutions.DiscreteSuperContinuum :=
    SizeTwoGapResolutions.discreteSuperContinuum_uncountable
  let i := Classical.arbitrary SizeTwoGapResolutions.DiscreteSuperContinuum
  ⟨(i, ⟨EuclideanSpace.single 0 1, by simp⟩),
   (i, ⟨-EuclideanSpace.single 0 1, by simp⟩), fun h ↦ by
    have := congrArg (fun p : Space ↦ p.2.val 0) h
    norm_num at this⟩

theorem metrizableSpace : MetrizableSpace Space := inferInstance

theorem locallyNEuclidean : LocalModels.Fixed false Space := by
  obtain ⟨n, hn⟩ := LocalModels.sphere.out
  refine ⟨⟨n, fun ⟨i, p⟩ ↦ ?_⟩⟩
  have hopen : IsOpenEmbedding (fun q : Sphere2 ↦ (i, q)) :=
    IsOpenEmbedding.of_continuous_injective_isOpenMap
      (continuous_const.prodMk continuous_id)
      (fun _ _ h ↦ (Prod.mk.inj h).2)
      fun U hUo ↦ by
        have heq : (fun q : Sphere2 ↦ (i, q)) '' U = {i} ×ˢ U := by
          ext ⟨j, q⟩
          constructor
          · rintro ⟨r, hr, hEq⟩
            obtain ⟨rfl, rfl⟩ := Prod.mk.inj hEq
            exact ⟨rfl, hr⟩
          · rintro ⟨rfl, hq⟩
            exact ⟨q, hq, rfl⟩
        rw [heq]; exact (isOpen_discrete {i}).prod hUo
  exact (hn p).push hopen

theorem not_asphericalSpace : ¬AsphericalSpace Space := by
  intro hA
  let _ : Uncountable SizeTwoGapResolutions.DiscreteSuperContinuum :=
    SizeTwoGapResolutions.discreteSuperContinuum_uncountable
  let i₀ := Classical.arbitrary SizeTwoGapResolutions.DiscreteSuperContinuum
  have hS : AsphericalSpace Sphere2 := by
    refine ⟨fun p n hn ↦ ⟨fun a b ↦ ?_⟩⟩
    obtain ⟨f, rfl⟩ := Quotient.exists_rep a
    obtain ⟨g, rfl⟩ := Quotient.exists_rep b
    let incl : C(Sphere2, Space) := ⟨fun q ↦ (i₀, q), continuous_const.prodMk continuous_id⟩
    let f' : GenLoop (Fin n) Space (i₀, p) :=
      ⟨incl.comp f.val, fun x hx ↦ by
        change incl (f.val x) = (i₀, p); rw [f.property x hx]; rfl⟩
    let g' : GenLoop (Fin n) Space (i₀, p) :=
      ⟨incl.comp g.val, fun x hx ↦ by
        change incl (g.val x) = (i₀, p); rw [g.property x hx]; rfl⟩
    have hsub : Subsingleton (HomotopyGroup.Pi n Space (i₀, p)) := hA.out (i₀, p) n hn
    have hqeq : (Quotient.mk _ f' : HomotopyGroup.Pi n Space (i₀, p)) = Quotient.mk _ g' :=
      hsub.elim _ _
    obtain ⟨H⟩ := Quotient.exact hqeq
    exact Quotient.sound ⟨{
      toFun := fun t ↦ (H t).2
      continuous_toFun := continuous_snd.comp H.continuous
      map_zero_left := fun x ↦ congrArg Prod.snd (H.apply_zero x)
      map_one_left := fun x ↦ congrArg Prod.snd (H.apply_one x)
      prop' := fun t x hx ↦ congrArg Prod.snd (H.eq_fst t hx) }⟩
  exact CWManifolds.sphere_not_aspherical hS

theorem not_omegaBounded : ¬(∀ s : Set Space, s.Countable → IsCompact (closure s)) := by
  intro hOB
  let _ : Uncountable SizeTwoGapResolutions.DiscreteSuperContinuum :=
    SizeTwoGapResolutions.discreteSuperContinuum_uncountable
  let e : ℕ ↪ SizeTwoGapResolutions.DiscreteSuperContinuum := Infinite.natEmbedding _
  let p₀ : Sphere2 := ⟨EuclideanSpace.single 0 1, by simp⟩
  let s : Set Space := range fun n : ℕ ↦ (e n, p₀)
  have hsc : s.Countable := countable_range _
  have hcomp : IsCompact (closure s) := hOB s hsc
  have hcov : closure s ⊆ ⋃ i : SizeTwoGapResolutions.DiscreteSuperContinuum, {i} ×ˢ univ :=
    fun p _ ↦ mem_iUnion.mpr ⟨p.1, mem_singleton _, trivial⟩
  obtain ⟨F, hF⟩ := hcomp.elim_finite_subcover
    (fun i : SizeTwoGapResolutions.DiscreteSuperContinuum ↦ ({i} ×ˢ univ : Set Space))
    (fun i ↦ (isOpen_discrete {i}).prod isOpen_univ) hcov
  have hsub : range e ⊆ (F : Set _) := by
    rintro _ ⟨n, rfl⟩
    have hn : (e n, p₀) ∈ closure s := subset_closure ⟨n, rfl⟩
    obtain ⟨i, hiF, hmem⟩ := mem_iUnion₂.mp (hF hn)
    have : e n = i := hmem.1
    exact this ▸ hiF
  exact (Set.infinite_range_of_injective e.injective) (F.finite_toSet.subset hsub)

theorem not_card_le_two_pow_continuum : ¬(#Space ≤ 2 ^ 𝔠) := fun h ↦ by
  let p₀ : Sphere2 := ⟨EuclideanSpace.single 0 1, by simp⟩
  exact SizeTwoGapResolutions.discreteSuperContinuum_not_cardinalityAtMostTwoToContinuum
    ((Cardinal.mk_le_of_injective
      (f := fun i : SizeTwoGapResolutions.DiscreteSuperContinuum ↦ (i, p₀))
      fun _ _ hEq ↦ (Prod.mk.inj hEq).1).trans h)

theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := fun hW ↦ by
  obtain ⟨B, hB, hBcard⟩ := hW.out
  let p₀ : Sphere2 := ⟨EuclideanSpace.single 0 1, by simp⟩
  have hpick : ∀ i : SizeTwoGapResolutions.DiscreteSuperContinuum,
      ∃ U ∈ B, (i, p₀) ∈ U ∧ U ⊆ {i} ×ˢ univ := fun i ↦
    hB.exists_subset_of_mem_open (show (i, p₀) ∈ {i} ×ˢ univ from ⟨rfl, trivial⟩)
      ((isOpen_discrete {i}).prod isOpen_univ)
  choose U hUB hmem hsub using hpick
  have hinj : Injective U := fun i j hEq ↦ by
    have : (i, p₀) ∈ ({j} ×ˢ univ : Set Space) := hsub j (hEq ▸ hmem i)
    exact this.1
  have hle : #SizeTwoGapResolutions.DiscreteSuperContinuum ≤ #B :=
    Cardinal.mk_le_of_injective (f := fun i ↦ (⟨U i, hUB i⟩ : B)) fun i j hEq ↦
      hinj (congrArg Subtype.val hEq)
  exact SizeTwoGapResolutions.discreteSuperContinuum_not_cardinalityAtMostTwoToContinuum
    ((hle.trans hBcard).trans (Cardinal.cantor 𝔠).le)

end SupercontinuumTwoSpheres

/-! ### 3. `GiantCantorCube` (`giantcube`) -/

namespace GiantCantorCube

/-- Index set of cardinality greater than `2 ^ 𝔠` for `GiantCantorCube`. -/
abbrev ι : Type := SizeTwoGapResolutions.DiscreteSuperContinuum
/-- The Cantor cube `2 ^ ι` over `DiscreteSuperContinuum`. -/
abbrev Space : Type := ι → Bool

theorem nonempty : Nonempty Space := ⟨fun _ ↦ false⟩

theorem nontrivial : Nontrivial Space := by
  let _ : Uncountable ι := SizeTwoGapResolutions.discreteSuperContinuum_uncountable
  let i := Classical.arbitrary ι
  exact ⟨fun _ ↦ false, fun _ ↦ true, fun h ↦ by have := congrFun h i; cases this⟩

theorem compactSpace : CompactSpace Space := inferInstance

theorem t2Space : T2Space Space := inferInstance

theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := inferInstance

theorem admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure Space :=
  boolPower_admitsTopologicalGroupStructure

theorem bihomogeneousSpace : BihomogeneousSpace Space :=
  have := admitsTopologicalGroupStructure
  PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

theorem countableChainCondition :
    ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  ccc_pi_of_separable (Y := fun _ : ι ↦ Bool)

theorem not_card_le_two_pow_continuum : ¬(#Space ≤ 2 ^ 𝔠) := fun h ↦ by
  have hinj : Injective (fun i : ι ↦ (fun j : ι ↦ decide (j = i) : Space)) := fun i j hEq ↦ by
    have := congrFun hEq i
    simpa using this
  exact SizeTwoGapResolutions.discreteSuperContinuum_not_cardinalityAtMostTwoToContinuum
    ((Cardinal.mk_le_of_injective hinj).trans h)

theorem not_density_le_continuum : ¬(Cardinals.density Space ≤ 𝔠) := by
  intro hd
  rw [Cardinals.density_le_iff Cardinal.aleph0_le_continuum] at hd
  obtain ⟨D, hDdense, hDcard⟩ := hd
  let φ : ι → Set D := fun i ↦ {d : D | d.val i = true}
  have hφinj : Injective φ := by
    intro i j hEq
    by_contra hij
    let U : Set Space := {x | x i = true ∧ x j = false}
    have hUo : IsOpen U := by
      change IsOpen ((fun p : Space ↦ p i) ⁻¹' {true} ∩ (fun p : Space ↦ p j) ⁻¹' {false})
      exact ((isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply i)).inter
        ((isOpen_discrete ({false} : Set Bool)).preimage (continuous_apply j))
    have hUne : U.Nonempty := ⟨fun k ↦ decide (k = i), by simp [U, Ne.symm hij]⟩
    obtain ⟨d, hdU, hdD⟩ := hDdense.inter_open_nonempty U hUo hUne
    have h1 : (⟨d, hdD⟩ : D) ∈ φ i := hdU.1
    rw [hEq] at h1
    exact Bool.false_ne_true (hdU.2.symm.trans h1)
  have hle : #ι ≤ (2 : Cardinal.{0}) ^ 𝔠 := calc
    #ι ≤ #(Set D) := Cardinal.mk_le_of_injective hφinj
    _ = 2 ^ #D := by rw [Cardinal.mk_set]
    _ ≤ 2 ^ 𝔠 := Cardinal.power_le_power_left (by norm_num) hDcard
  exact SizeTwoGapResolutions.discreteSuperContinuum_not_cardinalityAtMostTwoToContinuum hle

private theorem isClosedEmbedding_cantorCubeOmegaOne :
    ∃ f : CantorCubeOmegaOne.Space → Space, IsClosedEmbedding f := by
  have hΩ_le : #OmegaOne ≤ #ι := by
    have h1 : #OmegaOne = Cardinal.aleph 1 := by
      change #(Ordinal.omega 1).ToType = _
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    have h2 : Cardinal.aleph 1 ≤ 𝔠 := Cardinal.aleph_one_le_continuum
    exact (h1.le.trans h2).trans ((Cardinal.cantor 𝔠).le.trans (by
      by_contra hlt; push Not at hlt
      exact SizeTwoGapResolutions.discreteSuperContinuum_not_cardinalityAtMostTwoToContinuum
        hlt.le))
  obtain ⟨e⟩ := (Cardinal.le_def OmegaOne ι).mp hΩ_le
  classical
  let f : CantorCubeOmegaOne.Space → Space := fun x i ↦
    if h : ∃ α : OmegaOne, e α = i then x h.choose else false
  have hf_cont : Continuous f := by
    refine continuous_pi fun i ↦ ?_
    by_cases h : ∃ α : OmegaOne, e α = i
    · simpa [f, dite_eq_left h] using continuous_apply h.choose
    · simpa [f, dite_eq_right h] using continuous_const
  have hf_inj : Injective f := fun x y hEq ↦ by
    funext α
    have := congrFun hEq (e α)
    have h : ∃ β : OmegaOne, e β = e α := ⟨α, rfl⟩
    simp only [f, dite_eq_left h] at this
    rwa [e.injective h.choose_spec] at this
  exact ⟨f, hf_cont.isClosedEmbedding hf_inj⟩

theorem not_countablyTightSpace : ¬CountablyTightSpace Space := fun _ ↦ by
  obtain ⟨f, hce⟩ := isClosedEmbedding_cantorCubeOmegaOne
  exact CantorCubeOmegaOne.not_countablyTightSpace
    (SatV3.countablyTightSpace_of_isEmbedding hce.isEmbedding)

theorem not_sequentialSpace : ¬SequentialSpace Space := fun _ ↦ by
  obtain ⟨f, hce⟩ := isClosedEmbedding_cantorCubeOmegaOne
  have hseq : SequentialSpace CantorCubeOmegaOne.Space := by
    refine ⟨fun s hs ↦ ?_⟩
    rw [hce.isClosed_iff_image_isClosed]
    apply IsSeqClosed.isClosed
    intro u y hu hlim
    have hcl_r : IsClosed (range f) := hce.isClosed_range
    have hyr : y ∈ range f := hcl_r.mem_of_tendsto hlim
      (Eventually.of_forall fun n ↦ by obtain ⟨x, _, hfx⟩ := hu n; exact ⟨x, hfx⟩)
    obtain ⟨x, rfl⟩ := hyr
    choose g hg hgf using hu
    have hg_lim : Tendsto g atTop (𝓝 x) :=
      hce.isEmbedding.tendsto_nhds_iff.mpr (by simpa only [Function.comp_def, hgf] using hlim)
    exact ⟨x, hs hg hg_lim, rfl⟩
  have hct : CountablyTightSpace CantorCubeOmegaOne.Space :=
    @CompactHausdorff.sequential_countablyTight _ _ hseq
  exact CantorCubeOmegaOne.not_countablyTightSpace hct

end GiantCantorCube

end TopologyByExample
