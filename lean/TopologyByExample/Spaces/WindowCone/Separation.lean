/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WindowCone.Cone
public import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Spaces.WindowCone.CozeroInterval
import TopologyByExample.Theorems.SparseTwin064

/-!
# Disjoint neighbourhoods in the cone with windows

Outside the window cylinders a closed discrete set has only countably many
points. The positive cylinder over the complement of the closure of their
horizontal coordinates is Lindelöf in the full cone. This gives the two
countable separating covers needed to treat the windows independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.WindowCone

open UniformCone

variable {X : Type} [TopologicalSpace X]

private def Expand (D : Set X) : Prop :=
  ∃ U : D → Set X, (∀ x, IsOpen (U x)) ∧ (∀ x, x.val ∈ U x) ∧
    Pairwise (fun x y ↦ Disjoint (U x) (U y))

private theorem expand_countable [RegularSpace X] {D : Set X}
    (hd : IsDiscrete D) (hc : D.Countable) : Expand D := by
  have isol (x : D) : ∃ F : Set X, IsClosed F ∧ x.val ∈ interior F ∧
      ∀ y : D, y.val ∈ F → y = x := by
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x x.property
    have hx : x.val ∈ U ∩ D := he.symm ▸ mem_singleton _
    obtain ⟨F, hf, hcl, hs⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx.1)
    refine ⟨F, hcl, mem_interior_iff_mem_nhds.mpr hf, fun y hy ↦ Subtype.ext ?_⟩
    exact mem_singleton_iff.mp (he ▸ (show y.val ∈ U ∩ D from ⟨hs hy, y.property⟩))
  choose F hcl hmem hsep using isol
  obtain ⟨e, he⟩ := Set.countable_iff_exists_injective.mp hc
  let U (x : D) := interior (F x) \ ⋃ y ∈ e ⁻¹' Iio (e x), F y
  refine ⟨U, fun x ↦ isOpen_interior.sdiff
    (((finite_Iio (e x)).preimage he.injOn).isClosed_biUnion fun y _ ↦ hcl y), ?_, ?_⟩
  · intro x
    refine ⟨hmem x, fun h ↦ ?_⟩
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp h
    exact (show e y < e x from hy).ne (congrArg e (hsep y x hxy).symm)
  · have aux {x y : D} (h : e x < e y) : Disjoint (U x) (U y) :=
      disjoint_left.mpr fun _ hx hy ↦ hy.2 (mem_iUnion₂.mpr ⟨x, h, interior_subset hx.1⟩)
    exact fun _ _ h ↦ (lt_or_gt_of_ne (he.ne h)).elim aux fun k ↦ (aux k).symm

private theorem expand_pieces [RegularSpace X] {D : Set X} (hd : IsDiscrete D)
    {ι : Type} (P : ι → Set X) (ho : ∀ i, IsOpen (P i))
    (hp : Pairwise (fun i j ↦ Disjoint (P i) (P j))) (hcov : D ⊆ ⋃ i, P i)
    (hc : ∀ i, (D ∩ P i).Countable) : Expand D := by
  choose U hu hm hpair using fun i ↦ expand_countable (hd.mono inter_subset_left) (hc i)
  choose f hf using fun x : D ↦ mem_iUnion.mp (hcov x.property)
  let p (x : D) : ↥(D ∩ P (f x)) := ⟨x.val, x.property, hf x⟩
  refine ⟨fun x ↦ P (f x) ∩ U (f x) (p x), fun x ↦ (ho _).inter (hu _ _),
    fun x ↦ ⟨hf x, hm _ _⟩, ?_⟩
  intro x y hxy
  by_cases h : f x = f y
  · have aux {i j} (he : i = j) (a : ↥(D ∩ P i)) (b : ↥(D ∩ P j)) (hne : a.val ≠ b.val) :
        Disjoint (U i a) (U j b) := by
      subst j
      exact hpair i (fun e ↦ hne (congrArg Subtype.val e))
    exact (aux h (p x) (p y) (Subtype.val_injective.ne hxy)).mono
      inter_subset_right inter_subset_right
  · exact (hp h).mono inter_subset_left inter_subset_left

