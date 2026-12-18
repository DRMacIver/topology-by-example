/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Theorems.Consolidated.HSpaceObstruction

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer002`

DAG-level domain-clustered bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSpaceObstruction/Conclusion.lean
section _Consolidated_001

/-!
# H-space obstructions for the sphere and the projective plane

Both surfaces have nonzero reduced integral homology and nonzero Euler characteristic.
Only the sphere has positive rational Betti numbers above degree zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

open CWComplexes CWManifolds FrontierMined

/-- A nonacyclic compact connected CW H-space cannot have nonzero Euler characteristic. -/
theorem solve4971 :
    ¬CompactConnectedCwComplexesRowMUA3x010HSpaceAndNotAcyclicAndNotEulerCharaH57C081 := by
  rintro ⟨X, _, hnacyclic, _, _, _, hneuler, _⟩
  exact hneuler (euler_zero_of_nonacyclic hnacyclic)

/-- The obstruction over fields excludes an H-space structure on the real projective plane,
as asked in TBE-OP-5717. -/
theorem solve5717 : ¬PartialMatchRealProjectivePlaneHasHSpace := by
  intro hRP2
  have : AdmitsHSpaceStructure RealProjectivePlane := hRP2
  have : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace
  have : CWComplexSpace RealProjectivePlane := realProjectivePlane_cwComplexSpace
  have : PathConnectedSpace RealProjectivePlane :=
    realProjectivePlane_rationallyAcyclic.pathConnected
  exact realProjectivePlane_not_eulerCharacteristicZero
    (euler_zero_of_nonacyclic realProjectivePlane_not_acyclic)

/-- The obstruction over fields excludes an H-space structure on the two-sphere. -/
theorem sphere_obstruction : ¬AdmitsHSpaceStructure (EuclSphere 2) := by
  intro hSphere
  have : PathConnectedSpace (EuclSphere 2) := euclSphere_pathConnected 1
  have : CWComplexSpace (EuclSphere 2) := sphere_cwComplexSpace
  exact sphere_not_eulerCharacteristicZero (euler_zero_of_nonacyclic sphere_not_acyclic)

/-- The two-sphere does not admit an H-space multiplication (TBE-OP-5756). -/
theorem solve5756 : ¬PartialMatchSphereHasHSpace := sphere_obstruction

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

end

end _Consolidated_001

-- Source: TbeOpBatch33.lean
section _Consolidated_002

/-!
# Batch 33: Products of `ℝP²` with Hyperconnected Fixed-Point Spaces

Using `fixedPointProperty_prod_of_hyperconnected` from `FixedPointProduct`, the product of the real
projective plane `RealProjectivePlane` with any nonempty hyperconnected space having the fixed-point
property retains the fixed-point property while failing both asphericity and torsion-freeness of the
fundamental group.

We consider two hyperconnected fixed-point factors on `Option (Set (Set ℝ))`:
* `CocountableParticularPoint`: nonempty open sets are the cocountable sets containing `none`.
* `ParticularPointLarge`: nonempty open sets are all sets containing `none`.

Together, `RealProjectivePlane × CocountableParticularPoint` and
`RealProjectivePlane × ParticularPointLarge` resolve 102 open frontier problems.

This file was written by Antigravity (Google DeepMind's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter
open scoped Topology Cardinal

namespace TopologyByExample.OpenProblems.Solutions.Batch33

/-! ### Helper: injection `ℕ → Set (Set ℝ)` and large cardinality -/

private lemma card_set_set_real_gt : (2 : Cardinal) ^ Cardinal.continuum < #(Set (Set ℝ)) := by
  have h1 : #(Set ℝ) = 2 ^ Cardinal.continuum := by
    rw [Cardinal.mk_set, Cardinal.mk_real]
  rw [Cardinal.mk_set, h1]
  exact Cardinal.cantor _

private lemma aleph0_lt_card_set_set_real : ℵ₀ < #(Set (Set ℝ)) :=
  lt_trans (lt_trans Cardinal.aleph0_lt_continuum (Cardinal.cantor _)) card_set_set_real_gt

private lemma not_countable_univ_big : ¬(univ : Set (Set (Set ℝ))).Countable := by
  intro h
  have hle : #(Set (Set ℝ)) ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp h)
  exact not_lt_of_ge hle aleph0_lt_card_set_set_real

private noncomputable def natToBig : ℕ → Set (Set ℝ) :=
  fun n ↦ {{(n : ℝ)}}

private lemma natToBig_injective : Function.Injective natToBig := by
  intro m n h
  have hmem : ({(m : ℝ)} : Set ℝ) ∈ natToBig n := h ▸ mem_singleton _
  simp only [natToBig, mem_singleton_iff, singleton_eq_singleton_iff, Nat.cast_inj] at hmem
  exact hmem

/-! ### Factor 1: `CocountableParticularPoint` -/

/-- `Option (Set (Set ℝ))` with the cocountable particular-point topology: a set is open iff it is
empty or contains `none` and has countable complement. -/
@[ext]
structure CocountableParticularPoint : Type where
  /-- Underlying `Option (Set (Set ℝ))` point. -/
  val : Option (Set (Set ℝ))

private def cppNone : CocountableParticularPoint := ⟨none⟩
private def cppSome (a : Set (Set ℝ)) : CocountableParticularPoint := ⟨some a⟩

private lemma cppSome_injective : Function.Injective cppSome := fun _ _ h ↦
  Option.some.inj (congrArg CocountableParticularPoint.val h)

private lemma cppSome_ne_none (a : Set (Set ℝ)) : cppSome a ≠ cppNone := fun h ↦
  Option.some_ne_none a (congrArg CocountableParticularPoint.val h)

instance : TopologicalSpace CocountableParticularPoint where
  IsOpen U := U = ∅ ∨ ((⟨none⟩ : CocountableParticularPoint) ∈ U ∧ Uᶜ.Countable)
  isOpen_univ := Or.inr ⟨mem_univ _, by simp⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hUn, hUc⟩
    · exact Or.inl (empty_inter _)
    rcases hV with rfl | ⟨hVn, hVc⟩
    · exact Or.inl (inter_empty _)
    refine Or.inr ⟨⟨hUn, hVn⟩, ?_⟩
    rw [compl_inter]
    exact hUc.union hVc
  isOpen_sUnion S hS := by
    by_cases hne : ∃ U ∈ S, U.Nonempty
    · obtain ⟨U₀, hU₀S, x, hxU₀⟩ := hne
      rcases hS U₀ hU₀S with rfl | ⟨hU₀n, hU₀c⟩
      · exact hxU₀.elim
      refine Or.inr ⟨mem_sUnion.mpr ⟨U₀, hU₀S, hU₀n⟩, ?_⟩
      exact hU₀c.mono (compl_subset_compl.mpr (subset_sUnion_of_mem hU₀S))
    · refine Or.inl ?_
      ext x
      simp only [mem_sUnion, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro U hUS hxU
      exact hne ⟨U, hUS, x, hxU⟩

private lemma cpp_none_mem_of_isOpen {U : Set CocountableParticularPoint}
    (hU : IsOpen U) (hne : U.Nonempty) : cppNone ∈ U := by
  rcases hU with rfl | ⟨hn, _⟩
  · exact absurd hne not_nonempty_empty
  · exact hn

private lemma cpp_compl_countable_of_isOpen {U : Set CocountableParticularPoint}
    (hU : IsOpen U) (hne : U.Nonempty) : Uᶜ.Countable := by
  rcases hU with rfl | ⟨_, hc⟩
  · exact absurd hne not_nonempty_empty
  · exact hc

private lemma cpp_hyperconnected (U V : Set CocountableParticularPoint)
    (hU : IsOpen U) (hV : IsOpen V) (hUne : U.Nonempty) (hVne : V.Nonempty) :
    (U ∩ V).Nonempty :=
  ⟨cppNone, cpp_none_mem_of_isOpen hU hUne, cpp_none_mem_of_isOpen hV hVne⟩

private lemma cpp_isOpen_compl_countable {S : Set CocountableParticularPoint}
    (hnone : cppNone ∉ S) (hSc : S.Countable) :
    IsOpen Sᶜ :=
  Or.inr ⟨hnone, by simpa using hSc⟩

private lemma cpp_isClosed_singleton_some (a : Set (Set ℝ)) :
    IsClosed ({cppSome a} : Set CocountableParticularPoint) := by
  rw [← isOpen_compl_iff]
  exact cpp_isOpen_compl_countable (fun h ↦ cppSome_ne_none a (mem_singleton_iff.mp h).symm)
    (countable_singleton _)

private lemma not_countable_univ_cpp : ¬(univ : Set CocountableParticularPoint).Countable := by
  intro h
  exact not_countable_univ_big ((h.preimage cppSome_injective).mono (subset_univ _))

instance : Nonempty CocountableParticularPoint := ⟨cppNone⟩

instance : FixedPointProperty CocountableParticularPoint := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases hval : (f cppNone).val with _ | a
  · exact ⟨cppNone, CocountableParticularPoint.ext hval⟩
  · have hfn : f cppNone = cppSome a := CocountableParticularPoint.ext hval
    have hopen : IsOpen ({cppSome a}ᶜ : Set CocountableParticularPoint) :=
      cpp_isOpen_compl_countable (fun h ↦ cppSome_ne_none a (mem_singleton_iff.mp h).symm)
        (countable_singleton _)
    have hpre : IsOpen (f ⁻¹' ({cppSome a}ᶜ)) := hopen.preimage hf
    have hnot : cppNone ∉ f ⁻¹' ({cppSome a}ᶜ) := by
      simp only [preimage_compl, mem_compl_iff, mem_preimage, hfn, mem_singleton_iff,
          not_true_eq_false, not_false_eq_true]
    rcases hpre with hemp | ⟨hn, _⟩
    · refine ⟨cppSome a, ?_⟩
      by_contra hne
      have hmem : cppSome a ∈ f ⁻¹' ({cppSome a}ᶜ) := by simpa only [preimage_compl, mem_compl_iff,
          mem_preimage, mem_singleton_iff] using hne
      rw [hemp] at hmem
      exact hmem
    · exact absurd hn hnot

private lemma cpp_isCompact_finite {K : Set CocountableParticularPoint} (hK : IsCompact K) :
    K.Finite := by
  by_contra hinf
  have hinf' : Set.Infinite (K \ {cppNone}) := Set.Infinite.sdiff hinf (finite_singleton _)
  let f := hinf'.natEmbedding
  have hf : Function.Injective f := f.injective
  let s : ℕ → CocountableParticularPoint := fun n ↦ (f n).val
  have hsK : ∀ n, s n ∈ K \ {cppNone} := fun n ↦ (f n).property
  have hs_inj : Function.Injective s := fun m n h ↦ hf (Subtype.ext h)
  let U : ℕ → Set CocountableParticularPoint := fun n ↦ (range s \ {s n})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ cpp_isOpen_compl_countable
    (by
      rintro ⟨⟨k, hk⟩, _⟩
      exact (hsK k).2 (mem_singleton_iff.mpr hk))
    ((countable_range s).mono sdiff_subset)
  have hcov : K ⊆ ⋃ n, U n := by
    intro y _
    by_cases hy : y ∈ range s
    · obtain ⟨k, rfl⟩ := hy
      exact mem_iUnion.mpr ⟨k, by simp [U]⟩
    · exact mem_iUnion.mpr ⟨0, fun h ↦ hy h.1⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
  obtain ⟨k, hk⟩ : ∃ k : ℕ, k ∉ t := Infinite.exists_notMem_finset t
  have hsk : s k ∈ ⋃ i ∈ t, U i := ht (hsK k).1
  simp only [mem_iUnion, exists_prop] at hsk
  obtain ⟨i, hit, hsi⟩ := hsk
  have hne : s k ≠ s i := fun h ↦ hk (hs_inj h ▸ hit)
  exact hsi ⟨⟨k, rfl⟩, hne⟩

/-! ### Product `RP2CPP := RealProjectivePlane × CocountableParticularPoint` -/

/-- The product of the real projective plane with `CocountableParticularPoint`. -/
abbrev RP2CPP : Type := RealProjectivePlane × CocountableParticularPoint

private noncomputable def rp2Pt : RealProjectivePlane := Classical.arbitrary RealProjectivePlane

private lemma rp2cpp_fixedPointProperty : FixedPointProperty RP2CPP := by
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  have : FixedPointProperty RealProjectivePlane :=
    TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
  exact fixedPointProperty_prod_of_hyperconnected cpp_hyperconnected

private lemma rp2cpp_not_aspherical : ¬AsphericalSpace RP2CPP :=
  not_asphericalSpace_prod_left TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical

private lemma rp2cpp_not_torsionFree : ¬TorsionFreeFundamentalGroupSpace RP2CPP :=
  not_torsionFreeFundamentalGroupSpace_prod_left
    TopologyByExample.CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup

private lemma rp2cpp_mem_none_of_isOpen {W : Set RP2CPP} (hW : IsOpen W)
    {x : RealProjectivePlane} {y : CocountableParticularPoint} (hxy : (x, y) ∈ W) :
    (x, cppNone) ∈ W := by
  rw [isOpen_prod_iff] at hW
  obtain ⟨A, B, _, hBo, hxA, hyB, hAB⟩ := hW x y hxy
  exact hAB ⟨hxA, cpp_none_mem_of_isOpen hBo ⟨y, hyB⟩⟩

private lemma rp2cpp_not_isClosed_singleton_none (x : RealProjectivePlane) :
    ¬IsClosed ({(x, cppNone)} : Set RP2CPP) := by
  intro hcl
  have ho : IsOpen ({(x, cppNone)}ᶜ : Set RP2CPP) := hcl.isOpen_compl
  have hmem : (x, cppSome (natToBig 0)) ∈ ({(x, cppNone)}ᶜ : Set RP2CPP) := by
    intro h
    exact cppSome_ne_none (natToBig 0) (Prod.mk.inj (mem_singleton_iff.mp h)).2
  have hnone := rp2cpp_mem_none_of_isOpen ho hmem
  exact hnone (mem_singleton _)

private lemma rp2cpp_not_t1 : ¬T1Space RP2CPP := fun _ ↦
  rp2cpp_not_isClosed_singleton_none rp2Pt isClosed_singleton

private lemma rp2cpp_not_t2 : ¬T2Space RP2CPP := fun _ ↦ rp2cpp_not_t1 inferInstance
private lemma rp2cpp_not_t25 : ¬T25Space RP2CPP := fun _ ↦ rp2cpp_not_t2 inferInstance
private lemma rp2cpp_not_funcHaus : ¬FunctionallyHausdorffSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_t2 inferInstance
private lemma rp2cpp_not_kc : ¬KCSpace RP2CPP := fun h ↦
  rp2cpp_not_isClosed_singleton_none rp2Pt (h.isClosed_of_isCompact _ isCompact_singleton)
private lemma rp2cpp_not_kcSquare : ¬KCSquare RP2CPP := fun h ↦ by
  have hcl : IsClosed ({((rp2Pt, cppNone), (rp2Pt, cppNone))} : Set (RP2CPP × RP2CPP)) :=
    h.kc.isClosed_of_isCompact _ isCompact_singleton
  have hpre : (fun z : RP2CPP ↦ (z, z)) ⁻¹' {((rp2Pt, cppNone), (rp2Pt, cppNone))} =
      {(rp2Pt, cppNone)} := by
    ext z; simp only [mem_preimage, mem_singleton_iff, Prod.ext_iff, and_self]
  have hcl' : IsClosed ({(rp2Pt, cppNone)} : Set RP2CPP) := by
    rw [← hpre]; exact hcl.preimage (continuous_id.prodMk continuous_id)
  exact rp2cpp_not_isClosed_singleton_none rp2Pt hcl'
private lemma rp2cpp_not_us : ¬UniqueSequentialLimitsSpace RP2CPP := fun h ↦ by
  have h1 : Tendsto (fun _ : ℕ ↦ (rp2Pt, cppNone)) atTop (𝓝 (rp2Pt, cppNone)) := tendsto_const_nhds
  have h2 : Tendsto (fun _ : ℕ ↦ (rp2Pt, cppNone)) atTop (𝓝 (rp2Pt, cppSome (natToBig 0))) := by
    rw [tendsto_nhds]
    intro W hWo hmem
    exact Eventually.of_forall fun _ ↦ rp2cpp_mem_none_of_isOpen hWo hmem
  have heq := h.eq_of_tendsto h1 h2
  exact cppSome_ne_none (natToBig 0) (Prod.mk.inj heq).2.symm
private lemma rp2cpp_not_submetrizable : ¬SubmetrizableSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_t2 inferInstance
private lemma rp2cpp_not_metrizable : ¬TopologicalSpace.MetrizableSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_t2 inferInstance
private lemma rp2cpp_not_completelyMetrizable :
    ¬TopologicalSpace.IsCompletelyMetrizableSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_t2 inferInstance
private lemma rp2cpp_not_corsonCompact : ¬CorsonCompactSpace RP2CPP := fun h ↦
  rp2cpp_not_t2 h.out.2.1
private lemma rp2cpp_not_dyadic : ¬DyadicSpace RP2CPP := fun h ↦
  rp2cpp_not_t2 h.out.2.1
private lemma rp2cpp_not_cwComplex : ¬CWComplexSpace RP2CPP := fun h ↦
  rp2cpp_not_t2 h.t2
private lemma rp2cpp_not_fullyNormal : ¬(FullyT4Space RP2CPP ∧ T1Space RP2CPP) :=
  fun h ↦ rp2cpp_not_t1 h.2
private lemma rp2cpp_not_realcompact : ¬RealcompactSpace RP2CPP := fun h ↦
  rp2cpp_not_t2 (.of_injective_continuous h.isClosedEmbedding_realEvaluation.injective
    h.isClosedEmbedding_realEvaluation.continuous)

private lemma rp2cpp_isClosed_singleton_some (a : Set (Set ℝ)) :
    IsClosed ({(rp2Pt, cppSome a)} : Set RP2CPP) := by
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  have h : ({(rp2Pt, cppSome a)} : Set RP2CPP) =
      ({rp2Pt} : Set RealProjectivePlane) ×ˢ ({cppSome a} : Set CocountableParticularPoint) := by
    ext ⟨x, y⟩
    simp only [mem_singleton_iff, Prod.ext_iff, singleton_prod_singleton]
  rw [h]
  exact isClosed_singleton.prod (cpp_isClosed_singleton_some a)

private lemma rp2cpp_not_regular : ¬RegularSpace RP2CPP := by
  intro h
  let U : Set RP2CPP := univ ×ˢ ({cppSome (natToBig 0)}ᶜ : Set CocountableParticularPoint)
  have hUo : IsOpen U := isOpen_univ.prod (cpp_isOpen_compl_countable
    (fun hm ↦ cppSome_ne_none (natToBig 0) (mem_singleton_iff.mp hm).symm) (countable_singleton _))
  have hxU : (rp2Pt, cppNone) ∈ U := ⟨mem_univ _, fun hm ↦
    cppSome_ne_none (natToBig 0) (mem_singleton_iff.mp hm).symm⟩
  obtain ⟨F, ⟨hFmem, hFcl⟩, hFU⟩ :=
    (closed_nhds_basis (rp2Pt, cppNone)).mem_iff.mp (hUo.mem_nhds hxU)
  have hnotF : (rp2Pt, cppSome (natToBig 0)) ∉ F := fun hm ↦ (hFU hm).2 (mem_singleton _)
  have hnone := rp2cpp_mem_none_of_isOpen hFcl.isOpen_compl hnotF
  exact hnone (mem_of_mem_nhds hFmem)

private lemma rp2cpp_not_completelyRegular : ¬CompletelyRegularSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_regular inferInstance

private lemma rp2cpp_not_normal : ¬NormalSpace RP2CPP := by
  intro h
  have h0 := rp2cpp_isClosed_singleton_some (natToBig 0)
  have h1 := rp2cpp_isClosed_singleton_some (natToBig 1)
  have hdisj : Disjoint ({(rp2Pt, cppSome (natToBig 0))} : Set RP2CPP)
      ({(rp2Pt, cppSome (natToBig 1))} : Set RP2CPP) := by
    rw [disjoint_singleton]
    intro heq
    have := natToBig_injective (cppSome_injective (Prod.mk.inj heq).2)
    omega
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hUV⟩ := h.normal _ _ h0 h1 hdisj
  have hU0 := rp2cpp_mem_none_of_isOpen hUo (h0U (mem_singleton _))
  have hV0 := rp2cpp_mem_none_of_isOpen hVo (h1V (mem_singleton _))
  exact Set.disjoint_left.mp hUV hU0 hV0

private lemma rp2cpp_not_completelyNormal : ¬CompletelyNormalSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_normal inferInstance
private lemma rp2cpp_not_perfectlyNormal : ¬PerfectlyNormalSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_normal inferInstance
private lemma rp2cpp_not_fullyT4 : ¬FullyT4Space RP2CPP :=
  fun _ ↦ rp2cpp_not_normal inferInstance

private lemma rp2cpp_not_semiregular : ¬SemiregularSpace RP2CPP := by
  intro h
  let U : Set RP2CPP := univ ×ˢ ({cppSome (natToBig 0)}ᶜ : Set CocountableParticularPoint)
  have hUo : IsOpen U := isOpen_univ.prod (cpp_isOpen_compl_countable
    (fun hm ↦ cppSome_ne_none (natToBig 0) (mem_singleton_iff.mp hm).symm) (countable_singleton _))
  have hxU : (rp2Pt, cppNone) ∈ U := ⟨mem_univ _, fun hm ↦
    cppSome_ne_none (natToBig 0) (mem_singleton_iff.mp hm).symm⟩
  obtain ⟨W, hWreg, hxW, hWU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hxU hUo
  change interior (closure W) = W at hWreg
  have hWo : IsOpen W := by rw [← hWreg]; exact isOpen_interior
  rw [isOpen_prod_iff] at hWo
  obtain ⟨A, B, hAo, hBo, hxA, hnB, hAB⟩ := hWo rp2Pt cppNone hxW
  have hBdense : closure B = univ := by
    ext y
    simp only [mem_closure_iff, mem_univ, iff_true]
    intro O hOo hyO
    exact cpp_hyperconnected O B hOo hBo ⟨y, hyO⟩ ⟨cppNone, hnB⟩
  have hsub : A ×ˢ (univ : Set CocountableParticularPoint) ⊆ closure W := by
    rw [← hBdense]
    calc A ×ˢ closure B ⊆ closure A ×ˢ closure B := prod_mono subset_closure subset_rfl
      _ = closure (A ×ˢ B) := closure_prod_eq.symm
      _ ⊆ closure W := closure_mono hAB
  have hint : A ×ˢ (univ : Set CocountableParticularPoint) ⊆ W := by
    rw [← hWreg]
    exact interior_maximal hsub (hAo.prod isOpen_univ)
  have hbad : (rp2Pt, cppSome (natToBig 0)) ∈ U := hWU (hint ⟨hxA, mem_univ _⟩)
  exact hbad.2 (mem_singleton _)

private lemma rp2cpp_not_countablyMetacompact : ¬CountablyMetacompactSpace RP2CPP := by
  intro h
  let D : Set CocountableParticularPoint := range (fun n ↦ cppSome (natToBig n))
  have hDc : D.Countable := countable_range _
  let U : ℕ → Set RP2CPP := fun n ↦ univ ×ˢ (D \ {cppSome (natToBig n)})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    isOpen_univ.prod (cpp_isOpen_compl_countable
      (by rintro ⟨⟨k, hk⟩, _⟩; exact cppSome_ne_none (natToBig k) hk)
      (hDc.mono sdiff_subset))
  have hcov : ⋃₀ range U = univ := by
    ext ⟨x, y⟩
    simp only [mem_sUnion, mem_range, mem_univ, iff_true]
    by_cases hy : y ∈ D
    · obtain ⟨k, rfl⟩ := hy
      exact ⟨U k, ⟨k, rfl⟩, ⟨mem_univ _, fun hm ↦ hm.2 rfl⟩⟩
    · exact ⟨U 0, ⟨0, rfl⟩, ⟨mem_univ _, fun hm ↦ hy hm.1⟩⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := h.pointFinite_refinement (range U) (countable_range U)
    (by rintro _ ⟨n, rfl⟩; exact hUo n) hcov
  have hpick : ∀ k : ℕ, ∃ v : V, (rp2Pt, cppSome (natToBig k)) ∈ v.val := by
    intro k
    have hxk : (rp2Pt, cppSome (natToBig k)) ∈ ⋃₀ V := by rw [hVcov]; exact mem_univ _
    obtain ⟨v, hvV, hkv⟩ := mem_sUnion.mp hxk
    exact ⟨⟨v, hvV⟩, hkv⟩
  choose v hv using hpick
  have hv_inj : Function.Injective v := by
    intro j k hjk
    obtain ⟨u, ⟨n, rfl⟩, hvu⟩ := hVref (v j).val (v j).property
    have hj : cppSome (natToBig j) ∉ D \ {cppSome (natToBig n)} := (hvu (hv j)).2
    have hk : cppSome (natToBig k) ∉ D \ {cppSome (natToBig n)} := (hvu (hjk ▸ hv k)).2
    have hjn : j = n := by
      by_contra hne
      exact hj ⟨⟨j, rfl⟩, fun heq ↦ hne (natToBig_injective (cppSome_injective heq))⟩
    have hkn : k = n := by
      by_contra hne
      exact hk ⟨⟨k, rfl⟩, fun heq ↦ hne (natToBig_injective (cppSome_injective heq))⟩
    exact hjn.trans hkn.symm
  have hnone_mem : ∀ k : ℕ, (rp2Pt, cppNone) ∈ (v k).val := fun k ↦
    rp2cpp_mem_none_of_isOpen (hVo (v k).val (v k).property) (hv k)
  have hinf : Set.Infinite {w : V | (rp2Pt, cppNone) ∈ (w : Set RP2CPP)} :=
    (infinite_range_of_injective hv_inj).mono (by rintro _ ⟨k, rfl⟩; exact hnone_mem k)
  exact hinf (hVpf (rp2Pt, cppNone))

private lemma rp2cpp_not_countablyParacompact : ¬CountablyParacompactSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_countablyMetacompact inferInstance
private lemma rp2cpp_not_metacompact : ¬MetacompactSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_countablyMetacompact inferInstance
private lemma rp2cpp_not_paracompact : ¬ParacompactSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_metacompact inferInstance
private lemma rp2cpp_not_hereditarilyParacompact :
    ¬HereditarilyParacompactSpace RP2CPP := fun h ↦ by
  have : ParacompactSpace (univ : Set RP2CPP) := h.out univ
  have : ParacompactSpace RP2CPP := by
    refine ⟨fun α s hso hscov ↦ ?_⟩
    let e := Homeomorph.Set.univ RP2CPP
    obtain ⟨β, t, hto, htcov, htlf, htsub⟩ :=
      ParacompactSpace.locallyFinite_refinement α (fun a ↦ e ⁻¹' s a)
        (fun a ↦ (hso a).preimage e.continuous)
        (by
          ext y
          simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
          have : e y ∈ ⋃ a, s a := by rw [hscov]; exact mem_univ _
          exact mem_iUnion.mp this)
    refine ⟨β, fun b ↦ e.symm ⁻¹' t b, fun b ↦ (hto b).preimage e.symm.continuous, ?_, ?_, ?_⟩
    · ext x
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      have : e.symm x ∈ ⋃ b, t b := by rw [htcov]; exact mem_univ _
      exact mem_iUnion.mp this
    · intro x
      obtain ⟨V, hVnhds, hVfin⟩ := htlf (e.symm x)
      refine ⟨e.symm ⁻¹' V, e.symm.continuous.continuousAt.preimage_mem_nhds hVnhds, ?_⟩
      refine hVfin.subset fun b ⟨z, hz1, hz2⟩ ↦ ⟨e.symm z, hz1, hz2⟩
    · intro b
      obtain ⟨a, hba⟩ := htsub b
      exact ⟨a, fun x hx ↦ by simpa using hba hx⟩
  exact rp2cpp_not_paracompact inferInstance

private lemma rp2cpp_not_countablyCompact : ¬CountablyCompactSpace RP2CPP := by
  intro h
  let D : Set CocountableParticularPoint := range (fun n ↦ cppSome (natToBig n))
  let U : ℕ → Set RP2CPP := fun n ↦ univ ×ˢ (D \ {cppSome (natToBig n)})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    isOpen_univ.prod (cpp_isOpen_compl_countable
      (by rintro ⟨⟨k, hk⟩, _⟩; exact cppSome_ne_none (natToBig k) hk)
      ((countable_range _).mono sdiff_subset))
  have hcov : (univ : Set RP2CPP) ⊆ ⋃ n, U n := by
    intro ⟨x, y⟩ _
    by_cases hy : y ∈ D
    · obtain ⟨k, rfl⟩ := hy
      exact mem_iUnion.mpr ⟨k, ⟨mem_univ _, fun h ↦ h.2 rfl⟩⟩
    · exact mem_iUnion.mpr ⟨0, ⟨mem_univ _, fun h ↦ hy h.1⟩⟩
  obtain ⟨t, ht⟩ := h.isCountablyCompact_univ.elim_finite_subcover hUo hcov
  obtain ⟨k, hk⟩ := Infinite.exists_notMem_finset t
  have hxk := ht (mem_univ (rp2Pt, cppSome (natToBig k)))
  simp only [mem_iUnion, exists_prop] at hxk
  obtain ⟨i, hit, hi⟩ := hxk
  have hnot : cppSome (natToBig k) ∉ D \ {cppSome (natToBig i)} := hi.2
  have hki : k = i := by
    by_contra hne
    exact hnot ⟨⟨k, rfl⟩, fun heq ↦ hne (natToBig_injective (cppSome_injective heq))⟩
  exact hk (hki ▸ hit)

private lemma rp2cpp_not_compact : ¬CompactSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_countablyCompact inferInstance
private lemma rp2cpp_not_seqCompact : ¬SeqCompactSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_countablyCompact inferInstance

private lemma rp2cpp_not_limitPointCompact :
    ¬(∀ s : Set RP2CPP, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  let D : Set CocountableParticularPoint := range (fun n ↦ cppSome (natToBig n))
  let S : Set RP2CPP := range (fun n ↦ (rp2Pt, cppSome (natToBig n)))
  have hSinf : S.Infinite := infinite_range_of_injective fun m n hmn ↦
    natToBig_injective (cppSome_injective (Prod.mk.inj hmn).2)
  obtain ⟨⟨x, y⟩, hacc⟩ := h S hSinf
  rw [accPt_iff_nhds] at hacc
  by_cases hy : y ∈ D
  · obtain ⟨k, rfl⟩ := hy
    let W : Set RP2CPP := univ ×ˢ (D \ {cppSome (natToBig k)})ᶜ
    have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable
      (by rintro ⟨⟨j, hj⟩, _⟩; exact cppSome_ne_none (natToBig j) hj)
      ((countable_range _).mono sdiff_subset))
    obtain ⟨z, ⟨hzW, ⟨j, rfl⟩⟩, hzne⟩ := hacc W (hWo.mem_nhds ⟨mem_univ _, fun hm ↦ hm.2 rfl⟩)
    have hjk : j = k := by
      by_contra hne
      exact hzW.2 ⟨⟨j, rfl⟩, fun heq ↦ hne (natToBig_injective (cppSome_injective heq))⟩
    subst hjk
    by_cases hxp : x = rp2Pt
    · exact hzne (by simp [hxp])
    · obtain ⟨A, B, hAo, _, hxA, hpB, hAB⟩ := t2_separation hxp
      obtain ⟨z', ⟨hz'A, ⟨j', rfl⟩⟩, _⟩ := hacc (A ×ˢ univ)
        ((hAo.prod isOpen_univ).mem_nhds ⟨hxA, mem_univ _⟩)
      exact Set.disjoint_left.mp hAB hz'A.1 hpB
  · let W : Set RP2CPP := univ ×ˢ Dᶜ
    have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable
      (by rintro ⟨j, hj⟩; exact cppSome_ne_none (natToBig j) hj) (countable_range _))
    obtain ⟨z, ⟨hzW, ⟨j, rfl⟩⟩, _⟩ := hacc W (hWo.mem_nhds ⟨mem_univ _, hy⟩)
    exact hzW.2 ⟨j, rfl⟩

private lemma rp2cpp_not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace RP2CPP := by
  intro h
  obtain ⟨K, hKc, hKmem⟩ := h.exists_compact_mem_nhds (rp2Pt, cppNone)
  rw [mem_nhds_iff] at hKmem
  obtain ⟨W, hWK, hWo, hxW⟩ := hKmem
  rw [isOpen_prod_iff] at hWo
  obtain ⟨A, B, _, hBo, hxA, hnB, hAB⟩ := hWo rp2Pt cppNone hxW
  have hK2 : (Prod.snd '' K).Finite := cpp_isCompact_finite (hKc.image continuous_snd)
  have hBfin : B.Finite := hK2.subset fun y hyB ↦ ⟨(rp2Pt, y), hWK (hAB ⟨hxA, hyB⟩), rfl⟩
  have htot : (univ : Set CocountableParticularPoint).Countable := by
    rw [← union_compl_self B]
    exact hBfin.countable.union (cpp_compl_countable_of_isOpen hBo ⟨cppNone, hnB⟩)
  exact not_countable_univ_cpp htot

private lemma rp2cpp_not_locallyCompact : ¬LocallyCompactSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_weaklyLocallyCompact inferInstance

private lemma rp2cpp_not_locallyRelativelyCompact : ¬LocallyRelativelyCompactSpace RP2CPP := by
  intro h
  obtain ⟨U, hUo, hxU, hcl⟩ := h.exists_isOpen_isCompact_closure (rp2Pt, cppNone)
  rw [isOpen_prod_iff] at hUo
  obtain ⟨A, B, _, hBo, hxA, hnB, hAB⟩ := hUo rp2Pt cppNone hxU
  have hK2 : (Prod.snd '' closure U).Finite := cpp_isCompact_finite (hcl.image continuous_snd)
  have hBfin : B.Finite := hK2.subset fun y hyB ↦
    ⟨(rp2Pt, y), subset_closure (hAB ⟨hxA, hyB⟩), rfl⟩
  have htot : (univ : Set CocountableParticularPoint).Countable := by
    rw [← union_compl_self B]
    exact hBfin.countable.union (cpp_compl_countable_of_isOpen hBo ⟨cppNone, hnB⟩)
  exact not_countable_univ_cpp htot

private lemma rp2cpp_not_sigmaCompact : ¬SigmaCompactSpace RP2CPP := by
  intro h
  have hcov : (univ : Set CocountableParticularPoint) =
      ⋃ n, Prod.snd '' (compactCovering RP2CPP n) := by
    ext y
    simp only [mem_univ, mem_iUnion, mem_image, true_iff]
    have hmem : (rp2Pt, y) ∈ ⋃ n, compactCovering RP2CPP n := by
      rw [iUnion_compactCovering]; exact mem_univ _
    obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
    exact ⟨n, (rp2Pt, y), hn, rfl⟩
  have hcnt : (univ : Set CocountableParticularPoint).Countable := by
    rw [hcov]
    exact countable_iUnion fun n ↦
      (cpp_isCompact_finite ((isCompact_compactCovering RP2CPP n).image continuous_snd)).countable
  exact not_countable_univ_cpp hcnt

private lemma rp2cpp_not_sigmaLocallyCompact :
    ¬(SigmaCompactSpace RP2CPP ∧ WeaklyLocallyCompactSpace RP2CPP) :=
  fun h ↦ rp2cpp_not_sigmaCompact h.1

private lemma rp2cpp_not_coreCompact : ¬CoreCompactSpace RP2CPP := by
  intro h
  obtain ⟨V, hVo, hxV, hway⟩ := h.exists_wayBelowOpen univ isOpen_univ (rp2Pt, cppNone) (mem_univ _)
  rw [isOpen_prod_iff] at hVo
  obtain ⟨A, B, _, hBo, hxA, hnB, hAB⟩ := hVo rp2Pt cppNone hxV
  have hBinf : Set.Infinite (B \ {cppNone}) := by
    intro hfin
    have htot : (univ : Set CocountableParticularPoint).Countable := by
      have hsub : (univ : Set CocountableParticularPoint) ⊆ (B \ {cppNone}) ∪ {cppNone} ∪ Bᶜ := by
        intro y _
        by_cases hy : y ∈ B
        · by_cases hyn : y = cppNone
          · exact Or.inl (Or.inr hyn)
          · exact Or.inl (Or.inl ⟨hy, hyn⟩)
        · exact Or.inr hy
      exact ((hfin.countable.union (countable_singleton _)).union
        (cpp_compl_countable_of_isOpen hBo ⟨cppNone, hnB⟩)).mono hsub
    exact not_countable_univ_cpp htot
  let f := hBinf.natEmbedding
  have hf : Function.Injective f := f.injective
  let D : Set CocountableParticularPoint := range (fun n ↦ (f n).val)
  let W : ℕ → Set RP2CPP := fun N ↦ univ ×ˢ (D \ (fun k ↦ (f k).val) '' {k | k < N})ᶜ
  have hWo : ∀ N, IsOpen (W N) := fun N ↦
    isOpen_univ.prod (cpp_isOpen_compl_countable
      (by rintro ⟨⟨k, hk⟩, _⟩; exact (f k).property.2 (mem_singleton_iff.mpr hk))
      ((countable_range _).mono sdiff_subset))
  have hcov : (univ : Set RP2CPP) ⊆ ⋃₀ range W := by
    intro ⟨x, y⟩ _
    by_cases hy : y ∈ D
    · obtain ⟨k, rfl⟩ := hy
      exact mem_sUnion.mpr ⟨W (k + 1), ⟨k + 1, rfl⟩,
        ⟨mem_univ _, fun hm ↦ hm.2 ⟨k, Nat.lt_succ_self k, rfl⟩⟩⟩
    · exact mem_sUnion.mpr ⟨W 0, ⟨0, rfl⟩, ⟨mem_univ _, fun hm ↦ hy hm.1⟩⟩
  obtain ⟨F, hFsub, hFfin, hVF⟩ := hway.2 (range W) (by rintro _ ⟨N, rfl⟩; exact hWo N) hcov
  have hM : ∃ M : ℕ, ∀ s ∈ F, ∃ N ≤ M, s = W N := by
    classical
    let Ffin : Finset (Set RP2CPP) := hFfin.toFinset
    choose idx hidx using fun s (hs : s ∈ Ffin) ↦ hFsub (hFfin.mem_toFinset.mp hs)
    refine ⟨Ffin.attach.sup (fun s ↦ idx s.val s.property), fun s hs ↦ ?_⟩
    have hs' : s ∈ Ffin := hFfin.mem_toFinset.mpr hs
    exact ⟨idx s hs', Finset.le_sup (f := fun t : {t // t ∈ Ffin} ↦ idx t.val t.property)
      (Finset.mem_attach Ffin ⟨s, hs'⟩), (hidx s hs').symm⟩
  obtain ⟨M, hM⟩ := hM
  have hbad : (rp2Pt, (f M).val) ∈ ⋃₀ F := hVF (hAB ⟨hxA, (f M).property.1⟩)
  obtain ⟨s, hsF, hmem⟩ := mem_sUnion.mp hbad
  obtain ⟨N, hNM, rfl⟩ := hM s hsF
  have hnot : (f M).val ∉ D \ (fun k ↦ (f k).val) '' {k | k < N} := hmem.2
  have hex : ∃ k < N, (f k).val = (f M).val := by
    by_contra hall
    exact hnot ⟨⟨M, rfl⟩, fun ⟨k, hkN, hkeq⟩ ↦ hall ⟨k, hkN, hkeq⟩⟩
  obtain ⟨k, hkN, hkeq⟩ := hex
  have hMk : k = M := hf (Subtype.ext hkeq)
  omega

private lemma rp2cpp_not_countablyTight : ¬CountablyTightSpace RP2CPP := by
  intro h
  let S : Set RP2CPP := {p | p.1 = rp2Pt ∧ ∃ a : Set (Set ℝ), p.2 = cppSome a ∧ a ≠ natToBig 0}
  have hcl : (rp2Pt, cppSome (natToBig 0)) ∈ closure S := by
    rw [mem_closure_iff]
    intro O hOo hxO
    rw [isOpen_prod_iff] at hOo
    obtain ⟨A, B, _, hBo, hxA, h0B, hAB⟩ := hOo rp2Pt (cppSome (natToBig 0)) hxO
    have hBcc : Bᶜ.Countable := cpp_compl_countable_of_isOpen hBo ⟨cppSome (natToBig 0), h0B⟩
    have hex : ∃ a : Set (Set ℝ), a ≠ natToBig 0 ∧ cppSome a ∈ B := by
      by_contra hall
      push Not at hall
      have hsub : (univ : Set (Set (Set ℝ))) ⊆ {natToBig 0} ∪ (cppSome ⁻¹' Bᶜ) := by
        intro a _
        by_cases ha : a = natToBig 0
        · exact Or.inl ha
        · exact Or.inr (hall a ha)
      exact not_countable_univ_big (((countable_singleton _).union
        (hBcc.preimage cppSome_injective)).mono hsub)
    obtain ⟨a, hane, haB⟩ := hex
    exact ⟨(rp2Pt, cppSome a), hAB ⟨hxA, haB⟩, ⟨rfl, a, rfl, hane⟩⟩
  obtain ⟨T, hTS, hTcnt, hTcl⟩ := h.out S _ hcl
  let W : Set RP2CPP := univ ×ˢ (Prod.snd '' T)ᶜ
  have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable
    (by
      rintro ⟨p, hpT, hp2⟩
      obtain ⟨_, a, ha, _⟩ := hTS hpT
      rw [ha] at hp2
      exact cppSome_ne_none a hp2)
    (hTcnt.image _))
  have hxW : (rp2Pt, cppSome (natToBig 0)) ∈ W := by
    refine ⟨mem_univ _, ?_⟩
    rintro ⟨p, hpT, hp2⟩
    obtain ⟨_, a, ha, hane⟩ := hTS hpT
    rw [ha] at hp2
    exact hane (cppSome_injective hp2)
  obtain ⟨z, hzW, hzT⟩ := mem_closure_iff.mp hTcl W hWo hxW
  exact hzW.2 ⟨z, hzT, rfl⟩

private lemma rp2cpp_not_firstCountable : ¬FirstCountableTopology RP2CPP := by
  intro h
  obtain ⟨U, hUbas⟩ := exists_antitone_basis (𝓝 (rp2Pt, cppNone))
  have hslice_cnt : ∀ n : ℕ, ({y : CocountableParticularPoint | (rp2Pt, y) ∈ U n})ᶜ.Countable := by
    intro n
    have hmem : U n ∈ 𝓝 (rp2Pt, cppNone) := hUbas.mem n
    rw [mem_nhds_iff] at hmem
    obtain ⟨O, hOU, hOo, hxO⟩ := hmem
    rw [isOpen_prod_iff] at hOo
    obtain ⟨A, C, _, hCo, hxA, hnC, hAC⟩ := hOo rp2Pt cppNone hxO
    exact (cpp_compl_countable_of_isOpen hCo ⟨cppNone, hnC⟩).mono
      (compl_subset_compl.mpr fun y hyC ↦ hOU (hAC ⟨hxA, hyC⟩))
  let bad : Set CocountableParticularPoint := ⋃ n : ℕ, ({y | (rp2Pt, y) ∈ U n})ᶜ
  have hbad_cnt : bad.Countable := countable_iUnion hslice_cnt
  have hex : ∃ a : Set (Set ℝ), cppSome a ∉ bad := by
    by_contra hall
    push Not at hall
    exact not_countable_univ_big ((hbad_cnt.preimage cppSome_injective).mono fun a _ ↦ hall a)
  obtain ⟨a, ha⟩ := hex
  let W : Set RP2CPP := univ ×ˢ ({cppSome a}ᶜ : Set CocountableParticularPoint)
  have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable
    (fun hm ↦ cppSome_ne_none a (mem_singleton_iff.mp hm).symm) (countable_singleton _))
  have hxW : (rp2Pt, cppNone) ∈ W := ⟨mem_univ _, fun hm ↦
    cppSome_ne_none a (mem_singleton_iff.mp hm).symm⟩
  obtain ⟨n, hUnW⟩ := hUbas.mem_iff.mp (hWo.mem_nhds hxW)
  have hnotmem : (rp2Pt, cppSome a) ∉ U n := fun hm ↦ (hUnW hm).2 (mem_singleton _)
  exact ha (mem_iUnion.mpr ⟨n, hnotmem⟩)
private lemma rp2cpp_not_secondCountable : ¬SecondCountableTopology RP2CPP :=
  fun _ ↦ rp2cpp_not_firstCountable inferInstance
private lemma rp2cpp_not_sequential : ¬SequentialSpace RP2CPP := fun h ↦ by
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  let S : Set RP2CPP := {p | p.1 = rp2Pt ∧ ∃ a : Set (Set ℝ), p.2 = cppSome a ∧ a ≠ natToBig 0}
  have hseq : IsSeqClosed S := by
    intro u z hu hlim
    let R : Set CocountableParticularPoint := range (fun n ↦ (u n).2)
    have hRcnt : R.Countable := countable_range _
    have hRnone : cppNone ∉ R := by
      rintro ⟨n, hn⟩
      obtain ⟨_, a, ha, _⟩ := hu n
      exact cppSome_ne_none a (ha.symm.trans hn)
    have hzR : z.2 ∈ R := by
      by_contra hznot
      let W : Set RP2CPP := univ ×ˢ Rᶜ
      have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable hRnone hRcnt)
      have hmem : z ∈ W := ⟨mem_univ _, hznot⟩
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hlim.eventually (hWo.mem_nhds hmem))
      exact (hN N le_rfl).2 ⟨N, rfl⟩
    obtain ⟨n, hn⟩ := hzR
    obtain ⟨_, a, ha, hane⟩ := hu n
    have hz1 : z.1 = rp2Pt := by
      have hlim1 : Tendsto (fun k ↦ (u k).1) atTop (𝓝 z.1) :=
        continuous_fst.continuousAt.tendsto.comp hlim
      have hconst1 : (fun k ↦ (u k).1) = fun _ ↦ rp2Pt := funext fun k ↦ (hu k).1
      rw [hconst1] at hlim1
      exact tendsto_nhds_unique tendsto_const_nhds hlim1 |>.symm
    exact ⟨hz1, a, hn.symm.trans ha, hane⟩
  have hcl : IsClosed S := hseq.isClosed
  have hmem : (rp2Pt, cppSome (natToBig 0)) ∈ closure S := by
    rw [mem_closure_iff]
    intro O hOo hxO
    rw [isOpen_prod_iff] at hOo
    obtain ⟨A, B, _, hBo, hxA, h0B, hAB⟩ := hOo rp2Pt (cppSome (natToBig 0)) hxO
    have hBcc : Bᶜ.Countable := cpp_compl_countable_of_isOpen hBo ⟨cppSome (natToBig 0), h0B⟩
    have hex : ∃ a : Set (Set ℝ), a ≠ natToBig 0 ∧ cppSome a ∈ B := by
      by_contra hall
      push Not at hall
      have hsub : (univ : Set (Set (Set ℝ))) ⊆ {natToBig 0} ∪ (cppSome ⁻¹' Bᶜ) := by
        intro a _
        by_cases ha : a = natToBig 0
        · exact Or.inl ha
        · exact Or.inr (hall a ha)
      exact not_countable_univ_big (((countable_singleton _).union
        (hBcc.preimage cppSome_injective)).mono hsub)
    obtain ⟨a, hane, haB⟩ := hex
    exact ⟨(rp2Pt, cppSome a), hAB ⟨hxA, haB⟩, ⟨rfl, a, rfl, hane⟩⟩
  rw [hcl.closure_eq] at hmem
  obtain ⟨_, a, ha, hane⟩ := hmem
  exact hane (cppSome_injective ha).symm

private lemma rp2cpp_not_frechetUrysohn : ¬FrechetUrysohnSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_sequential inferInstance

private lemma rp2cpp_not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase RP2CPP := by
  intro h
  obtain ⟨B, hBbas, hBlf⟩ := h.exists_basis
  have hfin : ∀ n : ℕ, {U ∈ B n | (rp2Pt, cppNone) ∈ U}.Finite := by
    intro n
    obtain ⟨V, hVnhds, hVfin⟩ := hBlf n (rp2Pt, cppNone)
    have hsub : {U ∈ B n | (rp2Pt, cppNone) ∈ U} ⊆
        Subtype.val '' {b : B n | (b.val ∩ V).Nonempty} := by
      intro U ⟨hUB, hxU⟩
      exact ⟨⟨U, hUB⟩, ⟨(rp2Pt, cppNone), hxU, mem_of_mem_nhds hVnhds⟩, rfl⟩
    exact (hVfin.image Subtype.val).subset hsub
  let ℱ : Set (Set RP2CPP) := ⋃ n, {U ∈ B n | (rp2Pt, cppNone) ∈ U}
  have hℱcnt : ℱ.Countable := countable_iUnion fun n ↦ (hfin n).countable
  have hslice_cnt : ∀ U ∈ ℱ, ({y : CocountableParticularPoint | (rp2Pt, y) ∈ U})ᶜ.Countable := by
    intro U hU
    obtain ⟨n, hUB, hxU⟩ := mem_iUnion.mp hU
    have hUo : IsOpen U := hBbas.isOpen (mem_iUnion.mpr ⟨n, hUB⟩)
    rw [isOpen_prod_iff] at hUo
    obtain ⟨A, C, _, hCo, hxA, hnC, hAC⟩ := hUo rp2Pt cppNone hxU
    exact (cpp_compl_countable_of_isOpen hCo ⟨cppNone, hnC⟩).mono
      (compl_subset_compl.mpr fun y hyC ↦ hAC ⟨hxA, hyC⟩)
  let bad : Set CocountableParticularPoint := ⋃ U ∈ ℱ, ({y | (rp2Pt, y) ∈ U})ᶜ
  have hbad_cnt : bad.Countable := hℱcnt.biUnion hslice_cnt
  have hex : ∃ a : Set (Set ℝ), cppSome a ∉ bad := by
    by_contra hall
    push Not at hall
    exact not_countable_univ_big ((hbad_cnt.preimage cppSome_injective).mono fun a _ ↦ hall a)
  obtain ⟨a, ha⟩ := hex
  let W : Set RP2CPP := univ ×ˢ ({cppSome a}ᶜ : Set CocountableParticularPoint)
  have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable
    (fun hm ↦ cppSome_ne_none a (mem_singleton_iff.mp hm).symm) (countable_singleton _))
  have hxW : (rp2Pt, cppNone) ∈ W := ⟨mem_univ _, fun hm ↦
    cppSome_ne_none a (mem_singleton_iff.mp hm).symm⟩
  obtain ⟨U, hUB, hxU, hUW⟩ := hBbas.exists_subset_of_mem_open hxW hWo
  obtain ⟨n, hUn⟩ := mem_iUnion.mp hUB
  have hUℱ : U ∈ ℱ := mem_iUnion.mpr ⟨n, hUn, hxU⟩
  have hnotmem : (rp2Pt, cppSome a) ∉ U := fun hmem ↦ (hUW hmem).2 (mem_singleton _)
  exact ha (mem_biUnion hUℱ hnotmem)

private lemma rp2cpp_not_hereditarilySeparable : ¬HereditarilySeparableSpace RP2CPP := by
  intro h
  let S : Set RP2CPP := {p | p.1 = rp2Pt ∧ ∃ a : Set (Set ℝ), p.2 = cppSome a}
  have : TopologicalSpace.SeparableSpace S := h.out S
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense S
  let imgD : Set CocountableParticularPoint := (fun p : S ↦ p.val.2) '' D
  have himg_cnt : imgD.Countable := hDcnt.image _
  have hex : ∃ a : Set (Set ℝ), cppSome a ∉ imgD := by
    by_contra hall
    push Not at hall
    exact not_countable_univ_big ((himg_cnt.preimage cppSome_injective).mono fun a _ ↦ hall a)
  obtain ⟨a, ha⟩ := hex
  let p : S := ⟨(rp2Pt, cppSome a), rfl, a, rfl⟩
  let W : Set RP2CPP := univ ×ˢ imgDᶜ
  have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable
    (by
      rintro ⟨⟨⟨_, _⟩, _, b, hb⟩, _, h2⟩
      exact cppSome_ne_none b (hb.symm.trans h2))
    himg_cnt)
  have hsubo : IsOpen (((↑) : S → RP2CPP) ⁻¹' W) := hWo.preimage continuous_subtypeVal
  have hpW : p ∈ ((↑) : S → RP2CPP) ⁻¹' W := ⟨mem_univ _, ha⟩
  obtain ⟨q, hqW, hqD⟩ := hDdense.inter_open_nonempty _ hsubo ⟨p, hpW⟩
  exact hqW.2 ⟨q, hqD, rfl⟩

private lemma rp2cpp_card_gt : (2 : Cardinal) ^ Cardinal.continuum < #RP2CPP := by
  calc (2 : Cardinal) ^ Cardinal.continuum
      < #(Set (Set ℝ)) := card_set_set_real_gt
    _ ≤ #RP2CPP := Cardinal.mk_le_of_injective (f := fun a ↦ (rp2Pt, cppSome a))
        (fun _ _ h ↦ cppSome_injective (Prod.mk.inj h).2)

private lemma rp2cpp_not_card_le_two_pow_c : ¬(#RP2CPP ≤ 2 ^ Cardinal.continuum) :=
  not_le_of_gt rp2cpp_card_gt

private lemma rp2cpp_not_card_eq_c : ¬(#RP2CPP = Cardinal.continuum) := by
  intro h
  have hlt := lt_trans (Cardinal.cantor Cardinal.continuum) rp2cpp_card_gt
  rw [h] at hlt
  exact lt_irrefl _ hlt

private lemma rp2cpp_not_weight_le_c : ¬WeightAtMostContinuum RP2CPP := by
  intro h
  obtain ⟨B, hBbas, hBcard⟩ := h.out
  let ℱ : Set (Set RP2CPP) := {U ∈ B | (rp2Pt, cppNone) ∈ U}
  have hℱcard : #ℱ ≤ Cardinal.continuum :=
    le_trans (Cardinal.mk_le_mk_of_subset fun _ hU ↦ hU.1) hBcard
  have hslice_cnt : ∀ U ∈ ℱ, ({y : CocountableParticularPoint | (rp2Pt, y) ∈ U})ᶜ.Countable := by
    intro U ⟨hUB, hxU⟩
    have hUo : IsOpen U := hBbas.isOpen hUB
    rw [isOpen_prod_iff] at hUo
    obtain ⟨A, C, _, hCo, hxA, hnC, hAC⟩ := hUo rp2Pt cppNone hxU
    exact (cpp_compl_countable_of_isOpen hCo ⟨cppNone, hnC⟩).mono
      (compl_subset_compl.mpr fun y hyC ↦ hAC ⟨hxA, hyC⟩)
  let slice : ℱ → Set CocountableParticularPoint :=
    fun U ↦ ({y : CocountableParticularPoint | (rp2Pt, y) ∈ U.val})ᶜ
  let bad : Set CocountableParticularPoint := ⋃ U : ℱ, slice U
  have hbad_le : #bad ≤ Cardinal.continuum := by
    calc #bad ≤ Cardinal.sum (fun U : ℱ ↦ #(slice U)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ #ℱ * ℵ₀ := by
          calc Cardinal.sum (fun U : ℱ ↦ #(slice U))
              ≤ Cardinal.sum (fun _ : ℱ ↦ (ℵ₀ : Cardinal)) :=
                Cardinal.sum_le_sum _ _ fun U ↦
                  Cardinal.mk_le_aleph0_iff.mpr (hslice_cnt U.val U.property).to_subtype
            _ = #ℱ * ℵ₀ := by simp only [Cardinal.sum_const, Cardinal.lift_eq_id, id_eq]
      _ ≤ Cardinal.continuum * Cardinal.continuum :=
          mul_le_mul' hℱcard (le_of_lt Cardinal.aleph0_lt_continuum)
      _ = Cardinal.continuum := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  have hex : ∃ a : Set (Set ℝ), cppSome a ∉ bad := by
    by_contra hall
    push Not at hall
    have hle : #(Set (Set ℝ)) ≤ #bad :=
      Cardinal.mk_le_of_injective (f := fun a ↦ ⟨cppSome a, hall a⟩)
        (fun _ _ h ↦ cppSome_injective (congrArg Subtype.val h))
    have hgt : Cardinal.continuum < #(Set (Set ℝ)) :=
      lt_trans (Cardinal.cantor _) card_set_set_real_gt
    exact not_lt_of_ge (le_trans hle hbad_le) hgt
  obtain ⟨a, ha⟩ := hex
  let W : Set RP2CPP := univ ×ˢ ({cppSome a}ᶜ : Set CocountableParticularPoint)
  have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable
    (fun hm ↦ cppSome_ne_none a (mem_singleton_iff.mp hm).symm) (countable_singleton _))
  have hxW : (rp2Pt, cppNone) ∈ W := ⟨mem_univ _, fun hm ↦
    cppSome_ne_none a (mem_singleton_iff.mp hm).symm⟩
  obtain ⟨U, hUB, hxU, hUW⟩ := hBbas.exists_subset_of_mem_open hxW hWo
  have hnotmem : (rp2Pt, cppSome a) ∉ U := fun hmem ↦ (hUW hmem).2 (mem_singleton _)
  exact ha (mem_iUnion.mpr ⟨⟨U, hUB, hxU⟩, hnotmem⟩)

private lemma rp2cpp_not_homogeneous : ¬HomogeneousSpace RP2CPP := by
  intro h
  obtain ⟨φ, hφ⟩ := h.out (rp2Pt, cppNone) (rp2Pt, cppSome (natToBig 0))
  have hcl : IsClosed ({(rp2Pt, cppNone)} : Set RP2CPP) := by
    have hpre : φ ⁻¹' ({(rp2Pt, cppSome (natToBig 0))} : Set RP2CPP) = {(rp2Pt, cppNone)} := by
      ext z
      simp only [mem_preimage]
      constructor
      · intro hz; exact φ.injective (hz.trans hφ.symm)
      · rintro rfl; exact hφ
    rw [← hpre]
    exact (rp2cpp_isClosed_singleton_some (natToBig 0)).preimage φ.continuous
  exact rp2cpp_not_isClosed_singleton_none rp2Pt hcl

private lemma rp2cpp_not_cdh : ¬CountableDenseHomogeneousSpace RP2CPP := by
  intro h
  have : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace
  have : TopologicalSpace.MetrizableSpace RealProjectivePlane := RealProjectivePlane.metrizableSpace
  let : MetricSpace RealProjectivePlane :=
    TopologicalSpace.metrizableSpaceMetric RealProjectivePlane
  obtain ⟨D0, hD0cnt, hD0dense⟩ := TopologicalSpace.exists_countable_dense RealProjectivePlane
  let D1 : Set RP2CPP := (fun x ↦ (x, cppNone)) '' D0
  let D2 : Set RP2CPP := insert (rp2Pt, cppSome (natToBig 0)) D1
  have hD1cnt : D1.Countable := hD0cnt.image _
  have hD2cnt : D2.Countable := hD1cnt.insert _
  have hD1dense : Dense D1 := by
    rw [dense_iff_inter_open]
    intro W hWo ⟨⟨x, y⟩, hxy⟩
    have hnone := rp2cpp_mem_none_of_isOpen hWo hxy
    rw [isOpen_prod_iff] at hWo
    obtain ⟨A, B, hAo, _, hxA, hnB, hAB⟩ := hWo x cppNone hnone
    obtain ⟨d, hdA, hdD0⟩ := hD0dense.inter_open_nonempty A hAo ⟨x, hxA⟩
    exact ⟨(d, cppNone), hAB ⟨hdA, hnB⟩, ⟨d, hdD0, rfl⟩⟩
  have hD2dense : Dense D2 := hD1dense.mono (subset_insert _ _)
  obtain ⟨φ, hφ⟩ := h.out D1 D2 hD1cnt hD1dense hD2cnt hD2dense
  have hmem : (rp2Pt, cppSome (natToBig 0)) ∈ φ '' D1 := by
    rw [hφ]; exact mem_insert _ _
  obtain ⟨p, ⟨d, _, rfl⟩, hpd⟩ := hmem
  have hcl : IsClosed ({(d, cppNone)} : Set RP2CPP) := by
    have hpre : φ ⁻¹' ({(rp2Pt, cppSome (natToBig 0))} : Set RP2CPP) = {(d, cppNone)} := by
      ext z
      simp only [mem_preimage]
      constructor
      · intro hz; exact φ.injective (hz.trans hpd.symm)
      · rintro rfl; exact hpd
    rw [← hpre]
    exact (rp2cpp_isClosed_singleton_some (natToBig 0)).preimage φ.continuous
  exact rp2cpp_not_isClosed_singleton_none d hcl

/-! ### Factor 2: `ParticularPointLarge` (for `¬LindelofSpace` and `¬HereditarilyLindelofSpace`) -/

/-- `Option (Set (Set ℝ))` with the particular-point topology at `none`. -/
@[ext]
structure ParticularPointLarge : Type where
  /-- Underlying `Option (Set (Set ℝ))` point. -/
  val : Option (Set (Set ℝ))

private def pplNone : ParticularPointLarge := ⟨none⟩
private def pplSome (a : Set (Set ℝ)) : ParticularPointLarge := ⟨some a⟩

private lemma pplSome_injective : Function.Injective pplSome := fun _ _ h ↦
  Option.some.inj (congrArg ParticularPointLarge.val h)

private lemma pplSome_ne_none (a : Set (Set ℝ)) : pplSome a ≠ pplNone := fun h ↦
  Option.some_ne_none a (congrArg ParticularPointLarge.val h)

instance : TopologicalSpace ParticularPointLarge where
  IsOpen U := U = ∅ ∨ (⟨none⟩ : ParticularPointLarge) ∈ U
  isOpen_univ := Or.inr (mem_univ _)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hUn
    · exact Or.inl (empty_inter _)
    rcases hV with rfl | hVn
    · exact Or.inl (inter_empty _)
    exact Or.inr ⟨hUn, hVn⟩
  isOpen_sUnion S hS := by
    by_cases hne : ∃ U ∈ S, U.Nonempty
    · obtain ⟨U₀, hU₀S, x, hxU₀⟩ := hne
      rcases hS U₀ hU₀S with rfl | hU₀n
      · exact hxU₀.elim
      exact Or.inr (mem_sUnion.mpr ⟨U₀, hU₀S, hU₀n⟩)
    · refine Or.inl ?_
      ext x
      simp only [mem_sUnion, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro U hUS hxU
      exact hne ⟨U, hUS, x, hxU⟩

instance : Nonempty ParticularPointLarge := ⟨pplNone⟩

private lemma ppl_hyperconnected (U V : Set ParticularPointLarge)
    (hU : IsOpen U) (hV : IsOpen V) (hUne : U.Nonempty) (hVne : V.Nonempty) :
    (U ∩ V).Nonempty := by
  rcases hU with rfl | hUn
  · exact absurd hUne not_nonempty_empty
  rcases hV with rfl | hVn
  · exact absurd hVne not_nonempty_empty
  exact ⟨pplNone, hUn, hVn⟩

instance : FixedPointProperty ParticularPointLarge := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases hval : (f pplNone).val with _ | a
  · exact ⟨pplNone, ParticularPointLarge.ext hval⟩
  · have hfn : f pplNone = pplSome a := ParticularPointLarge.ext hval
    have hopen0 : IsOpen ({pplNone} : Set ParticularPointLarge) := Or.inr (mem_singleton _)
    have hpre0 : IsOpen (f ⁻¹' {pplNone}) := hopen0.preimage hf
    have hno0 : f ⁻¹' {pplNone} = ∅ := by
      rcases hpre0 with hemp | hn
      · exact hemp
      · exfalso
        have : f pplNone = pplNone := hn
        rw [hfn] at this
        exact pplSome_ne_none a this
    refine ⟨pplSome a, ?_⟩
    rcases hval2 : (f (pplSome a)).val with _ | b
    · exfalso
      have hmem : pplSome a ∈ f ⁻¹' {pplNone} := ParticularPointLarge.ext hval2
      rw [hno0] at hmem
      exact hmem
    · have hf2 : f (pplSome a) = pplSome b := ParticularPointLarge.ext hval2
      by_cases hab : b = a
      · rw [hf2, hab]
      · exfalso
        have hopenb : IsOpen ({pplNone, pplSome b} : Set ParticularPointLarge) :=
          Or.inr (mem_insert _ _)
        have hpreb : IsOpen (f ⁻¹' {pplNone, pplSome b}) := hopenb.preimage hf
        rcases hpreb with hemp | hn
        · have hmem : pplSome a ∈ f ⁻¹' {pplNone, pplSome b} :=
            Or.inr (mem_singleton_iff.mpr hf2)
          rw [hemp] at hmem
          exact hmem
        · rcases hn with h1 | h1
          · change f pplNone = pplNone at h1
            rw [hfn] at h1
            exact pplSome_ne_none a h1
          · change f pplNone ∈ {pplSome b} at h1
            rw [hfn] at h1
            exact hab (pplSome_injective (mem_singleton_iff.mp h1)).symm

/-- The product of the real projective plane with `ParticularPointLarge`. -/
abbrev RP2PP : Type := RealProjectivePlane × ParticularPointLarge

private lemma rp2pp_fixedPointProperty : FixedPointProperty RP2PP := by
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  have : FixedPointProperty RealProjectivePlane :=
    TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
  exact fixedPointProperty_prod_of_hyperconnected ppl_hyperconnected

private lemma rp2pp_not_aspherical : ¬AsphericalSpace RP2PP :=
  not_asphericalSpace_prod_left TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical

private lemma rp2pp_not_torsionFree : ¬TorsionFreeFundamentalGroupSpace RP2PP :=
  not_torsionFreeFundamentalGroupSpace_prod_left
    TopologyByExample.CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup

private lemma rp2pp_not_lindelof : ¬LindelofSpace RP2PP := by
  intro h
  let U : Set (Set ℝ) → Set RP2PP := fun a ↦ univ ×ˢ {pplNone, pplSome a}
  have hUo : ∀ a, IsOpen (U a) := fun a ↦ isOpen_univ.prod (Or.inr (mem_insert _ _))
  have hcov : (univ : Set RP2PP) ⊆ ⋃ a, U a := by
    intro ⟨x, y⟩ _
    rcases hy : y.val with _ | a
    · have hyn : y = pplNone := ParticularPointLarge.ext hy
      rw [hyn]
      exact mem_iUnion.mpr ⟨natToBig 0, ⟨mem_univ _, mem_insert _ _⟩⟩
    · have hya : y = pplSome a := ParticularPointLarge.ext hy
      rw [hya]
      exact mem_iUnion.mpr ⟨a, ⟨mem_univ _, Or.inr rfl⟩⟩
  obtain ⟨t, htcnt, htcov⟩ := (isLindelof_univ (X := RP2PP)).elim_countable_subcover U hUo hcov
  have htot : (univ : Set (Set (Set ℝ))).Countable := by
    refine htcnt.mono fun a _ ↦ ?_
    have hmem := htcov (mem_univ (rp2Pt, pplSome a))
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨b, hbt, _, hb⟩ := hmem
    rcases hb with h1 | h1
    · exact absurd h1 (pplSome_ne_none a)
    · rw [pplSome_injective (mem_singleton_iff.mp h1)]; exact hbt
  exact not_countable_univ_big htot

private lemma rp2pp_not_hereditarilyLindelof : ¬HereditarilyLindelofSpace RP2PP :=
  fun _ ↦ rp2pp_not_lindelof inferInstance


/-! ### Solutions to 102 Open Problems -/

/-- Solution to TBE-OP-7800. -/
theorem tbeOp7800 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7800 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_metrizable, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-7801. -/
theorem tbeOp7801 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7801 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_metrizable⟩

/-- Solution to TBE-OP-7924. -/
theorem tbeOp7924 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7924 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_corsonCompact⟩

/-- Solution to TBE-OP-7925. -/
theorem tbeOp7925 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7925 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_corsonCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-7929. -/
theorem tbeOp7929 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7929 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_completelyMetrizable⟩

/-- Solution to TBE-OP-7931. -/
theorem tbeOp7931 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7931 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_completelyMetrizable, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-7991. -/
theorem tbeOp7991 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7991 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_perfectlyNormal, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-7994. -/
theorem tbeOp7994 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7994 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_perfectlyNormal⟩

/-- Solution to TBE-OP-8016. -/
theorem tbeOp8016 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8016 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_kc, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8020. -/
theorem tbeOp8020 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8020 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_kc⟩

/-- Solution to TBE-OP-8028. -/
theorem tbeOp8028 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8028 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_kcSquare, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8031. -/
theorem tbeOp8031 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8031 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_kcSquare⟩

/-- Solution to TBE-OP-8037. -/
theorem tbeOp8037 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8037 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_t2, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8040. -/
theorem tbeOp8040 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8040 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_t2⟩

/-- Solution to TBE-OP-8041. -/
theorem tbeOp8041 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8041 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_completelyRegular⟩

/-- Solution to TBE-OP-8045. -/
theorem tbeOp8045 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8045 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_completelyRegular, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8054. -/
theorem tbeOp8054 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8054 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_torsionFree, rp2cpp_not_t25⟩

/-- Solution to TBE-OP-8058. -/
theorem tbeOp8058 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8058 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_t25⟩

/-- Solution to TBE-OP-8091. -/
theorem tbeOp8091 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8091 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_dyadic⟩

/-- Solution to TBE-OP-8092. -/
theorem tbeOp8092 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8092 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_dyadic, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8117. -/
theorem tbeOp8117 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8117 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_cwComplex⟩

/-- Solution to TBE-OP-8121. -/
theorem tbeOp8121 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8121 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_cwComplex, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8150. -/
theorem tbeOp8150 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8150 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_fullyNormal, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8151. -/
theorem tbeOp8151 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8151 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_fullyNormal⟩

/-- Solution to TBE-OP-8246. -/
theorem tbeOp8246 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8246 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_regular, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8249. -/
theorem tbeOp8249 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8249 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_regular⟩

/-- Solution to TBE-OP-8255. -/
theorem tbeOp8255 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8255 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_funcHaus, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8258. -/
theorem tbeOp8258 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8258 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_funcHaus⟩

/-- Solution to TBE-OP-8359. -/
theorem tbeOp8359 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8359 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_t1, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8363. -/
theorem tbeOp8363 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8363 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_t1⟩

/-- Solution to TBE-OP-8370. -/
theorem tbeOp8370 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8370 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_torsionFree, rp2cpp_not_us⟩

/-- Solution to TBE-OP-8372. -/
theorem tbeOp8372 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8372 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_us⟩

/-- Solution to TBE-OP-8574. -/
theorem tbeOp8574 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8574 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_submetrizable, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8578. -/
theorem tbeOp8578 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8578 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_submetrizable⟩

/-- Solution to TBE-OP-8579. -/
theorem tbeOp8579 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8579 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_compact⟩

/-- Solution to TBE-OP-8583. -/
theorem tbeOp8583 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8583 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_compact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8752. -/
theorem tbeOp8752 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8752 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_countablyParacompact⟩

/-- Solution to TBE-OP-8756. -/
theorem tbeOp8756 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8756 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_countablyParacompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8857. -/
theorem tbeOp8857 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8857 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_paracompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8861. -/
theorem tbeOp8861 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8861 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_paracompact⟩

/-- Solution to TBE-OP-8979. -/
theorem tbeOp8979 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8979 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_countablyMetacompact⟩

/-- Solution to TBE-OP-8988. -/
theorem tbeOp8988 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8988 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_countablyMetacompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8999. -/
theorem tbeOp8999 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8999 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_realcompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9000. -/
theorem tbeOp9000 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9000 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_secondCountable, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9004. -/
theorem tbeOp9004 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9004 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_realcompact⟩

/-- Solution to TBE-OP-9005. -/
theorem tbeOp9005 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9005 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_secondCountable⟩

/-- Solution to TBE-OP-9033. -/
theorem tbeOp9033 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9033 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_metacompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9037. -/
theorem tbeOp9037 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9037 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_metacompact⟩

/-- Solution to TBE-OP-9038. -/
theorem tbeOp9038 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9038 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_countablyTight⟩

/-- Solution to TBE-OP-9041. -/
theorem tbeOp9041 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9041 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_countablyTight, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9102. -/
theorem tbeOp9102 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9102 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_sequential, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9105. -/
theorem tbeOp9105 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9105 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_sequential⟩

/-- Solution to TBE-OP-9151. -/
theorem tbeOp9151 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9151 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_frechetUrysohn, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9158. -/
theorem tbeOp9158 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9158 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_frechetUrysohn⟩

/-- Solution to TBE-OP-9331. -/
theorem tbeOp9331 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9331 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_sigmaLocallyFiniteBase, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9342. -/
theorem tbeOp9342 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9342 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_sigmaLocallyFiniteBase⟩

/-- Solution to TBE-OP-9399. -/
theorem tbeOp9399 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9399 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_fullyT4, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9432. -/
theorem tbeOp9432 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9432 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_fullyT4⟩

/-- Solution to TBE-OP-9433. -/
theorem tbeOp9433 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9433 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_firstCountable⟩

/-- Solution to TBE-OP-9452. -/
theorem tbeOp9452 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9452 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_firstCountable, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9490. -/
theorem tbeOp9490 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9490 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_semiregular, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9495. -/
theorem tbeOp9495 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9495 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_semiregular⟩

/-- Solution to TBE-OP-9646. -/
theorem tbeOp9646 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9646 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_hereditarilyParacompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9657. -/
theorem tbeOp9657 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9657 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_hereditarilyParacompact⟩

/-- Solution to TBE-OP-9702. -/
theorem tbeOp9702 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9702 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_countablyCompact⟩

/-- Solution to TBE-OP-9720. -/
theorem tbeOp9720 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9720 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_countablyCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9795. -/
theorem tbeOp9795 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9795 :=
  ⟨RP2PP, inferInstance, rp2pp_fixedPointProperty,
    rp2pp_not_lindelof, rp2pp_not_torsionFree⟩

/-- Solution to TBE-OP-9796. -/
theorem tbeOp9796 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9796 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_normal, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9806. -/
theorem tbeOp9806 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9806 :=
  ⟨RP2PP, inferInstance, rp2pp_fixedPointProperty,
    rp2pp_not_aspherical, rp2pp_not_lindelof⟩

/-- Solution to TBE-OP-9807. -/
theorem tbeOp9807 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9807 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_normal⟩

/-- Solution to TBE-OP-9913. -/
theorem tbeOp9913 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9913 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_completelyNormal⟩

/-- Solution to TBE-OP-9917. -/
theorem tbeOp9917 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9917 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_completelyNormal, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9978. -/
theorem tbeOp9978 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9978 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_torsionFree, rp2cpp_not_weaklyLocallyCompact⟩

/-- Solution to TBE-OP-9987. -/
theorem tbeOp9987 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9987 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_weaklyLocallyCompact⟩

/-- Solution to TBE-OP-10022. -/
theorem tbeOp10022 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10022 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_hereditarilySeparable, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10024. -/
theorem tbeOp10024 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10024 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_sigmaCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10036. -/
theorem tbeOp10036 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10036 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_hereditarilySeparable⟩

/-- Solution to TBE-OP-10037. -/
theorem tbeOp10037 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10037 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_sigmaCompact⟩

/-- Solution to TBE-OP-10089. -/
theorem tbeOp10089 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10089 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_sigmaLocallyCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10117. -/
theorem tbeOp10117 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10117 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_sigmaLocallyCompact⟩

/-- Solution to TBE-OP-10220. -/
theorem tbeOp10220 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10220 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_limitPointCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10225. -/
theorem tbeOp10225 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10225 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_seqCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10231. -/
theorem tbeOp10231 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10231 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_limitPointCompact⟩

/-- Solution to TBE-OP-10233. -/
theorem tbeOp10233 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10233 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_seqCompact⟩

/-- Solution to TBE-OP-10317. -/
theorem tbeOp10317 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10317 :=
  ⟨RP2PP, inferInstance, rp2pp_fixedPointProperty,
    rp2pp_not_hereditarilyLindelof, rp2pp_not_torsionFree⟩

/-- Solution to TBE-OP-10319. -/
theorem tbeOp10319 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10319 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_locallyRelativelyCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10349. -/
theorem tbeOp10349 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10349 :=
  ⟨RP2PP, inferInstance, rp2pp_fixedPointProperty,
    rp2pp_not_aspherical, rp2pp_not_hereditarilyLindelof⟩

/-- Solution to TBE-OP-10351. -/
theorem tbeOp10351 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10351 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_locallyRelativelyCompact⟩

/-- Solution to TBE-OP-10482. -/
theorem tbeOp10482 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10482 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_locallyCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10491. -/
theorem tbeOp10491 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10491 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_locallyCompact⟩

/-- Solution to TBE-OP-10612. -/
theorem tbeOp10612 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10612 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_card_le_two_pow_c⟩

/-- Solution to TBE-OP-10613. -/
theorem tbeOp10613 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10613 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_coreCompact⟩

/-- Solution to TBE-OP-10621. -/
theorem tbeOp10621 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10621 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_card_le_two_pow_c, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10631. -/
theorem tbeOp10631 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10631 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_coreCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10768. -/
theorem tbeOp10768 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10768 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_card_eq_c⟩

/-- Solution to TBE-OP-10773. -/
theorem tbeOp10773 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10773 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_card_eq_c, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10851. -/
theorem tbeOp10851 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10851 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_torsionFree, rp2cpp_not_weight_le_c⟩

/-- Solution to TBE-OP-10873. -/
theorem tbeOp10873 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10873 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_weight_le_c⟩

/-- Solution to TBE-OP-11116. -/
theorem tbeOp11116 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11116 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_homogeneous, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-11131. -/
theorem tbeOp11131 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11131 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_homogeneous⟩

/-- Solution to TBE-OP-11132. -/
theorem tbeOp11132 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11132 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_cdh⟩

/-- Solution to TBE-OP-11143. -/
theorem tbeOp11143 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11143 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_cdh, rp2cpp_not_torsionFree⟩

end TopologyByExample.OpenProblems.Solutions.Batch33

end

end _Consolidated_002
