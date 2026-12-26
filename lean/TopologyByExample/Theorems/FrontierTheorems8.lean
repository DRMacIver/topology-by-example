/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Bases
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.OpenPartialHomeomorph.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.DispersionNetwork
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LeafBundle017
public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.OrderedRecognitionCompact
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PuncturedPlane
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SparseTwin010

/-!
# Round 5 Frontier Theorems B (Harvested from `pilot_hard_v3`)

Eight general ZFC theorems harvested from the Wave 3 `pilot_hard_v3` evaluation audit:
1. Basically disconnected, completely normal, Hausdorff, ω-bounded ⇒ finite.
2. Contractible, ω-bounded, locally compact, locally metrizable ⇒ compact.
3. Compact, Hausdorff, first countable, locally orderable, weakly locally simply connected ⇒
   second countable.
4. Locally connected, locally orderable, separable, regular ⇒ second countable.
5. Normal, T₁, locally connected, countable dispersion set ⇒ cozero complemented.
6. Locally connected `k_{ω,3}`-space with a countable dispersion set ⇒ countable spread.
7. Regular, locally a Euclidean half-space, abelian homeomorphism group ⇒ discrete.
8. Normal, locally an `n`-dimensional Euclidean half-space, countable homeomorphism group ⇒
   discrete.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

/-! ### 1. Basically disconnected, completely normal, Hausdorff, ω-bounded ⇒ finite -/

/-- Every basically disconnected, completely normal, Hausdorff, ω-bounded space is finite. -/
theorem finite_of_basicallyDisconnected_completelyNormal_t2_omegaBounded
    {X : Type u} [TopologicalSpace X]
    [BasicallyDisconnectedSpace X] [CompletelyNormalSpace X] [T2Space X]
    (hOmega : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    Finite X := by
  by_contra hInf
  have : Infinite X := not_finite_iff_infinite.mp hInf
  have : ZeroSetFSpace X := basicallyDisconnected_zeroSetF
  have : FSpace X := zeroSetF_fSpace
  let f : ℕ → X := Infinite.natEmbedding X
  let s : Set X := Set.range f
  let K : Set X := closure s
  have : CompactSpace K := isCompact_iff_compactSpace.mp (hOmega s (Set.countable_range f))
  have : FSpace K := CompactHausdorff.closed_fSpace_of_normal_fSpace isClosed_closure
  have hKinf : ¬ Finite K := by
    have hf : Function.Injective f := (Infinite.natEmbedding X).injective
    have hs : s.Infinite := Set.infinite_range_of_injective hf
    have hK : K.Infinite := hs.mono subset_closure
    exact not_finite_iff_infinite.mpr hK.to_subtype
  have : ContainsBetaNat K :=
    CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat hKinf
  exact CompactHausdorff.containsBetaNat_not_completelyNormal (X := K) inferInstance

/-! ### 2. Contractible, ω-bounded, locally compact, locally metrizable ⇒ compact -/

private theorem exists_countable_subset_closure_of_isCompact
    {X : Type u} [TopologicalSpace X] [LocallyCompactSpace X]
    [hLM : LocallyMetrizableSpace X]
    {C : Set X} (hC : IsCompact C) :
    ∃ D : Set X, D.Countable ∧ C ⊆ closure D := by
  have hloc : ∀ x : X, ∃ K : Set X, K ∈ 𝓝 x ∧ SecondCountableTopology K := by
    intro x
    obtain ⟨s, hs, hms⟩ := hLM.out x
    obtain ⟨K, hKx, hKs, hKc⟩ := local_compact_nhds hs
    have : MetrizableSpace s := hms
    have : MetrizableSpace K := (IsEmbedding.inclusion hKs).metrizableSpace
    have : CompactSpace K := isCompact_iff_compactSpace.mp hKc
    exact ⟨K, hKx, inferInstance⟩
  choose K hKx hKsc using hloc
  obtain ⟨F, hCF⟩ := hC.elim_finite_subcover (fun x ↦ interior (K x))
    (fun _ ↦ isOpen_interior)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hKx x)⟩)
  have hpiece : ∀ x : X, ∃ D : Set X, D.Countable ∧ C ∩ K x ⊆ closure D := by
    intro x
    let S : Set X := C ∩ K x
    have : SecondCountableTopology (K x) := hKsc x
    have : SeparableSpace S :=
      (IsEmbedding.inclusion (inter_subset_right : S ⊆ K x)).separableSpace
    obtain ⟨D, hDc, -, hCD⟩ := exists_countable_dense_subset S
    exact ⟨D, hDc, hCD⟩
  choose D hDc hCD using hpiece
  refine ⟨⋃ x ∈ (F : Set X), D x, F.countable_toSet.biUnion fun x _ ↦ hDc x, fun y hyC ↦ ?_⟩
  obtain ⟨x, hxF, hyU⟩ := mem_iUnion₂.mp (hCF hyC)
  exact closure_mono (subset_biUnion_of_mem (u := D) (Finset.mem_coe.mpr hxF))
    (hCD x ⟨hyC, interior_subset hyU⟩)