private theorem expand_split [RegularSpace X] {D : Set X} (hd : IsDiscrete D)
    {ι : Type} (P : ι → Set X) (ho : ∀ i, IsOpen (P i))
    (hp : Pairwise (fun i j ↦ Disjoint (P i) (P j))) (hc : ∀ i, (D ∩ P i).Countable)
    (hrest : (D \ ⋃ i, P i).Countable)
    {S : Set X} (hs : IsOpen S) (hl : IsLindelof S)
    (hsub : (⋃ i, P i) ⊆ S) (hmiss : Disjoint S (D \ ⋃ i, P i)) :
    Expand D := by
  let C := D \ ⋃ i, P i
  let A := D ∩ ⋃ i, P i
  have hca : Disjoint C (closure A) := by
    refine disjoint_left.mpr fun x hx h ↦ ?_
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx.1
    have hx' : x ∈ U ∩ D := he.symm ▸ mem_singleton _
    obtain ⟨y, hy, ha⟩ := mem_closure_iff_nhds.mp h U (hu.mem_nhds hx'.1)
    have hyx : y = x := mem_singleton_iff.mp (he ▸ (show y ∈ U ∩ D from ⟨hy, ha.1⟩))
    exact hx.2 (hyx ▸ ha.2)
  have hsc : Disjoint S (closure C) :=
    disjoint_left.mpr fun _ hx h ↦ hmiss.le_bot
      (mem_closure_iff_nhds.mp h S (hs.mem_nhds hx)).choose_spec
  obtain ⟨V, U, hv, hu, hcv, hau, hvu⟩ : SeparatedNhds C A :=
    hasSeparatingCovers_iff_separatedNhds.mp
      ⟨(DowkerAlephTwo.hasSeparatingCover_of_isLindelof hrest.isLindelof
        isClosed_closure hca).mono Subset.rfl subset_closure,
       (DowkerAlephTwo.hasSeparatingCover_of_isLindelof hl isClosed_closure hsc).mono
         (inter_subset_right.trans hsub) subset_closure⟩
  let Q : Option ι → Set X
    | none => V
    | some i => U ∩ P i
  apply expand_pieces hd Q
  · rintro (_ | i)
    · exact hv
    · exact hu.inter (ho i)
  · rintro (_ | i) (_ | j) h
    · exact (h rfl).elim
    · exact hvu.mono_right inter_subset_left
    · exact hvu.symm.mono_left inter_subset_left
    · exact (hp (fun he ↦ h (congrArg some he))).mono inter_subset_right inter_subset_right
  · intro x hx
    by_cases h : x ∈ ⋃ i, P i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨some i, hau ⟨hx, h⟩, hi⟩
    · exact mem_iUnion.mpr ⟨none, hcv ⟨hx, h⟩⟩
  · rintro (_ | i)
    · apply hrest.mono
      exact fun x hx ↦ ⟨hx.1, fun h ↦ disjoint_left.mp hvu hx.2 (hau ⟨hx.1, h⟩)⟩
    · apply (hc i).mono
      exact fun _ hx ↦ ⟨hx.1, hx.2.2⟩

variable {L : Type} [TopologicalSpace L]

private theorem countable_trace {R : Set X} {D : Set R}
    (hD : IsClosed D) (hd : IsDiscrete D)
    {Y : Set X} (hY : IsLindelof Y) (hsub : Y ⊆ R) :
    (Subtype.val '' D ∩ Y).Countable := by
  have hE := hd.image IsInducing.subtypeVal
  apply IsLindelof.countable_of_isDiscrete _ (hE.mono inter_subset_left)
  obtain ⟨F, hf, h⟩ := isClosed_induced_iff.mp hD
  rw [← h, image_preimage_eq_inter_range, Subtype.range_val, inter_assoc,
    inter_eq_self_of_subset_right hsub]
  exact hY.inter_left hf

private theorem lindelof_lower [CompactSpace L] [Nonempty L] :
    IsLindelof {z : UniformCone L | height z < 1} := by
  have : CompactSpace (UniformCone L) := UniformCone.compactSpace
  have hg : IsGδ {z : UniformCone L | height z < 1}ᶜ := by
    have he : {z : UniformCone L | height z < 1}ᶜ = height ⁻¹' Ici (1 : ℝ) := by
      ext z
      exact (not_lt : ¬height z < 1 ↔ 1 ≤ height z)
    rw [he]
    exact isClosed_Ici.isGδ.preimage continuous_height
  obtain ⟨U, hu, he⟩ := hg.eq_iInter_nat
  rw [← compl_compl {z : UniformCone L | height z < 1}, he, compl_iInter]
  exact isLindelof_iUnion fun n ↦ (hu n).isClosed_compl.isLindelof

private def tube (V : Set L) : Set (UniformCone L) := of '' (V ×ˢ univ)

private theorem lindelof_tube {V : Set L} (hv : IsSigmaCompact V) :
    IsLindelof (tube V) := by
  have : LocallyCompactSpace ConeHeight := isLocallyClosed_Ioc.locallyCompactSpace
  exact ((SuslinCantorCone.isSigmaCompact_prod hv
    (isSigmaCompact_univ (X := ConeHeight))).image continuous_of).isLindelof

private theorem open_tube {V : Set L} (hv : IsOpen V) : IsOpen (tube V) :=
  isOpenEmbedding_of.isOpenMap _ (hv.prod isOpen_univ)

private theorem union_tube {W : Set L} (w : Windows W) :
    (⋃ i, tube (w.piece i)) = tube W := by
  conv_rhs => rw [← w.cover]
  simp only [tube, iUnion_prod_const, image_iUnion]

variable [LinearOrder L] [OrderTopology L] [CompactSpace L] [FirstCountableTopology L]

private theorem cover_tube {W : Set L} (hw : IsOpen W) (g : CountableGaps L)
    {C : Set (UniformCone L)} (hc : C.Countable) (hd : Disjoint (tube W) C) :
    ∃ S : Set (UniformCone L), IsOpen S ∧ IsLindelof S ∧ tube W ⊆ S ∧ Disjoint S C := by
  let B := Prod.fst '' (of ⁻¹' C)
  have hb : B.Countable := (hc.preimage of_injective).image _
  have hwb : W ⊆ (closure B)ᶜ := by
    intro x hx h
    obtain ⟨y, hy, p, hp, rfl⟩ := mem_closure_iff_nhds.mp h W (hw.mem_nhds hx)
    exact disjoint_left.mp hd ⟨p, ⟨hy, mem_univ _⟩, rfl⟩ hp
  have hσ : IsSigmaCompact (closure B)ᶜ := by
    obtain ⟨V, _, hv, he⟩ := g B hb
    rw [← he]
    exact isSigmaCompact_iUnion V fun n ↦ sigmaCompact_interval (hv n)
  refine ⟨tube (closure B)ᶜ, open_tube isClosed_closure.isOpen_compl,
    lindelof_tube hσ, image_mono (prod_mono hwb Subset.rfl), disjoint_left.mpr ?_⟩
  rintro _ ⟨p, hp, rfl⟩ h
  exact hp.1 (subset_closure (show p.1 ∈ B from ⟨p, h, rfl⟩))

/-- In the open cone with windows, closed discrete sets admit disjoint open expansions. -/
theorem collectionwiseHausdorff [Nonempty L] {W : Set L} (w : Windows W) (g : CountableGaps L) :
    CollectionwiseHausdorffSpace (Space W) := by
  constructor
  intro D hD hd
  let E := Subtype.val '' D
  have hE : IsDiscrete E := hd.image IsInducing.subtypeVal
  let P := fun i ↦ tube (w.piece i)
  have hp : Pairwise (fun i j ↦ Disjoint (P i) (P j)) := by
    intro i j hij
    refine disjoint_left.mpr ?_
    rintro _ ⟨p, hpi, rfl⟩ ⟨q, hqj, he⟩
    obtain rfl := of_injective he
    exact disjoint_left.mp (w.disjoint hij) hpi.1 hqj.1
  have hc (i : OmegaOne) : (E ∩ P i).Countable := by
    have := w.small i
    have := (w.isOpen i).isLocallyClosed.locallyCompactSpace
    have hσ : IsSigmaCompact (w.piece i) := isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance
    apply countable_trace hD hd (lindelof_tube hσ)
    intro z hz
    exact Or.inr ((union_tube w).subset (mem_iUnion.mpr ⟨i, hz⟩))
  have hrest : (E \ ⋃ i, P i).Countable := by
    apply (countable_trace hD hd lindelof_lower (fun _ h ↦ Or.inl h)).mono
    rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
    refine ⟨⟨z, hz, rfl⟩, z.property.resolve_right ?_⟩
    exact fun h ↦ hn ((union_tube w).symm ▸ h)
  have hm : Disjoint (tube W) (E \ ⋃ i, P i) := by
    rw [← union_tube w]
    exact disjoint_left.mpr fun _ h k ↦ k.2 h
  obtain ⟨S, hs, hl, hsub, hmiss⟩ := cover_tube w.open_union g hrest hm
  obtain ⟨U, hu, hm, hpair⟩ := expand_split hE P (fun i ↦ open_tube (w.isOpen i)) hp hc hrest
    hs hl ((union_tube w).subset.trans hsub) hmiss
  let f : D → E := fun d ↦ ⟨d.val.val, d.val, d.property, rfl⟩
  have hf : Function.Injective f := fun _ _ h ↦
    Subtype.ext (Subtype.ext (congrArg (fun e : E ↦ e.val) h))
  exact ⟨fun d ↦ Subtype.val ⁻¹' U (f d), fun d ↦ (hu _).preimage continuous_subtypeVal,
    fun d ↦ hm (f d), fun _ _ h ↦ (hpair (hf.ne h)).preimage _⟩

end TopologyByExample.WindowCone
