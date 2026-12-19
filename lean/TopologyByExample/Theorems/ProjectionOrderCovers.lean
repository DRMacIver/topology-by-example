/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionOrderBase
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Theorems.PairVectors
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.DiscreteKernels
import TopologyByExample.Theorems.DowkerTransfers
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Covering properties of attachments at generic points

The right projection is closed. If every two points on the left have a
common specialisation, the projection carries disjoint closed sets to
disjoint closed sets. If they are always comparable, the same holds for
separated sets. In the first case each finite open cover has one member
covering the left summand, which suffices to transfer dimension bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection.OrderAttach

open WedgeAt PolishSpaces

variable {A S : Type} [TopologicalSpace A] [TopologicalSpace S] {a : A} {s : S}
local notation "W" => WedgeAt A S a s

variable [T1Space S]

private theorem closed : IsClosedMap (retractRight : W → S) := by
  intro F hf
  have he : retractRight '' F = (inr ⁻¹' F : Set S) ∪ ({s} ∩ retractRight '' F) := by
    refine Subset.antisymm ?_ (union_subset (fun y hy ↦ ⟨inr y, hy, retractRight_inr y⟩)
      inter_subset_right)
    rintro _ ⟨z, hz, rfl⟩
    by_cases h : retractRight z = s
    · exact Or.inr ⟨h, mem_image_of_mem _ hz⟩
    exact Or.inl (show inr (retractRight z) ∈ F by rwa [away h])
  rw [he]
  exact (hf.preimage WedgeAt.continuous_inr).union
    ((finite_singleton _).subset inter_subset_left).isClosed

omit [T1Space S] in
private theorem separated {D E : Set W}
    (h : SeparatedNhds (retractRight '' D) (retractRight '' E)) : SeparatedNhds D E := by
  obtain ⟨U, V, hu, hv, hd, he, hdis⟩ := h
  exact ⟨_, _, hu.preimage continuous_retractRight, hv.preimage continuous_retractRight,
    image_subset_iff.mp hd, image_subset_iff.mp he, hdis.preimage _⟩

/-- If every pair of points has a common specialisation in the left summand,
the right projection separates disjoint closed sets. -/
theorem normal [NormalSpace S] [UltraconnectedSpace A] : NormalSpace W := by
  constructor
  intro D E hd he hde
  apply separated
  apply normal_separation (closed D hd) (closed E he)
  rw [disjoint_left]
  rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, h⟩
  by_cases hs : retractRight x = s
  · obtain ⟨u, rfl⟩ := (fibre x).mp hs
    obtain ⟨v, rfl⟩ := (fibre y).mp (h.trans hs)
    obtain ⟨z, hz, hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty u v
    exact disjoint_left.mp hde
      (((specializes_iff_mem_closure.mpr hz).map WedgeAt.continuous_inl).mem_closed hd hx)
      (((specializes_iff_mem_closure.mpr hz').map WedgeAt.continuous_inl).mem_closed he hy)
  have eq : y = x := (away (h ▸ hs : retractRight y ≠ s)).symm.trans
    ((congrArg inr h).trans (away hs))
  exact disjoint_left.mp hde hx (eq ▸ hy)

/-- Normality suffices for collectionwise normality here when both
summands have countable spread. -/
theorem collectionwise [NormalSpace S] [UltraconnectedSpace A] [CountableSpread A]
    [CountableSpread S] : CollectionwiseNormalSpace W := by
  have : CountableSpread W := spread
  have : NormalSpace W := normal
  exact collectionwiseNormal_of_countableSpread

variable (ha : ∀ x, a ⤳ x)
include ha

/-- On a chain of specialisations the right projection also separates
sets which miss each other's closures. -/
theorem completeNormal [CompletelyNormalSpace S] (hc : ∀ x y : A, x ⤳ y ∨ y ⤳ x) :
    CompletelyNormalSpace W := by
  classical
  constructor
  intro D E hd he
  have key : ∀ {B C : Set W}, Disjoint (closure B) C → Disjoint B (closure C) →
        Disjoint (closure (retractRight '' B)) (retractRight '' C) := by
      intro B C hb hc'
      rw [disjoint_left]
      rintro _ h ⟨z, hz, rfl⟩
      have hz' : z ∈ (closure B)ᶜ := fun h ↦ disjoint_left.mp hb h hz
      let U := if retractRight z = s then (univ : Set S) else {s}ᶜ
      have hu : IsOpen U := by
        unfold U
        split
        · exact isOpen_univ
        exact isClosed_singleton.isOpen_compl
      have hzU : retractRight z ∈ U := by
        unfold U
        split
        · trivial
        exact ‹retractRight z ≠ s›
      have hh := (open_retract ha s) (closure B)ᶜ isClosed_closure.isOpen_compl
      obtain ⟨_, ⟨⟨v, hv, rfl⟩, hvU⟩, x, hx, hxv⟩ := mem_closure_iff.mp h _
        (hh.inter hu) ⟨mem_image_of_mem _ hz', hzU⟩
      by_cases hs : retractRight v = s
      · have hzs : retractRight z = s := by
          by_contra hzs
          exact (show retractRight v ∈ ({s}ᶜ : Set S) by simpa [U, hzs] using hvU) hs
        obtain ⟨u, rfl⟩ := (fibre z).mp hzs
        obtain ⟨w, rfl⟩ := (fibre x).mp (hxv.trans hs)
        rcases hc w u with hwu | huw
        · exact hz' (closure_mono (singleton_subset_iff.mpr hx)
            (hwu.map WedgeAt.continuous_inl).mem_closure)
        exact disjoint_left.mp hc' hx (closure_mono (singleton_subset_iff.mpr hz)
          (huw.map WedgeAt.continuous_inl).mem_closure)
      have eq : x = v := (away (hxv ▸ hs : retractRight x ≠ s)).symm.trans
        ((congrArg inr hxv).trans (away hs))
      exact hv (subset_closure (eq ▸ hx))
  exact separatedNhds_iff_disjoint.mp (separated (separatedNhds_iff_disjoint.mpr
    (CompletelyNormalSpace.completely_normal (key hd he) (key he.symm hd.symm).symm)))

omit [T1Space S] in
/-- The left summand is Lindelöf exactly when the attachment is meta-Lindelöf. -/
theorem metaL [SeparableSpace S] [LindelofSpace S] : MetaLindelofSpace W ↔ LindelofSpace A := by
  have h : DenseRange (inr : S → W) := fun z ↦
    closure_mono (singleton_subset_iff.mpr (mem_range_self _)) (specialises ha z).mem_closure
  have : SeparableSpace W := h.separableSpace WedgeAt.continuous_inr
  constructor
  · intro _
    exact (WedgeAt.lindelofSpace_iff.mp
      (lindelof_of_separable_metaLindelof (X := W))).1
  intro h
  have : LindelofSpace W := WedgeAt.lindelofSpace_iff.mpr ⟨h, inferInstance⟩
  have : ParaLindelofSpace W := para_of_lindelof
  exact meta_of_para

/-- Shrinking forces a common specialisation in the left summand.
Conversely, its existence makes the whole space compact and normal. -/
theorem shrinking [NormalSpace S] [CompactSpace S] : ShrinkingSpace W ↔ HasFocalPoint A := by
  classical
  constructor
  · intro _
    by_contra h
    have h' (x : A) : ∃ U : Set A, IsOpen U ∧ x ∈ U ∧ U ≠ univ := by
      by_contra! hn
      apply h
      refine HasFocalPoint.iff_unique_nhds.mpr ⟨x, fun U hu ↦ ?_⟩
      obtain ⟨V, hv, hvo, hx⟩ := mem_nhds_iff.mp hu
      exact eq_univ_of_univ_subset ((hn V hvo hx) ▸ hv)
    choose V ho hm hp using h'
    let U : A → Set W := fun x ↦ retractLeft ⁻¹' V x
    have hcov : ⋃₀ range U = univ := by
      rw [sUnion_range]
      exact eq_univ_of_forall fun z ↦ mem_iUnion.mpr ⟨retractLeft z, hm _⟩
    obtain ⟨B, hb, hc⟩ := ShrinkingSpace.shrink _ (forall_mem_range.mpr fun x ↦
      (ho x).preimage continuous_retractLeft) hcov
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hc (inl a)
    apply hp x
    refine eq_univ_of_forall fun y ↦ ?_
    have hy : inl y ∈ U x := (hb _ (mem_range_self x)).2
      (closure_mono (singleton_subset_iff.mpr hx) ((ha y).map WedgeAt.continuous_inl).mem_closure)
    simpa only [U, mem_preimage, retractLeft_inl] using hy
  intro _
  have : CompactSpace A := HasFocalPoint.compact
  have : UltraconnectedSpace A := HasFocalPoint.ultraconnected
  have : NormalSpace W := normal
  have : CompactSpace W := ⟨by
    rw [← WedgeAt.range_inl_union_range_inr]
    exact (isCompact_range WedgeAt.continuous_inl).union (isCompact_range WedgeAt.continuous_inr)⟩
  exact shrinking_of_normal_paracompact

omit ha

omit [T1Space S] in
private theorem finite_point [UltraconnectedSpace A] (a : A)
    {m : ℕ} (p : Fin m → A) : ∃ x, ∀ i, p i ⤳ x := by
  suffices ∀ F : Finset (Fin m), ∃ x, ∀ i ∈ F, p i ⤳ x by
    simpa using this Finset.univ
  intro F
  induction F using Finset.induction_on with
  | empty => exact ⟨a, by simp⟩
  | @insert i F _ ih =>
    obtain ⟨x, hx⟩ := ih
    obtain ⟨y, hy, hy'⟩ := UltraconnectedSpace.exists_specializes x (p i)
    refine ⟨y, fun j hj ↦ ?_⟩
    rcases Finset.mem_insert.mp hj with rfl | h
    · exact hy'
    exact (hx _ h).trans hy

/-- If every two points have a common specialisation, one member of any
finite cover contains the left summand. Reserve that label for the entire
exceptional fibre when refining the cover of the right summand. -/
theorem finiteDimension [UltraconnectedSpace A] [FiniteDimensionalSpace S] :
    FiniteDimensionalSpace W := by
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := S)
  refine ⟨n, fun m U ho hu ↦ ?_⟩
  have hc (z : W) : ∃ i, z ∈ U i := mem_iUnion.mp (hu.symm ▸ mem_univ z)
  obtain ⟨k, hk⟩ : ∃ k, ∀ x : A, inl x ∈ U k := by
    by_contra! h
    choose p hp using h
    obtain ⟨x, hx⟩ := finite_point a p
    obtain ⟨i, hi⟩ := hc (inl x)
    exact hp i (((hx i).map WedgeAt.continuous_inl).mem_open (ho i) hi)
  let V : Fin m → Set S := fun i ↦ if i = k then inr ⁻¹' U i else (inr ⁻¹' U i) \ {s}
  have hv (i) : IsOpen (V i) := by
    unfold V
    split
    · exact (ho _).preimage WedgeAt.continuous_inr
    exact ((ho _).preimage WedgeAt.continuous_inr).sdiff isClosed_singleton
  have hV : ⋃ i, V i = univ := by
    refine eq_univ_of_forall fun y ↦ mem_iUnion.mpr ?_
    by_cases hy : y = s
    · exact ⟨k, by simp only [V, ite_true, mem_preimage, hy, inr_base, ← inl_base]; exact hk a⟩
    obtain ⟨i, hi⟩ := hc (inr y)
    refine ⟨i, ?_⟩
    unfold V
    split
    · exact hi
    exact ⟨hi, hy⟩
  obtain ⟨D, hd, hdv, hD, hb⟩ := hn _ V hv hV
  refine ⟨fun i ↦ retractRight ⁻¹' D i, fun i ↦ (hd i).preimage continuous_retractRight, ?_,
    by rw [← preimage_iUnion, hD, preimage_univ], fun z ↦ hb (retractRight z)⟩
  intro i z hz
  have h := hdv i hz
  by_cases hs : retractRight z = s
  · have hi : i = k := by
      by_contra hi
      exact (show retractRight z ∈ (inr ⁻¹' U i) \ {s} by simpa [V, hi] using h).2 hs
    obtain ⟨x, rfl⟩ := (fibre z).mp hs
    exact hi.symm ▸ hk x
  have h' : inr (retractRight z) ∈ U i := by
    unfold V at h
    split at h
    · exact h
    exact h.1
  rwa [away hs] at h'

/-- A closed discrete kernel on the left can be completed by finitely many
points outside that summand. -/
theorem vanDouwen [CompactSpace S] : VanDouwenDSpace W ↔ VanDouwenDSpace A := by
  classical
  have hl : IsClosedEmbedding (inl : A → W) := WedgeAt.isClosedEmbedding_inl isClosed_singleton
  refine ⟨fun h ↦ h.of_closedEmbedding hl, fun h N hn ↦ ?_⟩
  obtain ⟨D, hd, hd', hcov⟩ := h (fun x ↦ inl ⁻¹' N (inl x)) fun x ↦
    ⟨(hn _).1, (hn _).2.preimage WedgeAt.continuous_inl⟩
  let K := (⋃ x ∈ D, N (inl x))ᶜ
  have hk : IsClosed K := (isOpen_biUnion fun x _ ↦ (hn _).2).isClosed_compl
  have hks (z : W) (hz : z ∈ K) : retractRight z ≠ s := by
    intro hh
    obtain ⟨x, rfl⟩ := (fibre z).mp hh
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x :
      x ∈ ⋃ y ∈ D, inl ⁻¹' N (inl y))
    exact hz (mem_iUnion₂.mpr ⟨y, hy, hxy⟩)
  have hc : IsCompact K := (isCompact_range (WedgeAt.continuous_inr (y₀ := s))).of_isClosed_subset
    hk fun z hz ↦ ⟨_, away (hks z hz)⟩
  obtain ⟨F, hf⟩ := hc.elim_finite_subcover (fun x : K ↦ N x.val)
    (fun x ↦ (hn _).2) fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, (hn z).1⟩
  let E := Subtype.val '' (F : Set K)
  have hE : E ⊆ closedPoints W := by
    rintro _ ⟨x, _, rfl⟩
    have eq : {x.val} = (retractRight : W → S) ⁻¹' {retractRight x.val} := by
      ext z
      simp only [mem_singleton_iff, mem_preimage]
      refine ⟨fun h ↦ congrArg _ h, fun h ↦ ?_⟩
      have hne := hks x.val x.property
      exact (away (h ▸ hne : retractRight z ≠ s)).symm.trans
        ((congrArg inr h).trans (away hne))
    change IsClosed ({x.val} : Set W)
    rw [eq]
    exact isClosed_singleton.preimage continuous_retractRight
  have hfin : E.Finite := F.finite_toSet.image _
  have he : IsClosed E := by
    rw [← biUnion_of_singleton E]
    exact hfin.isClosed_biUnion fun _ hx ↦ hE hx
  have hcd := hl.isClosedMap _ hd
  refine ⟨inl '' D ∪ E, hcd.union he,
    (hd'.image hl.isInducing).union (hfin.isDiscrete_of_subset_closedPoints hE) hcd he,
    eq_univ_of_forall fun z ↦ ?_⟩
  by_cases hz : z ∈ K
  · obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp (hf hz)
    exact mem_iUnion₂.mpr ⟨x.val, Or.inr (mem_image_of_mem _ hx), hzx⟩
  obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp (not_not.mp hz)
  exact mem_iUnion₂.mpr ⟨inl x, Or.inl (mem_image_of_mem _ hx), hzx⟩

end TopologyByExample.IndependentProjection.OrderAttach
