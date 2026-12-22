/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SameOpens
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.OmegaGroupable
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Cardinals.Basic
import all TopologyByExample.Theorems.CoverGames

/-!
# Covering, network and hereditary properties of the Kolmogorov quotient

A space and its Kolmogorov quotient have the same open sets. Each property below is proved to pass
along any pair of maps with this feature (`SameOpens`), which gives both directions at once.

Hereditary properties use two further facts: such a pair induces a homeomorphism of Kolmogorov
quotients (`SameOpens.quotientHomeomorph`), and every subspace of one side is paired in the same way
with a subspace of the other (`SameOpens.subspace`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function Filter Cardinal

universe u

namespace TopologyByExample

open Cardinals

namespace SameOpens

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {g : Y → X}

/-- Maps with the same open sets induce a homeomorphism of Kolmogorov quotients. -/
noncomputable def quotientHomeomorph (h : SameOpens f g) :
    SeparationQuotient X ≃ₜ SeparationQuotient Y where
  toFun := SeparationQuotient.lift (fun x ↦ SeparationQuotient.mk (f x)) fun _ _ hxy ↦
    SeparationQuotient.mk_eq_mk.mpr (hxy.map h.left)
  invFun := SeparationQuotient.lift (fun y ↦ SeparationQuotient.mk (g y)) fun _ _ hxy ↦
    SeparationQuotient.mk_eq_mk.mpr (hxy.map h.right)
  left_inv z := by
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
    exact SeparationQuotient.mk_eq_mk.mpr (h.symm.inseparable x)
  right_inv z := by
    obtain ⟨y, rfl⟩ := SeparationQuotient.surjective_mk z
    exact SeparationQuotient.mk_eq_mk.mpr (h.inseparable y)
  continuous_toFun := SeparationQuotient.continuous_lift
    (SeparationQuotient.continuous_mk.comp h.left)
  continuous_invFun := SeparationQuotient.continuous_lift
    (SeparationQuotient.continuous_mk.comp h.right)

/-- Every subspace of `Y` has the same open sets as a subspace of `X`. -/
theorem subspace (h : SameOpens f g) (A : Set Y) :
    ∃ (σ : g '' A → A) (e : A → g '' A), SameOpens σ e := by
  choose σ hσA hσ using fun b : g '' A ↦ b.property
  let e : A → g '' A := fun a ↦ ⟨g a, mem_image_of_mem g a.property⟩
  refine ⟨fun b ↦ ⟨σ b, hσA b⟩, e, ⟨?_, ?_, ?_, ?_⟩⟩
  · refine continuous_def.mpr fun U hU ↦ ?_
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
    have : (fun b : g '' A ↦ (⟨σ b, hσA b⟩ : A)) ⁻¹' (Subtype.val ⁻¹' W) =
        Subtype.val ⁻¹' (f ⁻¹' W) := by
      ext b
      change σ b ∈ W ↔ (b : X) ∈ f ⁻¹' W
      rw [← hσ b, ← mem_preimage (f := g), h.preimage_right W hW]
    exact this ▸ (hW.preimage h.left).preimage continuous_subtypeVal
  · exact (h.right.comp continuous_subtypeVal).subtype_mk _
  · intro U hU
    ext a
    have hi : Inseparable (⟨σ (e a), hσA (e a)⟩ : A) a :=
      subtype_inseparable_iff _ _ |>.mpr (h.symm.isInducing.inseparable_iff.mp
        (Inseparable.of_eq (hσ (e a))))
    exact hi.mem_open_iff hU
  · intro U _
    ext b
    have : e ⟨σ b, hσA b⟩ = b := Subtype.ext (hσ b)
    change e ⟨σ b, hσA b⟩ ∈ U ↔ b ∈ U
    rw [this]

