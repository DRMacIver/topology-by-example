/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.Spaces.WeakHilbert
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.FiniteSupportOrdinalPower
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.CompactComplement
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Spaces.DeletedDieudonnePlank
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.ClosedRetracts

/-!
# Compact tests for closed sets and the diagonal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample.CompactTests

universe u

/-- All compact Hausdorff subspaces together detect closedness. -/
class KThree (X : Type*) [TopologicalSpace X] : Prop where
  /-- Closedness is determined by the compact Hausdorff subspaces. -/
  out : ∀ A : Set X, (∀ K : Set X, IsCompact K → T2Space K →
    IsClosed ((Subtype.val : K → X) ⁻¹' A)) → IsClosed A

/-- Every compact subspace is Hausdorff. -/
class KOneHausdorff (X : Type*) [TopologicalSpace X] : Prop where
  /-- Hausdorffness on each test space. -/
  out : ∀ K : Set X, IsCompact K → T2Space K

/-- Coincidence sets on compact Hausdorff domains are closed. -/
class KTwoHausdorff (X : Type u) [TopologicalSpace X] : Prop where
  /-- Test a pair of maps. -/
  out : ∀ (K : Type u) [TopologicalSpace K] [CompactSpace K] [T2Space K],
    ∀ f g : K → X, Continuous f → Continuous g → IsClosed {x | f x = g x}

/-- A countable cofinal family of compact sets. -/
class Hemicompact (X : Type*) [TopologicalSpace X] : Prop where
  /-- Each compact set is contained in one member. -/
  out : ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ ∀ A, IsCompact A → ∃ n, A ⊆ K n

/-- An increasing compact cover detecting closedness. The flag requires Hausdorff stages. -/
class KOmega (haus : Bool) (X : Type*) [TopologicalSpace X] : Prop where
  /-- A witnessing sequence of compacta. -/
  out : ∃ K : ℕ → Set X, Monotone K ∧ (∀ n, IsCompact (K n)) ∧
    (haus = true → ∀ n, T2Space (K n)) ∧ (⋃ n, K n) = univ ∧
    ∀ A : Set X, (∀ n, IsClosed ((Subtype.val : K n → X) ⁻¹' A)) → IsClosed A

variable {X : Type u} {Y : Type*} [τ : TopologicalSpace X] [TopologicalSpace Y] {b : Bool}

private theorem coherent_map (e : X ≃ₜ Y) [CompactlyCoherentSpace X] :
    CompactlyCoherentSpace Y := by
  apply CompactlyCoherentSpace.of_isClosed
  intro A h
  apply e.isClosed_preimage.mp
  apply (CompactlyCoherentSpace.isClosed_iff _).mpr
  intro K hk
  exact (h _ (hk.image e.continuous)).preimage (e.image K).continuous

/-- Compact coherence is invariant under homeomorphism. -/
theorem coherent_iff (e : X ≃ₜ Y) : CompactlyCoherentSpace X ↔ CompactlyCoherentSpace Y :=
  ⟨fun _ ↦ coherent_map e, fun _ ↦ coherent_map e.symm⟩

private theorem three_map (e : X ≃ₜ Y) [h : KThree X] : KThree Y := by
  constructor
  intro A ha
  apply e.isClosed_preimage.mp
  apply h.out
  intro K hk _
  exact (ha _ (hk.image e.continuous) (e.image K).t2Space).preimage (e.image K).continuous

/-- The compact Hausdorff subspace test is invariant under homeomorphism. -/
theorem three_iff (e : X ≃ₜ Y) : KThree X ↔ KThree Y :=
  ⟨fun _ ↦ three_map e, fun _ ↦ three_map e.symm⟩

private theorem k1h_map (e : X ≃ₜ Y) [h : KOneHausdorff Y] : KOneHausdorff X :=
  ⟨fun K hk ↦ by
    have := h.out _ (hk.image e.continuous)
    exact (e.image K).symm.t2Space⟩

/-- Compact Hausdorffness of compact subspaces is invariant under homeomorphism. -/
theorem k1h_iff (e : X ≃ₜ Y) : KOneHausdorff X ↔ KOneHausdorff Y :=
  ⟨fun _ ↦ k1h_map e.symm, fun _ ↦ k1h_map e⟩

private theorem k2h_map (e : X ≃ₜ Y) [h : KTwoHausdorff Y] : KTwoHausdorff X := by
  constructor
  intro K _ _ _ f g hf hg
  have hc : IsClosed ((fun x ↦ (e (f x), e (g x))) ⁻¹' diagonal Y) :=
    isClosed_preimage_of_compact_tests (s := diagonal Y) (fun A _ _ _ k hk ↦
      h.out A _ _ hk.fst hk.snd) ((e.continuous.comp hf).prodMk (e.continuous.comp hg))
  simpa only [diagonal, preimage_ofPred_eq, e.injective.eq_iff] using hc

/-- The coincidence set test is invariant under homeomorphism. -/
theorem k2h_iff (e : X ≃ₜ Y) : KTwoHausdorff X ↔ KTwoHausdorff Y :=
  ⟨fun _ ↦ k2h_map e.symm, fun _ ↦ k2h_map e⟩

private theorem hemi_map (e : X ≃ₜ Y) [h : Hemicompact X] : Hemicompact Y := by
  obtain ⟨K, hk, hco⟩ := h.out
  constructor
  refine ⟨fun n ↦ e '' K n, fun n ↦ (hk n).image e.continuous, ?_⟩
  intro A ha
  obtain ⟨n, hn⟩ := hco _ (e.isCompact_preimage.mpr ha)
  exact ⟨n, fun y hy ↦ ⟨e.symm y, hn (by simpa), e.apply_symm_apply _⟩⟩

/-- Hemicompactness is invariant under homeomorphism. -/
theorem hemi_iff (e : X ≃ₜ Y) : Hemicompact X ↔ Hemicompact Y :=
  ⟨fun _ ↦ hemi_map e, fun _ ↦ hemi_map e.symm⟩

private theorem omega_map (e : X ≃ₜ Y) [h : KOmega b X] : KOmega b Y := by
  obtain ⟨K, hm, hk, ht, hu, ha⟩ := h.out
  constructor
  refine ⟨fun n ↦ e '' K n, fun _ _ h ↦ image_mono (hm h), fun n ↦ (hk n).image e.continuous,
    fun hb n ↦ by have := ht hb n; exact (e.image _).t2Space, ?_, ?_⟩
  · rw [← image_iUnion, hu, image_univ_of_surjective e.surjective]
  · intro A hA
    exact e.isClosed_preimage.mp (ha _ fun n ↦ (hA n).preimage (e.image (K n)).continuous)

/-- Transport the compact stages along a homeomorphism. -/
theorem omega_iff (e : X ≃ₜ Y) : KOmega b X ↔ KOmega b Y :=
  ⟨fun _ ↦ omega_map e, fun _ ↦ omega_map e.symm⟩

/-- Subspace inclusions are particular continuous maps. -/
theorem three_two [h : KThree X] : CompactlyGeneratedSpace X := by
  apply compactlyGeneratedSpace_of_isClosed
  intro A ha
  apply h.out
  intro K hk _
  have := isCompact_iff_compactSpace.mp hk
  exact ha K _ continuous_subtypeVal

/-- Compact images are compact. -/
theorem two_one [CompactlyGeneratedSpace X] : CompactlyCoherentSpace X := inferInstance

/-- If all compact subspaces are Hausdorff the two subspace tests agree. -/
theorem one_three [CompactlyCoherentSpace X] [h : KOneHausdorff X] : KThree X :=
  ⟨fun A ha ↦ (CompactlyCoherentSpace.isClosed_iff A).mpr fun K hk ↦ ha K hk (h.out K hk)⟩

/-- Hausdorffness restricts to each compact subset. -/
theorem t2_k1h [T2Space X] : KOneHausdorff X := ⟨fun _ _ ↦ inferInstance⟩

/-- Two maps out of a compact space take their values in a common compactum. -/
theorem k1h_k2h [h : KOneHausdorff X] : KTwoHausdorff X := by
  constructor
  intro K _ _ _ f g hf hg
  let A := range f ∪ range g
  have := h.out A ((isCompact_range hf).union (isCompact_range hg))
  have hf' : Continuous (fun x ↦ (⟨f x, .inl (mem_range_self x)⟩ : A)) := hf.subtype_mk _
  have hg' : Continuous (fun x ↦ (⟨g x, .inr (mem_range_self x)⟩ : A)) := hg.subtype_mk _
  convert isClosed_eq hf' hg' using 1
  ext z
  exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩

/-- Adjoining one point preserves compactness, so a compact subset can be separated
from any exterior point inside a Hausdorff compact subspace. -/
theorem k1h_kc [h : KOneHausdorff X] : KCSpace X := by
  constructor
  intro A ha
  apply isClosed_of_closure_subset
  intro x hx
  let K := insert x A
  have := h.out K (ha.insert x)
  let f : A → K := Set.inclusion (subset_insert x A)
  have := isCompact_iff_compactSpace.mp ha
  have hc : IsClosed (range f) := (isCompact_range (continuous_inclusion _)).isClosed
  obtain ⟨C,hC,he⟩ := isClosed_induced_iff.mp hc
  have hs : A ⊆ C := by
    intro y hy
    have hmem : f ⟨y,hy⟩ ∈ Subtype.val ⁻¹' C := he.symm ▸ mem_range_self _
    exact hmem
  have hx' : (⟨x,mem_insert _ _⟩ : K) ∈ Subtype.val ⁻¹' C := hC.closure_subset_iff.mpr hs hx
  rw [he] at hx'
  obtain ⟨y,hy⟩ := hx'
  exact (show y.val = x from congrArg Subtype.val hy) ▸ y.property

/-- Forget the Hausdorff assumption on the testing sequence. -/
theorem omega_weaken (h : KOmega true X) : KOmega false X := by
  obtain ⟨K, hm, hk, _, hu, ha⟩ := h.out
  exact ⟨K, hm, hk, by simp, hu, ha⟩

/-- Hausdorff stages test closedness on compact Hausdorff subspaces. -/
theorem omega_three (h : KOmega true X) : KThree X := by
  obtain ⟨K, _, hk, ht, _, ha⟩ := h.out
  exact ⟨fun A hA ↦ ha A (fun n ↦ hA _ (hk n) (ht rfl n))⟩

/-- A compact testing sequence implies compact coherence. -/
theorem omega_one (h : KOmega false X) : CompactlyCoherentSpace X := by
  obtain ⟨K, _, hk, _, _, ha⟩ := h.out
  exact .of_isClosed fun A hA ↦ ha A (fun n ↦ hA _ (hk n))

/-- In a k₁-Hausdorff space every compact stage is Hausdorff. -/
theorem omega_strong (h : KOmega false X) [ht : KOneHausdorff X] : KOmega true X := by
  obtain ⟨K, hm, hk, _, hu, ha⟩ := h.out
  exact ⟨K, hm, hk, fun _ n ↦ ht.out _ (hk n), hu, ha⟩

/-- A compact space admits the constant testing sequence. -/
theorem compact_omega [CompactSpace X] : KOmega false X := by
  constructor
  refine ⟨fun _ : ℕ ↦ (univ : Set X), monotone_const, fun _ ↦ isCompact_univ, by simp,
    eq_univ_of_forall (fun x ↦ mem_iUnion.mpr ⟨0, mem_univ x⟩), fun _ h ↦ ?_⟩
  exact (Homeomorph.Set.univ X).isClosed_preimage.mp (h 0)

/-- A weakly locally compact σ-compact space has a cofinal compact exhaustion. -/
theorem weak_sigma_hemi [WeaklyLocallyCompactSpace X] [SigmaCompactSpace X] : Hemicompact X :=
  ⟨CompactExhaustion.choice X, (CompactExhaustion.choice X).isCompact,
    fun _ h ↦ (CompactExhaustion.choice X).exists_superset_of_isCompact h⟩

/-- The cofinal compacta cover since each singleton is compact. -/
theorem hemi_sigma [h : Hemicompact X] : SigmaCompactSpace X := by
  obtain ⟨K, hk, hc⟩ := h.out
  refine ⟨K, hk, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc _ (isCompact_singleton (x := x))
  exact mem_iUnion.mpr ⟨n, hn (mem_singleton _)⟩

/-- Make a compact cover increasing by taking finite unions. -/
theorem omega_of_cover {K : ℕ → Set X} (hk : ∀ n, IsCompact (K n)) (hu : ⋃ n, K n = univ)
    (ha : ∀ A : Set X, (∀ n, IsClosed ((Subtype.val : K n → X) ⁻¹' A)) → IsClosed A) :
    KOmega false X := by
  let F (n : ℕ) := ⋃ i ∈ Iic n, K i
  have hsub (n : ℕ) : K n ⊆ F n := fun _ hz ↦ mem_iUnion₂.mpr ⟨n, mem_Iic.mpr le_rfl, hz⟩
  constructor
  refine ⟨F, fun _ _ h ↦ biUnion_subset_biUnion_left (Iic_subset_Iic.mpr h),
    fun n ↦ (finite_Iic n).isCompact_biUnion fun i _ ↦ hk i, by simp,
    eq_univ_of_subset (iUnion_mono hsub) hu, fun A h ↦ ha A fun n ↦ ?_⟩
  exact (h n).preimage (continuous_inclusion (hsub n))

/-- Cofinality makes the countably many compact tests sufficient. -/
theorem one_hemi_omega [CompactlyCoherentSpace X] [h : Hemicompact X] : KOmega false X := by
  obtain ⟨K, hk, hc⟩ := h.out
  have hu : (⋃ n, K n) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn⟩ := hc _ (isCompact_singleton (x := x))
    exact mem_iUnion.mpr ⟨n, hn (mem_singleton _)⟩
  apply omega_of_cover hk hu
  intro A ha
  apply (CompactlyCoherentSpace.isClosed_iff _).mpr
  intro B hb
  obtain ⟨n, hn⟩ := hc B hb
  exact (ha n).preimage (continuous_inclusion hn)

private theorem one_seq [CompactlyCoherentSpace X] [MetrizableSpace Y]
    {f : X → Y} (hf : Continuous f) (hi : Injective f) : SequentialSpace X := by
  constructor
  intro A ha
  apply (CompactlyCoherentSpace.isClosed_iff _).mpr
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  have : MetrizableSpace K :=
    ((hf.comp continuous_subtypeVal).isClosedEmbedding
      (hi.comp Subtype.val_injective)).isEmbedding.metrizableSpace
  apply IsSeqClosed.isClosed
  exact fun _ _ hx ht ↦ ha hx (continuous_subtypeVal.continuousAt.tendsto.comp ht)

/-- Compact metrizable subspaces are sequential. -/
theorem one_submetric_seq [CompactlyCoherentSpace X] [SubmetrizableSpace X] :
    SequentialSpace X := by
  obtain ⟨t, hle, hm⟩ := SubmetrizableSpace.exists_metrizable_le (X := X)
  exact @one_seq X X τ t _ hm id (continuous_id_iff_le.mpr hle)
    injective_id

/-- Weak compactness implies norm boundedness, while closed balls are weakly compact. -/
theorem weakHilbert : Hemicompact WeakHilbert.Space := by
  constructor
  refine ⟨fun n ↦ WeakHilbert.ball n, fun _ ↦ WeakHilbert.isCompact_ball _, ?_⟩
  intro A ha
  obtain ⟨r, hr⟩ := WeakHilbert.norm_bounded_of_isCompact ha
  obtain ⟨n, hn⟩ := exists_nat_ge r
  exact ⟨n, fun x hx ↦ (hr x hx).trans hn⟩

/-- Compact sets meet only finitely many spines away from the vertex. -/
theorem sequentialFan : Hemicompact SequentialFan :=
  ⟨SequentialFan.initialSpines, SequentialFan.isCompact_initialSpines,
    fun _ ↦ SequentialFan.exists_spine_bound_of_isCompact⟩


private theorem cofinal_of_tests [T1Space X] {K : ℕ → Set X}
    (hm : Monotone K) (hu : (⋃ n, K n) = univ)
    (ha : ∀ A : Set X, (∀ n, IsClosed ((Subtype.val : K n → X) ⁻¹' A)) → IsClosed A) :
    ∀ A, IsCompact A → ∃ n, A ⊆ K n := by
  intro A hc
  by_contra! hn
  choose x hx hx' using fun n ↦ not_subset.mp (hn n)
  let U (m : ℕ) := (x '' Ici m)ᶜ
  have ho (m : ℕ) : IsOpen (U m) := by
    apply isOpen_compl_iff.mpr
    apply ha
    intro n
    apply Set.Finite.isClosed
    refine (((finite_Iio n).image x).preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨y,hy⟩ ⟨i, _, hi⟩
    refine ⟨i, mem_Iio.mpr (lt_of_not_ge fun hni ↦ hx' i (hm hni ?_)), hi⟩
    exact (show x i = y from hi).symm ▸ hy
  have hcov : A ⊆ ⋃ m, U m := by
    intro z _
    obtain ⟨m, hz⟩ := mem_iUnion.mp (show z ∈ ⋃ n, K n by rw [hu]; trivial)
    refine mem_iUnion.mpr ⟨m, ?_⟩
    rintro ⟨i, hmi, rfl⟩
    exact hx' i (hm hmi hz)
  have hmon : Monotone U := fun _ _ h ↦ compl_subset_compl.mpr (image_mono (Ici_subset_Ici.mpr h))
  obtain ⟨n, hsub⟩ := hc.elim_directed_cover U ho hcov hmon.directed_le
  exact hsub (hx n) (mem_image_of_mem _ (mem_Ici.mpr le_rfl))

/-- A compact testing sequence in a T₁ space is cofinal among compact subspaces. -/
theorem omega_hemi (h : KOmega false X) [T1Space X] : Hemicompact X := by
  obtain ⟨K, hm, hk, _, hu, ha⟩ := h.out
  constructor
  exact ⟨K, hk, cofinal_of_tests hm hu ha⟩

/-- A quotient of a space admitting a compact testing sequence has such a sequence. -/
theorem omega_quotient {f : X → Y} (hf : IsQuotientMap f) (h : KOmega false X) :
    KOmega false Y := by
  obtain ⟨K, _, hk, _, hu, ha⟩ := h.out
  apply omega_of_cover (K := fun n ↦ f '' K n) (fun n ↦ (hk n).image hf.continuous)
  · rw [← image_iUnion, hu, image_univ_of_surjective hf.surjective]
  · intro A hA
    apply hf.isClosed_preimage.mp
    apply ha
    intro n
    exact (hA n).preimage ((hf.continuous.comp continuous_subtypeVal).subtype_mk
      (fun z : K n ↦ mem_image_of_mem f z.property))

/-- The bouquet is the quotient of the line collapsing its integer points. -/
theorem bouquet : KOmega false CountableBouquet := by
  have := weak_sigma_hemi (X := ℝ)
  exact omega_quotient Collapse.isQuotientMap_mk one_hemi_omega

open ArensSpace in
/-- Each column together with its limit and the sequence of all column limits
together with the final limit are compact tests for Arens space. -/
theorem arens : KOmega false ArensSpace := by
  let K : ℕ → Set ArensSpace
    | 0 => insert top (range ArensSpace.lim)
    | m + 1 => insert (ArensSpace.lim m) (range (pt m))
  have hk : ∀ n, IsCompact (K n)
    | 0 => (tendsto_lim_top injective_id).isCompact_insert_range
    | m + 1 => (tendsto_pt_lim m injective_id).isCompact_insert_range
  have hu : ⋃ n, K n = univ := by
    apply eq_univ_of_forall
    intro x
    cases x with
    | top => exact mem_iUnion.mpr ⟨0, .inl rfl⟩
    | lim m => exact mem_iUnion.mpr ⟨0, .inr (mem_range_self m)⟩
    | pt m n => exact mem_iUnion.mpr ⟨m+1, .inr (mem_range_self n)⟩
  apply omega_of_cover hk hu
  intro A hA
  have h (n : ℕ) : ∃ V, IsOpen V ∧ ∀ x ∈ K n, x ∈ V ↔ x ∉ A := by
    obtain ⟨C,hc,he⟩ := isClosed_induced_iff.mp (hA n)
    exact ⟨Cᶜ, hc.isOpen_compl, fun x hx ↦ not_congr
      (Set.ext_iff.mp he (⟨x,hx⟩ : K n))⟩
  apply isOpen_compl_iff.mp
  constructor
  · intro m hm
    obtain ⟨V,hv,he⟩ := h (m+1)
    exact (hv.1 m ((he _ (.inl rfl)).mpr hm)).mono fun n hn ↦
      (he _ (.inr (mem_range_self n))).mp hn
  · intro ht
    obtain ⟨V,hv,he⟩ := h 0
    exact (hv.2 ((he _ (.inl rfl)).mpr ht)).mono fun n hn ↦
      (he _ (.inr (mem_range_self n))).mp hn

open RealsCocountablePoint in
/-- Test the real trace on compact intervals, retaining the cocountable point at every stage. -/
theorem reals : KOmega false RealsCocountablePoint := by
  let B := CompactExhaustion.choice ℝ
  let K (n : ℕ) := insert infty (ofReal '' B n)
  have hk (n : ℕ) : IsCompact (K n) := ((B.isCompact n).image continuous_ofReal).insert _
  apply omega_of_cover hk
  · apply eq_univ_of_forall
    intro x
    rcases eq_infty_or_exists x with rfl | ⟨r, rfl⟩
    · exact mem_iUnion.mpr ⟨0, .inl rfl⟩
    obtain ⟨n,hn⟩ := B.exists_mem r
    exact mem_iUnion.mpr ⟨n, .inr (mem_image_of_mem _ hn)⟩
  intro A hA
  have h (n : ℕ) : ∃ C, IsClosed C ∧ ∀ x ∈ K n, x ∈ C ↔ x ∈ A := by
    obtain ⟨C,hc,he⟩ := isClosed_induced_iff.mp (hA n)
    exact ⟨C,hc,fun x hx ↦ Set.ext_iff.mp he (⟨x,hx⟩ : K n)⟩
  apply isOpen_compl_iff.mp
  rw [RealsCocountablePoint.isOpen_iff]
  constructor
  · apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨n,hn⟩ := B.exists_mem x
    obtain ⟨C,hc,he⟩ := h (n+1)
    have hb := B.subset_interior_succ n hn
    have hxc : ofReal x ∉ C :=
      mt (he _ (.inr (mem_image_of_mem ofReal (interior_subset hb)))).mp hx
    exact mem_of_superset (inter_mem (mem_interior_iff_mem_nhds.mp hb)
      (continuous_ofReal.continuousAt.preimage_mem_nhds (hc.isOpen_compl.mem_nhds hxc)))
      fun y hy ↦ mt (he _ (.inr (mem_image_of_mem ofReal hy.1))).mpr hy.2
  · intro hi
    choose C hc he using h
    have hcount (n : ℕ) : (ofReal ⁻¹' C n).Countable := by
      have hu := (hc n).isOpen_compl
      have h' := hu.2 (mt (he n _ (.inl rfl)).mp hi)
      simpa using h'
    rw [preimage_compl, compl_compl]
    apply (countable_iUnion hcount).mono
    intro x hx
    obtain ⟨n, hn⟩ := B.exists_mem x
    exact mem_iUnion.mpr ⟨n, (he n _ (.inr (mem_image_of_mem _ hn))).mpr hx⟩


open scoped _root_.OnePoint

/-- The two extensions of a sequence to its proposed limits agree on a dense subset
of the convergent sequence space. -/
theorem k2h_us [h : KTwoHausdorff X] : UniqueSequentialLimitsSpace X := by
  constructor
  intro f x y hx hy
  let g (a : X) (z : OnePoint ℕ) := OnePoint.elim z a f
  have cx : Continuous (g x) := (OnePoint.continuous_iff_from_nat _).mpr hx
  have cy : Continuous (g y) := (OnePoint.continuous_iff_from_nat _).mpr hy
  let e : ULift.{u} (OnePoint ℕ) ≃ₜ OnePoint ℕ := Homeomorph.ulift
  have hc := h.out _ _ _ (cx.comp e.continuous) (cy.comp e.continuous)
  have he : IsClosed {z | g x z = g y z} := e.isClosed_preimage.mp hc
  exact he.closure_subset_iff.mpr (show range ((↑) : ℕ → OnePoint ℕ) ⊆ _ from by
    rintro _ ⟨n, rfl⟩; rfl) (OnePoint.denseRange_coe ∞)

private def Avoids (x y : X) :=
  ∃ U ∈ 𝓝 y, ∀ K : Set X, IsCompact K → K ⊆ U → x ∉ closure K

private theorem k2h_of_avoids (h : ∀ x y : X, x ≠ y → Avoids x y ∨ Avoids y x) :
    KTwoHausdorff X := by
  constructor
  intro K _ _ _ f g hf hg
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro z hz
  have aux (u v : K → X) (hu : Continuous u) (hv : Continuous v)
      (ha : Avoids (u z) (v z)) : {w | u w ≠ v w} ∈ 𝓝 z := by
    obtain ⟨U, hU, hsep⟩ := ha
    obtain ⟨C, hc, hcc, hsub⟩ := exists_mem_nhds_isClosed_subset
      (hv.continuousAt.preimage_mem_nhds hU)
    have hz' := hsep _ (hcc.isCompact.image hv) (image_subset_iff.mpr hsub)
    refine mem_of_superset (inter_mem hc (hu.continuousAt.preimage_mem_nhds
      (isClosed_closure.isOpen_compl.mem_nhds hz'))) ?_
    rintro w ⟨hw,hw'⟩ he
    exact hw' (subset_closure ⟨w,hw,he.symm⟩)
  rcases h _ _ (show f z ≠ g z from hz) with h' | h'
  · exact aux f g hf hg h'
  · exact mem_of_superset (aux g f hg hf h') fun _ h ↦ Ne.symm h

open RealsCocountablePoint in
private theorem real_trace_closed {K : Set RealsCocountablePoint} (hk : IsCompact K) :
    IsClosed (ofReal ⁻¹' K) := by
  apply IsSeqClosed.isClosed
  intro u x hu ht
  let D := insert x (range u)
  have hd : IsClosed (ofReal '' D) := isClosed_image_of_countable
    ht.isCompact_insert_range.isClosed ((countable_range _).insert _)
  have hc : IsCompact (ofReal ⁻¹' K ∩ D) := by
    apply isOpenEmbedding_ofReal.isEmbedding.isCompact_iff.mpr
    rw [image_preimage_inter]
    exact hk.inter_right hd
  exact (hc.isClosed.mem_of_tendsto ht
    (.of_forall fun n ↦ ⟨hu n, .inr (mem_range_self n)⟩)).1

open RealsCocountablePoint in
/-- Compact images missing a prescribed real point avoid a whole interval about it. -/
theorem reals_k2h : KTwoHausdorff RealsCocountablePoint := by
  have h (x : ℝ) (y : RealsCocountablePoint) (hne : y ≠ ofReal x) : Avoids (ofReal x) y := by
    refine ⟨_, compl_singleton_mem_nhds hne, fun K hk hs ↦ ?_⟩
    have ho := isOpenEmbedding_ofReal.isOpenMap _ (real_trace_closed hk).isOpen_compl
    intro hx
    obtain ⟨_, ⟨t,ht,rfl⟩, htk⟩ := mem_closure_iff.mp hx _ ho
      ⟨x, fun h ↦ hs h rfl, rfl⟩
    exact ht htk
  apply k2h_of_avoids
  intro x y hxy
  rcases eq_infty_or_exists x with rfl | ⟨x,rfl⟩
  · rcases eq_infty_or_exists y with rfl | ⟨y,rfl⟩
    · exact (hxy rfl).elim
    · exact .inr (h _ _ hxy)
  · exact .inl (h _ _ hxy.symm)

/-- In the original Arens–Fort space compact subsets are finite. -/
theorem arens_k2h : KTwoHausdorff (OnePoint ArensFort) := by
  have h (x : OnePoint ArensFort) (y : ArensFort) (hne : (y : OnePoint ArensFort) ≠ x) :
      Avoids x y := by
    let f := ((↑) : ArensFort → OnePoint ArensFort)
    refine ⟨_, inter_mem (OnePoint.isOpenEmbedding_coe.isOpen_range.mem_nhds
      (mem_range_self y)) (compl_singleton_mem_nhds hne), fun K hk hs ↦ ?_⟩
    have he : f '' (f ⁻¹' K) = K := image_preimage_eq_of_subset (hs.trans inter_subset_left)
    have hc : IsCompact (f ⁻¹' K) :=
      OnePoint.isOpenEmbedding_coe.isEmbedding.isCompact_iff.mpr (by rwa [he])
    have hfin := (ArensFort.finite_of_isCompact hc).image f
    rw [he] at hfin
    rw [hfin.isClosed.closure_eq]
    exact fun hx ↦ (hs hx).2 rfl
  apply k2h_of_avoids
  intro x y hxy
  cases y using OnePoint.rec with
  | coe y => exact .inl (h x y hxy.symm)
  | infty =>
    cases x using OnePoint.rec with
    | infty => exact (hxy rfl).elim
    | coe x => exact .inr (h _ x hxy)

open CompactComplement in
/-- Two distinct points separated inside a subspace force the subspace to lie in
the union of two Euclidean compact sets. -/
theorem complement_not_three : ¬KThree CompactComplement := by
  intro h
  let A := toReal ⁻¹' Ici 0
  have hA : IsClosed A := by
    apply h.out
    intro K _ ht
    by_cases hn : Nontrivial K
    · obtain ⟨x,y,hxy⟩ := exists_pair_ne K
      obtain ⟨U,V,hu,hv,hx,hy,hd⟩ := t2_separation hxy
      obtain ⟨P,hp,rfl⟩ := isOpen_induced_iff.mp hu
      obtain ⟨Q,hq,rfl⟩ := isOpen_induced_iff.mp hv
      let B := Pᶜ ∪ Qᶜ
      have hb : K ⊆ B := by
        intro z hz
        by_cases hzp : z ∈ P
        · exact .inr (fun hzq ↦ disjoint_left.mp hd
            (show (⟨z,hz⟩ : K) ∈ Subtype.val ⁻¹' P from hzp) hzq)
        · exact .inl hzp
      have hc : IsClosed (B ∩ A) := by
        apply CompactComplement.isClosed_iff.mpr
        right
        rw [preimage_inter, show ofReal ⁻¹' A = Ici (0 : ℝ) from rfl, preimage_union]
        exact ((isCompact_compl_of_isOpen hp ⟨_,hx⟩).union
          (isCompact_compl_of_isOpen hq ⟨_,hy⟩)).inter_right isClosed_Ici
      have he : (Subtype.val : K → CompactComplement) ⁻¹' (B ∩ A) = Subtype.val ⁻¹' A :=
        ext fun z ↦ and_iff_right (hb z.property)
      rw [← he]
      exact hc.preimage continuous_subtypeVal
    · have := not_nontrivial_iff_subsingleton.mp hn
      exact Set.toFinite _ |>.isClosed
  rcases CompactComplement.isClosed_iff.mp hA with he | he
  · have hh : ofReal (-1) ∈ A := he.symm ▸ mem_univ _
    exact (by norm_num : ¬(0 : ℝ) ≤ -1) hh
  · exact not_bddAbove_Ici (a := (0 : ℝ)) he.isBounded.bddAbove

/-- The deleted plank has a closed row on which compact subsets are finite. -/
theorem deleted : ¬CompactlyCoherentSpace DeletedDieudonnePlank := by
  intro h
  let f := fun z ↦ DeletedDieudonnePlank.mkNat z 0
  have hf : IsClosedEmbedding f := DeletedDieudonnePlank.isClosedEmbedding_mkNat_zero
  let A : Set (Fortissimo OmegaOne) := {Fortissimo.point}ᶜ
  have hc : IsClosed (f '' A) := by
    apply (CompactlyCoherentSpace.isClosed_iff _).mpr
    intro K hk
    have hfin := (Fortissimo.isCompact_iff_finite.mp (hf.isCompact_preimage hk)).image f
    apply Set.Finite.isClosed
    refine (hfin.preimage Subtype.val_injective.injOn).subset ?_
    rintro z ⟨y,_,hy⟩
    exact ⟨y, by change f y ∈ K; rw [hy]; exact z.property, hy⟩
  have hh := hc.preimage hf.continuous
  rw [preimage_image_eq _ hf.injective] at hh
  exact Fortissimo.not_isOpen_singleton_point (isClosed_compl_iff.mp hh)


open BoxRealPower in
/-- Convergence in the box topology forces eventual membership in one eventual-equality class. -/
theorem box_not_sequential : ¬SequentialSpace BoxRealPower.Space := by
  intro h
  let z : BoxRealPower.Space := ⟨fun _ ↦ 0⟩
  let A := {y | toNabla y ≠ toNabla z}
  have hc : IsClosed A := by
    apply IsSeqClosed.isClosed
    intro u x hu ht
    have hmem := (nabla_isClosed_range (toNabla ∘ u)).mem_of_tendsto
      ((isQuotientMap_toNabla.continuous.tendsto x).comp ht)
      (Eventually.of_forall fun n ↦ mem_range_self n)
    obtain ⟨n, hn⟩ := hmem
    exact fun he ↦ hu n (hn.trans he)
  obtain ⟨_, ⟨U,hu,rfl⟩, hz, hsub⟩ :=
    basis.mem_nhds_iff.mp (hc.isOpen_compl.mem_nhds (show z ∉ A from fun h ↦ h rfl))
  have hpick (n : ℕ) : ∃ t : ℝ, t ∈ U n ∧ t ≠ z.coord n := by
    obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.mp ((hu n).mem_nhds (hz n))
    refine ⟨ε/2, hb ?_, (half_pos hε).ne'⟩
    simp only [Metric.mem_ball, Real.dist_eq, z, sub_zero, abs_of_pos (half_pos hε)]
    linarith
  choose t ht hn using hpick
  have he : toNabla ⟨t⟩ = toNabla z := not_not.mp (hsub (show
    (⟨t⟩ : BoxRealPower.Space) ∈ box U from ht))
  obtain ⟨N, hN⟩ := (show EventuallyEqual ⟨t⟩ z from Quotient.exact he)
  exact hn N (hN N le_rfl)

private theorem not_coherent_power (I : Type*) [Uncountable I] :
    ¬CompactlyCoherentSpace (I → ℕ) := by
  classical
  intro h
  let A (n : ℕ) : Set (I → ℕ) :=
    {f | ∀ S : Finset I, n < S.card → ∃ i ∈ S, n < f i}
  have hc (n : ℕ) : IsClosed (A n) := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_mem_nhds.mpr
    intro f hf
    change ¬∀ S : Finset I, n < S.card → ∃ i ∈ S, n < f i at hf
    push Not at hf
    obtain ⟨S, hs, hf⟩ := hf
    have ho : IsOpen (⋂ i ∈ S, {g : I → ℕ | g i = f i}) :=
      isOpen_biInter_finset fun i _ ↦ by
        exact (isOpen_discrete ({f i} : Set ℕ)).preimage (continuous_apply (A := fun _ : I ↦ ℕ) i)
    refine mem_of_superset (ho.mem_nhds (by simp)) ?_
    intro g hg hga
    obtain ⟨i,hi,hgi⟩ := hga S hs
    exact (hf i hi).not_gt (by rwa [← show g i = f i from mem_iInter₂.mp hg i hi])
  have hcompact (K : Set (I → ℕ)) (hk : IsCompact K) :
      ∃ N, ∀ f ∈ K, ∀ n, f ∈ A n → n ≤ N := by
    choose b hb using fun i : I ↦ (hk.image (continuous_apply i)).finite_of_discrete.bddAbove
    have hex : ∃ N, (b ⁻¹' {N}).Infinite := by
      by_contra! hn
      have hcov : (⋃ n, b ⁻¹' {n}) = univ :=
        eq_univ_of_forall fun i ↦ mem_iUnion.mpr ⟨b i, rfl⟩
      have hh := countable_iUnion (fun n ↦ (hn n).countable)
      rw [hcov] at hh
      exact not_countable (countable_univ_iff.mp hh)
    obtain ⟨N,hN⟩ := hex
    refine ⟨N, fun f hf n hn ↦ ?_⟩
    let e := hN.natEmbedding
    let S := (Finset.range (n+1)).map (e.trans (Function.Embedding.subtype _))
    obtain ⟨i,hi,hfi⟩ := hn S (by simp [S])
    obtain ⟨j, _, rfl⟩ := Finset.mem_map.mp hi
    have hl := hb (e j).val (mem_image_of_mem _ hf)
    exact hfi.le.trans (hl.trans_eq (e j).property)
  have hclosed : IsClosed (⋃ n, A n) := by
    apply (CompactlyCoherentSpace.isClosed_iff _).mpr
    intro K hk
    obtain ⟨N, hN⟩ := hcompact K hk
    have he : (Subtype.val : K → I → ℕ) ⁻¹' (⋃ n, A n) =
        Subtype.val ⁻¹' (⋃ n ∈ Iic N, A n) := by
      ext f
      exact ⟨fun hf ↦ by
        obtain ⟨n,hn⟩ := mem_iUnion.mp hf
        exact mem_iUnion₂.mpr ⟨n,hN _ f.property n hn,hn⟩,
        fun hf ↦ by
          obtain ⟨n,_,hn⟩ := mem_iUnion₂.mp hf
          exact mem_iUnion.mpr ⟨n,hn⟩⟩
    rw [he]
    exact ((finite_Iic N).isClosed_biUnion fun i _ ↦ hc i).preimage continuous_subtypeVal
  let z : I → ℕ := fun _ ↦ 0
  have hz : z ∉ ⋃ n, A n := by
    intro he
    obtain ⟨n,hn⟩ := mem_iUnion.mp he
    obtain ⟨i,_,hi⟩ := hn ((Finset.range (n+1)).map (Infinite.natEmbedding I)) (by simp)
    exact (Nat.not_lt_zero n) hi
  obtain ⟨F, U, hu, hsub⟩ := isOpen_pi_iff.mp hclosed.isOpen_compl z hz
  let f : I → ℕ := fun i ↦ if i ∈ F then 0 else F.card + 1
  have hf : f ∈ A F.card := by
    intro S hs
    obtain ⟨i,hi,hif⟩ := Finset.not_subset.mp (mt Finset.card_le_card hs.not_ge)
    exact ⟨i,hi,by simp [f,hif]⟩
  refine hsub (show f ∈ _ from fun i hi ↦ ?_) (mem_iUnion.mpr ⟨_,hf⟩)
  change f i ∈ U i
  rw [show f i = z i from ite_eq_left hi]
  exact (hu i hi).2

/-- The continuum power of discrete naturals is not compactly coherent. -/
theorem naturals : ¬CompactlyCoherentSpace NaturalsContinuumPower := by
  have : Uncountable unitInterval := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_unitInterval]
    exact Cardinal.aleph0_lt_continuum
  exact not_coherent_power _

/-- The power indexed by subsets of the interval is not compactly coherent. -/
theorem supercontinuum : ¬CompactlyCoherentSpace NaturalsSupercontinuumPower := by
  have : Uncountable unitInterval := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_unitInterval]
    exact Cardinal.aleph0_lt_continuum
  have : Uncountable (Set unitInterval) := singleton_injective.uncountable
  exact not_coherent_power _


open FiniteSupportOrdinalPower in
/-- No compact set can contain a whole finite-support tail. Escaping the nth compactum
while fixing the first n coordinates produces a convergent sequence. -/
theorem finiteSupport : ¬Hemicompact FiniteSupportOrdinalPower.Space := by
  intro h
  obtain ⟨K,hk,hco⟩ := h.out
  let z : FiniteSupportOrdinalPower.Space := ⟨fun _ ↦ base, 0, fun _ _ ↦ rfl⟩
  have hex (n : ℕ) : ∃ x : FiniteSupportOrdinalPower.Space,
      x ∉ K n ∧ ∀ i < n, x.val i = base := by
    let f (i : ℕ) : Coord := if i < n then base else ∞
    let g (m : ℕ) := pad m (fun i ↦ f i)
    have ht : Tendsto (fun m ↦ (g m).val) atTop (𝓝 f) := by
      apply tendsto_pi_nhds.mpr
      intro i
      exact tendsto_const_nhds.congr' ((eventually_gt_atTop i).mono fun m hm ↦ by
        simp [g, pad, hm])
    have hfix (m i : ℕ) (hi : i < n) : (g m).val i = base := by
      by_cases him : i < m <;> simp [g, pad, him, f, hi]
    by_contra! h'
    have hc := ((hk n).image (continuous_subtypeVal (p := fun x : ℕ → Coord ↦
      ∃ m, ∀ i ≥ m, x i = base))).isClosed
    obtain ⟨x, _, he⟩ := hc.mem_of_tendsto ht (.of_forall fun m ↦
      ⟨g m, by by_contra hm; obtain ⟨i, hi, hne⟩ := h' _ hm; exact hne (hfix m i hi), rfl⟩)
    obtain ⟨m, hm⟩ := x.property
    have h1 := hm (max n m) (le_max_right _ _)
    rw [show x.val = f from he] at h1
    simp [f, base] at h1
  choose x hx hy using hex
  have ht : Tendsto x atTop (𝓝 z) := by
    apply IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr
    apply tendsto_pi_nhds.mpr
    intro i
    exact tendsto_const_nhds.congr' ((eventually_gt_atTop i).mono fun m hm ↦ (hy m i hm).symm)
  obtain ⟨n, hn⟩ := hco _ ht.isCompact_insert_range
  exact hx n (hn (.inr (mem_range_self n)))


/-- A Hausdorff compact test cover already forces singletons to be closed. -/
theorem omega_t1 (h : KOmega true X) : T1Space X := by
  obtain ⟨K, _, _, ht, _, ha⟩ := h.out
  constructor
  intro x
  apply ha
  intro n
  have := ht rfl n
  exact ((finite_singleton x).preimage Subtype.val_injective.injOn).isClosed

/-- In a Hausdorff compact testing sequence every compact subspace lies in a stage. -/
theorem omega_k1h (h : KOmega true X) : KOneHausdorff X := by
  have := omega_t1 h
  obtain ⟨K, hm, hk, ht, hu, ha⟩ := h.out
  constructor
  intro A hc
  obtain ⟨n,hn⟩ := cofinal_of_tests hm hu ha A hc
  have := ht rfl n
  exact (IsEmbedding.inclusion hn).t2Space

/-- A first countable hemicompact space has compact neighbourhoods. -/
theorem first_hemi [FirstCountableTopology X] [h : Hemicompact X] :
    WeaklyLocallyCompactSpace X := by
  obtain ⟨K, hk, hc⟩ := h.out
  constructor
  intro x
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  by_contra! hn
  have hex (n : ℕ) : ∃ y ∈ U n, y ∉ K n := by
    by_contra! h'
    exact hn (K n) (hk n) (mem_of_superset (hu.mem n) (fun _ hy ↦ h' _ hy))
  choose y hy hy' using hex
  have ht : Tendsto y atTop (𝓝 x) := by
    intro V hv
    obtain ⟨N,hN⟩ := hu.mem_iff.mp hv
    exact mem_map.mpr (mem_of_superset (Ici_mem_atTop N) fun n hn ↦ hN (hu.antitone hn (hy n)))
  obtain ⟨n, hn⟩ := hc _ ht.isCompact_insert_range
  exact hy' n (hn (.inr (mem_range_self n)))

/-- Compact tests on finite T₁ subspaces impose no restriction. -/
theorem anticompact_discrete [CompactlyCoherentSpace X] [h : AnticompactSpace X] [T1Space X] :
    DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  apply CompactlyCoherentSpace.isOpen_iff.mpr
  intro K hk
  have := (h.finite_of_isCompact K hk).isDiscrete.to_subtype
  exact isOpen_discrete _

end TopologyByExample.CompactTests
