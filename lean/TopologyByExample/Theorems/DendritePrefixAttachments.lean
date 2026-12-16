/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAttachmentMaps
public import TopologyByExample.Theorems.DendriteRetractions
public import TopologyByExample.Theorems.FiniteArcCovers
public import TopologyByExample.Theorems.SparseTwin003

/-!
# `TopologyByExample.Theorems.DendritePrefixAttachments`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.DendriteGateAttachments
section _Consolidated_001

/-!
# Identifying finite hull extensions with actual interval attachments

Adjoining a point outside a closed connected subset adds exactly the arc
from its first-point gate. The resulting union is homeomorphic to the actual
interval-attachment carrier. This homeomorphism fixes the old subset and
intertwines the first-point retraction with the coordinate projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]
variable [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X]
variable (hX : NoSimpleClosedCurve X) (K : Set X) (hK : IsClosed K) (hne : K.Nonempty)
variable (y : X) (hy : y ∉ K)

/-- The chosen first-point gate, regarded as a point of the old subset. -/
def gatePoint : K := ⟨gateMap K hK hne y, (gateMap_isGate hK hne y).1⟩

omit [T2Space X] [CompactSpace X] [LocallyPathConnectedSpace X] in
include hy in
/-- A point outside the target differs from its gate. -/
theorem gatePoint_ne : (gatePoint K hK hne y).val ≠ y := by
  intro he
  exact hy (he ▸ (gatePoint K hK hne y).property)

/-- An actual injective path along the newly added gate arc. -/
def gateArc : Path (gatePoint K hK hne y).val y :=
  (InjectivelyPathConnectedSpace.exists_injective_path _ _ (gatePoint_ne K hK hne y hy)).choose

omit [T2Space X] [CompactSpace X] [LocallyPathConnectedSpace X] in
/-- The new gate arc is injective. -/
theorem injective_gateArc : Function.Injective (gateArc K hK hne y hy) :=
  (InjectivelyPathConnectedSpace.exists_injective_path _ _ (gatePoint_ne K hK hne y hy)).choose_spec

omit [CompactSpace X] in
include hX in
/-- The path parametrizes exactly the intrinsic arc from the gate to the new point. -/
theorem range_gateArc : range (gateArc K hK hne y hy) = arcHull (gatePoint K hK hne y).val y :=
  range_eq_arcHull hX _ (injective_gateArc K hK hne y hy)

omit [CompactSpace X] in
include hX in
/-- The new arc meets the old connected target only at its gate. -/
theorem gateArc_inter_target : range (gateArc K hK hne y hy) ∩ K =
    {(gatePoint K hK hne y).val} := by
  rw [range_gateArc hX, arcHull_comm]
  exact (gateMap_isGate hK hne y).2

/-- Glue the old subset and its new gate arc into the original space. -/
def gateAttachmentMap : C(ArcAttachment.Space (gatePoint K hK hne y), X) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  exact ArcAttachment.extend (gatePoint K hK hne y) ⟨Subtype.val, continuous_subtypeVal⟩
    (gateArc K hK hne y hy).toContinuousMap (gateArc K hK hne y hy).source

omit [LocallyPathConnectedSpace X] in
/-- The gate attachment map fixes the old subset exactly. -/
theorem gateAttachmentMap_base (x : K) :
    gateAttachmentMap K hK hne y hy (ArcAttachment.base (gatePoint K hK hne y) x) = x.val :=
  ArcAttachment.extensionFun_base _ _ _ _

omit [LocallyPathConnectedSpace X] in
/-- The gate attachment map follows its prescribed new arc. -/
theorem gateAttachmentMap_arm (t : I) :
    gateAttachmentMap K hK hne y hy (ArcAttachment.arm (gatePoint K hK hne y) t) =
      gateArc K hK hne y hy t :=
  ArcAttachment.extensionFun_arm _ _ _ (gateArc K hK hne y hy).source t

