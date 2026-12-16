/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CoreExtensionTransfers
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Submetrizable

/-!
# Values on recorded spaces, parcel V3: closed extensions

* A closed extension is submetacompact if and only if the base space is compact.
* A locally 1-Euclidean space has no isolated point.
* An ultranormal space is weakly infinite-dimensional.
* `ω₁` is ultranormal.
* An ultraconnected space is strongly collectionwise normal; a hereditarily connected space is
  hereditarily collectionwise normal.
* A `k_{ω,1}`-space is σ-compact.
* A completely regular submetrizable space of cardinality at most `2 ^ 𝔠` is hereditarily
  realcompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SatV3

variable {X : Type*} [TopologicalSpace X]

/-- A submetacompact closed extension is compact: each nonempty member of a refinement contains
the new point, so point-finiteness at the new point makes the refinement finite. -/
theorem compactSpace_of_submetacompact_closedExtension
    [h : SubmetacompactSpace (ClosedExtension X)] : CompactSpace (ClosedExtension X) := by
  refine ⟨isCompact_of_finite_subcover fun {ι} u hu hcov ↦ ?_⟩
  let U : Set (Set (ClosedExtension X)) := range u
  obtain ⟨V, hV, hVo⟩ := h.refineCover U (by rintro _ ⟨i, rfl⟩; exact hu i) (by
    rw [sUnion_range]; exact eq_univ_of_univ_subset hcov)
  obtain ⟨n, hn⟩ := hVo ClosedExtension.point
  have hfin : {v ∈ V n | v.Nonempty}.Finite := by
    refine hn.subset fun v ⟨hv, hne⟩ ↦ ⟨hv, ?_⟩
    exact ClosedExtension.point_mem_of_isOpen ((hV n).isOpen v hv) hne
  have hg : ∀ v ∈ V n, ∃ i, v ⊆ u i := fun v hv ↦ by
    obtain ⟨_, ⟨i, rfl⟩, hvi⟩ := (hV n).refines v hv
    exact ⟨i, hvi⟩
  classical
  have : Nonempty ι := by
    obtain ⟨i, _⟩ := mem_iUnion.1 (hcov (mem_univ (ClosedExtension.point : ClosedExtension X)))
    exact ⟨i⟩
  choose! g hg using hg
  refine ⟨hfin.toFinset.image g, fun x _ ↦ ?_⟩
  obtain ⟨v, hv, hxv⟩ := (hV n).cover ▸ mem_univ x
  have hmem : v ∈ hfin.toFinset := hfin.mem_toFinset.2 ⟨hv, ⟨x, hxv⟩⟩
  exact mem_iUnion₂.2 ⟨g v, Finset.mem_image_of_mem g hmem, hg v hv hxv⟩

/-- A closed extension is submetacompact if and only if the base space is compact. -/
theorem submetacompactSpace_iff :
    SubmetacompactSpace (ClosedExtension X) ↔ CompactSpace X := by
  constructor
  · intro _
    exact ClosedExtension.compactSpace_iff.1 (compactSpace_of_submetacompact_closedExtension)
  · intro _
    have : CompactSpace (ClosedExtension X) := ClosedExtension.compactSpace_iff.2 ‹_›
    exact submeta_of_metacompact

/-! ### Locally 1-Euclidean spaces have no isolated points -/

/-- A locally 1-Euclidean space has no isolated point: a chart would carry the isolated point to
an isolated point of an open subset of the real line. -/
theorem not_hasIsolatedPoint_of_charts (h : LocalModels.Charts X ℝ) : ¬HasIsolatedPoint X := by
  rintro ⟨x, hx⟩
  obtain ⟨e, he⟩ : ∃ e : OpenPartialHomeomorph X ℝ, x ∈ e.source := h.out x
  have hopen : IsOpen (e '' {x}) := e.isOpen_image_of_subset_source hx (by simpa using he)
  rw [image_singleton] at hopen
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hopen (e x) rfl
  have h1 : e x + ε / 2 ∈ ({e x} : Set ℝ) := hball (by
    rw [Metric.mem_ball, Real.dist_eq]
    rw [show e x + ε / 2 - e x = ε / 2 by ring, abs_of_pos (half_pos hε)]
    linarith)
  have := mem_singleton_iff.1 h1
  linarith

/-! ### Ultranormal spaces are weakly infinite-dimensional -/

/-- An ultranormal space is weakly infinite-dimensional: the empty set is a partition between any
two disjoint closed sets separated by a clopen set. -/
theorem weaklyInfiniteDimensional_of_ultranormal [h : UltranormalSpace X] :
    WeaklyInfiniteDimensionalSpace X := by
  refine ⟨fun A B hAB ↦ ?_⟩
  choose U hU hAU hBU using fun n ↦ h.out (A n) (B n) (hAB n).1 (hAB n).2.1 (hAB n).2.2
  refine ⟨fun _ ↦ ∅, fun n ↦ ⟨isClosed_empty, U n, (U n)ᶜ, (hU n).isOpen, (hU n).compl.isOpen,
    disjoint_compl_right, hAU n, hBU n, by simp⟩, iInter_const _⟩

