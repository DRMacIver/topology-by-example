/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.DeletedDieudonnePlank
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SparseTwin013

/-!
# `TopologyByExample.Theorems.CollectionwisePairs`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PlankDiscreteEdges
section _Consolidated_001

/-!
# Closed discrete edges of deleted products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology OnePoint Cardinal

namespace TopologyByExample

/-- In a product with one corner removed, the edge at a closed second coordinate is closed
and discrete if the first coordinates left on it are isolated. -/
theorem isClosed_isDiscrete_deletedProduct_edge {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (a : X) (b : Y) (hb : IsClosed ({b} : Set Y))
    (hiso : ∀ x ≠ a, IsOpen ({x} : Set X)) :
    let D := ↥({(a, b)}ᶜ : Set (X × Y))
    let E := {z : D | z.val.2 = b}
    IsClosed E ∧ IsDiscrete E := by
  dsimp only
  refine ⟨hb.preimage (continuous_snd.comp continuous_subtypeVal),
    isDiscrete_iff_forall_mem_exists_isOpen.2 ?_⟩
  intro z hz
  have hne : z.val.1 ≠ a := fun h ↦ z.property (Prod.ext h hz)
  refine ⟨{w | w.val.1 = z.val.1},
    (hiso z.val.1 hne).preimage (continuous_fst.comp continuous_subtypeVal), ?_⟩
  ext w
  change (w.val.1 = z.val.1 ∧ w.val.2 = b) ↔ w = z
  exact ⟨fun h ↦ Subtype.ext (Prod.ext h.1 (h.2.trans hz.symm)), by rintro rfl; exact ⟨rfl, hz⟩⟩

/-- The top edge of the deleted Dieudonné plank is an uncountable closed discrete set. -/
theorem DeletedDieudonnePlank.not_countableExtent :
    ¬∀ s : Set DeletedDieudonnePlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro h
  let E := {z : DeletedDieudonnePlank | z.val.2 = ∞}
  have hE := isClosed_isDiscrete_deletedProduct_edge (Fortissimo.point : Fortissimo OmegaOne)
    (∞ : OnePoint ℕ) isClosed_singleton (by
      intro z hz
      cases z with
      | point => exact (hz rfl).elim
      | coe x => exact Fortissimo.isOpen_singleton_some x)
  have hc := (countableExtent_iff.1 h E hE.1 hE.2).to_subtype
  let f (x : OmegaOne) : E := ⟨mkSome x ∞, rfl⟩
  have hi : Function.Injective f := fun _ _ he ↦
    Fortissimo.some_injective (congrArg (fun z : E ↦ z.val.val.1) he)
  exact not_countable hi.countable

/-- The top edge of the Thomas plank is a closed discrete set of cardinality continuum. -/
theorem ThomasPlank.exists_closed_discrete_continuum_le :
    ∃ s : Set ThomasPlank, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  let E := {z : ThomasPlank | z.val.2 = ∞}
  have hE := isClosed_isDiscrete_deletedProduct_edge (∞ : OnePoint (WithDiscreteTopology ℝ))
    (∞ : OnePoint ℕ) isClosed_singleton (by
      intro z hz
      obtain ⟨x, rfl⟩ := OnePoint.ne_infty_iff_exists.mp hz
      exact FortSpaces.isOpen_singleton_coe x)
  refine ⟨E, hE.1, hE.2, ?_⟩
  let f (x : WithDiscreteTopology ℝ) : E := ⟨⟨((x : OnePoint _), ∞), by simp⟩, rfl⟩
  have hi : Function.Injective f := fun _ _ he ↦
    OnePoint.coe_injective (congrArg (fun z : E ↦ z.val.val.1) he)
  rw [← Cardinal.mk_real, ← Cardinal.mk_congr (WithTopology.equiv ℝ ⊥)]
  exact Cardinal.mk_le_of_injective hi

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CollectionwisePairs
section _Consolidated_002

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
end _Consolidated_002