/-- A property passing between spaces with the same open sets, and holding for all subspaces of
`X`, holds for all subspaces of `Y`. -/
theorem forall_subtype {P : ∀ (X : Type u) [TopologicalSpace X], Prop}
    (hP : ∀ {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {g : Y → X},
      SameOpens f g → P X → P Y) (h : SameOpens f g) (hX : ∀ B : Set X, P B) (A : Set Y) :
    P A := by
  obtain ⟨σ, e, he⟩ := h.subspace A
  exact hP he (hX _)

private theorem refinable (h : SameOpens f g) {P : (ℕ → Set (Set X)) → Prop}
    {Q : (ℕ → Set (Set Y)) → Prop} (hX : CoverRefinable X P)
    (hp : ∀ V : ℕ → Set (Set X), P V → Q (fun n ↦ preimage g '' V n)) : CoverRefinable Y Q := by
  constructor
  intro A ho hc
  obtain ⟨V, hv, hpv⟩ := hX.refineCover (preimage f '' A)
    (by rintro _ ⟨a, ha, rfl⟩; exact (ho a ha).preimage h.left)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨_, fun n ↦ ⟨?_, ?_, ?_⟩, hp V hpv⟩
  · rintro _ ⟨v, hv', rfl⟩
    exact ((hv n).isOpen v hv').preimage h.right
  · rw [sUnion_image, ← preimage_sUnion, (hv n).cover, preimage_univ]
  · rintro _ ⟨v, hv', rfl⟩
    obtain ⟨_, ⟨a, ha, rfl⟩, hsub⟩ := (hv n).refines v hv'
    exact ⟨a, ha, (preimage_mono hsub).trans (h.preimage_right a (ho a ha)).subset⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem atPoint (g : Y → X) (V : Set (Set X)) (y : Y) :
    {w ∈ preimage g '' V | y ∈ w} ⊆ preimage g '' {v ∈ V | g y ∈ v} := by
  rintro _ ⟨⟨v, hv, rfl⟩, hy⟩
  exact ⟨v, ⟨hv, hy⟩, rfl⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem meeting (g : Y → X) (V : Set (Set X)) (t : Set X) :
    {w ∈ preimage g '' V | (w ∩ g ⁻¹' t).Nonempty} ⊆
      preimage g '' {v ∈ V | (v ∩ t).Nonempty} := by
  rintro _ ⟨⟨v, hv, rfl⟩, y, hy, ht⟩
  exact ⟨v, ⟨hv, g y, hy, ht⟩, rfl⟩

/-- Meta-Lindelöfness depends only on the open sets. -/
theorem metaLindelofSpace (h : SameOpens f g) (hX : MetaLindelofSpace X) : MetaLindelofSpace Y :=
  h.refinable hX fun _ hv y ↦ ((hv (g y)).image _).mono (atPoint g _ y)

/-- Para-Lindelöfness depends only on the open sets. -/
theorem paraLindelofSpace (h : SameOpens f g) (hX : ParaLindelofSpace X) : ParaLindelofSpace Y :=
  h.refinable hX fun V hv y ↦ by
    obtain ⟨t, ht, hc⟩ := hv (g y)
    exact ⟨_, h.right.continuousAt ht, (hc.image _).mono (meeting g _ t)⟩

/-- Strong paracompactness depends only on the open sets. -/
theorem stronglyParacompactSpace (h : SameOpens f g) (hX : StronglyParacompactSpace X) :
    StronglyParacompactSpace Y :=
  h.refinable hX fun V hv ↦ by
    rintro _ ⟨t, ht, rfl⟩
    exact ((hv t ht).image _).subset (meeting g _ t)

/-- Ultraparacompactness depends only on the open sets. -/
theorem ultraparacompactSpace (h : SameOpens f g) (hX : UltraparacompactSpace X) :
    UltraparacompactSpace Y :=
  h.refinable hX fun _ hv y ↦ ((hv (g y)).image _).anti (atPoint g _ y)

/-- Subparacompactness depends only on the open sets. -/
theorem subparacompactSpace (h : SameOpens f g) (hX : SubparacompactSpace X) :
    SubparacompactSpace Y :=
  h.refinable hX fun _ hv y ↦ by
    obtain ⟨n, hn⟩ := hv (g y)
    exact ⟨n, (hn.image _).anti (atPoint g _ y)⟩

/-- Submetacompactness depends only on the open sets. -/
theorem submetacompactSpace (h : SameOpens f g) (hX : SubmetacompactSpace X) :
    SubmetacompactSpace Y :=
  h.refinable hX fun _ hv y ↦ by
    obtain ⟨n, hn⟩ := hv (g y)
    exact ⟨n, (hn.image _).subset (atPoint g _ y)⟩

/-- The shrinking property depends only on the open sets. -/
theorem shrinkingSpace (h : SameOpens f g) [ShrinkingSpace X] : ShrinkingSpace Y := by
  constructor
  intro A ho hc
  obtain ⟨W, hW, hcov⟩ := ShrinkingSpace.shrink (preimage f '' A)
    (by rintro _ ⟨a, ha, rfl⟩; exact (ho a ha).preimage h.left)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨fun a ↦ g ⁻¹' W (f ⁻¹' a), fun a ha ↦ ?_, fun y ↦ ?_⟩
  · have hw := hW _ (mem_image_of_mem _ ha)
    refine ⟨hw.1.preimage h.right, (h.right.closure_preimage_subset _).trans ?_⟩
    exact (preimage_mono hw.2).trans (h.preimage_right a (ho a ha)).subset
  · obtain ⟨_, ⟨a, ha, rfl⟩, hy⟩ := hcov (g y)
    exact ⟨a, ha, hy⟩

open CoverGames in
private theorem target_image {k : Kind} {f : X → Y} (hf : Continuous f)
    {K : Set X} (h : k.target K) : k.target (f '' K) := by
  cases k with
  | point =>
    obtain ⟨x, rfl⟩ := h
    exact ⟨f x, image_singleton⟩
  | omega => exact Set.Finite.image f h
  | compact => exact IsCompact.image h hf

/-- The countable subcover properties (Lindelöf, ω-Lindelöf and k-Lindelöf) depend only on the
open sets. -/
theorem countableSubcover (h : SameOpens f g) (k : CoverGames.Kind)
    [CoverGames.CountableSubcover k X] : CoverGames.CountableSubcover k Y := by
  constructor
  intro U hu
  have legal : CoverGames.Legal k (preimage f '' U) := by
    refine ⟨hu.1.image _, ?_, ?_, ?_⟩
    · rintro _ ⟨u, hm, rfl⟩
      exact (hu.2.1 u hm).preimage h.left
    · rintro hk ⟨u, hm, hu'⟩
      apply hu.2.2.1 hk
      have htop := h.preimage_right u (hu.2.1 u hm)
      rw [hu', preimage_univ] at htop
      exact htop.symm ▸ hm
    · intro K hK
      obtain ⟨u, hm, hs⟩ := hu.2.2.2 _ (target_image h.left hK)
      exact ⟨_, mem_image_of_mem _ hm, image_subset_iff.mp hs⟩
  obtain ⟨V, hVs, hVc, hV⟩ := CoverGames.CountableSubcover.out (k := k) _ legal
  refine ⟨preimage g '' V, ?_, hVc.image _, fun K hK ↦ ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨u, hm, rfl⟩ := hVs hv
    rwa [h.preimage_right u (hu.2.1 u hm)]
  · obtain ⟨v, hv, hs⟩ := hV _ (target_image h.right hK)
    exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mp hs⟩

/-- Being a countable union of relatively compact sets depends only on the open sets. -/
theorem sigmaRelative (h : SameOpens f g) [CoverGames.SigmaRelative X] :
    CoverGames.SigmaRelative Y := by
  obtain ⟨s, hu, hs⟩ := CoverGames.SigmaRelative.out (X := X)
  refine ⟨fun n ↦ g ⁻¹' s n, by rw [← preimage_iUnion, hu, preimage_univ], fun n U hU ↦ ?_⟩
  have legal : CoverGames.Legal .point (preimage f '' U) := by
    refine ⟨hU.1.image _, ?_, fun hk ↦ absurd rfl hk, ?_⟩
    · rintro _ ⟨u, hm, rfl⟩
      exact (hU.2.1 u hm).preimage h.left
    · intro K hK
      obtain ⟨u, hm, hsub⟩ := hU.2.2.2 _ (target_image h.left hK)
      exact ⟨_, mem_image_of_mem _ hm, image_subset_iff.mp hsub⟩
  obtain ⟨V, hVs, hVf, hV⟩ := hs n _ legal
  refine ⟨preimage g '' V, ?_, hVf.image _, fun y hy ↦ ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨u, hm, rfl⟩ := hVs hv
    rwa [h.preimage_right u (hU.2.1 u hm)]
  · obtain ⟨v, hv, hm⟩ := mem_sUnion.mp (hV hy)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hv, hm⟩

/-- Weak Lindelöfness depends only on the open sets. -/
theorem weaklyLindelofSpace (h : SameOpens f g) [WeaklyLindelofSpace X] :
    WeaklyLindelofSpace Y := by
  constructor
  intro U ho hc
  obtain ⟨V, hVs, hVc, hd⟩ := WeaklyLindelofSpace.out (preimage f '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (ho u hu).preimage h.left)
    (by rw [sUnion_image, ← preimage_sUnion, hc, preimage_univ])
  refine ⟨preimage g '' V, ?_, hVc.image _, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨u, hu, rfl⟩ := hVs hv
    rwa [h.preimage_right u (ho u hu)]
  · refine dense_iff_inter_open.mpr fun W hW ⟨y, hy⟩ ↦ ?_
    have hne : (f ⁻¹' W).Nonempty :=
      ⟨g y, show y ∈ g ⁻¹' (f ⁻¹' W) by rwa [h.preimage_right W hW]⟩
    obtain ⟨x, hxW, hx⟩ := hd.inter_open_nonempty _ (hW.preimage h.left) hne
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp hx
    obtain ⟨u, hu, rfl⟩ := hVs hv
    refine ⟨f x, hxW, mem_sUnion.mpr ⟨_, mem_image_of_mem _ hv, ?_⟩⟩
    rw [h.preimage_right u (ho u hu)]
    exact hxv

open SelectionPrinciples in
/-- The property that every open ω-cover has a groupable ω-subcover depends only on the open
sets. -/
theorem omegaChooseGroupable (h : SameOpens f g) (hX : OmegaChooseGroupable X) :
    OmegaChooseGroupable Y := by
  classical
  intro U hU
  obtain ⟨⟨⟨hne, hcov, huniv⟩, ho⟩, homega⟩ := hU
  have hopen : ∀ v ∈ preimage f '' U, IsOpen v := by
    rintro _ ⟨u, hu, rfl⟩
    exact (ho u hu).preimage h.left
  have hpull : preimage f '' U ∈ omegaCovers X := by
    refine ⟨⟨⟨hne.image _, fun x ↦ ?_, ?_⟩, hopen⟩, ⟨⟨hne.image _, fun x ↦ ?_, ?_⟩, ?_⟩⟩
    · obtain ⟨u, hu, hx⟩ := hcov (f x)
      exact ⟨_, mem_image_of_mem _ hu, hx⟩
    · rintro ⟨u, hu, he⟩
      have htop := h.preimage_right u (ho u hu)
      rw [he, preimage_univ] at htop
      exact huniv (htop.symm ▸ hu)
    · obtain ⟨u, hu, hx⟩ := hcov (f x)
      exact ⟨_, mem_image_of_mem _ hu, hx⟩
    · rintro ⟨u, hu, he⟩
      have htop := h.preimage_right u (ho u hu)
      rw [he, preimage_univ] at htop
      exact huniv (htop.symm ▸ hu)
    · intro F
      obtain ⟨u, hu, hF⟩ := homega.finite_subset (F.image f)
      rw [Finset.coe_image, image_subset_iff] at hF
      exact ⟨_, mem_image_of_mem _ hu, hF⟩
  obtain ⟨V, hVU, hVo, B, hB, hdis, hunion, hfin⟩ := hX _ hpull
  have hVopen : ∀ v ∈ V, IsOpen v := fun v hv ↦ hopen v (hVU hv)
  have hsub : preimage g '' V ⊆ U := by
    rintro _ ⟨v, hv, rfl⟩
    obtain ⟨u, hu, rfl⟩ := hVU hv
    rwa [h.preimage_right u (ho u hu)]
  have hVne : (preimage g '' V).Nonempty := hVo.1.toIsCover.nonempty.image _
  have hcovV : ∀ y, ∃ u ∈ preimage g '' V, y ∈ u := fun y ↦ by
    obtain ⟨v, hv, hy⟩ := hVo.1.toIsCover.covers (g y)
    exact ⟨_, mem_image_of_mem _ hv, hy⟩
  have hnot : Set.univ ∉ preimage g '' V := fun hm ↦ huniv (hsub hm)
  have hfinV : ∀ F : Finset Y, ∀ᶠ n in atTop, ∃ u ∈ preimage g '' B n, (F : Set Y) ⊆ u := by
    intro F
    filter_upwards [hfin (F.image g)] with n hn
    obtain ⟨v, hv, hF⟩ := hn
    rw [Finset.coe_image, image_subset_iff] at hF
    exact ⟨_, mem_image_of_mem _ hv, hF⟩
  have hom : preimage g '' V ∈ omegaCovers Y := by
    refine ⟨⟨⟨hVne, hcovV, hnot⟩, fun w hw ↦ (ho w (hsub hw))⟩, ⟨⟨hVne, hcovV, hnot⟩, ?_⟩⟩
    intro F
    obtain ⟨n, v, hv, hF⟩ := (hfinV F).exists
    refine ⟨v, ?_, hF⟩
    obtain ⟨w, hw, rfl⟩ := hv
    exact mem_image_of_mem _ (hunion ▸ mem_iUnion.mpr ⟨n, hw⟩)
  refine ⟨_, hsub, hom, fun n ↦ preimage g '' B n,
    fun n ↦ ⟨(hB n).1.image _, (hB n).2.image _⟩, ?_, by rw [← image_iUnion, hunion], hfinV⟩
  intro i j hij
  rw [Set.disjoint_left]
  rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
  have haV : a ∈ V := hunion ▸ mem_iUnion.mpr ⟨i, ha⟩
  have hbV : b ∈ V := hunion ▸ mem_iUnion.mpr ⟨j, hb⟩
  have : a = b := by
    rw [← h.preimage_left a (hVopen a haV), ← hab, h.preimage_left b (hVopen b hbV)]
  exact Set.disjoint_left.mp (hdis hij) ha (this ▸ hb)

/-- Compactness of the closures of countable sets depends only on the open sets. -/
theorem omegaBounded (h : SameOpens f g)
    (hX : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    ∀ s : Set Y, s.Countable → IsCompact (closure s) := by
  intro s hs
  have hK := (hX _ (hs.image g)).image h.left
  rw [h.closure_preimage] at hK
  refine isCompact_of_finite_subcover fun U hU hc ↦ ?_
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hU ((image_preimage_subset _ _).trans hc)
  refine ⟨t, fun y hy ↦ ?_⟩
  have hy' : f (g y) ∈ closure s := ((h.inseparable y).mem_closed_iff isClosed_closure).mpr hy
  have hm := ht (mem_image_of_mem f (show g y ∈ f ⁻¹' closure s from hy'))
  exact ((h.inseparable y).mem_open_iff (isOpen_biUnion fun i _ ↦ hU i)).mp hm

/-- Collectionwise normality depends only on the open sets. -/
theorem collectionwiseNormalSpace (h : SameOpens f g) [CollectionwiseNormalSpace X] :
    CollectionwiseNormalSpace Y := by
  constructor
  intro S hc hd
  let F (s : S) : Set X := f ⁻¹' s.val
  have hF : IsDiscreteFamily F := by
    intro x
    obtain ⟨U, ho, hx, hU⟩ := hd (f x)
    refine ⟨f ⁻¹' U, ho.preimage h.left, hx, fun i j ⟨a, ha⟩ ⟨b, hb⟩ ↦ ?_⟩
    exact hU i j ⟨f a, ha⟩ ⟨f b, hb⟩
  have hinj : Injective F := fun s t hst ↦ Subtype.ext <| by
    rw [← h.preimage_closed (hc _ s.property), ← h.preimage_closed (hc _ t.property)]
    exact congrArg (preimage g) hst
  obtain ⟨U, ho, hs, hdis⟩ := CollectionwiseNormalSpace.expand (range F)
    (by rintro _ ⟨s, rfl⟩; exact (hc _ s.property).preimage h.left) hF.on_range
  refine ⟨fun s ↦ g ⁻¹' U ⟨F s, mem_range_self s⟩, fun s ↦ (ho _).preimage h.right,
    fun s y hy ↦ hs ⟨F s, mem_range_self s⟩ ?_, fun s t hst ↦ ?_⟩
  · change y ∈ g ⁻¹' (f ⁻¹' s.val)
    rwa [h.preimage_closed (hc _ s.property)]
  · exact (hdis fun e ↦ hst (hinj (congrArg Subtype.val e))).preimage g

/-- Strong collectionwise normality depends only on the open sets. -/
theorem stronglyCollectionwiseNormalSpace (h : SameOpens f g)
    [StronglyCollectionwiseNormalSpace X] : StronglyCollectionwiseNormalSpace Y := by
  constructor
  intro R hR
  -- Relate two points of `X` when every pair of points indistinguishable from their images is
  -- related; this is still a neighbourhood of the diagonal.
  obtain ⟨S, hS, hroot⟩ := StronglyCollectionwiseNormalSpace.root
    (fun a b : X ↦ ∀ y y', Inseparable (f a) y → Inseparable (f b) y' → R y y') fun x ↦ by
      obtain ⟨U, ho, hx, hU⟩ := hR (f x)
      exact ⟨f ⁻¹' U, ho.preimage h.left, hx, fun a ha b hb y y' hy hy' ↦
        hU y ((hy.mem_open_iff ho).mp ha) y' ((hy'.mem_open_iff ho).mp hb)⟩
  refine ⟨fun a b ↦ S (g a) (g b), fun y ↦ ?_, fun x y z hxy hyz ↦
    hroot _ _ _ hxy hyz x z (h.inseparable x) (h.inseparable z)⟩
  obtain ⟨U, ho, hx, hU⟩ := hS (g y)
  exact ⟨g ⁻¹' U, ho.preimage h.right, hx, fun a ha b hb ↦ hU _ ha _ hb⟩

/-- Noetherianity depends only on the open sets. -/
theorem noetherianSpace (h : SameOpens f g) [NoetherianSpace X] : NoetherianSpace Y :=
  h.symm.isInducing.noetherianSpace

/-- Hereditary Lindelöfness depends only on the open sets. -/
theorem hereditarilyLindelofSpace (h : SameOpens f g) [HereditarilyLindelofSpace X] :
    HereditarilyLindelofSpace Y :=
  ⟨fun _ _ ↦ h.symm.isInducing.isLindelof_iff.mpr (HereditarilyLindelofSpace.isLindelof _)⟩

/-- Developability depends only on the open sets. -/
theorem developable (h : SameOpens f g) [Develop.Developable X] : Develop.Developable Y := by
  obtain ⟨V, hV, hs⟩ := Develop.Developable.out (X := X)
  refine ⟨fun n y ↦ g ⁻¹' V n (g y),
    fun n y ↦ ⟨(hV n (g y)).1.preimage h.right, (hV n (g y)).2⟩, fun y U hU ↦ ?_⟩
  obtain ⟨W, hWU, hW, hy⟩ := mem_nhds_iff.mp hU
  have hm : g y ∈ f ⁻¹' W := show y ∈ g ⁻¹' (f ⁻¹' W) by rwa [h.preimage_right W hW]
  obtain ⟨n, hn⟩ := hs (g y) _ ((hW.preimage h.left).mem_nhds hm)
  exact ⟨n, fun z hz ↦ ((preimage_mono (hn (g z) hz)).trans
    (h.preimage_right W hW).subset).trans hWU⟩

private theorem isNetwork (h : SameOpens f g) {N : Set (Set X)} (hN : IsNetwork N) :
    IsNetwork (preimage g '' N) := by
  intro y U ho hy
  have hm : g y ∈ f ⁻¹' U := show y ∈ g ⁻¹' (f ⁻¹' U) by rwa [h.preimage_right U ho]
  obtain ⟨n, hn, hyn, hsub⟩ := hN (g y) _ (ho.preimage h.left) hm
  exact ⟨_, mem_image_of_mem _ hn, hyn,
    (preimage_mono hsub).trans (h.preimage_right U ho).subset⟩

private theorem isKNetwork (h : SameOpens f g) {N : Set (Set X)} (hN : IsKNetwork N) :
    IsKNetwork (preimage g '' N) := by
  intro K hK U ho hKU
  have hsub : g '' K ⊆ f ⁻¹' U := image_subset_iff.mpr
    (hKU.trans (h.preimage_right U ho).symm.subset)
  obtain ⟨F, hFN, hf, hc, hu⟩ := hN _ (hK.image h.right) _ (ho.preimage h.left) hsub
  refine ⟨preimage g '' F, image_mono hFN, hf.image _, ?_, ?_⟩
  · rw [sUnion_image, ← preimage_sUnion]
    exact image_subset_iff.mp hc
  · rw [sUnion_image, ← preimage_sUnion]
    exact (preimage_mono hu).trans (h.preimage_right U ho).subset

private theorem locallyFinite_preimage_image (h : SameOpens f g) {B : Set (Set X)}
    (hB : LocallyFinite (fun b : B ↦ (b : Set X))) :
    LocallyFinite (fun b : preimage g '' B ↦ (b : Set Y)) := by
  intro y
  obtain ⟨t, ht, hf⟩ := hB (g y)
  refine ⟨g ⁻¹' t, h.right.continuousAt ht,
    (hf.image fun b : B ↦ (⟨g ⁻¹' b, mem_image_of_mem _ b.property⟩ : preimage g '' B)).subset ?_⟩
  rintro ⟨_, b, hb, rfl⟩ ⟨z, hz, hzt⟩
  exact ⟨⟨b, hb⟩, ⟨g z, hz, hzt⟩, rfl⟩

/-- Having a countable network depends only on the open sets. -/
theorem countableNetwork (h : SameOpens f g) [CountableNetwork X] : CountableNetwork Y := by
  obtain ⟨N, hc, hN⟩ := CountableNetwork.out (X := X)
  exact ⟨_, hc.image _, h.isNetwork hN⟩

/-- Having a countable k-network depends only on the open sets. -/
theorem countableKNetwork (h : SameOpens f g) [CountableKNetwork X] : CountableKNetwork Y := by
  obtain ⟨N, hc, hN⟩ := CountableKNetwork.out (X := X)
  exact ⟨_, hc.image _, h.isKNetwork hN⟩

/-- Having a σ-locally finite network depends only on the open sets. -/
theorem sigmaLocallyFiniteNetwork (h : SameOpens f g) [SigmaLocallyFiniteNetwork X] :
    SigmaLocallyFiniteNetwork Y := by
  obtain ⟨B, hN, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  refine ⟨fun n ↦ preimage g '' B n, ?_, fun n ↦ h.locallyFinite_preimage_image (hf n)⟩
  rw [← image_iUnion]
  exact h.isNetwork hN

/-- Having a σ-locally finite k-network depends only on the open sets. -/
theorem sigmaLocallyFiniteKNetwork (h : SameOpens f g) [SigmaLocallyFiniteKNetwork X] :
    SigmaLocallyFiniteKNetwork Y := by
  obtain ⟨B, hN, hf⟩ := SigmaLocallyFiniteKNetwork.out (X := X)
  refine ⟨fun n ↦ preimage g '' B n, ?_, fun n ↦ h.locallyFinite_preimage_image (hf n)⟩
  rw [← image_iUnion]
  exact h.isKNetwork hN

/-- Countable spread depends only on the open sets. -/
theorem countableSpread (h : SameOpens f g) [CountableSpread X] : CountableSpread Y := by
  constructor
  intro s hs
  have : DiscreteTopology s := hs.to_subtype
  have hinj : InjOn g s := fun a ha b hb hab ↦ by
    have hi : Inseparable (⟨a, ha⟩ : s) ⟨b, hb⟩ :=
      subtype_inseparable_iff _ _ |>.mpr
        (h.symm.isInducing.inseparable_iff.mp (Inseparable.of_eq hab))
    exact congrArg Subtype.val hi.eq
  exact countable_of_injective_of_countable_image hinj
    (CountableSpread.out _ (hs.image h.symm.isInducing))

/-- The density, floored at `ℵ₀`, depends only on the open sets. -/
theorem density_le (h : SameOpens f g) : Cardinals.density Y ≤ Cardinals.density X := by
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density X
  have hd : Dense (f '' D) := dense_iff_inter_open.mpr fun W hW ⟨y, hy⟩ ↦ by
    have hne : (f ⁻¹' W).Nonempty :=
      ⟨g y, show y ∈ g ⁻¹' (f ⁻¹' W) by rwa [h.preimage_right W hW]⟩
    obtain ⟨x, hx, hxD⟩ := hD.inter_open_nonempty _ (hW.preimage h.left) hne
    exact ⟨f x, hx, mem_image_of_mem _ hxD⟩
  exact (Cardinals.density_le_iff (Cardinals.aleph0_le_density X)).mpr
    ⟨_, hd, mk_image_le.trans hc⟩

/-- Having a base of size at most `𝔠` depends only on the open sets. -/
theorem weightAtMostContinuum (h : SameOpens f g) [WeightAtMostContinuum X] :
    WeightAtMostContinuum Y := by
  obtain ⟨B, hB, hc⟩ := WeightAtMostContinuum.out (X := X)
  exact ⟨_, h.symm.isInducing.isTopologicalBasis hB, mk_image_le.trans hc⟩

/-- The `Gδ` space property depends only on the open sets. -/
theorem gDeltaSpace (h : SameOpens f g) [GDeltaSpace X] : GDeltaSpace Y :=
  GDeltaSpace.of_isInducing h.symm.isInducing

/-- A property of spaces that is preserved by homeomorphisms and agrees on a space and its
Kolmogorov quotient passes between spaces with the same open sets. -/
theorem transfer {P : ∀ (X : Type u) [TopologicalSpace X], Prop}
    (hq : ∀ (X : Type u) [TopologicalSpace X], P (SeparationQuotient X) ↔ P X)
    (he : ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y], X ≃ₜ Y → P X → P Y)
    (h : SameOpens f g) (hX : P X) : P Y :=
  (hq Y).mp (he _ _ h.quotientHomeomorph ((hq X).mpr hX))

/-- Paracompactness depends only on the open sets. -/
theorem paracompactSpace (h : SameOpens f g) [ParacompactSpace X] : ParacompactSpace Y :=
  h.transfer (P := fun X _ ↦ ParacompactSpace X)
    (fun _ _ ↦ KolmogorovQuotient.paracompactSpace_iff)
    (fun _ _ _ _ e _ ↦ e.symm.isClosedEmbedding.paracompactSpace) inferInstance

/-- Separability depends only on the open sets. -/
theorem separableSpace (h : SameOpens f g) [SeparableSpace X] : SeparableSpace Y :=
  h.transfer (P := fun X _ ↦ SeparableSpace X)
    (fun _ _ ↦ KolmogorovQuotient.separableSpace_iff)
    (fun _ _ _ _ e _ ↦ e.surjective.denseRange.separableSpace e.continuous) inferInstance

end SameOpens

namespace KolmogorovQuotient

variable {X : Type u} [TopologicalSpace X]

/-- Meta-Lindelöfness is invariant under the Kolmogorov quotient. -/
theorem metaLindelofSpace_iff :
    MetaLindelofSpace (SeparationQuotient X) ↔ MetaLindelofSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ MetaLindelofSpace Y) (fun h ↦ h.metaLindelofSpace) X

/-- Para-Lindelöfness is invariant under the Kolmogorov quotient. -/
theorem paraLindelofSpace_iff :
    ParaLindelofSpace (SeparationQuotient X) ↔ ParaLindelofSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ ParaLindelofSpace Y) (fun h ↦ h.paraLindelofSpace) X

/-- The shrinking property is invariant under the Kolmogorov quotient. -/
theorem shrinkingSpace_iff :
    ShrinkingSpace (SeparationQuotient X) ↔ ShrinkingSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ ShrinkingSpace Y) (fun h _ ↦ h.shrinkingSpace) X

/-- Strong paracompactness is invariant under the Kolmogorov quotient. -/
theorem stronglyParacompactSpace_iff :
    StronglyParacompactSpace (SeparationQuotient X) ↔ StronglyParacompactSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ StronglyParacompactSpace Y)
    (fun h ↦ h.stronglyParacompactSpace) X

/-- Subparacompactness is invariant under the Kolmogorov quotient. -/
theorem subparacompactSpace_iff :
    SubparacompactSpace (SeparationQuotient X) ↔ SubparacompactSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ SubparacompactSpace Y) (fun h ↦ h.subparacompactSpace) X

/-- Submetacompactness is invariant under the Kolmogorov quotient. -/
theorem submetacompactSpace_iff :
    SubmetacompactSpace (SeparationQuotient X) ↔ SubmetacompactSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ SubmetacompactSpace Y) (fun h ↦ h.submetacompactSpace) X

/-- Ultraparacompactness is invariant under the Kolmogorov quotient. -/
theorem ultraparacompactSpace_iff :
    UltraparacompactSpace (SeparationQuotient X) ↔ UltraparacompactSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ UltraparacompactSpace Y)
    (fun h ↦ h.ultraparacompactSpace) X