include hX in
/-- The old subset and its gate arc are embedded without new identifications. -/
theorem injective_gateAttachmentMap : Function.Injective (gateAttachmentMap K hK hne y hy) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  apply ArcAttachment.injective_extend _ _ _ (gateArc K hK hne y hy).source Subtype.val_injective
    (injective_gateArc K hK hne y hy)
  change range (Subtype.val : K → X) ∩ range (gateArc K hK hne y hy) ⊆ _
  rw [Subtype.range_val, inter_comm, gateArc_inter_target hX]
  exact subset_rfl

/-- The actual enlarged continuum obtained by adding the gate arc. -/
def gateAttachmentCarrier : Set X := K ∪ arcHull (gatePoint K hK hne y).val y

include hX in
/-- The map's range is exactly the enlarged continuum. -/
theorem range_gateAttachmentMap : range (gateAttachmentMap K hK hne y hy) =
    gateAttachmentCarrier K hK hne y := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  rw [gateAttachmentMap, ArcAttachment.range_extend]
  change range (Subtype.val : K → X) ∪ range (gateArc K hK hne y hy) = _
  rw [Subtype.range_val, range_gateArc hX]
  rfl

/-- The actual homeomorphism from an interval attachment to the enlarged subcontinuum. -/
def gateAttachmentHomeomorph :
    ArcAttachment.Space (gatePoint K hK hne y) ≃ₜ gateAttachmentCarrier K hK hne y := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  exact ((gateAttachmentMap K hK hne y hy).continuous.isClosedEmbedding
    (injective_gateAttachmentMap hX K hK hne y hy)).isEmbedding.toHomeomorph.trans
      (Homeomorph.setCongr (range_gateAttachmentMap hX K hK hne y hy))

/-- The homeomorphism fixes the old subset pointwise in the ambient space. -/
theorem gateAttachmentHomeomorph_base (x : K) :
    (gateAttachmentHomeomorph hX K hK hne y hy
      (ArcAttachment.base (gatePoint K hK hne y) x)).val = x.val :=
  gateAttachmentMap_base K hK hne y hy x

/-- The new endpoint is sent to the adjoined point. -/
theorem gateAttachmentHomeomorph_tip :
    (gateAttachmentHomeomorph hX K hK hne y hy
      (ArcAttachment.arm (gatePoint K hK hne y) 1)).val = y := by
  change gateAttachmentMap K hK hne y hy (ArcAttachment.arm (gatePoint K hK hne y) 1) = y
  rw [gateAttachmentMap_arm]
  exact (gateArc K hK hne y hy).target

include hX in
/-- The first-point retraction corresponds exactly to the attachment projection. -/
theorem gateMap_gateAttachmentMap (hconn : IsPreconnected K)
    (z : ArcAttachment.Space (gatePoint K hK hne y)) :
    gateMap K hK hne (gateAttachmentMap K hK hne y hy z) =
      (ArcAttachment.projection (gatePoint K hK hne y) z).val := by
  have hz : z ∈ range (ArcAttachment.base (gatePoint K hK hne y)) ∪
      range (ArcAttachment.arm (gatePoint K hK hne y)) :=
    ArcAttachment.range_base_union_range_arm (gatePoint K hK hne y) ▸ mem_univ z
  rcases hz with ⟨x, rfl⟩ | ⟨t, rfl⟩
  · rw [gateAttachmentMap_base]
    exact gateMap_eq_self hX hK hne hconn x.property
  · rw [gateAttachmentMap_arm]
    apply gateMap_eq_of_gate hX hK hne hconn
    apply IsGate.of_mem_arcHull hX (gateMap_isGate hK hne y)
    change gateArc K hK hne y hy t ∈ arcHull y (gatePoint K hK hne y).val
    rw [← arcHull_comm (gatePoint K hK hne y).val y, ← range_gateArc hX]
    exact mem_range_self t

end TopologyByExample.DendriteTheory

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.DendritePrefixTrees
section _Consolidated_002

/-!
# A sequence adding at most one source arc at a time

