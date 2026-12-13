/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.BingMetrization
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.PolLocalMetric
public import TopologyByExample.Spaces.WeakHilbert
public import TopologyByExample.Spaces.SimpleProducts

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
