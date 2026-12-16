/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.Real.Cardinality
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Ordinal
import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Separation.Regular
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactHausdorffBatch12SuslinFedorchuk77
public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ChCorson
public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
public import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
public import TopologyByExample.Spaces.CompactHausdorffBatch7NyikosBella
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Spaces.CompactHausdorffBatch8ChSequentialS
public import TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta
public import TopologyByExample.Spaces.CompactHausdorffBatch9LuzinCompactS
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Spaces.CompleteMetricBiconnectedProfile
public import TopologyByExample.Spaces.DeletedOrdinalFunctions
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SparseTwin012
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.ClopenBackAndForth
public import TopologyByExample.Theorems.ClosedSetCollapse
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CountableExtentEmbeddings
public import TopologyByExample.Theorems.LocalParovicenko
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalFamilyInterior
public import TopologyByExample.Theorems.PPointHomogeneity
public import TopologyByExample.Theorems.ParovicenkoCH
public import TopologyByExample.Theorems.PointedClopenExtension
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.SpecialPoints
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.WeightConstructions

/-!
# `TopologyByExample.Theorems.LeafBundle033`

Sparse DAG bundle of 19 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClosedClopenSeparation
section _Consolidated_001

/-!
# Closed subspaces and the clopen separation property

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X]

/-- A clopen set of a closed compact subspace extends to an ambient clopen set. -/
theorem exists_clopen_extension {K : Set X} (hK : IsClosed K) (C : Clopens K) :
    ∃ D : Clopens X, (Subtype.val : K → X) ⁻¹' (D : Set X) = (C : Set K) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  have hC := C.isClosed.isCompact.image continuous_subtypeVal
  have hCc := C.isClopen.compl.isClosed.isCompact.image continuous_subtypeVal
  have hd : Subtype.val '' (C : Set K) ⊆ (Subtype.val '' (C : Set K)ᶜ)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    have hxy : y = x := Subtype.ext he
    exact hy (hxy.symm ▸ hx)
  obtain ⟨D, hCD, hDC⟩ := exists_clopen_between hC hCc.isClosed.isOpen_compl hd
  refine ⟨D, ?_⟩
  ext x
  constructor
  · intro hx
    by_contra hn
    exact hDC hx (mem_image_of_mem Subtype.val hn)
  · exact fun hx ↦ hCD (mem_image_of_mem Subtype.val hx)

