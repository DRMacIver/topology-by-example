/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Inseparable
public import Mathlib.Topology.Spectral.Basic
public import TopologyByExample.Spaces.General.Bundle22
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.General.Bundle16
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.General.Bundle20
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle10
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.General.Bundle15
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.General.Bundle18
public import TopologyByExample.Spaces.RealAndMetric.Bundle06
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle06
public import TopologyByExample.Spaces.General.Bundle11
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.DomainTheory.Bundle01
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.MetricAndDimension.Bundle03
public import TopologyByExample.Theorems.MetricAndDimension.Bundle04
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.SetTheoretic.Bundle08
public import TopologyByExample.Theorems.SetTheoretic.Bundle11

/-!
# `TopologyByExample.Theorems.Separation.Bundle04`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.Collectionwise
section _Consolidated_001

/-!
# Collectionwise and monotone normality

Use point neighbourhoods for monotone normality and products of neighbourhoods
for the diagonal condition. Neither collectionwise normality nor its strong
version includes a separation axiom on points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed discrete set admits mutually disjoint open neighbourhoods of its points. -/
class CollectionwiseHausdorffSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The disjoint expansion. -/
  expand : ∀ D : Set X, IsClosed D → IsDiscrete D →
    ∃ U : D → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, i.val ∈ U i) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j))

/-- Collectionwise normality of every subspace. -/
class HereditarilyCollectionwiseNormalSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Collectionwise normality on a subtype. -/
  subspace : ∀ D : Set X, CollectionwiseNormalSpace D

/-- A monotone normality operator in the point and open set formulation. -/
class MonotonicallyNormalSpace (X : Type*) [TopologicalSpace X] : Prop extends T1Space X where
  /-- Select open neighbourhoods with the cross membership property. -/
  operator : ∃ m : X → Set X → Set X,
    (∀ x U, IsOpen U → x ∈ U → IsOpen (m x U) ∧ x ∈ m x U) ∧
    ∀ x U, IsOpen U → x ∈ U → ∀ y V, IsOpen V → y ∈ V →
      (m x U ∩ m y V).Nonempty → x ∈ V ∨ y ∈ U

/-- A relation containing a square neighbourhood of each point of the diagonal. -/
def DiagonalNeighbourhood (R : X → X → Prop) : Prop :=
  ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ y ∈ U, ∀ z ∈ U, R y z

/-- Each neighbourhood of the diagonal contains a relational square of another. -/
class StronglyCollectionwiseNormalSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- A square root for the diagonal neighbourhood. -/
  root : ∀ R : X → X → Prop, DiagonalNeighbourhood R →
    ∃ S, DiagonalNeighbourhood S ∧ ∀ x y z, S x y → S y z → R x z

/-- Closed subspaces inherit collectionwise normality. -/
theorem collectionwise_of_closedEmbedding [CollectionwiseNormalSpace Y]
    {f : X → Y} (hf : IsClosedEmbedding f) : CollectionwiseNormalSpace X := by
  constructor
  intro A hc hd
  let F (a : A) := f '' (a : Set X)
  have hF : IsDiscreteFamily F := by
    intro y
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      obtain ⟨U, ho, hx, hu⟩ := hd x
      obtain ⟨V, hv, rfl⟩ := hf.isOpen_iff.mp ho
      refine ⟨V, hv, hx, ?_⟩
      rintro i j ⟨_, hy, a, ha, rfl⟩ ⟨_, hz, b, hb, rfl⟩
      exact hu i j ⟨a, hy, ha⟩ ⟨b, hz, hb⟩
    · refine ⟨_, hf.isClosed_range.isOpen_compl, hy, ?_⟩
      rintro i j ⟨_, hy, a, _, rfl⟩
      exact (hy (mem_range_self a)).elim
  obtain ⟨U, ho, hu, hp⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F
    (fun i ↦ hf.isClosedMap _ (hc _ i.property)) hF
  exact ⟨fun i ↦ f ⁻¹' U i, fun i ↦ (ho i).preimage hf.continuous,
    fun i x hx ↦ hu i (mem_image_of_mem f hx), fun i j h ↦ (hp h).preimage _⟩

/-- Collectionwise normality is topological. -/
theorem Homeomorph.collectionwiseNormal_iff (e : X ≃ₜ Y) :
    CollectionwiseNormalSpace X ↔ CollectionwiseNormalSpace Y :=
  ⟨fun _ ↦ collectionwise_of_closedEmbedding e.symm.isClosedEmbedding,
    fun _ ↦ collectionwise_of_closedEmbedding e.isClosedEmbedding⟩

/-- An embedding into a hereditarily collectionwise normal space suffices. -/
theorem collectionwise_of_embedding [h : HereditarilyCollectionwiseNormalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) : CollectionwiseNormalSpace X :=
  (Homeomorph.collectionwiseNormal_iff hf.toHomeomorph).mpr (h.subspace _)

/-- Hereditary collectionwise normality passes to subspaces. -/
theorem hereditaryCollectionwise_of_embedding [HereditarilyCollectionwiseNormalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) : HereditarilyCollectionwiseNormalSpace X :=
  ⟨fun _ ↦ collectionwise_of_embedding (hf.comp IsEmbedding.subtypeVal)⟩

/-- Hereditary collectionwise normality is topological. -/
theorem Homeomorph.hereditaryCollectionwise_iff (e : X ≃ₜ Y) :
    HereditarilyCollectionwiseNormalSpace X ↔ HereditarilyCollectionwiseNormalSpace Y :=
  ⟨fun _ ↦ hereditaryCollectionwise_of_embedding e.symm.isEmbedding,
    fun _ ↦ hereditaryCollectionwise_of_embedding e.isEmbedding⟩

/-- Collectionwise normality on every subspace gives normality on every subspace. -/
theorem completelyNormal_of_hereditaryCollectionwise [h : HereditarilyCollectionwiseNormalSpace X] :
    CompletelyNormalSpace X :=
  completelyNormalSpace_iff_forall_normalSpace.mpr fun D ↦ by
    have := h.subspace D
    infer_instance

/-- Apply hereditary collectionwise normality to the space itself. -/
theorem collectionwise_of_hereditary [HereditarilyCollectionwiseNormalSpace X] :
    CollectionwiseNormalSpace X :=
  collectionwise_of_embedding (IsEmbedding.id (X := X))

/-- Apply collectionwise normality to a family of closed singletons. -/
theorem collectionwiseHausdorff_of_collectionwise [CollectionwiseNormalSpace X] :
    CollectionwiseHausdorffSpace X := by
  constructor
  intro D hc hd
  let F (i : D) := ({i.val} : Set X)
  have hF : IsDiscreteFamily F := by
    refine isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion
      (fun _ _ h ↦ disjoint_singleton.mpr (Subtype.val_injective.ne h)) ?_
    intro J
    apply isClosed_of_subset_discrete_closed _ hd hc
    exact iUnion₂_subset fun i _ ↦ singleton_subset_iff.mpr i.property
  obtain ⟨U, ho, hu, hp⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F
    (fun i ↦ isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr i.property) hd hc) hF
  exact ⟨U, ho, fun i ↦ hu i rfl, hp⟩

private theorem cwh_pull [h : CollectionwiseHausdorffSpace Y] (e : X ≃ₜ Y) :
    CollectionwiseHausdorffSpace X := by
  constructor
  intro D hc hd
  obtain ⟨U, ho, hu, hp⟩ := h.expand (e '' D) (e.isClosedMap _ hc) (hd.image e.isInducing)
  let i (a : D) : e '' D := ⟨e a, mem_image_of_mem e a.property⟩
  exact ⟨fun a ↦ e ⁻¹' U (i a), fun a ↦ (ho _).preimage e.continuous,
    fun a ↦ hu (i a), fun a b hab ↦
      (hp (show i a ≠ i b from fun he ↦ hab (Subtype.ext
        (e.injective (congrArg Subtype.val he))))).preimage _⟩

/-- Collectionwise Hausdorffness is topological. -/
theorem Homeomorph.collectionwiseHausdorff_iff (e : X ≃ₜ Y) :
    CollectionwiseHausdorffSpace X ↔ CollectionwiseHausdorffSpace Y :=
  ⟨fun _ ↦ cwh_pull e.symm, fun _ ↦ cwh_pull e⟩

private theorem scwn_pull [h : StronglyCollectionwiseNormalSpace Y] (e : X ≃ₜ Y) :
    StronglyCollectionwiseNormalSpace X := by
  constructor
  intro R hr
  obtain ⟨S, hs, ht⟩ := h.root (fun a b ↦ R (e.symm a) (e.symm b)) (by
    intro a
    obtain ⟨U, ho, hx, hu⟩ := hr (e.symm a)
    exact ⟨_, ho.preimage e.symm.continuous, hx, fun _ hy _ hz ↦ hu _ hy _ hz⟩)
  refine ⟨fun x y ↦ S (e x) (e y), fun x ↦ ?_, fun x y z hxy hyz ↦ ?_⟩
  · obtain ⟨U, ho, hx, hu⟩ := hs (e x)
    exact ⟨_, ho.preimage e.continuous, hx, fun _ hy _ hz ↦ hu _ hy _ hz⟩
  · simpa using ht (e x) (e y) (e z) hxy hyz

/-- Strong collectionwise normality is topological. -/
theorem Homeomorph.stronglyCollectionwise_iff (e : X ≃ₜ Y) :
    StronglyCollectionwiseNormalSpace X ↔ StronglyCollectionwiseNormalSpace Y :=
  ⟨fun _ ↦ scwn_pull e.symm, fun _ ↦ scwn_pull e⟩

/-- Use ambient open representatives to restrict the operator to a subspace. -/
theorem monotoneNormal_of_embedding [h : MonotonicallyNormalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) : MonotonicallyNormalSpace X := by
  classical
  obtain ⟨m, ho, hm⟩ := h.operator
  choose! g hg hg' using fun U (hu : IsOpen U) ↦ hf.isOpen_iff.mp hu
  have mem (x : X) (U : Set X) (hu : IsOpen U) (hx : x ∈ U) : f x ∈ g U :=
    (show x ∈ f ⁻¹' g U by rwa [hg' U hu])
  have := hf.t1Space
  refine ⟨fun x U ↦ f ⁻¹' m (f x) (g U), fun x U hu hx ↦ ?_,
    fun x U hu hx y V hv hy ↦ ?_⟩
  · obtain ⟨hopen, hmem⟩ := ho _ _ (hg U hu) (mem x U hu hx)
    exact ⟨hopen.preimage hf.continuous, hmem⟩
  · rintro ⟨z, hzx, hzy⟩
    rw [← hg' U hu, ← hg' V hv]
    exact hm _ _ (hg U hu) (mem x U hu hx) _ _ (hg V hv) (mem y V hv hy) ⟨f z, hzx, hzy⟩

/-- Monotone normality is topological. -/
theorem Homeomorph.monotoneNormal_iff (e : X ≃ₜ Y) :
    MonotonicallyNormalSpace X ↔ MonotonicallyNormalSpace Y :=
  ⟨fun _ ↦ monotoneNormal_of_embedding e.symm.isEmbedding,
    fun _ ↦ monotoneNormal_of_embedding e.isEmbedding⟩