/-- The k-Lindelöf property is invariant under the Kolmogorov quotient. -/
theorem kLindelof_iff :
    CoverGames.CountableSubcover .compact (SeparationQuotient X) ↔
      CoverGames.CountableSubcover .compact X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ CoverGames.CountableSubcover .compact Y)
    (fun h _ ↦ h.countableSubcover .compact) X

/-- The ω-Lindelöf property is invariant under the Kolmogorov quotient. -/
theorem omegaLindelof_iff :
    CoverGames.CountableSubcover .omega (SeparationQuotient X) ↔
      CoverGames.CountableSubcover .omega X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ CoverGames.CountableSubcover .omega Y)
    (fun h _ ↦ h.countableSubcover .omega) X

/-- Being a countable union of relatively compact sets is invariant under the Kolmogorov quotient.
-/
theorem sigmaRelative_iff :
    CoverGames.SigmaRelative (SeparationQuotient X) ↔ CoverGames.SigmaRelative X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ CoverGames.SigmaRelative Y) (fun h _ ↦ h.sigmaRelative) X

/-- Weak Lindelöfness is invariant under the Kolmogorov quotient. -/
theorem weaklyLindelofSpace_iff :
    WeaklyLindelofSpace (SeparationQuotient X) ↔ WeaklyLindelofSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ WeaklyLindelofSpace Y) (fun h _ ↦ h.weaklyLindelofSpace) X