/-- Every contractible, ω-bounded, locally compact, locally metrizable space is compact. -/
theorem compact_of_contractible_omegaBounded_locallyCompact_locallyMetrizable
    {X : Type u} [TopologicalSpace X]
    [ContractibleSpace X] [LocallyCompactSpace X] [LocallyMetrizableSpace X]
    (hOmega : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CompactSpace X := by
  obtain ⟨x₀, ⟨H⟩⟩ := id_nullhomotopic X
  let A : Set unitInterval :=
    {t : unitInterval | ∃ K : Set X, IsCompact K ∧ ∀ x : X, H (t, x) ∈ K}
  have hA_open : IsOpen A := by
    rw [← isClosed_compl_iff]
    refine IsSeqClosed.isClosed fun t a ht hta ↦ ?_
    rintro ⟨K, hKc, hKH⟩
    obtain ⟨L, hLc, hKL⟩ := exists_compact_superset hKc
    have hnot : ∀ n : ℕ, ∃ x : X, H (t n, x) ∉ L := fun n ↦
      Classical.byContradiction fun h ↦ ht n ⟨L, hLc, fun y ↦
        Classical.byContradiction fun hy ↦ h ⟨y, hy⟩⟩
    choose x hx using hnot
    have hCc : IsCompact (closure (range x)) := hOmega (range x) (Set.countable_range x)
    have hsub : ({a} : Set unitInterval) ×ˢ closure (range x) ⊆ H ⁻¹' interior L := by
      rintro ⟨s, y⟩ ⟨hs, -⟩
      have hsa : s = a := mem_singleton_iff.mp hs
      rw [hsa]
      exact hKL (hKH y)
    obtain ⟨U, W, hUo, -, haU, hCW, hUW⟩ :=
      generalized_tube_lemma isCompact_singleton hCc
        (isOpen_interior.preimage (map_continuous H)) hsub
    have hUmem : t ⁻¹' U ∈ atTop := hta (hUo.mem_nhds (haU (mem_singleton a)))
    obtain ⟨n, htnU⟩ := Filter.nonempty_of_mem hUmem
    have hxnW : x n ∈ W := hCW (subset_closure ⟨n, rfl⟩)
    exact hx n (interior_subset (hUW ⟨htnU, hxnW⟩))
  have hA_closed : IsClosed A := by
    refine IsSeqClosed.isClosed fun t a ht hta ↦ ?_
    choose K hKc hKH using ht
    have hD : ∀ n : ℕ, ∃ D : Set X, D.Countable ∧ K n ⊆ closure D := fun n ↦
      exists_countable_subset_closure_of_isCompact (hKc n)
    choose D hDc hKD using hD
    refine ⟨closure (⋃ n : ℕ, D n), hOmega _ (Set.countable_iUnion hDc), fun x ↦ ?_⟩
    have hlim : Tendsto (fun n ↦ H (t n, x)) atTop (𝓝 (H (a, x))) :=
      ((map_continuous H).tendsto (a, x)).comp (hta.prodMk_nhds tendsto_const_nhds)
    exact isClosed_closure.mem_of_tendsto hlim <| Eventually.of_forall fun n ↦
      closure_mono (Set.subset_iUnion D n) (hKD n (hKH n x))
  have h1A : (1 : unitInterval) ∈ A :=
    ⟨{x₀}, isCompact_singleton, fun x ↦ by rw [H.apply_one]; exact mem_singleton x₀⟩
  have hA_univ : A = univ := IsClopen.eq_univ ⟨hA_closed, hA_open⟩ ⟨1, h1A⟩
  have h0A : (0 : unitInterval) ∈ A := hA_univ.symm ▸ mem_univ (0 : unitInterval)
  obtain ⟨K, hKc, hKH⟩ := h0A
  have hK_univ : K = univ := eq_univ_of_forall fun x ↦ by
    have hx := hKH x
    rwa [H.apply_zero] at hx
  exact ⟨hK_univ ▸ hKc⟩

/-! ### 3. Compact, Hausdorff, first countable, locally orderable, WLSC ⇒ second countable -/

private lemma mem_closure_Ioo_right {α : Type*} [TopologicalSpace α] [LinearOrder α]
    [OrderTopology α] [DenselyOrdered α] {a b : α} (hab : a < b) :
    b ∈ closure (Ioo a b) := by
  rw [mem_closure_iff]
  intro U hUo hbU
  obtain ⟨l, hlb, hsub⟩ :=
    exists_Ioc_subset_of_mem_nhds ((hUo.inter (isOpen_Ioi' a)).mem_nhds ⟨hbU, hab⟩) ⟨a, hab⟩
  obtain ⟨y, hly, hyb⟩ := _root_.exists_between hlb
  have hy := hsub ⟨hly, le_of_lt hyb⟩
  exact ⟨y, hy.1, hy.2, hyb⟩

private lemma mem_closure_Ioo_left {α : Type*} [TopologicalSpace α] [LinearOrder α]
    [OrderTopology α] [DenselyOrdered α] {a b : α} (hab : a < b) :
    a ∈ closure (Ioo a b) := by
  rw [mem_closure_iff]
  intro U hUo haU
  obtain ⟨u, hau, hsub⟩ :=
    exists_Ico_subset_of_mem_nhds ((hUo.inter (isOpen_Iio' b)).mem_nhds ⟨haU, hab⟩) ⟨b, hab⟩
  obtain ⟨y, hay, hyu⟩ := _root_.exists_between hau
  have hy := hsub ⟨le_of_lt hay, hyu⟩
  exact ⟨y, hy.1, hay, hy.2⟩

private lemma localOrder_of_compact_embedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [LocallyOrderableSpace X]
    [CompactSpace Y] [T2Space Y] {f : Y → X} (hf : Topology.IsEmbedding f) :
    LocallyOrderableSpace Y := by
  constructor
  intro y
  obtain ⟨W, hw, o, ho⟩ := LocallyOrderableSpace.out (f y)
  let : LinearOrder W := o
  have : OrderTopology W := ho
  obtain ⟨C, hc, hcl, hs⟩ := exists_mem_nhds_isClosed_subset ((hf.continuous.tendsto y) hw)
  have : CompactSpace C := isCompact_iff_compactSpace.mp hcl.isCompact
  let g : C → W := fun t ↦ ⟨f t.val, hs t.property⟩
  have hg_cont : Continuous g := (hf.continuous.comp continuous_subtypeVal).subtype_mk _
  have hg_inj : Function.Injective g := fun _ _ hab ↦
    Subtype.ext (hf.injective (congrArg Subtype.val hab))
  exact ⟨C, hc,
    CompactHausdorff.linearlyOrderable_of_compact_continuous_injective hg_cont hg_inj⟩

private lemma secondCountable_of_compact_local {X : Type*} [TopologicalSpace X]
    [CompactSpace X]
    (h : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ SecondCountableTopology U) :
    SecondCountableTopology X := by
  choose U hUo hxU hUsc using h
  obtain ⟨t, ht⟩ :=
    isCompact_univ.elim_finite_subcover U hUo fun x _ ↦ mem_iUnion.mpr ⟨x, hxU x⟩
  have hcov : (⋃ x : t, U x.val) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨x, hxt, hyU⟩ := mem_iUnion₂.mp (ht (mem_univ y))
    exact mem_iUnion.mpr ⟨⟨x, hxt⟩, hyU⟩
  have hB : ∀ x : t, ∃ b : Set (Set (U x.val)), b.Countable ∧ IsTopologicalBasis b := by
    intro x
    have : SecondCountableTopology (U x.val) := hUsc x.val
    obtain ⟨b, hbc, -, hbb⟩ := exists_countable_basis ↥(U x.val)
    exact ⟨b, hbc, hbb⟩
  choose b hbc hbb using hB
  exact (isTopologicalBasis_of_cover (fun x : t ↦ hUo x.val) hcov hbb).secondCountableTopology
    (countable_iUnion fun x : t ↦ (hbc x).image _)

private theorem exists_endpoint_path_Ioo {C : Type u} [TopologicalSpace C]
    [PathConnectedSpace C] {K : Set C} (hKcl : IsClosed K)
    [LinearOrder K] [OrderTopology K] {m M : K}
    (hm : ∀ z : K, m ≤ z) (hM : ∀ z : K, z ≤ M)
    (hOC_open : IsOpen ((Subtype.val : K → C) '' Ioo m M))
    {z : K} (hz : z ∈ Ioo m M) :
    (∃ f : unitInterval → K, Continuous f ∧ Icc m z ⊆ range f) ∨
      (∃ f : unitInterval → K, Continuous f ∧ Icc z M ⊆ range f) := by
  let OC : Set C := Subtype.val '' Ioo m M
  obtain ⟨p⟩ := PathConnectedSpace.joined z.val m.val
  let S : Set unitInterval := {t | p t ∉ OC}
  have hScl : IsClosed S := hOC_open.isClosed_compl.preimage p.continuous
  have h1S : (1 : unitInterval) ∈ S := by
    change p 1 ∉ OC
    rw [p.target]
    rintro ⟨w, hw, hwm⟩
    have heq : w = m := Subtype.ext hwm
    rw [heq] at hw
    exact lt_irrefl m hw.1
  obtain ⟨t₀, ht₀S, ht₀_min⟩ := hScl.isCompact.exists_isLeast ⟨1, h1S⟩
  have h0notS : (0 : unitInterval) ∉ S := by
    change ¬ (p 0 ∉ OC)
    rw [not_not, p.source]
    exact ⟨z, hz, rfl⟩
  have ht₀_pos : (0 : unitInterval) < t₀ := by
    refine lt_of_le_of_ne unitInterval.nonneg' ?_
    intro h
    rw [h] at h0notS
    exact h0notS ht₀S
  have hp_lt : ∀ t : unitInterval, t < t₀ → p t ∈ K := by
    intro t ht
    have htnotS : t ∉ S := fun htS ↦ not_le_of_gt ht (ht₀_min htS)
    have htOC : p t ∈ OC := by
      by_contra hnot
      exact htnotS hnot
    obtain ⟨w, -, hw⟩ := htOC
    rw [← hw]
    exact w.property
  have ht₀_cl : t₀ ∈ closure (Ioo (0 : unitInterval) t₀) := by
    have : DenselyOrdered unitInterval := denselyOrdered_of_preconnectedSpace
    exact mem_closure_Ioo_right ht₀_pos
  have hp_t₀ : p t₀ ∈ K := by
    have hsub : p '' Ioo (0 : unitInterval) t₀ ⊆ K := by
      rintro _ ⟨t, ht, rfl⟩
      exact hp_lt t ht.2
    have hmem : p t₀ ∈ closure (p '' Ioo (0 : unitInterval) t₀) :=
      image_closure_subset_closure_image p.continuous (mem_image_of_mem p ht₀_cl)
    exact closure_minimal hsub hKcl hmem
  have hp_le : ∀ t : unitInterval, t ≤ t₀ → p t ∈ K := by
    intro t ht
    rcases lt_or_eq_of_le ht with hlt | rfl
    · exact hp_lt t hlt
    · exact hp_t₀
  let g : unitInterval → unitInterval := fun s ↦
    ⟨(s : ℝ) * (t₀ : ℝ), unitInterval.mul_mem s.property t₀.property⟩
  have hg_cont : Continuous g := (continuous_subtypeVal.mul continuous_const).subtype_mk _
  have hg_le : ∀ s : unitInterval, g s ≤ t₀ := fun s ↦
    Subtype.coe_le_coe.mp (by
      change (s : ℝ) * (t₀ : ℝ) ≤ (t₀ : ℝ)
      exact mul_le_of_le_one_left t₀.property.1 s.property.2)
  have hg0 : g 0 = 0 := Subtype.ext (by change (0 : ℝ) * (t₀ : ℝ) = (0 : ℝ); exact zero_mul _)
  have hg1 : g 1 = t₀ := Subtype.ext (by change (1 : ℝ) * (t₀ : ℝ) = (t₀ : ℝ); exact one_mul _)
  let f : unitInterval → K := fun s ↦ ⟨p (g s), hp_le (g s) (hg_le s)⟩
  have hf_cont : Continuous f := (p.continuous.comp hg_cont).subtype_mk _
  have hf0 : f 0 = z := Subtype.ext (by change p (g 0) = z.val; rw [hg0, p.source])
  have hf1_notOC : (f 1).val ∉ OC := by
    change p (g 1) ∉ OC
    rw [hg1]
    exact ht₀S
  have hf1_eq : f 1 = m ∨ f 1 = M := by
    by_cases h1 : f 1 = m
    · exact Or.inl h1
    · by_cases h2 : f 1 = M
      · exact Or.inr h2
      · exact False.elim (hf1_notOC ⟨f 1, ⟨lt_of_le_of_ne (hm (f 1)) (Ne.symm h1),
          lt_of_le_of_ne (hM (f 1)) h2⟩, rfl⟩)
  have hrange_preconn : IsPreconnected (range f) := isPreconnected_range hf_cont
  rcases hf1_eq with hm1 | hM1
  · exact Or.inl ⟨f, hf_cont, hrange_preconn.Icc_subset ⟨1, hm1⟩ ⟨0, hf0⟩⟩
  · exact Or.inr ⟨f, hf_cont, hrange_preconn.Icc_subset ⟨0, hf0⟩ ⟨1, hM1⟩⟩

private theorem separableSpace_of_compact_ordered_endpoint_paths {K : Type u}
    [TopologicalSpace K] [CompactSpace K] [FirstCountableTopology K]
    [LinearOrder K] [OrderTopology K] [DenselyOrdered K] {m M : K}
    (hm : ∀ z : K, m ≤ z) (hM : ∀ z : K, z ≤ M)
    (hAB : ∀ z ∈ Ioo m M,
      (∃ f : unitInterval → K, Continuous f ∧ Icc m z ⊆ range f) ∨
        (∃ f : unitInterval → K, Continuous f ∧ Icc z M ⊆ range f)) :
    SeparableSpace K := by
  let A : Set K := {z ∈ Ioo m M | ∃ f : unitInterval → K, Continuous f ∧ Icc m z ⊆ range f}
  let B : Set K := {z ∈ Ioo m M | ∃ f : unitInterval → K, Continuous f ∧ Icc z M ⊆ range f}
  let L : Set K := insert m A
  have hLcl_ne : (closure L).Nonempty := ⟨m, subset_closure (mem_insert m A)⟩
  obtain ⟨c, hc_mem, hc_max⟩ :=
    (isClosed_closure : IsClosed (closure L)).isCompact.exists_isGreatest hLcl_ne
  have hA_sep : ∀ z ∈ A, IsSeparable (Icc m z) := by
    rintro z ⟨-, f, hf, hsub⟩
    exact (isSeparable_range hf).mono hsub
  have hB_sep : ∀ z ∈ B, IsSeparable (Icc z M) := by
    rintro z ⟨-, f, hf, hsub⟩
    exact (isSeparable_range hf).mono hsub
  have hIoo_left_A : ∀ z ∈ Ioo m c, z ∈ A := by
    intro z ⟨hmz, hzc⟩
    obtain ⟨a, ha_gt, haL⟩ := mem_closure_iff.mp hc_mem (Ioi z) (isOpen_Ioi' z) hzc
    rw [mem_Ioi] at ha_gt
    rcases mem_insert_iff.mp haL with rfl | haA
    · exact False.elim (lt_asymm hmz ha_gt)
    · obtain ⟨haIoo, f, hf, hsub⟩ := haA
      exact ⟨⟨hmz, lt_trans ha_gt haIoo.2⟩, f, hf,
        (Icc_subset_Icc_right (le_of_lt ha_gt)).trans hsub⟩
  have hIoo_right_B : ∀ z ∈ Ioo c M, z ∈ B := by
    intro z ⟨hcz, hzM⟩
    have hzIoo : z ∈ Ioo m M := ⟨lt_of_le_of_lt (hm c) hcz, hzM⟩
    rcases hAB z hzIoo with hf | hf
    · have hzc : z ≤ c := hc_max (subset_closure (mem_insert_of_mem m ⟨hzIoo, hf⟩))
      exact False.elim (not_le_of_gt hcz hzc)
    · exact ⟨hzIoo, hf⟩
  have hIco_sep : IsSeparable (Ico m c) := by
    rcases eq_or_lt_of_le (hm c) with rfl | hmc
    · rw [Set.Ico_self]
      exact countable_empty.isSeparable
    · obtain ⟨u, hu_mem, hu_lim⟩ :=
        mem_closure_iff_seq_limit.mp (mem_closure_Ioo_right hmc)
      have hsub : Ico m c ⊆ ⋃ n : ℕ, Icc m (u n) := by
        intro z ⟨hmz, hzc⟩
        have hev : ∀ᶠ n in atTop, z < u n := hu_lim.eventually (lt_mem_nhds hzc)
        obtain ⟨n, hn⟩ := hev.exists
        exact mem_iUnion.mpr ⟨n, hmz, le_of_lt hn⟩
      exact (isSeparable_iUnion.mpr fun n ↦ hA_sep (u n) (hIoo_left_A (u n) (hu_mem n))).mono hsub
  have hIoc_sep : IsSeparable (Ioc c M) := by
    rcases eq_or_lt_of_le (hM c) with rfl | hcM
    · rw [Set.Ioc_self]
      exact countable_empty.isSeparable
    · obtain ⟨u, hu_mem, hu_lim⟩ :=
        mem_closure_iff_seq_limit.mp (mem_closure_Ioo_left hcM)
      have hsub : Ioc c M ⊆ ⋃ n : ℕ, Icc (u n) M := by
        intro z ⟨hcz, hzM⟩
        have hev : ∀ᶠ n in atTop, u n < z := hu_lim.eventually (gt_mem_nhds hcz)
        obtain ⟨n, hn⟩ := hev.exists
        exact mem_iUnion.mpr ⟨n, le_of_lt hn, hzM⟩
      exact (isSeparable_iUnion.mpr fun n ↦ hB_sep (u n) (hIoo_right_B (u n) (hu_mem n))).mono hsub
  rw [← isSeparable_univ_iff]
  have huniv : (univ : Set K) ⊆ Ico m c ∪ {c} ∪ Ioc c M := by
    intro z _
    rcases lt_trichotomy z c with hlt | rfl | hgt
    · exact Or.inl (Or.inl ⟨hm z, hlt⟩)
    · exact Or.inl (Or.inr rfl)
    · exact Or.inr ⟨hgt, hM z⟩
  exact ((hIco_sep.union (countable_singleton c).isSeparable).union hIoc_sep).mono huniv

private lemma local_secondCountable_of_pathConnected {C : Type u} [TopologicalSpace C]
    [CompactSpace C] [T2Space C] [FirstCountableTopology C]
    [LocallyOrderableSpace C] [PathConnectedSpace C]
    (x₀ : C) :
    ∃ W : Set C, IsOpen W ∧ x₀ ∈ W ∧ SecondCountableTopology W := by
  have : LocallyConnectedSpace C := LocallyOrderableSpace.connectedLocal
  obtain ⟨U, hU, oU, hoU⟩ := LocallyOrderableSpace.out x₀
  let : LinearOrder U := oU
  have : OrderTopology U := hoU
  obtain ⟨F, hF, hFcl, hFU⟩ := exists_mem_nhds_isClosed_subset hU
  obtain ⟨W, ⟨hWo, hx₀W, hWconn⟩, hWF⟩ :=
    (LocallyConnectedSpace.open_connected_basis x₀).mem_iff.mp hF
  let K : Set C := closure W
  have hKF : K ⊆ F := closure_minimal hWF hFcl
  have hKU : K ⊆ U := hKF.trans hFU
  have hKcl : IsClosed K := isClosed_closure
  have : CompactSpace K := isCompact_iff_compactSpace.mp hKcl.isCompact
  have hKconn : IsConnected K := hWconn.closure
  have : PreconnectedSpace K := Subtype.preconnectedSpace hKconn.isPreconnected
  have : Nonempty K := ⟨⟨x₀, subset_closure hx₀W⟩⟩
  let incKU : K → U := fun z ↦ ⟨z.val, hKU z.property⟩
  have hincKU_cont : Continuous incKU := continuous_subtypeVal.subtype_mk _
  have hincKU_inj : Function.Injective incKU := fun _ _ h ↦
    Subtype.ext (congrArg (Subtype.val : U → C) h)
  obtain ⟨oK, hoK⟩ :=
    CompactHausdorff.linearlyOrderable_of_compact_continuous_injective hincKU_cont hincKU_inj
  let : LinearOrder K := oK
  have : OrderTopology K := hoK
  have : DenselyOrdered K := denselyOrdered_of_preconnectedSpace
  obtain ⟨m, -, hm_le⟩ :=
    (isCompact_univ : IsCompact (univ : Set K)).exists_isLeast univ_nonempty
  obtain ⟨M, -, hM_ge⟩ :=
    (isCompact_univ : IsCompact (univ : Set K)).exists_isGreatest univ_nonempty
  have hm : ∀ z : K, m ≤ z := fun z ↦ hm_le (mem_univ z)
  have hM : ∀ z : K, z ≤ M := fun z ↦ hM_ge (mem_univ z)
  let WK : Set K := Subtype.val ⁻¹' W
  have hWK_dense : Dense WK := by
    intro z
    rw [mem_closure_iff]
    intro V hVo hzV
    obtain ⟨V', hV'o, rfl⟩ := isOpen_induced_iff.mp hVo
    obtain ⟨w, hwV', hwW⟩ := mem_closure_iff.mp z.property V' hV'o hzV
    exact ⟨⟨w, subset_closure hwW⟩, hwV', hwW⟩
  have hWK_preconn : IsPreconnected WK := by
    rw [← Topology.IsEmbedding.subtypeVal.isInducing.isPreconnected_image]
    have himg : (Subtype.val : K → C) '' WK = W := by
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩; exact hz
      · intro hy; exact ⟨⟨y, subset_closure hy⟩, hy, rfl⟩
    rw [himg]
    exact hWconn.isPreconnected
  have hIoo_sub_WK : Ioo m M ⊆ WK := by
    intro z ⟨hmz, hzM⟩
    obtain ⟨w₁, hw₁, hw₁W⟩ :=
      hWK_dense.inter_open_nonempty (Iio z) (isOpen_Iio' z) ⟨m, hmz⟩
    obtain ⟨w₂, hw₂, hw₂W⟩ :=
      hWK_dense.inter_open_nonempty (Ioi z) (isOpen_Ioi' z) ⟨M, hzM⟩
    exact hWK_preconn.Icc_subset hw₁W hw₂W ⟨le_of_lt (mem_Iio.mp hw₁), le_of_lt (mem_Ioi.mp hw₂)⟩
  have hOC_open : IsOpen ((Subtype.val : K → C) '' Ioo m M) := by
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp (isOpen_Ioo' m M)
    have hOC_eq : (Subtype.val : K → C) '' Ioo m M = V ∩ W := by
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩
        refine ⟨?_, hIoo_sub_WK hz⟩
        have hz' : z ∈ (Subtype.val : K → C) ⁻¹' V := by rwa [hVeq]
        exact hz'
      · rintro ⟨hyV, hyW⟩
        refine ⟨⟨y, subset_closure hyW⟩, ?_, rfl⟩
        rw [← hVeq]
        exact hyV
    rw [hOC_eq]
    exact hVo.inter hWo
  have : SeparableSpace K :=
    separableSpace_of_compact_ordered_endpoint_paths hm hM fun _ hz ↦
      exists_endpoint_path_Ioo hKcl hm hM hOC_open hz
  have : SecondCountableTopology K :=
    SecondCountableTopology.of_separableSpace_orderTopology ↥K
  exact ⟨W, hWo, hx₀W,
    (Topology.IsEmbedding.inclusion (subset_closure : W ⊆ K)).secondCountableTopology⟩

/-- Every compact, Hausdorff, first countable, locally orderable, weakly locally simply connected
space is second countable. -/
theorem secondCountable_of_compact_t2_firstCountable_locallyOrderable_wlsc
    {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [FirstCountableTopology X] [LocallyOrderableSpace X]
    (hWeak : LocalHomotopy.WeakLocalSimple X) :
    SecondCountableTopology X := by
  have hOpenPC : ∀ x : X, IsOpen (pathComponent x) :=
    LocalHomotopy.paths_iff.mp (LocalHomotopy.paths_of_weak hWeak)
  have hClosedPC : ∀ x : X, IsClosed (pathComponent x) := by
    intro x
    rw [← isOpen_compl_iff]
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    refine Filter.mem_of_superset ((hOpenPC y).mem_nhds (mem_pathComponent_self y))
      fun z hz hzx ↦ ?_
    exact hy (Joined.trans (mem_pathComponent_iff.mp hzx) (mem_pathComponent_iff.mp hz).symm)
  refine secondCountable_of_compact_local fun x ↦ ?_
  let C : Set X := pathComponent x
  have hCo : IsOpen C := hOpenPC x
  have hCc : IsClosed C := hClosedPC x
  have : CompactSpace C := isCompact_iff_compactSpace.mp hCc.isCompact
  have : PathConnectedSpace C :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  have : LocallyOrderableSpace C :=
    localOrder_of_compact_embedding Topology.IsEmbedding.subtypeVal
  let p₀ : C := ⟨x, mem_pathComponent_self x⟩
  obtain ⟨W, hWo, hp₀W, hWsc⟩ := local_secondCountable_of_pathConnected p₀
  have : SecondCountableTopology W := hWsc
  let U : Set X := Subtype.val '' W
  have hUo : IsOpen U := hCo.isOpenMap_subtypeVal W hWo
  have hxU : x ∈ U := ⟨p₀, hp₀W, rfl⟩
  let e : W ≃ₜ U := Topology.IsEmbedding.subtypeVal.homeomorphImage W
  exact ⟨U, hUo, hxU, e.symm.secondCountableTopology⟩

/-! ### 4. Locally connected, locally orderable, separable, regular ⇒ second countable -/

private lemma locallyOrderable_of_isOpen {X : Type*} [TopologicalSpace X]
    [LocallyConnectedSpace X] [LocallyOrderableSpace X]
    {U : Set X} (hU : IsOpen U) : LocallyOrderableSpace U := by
  constructor
  intro y
  obtain ⟨W, hW, o, hOrd⟩ := LocallyOrderableSpace.out y.val
  let : LinearOrder W := o
  have : OrderTopology W := hOrd
  obtain ⟨V, ⟨hVo, hyV, hVc⟩, hVsub⟩ :=
    (LocallyConnectedSpace.open_connected_basis y.val).mem_iff.mp
      (inter_mem hW (hU.mem_nhds y.property))
  let V' : Set U := Subtype.val ⁻¹' V
  have hV'nhds : V' ∈ 𝓝 y := (hVo.preimage continuous_subtypeVal).mem_nhds hyV
  have hV'c : IsPreconnected V' :=
    hVc.isPreconnected.preimage_of_isOpenMap Subtype.val_injective
      hU.isOpenEmbedding_subtypeVal.isOpenMap
      (by rw [Subtype.range_val]; exact hVsub.trans inter_subset_right)
  have : PreconnectedSpace V' := Subtype.preconnectedSpace hV'c
  let g : V' → W := fun z ↦ ⟨z.val.val, (hVsub z.property).1⟩
  have hg : IsEmbedding g :=
    ((IsEmbedding.subtypeVal (p := (· ∈ W))).of_comp_iff (f := g)).mp
      ((IsEmbedding.subtypeVal (p := (· ∈ U))).comp (IsEmbedding.subtypeVal (p := (· ∈ V'))))
  have : OrdConnected (range g) := (isPreconnected_range hg.continuous).ordConnected
  exact ⟨V', hV'nhds, (Homeomorph.linearlyOrderable_iff hg.toHomeomorph).mpr
    ⟨inferInstance, inferInstance⟩⟩

private lemma secondCountable_of_connectedComponent {X : Type u} [TopologicalSpace X]
    [LocallyConnectedSpace X] [LocallyOrderableSpace X]
    [SeparableSpace X] [RegularSpace X] (x : X) :
    SecondCountableTopology (connectedComponent x) := by
  have hUo : IsOpen (connectedComponent x) := isOpen_connectedComponent
  have : PreconnectedSpace (connectedComponent x) :=
    Subtype.preconnectedSpace isPreconnected_connectedComponent
  have : SeparableSpace (connectedComponent x) :=
    hUo.isOpenEmbedding_subtypeVal.separableSpace
  have : LocallyOrderableSpace (connectedComponent x) :=
    locallyOrderable_of_isOpen hUo
  by_cases hord : ∃ o : LinearOrder (connectedComponent x),
      @OrderTopology (connectedComponent x) _ o.toPreorder
  · obtain ⟨⟨_, hf⟩⟩ :=
      PolishSpaces.connected_linearlyOrderable_separable_embeddableInRealLine hord
    exact hf.secondCountableTopology
  · obtain ⟨e⟩ := OrderedRecognition.separableCircle hord
    exact e.secondCountableTopology

/-- Every locally connected, locally orderable, separable, regular space is second countable. -/
theorem secondCountable_of_locallyConnected_locallyOrderable_separable_regular_t2
    {X : Type u} [TopologicalSpace X]
    [LocallyConnectedSpace X] [LocallyOrderableSpace X]
    [SeparableSpace X] [RegularSpace X] :
    SecondCountableTopology X := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  have : Countable D := hDc.to_subtype
  have : ∀ d : D, SecondCountableTopology (connectedComponent d.val) :=
    fun d ↦ secondCountable_of_connectedComponent d.val
  have hcov : (⋃ d : D, connectedComponent d.val) = univ := by
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨d, hdC, hdD⟩ := hDd.inter_open_nonempty (connectedComponent x)
      isOpen_connectedComponent ⟨x, mem_connectedComponent⟩
    exact ⟨⟨d, hdD⟩, by rw [← connectedComponent_eq hdC]; exact mem_connectedComponent⟩
  exact secondCountableTopology_of_countable_cover (fun _ ↦ isOpen_connectedComponent) hcov

/-! ### 5. Normal, T₁, locally connected, countable dispersion set ⇒ cozero complemented -/

/-- Every normal, T₁, locally connected space with a countable dispersion set is cozero
complemented. -/
theorem cozeroComplemented_of_normal_t1_locallyConnected_countableDispersionSet
    {X : Type u} [TopologicalSpace X]
    [NormalSpace X] [T1Space X] [hlc : LocallyConnectedSpace X] [HasCountableDispersionSet X] :
    CozeroComplementedSpace X := by
  obtain ⟨D, hDc, hDt⟩ := HasCountableDispersionSet.exists_set (X := X)
  have hi (x : X) (hx : x ∉ closure D) : IsClopen ({x} : Set X) := by
    obtain ⟨V, hVU, hv, hxv, hvconn⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp hlc
        x (closure D)ᶜ (isClosed_closure.isOpen_compl.mem_nhds hx)
    have hs := hDt V (fun _ hy hyD ↦ hVU hy (subset_closure hyD)) hvconn.isPreconnected
    have he : V = {x} :=
      Subset.antisymm (fun _ hy ↦ hs hy hxv) (singleton_subset_iff.mpr hxv)
    exact ⟨isClosed_singleton, he ▸ hv⟩
  have ho : IsOpen (closure D) := by
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨connectedComponent x, ?_, isOpen_connectedComponent, mem_connectedComponent⟩
    intro y hy
    by_contra h
    have he : x = y := (hi y h).connectedComponent_subset rfl
      (connectedComponent_eq hy ▸ mem_connectedComponent)
    exact h (he ▸ hx)
  constructor
  intro U hU
  let V₁ : Set X := (closure D)ᶜ \ U
  have hV₁_closed : IsClosed V₁ := ho.isClosed_compl.sdiff hU.isOpen
  have hV₁_open : IsOpen V₁ :=
    isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨{x}, singleton_subset_iff.mpr hx, (hi x hx.1).isOpen, rfl⟩
  have hV₁_cozero : IsCozero V₁ := by
    obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed
      hV₁_open.isClosed_compl hV₁_closed disjoint_compl_left
    refine ⟨f, f.continuous, Set.ext fun x ↦ ?_⟩
    simp only [mem_preimage, mem_singleton_iff]
    refine ⟨fun hx hxV ↦ ?_, fun hx ↦ hf0 hx⟩
    have h1 : f x = 1 := hf1 hxV
    exact one_ne_zero (h1.symm.trans hx)
  have hUV₁ : Disjoint U V₁ :=
    disjoint_left.mpr fun _ hxU hxV₁ ↦ hxV₁.2 hxU
  let good : Set (Set X) :=
    {W | IsCozero W ∧ W.Nonempty ∧ Disjoint U W ∧ W ⊆ closure D}
  obtain ⟨𝒜, ⟨h𝒜, hd⟩, hm⟩ :=
    zorn_subset {S : Set (Set X) | S ⊆ good ∧ S.PairwiseDisjoint id} fun c hc ht ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
      intro A ha B hb hne
      obtain ⟨s, hsc, has⟩ := mem_sUnion.mp ha
      obtain ⟨t, htc, hbt⟩ := mem_sUnion.mp hb
      rcases ht.total hsc htc with h | h
      · exact (hc htc).2 (h has) hbt hne
      · exact (hc hsc).2 has (h hbt) hne
  have h𝒜_cnt : 𝒜.Countable := by
    have hex : ∀ W : 𝒜, ∃ d : D, (d : X) ∈ W.val := by
      intro W
      obtain ⟨x, hxW⟩ := (h𝒜 W.property).2.1
      obtain ⟨y, hyW, hyD⟩ :=
        mem_closure_iff.mp ((h𝒜 W.property).2.2.2 hxW) W.val (h𝒜 W.property).1.isOpen hxW
      exact ⟨⟨y, hyD⟩, hyW⟩
    let f : 𝒜 → D := fun W ↦ (hex W).choose
    have hf : ∀ W : 𝒜, (f W : X) ∈ W.val := fun W ↦ (hex W).choose_spec
    have hfinj : Function.Injective f := by
      intro W₁ W₂ heq
      apply Subtype.ext
      by_contra hne
      have h2 : (f W₁ : X) ∈ W₂.val := by
        rw [heq]
        exact hf W₂
      exact disjoint_left.mp (hd W₁.property W₂.property hne) (hf W₁) h2
    have : Countable D := hDc.to_subtype
    exact Set.countable_coe_iff.mp hfinj.countable
  let V₂ : Set X := ⋃₀ 𝒜
  have hV₂_cozero : IsCozero V₂ := isCozero_sUnion h𝒜_cnt fun _ h ↦ (h𝒜 h).1
  have hUV₂ : Disjoint U V₂ := disjoint_sUnion_right.mpr fun _ h ↦ (h𝒜 h).2.2.1
  refine ⟨V₁ ∪ V₂, ?_, disjoint_union_right.mpr ⟨hUV₁, hUV₂⟩, fun x ↦ ?_⟩
  · change ZeroSets.IsZeroSet (V₁ ∪ V₂)ᶜ
    rw [compl_union]
    exact ZeroSets.IsZeroSet.inter hV₁_cozero hV₂_cozero
  · by_contra hx
    by_cases hxD : x ∈ closure D
    · let F : Set X := closure (U ∪ (V₁ ∪ V₂)) ∪ (closure D)ᶜ
      have hF_closed : IsClosed F := isClosed_closure.union ho.isClosed_compl
      have hdisj : Disjoint ({x} : Set X) F :=
        Set.disjoint_singleton_left.mpr fun h ↦ h.elim hx (fun h' ↦ h' hxD)
      obtain ⟨k, h0, h1, -⟩ :=
        exists_continuous_zero_one_of_isClosed isClosed_singleton hF_closed hdisj
      let g : C(X, ℝ) := ⟨fun y ↦ k y - 1, k.continuous.sub continuous_const⟩
      let W : Set X := {y | g y ≠ 0}
      have hW_cozero : IsCozero W :=
        ⟨g, g.continuous, Set.ext fun _ ↦ Iff.intro (fun hy hne ↦ hne hy) not_not.mp⟩
      have hxW : x ∈ W := by
        change k x - 1 ≠ 0
        have hk0 : k x = 0 := h0 (mem_singleton x)
        rw [hk0, zero_sub]
        exact neg_ne_zero.mpr one_ne_zero
      have hW_disjF : Disjoint F W :=
        disjoint_left.mpr fun y hyF hyW ↦ hyW (by
          change k y - 1 = 0
          have hk1 : k y = 1 := h1 hyF
          rw [hk1, sub_self])
      have hW_good : W ∈ good := by
        refine ⟨hW_cozero, ⟨x, hxW⟩, ?_, ?_⟩
        · exact hW_disjF.mono_left fun y hyU ↦ Or.inl (subset_closure (Or.inl hyU))
        · intro y hyW
          by_contra hyD
          exact disjoint_left.mp hW_disjF (Or.inr hyD) hyW
      have hadd : insert W 𝒜 ⊆ good ∧ (insert W 𝒜).PairwiseDisjoint id := by
        refine ⟨insert_subset hW_good h𝒜, ?_⟩
        rw [pairwiseDisjoint_insert]
        refine ⟨hd, fun A hA _ ↦ ?_⟩
        exact hW_disjF.symm.mono_right fun y hyA ↦
          Or.inl (subset_closure (Or.inr (Or.inr (mem_sUnion.mpr ⟨A, hA, hyA⟩))))
      have hW𝒜 : W ∈ 𝒜 := hm hadd (subset_insert W 𝒜) (mem_insert W 𝒜)
      exact hx (subset_closure (Or.inr (Or.inr (mem_sUnion.mpr ⟨W, hW𝒜, hxW⟩))))
    · by_cases hxU : x ∈ U
      · exact hx (subset_closure (Or.inl hxU))
      · exact hx (subset_closure (Or.inr (Or.inl ⟨hxD, hxU⟩)))

/-! ### 6. Locally connected `k_{ω,3}`-space with a countable dispersion set ⇒ countable spread -/

private lemma normal_separation_closure {Y : Type*} [TopologicalSpace Y] [NormalSpace Y]
    {s t : Set Y} (hs : IsClosed s) (ht : IsClosed t) (hd : Disjoint s t) :
    ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ s ⊆ U ∧ t ⊆ V ∧ Disjoint (closure U) (closure V) := by
  obtain ⟨U₀, V₀, hU₀, hV₀, hsU₀, htV₀, hUV₀⟩ := normal_separation hs ht hd
  obtain ⟨U, W₁, hU, hW₁, hsU, hU₀W₁, hUW₁⟩ :=
    normal_separation hs hU₀.isClosed_compl (Set.disjoint_left.mpr fun _ hz hzc ↦ hzc (hsU₀ hz))
  obtain ⟨V, W₂, hV, hW₂, htV, hV₀W₂, hVW₂⟩ :=
    normal_separation ht hV₀.isClosed_compl (Set.disjoint_left.mpr fun _ hz hzc ↦ hzc (htV₀ hz))
  refine ⟨U, V, hU, hV, hsU, htV, ?_⟩
  have hclU : closure U ⊆ U₀ := by
    have h1 : closure U ⊆ W₁ᶜ :=
      hW₁.isClosed_compl.closure_subset_iff.mpr fun _ hz hzw ↦ Set.disjoint_left.mp hUW₁ hz hzw
    exact fun _ hz ↦ Classical.byContradiction fun hzu ↦ h1 hz (hU₀W₁ hzu)
  have hclV : closure V ⊆ V₀ := by
    have h1 : closure V ⊆ W₂ᶜ :=
      hW₂.isClosed_compl.closure_subset_iff.mpr fun _ hz hzw ↦ Set.disjoint_left.mp hVW₂ hz hzw
    exact fun _ hz ↦ Classical.byContradiction fun hzv ↦ h1 hz (hV₀W₂ hzv)
  exact hUV₀.mono hclU hclV

private lemma normal_separation_fin {Y : Type*} [TopologicalSpace Y] [NormalSpace Y]
    {m : ℕ} (C : Fin m → Set Y) (hC : ∀ i, IsClosed (C i))
    (hd : ∀ i j, i ≠ j → Disjoint (C i) (C j)) :
    ∃ G : Fin m → Set Y, (∀ i, IsOpen (G i)) ∧ (∀ i, C i ⊆ G i) ∧
      (∀ i j, i ≠ j → Disjoint (closure (G i)) (closure (G j))) := by
  classical
  have hpair : ∀ p : {p : Fin m × Fin m // p.fst < p.snd},
      ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ C p.val.fst ⊆ U ∧ C p.val.snd ⊆ V ∧
        Disjoint (closure U) (closure V) :=
    fun p ↦ normal_separation_closure (hC p.val.fst) (hC p.val.snd)
      (hd p.val.fst p.val.snd (ne_of_lt p.property))
  choose U V hU hV hCU hCV hUV using hpair
  let O (i j : Fin m) : Set Y :=
    if h1 : i < j then U ⟨(i, j), h1⟩
    else if h2 : j < i then V ⟨(j, i), h2⟩
    else univ
  have hO_open : ∀ i j, IsOpen (O i j) := by
    intro i j
    dsimp only [O]
    split_ifs with h1 h2
    · exact hU ⟨(i, j), h1⟩
    · exact hV ⟨(j, i), h2⟩
    · exact isOpen_univ
  have hO_sub : ∀ i j, C i ⊆ O i j := by
    intro i j
    dsimp only [O]
    split_ifs with h1 h2
    · exact hCU ⟨(i, j), h1⟩
    · exact hCV ⟨(j, i), h2⟩
    · exact subset_univ _
  have hO_disj : ∀ i j, i ≠ j → Disjoint (closure (O i j)) (closure (O j i)) := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with hlt | hgt
    · have hnot : ¬ j < i := not_lt.mpr (le_of_lt hlt)
      have h1 : O i j = U ⟨(i, j), hlt⟩ := dite_eq_left hlt
      have h2 : O j i = V ⟨(i, j), hlt⟩ := (dite_eq_right hnot).trans (dite_eq_left hlt)
      rw [h1, h2]
      exact hUV ⟨(i, j), hlt⟩
    · have hnot : ¬ i < j := not_lt.mpr (le_of_lt hgt)
      have h1 : O i j = V ⟨(j, i), hgt⟩ := (dite_eq_right hnot).trans (dite_eq_left hgt)
      have h2 : O j i = U ⟨(j, i), hgt⟩ := dite_eq_left hgt
      rw [h1, h2]
      exact (hUV ⟨(j, i), hgt⟩).symm
  refine ⟨fun i ↦ ⋂ j, O i j, fun i ↦ isOpen_iInter_of_finite (hO_open i),
    fun i ↦ subset_iInter (hO_sub i), fun i j hij ↦ ?_⟩
  exact (hO_disj i j hij).mono (closure_mono (iInter_subset (O i) j))
    (closure_mono (iInter_subset (O j) i))

private lemma exists_isClopen_subset_of_connectedComponent_eq_singleton
    {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {x : Y} (hcc : connectedComponent x = {x}) {U : Set Y} (hU : IsOpen U) (hxU : x ∈ U) :
    ∃ A : Set Y, IsClopen A ∧ x ∈ A ∧ A ⊆ U := by
  have hcomp : IsCompact Uᶜ := hU.isClosed_compl.isCompact
  have hdisj : Disjoint Uᶜ (⋂ s : {s : Set Y // IsClopen s ∧ x ∈ s}, (s : Set Y)) := by
    rw [← connectedComponent_eq_iInter_isClopen x, hcc]
    exact Set.disjoint_left.mpr fun _ hy hyeq ↦ hy (by rw [mem_singleton_iff.mp hyeq]; exact hxU)
  obtain ⟨F, hF⟩ := hcomp.elim_finite_subfamily_closed
    (fun s : {s : Set Y // IsClopen s ∧ x ∈ s} ↦ (s : Set Y))
    (fun s ↦ s.property.1.isClosed) hdisj
  refine ⟨⋂ s ∈ F, (s : Set Y), isClopen_biInter_finset fun s _ ↦ s.property.1,
    mem_iInter₂.mpr fun s _ ↦ s.property.2, fun _ hy ↦ ?_⟩
  exact Classical.byContradiction fun hyU ↦ Set.disjoint_left.mp hF hyU hy

private lemma discrete_inter_component_countable {X : Type*} [TopologicalSpace X]
    {K : Set X} (hK_comp : IsCompact K) (hK_t2 : T2Space K)
    {D : Set X} (hDc : D.Countable) (hDd : IsTotallyDisconnected Dᶜ)
    {d : X} (hdK : d ∈ K) {S : Set X} (hS : IsDiscrete S) :
    (S ∩ connectedComponentIn K d).Countable := by
  have : T2Space K := hK_t2
  let C : Set X := connectedComponentIn K d
  have hCK : C ⊆ K := connectedComponentIn_subset K d
  have hC_comp : IsCompact C := by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hK_comp
    have hC_eq : C = (Subtype.val : K → X) '' connectedComponent (⟨d, hdK⟩ : K) :=
      connectedComponentIn_eq_image hdK
    rw [hC_eq]
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  have : CompactSpace C := isCompact_iff_compactSpace.mp hC_comp
  have : T2Space C := (IsEmbedding.inclusion hCK).t2Space
  have : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp
    isPreconnected_connectedComponentIn
  have : HasCountableDispersionSet C := by
    refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
    exact isTotallyDisconnected_of_image continuous_subtypeVal.continuousOn
      Subtype.val_injective (fun s hs ↦ hDd s (hs.trans (image_preimage_subset Subtype.val Dᶜ)))
  have : SecondCountableTopology C := DispersionNetwork.second
  let SC : Set X := S ∩ C
  have hSC_sub : SC ⊆ C := inter_subset_right
  have : SecondCountableTopology SC :=
    (IsEmbedding.inclusion hSC_sub).secondCountableTopology
  have hSC_disc : IsDiscrete SC := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen] at hS ⊢
    intro y hy
    obtain ⟨u, hu, huy⟩ := hS y hy.1
    refine ⟨u, hu, subset_antisymm ?_ (singleton_subset_iff.mpr ⟨?_, hy⟩)⟩
    · rintro z ⟨hzu, hzS, _⟩
      rw [← huy]
      exact ⟨hzu, hzS⟩
    · have hyuS : y ∈ u ∩ S := by rw [huy]; exact mem_singleton y
      exact hyuS.1
  have : DiscreteTopology SC := hSC_disc.to_subtype
  have hSC_count : Countable SC := separableSpace_iff_countable.mp inferInstance
  exact countable_coe_iff.mp hSC_count

private structure KOmegaStage {X : Type*} [TopologicalSpace X]
    (K' E : ℕ → Set X) (x : X) (n : ℕ) where
  A : Set X
  Q : Fin (n + 1) → Set X
  A_sub : A ⊆ K' n
  Q_sub : ∀ k, Q k ⊆ K' n
  A_clopen : IsClopen ((Subtype.val : K' n → X) ⁻¹' A)
  Q_open : ∀ k, IsOpen ((Subtype.val : K' n → X) ⁻¹' Q k)
  x_mem : x ∈ A
  A_disj_E : Disjoint A (E n)
  Q_disj_Q : ∀ i j, i ≠ j →
    Disjoint (closure ((Subtype.val : K' n → X) ⁻¹' Q i))
             (closure ((Subtype.val : K' n → X) ⁻¹' Q j))
  Q_disj_A : ∀ k,
    Disjoint (closure ((Subtype.val : K' n → X) ⁻¹' Q k))
             ((Subtype.val : K' n → X) ⁻¹' A)

private def KOmegaCoherent {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    {n : ℕ} (s : KOmegaStage K' E x n) (t : KOmegaStage K' E x (n + 1)) : Prop :=
  (∀ k : Fin (n + 1), t.Q k.castSucc ∩ K' n = s.Q k) ∧
  (t.Q (Fin.last (n + 1)) ∪ t.A) ∩ K' n = s.A

private lemma kOmega_stage0_exists {X : Type*} [TopologicalSpace X]
    {K' E : ℕ → Set X} {x : X}
    (hK'_comp : IsCompact (K' 0)) (hK'_t2 : T2Space (K' 0))
    (hxK' : x ∈ K' 0)
    (hcc : connectedComponent (⟨x, hxK'⟩ : K' 0) = {⟨x, hxK'⟩})
    (hE_fin : (E 0).Finite) (hxE : x ∉ E 0) :
    Nonempty (KOmegaStage K' E x 0) := by
  have : CompactSpace (K' 0) := isCompact_iff_compactSpace.mp hK'_comp
  have : T2Space (K' 0) := hK'_t2
  let E0 : Set (K' 0) := (Subtype.val : K' 0 → X) ⁻¹' E 0
  have hE0_closed : IsClosed E0 := (hE_fin.preimage Subtype.val_injective.injOn).isClosed
  obtain ⟨A0_sub, hA0_clopen, hxA0, hA0_sub⟩ :=
    exists_isClopen_subset_of_connectedComponent_eq_singleton hcc hE0_closed.isOpen_compl hxE
  refine ⟨⟨(Subtype.val : K' 0 → X) '' A0_sub, fun _ ↦ ∅,
    Subtype.coe_image_subset (K' 0) A0_sub, fun _ ↦ empty_subset _, ?_, ?_,
    ⟨⟨x, hxK'⟩, hxA0, rfl⟩, ?_, ?_, ?_⟩⟩
  · rw [preimage_image_eq _ Subtype.val_injective]
    exact hA0_clopen
  · intro _
    simpa only [preimage_empty] using isOpen_empty
  · exact Set.disjoint_left.mpr fun _ ⟨z, hz, hzy⟩ hyE ↦
      hA0_sub hz (by change z.val ∈ E 0; rwa [hzy])
  · intro _ _ _
    simp only [preimage_empty, closure_empty, empty_disjoint]
  · intro _
    simp only [preimage_empty, closure_empty, empty_disjoint]

private lemma kOmega_stage_step_sep {X : Type*} [TopologicalSpace X]
    {K' E : ℕ → Set X} {x : X} {n : ℕ}
    (hle : K' n ⊆ K' (n + 1))
    [CompactSpace (K' n)] [CompactSpace (K' (n + 1))]
    [T2Space (K' (n + 1))]
    (s : KOmegaStage K' E x n) :
    ∃ (Q_new : Fin (n + 1) → Set (K' (n + 1))) (G_top : Set (K' (n + 1))),
      (∀ k, IsOpen (Q_new k)) ∧ IsOpen G_top ∧
      (∀ k, Set.inclusion hle ⁻¹' Q_new k = (Subtype.val : K' n → X) ⁻¹' s.Q k) ∧
      (Set.inclusion hle ⁻¹' G_top = (Subtype.val : K' n → X) ⁻¹' s.A) ∧
      (∀ i j, i ≠ j → Disjoint (closure (Q_new i)) (closure (Q_new j))) ∧
      (∀ k, Disjoint (closure (Q_new k)) (closure G_top)) := by
  let ι : K' n → K' (n + 1) := Set.inclusion hle
  have hι : IsClosedEmbedding ι :=
    (continuous_inclusion hle).isClosedEmbedding (Set.inclusion_injective hle)
  let C : Fin (n + 2) → Set (K' (n + 1)) :=
    Fin.snoc (fun k : Fin (n + 1) ↦ ι '' closure ((Subtype.val : K' n → X) ⁻¹' s.Q k))
      (ι '' ((Subtype.val : K' n → X) ⁻¹' s.A))
  have hC_closed : ∀ i : Fin (n + 2), IsClosed (C i) := by
    intro i
    cases i using Fin.lastCases with
    | last =>
      simpa only [C, Fin.snoc_last] using hι.isClosedMap _ s.A_clopen.isClosed
    | cast k =>
      simpa only [C, Fin.snoc_castSucc] using hι.isClosedMap _ isClosed_closure
  have hC_disj : ∀ i j : Fin (n + 2), i ≠ j → Disjoint (C i) (C j) := by
    intro i j hij
    cases i using Fin.lastCases with
    | last =>
      cases j using Fin.lastCases with
      | last => exact (hij rfl).elim
      | cast l =>
        simp only [C, Fin.snoc_last, Fin.snoc_castSucc]
        refine Set.disjoint_left.mpr fun _ ⟨a, ha, hza⟩ ⟨b, hb, hzb⟩ ↦ ?_
        have hba : b = a := hι.injective (hzb.trans hza.symm)
        rw [hba] at hb
        exact Set.disjoint_left.mp (s.Q_disj_A l) hb ha
    | cast k =>
      cases j using Fin.lastCases with
      | last =>
        simp only [C, Fin.snoc_last, Fin.snoc_castSucc]
        refine Set.disjoint_left.mpr fun _ ⟨a, ha, hza⟩ ⟨b, hb, hzb⟩ ↦ ?_
        have hab : a = b := hι.injective (hza.trans hzb.symm)
        rw [hab] at ha
        exact Set.disjoint_left.mp (s.Q_disj_A k) ha hb
      | cast l =>
        simp only [C, Fin.snoc_castSucc]
        have hne : k ≠ l := fun h ↦ hij (congrArg Fin.castSucc h)
        refine Set.disjoint_left.mpr fun _ ⟨a, ha, hza⟩ ⟨b, hb, hzb⟩ ↦ ?_
        have hab : a = b := hι.injective (hza.trans hzb.symm)
        rw [hab] at ha
        exact Set.disjoint_left.mp (s.Q_disj_Q k l hne) ha hb
  obtain ⟨G, hG_open, hCG, hG_disj⟩ := normal_separation_fin C hC_closed hC_disj
  let U_sub : Set (K' n) :=
    ((Subtype.val : K' n → X) ⁻¹' s.A) ∪ ⋃ k, ((Subtype.val : K' n → X) ⁻¹' s.Q k)
  have hU_open : IsOpen U_sub := s.A_clopen.isOpen.union (isOpen_iUnion s.Q_open)
  let F : Set (K' (n + 1)) := ι '' U_subᶜ
  have hF_closed : IsClosed F := hι.isClosedMap _ hU_open.isClosed_compl
  let Q_new (k : Fin (n + 1)) : Set (K' (n + 1)) := G k.castSucc \ F
  let G_top : Set (K' (n + 1)) := G (Fin.last (n + 1)) \ F
  refine ⟨Q_new, G_top, fun k ↦ (hG_open k.castSucc).sdiff hF_closed,
    (hG_open (Fin.last (n + 1))).sdiff hF_closed, ?_, ?_, ?_, ?_⟩
  · intro k
    ext z
    constructor
    · rintro ⟨hzG, hzF⟩
      have hzU : z ∈ U_sub := by
        by_contra hzc
        exact hzF ⟨z, hzc, rfl⟩
      rcases hzU with hzA | hzQ
      · have hzGl : ι z ∈ G (Fin.last (n + 1)) :=
          hCG (Fin.last (n + 1)) (by simp only [C, Fin.snoc_last]; exact ⟨z, hzA, rfl⟩)
        exact (Set.disjoint_left.mp
          (hG_disj k.castSucc (Fin.last (n + 1)) (Fin.castSucc_ne_last k))
          (subset_closure hzG) (subset_closure hzGl)).elim
      · obtain ⟨j, hzj⟩ := mem_iUnion.mp hzQ
        by_cases hjk : j = k
        · subst hjk
          exact hzj
        · have hzGj : ι z ∈ G j.castSucc :=
            hCG j.castSucc
              (by simp only [C, Fin.snoc_castSucc]; exact ⟨z, subset_closure hzj, rfl⟩)
          have hne : k.castSucc ≠ j.castSucc :=
            fun h ↦ hjk (Fin.castSucc_injective (n + 1) h).symm
          exact (Set.disjoint_left.mp (hG_disj k.castSucc j.castSucc hne)
            (subset_closure hzG) (subset_closure hzGj)).elim
    · intro hzQ
      refine ⟨hCG k.castSucc
        (by simp only [C, Fin.snoc_castSucc]; exact ⟨z, subset_closure hzQ, rfl⟩), ?_⟩
      rintro ⟨w, hw, hwz⟩
      have heq : w = z := hι.injective hwz
      rw [heq] at hw
      exact hw (Or.inr (mem_iUnion.mpr ⟨k, hzQ⟩))
  · ext z
    constructor
    · rintro ⟨hzG, hzF⟩
      have hzU : z ∈ U_sub := by
        by_contra hzc
        exact hzF ⟨z, hzc, rfl⟩
      rcases hzU with hzA | hzQ
      · exact hzA
      · obtain ⟨j, hzj⟩ := mem_iUnion.mp hzQ
        have hzGj : ι z ∈ G j.castSucc :=
          hCG j.castSucc
            (by simp only [C, Fin.snoc_castSucc]; exact ⟨z, subset_closure hzj, rfl⟩)
        exact (Set.disjoint_left.mp
          (hG_disj (Fin.last (n + 1)) j.castSucc (Fin.castSucc_ne_last j).symm)
          (subset_closure hzG) (subset_closure hzGj)).elim
    · intro hzA
      refine ⟨hCG (Fin.last (n + 1)) (by simp only [C, Fin.snoc_last]; exact ⟨z, hzA, rfl⟩), ?_⟩
      rintro ⟨w, hw, hwz⟩
      have heq : w = z := hι.injective hwz
      rw [heq] at hw
      exact hw (Or.inl hzA)
  · intro i j hij
    have hne : i.castSucc ≠ j.castSucc := fun h ↦ hij (Fin.castSucc_injective (n + 1) h)
    exact (hG_disj i.castSucc j.castSucc hne).mono
      (closure_mono sdiff_subset) (closure_mono sdiff_subset)
  · intro k
    exact (hG_disj k.castSucc (Fin.last (n + 1)) (Fin.castSucc_ne_last k)).mono
      (closure_mono sdiff_subset) (closure_mono sdiff_subset)

private lemma kOmega_stage_step {X : Type*} [TopologicalSpace X]
    {K' E : ℕ → Set X} {x : X}
    (hK'_mono : Monotone K')
    (hK'_comp : ∀ n, IsCompact (K' n))
    (hK'_t2 : ∀ n, T2Space (K' n))
    (hxK' : ∀ n, x ∈ K' n)
    (hcc : ∀ n, connectedComponent (⟨x, hxK' n⟩ : K' n) = {⟨x, hxK' n⟩})
    (hE_fin : ∀ n, (E n).Finite)
    (hxE : ∀ n, x ∉ E n)
    (n : ℕ) (s : KOmegaStage K' E x n) :
    ∃ t : KOmegaStage K' E x (n + 1), KOmegaCoherent s t := by
  have hle : K' n ⊆ K' (n + 1) := hK'_mono (Nat.le_succ n)
  have : CompactSpace (K' n) := isCompact_iff_compactSpace.mp (hK'_comp n)
  have : CompactSpace (K' (n + 1)) := isCompact_iff_compactSpace.mp (hK'_comp (n + 1))
  have : T2Space (K' n) := hK'_t2 n
  have : T2Space (K' (n + 1)) := hK'_t2 (n + 1)
  obtain ⟨Q_new, G_top, hQ_open, hG_top_open, hQ_pre, hG_top_pre, hQ_disj, hQ_disj_top⟩ :=
    kOmega_stage_step_sep hle s
  let ι : K' n → K' (n + 1) := Set.inclusion hle
  let x1 : K' (n + 1) := ⟨x, hxK' (n + 1)⟩
  have hx1_G : x1 ∈ G_top := by
    have : (⟨x, hxK' n⟩ : K' n) ∈ ι ⁻¹' G_top := by
      rw [hG_top_pre]
      exact s.x_mem
    exact this
  let E1 : Set (K' (n + 1)) := (Subtype.val : K' (n + 1) → X) ⁻¹' E (n + 1)
  have hE1_closed : IsClosed E1 := ((hE_fin (n + 1)).preimage Subtype.val_injective.injOn).isClosed
  obtain ⟨A_new, hA_clopen, hxA_new, hA_sub⟩ :=
    exists_isClopen_subset_of_connectedComponent_eq_singleton (hcc (n + 1))
      (hG_top_open.sdiff hE1_closed) ⟨hx1_G, hxE (n + 1)⟩
  have hA_sub_G : A_new ⊆ G_top := fun _ hz ↦ (hA_sub hz).1
  let Q_fin : Fin (n + 2) → Set (K' (n + 1)) := Fin.snoc Q_new (G_top \ A_new)
  let t : KOmegaStage K' E x (n + 1) :=
    { A := (Subtype.val : K' (n + 1) → X) '' A_new
      Q := fun k ↦ (Subtype.val : K' (n + 1) → X) '' Q_fin k
      A_sub := Subtype.coe_image_subset (K' (n + 1)) A_new
      Q_sub := fun k ↦ Subtype.coe_image_subset (K' (n + 1)) (Q_fin k)
      A_clopen := by
        rw [preimage_image_eq _ Subtype.val_injective]
        exact hA_clopen
      Q_open := by
        intro k
        rw [preimage_image_eq _ Subtype.val_injective]
        cases k using Fin.lastCases with
        | last =>
          simpa only [Q_fin, Fin.snoc_last] using hG_top_open.sdiff hA_clopen.isClosed
        | cast j =>
          simpa only [Q_fin, Fin.snoc_castSucc] using hQ_open j
      x_mem := ⟨x1, hxA_new, rfl⟩
      A_disj_E := by
        refine Set.disjoint_left.mpr fun _ ⟨z, hz, hzy⟩ hyE ↦ (hA_sub hz).2 ?_
        change z.val ∈ E (n + 1)
        rwa [hzy]
      Q_disj_Q := by
        intro i j hij
        rw [preimage_image_eq _ Subtype.val_injective, preimage_image_eq _ Subtype.val_injective]
        cases i using Fin.lastCases with
        | last =>
          cases j using Fin.lastCases with
          | last => exact (hij rfl).elim
          | cast l =>
            simp only [Q_fin, Fin.snoc_last, Fin.snoc_castSucc]
            exact (hQ_disj_top l).symm.mono (closure_mono sdiff_subset) Subset.rfl
        | cast k =>
          cases j using Fin.lastCases with
          | last =>
            simp only [Q_fin, Fin.snoc_last, Fin.snoc_castSucc]
            exact (hQ_disj_top k).mono Subset.rfl (closure_mono sdiff_subset)
          | cast l =>
            simp only [Q_fin, Fin.snoc_castSucc]
            exact hQ_disj k l (fun h ↦ hij (congrArg Fin.castSucc h))
      Q_disj_A := by
        intro k
        rw [preimage_image_eq _ Subtype.val_injective, preimage_image_eq _ Subtype.val_injective]
        cases k using Fin.lastCases with
        | last =>
          simp only [Q_fin, Fin.snoc_last]
          have hsub : closure (G_top \ A_new) ⊆ A_newᶜ :=
            hA_clopen.isOpen.isClosed_compl.closure_subset_iff.mpr fun _ hw ↦ hw.2
          exact Set.disjoint_left.mpr fun _ hz hzA ↦ hsub hz hzA
        | cast j =>
          simp only [Q_fin, Fin.snoc_castSucc]
          exact (hQ_disj_top j).mono Subset.rfl (hA_sub_G.trans subset_closure) }
  refine ⟨t, ?_, ?_⟩
  · intro k
    ext y
    simp only [t, Q_fin, Fin.snoc_castSucc, mem_inter_iff, mem_image]
    constructor
    · rintro ⟨⟨z, hz, rfl⟩, hyK⟩
      have hz' : ι ⟨z.val, hyK⟩ = z := Subtype.ext rfl
      have : (⟨z.val, hyK⟩ : K' n) ∈ ι ⁻¹' Q_new k := by rwa [mem_preimage, hz']
      rw [hQ_pre k] at this
      exact this
    · intro hyQ
      have hyK : y ∈ K' n := s.Q_sub k hyQ
      refine ⟨⟨ι ⟨y, hyK⟩, ?_, rfl⟩, hyK⟩
      change (⟨y, hyK⟩ : K' n) ∈ ι ⁻¹' Q_new k
      rw [hQ_pre k]
      exact hyQ
  · have hunion : t.Q (Fin.last (n + 1)) ∪ t.A = (Subtype.val : K' (n + 1) → X) '' G_top := by
      simp only [t, Q_fin, Fin.snoc_last, ← image_union, sdiff_union_of_subset hA_sub_G]
    rw [hunion]
    ext y
    simp only [mem_inter_iff, mem_image]
    constructor
    · rintro ⟨⟨z, hz, rfl⟩, hyK⟩
      have hz' : ι ⟨z.val, hyK⟩ = z := Subtype.ext rfl
      have : (⟨z.val, hyK⟩ : K' n) ∈ ι ⁻¹' G_top := by rwa [mem_preimage, hz']
      rw [hG_top_pre] at this
      exact this
    · intro hyA
      have hyK : y ∈ K' n := s.A_sub hyA
      refine ⟨⟨ι ⟨y, hyK⟩, ?_, rfl⟩, hyK⟩
      change (⟨y, hyK⟩ : K' n) ∈ ι ⁻¹' G_top
      rw [hG_top_pre]
      exact hyA

private def kOmegaVStage {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    (S : ∀ n, KOmegaStage K' E x n) (m n : ℕ) : Set X :=
  (S n).A ∪ ⋃ (k : Fin (n + 1)) (_ : m < k.val), (S n).Q k

private def kOmegaWStage {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    (S : ∀ n, KOmegaStage K' E x n) (m n : ℕ) : Set X :=
  ⋃ (k : Fin (n + 1)) (_ : k.val ≤ m), (S n).Q k

private def kOmegaV {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    (S : ∀ n, KOmegaStage K' E x n) (m : ℕ) : Set X :=
  ⋃ (n : ℕ) (_ : m ≤ n), kOmegaVStage S m n

private def kOmegaW {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    (S : ∀ n, KOmegaStage K' E x n) (m : ℕ) : Set X :=
  ⋃ (n : ℕ) (_ : m ≤ n), kOmegaWStage S m n

private lemma kOmegaVStage_sub {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    (S : ∀ n, KOmegaStage K' E x n) (m n : ℕ) : kOmegaVStage S m n ⊆ K' n := by
  rintro _ (hyA | hyQ)
  · exact (S n).A_sub hyA
  · obtain ⟨k, _, hyk⟩ := mem_iUnion₂.mp hyQ
    exact (S n).Q_sub k hyk

private lemma kOmegaWStage_sub {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    (S : ∀ n, KOmegaStage K' E x n) (m n : ℕ) : kOmegaWStage S m n ⊆ K' n := by
  intro _ hyQ
  obtain ⟨k, _, hyk⟩ := mem_iUnion₂.mp hyQ
  exact (S n).Q_sub k hyk

private lemma kOmegaVStage_coh {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    {S : ∀ n, KOmegaStage K' E x n} (hS_coh : ∀ n, KOmegaCoherent (S n) (S (n + 1)))
    (m n : ℕ) (hmn : m ≤ n) :
    kOmegaVStage S m (n + 1) ∩ K' n = kOmegaVStage S m n := by
  ext y
  simp only [kOmegaVStage, mem_inter_iff, mem_union, mem_iUnion]
  constructor
  · rintro ⟨hyA | ⟨k, hmk, hyk⟩, hyK⟩
    · left
      rw [← (hS_coh n).2]
      exact ⟨Or.inr hyA, hyK⟩
    · cases k using Fin.lastCases with
      | last =>
        left
        rw [← (hS_coh n).2]
        exact ⟨Or.inl hyk, hyK⟩
      | cast k' =>
        right
        refine ⟨k', by simpa only [Fin.val_castSucc] using hmk, ?_⟩
        rw [← (hS_coh n).1 k']
        exact ⟨hyk, hyK⟩
  · rintro (hyA | ⟨k', hmk, hyk⟩)
    · rw [← (hS_coh n).2] at hyA
      rcases hyA with ⟨hyQ | hyA', hyK⟩
      · exact ⟨Or.inr ⟨Fin.last (n + 1), by simp only [Fin.val_last]; omega, hyQ⟩, hyK⟩
      · exact ⟨Or.inl hyA', hyK⟩
    · rw [← (hS_coh n).1 k'] at hyk
      exact ⟨Or.inr ⟨k'.castSucc, by simpa only [Fin.val_castSucc] using hmk, hyk.1⟩, hyk.2⟩

private lemma kOmegaWStage_coh {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    {S : ∀ n, KOmegaStage K' E x n} (hS_coh : ∀ n, KOmegaCoherent (S n) (S (n + 1)))
    (m n : ℕ) (hmn : m ≤ n) :
    kOmegaWStage S m (n + 1) ∩ K' n = kOmegaWStage S m n := by
  ext y
  simp only [kOmegaWStage, mem_inter_iff, mem_iUnion]
  constructor
  · rintro ⟨⟨k, hkm, hyk⟩, hyK⟩
    cases k using Fin.lastCases with
    | last =>
      simp only [Fin.val_last] at hkm
      omega
    | cast k' =>
      refine ⟨k', by simpa only [Fin.val_castSucc] using hkm, ?_⟩
      rw [← (hS_coh n).1 k']
      exact ⟨hyk, hyK⟩
  · rintro ⟨k', hkm, hyk⟩
    rw [← (hS_coh n).1 k'] at hyk
    exact ⟨⟨k'.castSucc, by simpa only [Fin.val_castSucc] using hkm, hyk.1⟩, hyk.2⟩

private lemma kOmegaVStage_coh_le {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    (hK'_mono : Monotone K')
    {S : ∀ n, KOmegaStage K' E x n} (hS_coh : ∀ n, KOmegaCoherent (S n) (S (n + 1)))
    {m r n : ℕ} (hmr : m ≤ r) (hrn : r ≤ n) :
    kOmegaVStage S m n ∩ K' r = kOmegaVStage S m r := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hrn
  induction d with
  | zero => exact inter_eq_left.mpr (kOmegaVStage_sub S m r)
  | succ d ih =>
    have h1 : kOmegaVStage S m (r + d + 1) ∩ K' r =
        (kOmegaVStage S m (r + d + 1) ∩ K' (r + d)) ∩ K' r := by
      rw [inter_assoc, inter_eq_right.mpr (hK'_mono (Nat.le_add_right r d))]
    rw [show r + (d + 1) = r + d + 1 from rfl, h1,
      kOmegaVStage_coh hS_coh m (r + d) (hmr.trans (Nat.le_add_right r d)),
      ih (Nat.le_add_right r d)]

private lemma kOmegaWStage_coh_le {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    (hK'_mono : Monotone K')
    {S : ∀ n, KOmegaStage K' E x n} (hS_coh : ∀ n, KOmegaCoherent (S n) (S (n + 1)))
    {m r n : ℕ} (hmr : m ≤ r) (hrn : r ≤ n) :
    kOmegaWStage S m n ∩ K' r = kOmegaWStage S m r := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hrn
  induction d with
  | zero => exact inter_eq_left.mpr (kOmegaWStage_sub S m r)
  | succ d ih =>
    have h1 : kOmegaWStage S m (r + d + 1) ∩ K' r =
        (kOmegaWStage S m (r + d + 1) ∩ K' (r + d)) ∩ K' r := by
      rw [inter_assoc, inter_eq_right.mpr (hK'_mono (Nat.le_add_right r d))]
    rw [show r + (d + 1) = r + d + 1 from rfl, h1,
      kOmegaWStage_coh hS_coh m (r + d) (hmr.trans (Nat.le_add_right r d)),
      ih (Nat.le_add_right r d)]

private lemma kOmegaV_inter {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    (hK'_mono : Monotone K')
    {S : ∀ n, KOmegaStage K' E x n} (hS_coh : ∀ n, KOmegaCoherent (S n) (S (n + 1)))
    {m r : ℕ} (hmr : m ≤ r) :
    kOmegaV S m ∩ K' r = kOmegaVStage S m r := by
  ext y
  simp only [kOmegaV, mem_inter_iff, mem_iUnion]
  constructor
  · rintro ⟨⟨n, hmn, hyn⟩, hyK⟩
    have h1 : y ∈ kOmegaVStage S m (max n r) := by
      rw [← kOmegaVStage_coh_le hK'_mono hS_coh hmn (le_max_left n r)] at hyn
      exact hyn.1
    rw [← kOmegaVStage_coh_le hK'_mono hS_coh hmr (le_max_right n r)]
    exact ⟨h1, hyK⟩
  · intro hy
    exact ⟨⟨r, hmr, hy⟩, kOmegaVStage_sub S m r hy⟩

private lemma kOmegaW_inter {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    (hK'_mono : Monotone K')
    {S : ∀ n, KOmegaStage K' E x n} (hS_coh : ∀ n, KOmegaCoherent (S n) (S (n + 1)))
    {m r : ℕ} (hmr : m ≤ r) :
    kOmegaW S m ∩ K' r = kOmegaWStage S m r := by
  ext y
  simp only [kOmegaW, mem_inter_iff, mem_iUnion]
  constructor
  · rintro ⟨⟨n, hmn, hyn⟩, hyK⟩
    have h1 : y ∈ kOmegaWStage S m (max n r) := by
      rw [← kOmegaWStage_coh_le hK'_mono hS_coh hmn (le_max_left n r)] at hyn
      exact hyn.1
    rw [← kOmegaWStage_coh_le hK'_mono hS_coh hmr (le_max_right n r)]
    exact ⟨h1, hyK⟩
  · intro hy
    exact ⟨⟨r, hmr, hy⟩, kOmegaWStage_sub S m r hy⟩

private lemma kOmegaV_open {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    (hK'_mono : Monotone K')
    (hK'_open : ∀ A : Set X, (∀ n, IsOpen ((Subtype.val : K' n → X) ⁻¹' A)) → IsOpen A)
    {S : ∀ n, KOmegaStage K' E x n} (hS_coh : ∀ n, KOmegaCoherent (S n) (S (n + 1))) (m : ℕ) :
    IsOpen (kOmegaV S m) := by
  have hst : ∀ r, IsOpen ((Subtype.val : K' r → X) ⁻¹' kOmegaVStage S m r) := fun r ↦ by
    simp only [kOmegaVStage, preimage_union, preimage_iUnion]
    exact (S r).A_clopen.isOpen.union
      (isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ (S r).Q_open k)
  apply hK'_open
  intro r
  by_cases hmr : m ≤ r
  · have heq : (Subtype.val : K' r → X) ⁻¹' kOmegaV S m =
        (Subtype.val : K' r → X) ⁻¹' kOmegaVStage S m r := by
      ext z
      change z.val ∈ kOmegaV S m ↔ z.val ∈ kOmegaVStage S m r
      rw [← kOmegaV_inter hK'_mono hS_coh hmr]
      exact ⟨fun h ↦ ⟨h, z.property⟩, fun h ↦ h.1⟩
    rw [heq]
    exact hst r
  · have hrm : r ≤ m := le_of_not_ge hmr
    have heq : (Subtype.val : K' r → X) ⁻¹' kOmegaV S m =
        Set.inclusion (hK'_mono hrm) ⁻¹'
          ((Subtype.val : K' m → X) ⁻¹' kOmegaVStage S m m) := by
      ext z
      change z.val ∈ kOmegaV S m ↔ z.val ∈ kOmegaVStage S m m
      rw [← kOmegaV_inter hK'_mono hS_coh le_rfl]
      exact ⟨fun h ↦ ⟨h, hK'_mono hrm z.property⟩, fun h ↦ h.1⟩
    rw [heq]
    exact (hst m).preimage (continuous_inclusion (hK'_mono hrm))

private lemma kOmegaW_open {X : Type*} [TopologicalSpace X] {K' E : ℕ → Set X} {x : X}
    (hK'_mono : Monotone K')
    (hK'_open : ∀ A : Set X, (∀ n, IsOpen ((Subtype.val : K' n → X) ⁻¹' A)) → IsOpen A)
    {S : ∀ n, KOmegaStage K' E x n} (hS_coh : ∀ n, KOmegaCoherent (S n) (S (n + 1))) (m : ℕ) :
    IsOpen (kOmegaW S m) := by
  have hst : ∀ r, IsOpen ((Subtype.val : K' r → X) ⁻¹' kOmegaWStage S m r) := fun r ↦ by
    simp only [kOmegaWStage, preimage_iUnion]
    exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ (S r).Q_open k
  apply hK'_open
  intro r
  by_cases hmr : m ≤ r
  · have heq : (Subtype.val : K' r → X) ⁻¹' kOmegaW S m =
        (Subtype.val : K' r → X) ⁻¹' kOmegaWStage S m r := by
      ext z
      change z.val ∈ kOmegaW S m ↔ z.val ∈ kOmegaWStage S m r
      rw [← kOmegaW_inter hK'_mono hS_coh hmr]
      exact ⟨fun h ↦ ⟨h, z.property⟩, fun h ↦ h.1⟩
    rw [heq]
    exact hst r
  · have hrm : r ≤ m := le_of_not_ge hmr
    have heq : (Subtype.val : K' r → X) ⁻¹' kOmegaW S m =
        Set.inclusion (hK'_mono hrm) ⁻¹'
          ((Subtype.val : K' m → X) ⁻¹' kOmegaWStage S m m) := by
      ext z
      change z.val ∈ kOmegaW S m ↔ z.val ∈ kOmegaWStage S m m
      rw [← kOmegaW_inter hK'_mono hS_coh le_rfl]
      exact ⟨fun h ↦ ⟨h, hK'_mono hrm z.property⟩, fun h ↦ h.1⟩
    rw [heq]
    exact (hst m).preimage (continuous_inclusion (hK'_mono hrm))

private lemma isOpen_singleton_of_kOmega_stages {X : Type u} [TopologicalSpace X]
    [LocallyConnectedSpace X] {K' E : ℕ → Set X} {D : Set X} {x : X}
    (hK'_mono : Monotone K')
    (hK'_open : ∀ A : Set X, (∀ n, IsOpen ((Subtype.val : K' n → X) ⁻¹' A)) → IsOpen A)
    (hE_sub_K' : ∀ n, E n ⊆ K' n) (hE_union : (⋃ n, E n) = D)
    (hDd : IsTotallyDisconnected Dᶜ)
    {S : ∀ n, KOmegaStage K' E x n} (hS_coh : ∀ n, KOmegaCoherent (S n) (S (n + 1))) :
    IsOpen ({x} : Set X) := by
  have hV_mono : ∀ m r n, m ≤ r → r ≤ n → kOmegaVStage S m r ⊆ kOmegaVStage S m n := by
    intro m r n hmr hrn y hy
    rw [← kOmegaVStage_coh_le hK'_mono hS_coh hmr hrn] at hy
    exact hy.1
  have hW_mono : ∀ m r n, m ≤ r → r ≤ n → kOmegaWStage S m r ⊆ kOmegaWStage S m n := by
    intro m r n hmr hrn y hy
    rw [← kOmegaWStage_coh_le hK'_mono hS_coh hmr hrn] at hy
    exact hy.1
  have hVW_disj : ∀ m, Disjoint (kOmegaV S m) (kOmegaW S m) := by
    intro m
    rw [Set.disjoint_left]
    intro y hyV hyW
    obtain ⟨n1, hm1, hy1⟩ := mem_iUnion₂.mp hyV
    obtain ⟨n2, hm2, hy2⟩ := mem_iUnion₂.mp hyW
    let N := max n1 n2
    have h1 : y ∈ kOmegaVStage S m N := hV_mono m n1 N hm1 (le_max_left n1 n2) hy1
    have h2 : y ∈ kOmegaWStage S m N := hW_mono m n2 N hm2 (le_max_right n1 n2) hy2
    let z : K' N := ⟨y, kOmegaWStage_sub S m N h2⟩
    obtain ⟨j, hjm, hyj⟩ := mem_iUnion₂.mp h2
    rcases h1 with hyA | hyQ
    · exact Set.disjoint_left.mp ((S N).Q_disj_A j)
        (subset_closure (show z ∈ (Subtype.val : K' N → X) ⁻¹' (S N).Q j from hyj)) hyA
    · obtain ⟨k, hmk, hyk⟩ := mem_iUnion₂.mp hyQ
      have hkj : k ≠ j := fun h ↦ by subst h; omega
      exact Set.disjoint_left.mp ((S N).Q_disj_Q k j hkj)
        (subset_closure (show z ∈ (Subtype.val : K' N → X) ⁻¹' (S N).Q k from hyk))
        (subset_closure (show z ∈ (Subtype.val : K' N → X) ⁻¹' (S N).Q j from hyj))
  have hVW_stage_eq : ∀ m n, kOmegaVStage S m n ∪ kOmegaWStage S m n =
      (S n).A ∪ ⋃ k : Fin (n + 1), (S n).Q k := by
    intro m n
    ext y
    simp only [kOmegaVStage, kOmegaWStage, mem_union, mem_iUnion]
    constructor
    · rintro ((hyA | ⟨k, _, hyk⟩) | ⟨k, _, hyk⟩)
      · exact Or.inl hyA
      · exact Or.inr ⟨k, hyk⟩
      · exact Or.inr ⟨k, hyk⟩
    · rintro (hyA | ⟨k, hyk⟩)
      · exact Or.inl (Or.inl hyA)
      · by_cases hkm : k.val ≤ m
        · exact Or.inr ⟨k, hkm, hyk⟩
        · exact Or.inl (Or.inr ⟨k, Nat.lt_of_not_ge hkm, hyk⟩)
  have hVW_union : ∀ m, kOmegaV S m ∪ kOmegaW S m = kOmegaV S 0 ∪ kOmegaW S 0 := by
    intro m
    ext y
    constructor
    · rintro (hyV | hyW)
      · obtain ⟨n, _, hyn⟩ := mem_iUnion₂.mp hyV
        have hmem : y ∈ kOmegaVStage S 0 n ∪ kOmegaWStage S 0 n := by
          rw [hVW_stage_eq 0 n, ← hVW_stage_eq m n]
          exact Or.inl hyn
        rcases hmem with h1 | h2
        · exact Or.inl (mem_iUnion₂.mpr ⟨n, Nat.zero_le n, h1⟩)
        · exact Or.inr (mem_iUnion₂.mpr ⟨n, Nat.zero_le n, h2⟩)
      · obtain ⟨n, _, hyn⟩ := mem_iUnion₂.mp hyW
        have hmem : y ∈ kOmegaVStage S 0 n ∪ kOmegaWStage S 0 n := by
          rw [hVW_stage_eq 0 n, ← hVW_stage_eq m n]
          exact Or.inr hyn
        rcases hmem with h1 | h2
        · exact Or.inl (mem_iUnion₂.mpr ⟨n, Nat.zero_le n, h1⟩)
        · exact Or.inr (mem_iUnion₂.mpr ⟨n, Nat.zero_le n, h2⟩)
    · rintro (hyV | hyW)
      · obtain ⟨n, _, hyn⟩ := mem_iUnion₂.mp hyV
        let N := max n m
        have hyn' : y ∈ kOmegaVStage S 0 N := hV_mono 0 n N (Nat.zero_le n) (le_max_left n m) hyn
        have hmem : y ∈ kOmegaVStage S m N ∪ kOmegaWStage S m N := by
          rw [hVW_stage_eq m N, ← hVW_stage_eq 0 N]
          exact Or.inl hyn'
        rcases hmem with h1 | h2
        · exact Or.inl (mem_iUnion₂.mpr ⟨N, le_max_right n m, h1⟩)
        · exact Or.inr (mem_iUnion₂.mpr ⟨N, le_max_right n m, h2⟩)
      · obtain ⟨n, _, hyn⟩ := mem_iUnion₂.mp hyW
        let N := max n m
        have hyn' : y ∈ kOmegaWStage S 0 N := hW_mono 0 n N (Nat.zero_le n) (le_max_left n m) hyn
        have hmem : y ∈ kOmegaVStage S m N ∪ kOmegaWStage S m N := by
          rw [hVW_stage_eq m N, ← hVW_stage_eq 0 N]
          exact Or.inr hyn'
        rcases hmem with h1 | h2
        · exact Or.inl (mem_iUnion₂.mpr ⟨N, le_max_right n m, h1⟩)
        · exact Or.inr (mem_iUnion₂.mpr ⟨N, le_max_right n m, h2⟩)
  have hV_disj_E : ∀ m, Disjoint (kOmegaV S m) (E m) := by
    intro m
    rw [Set.disjoint_left]
    intro y hyV hyE
    have hyVm : y ∈ kOmegaVStage S m m := by
      rw [← kOmegaV_inter hK'_mono hS_coh le_rfl]
      exact ⟨hyV, hE_sub_K' m hyE⟩
    rcases hyVm with hyA | hyQ
    · exact Set.disjoint_left.mp (S m).A_disj_E hyA hyE
    · obtain ⟨k, hmk, _⟩ := mem_iUnion₂.mp hyQ
      have := k.isLt
      omega
  let U : Set X := kOmegaV S 0 ∪ kOmegaW S 0
  have hU_open : IsOpen U :=
    (kOmegaV_open hK'_mono hK'_open hS_coh 0).union (kOmegaW_open hK'_mono hK'_open hS_coh 0)
  have hxV : ∀ m, x ∈ kOmegaV S m := fun m ↦ mem_iUnion₂.mpr ⟨m, le_rfl, Or.inl (S m).x_mem⟩
  let C : Set X := connectedComponentIn U x
  have hC_open : IsOpen C := hU_open.connectedComponentIn
  have hxC : x ∈ C := mem_connectedComponentIn (Or.inl (hxV 0))
  have hC_pre : IsPreconnected C := isPreconnected_connectedComponentIn
  have hC_sub_V : ∀ m, C ⊆ kOmegaV S m := by
    intro m
    have hCU : C ⊆ kOmegaV S m ∪ kOmegaW S m := by
      rw [hVW_union m]
      exact connectedComponentIn_subset U x
    have hdisj : C ∩ (kOmegaV S m ∩ kOmegaW S m) = ∅ := by
      rw [disjoint_iff_inter_eq_empty.mp (hVW_disj m), inter_empty]
    rcases isPreconnected_iff_subset_of_disjoint.mp hC_pre (kOmegaV S m) (kOmegaW S m)
        (kOmegaV_open hK'_mono hK'_open hS_coh m)
        (kOmegaW_open hK'_mono hK'_open hS_coh m) hCU hdisj with hsubV | hsubW
    · exact hsubV
    · exact (Set.disjoint_left.mp (hVW_disj m) (hxV m) (hsubW hxC)).elim
  have hC_sub_compl : C ⊆ Dᶜ := by
    intro y hyC hyD
    have hy_union : y ∈ ⋃ m, E m := by rwa [hE_union]
    obtain ⟨m, hym⟩ := mem_iUnion.mp hy_union
    exact Set.disjoint_left.mp (hV_disj_E m) (hC_sub_V m hyC) hym
  have hC_subsing : C.Subsingleton := hDd C hC_sub_compl hC_pre
  have hC_eq : C = {x} := subset_antisymm
    (fun _ hy ↦ mem_singleton_iff.mpr (hC_subsing hy hxC))
    (singleton_subset_iff.mpr hxC)
  rwa [← hC_eq]

private lemma isolated_countable_of_locallyConnected_kOmega {X : Type u} [TopologicalSpace X]
    [LocallyConnectedSpace X] [T1Space X] {K : ℕ → Set X}
    (hK_comp : ∀ n, IsCompact (K n)) (hK_univ : (⋃ n, K n) = univ) :
    ({y : X | IsOpen ({y} : Set X)}).Countable := by
  let I : Set X := {y | IsOpen ({y} : Set X)}
  have hI_closed : IsClosed I := by
    rw [← closure_subset_iff_isClosed]
    intro y hy
    by_contra hyI
    have hU_open : IsOpen (connectedComponent y) := isOpen_connectedComponent
    obtain ⟨z, hzU, hzI⟩ := mem_closure_iff.mp hy _ hU_open mem_connectedComponent
    have hclopen : IsClopen ({z} : Set X) := ⟨isClosed_singleton, hzI⟩
    rcases disjoint_or_subset_of_isClopen isPreconnected_connectedComponent hclopen with hd | hsub
    · exact Set.disjoint_left.mp hd hzU rfl
    · have hyz : y = z := mem_singleton_iff.mp (hsub mem_connectedComponent)
      exact hyI (by rw [hyz]; exact hzI)
  have hcov : I = ⋃ n, (I ∩ K n) := by
    rw [← inter_iUnion, hK_univ, inter_univ]
  change I.Countable
  rw [hcov]
  refine countable_iUnion fun n ↦ ?_
  let IK : Set X := I ∩ K n
  have hcomp : IsCompact IK := (hK_comp n).inter_left hI_closed
  have : CompactSpace IK := isCompact_iff_compactSpace.mp hcomp
  have hdisc : IsDiscrete IK := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    intro z hz
    refine ⟨{z}, hz.1, subset_antisymm ?_ (singleton_subset_iff.mpr ⟨rfl, hz⟩)⟩
    rintro _ ⟨hw, _⟩
    exact hw
  have : DiscreteTopology IK := hdisc.to_subtype
  have hfin : (univ : Set IK).Finite := isCompact_univ.finite_of_discrete
  have : Finite IK := finite_univ_iff.mp hfin
  have hcnt : Countable IK := inferInstance
  exact countable_coe_iff.mp hcnt

/-- Every locally connected `k_{ω,3}`-space with a countable dispersion set has countable
spread. -/
theorem countableSpread_of_locallyConnected_kOmega3_countableDispersionSet
    {X : Type u} [TopologicalSpace X]
    [LocallyConnectedSpace X] [hDisp : HasCountableDispersionSet X]
    (hko : CompactTests.KOmega true X) :
    CountableSpread X := by
  by_contra h_nospread
  have : T1Space X := CompactTests.omega_t1 hko
  obtain ⟨D, hDc, hDd⟩ := hDisp.exists_set
  obtain ⟨K, hK_mono, hK_comp, hK_t2, hK_univ, hK_closed⟩ := hko.out
  let I : Set X := {y | IsOpen ({y} : Set X)}
  have hI_countable : I.Countable := isolated_countable_of_locallyConnected_kOmega hK_comp hK_univ
  have : Countable D := hDc.to_subtype
  let M : Set X := ⋃ (n : ℕ) (d : D), connectedComponentIn (K n) d.val
  have h_exists_x : ∃ x : X, x ∉ I ∧ x ∉ D ∧ x ∉ M := by
    by_contra h_all
    apply h_nospread
    refine ⟨fun S hS ↦ ?_⟩
    have hS_cov : S ⊆ I ∪ D ∪ M := by
      intro y _
      by_cases hyI : y ∈ I
      · exact Or.inl (Or.inl hyI)
      · by_cases hyD : y ∈ D
        · exact Or.inl (Or.inr hyD)
        · exact Or.inr (Classical.byContradiction fun hyM ↦ h_all ⟨y, hyI, hyD, hyM⟩)
    have hS_eq : S = (S ∩ I) ∪ (S ∩ D) ∪ (S ∩ M) := by
      ext y
      constructor
      · intro hyS
        rcases hS_cov hyS with (hyI | hyD) | hyM
        · exact Or.inl (Or.inl ⟨hyS, hyI⟩)
        · exact Or.inl (Or.inr ⟨hyS, hyD⟩)
        · exact Or.inr ⟨hyS, hyM⟩
      · rintro ((⟨hyS, _⟩ | ⟨hyS, _⟩) | ⟨hyS, _⟩) <;> exact hyS
    rw [hS_eq]
    refine ((hI_countable.mono inter_subset_right).union
      (hDc.mono inter_subset_right)).union ?_
    have hSM : S ∩ M = ⋃ (n : ℕ) (d : D), (S ∩ connectedComponentIn (K n) d.val) := by
      simp only [M, inter_iUnion]
    rw [hSM]
    refine countable_iUnion fun n ↦ countable_iUnion fun d ↦ ?_
    by_cases hdK : d.val ∈ K n
    · exact discrete_inter_component_countable (hK_comp n) (hK_t2 rfl n) hDc hDd hdK hS
    · rw [connectedComponentIn_eq_empty hdK, inter_empty]
      exact countable_empty
  obtain ⟨x, hxI, hxD, hxM⟩ := h_exists_x
  have hx_univ : x ∈ ⋃ n, K n := by rw [hK_univ]; trivial
  obtain ⟨n0, hxn0⟩ := mem_iUnion.mp hx_univ
  let K' : ℕ → Set X := fun n ↦ K (n0 + n)
  have hK'_mono : Monotone K' := fun _ _ h ↦ hK_mono (Nat.add_le_add_left h n0)
  have hK'_comp : ∀ n, IsCompact (K' n) := fun n ↦ hK_comp (n0 + n)
  have hK'_t2 : ∀ n, T2Space (K' n) := fun n ↦ hK_t2 rfl (n0 + n)
  have hK'_univ : (⋃ n, K' n) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    have hy : y ∈ ⋃ m, K m := by rw [hK_univ]; trivial
    obtain ⟨m, hm⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨m, hK_mono (Nat.le_add_left m n0) hm⟩
  have hK'_closed : ∀ A : Set X,
      (∀ n, IsClosed ((Subtype.val : K' n → X) ⁻¹' A)) → IsClosed A := by
    intro A hA
    apply hK_closed
    intro m
    exact (hA m).preimage (continuous_inclusion (hK_mono (Nat.le_add_left m n0)))
  have hK'_open : ∀ A : Set X, (∀ n, IsOpen ((Subtype.val : K' n → X) ⁻¹' A)) → IsOpen A := by
    intro A hA
    rw [← isClosed_compl_iff]
    apply hK'_closed
    intro n
    rw [preimage_compl, isClosed_compl_iff]
    exact hA n
  have hxK' : ∀ n, x ∈ K' n := fun n ↦ hK_mono (Nat.le_add_right n0 n) hxn0
  have hcc : ∀ n, connectedComponent (⟨x, hxK' n⟩ : K' n) = {⟨x, hxK' n⟩} := by
    intro n
    let xn : K' n := ⟨x, hxK' n⟩
    have himg : (Subtype.val : K' n → X) '' connectedComponent xn =
        connectedComponentIn (K' n) x := (connectedComponentIn_eq_image (hxK' n)).symm
    have hsub_compl : connectedComponentIn (K' n) x ⊆ Dᶜ := by
      intro y hy hyD
      have hx_in : x ∈ connectedComponentIn (K' n) y := by
        rw [← connectedComponentIn_eq hy]
        exact mem_connectedComponentIn (hxK' n)
      exact hxM (mem_iUnion.mpr ⟨n0 + n, mem_iUnion.mpr ⟨⟨y, hyD⟩, hx_in⟩⟩)
    have hss : (connectedComponentIn (K' n) x).Subsingleton :=
      hDd _ hsub_compl isPreconnected_connectedComponentIn
    refine subset_antisymm ?_ (singleton_subset_iff.mpr mem_connectedComponent)
    intro z hz
    have hzv : z.val ∈ connectedComponentIn (K' n) x := by
      rw [← himg]
      exact mem_image_of_mem Subtype.val hz
    exact mem_singleton_iff.mpr (Subtype.ext (hss hzv (mem_connectedComponentIn (hxK' n))))
  obtain ⟨enumD, henumD⟩ := Countable.exists_injective_nat D
  let E : ℕ → Set X := fun n ↦ {y | y ∈ K' n ∧ ∃ hyD : y ∈ D, enumD ⟨y, hyD⟩ ≤ n}
  have hE_sub_K' : ∀ n, E n ⊆ K' n := fun _ _ hy ↦ hy.1
  have hxE : ∀ n, x ∉ E n := fun _ ⟨_, hyD, _⟩ ↦ hxD hyD
  have hE_fin : ∀ n, (E n).Finite := by
    intro n
    have hmemD : ∀ y : E n, y.val ∈ D := fun y ↦ let ⟨h, _⟩ := y.property.2; h
    have hle : ∀ y : E n, enumD ⟨y.val, hmemD y⟩ ≤ n := fun y ↦ let ⟨_, h⟩ := y.property.2; h
    let g : E n → Fin (n + 1) := fun y ↦ ⟨enumD ⟨y.val, hmemD y⟩, Nat.lt_succ_of_le (hle y)⟩
    have hg : Function.Injective g := by
      intro a b hab
      have hval : enumD ⟨a.val, hmemD a⟩ = enumD ⟨b.val, hmemD b⟩ := congrArg Fin.val hab
      exact Subtype.ext (congrArg (Subtype.val : D → X) (henumD hval))
    have : Finite (E n) := Finite.of_injective g hg
    exact Set.toFinite (E n)
  have hE_union : (⋃ n, E n) = D := by
    ext y
    simp only [mem_iUnion, E, mem_ofPred_eq]
    constructor
    · rintro ⟨_, _, hyD, _⟩
      exact hyD
    · intro hyD
      have hy_univ : y ∈ ⋃ m, K' m := by rw [hK'_univ]; trivial
      obtain ⟨m, hm⟩ := mem_iUnion.mp hy_univ
      exact ⟨max m (enumD ⟨y, hyD⟩), hK'_mono (le_max_left _ _) hm, hyD, le_max_right _ _⟩
  let s0 : KOmegaStage K' E x 0 :=
    Classical.choice
      (kOmega_stage0_exists (hK'_comp 0) (hK'_t2 0) (hxK' 0) (hcc 0) (hE_fin 0) (hxE 0))
  have hstep : ∀ n (s : KOmegaStage K' E x n),
      ∃ t : KOmegaStage K' E x (n + 1), KOmegaCoherent s t :=
    kOmega_stage_step hK'_mono hK'_comp hK'_t2 hxK' hcc hE_fin hxE
  choose stepFn hstepCoh using hstep
  let S : ∀ n, KOmegaStage K' E x n := Nat.rec s0 stepFn
  exact hxI (isOpen_singleton_of_kOmega_stages hK'_mono hK'_open hE_sub_K' hE_union hDd
    fun n ↦ hstepCoh n (S n))

/-! ### 7. Regular, locally a Euclidean half-space, abelian homeomorphism group ⇒ discrete -/

private theorem ray_not_isolated (z : Ici (0 : ℝ)) : ¬ IsOpen ({z} : Set (Ici (0 : ℝ))) := by
  have : PreconnectedSpace (Ici (0 : ℝ)) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ici
  intro hz
  have he : ({z} : Set (Ici (0 : ℝ))) = univ :=
    (show IsClopen ({z} : Set (Ici (0 : ℝ))) from ⟨isClosed_singleton, hz⟩).eq_univ
      (singleton_nonempty z)
  let w : Ici (0 : ℝ) :=
    ⟨z.val + 1, Set.mem_Ici.mpr (add_nonneg (Set.mem_Ici.mp z.property) zero_le_one)⟩
  have hwmem : w ∈ ({z} : Set (Ici (0 : ℝ))) := by
    rw [he]
    exact mem_univ w
  exact (lt_add_one z.val).ne' (congrArg Subtype.val (mem_singleton_iff.mp hwmem))

private theorem exists_euclidean_chart_of_half {X : Type*} [TopologicalSpace X] {x : X} {k : ℕ}
    (h : LocalModels.ModelAt true x (k + 1)) :
    ∃ y : X, LocalModels.At y (Fin (k + 1) → ℝ) := by
  obtain ⟨e, he⟩ := show LocalModels.At x ((Fin k → ℝ) × Ici (0 : ℝ)) from h
  obtain ⟨y, hy, hp⟩ : ∃ y ∈ e.target, 0 < y.snd.val := by
    by_contra hn
    let z : Ici (0 : ℝ) := ⟨0, Set.mem_Ici.mpr le_rfl⟩
    have hz : ∀ y ∈ e.target, y.snd = z := fun y hy ↦
      Subtype.ext (le_antisymm (not_lt.mp fun hp ↦ hn ⟨y, hy, hp⟩) y.snd.property)
    have heq : Prod.snd '' e.target = {z} :=
      Subset.antisymm (image_subset_iff.mpr hz)
        (singleton_subset_iff.mpr ⟨_, e.map_source he, hz _ (e.map_source he)⟩)
    have hopen : IsOpen ({z} : Set (Ici (0 : ℝ))) := by
      rw [← heq]
      exact isOpenMap_snd _ e.open_target
    exact ray_not_isolated z hopen
  let a : Ioi (0 : ℝ) := ⟨y.snd.val, hp⟩
  have hi := IsOpenEmbedding.inclusion (Ioi_subset_Ici_self (a := (0 : ℝ)))
    (isOpen_Ioi.preimage continuous_subtypeVal)
  have hr : LocalModels.At y.snd (Fin 1 → ℝ) :=
    ((LocalModels.self a).change
      (Real.expOrderIso.toHomeomorph.symm.trans
        (_root_.Homeomorph.funUnique (Fin 1) ℝ).symm)).push hi
  obtain ⟨g, hg⟩ :=
    ((LocalModels.self y.fst).prod hr).change (Fin.appendHomeomorph k 1)
  refine ⟨e.symm y, e.trans g, ?_⟩
  rw [OpenPartialHomeomorph.trans_source]
  exact ⟨e.map_target hy, by simpa only [mem_preimage, e.right_inv hy] using hg⟩

/-- Every regular space that is locally a Euclidean half-space and has an abelian homeomorphism
group is discrete. -/
theorem discrete_of_regular_locallyEuclideanHalfSpace_abelianHomeoGroup
    {X : Type u} [TopologicalSpace X]
    [RegularSpace X] [AbelianHomeomorphismGroup X]
    (hVar : LocalModels.Variable true X) :
    DiscreteTopology X := by
  have : LocallyMetrizableSpace X := hVar.local_metric_space
  have : LocallyHausdorffSpace X := LocallyMetrizableSpace.locally_hausdorff
  have : T1Space X := LocallyHausdorffSpace.t1
  by_contra hNotDisc
  have hex : ∃ (x₀ : X) (k : ℕ), LocalModels.ModelAt true x₀ (k + 1) := by
    by_contra hnone
    apply hNotDisc
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    obtain ⟨n, hn⟩ := hVar.out x
    cases n with
    | zero =>
      obtain ⟨e, hx⟩ := show LocalModels.At x (Fin 0 → ℝ) from hn
      have hsing : e.source = {x} := by
        ext y
        exact ⟨fun hy ↦ mem_singleton_iff.mpr (e.injOn hy hx (Subsingleton.elim _ _)),
          fun hy ↦ (mem_singleton_iff.mp hy).symm ▸ hx⟩
      rw [← hsing]
      exact e.open_source
    | succ k =>
      exact (hnone ⟨x, k, hn⟩).elim
  obtain ⟨x₀, k, hmodel₀⟩ := hex
  obtain ⟨p, hpAt⟩ := exists_euclidean_chart_of_half hmodel₀
  obtain ⟨e, hp⟩ := hpAt
  let U : Set X := e.source
  have hUo : IsOpen U := e.open_source
  have hpU : p ∈ U := hp
  have : StronglyLocallyHomogeneousSpace (Fin (k + 1) → ℝ) :=
    LocalModels.euclidean_slh (k + 1)
  have hU_slh : StronglyLocallyHomogeneousSpace U :=
    (Homeomorph.stronglyLocallyHomogeneousSpace_iff e.toHomeomorphSourceTarget).mpr
      (HomeoGroups.slh_open e.open_target)
  have hNotIso : ¬ IsOpen ({p} : Set X) := by
    intro hIso
    have hEp : IsOpen ({e p} : Set (Fin (k + 1) → ℝ)) := by
      simpa only [image_singleton] using
        e.isOpen_image_of_subset_source hIso (singleton_subset_iff.mpr hp)
    have hclopen : IsClopen ({e p} : Set (Fin (k + 1) → ℝ)) := ⟨isClosed_singleton, hEp⟩
    have heq : ({e p} : Set (Fin (k + 1) → ℝ)) = univ :=
      hclopen.eq_univ (singleton_nonempty (e p))
    let i0 : Fin (k + 1) := ⟨0, Nat.zero_lt_succ k⟩
    let w : Fin (k + 1) → ℝ := fun _ ↦ e p i0 + 1
    have hw : w ∈ ({e p} : Set (Fin (k + 1) → ℝ)) := by
      rw [heq]
      exact mem_univ w
    have hweq : w = e p := mem_singleton_iff.mp hw
    exact (lt_add_one (e p i0)).ne' (congrFun hweq i0)
  obtain ⟨K, hKp, hKcl, hKU⟩ := exists_mem_nhds_isClosed_subset (hUo.mem_nhds hpU)
  let pU : U := ⟨p, hpU⟩
  obtain ⟨V₁, hV₁o, hpV₁, hV₁sub, hV₁move⟩ :=
    hU_slh.out pU (Subtype.val ⁻¹' interior K)
      (isOpen_interior.preimage continuous_subtypeVal)
      (mem_interior_iff_mem_nhds.mpr hKp)
  have hV₁_img_open : IsOpen (Subtype.val '' V₁) :=
    hUo.isOpenEmbedding_subtypeVal.isOpenMap V₁ hV₁o
  have hex_c : ∃ cU ∈ V₁, cU ≠ pU := by
    by_contra hall
    apply hNotIso
    have heq : Subtype.val '' V₁ = {p} := by
      ext z
      constructor
      · rintro ⟨a, haV₁, rfl⟩
        apply mem_singleton_iff.mpr
        by_contra hne
        exact hall ⟨a, haV₁, fun h ↦ hne (congrArg Subtype.val h)⟩
      · intro hz
        rw [mem_singleton_iff.mp hz]
        exact ⟨pU, hpV₁, rfl⟩
    rw [← heq]
    exact hV₁_img_open
  obtain ⟨cU, hcV₁, hcp⟩ := hex_c
  have hW₂o : IsOpen (Subtype.val ⁻¹' (interior K \ {cU.val}) : Set U) :=
    (isOpen_interior.sdiff isClosed_singleton).preimage continuous_subtypeVal
  have hpW₂ : pU ∈ (Subtype.val ⁻¹' (interior K \ {cU.val}) : Set U) :=
    ⟨mem_interior_iff_mem_nhds.mpr hKp, fun h ↦ hcp (Subtype.ext (mem_singleton_iff.mp h).symm)⟩
  obtain ⟨V₂, hV₂o, hpV₂, hV₂sub, hV₂move⟩ :=
    hU_slh.out pU (Subtype.val ⁻¹' (interior K \ {cU.val})) hW₂o hpW₂
  have hc_not_V₂ : cU ∉ V₂ := fun hcV₂ ↦ (hV₂sub hcV₂).2 (mem_singleton cU.val)
  have hV₂_img_open : IsOpen (Subtype.val '' V₂) :=
    hUo.isOpenEmbedding_subtypeVal.isOpenMap V₂ hV₂o
  have hex_b : ∃ bU ∈ V₂, bU ≠ pU := by
    by_contra hall
    apply hNotIso
    have heq : Subtype.val '' V₂ = {p} := by
      ext z
      constructor
      · rintro ⟨a, haV₂, rfl⟩
        apply mem_singleton_iff.mpr
        by_contra hne
        exact hall ⟨a, haV₂, fun h ↦ hne (congrArg Subtype.val h)⟩
      · intro hz
        rw [mem_singleton_iff.mp hz]
        exact ⟨pU, hpV₂, rfl⟩
    rw [← heq]
    exact hV₂_img_open
  obtain ⟨bU, hbV₂, hbp⟩ := hex_b
  obtain ⟨fU, hfU_move, hfU_fix⟩ := hV₂move pU hpV₂ bU hbV₂
  obtain ⟨gU, hgU_move, hgU_fix⟩ := hV₁move pU hpV₁ cU hcV₁
  have hfU_K : ∀ x : U, (x : X) ∉ K → fU x = x := fun x hx ↦
    hfU_fix x fun hxV₂ ↦ hx (interior_subset (hV₂sub hxV₂).1)
  have hgU_K : ∀ x : U, (x : X) ∉ K → gU x = x := fun x hx ↦
    hgU_fix x fun hxV₁ ↦ hx (interior_subset (hV₁sub hxV₁))
  let f : X ≃ₜ X := BrownMonotone.extendHomeomorph hUo hKcl hKU fU hfU_K
  let g : X ≃ₜ X := BrownMonotone.extendHomeomorph hUo hKcl hKU gU hgU_K
  have hfp : f p = bU.val :=
    (BrownMonotone.extendHomeomorph_apply_mem hUo hKcl hKU fU hfU_K pU).trans
      (congrArg Subtype.val hfU_move)
  have hgp : g p = cU.val :=
    (BrownMonotone.extendHomeomorph_apply_mem hUo hKcl hKU gU hgU_K pU).trans
      (congrArg Subtype.val hgU_move)
  have hfc : f cU.val = cU.val :=
    (BrownMonotone.extendHomeomorph_apply_mem hUo hKcl hKU fU hfU_K cU).trans
      (congrArg Subtype.val (hfU_fix cU hc_not_V₂))
  have hcomm : g (f p) = f (g p) :=
    congrArg (fun k : X ≃ₜ X ↦ k p) (AbelianHomeomorphismGroup.out f g)
  rw [hfp, hgp, hfc] at hcomm
  exact hbp (Subtype.ext (g.injective (hcomm.trans hgp.symm)))

/-! ### 8. Normal, locally `n`-Euclidean half-space, countable homeomorphism group ⇒ discrete -/

private theorem exists_open_ball_of_halfSpace_chart {X : Type*} [TopologicalSpace X] {k : ℕ}
    {x₀ : X} (e₀ : OpenPartialHomeomorph X ((Fin k → ℝ) × Ici (0 : ℝ))) (hx₀ : x₀ ∈ e₀.source) :
    ∃ U : Set X, IsOpen U ∧ Nonempty (Metric.ball (0 : Fin (k + 1) → ℝ) 1 ≃ₜ U) := by
  have hy₀ : e₀ x₀ ∈ e₀.target := e₀.map_source hx₀
  obtain ⟨r₀, hr₀, hball₀⟩ := Metric.isOpen_iff.mp e₀.open_target (e₀ x₀) hy₀
  have hr₀_nonneg : (0 : ℝ) ≤ (e₀ x₀).snd.val := (e₀ x₀).snd.property
  let q₀ : (Fin k → ℝ) × Ici (0 : ℝ) :=
    ((e₀ x₀).fst, ⟨(e₀ x₀).snd.val + r₀ / 2, Set.mem_Ici.mpr (by linarith)⟩)
  have hq₀_tgt : q₀ ∈ e₀.target := by
    refine hball₀ ?_
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    refine ⟨?_, ?_⟩
    · change dist (e₀ x₀).fst (e₀ x₀).fst < r₀
      rw [dist_self]
      exact hr₀
    · change |(e₀ x₀).snd.val + r₀ / 2 - (e₀ x₀).snd.val| < r₀
      have hsub : (e₀ x₀).snd.val + r₀ / 2 - (e₀ x₀).snd.val = r₀ / 2 := by ring
      rw [hsub, abs_of_pos (half_pos hr₀)]
      linarith
  let ψ : OpenPartialHomeomorph ((Fin k → ℝ) × Ici (0 : ℝ)) ((Fin k → ℝ) × ℝ) :=
    { toFun := fun q ↦ (q.fst, q.snd.val)
      invFun := fun p ↦ (p.fst, ⟨max 0 p.snd, Set.mem_Ici.mpr (le_max_left (0 : ℝ) p.snd)⟩)
      source := {q | 0 < q.snd.val}
      target := {p | 0 < p.snd}
      map_source' := fun _ hq ↦ hq
      map_target' := fun p hp ↦ by
        have hpos : (0 : ℝ) < p.snd := hp
        change (0 : ℝ) < max 0 p.snd
        rw [max_eq_right hpos.le]
        exact hpos
      left_inv' := fun q hq ↦ by
        apply Prod.ext
        · rfl
        · apply Subtype.ext; exact max_eq_right hq.le
      right_inv' := fun p hp ↦ by
        apply Prod.ext
        · rfl
        · exact max_eq_right hp.le
      open_source := isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)
      open_target := isOpen_lt continuous_const continuous_snd
      continuousOn_toFun :=
        (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)).continuousOn
      continuousOn_invFun :=
        (continuous_fst.prodMk ((continuous_const.max continuous_snd).subtype_mk
          (fun p ↦ Set.mem_Ici.mpr (le_max_left (0 : ℝ) p.snd)))).continuousOn }
  let φ₀ : OpenPartialHomeomorph X ((Fin k → ℝ) × ℝ) := e₀.trans ψ
  let eFin : (Fin (k + 1) → ℝ) ≃ₜ ((Fin k → ℝ) × ℝ) :=
    { toFun := fun f ↦ (fun i ↦ f i.castSucc, f (Fin.last k))
      invFun := fun p ↦ Fin.snoc (α := fun _ ↦ ℝ) p.fst p.snd
      left_inv := fun f ↦ by
        ext i
        cases i using Fin.lastCases with
        | last => exact Fin.snoc_last (α := fun _ ↦ ℝ) (f (Fin.last k)) (fun i ↦ f i.castSucc)
        | cast j =>
          exact Fin.snoc_castSucc (α := fun _ ↦ ℝ) (f (Fin.last k)) (fun i ↦ f i.castSucc) j
      right_inv := fun ⟨g, t⟩ ↦ by
        apply Prod.ext
        · ext j; exact Fin.snoc_castSucc (α := fun _ ↦ ℝ) t g j
        · exact Fin.snoc_last (α := fun _ ↦ ℝ) t g
      continuous_toFun := (continuous_pi fun _ ↦ continuous_apply _).prodMk (continuous_apply _)
      continuous_invFun := continuous_pi fun i ↦
        Fin.lastCases (by simpa only [Fin.snoc_last] using continuous_snd) (fun j ↦ by
          change Continuous fun p : (Fin k → ℝ) × ℝ ↦
            Fin.snoc (α := fun _ ↦ ℝ) p.fst p.snd j.castSucc
          have hfn : (fun p : (Fin k → ℝ) × ℝ ↦
              Fin.snoc (α := fun _ ↦ ℝ) p.fst p.snd j.castSucc) = fun p ↦ p.fst j := by
            funext p
            exact Fin.snoc_castSucc _ _ _
          rw [hfn]
          exact (continuous_apply j).comp continuous_fst) i }
  let φ₁ : OpenPartialHomeomorph X (Fin (k + 1) → ℝ) := φ₀.transHomeomorph eFin.symm
  let x₁ : X := e₀.symm q₀
  have hx₁_e₀ : x₁ ∈ e₀.source := e₀.map_target hq₀_tgt
  have he₀x₁ : e₀ x₁ = q₀ := e₀.right_inv hq₀_tgt
  have hx₁_φ₁ : x₁ ∈ φ₁.source := by
    change x₁ ∈ e₀.source ∩ e₀ ⁻¹' {q | 0 < q.snd.val}
    refine ⟨hx₁_e₀, ?_⟩
    rw [mem_preimage, he₀x₁]
    change (0 : ℝ) < (e₀ x₀).snd.val + r₀ / 2
    linarith
  let t₀ : Fin (k + 1) → ℝ := φ₁ x₁
  have ht₀ : t₀ ∈ φ₁.target := φ₁.map_source hx₁_φ₁
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp φ₁.open_target t₀ ht₀
  let aff : (Fin (k + 1) → ℝ) ≃ₜ (Fin (k + 1) → ℝ) :=
    { toFun := fun t ↦ δ⁻¹ • (t - t₀)
      invFun := fun s ↦ δ • s + t₀
      left_inv := fun t ↦ by
        ext i
        change δ * (δ⁻¹ * (t i - t₀ i)) + t₀ i = t i
        rw [← mul_assoc, mul_inv_cancel₀ hδ.ne', one_mul, sub_add_cancel]
      right_inv := fun s ↦ by
        ext i
        change δ⁻¹ * (δ * s i + t₀ i - t₀ i) = s i
        rw [add_sub_cancel_right, ← mul_assoc, inv_mul_cancel₀ hδ.ne', one_mul]
      continuous_toFun := (continuous_id.sub continuous_const).const_smul δ⁻¹
      continuous_invFun := (continuous_id.const_smul δ).add continuous_const }
  let φ : OpenPartialHomeomorph X (Fin (k + 1) → ℝ) := φ₁.transHomeomorph aff
  have hB_sub : Metric.ball (0 : Fin (k + 1) → ℝ) 1 ⊆ φ.target := by
    intro s hs
    change δ • s + t₀ ∈ φ₁.target
    apply hball
    rw [Metric.mem_ball, dist_eq_norm]
    rw [Metric.mem_ball, dist_zero_right] at hs
    rw [add_sub_cancel_right, norm_smul, Real.norm_of_nonneg hδ.le]
    exact (mul_lt_iff_lt_one_right hδ).mpr hs
  let U : Set X := φ.symm '' Metric.ball (0 : Fin (k + 1) → ℝ) 1
  exact ⟨U, φ.isOpen_image_symm_of_subset_target Metric.isOpen_ball hB_sub,
    ⟨φ.symm.homeomorphOfImageSubsetSource hB_sub rfl⟩⟩

private theorem not_countableHomeo_of_open_ball {X : Type u} [TopologicalSpace X] [T2Space X]
    {k : ℕ} {U : Set X} (hUo : IsOpen U) (e : Metric.ball (0 : Fin (k + 1) → ℝ) 1 ≃ₜ U) :
    ¬ CountableHomeomorphismGroup X := by
  intro hCount
  have : Countable (X ≃ₜ X) := hCount.out
  let val (s : ℝ) : ℝ := (1 / 8 : ℝ) + (1 / 16 : ℝ) * (s / (1 + |s|))
  have hden (s : ℝ) : 0 < 1 + |s| := by linarith [abs_nonneg s]
  have hfrac_le (s : ℝ) : |s / (1 + |s|)| ≤ 1 := by
    rw [abs_div, abs_of_pos (hden s)]
    exact (div_le_one (hden s)).mpr (by linarith [abs_nonneg s])
  have hval_pos (s : ℝ) : 0 < val s := by
    have hbounds := abs_le.mp (hfrac_le s)
    dsimp only [val]
    linarith [hbounds.1]
  have hval_le (s : ℝ) : val s ≤ 1 / 4 := by
    have hbounds := abs_le.mp (hfrac_le s)
    dsimp only [val]
    linarith [hbounds.2]
  let a (s : ℝ) : Fin (k + 1) → ℝ := fun _ ↦ val s
  have ha_norm (s : ℝ) : ‖a s‖ ≤ (1 / 2 : ℝ) / 2 := by
    rw [pi_norm_le_iff_of_nonneg (by norm_num)]
    intro _
    change ‖val s‖ ≤ (1 / 2 : ℝ) / 2
    rw [Real.norm_of_nonneg (hval_pos s).le]
    linarith [hval_le s]
  let ψ (s : ℝ) : (Fin (k + 1) → ℝ) ≃ₜ (Fin (k + 1) → ℝ) :=
    CWComplexes.euclideanBallShift (a s) (r := 1 / 2) (by norm_num) (ha_norm s)
  let H (s : ℝ) : X ≃ₜ X :=
    CWComplexes.extendBallHomeo hUo e (ψ s) (r := 1 / 2) (by norm_num)
      (fun _ hv ↦ CWComplexes.euclideanBallShift_eq_self (a s) (by norm_num) (ha_norm s) hv)
  have hInj : Function.Injective H := by
    intro s₁ s₂ hEq
    let p₀ : Metric.ball (0 : Fin (k + 1) → ℝ) 1 := ⟨0, Metric.mem_ball_self zero_lt_one⟩
    have hHp : H s₁ (e p₀).val = H s₂ (e p₀).val :=
      congrArg (fun f : X ≃ₜ X ↦ f (e p₀).val) hEq
    have hmem (s : ℝ) : a s ∈ Metric.ball (0 : Fin (k + 1) → ℝ) 1 := by
      rw [Metric.mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
      intro _
      change ‖val s‖ < 1
      rw [Real.norm_of_nonneg (hval_pos s).le]
      linarith [hval_le s]
    have hψ0 (s : ℝ) : ψ s p₀.val = a s :=
      CWComplexes.euclideanBallShift_zero (a s) (by norm_num) (ha_norm s)
    have hHval (s : ℝ) : H s (e p₀).val = (e ⟨a s, hmem s⟩).val := by
      have h1 := CWComplexes.extendBallHomeo_apply_of_mem hUo e (ψ s)
        (r := 1 / 2) (by norm_num)
        (fun _ hv ↦ CWComplexes.euclideanBallShift_eq_self (a s) (by norm_num) (ha_norm s) hv)
        p₀ (by rw [hψ0 s]; exact hmem s)
      dsimp only [H]
      rw [h1]
      exact congrArg Subtype.val (congrArg e (Subtype.ext (hψ0 s)))
    rw [hHval s₁, hHval s₂] at hHp
    have ha_eq : a s₁ = a s₂ := congrArg Subtype.val (e.injective (Subtype.ext hHp))
    have hval_eq : val s₁ = val s₂ := congrFun ha_eq 0
    have hfrac_eq : s₁ / (1 + |s₁|) = s₂ / (1 + |s₂|) := by
      dsimp only [val] at hval_eq
      linarith
    have hcross : s₁ * (1 + |s₂|) = s₂ * (1 + |s₁|) :=
      (div_eq_div_iff (hden s₁).ne' (hden s₂).ne').mp hfrac_eq
    rcases le_or_gt 0 s₁ with h₁ | h₁ <;> rcases le_or_gt 0 s₂ with h₂ | h₂
    · rw [abs_of_nonneg h₁, abs_of_nonneg h₂] at hcross
      have : s₁ - s₂ = s₁ * (1 + s₂) - s₂ * (1 + s₁) := by ring
      linarith
    · rw [abs_of_nonneg h₁, abs_of_neg h₂] at hcross
      have hprod : s₁ * s₂ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h₁ h₂.le
      have : s₁ * (1 + -s₂) - s₂ * (1 + s₁) = s₁ - s₂ - 2 * (s₁ * s₂) := by ring
      linarith
    · rw [abs_of_neg h₁, abs_of_nonneg h₂] at hcross
      have hprod : s₁ * s₂ ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h₁.le h₂
      have : s₁ * (1 + s₂) - s₂ * (1 + -s₁) = s₁ - s₂ + 2 * (s₁ * s₂) := by ring
      linarith
    · rw [abs_of_neg h₁, abs_of_neg h₂] at hcross
      have : s₁ - s₂ = s₁ * (1 + -s₂) - s₂ * (1 + -s₁) := by ring
      linarith
  exact Cardinal.not_countable_real (Set.countable_univ_iff.mpr hInj.countable)

/-- Every normal space that is locally an `n`-dimensional Euclidean half-space and has a
countable homeomorphism group is discrete. -/
theorem discrete_of_normal_locallyNEuclideanHalfSpace_countableHomeoGroup
    {X : Type u} [TopologicalSpace X]
    [NormalSpace X] [hCount : CountableHomeomorphismGroup X]
    (hFixed : LocalModels.Fixed true X) :
    DiscreteTopology X := by
  obtain ⟨n, hn⟩ := hFixed.out
  cases n with
  | zero =>
    exact discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
      obtain ⟨e, hxe⟩ := show LocalModels.At x (Fin 0 → ℝ) from hn x
      have hsing : e.source = {x} := by
        ext y
        constructor
        · intro hy
          exact mem_singleton_iff.mpr (e.injOn hy hxe (Subsingleton.elim _ _))
        · intro hy
          rw [mem_singleton_iff] at hy
          rw [hy]
          exact hxe
      exact hsing ▸ e.open_source
  | succ k =>
    rcases isEmpty_or_nonempty X with _ | hne
    · exact discreteTopology_iff_isOpen_singleton.mpr fun x ↦ isEmptyElim x
    · obtain ⟨x₀⟩ := hne
      have : LocallyMetrizableSpace X := hFixed.variable.local_metric_space
      have : LocallyHausdorffSpace X := LocallyMetrizableSpace.locally_hausdorff
      have : T1Space X := LocallyHausdorffSpace.t1
      have : RegularSpace X := regularSpace_of_t1Space_of_normalSpace
      have : T25Space X := t25Space_of_t0Space_of_regularSpace
      have : T2Space X := inferInstance
      obtain ⟨e₀, hx₀⟩ := show LocalModels.At x₀ ((Fin k → ℝ) × Ici (0 : ℝ)) from hn x₀
      obtain ⟨U, hUo, ⟨e⟩⟩ := exists_open_ball_of_halfSpace_chart e₀ hx₀
      exact (not_countableHomeo_of_open_ball hUo e hCount).elim

end TopologyByExample