Finite initial segments of a dense sequence determine rooted finite arc hulls.
At each step either the hull is unchanged or one actual gate arc is added.
The first-point retractions converge uniformly to the identity. The endpoints
and all future gate centers form a prescribed countable set, available before
any target embeddings are chosen.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Metric

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [MetricSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X) (a : X) (d : ℕ → X)

/-- The endpoints occurring before a given index. -/
def prefixVertices (n : ℕ) : Finset X := by
  classical
  exact (Finset.range n).image d

/-- The finite hull generated by an initial segment of the chosen sequence. -/
def prefixCarrier (n : ℕ) : Set X := finiteArcHull a (prefixVertices d n)

/-- The actual subspace at a stage of the single-arc approximation. -/
abbrev PrefixStage (n : ℕ) := prefixCarrier a d n

include hX in
/-- Prefix hulls are compact. -/
theorem isCompact_prefixCarrier (n : ℕ) : IsCompact (prefixCarrier a d n) :=
  isCompact_finiteArcHull hX a _

include hX in
/-- The actual prefix subspace is compact. -/
theorem compactSpace_prefixStage (n : ℕ) : CompactSpace (PrefixStage a d n) :=
  isCompact_iff_compactSpace.mp (isCompact_prefixCarrier hX a d n)

omit [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] in
/-- Each prefix hull contains the root. -/
theorem root_mem_prefixCarrier (n : ℕ) : a ∈ prefixCarrier a d n :=
  root_mem_finiteArcHull a _

instance (n : ℕ) : Nonempty (PrefixStage a d n) := ⟨⟨a, root_mem_prefixCarrier a d n⟩⟩

include hX in
/-- Prefix hulls are connected. -/
theorem isPreconnected_prefixCarrier (n : ℕ) : IsPreconnected (prefixCarrier a d n) :=
  isPreconnected_finiteArcHull hX a _

include hX in
/-- Prefix hulls have actual finite arc covers. -/
theorem hasFiniteArcCover_prefixCarrier (n : ℕ) : HasFiniteArcCover (PrefixStage a d n) :=
  hasFiniteArcCover_finiteArcHull hX a _

omit [MetricSpace X] [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] in
/-- Prefix endpoint sets are increasing. -/
theorem monotone_prefixVertices : Monotone (prefixVertices d) := by
  classical
  intro m n hmn
  exact Finset.image_mono d (Finset.range_mono hmn)

omit [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] in
/-- Prefix hulls are increasing. -/
theorem monotone_prefixCarrier : Monotone (prefixCarrier a d) := fun _ _ hmn ↦
  finiteArcHull_mono a (monotone_prefixVertices d hmn)

omit [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] in
/-- The initial prefix hull consists only of its root. -/
theorem prefixCarrier_zero : prefixCarrier a d 0 = {a} := by
  simp [prefixCarrier, prefixVertices, finiteArcHull_empty]

omit [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] in
/-- One step adds just the arc from the root to the next chosen point. -/
theorem prefixCarrier_succ (n : ℕ) :
    prefixCarrier a d (n + 1) = arcHull a (d n) ∪ prefixCarrier a d n := by
  classical
  simp only [prefixCarrier, prefixVertices, Finset.range_add_one, Finset.image_insert,
    finiteArcHull_insert]

include hX in
/-- A redundant chosen point leaves the prefix hull unchanged. -/
theorem prefixCarrier_succ_eq (n : ℕ) (hn : d n ∈ prefixCarrier a d n) :
    prefixCarrier a d (n + 1) = prefixCarrier a d n := by
  rw [prefixCarrier_succ]
  exact union_eq_right.mpr (arcHull_subset (isPreconnected_prefixCarrier hX a d n)
    (root_mem_prefixCarrier a d n) hn)

/-- The actual first-point retraction onto a prefix hull. -/
def prefixCoordinate (n : ℕ) : C(X, PrefixStage a d n) :=
  finiteTreeRetraction hX a (prefixVertices d n)