/-- Groupability of ω-covers is invariant under the Kolmogorov quotient. -/
theorem omegaChooseGroupable_iff :
    SelectionPrinciples.OmegaChooseGroupable (SeparationQuotient X) ↔
      SelectionPrinciples.OmegaChooseGroupable X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ SelectionPrinciples.OmegaChooseGroupable Y)
    (fun h ↦ h.omegaChooseGroupable) X

/-- Compactness of the closures of countable sets is invariant under the Kolmogorov quotient. -/
theorem omegaBounded_iff :
    (∀ s : Set (SeparationQuotient X), s.Countable → IsCompact (closure s)) ↔
      (∀ s : Set X, s.Countable → IsCompact (closure s)) :=
  SameOpens.iff_quotient (P := fun Y _ ↦ (∀ s : Set Y, s.Countable → IsCompact (closure s)))
    (fun h ↦ h.omegaBounded) X

/-- Collectionwise normality is invariant under the Kolmogorov quotient. -/
theorem collectionwiseNormalSpace_iff :
    CollectionwiseNormalSpace (SeparationQuotient X) ↔ CollectionwiseNormalSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ CollectionwiseNormalSpace Y)
    (fun h _ ↦ h.collectionwiseNormalSpace) X

/-- Strong collectionwise normality is invariant under the Kolmogorov quotient. -/
theorem stronglyCollectionwiseNormalSpace_iff :
    StronglyCollectionwiseNormalSpace (SeparationQuotient X) ↔
      StronglyCollectionwiseNormalSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ StronglyCollectionwiseNormalSpace Y)
    (fun h _ ↦ h.stronglyCollectionwiseNormalSpace) X

