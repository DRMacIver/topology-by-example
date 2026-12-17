/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Monotone.Basic
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.MetricSpace.ProperSpace
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin017
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.TinyBundle016
public import TopologyByExample.Theorems.TinyBundle033
public import TopologyByExample.Theorems.TinyBundle045

/-!
# `TopologyByExample.Theorems.TinyBundle047`

Antichain bundle of 6 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.MillerLocalSubcontinua
section _Consolidated_001

/-!
# Local subcontinua of closed connected sets

Boundary bumping only needs compactness of the part outside the chosen open
set. In a proper metric space this gives a compact nondegenerate connected
piece through any point of a nondegenerate closed connected set, inside any
prescribed neighborhood.

The boundary-bumping argument is adapted from the canonical Sierpiński module,
written by Claude (Anthropic's AI model). This file was written by Codex
(OpenAI's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology

namespace TopologyByExample.MillerTheory

variable {X : Type*} [TopologicalSpace X]

/-- Boundary bumping with compactness required only for the complementary part. -/
theorem connectedComponentIn_diff_inter_closure_nonempty_of_compact_diff [T2Space X]
    {D U : Set X} (hDc : IsPreconnected D) (hD : IsCompact (D \ U))
    (hDU : (D ∩ U).Nonempty) {x : X} (hx : x ∈ D \ U) :
    (connectedComponentIn (D \ U) x ∩ closure U).Nonempty := by
  by_contra hK
  rw [not_nonempty_iff_eq_empty] at hK
  have : CompactSpace (D \ U : Set X) := isCompact_iff_compactSpace.1 hD
  set T : Set (D \ U : Set X) := (↑) ⁻¹' closure U
  have hT : IsClosed T := isClosed_closure.preimage continuous_subtypeVal
  -- The component of `x` in `D \ U` is the intersection of the clopen sets containing it, so
  -- finitely many of them already miss the compact set `T`.
  let ι := {s : Set (D \ U : Set X) // IsClopen s ∧ ⟨x, hx⟩ ∈ s}
  have h : Disjoint T (⋂ s : ι, s.val) := by
    rw [← connectedComponent_eq_iInter_isClopen, Set.disjoint_left]
    intro z hzT hzK
    have hz : (z : X) ∈ connectedComponentIn (D \ U) x := by
      rw [connectedComponentIn_eq_image hx]
      exact mem_image_of_mem _ hzK
    exact (eq_empty_iff_forall_notMem.1 hK) z ⟨hz, hzT⟩
  obtain ⟨u, hu⟩ := hT.isCompact.elim_finite_subfamily_closed (fun s : ι ↦ s.val)
    (fun s ↦ s.property.1.1) h
  set W : Set (D \ U : Set X) := ⋂ i ∈ u, i.val
  have hW : IsClopen W := isClopen_biInter_finset fun i _ ↦ i.property.1
  have hxW : (⟨x, hx⟩ : (D \ U : Set X)) ∈ W := mem_iInter₂.2 fun i _ ↦ i.property.2
  have hWT : ∀ z ∈ W, (z : X) ∉ closure U := fun z hzW hzT ↦ hu.notMem_of_mem_left hzT hzW
  obtain ⟨O, hO, hOW⟩ := isOpen_induced_iff.1 hW.isOpen
  have hWc : IsClosed (((↑) : (D \ U : Set X) → X) '' W) :=
    (hW.isClosed.isCompact.image continuous_subtypeVal).isClosed
  -- The image of `W` is relatively clopen in `D`, so it is all of `D`; but `D` meets `U`.
  have hcov : D ⊆ O \ closure U ∪ (((↑) : (D \ U : Set X) → X) '' W)ᶜ := by
    intro z hzD
    by_cases hz : z ∈ ((↑) : (D \ U : Set X) → X) '' W
    · obtain ⟨w, hwW, rfl⟩ := hz
      refine Or.inl ⟨?_, hWT w hwW⟩
      rwa [← hOW] at hwW
    · exact Or.inr hz
  have hdisj : D ∩ ((O \ closure U) ∩ (((↑) : (D \ U : Set X) → X) '' W)ᶜ) = ∅ := by
    rw [eq_empty_iff_forall_notMem]
    rintro z ⟨hzD, ⟨hzO, hzU⟩, hzW⟩
    have hzDU : z ∈ D \ U := ⟨hzD, fun h ↦ hzU (subset_closure h)⟩
    refine hzW ⟨⟨z, hzDU⟩, ?_, rfl⟩
    rwa [← hOW]
  rcases isPreconnected_iff_subset_of_disjoint.1 hDc _ _ (hO.sdiff isClosed_closure)
      hWc.isOpen_compl hcov hdisj with hDO | hDW
  · obtain ⟨z, hzD, hzU⟩ := hDU
    exact (hDO hzD).2 (subset_closure hzU)
  · exact hDW hx.1 (mem_image_of_mem _ hxW)

/-- A nontrivial closed connected set has a compact nontrivial connected piece
through each of its points inside every neighborhood, in a proper metric space. -/
theorem exists_local_subcontinuum {X : Type*} [MetricSpace X] [ProperSpace X]
    {B : Set X} (hB : IsClosed B) (hBc : IsPreconnected B) (hBn : ¬ B.Subsingleton)
    {x : X} (hx : x ∈ B) {O : Set X} (hO : O ∈ 𝓝 x) :
    ∃ R : Set X, x ∈ R ∧ R ⊆ B ∩ O ∧ IsCompact R ∧ IsPreconnected R ∧
      ¬ R.Subsingleton := by
  obtain ⟨y, hy, hxy⟩ : ∃ y ∈ B, x ≠ y := by
    by_contra! h
    exact hBn (fun u hu v hv ↦ (h u hu).symm.trans (h v hv))
  obtain ⟨ε, hε, hεO⟩ := Metric.nhds_basis_closedBall.mem_iff.mp hO
  let r := min ε (dist x y / 2)
  have hd : 0 < dist x y := dist_pos.mpr hxy
  have hr : 0 < r := lt_min hε (half_pos hd)
  have hry : r < dist x y := (min_le_right _ _).trans_lt (half_lt_self hd)
  have hrO : Metric.closedBall x r ⊆ O :=
    (Metric.closedBall_subset_closedBall (min_le_left _ _)).trans hεO
  let U := (Metric.closedBall x r)ᶜ
  have hU : IsOpen U := Metric.isClosed_closedBall.isOpen_compl
  have hyU : y ∈ U := by simpa [U, Metric.mem_closedBall, dist_comm] using hry
  have hxD : x ∈ B \ U := ⟨hx, by simp [U, hr.le]⟩
  have hDc : IsCompact (B \ U) := by
    simpa [U] using (isCompact_closedBall x r).inter_left hB
  obtain ⟨z, hzR, hzU⟩ :=
    connectedComponentIn_diff_inter_closure_nonempty_of_compact_diff
      hBc hDc ⟨y, hy, hyU⟩ hxD
  let R := connectedComponentIn (B \ U) x
  have hRD : R ⊆ B \ U := connectedComponentIn_subset _ _
  have hRb : R ⊆ Metric.closedBall x r := by
    intro p hp
    simpa [U] using (hRD hp).2
  have hznot : z ∉ Metric.ball x r := by
    apply closure_minimal (s := U) (t := (Metric.ball x r)ᶜ) _
      Metric.isOpen_ball.isClosed_compl hzU
    exact compl_subset_compl.mpr Metric.ball_subset_closedBall
  refine ⟨R, mem_connectedComponentIn hxD,
    fun p hp ↦ ⟨(hRD hp).1, hrO (hRb hp)⟩,
    hDc.of_isClosed_subset (isClosed_connectedComponentIn_of_isClosed (hB.sdiff hU) x) hRD,
    isPreconnected_connectedComponentIn, ?_⟩
  intro hs
  have he : z = x := hs hzR (mem_connectedComponentIn hxD)
  exact hznot (he ▸ Metric.mem_ball_self hr)

end TopologyByExample.MillerTheory
end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.MillerComposants
section _Consolidated_002

/-!
# Countable avoidance and the quotient of composants

The compact exhaustion makes every composant of an indecomposable metric
continuum meagre. Countably many occupied composants consequently leave a
dense complement. The actual quotient by sharing a composant is uncountable;
under the continuum hypothesis it has exactly continuum cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [SecondCountableTopology X] [PreconnectedSpace X]

/-- A composant is a countable union of nowhere-dense compact subcontinua. -/
theorem IndecomposableSpace.isMeagre_composant (hX : IndecomposableSpace X) (x : X) :
    IsMeagre (composant x) := by
  rw [composant_eq_iUnion]
  exact isMeagre_iUnion fun U ↦
    (hX.isNowhereDense (isCompact_composantPiece x U) isPreconnected_connectedComponentIn
      (composantPiece_ne_univ x U)).isMeagre

/-- Countably many occupied composants have dense complement. -/
theorem IndecomposableSpace.dense_compl_composants (hX : IndecomposableSpace X)
    {D : Set X} (hD : D.Countable) : Dense (⋃ x ∈ D, composant x)ᶜ :=
  dense_of_mem_residual (isMeagre_biUnion hD fun x _ ↦ hX.isMeagre_composant x)

/-- Every nonempty open set contains a point outside all countably many occupied composants. -/
theorem IndecomposableSpace.exists_new_composant (hX : IndecomposableSpace X)
    {D U : Set X} (hD : D.Countable) (hU : IsOpen U) (hUne : U.Nonempty) :
    ∃ x ∈ U, ∀ y ∈ D, x ∉ composant y := by
  obtain ⟨x, hx, hxU⟩ := (hX.dense_compl_composants hD).exists_mem_open hU hUne
  exact ⟨x, hxU, fun y hy hc ↦ hx (mem_iUnion.mpr ⟨y, mem_iUnion.mpr ⟨hy, hc⟩⟩)⟩

variable [Nontrivial X]

/-- Sharing a proper subcontinuum is an equivalence relation in an indecomposable continuum. -/
def IndecomposableSpace.composantSetoid (hX : IndecomposableSpace X) : Setoid X where
  r x y := y ∈ composant x
  iseqv := ⟨mem_composant_self, fun h ↦ mem_composant_symm h,
    fun h₁ h₂ ↦ hX.mem_composant_trans h₁ h₂⟩

/-- The actual type of distinct composants. -/
abbrev IndecomposableSpace.Composants (hX : IndecomposableSpace X) :=
  Quotient hX.composantSetoid

/-- A countable list cannot exhaust the distinct composants. -/
theorem IndecomposableSpace.not_countable_composants (hX : IndecomposableSpace X) :
    ¬Countable hX.Composants := by
  intro hc
  let : Countable hX.Composants := hc
  let representative : hX.Composants → X := Quotient.out
  obtain ⟨x, _, hx⟩ := hX.exists_new_composant (countable_range representative)
    isOpen_univ (Set.univ_nonempty : (univ : Set X).Nonempty)
  let q : hX.Composants := Quotient.mk _ x
  apply hx (representative q) (mem_range_self q)
  exact Quotient.exact (Quotient.out_eq q)

/-- Under CH the distinct composants have exactly continuum cardinality. -/
theorem IndecomposableSpace.cardinal_composants_of_ch (hX : IndecomposableSpace X)
    (hCH : continuum.{u} = ℵ₁) : #hX.Composants = continuum := by
  apply le_antisymm
  · exact (mk_le_of_surjective (Quotient.mk_surjective (s := hX.composantSetoid))).trans
      cardinal_mk_le_continuum_of_secondCountable_t0
  · rw [hCH, aleph_one_le_iff]
    exact not_le.mp fun hc ↦ hX.not_countable_composants (mk_le_aleph0_iff.mp hc)

end TopologyByExample
end
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.MonotoneInverseLimits
section _Consolidated_003

/-!
# `TopologyByExample.Theorems.MonotoneInverseLimits`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.HereditarilyUnicoherentSubcontinua
section _Consolidated_001

/-!
# Subcontinua of hereditarily unicoherent locally connected continua

Hereditary unicoherence is inherited by subspaces. In a compact Hausdorff
locally connected ambient space, each compact connected subset is locally
connected as well: intersections with closures of small connected ambient
neighborhoods provide a connected neighborhood basis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Hereditary unicoherence is inherited by every subspace. -/
theorem HereditarilyUnicoherentSpace.subtype {X : Type*} [TopologicalSpace X]
    (hX : HereditarilyUnicoherentSpace X) (K : Set X) : HereditarilyUnicoherentSpace K := by
  intro A B hAc hA hBc hB
  apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
  rw [Set.image_inter Subtype.val_injective]
  exact hX _ _ (hAc.image continuous_subtypeVal)
    (hA.image _ continuous_subtypeVal.continuousOn) (hBc.image continuous_subtypeVal)
    (hB.image _ continuous_subtypeVal.continuousOn)

/-- Compact connected subspaces of locally connected compact Hausdorff HUC spaces
are locally connected. -/
theorem HereditarilyUnicoherentSpace.locallyConnectedSpace_subtype {X : Type*}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [LocallyConnectedSpace X]
    (hX : HereditarilyUnicoherentSpace X) {K : Set X} (hKc : IsCompact K)
    (hK : IsPreconnected K) : LocallyConnectedSpace K := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hU
  obtain ⟨V, hV, hVU⟩ := (mem_nhds_subtype K x U).mp hU
  obtain ⟨W, ⟨hWo, hW⟩, hxW, hWV⟩ :=
    (TopologicalSpace.IsTopologicalBasis.isOpen_isPreconnected (α := X)).exists_closure_subset hV
  refine ⟨Subtype.val ⁻¹' closure W, ?_, ?_, (preimage_mono hWV).trans hVU⟩
  · exact Filter.mem_of_superset ((hWo.preimage continuous_subtypeVal).mem_nhds hxW)
      (preimage_mono subset_closure)
  · apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
    rw [image_preimage_eq_inter_range, Subtype.range_val]
    exact hX _ _ isClosed_closure.isCompact hW.closure hKc hK

end TopologyByExample

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.MonotoneInverseLimits
section _Consolidated_002

/-!
# Monotone inverse limits without onto bonding maps

The actual coordinate images are compact connected subspaces. Hereditary
unicoherence preserves connected fibers when bonding maps are restricted to
these images. Passing to this onto system proves local connectedness of the
original limit without imposing surjectivity on the original maps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- The bonding maps preserve the actual coordinate images of the inverse limit. -/
theorem mapsTo_projection_ranges (n : ℕ) :
    MapsTo (f n) (range (projection f (n + 1))) (range (projection f n)) := by
  rintro y ⟨x, rfl⟩
  exact ⟨x, (bonding_projection f n x).symm⟩

/-- Bonding maps restricted to the actual coordinate images are onto. -/
theorem surjective_restrict_projection_ranges (n : ℕ) :
    Function.Surjective
      (restrictBonding f (fun n ↦ range (projection f n)) (mapsTo_projection_ranges f) n) := by
  rintro ⟨y, x, rfl⟩
  exact ⟨⟨projection f (n + 1) x, ⟨x, rfl⟩⟩, Subtype.ext (bonding_projection f n x)⟩

/-- Restricting to the actual coordinate images loses no point of the inverse limit. -/
theorem surjective_restrictInclusion_projection_ranges :
    Function.Surjective
      (restrictInclusion f (fun n ↦ range (projection f n)) (mapsTo_projection_ranges f)) := by
  apply Set.range_eq_univ.mp
  rw [range_restrictInclusion]
  exact eq_univ_of_forall fun x n ↦ ⟨x, rfl⟩

variable [∀ n, CompactSpace (X n)] [∀ n, T2Space (X n)]
variable [∀ n, ConnectedSpace (X n)]

/-- Every actual coordinate image of a compact continuum inverse sequence is a continuum. -/
theorem isConnected_projection_range (n : ℕ) : IsConnected (range (projection f n)) :=
  isConnected_range (projection f n).continuous

/-- Monotonicity survives restriction to actual coordinate images when the factors are HUC. -/
theorem hasConnectedFibers_restrict_projection_ranges
    (hX : ∀ n, HereditarilyUnicoherentSpace (X n))
    (hconn : ∀ n, HasConnectedFibers (f n)) (n : ℕ) :
    HasConnectedFibers
      (restrictBonding f (fun n ↦ range (projection f n)) (mapsTo_projection_ranges f) n) := by
  intro y
  apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
  have he : Subtype.val ''
      (restrictBonding f (fun n ↦ range (projection f n))
        (mapsTo_projection_ranges f) n ⁻¹' {y}) =
      f n ⁻¹' {y.val} ∩ range (projection f (n + 1)) := by
    ext z
    constructor
    · rintro ⟨a, ha, rfl⟩
      exact ⟨congrArg Subtype.val (mem_singleton_iff.mp ha), a.property⟩
    · rintro ⟨hz, hr⟩
      exact ⟨⟨z, hr⟩, Subtype.ext (mem_singleton_iff.mp hz), rfl⟩
  rw [he]
  exact hX (n + 1) _ _ ((isClosed_singleton.preimage (f n).continuous).isCompact)
    (hconn n y.val) (isCompact_range (projection f (n + 1)).continuous)
    (isConnected_projection_range f (n + 1)).isPreconnected

/-- Non-onto monotone inverse sequences of locally connected HUC continua are locally connected. -/
theorem locallyConnectedSpace_of_monotone_nononto [∀ n, LocallyConnectedSpace (X n)]
    (hX : ∀ n, HereditarilyUnicoherentSpace (X n))
    (hconn : ∀ n, HasConnectedFibers (f n)) : LocallyConnectedSpace (Limit f) := by
  let S : (n : ℕ) → Set (X n) := fun n ↦ range (projection f n)
  let g := restrictBonding f S (mapsTo_projection_ranges f)
  let : ∀ n, CompactSpace (S n) := fun n ↦
    isCompact_iff_compactSpace.mp (isCompact_range (projection f n).continuous)
  let : ∀ n, ConnectedSpace (S n) := fun n ↦
    isConnected_iff_connectedSpace.mp (isConnected_projection_range f n)
  let : ∀ n, LocallyConnectedSpace (S n) := fun n ↦
    (hX n).locallyConnectedSpace_subtype (isCompact_range (projection f n).continuous)
      (isConnected_projection_range f n).isPreconnected
  let : LocallyConnectedSpace (Limit (X := fun n ↦ S n) g) :=
    locallyConnectedSpace_of_monotone (X := fun n ↦ S n) g
      (surjective_restrict_projection_ranges f)
      (hasConnectedFibers_restrict_projection_ranges f hX hconn)
  let j := restrictInclusion f S (mapsTo_projection_ranges f)
  exact (j.continuous.isClosedMap.isQuotientMap j.continuous
    (surjective_restrictInclusion_projection_ranges f)).isCoinducing.locallyConnectedSpace

/-- A monotone inverse limit preserves the locally connected HUC continuum structure
without onto maps. -/
theorem huc_continuum_monotone_limit [∀ n, LocallyConnectedSpace (X n)]
    (hX : ∀ n, HereditarilyUnicoherentSpace (X n))
    (hconn : ∀ n, HasConnectedFibers (f n)) :
    CompactSpace (Limit f) ∧ ConnectedSpace (Limit f) ∧
      LocallyConnectedSpace (Limit f) ∧ HereditarilyUnicoherentSpace (Limit f) :=
  ⟨inferInstance, inferInstance, locallyConnectedSpace_of_monotone_nononto f hX hconn,
    hereditarilyUnicoherentSpace f hX⟩

end TopologyByExample.SequentialInverseLimit

end
end
end _Consolidated_002

end _Consolidated_003

-- Source: TopologyByExample.Theorems.SineResolution
section _Consolidated_004

/-!
# Radial sine resolution of a point

Replace a point of a metric space by a full interval, with the complement
lifted to the graph of the sine of the reciprocal distance to that point.
This constructs the replacement space itself, its compact monotone projection,
and the homeomorphism away from the inserted interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Real

namespace TopologyByExample.SineInsertion

variable {X : Type*} [MetricSpace X]

/-- Heights of the inserted vertical interval. -/
abbrev Height := Set.Icc (-1 : ℝ) 1

/-- The radial sine graph with a full interval over its exceptional point. -/
def carrier (p : X) : Set (X × ℝ) :=
  {z | z.2 ∈ Icc (-1 : ℝ) 1 ∧ (z.1 = p ∨ z.2 = sin (dist z.1 p)⁻¹)}

/-- The actual point-resolution space with the product subspace metric. -/
abbrev Resolution (p : X) := carrier p

/-- The radial sine relation is closed even at its exceptional fibre. -/
theorem isClosed_carrier (p : X) : IsClosed (carrier p) := by
  have h := SineCurves.isClosed_setOf_le_or_eq.preimage
    ((continuous_fst.dist continuous_const).prodMk continuous_snd :
      Continuous (fun z : X × ℝ ↦ (dist z.1 p, z.2)))
  convert ((isClosed_Icc : IsClosed (Icc (-1 : ℝ) 1)).preimage continuous_snd).inter h using 1
  ext z
  simp [carrier, dist_le_zero]

/-- Resolving a point of a compact metric space gives a compact space. -/
theorem isCompact_carrier [CompactSpace X] (p : X) : IsCompact (carrier p) :=
  (isCompact_univ.prod isCompact_Icc).of_isClosed_subset (isClosed_carrier p)
    (fun _ hz ↦ ⟨mem_univ _, hz.1⟩)

instance [CompactSpace X] (p : X) : CompactSpace (Resolution p) :=
  isCompact_iff_compactSpace.mp (isCompact_carrier p)

/-- The continuous projection collapsing just the inserted interval. -/
def projection (p : X) : C(Resolution p, X) :=
  ⟨fun z ↦ z.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- The sine graph supplies a point over every point of the original space. -/
def graphPoint (p x : X) : Resolution p :=
  ⟨(x, sin (dist x p)⁻¹), ⟨neg_one_le_sin _, sin_le_one _⟩, Or.inr rfl⟩

/-- Every point of the original space is in the image of the projection. -/
theorem surjective_projection (p : X) : Function.Surjective (projection p) :=
  fun x ↦ ⟨graphPoint p x, rfl⟩

/-- The inserted interval parametrized by its height. -/
def fiberEmbedding (p : X) : C(Height, Resolution p) :=
  ⟨fun t ↦ ⟨(p, t.val), t.property, Or.inl rfl⟩,
    (continuous_const.prodMk continuous_subtypeVal).subtype_mk _⟩

/-- The height parametrization is injective. -/
theorem injective_fiberEmbedding (p : X) : Function.Injective (fiberEmbedding p) := by
  intro s t h
  exact Subtype.ext (congrArg (fun z : Resolution p ↦ z.val.2) h)

/-- Exactly the fibre over the exceptional point is the inserted interval. -/
theorem range_fiberEmbedding (p : X) : range (fiberEmbedding p) = projection p ⁻¹' {p} := by
  ext z
  constructor
  · rintro ⟨t, rfl⟩
    rfl
  · intro hz
    refine ⟨⟨z.val.2, z.property.1⟩, ?_⟩
    apply Subtype.ext
    exact Prod.ext hz.symm rfl

/-- Every other projection fibre is a singleton. -/
theorem fiber_eq_singleton (p : X) {x : X} (hx : x ≠ p) :
    projection p ⁻¹' {x} = {graphPoint p x} := by
  ext z
  constructor
  · intro hz
    apply mem_singleton_iff.mpr
    apply Subtype.ext
    have he : z.val.1 = x := hz
    have hy := z.property.2.resolve_left (fun h ↦ hx (he.symm.trans h))
    exact Prod.ext he (by simpa [graphPoint, he] using hy)
  · rintro rfl
    rfl

/-- The projection has connected fibres. -/
theorem hasConnectedFibers_projection (p : X) : HasConnectedFibers (projection p) := by
  intro x
  by_cases hx : x = p
  · subst x
    rw [← range_fiberEmbedding]
    let : PreconnectedSpace Height := isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
    exact isPreconnected_range (fiberEmbedding p).continuous
  · rw [fiber_eq_singleton p hx]
    exact isPreconnected_singleton

instance [CompactSpace X] [ConnectedSpace X] (p : X) : ConnectedSpace (Resolution p) := by
  have h : IsPreconnected (univ : Set (Resolution p)) := by
    simpa using isPreconnected_preimage_of_connectedFibers (projection p).continuous.isClosedMap
      (hasConnectedFibers_projection p) isPreconnected_univ
      (by simp [range_eq_univ.mpr (surjective_projection p)])
  let : PreconnectedSpace (Resolution p) := preconnectedSpace_iff_univ.mpr h
  exact ⟨⟨graphPoint p p⟩⟩

/-- Away from the inserted interval, projection is an actual homeomorphism. -/
def offPointHomeomorph (p : X) :
    {z : Resolution p // projection p z ≠ p} ≃ₜ {x : X // x ≠ p} where
  toFun z := ⟨projection p z.val, z.property⟩
  invFun x := ⟨graphPoint p x.val, x.property⟩
  left_inv z := by
    apply Subtype.ext
    apply Subtype.ext
    exact Prod.ext rfl (z.val.property.2.resolve_left z.property).symm
  right_inv _ := rfl
  continuous_toFun := ((projection p).continuous.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := by
    have hd : Continuous (fun x : {x : X // x ≠ p} ↦ dist x.val p) :=
      continuous_subtypeVal.dist continuous_const
    have hs : Continuous (fun x : {x : X // x ≠ p} ↦ sin (dist x.val p)⁻¹) :=
      continuous_sin.comp (hd.inv₀ fun x ↦ dist_ne_zero.mpr x.property)
    exact ((continuous_subtypeVal.prodMk hs).subtype_mk _).subtype_mk _

end TopologyByExample.SineInsertion
end
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.BoundingScale
section _Consolidated_005

/-!
# Constructing a bounding scale

Transfinite recursion through the initial ordinal of the bounding number
builds a strictly eventually increasing unbounded family. Every function
in the family is itself strictly increasing. At each stage the earlier
functions have a common eventual bound by the minimum defining the bounding
number; the construction also dominates the corresponding member of a
fixed unbounded family. The omega-one witness interface follows from the
same minimum and the uncountable lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Function
open scoped Ordinal

namespace TopologyByExample.CardinalCharacteristics

/-- Any natural-valued function has a strictly increasing pointwise majorant. -/
theorem exists_strictMono_majorant (f : ℕ → ℕ) :
    ∃ g : ℕ → ℕ, StrictMono g ∧ ∀ n, f n ≤ g n := by
  let g : ℕ → ℕ := fun n ↦ Nat.rec (f 0) (fun n x ↦ max (f (n + 1)) (x + 1)) n
  refine ⟨g, strictMono_nat_of_lt_succ (fun n ↦ ?_), ?_⟩
  · exact (Nat.lt_succ_self (g n)).trans_le (le_max_right _ _)
  · intro n
    cases n with
    | zero => exact le_rfl
    | succ n => exact le_max_left _ _

/-- Stages of a bounding scale form the initial ordinal of the bounding number. -/
abbrev BoundingIndex := boundingNumber.ord.ToType

/-- The scale index has exactly the bounding number of elements. -/
theorem cardinal_boundingIndex : #BoundingIndex = boundingNumber := mk_ord_toType _

/-- Each proper initial segment is smaller than the bounding number. -/
theorem cardinal_initial_boundingIndex (a : BoundingIndex) : #(Iio a) < boundingNumber := by
  have he : Cardinal.ord #BoundingIndex = typeLT BoundingIndex := by
    rw [cardinal_boundingIndex, Ordinal.type_toType]
  simpa only [cardinal_boundingIndex] using Cardinal.mk_Iio_lt a he

/-- There is an unbounded family indexed by the initial ordinal of the bounding number. -/
theorem exists_indexed_unbounded : ∃ f : BoundingIndex → ℕ → ℕ, IsUnbounded (range f) := by
  obtain ⟨F, hF, hc⟩ := exists_unbounded_cardinal_eq
  let e : BoundingIndex ≃ F := Classical.choice (Cardinal.eq.mp
    (cardinal_boundingIndex.trans hc.symm))
  refine ⟨fun a ↦ (e a).val, ?_⟩
  have hr : range (fun a ↦ (e a).val) = F := by
    ext f
    constructor
    · rintro ⟨a, rfl⟩
      exact (e a).property
    · intro hf
      obtain ⟨a, ha⟩ := e.surjective ⟨f, hf⟩
      exact ⟨a, congrArg Subtype.val ha⟩
  rwa [hr]

namespace BoundingScale

/-- Every history of earlier functions has an eventual bound. -/
theorem bounded_history (a : BoundingIndex) (old : Iio a → ℕ → ℕ) :
    IsEventuallyBounded (range old) :=
  isEventuallyBounded_of_cardinal_lt (mk_range_le.trans_lt (cardinal_initial_boundingIndex a))

/-- A new increasing function dominates its prescribed target and strictly exceeds the history. -/
theorem exists_next (a : BoundingIndex) (old : Iio a → ℕ → ℕ) (f : ℕ → ℕ) :
    ∃ g : ℕ → ℕ, StrictMono g ∧ (∀ n, f n ≤ g n) ∧
      ∀ b : Iio a, ∀ᶠ n in atTop, old b n < g n := by
  obtain ⟨h, hh⟩ := bounded_history a old
  obtain ⟨g, hg, hfg⟩ := exists_strictMono_majorant (fun n ↦ max (f n) (h n + 1))
  refine ⟨g, hg, fun n ↦ (le_max_left _ _).trans (hfg n), ?_⟩
  intro b
  filter_upwards [hh (old b) (mem_range_self b)] with n hn
  exact (Nat.lt_succ_of_le hn).trans_le ((le_max_right _ _).trans (hfg n))

/-- The next function is chosen from the proved extension theorem. -/
def next (a : BoundingIndex) (old : Iio a → ℕ → ℕ) (f : ℕ → ℕ) : ℕ → ℕ :=
  (exists_next a old f).choose

/-- The actual transfinite scale recursion. -/
def family (f : BoundingIndex → ℕ → ℕ) : BoundingIndex → ℕ → ℕ :=
  wellFounded_lt.fix (fun a old ↦ next a (fun b ↦ old b.val b.property) (f a))

/-- The recursion equation records exactly the earlier functions used at a stage. -/
theorem family_eq (f : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) :
    family f a = next a (fun b ↦ family f b.val) (f a) := by
  rw [family, WellFounded.fix_eq]

/-- Each function in the recursion is strictly increasing on the naturals. -/
theorem strictMono_family (f : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) :
    StrictMono (family f a) := by
  rw [family_eq]
  exact (exists_next _ _ _).choose_spec.1

/-- The recursion pointwise dominates each prescribed target. -/
theorem le_family (f : BoundingIndex → ℕ → ℕ) (a : BoundingIndex) (n : ℕ) :
    f a n ≤ family f a n := by
  rw [family_eq]
  exact (exists_next _ _ _).choose_spec.2.1 n

/-- Later functions strictly eventually dominate earlier ones. -/
theorem eventually_lt_family (f : BoundingIndex → ℕ → ℕ)
    {a b : BoundingIndex} (hab : a < b) : ∀ᶠ n in atTop, family f a n < family f b n := by
  rw [family_eq f b]
  exact (exists_next b (fun c ↦ family f c.val) (f b)).choose_spec.2.2 ⟨a, hab⟩

/-- Dominating a prescribed unbounded family keeps the recursion unbounded. -/
theorem unbounded_family {f : BoundingIndex → ℕ → ℕ} (hf : IsUnbounded (range f)) :
    IsUnbounded (range (family f)) := by
  rintro ⟨g, hg⟩
  apply hf
  refine ⟨g, ?_⟩
  rintro h ⟨a, rfl⟩
  have hfa : f a ≤ᶠ[atTop] family f a := Eventually.of_forall (le_family f a)
  exact hfa.trans (hg _ (mem_range_self a))

end BoundingScale

/-- A strictly increasing unbounded scale exists at the bounding number. -/
theorem exists_bounding_scale : ∃ f : BoundingIndex → ℕ → ℕ,
    (∀ a, StrictMono (f a)) ∧
    (∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) ∧ IsUnbounded (range f) := by
  obtain ⟨f, hf⟩ := exists_indexed_unbounded
  exact ⟨BoundingScale.family f, BoundingScale.strictMono_family f,
    fun _ _ h ↦ BoundingScale.eventually_lt_family f h, BoundingScale.unbounded_family hf⟩

/-- The bounding number is aleph one exactly when an omega-one unbounded family exists. -/
theorem boundingNumber_eq_aleph_one_iff : boundingNumber = aleph 1 ↔
    ∃ f : OmegaOne → ℕ → ℕ, IsUnbounded (range f) := by
  constructor
  · intro hb
    obtain ⟨F, hF, hc⟩ := exists_unbounded_cardinal_eq
    let e : OmegaOne ≃ F := Classical.choice (Cardinal.eq.mp
      (OrdinalCardinalities.omegaOne.trans (hc.trans hb).symm))
    refine ⟨fun a ↦ (e a).val, ?_⟩
    rintro ⟨g, hg⟩
    apply hF
    refine ⟨g, ?_⟩
    intro f hf
    obtain ⟨a, ha⟩ := e.surjective ⟨f, hf⟩
    simpa only [ha] using hg _ (mem_range_self a)
  · rintro ⟨f, hf⟩
    apply le_antisymm _ aleph_one_le_boundingNumber
    exact hf.boundingNumber_le.trans (mk_range_le.trans OrdinalCardinalities.omegaOne.le)

/-- Under b=aleph one the increasing scale can be indexed by the canonical omega one. -/
theorem exists_omegaOne_bounding_scale (hb : boundingNumber = aleph 1) :
    ∃ f : OmegaOne → ℕ → ℕ, (∀ a, StrictMono (f a)) ∧
      (∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) ∧ IsUnbounded (range f) := by
  obtain ⟨f, hm, hi, hu⟩ := exists_bounding_scale
  let e : OmegaOne ≃o BoundingIndex := by
    unfold BoundingIndex
    rw [hb, Cardinal.ord_aleph]
    exact OrderIso.refl _
  refine ⟨f ∘ e, fun a ↦ hm (e a), fun a b h ↦ hi _ _ (e.strictMono h), ?_⟩
  rwa [range_comp, e.surjective.range_eq, image_univ]

/-- An unbounded omega-one family can be normalized to a strictly increasing scale. -/
theorem normalize_omegaOne_unbounded {f : OmegaOne → ℕ → ℕ}
    (hf : IsUnbounded (range f)) :
    ∃ g : OmegaOne → ℕ → ℕ, (∀ a, StrictMono (g a)) ∧
      (∀ a b, a < b → ∀ᶠ n in atTop, g a n < g b n) ∧ IsUnbounded (range g) :=
  exists_omegaOne_bounding_scale (boundingNumber_eq_aleph_one_iff.mpr ⟨f, hf⟩)

/-- The bounding number is regular: a smaller cofinal part of a scale remains unbounded. -/
theorem isRegular_boundingNumber : Cardinal.IsRegular boundingNumber := by
  obtain ⟨f, _, hi, hu⟩ := exists_bounding_scale
  obtain ⟨S, hS, hcS⟩ := Ordinal.exists_ord_cof_eq BoundingIndex
  have huS : IsUnbounded (range (fun a : S ↦ f a.val)) := by
    rintro ⟨g, hg⟩
    apply hu
    refine ⟨g, ?_⟩
    rintro z ⟨a, rfl⟩
    obtain ⟨b, hb, hab⟩ := hS a
    have hfb : f a ≤ᶠ[atTop] f b := by
      rcases hab.eq_or_lt with h | h
      · subst b
        exact Eventually.of_forall (fun _ ↦ le_rfl)
      · exact (hi a b h).mono (fun _ h ↦ h.le)
    exact hfb.trans (hg _ (mem_range_self (⟨b, hb⟩ : S)))
  refine ⟨aleph0_lt_boundingNumber.le, ?_⟩
  have hs : #S = boundingNumber.ord.cof := by
    have h := congrArg Ordinal.card hcS
    simpa only [Ordinal.card_type, Cardinal.card_ord, Ordinal.cof_toType] using h
  exact huS.boundingNumber_le.trans (mk_range_le.trans hs.le)

end TopologyByExample.CardinalCharacteristics
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.ParovicenkoCH
section _Consolidated_006

/-!
# Parovičenko's characterization under the continuum hypothesis

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Under CH, a compact space of weight at most continuum has an omega-one enumeration
of all its clopen sets. -/
theorem exists_clopen_enumeration_of_ch [CompactSpace X]
    (hCH : continuum.{0} = aleph 1) (hw : WeightAtMost X continuum) :
    ∃ A : OmegaOne → Clopens X, Function.Surjective A := by
  have hc : #(Clopens X) ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact cardinal_clopens_le aleph0_le_continuum hw
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- CH turns the countable extension properties into uniqueness for compact spaces
of weight at most continuum. -/
theorem nonempty_homeomorph_of_ch [Nonempty X] [Nonempty Y]
    [CompactSpace X] [CompactSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y]
    [T2Space X] [T2Space Y]
    (hCH : continuum.{0} = aleph 1)
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hwX : WeightAtMost X continuum) (hwY : WeightAtMost Y continuum) : Nonempty (X ≃ₜ Y) := by
  obtain ⟨A, hA⟩ := exists_clopen_enumeration_of_ch hCH hwX
  obtain ⟨B, hB⟩ := exists_clopen_enumeration_of_ch hCH hwY
  exact nonempty_homeomorph_of_enumerations hSX hGX hSY hGY A B hA hB

/-- Countable clopen separation is invariant under homeomorphism. -/
theorem CountableSeparation.of_homeomorph (e : X ≃ₜ Y) (h : CountableSeparation Y) :
    CountableSeparation X := by
  intro A B hd
  let A' (n : ℕ) : Clopens Y := ⟨e.symm ⁻¹' (A n : Set X),
    (A n).isClopen.preimage e.symm.continuous⟩
  let B' (n : ℕ) : Clopens Y := ⟨e.symm ⁻¹' (B n : Set X),
    (B n).isClopen.preimage e.symm.continuous⟩
  have hd' : Disjoint (⋃ n, (A' n : Set Y)) (⋃ n, (B' n : Set Y)) := by
    simpa only [A', B', Clopens.coe_mk, ← preimage_iUnion] using hd.preimage e.symm
  obtain ⟨C, hAC, hBC⟩ := h A' B' hd'
  refine ⟨⟨e ⁻¹' (C : Set Y), C.isClopen.preimage e.continuous⟩, ?_, ?_⟩
  · intro x hx
    apply hAC
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨n, by simpa only [A', Clopens.coe_mk, mem_preimage,
      Homeomorph.symm_apply_apply] using hn⟩
  · intro x hx
    apply hBC
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨n, by simpa only [B', Clopens.coe_mk, mem_preimage,
      Homeomorph.symm_apply_apply] using hn⟩

/-- Nonempty G-delta interior is invariant under homeomorphism. -/
theorem NonemptyGdeltaInterior.of_homeomorph (e : X ≃ₜ Y)
    (h : NonemptyGdeltaInterior Y) : NonemptyGdeltaInterior X := by
  intro s hs hn
  have hn' : (e.symm ⁻¹' s).Nonempty := by
    obtain ⟨x, hx⟩ := hn
    exact ⟨e x, by simpa using hx⟩
  obtain ⟨y, hy⟩ := h _ (IsGδ.preimage e.symm.continuous hs) hn'
  rw [← e.symm.preimage_interior] at hy
  exact ⟨e.symm y, hy⟩

/-- Weight bounds are invariant under homeomorphism. -/
theorem WeightAtMost.of_homeomorph {κ : Cardinal} (e : X ≃ₜ Y) (h : WeightAtMost Y κ) :
    WeightAtMost X κ := by
  obtain ⟨B, hB, hc⟩ := h
  exact ⟨(preimage e) '' B, e.isInducing.isTopologicalBasis hB, mk_image_le.trans hc⟩

/-- Exact weight is invariant under homeomorphism. -/
theorem HasWeight.of_homeomorph {κ : Cardinal} (e : X ≃ₜ Y) (h : HasWeight Y κ) :
    HasWeight X κ := by
  refine ⟨h.1.of_homeomorph e, ?_⟩
  intro B hB
  exact (h.2 _ (e.symm.isInducing.isTopologicalBasis hB)).trans mk_image_le

/-- A space of nonzero weight is nonempty. -/
theorem HasWeight.nonempty {κ : Cardinal} (hκ : 0 < κ) (h : HasWeight X κ) : Nonempty X := by
  classical
  by_contra hn
  have : IsEmpty X := not_nonempty_iff.mp hn
  have hc := h.2 ∅ (isTopologicalBasis_empty.mpr this)
  exact hκ.not_ge (by simpa using hc)

/-- Parovičenko's full CH characterization. In the class of compact Hausdorff
zero-dimensional spaces without isolated points, the Stone–Čech remainder is
characterized by weight continuum, the F-space condition, and nonempty interior
of every nonempty G-delta. -/
theorem parovicenko_iff [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X] [PerfectSpace X]
    (hCH : continuum.{0} = aleph 1) :
    Nonempty (X ≃ₜ StoneCechRemainder) ↔
      HasWeight X continuum ∧ DisjointOpenFsigmaClosures X ∧ NonemptyGdeltaInterior X := by
  constructor
  · rintro ⟨e⟩
    exact ⟨StoneCechRemainder.hasWeight_continuum.of_homeomorph e,
      (StoneCechRemainder.countableSeparation.of_homeomorph e).disjointOpenFsigmaClosures,
      StoneCechRemainder.nonemptyGdeltaInterior.of_homeomorph e⟩
  · rintro ⟨hw, hF, hG⟩
    let := hw.nonempty continuum_pos
    exact nonempty_homeomorph_of_ch hCH hF.countableSeparation hG.infinite
      StoneCechRemainder.countableSeparation StoneCechRemainder.infiniteGdeltaInterior
      hw.1 StoneCechRemainder.weightAtMost_continuum

end TopologyByExample.ClopenPatterns
end

end _Consolidated_006
