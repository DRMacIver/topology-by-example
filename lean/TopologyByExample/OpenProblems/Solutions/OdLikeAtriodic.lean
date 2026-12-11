/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Solutions.DoubleMidset.Reduction
/-!
# Proper triods and atriodicity

Boundary bumping produces a proper triod inside any metric triod. Consequently, a continuum
whose nondegenerate proper subcontinua are arcs is atriodic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
namespace TopologyByExample.OpenProblems.Solutions.OdLike

private theorem no_three_partition {X : Type} [TopologicalSpace X]
    {A B D L R : Set X} (ha : IsOpen A) (hb : IsOpen B) (hd : IsOpen D)
    (hab : Disjoint A B) (had : Disjoint A D) (hbd : Disjoint B D)
    (na : A.Nonempty) (nb : B.Nonempty) (nd : D.Nonempty)
    (hl : IsPreconnected L) (hr : IsPreconnected R)
    (hc : A ∪ B ∪ D = L ∪ R) : False := by
  have split {S : Set X} (hs : IsPreconnected S) (h : S ⊆ L ∪ R) :
      S ⊆ A ∨ S ⊆ B ∨ S ⊆ D := by
    rcases hs.subset_or_subset (ha.union hb) hd (Set.disjoint_union_left.2 ⟨had,hbd⟩)
      (hc ▸ h) with hsab | hsd
    · exact (hs.subset_or_subset ha hb hab hsab).imp_right Or.inl
    · exact Or.inr (Or.inr hsd)
  obtain ⟨a,ha'⟩ := na
  obtain ⟨b,hb'⟩ := nb
  obtain ⟨d,hd'⟩ := nd
  have h1 := split hl subset_union_left
  have h2 := split hr subset_union_right
  have hn (x : X) (hx : x ∈ A ∪ B ∪ D) : x ∈ L ∨ x ∈ R := by change x ∈ L ∪ R; rwa [← hc]
  have h3 := hn a (Or.inl (Or.inl ha'))
  have h4 := hn b (Or.inl (Or.inr hb'))
  have h5 := hn d (Or.inr hd')
  simp only [Set.disjoint_left] at hab had hbd
  grind [Set.Subset]

/-- An arc cannot be a triod: the complement of a subinterval has at most two components. -/
theorem not_triod_of_interval {X : Type} [TopologicalSpace X] (e : X ≃ₜ unitInterval) :
    ¬ IsTriod X := by
  rintro ⟨_, C, A, B, D, hc, hn, _, ha, hb, hd, na, nb, nd, hab, had, hbd, hcover⟩
  let K := e '' C
  have hK := eq_Icc_of_connected_compact (e.isConnected_image.2 hn) (e.isCompact_image.2 hc)
  apply no_three_partition (e.isOpenMap A ha) (e.isOpenMap B hb) (e.isOpenMap D hd)
    (Set.disjoint_image_of_injective e.injective hab)
    (Set.disjoint_image_of_injective e.injective had)
    (Set.disjoint_image_of_injective e.injective hbd)
    (na.image e) (nb.image e) (nd.image e)
    (isPreconnected_Iio (a := sInf K)) (isPreconnected_Ioi (a := sSup K))
  rw [← image_union, ← image_union, hcover, e.image_compl, hK]
  ext t
  change (¬ (_ ≤ t ∧ t ≤ _)) ↔ t < _ ∨ _ < t
  grind



private theorem branch_meets {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    {C A E F : Set X} (hC : IsConnected C) (ha : IsOpen A) (he : IsOpen E)
    (hc : C ∪ A = Eᶜ) (hd : Disjoint C A) (hca : C ∪ A ⊆ F)
    {x a : X} (hx : x ∈ C) (ha' : a ∈ A) : a ∈ connectedComponentIn F x := by
  have hne : A ≠ univ := fun h ↦ disjoint_left.1 hd hx (h ▸ mem_univ x)
  let T := closure (connectedComponentIn A a)
  have hT : T ⊆ C ∪ A := by
    rw [hc]
    apply closure_minimal _ he.isClosed_compl
    exact (connectedComponentIn_subset _ _).trans (hc ▸ subset_union_right)
  obtain ⟨w, hw, hw'⟩ := DoubleMidset.boundary_bumping_open ha hne ha'
  have hwC : w ∈ C := (hT hw).resolve_right hw'
  have hcon : IsPreconnected (C ∪ T) :=
    hC.2.union w hwC hw isPreconnected_connectedComponentIn.closure
  have hsub : C ∪ T ⊆ F :=
    union_subset (subset_union_left.trans hca) (hT.trans hca)
  exact hcon.subset_connectedComponentIn (Or.inl hx) hsub
    (Or.inr (subset_closure (mem_connectedComponentIn ha')))

/-- A metric triod contains a proper triod subcontinuum. -/
theorem proper_triod_of_triod {X : Type} [MetricSpace X] (h : IsTriod X) :
    ∃ S : Set X, IsCompact S ∧ IsConnected S ∧ S ≠ univ ∧ IsTriod S := by
  classical
  obtain ⟨⟨_, hco, hconn, _⟩, C, A, B, D, hCk, hC, ⟨x,hx⟩,
    hA, hB, hD, ⟨a,ha⟩, ⟨b,hb⟩, ⟨d,hd⟩, hab, had, hbd, hcov⟩ := h
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hD d hd
  let Z := Metric.closedBall d (r/2)
  have hZD : Z ⊆ D := (Metric.closedBall_subset_ball (by linarith)).trans hball
  let U := Zᶜ
  have hU : IsOpen U := Metric.isClosed_closedBall.isOpen_compl
  have hdU : d ∉ closure U := by
    rw [show U = Zᶜ from rfl, closure_compl]
    exact fun h ↦ h (mem_interior_iff_mem_nhds.2 (Metric.closedBall_mem_nhds _ (by positivity)))
  have hxU : x ∈ U := by
    intro hz
    have hz' : x ∈ A ∪ B ∪ D := Or.inr (hZD hz)
    exact (hcov ▸ hz' : x ∈ Cᶜ) hx
  let S := connectedComponentIn (closure U) x
  have hxF := subset_closure hxU
  have hSk : IsCompact S := by
    dsimp [S]
    rw [connectedComponentIn_eq_image hxF]
    have := isCompact_iff_compactSpace.1 (isClosed_closure (s := U)).isCompact
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  have hSc := isConnected_connectedComponentIn_iff.2 hxF
  have hProper : S ≠ univ := fun hu ↦
    hdU (connectedComponentIn_subset _ _ (hu ▸ mem_univ d : d ∈ S))
  obtain ⟨w, hwS, _, hwU⟩ := DoubleMidset.boundary_bumping hU
    (fun hu ↦ hdU (subset_closure (hu ▸ mem_univ d))) hxF
  have hwD : w ∈ D := hZD (not_not.mp hwU)
  have hrange : (C ∪ A) ∪ B ⊆ closure U := by
    apply Subset.trans _ subset_closure
    intro z hz hz'
    have hdz := hZD hz'
    have hcz : z ∉ C := by
      have : z ∈ A ∪ B ∪ D := Or.inr hdz
      exact (hcov ▸ this : z ∈ Cᶜ)
    rcases hz with (hz|hz)|hz
    · exact hcz hz
    · exact disjoint_left.1 had hz hdz
    · exact disjoint_left.1 hbd hz hdz
  have heqA : C ∪ A = (B ∪ D)ᶜ := by
    ext z
    have h := Set.ext_iff.mp hcov z
    simp only [mem_union, mem_compl_iff] at *
    grind
  have heqB : C ∪ B = (A ∪ D)ᶜ := by
    ext z
    have h := Set.ext_iff.mp hcov z
    simp only [mem_union, mem_compl_iff] at *
    grind
  have hCA : Disjoint C A := Set.disjoint_left.2 fun z hz hz' ↦
    (hcov ▸ (Or.inl (Or.inl hz') : z ∈ A ∪ B ∪ D) : z ∈ Cᶜ) hz
  have hCB : Disjoint C B := Set.disjoint_left.2 fun z hz hz' ↦
    (hcov ▸ (Or.inl (Or.inr hz') : z ∈ A ∪ B ∪ D) : z ∈ Cᶜ) hz
  have haS : a ∈ S := branch_meets hC hA (hB.union hD) heqA hCA
    (subset_union_left.trans hrange) hx ha
  have hbS : b ∈ S := branch_meets hC hB (hA.union hD) heqB hCB
    (by grind [Set.Subset]) hx hb
  have hCS : C ⊆ S := hC.2.subset_connectedComponentIn hx
    (subset_union_left.trans (subset_union_left.trans hrange))
  have hpre : IsPreconnected (Subtype.val ⁻¹' C : Set S) := by
    apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
    rw [Subtype.image_preimage_coe, inter_eq_right.mpr hCS]
    exact hC.2
  have := isCompact_iff_compactSpace.1 hSk
  have := Subtype.connectedSpace hSc
  have had' : a ≠ w := fun e ↦ disjoint_left.1 had (e ▸ ha) hwD
  have : Nontrivial S := ⟨⟨⟨a,haS⟩, ⟨w,hwS⟩, fun e ↦ had' (congrArg Subtype.val e)⟩⟩
  exact ⟨S, hSk, hSc, hProper, ⟨inferInstance,inferInstance,inferInstance,inferInstance⟩,
    Subtype.val ⁻¹' C, Subtype.val ⁻¹' A, Subtype.val ⁻¹' B, Subtype.val ⁻¹' D,
    hSk.isClosed.isClosedEmbedding_subtypeVal.isCompact_preimage hCk,
    ⟨⟨⟨x,hCS hx⟩, hx⟩, hpre⟩, ⟨⟨x,hCS hx⟩, hx⟩,
    hA.preimage continuous_subtypeVal, hB.preimage continuous_subtypeVal,
    hD.preimage continuous_subtypeVal,
    ⟨⟨a,haS⟩, ha⟩, ⟨⟨b,hbS⟩, hb⟩, ⟨⟨w,hwS⟩, hwD⟩,
    hab.preimage _, had.preimage _, hbd.preimage _,
    congrArg (Subtype.val ⁻¹' · : Set X → Set S) hcov⟩


/-- A metric continuum whose proper nondegenerate subcontinua are arcs is atriodic. -/
theorem atriodic_of_proper_subcontinua_arcs {X : Type} [MetricSpace X] (hc : IsContinuum X)
    (h : ∀ K : Set X, IsCompact K → IsConnected K → K.Nontrivial → K ≠ univ →
      Nonempty (↥K ≃ₜ unitInterval)) : IsAtriodicContinuum X := by
  refine ⟨hc, fun K _ _ htr ↦ ?_⟩
  obtain ⟨S, hk, hn, hp, ht⟩ := proper_triod_of_triod htr
  let L := Subtype.val '' S
  have hntr : Nontrivial S := ht.1.1
  have hS : S.Nontrivial := Set.nontrivial_coe_sort.mp hntr
  have hL : L.Nontrivial := hS.image Subtype.val_injective
  have hproper : L ≠ univ := by
    intro hu
    apply hp
    apply eq_univ_of_forall
    intro k
    obtain ⟨s, hs, he⟩ : (k : X) ∈ L := hu ▸ mem_univ _
    exact Subtype.val_injective he ▸ hs
  obtain ⟨e⟩ := h L (hk.image continuous_subtypeVal) (hn.image _ continuous_subtypeVal.continuousOn)
    hL hproper
  exact not_triod_of_interval ((Topology.IsEmbedding.subtypeVal.homeomorphImage S).trans e) ht

/-- Young’s condition on subcontinua gives the atriodicity in the Cook–Ingram–Lelek question. -/
theorem young_implies_four_triod :
    Opit1GeneralContinuaAlgCp.YoungProperSubcontinuaArcsSimpleFourOdNotTriodLike →
    Opit1GeneralContinuaAlgCp.CookIngramLelekAtriodicSimpleFourOdNotTriodLike := by
  rintro ⟨X, m, h₄, h₃, ha⟩
  exact ⟨X, m, atriodic_of_proper_subcontinua_arcs h₄.1.1 ha, h₄, h₃⟩

assert_standard_axioms young_implies_four_triod
end TopologyByExample.OpenProblems.Solutions.OdLike