/-- Noetherianity is invariant under the Kolmogorov quotient. -/
theorem noetherianSpace_iff :
    NoetherianSpace (SeparationQuotient X) ↔ NoetherianSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ NoetherianSpace Y) (fun h _ ↦ h.noetherianSpace) X

/-- Hereditary Lindelöfness is invariant under the Kolmogorov quotient. -/
theorem hereditarilyLindelofSpace_iff :
    HereditarilyLindelofSpace (SeparationQuotient X) ↔ HereditarilyLindelofSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ HereditarilyLindelofSpace Y)
    (fun h _ ↦ h.hereditarilyLindelofSpace) X

/-- Developability is invariant under the Kolmogorov quotient. -/
theorem developable_iff :
    Develop.Developable (SeparationQuotient X) ↔ Develop.Developable X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ Develop.Developable Y) (fun h _ ↦ h.developable) X

/-- Having a countable network is invariant under the Kolmogorov quotient. -/
theorem countableNetwork_iff :
    CountableNetwork (SeparationQuotient X) ↔ CountableNetwork X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ CountableNetwork Y) (fun h _ ↦ h.countableNetwork) X

/-- Having a countable k-network is invariant under the Kolmogorov quotient. -/
theorem countableKNetwork_iff :
    CountableKNetwork (SeparationQuotient X) ↔ CountableKNetwork X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ CountableKNetwork Y) (fun h _ ↦ h.countableKNetwork) X