/-- Prefix retractions fix the prefix hull pointwise. -/
theorem prefixCoordinate_apply (n : ℕ) (x : PrefixStage a d n) :
    prefixCoordinate hX a d n x.val = x := finiteTreeRetraction_apply hX a _ x

/-- Every prefix retraction is onto. -/
theorem surjective_prefixCoordinate (n : ℕ) : Function.Surjective (prefixCoordinate hX a d n) :=
  surjective_finiteTreeRetraction hX a _

/-- Nested prefix retractions commute exactly. -/
theorem prefixCoordinate_comp {m n : ℕ} (hmn : m ≤ n) (x : X) :
    prefixCoordinate hX a d m (prefixCoordinate hX a d n x).val =
      prefixCoordinate hX a d m x :=
  finiteTreeRetraction_comp hX a (monotone_prefixVertices d hmn) x

/-- The next source attachment point is determined before any target embedding. -/
def prefixGate (n : ℕ) : PrefixStage a d n :=
  gatePoint (prefixCarrier a d n) (isCompact_prefixCarrier hX a d n).isClosed
    ⟨a, root_mem_prefixCarrier a d n⟩ (d n)

/-- The enlarged hull is exactly the old hull together with its new gate arc. -/
theorem prefixCarrier_succ_gate (n : ℕ) : prefixCarrier a d (n + 1) =
    gateAttachmentCarrier (prefixCarrier a d n) (isCompact_prefixCarrier hX a d n).isClosed
      ⟨a, root_mem_prefixCarrier a d n⟩ (d n) := by
  rw [prefixCarrier_succ, arcHull_union_eq_gateArc_union hX
    (isCompact_prefixCarrier hX a d n).isClosed ⟨a, root_mem_prefixCarrier a d n⟩
    (isPreconnected_prefixCarrier hX a d n) (root_mem_prefixCarrier a d n)]
  exact union_comm _ _

/-- Every future attachment center and chosen endpoint is in a fixed countable marked set. -/
def sourceMarks : Set X := range d ∪ range (fun n ↦ (prefixGate hX a d n).val) ∪ {a}

/-- The prescribed source marks are countable. -/
theorem countable_sourceMarks : (sourceMarks hX a d).Countable :=
  ((countable_range d).union (countable_range _)).union (countable_singleton a)

/-- Every new source endpoint is marked. -/
theorem endpoint_mem_sourceMarks (n : ℕ) : d n ∈ sourceMarks hX a d :=
  Or.inl (Or.inl (mem_range_self n))

/-- Every gate at which a future source arc is attached is marked. -/
theorem gate_mem_sourceMarks (n : ℕ) : (prefixGate hX a d n).val ∈ sourceMarks hX a d :=
  Or.inl (Or.inr (mem_range_self n))

/-- The initial source root is marked. -/
theorem root_mem_sourceMarks : a ∈ sourceMarks hX a d := Or.inr rfl

variable [CompactSpace X]

/-- Dense endpoints make every sufficiently late prefix retraction uniformly close to identity. -/
theorem prefixCoordinate_eventually_close (hd : DenseRange d) {ε : ℝ} (hε : 0 < ε) :
    ∃ N, ∀ n, N ≤ n → ∀ x : X, dist (prefixCoordinate hX a d n x).val x < ε := by
  classical
  obtain ⟨δ, hδ, hgate⟩ := exists_small_gate_radius hX hε
  have hcover : (univ : Set X) ⊆ ⋃ i, ball (d i) δ := by
    intro x _
    obtain ⟨i, hi⟩ := hd.exists_dist_lt x hδ
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨F, hF⟩ := (isCompact_univ : IsCompact (univ : Set X)).elim_finite_subcover
    (fun i ↦ ball (d i) δ) (fun _ ↦ isOpen_ball) hcover
  refine ⟨F.sup id + 1, ?_⟩
  intro n hn x
  apply hgate _ (isCompact_prefixCarrier hX a d n).isClosed
    ⟨a, root_mem_prefixCarrier a d n⟩ (isPreconnected_prefixCarrier hX a d n) ?_ x
  intro z
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (hF (mem_univ z))
  have hiN : i ≤ F.sup id := Finset.le_sup (f := id) hi
  have hin : i < n := by omega
  exact ⟨d i, mem_finiteArcHull
    (Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr hin, rfl⟩), hzi⟩