/-- Countable clopen separation is inherited by closed subspaces of a compact
zero-dimensional Hausdorff space. -/
theorem CountableSeparation.closed {K : Set X} (h : CountableSeparation X)
    (hK : IsClosed K) : CountableSeparation K := by
  intro A B hd
  choose U hU using fun n ↦ exists_clopen_extension hK (A n)
  choose V hV using fun n ↦ exists_clopen_extension hK (B n)
  let L (n : ℕ) : Clopens X := ⟨(U n : Set X) \ ⋃ i ∈ Finset.range (n + 1), (V i : Set X),
    (U n).isClopen.diff (isClopen_biUnion_finset fun i _ ↦ (V i).isClopen)⟩
  let R (n : ℕ) : Clopens X := ⟨(V n : Set X) \ ⋃ i ∈ Finset.range (n + 1), (U i : Set X),
    (V n).isClopen.diff (isClopen_biUnion_finset fun i _ ↦ (U i).isClopen)⟩
  have hdis : Disjoint (⋃ n, (L n : Set X)) (⋃ n, (R n : Set X)) := by
    apply disjoint_iUnion_left.mpr
    intro n
    apply disjoint_iUnion_right.mpr
    intro m
    apply disjoint_left.mpr
    intro x hx hy
    rcases le_total n m with hnm | hmn
    · exact hy.2 (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨Finset.mem_range.mpr (by omega), hx.1⟩⟩)
    · exact hx.2 (mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨Finset.mem_range.mpr (by omega), hy.1⟩⟩)
  have hAL (n : ℕ) : (A n : Set K) ⊆ Subtype.val ⁻¹' (L n : Set X) := by
    intro x hx
    refine ⟨?_, ?_⟩
    · exact (show x ∈ Subtype.val ⁻¹' (U n : Set X) from (hU n).symm ▸ hx)
    · intro hn
      obtain ⟨i, hi⟩ := mem_iUnion.mp hn
      obtain ⟨_, hxi⟩ := mem_iUnion.mp hi
      have hxB : x ∈ B i := by
        change x ∈ (B i : Set K)
        rw [← hV i]
        exact hxi
      exact disjoint_left.mp hd (mem_iUnion.mpr ⟨n, hx⟩) (mem_iUnion.mpr ⟨i, hxB⟩)
  have hBR (n : ℕ) : (B n : Set K) ⊆ Subtype.val ⁻¹' (R n : Set X) := by
    intro x hx
    refine ⟨?_, ?_⟩
    · exact (show x ∈ Subtype.val ⁻¹' (V n : Set X) from (hV n).symm ▸ hx)
    · intro hn
      obtain ⟨i, hi⟩ := mem_iUnion.mp hn
      obtain ⟨_, hxi⟩ := mem_iUnion.mp hi
      have hxA : x ∈ A i := by
        change x ∈ (A i : Set K)
        rw [← hU i]
        exact hxi
      exact disjoint_left.mp hd (mem_iUnion.mpr ⟨i, hxA⟩) (mem_iUnion.mpr ⟨n, hx⟩)
  obtain ⟨C, hLC, hRC⟩ := h L R hdis
  refine ⟨⟨Subtype.val ⁻¹' (C : Set X), C.isClopen.preimage continuous_subtypeVal⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact hLC (mem_iUnion.mpr ⟨n, hAL n hn⟩)
  · intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact hRC (mem_iUnion.mpr ⟨n, hBR n hn⟩)

end TopologyByExample.ClopenPatterns

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClopenAvoidance
section _Consolidated_002

/-!
# Making a distinguished fibre avoid an open set

At a countable stage a nonisolated P-point is not the sole realization of
its signature. A matched clopen avoiding that point can be made to meet any
prescribed nonempty target clopen. The target modification only needs a
neighborhood signature fibre, rather than a P-point of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every signature has a realization distinct from a nonisolated P-point. -/
theorem SamePatterns.exists_signature_ne [CompactSpace X] [Countable ι]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p) (y : Y) :
    ∃ x, signature A x = signature B y ∧ x ≠ p := by
  obtain ⟨x, hx⟩ := h.symm.exists_signature y
  by_cases hxp : x = p
  · subst x
    have hf := fibre_mem_nhds_of_pPoint A hp
    by_contra! hn
    apply hni
    apply mem_of_superset hf
    intro z hz
    exact hn z (hz.trans hx)
  · exact ⟨x, hx, hxp⟩

/-- A countable correspondence can pair a clopen avoiding the P-point
with one meeting any prescribed nonempty target clopen. -/
theorem Corresponds.extend_avoiding [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
    [CompactSpace Y] [ZeroDimensionalSpace Y] [T1Space Y] [PerfectSpace Y]
    (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) (hc : R.Countable)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (B : Clopens Y) (hB : (B : Set Y).Nonempty) :
    ∃ U V, Corresponds (insert (U, V) R) ∧ p ∉ U ∧
      ((V : Set Y) ∩ (B : Set Y)).Nonempty := by
  let := hc.to_subtype
  let A₀ : R → Clopens X := fun i ↦ i.val.1
  let B₀ : R → Clopens Y := fun i ↦ i.val.2
  obtain ⟨y, hy⟩ := hB
  obtain ⟨x, hxy, hxp⟩ := hR.samePatterns.exists_signature_ne hp hni y
  obtain ⟨U, hU, hxU, hUp⟩ := exists_isClopen_mem_of_isOpen
    (isClosed_singleton (x := p)).isOpen_compl hxp
  have hg := (isGδ_fibre B₀ (signature B₀ y)).inter B.isOpen.isGδ
  obtain ⟨z, hz⟩ := (hG _ hg ⟨y, rfl, hy⟩).nonempty
  have hzn := mem_interior_iff_mem_nhds.mp hz
  have hz' : z ∈ fibre B₀ (signature B₀ y) ∩ (B : Set Y) := interior_subset hz
  have hf : fibre B₀ (signature B₀ z) ∈ 𝓝 z := by
    rw [hz'.1]
    exact mem_of_superset hzn inter_subset_left
  obtain ⟨V, hV⟩ := exists_matching_clopen hS hG hR.samePatterns (⟨U, hU⟩ : Clopens X)
  obtain ⟨W, hW, hzW⟩ := MatchedCut.force_mem_of_fibre_mem_nhds hV
    (hxy.trans hz'.1.symm) hf hxU
  exact ⟨⟨U, hU⟩, W, hR.insert_of_matching hW,
    fun h ↦ hUp h rfl, z, hzW, hz'.2⟩

end TopologyByExample.ClopenPatterns

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.AvoidingFibreRecursion
section _Consolidated_003

/-!
# A clopen recursion with a nowhere dense distinguished fibre

One side is exhausted to obtain a continuous surjection. On the other side,
each nonempty clopen must meet a matched clopen whose source avoids the
distinguished point. These additional requirements make its fibre nowhere dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns.AvoidingFibre

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    [PerfectSpace Y]

/-- An extension includes its past, the scheduled source clopen, and an avoidance witness. -/
def StepSpec {a : OmegaOne} (old : Iio a → State X Y) (p : X)
    (U : Clopens X) (B : Clopens Y) (T : State X Y) : Prop :=
  (∀ b, (old b).pairs ⊆ T.pairs) ∧ (∃ V, (U, V) ∈ T.pairs) ∧
    ((B : Set Y).Nonempty → ∃ V W, (V, W) ∈ T.pairs ∧ p ∉ V ∧
      ((W : Set Y) ∩ (B : Set Y)).Nonempty)

/-- The two scheduled requirements can always be added to a coherent countable history. -/
theorem exists_step (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    {a : OmegaOne} (old : Iio a → State X Y) (hg : BackAndForth.Good old)
    (U : Clopens X) (B : Clopens Y) : ∃ T, StepSpec old p U B T := by
  let S := BackAndForth.past old hg
  obtain ⟨V, hV⟩ := S.corresponds.extend_left hS hG S.countable U
  have hpast (b : Iio a) : (old b).pairs ⊆ insert (U, V) S.pairs :=
    (subset_iUnion (BackAndForth.pastSets old) (some b)).trans (subset_insert _ _)
  by_cases hB : (B : Set Y).Nonempty
  · obtain ⟨W, Z, hWZ, hpW, hZB⟩ := hV.extend_avoiding hS hG
      (S.countable.insert _) hp hni B hB
    exact ⟨⟨insert (W, Z) (insert (U, V) S.pairs), (S.countable.insert _).insert _, hWZ⟩,
      fun b ↦ (hpast b).trans (subset_insert _ _),
      ⟨V, mem_insert_of_mem _ (mem_insert _ _)⟩,
      fun _ ↦ ⟨W, Z, mem_insert _ _, hpW, hZB⟩⟩
  · exact ⟨⟨insert (U, V) S.pairs, S.countable.insert _, hV⟩,
      hpast, ⟨V, mem_insert _ _⟩, fun hn ↦ (hB hn).elim⟩

/-- Choose the extension, with an unused empty fallback for incoherent histories. -/
def next (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (a : OmegaOne) (old : Iio a → State X Y) (U : Clopens X) (B : Clopens Y) : State X Y := by
  classical
  exact if hg : BackAndForth.Good old then (exists_step hS hG hp hni old hg U B).choose
    else State.empty

/-- The chosen step satisfies the specifications on every coherent history. -/
theorem next_spec (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (a : OmegaOne) (old : Iio a → State X Y) (hg : BackAndForth.Good old)
    (U : Clopens X) (B : Clopens Y) : StepSpec old p U B (next hS hG hp hni a old U B) := by
  simp only [next, dite_eq_left hg]
  exact (exists_step hS hG hp hni old hg U B).choose_spec

/-- The constructed sequence of countable correspondences. -/
def stages (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) : OmegaOne → State X Y :=
  wellFounded_lt.fix fun a old ↦ next hS hG hp hni a
    (fun b ↦ old b.val b.property) (A a) (B a)

/-- Induction validates every step, including limit stages. -/
theorem stages_spec (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) (a : OmegaOne) :
    StepSpec (fun b : Iio a ↦ stages hS hG hp hni A B b.val)
      p (A a) (B a) (stages hS hG hp hni A B a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h a ih =>
    have hg : BackAndForth.Good (fun b : Iio a ↦ stages hS hG hp hni A B b.val) := by
      intro b c hbc
      exact (ih c.val c.property).1 ⟨b.val, hbc⟩
    conv_rhs => rw [stages, WellFounded.fix_eq]
    exact next_spec hS hG hp hni a _ hg (A a) (B a)

/-- The full union preserves all finite Boolean patterns. -/
theorem corresponds_union (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) :
    Corresponds (⋃ a, (stages hS hG hp hni A B a).pairs) := by
  apply Corresponds.iUnion (fun a ↦ (stages hS hG hp hni A B a).corresponds)
  intro a b
  rcases le_total a b with hab | hba
  · refine ⟨b, ?_, subset_rfl⟩
    rcases hab.eq_or_lt with rfl | hab
    · exact subset_rfl
    · exact (stages_spec hS hG hp hni A B b).1 ⟨a, hab⟩
  · refine ⟨a, subset_rfl, ?_⟩
    rcases hba.eq_or_lt with rfl | hba
    · exact subset_rfl
    · exact (stages_spec hS hG hp hni A B a).1 ⟨b, hba⟩

end TopologyByExample.ClopenPatterns.AvoidingFibre

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.ThinFibreSurjection
section _Consolidated_004

/-!
# Surjections from the remainder with a nowhere dense fibre

Under CH a compact zero-dimensional space of weight at most continuum is an
image of the remainder. At a nonisolated P-point the surjection can be chosen
with nowhere dense fibre, by the additional requirements in the clopen recursion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Exhausting just the target clopens recovers a continuous surjection. -/
theorem SamePatterns.exists_surjection_signature [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [T1Space X]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    (hA : Function.Surjective A) :
    ∃ f : Y → X, Continuous f ∧ Function.Surjective f ∧
      ∀ y, signature A (f y) = signature B y := by
  classical
  choose f hf using h.symm.exists_signature
  refine ⟨f, continuous_of_signature hA hf, ?_, hf⟩
  intro x
  obtain ⟨y, hy⟩ := h.exists_signature x
  exact ⟨y, signature_injective hA ((hf y).trans hy)⟩

/-- Exhaustive source coordinates and avoidance requirements give the desired surjection. -/
theorem exists_surjection_thin_fibre_of_enumerations
    [Nonempty X] [Nonempty Y] [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    [PerfectSpace Y] (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y)
    (hA : Function.Surjective A) (hB : Function.Surjective B) :
    ∃ f : Y → X, Continuous f ∧ Function.Surjective f ∧
      interior (f ⁻¹' {p}) = ∅ := by
  classical
  let R := ⋃ a, (AvoidingFibre.stages hS hG hp hni A B a).pairs
  have hR : Corresponds R := AvoidingFibre.corresponds_union hS hG hp hni A B
  have he : Function.Surjective (fun i : R ↦ i.val.1) := by
    intro U
    obtain ⟨a, rfl⟩ := hA U
    obtain ⟨V, hV⟩ := (AvoidingFibre.stages_spec hS hG hp hni A B a).2.1
    exact ⟨⟨(A a, V), mem_iUnion.mpr ⟨a, hV⟩⟩, rfl⟩
  obtain ⟨f, hf, hsur, hsig⟩ := hR.samePatterns.exists_surjection_signature he
  refine ⟨f, hf, hsur, eq_empty_iff_forall_notMem.mpr ?_⟩
  intro y hy
  obtain ⟨O, hO, hyO, hOs⟩ := exists_isClopen_mem_of_isOpen isOpen_interior hy
  obtain ⟨a, ha⟩ := hB ⟨O, hO⟩
  have hBnon : (B a : Set Y).Nonempty := by simpa only [ha] using ⟨y, hyO⟩
  obtain ⟨U, V, hUV, hpU, z, hzV, hzB⟩ :=
    (AvoidingFibre.stages_spec hS hG hp hni A B a).2.2 hBnon
  have hpz : f z = p := interior_subset (hOs (by simpa only [ha, Clopens.coe_mk] using hzB))
  have ht := congrFun (hsig z) ⟨(U, V), mem_iUnion.mpr ⟨a, hUV⟩⟩
  have ht' : f z ∈ U ↔ z ∈ V := by
    simpa only [signature, decide_eq_decide] using ht
  have hfz : f z ∈ U := ht'.mpr hzV
  exact hpU (hpz ▸ hfz)

end ClopenPatterns

namespace StoneCechRemainder
open ClopenPatterns

/-- CH provides a remainder surjection whose fibre over a nonisolated P-point is nowhere dense. -/
theorem exists_surjection_thin_fibre_of_ch {X : Type} [TopologicalSpace X]
    [Nonempty X] [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
    (hCH : continuum.{0} = aleph 1) (hw : WeightAtMost X continuum)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p) :
    ∃ f : StoneCechRemainder → X, Continuous f ∧ Function.Surjective f ∧
      interior (f ⁻¹' {p}) = ∅ := by
  obtain ⟨A, hA⟩ := exists_clopen_enumeration_of_ch hCH hw
  obtain ⟨B, hB⟩ := exists_clopen_enumeration_of_ch hCH weightAtMost_continuum
  exact exists_surjection_thin_fibre_of_enumerations countableSeparation
    infiniteGdeltaInterior hp hni A B hA hB

end StoneCechRemainder
end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.PunctureTransfers
section _Consolidated_005

/-!
# Homeomorphisms and closed subspaces of punctures

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace OnePoint
namespace TopologyByExample.SpecialPoints

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism restricts to the corresponding punctures. -/
def puncturedHomeomorph (e : X ≃ₜ Y) (p : X) : Punctured p ≃ₜ Punctured (e p) :=
  e.subtype fun _ ↦ e.injective.ne_iff.symm

/-- P-points are preserved by homeomorphisms. -/
theorem IsPPoint.homeomorph {p : X} (hp : IsPPoint p) (e : X ≃ₜ Y) : IsPPoint (e p) := by
  have h : IsPPoint (e.symm (e p)) := by simpa only [e.symm_apply_apply] using hp
  exact h.of_isInducing e.symm.isInducing

/-- Removing infinity from a one-point compactification recovers the original space. -/
def onePointPunctureHomeomorph (X : Type*) [TopologicalSpace X] :
    X ≃ₜ Punctured (∞ : OnePoint X) :=
  OnePoint.isOpenEmbedding_coe.isEmbedding.toHomeomorph.trans
    (Homeomorph.setCongr OnePoint.compl_infty.symm)

/-- A punctured closed subspace is closed in the ambient puncture. -/
theorem isClosedEmbedding_punctured_inclusion {K : Set X} (hK : IsClosed K)
    {p : X} (hp : p ∈ K) :
    IsClosedEmbedding (fun x : Punctured (⟨p, hp⟩ : K) ↦
      (⟨x.val.val, fun he ↦ x.property (Subtype.ext he)⟩ : Punctured p)) := by
  let f : Punctured (⟨p, hp⟩ : K) → Punctured p :=
    fun x ↦ ⟨x.val.val, fun he ↦ x.property (Subtype.ext he)⟩
  have hf : IsEmbedding f := by
    refine ⟨?_, ?_⟩
    · have hc : IsInducing ((Subtype.val : Punctured p → X) ∘ f) := by
        change IsInducing ((Subtype.val : K → X) ∘
          (Subtype.val : Punctured (⟨p, hp⟩ : K) → K))
        exact IsInducing.subtypeVal.comp IsInducing.subtypeVal
      exact IsInducing.subtypeVal.of_comp_iff.mp hc
    · intro x y he
      exact Subtype.ext (Subtype.ext (congrArg (fun z : Punctured p ↦ z.val) he))
  refine ⟨hf, ?_⟩
  have he : range f = (Subtype.val : Punctured p → X) ⁻¹' K := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact y.val.property
    · intro hx
      exact ⟨⟨⟨x.val, hx⟩, fun he ↦ x.property (congrArg Subtype.val he)⟩, Subtype.ext rfl⟩
  rw [he]
  exact hK.preimage continuous_subtypeVal

/-- Normality of an ambient puncture would imply normality of every closed subspace puncture. -/
theorem normalSpace_closed_puncture {K : Set X} (hK : IsClosed K)
    {p : X} (hp : p ∈ K) [NormalSpace (Punctured p)] :
    NormalSpace (Punctured (⟨p, hp⟩ : K)) :=
  (isClosedEmbedding_punctured_inclusion hK hp).normalSpace

end TopologyByExample.SpecialPoints

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.PPointClosedIntersection
section _Consolidated_006

/-!
# P-points obtained from a one-point intersection

In a compact zero-dimensional F-space, a closed set meeting the closure of an
open F-sigma in one point makes that point a P-point of the closed subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample

namespace SpecialPoints

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Avoidance of closures of sigma-compact sets characterizes the P-point property
in the direction needed for closed-subspace constructions. -/
theorem isPPoint_of_sigmaCompact_closure (p : X)
    (h : ∀ S : Set X, IsSigmaCompact S → p ∉ S → p ∉ closure S) : IsPPoint p := by
  apply isPPoint_of_stronglyOmegaBounded_punctured p
  intro S hS
  have hI : IsSigmaCompact (Subtype.val '' S : Set X) := hS.image continuous_subtypeVal
  have hp : p ∉ Subtype.val '' S := by
    rintro ⟨x, _, hx⟩
    exact x.property hx
  have hpc := h _ hI hp
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  apply IsInducing.subtypeVal.isCompact_preimage' isClosed_closure.isCompact
  intro x hx
  exact ⟨⟨x, fun he ↦ hpc (he ▸ hx)⟩, rfl⟩

end SpecialPoints
namespace ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X]

omit [CompactSpace X] [T2Space X] in
/-- A sigma-compact set disjoint from a closed set can be enlarged to a countable
union of clopens still avoiding that closed set. -/
theorem exists_clopen_union_between {S K : Set X} (hS : IsSigmaCompact S)
    (hK : IsClosed K) (hd : Disjoint S K) :
    ∃ A : ℕ → Clopens X, S ⊆ ⋃ n, (A n : Set X) ∧ Disjoint (⋃ n, (A n : Set X)) K := by
  obtain ⟨C, hC, he⟩ := hS
  have hsub (n) : C n ⊆ Kᶜ := by
    intro x hx hxK
    exact disjoint_left.mp hd (he ▸ mem_iUnion.mpr ⟨n, hx⟩) hxK
  choose A hCA hAK using fun n ↦ exists_clopen_between (hC n) hK.isOpen_compl (hsub n)
  refine ⟨A, ?_, disjoint_left.mpr ?_⟩
  · rw [← he]
    exact iUnion_mono hCA
  · intro x hx hxK
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact hAK n hn hxK

omit [CompactSpace X] [T2Space X] in
/-- The closure of a sigma-compact set stays disjoint from the closure of an open
F-sigma whenever the original set misses that closure. -/
theorem CountableSeparation.disjoint_closure_sigmaCompact (h : CountableSeparation X)
    (A : ℕ → Clopens X) {S : Set X} (hS : IsSigmaCompact S)
    (hd : Disjoint S (closure (⋃ n, (A n : Set X)))) :
    Disjoint (closure S) (closure (⋃ n, (A n : Set X))) := by
  obtain ⟨B, hSB, hBA⟩ := exists_clopen_union_between hS isClosed_closure hd
  obtain ⟨C, hBC, hAC⟩ := h B A (hBA.mono_right subset_closure)
  apply disjoint_compl_right.mono
  · exact closure_minimal (hSB.trans hBC) C.isClosed
  · exact closure_minimal hAC C.isClopen.compl.isClosed

/-- A one-point intersection with an open F-sigma closure creates a P-point
of the closed subspace. -/
theorem CountableSeparation.isPPoint_of_intersection (h : CountableSeparation X)
    (A : ℕ → Clopens X) {Y : Set X} (hY : IsClosed Y) (p : Y)
    (hp : p.val ∈ closure (⋃ n, (A n : Set X)))
    (hi : Y ∩ closure (⋃ n, (A n : Set X)) = {p.val}) : SpecialPoints.IsPPoint p := by
  let : CompactSpace Y := isCompact_iff_compactSpace.mp hY.isCompact
  apply SpecialPoints.isPPoint_of_sigmaCompact_closure p
  intro S hS hpS hpcl
  have hI : IsSigmaCompact (Subtype.val '' S : Set X) := hS.image continuous_subtypeVal
  have hd : Disjoint (Subtype.val '' S) (closure (⋃ n, (A n : Set X))) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ hxA
    have he : x.val = p.val := by
      have := (show x.val ∈ Y ∩ closure (⋃ n, (A n : Set X)) from ⟨x.property, hxA⟩)
      simpa only [hi, mem_singleton_iff] using this
    exact hpS ((Subtype.ext he : x = p) ▸ hx)
  have hsep := h.disjoint_closure_sigmaCompact A hI hd
  have himg : p.val ∈ closure (Subtype.val '' S : Set X) :=
    image_closure_subset_closure_image continuous_subtypeVal (mem_image_of_mem Subtype.val hpcl)
  exact disjoint_left.mp hsep himg hp

end ClopenPatterns
end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.NonPPointClopenSequence
section _Consolidated_007

/-!
# Countable clopen sequences approaching a non-P-point

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X]

/-- Failure of the P-point property is witnessed by a countable union of clopens
whose closure contains the point although the union omits it. -/
theorem exists_clopen_sequence_of_not_pPoint {p : X} (hp : ¬SpecialPoints.IsPPoint p) :
    ∃ A : ℕ → Clopens X, p ∈ closure (⋃ n, (A n : Set X)) ∧ ∀ n, p ∉ A n := by
  classical
  by_contra hn
  apply hp
  constructor
  intro S hc hSn
  let : Countable S := hc.to_subtype
  have hex (U : S) : ∃ D : Clopens X, p ∈ D ∧ (D : Set X) ⊆ U.val := by
    obtain ⟨V, hVU, hV, hpV⟩ := mem_nhds_iff.mp (hSn U.val U.property)
    obtain ⟨D, hD, hpD, hDV⟩ := exists_isClopen_mem_of_isOpen hV hpV
    exact ⟨⟨D, hD⟩, hpD, hDV.trans hVU⟩
  choose D hpD hDU using hex
  let E : Option S → Clopens X := fun i ↦ i.elim ⊥ (fun U ↦ (D U)ᶜ)
  obtain ⟨e, he⟩ := exists_surjective_nat (Option S)
  let A : ℕ → Clopens X := E ∘ e
  have hpA (n) : p ∉ A n := by
    change p ∉ E (e n)
    cases h : e n with
    | none => exact notMem_empty _
    | some U => exact fun h ↦ h (hpD U)
  have hpcl : p ∉ closure (⋃ n, (A n : Set X)) := fun h ↦ hn ⟨A, h, hpA⟩
  apply mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds hpcl)
  intro x hx
  apply mem_sInter.mpr
  intro U hU
  by_contra hxU
  obtain ⟨n, hn⟩ := he (some ⟨U, hU⟩)
  have hxA : x ∈ A n := by
    change x ∈ E (e n)
    rw [hn]
    exact fun hxD ↦ hxU (hDU ⟨U, hU⟩ hxD)
  exact hx (subset_closure (mem_iUnion.mpr ⟨n, hxA⟩))

variable {X : Type} [TopologicalSpace X]

/-- CH enumerates the clopen neighborhoods of a given point in omega-one stages. -/
theorem exists_clopen_nhds_enumeration_of_ch [CompactSpace X]
    (hCH : continuum.{0} = aleph 1) (hw : WeightAtMost X continuum) (p : X) :
    ∃ C : OmegaOne → Clopens X, (∀ a, p ∈ C a) ∧
      ∀ U : Clopens X, p ∈ U → ∃ a, C a = U := by
  classical
  obtain ⟨A, hA⟩ := exists_clopen_enumeration_of_ch hCH hw
  let C (a : OmegaOne) : Clopens X := if p ∈ A a then A a else ⊤
  refine ⟨C, fun a ↦ ?_, ?_⟩
  · dsimp [C]
    split_ifs with h
    · exact h
    · exact mem_univ _
  · intro U hpU
    obtain ⟨a, rfl⟩ := hA U
    exact ⟨a, ite_eq_left hpU⟩

end TopologyByExample.ClopenPatterns

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.PPointClosedConstruction
section _Consolidated_008

/-!
# A closed subspace making a non-P-point into a P-point

An omega-one recursion chooses disjoint clopen pieces converging towards a
distinguished point, while their union avoids a fixed open F-sigma closure.
The intersection of the two closures is exactly the distinguished point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X ι κ : Type*} [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X]

/-- Countable clopen unions have disjoint closures whenever they are disjoint. -/
theorem CountableSeparation.disjoint_clopen_union_closures [Countable ι] [Countable κ]
    (h : CountableSeparation X) (A : ι → Clopens X) (B : κ → Clopens X)
    (hd : Disjoint (⋃ i, (A i : Set X)) (⋃ j, (B j : Set X))) :
    Disjoint (closure (⋃ i, (A i : Set X))) (closure (⋃ j, (B j : Set X))) := by
  apply h.disjointOpenFsigmaClosures _ _ (isOpen_iUnion fun i ↦ (A i).isOpen)
    (isOpen_iUnion fun j ↦ (B j).isOpen) _ _ hd
  · rw [compl_iUnion]
    exact IsGδ.iInter_of_isOpen fun i ↦ (A i).isClopen.compl.isOpen
  · rw [compl_iUnion]
    exact IsGδ.iInter_of_isOpen fun j ↦ (B j).isClopen.compl.isOpen

namespace PPointClosedConstruction

variable {p : X} (A : ℕ → Clopens X) (C : OmegaOne → Clopens X)

/-- Every earlier piece avoids the fixed open F-sigma closure. -/
def Good {a : OmegaOne} (old : Iio a → Clopens X) : Prop :=
  ∀ b, Disjoint (old b : Set X) (closure (⋃ n, (A n : Set X)))

/-- The next nonempty piece avoids earlier pieces and respects all past neighborhoods. -/
def StepSpec (a : OmegaOne) (old : Iio a → Clopens X) (E : Clopens X) : Prop :=
  (E : Set X).Nonempty ∧ Disjoint (E : Set X) (closure (⋃ n, (A n : Set X))) ∧
    (E : Set X) ⊆ C a ∧
    ∀ b : Iio a, (E : Set X) ⊆ C b.val ∧ Disjoint (E : Set X) (old b : Set X)

/-- Nonempty G-delta interior and clopen separation give the actual next piece. -/
theorem exists_step (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) (a : OmegaOne) (old : Iio a → Clopens X) (hg : Good A old) :
    ∃ E, StepSpec A C a old E := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let U := ⋃ n, (A n : Set X)
  let P := ⋃ b : Iio a, (old b : Set X)
  have hd : Disjoint P U := by
    apply disjoint_iUnion_left.mpr
    intro b
    exact (hg b).mono_right subset_closure
  have hsep : Disjoint (closure P) (closure U) :=
    hS.disjoint_clopen_union_closures old A hd
  let H := (C a : Set X) ∩ (⋂ b : Iio a, (C b.val : Set X)) ∩ Uᶜ ∩ (closure P)ᶜ
  have hgd : IsGδ H := by
    apply IsGδ.inter _ isClosed_closure.isOpen_compl.isGδ
    apply IsGδ.inter
    · exact (C a).isOpen.isGδ.inter (IsGδ.iInter_of_isOpen fun b ↦ (C b.val).isOpen)
    · dsimp [U]
      rw [compl_iUnion]
      exact IsGδ.iInter_of_isOpen fun n ↦ (A n).isClopen.compl.isOpen
  have hpH : p ∈ H := by
    refine ⟨⟨⟨hC a, mem_iInter.mpr fun b ↦ hC b.val⟩, ?_⟩, ?_⟩
    · intro hm
      obtain ⟨n, hn⟩ := mem_iUnion.mp hm
      exact hpA n hn
    · exact fun h ↦ disjoint_left.mp hsep h hp
  obtain ⟨x, hx⟩ := (hG H hgd ⟨p, hpH⟩).nonempty
  obtain ⟨E, hE, hxE, hEH⟩ := exists_isClopen_mem_of_isOpen isOpen_interior hx
  have hsub : E ⊆ H := hEH.trans interior_subset
  have hUE : U ⊆ Eᶜ := fun y hyU hyE ↦ (hsub hyE).1.2 hyU
  have hclUE := closure_minimal hUE hE.compl.isClosed
  refine ⟨⟨E, hE⟩, ⟨x, hxE⟩, disjoint_left.mpr (fun _ hE hU ↦ hclUE hU hE),
    fun _ h ↦ (hsub h).1.1.1, fun b ↦ ⟨?_, ?_⟩⟩
  · exact fun _ h ↦ mem_iInter.mp (hsub h).1.1.2 b
  · exact disjoint_left.mpr fun _ hE hb ↦
      (hsub hE).2 (subset_closure (mem_iUnion.mpr ⟨b, hb⟩))

/-- Choose the next piece for a valid history. -/
def next (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) (a : OmegaOne) (old : Iio a → Clopens X) : Clopens X := by
  classical
  exact if hg : Good A old then (exists_step A C hS hG hp hpA hC a old hg).choose else ⊥

/-- The chosen next piece satisfies its defining requirements for every valid history. -/
theorem next_spec (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) (a : OmegaOne) (old : Iio a → Clopens X) (hg : Good A old) :
    StepSpec A C a old (next A C hS hG hp hpA hC a old) := by
  simp only [next, dite_eq_left hg]
  exact (exists_step A C hS hG hp hpA hC a old hg).choose_spec

/-- The omega-one recursion of clopen pieces. -/
def pieces (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) : OmegaOne → Clopens X :=
  wellFounded_lt.fix fun a old ↦ next A C hS hG hp hpA hC a (fun b ↦ old b.val b.property)

/-- Induction proves the full specification of every constructed piece. -/
theorem pieces_spec (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) (a : OmegaOne) :
    StepSpec A C a (fun b : Iio a ↦ pieces A C hS hG hp hpA hC b.val)
      (pieces A C hS hG hp hpA hC a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h a ih =>
    have hg : Good A (fun b : Iio a ↦ pieces A C hS hG hp hpA hC b.val) :=
      fun b ↦ (ih b.val b.property).2.1
    conv_rhs => rw [pieces, WellFounded.fix_eq]
    exact next_spec A C hS hG hp hpA hC a _ hg

/-- The pieces are pairwise disjoint. -/
theorem pieces_pairwise (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a) :
    Pairwise fun a b ↦ Disjoint (pieces A C hS hG hp hpA hC a : Set X)
      (pieces A C hS hG hp hpA hC b : Set X) := by
  intro a b hab
  rcases lt_or_gt_of_ne hab with h | h
  · exact ((pieces_spec A C hS hG hp hpA hC b).2.2.2 ⟨a, h⟩).2.symm
  · exact ((pieces_spec A C hS hG hp hpA hC a).2.2.2 ⟨b, h⟩).2

end PPointClosedConstruction
end TopologyByExample.ClopenPatterns

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.PPointClosedUnion
section _Consolidated_009

/-!
# The closure of the constructed clopen pieces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns.PPointClosedConstruction

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X]
    (A : ℕ → Clopens X) (C : OmegaOne → Clopens X)
    (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X) {p : X}
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a)

/-- Every later piece lies in each earlier prescribed neighborhood. -/
theorem pieces_subset_neighborhood {a b : OmegaOne} (hab : a ≤ b) :
    (pieces A C hS hG hp hpA hC b : Set X) ⊆ C a := by
  rcases hab.eq_or_lt with rfl | hab
  · exact (pieces_spec A C hS hG hp hpA hC _).2.2.1
  · exact ((pieces_spec A C hS hG hp hpA hC b).2.2.2 ⟨a, hab⟩).1

/-- Exhaustion of the point's clopen neighborhoods puts it in the closure of the pieces. -/
theorem mem_closure_pieces (hCov : ∀ U : Clopens X, p ∈ U → ∃ a, C a = U) :
    p ∈ closure (⋃ a, (pieces A C hS hG hp hpA hC a : Set X)) := by
  apply mem_closure_iff.mpr
  intro O hO hpO
  obtain ⟨D, hD, hpD, hDO⟩ := exists_isClopen_mem_of_isOpen hO hpO
  obtain ⟨a, ha⟩ := hCov ⟨D, hD⟩ hpD
  obtain ⟨x, hx⟩ := (pieces_spec A C hS hG hp hpA hC a).1
  have hxD : x ∈ D := by
    have := (pieces_spec A C hS hG hp hpA hC a).2.2.1 hx
    simpa only [ha, Clopens.coe_mk] using this
  exact ⟨x, hDO hxD, mem_iUnion.mpr ⟨a, hx⟩⟩

/-- The closure of the pieces meets the fixed open F-sigma closure only at the
chosen point. -/
theorem closure_pieces_intersection [T1Space X]
    (hCov : ∀ U : Clopens X, p ∈ U → ∃ a, C a = U) :
    closure (⋃ a, (pieces A C hS hG hp hpA hC a : Set X)) ∩
      closure (⋃ n, (A n : Set X)) = {p} := by
  ext y
  constructor
  · rintro ⟨hyE, hyA⟩
    by_contra hne
    obtain ⟨D, hD, hpD, hDy⟩ := exists_isClopen_mem_of_isOpen
      (isClosed_singleton (x := y)).isOpen_compl (Ne.symm hne)
    obtain ⟨m, hm⟩ := hCov ⟨D, hD⟩ hpD
    have hyC : y ∉ C m := by
      intro hy
      rw [hm] at hy
      exact hDy hy rfl
    let : Countable (Iio m) := (OmegaOne.countable_Iio m).to_subtype
    let E := pieces A C hS hG hp hpA hC
    let initial := ⋃ b : Iio m, (E b.val : Set X)
    have hiD : Disjoint initial (⋃ n, (A n : Set X)) := by
      apply disjoint_iUnion_left.mpr
      intro b
      exact ((pieces_spec A C hS hG hp hpA hC b.val).2.1).mono_right subset_closure
    have hiCl : Disjoint (closure initial) (closure (⋃ n, (A n : Set X))) :=
      hS.disjoint_clopen_union_closures (fun b : Iio m ↦ E b.val) A hiD
    have hsub : (⋃ a, (E a : Set X)) ⊆ closure initial ∪ (C m : Set X) := by
      intro x hx
      obtain ⟨a, ha⟩ := mem_iUnion.mp hx
      by_cases ham : a < m
      · exact Or.inl (subset_closure (mem_iUnion.mpr ⟨⟨a, ham⟩, ha⟩))
      · exact Or.inr (pieces_subset_neighborhood A C hS hG hp hpA hC (le_of_not_gt ham) ha)
    have hcl := closure_minimal hsub (isClosed_closure.union (C m).isClosed)
    rcases hcl hyE with hy | hy
    · exact disjoint_left.mp hiCl hy hyA
    · exact hyC hy
  · rintro rfl
    exact ⟨mem_closure_pieces A C hS hG hp hpA hC hCov, hp⟩

/-- The chosen point becomes a P-point in the closure of the clopen pieces. -/
theorem isPPoint_in_closure [T2Space X]
    (hCov : ∀ U : Clopens X, p ∈ U → ∃ a, C a = U) :
    SpecialPoints.IsPPoint
      (⟨p, mem_closure_pieces A C hS hG hp hpA hC hCov⟩ :
        closure (⋃ a, (pieces A C hS hG hp hpA hC a : Set X))) :=
  hS.isPPoint_of_intersection A isClosed_closure _ hp
    (closure_pieces_intersection A C hS hG hp hpA hC hCov)

end TopologyByExample.ClopenPatterns.PPointClosedConstruction

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.OrdinalSquareCorner
section _Consolidated_010

/-!
# A nowhere dense P-set over the ordinal square's corner

The compact ordinal square has weight at most continuum and a nonisolated
P-point at its top corner. Under CH it is a continuous image of the remainder
with nowhere dense corner fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.DeletedOrdinalSquare

/-- The closed first uncountable ordinal is zero-dimensional. -/
instance : ZeroDimensionalSpace (WithTop OmegaOne) :=
  (Homeomorph.zeroDimensionalSpace_iff OmegaOnePlusOne.homeomorphWithTop).mp inferInstance

/-- The top ordinal is a P-point: countably many tail bounds have a countable supremum. -/
theorem isPPoint_top : SpecialPoints.IsPPoint (⊤ : WithTop OmegaOne) := by
  refine ⟨fun S hSc hSn ↦ ?_⟩
  let := hSc.to_subtype
  have hn (U : S) : ∃ a : OmegaOne, Ioi (a : WithTop OmegaOne) ⊆ U.val := by
    obtain ⟨a, ha, hU⟩ := nhds_top_basis.mem_iff.mp (hSn U.val U.property)
    obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.mp ha.ne
    exact ⟨a, hU⟩
  choose a ha using hn
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  apply mem_of_superset (Ioi_mem_nhds (WithTop.coe_lt_top b))
  intro x hx
  apply mem_sInter.mpr
  intro U hU
  exact ha ⟨U, hU⟩ ((WithTop.coe_le_coe.mpr (hb (mem_range_self (⟨U, hU⟩ : S)))).trans_lt hx)

/-- The product corner is a P-point. -/
theorem isPPoint_corner : SpecialPoints.IsPPoint ((⊤, ⊤) : Compactification) := by
  let : CountableInterFilter (𝓝 (⊤ : WithTop OmegaOne)) := isPPoint_top
  change CountableInterFilter (𝓝 ((⊤, ⊤) : Compactification))
  rw [nhds_prod_eq, Filter.prod_eq_inf]
  infer_instance

/-- The corner is not isolated, since it is in the closure of the deleted square. -/
theorem corner_singleton_not_mem_nhds :
    ({((⊤, ⊤) : Compactification)} : Set Compactification) ∉ 𝓝 (⊤, ⊤) := by
  intro hn
  obtain ⟨x, hx, y, hy⟩ := mem_closure_iff_nhds.mp corner_mem_closure _ hn
  exact y.property (hy.trans hx)

/-- The compact ordinal square has weight at most continuum, without CH. -/
theorem weightAtMost_compactification : ClopenPatterns.WeightAtMost Compactification continuum := by
  have hc : #(WithTop OmegaOne) ≤ continuum := by
    change #(Option OmegaOne) ≤ continuum
    rw [mk_option, OrdinalCardinalities.omegaOne,
      add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))]
    exact aleph_one_le_continuum
  have hw := ClopenPatterns.WeightAtMost.order aleph0_le_continuum hc
  exact hw.prod aleph0_le_continuum hw

/-- Under CH the ordinal square is a remainder image with nowhere dense corner fibre. -/
theorem exists_surjection_thin_corner (hCH : continuum.{0} = aleph 1) :
    ∃ f : StoneCechRemainder → Compactification, Continuous f ∧ Function.Surjective f ∧
      _root_.interior (f ⁻¹' {((⊤, ⊤) : Compactification)}) = ∅ :=
  StoneCechRemainder.exists_surjection_thin_fibre_of_ch hCH weightAtMost_compactification
    isPPoint_corner corner_singleton_not_mem_nhds

end TopologyByExample.DeletedOrdinalSquare

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.CollapseClopens
section _Consolidated_011

/-!
# Clopen separation after collapsing a P-set

Separators descend when they contain the entire exceptional fibre or avoid
it. A P-set allows a countable separator to be modified into one of these
two forms without losing either prescribed countable clopen union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace OnePoint
namespace TopologyByExample.ClosedSetCollapse

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- A set containing or avoiding the entire exceptional fibre is saturated. -/
theorem preimage_image_of_saturated {F C : Set X} (hs : F ⊆ C ∨ F ⊆ Cᶜ) :
    collapse F ⁻¹' (collapse F '' C) = C := by
  apply Subset.antisymm _ (subset_preimage_image _ _)
  rintro x ⟨y, hy, he⟩
  by_cases hx : x ∈ F
  · have hyF : y ∈ F := by
      rw [← preimage_infty F]
      change collapse F y = ∞
      rw [he]
      simp [collapse, hx]
    exact hs.elim (fun h ↦ h hx) (fun h ↦ (h hyF hy).elim)
  · have he' : collapse F y = ((⟨x, hx⟩ : ↥(Fᶜ)) : Space F) := by
      simpa only [collapse, dite_eq_right hx] using he
    have hyx : y = x := (collapse_eq_coe_iff F y ⟨x, hx⟩).mp he'
    exact hyx ▸ hy

/-- Saturated clopens descend to clopens of the quotient. -/
theorem isClopen_image [CompactSpace X] [T2Space X] {F : Set X} (hF : IsClosed F)
    (hn : F.Nonempty) (C : Clopens X) (hs : F ⊆ C ∨ F ⊆ (C : Set X)ᶜ) :
    IsClopen (collapse F '' (C : Set X)) := by
  have hq := (isClosedMap hF).isQuotientMap (continuous hF) (surjective hn)
  have he := preimage_image_of_saturated hs
  refine ⟨isClosedMap hF _ C.isClosed, hq.isOpen_preimage.mp ?_⟩
  rw [he]
  exact C.isOpen

/-- Clopen separators can be chosen saturated when the exceptional fibre is a P-set. -/
theorem exists_saturated_separator [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X]
    {F : Set X} (hF : IsClosed F) (hp : SpecialPoints.IsPSet F)
    (hS : ClopenPatterns.CountableSeparation X)
    (A B : ℕ → Clopens (Space F))
    (hd : Disjoint (⋃ n, (A n : Set (Space F))) (⋃ n, (B n : Set (Space F)))) :
    ∃ C : Clopens X, (collapse F ⁻¹' ⋃ n, (A n : Set (Space F))) ⊆ C ∧
      (collapse F ⁻¹' ⋃ n, (B n : Set (Space F))) ⊆ (C : Set X)ᶜ ∧
      (F ⊆ C ∨ F ⊆ (C : Set X)ᶜ) := by
  let A' (n : ℕ) : Clopens X := ⟨collapse F ⁻¹' (A n : Set (Space F)),
    (A n).isClopen.preimage (continuous hF)⟩
  let B' (n : ℕ) : Clopens X := ⟨collapse F ⁻¹' (B n : Set (Space F)),
    (B n).isClopen.preimage (continuous hF)⟩
  have ha : (⋃ n, (A' n : Set X)) = collapse F ⁻¹' ⋃ n, (A n : Set (Space F)) :=
    (preimage_iUnion).symm
  have hb : (⋃ n, (B' n : Set X)) = collapse F ⁻¹' ⋃ n, (B n : Set (Space F)) :=
    (preimage_iUnion).symm
  have hd' : Disjoint (⋃ n, (A' n : Set X)) (⋃ n, (B' n : Set X)) := by
    rw [ha, hb]
    exact hd.preimage _
  obtain ⟨C, hAC, hBC⟩ := hS A' B' hd'
  rw [ha] at hAC
  rw [hb] at hBC
  by_cases hiA : ∞ ∈ ⋃ n, (A n : Set (Space F))
  · refine ⟨C, hAC, hBC, Or.inl ?_⟩
    intro x hx
    apply hAC
    simpa [collapse, hx] using hiA
  by_cases hiB : ∞ ∈ ⋃ n, (B n : Set (Space F))
  · refine ⟨C, hAC, hBC, Or.inr ?_⟩
    intro x hx
    apply hBC
    simpa [collapse, hx] using hiB
  obtain ⟨W, hFW, hW⟩ := hp.exists_clopen_avoiding hF.isCompact (fun n ↦ A' n ⊔ B' n) (by
    intro n
    apply disjoint_left.mpr
    intro x hx hxn
    have hc : collapse F x = ∞ := by simp [collapse, hx]
    rcases hxn with hn | hn
    · apply hiA
      exact mem_iUnion.mpr ⟨n, by simpa only [A', Clopens.coe_mk, mem_preimage, hc] using hn⟩
    · apply hiB
      exact mem_iUnion.mpr ⟨n, by simpa only [B', Clopens.coe_mk, mem_preimage, hc] using hn⟩)
  refine ⟨C ⊓ Wᶜ, ?_, ?_, Or.inr ?_⟩
  · intro x hx
    refine ⟨hAC hx, fun hxW ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact Set.disjoint_left.mp hW hxW (mem_iUnion.mpr ⟨n, Or.inl hn⟩)
  · intro x hx hxc
    exact hBC hx hxc.1
  · intro x hx hxc
    exact hxc.2 (hFW hx)

/-- Collapsing a nonempty closed P-set preserves countable clopen separation. -/
theorem countableSeparation [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X]
    {F : Set X} (hF : IsClosed F) (hn : F.Nonempty) (hp : SpecialPoints.IsPSet F)
    (hS : ClopenPatterns.CountableSeparation X) : ClopenPatterns.CountableSeparation (Space F) := by
  intro A B hd
  obtain ⟨C, hAC, hBC, hs⟩ := exists_saturated_separator hF hp hS A B hd
  refine ⟨⟨collapse F '' (C : Set X), isClopen_image hF hn C hs⟩, ?_, ?_⟩
  · intro y hy
    obtain ⟨x, rfl⟩ := surjective hn y
    exact ⟨x, hAC hy, rfl⟩
  · rintro y hy ⟨x, hx, rfl⟩
    exact hBC hy hx

end TopologyByExample.ClosedSetCollapse

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.CollapseParovicenko
section _Consolidated_012

/-!
# Collapsing a nowhere dense P-set preserves the CH remainder

The open complement supplies infinite G-delta interiors, including in sets
meeting the collapsed point. Pullback of clopens bounds the quotient weight.
Together with countable clopen separation these are the exact hypotheses
needed for the existing CH reconstruction theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal OnePoint
namespace TopologyByExample

namespace ClopenPatterns

/-- All clopens form a base, so their cardinality bounds the weight. -/
theorem WeightAtMost.of_cardinal_clopens {X : Type} [TopologicalSpace X]
    [ZeroDimensionalSpace X] {κ : Cardinal} (hc : #(Clopens X) ≤ κ) : WeightAtMost X κ := by
  have he : (range fun C : Clopens X ↦ (C : Set X)) = {S : Set X | IsClopen S} := by
    ext S
    exact ⟨fun ⟨C, he⟩ ↦ he ▸ C.isClopen, fun h ↦ ⟨⟨S, h⟩, rfl⟩⟩
  refine ⟨range (fun C : Clopens X ↦ (C : Set X)), ?_, mk_range_le.trans hc⟩
  rw [he]
  exact isTopologicalBasis_isClopen

/-- A continuous surjection onto a zero-dimensional space bounds its weight by source clopens. -/
theorem WeightAtMost.of_continuous_surjective {X Y : Type}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [ZeroDimensionalSpace Y]
    {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hw : WeightAtMost X κ)
    {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f) : WeightAtMost Y κ := by
  let g : Clopens Y → Clopens X := fun U ↦ ⟨f ⁻¹' (U : Set Y), U.isClopen.preimage hf⟩
  have hg : Function.Injective g := by
    intro U V he
    apply Clopens.ext
    exact hs.preimage_injective (congrArg (fun C : Clopens X ↦ (C : Set X)) he)
  exact WeightAtMost.of_cardinal_clopens
    ((mk_le_of_injective hg).trans (cardinal_clopens_le hκ hw))

end ClopenPatterns
namespace ClosedSetCollapse
open ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- A nowhere dense exceptional set does not destroy infinite G-delta interiors. -/
theorem infiniteGdeltaInterior {F : Set X} (hF : IsClosed F) (hn : F.Nonempty)
    (hi : interior F = ∅) (hG : InfiniteGdeltaInterior X) :
    InfiniteGdeltaInterior (Space F) := by
  intro S hS hSn
  have hpre : (collapse F ⁻¹' S).Nonempty := by
    obtain ⟨y, hy⟩ := hSn
    obtain ⟨x, rfl⟩ := surjective hn y
    exact ⟨x, hy⟩
  have hinf := hG _ (hS.preimage (continuous hF)) hpre
  have hout : ∃ x ∈ interior (collapse F ⁻¹' S), x ∉ F := by
    by_contra! h
    have he : interior (collapse F ⁻¹' S) ⊆ interior F := by
      simpa only [interior_interior] using interior_mono h
    rw [hi] at he
    exact hinf.nonempty.ne_empty (subset_empty_iff.mp he)
  obtain ⟨x, hx, hxF⟩ := hout
  have hcomp : InfiniteGdeltaInterior ↥(Fᶜ) :=
    InfiniteGdeltaInterior.of_isOpenEmbedding hF.isOpen_compl.isOpenEmbedding_subtypeVal hG
  apply InfiniteGdeltaInterior.interior_of_openEmbedding OnePoint.isOpenEmbedding_coe hcomp hS
  refine ⟨⟨x, hxF⟩, ?_⟩
  have hxs := interior_subset hx
  simpa only [mem_preimage, collapse, dite_eq_right hxF] using hxs

/-- Under CH the quotient of the remainder by a nonempty nowhere dense closed P-set
is again homeomorphic to the remainder, and the collapsed point is a P-point. -/
theorem exists_homeomorph_remainder (hCH : continuum.{0} = aleph 1)
    {F : Set StoneCechRemainder} (hF : IsClosed F) (hn : F.Nonempty)
    (hp : SpecialPoints.IsPSet F) (hi : interior F = ∅) :
    Nonempty (Space F ≃ₜ StoneCechRemainder) ∧ SpecialPoints.IsPPoint (∞ : Space F) := by
  let := locallyCompact_compl hF
  refine ⟨?_, isPPoint_infty hF hn hp⟩
  apply nonempty_homeomorph_of_ch hCH
    (countableSeparation hF hn hp StoneCechRemainder.countableSeparation)
    (infiniteGdeltaInterior hF hn hi StoneCechRemainder.infiniteGdeltaInterior)
    StoneCechRemainder.countableSeparation StoneCechRemainder.infiniteGdeltaInterior
    _ StoneCechRemainder.weightAtMost_continuum
  exact WeightAtMost.of_continuous_surjective aleph0_le_continuum
    StoneCechRemainder.weightAtMost_continuum (continuous hF) (surjective hn)

end ClosedSetCollapse
end TopologyByExample

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.CollapseOnePoint
section _Consolidated_013

/-!
# The canonical collapse quotient as a one-point compactification

The one-point model used for a compact closed-set collapse is identified
with the existing quotient carrier, with the quotient maps commuting.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace OnePoint
namespace TopologyByExample.ClosedSetCollapse

variable {X : Type*} [TopologicalSpace X]

/-- The collapse function factors through the canonical quotient relation. -/
def fromQuotient (F : Set X) : Collapse F → Space F :=
  Quotient.lift (collapse F) (by
    rintro x y (rfl | ⟨hx, hy⟩)
    · rfl
    · simp only [collapse, dite_eq_left hx, dite_eq_left hy])

omit [TopologicalSpace X] in
/-- The factorization commutes with the quotient map. -/
theorem fromQuotient_mk (F : Set X) (x : X) :
    fromQuotient F (Collapse.mk F x) = collapse F x := rfl

/-- The canonical quotient and the one-point complement model are homeomorphic. -/
def homeomorphQuotient [CompactSpace X] [T2Space X] {F : Set X}
    (hF : IsClosed F) (hn : F.Nonempty) : Collapse F ≃ₜ Space F := by
  let := locallyCompact_compl hF
  have hi : Function.Injective (fromQuotient F) := by
    intro a b hab
    obtain ⟨x, rfl⟩ := Collapse.surjective_mk a
    obtain ⟨y, rfl⟩ := Collapse.surjective_mk b
    change collapse F x = collapse F y at hab
    by_cases hx : x ∈ F
    · have hy : y ∈ F := by
        rw [← preimage_infty F]
        change collapse F y = ∞
        rw [← hab]
        simp [collapse, hx]
      exact Collapse.mk_eq_mk_of_mem hx hy
    · have he : y = x := (collapse_eq_coe_iff F y ⟨x, hx⟩).mp
        (hab.symm.trans (collapse_compl F ⟨x, hx⟩))
      exact congrArg (Collapse.mk F) he.symm
  have hs : Function.Surjective (fromQuotient F) := by
    intro y
    obtain ⟨x, rfl⟩ := surjective hn y
    exact ⟨Collapse.mk F x, rfl⟩
  have hc : Continuous (fromQuotient F) :=
    Collapse.isQuotientMap_mk.continuous_iff.mpr (continuous hF)
  exact (Equiv.ofBijective (fromQuotient F) ⟨hi, hs⟩).toHomeomorphOfContinuousClosed
    hc hc.isClosedMap

/-- The homeomorphism preserves the collapse of every ambient point. -/
theorem homeomorphQuotient_mk [CompactSpace X] [T2Space X] {F : Set X}
    (hF : IsClosed F) (hn : F.Nonempty) (x : X) :
    homeomorphQuotient hF hn (Collapse.mk F x) = collapse F x := rfl

end TopologyByExample.ClosedSetCollapse

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.ClosedPPointCopies
section _Consolidated_014

/-!
# Closed copies of the remainder through a prescribed point

Under CH, every point of N* belongs to a closed copy of N* in which it is a
P-point. The copy is the remainder of the constructed omega-one family of
selected points, not the larger closure of all its clopen pieces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.StoneCechRemainder
open ClopenPatterns

/-- A non-P-point lies in a closed remainder copy where it becomes a P-point. -/
theorem exists_closed_pPoint_copy_of_not_pPoint (hCH : continuum.{0} = aleph 1)
    (p : StoneCechRemainder) (hpn : ¬SpecialPoints.IsPPoint p) :
    ∃ K : Set StoneCechRemainder, IsClosed K ∧ Nonempty (K ≃ₜ StoneCechRemainder) ∧
      ∃ hpK : p ∈ K, SpecialPoints.IsPPoint (⟨p, hpK⟩ : K) := by
  classical
  obtain ⟨A, hpA, hpnA⟩ := exists_clopen_sequence_of_not_pPoint hpn
  obtain ⟨C, hpC, hCov⟩ := exists_clopen_nhds_enumeration_of_ch hCH weightAtMost_continuum p
  let E := PPointClosedConstruction.pieces A C
    countableSeparation infiniteGdeltaInterior hpA hpnA hpC
  have hspec (a) := PPointClosedConstruction.pieces_spec A C
    countableSeparation infiniteGdeltaInterior hpA hpnA hpC a
  let f (a : OmegaOne) : StoneCechRemainder := (hspec a).1.choose
  have hf (a) : f a ∈ E a := (hspec a).1.choose_spec
  have hpair : Pairwise fun a b ↦ Disjoint (E a : Set StoneCechRemainder) (E b) :=
    PPointClosedConstruction.pieces_pairwise A C
      countableSeparation infiniteGdeltaInterior hpA hpnA hpC
  have htail (a b : OmegaOne) (hab : a ≤ b) : f b ∈ C a :=
    PPointClosedConstruction.pieces_subset_neighborhood A C
      countableSeparation infiniteGdeltaInterior hpA hpnA hpC hab (hf b)
  let K := closure (range f) \ range f
  let Y := closure (⋃ a, (E a : Set StoneCechRemainder))
  have hpcl : p ∈ closure (range f) := by
    apply mem_closure_iff.mpr
    intro O hO hpO
    obtain ⟨D, hD, hpD, hDO⟩ := exists_isClopen_mem_of_isOpen hO hpO
    obtain ⟨a, ha⟩ := hCov ⟨D, hD⟩ hpD
    have hfD : f a ∈ D := by
      have hm := htail a a le_rfl
      rw [ha] at hm
      exact hm
    exact ⟨f a, hDO hfD, mem_range_self a⟩
  have hpnf : p ∉ range f := by
    rintro ⟨a, ha⟩
    exact disjoint_left.mp (hspec a).2.1 (hf a) (ha.symm ▸ hpA)
  have hpK : p ∈ K := ⟨hpcl, hpnf⟩
  let pK : K := ⟨p, hpK⟩
  have hKY : K ⊆ Y := by
    apply (sdiff_subset : K ⊆ closure (range f)).trans
    apply closure_mono
    rintro _ ⟨a, rfl⟩
    exact mem_iUnion.mpr ⟨a, hf a⟩
  have hpY : p ∈ Y := hKY hpK
  have hpYP : SpecialPoints.IsPPoint (⟨p, hpY⟩ : Y) :=
    PPointClosedConstruction.isPPoint_in_closure A C
      countableSeparation infiniteGdeltaInterior hpA hpnA hpC hCov
  have hpKP : SpecialPoints.IsPPoint pK :=
    hpYP.of_isInducing (IsEmbedding.inclusion hKY).isInducing
  have hKclosed : IsClosed K := isClosed_separated_remainder f E hf hpair
  let : CompactSpace K := isCompact_iff_compactSpace.mp hKclosed.isCompact
  let : Nonempty K := ⟨pK⟩
  have hKS : CountableSeparation K := countableSeparation.closed hKclosed
  have hKG : InfiniteGdeltaInterior K :=
    infiniteGdeltaInterior_ordinal_remainder countableSeparation f E hf hpair C pK hCov htail hpKP
  have hKw : WeightAtMost K continuum :=
    weightAtMost_continuum.of_isInducing IsInducing.subtypeVal
  have hhomeo : Nonempty (K ≃ₜ StoneCechRemainder) :=
    nonempty_homeomorph_of_ch hCH hKS hKG countableSeparation infiniteGdeltaInterior
      hKw weightAtMost_continuum
  exact ⟨K, hKclosed, hhomeo, hpK, hpKP⟩

/-- Under CH every remainder point belongs to a closed copy of the remainder
in which it is a P-point. -/
theorem exists_closed_pPoint_copy (hCH : continuum.{0} = aleph 1) (p : StoneCechRemainder) :
    ∃ K : Set StoneCechRemainder, IsClosed K ∧ Nonempty (K ≃ₜ StoneCechRemainder) ∧
      ∃ hpK : p ∈ K, SpecialPoints.IsPPoint (⟨p, hpK⟩ : K) := by
  by_cases hp : SpecialPoints.IsPPoint p
  · exact ⟨univ, isClosed_univ, ⟨Homeomorph.Set.univ _⟩, mem_univ _,
      hp.of_isInducing IsInducing.subtypeVal⟩
  · exact exists_closed_pPoint_copy_of_not_pPoint hCH p hp

end TopologyByExample.StoneCechRemainder

end
end _Consolidated_014

-- Source: TopologyByExample.Theorems.CHPunctureNonnormal
section _Consolidated_015

/-!
# Under CH every puncture of the remainder is nonnormal

A constructed surjection onto the compact ordinal square has a nowhere
dense P-set as its corner fibre. Collapsing this fibre gives another copy
of the remainder with a P-point whose puncture maps properly onto the
deleted ordinal square. P-point homogeneity and the closed-copy theorem
then give the result at every point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal OnePoint
namespace TopologyByExample.StoneCechRemainder
open SpecialPoints

/-- A remainder surjection onto the ordinal square has a nonnormal corner-fibre complement. -/
theorem not_normalSpace_corner_complement
    {f : StoneCechRemainder → DeletedOrdinalSquare.Compactification}
    (hf : Continuous f) (hs : Function.Surjective f) :
    ¬NormalSpace ↥((f ⁻¹' {((⊤, ⊤) : DeletedOrdinalSquare.Compactification)})ᶜ) := by
  intro hn
  let S : Set DeletedOrdinalSquare.Compactification := {(⊤, ⊤)}ᶜ
  let : NormalSpace ↥(f ⁻¹' S) := hn
  have hp := isProperMap_restrictPreimage_of_compact hf S
  have hsur := hs.restrictPreimage S
  have : NormalSpace DeletedOrdinalSquare :=
    normalSpace_of_closed_continuous_surjective hp.continuous hp.isClosedMap hsur
  exact DeletedOrdinalSquare.not_normalSpace this

/-- Under CH at least one P-point has a nonnormal puncture. -/
theorem exists_pPoint_nonnormal_puncture (hCH : continuum.{0} = aleph 1) :
    ∃ p : StoneCechRemainder, IsPPoint p ∧ ¬NormalSpace (Punctured p) := by
  obtain ⟨f, hf, hs, hi⟩ := DeletedOrdinalSquare.exists_surjection_thin_corner hCH
  let F := f ⁻¹' {((⊤, ⊤) : DeletedOrdinalSquare.Compactification)}
  have hF : IsClosed F := isClosed_singleton.preimage hf
  have hn : F.Nonempty := by
    obtain ⟨x, hx⟩ := hs (⊤, ⊤)
    exact ⟨x, hx⟩
  have hp : IsPSet F := DeletedOrdinalSquare.isPPoint_corner.isPSet_fibre hf hf.isClosedMap
  obtain ⟨⟨e⟩, hpe⟩ := ClosedSetCollapse.exists_homeomorph_remainder hCH hF hn hp hi
  refine ⟨e ∞, hpe.homeomorph e, ?_⟩
  intro hnormal
  let ep := puncturedHomeomorph e ∞
  have : NormalSpace (Punctured (∞ : ClosedSetCollapse.Space F)) := ep.symm.normalSpace
  have : NormalSpace ↥(Fᶜ) := (onePointPunctureHomeomorph ↥(Fᶜ)).symm.normalSpace
  exact not_normalSpace_corner_complement hf hs this

/-- Under CH removing any P-point leaves a nonnormal space. -/
theorem not_normalSpace_pPoint_puncture (hCH : continuum.{0} = aleph 1)
    {p : StoneCechRemainder} (hp : IsPPoint p) : ¬NormalSpace (Punctured p) := by
  obtain ⟨q, hq, hqn⟩ := exists_pPoint_nonnormal_puncture hCH
  obtain ⟨e, he⟩ := exists_homeomorph_pPoints hCH hp hq
  intro hn
  have hnorm : NormalSpace (Punctured (e p)) := (puncturedHomeomorph e p).normalSpace
  rw [he] at hnorm
  exact hqn hnorm

/-- Assuming CH, deleting any point of the canonical remainder gives a nonnormal space. -/
theorem not_normalSpace_puncture_of_ch (hCH : continuum.{0} = aleph 1)
    (p : StoneCechRemainder) : ¬NormalSpace (Punctured p) := by
  obtain ⟨K, hK, ⟨e⟩, hpK, hpp⟩ := exists_closed_pPoint_copy hCH p
  intro hn
  have : NormalSpace (Punctured (⟨p, hpK⟩ : K)) := normalSpace_closed_puncture hK hpK
  have hnorm : NormalSpace (Punctured (e ⟨p, hpK⟩)) :=
    (puncturedHomeomorph e ⟨p, hpK⟩).normalSpace
  exact not_normalSpace_pPoint_puncture hCH (hpp.homeomorph e) hnorm

end TopologyByExample.StoneCechRemainder

end
end _Consolidated_015

-- Source: TopologyByExample.Theorems.CardinalityOnlyMainClosures
section _Consolidated_016

/-!
# Cardinality closures for base spaces

This file provides Lean proofs closing the remaining main-property cardinality cells
(`cardinality-c`, `cardinality-less-than-c`, and `cardinality-at-most-2-to-c`) for
base spaces whose only remaining unknown main properties are cardinality properties.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function TopologicalSpace Filter Topology
open scoped Cardinal

namespace TopologyByExample.CardinalityOnlyMainClosures

/-! ## General helper lemmas -/

/-- Under CH, every uncountable type of cardinality at most `𝔠` has cardinality `𝔠`. -/
theorem mk_eq_continuum_of_ch_of_not_countable_of_le {X : Type}
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (hnc : ¬ Countable X) (hle : #X ≤ 𝔠) : #X = 𝔠 := by
  have hgt : ℵ₀ < #X := by
    by_contra h
    exact hnc (Cardinal.mk_le_aleph0_iff.1 (not_lt.1 h))
  have hge : ℵ₁ ≤ #X := Cardinal.aleph_one_le_iff.2 hgt
  exact le_antisymm hle (hCH ▸ hge)

/-- If `#X = ℵ₁` and CH fails, then `#X < 𝔠`. -/
theorem mk_lt_continuum_of_eq_aleph_one_of_not_ch {X : Type}
    (hcard : #X = ℵ₁) (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) : #X < 𝔠 := by
  rw [hcard]
  exact lt_of_le_of_ne Cardinal.aleph_one_le_continuum hnotCH.symm

/-- Every nontrivial connected compact Hausdorff space has cardinality at least `𝔠`. -/
theorem continuum_le_mk_of_connected_compact_t2 {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [ConnectedSpace X] [Nontrivial X] : 𝔠 ≤ #X := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨f, hf0, hf1, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := a)) (isClosed_singleton (x := b))
    (Set.disjoint_singleton.2 hab)
  have hsub : Icc (0 : ℝ) 1 ⊆ range f := by
    have hconn : IsPreconnected (range f) := by
      rw [← image_univ]
      exact isPreconnected_univ.image f f.continuous.continuousOn
    have h0 : (0 : ℝ) ∈ range f := ⟨a, hf0 (mem_singleton a)⟩
    have h1 : (1 : ℝ) ∈ range f := ⟨b, hf1 (mem_singleton b)⟩
    exact hconn.Icc_subset h0 h1
  calc
    𝔠 = #(Icc (0 : ℝ) 1) := (Cardinal.mk_Icc_real zero_lt_one).symm
    _ ≤ #(range f) := Cardinal.mk_le_mk_of_subset hsub
    _ ≤ #X := Cardinal.mk_range_le

/-- The compact Suslin interval `SuslinCantorCone.Height L` has cardinality at least `𝔠`. -/
theorem continuum_le_mk_suslinBase (L : SuslinLine.StandardLine) :
    𝔠 ≤ #(SuslinDoubleArrow.Base L) := by
  have : CompactSpace (SuslinDoubleArrow.Base L) := inferInstance
  have : T2Space (SuslinDoubleArrow.Base L) := inferInstance
  have : ConnectedSpace (SuslinDoubleArrow.Base L) := inferInstance
  have : Nontrivial (SuslinDoubleArrow.Base L) :=
    ⟨⟨⊥, ⊤, ne_of_lt (SuslinDoubleArrow.bot_lt_top_base L)⟩⟩
  exact continuum_le_mk_of_connected_compact_t2

/-- In a compact Hausdorff space with no nontrivial convergent sequence, every infinite closed
subset contains two disjoint infinite closed subsets. -/
private theorem exists_disjoint_infinite_isClosed_subsets {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hno : ¬ HasNontrivialConvergentSequence X)
    {F : Set X} (hFc : IsClosed F) (hFinf : F.Infinite) :
    ∃ F₀ F₁ : Set X, IsClosed F₀ ∧ IsClosed F₁ ∧ F₀ ⊆ F ∧ F₁ ⊆ F ∧
      Disjoint F₀ F₁ ∧ F₀.Infinite ∧ F₁.Infinite := by
  classical
  have exists_acc_of_inf : ∀ {S : Set X}, IsClosed S → S.Infinite →
      ∃ x ∈ S, ∀ U, IsOpen U → x ∈ U → (S ∩ U).Infinite := by
    intro S hSc hSinf
    by_contra hnone
    push Not at hnone
    have hcov : S ⊆ ⋃ x : S, (Classical.choose (hnone x.val x.property)) := fun x hx ↦
      mem_iUnion.2 ⟨⟨x, hx⟩, (Classical.choose_spec (hnone x hx)).2.1⟩
    obtain ⟨t, ht⟩ := hSc.isCompact.elim_finite_subcover
      (fun x : S ↦ Classical.choose (hnone x.val x.property))
      (fun x ↦ (Classical.choose_spec (hnone x.val x.property)).1) hcov
    have hfin : S.Finite := by
      refine (t.finite_toSet.biUnion fun x _ ↦
        (Classical.choose_spec (hnone x.val x.property)).2.2).subset ?_
      intro y hy
      obtain ⟨x, hxt, hyU⟩ := mem_iUnion₂.1 (ht hy)
      exact mem_iUnion₂.2 ⟨x, hxt, hy, hyU⟩
    exact hSinf hfin
  obtain ⟨x₀, hx₀F, hx₀⟩ := exists_acc_of_inf hFc hFinf
  have hex2 : ∃ x₁ ∈ F, x₁ ≠ x₀ ∧ ∀ U, IsOpen U → x₁ ∈ U → (F ∩ U).Infinite := by
    by_contra huniq
    push Not at huniq
    have hinf_diff : (F \ {x₀}).Infinite := hFinf.sdiff (finite_singleton x₀)
    have : Infinite ↥(F \ {x₀}) := hinf_diff.to_subtype
    let seq : ℕ ↪ ↥(F \ {x₀}) := Infinite.natEmbedding ↥(F \ {x₀})
    apply hno
    refine ⟨fun n ↦ (seq n).val, x₀, fun m n h ↦ seq.injective (Subtype.ext h), ?_⟩
    rw [tendsto_nhds]
    intro U hUo hx₀U
    have hrest_closed : IsClosed (F \ U) := hFc.sdiff hUo
    have hrest_fin : (F \ U).Finite := by
      by_contra hrest_inf
      obtain ⟨x₁, hx₁, hx₁acc⟩ := exists_acc_of_inf hrest_closed hrest_inf
      have hx₁ne : x₁ ≠ x₀ := fun h ↦ hx₁.2 (h ▸ hx₀U)
      obtain ⟨V, hVo, hx₁V, hVfin⟩ := huniq x₁ hx₁.1 hx₁ne
      exact hx₁acc V hVo hx₁V (hVfin.subset fun z ⟨hz1, hz2⟩ ↦ ⟨hz1.1, hz2⟩)
    have hbad : {n : ℕ | (seq n).val ∉ U}.Finite :=
      (hrest_fin.preimage (fun m _ n _ hmn ↦ seq.injective (Subtype.ext hmn))).subset
        fun n hn ↦ ⟨(seq n).property.1, hn⟩
    obtain ⟨N, hN⟩ := hbad.bddAbove
    exact Filter.eventually_atTop.2 ⟨N + 1, fun n hn ↦ by
      by_contra hnu
      exact absurd (hN hnu) (by omega)⟩
  obtain ⟨x₁, hx₁F, hx₁ne, hx₁⟩ := hex2
  obtain ⟨U₀, U₁, hU₀o, hU₁o, hx₀U₀, hx₁U₁, hdisjU⟩ := t2_separation hx₁ne.symm
  obtain ⟨K₀, hK₀nhds, hK₀c, hK₀U₀⟩ := exists_mem_nhds_isClosed_subset (hU₀o.mem_nhds hx₀U₀)
  obtain ⟨K₁, hK₁nhds, hK₁c, hK₁U₁⟩ := exists_mem_nhds_isClosed_subset (hU₁o.mem_nhds hx₁U₁)
  obtain ⟨V₀, hV₀K₀, hV₀o, hx₀V₀⟩ := mem_nhds_iff.1 hK₀nhds
  obtain ⟨V₁, hV₁K₁, hV₁o, hx₁V₁⟩ := mem_nhds_iff.1 hK₁nhds
  refine ⟨F ∩ K₀, F ∩ K₁, hFc.inter hK₀c, hFc.inter hK₁c, inter_subset_left, inter_subset_left,
    hdisjU.mono (inter_subset_right.trans hK₀U₀) (inter_subset_right.trans hK₁U₁),
    (hx₀ V₀ hV₀o hx₀V₀).mono (inter_subset_inter_right F hV₀K₀),
    (hx₁ V₁ hV₁o hx₁V₁).mono (inter_subset_inter_right F hV₁K₁)⟩

/-- Every infinite compact Hausdorff space with no nontrivial convergent sequence has cardinality
at least `𝔠`. -/
theorem continuum_le_mk_of_compact_t2_no_conv_seq {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Infinite X] (hno : ¬ HasNontrivialConvergentSequence X) :
    𝔠 ≤ #X := by
  classical
  let Good := {F : Set X // IsClosed F ∧ F.Infinite}
  let splitLeft : Good → Good := fun F ↦
    let h := exists_disjoint_infinite_isClosed_subsets hno F.property.1 F.property.2
    ⟨h.choose, h.choose_spec.choose_spec.1, h.choose_spec.choose_spec.2.2.2.2.2.1⟩
  let splitRight : Good → Good := fun F ↦
    let h := exists_disjoint_infinite_isClosed_subsets hno F.property.1 F.property.2
    ⟨h.choose_spec.choose, h.choose_spec.choose_spec.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2⟩
  have hL_sub : ∀ F : Good, (splitLeft F).val ⊆ F.val := fun F ↦
    (exists_disjoint_infinite_isClosed_subsets hno F.property.1
      F.property.2).choose_spec.choose_spec.2.2.1
  have hR_sub : ∀ F : Good, (splitRight F).val ⊆ F.val := fun F ↦
    (exists_disjoint_infinite_isClosed_subsets hno F.property.1
      F.property.2).choose_spec.choose_spec.2.2.2.1
  have hLR_disj : ∀ F : Good, Disjoint (splitLeft F).val (splitRight F).val := fun F ↦
    (exists_disjoint_infinite_isClosed_subsets hno F.property.1
      F.property.2).choose_spec.choose_spec.2.2.2.2.1
  let root : Good := ⟨Set.univ, isClosed_univ, infinite_univ⟩
  let tree : (ℕ → Bool) → ℕ → Good := fun b ↦
    Nat.rec root fun n cur ↦ if b n then splitRight cur else splitLeft cur
  have htree_anti : ∀ b : ℕ → Bool, Antitone fun n ↦ (tree b n).val := by
    intro b
    refine antitone_nat_of_succ_le fun n ↦ ?_
    change (if b n then splitRight (tree b n) else splitLeft (tree b n)).val ⊆ (tree b n).val
    split_ifs
    · exact hR_sub _
    · exact hL_sub _
  have hne : ∀ b : ℕ → Bool, (⋂ n, (tree b n).val).Nonempty := fun b ↦
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ (tree b n).val)
      (fun n ↦ htree_anti b (Nat.le_succ n))
      (fun n ↦ (tree b n).property.2.nonempty)
      (tree b 0).property.1.isCompact
      (fun n ↦ (tree b n).property.1)
  choose Φ hΦ using hne
  have hΦ_inj : Injective Φ := by
    intro b₁ b₂ hEq
    by_contra hne_b
    have hex : ∃ n, b₁ n ≠ b₂ n := by
      by_contra hall; push Not at hall; exact hne_b (funext hall)
    let n := Nat.find hex
    have hn_ne : b₁ n ≠ b₂ n := Nat.find_spec hex
    have hprefix : ∀ k ≤ n, tree b₁ k = tree b₂ k := by
      intro k hk
      induction k with
      | zero => rfl
      | succ m ih =>
        have hm : m < n := Nat.lt_of_succ_le hk
        have hbm : b₁ m = b₂ m := not_not.1 (Nat.find_min hex hm)
        change (if b₁ m then splitRight (tree b₁ m) else splitLeft (tree b₁ m)) =
          (if b₂ m then splitRight (tree b₂ m) else splitLeft (tree b₂ m))
        rw [hbm, ih (le_of_lt hm)]
    have hsame : tree b₁ n = tree b₂ n := hprefix n le_rfl
    have h1 : Φ b₁ ∈ (tree b₁ (n + 1)).val := mem_iInter.1 (hΦ b₁) (n + 1)
    have h2 : Φ b₁ ∈ (tree b₂ (n + 1)).val := hEq ▸ mem_iInter.1 (hΦ b₂) (n + 1)
    change Φ b₁ ∈ (if b₁ n then splitRight (tree b₁ n) else splitLeft (tree b₁ n)).val at h1
    change Φ b₁ ∈ (if b₂ n then splitRight (tree b₂ n) else splitLeft (tree b₂ n)).val at h2
    rw [← hsame] at h2
    cases hb1 : b₁ n <;> cases hb2 : b₂ n
    · exact hn_ne (hb1.trans hb2.symm)
    · simp only [hb1, Bool.false_eq_true, ite_false] at h1
      simp only [hb2, ite_true] at h2
      exact disjoint_left.1 (hLR_disj (tree b₁ n)) h1 h2
    · simp only [hb1, ite_true] at h1
      simp only [hb2, Bool.false_eq_true, ite_false] at h2
      exact disjoint_left.1 (hLR_disj (tree b₁ n)) h2 h1
    · exact hn_ne (hb1.trans hb2.symm)
  have hcantor : #(ℕ → Bool) = 𝔠 := by
    rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.two_power_aleph0]
  exact hcantor ▸ Cardinal.mk_le_of_injective hΦ_inj

/-! ## 1. `cantor-cube-omega-one` -/

/-- `{0, 1}^{ω₁}` does not have cardinality strictly less than `𝔠`. -/
theorem cantorCubeOmegaOne_not_cardinalityLessThanContinuum :
    ¬ #(CantorCubeOmegaOne.Space) < 𝔠 := by
  have hge : 𝔠 ≤ #(CantorCubeOmegaOne.Space) := by
    change 𝔠 ≤ #(OmegaOne → Bool)
    rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id,
      OrdinalCardinalities.omegaOne, ← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left (by norm_num) (le_of_lt Cardinal.aleph0_lt_aleph_one)
  exact not_lt_of_ge hge

/-- Under `2^{ℵ₁} = 𝔠`, `{0, 1}^{ω₁}` has cardinality `𝔠`. -/
theorem cantorCubeOmegaOne_cardinalityContinuum_of_two_pow_aleph_one
    (h : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    #(CantorCubeOmegaOne.Space) = 𝔠 := by
  change #(OmegaOne → Bool) = 𝔠
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id,
    OrdinalCardinalities.omegaOne]
  exact h

/-- Under `2^{ℵ₁} ≠ 𝔠`, `{0, 1}^{ω₁}` does not have cardinality `𝔠`. -/
theorem cantorCubeOmegaOne_not_cardinalityContinuum_of_two_pow_aleph_one_ne
    (h : ¬ ((2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) :
    ¬ (#(CantorCubeOmegaOne.Space) = 𝔠) := by
  change ¬ (#(OmegaOne → Bool) = 𝔠)
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id,
    OrdinalCardinalities.omegaOne]
  exact h

/-! ## 2. `cantor-cube-two-to-c` -/

/-- `{0, 1}^{2^𝔠}` has cardinality strictly greater than `2^𝔠`. -/
theorem cantorCubeTwoToC_not_cardinalityAtMostTwoToC :
    ¬ (#(CantorCubeTwoToC.Space) ≤ 2 ^ 𝔠) := by
  change ¬ (#(Set ℝ → Bool) ≤ 2 ^ 𝔠)
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_set, Cardinal.mk_real,
    Cardinal.lift_id, Cardinal.lift_id]
  exact not_le_of_gt (Cardinal.cantor (2 ^ 𝔠))

/-! ## 3. `ch-compact-s-space` -/

/-- Under CH, the compact S-space has cardinality `𝔠`. -/
theorem chCompactSSpace_cardinalityContinuum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(CHCompactSSpace.Space hCH) = 𝔠 := by
  have hge : 𝔠 ≤ #(CHCompactSSpace.Space hCH) := by
    have hcantor : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.two_power_aleph0]
    exact hcantor ▸ Cardinal.mk_le_of_injective (CHCompactSSpace.inrPt_injective (hCH := hCH))
  exact le_antisymm (CHCompactSSpace.cardinalityAtMostContinuum (hCH := hCH)) hge

/-! ## 4. `ch-sequential-scattered-s` -/

/-- Under CH, the sequential scattered S-space has cardinality `𝔠`. -/
theorem chSequentialScatteredS_cardinalityContinuum
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(ChSequentialScatteredS.Space hCH) = 𝔠 :=
  mk_eq_continuum_of_ch_of_not_countable_of_le hCH
    (ChSequentialScatteredS.not_countable hCH)
    (ChSequentialScatteredS.cardinalityAtMostContinuum hCH)

/-! ## 5. `closed-ordinal-c-plus` -/

/-- `[0, 𝔠⁺]` has cardinality at most `2^𝔠`. -/
theorem closedOrdinalCPlus_cardinalityAtMostTwoToC :
    #(ClosedOrdinalCPlus.Space) ≤ 2 ^ 𝔠 := by
  change #(WithTop ClosedOrdinalCPlus.CPlus) ≤ 2 ^ 𝔠
  have hcp : #ClosedOrdinalCPlus.CPlus ≤ 2 ^ 𝔠 := by
    have hinj : Injective (Subtype.val : ClosedOrdinalCPlus.CPlus → Set ℝ) := Subtype.val_injective
    calc
      #ClosedOrdinalCPlus.CPlus ≤ #(Set ℝ) := Cardinal.mk_le_of_injective hinj
      _ = 2 ^ 𝔠 := by rw [Cardinal.mk_set, Cardinal.mk_real]
  have h2inf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
    le_of_lt (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor 𝔠))
  have e : WithTop ClosedOrdinalCPlus.CPlus ≃ Option ClosedOrdinalCPlus.CPlus := Equiv.refl _
  rw [Cardinal.mk_congr e, Cardinal.mk_option]
  exact Cardinal.add_le_of_le h2inf hcp (le_trans (by norm_num : (1 : Cardinal.{0}) ≤ ℵ₀) h2inf)

/-! ## 6. `complete-metric-biconnected-space` -/

/-- Under CH, the complete metric biconnected space has cardinality `𝔠`. -/
theorem completeMetricBiconnected_cardinalityContinuum
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(CompleteMetricBiconnected.Space hCH) = 𝔠 := by
  have hle : #(CompleteMetricBiconnected.Space hCH) ≤ 𝔠 := by
    have hcarrier : #MillerPlane.carrier ≤ 𝔠 := by
      calc
        #MillerPlane.carrier ≤ #(ℝ × ℝ) := Cardinal.mk_le_of_injective Subtype.val_injective
        _ = 𝔠 := by
          rw [Cardinal.mk_prod, Cardinal.mk_real]
          simp only [Cardinal.lift_id]
          exact Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
    have hidx : #(Conj5Complete.Index hCH Conj5ThinSeed.actualStripData) ≤ 𝔠 := by
      obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense Conj5ThinSeed.Horizontal
      let Φ : Conj5Complete.Index hCH Conj5ThinSeed.actualStripData → (D → MillerPlane.carrier) :=
        fun P x ↦ (P.homeomorph x.val).val
      have hΦ : Injective Φ := by
        intro P Q hPQ
        have hcontP : Continuous (fun x : Conj5ThinSeed.Horizontal ↦ (P.homeomorph x).val) :=
          continuous_subtypeVal.comp P.homeomorph.continuous
        have hcontQ : Continuous (fun x : Conj5ThinSeed.Horizontal ↦ (Q.homeomorph x).val) :=
          continuous_subtypeVal.comp Q.homeomorph.continuous
        have heq_fun : (fun x ↦ (P.homeomorph x).val) = (fun x ↦ (Q.homeomorph x).val) :=
          Continuous.ext_on hDd hcontP hcontQ fun x hx ↦ congrFun hPQ ⟨x, hx⟩
        have hpts : P.piece.points = Q.piece.points := by
          ext y
          constructor
          · intro hy
            obtain ⟨x, hx⟩ := P.homeomorph.surjective ⟨y, hy⟩
            have h1 : (P.homeomorph x).val = y := congrArg Subtype.val hx
            rw [← h1, congrFun heq_fun x]
            exact (Q.homeomorph x).property
          · intro hy
            obtain ⟨x, hx⟩ := Q.homeomorph.surjective ⟨y, hy⟩
            have h1 : (Q.homeomorph x).val = y := congrArg Subtype.val hx
            rw [← h1, ← congrFun heq_fun x]
            exact (P.homeomorph x).property
        rcases P with ⟨⟨p1, p2, p3, p4, p5⟩, psub, phom, pcore⟩
        rcases Q with ⟨⟨q1, q2, q3, q4, q5⟩, qsub, qhom, qcore⟩
        dsimp only at hpts heq_fun
        subst hpts
        have hhom : phom = qhom := Homeomorph.ext fun x ↦ Subtype.ext (congrFun heq_fun x)
        subst hhom
        rfl
      have hD : #D ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.2 hDc
      calc
        #(Conj5Complete.Index hCH Conj5ThinSeed.actualStripData)
            ≤ #(D → MillerPlane.carrier) := Cardinal.mk_le_of_injective hΦ
        _ = (#MillerPlane.carrier) ^ #D := by
          rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ 𝔠 ^ ℵ₀ :=
          (Cardinal.power_le_power_right hcarrier).trans
            (Cardinal.power_le_power_left Cardinal.continuum_ne_zero hD)
        _ = 𝔠 := Cardinal.continuum_power_aleph0
    have hcopies : #(Conj5Complete.Copies hCH) ≤ 𝔠 := by
      change #(Conj5Complete.Index hCH Conj5ThinSeed.actualStripData × ℝ) ≤ 𝔠
      rw [Cardinal.mk_prod, Cardinal.mk_real]
      simp only [Cardinal.lift_id]
      exact (mul_le_mul_left hidx 𝔠).trans
        (le_of_eq (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le))
    have hpiece : ∀ i : Conj5Complete.Copies hCH, #(Conj5Complete.Piece hCH i) ≤ 𝔠 := by
      intro i
      change #(MetricAmalgam.Padding
        (Conj5CompletePieces.Normalized i.1) Conj5Carrier.core.points i.1.labels) ≤ 𝔠
      have hnorm : #(Conj5CompletePieces.Normalized i.1) ≤ 𝔠 := by
        have e := (Conj5CompletePieces.normalizedHomeomorph i.1).toEquiv
        rw [Cardinal.mk_congr e]
        exact (Cardinal.mk_le_of_injective Subtype.val_injective).trans (by
          change #(Conj5ThinSeed.Horizontal × ℝ) ≤ 𝔠
          rw [Cardinal.mk_prod, Cardinal.mk_real]
          simp only [Cardinal.lift_id]
          have hH : #Conj5ThinSeed.Horizontal ≤ 𝔠 := by
            have : Countable (TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal) :=
              inferInstance
            have hsc : #(TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal) ≤ ℵ₀ :=
              Cardinal.mk_le_aleph0
            let ψ : Conj5ThinSeed.Horizontal →
                Set (TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal) :=
              fun x ↦ {U | x ∈ U.val}
            have hψ : Injective ψ := by
              intro x y hxy
              refine Inseparable.eq (inseparable_iff_forall_isOpen.2 fun U hUo ↦ ?_)
              constructor
              · intro hx
                obtain ⟨V, hVB, hxV, hVU⟩ :=
                  (TopologicalSpace.isBasis_countableBasis _).isOpen_iff.1 hUo x hx
                exact hVU (show (⟨V, hVB⟩ : _) ∈ ψ y from hxy ▸ hxV)
              · intro hy
                obtain ⟨V, hVB, hyV, hVU⟩ :=
                  (TopologicalSpace.isBasis_countableBasis _).isOpen_iff.1 hUo y hy
                exact hVU (show (⟨V, hVB⟩ : _) ∈ ψ x from hxy.symm ▸ hyV)
            calc
              #Conj5ThinSeed.Horizontal
                  ≤ #(Set (TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal)) :=
                Cardinal.mk_le_of_injective hψ
              _ = 2 ^ #(TopologicalSpace.countableBasis Conj5ThinSeed.Horizontal) := Cardinal.mk_set
              _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left (by norm_num) hsc
              _ = 𝔠 := Cardinal.two_power_aleph0
          exact (mul_le_mul_left hH 𝔠).trans
            (le_of_eq (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le)))
      have hcore : #(MetricAmalgam.DiscreteCore ↥(i.1.labelsᶜ)) ≤ 𝔠 := by
        have : Countable Conj5Carrier.core.points := Conj5Carrier.core.countable.to_subtype
        have : Countable (MetricAmalgam.DiscreteCore ↥(i.1.labelsᶜ)) :=
          Countable.of_equiv ↥(i.1.labelsᶜ) MetricAmalgam.DiscreteCore.equiv.symm
        exact Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le
      have esum : MetricAmalgam.Padding
          (Conj5CompletePieces.Normalized i.1) Conj5Carrier.core.points i.1.labels ≃
          Conj5CompletePieces.Normalized i.1 ⊕
            MetricAmalgam.DiscreteCore ↥(i.1.labelsᶜ) :=
        { toFun := fun x ↦ x.val
          invFun := fun x ↦ ⟨x⟩
          left_inv := fun _ ↦ rfl
          right_inv := fun _ ↦ rfl }
      rw [Cardinal.mk_congr esum, Cardinal.mk_sum]
      simp only [Cardinal.lift_id]
      exact Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le hnorm hcore
    have hsurj : Surjective (fun p : Σ i : Conj5Complete.Copies hCH, Conj5Complete.Piece hCH i ↦
        MetricAmalgam.ofPiece (Conj5Complete.port hCH)
          (Conj5Complete.isometry_port hCH) p.1 p.2) := by
      intro x
      obtain ⟨i, y, rfl⟩ := MetricAmalgam.exists_piece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) x
      exact ⟨⟨i, y⟩, rfl⟩
    calc
      #(CompleteMetricBiconnected.Space hCH)
          ≤ #(Σ i : Conj5Complete.Copies hCH, Conj5Complete.Piece hCH i) :=
        Cardinal.mk_le_of_surjective hsurj
      _ = Cardinal.sum (fun i ↦ #(Conj5Complete.Piece hCH i)) := Cardinal.mk_sigma _
      _ ≤ #(Conj5Complete.Copies hCH) * 𝔠 := by
        calc
          Cardinal.sum (fun i ↦ #(Conj5Complete.Piece hCH i))
              ≤ Cardinal.sum (fun _ : Conj5Complete.Copies hCH ↦ 𝔠) :=
            Cardinal.sum_le_sum _ _ hpiece
          _ = #(Conj5Complete.Copies hCH) * 𝔠 := by simp
      _ ≤ 𝔠 * 𝔠 := mul_le_mul_left hcopies 𝔠
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
  have hnc : ¬ Countable (CompleteMetricBiconnected.Space hCH) := by
    intro hcnt
    have : SeparableSpace (CompleteMetricBiconnected.Space hCH) := inferInstance
    exact CompleteMetricBiconnected.not_separableSpace hCH this
  exact mk_eq_continuum_of_ch_of_not_countable_of_le hCH hnc hle

/-! ## 7. `first-countable-corson-non-eberlein` -/

/-- The first-countable Corson non-Eberlein compactum has cardinality `𝔠`. -/
theorem firstCountableCorsonNonEberlein_cardinalityContinuum :
    #(FirstCountableCorsonNonEberlein.Space) = 𝔠 := by
  have hge : 𝔠 ≤ #(FirstCountableCorsonNonEberlein.Space) := by
    let emb : (ℕ → Bool) → FirstCountableCorsonNonEberlein.Space := fun b ↦
      ⟨fun t ↦ decide (t.val.1 = ∅ ∧ ∀ i (hi : i < t.val.2.length), t.val.2[i] = b i), by
        refine ⟨?_, ?_, ?_, ?_⟩
        · intro s t hs ht
          simp only [decide_eq_true_eq] at hs ht
          rcases le_total s.val.2.length t.val.2.length with hlen | hlen
          · left
            refine Or.inl ⟨by rw [hs.1, ht.1], ?_⟩
            refine ⟨t.val.2.drop s.val.2.length, ?_⟩
            apply List.ext_getElem
            · simp [hlen]
            · intro i hi1 hi2
              by_cases hi : i < s.val.2.length
              · rw [List.getElem_append_left hi, hs.2 i hi, ht.2 i (lt_of_lt_of_le hi hlen)]
              · rw [List.getElem_append_right (not_lt.1 hi)]
                simp [Nat.add_sub_of_le (not_lt.1 hi)]
          · right
            refine Or.inl ⟨by rw [hs.1, ht.1], ?_⟩
            refine ⟨s.val.2.drop t.val.2.length, ?_⟩
            apply List.ext_getElem
            · simp [hlen]
            · intro i hi1 hi2
              by_cases hi : i < t.val.2.length
              · rw [List.getElem_append_left hi, ht.2 i hi, hs.2 i (lt_of_lt_of_le hi hlen)]
              · rw [List.getElem_append_right (not_lt.1 hi)]
                simp [Nat.add_sub_of_le (not_lt.1 hi)]
        · intro s t ht hst
          simp only [decide_eq_true_eq] at ht ⊢
          rcases hst with ⟨h1, r, hr⟩ | ⟨hsub, hne, _⟩
          · refine ⟨h1.trans ht.1, ?_⟩
            intro i hi
            have hi' : i < t.val.2.length := by rw [← hr, List.length_append]; omega
            have hget : s.val.2[i] = t.val.2[i] := by
              simp only [← hr, List.getElem_append_left hi]
            rw [hget]
            exact ht.2 i hi'
          · exfalso
            exact hne (Set.subset_empty_iff.1 (ht.1 ▸ hsub.1) |>.trans ht.1.symm)
        · simp [FirstCountableCorsonNonEberlein.root]
        · intro t ht
          simp only [decide_eq_true_eq] at ht
          cases hbn : b t.val.2.length
          · left
            dsimp only
            rw [decide_eq_true_eq]
            refine ⟨ht.1, fun i hi ↦ ?_⟩
            by_cases hlt : i < t.val.2.length
            · simp only [FirstCountableCorsonNonEberlein.leftChild]
              rw [List.getElem_append_left hlt]; exact ht.2 i hlt
            · have hi_eq : i = t.val.2.length := by
                simp only [FirstCountableCorsonNonEberlein.leftChild, List.length_append,
                  List.length_singleton] at hi
                omega
              subst hi_eq
              simp [FirstCountableCorsonNonEberlein.leftChild, hbn]
          · right
            dsimp only
            rw [decide_eq_true_eq]
            refine ⟨ht.1, fun i hi ↦ ?_⟩
            by_cases hlt : i < t.val.2.length
            · simp only [FirstCountableCorsonNonEberlein.rightChild]
              rw [List.getElem_append_left hlt]; exact ht.2 i hlt
            · have hi_eq : i = t.val.2.length := by
                simp only [FirstCountableCorsonNonEberlein.rightChild, List.length_append,
                  List.length_singleton] at hi
                omega
              subst hi_eq
              simp [FirstCountableCorsonNonEberlein.rightChild, hbn]⟩
    have hemb : Injective emb := by
      intro b₁ b₂ hEq
      funext n
      let w : List Bool := List.ofFn fun i : Fin (n + 1) ↦ b₁ i
      let t : FirstCountableCorsonNonEberlein.T := ⟨(∅, w), empty_subset _, isClosed_empty⟩
      have h1 : (emb b₁).val t = true := by
        simp only [emb, t, decide_eq_true_eq, true_and]
        intro i hi
        dsimp only [w]
        rw [List.getElem_ofFn]
      have h2 : (emb b₂).val t = true := by
        rw [← hEq]; exact h1
      simp only [emb, t, decide_eq_true_eq] at h2
      have hget := h2.2 n (by simp [w])
      dsimp only [w] at hget
      rw [List.getElem_ofFn] at hget
      exact hget
    have hcantor : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.two_power_aleph0]
    exact hcantor ▸ Cardinal.mk_le_of_injective hemb
  exact le_antisymm FirstCountableCorsonNonEberlein.cardinalityAtMostContinuum hge

/-! ## 8. `fort-two-to-c` -/

/-- The Fort space on `2^𝔠` has cardinality at most `2^𝔠`. -/
theorem fortTwoToC_cardinalityAtMostTwoToC : #(FortTwoToC.Space) ≤ 2 ^ 𝔠 := by
  have e : FortTwoToC.Space ≃ Option (Set ℝ) :=
    Equiv.optionCongr (WithTopology.equiv (Set ℝ) ⊥)
  have h2inf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
    le_of_lt (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor 𝔠))
  rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_set, Cardinal.mk_real,
    Cardinal.add_one_eq h2inf]

/-! ## 9. `franklin-compact` -/

/-- Franklin's compactum has cardinality `𝔠`. -/
theorem franklinCompact_cardinalityContinuum : #(FranklinCompact.Space) = 𝔠 := by
  have hge : 𝔠 ≤ #(FranklinCompact.Space) := by
    have hinj : Injective (fun a : FranklinCompact.madFamily ↦
        (OnePoint.some (FranklinCompact.Psi.mad a) : FranklinCompact.Space)) :=
      fun _ _ h ↦ FranklinCompact.Psi.mad.inj (OnePoint.coe_injective h)
    calc
      𝔠 = #FranklinCompact.madFamily := FranklinCompact.mk_madFamily.symm
      _ ≤ #(FranklinCompact.Space) := Cardinal.mk_le_of_injective hinj
  exact le_antisymm FranklinCompact.cardinalityAtMostContinuum hge

/-! ## 10. `gruenhage-nyikos-zd` -/

/-- Under `MA(σ-centred) + ¬CH`, the zero-dimensional Gruenhage–Nyikos space has
cardinality `𝔠`. -/
theorem gruenhageNyikosZd_cardinalityContinuum
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) :
    #(GruenhageNyikosZd.Space hMA hnotCH) = 𝔠 := by
  have hge : 𝔠 ≤ #(GruenhageNyikosZd.Space hMA hnotCH) := by
    let p0 : GruenhageNyikos.PartialDoubleArrow GruenhageNyikos.denseQ :=
      ⟨toLex ((0 : ℝ), true), ⟨⟨le_rfl, zero_le_one⟩, fun h ↦ by cases h⟩⟩
    let emb : Icc (0 : ℝ) 1 → GruenhageNyikosZd.Space hMA hnotCH := fun x ↦
      (⟨toLex (x.val, true), ⟨x.property, fun h ↦ by cases h⟩⟩, p0)
    have hemb : Injective emb := by
      intro x y h
      have h1 := congrArg (fun p ↦ (ofLex p.1.val).1) h
      exact Subtype.ext h1
    calc
      𝔠 = #(Icc (0 : ℝ) 1) := (Cardinal.mk_Icc_real zero_lt_one).symm
      _ ≤ #(GruenhageNyikosZd.Space hMA hnotCH) := Cardinal.mk_le_of_injective hemb
  exact le_antisymm (GruenhageNyikosZd.cardinalityAtMostContinuum (hMA := hMA) (hnotCH := hnotCH))
    hge

/-! ## 11. `irred-suslin-fedorchuk-77` -/

/-- Under `ST + 𝔰 = ℵ₁ + 2^{ℵ₁} = 𝔠`, the irreducible Suslin–Fedorchuk compactum has
cardinality `𝔠`. -/
theorem irredSuslinFedorchuk77_cardinalityContinuum
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    #(IrredSuslinFedorchuk77.Space hST hs h2) = 𝔠 := by
  have hge : 𝔠 ≤ #(IrredSuslinFedorchuk77.Space hST hs h2) := by
    have : Infinite (IrredSuslinFedorchuk77.IrredFactor hST hs) :=
      IrredSuslinFedorchuk77.irredFactor_infinite hST hs
    have hfactor : 𝔠 ≤ #(IrredSuslinFedorchuk77.IrredFactor hST hs) :=
      continuum_le_mk_of_compact_t2_no_conv_seq
        (IrredSuslinFedorchuk77.irredFactor_not_hasNontrivialConvergentSequence hST hs)
    obtain ⟨y₀⟩ := Fedorchuk77SepZd.nonempty hs h2
    have hinj : Injective (fun x : IrredSuslinFedorchuk77.IrredFactor hST hs ↦
        (⟨x, y₀⟩ : IrredSuslinFedorchuk77.Space hST hs h2)) :=
      fun _ _ h ↦ congrArg IrredSuslinFedorchuk77.Space.fst h
    exact hfactor.trans (Cardinal.mk_le_of_injective hinj)
  exact le_antisymm (IrredSuslinFedorchuk77.cardinalityAtMostContinuum hST hs h2) hge

/-! ## 12. `kunen-ch-corson-compactum` -/

/-- Under CH, Kunen's Corson compactum has cardinality `𝔠`. -/
theorem kunenChCorson_cardinalityContinuum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(KunenChCorson.Space hCH) = 𝔠 :=
  mk_eq_continuum_of_ch_of_not_countable_of_le hCH
    (KunenChCorson.not_countable (h := hCH))
    (KunenChCorson.cardinalityAtMostContinuum (h := hCH))

/-! ## 13. `kunen-ch-corson-cube` -/

/-- Under CH, the cube of Kunen's Corson compactum has cardinality `𝔠`. -/
theorem kunenChCorsonCube_cardinalityContinuum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(KunenChCorsonCube.Space hCH) = 𝔠 := by
  change #((KunenChCorson.Space hCH × KunenChCorson.Space hCH) × KunenChCorson.Space hCH) = 𝔠
  have hc : #(KunenChCorson.Space hCH) = 𝔠 := kunenChCorson_cardinalityContinuum hCH
  rw [Cardinal.mk_prod, Cardinal.mk_prod]
  simp only [Cardinal.lift_id, hc, Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]

/-! ## 14. `kunen-ch-corson-diag-quot-prod-seq` -/

/-- Under CH, the diagonal-quotient product with a convergent sequence over Kunen's Corson
compactum has cardinality `𝔠`. -/
theorem kunenChCorsonDiagQuotProdSeq_cardinalityContinuum
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(KunenChCorsonDiagQuotProdSeq.Space hCH) = 𝔠 := by
  classical
  change #(CorsonDiagQuot.Space (KunenChCorson.Space hCH) × OnePoint ℕ) = 𝔠
  have hc : #(KunenChCorson.Space hCH) = 𝔠 := kunenChCorson_cardinalityContinuum hCH
  have hle_q : #(CorsonDiagQuot.Space (KunenChCorson.Space hCH)) ≤ 𝔠 := by
    have hsurj : Surjective (CorsonDiagQuot.quot (KunenChCorson.Space hCH)) :=
      fun ⟨_, ⟨p, hp⟩⟩ ↦ ⟨p, Subtype.ext hp⟩
    calc
      #(CorsonDiagQuot.Space (KunenChCorson.Space hCH))
          ≤ #(KunenChCorson.Space hCH × KunenChCorson.Space hCH) :=
        Cardinal.mk_le_of_surjective hsurj
      _ = 𝔠 := by
        rw [Cardinal.mk_prod]
        simp only [Cardinal.lift_id, hc, Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]
  have hge_q : 𝔠 ≤ #(CorsonDiagQuot.Space (KunenChCorson.Space hCH)) := by
    obtain ⟨x₀⟩ := KunenChCorson.nonempty (h := hCH)
    let S := {x : KunenChCorson.Space hCH // x ≠ x₀}
    let emb : S → CorsonDiagQuot.Space (KunenChCorson.Space hCH) :=
      fun x ↦ CorsonDiagQuot.quot (KunenChCorson.Space hCH) (x.val, x₀)
    have hemb : Injective emb := by
      intro x y h
      have hphi := congrArg Subtype.val h
      dsimp only [emb, CorsonDiagQuot.quot] at hphi
      rw [CorsonDiagQuot.phi_eq_iff (CorsonDiagQuot.isEmbedding_emb _).injective] at hphi
      rcases hphi with hpair | ⟨hx0, _⟩
      · exact Subtype.ext (congrArg Prod.fst hpair)
      · exact False.elim (x.property hx0)
    have hS : #S = 𝔠 := by
      have hadd : #S + 1 = #(KunenChCorson.Space hCH) := by
        have e : S ⊕ Unit ≃ KunenChCorson.Space hCH :=
          { toFun := Sum.elim Subtype.val (fun _ ↦ x₀)
            invFun := fun x ↦ if hx : x = x₀ then Sum.inr () else Sum.inl ⟨x, hx⟩
            left_inv := by
              rintro (⟨x, hx⟩ | ⟨⟩)
              · simp [hx]
              · simp
            right_inv := by
              intro x; by_cases hx : x = x₀ <;> simp [hx] }
        rw [← Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_punit]
        simp only [Cardinal.lift_id]
      rw [hc] at hadd
      by_contra hne
      have hlt : #S < 𝔠 :=
        lt_of_le_of_ne ((Cardinal.mk_le_of_injective Subtype.val_injective).trans hc.le) hne
      have : #S + 1 < 𝔠 := Cardinal.add_lt_of_lt Cardinal.aleph0_lt_continuum.le hlt
        (lt_of_lt_of_le (by norm_num : (1 : Cardinal.{0}) < ℵ₀) Cardinal.aleph0_lt_continuum.le)
      exact ne_of_lt this hadd
    exact hS ▸ Cardinal.mk_le_of_injective hemb
  have hq : #(CorsonDiagQuot.Space (KunenChCorson.Space hCH)) = 𝔠 := le_antisymm hle_q hge_q
  have hnat : #(OnePoint ℕ) = ℵ₀ := by
    have e : OnePoint ℕ ≃ Option ℕ := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_nat, Cardinal.add_one_eq le_rfl]
  rw [Cardinal.mk_prod]
  simp only [Cardinal.lift_id, hq, hnat]
  exact Cardinal.mul_eq_left Cardinal.aleph0_lt_continuum.le Cardinal.aleph0_lt_continuum.le
    Cardinal.aleph0_ne_zero

/-! ## 15. `lexicographic-interval-cantor` -/

/-- The lexicographic product `[0, 1] ×ₗ C` has cardinality `𝔠`. -/
theorem lexicographicIntervalCantor_cardinalityContinuum :
    #(LexicographicIntervalCantor.Space) = 𝔠 := by
  have hge : 𝔠 ≤ #(LexicographicIntervalCantor.Space) := by
    let c0 : LexicographicIntervalCantor.Cantor := ⟨0, zero_mem_cantorSet⟩
    let emb : unitInterval → LexicographicIntervalCantor.Space :=
      fun x ↦ toLex (x, c0)
    have hemb : Injective emb := fun _ _ h ↦ congrArg Prod.fst (congrArg ofLex h)
    calc
      𝔠 = #unitInterval := (Cardinal.mk_Icc_real zero_lt_one).symm
      _ ≤ #(LexicographicIntervalCantor.Space) := Cardinal.mk_le_of_injective hemb
  exact le_antisymm LexicographicIntervalCantor.cardinalityAtMostContinuum hge

/-! ## 16. `luzin-compact-s-space` -/

/-- Under CH, the Luzin compact S-space has cardinality `𝔠`. -/
theorem luzinCompactS_cardinalityContinuum (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(LuzinCompactS.Space hCH) = 𝔠 := by
  have hge : 𝔠 ≤ #(LuzinCompactS.Space hCH) := by
    let emb : (ℕ → Bool) → LuzinCompactS.Space hCH := fun c ↦ ⟨Sum.inr c⟩
    have hemb : Injective emb := fun _ _ h ↦ Sum.inr.inj (congrArg LuzinCompactS.Space.toSum h)
    have hcantor : #(ℕ → Bool) = 𝔠 := by
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.two_power_aleph0]
    exact hcantor ▸ Cardinal.mk_le_of_injective hemb
  exact le_antisymm (LuzinCompactS.cardinalityAtMostContinuum (hCH := hCH)) hge

/-! ## 17. `measure-algebra-two-to-c` -/

/-- The Stone space of the measure algebra on `{0, 1}^{2^𝔠}` has cardinality strictly greater
than `2^𝔠`. -/
theorem measureAlgebraTwoToC_not_cardinalityAtMostTwoToC :
    ¬ (#(MeasureAlgebraTwoToC.Space) ≤ 2 ^ 𝔠) := by
  classical
  have : CompactSpace MeasureAlgebraTwoToC.Space := MeasureAlgebraTwoToC.compactSpace
  let lit : (MeasureAlgebraTwoToC.Idx → Bool) → MeasureAlgebraTwoToC.Idx →
      MeasureAlgebraTwoToC.MeasureAlg := fun f i ↦
    if f i = true then
      MeasureAlgebraTwoToC.MeasureAlg.mk (MeasureAlgebraTwoToC.cyl i)
        (MeasureAlgebraTwoToC.measurableSet_cyl i)
    else
      MeasureAlgebraTwoToC.MeasureAlg.compl
        (MeasureAlgebraTwoToC.MeasureAlg.mk (MeasureAlgebraTwoToC.cyl i)
          (MeasureAlgebraTwoToC.measurableSet_cyl i))
  have hex : ∀ f : MeasureAlgebraTwoToC.Idx → Bool,
      ∃ φ : MeasureAlgebraTwoToC.Space, ∀ i, φ ∈ MeasureAlgebraTwoToC.clopen (lit f i) := by
    intro f
    have hne : (⋂ F : Finset MeasureAlgebraTwoToC.Idx,
        ⋂ i ∈ F, MeasureAlgebraTwoToC.clopen (lit f i)).Nonempty := by
      refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (ι := Finset MeasureAlgebraTwoToC.Idx)
        (t := fun F ↦ ⋂ i ∈ F, MeasureAlgebraTwoToC.clopen (lit f i)) ?_ ?_ ?_ ?_
      · intro F₁ F₂
        refine ⟨F₁ ∪ F₂, ?_, ?_⟩
        · exact biInter_subset_biInter_left Finset.subset_union_left
        · exact biInter_subset_biInter_left Finset.subset_union_right
      · intro F
        let S : Set MeasureAlgebraTwoToC.Ω :=
          Set.pi (F : Set MeasureAlgebraTwoToC.Idx) (fun i ↦ {f i})
        have hSm : MeasurableSet S :=
          MeasurableSet.pi F.countable_toSet (fun i _ ↦ measurableSet_singleton (f i))
        have hμS : MeasureAlgebraTwoToC.μ S = ∏ _i ∈ F, (1 / 2 : ENNReal) := by
          rw [MeasureAlgebraTwoToC.μ, MeasureTheory.Measure.infinitePi_pi
            (fun _ : MeasureAlgebraTwoToC.Idx ↦ MeasureAlgebraTwoToC.coin)
            (fun i _ ↦ measurableSet_singleton (f i))]
          refine Finset.prod_congr rfl fun i _ ↦ ?_
          cases f i <;> simp [MeasureAlgebraTwoToC.coin]
        let a : MeasureAlgebraTwoToC.MeasureAlg := MeasureAlgebraTwoToC.MeasureAlg.mk S hSm
        have ha_ne : a ≠ MeasureAlgebraTwoToC.MeasureAlg.bot := by
          intro hbot
          have h0 := (MeasureAlgebraTwoToC.MeasureAlg.val_eq_zero_iff a).2 hbot
          rw [MeasureAlgebraTwoToC.MeasureAlg.val_mk, hμS] at h0
          have hpos : (0 : ENNReal) < ∏ _i ∈ F, (1 / 2 : ENNReal) := by
            rw [Finset.prod_const]
            exact ENNReal.pow_pos (by norm_num) _
          have hne_top : (∏ _i ∈ F, (1 / 2 : ENNReal)) ≠ ⊤ := by
            rw [Finset.prod_const]
            exact ENNReal.pow_ne_top (by norm_num)
          exact ne_of_gt (ENNReal.toReal_pos (ne_of_gt hpos) hne_top) h0
        obtain ⟨φ, hφ⟩ := MeasureAlgebraTwoToC.exists_mem_clopen ha_ne
        refine ⟨φ, mem_iInter₂.2 fun i hi ↦ ?_⟩
        have hsub : S ⊆ if f i = true then MeasureAlgebraTwoToC.cyl i
            else (MeasureAlgebraTwoToC.cyl i)ᶜ := by
          intro ω hω
          have hiω : ω i = f i := hω i hi
          cases hfi : f i
          · simp [MeasureAlgebraTwoToC.cyl, hiω, hfi]
          · simp [MeasureAlgebraTwoToC.cyl, hiω, hfi]
        have hle : MeasureAlgebraTwoToC.MeasureAlg.le a (lit f i) := by
          cases hfi : f i
          · simp only [lit, hfi, Bool.false_eq_true, ite_false]
            change MeasureAlgebraTwoToC.MeasureAlg.le
              (MeasureAlgebraTwoToC.MeasureAlg.mk S hSm)
              (MeasureAlgebraTwoToC.MeasureAlg.mk (MeasureAlgebraTwoToC.cyl i)ᶜ
                (MeasureAlgebraTwoToC.measurableSet_cyl i).compl)
            rw [MeasureAlgebraTwoToC.MeasureAlg.le_iff_measure_diff_eq_zero]
            have hemp : S \ (MeasureAlgebraTwoToC.cyl i)ᶜ = ∅ :=
              Set.sdiff_eq_empty.2 fun ω hω ↦ by simpa [hfi] using hsub hω
            rw [hemp, MeasureTheory.measure_empty]
          · simp only [lit, hfi, ite_true]
            rw [MeasureAlgebraTwoToC.MeasureAlg.le_iff_measure_diff_eq_zero]
            have hemp : S \ MeasureAlgebraTwoToC.cyl i = ∅ :=
              Set.sdiff_eq_empty.2 fun ω hω ↦ by simpa [hfi] using hsub hω
            rw [hemp, MeasureTheory.measure_empty]
        exact MeasureAlgebraTwoToC.clopen_mono hle hφ
      · intro F
        exact (isClosed_biInter fun i _ ↦
          (MeasureAlgebraTwoToC.isClopen_clopen (lit f i)).isClosed).isCompact
      · intro F
        exact isClosed_biInter fun i _ ↦
          (MeasureAlgebraTwoToC.isClopen_clopen (lit f i)).isClosed
    obtain ⟨φ, hφ⟩ := hne
    refine ⟨φ, fun i ↦ ?_⟩
    have hmem := mem_iInter.1 hφ ({i} : Finset MeasureAlgebraTwoToC.Idx)
    exact mem_iInter₂.1 hmem i (Finset.mem_singleton_self i)
  choose Φ hΦ using hex
  have hΦ_inj : Injective Φ := by
    intro f g hfg
    funext i
    have hf := hΦ f i
    have hg := hΦ g i
    rw [hfg] at hf
    cases hfi : f i <;> cases hgi : g i
    · rfl
    · simp only [lit, hfi, Bool.false_eq_true, ite_false,
        MeasureAlgebraTwoToC.clopen_compl] at hf
      simp only [lit, hgi, ite_true] at hg
      exact False.elim (hf hg)
    · simp only [lit, hfi, ite_true] at hf
      simp only [lit, hgi, Bool.false_eq_true, ite_false,
        MeasureAlgebraTwoToC.clopen_compl] at hg
      exact False.elim (hg hf)
    · rfl
  have hge : (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠) ≤ #(MeasureAlgebraTwoToC.Space) := by
    calc
      (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠) = #(MeasureAlgebraTwoToC.Idx → Bool) := by
        rw [Cardinal.mk_arrow, Cardinal.mk_bool, MeasureAlgebraTwoToC.Idx,
          Cardinal.mk_set, Cardinal.mk_real, Cardinal.lift_id, Cardinal.lift_id]
      _ ≤ #(MeasureAlgebraTwoToC.Space) := Cardinal.mk_le_of_injective hΦ_inj
  exact not_le_of_gt ((Cardinal.cantor ((2 : Cardinal.{0}) ^ 𝔠)).trans_le hge)

/-! ## 18. `mrowka-qset-compact` -/

/-- Under `MA(σ-centred) + ¬CH`, the Mrówka Q-set compactum has cardinality strictly less
than `𝔠`. -/
theorem mrowkaQSetCompact_cardinalityLessThanContinuum
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hNCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) :
    #(MrowkaQSetCompact.Space hMA hNCH) < 𝔠 := by
  have hcard : #(MrowkaQSetCompact.Space hMA hNCH) = ℵ₁ := by
    have e : MrowkaQSetCompact.Space hMA hNCH ≃
        Option (MrowkaQSetConstruction.MrowkaQSet MrowkaQSetConstruction.cantorQ) := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option,
      Cardinal.mk_congr (MrowkaQSetConstruction.MrowkaQSet.equivSum
        (Q := MrowkaQSetConstruction.cantorQ)),
      Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, MrowkaQSetConstruction.cantorQ_card]
    have h1 : #(List Bool) ≤ ℵ₀ := Cardinal.mk_le_aleph0
    have hsum : #(List Bool) + ℵ₁ = ℵ₁ := by
      refine le_antisymm ?_ le_add_self
      exact Cardinal.add_le_of_le (le_of_lt Cardinal.aleph0_lt_aleph_one)
        (h1.trans (le_of_lt Cardinal.aleph0_lt_aleph_one)) le_rfl
    rw [hsum, Cardinal.add_one_eq (le_of_lt Cardinal.aleph0_lt_aleph_one)]
  exact mk_lt_continuum_of_eq_aleph_one_of_not_ch hcard hNCH

/-! ## 19. `nsv-gamma-n-compact` -/

/-- Under `MA(ℵ₁)` and an NSV tower, the NSV `γN`-compactum has cardinality strictly less
than `𝔠`. -/
theorem nsvGammaNCompact_cardinalityLessThanContinuum
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1))
    (hNSV : OrdinalCombinatorics.ExistsNSVTower) :
    #(NsvGammaNCompact.Space hMA hNSV) < 𝔠 := by
  have hcard : #(NsvGammaNCompact.Space hMA hNSV) = ℵ₁ := by
    have e : NsvGammaNCompact.Space hMA hNSV ≃ Option (ℕ ⊕ OmegaOne) := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_sum,
      Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat, OrdinalCardinalities.omegaOne]
    have hsum : ℵ₀ + ℵ₁ = ℵ₁ :=
      Cardinal.add_eq_right (le_of_lt Cardinal.aleph0_lt_aleph_one)
        (le_of_lt Cardinal.aleph0_lt_aleph_one)
    rw [hsum, Cardinal.add_one_eq (le_of_lt Cardinal.aleph0_lt_aleph_one)]
  exact mk_lt_continuum_of_eq_aleph_one_of_not_ch hcard
    (Forcing.not_ch_of_martinsAxiomKappa_aleph1 hMA)

/-! ## 20. `nsv-gamma-n-compact-sigma-centred` -/

/-- Under `MA(σ-centred) + ¬CH` and a `σ`-centred NSV tower, the `γN`-compactum has
cardinality strictly less than `𝔠`. -/
theorem nsvGammaNCompactSigmaCentred_cardinalityLessThanContinuum
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hNotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    (hNSV : OrdinalCombinatorics.ExistsSigmaCentredNSVTower) :
    #(NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV) < 𝔠 := by
  have hcard : #(NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV) = ℵ₁ := by
    have e : NsvGammaNCompactSigmaCentred.Space hMA hNotCH hNSV ≃
        Option (ℕ ⊕ OmegaOne) := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_sum,
      Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat, OrdinalCardinalities.omegaOne]
    have hsum : ℵ₀ + ℵ₁ = ℵ₁ :=
      Cardinal.add_eq_right (le_of_lt Cardinal.aleph0_lt_aleph_one)
        (le_of_lt Cardinal.aleph0_lt_aleph_one)
    rw [hsum, Cardinal.add_one_eq (le_of_lt Cardinal.aleph0_lt_aleph_one)]
  exact mk_lt_continuum_of_eq_aleph_one_of_not_ch hcard hNotCH

/-! ## 21. `nyikos-bella-ch-radial` -/

/-- Under CH, the Nyikos–Bella radial compactum has cardinality `𝔠`. -/
theorem nyikosBellaChRadial_cardinalityContinuum
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    #(NyikosBellaChRadial.Space hCH) = 𝔠 := by
  have hge : 𝔠 ≤ #(NyikosBellaChRadial.Space hCH) := by
    let emb : OmegaOne → NyikosBellaChRadial.Space hCH :=
      fun α ↦ OnePoint.some (Sum.inr α)
    have hemb : Injective emb := fun _ _ h ↦ Sum.inr.inj (OnePoint.coe_injective h)
    calc
      𝔠 = ℵ₁ := hCH
      _ = #OmegaOne := OrdinalCardinalities.omegaOne.symm
      _ ≤ #(NyikosBellaChRadial.Space hCH) := Cardinal.mk_le_of_injective hemb
  exact le_antisymm (NyikosBellaChRadial.cardinalityAtMostContinuum hCH) hge

/-! ## 22. `ostaszewski-compactification` -/

/-- Under `◇`, the one-point compactification of the Ostaszewski space has cardinality `𝔠`. -/
theorem ostaszewskiCompact_cardinalityContinuum (h : OrdinalCombinatorics.Diamond) :
    #(Ostaszewski.OstaszewskiCompact h) = 𝔠 :=
  mk_eq_continuum_of_ch_of_not_countable_of_le
    (OrdinalCombinatorics.Diamond.continuum_hypothesis h)
    (Ostaszewski.not_countable_ostaszewskiCompact h)
    (Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact h)

/-! ## 23. `stone-cech-omega-one` -/

/-- Under `2^{ℵ₁} = 𝔠`, `βD(ω₁)` has cardinality at most `2^𝔠`. -/
theorem stoneCechOmegaOne_cardinalityAtMostTwoToC_of_two_pow_aleph_one
    (h : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    #(StoneCechOmegaOne.Space) ≤ 2 ^ 𝔠 := by
  change #(Ultrafilter OmegaOne) ≤ 2 ^ 𝔠
  rw [Cardinal.mk_ultrafilter_of_infinite, OrdinalCardinalities.omegaOne, h]

/-- Under CH, `βD(ω₁)` has cardinality strictly greater than `2^𝔠`. -/
theorem stoneCechOmegaOne_not_cardinalityAtMostTwoToC_of_ch
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ (#(StoneCechOmegaOne.Space) ≤ 2 ^ 𝔠) := by
  change ¬ (#(Ultrafilter OmegaOne) ≤ 2 ^ 𝔠)
  rw [Cardinal.mk_ultrafilter_of_infinite, OrdinalCardinalities.omegaOne, ← hCH]
  exact not_le_of_gt (Cardinal.cantor (2 ^ 𝔠))

/-! ## 24. `stone-cech-uncountable` -/

/-- `βD(𝔠)` has cardinality strictly greater than `2^𝔠`. -/
theorem stoneCechUncountable_not_cardinalityAtMostTwoToC :
    ¬ (#(StoneCechUncountable.Space) ≤ 2 ^ 𝔠) := by
  change ¬ (#(Ultrafilter ℝ) ≤ 2 ^ 𝔠)
  rw [Cardinal.mk_ultrafilter_of_infinite, Cardinal.mk_real]
  exact not_le_of_gt (Cardinal.cantor (2 ^ 𝔠))

/-! ## 25. `suslin-double-arrow` -/

/-- Under a binary Souslin tree, the Suslin double arrow has cardinality `𝔠`. -/
theorem suslinDoubleArrow_cardinalityContinuum (h : SuslinLine.ExistsBinarySouslinTree) :
    #(SuslinDoubleArrow.ConditionalSpace h) = 𝔠 := by
  have hge : 𝔠 ≤ #(SuslinDoubleArrow.ConditionalSpace h) := by
    let L := SuslinLine.chosenLine h
    let emb : SuslinDoubleArrow.Base L → SuslinDoubleArrow.Space L := fun x ↦
      if hx : x = ⊤ then
        ⟨toLex (⊤, false),
          ⟨Prod.Lex.toLex_le_toLex.2 (Or.inl (SuslinDoubleArrow.bot_lt_top_base L)), le_rfl⟩⟩
      else
        ⟨toLex (x, true),
          ⟨Prod.Lex.toLex_le_toLex.2 (if hbot : x = ⊥ then Or.inr ⟨hbot.symm, le_rfl⟩
            else Or.inl (bot_lt_iff_ne_bot.2 hbot)),
          Prod.Lex.toLex_le_toLex.2 (Or.inl (lt_top_iff_ne_top.2 hx))⟩⟩
    have hemb : Injective emb := by
      intro x y hxy
      have h1 := congrArg (fun p ↦ (ofLex p.val).1) hxy
      by_cases hx : x = ⊤ <;> by_cases hy : y = ⊤
      · exact hx.trans hy.symm
      · simp only [emb, hx, hy, ↓reduceDIte, ofLex_toLex] at h1
        exact False.elim (hy h1.symm)
      · simp only [emb, hx, hy, ↓reduceDIte, ofLex_toLex] at h1
      · simp only [emb, hx, hy, ↓reduceDIte, ofLex_toLex] at h1
        exact h1
    exact (continuum_le_mk_suslinBase L).trans (Cardinal.mk_le_of_injective hemb)
  exact le_antisymm (SuslinDoubleArrow.cardinalityAtMostContinuum _) hge

/-! ## 26. `suslin-parovicenko-zero-dim` -/

/-- Under a binary Souslin tree, the zero-dimensional Suslin–Parovičenko compactum has
cardinality `𝔠`. -/
theorem suslinParovicenkoZeroDim_cardinalityContinuum (h : SuslinLine.ExistsBinarySouslinTree) :
    #(SuslinParovicenkoZeroDim.Space h) = 𝔠 := by
  have hge : 𝔠 ≤ #(SuslinParovicenkoZeroDim.Space h) := by
    have h1 : 𝔠 ≤ #(SuslinPartialDoubleArrow.Space h) :=
      (continuum_le_mk_suslinBase (SuslinLine.chosenLine h)).trans
        (Cardinal.mk_le_of_surjective (SuslinPartialDoubleArrow.surjective_proj (h := h)))
    exact h1.trans (Cardinal.mk_le_of_injective BetaNatCompactification.remPt_injective)
  exact le_antisymm (SuslinParovicenkoZeroDim.cardinalityAtMostContinuum (h := h)) hge

/-! ## 27. `todorcevic-corson-compact` -/

/-- Todorčević's Corson non-Eberlein compactum has cardinality `𝔠`. -/
theorem todorcevicCorsonCompact_cardinalityContinuum :
    #(TodorcevicCorsonCompact.Space) = 𝔠 := by
  classical
  have hge : 𝔠 ≤ #(TodorcevicCorsonCompact.Space) := by
    let singletonT : ℝ → TodorcevicCorsonCompact.T := fun r ↦
      ⟨{(0, r)}, by
        refine ⟨Set.injOn_singleton _ _, ?_, ⟨0, by simp⟩⟩
        simp⟩
    let emb : ℝ → TodorcevicCorsonCompact.Space := fun r ↦
      ⟨fun t ↦ decide (t ≤ singletonT r), by
        refine ⟨?_, ?_⟩
        · intro s t hs ht
          simp only [decide_eq_true_eq] at hs ht
          have hsub_s : s.val ⊆ {(0, r)} := hs.1
          have hsub_t : t.val ⊆ {(0, r)} := ht.1
          rcases Set.subset_singleton_iff_eq.1 hsub_s with hs0 | hs1
          · left
            exact ⟨hs0 ▸ empty_subset _, fun _ h ↦ False.elim (by rw [hs0] at h; exact h)⟩
          · rcases Set.subset_singleton_iff_eq.1 hsub_t with ht0 | ht1
            · right
              exact ⟨ht0 ▸ empty_subset _, fun _ h ↦ False.elim (by rw [ht0] at h; exact h)⟩
            · left
              exact le_of_eq (Subtype.ext (hs1.trans ht1.symm))
        · intro s t ht hst
          simp only [decide_eq_true_eq] at ht ⊢
          exact hst.trans ht⟩
    have hemb : Injective emb := by
      intro r₁ r₂ hEq
      have h1 : (emb r₁).val (singletonT r₁) = true := by simp [emb]
      have h2 : (emb r₂).val (singletonT r₁) = true := by rw [← hEq]; exact h1
      simp only [emb, decide_eq_true_eq] at h2
      have hmem : ((0 : ℝ), r₁) ∈ ({((0 : ℝ), r₂)} : Set (ℝ × ℝ)) := h2.1 (mem_singleton _)
      exact (Prod.mk.inj hmem).2
    calc
      𝔠 = #ℝ := Cardinal.mk_real.symm
      _ ≤ #(TodorcevicCorsonCompact.Space) := Cardinal.mk_le_of_injective hemb
  exact le_antisymm TodorcevicCorsonCompact.cardinalityAtMostContinuum hge

/-! ## 28. `todorcevic-strong-s-prod-seq` -/

/-- `TodorcevicStrongSProdSeq.Space` has cardinality `ℵ₁`. -/
theorem todorcevicStrongSProdSeq_cardinality : #(TodorcevicStrongSProdSeq.Space) = ℵ₁ := by
  change #(OnePoint TodorcevicStrongSSpace × OnePoint ℕ) = ℵ₁
  have h1 : #(OnePoint TodorcevicStrongSSpace) = ℵ₁ := by
    have e : OnePoint TodorcevicStrongSSpace ≃ Option TodorcevicStrongSSpace := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, TodorcevicStrongSSpace.cardinality,
      Cardinal.add_one_eq (le_of_lt Cardinal.aleph0_lt_aleph_one)]
  have h2 : #(OnePoint ℕ) = ℵ₀ := by
    have e : OnePoint ℕ ≃ Option ℕ := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_nat, Cardinal.add_one_eq le_rfl]
  rw [Cardinal.mk_prod]
  simp only [Cardinal.lift_id, h1, h2]
  exact Cardinal.mul_eq_left (le_of_lt Cardinal.aleph0_lt_aleph_one)
    (le_of_lt Cardinal.aleph0_lt_aleph_one) Cardinal.aleph0_ne_zero

/-! ## 29. `van-mill-pol-baire-space` -/

/-- The van Mill–Pol Baire space has cardinality `𝔠`. -/
theorem vanMillPolBaireSpace_cardinalityContinuum :
    #(OpenProblemFrontierSpaces.VanMillPolBaireSpace) = 𝔠 := by
  classical
  let e : OpenProblemFrontierSpaces.VanMillPolBaireSpace ≃ (ℕ → OmegaOne) :=
    { toFun := Sum.elim
        (fun f n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega (f.val n))
        (fun f n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega (f.val n))
      invFun := fun f ↦
        let g : ℕ → OpenProblems.Solutions.StationaryBaire.DOmega :=
          fun n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega.symm (f n)
        if h : OpenProblems.Solutions.StationaryBaire.seqSup g ∈
            OpenProblemFrontierSpaces.vanMillPolStationary then
          Sum.inl ⟨g, h⟩
        else
          Sum.inr ⟨g, h⟩
      left_inv := by
        rintro (⟨f, hf⟩ | ⟨f, hf⟩)
        · have hg : (fun n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega.symm
              (OpenProblems.Solutions.StationaryBaire.DOmega.toOmega (f n))) = f :=
            funext fun n ↦ Equiv.symm_apply_apply _ _
          dsimp only [Sum.elim_inl]
          rw [dite_eq_left (by rwa [hg])]
          simp
        · have hg : (fun n ↦ OpenProblems.Solutions.StationaryBaire.DOmega.toOmega.symm
              (OpenProblems.Solutions.StationaryBaire.DOmega.toOmega (f n))) = f :=
            funext fun n ↦ Equiv.symm_apply_apply _ _
          dsimp only [Sum.elim_inr]
          rw [dite_eq_right (by rw [hg]; exact hf)]
          simp
      right_inv := by
        intro f
        dsimp only
        split_ifs <;> funext n <;> exact Equiv.apply_symm_apply _ _ }
  rw [Cardinal.mk_congr e, Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
    OrdinalCardinalities.omegaOne]
  refine le_antisymm ?_ ?_
  · calc
      ℵ₁ ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right Cardinal.aleph_one_le_continuum
      _ = 𝔠 := Cardinal.continuum_power_aleph0
  · rw [← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_right
      (le_trans (by norm_num : (2 : Cardinal.{0}) ≤ ℵ₀) (le_of_lt Cardinal.aleph0_lt_aleph_one))

end TopologyByExample.CardinalityOnlyMainClosures

end
end _Consolidated_016

-- Source: TopologyByExample.Theorems.CofiniteHSpace
section _Consolidated_017

/-!
# An H-space structure on an infinite cofinite space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal ContinuousMap

namespace TopologyByExample

/-- A finite-to-one multiplication with a strict unit on an infinite cofinite space. -/
theorem cofiniteTopology_admitsHSpace {α : Type*} [Infinite α] :
    AdmitsHSpaceStructure (CofiniteTopology α) := by
  classical
  let X := CofiniteTopology α
  let e : X := Classical.arbitrary X
  obtain ⟨f⟩ : Nonempty ((X × X) ≃ X) := by
    apply Cardinal.eq.mp
    rw [mk_prod, lift_id, mul_eq_self (aleph0_le_mk X)]
  let m : X × X → X := fun p ↦ if p.1 = e then p.2 else if p.2 = e then p.1 else f p
  have hm : Continuous m := by
    apply CofiniteTopology.continuous_of_isClosed_preimage_singleton
    intro x
    apply Set.Finite.isClosed
    refine ((finite_singleton (f.symm x)).insert (e, x) |>.insert (x, e)).subset ?_
    rintro ⟨a, b⟩ (h : m (a, b) = x)
    subst x
    simp only [m, mem_insert_iff, mem_singleton_iff]
    split_ifs with ha hb
    · exact .inr (.inl (by rw [ha]))
    · exact .inl (by rw [hb])
    · exact .inr (.inr (f.symm_apply_apply _).symm)
  let M : C(X × X, X) := ⟨m, hm⟩
  have l : M.comp ((ContinuousMap.const X e).prodMk (ContinuousMap.id X)) = ContinuousMap.id X := by
    ext1 x
    change m (e, x) = x
    simp [m]
  have r : M.comp ((ContinuousMap.id X).prodMk (ContinuousMap.const X e)) = ContinuousMap.id X := by
    ext1 x
    change m (x, e) = x
    by_cases h : x = e <;> simp [m, h]
  exact ⟨⟨{ hmul := M
            e := e
            hmul_e_e := by change m (e, e) = e; simp [m]
            eHmul := by rw [l]; exact HomotopyRel.refl _ _
            hmulE := by rw [r]; exact HomotopyRel.refl _ _ }⟩⟩

end TopologyByExample

end
end _Consolidated_017

-- Source: TopologyByExample.Theorems.CountableExtentSum
section _Consolidated_018

/-!
# Countable extent of a disjoint sum

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- A binary disjoint sum has countable extent exactly when both summands do. -/
theorem countableExtent_sum_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] :
    (∀ s : Set (X ⊕ Y), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ↔
      (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∧
      (∀ s : Set Y, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  constructor
  · intro h
    exact ⟨countableExtent_of_isClosedEmbedding IsClosedEmbedding.inl h,
      countableExtent_of_isClosedEmbedding IsClosedEmbedding.inr h⟩
  · rintro ⟨hX, hY⟩
    apply countableExtent_iff.2
    intro s hs hd
    have hA := countableExtent_iff.1 hX (Sum.inl ⁻¹' s) (hs.preimage continuous_inl)
      (hd.preimage continuous_inl.continuousOn Sum.inl_injective)
    have hB := countableExtent_iff.1 hY (Sum.inr ⁻¹' s) (hs.preimage continuous_inr)
      (hd.preimage continuous_inr.continuousOn Sum.inr_injective)
    have he : s = Sum.inl '' (Sum.inl ⁻¹' s) ∪ Sum.inr '' (Sum.inr ⁻¹' s) := by
      ext x
      cases x <;> simp
    rw [he]
    exact (hA.image Sum.inl).union (hB.image Sum.inr)

end TopologyByExample

end
end _Consolidated_018

-- Source: TopologyByExample.Theorems.DiscreteExtentExamples
section _Consolidated_019

/-!
# Uncountable closed discrete subsets in two product spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- A fixed rational coordinate gives an uncountable closed discrete subspace. -/
theorem not_countableExtent_rationals_discrete_reals :
    ¬ ∀ s : Set (ℚ × WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  let : Uncountable (WithDiscreteTopology ℝ) := ⟨DiscreteReals.not_countable⟩
  apply not_countableExtent_of_uncountable_closed_discrete
    (f := fun x : WithDiscreteTopology ℝ ↦ ((0 : ℚ), x))
  refine ⟨isEmbedding_prodMkRight 0, ?_⟩
  have he : range (fun x : WithDiscreteTopology ℝ ↦ ((0 : ℚ), x)) =
      {z : ℚ × WithDiscreteTopology ℝ | z.1 = 0} := by
    ext z
    simp only [mem_range, mem_ofPred_eq]
    aesop
  rw [he]
  exact isClosed_eq continuous_fst continuous_const

/-- The constant sequences form an uncountable closed discrete subspace. -/
theorem BaireMetricC.not_countableExtent :
    ¬ ∀ s : Set BaireMetricC.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  let : Uncountable (WithDiscreteTopology ℝ) := ⟨DiscreteReals.not_countable⟩
  let f : WithDiscreteTopology ℝ → BaireMetricC.Space := fun x _ ↦ x
  apply not_countableExtent_of_uncountable_closed_discrete (f := f)
  have hleft : Function.LeftInverse (fun x : BaireMetricC.Space ↦ x 0) f := fun _ ↦ rfl
  refine ⟨hleft.isEmbedding (continuous_apply 0) (continuous_pi fun _ ↦ continuous_id), ?_⟩
  have he : range f = ⋂ n : ℕ, {x : BaireMetricC.Space | x n = x 0} := by
    ext x
    simp only [mem_range, mem_iInter, mem_ofPred_eq]
    constructor
    · rintro ⟨a, rfl⟩ n
      rfl
    · intro h
      exact ⟨x 0, funext fun n ↦ (h n).symm⟩
  rw [he]
  exact isClosed_iInter fun n ↦ isClosed_eq (continuous_apply n) (continuous_apply 0)

end TopologyByExample

end
end _Consolidated_019