/-- Discrete families supply neighbourhoods containing no points of another member. -/
theorem collectionwise_of_monotoneNormal [h : MonotonicallyNormalSpace X] :
    CollectionwiseNormalSpace X := by
  constructor
  intro A _ hd
  obtain ⟨m, ho, hm⟩ := h.operator
  choose U hu hx hd' using hd
  refine ⟨fun i ↦ ⋃ x ∈ i.val, m x (U x),
    fun i ↦ isOpen_biUnion fun x _ ↦ (ho _ _ (hu x) (hx x)).1,
    fun i x hxi ↦ mem_iUnion₂.mpr ⟨x, hxi, (ho _ _ (hu x) (hx x)).2⟩,
    fun i j hij ↦ disjoint_left.mpr ?_⟩
  intro z hzi hzj
  obtain ⟨x, hxi, hxz⟩ := mem_iUnion₂.mp hzi
  obtain ⟨y, hyj, hyz⟩ := mem_iUnion₂.mp hzj
  rcases hm _ _ (hu x) (hx x) _ _ (hu y) (hx y) ⟨z, hxz, hyz⟩ with hxy | hxy
  · exact hij (hd' y i j ⟨x, hxy, hxi⟩ ⟨y, hx y, hyj⟩)
  · exact hij (hd' x i j ⟨x, hx x, hxi⟩ ⟨y, hxy, hyj⟩)

/-- Every subspace of a monotonically normal space is collectionwise normal. -/
theorem hereditaryCollectionwise_of_monotoneNormal [MonotonicallyNormalSpace X] :
    HereditarilyCollectionwiseNormalSpace X := by
  constructor
  intro D
  have : MonotonicallyNormalSpace D := monotoneNormal_of_embedding IsEmbedding.subtypeVal
  exact collectionwise_of_monotoneNormal

/-- The point separation axiom in monotone normality. -/
theorem t1_of_monotoneNormal [MonotonicallyNormalSpace X] : T1Space X := inferInstance

/-- A metric yields an operator by halving the radii of subordinate balls. -/
theorem monotoneNormal_of_metrizable [MetrizableSpace X] : MonotonicallyNormalSpace X := by
  classical
  let := metrizableSpaceMetric X
  choose! r hr hs using fun (x : X) U (hu : IsOpen U) (hx : x ∈ U) ↦ Metric.isOpen_iff.mp hu x hx
  refine ⟨fun x U ↦ Metric.ball x (r x U / 2),
    fun x U hu hx ↦ ⟨Metric.isOpen_ball, Metric.mem_ball_self (half_pos (hr x U hu hx))⟩, ?_⟩
  rintro x U hu hx y V hv hy ⟨z, hxz, hyz⟩
  have hz := Metric.mem_ball.mp hxz
  have hz' := Metric.mem_ball.mp hyz
  rcases le_total (r x U) (r y V) with h | h
  · exact Or.inl (hs y V hv hy (Metric.mem_ball.mpr (by
      linarith [dist_triangle x z y, dist_comm x z])))
  · exact Or.inr (hs x U hu hx (Metric.mem_ball.mpr (by
      linarith [dist_triangle y z x, dist_comm y z])))

/-- An open point-star refinement controls two successive steps. -/
theorem strongCollectionwise_of_fullyT4 [FullyT4Space X] :
    StronglyCollectionwiseNormalSpace X := by
  constructor
  intro R hr
  choose U ho hx hu using hr
  obtain ⟨V, hv, hc, hstar⟩ := FullyT4Space.pointStar_refinement (range U)
    (forall_mem_range.mpr ho) (by
      rw [sUnion_range]
      exact iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hx x⟩)
  refine ⟨fun x y ↦ ∃ v ∈ V, x ∈ v ∧ y ∈ v, fun x ↦ ?_, ?_⟩
  · obtain ⟨v, hv', hxv⟩ := mem_sUnion.mp (show x ∈ ⋃₀ V by rw [hc]; trivial)
    exact ⟨v, hv v hv', hxv, fun _ hy _ hz ↦ ⟨v, hv', hy, hz⟩⟩
  · rintro x y z ⟨v, hv', hxv, hyv⟩ ⟨w, hw', hyw, hzw⟩
    obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hstar y
    exact hu a _ (ha _ hv' hyv hxv) _ (ha _ hw' hyw hzw)

/-- A diagonal square root separates a discrete family. -/
theorem collectionwise_of_strongCollectionwise [h : StronglyCollectionwiseNormalSpace X] :
    CollectionwiseNormalSpace X := by
  constructor
  intro A _ hd
  let R (x y : X) := ∀ i j : A, x ∈ i.val → y ∈ j.val → i = j
  obtain ⟨S, hs, ht⟩ := h.root R (by
    intro x
    obtain ⟨U, ho, hx, hu⟩ := hd x
    exact ⟨U, ho, hx, fun a ha b hb i j hi hj ↦ hu i j ⟨a, ha, hi⟩ ⟨b, hb, hj⟩⟩)
  choose U ho hx hu using hs
  refine ⟨fun i ↦ ⋃ x ∈ i.val, U x, fun i ↦ isOpen_biUnion fun x _ ↦ ho x,
    fun _ x h ↦ mem_iUnion₂.mpr ⟨x, h, hx x⟩, fun i j hij ↦ disjoint_left.mpr ?_⟩
  intro z hzi hzj
  obtain ⟨x, hxi, hxz⟩ := mem_iUnion₂.mp hzi
  obtain ⟨y, hyj, hyz⟩ := mem_iUnion₂.mp hzj
  exact hij (ht x z y (hu x x (hx x) z hxz) (hu y z hyz y (hx y)) i j hxi hyj)

/-- The basic rectangles satisfy the monotone normality intersection criterion. -/
theorem CohenModifiedPlank.monotoneNormal : MonotonicallyNormalSpace CohenModifiedPlank := by
  classical
  choose! m hm hs using fun x U (hu : IsOpen U) (hx : x ∈ U) ↦
    exists_basic_subset (hu.mem_nhds hx)
  refine ⟨m, fun x U hu hx ↦
    ⟨(hm x U hu hx).isClopen_mem.1.isOpen, (hm x U hu hx).isClopen_mem.2⟩,
    fun x U hu hx y V hv hy h ↦ ?_⟩
  exact ((hm x U hu hx).inter_nonempty (hm y V hv hy) h).imp
    (fun hx ↦ hs y V hv hy hx) (fun hy ↦ hs x U hu hx hy)

/-- A diagonal neighbourhood on Cohen's plank with no square root. -/
theorem CohenModifiedPlank.not_strongCollectionwise :
    ¬ StronglyCollectionwiseNormalSpace CohenModifiedPlank := by
  intro h
  let R (x y : CohenModifiedPlank) := x = y ∨ ((toProd y).1 : WithTop OmegaOne) < (toProd x).2
  have hr : DiagonalNeighbourhood R := by
    intro x
    by_cases hx : (toProd x).2 = ⊤
    · let a := (toProd x).1
      let L : LeftInterval a := ⟨Iic a, ⟨isClosed_Iic, OmegaOne.isOpen_Iic _⟩,
        ordConnected_Iic, mem_Iic.mpr le_rfl, Subset.rfl⟩
      refine ⟨_, (isClopen_rectangle L a).isOpen, ⟨L.mem, by simp [hx]⟩, ?_⟩
      exact fun y hy z hz ↦ Or.inr (lt_of_le_of_lt (WithTop.coe_le_coe.mpr (L.le hz.1)) hy.2)
    · exact ⟨_, isOpen_singleton hx, rfl, fun y hy z hz ↦
        Or.inl ((mem_singleton_iff.mp hy).trans (mem_singleton_iff.mp hz).symm)⟩
  obtain ⟨S, hs, ht⟩ := h.root R hr
  choose U ho hx hu using fun a ↦ hs (edge a)
  choose L g hsub using fun a ↦ exists_rectangle_subset a ((ho a).mem_nhds (hx a))
  choose f hf using fun a ↦ exists_gt (max a (g a))
  let c : ℕ → OmegaOne := Nat.rec ⊥ (fun _ d ↦ f d)
  have hm : StrictMono c := strictMono_nat_of_lt_succ fun n ↦
    (le_max_left _ _).trans_lt (hf (c n))
  have hb := OmegaOne.bddAbove_of_countable (countable_range c)
  let b := ⨆ n, c n
  have hlim := (continuous_edge.tendsto b).comp (tendsto_atTop_ciSup hm.monotone hb)
  obtain ⟨n, hn⟩ := (hlim.eventually ((ho b).mem_nhds (hx b))).exists
  let p := toProd.symm (c n, (b : WithTop OmegaOne))
  have hp : p ∈ U (c n) := hsub _ ⟨(L _).mem, WithTop.coe_lt_coe.mpr
    (((le_max_right _ _).trans_lt (hf (c n))).trans_le (le_ciSup hb (n+1)))⟩
  have hbad := ht p (edge (c n)) (edge b) (hu _ _ hp _ (hx _)) (hu b _ hn _ (hx _))
  rcases hbad with he | he
  · exact WithTop.coe_ne_top (a := b) (congrArg (fun x ↦ (toProd x).2) he)
  · exact lt_irrefl (b : WithTop OmegaOne) he

namespace RightOrderRealsTimesDiscreteReals

private theorem comparable {x y : Topology.WithUpper ℝ × WithDiscreteTopology ℝ}
    (he : x.2 = y.2) : x ⤳ y ∨ y ⤳ x := by
  rcases le_total x.1 y.1 with h | h
  · exact Or.inr (specializes_prod.mpr ⟨Topology.IsUpper.specializes_iff.mpr h,
      he.symm ▸ specializes_rfl⟩)
  · exact Or.inl (specializes_prod.mpr ⟨Topology.IsUpper.specializes_iff.mpr h,
      he ▸ specializes_rfl⟩)

/-- Every diagonal neighbourhood contains all pairs in a common layer. -/
theorem stronglyCollectionwise :
    StronglyCollectionwiseNormalSpace (Topology.WithUpper ℝ × WithDiscreteTopology ℝ) := by
  constructor
  intro R hr
  refine ⟨fun x y ↦ x.2 = y.2, fun x ↦ ?_, fun x y z hxy hyz ↦ ?_⟩
  · refine ⟨_, (isOpen_discrete {x.2}).preimage continuous_snd, rfl, ?_⟩
    exact fun y hy z hz ↦ (show y.2 = x.2 from hy).trans (show z.2 = x.2 from hz).symm
  · rcases comparable (hxy.trans hyz) with h | h
    · obtain ⟨U, ho, hx, hu⟩ := hr z
      exact hu _ (h.mem_open ho hx) _ hx
    · obtain ⟨U, ho, hx, hu⟩ := hr x
      exact hu _ hx _ (h.mem_open ho hx)

/-- The trace of each fibre meets at most one member of any discrete family. -/
theorem hereditaryCollectionwise :
    HereditarilyCollectionwiseNormalSpace (Topology.WithUpper ℝ × WithDiscreteTopology ℝ) := by
  constructor
  intro D
  constructor
  intro A _ hd
  let f : D → WithDiscreteTopology ℝ := fun x ↦ x.val.2
  have hf : Continuous f := continuous_snd.comp continuous_subtypeVal
  refine ⟨fun a ↦ f ⁻¹' (f '' a.val), fun _ ↦ (isOpen_discrete _).preimage hf,
    fun _ _ h ↦ mem_image_of_mem _ h, fun i j hij ↦ disjoint_left.mpr ?_⟩
  rintro z ⟨x, hxi, hx⟩ ⟨y, hyj, hy⟩
  rcases comparable (x := x.val) (y := y.val) (hx.trans hy.symm) with h | h
  · obtain ⟨U, ho, hU, hu⟩ := hd y
    have hs : x ⤳ y := IsEmbedding.subtypeVal.isInducing.specializes_iff.mp h
    exact hij (hu i j ⟨x, hs.mem_open ho hU, hxi⟩ ⟨y, hU, hyj⟩)
  · obtain ⟨U, ho, hU, hu⟩ := hd x
    have hs : y ⤳ x := IsEmbedding.subtypeVal.isInducing.specializes_iff.mp h
    exact hij (hu i j ⟨x, hU, hxi⟩ ⟨y, hs.mem_open ho hU, hyj⟩)

end RightOrderRealsTimesDiscreteReals

namespace BingExampleG

/-- The principal evaluations cannot be separated even in Michael's subspace. -/
theorem michael_not_collectionwiseHausdorff : ¬ CollectionwiseHausdorffSpace Michael := by
  intro h
  let D : Set Michael := Subtype.val ⁻¹' range point
  obtain ⟨U, ho, hm, hp⟩ := h.expand D (isClosed_principals.preimage continuous_subtypeVal)
    (isDiscrete_principals.preimage continuous_subtypeVal.continuousOn Subtype.val_injective)
  let i : ℝ → D := fun r ↦ ⟨mPoint r, mem_range_self _⟩
  choose f _ hf using fun r ↦ (nhds_mPoint r).mem_iff.mp
    ((ho (i r)).mem_nhds (hm (i r)))
  obtain ⟨x, hx⟩ := infinite_cylinders f
  apply hx
  apply Set.Subsingleton.finite
  intro r hr s hs
  let y := truncate x (f r ∪ f s)
  have hr' : y ∈ U (i r) := hf r (cyl_trans hr (truncate_mem_cyl x Finset.subset_union_left))
  have hs' : y ∈ U (i s) := hf s (cyl_trans hs (truncate_mem_cyl x Finset.subset_union_right))
  exact mPoint_injective (congrArg Subtype.val (by
    by_contra he
    exact disjoint_left.mp (hp he) hr' hs' : i r = i s))

/-- The same cylinder obstruction works in the entire space. -/
theorem not_collectionwiseHausdorff : ¬ CollectionwiseHausdorffSpace Space := by
  intro h
  obtain ⟨U, ho, hm, hp⟩ := h.expand _ isClosed_principals isDiscrete_principals
  let i : ℝ → range point := fun r ↦ ⟨point r, mem_range_self _⟩
  choose f _ hf using fun r ↦ (nhds_point r).mem_iff.mp
    ((ho (i r)).mem_nhds (hm (i r)))
  obtain ⟨x, hx⟩ := infinite_cylinders f
  apply hx
  apply Set.Subsingleton.finite
  intro r hr s hs
  have hi : i r = i s := by
    by_contra he
    exact disjoint_left.mp (hp he) (hf r hr) (hf s hs)
  exact point_injective (congrArg Subtype.val hi)

end BingExampleG

namespace RudinDowker

open scoped Cardinal Ordinal

variable (R : Space → Space → Prop)

private abbrev SquareRefinement :=
  OrdinalOpenRefinement.LocalRefinement (fun U ↦ ∀ x ∈ U, ∀ y ∈ U, R x y) upperOrdinal

-- The countable-cofinality strips from the open partition construction in RudinPart03.
private theorem strips {U : Set Space} (hU : IsOpen U)
    (hne : U.Nonempty) (k : ℕ) (hcof : (ordinal (upper U k)).cof ≤ ℵ₀) :
    Nonempty (SquareRefinement R U) := by
  classical
  have heq : (ordinal (upper U k)).cof = ℵ₀ :=
    hcof.antisymm (aleph0_le_cof_upper hne k)
  obtain ⟨a, ha, hcofinal⟩ := exists_nat_cofinal_of_cof_eq_aleph0 heq
  let b : ℕ → Coordinate k := fun n ↦ coordinate k (a n) ((ha n).le.trans (ordinal_le _))
  have hb (n : ℕ) : b n < upper U k := by
    apply ordinal_lt_ordinal.1
    simpa only [b, ordinal_coordinate] using ha n
  have hcover (x : U) : ∃ n, x.val.coord k ≤ b n := by
    have hxlt : ordinal (x.val.coord k) < ordinal (upper U k) := by
      apply lt_of_le_of_ne (ordinal_le_ordinal.2 (coord_le_upper x.property k))
      intro hxeq
      have hc := uncountable_cofinality x.val k
      rw [hxeq, heq] at hc
      exact hc.false
    obtain ⟨n, hn⟩ := hcofinal _ hxlt
    exact ⟨n, ordinal_le_ordinal.1 (by simpa only [b, ordinal_coordinate] using hn)⟩
  let index (x : U) : ℕ := Nat.find (hcover x)
  let strip (n : ℕ) : Set Space :=
    {x | x.coord k ≤ b n} ∩ ⋂ m : {m : ℕ // m < n}, {x | x.coord k ≤ b m.val}ᶜ
  have hstripOpen (n : ℕ) : IsOpen (strip n) :=
    (isClopen_coordinate_le k (b n)).isOpen.inter (PSpace.isOpen_iInter _
      (fun m ↦ (isClopen_coordinate_le k (b m.val)).isClosed.isOpen_compl))
  have hxstrip (x : U) : x.val ∈ strip (index x) := by
    refine ⟨Nat.find_spec (hcover x), mem_iInter.2 ?_⟩
    intro m
    exact Nat.find_min (hcover x) m.property
  have hdisj {n m : ℕ} (hnm : n ≠ m) : Disjoint (strip n) (strip m) := by
    rw [disjoint_left]
    intro x hx hy
    rcases lt_or_gt_of_ne hnm with h | h
    · exact (mem_iInter.1 hy.2 ⟨n, h⟩) hx.1
    · exact (mem_iInter.1 hx.2 ⟨m, h⟩) hy.1
  let V : U → Set Space := fun x ↦ U ∩ strip (index x)
  refine ⟨{
    cell := V
    isOpen := fun x ↦ hU.inter (hstripOpen _)
    mem := fun x ↦ ⟨x.property, hxstrip x⟩
    subset := fun _ ↦ inter_subset_left
    eq_or_disjoint := ?_
    progress := ?_ }⟩
  · intro x y
    by_cases he : index x = index y
    · exact Or.inl (congrArg (fun n ↦ U ∩ strip n) he)
    · exact Or.inr ((hdisj he).mono inter_subset_right inter_subset_right)
  · intro x _
    have hbound : upper (V x) k ≤ b (index x) := upper_le_of_forall (fun _ hy ↦ hy.2.1)
    refine ⟨k, ?_⟩
    simpa only [ordinal_upper] using ordinal_lt_ordinal.2 (hbound.trans_lt (hb _))

private theorem rectangles (hr : DiagonalNeighbourhood R) {U : Set Space} (ho : IsOpen U)
    (ht : ∀ k, ℵ₀ < (ordinal (upper U k)).cof) : Nonempty (SquareRefinement R U) := by
  obtain ⟨f, hft, hfree⟩ := exists_pair_free_cone (upper U) ht (fun x y ↦ ¬ R x y)
    (by simpa only [not_not] using (show ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, ∀ z ∈ U, R y z from hr))
  let V (x : U) := U ∩ coordinatePattern f x.val
  refine ⟨{
    cell := V
    isOpen := fun x ↦ ho.inter (isOpen_coordinatePattern f x.val)
    mem := fun x ↦ ⟨x.property, mem_coordinatePattern f x.val⟩
    subset := fun _ ↦ inter_subset_left
    eq_or_disjoint := ?_
    progress := ?_ }⟩
  · intro x y
    rcases coordinatePattern_eq_or_disjoint f x.val y.val with he | hd
    · exact Or.inl (congrArg (U ∩ ·) he)
    · exact Or.inr (hd.mono inter_subset_right inter_subset_right)
  · intro x hbad
    have hsome : ∃ k, x.val.coord k ≤ f k := by
      by_contra! hnone
      apply hbad
      intro y hy z hz
      apply not_not.mp
      refine hfree y z (coord_le_upper hy.1) (coord_le_upper hz.1) ?_ ?_
      · exact fun k ↦ lt_of_not_ge fun h ↦ (hnone k).not_ge ((hy.2 k).1 h)
      · exact fun k ↦ lt_of_not_ge fun h ↦ (hnone k).not_ge ((hz.2 k).1 h)
    obtain ⟨k, hk⟩ := hsome
    have hb : upper (V x) k ≤ f k := upper_le_of_forall (fun _ hy ↦ (hy.2 k).2 hk)
    exact ⟨k, by simpa only [ordinal_upper] using ordinal_lt_ordinal.mpr (hb.trans_lt (hft k))⟩

private theorem local_partition (hr : DiagonalNeighbourhood R) (U : Set Space) (ho : IsOpen U) :
    Nonempty (SquareRefinement R U) := by
  by_cases hne : U.Nonempty
  · by_cases hcount : ∃ k, (ordinal (upper U k)).cof ≤ ℵ₀
    · obtain ⟨k, hk⟩ := hcount
      exact strips R ho hne k hk
    · push Not at hcount
      exact rectangles R hr ho hcount
  · exact ⟨{
      cell := fun _ ↦ ∅
      isOpen := fun _ ↦ isOpen_empty
      mem := fun x ↦ False.elim (hne ⟨x.val, x.property⟩)
      subset := fun _ ↦ empty_subset _
      eq_or_disjoint := fun _ _ ↦ Or.inl rfl
      progress := fun x _ ↦ False.elim (hne ⟨x.val, x.property⟩) }⟩

/-- The cone argument yields an open partition into sets whose squares lie
in the prescribed neighbourhood of the diagonal. -/
theorem strongCollectionwise : StronglyCollectionwiseNormalSpace Space := by
  constructor
  intro R hr
  let D : OrdinalOpenRefinement.Data Space := {
    Good := fun U ↦ ∀ x ∈ U, ∀ y ∈ U, R x y
    rank := upperOrdinal
    rank_mono := fun h k ↦ by
      simpa only [ordinal_upper] using ordinal_le_ordinal.mpr (upper_mono h k)
    refine := fun U ho ↦ Classical.choice (local_partition R hr U ho) }
  let p := OrdinalOpenRefinement.goodPartition D RudinRealcompactification.countable_stages_bounded
  have he {x y} (hy : y ∈ p.cell x) : p.cell x = p.cell y :=
    (p.eq_or_disjoint x y).resolve_right fun hd ↦ disjoint_left.mp hd hy (p.mem y)
  refine ⟨fun x y ↦ p.cell x = p.cell y, fun x ↦ ⟨_, p.isOpen x, p.mem x,
    fun _ hy _ hz ↦ (he hy).symm.trans (he hz)⟩, fun x y z hxy hyz ↦ ?_⟩
  exact OrdinalOpenRefinement.goodPartition_good D
    RudinRealcompactification.countable_stages_bounded x x (p.mem x) z
      ((hxy.trans hyz).symm ▸ p.mem z)

end RudinDowker

namespace Pol

private theorem generated_basis {x : Space} {U : Set Space}
    (ho : GenerateOpen (range initial) U) (hx : x ∈ U) :
    ∃ a, x ∈ initial a ∧ initial a ⊆ U := by
  induction ho with
  | basic u hu =>
    obtain ⟨a, rfl⟩ := hu
    exact ⟨a, hx, Subset.rfl⟩
  | univ =>
    obtain ⟨a, ha⟩ := exists_mem_initial x
    exact ⟨a, ha, subset_univ _⟩
  | inter u v _ _ ihu ihv =>
    obtain ⟨a, ha, hu⟩ := ihu hx.1
    obtain ⟨b, hb, hv⟩ := ihv hx.2
    exact ⟨min a b, fun n ↦ lt_min (ha n) (hb n), fun y hy ↦
      ⟨hu (fun n ↦ (hy n).trans_le (min_le_left _ _)),
       hv (fun n ↦ (hy n).trans_le (min_le_right _ _))⟩⟩
  | sUnion S _ ih =>
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨a, ha, hs⟩ := ih u hu hxu
    exact ⟨a, ha, hs.trans (subset_sUnion_of_mem hu)⟩

/-- Restrict a finite prefix and impose one ordinal bound on all coordinates. -/
private def cylinder {k : ℕ} (p : Fin k → Level) (a : Level) : Set Space :=
  {y ∈ initial a | ∀ i : Fin k, y.coord i = p i}

private theorem local_basis {x : Space} {U : Set Space} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ k a, x ∈ initial a ∧ cylinder (fun i : Fin k ↦ x.coord i) a ⊆ U := by
  let : TopologicalSpace Level := ⊥
  have h : U ∈ @nhds Space (induced Space.coord inferInstance ⊓ generateFrom (range initial)) x :=
    ho.mem_nhds hx
  rw [nhds_inf (t₁ := induced Space.coord inferInstance)
    (t₂ := generateFrom (range initial)), mem_inf_iff] at h
  obtain ⟨W, hw, Z, hz, hs⟩ := h
  obtain ⟨_, hw', ⟨A, ha, rfl⟩, hxw⟩ :=
    (@mem_nhds_iff Space (induced Space.coord inferInstance) _ _).mp hw
  obtain ⟨B, hb, hbo, hxb⟩ := (@mem_nhds_iff Space (generateFrom (range initial)) _ _).mp hz
  obtain ⟨a, hxa, hab⟩ := generated_basis hbo hxb
  obtain ⟨I, u, hi, hu⟩ := isOpen_pi_iff.mp ha _ hxw
  obtain ⟨k, hk⟩ := I.finite_toSet.bddAbove
  refine ⟨k+1, a, hxa, fun y hy ↦ hs.symm ▸ (show y ∈ W ∩ Z from ⟨hw' (hu ?_), hb (hab hy.1)⟩)⟩
  intro i hmem
  rw [show y.coord i = x.coord i from hy.2 ⟨i, Nat.lt_succ_of_le (hk hmem)⟩]
  exact (hi i hmem).2

private def pre (k : ℕ) (x : Space) : Fin k → Level := fun i ↦ x.coord i

private theorem pre_clopen (k : ℕ) (p : Fin k → Level) :
    IsClopen {x | pre k x = p} := by
  let : TopologicalSpace Level := ⊥
  have : DiscreteTopology Level := ⟨rfl⟩
  have hc : Continuous Space.coord := continuous_inf_dom_left (t₂ := generateFrom (range initial))
    (continuous_induced_dom (f := Space.coord) (t := inferInstance))
  have hp : Continuous (pre k) := continuous_pi fun i ↦ (continuous_apply (i : ℕ)).comp hc
  exact ⟨(isClosed_discrete {p}).preimage hp, (isOpen_discrete {p}).preimage hp⟩

private def good (R : Space → Space → Prop) (U : Set Space) :=
  ∀ x ∈ U, ∀ y ∈ U, R x y

private theorem countable_cells (R : Space → Space → Prop) (k : ℕ) (p : Fin k → Level) :
    ∃ G : ℕ → Set Space, (∀ n, IsClopen (G n) ∧ good R (G n)) ∧
      ∀ a, good R (cylinder p a) → ∀ x ∈ cylinder p a, ∃ n, x ∈ G n := by
  let A := {a | good R (cylinder p a)}
  let P := {x | pre k x = p}
  have he (a) : cylinder p a = initial a ∩ P := by
    ext x
    simp only [cylinder, P, pre, mem_ofPred_eq, mem_inter_iff, funext_iff]
  by_cases h : BddAbove A
  · obtain ⟨b, hb⟩ := h
    have ha : A.Countable := (OmegaOne.countable_Iic b).mono fun _ h ↦ hb h
    obtain ⟨G, hg⟩ := ((ha.image (cylinder p)).insert ∅).exists_eq_range (insert_nonempty _ _)
    refine ⟨G, fun n ↦ ?_, fun a ha x hx ↦ ?_⟩
    · have hm : G n ∈ insert ∅ (cylinder p '' A) := hg.symm ▸ mem_range_self _
      rcases hm with hem | ⟨a, hga, hca⟩
      · rw [hem]
        exact ⟨isClopen_empty, fun _ h ↦ (notMem_empty _ h).elim⟩
      · rw [← hca]
        exact ⟨by rw [he]; exact (isClopen_initial a).inter (pre_clopen k p), hga⟩
    · obtain ⟨m, hm⟩ := (show cylinder p a ∈ range G by
        rw [← hg]
        exact Or.inr ⟨a, ha, rfl⟩)
      exact ⟨m, hm.symm ▸ hx⟩
  · refine ⟨fun _ ↦ P, fun n ↦ ⟨pre_clopen k p, ?_⟩, fun a _ x hx ↦ ⟨0, funext hx.2⟩⟩
    intro x hx y hy
    obtain ⟨a, hxa⟩ := exists_mem_initial x
    obtain ⟨b, hyb⟩ := exists_mem_initial y
    obtain ⟨d, hd, hlt⟩ := not_bddAbove_iff.mp h (max a b)
    rw [show d ∈ A ↔ good R (cylinder p d) from Iff.rfl, he] at hd
    exact hd x ⟨fun i ↦ (hxa i).trans ((le_max_left _ _).trans_lt hlt), hx⟩
      y ⟨fun i ↦ (hyb i).trans ((le_max_right _ _).trans_lt hlt), hy⟩

/-- Group the good cylinders by prefix length and enumeration index, then use
the first group containing each point. -/
theorem strongCollectionwise : StronglyCollectionwiseNormalSpace Space := by
  classical
  constructor
  intro R hr
  choose G hg hc using countable_cells R
  let k (n : ℕ) := n.unpair.1
  let j (n : ℕ) := n.unpair.2
  let B (n : ℕ) := {x | x ∈ G (k n) (pre (k n) x) (j n)}
  have hB (n : ℕ) : IsClopen (B n) := by
    have hopen (F : (Fin (k n) → Level) → Set Space) (hF : ∀ p, IsOpen (F p)) :
        IsOpen {x | x ∈ F (pre (k n) x)} := by
      apply isOpen_iff_forall_mem_open.mpr
      intro x hx
      refine ⟨{y | pre (k n) y = pre (k n) x} ∩ F (pre (k n) x),
        fun y hy ↦ ?_, (pre_clopen _ _).isOpen.inter (hF _), rfl, hx⟩
      change y ∈ F (pre (k n) y)
      rw [show pre (k n) y = pre (k n) x from hy.1]
      exact hy.2
    exact ⟨isOpen_compl_iff.mp (hopen (fun p ↦ (G _ p (j n))ᶜ)
      fun p ↦ (hg _ _ _).1.isClosed.isOpen_compl),
      hopen (fun p ↦ G _ p (j n)) fun p ↦ (hg _ _ _).1.isOpen⟩
  have hcov (x : Space) : ∃ n, x ∈ B n := by
    obtain ⟨U, ho, hx, hu⟩ := hr x
    obtain ⟨l, a, ha, hsub⟩ := local_basis ho hx
    obtain ⟨i, hi⟩ := hc l (pre l x) a (fun _ hy _ hz ↦ hu _ (hsub hy) _ (hsub hz))
      x ⟨ha, fun _ ↦ rfl⟩
    have he := congrArg (fun a : ℕ × ℕ ↦ x ∈ G a.1 (pre a.1 x) a.2) (Nat.unpair_pair l i)
    exact ⟨Nat.pair l i, he.mpr hi⟩
  let m (x : Space) := Nat.find (hcov x)
  let S (x y : Space) := m x = m y ∧ pre (k (m x)) x = pre (k (m x)) y
  have hs (x y : Space) (h : S x y) : R x y := by
    have hx : x ∈ G (k (m x)) (pre (k (m x)) x) (j (m x)) := Nat.find_spec (hcov x)
    rw [h.2] at hx
    have he := congrArg (fun i ↦ x ∈ G (k i) (pre (k i) y) (j i)) h.1
    exact (hg (k (m y)) (pre (k (m y)) y) (j (m y))).2 x (he.mp hx) y
      (Nat.find_spec (hcov y))
  refine ⟨S, fun x ↦ ?_, fun x y z hxy hyz ↦ hs _ _ ⟨hxy.1.trans hyz.1, ?_⟩⟩
  · let U := (B (m x) \ ⋃ i ∈ Finset.range (m x), B i) ∩ {y | pre (k (m x)) y = pre (k (m x)) x}
    have hm (y : Space) (hy : y ∈ U) : m y = m x := by
      apply le_antisymm (Nat.find_min' (hcov y) hy.1.1)
      exact le_of_not_gt fun h ↦ hy.1.2 (mem_iUnion₂.mpr
        ⟨m y, Finset.mem_range.mpr h, Nat.find_spec (hcov y)⟩)
    refine ⟨U, ((hB _).isOpen.sdiff (isClosed_biUnion_finset fun i _ ↦
      (hB i).isClosed)).inter (pre_clopen _ _).isOpen,
      ⟨⟨Nat.find_spec (hcov x), ?_⟩, rfl⟩, fun y hy z hz ↦ ⟨(hm _ hy).trans (hm _ hz).symm, ?_⟩⟩
    · intro h
      obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp h
      exact Nat.find_min (hcov x) (Finset.mem_range.mp hi) hx
    · rw [hm _ hy]
      exact (show pre (k (m x)) y = pre (k (m x)) x from hy.2).trans
        (show pre (k (m x)) z = pre (k (m x)) x from hz.2).symm
  · rw [hxy.2, hxy.1]
    exact hyz.2

end Pol

namespace WeakHilbert

private abbrev Tests := Finset (StrongDual ℝ H)

private def nullSpace (F : Tests) : Submodule ℝ H where
  carrier := {x | ∀ f ∈ F, f x = 0}
  add_mem' := by
    intro x y hx hy f hf
    rw [map_add, hx f hf, hy f hf, zero_add]
  zero_mem' := fun f _ ↦ map_zero f
  smul_mem' := by
    intro r x hx f hf
    rw [map_smul, hx f hf, smul_zero]

/-- Exact agreement on finitely many functionals suffices for membership in a weak
neighbourhood. -/
private theorem tests (x : H) {U : Set Space} (ho : IsOpen U) (hx : toWeakSpace ℝ H x ∈ U) :
    ∃ F : Tests, ∀ y : H, (∀ f ∈ F, f y = f x) → toWeakSpace ℝ H y ∈ U := by
  let B := WeakSpace.pairing ℝ H
  obtain ⟨O, hO, rfl⟩ := (LinearMap.IsWeak.isInducing B).isOpen_iff.mp ho
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hO _ hx
  refine ⟨F, fun y hy ↦ hsub fun f hf ↦ ?_⟩
  change f y ∈ u f
  rw [hy f hf]
  exact (hu f hf).2

private theorem large (n : ℕ) (F : Tests) : ∃ v ∈ nullSpace F, (n : ℝ) < ‖v‖ := by
  classical
  let L : block (F.card + 1) →ₗ[ℝ] (F → ℝ) :=
    LinearMap.pi fun f ↦ f.val.toLinearMap.comp (block _).subtype
  have hk : L.ker ≠ ⊥ := by
    intro he
    have h := LinearMap.finrank_le_finrank_of_injective (LinearMap.ker_eq_bot.mp he)
    rw [finrank_block, Module.finrank_fintype_fun_eq_card, Fintype.card_coe] at h
    omega
  obtain ⟨v, hv, hne⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hk
  have hv' : v.val ∈ nullSpace F :=
    fun f hf ↦ congrFun (LinearMap.mem_ker.mp hv) ⟨f, hf⟩
  refine ⟨_, (nullSpace F).smul_mem (((n : ℝ)+1) / ‖v‖) hv', ?_⟩
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
  change (n : ℝ) < ((n : ℝ)+1) / ‖v‖ * ‖v‖
  rw [div_mul_cancel₀ _ (norm_ne_zero_iff.mpr hne)]
  exact lt_add_one _

private theorem stable (F : ℕ → Tests) (hm : Monotone F) (G : Tests) :
    ∀ᶠ n in atTop, ∀ x ∈ nullSpace (F n),
      ∃ y ∈ nullSpace (F (n+1)), ∀ g ∈ G, g y = g x := by
  classical
  let L : H →ₗ[ℝ] (G → ℝ) := LinearMap.pi fun g ↦ g.val.toLinearMap
  let D (n : ℕ) := (nullSpace (F n)).map L
  have ha : Antitone D := fun m n h ↦ Submodule.map_mono (show nullSpace (F n) ≤
    nullSpace (F m) from fun _ hv f hf ↦ hv f (hm h hf))
  let r (n : ℕ) := Module.finrank ℝ (D n)
  have he : ∃ k, ∃ n, r n = k := ⟨_, 0, rfl⟩
  obtain ⟨N, hN⟩ := Nat.find_spec he
  filter_upwards [eventually_ge_atTop N] with n hn x hx
  have hd : D (n+1) = D n := by
    apply Submodule.eq_of_le_of_finrank_eq (ha (Nat.le_succ n))
    apply le_antisymm (Submodule.finrank_mono (ha (Nat.le_succ n)))
    exact (Submodule.finrank_mono (ha hn)).trans
      (hN.le.trans (Nat.find_min' he ⟨n+1, rfl⟩))
  obtain ⟨y, hy, hxy⟩ := (show L x ∈ D (n+1) by rw [hd]; exact ⟨x, hx, rfl⟩)
  exact ⟨y, hy, fun g hg ↦ congrFun hxy ⟨g, hg⟩⟩

/-- A monotone normality operator would force a sequence of vectors of growing
norm to converge weakly to zero. -/
theorem not_monotoneNormal : ¬ MonotonicallyNormalSpace Space := by
  classical
  intro h
  obtain ⟨m, ho, hm⟩ := h.operator
  let T := toWeakSpace ℝ H
  let W (v : H) := m (T v) {0}ᶜ
  have hw (v : H) (hv : v ≠ 0) : IsOpen (W v) ∧ T v ∈ W v :=
    ho _ _ isClosed_singleton.isOpen_compl
      (show T v ≠ 0 from fun he ↦ hv (T.injective (he.trans (map_zero T).symm)))
  choose! G hg using fun v hv ↦ tests v (hw v hv).1 (hw v hv).2
  choose v hv hlarge using large
  let F : ℕ → Tests := Nat.rec ∅ fun n t ↦ t ∪ G (v n t)
  let x (n : ℕ) := v n (F n)
  have hs (n : ℕ) : F (n+1) = F n ∪ G (x n) := rfl
  have hmono : Monotone F := monotone_nat_of_le_succ fun n ↦ by
    rw [hs]
    exact Finset.subset_union_left
  have hlim : Tendsto (fun n ↦ T (x n)) atTop (𝓝 0) := by
    apply tendsto_nhds.mpr
    intro U hu hz
    obtain ⟨A, ha⟩ := tests 0 (ho _ _ hu hz).1 (by simpa using (ho _ _ hu hz).2)
    filter_upwards [stable F hmono A] with n hn
    have hne : x n ≠ 0 := norm_pos_iff.mp ((Nat.cast_nonneg n).trans_lt (hlarge n (F n)))
    obtain ⟨y, hy, he⟩ := hn (x n) (hv n _)
    have hy' : T (x n - y) ∈ W (x n) := by
      apply hg _ hne
      intro g hmem
      rw [map_sub, hy g (by rw [hs]; exact Finset.mem_union_right _ hmem), sub_zero]
    have h0 : T (x n - y) ∈ m 0 U := by
      apply ha
      intro g hmem
      rw [map_sub, he g hmem, sub_self, map_zero]
    exact (hm _ _ hu hz _ _ isClosed_singleton.isOpen_compl
      (show T (x n) ≠ 0 from fun he ↦ hne (T.injective (he.trans (map_zero T).symm)))
      ⟨_, h0, hy'⟩).resolve_left (fun he ↦ he rfl)
  obtain ⟨C, hc⟩ := norm_bounded_of_isCompact hlim.isCompact_insert_range
  obtain ⟨n, hn⟩ := exists_nat_gt C
  have hle := hc _ (mem_insert_of_mem _ (mem_range_self n))
  change ‖T.symm (T (x n))‖ ≤ C at hle
  rw [LinearEquiv.symm_apply_apply] at hle
  exact (hn.trans (hlarge n (F n))).not_ge hle

end WeakHilbert

/-- Hausdorff hereditarily paracompact spaces are hereditarily collectionwise normal. -/
theorem hereditaryCollectionwise_of_hereditarilyParacompact
    [h : HereditarilyParacompactSpace X] [T2Space X] : HereditarilyCollectionwiseNormalSpace X := by
  constructor
  intro D
  have := h.out D
  exact collectionwiseNormalSpace_of_paracompactSpace

/-- Bing's metrization criterion for a development given by point assignments. -/
theorem metrizable_of_collectionwise_developable [CollectionwiseNormalSpace X]
    [T1Space X] [h : Develop.Developable X] : MetrizableSpace X := by
  obtain ⟨V, ho, hf⟩ := h.out
  refine metrizableSpace_of_collectionwiseNormal_development {
    cover := fun n ↦ range (V n)
    isOpen := fun n _ ⟨x, he⟩ ↦ he ▸ (ho n x).1
    sUnion_eq := fun n ↦ eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨_, mem_range_self x, (ho n x).2⟩
    refines := ?_ }
  intro x U hu hx
  obtain ⟨n, hn⟩ := hf x U (hu.mem_nhds hx)
  exact ⟨n, forall_mem_range.mpr hn⟩

/-- A disjoint expansion bounds the size of a closed discrete subspace by cellularity. -/
theorem countableExtent_of_collectionwiseHausdorff [h : CollectionwiseHausdorffSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_iff.mpr
  intro D hc hd
  obtain ⟨U, ho, hm, hp⟩ := h.expand _ hc hd
  have hpair : (range U).PairwiseDisjoint id := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    exact hp (fun h ↦ he (congrArg U h))
  have hinj : Function.Injective U := by
    intro i j he
    by_contra hne
    exact disjoint_left.mp (hp hne) (hm i) (he ▸ hm i)
  have hr := hccc _ (forall_mem_range.mpr fun i ↦ ⟨ho i, i.val, hm i⟩) hpair
  have hu : (univ : Set D).Countable :=
    countable_of_injective_of_countable_image hinj.injOn (by simpa using hr)
  exact countable_univ_iff.mp hu

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.KCSquareAttachments
section _Consolidated_002

/-!
# KC squares for attachments with only finitely many extra points per compact set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace KCSquareAttachments

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Closedness of the image of the diagonal detects the KC square. -/
theorem of_closed_diag (h : ∀ K : Set X, IsCompact K → IsClosed (Function.diag '' K)) :
    KCSquare X := by
  refine kcSquare_iff.mpr fun K hk ↦ ⟨?_,?_⟩
  · simpa only [preimage_image_eq _ Function.diag_injective] using
      (h K hk).preimage (show Continuous (Function.diag : X → X × X) from
        continuous_id.prodMk continuous_id)
  · rw [t2_iff_isClosed_diagonal]
    have he : diagonal K = (Prod.map Subtype.val Subtype.val) ⁻¹' (Function.diag '' K) := by
      ext ⟨x,y⟩
      constructor
      · rintro (rfl : x = y)
        exact ⟨_,x.property,rfl⟩
      · rintro ⟨z,_,he⟩
        exact Subtype.ext ((congrArg Prod.fst he).symm.trans (congrArg Prod.snd he))
    rw [he]
    exact (h K hk).preimage (continuous_subtypeVal.prodMap continuous_subtypeVal)

/-- A closed Hausdorff core and only finitely many extra points per compact set suffice. -/
theorem of_finite_outside [T1Space X] [T2Space Y] {f : Y → X}
    (hf : IsClosedEmbedding f) (h : ∀ K : Set X, IsCompact K → (K \ range f).Finite) :
    KCSquare X := by
  apply of_closed_diag
  intro K hk
  have hc : IsClosed (Function.diag '' (f ⁻¹' K)) :=
    ((hf.isCompact_preimage hk).image (continuous_id.prodMk continuous_id)).isClosed
  have he : Function.diag '' K =
      Prod.map f f '' (Function.diag '' (f ⁻¹' K)) ∪ Function.diag '' (K \ range f) := by
    ext p
    constructor
    · rintro ⟨x,hx,rfl⟩
      by_cases hr : x ∈ range f
      · obtain ⟨y,rfl⟩ := hr
        exact Or.inl ⟨_,⟨y,hx,rfl⟩,rfl⟩
      exact Or.inr ⟨x,⟨hx,hr⟩,rfl⟩
    · rintro (⟨_,⟨y,hy,rfl⟩,rfl⟩|⟨x,hx,rfl⟩)
      · exact ⟨f y,hy,rfl⟩
      · exact ⟨x,hx.1,rfl⟩
  rw [he]
  exact ((hf.prodMap hf).isClosedMap _ hc).union ((h K hk).image _).isClosed

private theorem ultrafilter [T1Space X] [T2Space Y] {f : Y → X}
    (hf : IsClosedEmbedding f) (g : ℕ → X) (hg : Function.Injective g)
    (hs : ∀ x, x ∈ range f ∨ x ∈ range g) (hd : ∀ y n, f y ≠ g n)
    (F : Ultrafilter ℕ)
    (ho : ∀ V, IsOpen (f ⁻¹' V) → g ⁻¹' V ∈ F → IsOpen V) : KCSquare X := by
  refine of_finite_outside hf fun K hk ↦ ?_
  suffices h : (g ⁻¹' K).Finite by
    refine (h.image g).subset fun x hx ↦ ?_
    obtain ⟨n,rfl⟩ := (hs x).resolve_left hx.2
    exact ⟨n,hx.1,rfl⟩
  by_contra h
  obtain ⟨B,hB,hbi,hbf⟩ := exists_infinite_subset_notMem h F
  let U (n : ℕ) := insert (g n) (g '' B)ᶜ
  have hopen (n) : IsOpen (U n) := by
    apply ho
    · have he : f ⁻¹' U n = univ := by
        refine eq_univ_of_forall fun y ↦ Or.inr ?_
        rintro ⟨m,_,he⟩
        exact hd y m he.symm
      rw [he]
      exact isOpen_univ
    · refine mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr hbf) fun i hi ↦ Or.inr ?_
      rintro ⟨j,hj,he⟩
      exact hi (hg he ▸ hj)
  obtain ⟨s,hs⟩ := hk.elim_finite_subcover U hopen (by
    intro x _
    by_cases hx : x ∈ g '' B
    · obtain ⟨n,_,rfl⟩ := hx
      exact mem_iUnion.mpr ⟨n,Or.inl rfl⟩
    exact mem_iUnion.mpr ⟨0,Or.inr hx⟩)
  refine hbi (s.finite_toSet.subset fun i hi ↦ ?_)
  obtain ⟨n,hn,he⟩ := mem_iUnion₂.mp (hs (hB hi))
  exact hg (he.resolve_right (fun h ↦ h ⟨i,hi,rfl⟩)) ▸ hn

open UltrafilterCap in
/-- An ultrafilter attachment along any subset of a Hausdorff space has KC square. -/
theorem cap [T2Space Y] (K : Set Y) : KCSquare (UltrafilterCap K) := by
  refine ultrafilter isClosedEmbedding_basePt natPt Sum.inl_injective ?_
    (fun y n h ↦ by cases h) (hyperfilter ℕ) fun _ ↦ isOpen_of_large
  rintro (n|y)
  · exact Or.inr ⟨n,rfl⟩
  · exact Or.inl ⟨y,rfl⟩

open UltrafilterCap

/-- The fan with one point as the second summand has KC square. -/
theorem fan_point : KCSquare fanPoint := cap _

/-- The fan with a power of the discrete naturals as second summand has KC square. -/
theorem fan_power : KCSquare fanPower := cap _

open UltrafilterClosedExtension in
/-- The ultrafilter extension of Rudin's Dowker space has KC square. -/
theorem rudin : KCSquare UltrafilterRudinDowker := by
  have := UltrafilterRudinDowker.t1Space
  refine ultrafilter isClosedEmbedding_inl inr inr_injective ?_ (fun y n h ↦ by cases h)
    (hyperfilter ℕ) (fun _ h₁ h₂ ↦ UltrafilterClosedExtension.isOpen_iff.mpr (Or.inr ⟨h₁,h₂⟩))
  rintro (y|n)
  · exact Or.inl ⟨y,rfl⟩
  · exact Or.inr ⟨n,rfl⟩

open HartModifiedCocountable in
/-- Only finitely many points of a compact set lie outside the closed sequence. -/
theorem hart : KCSquare HartModifiedCocountable := by
  let : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have hi : Function.Injective right := Sum.inr_injective
  have hr : IsClosedEmbedding right := by
    apply IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    refine ⟨continuous_right,hi,fun S hs ↦ isOpen_compl_iff.mp fun _ ↦ ?_⟩
    rw [compl_compl,preimage_compl,preimage_image_eq _ hi]
    exact ⟨(countable_range right).mono (image_subset_range _ _),hs.isOpen_compl⟩
  apply of_finite_outside hr
  intro K hk
  have hc := AnticompactSpace.finite_of_isCompact _ (hk.image continuous_collapse)
  refine (hc.subset (Set.image_mono (sdiff_subset (s := K) (t := range right)))).of_finite_image ?_
  · rintro (x|x) hx (y|y) hy he
    · exact congrArg left (Option.some.inj (CocountableTopology.of.injective he))
    · exact (hy.2 ⟨y,rfl⟩).elim
    · exact (hx.2 ⟨x,rfl⟩).elim
    · exact (hx.2 ⟨x,rfl⟩).elim

end KCSquareAttachments

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.NormalityObstructions
section _Consolidated_003

/-!
# Failures of normality for the repeated levels

The ultrafilter trace reflects normality back to the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Replacing isolated points by countably many copies reflects normality. -/
theorem IsolatedLevels.normalSpace_of_repeated {X : Type*} [TopologicalSpace X]
    (D : Set X) (hd : ∀ x ∈ D, IsOpen ({x} : Set X)) [NormalSpace (Space D)] :
    NormalSpace X := by
  constructor
  intro A B ha hb h
  obtain ⟨U,V,hu,hv,hau,hbv,huv⟩ := normal_separation (ha.preimage (continuous_proj D))
    (hb.preimage (continuous_proj D)) (h.preimage _)
  refine ⟨trace D U,trace D V,isOpen_trace D hd hu,isOpen_trace D hd hv,?_,?_,?_⟩
  · rw [← trace_preimage D A]
    exact trace_mono D hau
  · rw [← trace_preimage D B]
    exact trace_mono D hbv
  have hm : trace D U ⊆ trace D Vᶜ := trace_mono D fun _ hz ↦ disjoint_left.mp huv hz
  rw [trace_compl] at hm
  exact disjoint_left.mpr fun _ hx ↦ hm hx

/-- The repeated Solomon levels are not normal. -/
theorem SolomonVariant.not_normalSpace : ¬NormalSpace SolomonVariant.Space := by
  intro h
  exact SolomonScattered.not_normalSpace
    (IsolatedLevels.normalSpace_of_repeated SolomonVariant.reservoir
      fun _ hx ↦ SolomonVariant.isOpen_singleton_of_mem hx)

/-- The double contains the repeated levels as a closed subspace. -/
theorem SolomonVariantDouble.not_normalSpace : ¬NormalSpace SolomonVariantDouble.Space := by
  intro h
  exact SolomonVariant.not_normalSpace
    (DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement).normalSpace

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ProductIndiscreteCollectionwise
section _Consolidated_004

/-!
# Products with an indiscrete factor are collectionwise Hausdorff

If `Y` is indiscrete with at least two points, then `X × Y` has no nonempty closed discrete set:
a point `(x, y)` is inseparable from `(x, y')` for `y' ≠ y`, so every closed set containing one
contains the other, and an open set about one contains the other. Collectionwise Hausdorffness
therefore holds vacuously.

## Main statements

* `TopologyByExample.eq_empty_of_isClosed_of_isDiscrete_prod_indiscrete`: a closed discrete subset
  of `X × Y` is empty when `Y` is indiscrete with two distinct points.
* `TopologyByExample.collectionwiseHausdorffSpace_prod_of_indiscreteTopology`: such a product is
  collectionwise Hausdorff.

## Tags

collectionwise Hausdorff, product, indiscrete

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `Y` is indiscrete and not a subsingleton, a closed discrete subset of `X × Y` is empty. -/
theorem eq_empty_of_isClosed_of_isDiscrete_prod_indiscrete [IndiscreteTopology Y]
    (hY : ¬Subsingleton Y) {D : Set (X × Y)} (hc : IsClosed D) (hd : IsDiscrete D) : D = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun p hp ↦ ?_
  obtain ⟨y', hy'⟩ : ∃ y', y' ≠ p.2 := by
    by_contra h
    push Not at h
    exact hY ⟨fun a b ↦ (h a).trans (h b).symm⟩
  have hin : Inseparable p (p.1, y') :=
    Inseparable.prod (Inseparable.refl _) (indiscrete_iff_forall_inseparable.1 ‹_› _ _)
  obtain ⟨u, hu, hus⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hd p hp
  have h1 : (p.1, y') ∈ D := (hin.mem_closed_iff hc).1 hp
  have hpu : p ∈ u := ((Set.ext_iff.1 hus p).2 rfl).1
  have h2 : (p.1, y') ∈ u := (hin.mem_open_iff hu).1 hpu
  have : (p.1, y') ∈ ({p} : Set (X × Y)) := hus ▸ ⟨h2, h1⟩
  exact hy' (congrArg Prod.snd this)

/-- A product with an indiscrete factor that has at least two points is collectionwise
Hausdorff. -/
theorem collectionwiseHausdorffSpace_prod_of_indiscreteTopology [IndiscreteTopology Y]
    (hY : ¬Subsingleton Y) : CollectionwiseHausdorffSpace (X × Y) :=
  ⟨fun D hc hd ↦ by
    have hD := eq_empty_of_isClosed_of_isDiscrete_prod_indiscrete hY hc hd
    have : IsEmpty D := ⟨fun i ↦ by simpa [hD] using i.property⟩
    exact ⟨fun i ↦ isEmptyElim i, fun i ↦ isEmptyElim i, fun i ↦ isEmptyElim i,
      fun i ↦ isEmptyElim i⟩⟩

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.RealPowerNotCompletelyNormal
section _Consolidated_005

/-!
# The power `ℝ^𝔠` is not completely normal

The product `ℝ^I` of continuum many copies of the real line (indexed by the unit interval `I`) is
a topological vector space, so it is contractible, hence simply connected, and its addition makes
it a topological group. It contains the power `ℕ^I` as a subspace, which is not normal by Stone's
theorem; since complete normality passes to subspaces and implies normality, `ℝ^I` is not
completely normal.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Topology unitInterval

namespace TopologyByExample

/-- The power `ℝ^I` is not completely normal: it contains the non-normal power `ℕ^I`. -/
theorem not_completelyNormalSpace_realPower : ¬ CompletelyNormalSpace (I → ℝ) := by
  intro h
  have he : IsEmbedding (fun (x : NaturalsContinuumPower) (i : I) ↦ (x i : ℝ)) :=
    IsEmbedding.piMap fun _ ↦ Nat.isClosedEmbedding_coe_real.isEmbedding
  have : CompletelyNormalSpace NaturalsContinuumPower := he.isInducing.completelyNormalSpace
  exact NaturalsContinuumPower.not_normalSpace inferInstance

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.SeparationMore
section _Consolidated_006

/-!
# Further separation and compactness conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Separate points in different components by a clopen set. -/
class ConnectedQuasicomponents (X : Type*) [TopologicalSpace X] : Prop where
  /-- A clopen separator. -/
  out : ∀ ⦃x y : X⦄, y ∉ connectedComponent x → ∃ s : Set X, IsClopen s ∧ x ∈ s ∧ y ∉ s

namespace ConnectedQuasicomponents

/-- Pull back the clopen separator. -/
theorem of_homeomorph (e : X ≃ₜ Y) [ConnectedQuasicomponents Y] :
    ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  have hn : e y ∉ connectedComponent (e x) := fun h ↦ hy (by
    simpa using e.symm.continuous.image_connectedComponent_subset (e x) (mem_image_of_mem _ h))
  obtain ⟨s, hs, hx, hys⟩ := out hn
  exact ⟨_, hs.preimage e.continuous, hx, hys⟩

/-- Invariance of connected quasicomponents. -/
theorem invariant (e : X ≃ₜ Y) : ConnectedQuasicomponents X ↔ ConnectedQuasicomponents Y :=
  ⟨fun _ ↦ of_homeomorph e.symm, fun _ ↦ of_homeomorph e⟩

/-- A component that is open is itself a clopen separator. -/
theorem of_open (h : ∀ x : X, IsOpen (connectedComponent x)) : ConnectedQuasicomponents X :=
  ⟨fun {x _} hy ↦ ⟨_, ⟨isClosed_connectedComponent, h x⟩, mem_connectedComponent, hy⟩⟩

/-- Components of compact Hausdorff spaces are intersections of clopens. -/
theorem of_compact [CompactSpace X] [T2Space X] : ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  rw [connectedComponent_eq_iInter_isClopen, mem_iInter, not_forall] at hy
  obtain ⟨s, hs⟩ := hy
  exact ⟨s, s.property.1, s.property.2, hs⟩

/-- In a totally separated space any two distinct points have a clopen separator. -/
theorem of_totallySeparated [TotallySeparatedSpace X] : ConnectedQuasicomponents X :=
  ⟨fun {_ _} hy ↦ totallySeparatedSpace_iff_exists_isClopen.mp ‹_›
    (fun h ↦ hy (h ▸ mem_connectedComponent))⟩

/-- When all components are singletons, the condition gives total separation. -/
theorem totallySeparated [ConnectedQuasicomponents X] [TotallyDisconnectedSpace X] :
    TotallySeparatedSpace X := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hn
  exact out (by rw [connectedComponent_eq_singleton]; exact hn.symm)

end ConnectedQuasicomponents

/-- Separate countable closed sets from disjoint closed sets. -/
class PseudonormalSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The first closed set is countable. -/
  out : ∀ ⦃s t : Set X⦄, s.Countable → IsClosed s → IsClosed t → Disjoint s t → SeparatedNhds s t

namespace PseudonormalSpace

/-- A closed embedding preserves the two closed sets and reflects their separation. -/
theorem of_isClosedEmbedding {f : X → Y} (hf : IsClosedEmbedding f) [PseudonormalSpace Y] :
    PseudonormalSpace X := by
  constructor
  intro s t hc hs ht hd
  have h := out (hc.image f) (hf.isClosedMap _ hs) (hf.isClosedMap _ ht)
    (disjoint_image_of_injective hf.injective hd)
  simpa only [preimage_image_eq _ hf.injective] using h.preimage hf.continuous

/-- Homeomorphism invariance of pseudonormality. -/
theorem invariant (e : X ≃ₜ Y) : PseudonormalSpace X ↔ PseudonormalSpace Y :=
  ⟨fun _ ↦ of_isClosedEmbedding e.symm.isClosedEmbedding,
    fun _ ↦ of_isClosedEmbedding e.isClosedEmbedding⟩

/-- Normality drops the countability restriction. -/
theorem of_normal [NormalSpace X] : PseudonormalSpace X :=
  ⟨fun {_ _} _ ↦ NormalSpace.normal _ _⟩

/-- Countable pseudonormal spaces are normal. -/
theorem normal [PseudonormalSpace X] [Countable X] : NormalSpace X :=
  ⟨fun s _ ↦ out (to_countable s)⟩

/-- Closed singletons permit separation of a point and a closed set. -/
theorem regular [PseudonormalSpace X] [T1Space X] : RegularSpace X := by
  constructor
  intro s x hs hx
  rw [← nhdsSet_singleton, ← separatedNhds_iff_disjoint]
  exact (out (countable_singleton x) isClosed_singleton hs (disjoint_singleton_left.mpr hx)).symm

end PseudonormalSpace

/-- Normal Hausdorff spaces that are not countably paracompact. -/
def DowkerSpace (X : Type*) [TopologicalSpace X] : Prop :=
  (NormalSpace X ∧ T2Space X) ∧ ¬ CountablyParacompactSpace X

namespace DowkerSpace

/-- Homeomorphism invariance of the Dowker property. -/
theorem invariant (e : X ≃ₜ Y) : DowkerSpace X ↔ DowkerSpace Y :=
  and_congr (and_congr (Homeomorph.normalSpace_iff e) (Homeomorph.t2Space_iff e))
    (not_congr (Homeomorph.countablyParacompactSpace_iff e))

/-- Dowker spaces are normal Hausdorff. -/
theorem normal (h : DowkerSpace X) : NormalSpace X ∧ T2Space X := h.1

/-- Dowker spaces fail countable paracompactness. -/
theorem not_countablyParacompact (h : DowkerSpace X) : ¬CountablyParacompactSpace X := h.2

/-- The two conditions defining the Dowker property. -/
theorem of_normal (h : NormalSpace X ∧ T2Space X) (hn : ¬CountablyParacompactSpace X) :
    DowkerSpace X := ⟨h, hn⟩

end DowkerSpace

/-- A regular open neighbourhood of each point can omit any specified other point. -/
class SemiHausdorffSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Separation by a regular open set. -/
  out : ∀ ⦃x y : X⦄, x ≠ y → ∃ U : Set X, IsRegularOpen U ∧ x ∈ U ∧ y ∉ U

namespace SemiHausdorffSpace

/-- Transport regular open sets along a homeomorphism. -/
theorem of_homeomorph (e : X ≃ₜ Y) [SemiHausdorffSpace Y] : SemiHausdorffSpace X := by
  constructor
  intro x y hn
  obtain ⟨U, hu, hx, hy⟩ := out (e.injective.ne hn)
  refine ⟨e ⁻¹' U, ?_, hx, hy⟩
  rw [isRegularOpen_iff, ← e.preimage_closure, ← e.preimage_interior, isRegularOpen_iff.mp hu]

/-- Invariance of semi-Hausdorff separation. -/
theorem invariant (e : X ≃ₜ Y) : SemiHausdorffSpace X ↔ SemiHausdorffSpace Y :=
  ⟨fun _ ↦ of_homeomorph e.symm, fun _ ↦ of_homeomorph e⟩

/-- A regular open separator is open. -/
theorem t1 [SemiHausdorffSpace X] : T1Space X := by
  apply t1Space_iff_exists_open.mpr
  intro x y hn
  obtain ⟨U, hu, hx, hy⟩ := out hn
  exact ⟨U, hu.isOpen, hx, hy⟩

/-- Regularise one of two disjoint open neighbourhoods. -/
theorem of_t2 [T2Space X] : SemiHausdorffSpace X := by
  constructor
  intro x y hn
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hn
  refine ⟨_, isRegularOpen_interior_closure U, interior_maximal subset_closure hu hx, ?_⟩
  intro h
  obtain ⟨z, hzv, hzu⟩ := mem_closure_iff.mp (interior_subset h) V hv hy
  exact disjoint_left.mp hd hzu hzv

/-- Use the regular open basis inside the complement of a singleton. -/
theorem of_semiregular [T1Space X] [SemiregularSpace X] : SemiHausdorffSpace X := by
  constructor
  intro x y hn
  obtain ⟨U, hu, hx, hs⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open
    (show x ∈ ({y}ᶜ : Set X) from hn) isOpen_compl_singleton
  exact ⟨U, hu, hx, fun hy ↦ hs hy rfl⟩

/-- Neighbourhood closures at one point may force regular opens to contain another. -/
theorem obstruction {x y : X} (h : ∀ U ∈ 𝓝 x, closure U ∈ 𝓝 y) (hne : x ≠ y) :
    ¬ SemiHausdorffSpace X := by
  intro _
  obtain ⟨U, hu, hx, hy⟩ := out hne
  exact hy (mem_of_isRegularOpen_of_closure_mem_nhds h hu hx)

/-- Dense neighbourhoods force membership in all regular open neighbourhoods. -/
theorem of_dense_nhds {x y : X} (hne : x ≠ y) (h : ∀ U ∈ 𝓝 x, Dense U) :
    ¬ SemiHausdorffSpace X :=
  obstruction (fun U hu ↦ by rw [(h U hu).closure_eq]; exact univ_mem) hne

/-- A nontrivial hyperconnected space fails semi-Hausdorff separation. -/
theorem not_hyperconnected [SemiHausdorffSpace X] (hn : ¬Subsingleton X) :
    ¬ PreirreducibleSpace X := by
  intro h
  have := not_subsingleton_iff_nontrivial.mp hn
  obtain ⟨x, y, hne⟩ := exists_pair_ne X
  apply of_dense_nhds hne _ ‹_›
  intro U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  exact (ho.dense ⟨x, hx⟩).mono hv

end SemiHausdorffSpace

/-- Every closed set is a countable intersection of open sets. -/
class GDeltaSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Closed sets are Gδ. -/
  out : ∀ ⦃s : Set X⦄, IsClosed s → IsGδ s

namespace GDeltaSpace

/-- Pull back a closed set in the ambient space. -/
theorem of_isInducing {f : X → Y} (hf : IsInducing f) [GDeltaSpace Y] : GDeltaSpace X := by
  constructor
  intro s hs
  obtain ⟨t, ht, rfl⟩ := hf.isClosed_iff.mp hs
  exact (out ht).preimage hf.continuous

/-- Invariance of the Gδ condition. -/
theorem invariant (e : X ≃ₜ Y) : GDeltaSpace X ↔ GDeltaSpace Y :=
  ⟨fun _ ↦ of_isInducing e.symm.isInducing, fun _ ↦ of_isInducing e.isInducing⟩

/-- Perfect normality includes the Gδ condition. -/
theorem of_perfectlyNormal [PerfectlyNormalSpace X] : GDeltaSpace X :=
  ⟨fun {_} h ↦ h.isGδ⟩

/-- Normality and the Gδ condition give perfect normality. -/
theorem perfectlyNormal [GDeltaSpace X] [NormalSpace X] : PerfectlyNormalSpace X :=
  ⟨out⟩

/-- Closed singletons are Gδ. -/
theorem points [GDeltaSpace X] [T1Space X] (x : X) : IsGδ ({x} : Set X) :=
  out isClosed_singleton

/-- A closed Gδ is stable under specialization in both directions. -/
theorem r0 [GDeltaSpace X] : R0Space X := by
  refine ⟨⟨fun x y h ↦ specializes_iff_mem_closure.mpr ?_⟩⟩
  obtain ⟨U, hu, he⟩ := isGδ_iff_eq_iInter_nat.mp (out (isClosed_closure (s := {y})))
  have hy : y ∈ ⋂ n, U n := he ▸ subset_closure (mem_singleton y)
  rw [he]
  exact mem_iInter.mpr fun n ↦ specializes_iff_forall_open.mp h _ (hu n) (mem_iInter.mp hy n)

/-- In a countable R₀ space, open sets are countable unions of point closures. -/
theorem of_countable [Countable X] [R0Space X] : GDeltaSpace X := by
  constructor
  intro s hs
  have he : s = ⋂ x : (sᶜ : Set X), (closure ({x.val} : Set X))ᶜ := by
    ext y
    rw [mem_iInter]
    refine ⟨fun hy x hm ↦ x.property ?_, fun h ↦ by_contra fun hn ↦
      h ⟨y, hn⟩ (subset_closure (mem_singleton y))⟩
    exact closure_minimal (singleton_subset_iff.mpr hy) hs
      (specializes_iff_mem_closure.mp (specializes_iff_mem_closure.mpr hm).symm)
  rw [he]
  exact IsGδ.iInter fun _ ↦ isClosed_closure.isOpen_compl.isGδ

/-- Open subspaces of a Lindelöf Gδ space are countable unions of closed subspaces. -/
theorem hereditarilyLindelof [GDeltaSpace X] [LindelofSpace X] :
    HereditarilyLindelofSpace X := by
  apply HereditarilyLindelofSpace.of_forall_isOpen
  intro s hs
  obtain ⟨U, hu, he⟩ := isGδ_iff_eq_iInter_nat.mp (out hs.isClosed_compl)
  rw [← compl_compl s, he, compl_iInter]
  exact isLindelof_iUnion fun n ↦ (hu n).isClosed_compl.isLindelof

end GDeltaSpace

namespace Spectral

/-- Transport the spectral property along a homeomorphism. -/
theorem of_homeomorph (e : X ≃ₜ Y) [SpectralSpace X] : SpectralSpace Y := by
  have := e.compactSpace
  exact e.symm.isOpenEmbedding.spectralSpace

/-- Homeomorphism invariance of spectral spaces. -/
theorem invariant (e : X ≃ₜ Y) : SpectralSpace X ↔ SpectralSpace Y :=
  ⟨fun _ ↦ of_homeomorph e, fun _ ↦ of_homeomorph e.symm⟩

/-- Spectral spaces are sober. -/
theorem sober [SpectralSpace X] : SoberSpace X := {}

/-- Spectral spaces are compact. -/
theorem compact [SpectralSpace X] : CompactSpace X := inferInstance

/-- The clopens in a Stone space give a compact open basis. -/
theorem of_stone (h : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    SpectralSpace X := by
  obtain ⟨_, _, _⟩ := h
  have : PrespectralSpace X := PrespectralSpace.of_isTopologicalBasis isTopologicalBasis_isClopen
    fun _ hu ↦ (show IsClopen _ from hu).isClosed.isCompact
  exact {}

end Spectral

/-- Two distinct origins belong to exactly the same regular open sets. -/
theorem WithOrigins.not_semiHausdorff {A I : Type*} [TopologicalSpace A] [T1Space A]
    {p : A} [(𝓝[≠] p).NeBot] [Nontrivial I] : ¬ SemiHausdorffSpace (WithOrigins A p I) := by
  obtain ⟨i, j, hn⟩ := exists_pair_ne I
  exact SemiHausdorffSpace.obstruction (closure_mem_nhds_origin i j) (origin_injective.ne hn)

/-- The line with distinct origins is not semi-Hausdorff. -/
theorem LineWithOrigins.not_semiHausdorff {I : Type*} [Nontrivial I] :
    ¬ SemiHausdorffSpace (LineWithOrigins I) := WithOrigins.not_semiHausdorff

/-- The doubled circle point has indistinguishable regular open neighbourhoods. -/
theorem CircleTwoOrigins.not_semiHausdorff : ¬ SemiHausdorffSpace CircleTwoOrigins :=
  WithOrigins.not_semiHausdorff

/-- The two endpoints are not distinguished by regular opens. -/
theorem Telophase.not_semiHausdorff : ¬ SemiHausdorffSpace Telophase :=
  SemiHausdorffSpace.obstruction (closure_mem_nhds_endpoint false true)
    (WithOrigins.origin_injective.ne (by decide))

/-- Every regular open containing the first endpoint contains the second. -/
theorem ModifiedTelophase.not_semiHausdorff : ¬ SemiHausdorffSpace ModifiedTelophase :=
  SemiHausdorffSpace.obstruction closure_mem_nhds_top (top_injective.ne (by decide))

/-- The two ordinal endpoints have the same regular open neighbourhoods. -/
theorem OmegaOnePlusOneDoubledEndpoint.not_semiHausdorff :
    ¬ SemiHausdorffSpace OmegaOnePlusOneDoubledEndpoint :=
  SemiHausdorffSpace.obstruction (closure_mem_nhds_top false true)
    (WithOrigins.origin_injective.ne (by decide))

/-- The two points over zero cannot be separated by regular opens. -/
theorem EverywhereDoubledLine.not_semiHausdorff : ¬ SemiHausdorffSpace EverywhereDoubledLine :=
  SemiHausdorffSpace.obstruction (closure_mem_nhds_pt 0) (by simp [pt_injective])

/-- Every regular open containing one infinity contains the other. -/
theorem ModifiedFort.not_semiHausdorff {A : Type*} [Infinite A] :
    ¬ SemiHausdorffSpace (ModifiedFort A) := by
  apply SemiHausdorffSpace.obstruction (x := infty false) (y := infty true) _ (by simp)
  intro U hu
  obtain ⟨_, hf⟩ := mem_nhds_infty_iff.mp hu
  have hinf : (some ⁻¹' U).Infinite := by simpa using hf.infinite_compl
  exact mem_nhds_infty_iff.mpr ⟨closure_mono (image_preimage_subset some U)
    (infty_mem_closure hinf true), hf.subset (compl_subset_compl.mpr
      (preimage_mono subset_closure))⟩

open scoped _root_.OnePoint

/-- Every neighbourhood of the added point in the rational compactification is dense. -/
theorem OpcRationals.not_semiHausdorff : ¬ SemiHausdorffSpace (OnePoint ℚ) :=
  SemiHausdorffSpace.of_dense_nhds (OnePoint.infty_ne_coe (0 : ℚ))
    (fun _ ↦ dense_of_mem_nhds_infty)

/-- The same dense-neighbourhood obstruction applies to the square. -/
theorem OpcRationalsSquare.not_semiHausdorff : ¬ SemiHausdorffSpace (OnePoint ℚ × OnePoint ℚ) :=
  SemiHausdorffSpace.of_dense_nhds (show ((∞ : OnePoint ℚ), (∞ : OnePoint ℚ)) ≠
    (((0 : ℚ) : OnePoint ℚ), ((0 : ℚ) : OnePoint ℚ)) by simp [Prod.ext_iff])
    (fun _ ↦ dense_of_mem_nhds_infty)

/-- A regular open containing infinity contains the base point of Arens–Fort space. -/
theorem OpcArensFort.not_semiHausdorff : ¬ SemiHausdorffSpace (OnePoint ArensFort) := by
  intro h
  obtain ⟨U, hu, hx, hy⟩ := h.out (OnePoint.infty_ne_coe ArensFort.basePoint)
  exact hy (basePoint_mem_of_isRegularOpen hu hx)

/-- All neighbourhoods of the extra point are dense. -/
theorem RealsCocountablePoint.not_semiHausdorff : ¬ SemiHausdorffSpace RealsCocountablePoint :=
  SemiHausdorffSpace.of_dense_nhds (ofReal_ne_infty 0).symm (fun _ ↦ dense_of_mem_nhds_infty)

/-- Every set in the strong ultrafilter topology is Gδ. -/
theorem StrongUltrafilter.gdeltaSpace : GDeltaSpace StrongUltrafilter := by
  have := totallySeparatedSpace
  constructor
  intro s _
  have ho : IsOpen (s ∪ range nat) := isOpen_iff.mpr fun F _ ↦
    mem_of_superset univ_mem fun n _ ↦ Or.inr (mem_range_self n)
  have hc : (range nat \ s).Countable := (countable_range _).mono sdiff_subset
  have he : s = (s ∪ range nat) ∩ (range nat \ s)ᶜ := by grind
  rw [he]
  exact ho.isGδ.inter hc.isGδ_compl

/-- If the second factor is countable, the vertical edge gives the countable closed set. -/
theorem not_pseudonormal_deleted_product [T1Space X] [T1Space Y] [Countable Y]
    {p : X} {q : Y} (hp : ∀ N : ℕ → Set X, (∀ n, N n ∈ 𝓝 p) → ∃ x, x ≠ p ∧ ∀ n, x ∈ N n)
    {y : ℕ → Y} (hyq : ∀ n, y n ≠ q) (hy : Tendsto y atTop (𝓝 q)) :
    ¬ PseudonormalSpace ({(p, q)}ᶜ : Set (X × Y)) := by
  intro h
  let D : Set (X × Y) := {(p, q)}ᶜ
  let f (n : ℕ) : X → D := fun x ↦ ⟨(x, y n), fun he ↦ hyq n (congrArg Prod.snd he)⟩
  have hf (n : ℕ) : Continuous (f n) := (continuous_id.prodMk continuous_const).subtype_mk _
  let A := {z : D | z.val.1 = p}
  let B := {z : D | z.val.2 = q}
  have ha : IsClosed A := isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  have hb : IsClosed B := isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  have hd : Disjoint A B := disjoint_left.mpr fun z h₁ h₂ ↦ z.property (Prod.ext h₁ h₂)
  have hc : A.Countable := by
    refine Set.Countable.mono ?_ (((countable_singleton p).prod (countable_univ (α := Y))).preimage
      (Subtype.val_injective (p := (· ∈ D))))
    exact fun _ hz ↦ ⟨hz, trivial⟩
  obtain ⟨U, V, hu, hv, hau, hbv, huv⟩ := h.out hc ha hb hd
  obtain ⟨x, hx, hxU⟩ := hp (fun n ↦ f n ⁻¹' U) fun n ↦
    (hu.preimage (hf n)).mem_nhds (hau (show f n p ∈ A from rfl))
  let g : Y → D := fun z ↦ ⟨(x, z), fun he ↦ hx (congrArg Prod.fst he)⟩
  have hg : Continuous g := (continuous_const.prodMk continuous_id).subtype_mk _
  obtain ⟨n, hn⟩ := (hy.eventually ((hv.preimage hg).mem_nhds
    (hbv (show g q ∈ B from rfl)))).exists
  exact disjoint_left.mp huv (hxU n) hn

/-- The right edge is countable and cannot be separated from the top edge. -/
theorem DeletedTychonoffPlank.not_pseudonormal : ¬ PseudonormalSpace DeletedTychonoffPlank :=
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  not_pseudonormal_deleted_product OmegaOnePlusOne.exists_ne_infty_forall_mem
    (fun n ↦ OnePoint.coe_ne_infty n) TychonoffPlank.tendsto_coe_nat_infty

/-- A closed copy of the deleted plank lies on each floor of the corkscrew. -/
theorem TychonoffCorkscrew.not_pseudonormal : ¬ PseudonormalSpace Space :=
  fun _ ↦ DeletedTychonoffPlank.not_pseudonormal
    (PseudonormalSpace.of_isClosedEmbedding (closedEmbedding_chart 0))

/-- The same deleted-product argument applies to the Thomas plank. -/
theorem ThomasPlank.not_pseudonormal : ¬ PseudonormalSpace ThomasPlank :=
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  not_pseudonormal_deleted_product FortSpaces.exists_ne_infty_forall_mem
    (fun n ↦ OnePoint.coe_ne_infty n) TychonoffPlank.tendsto_coe_nat_infty

/-- The rational part of the antidiagonal cannot be separated from the irrational part. -/
theorem SorgenfreyLine.not_pseudonormal_prod :
    ¬ PseudonormalSpace (SorgenfreyLine × SorgenfreyLine) := by
  intro h
  apply not_separatedNhds_rat_irrational_antidiag
  refine h.out ?_ (isClosed_of_subset_antidiagonal (c := 0) fun _ hx ↦ hx.1)
    (isClosed_of_subset_antidiagonal (c := 0) fun _ hx ↦ hx.1) ?_
  · refine Set.Countable.mono ?_
      (countable_range (fun r : ℚ ↦ ((r : SorgenfreyLine), -(r : SorgenfreyLine))))
    rintro ⟨x, y⟩ ⟨he, q, hq⟩
    exact ⟨q, Prod.ext hq (by simpa [show (q : SorgenfreyLine) = x from hq] using
      (eq_neg_of_add_eq_zero_right he).symm)⟩
  · apply disjoint_left.mpr
    rintro ⟨x, y⟩ ⟨_, q, hq⟩ ⟨_, hi⟩
    exact hi.ne_rat q (by rw [← hq]; simp)

namespace Niemytzki

/-- Each subset of the closed discrete axis is closed. -/
theorem closed_of_subset_axis {s : Set Niemytzki} (hs : s ⊆ axis) : IsClosed s := by
  have he : s ⊆ range (Subtype.val : axis → Niemytzki) := by simpa using hs
  rw [← image_preimage_eq_of_subset he]
  exact isClosed_axis.isClosedMap_subtypeVal _ (isClosed_discrete _)

/-- The horizontal sections of disjoint separating open sets would make the rationals Gδ. -/
theorem not_pseudonormal : ¬ PseudonormalSpace Niemytzki := by
  intro h
  let A := range fun q : ℚ ↦ axisPt q
  have ha : A ⊆ axis := by
    rintro _ ⟨q, rfl⟩
    exact show (axisPt q).toPlane.2 = 0 by simp
  obtain ⟨U, V, hu, hv, hau, hbv, hd⟩ := h.out (countable_range _)
    (closed_of_subset_axis ha) (closed_of_subset_axis (sdiff_subset (s := axis) (t := A)))
    disjoint_sdiff_right
  let f (n : ℕ) (x : ℝ) := ofPlane (x, 1 / ((n : ℝ) + 1))
  have hf (n : ℕ) : Continuous (f n) := by
    apply continuous_iff_continuousAt.mpr
    intro x
    have hc : Continuous (fun a : ℝ ↦ (a, 1 / ((n : ℝ) + 1))) := by fun_prop
    exact (continuousAt_ofPlane (q := (x, 1 / ((n : ℝ) + 1))) (by dsimp; positivity)).comp
      (f := fun a : ℝ ↦ (a, 1 / ((n : ℝ) + 1))) hc.continuousAt
  have ht (x : ℝ) : Tendsto (fun n ↦ f n x) atTop (𝓝 (axisPt x)) :=
    ((continuous_ofPlane_vertical x).tendsto 0).comp tendsto_one_div_add_atTop_nhds_zero_nat
  let W := ⋂ n, ⋃ m ≥ n, f m ⁻¹' U
  have hw : IsGδ W := IsGδ.iInter fun n ↦
    (isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ hu.preimage (hf m)).isGδ
  have hwd : Dense W := by
    apply (Rat.denseRange_cast (𝕜 := ℝ)).mono
    rintro _ ⟨q, rfl⟩
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨m, hm, hmu⟩ := ((eventually_ge_atTop n).and
      ((ht q).eventually (hu.mem_nhds (hau (mem_range_self q))))).exists
    exact mem_iUnion₂.mpr ⟨m, hm, hmu⟩
  obtain ⟨x, hx, hi⟩ := (hwd.inter_of_Gδ hw IsGδ.setOfPred_irrational dense_irrational).nonempty
  have hxv : axisPt x ∈ V := by
    apply hbv
    refine ⟨show (axisPt x).toPlane.2 = 0 by simp, ?_⟩
    rintro ⟨q, hq⟩
    exact hi.ne_rat q (by simpa using congrArg (fun p ↦ (toPlane p).1) hq.symm)
  obtain ⟨n, hn⟩ := eventually_atTop.1 ((ht x).eventually (hv.mem_nhds hxv))
  obtain ⟨m, hm, hmu⟩ := mem_iUnion₂.mp (mem_iInter.mp hx n)
  exact disjoint_left.mp hd hmu (hn m hm)

end Niemytzki

/-- Each nonempty closed set contains an interval of uncountably many points. -/
theorem InterlockingInterval.pseudonormal : PseudonormalSpace InterlockingInterval := by
  constructor
  intro s t hc hs _ _
  have he : s = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨n, hn, hxn⟩ := exists_mem_S x
    have hi : Ioo (n : ℝ) (n + 1) ⊆ toReal '' s := by
      rintro r ⟨h₁, h₂⟩
      let y := mk r n h₁ h₂
      refine ⟨y, ?_, rfl⟩
      have hxy : x ⤳ y := specializes_of_forall_mem fun m hm hy ↦ by
        obtain rfl := (mem_S_iff_eq (x := y) hn hm h₁ h₂).mp hy
        exact hxn
      exact closure_minimal (singleton_subset_iff.mpr hx) hs (specializes_iff_mem_closure.mp hxy)
    exact (Cardinal.Real.Ioo_countable_iff.mp (Set.Countable.mono hi (hc.image toReal))).not_gt
      (lt_add_one _)
  subst s
  exact ⟨∅, univ, isOpen_empty, isOpen_univ, subset_rfl, subset_univ _, by simp⟩

/-- Distinct doubletons over the first coordinate are countable disjoint closed sets. -/
theorem CocountableTopology.double_not_pseudonormal {A : Type*} [Uncountable A] :
    ¬ PseudonormalSpace (CocountableTopology A × WithTopology Bool ⊤) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne A
  let f := of (X := A)
  let y := WithTopology.toTopology (⊤ : TopologicalSpace Bool) true
  have hc : ({f a} ×ˢ (univ : Set (WithTopology Bool ⊤))).Countable :=
    (countable_singleton _).prod countable_univ
  have hd : Disjoint ({f a} ×ˢ (univ : Set (WithTopology Bool ⊤))) ({f b} ×ˢ univ) :=
    disjoint_left.mpr fun z hz hz' ↦ hab
      (f.injective ((show z.1 = f a from hz.1).symm.trans hz'.1))
  obtain ⟨U, V, hu, hv, h₁, h₂, hdis⟩ := h.out hc (isClosed_singleton.prod isClosed_univ)
    (isClosed_singleton.prod isClosed_univ) hd
  have ne := nonempty_inter (hu.preimage (continuous_id.prodMk (continuous_const (y := y))))
    (hv.preimage (continuous_id.prodMk (continuous_const (y := y))))
    ⟨f a, h₁ ⟨rfl, trivial⟩⟩ ⟨f b, h₂ ⟨rfl, trivial⟩⟩
  obtain ⟨x, hx, hx'⟩ := ne
  exact disjoint_left.mp hdis hx hx'

/-- In the right order topology of a dense chain no nonempty proper open is compact. -/
theorem RightOrderTopologies.not_spectral {A : Type*} [LinearOrder A] [Nontrivial A]
    [DenselyOrdered A] : ¬ SpectralSpace (WithUpper A) := by
  intro h
  have : DenselyOrdered (WithUpper A) := ‹DenselyOrdered A›
  have : Nontrivial (WithUpper A) := ‹Nontrivial A›
  obtain ⟨a, b, hab⟩ := exists_pair_lt (WithUpper A)
  obtain ⟨U, ⟨ho, hc⟩, hb, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show b ∈ Ioi a from hab) isOpen_Ioi
  obtain ⟨x, hx, hm⟩ := hc.exists_isMinOn ⟨b, hb⟩ continuousOn_id
  have hn : U ≠ univ := fun he ↦ (lt_irrefl a) (hs (he.symm ▸ mem_univ a))
  obtain ⟨y, hy, he⟩ := (IsUpper.isOpen_iff_of_isUpperSet
    (IsUpper.isUpperSet_of_isOpen ho) hn).mp ho x hx (fun _ h ↦ hm h)
  obtain ⟨z, hz, hz'⟩ := exists_between hy
  exact (show (Ioo y x).Nonempty from ⟨z, hz, hz'⟩).ne_empty he

/-- A compact open neighbourhood of zero missing the right endpoint would have
a positive greatest coordinate, contradicting ordinary openness. -/
theorem OverlappingInterval.not_spectral : ¬ SpectralSpace OverlappingInterval := by
  intro h
  obtain ⟨U, ⟨ho, hc⟩, hz, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show zero ∈ {x | toReal x < 1} from (zero_lt_one : (0 : ℝ) < 1)) (isOpen_lt zero_lt_one)
  have bigger : ∀ x ∈ U, ∃ y ∈ U, toReal x < toReal y := by
    intro x hx
    have hxo := (ho.preimage continuous_ofIcc).mem_nhds
      (show toIcc x ∈ toIcc.symm ⁻¹' U by simpa)
    have hlt : toIcc x < ⟨1, by norm_num⟩ := show toReal x < 1 from hs hx
    obtain ⟨b, hb, hsub⟩ := exists_Ico_subset_of_mem_nhds hxo ⟨_, hlt⟩
    obtain ⟨z, hz, hzb⟩ := exists_between hb
    exact ⟨toIcc.symm z, hsub ⟨hz.le, hzb⟩, by
      change toIcc x < toIcc (toIcc.symm z)
      simpa using hz⟩
  let A := {x ∈ U | 0 < toReal x}
  obtain ⟨p, hp, hp0⟩ := bigger zero hz
  have : Nonempty A := ⟨⟨p, hp, hp0⟩⟩
  let V (a : A) := {x | toReal x < toReal a}
  have hv : U ⊆ ⋃ a, V a := by
    intro x hx
    by_cases ht : 0 < toReal x
    · obtain ⟨y, hy, hxy⟩ := bigger x hx
      exact mem_iUnion.mpr ⟨⟨y, hy, ht.trans hxy⟩, hxy⟩
    · exact mem_iUnion.mpr ⟨⟨p, hp, hp0⟩, (le_of_not_gt ht).trans_lt hp0⟩
  obtain ⟨a, ha⟩ := hc.elim_directed_cover V (fun a ↦ isOpen_lt a.property.2) hv (by
    intro a b
    rcases le_total (toReal a) (toReal b) with hab | hba
    · exact ⟨b, fun _ h ↦ lt_of_lt_of_le h hab, subset_rfl⟩
    · exact ⟨a, subset_rfl, fun _ h ↦ lt_of_lt_of_le h hba⟩)
  exact (lt_irrefl (toReal a)) (ha a.property.1)

namespace DeletedRadius

open DeletedDiscPlane

/-- A deleted-radius neighbourhood consists of an ordinary open set and its centre. -/
theorem gdeltaSpace : GDeltaSpace DeletedRadius := by
  have := hereditarilyLindelofSpace
  constructor
  intro s hs
  let B (p : DeletedRadius) (r : ℝ) : Set DeletedRadius :=
    DeletedDiscPlane.ofPlane '' nbhd (Ioi (0 : ℝ)) (toPlane p) r
  have hb (p : DeletedRadius) (r : ℝ) (hr : 0 < r) : p ∈ B p r :=
    ⟨_, mem_nbhd_self zero_notMem _ hr, rfl⟩
  have hg (p : DeletedRadius) (r : ℝ) (hr : 0 < r) : IsGδ (B p r)ᶜ := by
    let V := nbhd (Ioi (0 : ℝ)) (toPlane p) r \ {toPlane p}
    have he : B p r = insert p (toPlane ⁻¹' V) := by
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩
        by_cases h : y = toPlane p
        · exact Or.inl h
        · exact Or.inr ⟨hy, h⟩
      · rintro (rfl | hx)
        · exact hb _ _ hr
        · exact ⟨toPlane x, hx.1, rfl⟩
    rw [he, ← singleton_union, compl_union]
    exact isOpen_compl_singleton.isGδ.inter
      ((isOpen_nbhd_diff _ _).isClosed_compl.isGδ.preimage continuous_toPlane)
  have hcov (p : DeletedRadius) (hp : p ∈ sᶜ) : ∃ r > 0, B p r ⊆ sᶜ := hs.isOpen_compl p hp
  choose! r hr hsub using hcov
  obtain ⟨t, ht, hts, hst⟩ := (HereditarilyLindelofSpace.isLindelof sᶜ).elim_nhds_subcover
    (fun p ↦ B p (r p)) fun p hp ↦ (isOpen_nbhd add_notMem _ _).mem_nhds (hb p _ (hr p hp))
  have he : sᶜ = ⋃ p ∈ t, B p (r p) := Subset.antisymm hst (iUnion₂_subset fun p hp ↦
    hsub p (hts p hp))
  rw [← compl_compl s, he, compl_iUnion]
  simp_rw [compl_iUnion]
  exact IsGδ.biInter ht fun p hp ↦ hg p _ (hr p (hts p hp))

end DeletedRadius

/-- The finite-power theorem at two coordinates. -/
theorem SorgenfreyLine.gdeltaSpace_prod : GDeltaSpace (SorgenfreyLine × SorgenfreyLine) :=
  ⟨fun {_} h ↦ isGδ_of_isClosed_prod h⟩

/-- The countable-power version of the same theorem. -/
theorem SorgenfreyLine.gdeltaSpace_countable : GDeltaSpace (ℕ → SorgenfreyLine) :=
  ⟨fun {_} h ↦ SorgenfreyPower.isGδ_closed_countable _ h⟩

/-- A compact open basis is part of the spectral property. -/
theorem Spectral.prespectral [SpectralSpace X] : PrespectralSpace X := inferInstance

/-- Coherence supplies the finite-intersection condition on compact opens. -/
theorem Spectral.of_coherent [CompactSpace X] [SoberSpace X] [CoherentSpace X]
    [PrespectralSpace X] : SpectralSpace X where
  inter_isCompact := fun U V hu hc hv hd ↦
    CoherentSpace.isCompact_inter U V hc (IsOpen.isSaturated hu) hd (IsOpen.isSaturated hv)

/-- Open components are clopen. -/
theorem ConnectedQuasicomponents.of_openComponents (h : LocalHomotopy.OpenComponents X) :
    ConnectedQuasicomponents X := of_open (LocalHomotopy.components_iff.mp h)

/-- A clopen neighbourhood outside a component separates it from a given point. -/
theorem ConnectedQuasicomponents.of_zeroDimensional [ZeroDimensionalSpace X] :
    ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  obtain ⟨U, hu, hU, hs⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
    (show y ∈ (connectedComponent x)ᶜ from hy) isClosed_connectedComponent.isOpen_compl
  exact ⟨Uᶜ, (show IsClopen U from hu).compl, fun hx ↦ hs hx mem_connectedComponent,
    not_not.mpr hU⟩

/-- Every closed set is open in a Gδ P-space. -/
theorem GDeltaSpace.partition [GDeltaSpace X] [PSpace X] : PartitionTopologySpace X :=
  ⟨fun _ ho ↦ isOpen_compl_iff.mp (isOpen_of_isGδ (out ho.isClosed_compl))⟩

/-- Apply the closed Gδ criterion for countable metacompactness. -/
theorem GDeltaSpace.countablyMetacompact [GDeltaSpace X] : CountablyMetacompactSpace X :=
  countablyMetacompactSpace_of_closed_gdelta fun _ h ↦ out h

/-- Use a closed neighbourhood around each point before choosing a network element,
then unite all closures contained in the open set, one locally finite family at a time. -/
theorem GDeltaSpace.of_network [RegularSpace X] [SigmaLocallyFiniteNetwork X] : GDeltaSpace X := by
  constructor
  intro s hs
  obtain ⟨N, hn, hlf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  let C (n : ℕ) := ⋃ a : {a : N n // closure (a : Set X) ⊆ sᶜ}, closure (a.val : Set X)
  have hc (n : ℕ) : IsClosed (C n) :=
    ((hlf n).closure.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_closure
  have he : sᶜ = ⋃ n, C n := by
    refine Subset.antisymm ?_ (iUnion_subset fun n ↦ iUnion_subset fun a ↦ a.property)
    intro x hx
    obtain ⟨V, hv, hvc, hvs⟩ := exists_mem_nhds_isClosed_subset (hs.isOpen_compl.mem_nhds hx)
    obtain ⟨A, ha, hxa, hav⟩ := hn x _ isOpen_interior (mem_interior_iff_mem_nhds.mpr hv)
    obtain ⟨n, hna⟩ := mem_iUnion.mp ha
    have hcl := (closure_minimal (hav.trans interior_subset) hvc).trans hvs
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨⟨⟨A, hna⟩, hcl⟩, subset_closure hxa⟩⟩
  rw [← compl_compl s, he, compl_iUnion]
  exact IsGδ.iInter fun n ↦ (hc n).isOpen_compl.isGδ

/-- Intersect the countably many open neighbourhoods of the second closed set. -/
theorem PseudonormalSpace.of_regular_pSpace [RegularSpace X] [PSpace X] : PseudonormalSpace X := by
  constructor
  intro s t hs _ ht hd
  have : Countable s := hs.to_subtype
  have h (x : s) : SeparatedNhds ({x.val} : Set X) t := by
    rw [separatedNhds_iff_disjoint, nhdsSet_singleton]
    exact (RegularSpace.regular ht (disjoint_left.mp hd x.property)).symm
  choose U V hu hv hx hv' hd' using h
  refine ⟨⋃ x, U x, ⋂ x, V x, isOpen_iUnion hu,
    isOpen_of_isGδ (IsGδ.iInter_of_isOpen hv), fun x hxs ↦ mem_iUnion.mpr
      ⟨⟨x, hxs⟩, hx _ rfl⟩, subset_iInter hv', disjoint_left.mpr ?_⟩
  intro x hxU hxV
  obtain ⟨a, ha⟩ := mem_iUnion.mp hxU
  exact disjoint_left.mp (hd' a) ha (mem_iInter.mp hxV a)

namespace NestedRectangles

/-- A continuous coordinate constant on each rectangle, with value one on the two lines. -/
noncomputable def level (p : NestedRectangles) : ℝ :=
  max |p.val.1| (|p.val.2| / (|p.val.2| + 1))

private theorem continuous_level : Continuous level := by
  unfold level
  exact (continuous_fst.comp continuous_subtypeVal).abs.max
    ((continuous_snd.comp continuous_subtypeVal).abs.div
      ((continuous_snd.comp continuous_subtypeVal).abs.add continuous_const) fun x ↦ by
        dsimp
        positivity)

private theorem level_mem (p : NestedRectangles) : level p ∈ widths := by
  have h := (Set.ext_iff.mp nestedRectangles_eq p.val).mp p.property
  unfold level
  rcases h with ⟨h₁, h₂⟩ | ⟨⟨n, hn⟩, h₂⟩
  · rw [max_eq_left ((div_le_iff₀ (by positivity)).mpr (by linarith))]
    exact h₁
  · rw [max_eq_right ((le_div_iff₀ (by positivity)).mpr h₂), ← hn]
    exact Or.inr ⟨n, by unfold halfWidth; ring⟩

private def minusOne : NestedRectangles := ⟨(-1, 0), Or.inl (by simp)⟩

private theorem different_components : minusOne ∉ connectedComponent one := by
  intro h
  have hc := isPreconnected_connectedComponent (x := one)
  have hx : 0 ∈ (fun p : NestedRectangles ↦ p.val.1) '' connectedComponent one :=
    hc.intermediate_value h mem_connectedComponent
      (continuous_fst.comp continuous_subtypeVal).continuousOn
      (show (0 : ℝ) ∈ Icc (-1 : ℝ) 1 by norm_num)
  obtain ⟨p, hp, hp₀⟩ := hx
  have hl : level p < 1 := by
    change p.val.1 = 0 at hp₀
    rw [level, hp₀, abs_zero]
    exact max_lt zero_lt_one ((div_lt_one (by positivity)).mpr (lt_add_one _))
  have he : level one = 1 := by norm_num [level, one]
  have hi : Ioo (level p) 1 ⊆ widths := by
    rw [← he]
    refine Ioo_subset_Icc_self.trans ((hc.intermediate_value hp mem_connectedComponent
      continuous_level.continuousOn).trans ?_)
    rintro _ ⟨z, _, rfl⟩
    exact level_mem z
  exact (Cardinal.Real.Ioo_countable_iff.mp (Set.Countable.mono hi countable_widths)).not_gt hl

private noncomputable def side (n : ℕ) (x : ℝ) (hx : |x| = halfWidth n)
    (t : Icc (0 : ℝ) ((n : ℝ) + 1)) : NestedRectangles :=
  ⟨(x, t), Or.inr (mem_iUnion.mpr ⟨n, Or.inl ⟨hx,
    show |t.val| ≤ (n : ℝ) + 1 by rw [abs_of_nonneg t.property.1]; exact t.property.2⟩⟩)⟩

private noncomputable def across (n : ℕ) (t : Icc (-halfWidth n) (halfWidth n)) :
    NestedRectangles :=
  ⟨(t, (n : ℝ) + 1), Or.inr (mem_iUnion.mpr ⟨n, Or.inr
    ⟨abs_of_nonneg (by dsimp; positivity), abs_le.mpr t.property⟩⟩)⟩

private noncomputable def right (n : ℕ) : NestedRectangles := ⟨_, side_mem n⟩

private noncomputable def left (n : ℕ) : NestedRectangles :=
  side n (-halfWidth n) (by rw [abs_neg, abs_of_pos (halfWidth_pos n)]) ⟨0, le_rfl, by positivity⟩

private theorem side_iff {U : Set NestedRectangles} (hu : IsClopen U) (n : ℕ) :
    right n ∈ U ↔ left n ∈ U := by
  have ht (x : ℝ) (hx : |x| = halfWidth n) :
      side n x hx ⟨0, le_rfl, by positivity⟩ ∈ U ↔
      side n x hx ⟨(n : ℝ) + 1, by positivity, le_rfl⟩ ∈ U := by
    have hc : Continuous (side n x hx) :=
      (continuous_const.prodMk continuous_subtypeVal).subtype_mk _
    have : PreconnectedSpace (Icc (0 : ℝ) ((n : ℝ) + 1)) :=
      isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
    have h := hu.preimage hc
    change (⟨_, le_rfl, by positivity⟩ : Icc (0 : ℝ) ((n : ℝ) + 1)) ∈ side n x hx ⁻¹' U ↔
      (⟨_, by positivity, le_rfl⟩ : Icc (0 : ℝ) ((n : ℝ) + 1)) ∈ side n x hx ⁻¹' U
    constructor
    · intro hp
      rw [h.eq_univ ⟨_, hp⟩]
      trivial
    · intro hp
      rw [h.eq_univ ⟨_, hp⟩]
      trivial
  have : PreconnectedSpace (Icc (-halfWidth n) (halfWidth n)) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
  have hle : -halfWidth n ≤ halfWidth n := neg_le_self (halfWidth_pos n).le
  have hc : Continuous (across n) :=
    (continuous_subtypeVal.prodMk continuous_const).subtype_mk _
  have h := hu.preimage hc
  refine (ht _ (abs_of_pos (halfWidth_pos n))).trans (Iff.trans ?_
    (ht (-halfWidth n) (by rw [abs_neg, abs_of_pos (halfWidth_pos n)])).symm)
  change (⟨_, hle, le_rfl⟩ : Icc (-halfWidth n) (halfWidth n)) ∈ across n ⁻¹' U ↔
    (⟨_, le_rfl, hle⟩ : Icc (-halfWidth n) (halfWidth n)) ∈ across n ⁻¹' U
  constructor
  · intro hp
    rw [h.eq_univ ⟨_, hp⟩]
    trivial
  · intro hp
    rw [h.eq_univ ⟨_, hp⟩]
    trivial

/-- The two lines cannot be separated by a clopen: the rectangles link
their neighbourhoods, but the lines belong to different components. -/
theorem not_connectedQuasicomponents : ¬ ConnectedQuasicomponents NestedRectangles := by
  intro h
  obtain ⟨U, hu, hr, hl⟩ := h.out different_components
  have h₁ : Tendsto right atTop (𝓝 one) :=
    tendsto_subtype_rng.mpr (tendsto_halfWidth.prodMk_nhds tendsto_const_nhds)
  have h₂ : Tendsto left atTop (𝓝 minusOne) :=
    tendsto_subtype_rng.mpr (tendsto_halfWidth.neg.prodMk_nhds tendsto_const_nhds)
  obtain ⟨n, hn, hn'⟩ := ((h₁.eventually (hu.isOpen.mem_nhds hr)).and
    (h₂.eventually (hu.isClosed.isOpen_compl.mem_nhds hl))).exists
  exact hn' ((side_iff hu n).mp hn)

end NestedRectangles

/-- Compact saturated sets are intersections of compact open supersets.
Intersecting two such families gives a filtered intersection of compact opens. -/
theorem Spectral.coherent [h : SpectralSpace X] : CoherentSpace X := by
  have := sober (X := X)
  have := wellFilteredSpace_of_soberSpace (X := X)
  constructor
  intro K L hk hks hl hls
  let F := {U : Set X | IsOpen U ∧ IsCompact U ∧ K ∩ L ⊆ U}
  have hne : F.Nonempty := ⟨univ, isOpen_univ, isCompact_univ, subset_univ _⟩
  have hd : DirectedOn (· ⊇ ·) F := by
    intro A ha B hb
    exact ⟨A ∩ B, ⟨ha.1.inter hb.1, h.inter_isCompact A B ha.1 ha.2.1 hb.1 hb.2.1,
      subset_inter ha.2.2 hb.2.2⟩, inter_subset_left, inter_subset_right⟩
  have hs (A : Set X) (hac : IsCompact A) (ha : IsSaturated A) (hsub : K ∩ L ⊆ A) :
      ⋂₀ F ⊆ A := by
    apply Subset.trans _ (show saturation A ⊆ A from ha.subset)
    refine subset_sInter fun W hw ↦ ?_
    obtain ⟨U, hu, ho, hau, huw⟩ := PrespectralSpace.exists_isCompact_and_isOpen_between
      hac hw.1 hw.2
    exact (sInter_subset_of_mem (show U ∈ F from ⟨ho, hu, hsub.trans hau⟩)).trans huw
  have he : K ∩ L = ⋂₀ F := Subset.antisymm (subset_sInter fun _ h ↦ h.2.2)
    (subset_inter (hs K hk hks inter_subset_left) (hs L hl hls inter_subset_right))
  rw [he]
  exact (isCompact_and_isSaturated_sInter_of_wellFiltered hne hd fun _ hu ↦
    ⟨hu.2.1, IsOpen.isSaturated hu.1⟩).1

/-- Products inherit clopen separation of distinct components. -/
theorem ConnectedQuasicomponents.prod [ConnectedQuasicomponents X] [ConnectedQuasicomponents Y] :
    ConnectedQuasicomponents (X × Y) := by
  constructor
  rintro ⟨x, y⟩ ⟨a, b⟩ hn
  rw [connectedComponent_prod, mem_prod] at hn
  rcases not_and_or.mp hn with h | h
  · obtain ⟨U, hu, hx, ha⟩ := out h
    exact ⟨_, hu.preimage continuous_fst, hx, ha⟩
  · obtain ⟨V, hv, hy, hb⟩ := out h
    exact ⟨_, hv.preimage continuous_snd, hy, hb⟩

/-- A nonempty product has connected quasicomponents exactly when its factors do. -/
theorem ConnectedQuasicomponents.prod_iff [Nonempty X] [Nonempty Y] :
    ConnectedQuasicomponents (X × Y) ↔ ConnectedQuasicomponents X ∧ ConnectedQuasicomponents Y := by
  refine ⟨fun h ↦ ⟨⟨?_⟩, ⟨?_⟩⟩, fun ⟨_, _⟩ ↦ prod⟩
  · intro x a ha
    let y := Classical.arbitrary Y
    have hn : (a, y) ∉ connectedComponent (x, y) :=
      fun he ↦ ha (continuous_fst.mapsTo_connectedComponent (x, y) he)
    obtain ⟨U, hu, hx, ha⟩ := out hn
    exact ⟨_, hu.preimage (isInducing_prodMkLeft y).continuous, hx, ha⟩
  · intro y b hb
    let x := Classical.arbitrary X
    have hn : (x, b) ∉ connectedComponent (x, y) :=
      fun he ↦ hb (continuous_snd.mapsTo_connectedComponent (x, y) he)
    obtain ⟨V, hv, hy, hb⟩ := out hn
    exact ⟨_, hv.preimage (isInducing_prodMkRight x).continuous, hy, hb⟩

/-- Restrict to the copies of the factors in a nonempty product. -/
theorem GDeltaSpace.factors [Nonempty X] [Nonempty Y] [GDeltaSpace (X × Y)] :
    GDeltaSpace X ∧ GDeltaSpace Y :=
  ⟨of_isInducing (isInducing_prodMkLeft (Classical.arbitrary Y)),
    of_isInducing (isInducing_prodMkRight (Classical.arbitrary X))⟩

/-- In a hyperconnected pseudonormal space, every closed point is focal. -/
theorem PseudonormalSpace.not_of_hyperconnected [PreirreducibleSpace X] [HasClosedPoint X]
    (hn : ¬ HasFocalPoint X) : ¬ PseudonormalSpace X := by
  intro h
  obtain ⟨x, hx⟩ := HasClosedPoint.exists_isClosed (X := X)
  apply hn
  refine ⟨x, fun y ↦ specializes_iff_mem_closure.mpr (by_contra fun hy ↦ ?_)⟩
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := h.out (countable_singleton x) hx isClosed_closure
    (disjoint_singleton_left.mpr hy)
  obtain ⟨z, hz, hz'⟩ := (hu.dense ⟨x, hxu rfl⟩).inter_open_nonempty V hv
    ⟨y, hyv (subset_closure (mem_singleton y))⟩
  exact disjoint_left.mp hd hz' hz

/-- A discrete subspace of a T₁ Gδ space is a countable union of closed discrete sets. -/
theorem GDeltaSpace.countableSpread [GDeltaSpace X] [T1Space X]
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : CountableSpread X := by
  constructor
  intro D hd
  obtain ⟨U, F, hu, hf, hD⟩ := hd.isLocallyClosed
  obtain ⟨V, hv, heq⟩ := isGδ_iff_eq_iInter_nat.mp (out hu.isClosed_compl)
  have hcov : D = ⋃ n, (V n)ᶜ ∩ F := by
    rw [hD, ← compl_compl U, heq, compl_iInter, iUnion_inter]
  rw [hcov]
  exact countable_iUnion fun n ↦ countableExtent_iff.mp he _ ((hv n).isClosed_compl.inter hf)
    (hd.mono (hcov.symm ▸ subset_iUnion (fun k ↦ (V k)ᶜ ∩ F) n))

private theorem GDeltaSpace.product_second_right [GDeltaSpace X] [GDeltaSpace Y]
    [SecondCountableTopology Y] : GDeltaSpace (X × Y) :=
  ⟨fun {_} hf ↦ isGδ_closed_prod_of_secondCountable_right (fun _ h ↦ out h)
    (fun _ h ↦ out h) hf⟩

/-- A second countable factor permits countably many open rectangles. -/
theorem GDeltaSpace.product_second :
    (GDeltaSpace X → GDeltaSpace Y → SecondCountableTopology Y → GDeltaSpace (X × Y)) ∧
    (GDeltaSpace X → GDeltaSpace Y → SecondCountableTopology X → GDeltaSpace (X × Y)) := by
  exact ⟨fun _ _ _ ↦ product_second_right,
    fun _ _ _ ↦ (invariant (Homeomorph.prodComm X Y)).mpr product_second_right⟩

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CollectionwisePairs
section _Consolidated_007

/-!
# Collectionwise Hausdorff spaces

Closed discrete pairs and countable closed discrete subspaces give useful tests.
The boundary of the Thomas plank fails the expansion property. Bing's Example G
has clopen separators, and its Michael subspace has a σ-locally finite network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CollectionwiseHausdorffSpace

private theorem separate [h : CollectionwiseHausdorffSpace X] {x y : X}
    (hx : IsClosed ({x} : Set X)) (hy : IsClosed ({y} : Set X)) (hne : x ≠ y) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  let D : Set X := {x, y}
  have hd : IsDiscrete D := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro z (rfl | hz)
    · exact ⟨{y}ᶜ, hy.isOpen_compl, by ext; simp [D]; grind⟩
    · obtain rfl : z = y := hz
      exact ⟨{x}ᶜ, hx.isOpen_compl, by ext; simp [D]; grind⟩
  obtain ⟨U, ho, hu, hp⟩ := h.expand D (hx.union hy) hd
  let a : D := ⟨x, Or.inl rfl⟩
  let b : D := ⟨y, Or.inr rfl⟩
  exact ⟨U a, U b, ho a, ho b, hu a, hu b, hp fun he ↦ hne (congrArg Subtype.val he)⟩

/-- A pair of distinct closed points has disjoint open neighbourhoods. -/
theorem t2 [CollectionwiseHausdorffSpace X] [T1Space X] : T2Space X :=
  ⟨fun _ _ h ↦ separate isClosed_singleton isClosed_singleton h⟩

/-- Two distinct nonisolated points in a door space are closed but inseparable. -/
theorem almostDiscrete [DoorSpace X] [CollectionwiseHausdorffSpace X] (h : ¬ DiscreteTopology X) :
    AlmostDiscreteSpace X := by
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at h
  obtain ⟨x, hx⟩ := h
  refine ⟨⟨x, hx, fun y hy ↦ by_contra fun hn ↦ ?_⟩⟩
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := separate ((DoorSpace.out _).resolve_left hx)
    ((DoorSpace.out _).resolve_left hn) hy.symm
  exact DoorSpace.not_separated hx hn hu hv hxu hyv hd

/-- With no closed points, the empty set is the only closed discrete subset. -/
theorem of_noClosedPoint (h : ¬ HasClosedPoint X) : CollectionwiseHausdorffSpace X := by
  constructor
  intro D hc hd
  have he (x : D) : False := h ⟨⟨x.val, isClosed_of_subset_discrete_closed
    (singleton_subset_iff.mpr x.property) hd hc⟩⟩
  exact ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ trivial, fun x ↦ (he x).elim⟩

open Cardinal in
/-- A failure needs two points of a closed discrete set and one outside it. -/
theorem of_small (h : ¬ 3 ≤ #X) : CollectionwiseHausdorffSpace X := by
  constructor
  intro D hc hd
  rcases subsingleton_or_nontrivial D with hs | hn
  · exact ⟨fun _ ↦ Set.univ, fun _ ↦ isOpen_univ, fun _ ↦ trivial,
      fun x y hxy ↦ (hxy (Subsingleton.elim x y)).elim⟩
  have he : D = Set.univ := by
    apply eq_univ_of_forall
    intro z
    by_contra hz
    apply h
    have h2 : 2 ≤ #D := two_le_iff_one_lt.mpr (one_lt_iff_nontrivial.mpr hn)
    apply le_trans _ (mk_subtype_le (· ∈ insert z D))
    rw [mk_insert hz]
    exact (show (3 : Cardinal) = 2 + 1 by norm_num).le.trans (add_le_add h2 le_rfl)
  have : DiscreteTopology X := isDiscrete_univ_iff.mp (he ▸ hd)
  exact ⟨fun x ↦ {x.val}, fun _ ↦ isOpen_discrete _, fun _ ↦ rfl,
    fun _ _ hne ↦ disjoint_singleton.mpr fun he ↦ hne (Subtype.ext he)⟩

private theorem of_countable (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    (hs : ∀ x : X, IsClosed ({x} : Set X) → ∀ A, IsClosed A → x ∉ A →
      SeparatedNhds ({x} : Set X) A) : CollectionwiseHausdorffSpace X := by
  constructor
  intro D hc hd
  have : Countable D := countableExtent_iff.mp he D hc hd
  obtain ⟨f, hi⟩ := Countable.exists_injective_nat D
  have sep (x : D) : SeparatedNhds ({x.val} : Set X) (D \ {x.val}) :=
    hs _ (isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr x.property) hd hc) _
      (isClosed_of_subset_discrete_closed sdiff_subset hd hc) (by simp)
  choose U V hu hv hx hy hdis using sep
  let W (x : D) := U x ∩ ⋂ y ∈ f ⁻¹' Iio (f x), V y
  have dis (x y : D) (hxy : f x < f y) : Disjoint (W x) (W y) :=
    (hdis x).mono inter_subset_left (inter_subset_right.trans (iInter₂_subset x hxy))
  refine ⟨W, fun x ↦ (hu x).inter (((finite_Iio (f x)).preimage hi.injOn).isOpen_biInter
    fun y _ ↦ hv y), fun x ↦ ⟨hx x rfl, mem_iInter₂.mpr fun y hy' ↦ ?_⟩, ?_⟩
  · exact hy y ⟨x.property, fun he ↦ (show f y < f x from hy').ne
      (congrArg f (Subtype.ext he)).symm⟩
  · intro x y hxy
    exact (lt_or_gt_of_ne (hi.ne hxy)).elim (dis x y) fun h ↦ (dis y x h).symm

/-- Regularity suffices to expand countable closed discrete subsets. -/
theorem of_regular [RegularSpace X] (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    CollectionwiseHausdorffSpace X := by
  apply of_countable he
  intro x _ A ha hx
  rw [separatedNhds_iff_disjoint, nhdsSet_singleton]
  exact (RegularSpace.regular ha hx).symm

/-- A pseudonormal space expands every countable closed discrete subset. -/
theorem of_pseudonormal [PseudonormalSpace X]
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    CollectionwiseHausdorffSpace X :=
  of_countable he fun x hx _ ha h ↦ PseudonormalSpace.out (countable_singleton x) hx ha
    (disjoint_singleton_left.mpr h)

private theorem of_closed [h : CollectionwiseHausdorffSpace Y] {f : X → Y}
    (hf : IsClosedEmbedding f) : CollectionwiseHausdorffSpace X := by
  constructor
  intro D hc hd
  obtain ⟨U, ho, hu, hp⟩ := h.expand (f '' D) (hf.isClosedMap _ hc) (hd.image hf.isInducing)
  let i (a : D) : f '' D := ⟨f a, mem_image_of_mem f a.property⟩
  exact ⟨fun a ↦ f ⁻¹' U (i a), fun a ↦ (ho _).preimage hf.continuous,
    fun a ↦ hu (i a), fun a b hab ↦
      (hp (show i a ≠ i b from fun he ↦ hab (Subtype.ext
        (hf.injective (congrArg Subtype.val he))))).preimage _⟩

/-- Disjoint open expansions are built summand by summand. -/
theorem sum : CollectionwiseHausdorffSpace (X ⊕ Y) ↔
    CollectionwiseHausdorffSpace X ∧ CollectionwiseHausdorffSpace Y := by
  refine ⟨fun h ↦ ⟨of_closed (IsClosedEmbedding.inl (X := X) (Y := Y)),
    of_closed (IsClosedEmbedding.inr (X := X) (Y := Y))⟩, ?_⟩
  rintro ⟨h, k⟩
  constructor
  intro D hc hd
  obtain ⟨U, ho, hu, hp⟩ := h.expand (Sum.inl ⁻¹' D) (hc.preimage continuous_inl)
    (hd.preimage continuous_inl.continuousOn Sum.inl_injective)
  obtain ⟨V, ho', hv, hp'⟩ := k.expand (Sum.inr ⁻¹' D) (hc.preimage continuous_inr)
    (hd.preimage continuous_inr.continuousOn Sum.inr_injective)
  let W : D → Set (X ⊕ Y)
    | ⟨Sum.inl x, hx⟩ => Sum.inl '' U ⟨x, hx⟩
    | ⟨Sum.inr y, hy⟩ => Sum.inr '' V ⟨y, hy⟩
  refine ⟨W, ?_, ?_, ?_⟩
  · rintro ⟨x | y, h⟩
    · exact isOpenMap_inl _ (ho ⟨x, h⟩)
    · exact isOpenMap_inr _ (ho' ⟨y, h⟩)
  · rintro ⟨x | y, h⟩
    · exact mem_image_of_mem _ (hu ⟨x, h⟩)
    · exact mem_image_of_mem _ (hv ⟨y, h⟩)
  · rintro ⟨x | y, hx⟩ ⟨x' | y', hy⟩ he
    · exact disjoint_image_of_injective Sum.inl_injective (hp fun h ↦ he
        (Subtype.ext (congrArg Sum.inl (congrArg Subtype.val h))))
    · exact disjoint_left.mpr (by rintro _ ⟨_, _, rfl⟩ ⟨_, _, h⟩; cases h)
    · exact disjoint_left.mpr (by rintro _ ⟨_, _, rfl⟩ ⟨_, _, h⟩; cases h)
    · exact disjoint_image_of_injective Sum.inr_injective (hp' fun h ↦ he
        (Subtype.ext (congrArg Sum.inr (congrArg Subtype.val h))))

end CollectionwiseHausdorffSpace

/-- The singleton families of countably many closed discrete subspaces give a network. -/
theorem sigmaLocallyFiniteNetwork_of_closed_discrete (D : ℕ → Set X)
    (hc : ∀ n, IsClosed (D n)) (hd : ∀ n, IsDiscrete (D n)) (hcov : ∀ x, ∃ n, x ∈ D n) :
    SigmaLocallyFiniteNetwork X := by
  let B (n : ℕ) : Set (Set X) := (fun x ↦ {x}) '' D n
  refine ⟨⟨B, fun x U _ hx ↦ ?_, fun n x ↦ ?_⟩⟩
  · obtain ⟨n, hn⟩ := hcov x
    exact ⟨{x}, mem_iUnion.mpr ⟨n, x, hn, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
  · let W := (D n \ {x})ᶜ
    have ho : IsOpen W :=
      (isClosed_of_subset_discrete_closed sdiff_subset (hd n) (hc n)).isOpen_compl
    have he (s : B n) (hs : (s.val ∩ W).Nonempty) : s.val = {x} := by
      obtain ⟨y, hy, he⟩ := s.property
      obtain ⟨z, hz, hw⟩ := hs
      rw [← he] at hz ⊢
      obtain rfl : z = y := hz
      exact congrArg singleton (show z = x from by_contra fun h ↦ hw ⟨hy, h⟩)
    refine ⟨W, ho.mem_nhds (fun hy ↦ hy.2 rfl), Set.Subsingleton.finite ?_⟩
    exact fun s hs t ht ↦ Subtype.ext ((he s hs).trans (he t ht).symm)

namespace BingExampleG

/-- Separate at the principal points with a single coordinate, then adjust isolated points. -/
theorem ultranormal : UltranormalSpace Space := by
  constructor
  intro A B ha hb hd
  let H := yes (point ⁻¹' A)
  have hh : IsClopen H := isClopen_yes _
  let V := (H \ B) ∪ (A \ range point)
  have hv : IsOpen V :=
    (hh.isOpen.sdiff hb).union (isOpen_of_disjoint_principals disjoint_sdiff_left)
  have hA : A ⊆ V := by
    intro x hx
    by_cases h : x ∈ range point
    · obtain ⟨r, rfl⟩ := h
      exact Or.inl ⟨hx, hd.le_compl_right hx⟩
    exact Or.inr ⟨hx, h⟩
  have hB : B ⊆ Vᶜ := by
    intro x hx hy
    exact hy.elim (fun h ↦ h.2 hx) fun h ↦ hd.le_compl_right h.1 hx
  refine ⟨V, ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_), hv⟩, hA, hB⟩
  intro x hx
  by_cases h : x ∈ range point
  · obtain ⟨r, rfl⟩ := h
    have hn : point r ∉ A := fun he ↦ hx (hA he)
    have hm : point r ∈ Hᶜ := hn
    exact mem_of_superset ((hh.isClosed.isOpen_compl.inter ha.isOpen_compl).mem_nhds
      ⟨hm, hn⟩) fun _ hy he ↦ he.elim (fun he ↦ hy.1 he.1) (fun he ↦ hy.2 he.1)
  exact mem_of_superset ((isOpen_singleton_of_not_principal h).mem_nhds rfl)
    (singleton_subset_iff.mpr hx)

/-- The principal points together with the bounded finite-support levels suffice. -/
theorem michael_sigmaLocallyFiniteNetwork : SigmaLocallyFiniteNetwork Michael := by
  let D : ℕ → Set Space
    | 0 => range point
    | n + 1 => level n
  apply sigmaLocallyFiniteNetwork_of_closed_discrete
    (fun n ↦ (Subtype.val : Michael → Space) ⁻¹' D n)
  · intro n
    apply IsClosed.preimage continuous_subtypeVal
    cases n with
    | zero => exact isClosed_principals
    | succ n => exact isClosed_level n
  · intro n
    have hd : IsDiscrete (D n) := by
      cases n with
      | zero => exact isDiscrete_principals
      | succ n => exact isDiscrete_level n
    exact hd.preimage continuous_subtypeVal.continuousOn Subtype.val_injective
  · intro x
    rcases x.property with hx | hx
    · exact ⟨0, hx⟩
    obtain ⟨n, hn⟩ := finite_mem_level hx
    exact ⟨n + 1, hn⟩

end BingExampleG

open _root_.OnePoint in
/-- The right and top edges are jointly closed discrete, but cannot be separated. -/
theorem ThomasPlank.not_collectionwiseHausdorff : ¬ CollectionwiseHausdorffSpace ThomasPlank := by
  intro h
  let D := {z : ThomasPlank | z.val.1 = ∞} ∪ {z : ThomasPlank | z.val.2 = ∞}
  have hc : IsClosed D :=
    (isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)).union
      (isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal))
  have hd : IsDiscrete D := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro z hz
    rcases hz with h | h
    · have hne : z.val.2 ≠ ∞ := fun he ↦ z.property (Prod.ext h he)
      have ho : IsOpen ({z.val.2} : Set (OnePoint ℕ)) := by
        obtain ⟨x, hx⟩ := OnePoint.ne_infty_iff_exists.mp hne
        rw [← hx]
        exact FortSpaces.isOpen_singleton_coe _
      refine ⟨{w | w.val.2 = z.val.2}, ho.preimage (continuous_snd.comp continuous_subtypeVal), ?_⟩
      ext w
      exact ⟨fun hw ↦ Subtype.ext (Prod.ext
        ((hw.2.resolve_right fun he ↦ hne (hw.1.symm.trans he)).trans h.symm) hw.1),
        by rintro rfl; exact ⟨rfl, Or.inl h⟩⟩
    · have hne : z.val.1 ≠ ∞ := fun he ↦ z.property (Prod.ext he h)
      have ho : IsOpen ({z.val.1} : Set (OnePoint (WithDiscreteTopology ℝ))) := by
        obtain ⟨x, hx⟩ := OnePoint.ne_infty_iff_exists.mp hne
        rw [← hx]
        exact FortSpaces.isOpen_singleton_coe _
      refine ⟨{w | w.val.1 = z.val.1}, ho.preimage (continuous_fst.comp continuous_subtypeVal), ?_⟩
      ext w
      exact ⟨fun hw ↦ Subtype.ext (Prod.ext hw.1
        ((hw.2.resolve_left fun he ↦ hne (hw.1.symm.trans he)).trans h.symm)),
        by rintro rfl; exact ⟨rfl, Or.inr h⟩⟩
  obtain ⟨U, ho, hu, hp⟩ := h.expand D hc hd
  let p (n : ℕ) : D := ⟨mkNat ∞ n, Or.inl rfl⟩
  obtain ⟨r, hr, hm⟩ := FortSpaces.exists_ne_infty_forall_mem
    (fun n ↦ (fun z ↦ mkNat z n) ⁻¹' U (p n)) fun n ↦
      ((ho _).preimage (continuous_mkNat n)).mem_nhds (hu (p n))
  obtain ⟨x, rfl⟩ := OnePoint.ne_infty_iff_exists.mp hr
  let q : D := ⟨⟨((x : OnePoint (WithDiscreteTopology ℝ)), ∞), by simp⟩, Or.inr rfl⟩
  obtain ⟨n, hn⟩ := (TychonoffPlank.tendsto_coe_nat_infty.eventually
    (((ho q).preimage (continuous_mkCoe x)).mem_nhds (hu q))).exists
  have hne : p n ≠ q := fun he ↦ coe_ne_infty n (congrArg (fun z : D ↦ z.val.val.2) he)
  exact disjoint_left.mp (hp hne) (hm n) hn

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.SpreadNormal
section _Consolidated_008

/-!
# Collectionwise normality at countable spread

Represent a discrete family by one point per nonempty member. Countability
lets us expand each closed set while avoiding only finitely many earlier
neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CountableSpread X]

private theorem countable_family {S : Set (Set X)}
    (h : IsDiscreteFamily (fun s : S ↦ s.val)) : Countable S := by
  let T := {s : S | s.val.Nonempty}
  choose f hf using (fun i : T ↦ (show i.val.val.Nonempty from i.property))
  have hd : IsDiscrete (range f) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    obtain ⟨U, hu, hx, hm⟩ := h (f i)
    refine ⟨U, hu, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hx, mem_range_self i⟩)⟩
    rintro _ ⟨hy, j, rfl⟩
    exact congrArg f (Subtype.ext (hm j.val i.val ⟨_, hy, hf j⟩ ⟨_, hx, hf i⟩))
  have hi : Injective f := by
    intro i j he
    apply Subtype.ext
    by_contra hn
    exact disjoint_left.mp (h.pairwiseDisjoint hn) (hf i) (he.symm ▸ hf j)
  have : Countable (range f) := (CountableSpread.out _ hd).to_subtype
  have : Countable T := (hi.codRestrict fun i ↦ mem_range_self i).countable
  suffices S.Countable from this.to_subtype
  apply ((countable_range (fun i : T ↦ i.val.val)).insert ∅).mono
  intro s hs
  rcases s.eq_empty_or_nonempty with rfl | hne
  · exact Or.inl rfl
  · exact Or.inr ⟨⟨⟨s, hs⟩, hne⟩, rfl⟩

/-- In a normal space of countable spread every discrete closed family can be expanded. -/
theorem collectionwiseNormal_of_spread [NormalSpace X] : CollectionwiseNormalSpace X := by
  constructor
  intro S hc hd
  have := countable_family hd
  obtain ⟨f, hi⟩ := Countable.exists_injective_nat S
  have sep (i : S) : SeparatedNhds i.val (⋃ j ∈ ({i}ᶜ : Set S), j.val) := by
    apply normal_separation (hc _ i.property)
      (hd.isClosed_biUnion (fun j ↦ hc _ j.property) _)
    apply disjoint_left.mpr
    intro x hx hu
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hu
    exact disjoint_left.mp (hd.pairwiseDisjoint (show j ≠ i from hj)) hy hx
  choose U V hu hv hx hy hdis using sep
  let W (i : S) := U i ∩ ⋂ j ∈ f ⁻¹' Iio (f i), V j
  have dis (i j : S) (hij : f i < f j) : Disjoint (W i) (W j) :=
    (hdis i).mono inter_subset_left (inter_subset_right.trans (iInter₂_subset i hij))
  refine ⟨W, fun i ↦ (hu i).inter (((finite_Iio (f i)).preimage hi.injOn).isOpen_biInter
    fun j _ ↦ hv j), fun i x h ↦ ⟨hx i h, mem_iInter₂.mpr fun j hj ↦ ?_⟩, ?_⟩
  · exact hy j (mem_iUnion₂.mpr ⟨i, fun he ↦ (show f j < f i from hj).ne
      (congrArg f (show i = j from he)).symm, h⟩)
  · intro i j hij
    exact (lt_or_gt_of_ne (hi.ne hij)).elim (dis i j) fun h ↦ (dis j i h).symm

/-- Both hypotheses pass to all subspaces. -/
theorem hereditaryCollectionwiseNormal_of_spread [CompletelyNormalSpace X] :
    HereditarilyCollectionwiseNormalSpace X := by
  constructor
  intro S
  have : CountableSpread S := countableSpread_of_embedding IsEmbedding.subtypeVal
  exact collectionwiseNormal_of_spread

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.SumCollectionwiseNormal
section _Consolidated_009

/-!
# Collectionwise normality of disjoint sums

A disjoint sum of two collectionwise normal spaces is collectionwise normal, and a disjoint sum of
two hereditarily collectionwise normal spaces is hereditarily collectionwise normal: a subspace of
`X ⊕ Y` is homeomorphic to the sum of its traces on the two summands. A summand of a hereditarily
collectionwise normal sum is hereditarily collectionwise normal, being a subspace.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.SatX2

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A disjoint sum of collectionwise normal spaces is collectionwise normal. -/
theorem collectionwiseNormal_sum [CollectionwiseNormalSpace X] [CollectionwiseNormalSpace Y] :
    CollectionwiseNormalSpace (X ⊕ Y) := by
  constructor
  intro S hSc hS
  -- the traces of the members on the two summands are discrete families of closed sets
  have hX : IsDiscreteFamily (fun s : S ↦ (Sum.inl ⁻¹' s.val : Set X)) := by
    intro x
    obtain ⟨U, hU, hxU, hUi⟩ := hS (Sum.inl x)
    refine ⟨Sum.inl ⁻¹' U, hU.preimage continuous_inl, hxU,
      fun i j ⟨a, ha, hai⟩ ⟨b, hb, hbj⟩ ↦
      hUi i j ⟨Sum.inl a, ha, hai⟩ ⟨Sum.inl b, hb, hbj⟩⟩
  have hY : IsDiscreteFamily (fun s : S ↦ (Sum.inr ⁻¹' s.val : Set Y)) := by
    intro x
    obtain ⟨U, hU, hxU, hUi⟩ := hS (Sum.inr x)
    refine ⟨Sum.inr ⁻¹' U, hU.preimage continuous_inr, hxU,
      fun i j ⟨a, ha, hai⟩ ⟨b, hb, hbj⟩ ↦
      hUi i j ⟨Sum.inr a, ha, hai⟩ ⟨Sum.inr b, hb, hbj⟩⟩
  obtain ⟨UX, hUXo, hUXs, hUXd⟩ := CollectionwiseNormalSpace.disjoint_open_expansion
    (fun s : S ↦ (Sum.inl ⁻¹' s.val : Set X))
    (fun s ↦ (hSc s.val s.property).preimage continuous_inl) hX
  obtain ⟨UY, hUYo, hUYs, hUYd⟩ := CollectionwiseNormalSpace.disjoint_open_expansion
    (fun s : S ↦ (Sum.inr ⁻¹' s.val : Set Y))
    (fun s ↦ (hSc s.val s.property).preimage continuous_inr) hY
  refine ⟨fun s ↦ Sum.inl '' UX s ∪ Sum.inr '' UY s, fun s ↦ ?_, fun s z hz ↦ ?_,
    fun s t hst ↦ ?_⟩
  · exact (IsOpenEmbedding.inl.isOpenMap _ (hUXo s)).union
      (IsOpenEmbedding.inr.isOpenMap _ (hUYo s))
  · rcases z with a | b
    · exact Or.inl ⟨a, hUXs s hz, rfl⟩
    · exact Or.inr ⟨b, hUYs s hz, rfl⟩
  · refine Set.disjoint_left.mpr ?_
    rintro z (⟨a, ha, rfl⟩ | ⟨b, hb, rfl⟩) (⟨a', ha', h⟩ | ⟨b', hb', h⟩)
    · have := Sum.inl_injective h
      subst this
      exact (Set.disjoint_left.mp (hUXd hst) ha) ha'
    · exact absurd h Sum.inr_ne_inl
    · exact absurd h Sum.inl_ne_inr
    · have := Sum.inr_injective h
      subst this
      exact (Set.disjoint_left.mp (hUYd hst) hb) hb'

/-- A subspace of a disjoint sum is the sum of its traces on the two summands. -/
noncomputable def subtypeSumHomeomorph (D : Set (X ⊕ Y)) :
    D ≃ₜ (Sum.inl ⁻¹' D : Set X) ⊕ (Sum.inr ⁻¹' D : Set Y) := by
  let ψ : ((Sum.inl ⁻¹' D : Set X) ⊕ (Sum.inr ⁻¹' D : Set Y)) → D :=
    Sum.elim (fun a ↦ ⟨Sum.inl a.val, a.property⟩) (fun b ↦ ⟨Sum.inr b.val, b.property⟩)
  have hψc : Continuous ψ :=
    Continuous.sumElim (continuous_inl.comp continuous_subtypeVal |>.subtype_mk _)
      (continuous_inr.comp continuous_subtypeVal |>.subtype_mk _)
  have hcomp : (Subtype.val : D → X ⊕ Y) ∘ ψ =
      Sum.elim (Sum.inl ∘ (Subtype.val : (Sum.inl ⁻¹' D : Set X) → X))
        (Sum.inr ∘ (Subtype.val : (Sum.inr ⁻¹' D : Set Y) → Y)) := by
    funext z
    rcases z with a | b <;> rfl
  have hemb : IsEmbedding ψ := by
    have h1 : IsEmbedding ((Subtype.val : D → X ⊕ Y) ∘ ψ) := by
      rw [hcomp]
      refine IsEmbedding.sumElim_of_separatedNhds
        (IsEmbedding.inl.comp IsEmbedding.subtypeVal) (IsEmbedding.inr.comp IsEmbedding.subtypeVal)
        ⟨range Sum.inl, range Sum.inr, isOpen_range_inl, isOpen_range_inr, ?_, ?_,
          isCompl_range_inl_range_inr.disjoint⟩
      · rintro _ ⟨a, rfl⟩; exact ⟨a.val, rfl⟩
      · rintro _ ⟨b, rfl⟩; exact ⟨b.val, rfl⟩
    exact IsEmbedding.of_comp hψc continuous_subtypeVal h1
  have hsurj : Function.Surjective ψ := by
    rintro ⟨z | z, hz⟩
    · exact ⟨Sum.inl ⟨z, hz⟩, rfl⟩
    · exact ⟨Sum.inr ⟨z, hz⟩, rfl⟩
  exact (hemb.toHomeomorphOfSurjective hsurj).symm

/-- A disjoint sum of two hereditarily collectionwise normal spaces is hereditarily collectionwise
normal. -/
theorem hereditarilyCollectionwiseNormal_sum [HereditarilyCollectionwiseNormalSpace X]
    [HereditarilyCollectionwiseNormalSpace Y] :
    HereditarilyCollectionwiseNormalSpace (X ⊕ Y) := by
  refine ⟨fun D ↦ ?_⟩
  have := HereditarilyCollectionwiseNormalSpace.subspace (X := X) (Sum.inl ⁻¹' D)
  have := HereditarilyCollectionwiseNormalSpace.subspace (X := Y) (Sum.inr ⁻¹' D)
  have : CollectionwiseNormalSpace ((Sum.inl ⁻¹' D : Set X) ⊕ (Sum.inr ⁻¹' D : Set Y)) :=
    collectionwiseNormal_sum
  exact (Homeomorph.collectionwiseNormal_iff (subtypeSumHomeomorph D)).mpr this

/-- A summand of a hereditarily collectionwise normal sum is hereditarily collectionwise normal. -/
theorem hereditarilyCollectionwiseNormal_left_of_sum
    [HereditarilyCollectionwiseNormalSpace (X ⊕ Y)] :
    HereditarilyCollectionwiseNormalSpace X :=
  hereditaryCollectionwise_of_embedding (IsEmbedding.inl (X := X) (Y := Y))

/-- A summand of a hereditarily collectionwise normal sum is hereditarily collectionwise normal. -/
theorem hereditarilyCollectionwiseNormal_right_of_sum
    [HereditarilyCollectionwiseNormalSpace (X ⊕ Y)] :
    HereditarilyCollectionwiseNormalSpace Y :=
  hereditaryCollectionwise_of_embedding (IsEmbedding.inr (X := X) (Y := Y))

/-- A disjoint sum is hereditarily collectionwise normal iff both summands are. -/
theorem hereditarilyCollectionwiseNormal_sum_iff :
    HereditarilyCollectionwiseNormalSpace (X ⊕ Y) ↔
      HereditarilyCollectionwiseNormalSpace X ∧ HereditarilyCollectionwiseNormalSpace Y :=
  ⟨fun _ ↦ ⟨hereditarilyCollectionwiseNormal_left_of_sum (X := X) (Y := Y),
      hereditarilyCollectionwiseNormal_right_of_sum (X := X) (Y := Y)⟩,
    fun ⟨_, _⟩ ↦ hereditarilyCollectionwiseNormal_sum⟩

end TopologyByExample.SatX2

end

end _Consolidated_009