/-! ### `ω₁` is ultranormal -/

/-- Two disjoint closed subsets of `ω₁` are not both unbounded. -/
theorem OmegaOne_bddAbove_of_disjoint {A B : Set OmegaOne} (hA : IsClosed A) (hB : IsClosed B)
    (hd : Disjoint A B) : BddAbove A ∨ BddAbove B := by
  by_contra hcon
  rw [not_or] at hcon
  obtain ⟨μ, hμ, hμAB⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove hcon.1 hcon.2
  have hl : ∃ l, l < μ := not_isMin_iff.1 hμ.not_isMin
  have key : ∀ C : Set OmegaOne, IsClosed C → (∀ β < μ, ∃ c ∈ C, β < c ∧ c < μ) → μ ∈ C := by
    intro C hC hcof
    by_contra hμC
    obtain ⟨l, hlμ, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hC.isOpen_compl.mem_nhds hμC) hl
    obtain ⟨c, hcC, hlc, hcμ⟩ := hcof l hlμ
    exact hsub ⟨hlc, hcμ.le⟩ hcC
  exact hd.le_bot ⟨key A hA fun β hβ ↦ (hμAB β hβ).1, key B hB fun β hβ ↦ (hμAB β hβ).2⟩

/-- In a zero-dimensional space a compact set and a disjoint closed set are separated by a clopen
set. -/
theorem exists_isClopen_of_isCompact {Y : Type*} [TopologicalSpace Y] [ZeroDimensionalSpace Y]
    {A B : Set Y} (hA : IsCompact A) (hB : IsClosed B) (hd : Disjoint A B) :
    ∃ U, IsClopen U ∧ A ⊆ U ∧ B ⊆ Uᶜ := by
  have hex : ∀ x ∈ A, ∃ V, IsClopen V ∧ x ∈ V ∧ V ⊆ Bᶜ := fun x hx ↦ by
    obtain ⟨V, hV, hxV, hVB⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
      (hd.le_compl_right hx) hB.isOpen_compl
    exact ⟨V, hV, hxV, hVB⟩
  choose! V hV hxV hVB using hex
  obtain ⟨t, htA, hcov⟩ := hA.elim_nhds_subcover V fun x hx ↦
    (hV x hx).isOpen.mem_nhds (hxV x hx)
  refine ⟨⋃ x ∈ t, V x, isClopen_biUnion_finset fun x hx ↦ hV x (htA x hx), hcov, ?_⟩
  intro b hb hbU
  obtain ⟨x, hx, hbx⟩ := mem_iUnion₂.1 hbU
  exact hVB x (htA x hx) hbx hb

/-- `ω₁` is ultranormal: of two disjoint closed sets one is bounded, hence compact, and a compact
set is separated from a disjoint closed set by a clopen set. -/
theorem omegaOne_ultranormalSpace : UltranormalSpace OmegaOne := by
  refine ⟨fun A B hA hB hd ↦ ?_⟩
  have hcomp : ∀ {C : Set OmegaOne}, IsClosed C → BddAbove C → IsCompact C := fun hC ⟨β, hβ⟩ ↦
    (OmegaOne.isCompact_Iic β).of_isClosed_subset hC fun c hc ↦ hβ hc
  rcases OmegaOne_bddAbove_of_disjoint hA hB hd with h | h
  · exact exists_isClopen_of_isCompact (hcomp hA h) hB hd
  · obtain ⟨U, hU, hBU, hAU⟩ := exists_isClopen_of_isCompact (hcomp hB h) hA hd.symm
    exact ⟨Uᶜ, hU.compl, hAU, by simpa using hBU⟩

/-! ### Ultraconnected spaces and collectionwise normality -/

/-- Any two nonempty closed subsets of an ultraconnected space meet. -/
theorem inter_nonempty_of_ultraconnected [UltraconnectedSpace X] {F G : Set X} (hF : IsClosed F)
    (hG : IsClosed G) (hFne : F.Nonempty) (hGne : G.Nonempty) : (F ∩ G).Nonempty := by
  obtain ⟨x, hx⟩ := hFne
  obtain ⟨y, hy⟩ := hGne
  obtain ⟨w, hwx, hwy⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
  exact ⟨w, closure_minimal (singleton_subset_iff.2 hx) hF hwx,
    closure_minimal (singleton_subset_iff.2 hy) hG hwy⟩