/-- Having a σ-locally finite network is invariant under the Kolmogorov quotient. -/
theorem sigmaLocallyFiniteNetwork_iff :
    SigmaLocallyFiniteNetwork (SeparationQuotient X) ↔ SigmaLocallyFiniteNetwork X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ SigmaLocallyFiniteNetwork Y)
    (fun h _ ↦ h.sigmaLocallyFiniteNetwork) X

/-- Having a σ-locally finite k-network is invariant under the Kolmogorov quotient. -/
theorem sigmaLocallyFiniteKNetwork_iff :
    SigmaLocallyFiniteKNetwork (SeparationQuotient X) ↔ SigmaLocallyFiniteKNetwork X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ SigmaLocallyFiniteKNetwork Y)
    (fun h _ ↦ h.sigmaLocallyFiniteKNetwork) X

/-- Countable spread is invariant under the Kolmogorov quotient. -/
theorem countableSpread_iff :
    CountableSpread (SeparationQuotient X) ↔ CountableSpread X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ CountableSpread Y) (fun h _ ↦ h.countableSpread) X

/-- Having a base of size at most `𝔠` is invariant under the Kolmogorov quotient. -/
theorem weightAtMostContinuum_iff :
    WeightAtMostContinuum (SeparationQuotient X) ↔ WeightAtMostContinuum X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ WeightAtMostContinuum Y)
    (fun h _ ↦ h.weightAtMostContinuum) X