/-- Every sufficiently late prefix coordinate has uniformly small fibers. -/
theorem prefixCoordinate_eventually_small (hd : DenseRange d) {ε : ℝ} (hε : 0 < ε) :
    ∃ N, ∀ n, N ≤ n → ArcLike.HasSmallFibers (prefixCoordinate hX a d n) ε := by
  obtain ⟨N, hN⟩ := prefixCoordinate_eventually_close hX a d hd (ε := ε / 3) (by positivity)
  refine ⟨N, fun n hn x y he ↦ ?_⟩
  have hx := hN n hn x
  have hy := hN n hn y
  have htri := dist_triangle x (prefixCoordinate hX a d n x).val y
  rw [dist_comm x (prefixCoordinate hX a d n x).val, he] at htri
  rw [he] at hx
  linarith

end TopologyByExample.DendriteTheory

end
end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.DendritePrefixAttachments
section _Consolidated_003

/-!
# Exact attachment coordinates for a new prefix hull

A nonredundant step of the prefix construction is homeomorphic to attaching
one interval at its predetermined first-point gate. The homeomorphism fixes
the old hull, parametrizes the new arc, and identifies the old retraction
with the attachment projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X) (a : X) (d : ℕ → X)
variable (n : ℕ) (hn : d n ∉ prefixCarrier a d n)

/-- The new source arc, with its actual injective parametrization. -/
def prefixArc : Path (prefixGate hX a d n).val (d n) :=
  gateArc (prefixCarrier a d n) (isCompact_prefixCarrier hX a d n).isClosed
    ⟨a, root_mem_prefixCarrier a d n⟩ (d n) hn

omit [CompactSpace X] in
/-- The new source parametrization is injective. -/
theorem injective_prefixArc : Function.Injective (prefixArc hX a d n hn) :=
  injective_gateArc _ _ _ _ hn

/-- A nonredundant prefix step is an actual single-interval attachment. -/
def prefixAttachmentHomeomorph :
    ArcAttachment.Space (prefixGate hX a d n) ≃ₜ PrefixStage a d (n + 1) :=
  (gateAttachmentHomeomorph hX (prefixCarrier a d n)
    (isCompact_prefixCarrier hX a d n).isClosed ⟨a, root_mem_prefixCarrier a d n⟩
      (d n) hn).trans (Homeomorph.setCongr (prefixCarrier_succ_gate hX a d n).symm)

/-- The attachment homeomorphism fixes every point of the old hull. -/
theorem prefixAttachmentHomeomorph_base (x : PrefixStage a d n) :
    (prefixAttachmentHomeomorph hX a d n hn
      (ArcAttachment.base (prefixGate hX a d n) x)).val = x.val :=
  gateAttachmentHomeomorph_base hX _ _ _ _ hn x

/-- The new arm follows its source gate arc exactly. -/
theorem prefixAttachmentHomeomorph_arm (t : I) :
    (prefixAttachmentHomeomorph hX a d n hn
      (ArcAttachment.arm (prefixGate hX a d n) t)).val = prefixArc hX a d n hn t :=
  gateAttachmentMap_arm _ _ _ _ hn t

/-- The old first-point retraction is precisely the attachment projection. -/
theorem prefixCoordinate_attachment (z : ArcAttachment.Space (prefixGate hX a d n)) :
    prefixCoordinate hX a d n (prefixAttachmentHomeomorph hX a d n hn z).val =
      ArcAttachment.projection (prefixGate hX a d n) z := by
  apply Subtype.ext
  exact gateMap_gateAttachmentMap hX _ _ _ _ hn (isPreconnected_prefixCarrier hX a d n) z

end TopologyByExample.DendriteTheory

end
end
end _Consolidated_003
