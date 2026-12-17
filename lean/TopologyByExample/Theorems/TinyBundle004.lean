/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.ContinuousMap.Bounded.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.BrownMonotoneEngulfing
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.SparseTwin078
public import TopologyByExample.Theorems.SparseTwin083
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle003

/-!
# `TopologyByExample.Theorems.TinyBundle004`

Antichain bundle of 8 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BernsteinMeagreReservoir
section _Consolidated_001

/-!
# Meagre sets with continuum many points in every interval

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Cardinal Topology
namespace TopologyByExample.BernsteinMeagreReservoir

/-- Nondegenerate closed connected plane sets. -/
abbrev PlaneContinuum :=
  {C : Set (ℝ × ℝ) // IsClosed C ∧ IsPreconnected C ∧ C.Nontrivial}

/-- A closed totally disconnected real set is nowhere dense. -/
theorem nowhereDense_of_closed_totallyDisconnected {S : Set ℝ}
    (hS : IsClosed S) (ht : IsTotallyDisconnected S) : IsNowhereDense S := by
  rw [IsNowhereDense, hS.closure_eq]
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp isOpen_interior x hx
  have hsub : Metric.ball x r ⊆ S := hball.trans interior_subset
  have he := ht _ hsub Metric.isPreconnected_ball
    (Metric.mem_ball_self hr)
    (show x + r / 2 ∈ Metric.ball x r from by
      rw [Metric.mem_ball, Real.dist_eq]
      have : |x + r / 2 - x| = r / 2 := by rw [add_sub_cancel_left, abs_of_pos (half_pos hr)]
      rw [this]
      exact half_lt_self hr)
  linarith

/-- The middle-thirds Cantor set is totally disconnected. -/
theorem totallyDisconnected_cantorSet : IsTotallyDisconnected cantorSet := by
  have : TotallyDisconnectedSpace cantorSet :=
    cantorSetHomeomorphNatToBool.isEmbedding.isTotallyDisconnected_range.mp
      (isTotallyDisconnected_of_totallyDisconnectedSpace _)
  exact totallyDisconnectedSpace_subtype_iff.mp this

/-- Rational intervals index the scaled copies. -/
abbrev IntervalIndex := {p : ℚ × ℚ // p.1 < p.2}

/-- The affine map placing the Cantor set inside a rational interval. -/
def affine (p : IntervalIndex) : ℝ ≃ₜ ℝ :=
  (Homeomorph.mulLeft₀ ((p.val.2 : ℝ) - p.val.1)
    (sub_ne_zero.mpr (by exact_mod_cast ne_of_gt p.property))).trans
    (Homeomorph.addLeft (p.val.1 : ℝ))

/-- One scaled compact copy of the Cantor set. -/
def copy (p : IntervalIndex) : Set ℝ := affine p '' cantorSet

/-- The countable union of all rationally scaled Cantor copies. -/
def realReservoir : Set ℝ := ⋃ p : IntervalIndex, copy p

/-- Each scaled copy is nowhere dense. -/
theorem nowhereDense_copy (p : IntervalIndex) : IsNowhereDense (copy p) := by
  apply nowhereDense_of_closed_totallyDisconnected
  · exact (isCompact_cantorSet.image (affine p).continuous).isClosed
  · exact (affine p).isEmbedding.isTotallyDisconnected_image.mpr totallyDisconnected_cantorSet

/-- The real reservoir is meagre. -/
theorem isMeagre_realReservoir : IsMeagre realReservoir :=
  isMeagre_iUnion fun p ↦ (nowhereDense_copy p).isMeagre

/-- Every scaled copy has cardinality continuum. -/
theorem cardinal_copy (p : IntervalIndex) : #(copy p) = continuum := by
  rw [copy, mk_image_eq (affine p).injective,
    mk_congr cantorSetHomeomorphNatToBool.toEquiv]
  simp only [mk_arrow, mk_bool, mk_nat, lift_ofNat, lift_aleph0, two_power_aleph0]

/-- A scaled copy lies in its indexing closed interval. -/
theorem copy_subset_interval (p : IntervalIndex) :
    copy p ⊆ Icc (p.val.1 : ℝ) (p.val.2 : ℝ) := by
  rintro z ⟨x, hx, rfl⟩
  have hx' := cantorSet_subset_unitInterval hx
  have hp : (p.val.1 : ℝ) < p.val.2 := by exact_mod_cast p.property
  change (p.val.1 : ℝ) ≤ p.val.1 + (p.val.2 - p.val.1) * x ∧
    p.val.1 + (p.val.2 - p.val.1) * x ≤ p.val.2
  constructor <;> nlinarith [hx'.1, hx'.2]

/-- Every nonempty real open interval contains continuum many reservoir points. -/
theorem cardinal_inter_interval {a b : ℝ} (hab : a < b) :
    #↥(realReservoir ∩ Ioo a b) = continuum := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨q, haq, hqb⟩ := exists_rat_btwn hab
  obtain ⟨r, hqr, hrb⟩ := exists_rat_btwn hqb
  let p : IntervalIndex := ⟨(q, r), by exact_mod_cast hqr⟩
  have hsub : copy p ⊆ realReservoir ∩ Ioo a b := by
    intro z hz
    have hi := copy_subset_interval p hz
    refine ⟨mem_iUnion.mpr ⟨p, hz⟩, ?_, ?_⟩
    · exact haq.trans_le hi.1
    · exact hi.2.trans_lt hrb
  rw [← cardinal_copy p]
  exact mk_le_mk_of_subset hsub

/-- The plane reservoir consists of the horizontal and vertical lines with
reservoir coordinates. -/
def planeReservoir : Set (ℝ × ℝ) :=
  Prod.fst ⁻¹' realReservoir ∪ Prod.snd ⁻¹' realReservoir

/-- The plane reservoir is meagre. -/
theorem isMeagre_planeReservoir : IsMeagre planeReservoir := by
  exact (isMeagre_realReservoir.preimage_of_isOpenMap continuous_fst isOpenMap_fst).union
    (isMeagre_realReservoir.preimage_of_isOpenMap continuous_snd isOpenMap_snd)

/-- A nonconstant real projection of a continuum supplies continuum many
points in the plane reservoir. -/
theorem cardinal_inter_of_projection (C : PlaneContinuum)
    (f : (ℝ × ℝ) → ℝ) (hf : Continuous f)
    (hres : f ⁻¹' realReservoir ⊆ planeReservoir)
    {x y : ℝ × ℝ} (hx : x ∈ C.val) (hy : y ∈ C.val) (hxy : f x < f y) :
    #↥(C.val ∩ planeReservoir) = continuum := by
  apply le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0
  have hi : Icc (f x) (f y) ⊆ f '' C.val :=
    (C.property.2.1.image f hf.continuousOn).Icc_subset
      (mem_image_of_mem f hx) (mem_image_of_mem f hy)
  have hsub : realReservoir ∩ Ioo (f x) (f y) ⊆ f '' (C.val ∩ planeReservoir) := by
    intro z hz
    obtain ⟨w, hw, rfl⟩ := hi (Ioo_subset_Icc_self hz.2)
    exact ⟨w, ⟨hw, hres hz.1⟩, rfl⟩
  have hle := mk_le_mk_of_subset hsub
  rw [cardinal_inter_interval hxy] at hle
  exact hle.trans mk_image_le

/-- Every nondegenerate closed connected plane set has continuum many reservoir points. -/
theorem cardinal_inter_continuum (C : PlaneContinuum) :
    #↥(C.val ∩ planeReservoir) = continuum := by
  obtain ⟨x, hx, y, hy, hxy⟩ := C.property.2.2
  by_cases hfst : x.1 = y.1
  · have hsnd : x.2 ≠ y.2 := fun h ↦ hxy (Prod.ext hfst h)
    rcases lt_or_gt_of_ne hsnd with h | h
    · exact cardinal_inter_of_projection C Prod.snd continuous_snd
        (fun _ hz ↦ Or.inr hz) hx hy h
    · exact cardinal_inter_of_projection C Prod.snd continuous_snd
        (fun _ hz ↦ Or.inr hz) hy hx h
  · rcases lt_or_gt_of_ne hfst with h | h
    · exact cardinal_inter_of_projection C Prod.fst continuous_fst
        (fun _ hz ↦ Or.inl hz) hx hy h
    · exact cardinal_inter_of_projection C Prod.fst continuous_fst
        (fun _ hz ↦ Or.inl hz) hy hx h

/-- The meagre plane set meets each nondegenerate closed connected set in
continuum many points. -/
theorem reservoir_properties : IsMeagre planeReservoir ∧
    ∀ C : PlaneContinuum, #↥(C.val ∩ planeReservoir) = continuum :=
  ⟨isMeagre_planeReservoir, cardinal_inter_continuum⟩

/-- A closed nowhere dense set stays nowhere dense in a dense subspace. -/
theorem nowhereDense_preimage_dense {X : Type*} [TopologicalSpace X]
    {S F : Set X} (hS : Dense S) (hF : IsClosed F) (hn : IsNowhereDense F) :
    IsNowhereDense (((↑) : S → X) ⁻¹' F) := by
  rw [IsNowhereDense, (hF.preimage continuous_subtypeVal).closure_eq]
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨U, hU, he⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.mp
    (isOpen_interior : IsOpen (interior (((↑) : S → X) ⁻¹' F)))
  have hxU : x.val ∈ U := by
    change x ∈ ((↑) : S → X) ⁻¹' U
    rwa [he]
  have hd : Dense Fᶜ := by
    rw [← interior_eq_empty_iff_dense_compl]
    simpa [IsNowhereDense, hF.closure_eq] using hn
  obtain ⟨z, hzU, hzF⟩ := hd.inter_open_nonempty U hU ⟨x.val, hxU⟩
  obtain ⟨w, hw, hwS⟩ := hS.inter_open_nonempty (U ∩ Fᶜ)
    (hU.inter hF.isOpen_compl) ⟨z, hzU, hzF⟩
  have hwI : (⟨w, hwS⟩ : S) ∈ interior (((↑) : S → X) ⁻¹' F) := by
    rw [← he]
    exact hw.1
  have hwF : (⟨w, hwS⟩ : S) ∈ ((↑) : S → X) ⁻¹' F := interior_subset hwI
  exact hw.2 hwF

/-- A dense subspace contained in a meagre ambient set is meagre in itself. -/
theorem meagre_univ_of_dense_subset {X : Type*} [TopologicalSpace X]
    {S M : Set X} (hS : Dense S) (hM : IsMeagre M) (hSM : S ⊆ M) :
    IsMeagre (univ : Set S) := by
  obtain ⟨T, hT, hTc, hcover⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hM
  apply isMeagre_iff_countable_union_isNowhereDense.mpr
  refine ⟨(fun F : Set X ↦ ((↑) : S → X) ⁻¹' closure F) '' T, ?_, hTc.image _, ?_⟩
  · rintro _ ⟨F, hF, rfl⟩
    exact nowhereDense_preimage_dense hS isClosed_closure (hT F hF).closure
  · intro x _
    obtain ⟨F, hF, hxF⟩ := hcover (hSM x.property)
    exact mem_sUnion.mpr ⟨_, ⟨F, hF, rfl⟩, subset_closure hxF⟩

end TopologyByExample.BernsteinMeagreReservoir
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BrownMonotoneUnion
section _Consolidated_002

/-!
# `TopologyByExample.Theorems.BrownMonotoneUnion`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BrownMonotoneGluing
section _Consolidated_001

/-!
# Gluing stabilized open embeddings

Open embeddings defined on one source space can stabilize on increasing open
subsets. If those subsets cover the source and their stabilized images cover
the target, the stabilized map is a homeomorphism. This is the final gluing
step in the monotone union argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.BrownMonotone

variable {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open embeddings that stabilize on an increasing open exhaustion of their source. -/
structure StabilizingEmbeddings (X : Type*) (Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] where
  /-- The open subsets on which the maps have already stabilized. -/
  core : ℕ → Set X
  /-- Each stabilizing subset is open. -/
  isOpen_core : ∀ n, IsOpen (core n)
  /-- The stabilized regions increase. -/
  monotone_core : Monotone core
  /-- Every point eventually lies in a stabilized region. -/
  cover_core : ⋃ n, core n = univ
  /-- The sequence of open embeddings. -/
  map : ℕ → X → Y
  /-- Every map embeds the source as an open subspace of the target. -/
  isOpenEmbedding_map : ∀ n, IsOpenEmbedding (map n)
  /-- Later maps agree on every earlier stabilized region. -/
  agree : ∀ n m, n ≤ m → EqOn (map m) (map n) (core n)
  /-- The stabilized images cover the target. -/
  cover_image : ⋃ n, map n '' core n = univ

namespace StabilizingEmbeddings

variable (D : StabilizingEmbeddings X Y)

/-- The restrictions of the maps agree whenever their domains overlap. -/
theorem compatible (n m : ℕ) {x : X} (hn : x ∈ D.core n) (hm : x ∈ D.core m) :
    D.map n x = D.map m x := by
  rcases le_total n m with h | h
  · exact (D.agree n m h hn).symm
  · exact D.agree m n h hm

/-- The stabilized map, glued from the restrictions to the open cores. -/
def limitMap : C(X, Y) :=
  ContinuousMap.liftCover D.core
    (fun n ↦ ⟨fun x ↦ D.map n x, (D.isOpenEmbedding_map n).continuous.comp
      continuous_subtypeVal⟩)
    (fun n m _ hn hm ↦ D.compatible n m hn hm)
    (fun x ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ x)
      exact ⟨n, (D.isOpen_core n).mem_nhds hn⟩)

/-- The glued map equals every stabilized restriction. -/
theorem limitMap_eq {n : ℕ} {x : X} (hx : x ∈ D.core n) :
    D.limitMap x = D.map n x :=
  ContinuousMap.liftCover_coe (S := D.core) ⟨x, hx⟩

/-- The stabilized map is injective because two points occur in a common core. -/
theorem injective_limitMap : Function.Injective D.limitMap := by
  intro x y hxy
  obtain ⟨n, hn⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ x)
  obtain ⟨m, hm⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ y)
  rw [D.limitMap_eq (D.monotone_core (le_max_left n m) hn),
    D.limitMap_eq (D.monotone_core (le_max_right n m) hm)] at hxy
  exact (D.isOpenEmbedding_map (max n m)).injective hxy

/-- Exhaustion by stabilized images makes the glued map surjective. -/
theorem surjective_limitMap : Function.Surjective D.limitMap := by
  intro y
  obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.1 (D.cover_image.symm ▸ mem_univ y)
  exact ⟨x, D.limitMap_eq hx⟩

/-- The image of a set is the union of its images on the stabilized cores. -/
theorem image_limitMap (A : Set X) :
    D.limitMap '' A = ⋃ n, D.map n '' (A ∩ D.core n) := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ x)
    exact mem_iUnion.2 ⟨n, x, ⟨hx, hn⟩, (D.limitMap_eq hn).symm⟩
  · intro hy
    obtain ⟨n, x, ⟨hx, hn⟩, rfl⟩ := mem_iUnion.1 hy
    exact ⟨x, hx, D.limitMap_eq hn⟩

/-- The glued map is open because it locally agrees with an open embedding. -/
theorem isOpenMap_limitMap : IsOpenMap D.limitMap := by
  intro A hA
  rw [D.image_limitMap]
  exact isOpen_iUnion fun n ↦ (D.isOpenEmbedding_map n).isOpenMap _
    (hA.inter (D.isOpen_core n))

/-- Stabilized open embeddings with exhaustive source cores and target images glue to a
homeomorphism. -/
def homeomorph : X ≃ₜ Y :=
  (Equiv.ofBijective D.limitMap ⟨D.injective_limitMap, D.surjective_limitMap⟩)
    |>.toHomeomorphOfContinuousOpen D.limitMap.continuous D.isOpenMap_limitMap

/-- The resulting homeomorphism agrees with a given map on its stabilized core. -/
theorem homeomorph_eq {n : ℕ} {x : X} (hx : x ∈ D.core n) :
    D.homeomorph x = D.map n x := D.limitMap_eq hx

end StabilizingEmbeddings

end TopologyByExample.BrownMonotone

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.BrownMonotoneUnion
section _Consolidated_002

/-!
# Monotone unions of open cells

An increasing countable open cover by copies of a proper real normed space has
a union homeomorphic to that space. The proof repeatedly engulfs compact sets
while keeping earlier coordinate balls fixed, then glues the stabilized maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.BrownMonotone

variable {E : Type*} {X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [TopologicalSpace X]

/-- A positive open ball is homeomorphic to its ambient real normed space. -/
def ballHomeomorph (r : ℝ) (hr : 0 < r) : E ≃ₜ ball (0 : E) r :=
  Homeomorph.unitBall.trans (OpenPartialHomeomorph.unitBallBall 0 r hr).toHomeomorphSourceTarget

/-- A chart of the union whose whole image is contained in one stage. -/
structure BoundedChart (U : ℕ → Set X) (E : Type*) [TopologicalSpace E] where
  /-- The coordinate map into the eventual union. -/
  map : E → X
  /-- Coordinates embed as an open subspace. -/
  isOpenEmbedding_map : IsOpenEmbedding map
  /-- A stage containing the whole coordinate image. -/
  index : ℕ
  /-- The image remains inside the recorded stage. -/
  range_subset : range map ⊆ U index

variable {U : ℕ → Set X}

omit [NormedSpace ℝ E] [ProperSpace E] in
/-- An increasing open cover by Hausdorff spaces is Hausdorff. -/
theorem t2Space_of_open_exhaustion (hU : ∀ n, IsOpen (U n)) (hmono : Monotone U)
    (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E) : T2Space X := by
  rw [t2Space_iff_disjoint_nhds]
  intro x y hxy
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hcover.symm ▸ mem_univ x)
  obtain ⟨m, hm⟩ := mem_iUnion.1 (hcover.symm ▸ mem_univ y)
  let a : U (max n m) := ⟨x, hmono (le_max_left n m) hn⟩
  let b : U (max n m) := ⟨y, hmono (le_max_right n m) hm⟩
  let : T2Space (U (max n m)) := (e (max n m)).symm.t2Space
  have hab : a ≠ b := fun he ↦ hxy (congrArg Subtype.val he)
  have hf := (hU (max n m)).isOpenEmbedding_subtypeVal
  rw [← hf.map_nhds_eq a, ← hf.map_nhds_eq b]
  exact (disjoint_map hf.injective).2 (disjoint_nhds_nhds.2 hab)

omit [NormedSpace ℝ E] in
/-- A countable open-cell cover supplies a countable compact cover of the union. -/
theorem exists_compact_cover (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E) :
    ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ ⋃ n, K n = univ := by
  have hstage : ∀ n, IsSigmaCompact (U n) := by
    intro n
    have h := isSigmaCompact_univ.image
      (continuous_subtypeVal.comp (e n).symm.continuous)
    convert h using 1
    ext x
    simp only [mem_image, mem_univ, true_and]
    constructor
    · intro hx
      exact ⟨e n ⟨x, hx⟩, congrArg Subtype.val ((e n).symm_apply_apply ⟨x, hx⟩)⟩
    · rintro ⟨y, rfl⟩
      exact ((e n).symm y).property
  have h := isSigmaCompact_iUnion U hstage
  rw [hcover] at h
  exact h

variable [T2Space X]

/-- Enlarge a bounded chart to cover one compact target set while keeping a coordinate ball
fixed. The next, slightly larger coordinate ball contains the target set. -/
theorem BoundedChart.exists_grow (hU : ∀ n, IsOpen (U n)) (hmono : Monotone U)
    (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E)
    (s : BoundedChart U E) (n : ℕ) {L : Set X} (hL : IsCompact L) :
    ∃ t : BoundedChart U E,
      EqOn t.map s.map (closedBall 0 (n : ℝ)) ∧
        L ⊆ t.map '' ball 0 ((n : ℝ) + 1) := by
  obtain ⟨j, hj⟩ := hL.elim_directed_cover U hU (by rw [hcover]; exact subset_univ _)
    hmono.directed_le
  let k := max s.index j
  have hsk : range s.map ⊆ U k := s.range_subset.trans (hmono (le_max_left _ _))
  have hLk : L ⊆ U k := hj.trans (hmono (le_max_right _ _))
  let A := s.map '' ball 0 ((n : ℝ) + 1)
  have hA : IsOpen A := s.isOpenEmbedding_map.isOpenMap _ isOpen_ball
  have hAk : A ⊆ U k := (image_subset_range _ _).trans hsk
  let eA : A ≃ₜ E := (s.isOpenEmbedding_map.isEmbedding.homeomorphImage
    (ball 0 ((n : ℝ) + 1))).symm.trans (ballHomeomorph _ (by positivity)).symm
  have hK : IsCompact (s.map '' closedBall 0 (n : ℝ)) :=
    (isCompact_closedBall _ _).image s.isOpenEmbedding_map.continuous
  have hKA : s.map '' closedBall 0 (n : ℝ) ⊆ A :=
    image_mono (closedBall_subset_ball (lt_add_one _))
  obtain ⟨h, hfix, hfixk, hLA⟩ :=
    exists_engulfing hA (hU k) hAk eA (e k) hK hKA hL hLk
  have hk : h '' U k = U k := image_eq_self_of_eqOn_compl h hfixk
  let t : BoundedChart U E :=
    { map := h ∘ s.map
      isOpenEmbedding_map := h.isOpenEmbedding.comp s.isOpenEmbedding_map
      index := k
      range_subset := by
        rintro _ ⟨x, rfl⟩
        rw [← hk]
        exact mem_image_of_mem h (hsk (mem_range_self x)) }
  refine ⟨t, ?_, ?_⟩
  · intro x hx
    exact hfix (mem_image_of_mem s.map hx)
  · simpa only [t, A, image_comp] using hLA

/-- Brown's monotone union theorem for a proper real normed space, with Hausdorffness supplied
explicitly for the engulfing construction. -/
theorem nonempty_homeomorph_of_open_exhaustion_aux (hU : ∀ n, IsOpen (U n))
    (hmono : Monotone U) (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E) :
    Nonempty (X ≃ₜ E) := by
  obtain ⟨K, hK, hKcover⟩ := exists_compact_cover hcover e
  let initial : BoundedChart U E :=
    { map := fun y ↦ ((e 0).symm y : X)
      isOpenEmbedding_map := isOpenEmbedding_chart (hU 0) (e 0)
      index := 0
      range_subset := by rintro _ ⟨y, rfl⟩; exact ((e 0).symm y).property }
  have hstep := fun n (s : BoundedChart U E) ↦ s.exists_grow hU hmono hcover e n (hK n)
  let next := fun n s ↦ Classical.choose (hstep n s)
  let S : ℕ → BoundedChart U E := fun n ↦ Nat.rec initial (fun n s ↦ next n s) n
  have hS (n : ℕ) :
      EqOn (S (n + 1)).map (S n).map (closedBall 0 (n : ℝ)) ∧
        K n ⊆ (S (n + 1)).map '' ball 0 ((n : ℝ) + 1) :=
    Classical.choose_spec (hstep n (S n))
  let D : StabilizingEmbeddings E X :=
    { core := fun n ↦ ball 0 (n : ℝ)
      isOpen_core := fun _ ↦ isOpen_ball
      monotone_core := fun n m hnm ↦ ball_subset_ball (Nat.cast_le.2 hnm)
      cover_core := iUnion_ball_nat 0
      map := fun n ↦ (S n).map
      isOpenEmbedding_map := fun n ↦ (S n).isOpenEmbedding_map
      agree := by
        intro n m hnm x hx
        induction m, hnm using Nat.le_induction with
        | base => rfl
        | succ m hnm ih =>
          rw [(hS m).1 (closedBall_subset_closedBall (Nat.cast_le.2 hnm)
            (ball_subset_closedBall hx))]
          exact ih
      cover_image := by
        apply eq_univ_of_forall
        intro x
        obtain ⟨n, hn⟩ := mem_iUnion.1 (hKcover.symm ▸ mem_univ x)
        exact mem_iUnion.2 ⟨n + 1, by simpa only [Nat.cast_add, Nat.cast_one] using (hS n).2 hn⟩ }
  exact ⟨D.homeomorph.symm⟩

omit [T2Space X] in
/-- An increasing countable union of open copies of a proper real normed space is homeomorphic
to that space. No compatibility between the individual charts is required. -/
theorem nonempty_homeomorph_of_open_exhaustion (hU : ∀ n, IsOpen (U n))
    (hmono : Monotone U) (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E) :
    Nonempty (X ≃ₜ E) := by
  let : T2Space X := t2Space_of_open_exhaustion hU hmono hcover e
  exact nonempty_homeomorph_of_open_exhaustion_aux hU hmono hcover e

end TopologyByExample.BrownMonotone

end
end _Consolidated_002

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactPrefixes
section _Consolidated_003

/-!
# Uniform finite prefixes around compact sets

Finite products of Cantor spaces have a basis obtained by fixing a common
finite prefix in every coordinate. Compactness makes this depth uniform
around any compact subset of an open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

variable {ι : Type*} [Finite ι]

/-- A common-depth prefix neighbourhood in a finite power of Cantor space. -/
def prefixBox (x : ι → ℕ → Bool) (n : ℕ) : Set (ι → ℕ → Bool) :=
  {y | ∀ i, ∀ k < n, y i k = x i k}

/-- Common-prefix neighbourhoods are open. -/
theorem isOpen_prefixBox (x : ι → ℕ → Bool) (n : ℕ) : IsOpen (prefixBox x n) := by
  have he : prefixBox x n = ⋂ i, (fun y : ι → ℕ → Bool ↦ y i) ⁻¹'
      PiNat.cylinder (x i) n := by
    ext y
    simp only [prefixBox, mem_ofPred_eq, mem_iInter, mem_preimage]
    rfl
  rw [he]
  exact isOpen_iInter_of_finite fun i ↦
    (PiNat.isOpen_cylinder (fun _ ↦ Bool) (x i) n).preimage (continuous_apply i)

/-- Every open neighbourhood in a finite Cantor power contains a common-prefix neighbourhood. -/
theorem exists_prefixBox_subset {x : ι → ℕ → Bool} {U : Set (ι → ℕ → Bool)}
    (hU : IsOpen U) (hx : x ∈ U) : ∃ n, prefixBox x n ⊆ U := by
  classical
  let : Fintype ι := Fintype.ofFinite ι
  obtain ⟨V, hV, hVU⟩ := isOpen_pi_iff'.mp hU x hx
  have hi (i : ι) : ∃ n, PiNat.cylinder (x i) n ⊆ V i := by
    obtain ⟨_, ⟨z, n, rfl⟩, hxz, hzV⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open
        (hV i).2 (hV i).1
    refine ⟨n, fun y hy ↦ hzV ?_⟩
    intro k hk
    exact (hy k hk).trans (hxz k hk)
  choose N hN using hi
  refine ⟨Finset.univ.sup N, ?_⟩
  intro y hy
  apply hVU
  intro i _
  apply hN i
  intro k hk
  exact hy i k (hk.trans_le (Finset.le_sup (Finset.mem_univ i)))

/-- A compact set in an open set has one prefix depth which works at every point. -/
theorem IsCompact.exists_uniform_prefix {K U : Set (ι → ℕ → Bool)}
    (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ n, ∀ x ∈ K, prefixBox x n ⊆ U := by
  classical
  choose N hN using fun x : K ↦ exists_prefixBox_subset hU (hKU x.property)
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover (fun x : K ↦ prefixBox x.val (N x))
    (fun x ↦ isOpen_prefixBox x.val _) (by
      intro x hx
      exact mem_iUnion.mpr ⟨⟨x, hx⟩, fun _ _ _ ↦ rfl⟩)
  refine ⟨F.sup N, ?_⟩
  intro x hx y hy
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (hF hx)
  apply hN z
  intro i k hk
  exact (hy i k (hk.trans_le (Finset.le_sup hz))).trans (hxz i k hk)

end TopologyByExample.ScaleSets
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.LindelofSubparacompact
section _Consolidated_004

/-!
# Regular Lindelöf spaces have `σ`-discrete closed refinements

Every open cover of a regular Lindelöf space has a countable closed refinement, and a countable
family is `σ`-discrete (each singleton family is discrete). So every regular Lindelöf space is
subparacompact in the classical sense, `TopologyByExample.SigmaDiscreteClosedRefinable`.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

universe u

/-- Every regular Lindelöf space is subparacompact: every open cover has a countable closed
refinement, and each singleton closed family is discrete. -/
theorem SigmaDiscreteClosedRefinable.of_regularSpace_of_lindelofSpace (X : Type u)
    [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] : SigmaDiscreteClosedRefinable X := by
  classical
  intro 𝒰 h𝒰o h𝒰cov
  -- For each `x ∈ X`, pick `U x ∈ 𝒰` containing `x` and a closed neighborhood `F x ⊆ U x`.
  have hex : ∀ x : X, ∃ (V : Set X) (U : Set X), U ∈ 𝒰 ∧ IsOpen V ∧ x ∈ V ∧ closure V ⊆ U := by
    intro x
    have hx : x ∈ ⋃₀ 𝒰 := h𝒰cov.symm ▸ mem_univ x
    obtain ⟨U, hU𝒰, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨F, ⟨hFx, hFcl⟩, hFU⟩ := (closed_nhds_basis x).mem_iff.mp ((h𝒰o U hU𝒰).mem_nhds hxU)
    obtain ⟨V, hVF, hVo, hxV⟩ := mem_nhds_iff.mp hFx
    exact ⟨V, U, hU𝒰, hVo, hxV, (closure_minimal hVF hFcl).trans hFU⟩
  choose V U hU𝒰 hVo hxV hVcl using hex
  -- By Lindelöfness, extract a countable subcover `{V x | x ∈ S}`.
  obtain ⟨S, hScnt, hScov⟩ :=
    isLindelof_univ.elim_countable_subcover V hVo (fun x _ ↦ mem_iUnion.mpr ⟨x, hxV x⟩)
  by_cases hSne : S.Nonempty
  · have : Countable S := hScnt.to_subtype
    have : Nonempty S := hSne.to_subtype
    obtain ⟨enum, henum⟩ := exists_surjective_nat S
    refine ⟨fun _ ↦ PUnit, fun n _ ↦ closure (V (enum n).val), fun n ↦ ?_, ?_⟩
    · refine ⟨fun x ↦ ⟨univ, isOpen_univ, mem_univ x, fun _ _ _ _ ↦ rfl⟩,
        fun _ ↦ ⟨isClosed_closure, U (enum n).val, hU𝒰 (enum n).val, hVcl (enum n).val⟩⟩
    · ext x
      simp only [mem_iUnion, mem_univ, iff_true]
      obtain ⟨s, hsS, hxs⟩ := mem_iUnion₂.mp (hScov (mem_univ x))
      obtain ⟨n, hn⟩ := henum ⟨s, hsS⟩
      exact ⟨n, PUnit.unit, subset_closure (by simpa [congrArg Subtype.val hn] using hxs)⟩
  · rw [not_nonempty_iff_eq_empty] at hSne
    refine ⟨fun _ ↦ PEmpty, fun _ e ↦ e.elim, fun _ ↦
      ⟨fun x ↦ ⟨univ, isOpen_univ, mem_univ x, fun i ↦ i.elim⟩, fun e ↦ e.elim⟩, ?_⟩
    ext x
    have hx := hScov (mem_univ x)
    simp [hSne] at hx

end TopologyByExample
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.MADPCollection
section _Consolidated_005

/-!
# Positive pseudointersections for maximal almost-disjoint families

The positive sets of an infinite maximal almost-disjoint family form a
P-collection. This is the actual diagonal argument of van Douwen's Lemma 7.3,
using maximality to preserve infinitely many supported members at a limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- An almost-disjoint member has finite intersection with a finite union of other members. -/
theorem finite_inter_sUnion {𝒜 F : Set (Set ℕ)} (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (hF : F.Finite) (hFA : F ⊆ 𝒜) {A : Set ℕ} (hA : A ∈ 𝒜) (hnot : A ∉ F) :
    (A ∩ ⋃₀ F).Finite := by
  have h := hF.biUnion fun B hB ↦ h𝒜.finite_inter hA (hFA hB)
    (fun he ↦ hnot (he ▸ hB))
  apply h.subset
  rintro x ⟨hxA, B, hBF, hxB⟩
  exact mem_iUnion₂.mpr ⟨B, hBF, hxA, hxB⟩

/-- Removing finitely many family members leaves infinitely many points of a positive set. -/
theorem Positive.infinite_sdiff_sUnion {𝒜 F : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) {S : Set ℕ} (hS : Positive 𝒜 S)
    (hF : F.Finite) (hFA : F ⊆ 𝒜) : (S \ ⋃₀ F).Infinite := by
  obtain ⟨A, hAS, hnot⟩ := (hS.sdiff hF).nonempty
  have hsmall := finite_inter_sUnion h𝒜 hF hFA hAS.1 hnot
  apply (hAS.2.sdiff hsmall).mono
  rintro x ⟨hx, hnot⟩
  exact ⟨hx.2, fun h ↦ hnot ⟨hx.1, h⟩⟩

/-- The positive sets of a family are closed under decreasing countable pseudointersections. -/
def PositivePCollection (𝒜 : Set (Set ℕ)) : Prop :=
  ∀ Q : ℕ → Set ℕ, Antitone Q → (∀ n, Positive 𝒜 (Q n)) →
    ∃ S : Set ℕ, Positive 𝒜 S ∧ ∀ n, S ⊆* Q n

/-- Maximality forces a positive pseudointersection of every decreasing positive sequence. -/
theorem positivePCollection_of_maximal {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) : PositivePCollection 𝒜 := by
  classical
  intro Q hQ hpos
  let F : Set (Set ℕ) := ⋂ n, support 𝒜 (Q n)
  have hFA : F ⊆ 𝒜 := fun A hA ↦ (mem_iInter.mp hA 0).1
  have hFinf : F.Infinite := by
    by_contra hFinf
    have hF : F.Finite := not_infinite.mp hFinf
    let T : ℕ → Set ℕ := fun n ↦ Q n \ ⋃₀ F
    have hTinf (n : ℕ) : (T n).Infinite :=
      (hpos n).infinite_sdiff_sUnion h𝒜.toIsAlmostDisjointFamily hF hFA
    have hT : Antitone T := fun i j hij ↦ sdiff_subset_sdiff_left (hQ hij)
    obtain ⟨P, hPinf, hPT⟩ := exists_infinite_forall_almostSubset hTinf
      (fun _ _ hij ↦ almostSubset_of_subset (hT hij))
    obtain ⟨A, hA, hAP⟩ := h𝒜.meets_infinite P hPinf
    have hAF : A ∈ F := by
      apply mem_iInter.mpr
      intro n
      exact support_mono_almost ((hPT n).trans_subset sdiff_subset) ⟨hA, hAP⟩
    apply hAP
    apply (hPT 0).subset
    rintro x ⟨hxA, hxP⟩
    exact ⟨hxP, fun hxT ↦ hxT.2 (mem_sUnion.mpr ⟨A, hAF, hxA⟩)⟩
  let e : ℕ ↪ F := hFinf.natEmbedding
  obtain ⟨S, hSQ, hmeet⟩ := exists_almostSubset_meeting_infinite hQ
    (K := fun k ↦ (e k).val) (fun k n ↦ (mem_iInter.mp (e k).property n).2)
  refine ⟨S, ?_, hSQ⟩
  apply (infinite_range_of_injective (f := fun k ↦ (e k).val)
    (Subtype.val_injective.comp e.injective)).mono
  rintro A ⟨k, rfl⟩
  exact ⟨hFA (e k).property, hmeet k⟩

end TopologyByExample.MADSlicing
end
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.Morita.LemmaG
section _Consolidated_006

/-!
# A criterion for non-normality of products with Bing's Example H

Let `X` be a `T₁` space, `x₀ ∈ X`, `κ` a regular uncountable cardinal, `P` a set of size at least
`κ`, and `W h` (`h ∈ P`) open neighbourhoods of `x₀`. Suppose condition (G) holds: for every
`P' ⊆ P` of size at least `κ` and every choice of neighbourhoods `G f` of `x₀` (`f ∈ P'`), there
are a point `x` and a label `h ∈ P'` with `x ∉ W h` such that `x ∈ G f` for infinitely many
`f ∈ P'`. Then `X × BingH P` is not normal.

The proof separates the closed sets `C = ⋃ h, (X \ W h) × {point h}` and
`D = {x₀} × {point h | h ∈ P}`. Given an open set `O ⊇ D`, choose boxes
`G f ×ˢ spike (point f) (r f) (n f) ⊆ O`. A Δ-system argument and a pigeonhole on the finitely
many membership patterns over the root give `P'` of size at least `κ` on which the finite sets
`r f` form a Δ-system with root `R` and all labels lie in the same members of `R`. Condition (G)
then yields a point `(x, point h)` of `C` in the closure of `O`, by the intersection property of
Bing's Example H.

We also prove the Δ-system lemma for families of finite sets indexed by a set of size at least a
regular uncountable cardinal `κ`. Its proof is adapted from the library's uncountable version in
`TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace` (written by Gemini (Google's AI
model) under the direction of David R. MacIver), replacing countability by the bound `κ`.

## Main results

* `TopologyByExample.Morita.exists_deltaSystem`: the Δ-system lemma at a regular uncountable
  cardinal.
* `TopologyByExample.Morita.not_normalSpace_prod_bingH`: the criterion (Lemma G).

## References

The argument follows the method of K. Chiba (her 1985 thesis, read for its arguments on products
with Bing-type spaces), adapted to the present setting; the formulation of condition (G) is our
reconstruction, not claimed to be new. This file is infrastructure for the proof of Morita's
conjecture M(b) (catalogue problem TBE-OP-0042) in
`TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.Morita

/-- Pigeonhole at a regular cardinal: a map into a type of size less than `κ` has a fibre meeting
a set of size at least `κ` in at least `κ` points. -/
theorem exists_fiber_card_le {α β : Type} {κ : Cardinal.{0}} (hκ : κ.IsRegular) {S : Set α}
    (hS : κ ≤ #S) (φ : α → β) (hβ : #β < κ) : ∃ b, κ ≤ #(↥(S ∩ φ ⁻¹' {b})) := by
  obtain ⟨b, hb⟩ := infinite_pigeonhole_card (fun x : S ↦ φ x) κ hS hκ.aleph0_le
    (by rwa [hκ.cof_ord])
  refine ⟨b, hb.trans (mk_le_of_injective
    (f := fun x ↦ ⟨x.val.val, x.val.property, x.property⟩) ?_)⟩
  intro a b h
  exact Subtype.ext (Subtype.ext (congrArg Subtype.val h :))

/-- The Δ-system lemma for families of `k`-element sets indexed by a set of size at least a
regular cardinal `κ`. -/
theorem exists_deltaSystem_of_card_eq {α ι : Type} [DecidableEq ι] {κ : Cardinal.{0}}
    (hκ : κ.IsRegular) :
    ∀ (k : ℕ) (S : Set α) (F : α → Finset ι), κ ≤ #S → (∀ a ∈ S, (F a).card = k) →
      ∃ T ⊆ S, κ ≤ #T ∧ ∃ R : Finset ι, (∀ a ∈ T, R ⊆ F a) ∧
        T.Pairwise fun a b ↦ Disjoint (F a \ R) (F b \ R) := by
  intro k
  induction k with
  | zero =>
    intro S F hS hcard
    refine ⟨S, Subset.rfl, hS, ∅, fun _ _ ↦ Finset.empty_subset _, fun a ha b hb _ ↦ ?_⟩
    change Disjoint (F a \ ∅) (F b \ ∅)
    rw [Finset.card_eq_zero.1 (hcard a ha), Finset.empty_sdiff]
    exact Finset.disjoint_empty_left _
  | succ k ih =>
    intro S F hS hcard
    by_cases hex : ∃ i : ι, κ ≤ #({a ∈ S | i ∈ F a} : Set α)
    · obtain ⟨i, hi⟩ := hex
      let S' : Set α := {a ∈ S | i ∈ F a}
      let F' : α → Finset ι := fun a ↦ (F a).erase i
      have hcard' : ∀ a ∈ S', (F' a).card = k := by
        intro a ha
        change ((F a).erase i).card = k
        rw [Finset.card_erase_of_mem ha.2, hcard a ha.1]
        rfl
      obtain ⟨T, hTS', hTκ, R', hR'sub, hdisj⟩ := ih S' F' hi hcard'
      refine ⟨T, hTS'.trans (fun _ h ↦ h.1), hTκ, insert i R', fun a ha ↦ ?_, ?_⟩
      · refine Finset.insert_subset (hTS' ha).2 ?_
        exact (hR'sub a ha).trans (Finset.erase_subset i (F a))
      · intro a ha b hb hab
        have hsub : ∀ c, F c \ insert i R' ⊆ F' c \ R' := by
          intro c x hx
          rw [Finset.mem_sdiff, Finset.mem_insert, not_or] at hx
          exact Finset.mem_sdiff.2 ⟨Finset.mem_erase.2 ⟨hx.2.1, hx.1⟩, hx.2.2⟩
        exact (hdisj ha hb hab).mono (hsub a) (hsub b)
    · push Not at hex
      let Good : Set (Set α) :=
        {T : Set α | T ⊆ S ∧ T.Pairwise fun a b ↦ Disjoint (F a) (F b)}
      have hchain : ∀ c ⊆ Good, IsChain (· ⊆ ·) c →
          ∃ ub ∈ Good, ∀ T ∈ c, T ⊆ ub := by
        intro c hc hch
        refine ⟨⋃₀ c, ⟨sUnion_subset fun T hT ↦ (hc hT).1, ?_⟩,
          fun T hT ↦ subset_sUnion_of_mem hT⟩
        intro a ha b hb hab
        obtain ⟨T₁, hT₁c, haT₁⟩ := mem_sUnion.1 ha
        obtain ⟨T₂, hT₂c, hbT₂⟩ := mem_sUnion.1 hb
        rcases hch.total hT₁c hT₂c with h12 | h21
        · exact (hc hT₂c).2 (h12 haT₁) hbT₂ hab
        · exact (hc hT₁c).2 haT₁ (h21 hbT₂) hab
      obtain ⟨T, hTmax⟩ := zorn_subset Good hchain
      refine ⟨T, hTmax.prop.1, ?_, ∅, fun _ _ ↦ Finset.empty_subset _, ?_⟩
      · by_contra hlt
        push Not at hlt
        let U : Set α := ⋃ a ∈ T, ⋃ i ∈ (F a : Set ι), {b ∈ S | i ∈ F b}
        have hUκ : #U < κ := by
          refine (card_biUnion_lt_iff_forall_of_isRegular hκ hlt).2 fun a _ ↦ ?_
          refine (card_biUnion_lt_iff_forall_of_isRegular hκ ?_).2 fun i _ ↦ hex i
          exact (lt_aleph0_of_finite _).trans_le hκ.aleph0_le
        have hnsub : ¬(S ⊆ U) := fun hsub ↦
          (hUκ.trans_le hS).not_ge (mk_le_mk_of_subset hsub)
        rw [not_subset] at hnsub
        obtain ⟨c, hcS, hcU⟩ := hnsub
        have hcdisj : ∀ a ∈ T, Disjoint (F c) (F a) := by
          intro a haT
          rw [Finset.disjoint_left]
          intro i hic hia
          exact hcU (mem_iUnion₂.2 ⟨a, haT, mem_iUnion₂.2 ⟨i, hia, hcS, hic⟩⟩)
        have hins : insert c T ∈ Good := by
          refine ⟨insert_subset hcS hTmax.prop.1, ?_⟩
          intro a ha b hb hab
          rcases mem_insert_iff.1 ha with rfl | haT <;>
            rcases mem_insert_iff.1 hb with rfl | hbT
          · exact False.elim (hab rfl)
          · exact hcdisj b hbT
          · exact (hcdisj a haT).symm
          · exact hTmax.prop.2 haT hbT hab
        have hcT : c ∈ T := (hTmax.eq_of_subset hins (subset_insert c T)) ▸ mem_insert c T
        have hne : (F c).Nonempty :=
          Finset.card_pos.1 (by rw [hcard c hcS]; exact Nat.succ_pos k)
        obtain ⟨i, hi⟩ := hne
        exact hcU (mem_iUnion₂.2 ⟨c, hcT, mem_iUnion₂.2 ⟨i, hi, hcS, hi⟩⟩)
      · intro a ha b hb hab
        simpa only [Finset.sdiff_empty] using hTmax.prop.2 ha hb hab

/-- **Δ-system lemma** at a regular uncountable cardinal `κ`: a family of finite sets indexed by
a set of size at least `κ` has a subfamily, indexed by a set of size at least `κ`, whose members
pairwise meet exactly in a common finite root. -/
theorem exists_deltaSystem {α ι : Type} [DecidableEq ι] {κ : Cardinal.{0}}
    (hκ : κ.IsRegular) (hκ₁ : ℵ₀ < κ) {S : Set α} (hS : κ ≤ #S) (F : α → Finset ι) :
    ∃ T ⊆ S, κ ≤ #T ∧ ∃ R : Finset ι, (∀ a ∈ T, R ⊆ F a) ∧
      T.Pairwise fun a b ↦ Disjoint (F a \ R) (F b \ R) := by
  obtain ⟨k, hk⟩ := exists_fiber_card_le hκ hS (fun a ↦ (F a).card) (by rwa [mk_nat])
  obtain ⟨T, hT, hTκ, R, hR⟩ :=
    exists_deltaSystem_of_card_eq hκ k _ F hk fun a ha ↦ ha.2
  exact ⟨T, hT.trans inter_subset_left, hTκ, R, hR⟩

/-- **Lemma G.** Let `X` be `T₁`, `x₀ ∈ X`, `κ` regular uncountable and `W h` (`h ∈ P`) open
neighbourhoods of `x₀`, with `P` of size at least `κ`. If for every `P' ⊆ P` of size at least `κ`
and every choice of neighbourhoods `G f` of `x₀` (`f ∈ P'`) some point `x` lies outside some
`W h` (`h ∈ P'`) and inside infinitely many of the `G f` (`f ∈ P'`), then `X × BingH P` is not
normal. -/
theorem not_normalSpace_prod_bingH {X P : Type} [TopologicalSpace X] [T1Space X]
    {κ : Cardinal.{0}} (hκ : κ.IsRegular) (hκ₁ : ℵ₀ < κ) (hP : κ ≤ #P)
    (x₀ : X) (W : P → Set X) (hWo : ∀ h, IsOpen (W h)) (hWx : ∀ h, x₀ ∈ W h)
    (hG : ∀ P' : Set P, κ ≤ #P' → ∀ G : P → Set X, (∀ f ∈ P', G f ∈ 𝓝 x₀) →
      ∃ x, ∃ h ∈ P', x ∉ W h ∧ {f ∈ P' | x ∈ G f}.Infinite) :
    ¬ NormalSpace (X × BingH P) := by
  classical
  intro hN
  let C : Set (X × BingH P) := {z | ∃ h, z.1 ∉ W h ∧ z.2 = BingH.point h}
  let D : Set (X × BingH P) := {x₀} ×ˢ range BingH.point
  have hD : IsClosed D := isClosed_singleton.prod BingH.isClosed_principals
  have hC : IsClosed C := by
    refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun ⟨z1, z2⟩ hz ↦ ?_)
    by_cases hzp : z2 ∈ range BingH.point
    · obtain ⟨h, rfl⟩ := hzp
      have hzW : z1 ∈ W h := by
        by_contra hn
        exact hz ⟨h, hn, rfl⟩
      refine mem_of_superset (prod_mem_nhds ((hWo h).mem_nhds hzW)
        ((BingH.isOpen_spike h ∅ 0).mem_nhds (mem_union_left _ rfl))) ?_
      rintro w ⟨hw1, hw2⟩ ⟨h', hh'1, hh'2⟩
      rw [hh'2, BingH.point_mem_spike_iff] at hw2
      rw [BingH.point_injective hw2] at hh'1
      exact hh'1 hw1
    · refine mem_of_superset (prod_mem_nhds univ_mem
        ((BingH.isOpen_singleton_of_not_principal hzp).mem_nhds rfl)) ?_
      rintro w ⟨-, hw2⟩ ⟨h', -, hh'2⟩
      exact hzp ⟨h', hh'2.symm.trans hw2⟩
  have hCD : Disjoint C D := by
    refine disjoint_left.2 ?_
    rintro z ⟨h, hzW, -⟩ ⟨hz1, -⟩
    exact hzW (hz1 ▸ hWx h)
  obtain ⟨U, O, hU, hO, hCU, hDO, hUO⟩ := normal_separation hC hD hCD
  have key : ∀ f : P, ∃ G ∈ 𝓝 x₀, ∃ a : Finset (Set P) × ℕ,
      G ×ˢ BingH.spike (BingH.point f) a.1 a.2 ⊆ O := by
    intro f
    have hmem : O ∈ 𝓝 (x₀, BingH.point f) :=
      hO.mem_nhds (hDO ⟨rfl, mem_range_self f⟩)
    obtain ⟨⟨G, a⟩, ⟨hG0, -⟩, hsub⟩ :=
      ((𝓝 x₀).basis_sets.prod_nhds (BingH.nhds_point f)).mem_iff.1 hmem
    exact ⟨G, hG0, a, hsub⟩
  choose G hGx a hsub using key
  obtain ⟨T, -, hTκ, R, -, hTdisj⟩ :=
    exists_deltaSystem hκ hκ₁ (S := univ) (by rwa [mk_univ]) (fun f ↦ (a f).1)
  let φ : P → (↥R → Prop) := fun f q ↦ f ∈ (q : Set P)
  obtain ⟨c, hc⟩ := exists_fiber_card_le hκ hTκ φ
    ((lt_aleph0_of_finite _).trans_le hκ.aleph0_le)
  obtain ⟨x, h, ⟨hhT, hhc⟩, hxW, hI⟩ :=
    hG (T ∩ φ ⁻¹' {c}) hc G fun f _ ↦ hGx f
  have hxC : (x, BingH.point h) ∈ C := ⟨h, hxW, rfl⟩
  have hcl : (x, BingH.point h) ∈ closure O := by
    refine (mem_closure_iff_nhds_basis
      ((𝓝 x).basis_sets.prod_nhds (BingH.nhds_point h))).2 ?_
    rintro ⟨A, b⟩ ⟨hA, -⟩
    let B : Set P := {f ∈ T ∩ φ ⁻¹' {c} | ∃ q ∈ b.1, q ∈ (a f).1 ∧ q ∉ R}
    have hsing : ∀ q, ({f ∈ T | q ∈ (a f).1 \ R} : Set P).Subsingleton := by
      rintro q f ⟨hf, hqf⟩ f' ⟨hf', hqf'⟩
      by_contra hne
      exact Finset.disjoint_left.1 (hTdisj hf hf' hne) hqf hqf'
    have hB : B.Finite := by
      refine (b.1.finite_toSet.biUnion fun q _ ↦ (hsing q).finite).subset ?_
      rintro f ⟨⟨hfT, -⟩, q, hq, hqf, hqR⟩
      exact mem_iUnion₂.2 ⟨q, hq, hfT, Finset.mem_sdiff.2 ⟨hqf, hqR⟩⟩
    obtain ⟨f, ⟨⟨hfT, hfc⟩, hxf⟩, hfB⟩ := (hI.sdiff hB).nonempty
    have hagree : ∀ q ∈ b.1, q ∈ (a f).1 → (h ∈ q ↔ f ∈ q) := by
      intro q hq hqf
      have hqR : q ∈ R := by
        by_contra hqR
        exact hfB ⟨⟨hfT, hfc⟩, q, hq, hqf, hqR⟩
      have he : φ h = φ f := hhc.trans hfc.symm
      exact Iff.of_eq (congrFun he ⟨q, hqR⟩)
    obtain ⟨z, hz1, hz2⟩ := BingH.tail_inter_tail_nonempty b.2 (a f).2 hagree
    exact ⟨(x, z), hsub f ⟨hxf, Or.inr hz2⟩, mem_of_mem_nhds hA, Or.inr hz1⟩
  obtain ⟨w, hwU, hwO⟩ := mem_closure_iff.1 hcl U hU (hCU hxC)
  exact disjoint_left.1 hUO hwU hwO

end TopologyByExample.Morita
end
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.NagataSmirnov
section _Consolidated_007

/-!
# `TopologyByExample.Theorems.NagataSmirnov`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.LocallyFiniteMap
section _Consolidated_001

/-!
# Locally finite families as maps into a uniform function space

A bounded family of continuous real functions, each zero outside a member of a
locally finite family, defines a continuous map into the uniform function
metric. Near any point only finitely many coordinates can be nonzero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped BoundedContinuousFunction

namespace TopologyByExample

variable {X ι : Type*} [TopologicalSpace X] [TopologicalSpace ι] [DiscreteTopology ι]

/-- A uniformly bounded family gives a pointwise map into bounded functions on a discrete index. -/
def boundedFamilyMap (f : ι → C(X, ℝ)) (hf : ∀ i x, f i x ∈ Icc (0 : ℝ) 1) :
    X → ι →ᵇ ℝ := fun x ↦
  BoundedContinuousFunction.mkOfDiscrete (fun i ↦ f i x) 1
    (fun i j ↦ Real.dist_le_of_mem_Icc_01 (hf i x) (hf j x))

/-- Evaluation of the bounded family map is the original coordinate function. -/
@[simp] theorem boundedFamilyMap_apply (f : ι → C(X, ℝ)) (hf : ∀ i x, f i x ∈ Icc (0 : ℝ) 1)
    (x : X) (i : ι) : boundedFamilyMap f hf x i = f i x := rfl

/-- Local finiteness of supports upgrades coordinatewise continuity to uniform-metric continuity. -/
theorem continuous_boundedFamilyMap (f : ι → C(X, ℝ)) (hf : ∀ i x, f i x ∈ Icc (0 : ℝ) 1)
    (U : ι → Set X) (hU : LocallyFinite U) (hzero : ∀ i x, x ∉ U i → f i x = 0) :
    Continuous (boundedFamilyMap f hf) := by
  apply continuous_iff_continuousAt.2
  intro x
  refine (nhds_basis_closedBall.tendsto_right_iff).2 fun ε hε ↦ ?_
  obtain ⟨V, hxV, hfin⟩ := hU x
  have hcoord : ∀ᶠ y in 𝓝 x, ∀ i ∈ {i | (U i ∩ V).Nonempty},
      dist (f i y) (f i x) ≤ ε := by
    apply (eventually_all_finite hfin).2
    intro i _
    exact (f i).continuous.continuousAt (closedBall_mem_nhds _ hε)
  filter_upwards [hxV, hcoord] with y hyV hy
  apply (BoundedContinuousFunction.dist_le hε.le).2
  intro i
  by_cases hi : (U i ∩ V).Nonempty
  · exact hy i hi
  · have hix : x ∉ U i := fun hx ↦ hi ⟨x, hx, mem_of_mem_nhds hxV⟩
    have hiy : y ∉ U i := fun hy ↦ hi ⟨y, hy, hyV⟩
    simp only [boundedFamilyMap_apply, hzero i x hix, hzero i y hiy, dist_self]
    exact hε.le

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.NagataSmirnov
section _Consolidated_002

/-!
# Nagata–Smirnov metrization: sufficiency

A regular space with a sigma-locally finite basis maps into a countable product
of uniform function spaces. For each pair of basis layers, Urysohn functions
separate the closed inner cores from the complements of outer basis members.
Local finiteness makes each uniform-function coordinate continuous, and the
closed cores recover every neighbourhood. The resulting inducing map yields a
compatible pseudometric; the T0 hypothesis makes the space metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric
open scoped BoundedContinuousFunction

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [RegularSpace X] [SigmaLocallyFiniteBase X]

/-- A regular space with a sigma-locally finite basis is pseudometrizable. -/
theorem pseudoMetrizableSpace_of_sigmaLocallyFiniteBase : PseudoMetrizableSpace X := by
  classical
  let := normalSpace_of_sigmaLocallyFiniteBase (X := X)
  obtain ⟨B, hB, hBf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  let Core (m : ℕ) (U : Set X) := closure (SigmaLocallyFiniteBase.innerUnion B m U)
  have hCore m U : Core m U ⊆ U :=
    SigmaLocallyFiniteBase.closure_innerUnion_subset B hBf m U
  have hex (k : ℕ × ℕ) (U : B k.1) : ∃ f : C(X, ℝ),
      (∀ x, x ∉ U.val → f x = 0) ∧
      (∀ x, x ∈ Core k.2 U.val → f x = 1) ∧ ∀ x, f x ∈ Icc (0 : ℝ) 1 := by
    obtain ⟨f, hzero, hone, hbound⟩ := exists_continuous_zero_one_of_isClosed
      (hB.isOpen (mem_iUnion.2 ⟨k.1, U.property⟩)).isClosed_compl
      (isClosed_closure (s := SigmaLocallyFiniteBase.innerUnion B k.2 U.val))
      (disjoint_left.2 fun _ hx hc ↦ hx (hCore k.2 U.val hc))
    exact ⟨f, hzero, hone, hbound⟩
  choose f hfzero hfone hfbound using hex
  let (n : ℕ) : TopologicalSpace (B n) := ⊥
  let (n : ℕ) : DiscreteTopology (B n) := ⟨rfl⟩
  let Y := ∀ k : ℕ × ℕ, B k.1 →ᵇ ℝ
  let F : X → Y := fun x k ↦ boundedFamilyMap (f k) (hfbound k) x
  have hF : Continuous F := continuous_pi fun k ↦
    continuous_boundedFamilyMap (f k) (hfbound k) Subtype.val (hBf k.1) (hfzero k)
  have hFind : IsInducing F := by
    apply isInducing_iff_nhds.2
    intro x
    apply le_antisymm (hF.continuousAt.le_comap)
    apply hB.nhds_hasBasis.ge_iff.2
    rintro U ⟨hU, hxU⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 hU
    obtain ⟨V, hV, hxV, hVU⟩ := hB.exists_closure_subset (hB.mem_nhds hU hxU)
    obtain ⟨m, hm⟩ := mem_iUnion.1 hV
    let u : B n := ⟨U, hn⟩
    have hxCore : x ∈ Core m U := subset_closure
      (mem_iUnion.2 ⟨⟨⟨V, hm⟩, hVU⟩, hxV⟩)
    have hxOne : F x (n, m) u = 1 := hfone (n, m) u x hxCore
    have hev : Continuous (fun y : Y ↦ y (n, m) u) :=
      (BoundedContinuousFunction.lipschitz_eval_const u).continuous.comp
        (continuous_apply (n, m))
    have hnh : {y : Y | 0 < y (n, m) u} ∈ 𝓝 (F x) :=
      (isOpen_lt continuous_const hev).mem_nhds (by
        change 0 < F x (n, m) u
        rw [hxOne]
        exact zero_lt_one)
    apply Filter.mem_of_superset (Filter.preimage_mem_comap hnh)
    intro y hy
    change 0 < f (n, m) u y at hy
    by_contra hyU
    rw [hfzero (n, m) u y hyU] at hy
    exact lt_irrefl _ hy
  exact hFind.pseudoMetrizableSpace

/-- Nagata–Smirnov sufficiency: a regular T0 space with a sigma-locally finite
basis is metrizable. -/
theorem metrizableSpace_of_sigmaLocallyFiniteBase [T0Space X] : MetrizableSpace X := by
  let := pseudoMetrizableSpace_of_sigmaLocallyFiniteBase (X := X)
  infer_instance

end TopologyByExample

end
end _Consolidated_002

end _Consolidated_007

-- Source: TopologyByExample.Theorems.NowhereSeparable
section _Consolidated_008

/-!
# A nowhere-separable open part of a nonseparable ccc space

A maximal disjoint family of separable nonempty open sets is countable.
Its union cannot be dense in a nonseparable space. The complement of its
closure is therefore a nonempty open set containing no nonempty separable
open subset. For a dense linear order, one can choose an interval inside it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A nonseparable ccc space has a nonempty open part without separable open subsets. -/
theorem exists_open_nowhere_separable_of_ccc {X : Type*} [TopologicalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (hns : ¬SeparableSpace X) :
    ∃ O : Set X, IsOpen O ∧ O.Nonempty ∧
      ∀ V ⊆ O, IsOpen V → V.Nonempty → ¬SeparableSpace V := by
  classical
  let F : Set (Set X) := {V | IsOpen V ∧ V.Nonempty ∧ SeparableSpace V}
  obtain ⟨M, hMF, hMd, hmax⟩ := exists_maximal_disjoint_subfamily F
  have hMc : M.Countable := hccc M (fun V hV ↦ ⟨(hMF hV).1, (hMF hV).2.1⟩) hMd
  let : Countable M := hMc.to_subtype
  have hsep : IsSeparable (⋃ V : M, V.val) := IsSeparable.iUnion fun V ↦ by
    let : SeparableSpace V.val := (hMF V.property).2.2
    exact IsSeparable.of_subtype V.val
  have hnd : ¬Dense (⋃ V : M, V.val) := fun hd ↦ hns (hd.isSeparable_iff.mp hsep)
  have hne : (closure (⋃ V : M, V.val))ᶜ.Nonempty := by
    apply nonempty_compl.mpr
    intro he
    exact hnd (dense_iff_closure_eq.mpr he)
  refine ⟨_, isClosed_closure.isOpen_compl, hne, ?_⟩
  intro V hVO hVo hVne hVs
  have hd : ∀ U ∈ M, Disjoint V U := by
    intro U hU
    apply Set.disjoint_left.mpr
    intro x hxV hxU
    exact hVO hxV (subset_closure (mem_iUnion.mpr ⟨⟨U, hU⟩, hxU⟩))
  have hVM := hmax V ⟨hVo, hVne, hVs⟩ hd
  exact (Set.not_nonempty_iff_eq_empty.mpr (disjoint_self.mp (hd V hVM))) hVne

/-- A nonseparable ccc dense linear order contains a nowhere-separable open interval. -/
theorem exists_nowhere_separable_interval_of_ccc {X : Type*} [LinearOrder X]
    [DenselyOrdered X] [Nontrivial X] [TopologicalSpace X] [OrderTopology X]
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (hns : ¬SeparableSpace X) :
    ∃ a b : X, a < b ∧
      ∀ c d : X, c < d → Ioo c d ⊆ Ioo a b → ¬SeparableSpace (Ioo c d) := by
  obtain ⟨O, hOo, hOne, hO⟩ := exists_open_nowhere_separable_of_ccc hccc hns
  obtain ⟨a, b, hab, hsub⟩ := hOo.exists_Ioo_subset hOne
  exact ⟨a, b, hab, fun c d hcd hcdab ↦
    hO _ (hcdab.trans hsub) isOpen_Ioo (nonempty_Ioo.mpr hcd)⟩

end TopologyByExample
end

end _Consolidated_008