/-- An ultraconnected space is strongly collectionwise normal: every neighbourhood of the diagonal
is the whole square, since the open neighbourhood of a point in the closure of both `y` and `z`
contains both. -/
theorem stronglyCollectionwiseNormalSpace_of_ultraconnected [UltraconnectedSpace X] :
    StronglyCollectionwiseNormalSpace X := by
  refine ⟨fun R hR ↦ ⟨fun _ _ ↦ True, fun x ↦ ⟨univ, isOpen_univ, mem_univ _, by simp⟩, ?_⟩⟩
  intro y _ z _ _
  obtain ⟨w, hwy, hwz⟩ := UltraconnectedSpace.closure_inter_closure_nonempty y z
  obtain ⟨U, hU, hwU, hUR⟩ := hR w
  obtain ⟨y', hy'U, rfl⟩ := mem_closure_iff.1 hwy U hU hwU
  obtain ⟨z', hz'U, rfl⟩ := mem_closure_iff.1 hwz U hU hwU
  exact hUR _ hy'U _ hz'U

/-- An ultraconnected space is collectionwise normal: of a discrete family of closed sets at most
one member is nonempty. -/
theorem collectionwiseNormalSpace_of_ultraconnected [UltraconnectedSpace X] :
    CollectionwiseNormalSpace X := by
  classical
  refine ⟨fun S hS hD ↦ ⟨fun s ↦ if s.val.Nonempty then univ else ∅, fun s ↦ ?_, fun s ↦ ?_,
    fun s t hst ↦ ?_⟩⟩
  · dsimp only
    split_ifs
    exacts [isOpen_univ, isOpen_empty]
  · dsimp only
    split_ifs with h
    · exact subset_univ _
    · rw [not_nonempty_iff_eq_empty.1 h]
  · by_cases hs : s.val.Nonempty
    · by_cases ht : t.val.Nonempty
      · have hne := inter_nonempty_of_ultraconnected (hS _ s.property) (hS _ t.property) hs ht
        exact absurd (hD.pairwiseDisjoint hst) (Set.not_disjoint_iff_nonempty_inter.2 hne)
      · simp [ht]
    · simp [hs]

/-- A subspace of a hereditarily connected space is hereditarily connected. -/
theorem hereditarilyConnectedSpace_subtype [h : HereditarilyConnectedSpace X] (D : Set X) :
    HereditarilyConnectedSpace D :=
  ⟨fun _ ↦ Topology.IsInducing.subtypeVal.isPreconnected_image.1 (h.isPreconnected _)⟩

/-- A hereditarily connected space is hereditarily collectionwise normal: every subspace is
hereditarily connected, hence ultraconnected, hence collectionwise normal. -/
theorem hereditarilyCollectionwiseNormalSpace_of_hereditarilyConnected
    [HereditarilyConnectedSpace X] : HereditarilyCollectionwiseNormalSpace X := by
  refine ⟨fun D ↦ ?_⟩
  have := hereditarilyConnectedSpace_subtype D
  have : UltraconnectedSpace D := HereditarilyConnectedSpace.ultraconnectedSpace
  exact collectionwiseNormalSpace_of_ultraconnected

/-! ### `k_{ω,1}`-spaces are σ-compact -/

/-- A `k_{ω,1}`-space is σ-compact: its compact testing sequence covers the space. -/
theorem sigmaCompactSpace_of_kOmega (h : CompactTests.KOmega false X) : SigmaCompactSpace X := by
  obtain ⟨K, -, hk, -, hu, -⟩ := h.out
  exact ⟨⟨K, hk, hu⟩⟩

/-! ### Hereditary realcompactness of submetrizable spaces -/

/-- A subspace of a submetrizable space is submetrizable. -/
theorem submetrizableSpace_subtype [h : SubmetrizableSpace X] (D : Set X) :
    SubmetrizableSpace D := by
  have hle := h.exists_metrizable_le.choose_spec.1
  have hm := h.exists_metrizable_le.choose_spec.2
  have hle' : (instTopologicalSpaceSubtype : TopologicalSpace D) ≤
      h.exists_metrizable_le.choose.induced Subtype.val := induced_mono hle
  have hm' : @MetrizableSpace D (h.exists_metrizable_le.choose.induced Subtype.val) :=
    @Topology.IsEmbedding.metrizableSpace D X (h.exists_metrizable_le.choose.induced Subtype.val)
      h.exists_metrizable_le.choose hm Subtype.val
      (@Topology.IsEmbedding.mk D X (h.exists_metrizable_le.choose.induced Subtype.val)
        h.exists_metrizable_le.choose Subtype.val
        (@Topology.IsInducing.induced D X h.exists_metrizable_le.choose Subtype.val)
        Subtype.val_injective)
  exact ⟨⟨_, hle', hm'⟩⟩

/-- A completely regular submetrizable space of cardinality at most `2 ^ 𝔠` is hereditarily
realcompact: every subspace has the same three properties. -/
theorem hereditarilyRealcompactSpace_of_submetrizable [SubmetrizableSpace X]
    [CompletelyRegularSpace X] (hcard : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    HereditarilyRealcompactSpace X := by
  refine ⟨fun D ↦ ?_⟩
  have := submetrizableSpace_subtype (X := X) D
  exact realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
    ((Cardinal.mk_set_le D).trans hcard)

end TopologyByExample.SatV3