/-- The `Gδ` space property is invariant under the Kolmogorov quotient. -/
theorem gDeltaSpace_iff :
    GDeltaSpace (SeparationQuotient X) ↔ GDeltaSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ GDeltaSpace Y) (fun h _ ↦ h.gDeltaSpace) X

/-- The density of the Kolmogorov quotient is that of the space. -/
theorem density_eq : density (SeparationQuotient X) = density X :=
  le_antisymm (SameOpens.quotient X).density_le (SameOpens.quotient X).symm.density_le

/-- Having density at most `𝔠` is invariant under the Kolmogorov quotient. -/
theorem densityAtMostContinuum_iff :
    density (SeparationQuotient X) ≤ 𝔠 ↔ density X ≤ 𝔠 := by
  rw [density_eq]

/-- Hereditary collectionwise normality is invariant under the Kolmogorov quotient. -/
theorem hereditarilyCollectionwiseNormalSpace_iff :
    HereditarilyCollectionwiseNormalSpace (SeparationQuotient X) ↔
      HereditarilyCollectionwiseNormalSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ HereditarilyCollectionwiseNormalSpace Y)
    (fun h hX ↦ ⟨h.forall_subtype (P := fun Z _ ↦ CollectionwiseNormalSpace Z)
      (fun h _ ↦ h.collectionwiseNormalSpace) hX.subspace⟩) X

/-- Hereditary paracompactness is invariant under the Kolmogorov quotient. -/
theorem hereditarilyParacompactSpace_iff :
    HereditarilyParacompactSpace (SeparationQuotient X) ↔ HereditarilyParacompactSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ HereditarilyParacompactSpace Y)
    (fun h hX ↦ ⟨h.forall_subtype (P := fun Z _ ↦ ParacompactSpace Z)
      (fun h _ ↦ h.paracompactSpace) hX.out⟩) X

/-- Hereditary separability is invariant under the Kolmogorov quotient. -/
theorem hereditarilySeparableSpace_iff :
    HereditarilySeparableSpace (SeparationQuotient X) ↔ HereditarilySeparableSpace X :=
  SameOpens.iff_quotient (P := fun Y _ ↦ HereditarilySeparableSpace Y)
    (fun h hX ↦ ⟨h.forall_subtype (P := fun Z _ ↦ SeparableSpace Z)
      (fun h _ ↦ h.separableSpace) hX.out⟩) X

end KolmogorovQuotient

end TopologyByExample
