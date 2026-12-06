/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch2

/-!
# `Engelking.Ch2.Part1` (part 1 of 3)

This module consolidates 63 items of the library, each in its own section, in dependency order:

* `Engelking.Ch2.S2_1.I2_1_1`
* `Engelking.Ch2.S2_1.I2_1_11`
* `Engelking.Ch2.S2_1.I2_1_12`
* `Engelking.Ch2.S2_1.I2_1_15`
* `Engelking.Ch2.S2_1.I2_1_2`
* `Engelking.Ch2.S2_1.I2_1_3`
* `Engelking.Ch2.S2_1.I2_1_4`
* `Engelking.Ch2.S2_1.I2_1_7`
* `Engelking.Ch2.S2_1.I2_1_D_closed_open_dense_subspace_facts`
* `Engelking.Ch2.S2_1.I2_1_D_embedding_closed_open_iff_subspace`
* `Engelking.Ch2.S2_1.I2_1_D_gf_closed_not_f_or_g`
* `Engelking.Ch2.S2_1.I2_1_D_hereditarily_normal_not_perfectly_normal`
* `Engelking.Ch2.S2_1.I2_1_D_homeomorphic_embedding_closure`
* `Engelking.Ch2.S2_1.I2_1_D_normality_not_hereditary`
* `Engelking.Ch2.S2_1.I2_1_D_restriction_images_preimages`
* `Engelking.Ch2.S2_1.I2_1_D_retract_extension_characterization`
* `Engelking.Ch2.S2_1.I2_1_D_separated_sets_facts`
* `Engelking.Ch2.S2_1.I2_1_D_subspace_subset_convention`
* `Engelking.Ch2.S2_1.I2_1_D_subspace_topology_equals_i_M_topology`
* `Engelking.Ch2.S2_2.I2_2_1`
* `Engelking.Ch2.S2_2.I2_2_2`
* `Engelking.Ch2.S2_2.I2_2_3`
* `Engelking.Ch2.S2_2.I2_2_4`
* `Engelking.Ch2.S2_2.I2_2_5`
* `Engelking.Ch2.S2_2.I2_2_6`
* `Engelking.Ch2.S2_2.I2_2_7`
* `Engelking.Ch2.S2_2.I2_2_8`
* `Engelking.Ch2.S2_2.I2_2_D_real_line_not_sum`
* `Engelking.Ch2.S2_2.I2_2_D_weight_density_character`
* `Engelking.Ch2.S2_2.I2_2_D_well_defined_sum`
* `Engelking.Ch2.S2_3.I2_3_10`
* `Engelking.Ch2.S2_3.I2_3_19`
* `Engelking.Ch2.S2_3.I2_3_20`
* `Engelking.Ch2.S2_3.I2_3_21`
* `Engelking.Ch2.S2_3.I2_3_22`
* `Engelking.Ch2.S2_3.I2_3_24`
* `Engelking.Ch2.S2_3.I2_3_25`
* `Engelking.Ch2.S2_3.I2_3_D_indicator_map`
* `Engelking.Ch2.S2_3.I2_3_26`
* `Engelking.Ch2.S2_3.I2_3_28`
* `Engelking.Ch2.S2_3.I2_3_D_projections_open`
* `Engelking.Ch2.S2_3.I2_3_31`
* `Engelking.Ch2.S2_3.I2_3_32`
* `Engelking.Ch2.S2_3.I2_3_33`
* `Engelking.Ch2.S2_3.I2_3_8`
* `Engelking.Ch2.S2_3.I2_3_9`
* `Engelking.Ch2.S2_3.I2_3_D_T0_separation`
* `Engelking.Ch2.S2_3.I2_3_D_cube_embedding`
* `Engelking.Ch2.S2_3.I2_3_D_diagonal_mapping_images`
* `Engelking.Ch2.S2_3.I2_3_D_power_independence`
* `Engelking.Ch2.S2_3.I2_3_D_product_mapping_images`
* `Engelking.Ch2.S2_3.I2_3_D_subbase`
* `Engelking.Ch2.S2_3.I2_3_E`
* `Engelking.Ch2.S2_4.I2_4_1`
* `Engelking.Ch2.S2_4.I2_4_10`
* `Engelking.Ch2.S2_4.I2_4_11`
* `Engelking.Ch2.S2_4.I2_4_9`
* `Engelking.Ch2.S2_4.I2_4_12`
* `Engelking.Ch2.S2_4.I2_4_13`
* `Engelking.Ch2.S2_4.I2_4_4`
* `Engelking.Ch2.S2_4.I2_4_15`
* `Engelking.Ch2.S2_4.I2_4_5`
* `Engelking.Ch2.S2_4.I2_4_6`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I2_1_1

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.1. For a subset `A` of a subspace `M`, `A` is closed in `M` exactly when
`A = M ∩ F` for some closed set `F` of `X`. -/
theorem isClosed_preimage_val_iff_exists_isClosed_inter {M A : Set X} (hA : A ⊆ M) :
    IsClosed (Subtype.val ⁻¹' A : Set M) ↔ ∃ F : Set X, IsClosed F ∧ A = M ∩ F := by
  constructor
  · intro hAc
    -- The complement of `A` in `M` is open in `M`, so it is `M ∩ U` for some open `U ⊆ X`.
    obtain ⟨U, hUo, hU⟩ := isOpen_induced_iff.mp hAc.isOpen_compl
    -- Membership of a point of `M` in `U` is the same as non-membership in `A`.
    have key : ∀ y : M, (y : X) ∈ U ↔ (y : X) ∉ A := by
      intro y
      have := congrArg (fun s : Set M => y ∈ s) hU
      simpa using this
    refine ⟨Uᶜ, hUo.isClosed_compl, ?_⟩
    -- Then `A = M \ (M \ A) = M ∩ (X \ U)`.
    ext x
    constructor
    · intro hx
      refine ⟨hA hx, ?_⟩
      intro hxU
      exact (key ⟨x, hA hx⟩).mp hxU hx
    · rintro ⟨hxM, hxU⟩
      by_contra hxA
      exact hxU ((key ⟨x, hxM⟩).mpr hxA)
  · rintro ⟨F, hF, rfl⟩
    -- The preimage of `M ∩ F` under the inclusion is the preimage of the closed set `F`.
    have : (Subtype.val ⁻¹' (M ∩ F) : Set M) = Subtype.val ⁻¹' F := by
      rw [Set.preimage_inter, Subtype.coe_preimage_self, Set.univ_inter]
    rw [this]
    exact hF.preimage continuous_subtypeVal

/-- Engelking 2.1.1. For a subset `A` of a subspace `M`, the closure of `A` inside `M`, viewed
as a subset of `X`, is the closure of `A` in `X` intersected with `M`. -/
theorem image_val_closure_preimage_eq_closure_inter {M A : Set X} (hA : A ⊆ M) :
    Subtype.val '' closure (Subtype.val ⁻¹' A : Set M) = closure A ∩ M := by
  -- Closure in the subspace is the preimage of the closure of the image in `X`.
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
  -- Pushing the preimage forward through the inclusion gives an intersection with `M`.
  rw [Subtype.image_preimage_coe, Subtype.image_preimage_coe, inter_eq_right.mpr hA,
    inter_comm]

end Engelking

end I2_1_1

section I2_1_11

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.1.11. Gluing continuous maps: if an open cover `{U_s}` of a space `X` carries a
family of compatible continuous maps `f_s : U_s → Y`, then every combination `g` of the family
(a map `X → Y` agreeing with `f_s` on each `U_s`) is continuous. -/
theorem continuous_of_isCombination_of_isOpenCover {S : Type u} {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    {U : S → Set X} (hU : IsOpenCover U) (f : ∀ s, U s → Y)
    (hf : ∀ s, Continuous (f s)) (hcomp : AreCompatible U f)
    {g : X → Y} (hg : IsCombination U f g) :
    Continuous g := by
  -- Compatibility is already encoded in `hg`, so it is not needed for this argument.
  have _ := hcomp
  -- It suffices to show that preimages of open sets are open. The preimage of an open `V` is the
  -- union over `s` of the images of `f_s⁻¹(V)`, each of which is open in `U_s`, hence in `X`.
  refine continuous_def.2 fun V hV => ?_
  have key : g ⁻¹' V = ⋃ s, Subtype.val '' (f s ⁻¹' V) := by
    ext x
    simp only [mem_preimage, mem_iUnion, mem_image]
    constructor
    · intro hx
      have hxU : x ∈ ⋃ s, U s := by rw [hU.1]; trivial
      obtain ⟨s, hxs⟩ := mem_iUnion.1 hxU
      refine ⟨s, ⟨x, hxs⟩, ?_, rfl⟩
      show f s ⟨x, hxs⟩ ∈ V
      rw [← hg s ⟨x, hxs⟩]
      exact hx
    · rintro ⟨s, y, hy, rfl⟩
      rw [hg s y]
      exact hy
  rw [key]
  exact isOpen_iUnion fun s =>
    (IsOpen.isOpenMap_subtypeVal (hU.2 s)) _ ((hf s).isOpen_preimage V hV)

end Engelking

end I2_1_11

section I2_1_12

open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.1.12. A map is continuous exactly when every point has a neighbourhood
on which the restriction of the map is continuous (continuity is a local property). -/
theorem continuous_iff_forall_exists_isNbhd_continuous_domRestrict
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) :
    Continuous f ↔
      ∀ x : X, ∃ U : Set X, IsNbhd x U ∧ Continuous (U.domRestrict f) := by
  constructor
  · -- A continuous map restricts continuously to the whole space, which is a neighbourhood.
    intro hf x
    exact ⟨univ, ⟨isOpen_univ, mem_univ x⟩, hf.comp continuous_subtypeVal⟩
  · -- Continuity at each point follows from continuity on an open neighbourhood of it.
    intro h
    rw [continuous_iff_continuousAt]
    intro x
    obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := h x
    exact (continuousOn_iff_continuous_domRestrict.2 hc).continuousAt (hUo.mem_nhds hxU)

end Engelking

end I2_1_12

section I2_1_15

open Set Topology

namespace Engelking

universe u

/-- Key identity: the image of `U` under a combination `g` is the union over `s` of the images
of `U ∩ A_s` under `f_s`. -/
private theorem image_isCombination_eq_iUnion {S : Type*} {X : Type*} {Y : Type*}
    {A : S → Set X} (hA : IsCover A) {f : ∀ s, A s → Y} {g : X → Y}
    (hg : IsCombination A f g) (U : Set X) :
    g '' U = ⋃ s, f s '' (Subtype.val ⁻¹' U) := by
  ext y
  simp only [mem_image, mem_iUnion, mem_preimage]
  constructor
  · rintro ⟨x, hxU, rfl⟩
    obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hA x
    exact ⟨s, ⟨x, hs⟩, hxU, (hg s ⟨x, hs⟩).symm⟩
  · rintro ⟨s, ⟨x, hx⟩, hxU, rfl⟩
    exact ⟨x, hxU, hg s ⟨x, hx⟩⟩

/-- Engelking 2.1.15. Gluing open mappings: if a cover `{A_s}` of `X` carries a family of
compatible mappings `f_s : A_s → Y` that are all open, and the combination `g` of this family is
continuous, then `g` is an open mapping. -/
theorem isOpenMapping_of_isCombination_of_forall_isOpenMapping
    {S : Type*} {X : Type u} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {A : S → Set X} (hA : IsCover A) (f : ∀ s, A s → Y)
    (hcomp : AreCompatible A f) (hf : ∀ s, IsOpenMapping (f s))
    {g : X → Y} (hg : IsCombination A f g) (hgc : Continuous g) :
    IsOpenMapping g := by
  -- Compatibility is already encoded in the combination `hg`, so it is not needed here.
  have _unused := hcomp
  refine ⟨hgc, fun U hU => ?_⟩
  rw [image_isCombination_eq_iUnion hA hg U]
  exact isOpen_iUnion fun s => (hf s).2 _ (hU.preimage continuous_subtypeVal)

/-- Engelking 2.1.15. Gluing closed mappings: if a cover `{A_s}` of `X` carries a family of
compatible mappings `f_s : A_s → Y` that are all closed, the family of images `{f_s(A_s)}` is
locally finite, and the combination `g` of this family is continuous, then `g` is a closed
mapping. -/
theorem isClosedMapping_of_isCombination_of_forall_isClosedMapping_locallyFinite_range
    {S : Type*} {X : Type u} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {A : S → Set X} (hA : IsCover A) (f : ∀ s, A s → Y)
    (hcomp : AreCompatible A f) (hf : ∀ s, IsClosedMapping (f s))
    (hlf : LocallyFiniteFamily (fun s => Set.range (f s)))
    {g : X → Y} (hg : IsCombination A f g) (hgc : Continuous g) :
    IsClosedMapping g := by
  -- Compatibility is already encoded in the combination `hg`, so it is not needed here.
  have _unused := hcomp
  refine ⟨hgc, fun F hF => ?_⟩
  rw [image_isCombination_eq_iUnion hA hg F]
  have hlf' : LocallyFinite (fun s => Set.range (f s)) := locallyFiniteFamily_iff.1 hlf
  have hsub : LocallyFinite (fun s => f s '' (Subtype.val ⁻¹' F)) :=
    hlf'.subset fun s => Set.image_subset_range _ _
  exact hsub.isClosed_iUnion fun s => (hf s).2 _ (hF.preimage continuous_subtypeVal)

end Engelking

end I2_1_15

section I2_1_2

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.2. Let `M` be a subspace of `X` and `L ⊆ M`. The subspace topology that `L`
inherits from `M` and the one it inherits from `X` coincide: the identity map of `L` is a
homeomorphism between the two. Here the subspace `L` of `M` is the preimage of `L` under the
inclusion of `M` in `X`. -/
theorem subspace_of_subspace_homeomorph {M L : Set X} (hLM : L ⊆ M) :
    ∃ h : Homeomorph (↥(Subtype.val ⁻¹' L : Set ↥M)) (↥L),
      ∀ x, ((h x : L) : X) = ((x.1 : M) : X) := by
  -- The two topologies agree because both are induced by the same inclusion into `X`:
  -- the identity on the underlying points is continuous both ways, with the inverse
  -- read off from the membership `L ⊆ M`.
  refine ⟨{ toFun := fun x => ⟨x.1.1, x.2⟩
            invFun := fun y => ⟨⟨y.1, hLM y.2⟩, y.2⟩
            left_inv := fun x => rfl
            right_inv := fun y => rfl
            continuous_toFun :=
              (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
            continuous_invFun :=
              (continuous_subtypeVal.subtype_mk _).subtype_mk _ }, fun x => rfl⟩

end Engelking

end I2_1_2

section I2_1_3

open Set Topology
namespace Engelking

universe u v w

/-- The image under the restriction of `g` to `f(X)` of a set `A ∩ f(X)` equals the image under
`g ∘ f` of `f⁻¹(A)`. -/
private theorem image_domRestrict_range_preimage {X : Type u} {Y : Type v} {Z : Type w}
    (f : X → Y) (g : Y → Z) (V : Set Y) :
    (range f).domRestrict g '' ((Subtype.val : range f → Y) ⁻¹' V) = (g ∘ f) '' (f ⁻¹' V) := by
  have h1 : (range f).domRestrict g '' ((Subtype.val : range f → Y) ⁻¹' V)
      = g '' (Subtype.val '' ((Subtype.val : range f → Y) ⁻¹' V)) := by
    rw [Set.image_image]
    rfl
  rw [h1, Subtype.image_preimage_coe, Set.image_comp, Set.image_preimage_eq_inter_range,
    Set.inter_comm]

/-- Engelking 2.1.3. If the composition `g ∘ f` of continuous mappings `f : X → Y` and `g : Y → Z`
is a closed mapping, then the restriction of `g` to the image `f(X)` is a closed mapping
`f(X) → Z`. -/
theorem isClosedMapping_domRestrict_range_of_comp {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : Continuous f) (hg : Continuous g)
    (hgf : IsClosedMapping (g ∘ f)) :
    IsClosedMapping ((range f).domRestrict g) := by
  refine ⟨hg.comp continuous_subtypeVal, ?_⟩
  intro A hA
  obtain ⟨B, hB, rfl⟩ := isClosed_induced_iff.mp hA
  rw [image_domRestrict_range_preimage]
  exact hgf.2 _ (hB.preimage hf)

/-- Engelking 2.1.3. If the composition `g ∘ f` of continuous mappings `f : X → Y` and `g : Y → Z`
is an open mapping, then the restriction of `g` to the image `f(X)` is an open mapping
`f(X) → Z`. -/
theorem isOpenMapping_domRestrict_range_of_comp {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : Continuous f) (hg : Continuous g)
    (hgf : IsOpenMapping (g ∘ f)) :
    IsOpenMapping ((range f).domRestrict g) := by
  refine ⟨hg.comp continuous_subtypeVal, ?_⟩
  intro A hA
  obtain ⟨B, hB, rfl⟩ := isOpen_induced_iff.mp hA
  rw [image_domRestrict_range_preimage]
  exact hgf.2 _ (hB.preimage hf)

end Engelking

end I2_1_3

section I2_1_4

open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.1.4. If `f : X → Y` is a closed mapping and `L` is a subspace of `Y`, then the
restriction of `f` to `f⁻¹(L)`, viewed as a map `f⁻¹(L) → L`, is a closed mapping. -/
theorem isClosedMapping_restrict_preimage_of_isClosedMapping
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsClosedMapping f) (L : Set Y) :
    IsClosedMapping (Set.MapsTo.restrict f (f ⁻¹' L) L (Set.mapsTo_preimage f L)) := by
  refine ⟨hf.1.restrictPreimage (s := L), ?_⟩
  intro A hA
  -- Closed subsets of `f⁻¹(L)` are traces `val⁻¹' t` of closed `t ⊆ X`; their images are `L ∩ f(t)`.
  obtain ⟨t, ht, rfl⟩ := isClosed_induced_iff.1 hA
  have key : (Set.MapsTo.restrict f (f ⁻¹' L) L (Set.mapsTo_preimage f L) '' (Subtype.val ⁻¹' t))
      = Subtype.val ⁻¹' (f '' t) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.1, hx, rfl⟩
    · rintro ⟨x, hx, hxy⟩
      have hxL : x ∈ f ⁻¹' L := by
        show f x ∈ L
        rw [hxy]
        exact y.2
      exact ⟨⟨x, hxL⟩, hx, Subtype.ext hxy⟩
  rw [key]
  exact (hf.2 t ht).preimage continuous_subtypeVal

/-- Engelking 2.1.4. If `f : X → Y` is an open mapping and `L` is a subspace of `Y`, then the
restriction of `f` to `f⁻¹(L)`, viewed as a map `f⁻¹(L) → L`, is an open mapping. -/
theorem isOpenMapping_restrict_preimage_of_isOpenMapping
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenMapping f) (L : Set Y) :
    IsOpenMapping (Set.MapsTo.restrict f (f ⁻¹' L) L (Set.mapsTo_preimage f L)) := by
  refine ⟨hf.1.restrictPreimage (s := L), ?_⟩
  intro A hA
  -- Open subsets of `f⁻¹(L)` are traces `val⁻¹' t` of open `t ⊆ X`; their images are `L ∩ f(t)`.
  obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.1 hA
  have key : (Set.MapsTo.restrict f (f ⁻¹' L) L (Set.mapsTo_preimage f L) '' (Subtype.val ⁻¹' t))
      = Subtype.val ⁻¹' (f '' t) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.1, hx, rfl⟩
    · rintro ⟨x, hx, hxy⟩
      have hxL : x ∈ f ⁻¹' L := by
        show f x ∈ L
        rw [hxy]
        exact y.2
      exact ⟨⟨x, hxL⟩, hx, Subtype.ext hxy⟩
  rw [key]
  exact (hf.2 t ht).preimage continuous_subtypeVal

end Engelking

end I2_1_4

section I2_1_7

open Set Topology
namespace Engelking

universe u

/-- Helper: a hereditarily normal space has every subspace normal, in particular open ones. -/
private theorem isNormalSpace_of_isHereditarilyNormal' {X : Type u} [TopologicalSpace X]
    (h : IsHereditarilyNormal X) (M : Set X) (_hM : IsOpen M) : IsNormalSpace M :=
  isHereditarilyNormal_iff.1 h M

/-- Helper: (ii) implies (iii). Apply normality of the open subspace `M = (cl A ∩ cl B)ᶜ`
to the closures of `A` and `B` inside `M`, then push the open sets back to `X`. -/
private theorem exists_open_of_areSeparated' {X : Type u} [TopologicalSpace X]
    (h : ∀ M : Set X, IsOpen M → IsNormalSpace M) (A B : Set X) (hAB : AreSeparated A B) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  obtain ⟨hA, hB⟩ := hAB
  have hKc : IsClosed (closure A ∩ closure B) := isClosed_closure.inter isClosed_closure
  set M : Set X := (closure A ∩ closure B)ᶜ with hMdef
  have hM : IsOpen M := hKc.isOpen_compl
  have hAM : A ⊆ M := fun a ha haK => (Set.eq_empty_iff_forall_notMem.1 hA) a ⟨ha, haK.2⟩
  have hBM : B ⊆ M := fun b hb hbK => (Set.eq_empty_iff_forall_notMem.1 hB) b ⟨hbK.1, hb⟩
  have hcA : closure (Subtype.val ⁻¹' A : Set M) ⊆ Subtype.val ⁻¹' closure A :=
    closure_minimal (Set.preimage_mono subset_closure)
      (isClosed_closure.preimage continuous_subtypeVal)
  have hcB : closure (Subtype.val ⁻¹' B : Set M) ⊆ Subtype.val ⁻¹' closure B :=
    closure_minimal (Set.preimage_mono subset_closure)
      (isClosed_closure.preimage continuous_subtypeVal)
  have hdisj : closure (Subtype.val ⁻¹' A : Set M) ∩ closure (Subtype.val ⁻¹' B : Set M) = ∅ := by
    rw [Set.eq_empty_iff_forall_notMem]
    rintro p ⟨hpA, hpB⟩
    have hp : (p : X) ∉ closure A ∩ closure B := p.2
    exact hp ⟨hcA hpA, hcB hpB⟩
  obtain ⟨U₁, V₁, hU₁, hV₁, hA₁U, hB₁V, hUV⟩ :=
    (h M hM).2 (closure (Subtype.val ⁻¹' A : Set M)) (closure (Subtype.val ⁻¹' B : Set M))
      isClosed_closure isClosed_closure hdisj
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.1 hU₁
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hV₁
  refine ⟨U ∩ M, V ∩ M, hU.inter hM, hV.inter hM, ?_, ?_, ?_⟩
  · intro a ha
    have hmem : (⟨a, hAM ha⟩ : M) ∈ (Subtype.val ⁻¹' A : Set M) := ha
    exact ⟨hA₁U (subset_closure hmem), hAM ha⟩
  · intro b hb
    have hmem : (⟨b, hBM hb⟩ : M) ∈ (Subtype.val ⁻¹' B : Set M) := hb
    exact ⟨hB₁V (subset_closure hmem), hBM hb⟩
  · rw [Set.eq_empty_iff_forall_notMem]
    rintro x ⟨⟨hxU, hxM⟩, ⟨hxV, _⟩⟩
    have hp : (⟨x, hxM⟩ : M) ∈ Subtype.val ⁻¹' U ∩ Subtype.val ⁻¹' V := ⟨hxU, hxV⟩
    exact (Set.eq_empty_iff_forall_notMem.1 hUV) _ hp

/-- Helper: if `B₀` is closed in the subspace `M`, the closure in `X` of the image of `B₀`
meets `M` only inside the image of `B₀`. -/
private theorem image_inter_closure_image_eq_empty' {X : Type u} [TopologicalSpace X] {M : Set X}
    {A₀ B₀ : Set M} (hB₀ : IsClosed B₀) (hdisj : A₀ ∩ B₀ = ∅) :
    Subtype.val '' A₀ ∩ closure (Subtype.val '' B₀) = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  rintro x ⟨⟨a, haA, rfl⟩, hx⟩
  have hacl : a ∈ closure B₀ := by
    rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact hx
  rw [hB₀.closure_eq] at hacl
  have hmem : a ∈ A₀ ∩ B₀ := ⟨haA, hacl⟩
  rw [hdisj] at hmem
  exact hmem

/-- Helper: (iii) implies that every subspace is normal. Two disjoint closed subsets of a
subspace `M` are separated in `X`; the open sets given by (iii) restrict to `M`. -/
private theorem isNormalSpace_of_areSeparated' {X : Type u} [TopologicalSpace X] (hX : T1Space X)
    (h : ∀ A B : Set X, AreSeparated A B →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅)
    (M : Set X) : IsNormalSpace M := by
  have : T1Space M := by
    have := hX
    infer_instance
  unfold IsNormalSpace
  refine ⟨inferInstance, ?_⟩
  intro A₀ B₀ hA₀ hB₀ hdisj
  have h1 : Subtype.val '' A₀ ∩ closure (Subtype.val '' B₀) = ∅ :=
    image_inter_closure_image_eq_empty' hB₀ hdisj
  have h2 : closure (Subtype.val '' A₀) ∩ Subtype.val '' B₀ = ∅ := by
    rw [Set.inter_comm]
    exact image_inter_closure_image_eq_empty' hA₀ (by rw [Set.inter_comm]; exact hdisj)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := h _ _ ⟨h1, h2⟩
  refine ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hU.preimage continuous_subtypeVal,
    hV.preimage continuous_subtypeVal, ?_, ?_, ?_⟩
  · intro a ha
    exact hAU ⟨a, ha, rfl⟩
  · intro b hb
    exact hBV ⟨b, hb, rfl⟩
  · rw [Set.eq_empty_iff_forall_notMem]
    rintro p hp
    exact (Set.eq_empty_iff_forall_notMem.1 hUV) (p : X) ⟨hp.1, hp.2⟩

/-- Engelking 2.1.7. For a `T₁`-space `X`, `X` is hereditarily normal if and only if every open
subspace of `X` is normal. -/
theorem isHereditarilyNormal_iff_forall_isOpen_isNormalSpace (X : Type u) [TopologicalSpace X]
    (hX : T1Space X) :
    IsHereditarilyNormal X ↔ ∀ M : Set X, IsOpen M → IsNormalSpace M := by
  constructor
  · intro h M hM
    exact isNormalSpace_of_isHereditarilyNormal' h M hM
  · intro h
    refine isHereditarilyNormal_iff.2 fun M => isNormalSpace_of_areSeparated' hX ?_ M
    intro A B hAB
    exact exists_open_of_areSeparated' h A B hAB

/-- Engelking 2.1.7. For a `T₁`-space `X`, every open subspace of `X` is normal if and only if
any two separated sets of `X` have disjoint open neighbourhoods (open sets containing them
respectively). -/
theorem forall_isOpen_isNormalSpace_iff_forall_areSeparated (X : Type u) [TopologicalSpace X]
    (hX : T1Space X) :
    (∀ M : Set X, IsOpen M → IsNormalSpace M) ↔
      ∀ A B : Set X, AreSeparated A B →
        ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  constructor
  · intro h A B hAB
    exact exists_open_of_areSeparated' h A B hAB
  · intro h M _
    exact isNormalSpace_of_areSeparated' hX h M

/-- Engelking 2.1.7. For a `T₁`-space `X`, `X` is hereditarily normal if and only if any two
separated sets of `X` have disjoint open neighbourhoods. -/
theorem isHereditarilyNormal_iff_forall_areSeparated (X : Type u) [TopologicalSpace X]
    (hX : T1Space X) :
    IsHereditarilyNormal X ↔
      ∀ A B : Set X, AreSeparated A B →
        ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  constructor
  · intro h A B hAB
    exact exists_open_of_areSeparated' (fun M hM => isNormalSpace_of_isHereditarilyNormal' h M hM)
      A B hAB
  · intro h
    exact isHereditarilyNormal_iff.2 fun M => isNormalSpace_of_areSeparated' hX h M

end Engelking

end I2_1_7

section I2_1_D_closed_open_dense_subspace_facts

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.D.closed-open-dense-subspace-facts. If a subspace `M` is closed in `X`, then a
subset of `M` is closed in `M` exactly when it is closed in `X`, as a subset of `X`. -/
theorem isClosed_iff_isClosed_image_val_of_isClosed {M : Set X} (hM : IsClosed M) (A : Set M) :
    IsClosed A ↔ IsClosed (Subtype.val '' A) :=
  -- the inclusion of a closed subspace is a closed embedding, and those preserve closedness of sets
  hM.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed

/-- Engelking 2.1.D.closed-open-dense-subspace-facts. If a subspace `M` is closed in `X`, then for
every subset `A` of `M` the closure of `A` in `M`, viewed inside `X`, equals the closure of `A` in
`X`. -/
theorem image_val_closure_eq_closure_image_val_of_isClosed {M : Set X} (hM : IsClosed M)
    (A : Set M) :
    Subtype.val '' closure A = closure (Subtype.val '' A) :=
  -- closed embeddings commute with closure of images
  (hM.isClosedEmbedding_subtypeVal.closure_image_eq A).symm

/-- Engelking 2.1.D.closed-open-dense-subspace-facts. If a subspace `M` is open in `X`, then a
subset of `M` is open in `M` exactly when it is open in `X`, as a subset of `X`. -/
theorem isOpen_iff_isOpen_image_val_of_isOpen {M : Set X} (hM : IsOpen M) (A : Set M) :
    IsOpen A ↔ IsOpen (Subtype.val '' A) :=
  -- the inclusion of an open subspace is an open embedding, and those preserve openness of sets
  hM.isOpenEmbedding_subtypeVal.isOpen_iff_image_isOpen

/-- Engelking 2.1.D.closed-open-dense-subspace-facts. If a subspace `M` is dense in `X`, then a
subset of `M` is dense in `M` exactly when it is dense in `X`. -/
theorem dense_iff_dense_image_val_of_dense {M : Set X} (hM : Dense M) (A : Set M) :
    Dense A ↔ Dense (Subtype.val '' A) := by
  -- `A` is dense in `M` iff `M ⊆ closure (val '' A)`
  rw [Subtype.dense_iff]
  constructor
  · -- `M` is dense in `X`, so anything whose closure contains `M` is dense in `X`
    intro h
    exact dense_closure.1 (hM.mono h)
  · intro h x _
    -- `val '' A` is dense in `X`, so its closure is all of `X`
    rw [h.closure_eq]
    trivial

end Engelking

end I2_1_D_closed_open_dense_subspace_facts

section I2_1_D_embedding_closed_open_iff_subspace

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.D.embedding-closed-open-iff-subspace. The inclusion embedding of a subspace `M`
into `X` is a closed embedding exactly when `M` is a closed subset of `X`. -/
theorem isClosedEmbedding_subtypeVal_iff_isClosed {M : Set X} :
    IsClosedEmbedding (Subtype.val : M → X) ↔ IsClosed M := by
  constructor
  · intro h
    simpa using h.isClosed_range
  · exact fun h => h.isClosedEmbedding_subtypeVal

/-- Engelking 2.1.D.embedding-closed-open-iff-subspace. The inclusion embedding of a subspace `M`
into `X` is an open embedding exactly when `M` is an open subset of `X`. -/
theorem isOpenEmbedding_subtypeVal_iff_isOpen {M : Set X} :
    IsOpenEmbedding (Subtype.val : M → X) ↔ IsOpen M := by
  constructor
  · intro h
    simpa using h.isOpen_range
  · exact fun h => h.isOpenEmbedding_subtypeVal

end Engelking

end I2_1_D_embedding_closed_open_iff_subspace

section I2_1_D_gf_closed_not_f_or_g

open Set Topology

namespace Engelking

universe u

/-! Counterexamples use a two-point discrete space `TwoD` mapped by `toI` onto a two-point
indiscrete space `TwoI`. The map is continuous but neither closed nor open, because the image of
a single point is not closed (or open) in the indiscrete topology. Constant maps into a point, and
maps out of the empty space, are both closed and open, which gives the composites. -/

/-- Two-point set with the discrete topology. -/
private inductive TwoD : Type u
  | a
  | b

/-- Two-point set with the indiscrete topology. -/
private inductive TwoI : Type u
  | a
  | b

private local instance instTopTwoD : TopologicalSpace TwoD := ⊥

private local instance instDiscreteTwoD : DiscreteTopology TwoD := ⟨rfl⟩

private local instance instTopTwoI : TopologicalSpace TwoI := ⊤

private def toI : TwoD.{u} → TwoI.{u}
  | .a => .a
  | .b => .b

private theorem toI_continuous : Continuous toI :=
  continuous_of_discreteTopology

private theorem toI_not_isClosedMapping : ¬ IsClosedMapping toI := by
  rintro ⟨_, h⟩
  have hc := h {TwoD.a} (isClosed_discrete _)
  rcases (TopologicalSpace.isOpen_top_iff _).1 hc.isOpen_compl with h1 | h1
  · have hm : TwoI.b ∈ (toI '' {TwoD.a})ᶜ := by simp [toI]
    rw [h1] at hm
    simp at hm
  · have hm : TwoI.a ∉ (toI '' {TwoD.a})ᶜ := by simp [toI]
    rw [h1] at hm
    simp at hm

private theorem toI_not_isOpenMapping : ¬ IsOpenMapping toI := by
  rintro ⟨_, h⟩
  have ho := h {TwoD.a} (isOpen_discrete _)
  rcases (TopologicalSpace.isOpen_top_iff _).1 ho with h1 | h1
  · simp [toI] at h1
  · have hm : TwoI.b ∈ toI '' {TwoD.a} := by
      rw [h1]
      trivial
    simp [toI] at hm

/-- Engelking 2.1.D.gf-closed-not-f-or-g. If the composite `g ∘ f` of continuous maps is a closed
mapping, `f` need not be a closed mapping. Existence of a counterexample. -/
theorem exists_isClosedMapping_comp_not_isClosedMapping_left :
    ∃ (X Y Z : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (_ : TopologicalSpace Z)
      (f : X → Y) (g : Y → Z),
      Continuous f ∧ Continuous g ∧ IsClosedMapping (g ∘ f) ∧ ¬ IsClosedMapping f := by
  refine ⟨TwoD.{u}, TwoI.{u}, PUnit.{u+1}, inferInstance, inferInstance, inferInstance,
    toI, fun _ => PUnit.unit, toI_continuous, continuous_const, ?_, toI_not_isClosedMapping⟩
  exact ⟨continuous_const, fun A _ => isClosed_discrete _⟩

/-- Engelking 2.1.D.gf-closed-not-f-or-g. If the composite `g ∘ f` of continuous maps is a closed
mapping, `g` need not be a closed mapping. Existence of a counterexample. -/
theorem exists_isClosedMapping_comp_not_isClosedMapping_right :
    ∃ (X Y Z : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (_ : TopologicalSpace Z)
      (f : X → Y) (g : Y → Z),
      Continuous f ∧ Continuous g ∧ IsClosedMapping (g ∘ f) ∧ ¬ IsClosedMapping g := by
  refine ⟨PEmpty.{u+1}, TwoD.{u}, TwoI.{u}, ⊥, inferInstance, inferInstance,
    fun x => x.elim, toI, continuous_def.2 fun _ _ => trivial, toI_continuous, ?_,
    toI_not_isClosedMapping⟩
  refine ⟨continuous_def.2 fun _ _ => trivial, fun A _ => ?_⟩
  rw [Set.eq_empty_of_isEmpty A, Set.image_empty]
  exact isClosed_empty

/-- Engelking 2.1.D.gf-closed-not-f-or-g. If the composite `g ∘ f` of continuous maps is an open
mapping, `f` need not be an open mapping. Existence of a counterexample. -/
theorem exists_isOpenMapping_comp_not_isOpenMapping_left :
    ∃ (X Y Z : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (_ : TopologicalSpace Z)
      (f : X → Y) (g : Y → Z),
      Continuous f ∧ Continuous g ∧ IsOpenMapping (g ∘ f) ∧ ¬ IsOpenMapping f := by
  refine ⟨TwoD.{u}, TwoI.{u}, PUnit.{u+1}, inferInstance, inferInstance, inferInstance,
    toI, fun _ => PUnit.unit, toI_continuous, continuous_const, ?_, toI_not_isOpenMapping⟩
  exact ⟨continuous_const, fun A _ => isOpen_discrete _⟩

/-- Engelking 2.1.D.gf-closed-not-f-or-g. If the composite `g ∘ f` of continuous maps is an open
mapping, `g` need not be an open mapping. Existence of a counterexample. -/
theorem exists_isOpenMapping_comp_not_isOpenMapping_right :
    ∃ (X Y Z : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (_ : TopologicalSpace Z)
      (f : X → Y) (g : Y → Z),
      Continuous f ∧ Continuous g ∧ IsOpenMapping (g ∘ f) ∧ ¬ IsOpenMapping g := by
  refine ⟨PEmpty.{u+1}, TwoD.{u}, TwoI.{u}, ⊥, inferInstance, inferInstance,
    fun x => x.elim, toI, continuous_def.2 fun _ _ => trivial, toI_continuous, ?_,
    toI_not_isOpenMapping⟩
  refine ⟨continuous_def.2 fun _ _ => trivial, fun A _ => ?_⟩
  rw [Set.eq_empty_of_isEmpty A, Set.image_empty]
  exact isOpen_empty

end Engelking

end I2_1_D_gf_closed_not_f_or_g

section I2_1_D_hereditarily_normal_not_perfectly_normal

open Set Topology
namespace Engelking

universe u

/-! Local constructions for this item: the discrete space `D(𝔪)` and the one-point extension
`A(𝔪)`. Neither is in the glossary, so they are defined here. -/

/-- LOCAL DEF: the discrete space `D(𝔪)` of cardinality `𝔪`, on the chosen type `𝔪.out`. -/
def DiscreteD (m : Cardinal.{u}) : Type u := m.out

instance (m : Cardinal.{u}) : TopologicalSpace (DiscreteD m) := ⊥

instance (m : Cardinal.{u}) : DiscreteTopology (DiscreteD m) := ⟨rfl⟩

/-- LOCAL DEF: the Alexandroff one-point extension `A(𝔪)` of `D(𝔪)`, as Mathlib's `OnePoint`. -/
abbrev AlexD (m : Cardinal.{u}) : Type u := OnePoint (DiscreteD m)

/-! Helper lemmas. They only serve the proofs below. -/

/-- A discrete space is homeomorphic to `D` of its own cardinality. -/
private noncomputable def homeoDiscrete (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    X ≃ₜ DiscreteD (Cardinal.mk X) :=
  { toEquiv := (Classical.choice (Cardinal.eq.1 (Cardinal.mk_out (Cardinal.mk X)))).symm
    continuous_toFun := continuous_of_discreteTopology
    continuous_invFun := continuous_of_discreteTopology }

/-- The cardinality of `A(𝔪)` is `𝔪` when `𝔪` is infinite. -/
private lemma card_alexD {m : Cardinal.{u}} (hm : Cardinal.aleph0 < m) :
    Cardinal.mk (AlexD m) = m := by
  have hD : Cardinal.mk (DiscreteD m) = m := Cardinal.mk_out m
  have h1 : Cardinal.mk (AlexD m) = Cardinal.mk (Option (DiscreteD m)) := rfl
  rw [h1, Cardinal.mk_option, hD, Cardinal.add_one_eq hm.le]

/-- Every subspace of `A(𝔪)` has cardinality at most `𝔪`. -/
private lemma card_le_of_subset {m : Cardinal.{u}} (hm : Cardinal.aleph0 < m)
    (M : Set (AlexD m)) : Cardinal.mk M ≤ m := by
  exact (Cardinal.mk_set_le M).trans (card_alexD hm).le

/-- A point of a subspace `M` other than `∞` is isolated in `M`. -/
private lemma isOpen_singleton_of_ne_infty {m : Cardinal.{u}} (M : Set (AlexD m)) (x : M)
    (hx : x.1 ≠ OnePoint.infty) : IsOpen ({x} : Set M) := by
  obtain ⟨d, hd⟩ := OnePoint.ne_infty_iff_exists.1 hx
  rw [isOpen_induced_iff]
  refine ⟨{x.1}, ?_, ?_⟩
  · have h2 : ({x.1} : Set (AlexD m)) = OnePoint.some '' {d} := by
      rw [Set.image_singleton, hd]
    rw [h2, OnePoint.isOpen_image_coe]
    exact isOpen_discrete _
  · ext y
    simp only [Set.mem_preimage, Set.mem_singleton_iff]
    constructor
    · intro h
      exact Subtype.ext h
    · intro h
      rw [h]

/-- If `∞ ∈ M` and only finitely many points of `M` lie in `D(𝔪)`, then `∞` is isolated in `M`. -/
private lemma isOpen_singleton_infty {m : Cardinal.{u}} (M : Set (AlexD m))
    (hinf : OnePoint.infty ∈ M) (S : Set (DiscreteD m))
    (hS : ∀ d, d ∈ S ↔ OnePoint.some d ∈ M) (hfin : S.Finite) :
    IsOpen ({⟨OnePoint.infty, hinf⟩} : Set M) := by
  rw [isOpen_induced_iff]
  refine ⟨(OnePoint.some '' S)ᶜ, ?_, ?_⟩
  · exact (hfin.image OnePoint.some).isClosed.isOpen_compl
  · ext y
    simp only [Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff]
    constructor
    · intro hy
      refine Subtype.ext ?_
      show y.1 = OnePoint.infty
      by_contra hne
      obtain ⟨d, hd⟩ := OnePoint.ne_infty_iff_exists.1 hne
      apply hy
      refine ⟨d, (hS d).2 ?_, hd⟩
      rw [hd]
      exact y.2
    · intro hy
      rw [hy]
      exact OnePoint.infty_notMem_image_coe

private lemma discrete_of_isOpen_singletons {X : Type u} [TopologicalSpace X]
    (h : ∀ x : X, IsOpen ({x} : Set X)) : DiscreteTopology X :=
  ⟨eq_bot_of_singletons_open h⟩

/-- If `∞ ∈ M`, then `M` is homeomorphic to the one-point compactification of the set
`S = {d | d ∈ M}` of its points in `D(𝔪)`. -/
private noncomputable def homeoOnePointOfMem {m : Cardinal.{u}} (M : Set (AlexD m))
    (hinf : OnePoint.infty ∈ M) (S : Set (DiscreteD m))
    (hS : ∀ d, d ∈ S ↔ OnePoint.some d ∈ M) : OnePoint S ≃ₜ M := by
  have hmem : ∀ p : OnePoint S, OnePoint.map (Subtype.val : S → DiscreteD m) p ∈ M := by
    intro p
    induction p using OnePoint.rec with
    | infty => exact hinf
    | coe s => exact (hS s.1).1 s.2
  have hT : Filter.Tendsto (Subtype.val : S → DiscreteD m) (Filter.coclosedCompact S)
      (Filter.coclosedCompact (DiscreteD m)) := by
    rw [Filter.hasBasis_coclosedCompact.tendsto_right_iff]
    rintro K ⟨_, hKk⟩
    rw [Filter.hasBasis_coclosedCompact.eventually_iff]
    have hfK : K.Finite := hKk.finite_of_discrete
    have hfL : (Subtype.val ⁻¹' K : Set S).Finite := hfK.preimage Subtype.val_injective.injOn
    exact ⟨Subtype.val ⁻¹' K, ⟨hfL.isClosed, hfL.isCompact⟩, fun x hx => hx⟩
  have hcont : Continuous (fun p : OnePoint S => (⟨OnePoint.map (Subtype.val : S → DiscreteD m) p,
      hmem p⟩ : M)) :=
    Continuous.subtype_mk (OnePoint.continuous_map continuous_subtypeVal hT) hmem
  have hinj : Function.Injective (fun p : OnePoint S => (⟨OnePoint.map (Subtype.val : S → DiscreteD m) p,
      hmem p⟩ : M)) := by
    intro p q hpq
    have h : OnePoint.map (Subtype.val : S → DiscreteD m) p =
        OnePoint.map (Subtype.val : S → DiscreteD m) q := congrArg Subtype.val hpq
    induction p using OnePoint.rec <;> induction q using OnePoint.rec
    · rfl
    · simp at h
    · simp at h
    · have hs : _ = _ := Subtype.ext (by simpa using h)
      rw [hs]
  have hsurj : Function.Surjective (fun p : OnePoint S => (⟨OnePoint.map (Subtype.val : S → DiscreteD m) p,
      hmem p⟩ : M)) := by
    rintro ⟨x, hx⟩
    induction x using OnePoint.rec with
    | infty => exact ⟨OnePoint.infty, rfl⟩
    | coe d => exact ⟨OnePoint.some ⟨d, (hS d).2 hx⟩, rfl⟩
  let e : OnePoint S ≃ M :=
    Equiv.ofBijective _ ⟨hinj, hsurj⟩
  exact Continuous.homeoOfEquivCompactToT2 (f := e) hcont

/-- Engelking 2.1.D.hereditarily-normal-not-perfectly-normal.
Every subspace of `A(m)`, for `m` above `ℵ₀`, is homeomorphic to some `D(n)` or `A(n)` with
`n ≤ m`. -/
theorem subspace_alexD_homeomorph {m : Cardinal.{u}} (hm : Cardinal.aleph0 < m)
    (M : Set (AlexD m)) :
    ∃ n : Cardinal.{u}, n ≤ m ∧
      (Nonempty (M ≃ₜ DiscreteD n) ∨ Nonempty (M ≃ₜ AlexD n)) := by
  by_cases hinf : (OnePoint.infty : AlexD m) ∈ M
  · by_cases hfin : (OnePoint.some ⁻¹' M : Set (DiscreteD m)).Finite
    · have : DiscreteTopology M := discrete_of_isOpen_singletons (fun x => by
        by_cases hx : x.1 = OnePoint.infty
        · have hx' : x = ⟨OnePoint.infty, hinf⟩ := Subtype.ext hx
          rw [hx']
          exact isOpen_singleton_infty M hinf _ (fun d => Iff.rfl) hfin
        · exact isOpen_singleton_of_ne_infty M x hx)
      exact ⟨Cardinal.mk M, card_le_of_subset hm M, Or.inl ⟨homeoDiscrete M⟩⟩
    · refine ⟨Cardinal.mk (OnePoint.some ⁻¹' M : Set (DiscreteD m)), ?_, Or.inr ⟨?_⟩⟩
      · exact (Cardinal.mk_set_le _).trans (Cardinal.mk_out m).le
      · exact (homeoOnePointOfMem M hinf _ (fun d => Iff.rfl)).symm.trans
          (Homeomorph.onePointCongr (homeoDiscrete _))
  · have : DiscreteTopology M := discrete_of_isOpen_singletons (fun x =>
      isOpen_singleton_of_ne_infty M x (fun h => hinf (by rw [← h]; exact x.2)))
    exact ⟨Cardinal.mk M, card_le_of_subset hm M, Or.inl ⟨homeoDiscrete M⟩⟩

/-- Engelking 2.1.D.hereditarily-normal-not-perfectly-normal.
For an infinite cardinal `m` above `ℵ₀`, the space `A(m)` is hereditarily normal. -/
theorem isHereditarilyNormal_alexD {m : Cardinal.{u}} (hm : Cardinal.aleph0 < m) :
    IsHereditarilyNormal (AlexD m) := by
  rw [Engelking.isHereditarilyNormal_iff]
  intro M
  rw [Engelking.isNormalSpace_iff_t4Space]
  obtain ⟨_, _, h⟩ := subspace_alexD_homeomorph hm M
  rcases h with h | h
  · exact (Classical.choice h).symm.t4Space
  · exact (Classical.choice h).symm.t4Space

/-- Engelking 2.1.D.hereditarily-normal-not-perfectly-normal.
For `m` above `ℵ₀`, the space `A(m)` is not perfectly normal. -/
theorem not_isPerfectlyNormal_alexD {m : Cardinal.{u}} (hm : Cardinal.aleph0 < m) :
    ¬ IsPerfectlyNormal (AlexD m) := by
  intro hPN
  obtain ⟨T, hTo, hTc, hTeq⟩ := hPN.2 _ OnePoint.isClosed_infty
  have hcover : (Set.univ : Set (DiscreteD m)) ⊆
      ⋃ U ∈ T, (OnePoint.some ⁻¹' U)ᶜ := by
    intro d _
    have hd : OnePoint.some d ∉ ⋂₀ T := by
      rw [← hTeq, Set.mem_singleton_iff]
      exact OnePoint.coe_ne_infty d
    obtain ⟨U, hUT, hdU⟩ : ∃ U ∈ T, OnePoint.some d ∉ U := by
      by_contra hc
      exact hd (Set.mem_sInter.2 fun U hU => by_contra fun h' => hc ⟨U, hU, h'⟩)
    exact Set.mem_biUnion hUT hdU
  have hfin : ∀ U ∈ T, ((OnePoint.some ⁻¹' U : Set (DiscreteD m))ᶜ).Finite := by
    intro U hU
    have hinf : OnePoint.infty ∈ U := by
      have h0 : OnePoint.infty ∈ ({OnePoint.infty} : Set (AlexD m)) := rfl
      rw [hTeq] at h0
      exact Set.mem_sInter.1 h0 U hU
    exact ((OnePoint.isOpen_iff_of_mem' hinf).1 (hTo U hU)).1.finite_of_discrete
  have hcount : Countable (DiscreteD m) := by
    rw [← Set.countable_univ_iff]
    exact Set.Countable.mono hcover
      (Set.Countable.biUnion hTc fun U hU => (hfin U hU).countable)
  have hle : Cardinal.mk (DiscreteD m) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hcount
  have heq : Cardinal.mk (DiscreteD m) = m := Cardinal.mk_out m
  rw [heq] at hle
  exact absurd hm (not_lt.2 hle)

/-- Engelking 2.1.D.hereditarily-normal-not-perfectly-normal.
The implication "hereditarily normal implies perfectly normal" does not hold for all spaces in
universe `u`; `A(m)` for `m` above `ℵ₀` is a counterexample. -/
theorem not_forall_isHereditarilyNormal_imp_isPerfectlyNormal :
    ¬ ∀ (X : Type u) [TopologicalSpace X], IsHereditarilyNormal X → IsPerfectlyNormal X := by
  intro h
  exact not_isPerfectlyNormal_alexD Cardinal.aleph0_lt_aleph_one
    (h (AlexD (Cardinal.aleph 1)) (isHereditarilyNormal_alexD Cardinal.aleph0_lt_aleph_one))

end Engelking

end I2_1_D_hereditarily_normal_not_perfectly_normal

section I2_1_D_homeomorphic_embedding_closure

open Set Topology
namespace Engelking

universe u v w

/-- Engelking 2.1.D.homeomorphic-embedding-closure.
The composition of two homeomorphic embeddings is a homeomorphic embedding. -/
theorem isEmbedding_comp_of_isEmbedding
    {X : Type u} {Y : Type v} {Z : Type w}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : IsEmbedding f) (hg : IsEmbedding g) :
    IsEmbedding (g ∘ f) := by
  exact hg.comp hf

/-- Engelking 2.1.D.homeomorphic-embedding-closure.
Restricting a homeomorphic embedding to any subspace of its domain, keeping the codomain,
gives a homeomorphic embedding. -/
theorem isEmbedding_domRestrict_of_isEmbedding
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) (M : Set X) :
    IsEmbedding (M.domRestrict f) := by
  exact hf.comp IsEmbedding.subtypeVal

/-- Engelking 2.1.D.homeomorphic-embedding-closure.
Restricting a homeomorphic embedding to any subspace of its domain, with codomain the image
of that subspace, gives a homeomorphic embedding. -/
theorem isEmbedding_restrict_image_of_isEmbedding
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) (M : Set X) :
    IsEmbedding (Set.MapsTo.restrict f M (f '' M) (Set.mapsTo_image f M)) := by
  exact (isEmbedding_domRestrict_of_isEmbedding hf M).codRestrict (f '' M)
    (fun x => Set.mem_image_of_mem f x.2)

/-- Engelking 2.1.D.homeomorphic-embedding-closure.
A homeomorphic embedding is a closed mapping if and only if its image is a closed set. -/
theorem isClosedMapping_iff_isClosed_range_of_isEmbedding
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) :
    IsClosedMapping f ↔ IsClosed (Set.range f) := by
  constructor
  · intro h
    have hu := h.2 univ isClosed_univ
    rwa [Set.image_univ] at hu
  · intro hr
    unfold IsClosedMapping
    refine ⟨hf.continuous, fun A hA => ?_⟩
    obtain ⟨c, hc, heq⟩ := hf.isInducing.image_eq_isClosed_inter_range hA
    rw [heq]
    exact hc.inter hr

/-- Engelking 2.1.D.homeomorphic-embedding-closure.
A homeomorphic embedding is an open mapping if and only if its image is an open set. -/
theorem isOpenMapping_iff_isOpen_range_of_isEmbedding
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) :
    IsOpenMapping f ↔ IsOpen (Set.range f) := by
  constructor
  · intro h
    have hu := h.2 univ isOpen_univ
    rwa [Set.image_univ] at hu
  · intro hr
    unfold IsOpenMapping
    exact ⟨hf.continuous, hf.isInducing.isOpenMap hr⟩

end Engelking

end I2_1_D_homeomorphic_embedding_closure

section I2_1_D_normality_not_hereditary

open Set Topology
namespace Engelking

universe u

/-! Local helpers. The book's witness (Example 2.3.36) is built from the one-point
compactifications `A(ℵ₀)` and `A(𝔠)` of discrete spaces. We reproduce that argument here in
universe `u` (via `ULift`), so that the item does not depend on later items of the book. -/

/-- A copy of `S` carrying the discrete topology. -/
private def dscCopy (S : Type u) : Type u := S

private local instance dscCopyTop (S : Type u) : TopologicalSpace (dscCopy S) := ⊥

private local instance dscCopyDiscrete (S : Type u) : DiscreteTopology (dscCopy S) := ⟨rfl⟩

/-- The one-point space over a discrete set `S`; its accumulation point is `OnePoint.infty`. -/
private abbrev alexD (S : Type u) : Type u := OnePoint (dscCopy S)

/-- The subspace `X × Y \ {(∞, ∞)}`. -/
private def zSet_I2_1_D_normality_not_hereditary (S T : Type u) : Set (alexD S × alexD T) :=
  {(OnePoint.infty, OnePoint.infty)}ᶜ

private theorem mem_zSet_iff {S T : Type u} {a : alexD S} {b : alexD T} :
    (a, b) ∈ zSet_I2_1_D_normality_not_hereditary S T ↔ ¬ (a = OnePoint.infty ∧ b = OnePoint.infty) := by
  simp [zSet_I2_1_D_normality_not_hereditary, Prod.ext_iff]

private theorem finite_not_mem_of_isOpen' {S : Type u} {Q : Set (alexD S)}
    (hQ : IsOpen Q) (h : (OnePoint.infty : alexD S) ∈ Q) :
    {s : S | OnePoint.some (s : dscCopy S) ∉ Q}.Finite :=
  ((OnePoint.isOpen_iff_of_mem h).1 hQ).2.finite_of_discrete

private theorem isNormalSpace_prod_alexD (S T : Type u) :
    IsNormalSpace (alexD S × alexD T) := by
  rw [isNormalSpace_iff_t4Space]
  infer_instance

private theorem not_isNormalSpace_zSet {S T : Type u} [Countable S] [Infinite S]
    (hT : ¬ Countable T) : ¬ IsNormalSpace ↥(zSet_I2_1_D_normality_not_hereditary S T) := by
  rintro ⟨-, hN⟩
  have hAc : IsClosed {z : ↥(zSet_I2_1_D_normality_not_hereditary S T) | z.1.2 = OnePoint.infty} :=
    isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  have hBc : IsClosed {z : ↥(zSet_I2_1_D_normality_not_hereditary S T) | z.1.1 = OnePoint.infty} :=
    isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  have hdisj : {z : ↥(zSet_I2_1_D_normality_not_hereditary S T) | z.1.2 = OnePoint.infty} ∩
      {z : ↥(zSet_I2_1_D_normality_not_hereditary S T) | z.1.1 = OnePoint.infty} = ∅ := by
    ext z
    simp only [Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false,
      not_and]
    intro h1 h2
    exact (mem_zSet_iff (a := z.1.1) (b := z.1.2)).1 z.2 ⟨h2, h1⟩
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hN _ _ hAc hBc hdisj
  obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 hU
  obtain ⟨O', hO', hOV⟩ := isOpen_induced_iff.1 hV
  have memU : ∀ z : ↥(zSet_I2_1_D_normality_not_hereditary S T), z ∈ U ↔ z.1 ∈ O := fun z => by rw [← hOU]; rfl
  have memV : ∀ z : ↥(zSet_I2_1_D_normality_not_hereditary S T), z ∈ V ↔ z.1 ∈ O' := fun z => by rw [← hOV]; rfl
  -- Every point `(x, ∞)` with `x` finite lies in `U`.
  have hA_mem : ∀ x : S,
      ((OnePoint.some (x : dscCopy S)), (OnePoint.infty : alexD T)) ∈ O := by
    intro x
    have hzZ : ((OnePoint.some (x : dscCopy S)), (OnePoint.infty : alexD T)) ∈ zSet_I2_1_D_normality_not_hereditary S T :=
      mem_zSet_iff.2 fun h => OnePoint.coe_ne_infty _ h.1
    have hmem := hAU (show (⟨_, hzZ⟩ : ↥(zSet_I2_1_D_normality_not_hereditary S T)) ∈
      {z : ↥(zSet_I2_1_D_normality_not_hereditary S T) | z.1.2 = OnePoint.infty} from rfl)
    exact (memU _).1 hmem
  choose u v hu hv hxu hyv hsub using
    fun x : S => isOpen_prod_iff.1 hO _ _ (hA_mem x)
  -- The finitely many bad points of each `v x` form a countable set; pick `y` outside it.
  have hfin : ∀ x : S, {s : T | OnePoint.some (s : dscCopy T) ∉ v x}.Finite :=
    fun x => finite_not_mem_of_isOpen' (hv x) (hyv x)
  have hcount : (⋃ x : S, {s : T | OnePoint.some (s : dscCopy T) ∉ v x}).Countable :=
    Set.countable_iUnion fun x => (hfin x).countable
  obtain ⟨y, hy⟩ : ∃ y : T,
      y ∉ ⋃ x : S, {s : T | OnePoint.some (s : dscCopy T) ∉ v x} := by
    by_contra hcon
    simp only [not_exists, not_not] at hcon
    exact hT (Set.countable_univ_iff.mp (Set.Countable.mono (fun t _ => hcon t) hcount))
  have hyv' : ∀ x : S, (OnePoint.some (y : dscCopy T)) ∈ v x := by
    intro x
    by_contra h
    exact hy (Set.mem_iUnion.2 ⟨x, h⟩)
  -- Hence the whole "row" over `y` lies in `O`, i.e. in `U`.
  have hrowO : ∀ x : S,
      ((OnePoint.some (x : dscCopy S)), (OnePoint.some (y : dscCopy T))) ∈ O :=
    fun x => hsub x (Set.mk_mem_prod (hxu x) (hyv' x))
  -- The point `(∞, y)` lies in `V`; a neighbourhood of it in `V` meets the row over `y`.
  have hzB : ((OnePoint.infty : alexD S), (OnePoint.some (y : dscCopy T))) ∈ zSet_I2_1_D_normality_not_hereditary S T :=
    mem_zSet_iff.2 fun h => OnePoint.coe_ne_infty _ h.2
  have hBy := hBV (show (⟨_, hzB⟩ : ↥(zSet_I2_1_D_normality_not_hereditary S T)) ∈
    {z : ↥(zSet_I2_1_D_normality_not_hereditary S T) | z.1.1 = OnePoint.infty} from rfl)
  obtain ⟨u', v', hu', hv', hinf, hyy, hsub'⟩ :=
    isOpen_prod_iff.1 hO' _ _ ((memV _).1 hBy)
  have hfin' := finite_not_mem_of_isOpen' hu' hinf
  obtain ⟨x, hx⟩ : ∃ x : S, OnePoint.some (x : dscCopy S) ∈ u' := by
    by_contra hcon
    simp only [not_exists] at hcon
    exact Set.infinite_univ (hfin'.subset fun t _ => hcon t)
  have hzZ : ((OnePoint.some (x : dscCopy S)), (OnePoint.some (y : dscCopy T))) ∈ zSet_I2_1_D_normality_not_hereditary S T :=
    mem_zSet_iff.2 fun h => OnePoint.coe_ne_infty _ h.1
  have hboth : (⟨_, hzZ⟩ : ↥(zSet_I2_1_D_normality_not_hereditary S T)) ∈ U ∩ V :=
    ⟨(memU _).2 (hrowO x), (memV _).2 (hsub' (Set.mk_mem_prod hx hyy))⟩
  rw [hUV] at hboth
  simp at hboth

/-- Engelking 2.1.D.normality-not-hereditary.
Normality is not a hereditary property: it is not the case that every subspace of every
normal space is normal. The witness is constructed in the book's Example 2.3.36. -/
theorem not_isHereditary_isNormalSpace : ¬ IsHereditary.{u} IsNormalSpace := by
  intro h
  have hT : ¬ Countable (ULift.{u} ℝ) := fun hc => by
    have : Countable ℝ := ULift.up_injective.countable
    exact Cardinal.not_countable_real Set.countable_univ
  exact not_isNormalSpace_zSet (S := ULift.{u} ℕ) (T := ULift.{u} ℝ) hT
    (h (alexD (ULift.{u} ℕ) × alexD (ULift.{u} ℝ)) (isNormalSpace_prod_alexD _ _)
      (zSet_I2_1_D_normality_not_hereditary (ULift.{u} ℕ) (ULift.{u} ℝ)))

end Engelking

end I2_1_D_normality_not_hereditary

section I2_1_D_restriction_images_preimages

open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.1.D.restriction-images-preimages.
Images under the restriction `f|M : M → Y` of subsets `A ⊆ M` agree with images under `f`. -/
theorem image_domRestrict_preimage_val_eq_image
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (_hf : Continuous f) {M : Set X} {A : Set X} (hA : A ⊆ M) :
    (M.domRestrict f) '' (Subtype.val ⁻¹' A) = f '' A := by
  ext y
  constructor
  · rintro ⟨⟨x, hx⟩, hxA, rfl⟩
    exact ⟨x, hxA, rfl⟩
  · rintro ⟨x, hxA, rfl⟩
    exact ⟨⟨x, hA hxA⟩, hxA, rfl⟩

/-- Engelking 2.1.D.restriction-images-preimages.
Inverse images under the restriction `f|M : M → Y` of an arbitrary `B ⊆ Y`, pushed back into `X`,
give `M ∩ f⁻¹(B)`. -/
theorem val_image_domRestrict_preimage_eq_inter_preimage
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (_hf : Continuous f) (M : Set X) (B : Set Y) :
    Subtype.val '' ((M.domRestrict f) ⁻¹' B) = M ∩ f ⁻¹' B := by
  ext x
  constructor
  · rintro ⟨⟨y, hy⟩, hyB, rfl⟩
    exact ⟨hy, hyB⟩
  · rintro ⟨hxM, hxB⟩
    exact ⟨⟨x, hxM⟩, hxB, rfl⟩

/-- Engelking 2.1.D.restriction-images-preimages.
Images under the restriction `f|M : M → f(M)`, with codomain the subspace `f(M)`, of subsets
`A ⊆ M` agree with images under `f`. -/
theorem image_restrict_codomain_preimage_val_eq_image
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (_hf : Continuous f) {M : Set X} {A : Set X} (hA : A ⊆ M) :
    Subtype.val '' ((Set.MapsTo.restrict f M (f '' M) (Set.mapsTo_image f M)) ''
      (Subtype.val ⁻¹' A)) = f '' A := by
  ext y
  constructor
  · rintro ⟨z, ⟨⟨x, hx⟩, hxA, rfl⟩, rfl⟩
    exact ⟨x, hxA, rfl⟩
  · rintro ⟨x, hxA, rfl⟩
    exact ⟨_, ⟨⟨x, hA hxA⟩, hxA, rfl⟩, rfl⟩

/-- Engelking 2.1.D.restriction-images-preimages.
Inverse images under the restriction `f|M : M → f(M)` of a subset `B ⊆ f(M)`, pushed back into
`X`, give `M ∩ f⁻¹(B)`. -/
theorem val_image_restrict_codomain_preimage_eq_inter_preimage
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (_hf : Continuous f) {M : Set X} {B : Set Y} (_hB : B ⊆ f '' M) :
    Subtype.val '' ((Set.MapsTo.restrict f M (f '' M) (Set.mapsTo_image f M)) ⁻¹'
      (Subtype.val ⁻¹' B)) = M ∩ f ⁻¹' B := by
  ext x
  constructor
  · rintro ⟨⟨y, hy⟩, hyB, rfl⟩
    exact ⟨hy, hyB⟩
  · rintro ⟨hxM, hxB⟩
    exact ⟨⟨x, hxM⟩, hxB, rfl⟩

/-- Engelking 2.1.D.restriction-images-preimages.
Images under the restriction `f_L : f⁻¹(L) → L` of subsets `A ⊆ f⁻¹(L)` agree with images under
`f`. -/
theorem image_restrictToPreimage_preimage_val_eq_image
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (_hf : Continuous f) {L : Set Y} {A : Set X} (hA : A ⊆ f ⁻¹' L) :
    Subtype.val '' ((Set.MapsTo.restrict f (f ⁻¹' L) L (Set.mapsTo_preimage f L)) ''
      (Subtype.val ⁻¹' A)) = f '' A := by
  ext y
  constructor
  · rintro ⟨z, ⟨⟨x, hx⟩, hxA, rfl⟩, rfl⟩
    exact ⟨x, hxA, rfl⟩
  · rintro ⟨x, hxA, rfl⟩
    exact ⟨_, ⟨⟨x, hA hxA⟩, hxA, rfl⟩, rfl⟩

/-- Engelking 2.1.D.restriction-images-preimages.
Inverse images under the restriction `f_L : f⁻¹(L) → L` of subsets `B ⊆ L` give `f⁻¹(B)`. -/
theorem val_image_restrictToPreimage_preimage_eq_preimage
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (_hf : Continuous f) {L : Set Y} {B : Set Y} (hB : B ⊆ L) :
    Subtype.val '' ((Set.MapsTo.restrict f (f ⁻¹' L) L (Set.mapsTo_preimage f L)) ⁻¹'
      (Subtype.val ⁻¹' B)) = f ⁻¹' B := by
  ext x
  constructor
  · rintro ⟨⟨y, hy⟩, hyB, rfl⟩
    exact hyB
  · intro hx
    exact ⟨⟨x, hB hx⟩, hx, rfl⟩

end Engelking

end I2_1_D_restriction_images_preimages

section I2_1_D_retract_extension_characterization

open Set Topology
namespace Engelking

universe u

/-- Engelking 2.1.D.retract-extension-characterization.
A subspace `M` of `X` is a retract of `X` exactly when every continuous mapping of `M` into a
space `Y` extends continuously over `X`. -/
theorem isRetract_iff_forall_isContinuouslyExtendable {X : Type u} [TopologicalSpace X]
    (M : Set X) :
    IsRetract M ↔
      ∀ (Y : Type u) [TopologicalSpace Y] (f : M → Y), Continuous f →
        IsContinuouslyExtendable M f := by
  constructor
  · rintro ⟨g, ⟨hgc, hgg⟩, hrange⟩ Y _ f hf
    -- Points of `M` are fixed by `g`, since they are values of `g`.
    have hmem : ∀ x, g x ∈ M := fun x => by rw [← hrange]; exact mem_range_self x
    have hfix : ∀ m : X, m ∈ M → g m = m := fun m hm => by
      rw [← hrange] at hm
      obtain ⟨y, rfl⟩ := hm
      exact hgg y
    -- Compose `f` with the corestricted retraction.
    refine ⟨fun x => f ⟨g x, hmem x⟩, hf.comp (hgc.subtype_mk hmem), ?_⟩
    funext m
    show f ⟨g m, hmem m⟩ = f m
    congr 1
    exact Subtype.ext (hfix m m.2)
  · intro h
    -- Extend the identity of `M` to a retraction of `X` onto `M`.
    obtain ⟨F, hFc, hF⟩ := h M (fun m => m) continuous_id
    have hfix : ∀ m : M, F (m : X) = m := fun m => congrFun hF m
    refine ⟨fun x => (F x : X), ⟨continuous_subtypeVal.comp hFc, ?_⟩, ?_⟩
    · intro x
      show ((F ((F x : M) : X)) : X) = ((F x : M) : X)
      rw [hfix (F x)]
    · ext y
      constructor
      · rintro ⟨x, rfl⟩
        exact (F x).2
      · intro hy
        exact ⟨y, congrArg Subtype.val (hfix ⟨y, hy⟩)⟩

/-- Engelking 2.1.D.retract-extension-characterization.
A subspace `M` of `X` is a retract of `X` exactly when there is a continuous mapping `r` of `X`
onto `M` that is the identity on `M`. -/
theorem isRetract_iff_exists_continuous_retraction_onto {X : Type u} [TopologicalSpace X]
    (M : Set X) :
    IsRetract M ↔
      ∃ r : X → M, Continuous r ∧ ∀ m : M, r (m : X) = m := by
  constructor
  · rintro ⟨g, ⟨hgc, hgg⟩, hrange⟩
    have hmem : ∀ x, g x ∈ M := fun x => by rw [← hrange]; exact mem_range_self x
    have hfix : ∀ m : X, m ∈ M → g m = m := fun m hm => by
      rw [← hrange] at hm
      obtain ⟨y, rfl⟩ := hm
      exact hgg y
    exact ⟨fun x => ⟨g x, hmem x⟩, hgc.subtype_mk hmem, fun m => Subtype.ext (hfix m m.2)⟩
  · rintro ⟨r, hrc, hr⟩
    refine ⟨fun x => (r x : X), ⟨continuous_subtypeVal.comp hrc, ?_⟩, ?_⟩
    · intro x
      show ((r ((r x : M) : X)) : X) = ((r x : M) : X)
      rw [hr (r x)]
    · ext y
      constructor
      · rintro ⟨x, rfl⟩
        exact (r x).2
      · intro hy
        exact ⟨y, congrArg Subtype.val (hr ⟨y, hy⟩)⟩

end Engelking

end I2_1_D_retract_extension_characterization

section I2_1_D_separated_sets_facts

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.D.separated-sets-facts: for disjoint sets, separation is equivalent to each set
containing no accumulation point of the other. -/
theorem areSeparated_iff_inter_derived_eq_empty_of_disjoint {A B : Set X} (hAB : Disjoint A B) :
    AreSeparated A B ↔ A ∩ derived B = ∅ ∧ derived A ∩ B = ∅ := by
  -- The closure of a set is the set together with its accumulation points; the set part is
  -- disjoint from the other set, so only the accumulation points matter.
  have hdisj : A ∩ B = ∅ := Set.disjoint_iff_inter_eq_empty.mp hAB
  have h1 : A ∩ closure B = A ∩ derived B := by
    rw [closure_eq_self_union_derivedSet, derived_eq_derivedSet, Set.inter_union_distrib_left,
      hdisj, Set.empty_union]
  have h2 : closure A ∩ B = derived A ∩ B := by
    rw [closure_eq_self_union_derivedSet, derived_eq_derivedSet, Set.union_inter_distrib_right,
      hdisj, Set.empty_union]
  unfold AreSeparated
  rw [h1, h2]

/-- Engelking 2.1.D.separated-sets-facts: any two disjoint closed sets are separated. -/
theorem areSeparated_of_disjoint_of_isClosed {A B : Set X} (hAB : Disjoint A B)
    (hA : IsClosed A) (hB : IsClosed B) : AreSeparated A B := by
  unfold AreSeparated
  rw [hA.closure_eq, hB.closure_eq]
  exact ⟨Set.disjoint_iff_inter_eq_empty.mp hAB, Set.disjoint_iff_inter_eq_empty.mp hAB⟩

/-- Engelking 2.1.D.separated-sets-facts: any two disjoint open sets are separated. -/
theorem areSeparated_of_disjoint_of_isOpen {A B : Set X} (hAB : Disjoint A B)
    (hA : IsOpen A) (hB : IsOpen B) : AreSeparated A B := by
  unfold AreSeparated
  exact ⟨Set.disjoint_iff_inter_eq_empty.mp (hAB.closure_right hA),
    Set.disjoint_iff_inter_eq_empty.mp (hAB.closure_left hB)⟩

/-- Engelking 2.1.D.separated-sets-facts: subsets of separated sets are separated. -/
theorem AreSeparated.mono {A B A₁ B₁ : Set X} (h : AreSeparated A B)
    (hA₁ : A₁ ⊆ A) (hB₁ : B₁ ⊆ B) : AreSeparated A₁ B₁ := by
  unfold AreSeparated at h ⊢
  obtain ⟨h1, h2⟩ := h
  refine ⟨Set.eq_empty_of_subset_empty (fun x hx => ?_),
    Set.eq_empty_of_subset_empty (fun x hx => ?_)⟩
  · have hmem : x ∈ A ∩ closure B := ⟨hA₁ hx.1, closure_mono hB₁ hx.2⟩
    rw [h1] at hmem
    exact hmem
  · have hmem : x ∈ closure A ∩ B := ⟨closure_mono hA₁ hx.1, hB₁ hx.2⟩
    rw [h2] at hmem
    exact hmem

end Engelking

end I2_1_D_separated_sets_facts

section I2_1_D_subspace_subset_convention

open Set Topology

namespace Engelking

-- Engelking 2.1.D.subspace-subset-convention.
-- This item is a notational convention, not a mathematical claim: "subspace" and "subset" are used
-- interchangeably, so a property of a subset means that property of the subspace with the subspace
-- topology. It asserts no result, so it has no theorem to state. The convention is applied in the
-- statements that use it, for example `Separable ↥M` for a separable subset `M` and
-- `CompactSpace ↥M` for a compact subset `M`. See `docs/glossary/2.1.md`.

end Engelking

end I2_1_D_subspace_subset_convention

section I2_1_D_subspace_topology_equals_i_M_topology

open Set Topology
namespace Engelking

universe u

/-- Engelking 2.1.D.subspace-topology-equals-i_M-topology. The subspace topology on a subset `M`
of `X` is the topology generated by the inclusion `i_M : M → X` (a single mapping, so the family
is indexed by a one-point set). -/
theorem subspace_topology_isGeneratedByMaps {X : Type u} [TopologicalSpace X] (M : Set X) :
    Engelking.IsGeneratedByMaps (S := Unit) (Y := fun _ => X) (fun _ : Unit => (Subtype.val : M → X)) := by
  -- The family is a single map, so the generated topology is the pullback of the topology of `X`.
  rw [isGeneratedByMaps_iff, iInf_unique]
  rfl

/-- Engelking 2.1.D.subspace-topology-equals-i_M-topology. Same claim in Mathlib's form: the
subspace topology on `M` is the induced topology of the inclusion `i_M : M → X`. -/
theorem subspace_topology_eq_induced_subtypeVal {X : Type u} [TopologicalSpace X] (M : Set X) :
    (inferInstance : TopologicalSpace M) = TopologicalSpace.induced (Subtype.val : M → X) inferInstance := by
  -- The subspace topology is by definition the induced topology of the inclusion.
  rfl

end Engelking

end I2_1_D_subspace_topology_equals_i_M_topology

section I2_2_1

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.2.1. A subset of a sum of spaces is closed exactly when its trace on each
summand is closed in that summand. The trace on the summand `s` is the preimage of `A` under the
embedding `Sigma.mk s`. -/
theorem isClosed_sum_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (A : Set (Σ s, X s)) :
    IsClosed A ↔ ∀ s, IsClosed (Sigma.mk s ⁻¹' A : Set (X s)) := by
  -- Closed sets are complements of open sets, and the trace of a complement is the complement
  -- of the trace, so the claim is the open-set characterisation applied to `Aᶜ`.
  rw [← isOpen_compl_iff, isOpen_sum_iff]
  simp only [Set.preimage_compl, isOpen_compl_iff]

end Engelking

end I2_2_1

section I2_2_2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.2.2. In a sum of spaces, the image of each summand under the canonical
embedding is both open and closed in the sum. -/
theorem isClopen_range_sigmaMk {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (s : S) :
    IsClopen (Set.range (Sigma.mk s : X s → Σ s, X s)) := by
  -- Each summand is open, and its complement is a union of the other summands, which
  -- is open too. Mathlib has this as a single lemma about sigma types.
  exact _root_.isClopen_range_sigmaMk

end Engelking

end I2_2_2

section I2_2_3

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.2.3. For a family of subspaces `A s ⊆ X s`, the sum of the subspaces `A s` and the
subspace of the sum of the `X s` on the union of the `A s` determine the same topology on that
union. Here the disjointness of the family is built into the tagged type `Σ s, X s`, and the union
`⋃ A s` is the set of tagged points `⟨s, x⟩` with `x ∈ A s`. The statement asserts a homeomorphism
between the two spaces that sends each tagged point to itself, which is the same as equality of the
two topologies on the common underlying set. -/
theorem homeomorph_sigma_subspaces_subspace_sigma {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (A : ∀ s, Set (X s)) :
    ∃ e : Homeomorph (Σ s, ↥(A s)) ↥{p : (Σ s, X s) | p.2 ∈ A p.1},
      ∀ q : Σ s, ↥(A s), (e q : Σ s, X s) = ⟨q.1, q.2.1⟩ := by
  -- The inclusion of the sum of the `A s` into the sum of the `X s` is an embedding, since each
  -- summand inclusion is and the index map is the identity.
  let f : (Σ s, ↥(A s)) → Σ s, X s := Sigma.map id (fun s => Subtype.val)
  have hf : Topology.IsEmbedding f :=
    (isEmbedding_sum_map_iff (X := fun s => ↥(A s)) (Y := X) (fun s => Subtype.val)).2
      (fun s => Topology.IsEmbedding.subtypeVal)
  -- Its image is exactly the union of the `A s`, described as the tagged points.
  have hrange : Set.range f = {p : (Σ s, X s) | p.2 ∈ A p.1} := by
    ext p
    constructor
    · rintro ⟨⟨s, a⟩, rfl⟩
      exact a.2
    · intro hp
      exact ⟨⟨p.1, ⟨p.2, hp⟩⟩, rfl⟩
  refine ⟨(hf.toHomeomorph.trans (Homeomorph.setCongr hrange)), fun q => rfl⟩

end Engelking

end I2_2_3

section I2_2_4

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.2.4. If a space `X` is the union of a family `U` of pairwise disjoint open
subsets, then `X` is the topological sum of the family `U`: the sum of the subspaces `U s` is
homeomorphic to `X` by the map that forgets the index. -/
theorem homeomorph_sigma_subtype_of_isOpen_pairwiseDisjoint_iUnion_eq_univ
    {X : Type u} [TopologicalSpace X] {S : Type u}
    (U : S → Set X) (hopen : ∀ s, IsOpen (U s))
    (hdisj : Pairwise fun s t => Disjoint (U s) (U t))
    (hcover : ⋃ s, U s = univ) :
    ∃ h : (Σ s, ↥(U s)) ≃ₜ X, ∀ (s : S) (x : ↥(U s)), h ⟨s, x⟩ = (x : X) := by
  -- The book's point: the underlying sets agree, and the topologies agree because open sets
  -- can be read off summand by summand. We take the map that forgets the index as the candidate.
  let f : (Σ s, ↥(U s)) → X := fun p => p.2.1
  -- Injective: two points in different summands would lie in disjoint open sets, so they cannot
  -- have the same image.
  have hinj : Function.Injective f := by
    rintro ⟨s, x⟩ ⟨t, y⟩ h
    have hxy : (x : X) = y := h
    by_cases hst : s = t
    · subst hst
      have : x = y := Subtype.ext hxy
      rw [this]
    · exfalso
      have hx : (y : X) ∈ U s := hxy ▸ x.2
      exact Set.disjoint_left.1 (hdisj hst) hx y.2
  -- Surjective: the summands cover `X`.
  have hsurj : Function.Surjective f := by
    intro x
    have hx : x ∈ ⋃ s, U s := hcover ▸ mem_univ x
    obtain ⟨s, hs⟩ := mem_iUnion.1 hx
    exact ⟨⟨s, ⟨x, hs⟩⟩, rfl⟩
  let e : (Σ s, ↥(U s)) ≃ X := Equiv.ofBijective f ⟨hinj, hsurj⟩
  -- Continuity: each summand inclusion is continuous, so the map out of the sum is.
  have hcont : Continuous e :=
    continuous_sigma fun s => continuous_subtypeVal
  -- Openness: the image of an open set `W` of the sum is the union over `s` of the images of
  -- `W ∩ X_s`, each open in `U s` and hence open in `X` since `U s` is open.
  have hopenMap : IsOpenMap e := by
    intro W hW
    have himage : e '' W =
        ⋃ s, Subtype.val '' ((fun y : ↥(U s) => (⟨s, y⟩ : Σ s, ↥(U s))) ⁻¹' W) := by
      ext x
      constructor
      · rintro ⟨⟨s, y⟩, hy, rfl⟩
        exact mem_iUnion.2 ⟨s, ⟨y, hy, rfl⟩⟩
      · intro hx
        obtain ⟨s, hs⟩ := mem_iUnion.1 hx
        obtain ⟨y, hy, rfl⟩ := hs
        exact ⟨⟨s, y⟩, hy, rfl⟩
    rw [himage]
    exact isOpen_iUnion fun s => (hopen s).isOpenMap_subtypeVal _ (isOpen_sigma_iff.1 hW s)
  exact ⟨e.toHomeomorphOfContinuousOpen hcont hopenMap, fun _ _ => rfl⟩

end Engelking

end I2_2_4

section I2_2_5

open Set Topology

namespace Engelking

universe u

/-- Transport of a point of `Σ t, Σ s : St t, X s` along an equation of block indices: the
point with block `t'` equals the point with block `t` when `t' = t`. -/
private lemma sigma_regroup_eq {S T : Type u} {X : S → Type u} (St : T → Set S)
    (t t' : T) (h : t' = t) (s : ↥(St t)) (x : X s.1) (hs : s.1 ∈ St t') :
    (⟨t', ⟨⟨s.1, hs⟩, x⟩⟩ : Σ t : T, Σ s : ↥(St t), X s.1) = ⟨t, ⟨s, x⟩⟩ := by
  subst h
  rfl

/-- Engelking 2.2.5. Associativity of sums. Let `S` be the index set of a family of spaces
`X s`, and let `St t` (indexed by `t ∈ T`) be a pairwise disjoint cover of `S`. Then the sum over
`S` is homeomorphic to the sum over `T` of the sums over each `St t`, by the map that regroups
each tagged point `⟨s, x⟩` under the block `t` containing `s`. The sum is only determined up to
homeomorphism, so the statement is the existence of such a homeomorphism, with the regrouping
map made explicit. The disjointness of the family `X s` is not needed: `Sigma` already tags
each point by its index. -/
theorem exists_homeomorph_sigma_sigma_of_pairwise_disjoint_iUnion_eq_univ
    {S T : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] (St : T → Set S)
    (hdisj : Pairwise fun t t' => Disjoint (St t) (St t'))
    (hcover : ⋃ t, St t = univ) :
    ∃ h : (Σ s, X s) ≃ₜ (Σ t, Σ s : ↥(St t), X s.1),
      ∀ (t : T) (s : ↥(St t)) (x : X s.1),
        h (Sigma.mk s.1 x) = Sigma.mk t (Sigma.mk s x) := by
  -- Every index `s` lies in some block; pick one, `tOf s`.
  have hex : ∀ s : S, ∃ t, s ∈ St t := fun s => by
    have h := mem_univ s
    rw [← hcover] at h
    simpa using h
  choose tOf htOf using hex
  -- Blocks are disjoint, so the chosen block is the only block containing `s`.
  have hblock : ∀ (t : T) (s : ↥(St t)), tOf s.1 = t := by
    intro t s
    by_contra hne
    exact Set.disjoint_left.mp (hdisj hne) (htOf s.1) s.2
  let F : (Σ s, X s) → (Σ t, Σ s : ↥(St t), X s.1) :=
    fun p => ⟨tOf p.1, ⟨⟨p.1, htOf p.1⟩, p.2⟩⟩
  let G : (Σ t, Σ s : ↥(St t), X s.1) → (Σ s, X s) :=
    fun q => ⟨q.2.1.1, q.2.2⟩
  have hF : Continuous F := by
    refine continuous_sigma_iff.2 fun s => ?_
    exact (continuous_sigmaMk.comp continuous_sigmaMk : Continuous fun x : X s =>
      (Sigma.mk (tOf s) (Sigma.mk ⟨s, htOf s⟩ x) : Σ t, Σ s : ↥(St t), X s.1))
  have hG : Continuous G := by
    refine continuous_sigma_iff.2 fun t => ?_
    refine continuous_sigma_iff.2 fun s => ?_
    exact continuous_sigmaMk
  have hleft : ∀ p, G (F p) = p := fun _ => rfl
  have hright : ∀ q, F (G q) = q := by
    rintro ⟨t, s, x⟩
    exact sigma_regroup_eq St t (tOf s.1) (hblock t s) s x (htOf s.1)
  refine ⟨⟨⟨F, G, hleft, hright⟩, hF, hG⟩, ?_⟩
  intro t s x
  exact sigma_regroup_eq St t (tOf s.1) (hblock t s) s x (htOf s.1)

end Engelking

end I2_2_5

section I2_2_6

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.2.6. A map out of a sum of spaces is continuous exactly when its restriction to
each summand, precomposed with the canonical embedding of that summand, is continuous. -/
theorem continuous_iff_forall_continuous_comp_sigmaMk {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {Y : Type v} [TopologicalSpace Y] (f : (Σ s, X s) → Y) :
    Continuous f ↔ ∀ s, Continuous (f ∘ (Sigma.mk s : X s → Σ s, X s)) := by
  -- Both directions are the sum topology's universal property: a map out of the sum is continuous
  -- exactly when each summand map is. Mathlib has this as `continuous_sigma_iff`. (Book 2.1.11 gives
  -- the same gluing step, but it needs both spaces in one universe, which is not the case here.)
  exact continuous_sigma_iff

end Engelking

end I2_2_6

section I2_2_7

open Set Topology

namespace Engelking

universe u

/-- Auxiliary: a set in a sum given summandwise by open sets `W s ⊆ X s` is open. -/
theorem sigma_isOpen_fiber {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {W : ∀ s, Set (X s)} (hW : ∀ s, IsOpen (W s)) :
    IsOpen {p : Σ s, X s | p.2 ∈ W p.1} := by
  rw [isOpen_sigma_iff]
  exact fun s => hW s

/-- Auxiliary: a `T₁`-space is obtained from `T₁`-summands (Engelking 2.2.1 gives the closed sets). -/
theorem t1Space_of_hereditarilyNormal {Y : Type u} [TopologicalSpace Y]
    (h : IsHereditarilyNormal Y) : T1Space Y := by
  have h1 : T1Space (Set.univ : Set Y) :=
    (isNormalSpace_iff.1 (isHereditarilyNormal_iff.1 h Set.univ)).1
  exact Topology.IsEmbedding.t1Space (Homeomorph.Set.univ Y).symm.isEmbedding

/-- Engelking 2.2.7. A sum of `T₀`-spaces is a `T₀`-space. -/
theorem t0Space_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, T0Space (X s)) : T0Space (Σ s, X s) := by
  rw [t0Space_iff_inseparable]
  rintro ⟨s, a⟩ ⟨t, b⟩ hpq
  rw [inseparable_iff_forall_isOpen] at hpq
  by_cases hst : s = t
  · subst hst
    have hab : Inseparable a b := by
      rw [inseparable_iff_forall_isOpen]
      intro V hV
      have := hpq (Sigma.mk s '' V) (isOpenMap_sigmaMk V hV)
      simpa using this
    have := h s
    rw [hab.eq]
  · have := hpq (Set.range (Sigma.mk s)) isOpen_range_sigmaMk
    obtain ⟨c, hc⟩ := this.1 ⟨a, rfl⟩
    exact absurd (congrArg Sigma.fst hc) hst

/-- Engelking 2.2.7. A sum of `T₁`-spaces is a `T₁`-space. -/
theorem t1Space_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, T1Space (X s)) : T1Space (Σ s, X s) := by
  refine ⟨fun p => ?_⟩
  obtain ⟨s, a⟩ := p
  rw [isClosed_sum_iff]
  intro t
  by_cases hst : t = s
  · subst hst
    have := h t
    have : Sigma.mk t ⁻¹' {(⟨t, a⟩ : Σ s, X s)} = ({a} : Set (X t)) := by
      ext b
      simp
    rw [this]
    exact isClosed_singleton
  · have : Sigma.mk t ⁻¹' {(⟨s, a⟩ : Σ s, X s)} = (∅ : Set (X t)) := by
      ext b
      simp [hst]
    rw [this]
    exact isClosed_empty

/-- Engelking 2.2.7. A sum of `T₂`-spaces (Hausdorff spaces) is a `T₂`-space. -/
theorem t2Space_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, T2Space (X s)) : T2Space (Σ s, X s) := by
  have : ∀ s, T2Space (X s) := h
  exact Sigma.t2Space

/-- Engelking 2.2.7. A sum of regular (`T₃`) spaces is a regular space. -/
theorem isRegularSpace_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsRegularSpace (X s)) : IsRegularSpace (Σ s, X s) := by
  unfold IsRegularSpace
  refine ⟨t1Space_sigma (fun s => (h s).1), ?_⟩
  rintro ⟨s, a⟩ F hF hp
  have key : ∀ t : S, ∃ W₁ W₂ : Set (X t), IsOpen W₁ ∧ IsOpen W₂ ∧ W₁ ∩ W₂ = ∅ ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) = ⟨s, a⟩ → b ∈ W₁) ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) ∈ F → b ∈ W₂) := by
    intro t
    by_cases hst : t = s
    · subst hst
      obtain ⟨U₁, U₂, hU₁, hU₂, hx, hF₂, hdis⟩ :=
        (h t).2 a (Sigma.mk t ⁻¹' F) (hF.preimage continuous_sigmaMk) hp
      refine ⟨U₁, U₂, hU₁, hU₂, hdis, fun b hb => ?_, fun b hb => hF₂ hb⟩
      have : b = a := by simpa using hb
      rw [this]
      exact hx
    · exact ⟨∅, Set.univ, isOpen_empty, isOpen_univ, by simp,
        fun b hb => absurd (congrArg Sigma.fst hb) hst, fun b _ => Set.mem_univ b⟩
  choose W₁ W₂ hW₁ hW₂ hdis hx hF₂ using key
  refine ⟨{p : Σ t, X t | p.2 ∈ W₁ p.1}, {p : Σ t, X t | p.2 ∈ W₂ p.1},
    sigma_isOpen_fiber hW₁, sigma_isOpen_fiber hW₂, ?_, fun q hq => hF₂ q.1 q.2 hq, ?_⟩
  · exact hx s a rfl
  · exact Set.eq_empty_iff_forall_notMem.2 fun q hq =>
      (Set.eq_empty_iff_forall_notMem.1 (hdis q.1)) q.2 ⟨hq.1, hq.2⟩

/-- Engelking 2.2.7. A sum of Tychonoff (`T₃½`) spaces is a Tychonoff space. -/
theorem isTychonoff_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsTychonoff (X s)) : IsTychonoff (Σ s, X s) := by
  unfold IsTychonoff
  refine ⟨t1Space_sigma (fun s => (h s).1), ?_⟩
  rintro ⟨s, a⟩ F hF hp
  have key : ∀ t : S, ∃ f : X t → unitInterval, Continuous f ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) = ⟨s, a⟩ → f b = 0) ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) ∈ F → f b = 1) := by
    intro t
    by_cases hst : t = s
    · subst hst
      obtain ⟨f, hf, hf₀, hf₁⟩ :=
        (h t).2 a (Sigma.mk t ⁻¹' F) (hF.preimage continuous_sigmaMk) hp
      refine ⟨f, hf, fun b hb => ?_, fun b hb => hf₁ b hb⟩
      have : b = a := by simpa using hb
      rw [this]
      exact hf₀
    · exact ⟨fun _ => 1, continuous_const,
        fun b hb => absurd (congrArg Sigma.fst hb) hst, fun _ _ => rfl⟩
  choose f hf hf₀ hf₁ using key
  exact ⟨fun p => f p.1 p.2, continuous_sigma_iff.2 fun t => hf t,
    hf₀ s a rfl, fun y hy => hf₁ y.1 y.2 hy⟩

/-- Engelking 2.2.7. A sum of normal (`T₄`) spaces is a normal space. -/
theorem isNormalSpace_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsNormalSpace (X s)) : IsNormalSpace (Σ s, X s) := by
  unfold IsNormalSpace
  refine ⟨t1Space_sigma (fun s => (h s).1), fun A B hA hB hAB => ?_⟩
  have key : ∀ t : S, ∃ U V : Set (X t), IsOpen U ∧ IsOpen V ∧ U ∩ V = ∅ ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) ∈ A → b ∈ U) ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) ∈ B → b ∈ V) := by
    intro t
    have hdis : Sigma.mk t ⁻¹' A ∩ Sigma.mk t ⁻¹' B = ∅ := by
      rw [← Set.preimage_inter, hAB, Set.preimage_empty]
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
      (h t).2 _ _ (hA.preimage continuous_sigmaMk) (hB.preimage continuous_sigmaMk) hdis
    exact ⟨U, V, hU, hV, hUV, fun b hb => hAU hb, fun b hb => hBV hb⟩
  choose U V hU hV hUV hAU hBV using key
  refine ⟨{p : Σ t, X t | p.2 ∈ U p.1}, {p : Σ t, X t | p.2 ∈ V p.1},
    sigma_isOpen_fiber hU, sigma_isOpen_fiber hV,
    fun p hp => hAU p.1 p.2 hp, fun p hp => hBV p.1 p.2 hp, ?_⟩
  exact Set.eq_empty_iff_forall_notMem.2 fun q hq =>
    (Set.eq_empty_iff_forall_notMem.1 (hUV q.1)) q.2 ⟨hq.1, hq.2⟩

/-- Auxiliary: a subspace `M` of a sum is normal when each trace `M ∩ X t` is normal. -/
theorem isNormalSpace_subset_sigma {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hT : T1Space (Σ s, X s)) (M : Set (Σ s, X s))
    (h : ∀ t, IsNormalSpace ↥(Sigma.mk t ⁻¹' M : Set (X t))) : IsNormalSpace M := by
  have := hT
  unfold IsNormalSpace
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  obtain ⟨CA, hCA, rfl⟩ := isClosed_induced_iff.1 hA
  obtain ⟨CB, hCB, rfl⟩ := isClosed_induced_iff.1 hB
  have hD : ∀ (p : Σ s, X s) (hp : p ∈ M), p ∈ CA → p ∈ CB → False := fun p hp h1 h2 =>
    Set.eq_empty_iff_forall_notMem.1 hAB ⟨p, hp⟩ ⟨h1, h2⟩
  have key : ∀ t : S, ∃ W₁ W₂ : Set (X t), IsOpen W₁ ∧ IsOpen W₂ ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) ∈ M → (⟨t, b⟩ : Σ s, X s) ∈ CA → b ∈ W₁) ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) ∈ M → (⟨t, b⟩ : Σ s, X s) ∈ CB → b ∈ W₂) ∧
      (∀ b : X t, (⟨t, b⟩ : Σ s, X s) ∈ M → b ∈ W₁ → b ∈ W₂ → False) := by
    intro t
    let A_t : Set ↥(Sigma.mk t ⁻¹' M : Set (X t)) :=
      (fun b => (⟨t, b.1⟩ : Σ s, X s)) ⁻¹' CA
    let B_t : Set ↥(Sigma.mk t ⁻¹' M : Set (X t)) :=
      (fun b => (⟨t, b.1⟩ : Σ s, X s)) ⁻¹' CB
    have hA_t : IsClosed A_t :=
      hCA.preimage (continuous_sigmaMk.comp continuous_subtypeVal)
    have hB_t : IsClosed B_t :=
      hCB.preimage (continuous_sigmaMk.comp continuous_subtypeVal)
    have hdis : A_t ∩ B_t = ∅ :=
      Set.eq_empty_iff_forall_notMem.2 fun b hb => hD ⟨t, b.1⟩ b.2 hb.1 hb.2
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := (h t).2 A_t B_t hA_t hB_t hdis
    obtain ⟨W₁, hW₁, hW₁e⟩ := isOpen_induced_iff.1 hU
    obtain ⟨W₂, hW₂, hW₂e⟩ := isOpen_induced_iff.1 hV
    refine ⟨W₁, W₂, hW₁, hW₂, ?_, ?_, ?_⟩
    · intro b hbM hbA
      have hmem : (⟨b, hbM⟩ : ↥(Sigma.mk t ⁻¹' M : Set (X t))) ∈ Subtype.val ⁻¹' W₁ := by
        rw [hW₁e]
        exact hAU hbA
      exact hmem
    · intro b hbM hbB
      have hmem : (⟨b, hbM⟩ : ↥(Sigma.mk t ⁻¹' M : Set (X t))) ∈ Subtype.val ⁻¹' W₂ := by
        rw [hW₂e]
        exact hBV hbB
      exact hmem
    · intro b hbM hb1 hb2
      have m1 : (⟨b, hbM⟩ : ↥(Sigma.mk t ⁻¹' M : Set (X t))) ∈ Subtype.val ⁻¹' W₁ := hb1
      have m2 : (⟨b, hbM⟩ : ↥(Sigma.mk t ⁻¹' M : Set (X t))) ∈ Subtype.val ⁻¹' W₂ := hb2
      rw [hW₁e] at m1
      rw [hW₂e] at m2
      exact Set.eq_empty_iff_forall_notMem.1 hUV ⟨b, hbM⟩ ⟨m1, m2⟩
  choose W₁ W₂ hW₁ hW₂ hA' hB' hdis' using key
  refine ⟨Subtype.val ⁻¹' {p : Σ t, X t | p.2 ∈ W₁ p.1},
    Subtype.val ⁻¹' {p : Σ t, X t | p.2 ∈ W₂ p.1},
    (sigma_isOpen_fiber hW₁).preimage continuous_subtypeVal,
    (sigma_isOpen_fiber hW₂).preimage continuous_subtypeVal, ?_, ?_, ?_⟩
  · intro b hb
    exact hA' b.1.1 b.1.2 b.2 hb
  · intro b hb
    exact hB' b.1.1 b.1.2 b.2 hb
  · exact Set.eq_empty_iff_forall_notMem.2 fun b hb =>
      hdis' b.1.1 b.1.2 b.2 hb.1 hb.2

/-- Engelking 2.2.7. A sum of hereditarily normal (`T₅`) spaces is a `T₅`-space. -/
theorem isT5Space_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsT5Space (X s)) : IsT5Space (Σ s, X s) := by
  have hT : T1Space (Σ s, X s) :=
    t1Space_sigma (fun s => t1Space_of_hereditarilyNormal (h s))
  show IsHereditarilyNormal (Σ s, X s)
  rw [isHereditarilyNormal_iff]
  intro M
  exact isNormalSpace_subset_sigma hT M fun t => isHereditarilyNormal_iff.1 (h t) _

/-- Engelking 2.2.7. A sum of perfectly normal (`T₆`) spaces is a `T₆`-space. -/
theorem isT6Space_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsT6Space (X s)) : IsT6Space (Σ s, X s) := by
  have hN : IsNormalSpace (Σ s, X s) := isNormalSpace_sigma (fun s => (h s).1)
  show IsNormalSpace (Σ s, X s) ∧ ∀ F : Set (Σ s, X s), IsClosed F → IsGδ F
  refine ⟨hN, fun F hF => ?_⟩
  have hG : ∀ t : S, IsGδ (Sigma.mk t ⁻¹' F) := fun t =>
    (h t).2 _ (hF.preimage continuous_sigmaMk)
  choose O hO hOe using fun t => isGδ_iff_eq_iInter_nat.1 (hG t)
  rw [isGδ_iff_eq_iInter_nat]
  refine ⟨fun n => {p : Σ t, X t | p.2 ∈ O p.1 n}, fun n => sigma_isOpen_fiber (fun t => hO t n), ?_⟩
  ext p
  have := Set.ext_iff.1 (hOe p.1) p.2
  rw [Set.mem_iInter] at this
  simp only [Set.mem_iInter, Set.mem_ofPred_eq]
  exact this

end Engelking

end I2_2_7

section I2_2_8

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.2.8. A discrete space of cardinality `m` is homeomorphic to the sum of `m`
one-point spaces, whichever index type of cardinality `m` is used for the sum. -/
theorem discrete_homeomorph_sum_onePoint (m : Cardinal.{u}) (D : Type u) [TopologicalSpace D]
    [DiscreteTopology D] (hD : Cardinal.mk D = m) (S : Type u) (hS : Cardinal.mk S = m) :
    Nonempty (D ≃ₜ Σ _ : S, PUnit.{u + 1}) := by
  -- Equal cardinalities give a bijection `D ≃ S`; the sum of one-point spaces over `S`
  -- is discrete (as is `D`), so every map out of either side is continuous.
  obtain ⟨e⟩ : Nonempty (D ≃ S) := Cardinal.eq.1 (hD.trans hS.symm)
  exact ⟨{ toEquiv := e.trans (Equiv.sigmaPUnit S).symm
           continuous_toFun := continuous_of_discreteTopology
           continuous_invFun := continuous_of_discreteTopology }⟩

end Engelking

end I2_2_8

section I2_2_D_real_line_not_sum

open Set Topology

namespace Engelking

/-- Engelking 2.2.D.real-line-not-sum. The real line is not the sum of two non-empty subspaces.
A representation `ℝ = X₁ ⊕ X₂` means that `X₁` and `X₂` are disjoint and cover `ℝ`, and that a set
`U ⊆ ℝ` is open in `ℝ` exactly when its trace on each of `X₁`, `X₂` is open in that subspace
(the open sets of the sum). The statement says that no such representation exists with both parts
non-empty. -/
theorem not_exists_nonempty_sum_decomposition_real :
    ¬ ∃ X₁ X₂ : Set ℝ, X₁.Nonempty ∧ X₂.Nonempty ∧ Disjoint X₁ X₂ ∧ X₁ ∪ X₂ = univ ∧
      ∀ U : Set ℝ, IsOpen U ↔
        (IsOpen (Subtype.val ⁻¹' U : Set X₁) ∧ IsOpen (Subtype.val ⁻¹' U : Set X₂)) := by
  rintro ⟨X₁, X₂, hne₁, hne₂, hdisj, hcover, hopen⟩
  -- Each part is open: its trace on itself is everything, and its trace on the other part is empty.
  have h1 : IsOpen X₁ := by
    refine (hopen X₁).2 ⟨?_, ?_⟩
    · have : (Subtype.val ⁻¹' X₁ : Set X₁) = univ := by
        ext y; simp
      rw [this]; exact isOpen_univ
    · have : (Subtype.val ⁻¹' X₁ : Set X₂) = ∅ := by
        ext y
        simp only [mem_preimage, mem_empty_iff_false, iff_false]
        exact Set.disjoint_right.mp hdisj y.2
      rw [this]; exact isOpen_empty
  have h2 : IsOpen X₂ := by
    refine (hopen X₂).2 ⟨?_, ?_⟩
    · have : (Subtype.val ⁻¹' X₂ : Set X₁) = ∅ := by
        ext y
        simp only [mem_preimage, mem_empty_iff_false, iff_false]
        exact fun h => Set.disjoint_left.mp hdisj y.2 h
      rw [this]; exact isOpen_empty
    · have : (Subtype.val ⁻¹' X₂ : Set X₂) = univ := by
        ext y; simp
      rw [this]; exact isOpen_univ
  -- The complement of X₁ is X₂, so X₁ is also closed.
  have hcompl : X₁ᶜ = X₂ := by
    ext x
    constructor
    · intro hx
      exact (hcover ▸ mem_univ x : x ∈ X₁ ∪ X₂).resolve_left hx
    · intro hx hx1
      exact Set.disjoint_left.mp hdisj hx1 hx
  have hc : IsClosed X₁ := isOpen_compl_iff.mp (by rw [hcompl]; exact h2)
  -- ℝ is connected, so the clopen set X₁ is empty or all of ℝ; both are impossible.
  rcases isClopen_iff.mp ⟨hc, h1⟩ with h | h
  · obtain ⟨x₁, hx₁⟩ := hne₁
    rw [h] at hx₁; exact hx₁
  · obtain ⟨x₂, hx₂⟩ := hne₂
    have : x₂ ∈ X₁ := by rw [h]; exact mem_univ x₂
    exact Set.disjoint_left.mp hdisj this hx₂

end Engelking

end I2_2_D_real_line_not_sum

section I2_2_D_weight_density_character

open Set Topology

namespace Engelking

universe u

/-! Helpers. A one-point space with the discrete topology, used as the summands in the
counterexamples; and the cardinal bound for a sum over an index set of size `≤ m`. -/

/-- A one-point space, with the discrete topology. -/
private abbrev Pt : Type u := PUnit.{u + 1}

private local instance instTopologicalSpacePt : TopologicalSpace Pt := ⊤

/-- The image of an open set of a summand under the inclusion of that summand is open. -/
private theorem isOpen_image_sigmaMk {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (s : S) {U : Set (X s)} (hU : IsOpen U) :
    IsOpen (Sigma.mk s '' U : Set (Σ s, X s)) :=
  (isOpenMap_sigmaMk (i := s)) U hU

private theorem isOpen_singleton_sigma_pt {S : Type u} (p : Σ _ : S, Pt) :
    IsOpen ({p} : Set (Σ _ : S, Pt)) :=
  isOpen_sigma_iff.2 fun _ => isOpen_discrete _

/-- The cardinality of a sum of families of size `≤ m` is `≤ m`, when `m` is infinite and the
index set has size `≤ m`. -/
private theorem mk_sigma_le_of_forall {S : Type u} {ι : S → Type u} {m : Cardinal.{u}}
    (hS : Cardinal.mk S ≤ m) (hm : Cardinal.aleph0 ≤ m) (h : ∀ s, Cardinal.mk (ι s) ≤ m) :
    Cardinal.mk (Σ s, ι s) ≤ m := by
  rw [Cardinal.mk_sigma]
  calc Cardinal.sum (fun s => Cardinal.mk (ι s))
      ≤ Cardinal.sum (fun _ : S => m) := Cardinal.sum_le_sum _ _ h
    _ = Cardinal.mk S * m := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
    _ ≤ max (max (Cardinal.mk S) m) Cardinal.aleph0 := Cardinal.mul_le_max _ _
    _ ≤ m := max_le (max_le hS le_rfl) hm

/-- If every point of `X` is open, then the cardinality of `X` is at most its weight. -/
private theorem mk_le_weight_of_singletons_open {X : Type u} [TopologicalSpace X]
    (hX : ∀ x : X, IsOpen ({x} : Set X)) : Cardinal.mk X ≤ weight X := by
  obtain ⟨B, hB, hBw⟩ := exists_isBase_mk_eq_weight (X := X)
  have key : ∀ x : X, ∃ U ∈ B, x ∈ U ∧ U ⊆ {x} := fun x =>
    (isBase_iff_forall_isNbhd.1 hB).2 x {x} ⟨hX x, mem_singleton x⟩
  choose U hUB hxU hUsub using key
  have hinj : Function.Injective (fun x => (⟨U x, hUB x⟩ : ↥B)) := by
    intro x y e
    have hUeq : U x = U y := congrArg Subtype.val e
    have hxy : x ∈ U y := by
      rw [← hUeq]
      exact hxU x
    exact mem_singleton_iff.1 (hUsub y hxy)
  exact (Cardinal.mk_le_of_injective hinj).trans hBw.le

/-- A one-point space has weight and density at most `m` whenever `m` is infinite. -/
private theorem weight_pt_le {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) :
    weight Pt ≤ m := by
  refine weight_le_iff.2 ⟨{univ}, isBase_iff_forall_isNbhd.2 ⟨?_, ?_⟩, ?_⟩
  · intro U hU
    rw [mem_singleton_iff.1 hU]
    exact isOpen_univ
  · intro x V hV
    refine ⟨univ, mem_singleton _, mem_univ x, fun y _ => ?_⟩
    rw [Subsingleton.elim y x]
    exact hV.2
  · rw [Cardinal.mk_singleton]
    exact Cardinal.one_le_aleph0.trans hm

private theorem density_pt_le {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) :
    density Pt ≤ m := by
  refine density_le_iff.2 ⟨univ, dense_univ, ?_⟩
  exact (Cardinal.mk_le_one_iff_set_subsingleton.2 subsingleton_univ).trans
    (Cardinal.one_le_aleph0.trans hm)

/-- Engelking 2.2.D.weight-density-character. For every infinite cardinal `m`, the property
"weight is at most `m`" is `m`-additive: a sum of at most `m` spaces, each of weight at most `m`,
has weight at most `m`. -/
theorem isMAdditive_weight_le (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsMAdditive m (fun (X : Type u) [TopologicalSpace X] => weight X ≤ m) := by
  intro S X _ hS hX
  have hX' : ∀ s, weight (X s) ≤ m := hX
  choose B hB hBm using fun s => weight_le_iff.1 (hX' s)
  have hBo : ∀ s, ∀ U ∈ B s, IsOpen U := fun s => (isBase_iff_forall_isNbhd.1 (hB s)).1
  have hBn : ∀ s, ∀ (x : X s) (V : Set (X s)), IsOpen V → x ∈ V →
      ∃ U ∈ B s, x ∈ U ∧ U ⊆ V := fun s x V hV hxV =>
    (isBase_iff_forall_isNbhd.1 (hB s)).2 x V ⟨hV, hxV⟩
  -- the family of images of members of the bases of the summands
  let W : Set (Set (Σ s, X s)) :=
    Set.range fun p : (Σ s, ↥(B s)) => Sigma.mk p.1 '' (p.2 : Set (X p.1))
  have hWbase : IsBase W := by
    rw [isBase_iff_forall_isNbhd]
    refine ⟨?_, ?_⟩
    · rintro V ⟨⟨s, U⟩, rfl⟩
      exact isOpen_image_sigmaMk s (hBo s (U : Set (X s)) U.2)
    · rintro ⟨s, a⟩ V ⟨hVo, hVa⟩
      have hpre : IsOpen (Sigma.mk s ⁻¹' V : Set (X s)) :=
        hVo.preimage (continuous_sigmaMk (i := s))
      obtain ⟨U, hU, haU, hUV⟩ := hBn s a _ hpre hVa
      refine ⟨Sigma.mk s '' U, ⟨⟨s, ⟨U, hU⟩⟩, rfl⟩, ⟨a, haU, rfl⟩, ?_⟩
      rintro _ ⟨b, hb, rfl⟩
      exact hUV hb
  refine weight_le_iff.2 ⟨W, hWbase, ?_⟩
  exact (Cardinal.mk_range_le).trans (mk_sigma_le_of_forall hS hm hBm)

/-- Engelking 2.2.D.weight-density-character. For every infinite cardinal `m`, the property
"weight is at most `m`" is not additive: there are sums of arbitrarily many one-point spaces
whose weight exceeds `m`. -/
theorem not_isAdditive_weight_le (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    ¬ IsAdditive (fun (X : Type u) [TopologicalSpace X] => weight X ≤ m) := by
  intro h
  have hlt : m < Cardinal.mk (Set m.out) := by
    rw [Cardinal.mk_set, Cardinal.mk_out]
    exact Cardinal.cantor m
  have hw : ∀ _ : Set m.out, weight Pt ≤ m := fun _ => weight_pt_le hm
  have hsum : weight (Σ _ : Set m.out, Pt) ≤ m := h (Set m.out) (fun _ => Pt) hw
  have hinj : Function.Injective (fun s : Set m.out => (⟨s, PUnit.unit⟩ : Σ _ : Set m.out, Pt)) :=
    fun _ _ e => congrArg Sigma.fst e
  have hle : Cardinal.mk (Set m.out) ≤ m :=
    ((Cardinal.mk_le_of_injective hinj).trans
      (mk_le_weight_of_singletons_open fun p => isOpen_singleton_sigma_pt p)).trans hsum
  exact absurd hle (not_le.2 hlt)

/-- Engelking 2.2.D.weight-density-character. For every infinite cardinal `m`, the property
"density is at most `m`" is `m`-additive: a sum of at most `m` spaces, each of density at most `m`,
has density at most `m`. -/
theorem isMAdditive_density_le (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsMAdditive m (fun (X : Type u) [TopologicalSpace X] => density X ≤ m) := by
  intro S X _ hS hX
  have hX' : ∀ s, density (X s) ≤ m := hX
  choose D hD hDm using fun s => density_le_iff.1 (hX' s)
  have hdense : Dense (Set.range fun p : (Σ s, ↥(D s)) => (⟨p.1, p.2.1⟩ : Σ s, X s)) := by
    refine dense_iff_inter_open.2 fun U hU ⟨⟨s, a⟩, ha⟩ => ?_
    have hpre : IsOpen (Sigma.mk s ⁻¹' U : Set (X s)) :=
      hU.preimage (continuous_sigmaMk (i := s))
    obtain ⟨d, hdD, hdU⟩ := (hD s).exists_mem_open hpre ⟨a, ha⟩
    exact ⟨⟨s, d⟩, hdU, ⟨⟨s, ⟨d, hdD⟩⟩, rfl⟩⟩
  refine density_le_iff.2 ⟨_, hdense, ?_⟩
  exact (Cardinal.mk_range_le).trans (mk_sigma_le_of_forall hS hm hDm)

/-- Engelking 2.2.D.weight-density-character. For every infinite cardinal `m`, the property
"density is at most `m`" is not additive: there are sums of arbitrarily many one-point spaces
whose density exceeds `m`. -/
theorem not_isAdditive_density_le (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    ¬ IsAdditive (fun (X : Type u) [TopologicalSpace X] => density X ≤ m) := by
  intro h
  have hlt : m < Cardinal.mk (Set m.out) := by
    rw [Cardinal.mk_set, Cardinal.mk_out]
    exact Cardinal.cantor m
  have hw : ∀ _ : Set m.out, density Pt ≤ m := fun _ => density_pt_le hm
  have hsum : density (Σ _ : Set m.out, Pt) ≤ m := h (Set m.out) (fun _ => Pt) hw
  obtain ⟨D, hD, hDm⟩ := density_le_iff.1 hsum
  have hall : ∀ p : (Σ _ : Set m.out, Pt), p ∈ D := fun p => by
    obtain ⟨x, hxD, hxp⟩ := hD.exists_mem_open (isOpen_singleton_sigma_pt p)
      (singleton_nonempty p)
    rw [mem_singleton_iff.1 hxp] at hxD
    exact hxD
  have hinj : Function.Injective (fun p : (Σ _ : Set m.out, Pt) => (⟨p, hall p⟩ : ↥D)) :=
    fun _ _ e => congrArg (fun q : ↥D => q.1) e
  have hinj' : Function.Injective (fun s : Set m.out => (⟨s, PUnit.unit⟩ : Σ _ : Set m.out, Pt)) :=
    fun _ _ e => congrArg Sigma.fst e
  have hle : Cardinal.mk (Set m.out) ≤ m :=
    ((Cardinal.mk_le_of_injective hinj').trans (Cardinal.mk_le_of_injective hinj)).trans hDm
  exact absurd hle (not_le.2 hlt)

/-- Engelking 2.2.D.weight-density-character. For every cardinal `m`, the property
"character is at most `m`" is additive: a sum of spaces each of character at most `m` has
character at most `m`. -/
theorem isAdditive_character_le (m : Cardinal.{u}) :
    IsAdditive (fun (X : Type u) [TopologicalSpace X] => character X ≤ m) := by
  intro S X _ hX
  have hX' : ∀ s, character (X s) ≤ m := hX
  refine character_le_iff.2 fun p => ?_
  obtain ⟨s, a⟩ := p
  obtain ⟨C, hC, hCm⟩ := charAt_le_iff.1 ((charAt_le_character a).trans (hX' s))
  refine charAt_le_iff.2 ⟨(fun U : Set (X s) => (Sigma.mk s : X s → Σ s, X s) '' U) '' C,
    ⟨?_, ?_⟩, (Cardinal.mk_image_le).trans hCm⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨isOpen_image_sigmaMk s (hC.1 U hU).1, ⟨a, (hC.1 U hU).2, rfl⟩⟩
  · intro V hV
    obtain ⟨U, hU, haU, hUV⟩ := hC.2 (Sigma.mk s ⁻¹' V)
      ⟨hV.1.preimage (continuous_sigmaMk (i := s)), hV.2⟩
    refine ⟨Sigma.mk s '' U, ⟨U, hU, rfl⟩, ⟨a, haU, rfl⟩, ?_⟩
    rintro _ ⟨b, hb, rfl⟩
    exact hUV hb

end Engelking

end I2_2_D_weight_density_character

section I2_2_D_well_defined_sum

open Set Topology

namespace Engelking

universe u

/-- A termwise homeomorphism between two families induces a homeomorphism of their sums:
each copy is mapped to the corresponding copy, so the summands stay disjoint. -/
private def sigmaHomeoOfTermwise {S : Type u} {A B : S → Type u}
    [∀ s, TopologicalSpace (A s)] [∀ s, TopologicalSpace (B s)]
    (F : ∀ s, Homeomorph (A s) (B s)) : (Σ s, A s) ≃ₜ (Σ s, B s) where
  toEquiv := Equiv.sigmaCongrRight fun s => (F s).toEquiv
  continuous_toFun :=
    continuous_sigma fun s => continuous_sigmaMk.comp (F s).continuous
  continuous_invFun :=
    continuous_sigma fun s => continuous_sigmaMk.comp (F s).symm.continuous

/-- Engelking 2.2.D.well-defined-sum. The sum of a family of spaces is well defined up to
homeomorphism: if two families of spaces are each termwise homeomorphic to the same family
`{X_s}`, then their sums are homeomorphic. The sums are the Mathlib `Sigma` types, so the
pairwise disjointness of the copies is built into the type. -/
theorem nonempty_homeomorph_sigma_of_termwise_homeomorph {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {Y Z : S → Type u} [∀ s, TopologicalSpace (Y s)]
    [∀ s, TopologicalSpace (Z s)] (hY : ∀ s, Homeomorph (Y s) (X s))
    (hZ : ∀ s, Homeomorph (Z s) (X s)) :
    Nonempty ((Σ s, Y s) ≃ₜ (Σ s, Z s)) := by
  -- Both sums are termwise homeomorphic to the sum of `X`, so composing the two
  -- termwise identifications gives the required homeomorphism.
  exact ⟨(sigmaHomeoOfTermwise hY).trans (sigmaHomeoOfTermwise fun s => (hZ s).symm)⟩

end Engelking

end I2_2_D_well_defined_sum

section I2_3_10

open Set Topology

namespace Engelking

/-- Engelking 2.3.10. The projection of the real plane onto the first coordinate axis is not a
closed mapping (in the sense of 1.4, which includes continuity). -/
theorem not_isClosedMapping_fst_real_plane :
    ¬ IsClosedMapping (Prod.fst : ℝ × ℝ → ℝ) := by
  intro h
  -- The hyperbola `xy = 1` is closed in the plane, but its image under the projection
  -- misses `0` while still accumulating there: the points `(1/(n+1), n+1)` project onto
  -- a sequence tending to `0`.
  have hF : IsClosed {p : ℝ × ℝ | p.1 * p.2 = 1} :=
    isClosed_eq (continuous_fst.mul continuous_snd) continuous_const
  have himg := h.2 _ hF
  have h0 : (0 : ℝ) ∈ closure (Prod.fst '' {p : ℝ × ℝ | p.1 * p.2 = 1}) := by
    refine mem_closure_of_tendsto (f := fun n : ℕ => 1 / ((n : ℝ) + 1))
      tendsto_one_div_add_atTop_nhds_zero_nat ?_
    exact Filter.Eventually.of_forall fun n =>
      ⟨(1 / ((n : ℝ) + 1), (n : ℝ) + 1), one_div_mul_cancel (by positivity), rfl⟩
  rw [himg.closure_eq] at h0
  obtain ⟨p, hp, hp0⟩ := h0
  have hp1 : p.1 * p.2 = 1 := hp
  rw [show p.1 = 0 from hp0, zero_mul] at hp1
  exact zero_ne_one hp1

end Engelking

end I2_3_10

section I2_3_19

open Set Topology

namespace Engelking

/-- Engelking 2.3.19. A continuous one-to-one mapping `f` such that the one-element family `{f}`
separates points and closed sets is a homeomorphic embedding. -/
theorem isEmbedding_of_continuous_injective_of_familySeparatesPointsAndClosedSets
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (hf : Continuous f) (hinj : Function.Injective f)
    (hsep : FamilySeparatesPointsAndClosedSets (S := Unit) (Y := fun _ => Y)
      (fun _ : Unit => f)) :
    IsEmbedding f := by
  -- Key identity: every closed set `F` of `X` is the preimage of its image's closure.
  have key : ∀ F : Set X, IsClosed F → F = f ⁻¹' closure (f '' F) := by
    intro F hF
    ext x
    constructor
    · intro hx
      exact subset_closure (mem_image_of_mem f hx)
    · intro hx
      by_contra hxF
      obtain ⟨s, hs⟩ := hsep x F hF hxF
      exact hs hx
  refine ⟨⟨le_antisymm hf.le_induced ?_⟩, hinj⟩
  -- Every open set of `X` is the preimage of an open set of `Y`.
  refine TopologicalSpace.le_def.mpr (fun U hU => ?_)
  have hUc : IsClosed Uᶜ := hU.isClosed_compl
  have hU' : U = f ⁻¹' (closure (f '' Uᶜ))ᶜ := by
    ext x
    have hk := Set.ext_iff.mp (key Uᶜ hUc) x
    simp only [mem_compl_iff, mem_preimage] at hk ⊢
    tauto
  exact isOpen_induced_iff.mpr ⟨(closure (f '' Uᶜ))ᶜ, isClosed_closure.isOpen_compl, hU'.symm⟩

end Engelking

end I2_3_19

section I2_3_20

open Set Topology

namespace Engelking

/-- Engelking 2.3.20. If a family of continuous mappings separates points, then its diagonal
mapping is one-to-one. -/
theorem injective_diagonalMap_of_familySeparatesPoints {X : Type*} [TopologicalSpace X]
    {S : Type*} {Y : S → Type*} [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X → Y s)
    (hf : ∀ s, Continuous (f s)) (hsep : FamilySeparatesPoints f) :
    Function.Injective (diagonalMap f) := by
  -- Point separation alone gives injectivity; continuity of the family is not needed here.
  have _unused := hf
  exact familySeparatesPoints_iff_injective.mp hsep

/-- Engelking 2.3.20. If a family of continuous mappings separates points and closed sets, then
its diagonal mapping is a homeomorphic embedding. The book's hypothesis "separates points and
closed sets" is stated here together with separation of points, which the book's
one-to-one step needs. -/
theorem isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets {X : Type*}
    [TopologicalSpace X] {S : Type*} {Y : S → Type*} [∀ s, TopologicalSpace (Y s)]
    (f : ∀ s, X → Y s) (hf : ∀ s, Continuous (f s)) (hsep : FamilySeparatesPoints f)
    (hsepc : FamilySeparatesPointsAndClosedSets f) :
    Topology.IsEmbedding (diagonalMap f) := by
  -- The one-element family {diagonalMap f} separates points and closed sets: a coordinate
  -- projection is continuous, so it carries closures of images into closures of images.
  have hsingle : FamilySeparatesPointsAndClosedSets (S := Unit) (Y := fun _ => ∀ s, Y s)
      (fun _ : Unit => diagonalMap f) := by
    intro x F hF hxF
    obtain ⟨s, hs⟩ := hsepc x F hF hxF
    refine ⟨(), fun hmem => hs ?_⟩
    have h1 : (fun g : ∀ s, Y s => g s) '' (diagonalMap f '' F) = f s '' F := by
      rw [Set.image_image]
      rfl
    have h2 := image_closure_subset_closure_image (continuous_apply s)
      (Set.mem_image_of_mem (fun g : ∀ s, Y s => g s) hmem)
    rw [h1] at h2
    exact h2
  exact isEmbedding_of_continuous_injective_of_familySeparatesPointsAndClosedSets
    (diagonalMap f) (continuous_diagonalMap hf)
    (injective_diagonalMap_of_familySeparatesPoints f hf hsep) hsingle

/-- Engelking 2.3.20. If some member of a family of continuous mappings is a homeomorphic
embedding, then the diagonal mapping of the family is a homeomorphic embedding. -/
theorem isEmbedding_diagonalMap_of_isEmbedding_component {X : Type*} [TopologicalSpace X]
    {S : Type*} {Y : S → Type*} [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X → Y s)
    (hf : ∀ s, Continuous (f s)) (s₀ : S) (hemb : Topology.IsEmbedding (f s₀)) :
    Topology.IsEmbedding (diagonalMap f) := by
  -- An embedding is injective, which gives point separation. For closed sets, closures of
  -- images under an embedding are preimages of closures, so membership in the closure of f_s0(F)
  -- forces the point into the closed set F itself.
  have hsep : FamilySeparatesPoints f := fun x y hxy =>
    ⟨s₀, fun h => hxy (hemb.injective h)⟩
  have hsepc : FamilySeparatesPointsAndClosedSets f := by
    intro x F hF hxF
    refine ⟨s₀, fun hmem => hxF ?_⟩
    have hx : x ∈ closure F := by
      rw [hemb.isInducing.closure_eq_preimage_closure_image F]
      exact hmem
    rw [hF.closure_eq] at hx
    exact hx
  exact isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets f hf hsep hsepc

end Engelking

end I2_3_20

section I2_3_21

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.3.21 (diagonal of a power). The diagonal `Δ ⊂ X^S` of a Cartesian power of a
space `X`, viewed as a subspace, is homeomorphic to `X`. The index set `S` must be nonempty:
for `S = ∅` the power is a point, and the diagonal is the whole power, which is homeomorphic to
`X` only when `X` has at most one point. This is the intended claim of the book's corollary
(the book's `m = |S|` is then nonzero), recorded as an erratum in `docs/DECISIONS.md` (D3). -/
theorem diagonalSet_homeomorph_of_nonempty {X : Type u} [TopologicalSpace X]
    {S : Type v} [Nonempty S] :
    Nonempty (X ≃ₜ ↥(diagonalSet X S)) := by
  -- The diagonal mapping of the identities is an embedding by 2.3.20, since one component
  -- (any index, which exists because `S` is nonempty) is itself an embedding. Its range is the
  -- diagonal set, so transporting along that equality gives the homeomorphism.
  obtain ⟨s₀⟩ := ‹Nonempty S›
  have hemb : Topology.IsEmbedding
      (diagonalMap (Y := fun _ : S => X) fun _ => (id : X → X)) :=
    isEmbedding_diagonalMap_of_isEmbedding_component
      (fun _ : S => (id : X → X)) (fun _ => continuous_id) s₀ Topology.IsEmbedding.id
  exact ⟨hemb.toHomeomorph.trans (Homeomorph.setCongr (diagonalSet_eq_range X S).symm)⟩

/-- Engelking 2.3.21 (diagonal of a power, with the power written as `X^m`). For a cardinal `m`
with a nonempty chosen index set `m.out`, the diagonal of `X^m = m.out → X` is homeomorphic to `X`.
This is the same claim as `diagonalSet_homeomorph_of_nonempty`, stated with the power in the form
used in the book. -/
theorem diagonalSet_power_homeomorph {X : Type u} [TopologicalSpace X]
    {m : Cardinal.{u}} [Nonempty m.out] :
    Nonempty (X ≃ₜ ↥(diagonalSet X m.out)) :=
  diagonalSet_homeomorph_of_nonempty

end Engelking

end I2_3_21

section I2_3_22

open Set Topology

namespace Engelking

/-- Engelking 2.3.22. For a continuous map `f : X → Y`, the graph `G(f)` is the image of `X`
under the map `x ↦ (x, f x)` into `X × Y`. -/
theorem graphOf_eq_image_univ_of_continuous {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) :
    graphOf f = (fun x : X => (x, f x)) '' univ := by
  -- Continuity is not needed for the set-theoretic identity.
  have _unused := hf
  rw [graphOf_eq_range, Set.image_univ]

/-- Engelking 2.3.22. For a continuous map `f : X → Y`, the map `x ↦ (x, f x)` is a homeomorphic
embedding of `X` into `X × Y`. -/
theorem isEmbedding_graph_map_of_continuous {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) :
    IsEmbedding (fun x : X => (x, f x)) := by
  exact isEmbedding_graph hf

/-- Engelking 2.3.22. For a continuous map `f : X → Y`, the restriction of the projection
`X × Y → X` to the graph `G(f)` is a homeomorphism of `G(f)` onto `X`. -/
theorem isHomeomorph_graphOf_restrict_fst_of_continuous {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) :
    IsHomeomorph (fun p : graphOf f => (p : X × Y).1) := by
  have hmem : ∀ x : X, (x, f x) ∈ graphOf f := fun x => mem_graphOf.2 rfl
  let h : graphOf f ≃ₜ X :=
    { toFun := fun p => (p : X × Y).1
      invFun := fun x => ⟨(x, f x), hmem x⟩
      left_inv := by
        rintro ⟨⟨x, y⟩, hp⟩
        have hy : y = f x := mem_graphOf.1 hp
        subst hy
        rfl
      right_inv := fun x => rfl
      continuous_toFun := continuous_fst.comp continuous_subtypeVal
      continuous_invFun := (continuous_id.prodMk hf).subtype_mk _ }
  exact h.isHomeomorph

/-- Engelking 2.3.22. For a continuous map `f : X → Y` into a Hausdorff space `Y`, the graph
`G(f)` is a closed subset of `X × Y`. -/
theorem isClosed_graphOf_of_continuous_of_t2Space {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [T2Space Y] {f : X → Y} (hf : Continuous f) :
    IsClosed (graphOf f) := by
  have hclosed : IsClosed (Function.graph f) := hf.isClosed_graph
  convert hclosed using 1
  ext ⟨x, y⟩
  simp [mem_graphOf, Function.graph, eq_comm]

end Engelking

end I2_3_22

section I2_3_24

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.24. For an infinite cardinal `m` (`ℵ₀ ≤ m`) and any point `x` of the Cantor
cube `D^m`, the character of `x` in `D^m` equals `m`. -/
theorem charAt_cantorCube_eq_of_aleph0_le (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (x : CantorCube m) :
    charAt x = m := by
  classical
  have : Infinite m.out := Cardinal.infinite_iff.2 (by rw [Cardinal.mk_out]; exact hm)
  have hcard : Cardinal.mk m.out = m := Cardinal.mk_out m
  -- Every neighbourhood of `x` contains a "cylinder" fixing the coordinates in some finite set.
  have key : ∀ V : Set (CantorCube m), IsNbhd x V →
      ∃ F : Finset m.out, ∀ y : CantorCube m, (∀ s ∈ F, y s = x s) → y ∈ V := by
    intro V hV
    obtain ⟨I', u, hu, hsub⟩ := (isOpen_pi_iff.1 hV.1) x hV.2
    refine ⟨I', fun y hy => hsub ?_⟩
    rw [Set.mem_pi]
    intro i hi
    rw [hy i (Finset.mem_coe.1 hi)]
    exact (hu i (Finset.mem_coe.1 hi)).2
  -- The cylinders are open, since the coordinate maps are continuous and `D` is discrete.
  have cylOpen : ∀ F : Finset m.out,
      IsOpen {y : CantorCube m | ∀ s ∈ F, y s = x s} := by
    intro F
    have h : {y : CantorCube m | ∀ s ∈ F, y s = x s} =
        ⋂ s ∈ F, (fun y : CantorCube m => y s) ⁻¹' {x s} := by
      ext y
      simp
    rw [h]
    exact isOpen_biInter_finset fun s _ =>
      IsOpen.preimage (continuous_apply s) (isOpen_discrete _)
  -- Upper bound: the cylinders at `x`, indexed by finite sets, form a base of size `m`.
  have upper : charAt x ≤ m := by
    rw [charAt_le_iff]
    refine ⟨Set.range (fun F : Finset m.out => {y : CantorCube m | ∀ s ∈ F, y s = x s}),
      ⟨?_, ?_⟩, ?_⟩
    · rintro _ ⟨F, rfl⟩
      exact ⟨cylOpen F, fun s _ => rfl⟩
    · intro V hV
      obtain ⟨F, hF⟩ := key V hV
      exact ⟨_, ⟨F, rfl⟩, fun s _ => rfl, hF⟩
    · calc Cardinal.mk (Set.range (fun F : Finset m.out =>
              {y : CantorCube m | ∀ s ∈ F, y s = x s}))
          ≤ Cardinal.mk (Finset m.out) := Cardinal.mk_range_le
        _ = m := by rw [Cardinal.mk_finset_of_infinite, hcard]
  -- Lower bound: no base at `x` of cardinality `< m` exists.
  have lower : ∀ B : Set (Set (CantorCube m)), IsBaseAt x B → m ≤ Cardinal.mk B := by
    intro B hB
    by_contra hlt
    have hlt : Cardinal.mk B < m := not_le.1 hlt
    have hS : ∀ U ∈ B, ∃ F : Finset m.out, ∀ y : CantorCube m,
        (∀ s ∈ F, y s = x s) → y ∈ U :=
      fun U hU => key U (hB.1 U hU)
    choose! S hS using hS
    -- Some coordinate `s0` is not used by any of the chosen finite sets.
    have hTs : ∃ s0 : m.out, s0 ∉ ⋃ U ∈ B, (S U : Set m.out) := by
      rcases B.finite_or_infinite with hBf | hBi
      · have hfin : (⋃ U ∈ B, (S U : Set m.out)).Finite :=
          hBf.biUnion fun U _ => (S U).finite_toSet
        by_contra h
        have h' : ∀ s, s ∈ ⋃ U ∈ B, (S U : Set m.out) := fun s => by
          by_contra hs
          exact h ⟨s, hs⟩
        exact Set.infinite_univ (hfin.subset fun s _ => h' s)
      · have : Infinite B := hBi.to_subtype
        have hBle : Cardinal.aleph0 ≤ Cardinal.mk B := Cardinal.infinite_iff.1 inferInstance
        have hfin_bound : ∀ U : B, Cardinal.mk ((S U.1 : Set m.out)) ≤ Cardinal.aleph0 :=
          fun U => Cardinal.mk_le_aleph0_iff.2 (S U.1).finite_toSet.countable
        have hsup : (⨆ U : B, Cardinal.mk ((S U.1 : Set m.out))) ≤ Cardinal.aleph0 :=
          ciSup_le' hfin_bound
        have hprod : Cardinal.mk B * (⨆ U : B, Cardinal.mk ((S U.1 : Set m.out)))
            ≤ Cardinal.mk B * Cardinal.aleph0 := by
          gcongr
        have hT : Cardinal.mk (⋃ U ∈ B, (S U : Set m.out)) ≤ Cardinal.mk B :=
          (Cardinal.mk_biUnion_le _ _).trans
            (hprod.trans (Cardinal.mul_eq_left hBle hBle Cardinal.aleph0_ne_zero).le)
        by_contra h
        have h' : ∀ s, s ∈ ⋃ U ∈ B, (S U : Set m.out) := fun s => by
          by_contra hs
          exact h ⟨s, hs⟩
        have hTu : (⋃ U ∈ B, (S U : Set m.out)) = Set.univ := Set.eq_univ_of_forall h'
        have hTm : Cardinal.mk (⋃ U ∈ B, (S U : Set m.out)) = m := by
          rw [hTu, Cardinal.mk_univ, hcard]
        rw [hTm] at hT
        exact absurd hT (not_le.2 hlt)
    obtain ⟨s0, hs0⟩ := hTs
    -- The neighbourhood `{y | y s0 = x s0}` contains no member of `B`.
    have hV : IsNbhd x ((fun y : CantorCube m => y s0) ⁻¹' {x s0}) :=
      ⟨IsOpen.preimage (continuous_apply s0) (isOpen_discrete _), rfl⟩
    obtain ⟨U, hU, -, hUV⟩ := hB.2 _ hV
    -- The point of `D` other than `x s0`, and the fact that it differs from `x s0`.
    let flip : TwoPoint → TwoPoint := fun b => !(b : Bool)
    have hflip : ∀ b : TwoPoint, flip b ≠ b := fun b => Bool.not_ne_self (b : Bool)
    have hyU : Function.update x s0 (flip (x s0)) ∈ U := by
      apply hS U hU
      intro s hs
      have hne : s ≠ s0 := by
        rintro rfl
        exact hs0 (Set.mem_biUnion hU (Finset.mem_coe.2 hs))
      exact Function.update_of_ne hne _ _
    have h2 : Function.update x s0 (flip (x s0)) s0 = x s0 := hUV hyU
    rw [Function.update_self] at h2
    exact hflip _ h2
  obtain ⟨B, hB, hBeq⟩ := exists_isBaseAt_mk_eq_charAt x
  exact le_antisymm upper (hBeq ▸ lower B hB)

end Engelking

end I2_3_24

section I2_3_25

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.25. For an infinite cardinal `m`, every point `x` of the Tychonoff cube `I^m`
has character `χ(x, I^m) = m`. -/
theorem charAt_tychonoffCube (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (x : TychonoffCube m) :
    charAt x = m := by
  classical
  have : Infinite m.out := Cardinal.infinite_iff.2 (by rw [Cardinal.mk_out]; exact hm)
  have hcard : Cardinal.mk m.out = m := Cardinal.mk_out m
  -- Each coordinate has a countable family of open neighbourhoods of `x s` that is a base at
  -- `x s`, with the whole interval as the first member (so that unused coordinates are free).
  have hN : ∀ s : m.out, ∃ N : ℕ → Set unitInterval, (∀ n, IsNbhd (x s) (N n)) ∧ N 0 = univ ∧
      ∀ V ∈ 𝓝 (x s), ∃ n, N n ⊆ V := by
    intro s
    obtain ⟨f, hf⟩ := (𝓝 (x s)).exists_antitone_basis
    refine ⟨fun n => if n = 0 then univ else interior (f (n - 1)), ?_, by simp, ?_⟩
    · intro n
      dsimp only
      split_ifs with hn
      · exact ⟨isOpen_univ, mem_univ _⟩
      · exact ⟨isOpen_interior,
          mem_interior_iff_mem_nhds.2 (hf.1.mem_of_mem (i := n - 1) trivial)⟩
    · intro V hV
      obtain ⟨k, -, hk⟩ := hf.1.mem_iff.1 hV
      refine ⟨k + 1, ?_⟩
      dsimp only
      simp only [Nat.add_one_ne_zero, ite_false, Nat.add_sub_cancel]
      exact interior_subset.trans hk
  choose N hNnb hNzero hNcov using hN
  -- Upper bound: cylinders over finitely supported exponents form a base of size `m`.
  have upper : charAt x ≤ m := by
    have hcardB : Cardinal.mk (Set.range (fun g : m.out →₀ ℕ =>
        Set.pi (g.support : Set m.out) (fun s => N s (g s)))) ≤ m := by
      calc _ ≤ Cardinal.mk (m.out →₀ ℕ) := Cardinal.mk_range_le
        _ = m := by rw [Cardinal.mk_finsupp_nat, hcard, max_eq_left hm]
    refine charAt_le_iff.2 ⟨_, ⟨?_, ?_⟩, hcardB⟩
    · rintro _ ⟨g, rfl⟩
      exact ⟨isOpen_set_pi g.support.finite_toSet (fun s _ => (hNnb s (g s)).1),
        Set.mem_pi.2 fun s _ => (hNnb s (g s)).2⟩
    · intro V hV
      have hVn : V ∈ 𝓝 x := hV.mem_nhds
      rw [nhds_pi, Filter.mem_pi'] at hVn
      obtain ⟨I', t, ht, hsub⟩ := hVn
      choose n hn using fun s => hNcov s (t s) (ht s)
      let g : m.out →₀ ℕ := Finsupp.onFinset I' (fun s => if s ∈ I' then n s else 0)
        (by
          intro s hs
          by_contra h
          exact hs (by simp [h]))
      have hgs : ∀ s ∈ I', g s = n s := fun s hs => by
        simp [g, Finsupp.onFinset_apply, hs]
      have hcover : ∀ y ∈ Set.pi (g.support : Set m.out) (fun s => N s (g s)),
          ∀ s, y s ∈ N s (g s) := by
        intro y hy s
        by_cases hs : s ∈ g.support
        · exact Set.mem_pi.1 hy s (Finset.mem_coe.2 hs)
        · rw [Finsupp.notMem_support_iff.1 hs, hNzero s]
          exact mem_univ _
      refine ⟨Set.pi (g.support : Set m.out) (fun s => N s (g s)), ⟨g, rfl⟩,
        Set.mem_pi.2 fun s _ => (hNnb s (g s)).2, ?_⟩
      intro y hy
      refine hsub (Set.mem_pi.2 fun s hs => ?_)
      have h1 := hcover y hy s
      rw [hgs s (Finset.mem_coe.1 hs)] at h1
      exact hn s h1
  -- Lower bound: no base at `x` of cardinality `< m` exists.
  have lower : ∀ B : Set (Set (TychonoffCube m)), IsBaseAt x B → m ≤ Cardinal.mk B := by
    intro B hB
    by_contra hlt
    have hlt : Cardinal.mk B < m := not_le.1 hlt
    have hS : ∀ U ∈ B, ∃ (F : Finset m.out) (T : m.out → Set unitInterval),
        (∀ i, T i ∈ 𝓝 (x i)) ∧ Set.pi (F : Set m.out) T ⊆ U := by
      intro U hU
      have hUn : U ∈ 𝓝 x := (hB.1 U hU).mem_nhds
      rw [nhds_pi, Filter.mem_pi'] at hUn
      exact hUn
    choose! S T hTn hsub using hS
    -- Some coordinate `s0` is not used by any of the chosen finite sets.
    have hTs : ∃ s0 : m.out, s0 ∉ ⋃ U ∈ B, (S U : Set m.out) := by
      rcases B.finite_or_infinite with hBf | hBi
      · have hfin : (⋃ U ∈ B, (S U : Set m.out)).Finite :=
          hBf.biUnion fun U _ => (S U).finite_toSet
        by_contra h
        have h' : ∀ s, s ∈ ⋃ U ∈ B, (S U : Set m.out) := fun s => by
          by_contra hs
          exact h ⟨s, hs⟩
        exact Set.infinite_univ (hfin.subset fun s _ => h' s)
      · have : Infinite B := hBi.to_subtype
        have hBle : Cardinal.aleph0 ≤ Cardinal.mk B := Cardinal.infinite_iff.1 inferInstance
        have hfin_bound : ∀ U : B, Cardinal.mk ((S U.1 : Set m.out)) ≤ Cardinal.aleph0 :=
          fun U => Cardinal.mk_le_aleph0_iff.2 (S U.1).finite_toSet.countable
        have hsup : (⨆ U : B, Cardinal.mk ((S U.1 : Set m.out))) ≤ Cardinal.aleph0 :=
          ciSup_le' hfin_bound
        have hprod : Cardinal.mk B * (⨆ U : B, Cardinal.mk ((S U.1 : Set m.out)))
            ≤ Cardinal.mk B * Cardinal.aleph0 := by
          gcongr
        have hT : Cardinal.mk (⋃ U ∈ B, (S U : Set m.out)) ≤ Cardinal.mk B :=
          (Cardinal.mk_biUnion_le _ _).trans
            (hprod.trans (Cardinal.mul_eq_left hBle hBle Cardinal.aleph0_ne_zero).le)
        by_contra h
        have h' : ∀ s, s ∈ ⋃ U ∈ B, (S U : Set m.out) := fun s => by
          by_contra hs
          exact h ⟨s, hs⟩
        have hTu : (⋃ U ∈ B, (S U : Set m.out)) = Set.univ := Set.eq_univ_of_forall h'
        have hTm : Cardinal.mk (⋃ U ∈ B, (S U : Set m.out)) = m := by
          rw [hTu, Cardinal.mk_univ, hcard]
        rw [hTm] at hT
        exact absurd hT (not_le.2 hlt)
    obtain ⟨s0, hs0⟩ := hTs
    -- A point `t0 ≠ x s0` of `I`; the neighbourhood `{y | y s0 ≠ t0}` of `x` misses `y`.
    obtain ⟨t0, ht0⟩ := exists_ne (x s0)
    have hV : IsNbhd x ((fun y : TychonoffCube m => y s0) ⁻¹' {t | t ≠ t0}) :=
      ⟨(isOpen_ne : IsOpen {t : unitInterval | t ≠ t0}).preimage (continuous_apply s0),
        ht0.symm⟩
    obtain ⟨U, hU, -, hUV⟩ := hB.2 _ hV
    -- The point `x` with coordinate `s0` changed to `t0` lies in every member of `B`.
    have hyU : Function.update x s0 t0 ∈ U := by
      refine hsub U hU ?_
      rw [Set.mem_pi]
      intro s hs
      have hne : s ≠ s0 := by
        rintro rfl
        exact hs0 (Set.mem_biUnion hU (Finset.mem_coe.2 hs))
      rw [Function.update_of_ne hne]
      exact mem_of_mem_nhds (hTn U hU s)
    have h3 : Function.update x s0 t0 s0 ≠ t0 := hUV hyU
    exact h3 (by simp)
  obtain ⟨B, hB, hBeq⟩ := exists_isBaseAt_mk_eq_charAt x
  exact le_antisymm upper (hBeq ▸ lower B hB)

end Engelking

end I2_3_25

section I2_3_D_indicator_map

open Set Topology

namespace Engelking

universe u

open scoped Classical in
/-- Engelking 2.3.D.indicator-map (LOCAL DEF): the indicator map of a set `U` into the Alexandroff
space `F`. It sends points of `U` to `alexZero` and points outside `U` to `alexOne`. -/
noncomputable def indicatorMap {X : Type*} (U : Set X) : X → AlexandroffF :=
  fun x => if x ∈ U then alexZero else alexOne

/-- The two points of `F` are different. -/
private theorem alexZero_ne_alexOne' : alexZero ≠ alexOne := by
  unfold alexZero alexOne
  exact Bool.false_ne_true

/-- `{1}` is closed in `F`, since its complement `{0}` is open. -/
private theorem isClosed_singleton_alexOne' : IsClosed ({alexOne} : Set AlexandroffF) := by
  rw [← isOpen_compl_iff]
  have h : ({alexOne} : Set AlexandroffF)ᶜ = {alexZero} := by
    ext z
    cases z
    · exact ⟨fun _ => rfl, fun _ => fun h => Bool.noConfusion h⟩
    · exact ⟨fun h => (h rfl).elim, fun h => Bool.noConfusion h⟩
  rw [h]
  exact isOpen_alexandroffF_iff.2 (Or.inr (Or.inl rfl))

/-- The indicator map of `U` sends a point in `U` and a point outside `U` to different values. -/
private theorem indicatorMap_ne_of_mem_of_not_mem {X : Type*} {U : Set X} {a b : X}
    (ha : a ∈ U) (hb : b ∉ U) : indicatorMap U a ≠ indicatorMap U b := by
  simp only [indicatorMap, ha, hb, ↓reduceIte, ne_eq]
  exact alexZero_ne_alexOne'

/-- Engelking 2.3.D.indicator-map: for an open set `U` of a `T_0`-space, the indicator map of `U`
into `F` is continuous. -/
theorem continuous_indicatorMap_of_isOpen {X : Type*} [TopologicalSpace X] [T0Space X]
    (U : Set X) (hU : IsOpen U) : Continuous (indicatorMap U) := by
  refine continuous_def.2 fun S hS => ?_
  rcases isOpen_alexandroffF_iff.1 hS with rfl | rfl | rfl
  · rw [preimage_empty]
    exact isOpen_empty
  · have h : indicatorMap U ⁻¹' {alexZero} = U := by
      ext y
      by_cases hy : y ∈ U
      · have hval : indicatorMap U y = alexZero := by
          simp [indicatorMap, hy]
        rw [Set.mem_preimage, hval, Set.mem_singleton_iff]
        exact iff_of_true rfl hy
      · have hval : indicatorMap U y = alexOne := by
          simp [indicatorMap, hy]
        rw [Set.mem_preimage, hval, Set.mem_singleton_iff]
        exact iff_of_false alexZero_ne_alexOne'.symm hy
    rw [h]
    exact hU
  · rw [preimage_univ]
    exact isOpen_univ

/-- Engelking 2.3.D.indicator-map: in a `T_0`-space the indicator maps of all open sets separate
points. -/
theorem familySeparatesPoints_indicatorMap_isOpen {X : Type*} [TopologicalSpace X] [T0Space X] :
    FamilySeparatesPoints (Y := fun _ : {U : Set X // IsOpen U} => AlexandroffF)
      (fun U => indicatorMap U.1) := by
  intro x y hxy
  -- In a `T_0`-space two distinct points are not topologically indistinguishable, so some open
  -- set contains exactly one of them.
  have hni : ¬ Inseparable x y := fun h => hxy h.eq
  obtain ⟨U, hU, hne⟩ : ∃ U : Set X, IsOpen U ∧ ¬(x ∈ U ↔ y ∈ U) := by
    by_contra hcon
    exact hni (inseparable_iff_forall_isOpen.2 fun U hU => by
      by_contra h
      exact hcon ⟨U, hU, h⟩)
  refine ⟨⟨U, hU⟩, ?_⟩
  by_cases hx : x ∈ U
  · have hy : y ∉ U := fun hy => hne ⟨fun _ => hy, fun _ => hx⟩
    exact indicatorMap_ne_of_mem_of_not_mem hx hy
  · have hy : y ∈ U := by
      by_contra hy
      exact hne (iff_of_false hx hy)
    exact (indicatorMap_ne_of_mem_of_not_mem hy hx).symm

/-- Engelking 2.3.D.indicator-map: in a `T_0`-space the indicator maps of all open sets separate
points and closed sets. -/
theorem familySeparatesPointsAndClosedSets_indicatorMap_isOpen {X : Type*} [TopologicalSpace X]
    [T0Space X] :
    FamilySeparatesPointsAndClosedSets (Y := fun _ : {U : Set X // IsOpen U} => AlexandroffF)
      (fun U => indicatorMap U.1) := by
  intro x F hF hxF
  -- The open set `X \ F` contains `x` and its indicator map takes the value `1` on `F`; since
  -- `{1}` is closed, the closure of the image of `F` stays inside `{1}`, missing the value at `x`.
  have hU : IsOpen Fᶜ := hF.isOpen_compl
  refine ⟨⟨Fᶜ, hU⟩, ?_⟩
  have hx0 : indicatorMap Fᶜ x = alexZero := by
    simp [indicatorMap, hxF]
  have himg : indicatorMap Fᶜ '' F ⊆ {alexOne} := by
    rintro _ ⟨z, hz, rfl⟩
    have hzF : z ∉ Fᶜ := fun h => h hz
    simp [indicatorMap, hzF]
  have hcl : closure (indicatorMap Fᶜ '' F) ⊆ {alexOne} :=
    closure_minimal himg isClosed_singleton_alexOne'
  show indicatorMap Fᶜ x ∉ closure (indicatorMap Fᶜ '' F)
  rw [hx0]
  intro h
  exact alexZero_ne_alexOne' (Set.mem_singleton_iff.1 (hcl h))

/-- Engelking 2.3.D.indicator-map: applying the diagonal theorem to the indicator maps of all open
sets, a `T_0`-space embeds, via their diagonal, into a Cartesian power of `F`. -/
theorem isEmbedding_diagonalMap_indicatorMap_isOpen {X : Type*} [TopologicalSpace X] [T0Space X] :
    Topology.IsEmbedding
      (diagonalMap (Y := fun _ : {U : Set X // IsOpen U} => AlexandroffF)
        (fun U => indicatorMap U.1)) :=
  isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets
    (fun U : {U : Set X // IsOpen U} => indicatorMap U.1)
    (fun U => continuous_indicatorMap_of_isOpen U.1 U.2)
    familySeparatesPoints_indicatorMap_isOpen
    familySeparatesPointsAndClosedSets_indicatorMap_isOpen

end Engelking

end I2_3_D_indicator_map

section I2_3_26

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF: the property of being a `T₀`-space of weight exactly `m`. This is the `T₀` analogue
-- of `IsTychonoffOfWeight` (glossary 2.3), used only to state 2.3.26.
/-- Engelking 2.3.26 (auxiliary, LOCAL DEF). `Y` is a `T₀`-space whose weight is exactly `m`. -/
def IsT0OfWeight (m : Cardinal.{u}) : SpaceProperty.{u} :=
  fun (Y : Type u) [TopologicalSpace Y] => T0Space Y ∧ weight Y = m

/-! ### The two-point space `F` -/

theorem alex_isOpen_zero : IsOpen ({alexZero} : Set AlexandroffF) :=
  isOpen_alexandroffF_iff.2 (Or.inr (Or.inl rfl))

theorem alex_zero_ne_one : alexZero ≠ alexOne := fun h => Bool.noConfusion h

theorem alex_eq_one_of_ne_zero {z : AlexandroffF} (h : z ≠ alexZero) : z = alexOne := by
  cases z
  · exact absurd rfl h
  · rfl

theorem alex_isClosed_one : IsClosed ({alexOne} : Set AlexandroffF) := by
  rw [← isOpen_compl_iff]
  have h : ({alexOne} : Set AlexandroffF)ᶜ = {alexZero} := by
    ext z
    simp only [mem_compl_iff, mem_singleton_iff]
    constructor
    · intro h
      cases z
      · rfl
      · exact absurd rfl h
    · intro h
      rw [h]
      exact alex_zero_ne_one
  rw [h]
  exact alex_isOpen_zero

theorem alex_eq_univ_of_isOpen_of_one_mem {U : Set AlexandroffF} (hU : IsOpen U)
    (h : alexOne ∈ U) : U = univ := by
  rcases isOpen_alexandroffF_iff.1 hU with rfl | rfl | rfl
  · simp at h
  · exact absurd (Set.mem_singleton_iff.1 h) alex_zero_ne_one.symm
  · rfl

instance alexandroffF_t0Space : T0Space AlexandroffF where
  t0 := by
    intro x y h
    have h' := inseparable_iff_forall_isOpen.1 h {alexZero} alex_isOpen_zero
    cases x <;> cases y
    · rfl
    · exact (alex_zero_ne_one (Set.mem_singleton_iff.1 (h'.1 (Set.mem_singleton _))).symm).elim
    · exact (alex_zero_ne_one (Set.mem_singleton_iff.1 (h'.2 (Set.mem_singleton _))).symm).elim
    · rfl

theorem indicatorMap_apply_of_mem {X : Type*} {U : Set X} {x : X} (h : x ∈ U) :
    indicatorMap U x = alexZero := by
  simp [indicatorMap, h]

theorem indicatorMap_apply_of_not_mem {X : Type*} {U : Set X} {x : X} (h : x ∉ U) :
    indicatorMap U x = alexOne := by
  simp [indicatorMap, h]

/-- Indicator maps are continuous on open sets, with `F` as the target. -/
theorem continuous_indicatorMap_of_isOpen' {Y : Type*} [TopologicalSpace Y] {U : Set Y}
    (hU : IsOpen U) : Continuous (indicatorMap U) := by
  refine continuous_def.2 fun S hS => ?_
  rcases isOpen_alexandroffF_iff.1 hS with rfl | rfl | rfl
  · rw [preimage_empty]
    exact isOpen_empty
  · have h : indicatorMap U ⁻¹' {alexZero} = U := by
      ext y
      by_cases hy : y ∈ U
      · rw [Set.mem_preimage, indicatorMap_apply_of_mem hy, Set.mem_singleton_iff]
        exact iff_of_true rfl hy
      · rw [Set.mem_preimage, indicatorMap_apply_of_not_mem hy, Set.mem_singleton_iff]
        exact iff_of_false alex_zero_ne_one.symm hy
    rw [h]
    exact hU
  · rw [preimage_univ]
    exact isOpen_univ

/-! ### Bases -/

theorem exists_mem_base_subset {Y : Type*} [TopologicalSpace Y] {B : Set (Set Y)} (hB : IsBase B)
    {W : Set Y} (hW : IsOpen W) {x : Y} (hx : x ∈ W) : ∃ U ∈ B, x ∈ U ∧ U ⊆ W := by
  obtain ⟨A, hA, hWA⟩ := hB.2 W hW ⟨x, hx⟩
  have hx' : x ∈ ⋃₀ A := hWA ▸ hx
  obtain ⟨U, hUA, hxU⟩ := mem_sUnion.1 hx'
  exact ⟨U, hA hUA, hxU, by rw [hWA]; exact subset_sUnion_of_mem hUA⟩

/-- The family of cylinders `{x | x a = 0 for all a ∈ J}`, with `J` a finite set of indices. -/
def cylinderFamilyF (ι : Type u) : Set (Set (ι → AlexandroffF)) :=
  Set.range fun J : Finset ι => {x : ι → AlexandroffF | ∀ a ∈ J, x a = alexZero}

theorem isBase_cylinderFamilyF (ι : Type u) : IsBase (cylinderFamilyF ι) := by
  classical
  unfold cylinderFamilyF
  refine isBase_iff_isTopologicalBasis.2 (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_)
  · rintro _ ⟨J, rfl⟩
    have h : {x : ι → AlexandroffF | ∀ a ∈ J, x a = alexZero} =
        ⋂ a ∈ J, (fun x : ι → AlexandroffF => x a) ⁻¹' {alexZero} := by
      ext x
      simp
    show IsOpen {x : ι → AlexandroffF | ∀ a ∈ J, x a = alexZero}
    rw [h]
    exact isOpen_biInter_finset fun a _ =>
      (alex_isOpen_zero.preimage (continuous_apply a) :
        IsOpen ((fun x : ι → AlexandroffF => x a) ⁻¹' {alexZero}))
  · intro x V hxV hV
    obtain ⟨I, v, hv, hsub⟩ := isOpen_pi_iff.1 hV x hxV
    refine ⟨{y | ∀ a ∈ I.filter (fun a => x a = alexZero), y a = alexZero},
      ⟨I.filter (fun a => x a = alexZero), rfl⟩, ?_, ?_⟩
    · intro a ha
      exact (Finset.mem_filter.1 ha).2
    · intro y hy
      have hy' : ∀ a ∈ I.filter (fun a => x a = alexZero), y a = alexZero := hy
      refine hsub (Set.mem_pi.2 fun a ha => ?_)
      have haI : a ∈ I := Finset.mem_coe.1 ha
      by_cases hxa : x a = alexZero
      · have haJ : a ∈ I.filter (fun a => x a = alexZero) := Finset.mem_filter.2 ⟨haI, hxa⟩
        have hya : y a = x a := by rw [hy' a haJ, hxa]
        rw [hya]
        exact (hv a haI).2
      · have h1 : x a = alexOne := alex_eq_one_of_ne_zero hxa
        have hmem : alexOne ∈ v a := h1 ▸ (hv a haI).2
        rw [alex_eq_univ_of_isOpen_of_one_mem (hv a haI).1 hmem]
        exact mem_univ _

/-- The cylinder family indexed by a set of cardinality `m` has cardinality at most `m`. -/
theorem card_cylinderFamilyF_le (ι : Type u) [Infinite ι] : Cardinal.mk (cylinderFamilyF ι) ≤ Cardinal.mk ι := by
  unfold cylinderFamilyF
  exact Cardinal.mk_range_le.trans (le_of_eq (Cardinal.mk_finset_of_infinite ι))

/-- Any base of `F^ι` has cardinality at least `|ι|`: the basic set for the point with a single
`0` at `s` lies inside the coordinate set `{x | x s = 0}`, and these are pairwise distinct. -/
theorem card_le_card_of_isBase {ι : Type u} {B : Set (Set (ι → AlexandroffF))} (hB : IsBase B) :
    Cardinal.mk ι ≤ Cardinal.mk B := by
  classical
  let p : ι → (ι → AlexandroffF) := fun s t => if t = s then alexZero else alexOne
  have hO : ∀ s : ι, IsOpen {x : ι → AlexandroffF | x s = alexZero} := fun s =>
    (alex_isOpen_zero.preimage (continuous_apply s) :
      IsOpen ((fun x : ι → AlexandroffF => x s) ⁻¹' {alexZero}))
  have hex : ∀ s : ι, ∃ U ∈ B, p s ∈ U ∧ U ⊆ {x : ι → AlexandroffF | x s = alexZero} :=
    fun s => exists_mem_base_subset hB (hO s) (by simp [p] : p s ∈ {x : ι → AlexandroffF | x s = alexZero})
  choose g hgB hgp hgsub using hex
  refine Cardinal.mk_le_of_injective (f := fun s => (⟨g s, hgB s⟩ : B)) ?_
  intro s t hst
  have hst' : g s = g t := congrArg Subtype.val hst
  by_contra hne
  have ht : t ≠ s := fun h => hne h.symm
  have hmem : p s ∈ g t := hst' ▸ hgp s
  have h4 : p s t = alexZero := hgsub t hmem
  simp [p, ht, alexZero, alexOne] at h4

/-! ### The Alexandroff cube has weight `m` -/

theorem isT0OfWeight_alexandroffCube_aux (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    weight (AlexandroffCube m) = m := by
  have hinf : Infinite m.out := Cardinal.infinite_iff.2 (by rw [Cardinal.mk_out]; exact hm)
  apply le_antisymm
  · refine weight_le_iff.2 ⟨cylinderFamilyF m.out, isBase_cylinderFamilyF m.out, ?_⟩
    exact (card_cylinderFamilyF_le m.out).trans (le_of_eq (Cardinal.mk_out m))
  · refine le_csInf ⟨_, {U | IsOpen U}, isBase_isOpen, rfl⟩ ?_
    rintro κ ⟨B, hB, rfl⟩
    have h := card_le_card_of_isBase (ι := m.out) hB
    rwa [Cardinal.mk_out] at h

/-- The Alexandroff cube `F^m` is a `T₀`-space of weight `m`. -/
theorem isT0OfWeight_alexandroffCube (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsT0OfWeight m (AlexandroffCube m) :=
  ⟨inferInstance, isT0OfWeight_alexandroffCube_aux m hm⟩

/-! ### Embedding a space via the indicator maps of a base of size `m` -/

/-- If `B` is a base of `Y` and the sets `V j` run through `B`, then the map `y ↦ (indicator of
`V j` at `y`)_j` is a homeomorphic embedding into `F^ι`. -/
theorem isEmbedding_indicator {Y : Type u} [TopologicalSpace Y] [T0Space Y] {B : Set (Set Y)}
    (hB : IsBase B) {ι : Type u} (V : ι → Set Y) (hVB : ∀ j, V j ∈ B)
    (hV : ∀ U ∈ B, ∃ j, V j = U) :
    IsEmbedding (fun (y : Y) (j : ι) => indicatorMap (V j) y) := by
  have hcont : ∀ j, Continuous (indicatorMap (V j)) := fun j =>
    continuous_indicatorMap_of_isOpen' (hB.1 _ (hVB j))
  have hsepPt : ∀ x y : Y, x ≠ y → ∃ j, indicatorMap (V j) x ≠ indicatorMap (V j) y := by
    intro x y hxy
    obtain ⟨W, hW, hxor⟩ := (t0Space_iff_exists_isOpen_xor_mem Y).1 ‹T0Space Y› hxy
    rcases hxor with ⟨hxW, hyW⟩ | ⟨hyW, hxW⟩
    · obtain ⟨U, hU, hxU, hUW⟩ := exists_mem_base_subset hB hW hxW
      obtain ⟨j, rfl⟩ := hV U hU
      refine ⟨j, ?_⟩
      rw [indicatorMap_apply_of_mem hxU, indicatorMap_apply_of_not_mem (fun h => hyW (hUW h))]
      exact alex_zero_ne_one
    · obtain ⟨U, hU, hyU, hUW⟩ := exists_mem_base_subset hB hW hyW
      obtain ⟨j, rfl⟩ := hV U hU
      refine ⟨j, ?_⟩
      rw [indicatorMap_apply_of_mem hyU, indicatorMap_apply_of_not_mem (fun h => hxW (hUW h))]
      exact alex_zero_ne_one.symm
  have hsepCl : ∀ (x : Y) (F : Set Y), IsClosed F → x ∉ F →
      ∃ j, indicatorMap (V j) x ∉ closure (indicatorMap (V j) '' F) := by
    intro x F hF hxF
    obtain ⟨U, hU, hxU, hUsub⟩ := exists_mem_base_subset hB hF.isOpen_compl hxF
    obtain ⟨j, rfl⟩ := hV U hU
    refine ⟨j, ?_⟩
    rw [indicatorMap_apply_of_mem hxU]
    have hsub : indicatorMap (V j) '' F ⊆ {alexOne} := by
      rintro _ ⟨z, hz, rfl⟩
      exact mem_singleton_iff.2 (indicatorMap_apply_of_not_mem (fun hzU => hUsub hzU hz))
    intro hmem
    exact alex_zero_ne_one (mem_singleton_iff.1 (closure_minimal hsub alex_isClosed_one hmem))
  have hcontg : Continuous (fun (y : Y) (j : ι) => indicatorMap (V j) y) :=
    continuous_pi fun j => hcont j
  have hinj : Function.Injective (fun (y : Y) (j : ι) => indicatorMap (V j) y) := by
    intro x y hxy
    by_contra hne
    obtain ⟨j, hj⟩ := hsepPt x y hne
    exact hj (congrFun hxy j)
  have hind : ‹TopologicalSpace Y› = TopologicalSpace.induced
      (fun (y : Y) (j : ι) => indicatorMap (V j) y) inferInstance := by
    ext U
    rw [isOpen_induced_iff]
    constructor
    · intro hU
      have key : ∀ x ∈ U, ∃ W : Set (ι → AlexandroffF), IsOpen W ∧
          (fun (y : Y) (j : ι) => indicatorMap (V j) y) x ∈ W ∧
          ∀ z, (fun (y : Y) (j : ι) => indicatorMap (V j) y) z ∈ W → z ∈ U := by
        intro x hx
        obtain ⟨j, hj⟩ := hsepCl x Uᶜ hU.isClosed_compl (fun h => h hx)
        refine ⟨{p | p j ∉ closure (indicatorMap (V j) '' Uᶜ)}, ?_, hj, ?_⟩
        · exact (isClosed_closure.isOpen_compl).preimage (continuous_apply j)
        · intro z hz
          by_contra hzU
          exact hz (subset_closure ⟨z, hzU, rfl⟩)
      choose! W hWo hxW hWU using key
      refine ⟨⋃ x ∈ U, W x, isOpen_biUnion fun x hx => hWo x hx, ?_⟩
      ext z
      constructor
      · intro hz
        simp only [mem_preimage, mem_iUnion] at hz
        obtain ⟨x, hx, hzW⟩ := hz
        exact hWU x hx z hzW
      · intro hz
        simp only [mem_preimage, mem_iUnion]
        exact ⟨z, hz, hxW z hz⟩
    · rintro ⟨W, hW, rfl⟩
      exact hcontg.isOpen_preimage W hW
  exact ⟨⟨hind⟩, hinj⟩

/-- Engelking 2.3.26. For an infinite cardinal `m`, the Alexandroff cube `F^m` is universal for
the `T₀`-spaces of weight `m`: it is itself such a space, and every such space embeds in it. -/
theorem alexandroffCube_isUniversalFor (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsUniversalFor (IsT0OfWeight m) (AlexandroffCube m) := by
  refine ⟨isT0OfWeight_alexandroffCube m hm, fun Y _ hY => ?_⟩
  obtain ⟨hT0, hw⟩ : T0Space Y ∧ weight Y = m := hY
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hBm : Cardinal.mk B = m := hcard.trans hw
  have hiso : Cardinal.mk m.out = Cardinal.mk B := by rw [Cardinal.mk_out, hBm]
  obtain ⟨e⟩ := Cardinal.eq.1 hiso
  refine ⟨fun y j => indicatorMap ((e j).1) y, ?_⟩
  exact isEmbedding_indicator hB (fun j => (e j).1) (fun j => (e j).2)
    (fun U hU => ⟨e.symm ⟨U, hU⟩, by simp⟩)

end Engelking

end I2_3_26

section I2_3_28

open Set Topology

namespace Engelking

/-- Engelking 2.3.28. The identity mapping of the real line onto itself is a closed mapping
(in the sense of 1.4, which includes continuity). -/
theorem isClosedMapping_id_real : IsClosedMapping (id : ℝ → ℝ) := by
  refine isClosedMapping_iff.mpr ⟨continuous_id, fun A hA => ?_⟩
  rw [Set.image_id]
  exact hA

/-- Engelking 2.3.28. The mapping of the real line into the one-point discrete space `{0}`
(modelled as the subspace `{0} ⊆ ℝ`) is a closed mapping. -/
theorem isClosedMapping_const_real_to_zeroPoint :
    IsClosedMapping (fun _ : ℝ => (⟨0, rfl⟩ : ↥({0} : Set ℝ))) := by
  refine isClosedMapping_iff.mpr ⟨continuous_const, fun A _ => ?_⟩
  -- The image of any set under a constant map is either empty or the single point.
  by_cases hA : A.Nonempty
  · obtain ⟨a, ha⟩ := hA
    have himg : (fun _ : ℝ => (⟨0, rfl⟩ : ↥({0} : Set ℝ))) '' A = {⟨0, rfl⟩} := by
      ext y
      constructor
      · rintro ⟨x, _, rfl⟩
        rfl
      · rintro rfl
        exact ⟨a, ha, rfl⟩
    rw [himg]
    exact isClosed_singleton
  · rw [not_nonempty_iff_eq_empty] at hA
    rw [hA, Set.image_empty]
    exact isClosed_empty

/-- Engelking 2.3.28. The Cartesian product of the identity of the real line and the constant
mapping onto the one-point space `{0}`, a mapping of `ℝ × ℝ` into `ℝ × {0}`, is not a closed
mapping. -/
theorem not_isClosedMapping_prod_map_id_const :
    ¬ IsClosedMapping
      (Prod.map (id : ℝ → ℝ) (fun _ : ℝ => (⟨0, rfl⟩ : ↥({0} : Set ℝ)))) := by
  intro h
  -- The hyperbola `xy = 1` is closed in the plane, but its image misses `(0, 0)` while the
  -- image accumulates there along the points `(1/(n+1), n+1)`.
  have hF : IsClosed {p : ℝ × ℝ | p.1 * p.2 = 1} :=
    isClosed_eq (continuous_fst.mul continuous_snd) continuous_const
  have himg := h.2 _ hF
  have h0 : ((0 : ℝ), (⟨0, rfl⟩ : ↥({0} : Set ℝ))) ∈
      closure (Prod.map (id : ℝ → ℝ) (fun _ : ℝ => (⟨0, rfl⟩ : ↥({0} : Set ℝ))) ''
        {p : ℝ × ℝ | p.1 * p.2 = 1}) := by
    refine mem_closure_of_tendsto
      (f := fun n : ℕ => ((1 / ((n : ℝ) + 1)), (⟨0, rfl⟩ : ↥({0} : Set ℝ))))
      (b := Filter.atTop) ?_ ?_
    · exact tendsto_one_div_add_atTop_nhds_zero_nat.prodMk_nhds tendsto_const_nhds
    · refine Filter.Eventually.of_forall fun n => ⟨(1 / ((n : ℝ) + 1), (n : ℝ) + 1), ?_, rfl⟩
      exact one_div_mul_cancel (by positivity)
  rw [himg.closure_eq] at h0
  obtain ⟨p, hp, hp0⟩ := h0
  have h1 : p.1 = 0 := by simpa using congrArg Prod.fst hp0
  have hp1 : p.1 * p.2 = 1 := hp
  rw [h1, zero_mul] at hp1
  exact zero_ne_one hp1

end Engelking

end I2_3_28

section I2_3_D_projections_open

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.D.projections-open. For a nonempty box `∏_{s∈S} W_s` in a Cartesian product, the
image of the box under the projection onto a fixed coordinate `s₀` is the factor `W_{s₀}`. -/
theorem image_projection_pi_eq {S : Type*} {X : S → Type*} (W : ∀ s, Set (X s)) (s₀ : S)
    (hne : (Set.pi univ W).Nonempty) :
    (fun x : ∀ s, X s => x s₀) '' Set.pi univ W = W s₀ :=
  -- Evaluation at `s₀` maps the box onto its `s₀`-th factor, because the box is nonempty.
  Set.eval_image_pi (Set.mem_univ s₀) hne

/-- Engelking 2.3.D.projections-open. Each projection of a Cartesian product onto a coordinate
factor is an open mapping (continuous and sending open sets to open sets). -/
theorem isOpenMapping_projection {S : Type*} {X : S → Type*} [∀ s, TopologicalSpace (X s)] (s : S) :
    IsOpenMapping (fun x : ∀ s, X s => x s) :=
  -- Continuity is `continuous_apply`; openness of the projection is Mathlib's `isOpenMap_eval`.
  isOpenMapping_iff.2 ⟨continuous_apply s, isOpenMap_eval s⟩

end Engelking

end I2_3_D_projections_open

section I2_3_31

open Set Topology

namespace Engelking

/-- Engelking 2.3.31. The diagonal of the two coordinate projections of the real plane, viewed as a
mapping into the product `ℝ^2 = ∏_{s∈Fin 2} ℝ`, is the identity map of the plane, once the plane
is identified with `ℝ^2` by `Homeomorph.finTwoArrow`. -/
theorem diagonalMap_coordinate_projections_eq_id :
    Homeomorph.finTwoArrow ∘
        diagonalMap (Y := fun _ : Fin 2 => ℝ) ![Prod.fst, Prod.snd] = id := by
  funext x
  simp [diagonalMap]

/-- Engelking 2.3.31. The diagonal of the two coordinate projections of the real plane is a closed
mapping, being (under the identification above) the identity map of the plane. -/
theorem isClosedMapping_diagonal_coordinate_projections :
    IsClosedMapping (diagonalMap (Y := fun _ : Fin 2 => ℝ) ![Prod.fst, Prod.snd]) := by
  have hD : diagonalMap (Y := fun _ : Fin 2 => ℝ) ![Prod.fst, Prod.snd] =
      ⇑(Homeomorph.finTwoArrow (X := ℝ)).symm := by
    funext x
    apply Homeomorph.finTwoArrow.injective
    rw [Homeomorph.apply_symm_apply]
    exact congrFun diagonalMap_coordinate_projections_eq_id x
  rw [hD]
  exact ⟨(Homeomorph.finTwoArrow (X := ℝ)).symm.continuous,
    (Homeomorph.finTwoArrow (X := ℝ)).symm.isClosedMap⟩

/-- Engelking 2.3.31. The projection of the real plane onto the first coordinate axis is not a
closed mapping. -/
theorem not_isClosedMapping_fst_realPlane :
    ¬ IsClosedMapping (Prod.fst : ℝ × ℝ → ℝ) :=
  not_isClosedMapping_fst_real_plane

/-- Engelking 2.3.31. The projection of the real plane onto the second coordinate axis is not a
closed mapping. -/
theorem not_isClosedMapping_snd_realPlane :
    ¬ IsClosedMapping (Prod.snd : ℝ × ℝ → ℝ) := by
  -- Same idea as 2.3.10 with the roles of the coordinates swapped: the hyperbola `xy = 1` is
  -- closed, but its second coordinates accumulate at `0` without reaching it.
  intro h
  have hF : IsClosed {p : ℝ × ℝ | p.1 * p.2 = 1} :=
    isClosed_eq (continuous_fst.mul continuous_snd) continuous_const
  have himg := h.2 _ hF
  have h0 : (0 : ℝ) ∈ closure (Prod.snd '' {p : ℝ × ℝ | p.1 * p.2 = 1}) := by
    refine mem_closure_of_tendsto (f := fun n : ℕ => 1 / ((n : ℝ) + 1))
      tendsto_one_div_add_atTop_nhds_zero_nat ?_
    exact Filter.Eventually.of_forall fun n =>
      ⟨((n : ℝ) + 1, 1 / ((n : ℝ) + 1)), mul_one_div_cancel (by positivity), rfl⟩
  rw [himg.closure_eq] at h0
  obtain ⟨p, hp, hp0⟩ := h0
  have hp1 : p.1 * p.2 = 1 := hp
  rw [show p.2 = 0 from hp0, mul_zero] at hp1
  exact zero_ne_one hp1

/-- Engelking 2.3.31. For the two coordinate projections of the real plane, the closedness of their
diagonal does not imply that the projections are closed mappings. -/
theorem not_closed_factors_of_isClosedMapping_diagonal_coordinate_projections :
    ¬ (IsClosedMapping (diagonalMap (Y := fun _ : Fin 2 => ℝ) ![Prod.fst, Prod.snd]) →
        ∀ s : Fin 2, IsClosedMapping (![Prod.fst, Prod.snd] s : ℝ × ℝ → ℝ)) := by
  intro h
  exact not_isClosedMapping_fst_realPlane
    (h isClosedMapping_diagonal_coordinate_projections 0)

end Engelking

end I2_3_31

section I2_3_32

open Set Topology

namespace Engelking

/-- Engelking 2.3.32. If the diagonal `△_{s∈S} f_s` of a family of mappings is open, then each
mapping `f_s` of the family is open. -/
theorem isOpenMapping_of_isOpenMapping_diagonalMap {X : Type*} {S : Type*} {Y : S → Type*}
    [TopologicalSpace X] [∀ s, TopologicalSpace (Y s)] (f : ∀ s, X → Y s)
    (hf : IsOpenMapping (diagonalMap f)) :
    ∀ s, IsOpenMapping (f s) := by
  intro s
  -- `f s` is the `s`-th projection of the diagonal, `p_s ∘ △ f`. The diagonal is open by
  -- hypothesis, and each projection is open, so the composite is open.
  refine isOpenMapping_iff.2 ⟨(continuous_apply s).comp hf.1, fun A hA => ?_⟩
  have hO : IsOpen (diagonalMap f '' A) := hf.2 A hA
  have himg : f s '' A = (fun x : ∀ t, Y t => x s) '' (diagonalMap f '' A) := by
    rw [Set.image_image]
    rfl
  rw [himg]
  exact (isOpenMapping_projection s).2 _ hO

end Engelking

end I2_3_32

section I2_3_33

open Set Topology

namespace Engelking

/-- Engelking 2.3.33. The identity map `id_ℝ` is an open mapping of `ℝ` into itself. This is the
hypothesis on the factors in the example. -/
theorem isOpenMapping_id_real : IsOpenMapping (id : ℝ → ℝ) :=
  ⟨continuous_id, fun A hA => by rw [Set.image_id]; exact hA⟩

/-- Engelking 2.3.33. The diagonal `f = id_ℝ Δ id_ℝ : ℝ → ℝ²` of the identity maps has range
that is not open in the plane `ℝ² = Fin 2 → ℝ`. -/
theorem not_isOpen_range_diagonalMap_id_real :
    ¬ IsOpen (Set.range (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => ℝ) fun _ => id)) := by
  intro h
  -- Pull the range back along the line `t ↦ (t, 0)`: the preimage is `{0}`, which is not open.
  have hc : Continuous (fun t : ℝ => (![t, 0] : Fin 2 → ℝ)) := by
    refine continuous_pi fun i => ?_
    fin_cases i
    · exact continuous_id
    · exact continuous_const
  have hpre : (fun t : ℝ => (![t, 0] : Fin 2 → ℝ)) ⁻¹'
      Set.range (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => ℝ) fun _ => id) = {0} := by
    ext t
    simp only [mem_preimage, mem_range, mem_singleton_iff]
    constructor
    · rintro ⟨x, hx⟩
      have h0 := congrFun hx 0
      have h1 := congrFun hx 1
      change x = t at h0
      change x = (0 : ℝ) at h1
      linarith
    · rintro rfl
      exact ⟨0, by funext i; fin_cases i <;> rfl⟩
  have hopen := h.preimage hc
  rw [hpre] at hopen
  exact not_isOpen_singleton (0 : ℝ) hopen

/-- Engelking 2.3.33. The diagonal of two open mappings need not be an open mapping: for the
diagonal `id_ℝ Δ id_ℝ : ℝ → ℝ²` of identity maps, the diagonal map is not open. -/
theorem not_isOpenMapping_diagonalMap_id_real :
    ¬ IsOpenMapping (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => ℝ) fun _ => id) := by
  intro h
  apply not_isOpen_range_diagonalMap_id_real
  rw [← Set.image_univ]
  exact h.2 univ isOpen_univ

/-- Engelking 2.3.33. The restriction of the diagonal `id_ℝ Δ id_ℝ` to `ℝ`, viewed as a map onto
its image, is a homeomorphism. -/
theorem diagonalMap_id_real_corestriction_isHomeomorph :
    ∃ h : ℝ ≃ₜ Set.range (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => ℝ) fun _ => id),
      ⇑h = Set.rangeFactorization (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => ℝ) fun _ => id) := by
  have hemb : Topology.IsEmbedding
      (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => ℝ) fun _ => id) := by
    refine Function.LeftInverse.isEmbedding (f := fun p : Fin 2 → ℝ => p 0) ?_ ?_ ?_
    · intro x
      rfl
    · exact continuous_apply 0
    · exact continuous_pi fun _ => continuous_id
  exact ⟨hemb.toHomeomorph, rfl⟩

/-- Engelking 2.3.33. The restriction of the diagonal `id_ℝ Δ id_ℝ` to `ℝ`, viewed as a map onto
its image, is an open mapping in Engelking's sense (continuous and open). -/
theorem diagonalMap_id_real_corestriction_isOpenMapping :
    IsOpenMapping (Set.rangeFactorization
      (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => ℝ) fun _ => id)) := by
  obtain ⟨h, hh⟩ := diagonalMap_id_real_corestriction_isHomeomorph
  rw [← hh]
  exact ⟨h.continuous, h.isOpenMap⟩

/-! Helpers for the last item. `tentI` is a tent map and `zigI` a three-piece zigzag of `I` onto
itself; each piece of either map is a bijection onto `I` with slope `±2` or `±3`. -/

private lemma abs_sub_le_helper {a b k : ℝ} (hk : 0 ≤ k) (h : a = k * b ∨ a = -(k * b)) :
    |a| ≤ k * |b| := by
  rcases h with h | h <;> rw [h] <;> simp [abs_mul, abs_of_nonneg hk]

/-- The tent map: `t ↦ 2t` on `[0, 1/2]` and `t ↦ 2 - 2t` on `[1/2, 1]`. -/
private noncomputable def tentI (t : unitInterval) : unitInterval :=
  ⟨if (t : ℝ) ≤ 1 / 2 then 2 * (t : ℝ) else 2 - 2 * (t : ℝ), by
    have h0 : (0 : ℝ) ≤ t := t.2.1
    have h1 : (t : ℝ) ≤ 1 := t.2.2
    rw [Set.mem_Icc]
    split_ifs <;> constructor <;> linarith⟩

private theorem tentI_of_le (t : unitInterval) (h : (t : ℝ) ≤ 1 / 2) :
    ((tentI t : unitInterval) : ℝ) = 2 * (t : ℝ) := by
  show (if (t : ℝ) ≤ 1 / 2 then 2 * (t : ℝ) else 2 - 2 * (t : ℝ)) = 2 * (t : ℝ)
  simp only [h, ↓reduceIte]

private theorem tentI_of_gt (t : unitInterval) (h : 1 / 2 < (t : ℝ)) :
    ((tentI t : unitInterval) : ℝ) = 2 - 2 * (t : ℝ) := by
  show (if (t : ℝ) ≤ 1 / 2 then 2 * (t : ℝ) else 2 - 2 * (t : ℝ)) = 2 - 2 * (t : ℝ)
  have h' : ¬ (t : ℝ) ≤ 1 / 2 := not_le.mpr h
  simp only [h', ↓reduceIte]

/-- The zigzag: `t ↦ 3t` on `[0, 1/3]`, `t ↦ 2 - 3t` on `[1/3, 2/3]`, `t ↦ 3t - 2` on `[2/3, 1]`. -/
private noncomputable def zigI (t : unitInterval) : unitInterval :=
  ⟨if (t : ℝ) ≤ 1 / 3 then 3 * (t : ℝ) else if (t : ℝ) ≤ 2 / 3 then 2 - 3 * (t : ℝ)
    else 3 * (t : ℝ) - 2, by
    have h0 : (0 : ℝ) ≤ t := t.2.1
    have h1 : (t : ℝ) ≤ 1 := t.2.2
    rw [Set.mem_Icc]
    split_ifs <;> constructor <;> linarith⟩

private theorem zigI_of_le (t : unitInterval) (h : (t : ℝ) ≤ 1 / 3) :
    ((zigI t : unitInterval) : ℝ) = 3 * (t : ℝ) := by
  show (if (t : ℝ) ≤ 1 / 3 then 3 * (t : ℝ) else if (t : ℝ) ≤ 2 / 3 then 2 - 3 * (t : ℝ)
    else 3 * (t : ℝ) - 2) = 3 * (t : ℝ)
  simp only [h, ↓reduceIte]

private theorem zigI_of_mid (t : unitInterval) (h1 : 1 / 3 < (t : ℝ)) (h2 : (t : ℝ) ≤ 2 / 3) :
    ((zigI t : unitInterval) : ℝ) = 2 - 3 * (t : ℝ) := by
  show (if (t : ℝ) ≤ 1 / 3 then 3 * (t : ℝ) else if (t : ℝ) ≤ 2 / 3 then 2 - 3 * (t : ℝ)
    else 3 * (t : ℝ) - 2) = 2 - 3 * (t : ℝ)
  have h1' : ¬ (t : ℝ) ≤ 1 / 3 := not_le.mpr h1
  simp only [h1', h2, ↓reduceIte]

private theorem zigI_of_gt (t : unitInterval) (h : 2 / 3 < (t : ℝ)) :
    ((zigI t : unitInterval) : ℝ) = 3 * (t : ℝ) - 2 := by
  show (if (t : ℝ) ≤ 1 / 3 then 3 * (t : ℝ) else if (t : ℝ) ≤ 2 / 3 then 2 - 3 * (t : ℝ)
    else 3 * (t : ℝ) - 2) = 3 * (t : ℝ) - 2
  have h1' : ¬ (t : ℝ) ≤ 1 / 3 := by
    have : (1 : ℝ) / 3 < 2 / 3 := by norm_num
    intro hc; linarith
  have h2' : ¬ (t : ℝ) ≤ 2 / 3 := not_le.mpr h
  simp only [h1', h2', ↓reduceIte]

private theorem continuous_tentI : Continuous tentI := by
  unfold tentI
  refine Continuous.subtype_mk ?_ _
  exact Continuous.if_le (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
    (fun t (ht : (t : ℝ) = 1 / 2) => by
      show 2 * (t : ℝ) = 2 - 2 * (t : ℝ)
      linarith)

private theorem continuous_zigI : Continuous zigI := by
  unfold zigI
  refine Continuous.subtype_mk ?_ _
  refine Continuous.if_le (by fun_prop) ?_ (by fun_prop) (by fun_prop)
    (fun t (ht : (t : ℝ) = 1 / 3) => ?_)
  · refine Continuous.if_le (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
      (fun t (ht : (t : ℝ) = 2 / 3) => ?_)
    show 2 - 3 * (t : ℝ) = 3 * (t : ℝ) - 2
    linarith
  · show 3 * (t : ℝ) = if (t : ℝ) ≤ 2 / 3 then 2 - 3 * (t : ℝ) else 3 * (t : ℝ) - 2
    have h2 : (t : ℝ) ≤ 2 / 3 := by linarith
    simp only [h2, ↓reduceIte]
    linarith

/-- Openness criterion: if preimages of nearby points can be chosen with Lipschitz control, then
the map is open. -/
private theorem isOpenMapping_of_lift (f : unitInterval → unitInterval) (k : ℝ) (hk : 0 < k)
    (hcont : Continuous f)
    (hlift : ∀ x z : unitInterval, ∃ u : unitInterval, f u = z ∧ dist u x ≤ k * dist z (f x)) :
    IsOpenMapping f := by
  refine ⟨hcont, fun A hA => ?_⟩
  rw [Metric.isOpen_iff]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hA x hx
  refine ⟨ε / k, div_pos hε hk, fun z hz => ?_⟩
  obtain ⟨u, hu, hdist⟩ := hlift x z
  have hz' : dist z (f x) < ε / k := Metric.mem_ball.mp hz
  have hlt : k * dist z (f x) < ε := by
    have := mul_lt_mul_of_pos_left hz' hk
    rwa [mul_div_cancel₀ ε hk.ne'] at this
  have hux : u ∈ A := hball (Metric.mem_ball.mpr (lt_of_le_of_lt hdist hlt))
  exact ⟨u, hux, hu⟩

private theorem tentI_lift (x z : unitInterval) :
    ∃ u : unitInterval, tentI u = z ∧ dist u x ≤ (1 / 2) * dist z (tentI x) := by
  have hx0 : (0 : ℝ) ≤ x := x.2.1
  have hx1 : (x : ℝ) ≤ 1 := x.2.2
  have hz0 : (0 : ℝ) ≤ z := z.2.1
  have hz1 : (z : ℝ) ≤ 1 := z.2.2
  rcases le_or_gt (x : ℝ) (1 / 2) with hx | hx
  · have hm : (z : ℝ) / 2 ∈ Set.Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
    refine ⟨⟨(z : ℝ) / 2, hm⟩, Subtype.ext ?_, ?_⟩
    · rw [tentI_of_le ⟨(z : ℝ) / 2, hm⟩ (by show (z : ℝ) / 2 ≤ 1 / 2; linarith)]
      show 2 * ((z : ℝ) / 2) = z
      ring
    · rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq, tentI_of_le x hx]
      refine abs_sub_le_helper (k := 1 / 2) (by norm_num) (Or.inl ?_)
      show (z : ℝ) / 2 - x = 1 / 2 * ((z : ℝ) - 2 * x)
      ring
  · have hm : 1 - (z : ℝ) / 2 ∈ Set.Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
    refine ⟨⟨1 - (z : ℝ) / 2, hm⟩, ?_, ?_⟩
    · apply Subtype.ext
      by_cases hc : 1 - (z : ℝ) / 2 ≤ 1 / 2
      · rw [tentI_of_le ⟨1 - (z : ℝ) / 2, hm⟩ hc]
        show 2 * (1 - (z : ℝ) / 2) = z
        linarith
      · rw [tentI_of_gt ⟨1 - (z : ℝ) / 2, hm⟩ (not_le.mp hc)]
        show 2 - 2 * (1 - (z : ℝ) / 2) = z
        ring
    · rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq, tentI_of_gt x hx]
      refine abs_sub_le_helper (k := 1 / 2) (by norm_num) (Or.inr ?_)
      show 1 - (z : ℝ) / 2 - x = -(1 / 2 * ((z : ℝ) - (2 - 2 * x)))
      ring

private theorem zigI_lift (x z : unitInterval) :
    ∃ u : unitInterval, zigI u = z ∧ dist u x ≤ (1 / 3) * dist z (zigI x) := by
  have hx0 : (0 : ℝ) ≤ x := x.2.1
  have hx1 : (x : ℝ) ≤ 1 := x.2.2
  have hz0 : (0 : ℝ) ≤ z := z.2.1
  have hz1 : (z : ℝ) ≤ 1 := z.2.2
  rcases le_or_gt (x : ℝ) (1 / 3) with hx | hx
  · have hm : (z : ℝ) / 3 ∈ Set.Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
    refine ⟨⟨(z : ℝ) / 3, hm⟩, Subtype.ext ?_, ?_⟩
    · rw [zigI_of_le ⟨(z : ℝ) / 3, hm⟩ (by show (z : ℝ) / 3 ≤ 1 / 3; linarith)]
      show 3 * ((z : ℝ) / 3) = z
      ring
    · rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq, zigI_of_le x hx]
      refine abs_sub_le_helper (k := 1 / 3) (by norm_num) (Or.inl ?_)
      show (z : ℝ) / 3 - x = 1 / 3 * ((z : ℝ) - 3 * x)
      ring
  · rcases le_or_gt (x : ℝ) (2 / 3) with hx2 | hx2
    · have hm : (2 - (z : ℝ)) / 3 ∈ Set.Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
      refine ⟨⟨(2 - (z : ℝ)) / 3, hm⟩, Subtype.ext ?_, ?_⟩
      · by_cases hc : (2 - (z : ℝ)) / 3 ≤ 1 / 3
        · rw [zigI_of_le ⟨(2 - (z : ℝ)) / 3, hm⟩ hc]
          show 3 * ((2 - (z : ℝ)) / 3) = z
          linarith
        · rw [zigI_of_mid ⟨(2 - (z : ℝ)) / 3, hm⟩ (not_le.mp hc)
            (by show (2 - (z : ℝ)) / 3 ≤ 2 / 3; linarith)]
          show 2 - 3 * ((2 - (z : ℝ)) / 3) = z
          ring
      · rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq,
          zigI_of_mid x hx hx2]
        refine abs_sub_le_helper (k := 1 / 3) (by norm_num) (Or.inr ?_)
        show (2 - (z : ℝ)) / 3 - x = -(1 / 3 * ((z : ℝ) - (2 - 3 * x)))
        ring
    · have hm : ((z : ℝ) + 2) / 3 ∈ Set.Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
      refine ⟨⟨((z : ℝ) + 2) / 3, hm⟩, Subtype.ext ?_, ?_⟩
      · by_cases hc : ((z : ℝ) + 2) / 3 ≤ 2 / 3
        · rw [zigI_of_mid ⟨((z : ℝ) + 2) / 3, hm⟩
            (by show 1 / 3 < ((z : ℝ) + 2) / 3; linarith) hc]
          show 2 - 3 * (((z : ℝ) + 2) / 3) = z
          linarith
        · rw [zigI_of_gt ⟨((z : ℝ) + 2) / 3, hm⟩ (not_le.mp hc)]
          show 3 * (((z : ℝ) + 2) / 3) - 2 = z
          ring
      · rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq, zigI_of_gt x hx2]
        refine abs_sub_le_helper (k := 1 / 3) (by norm_num) (Or.inl ?_)
        show ((z : ℝ) + 2) / 3 - x = 1 / 3 * ((z : ℝ) - (3 * x - 2))
        ring

private theorem isOpenMapping_tentI : IsOpenMapping tentI :=
  isOpenMapping_of_lift tentI (1 / 2) (by norm_num) continuous_tentI tentI_lift

private theorem isOpenMapping_zigI : IsOpenMapping zigI :=
  isOpenMapping_of_lift zigI (1 / 3) (by norm_num) continuous_zigI zigI_lift

/-- Engelking 2.3.33. There exist two open mappings `f₁, f₂` of the unit interval `I` into itself
such that the restriction to `I` of their diagonal `f₁ Δ f₂` is not an open mapping onto its
image (in Engelking's sense, so the negation includes failure of continuity). -/
theorem exists_open_mappings_diagonal_corestriction_not_isOpenMapping :
    ∃ f₁ f₂ : unitInterval → unitInterval,
      IsOpenMapping f₁ ∧ IsOpenMapping f₂ ∧
        ¬ IsOpenMapping (Set.rangeFactorization
          (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => unitInterval) ![f₁, f₂])) := by
  -- Take `f₁` the tent map and `f₂` the zigzag. Then `g = f₁ Δ f₂` identifies `1/6` and `5/6`.
  -- The set `U = [0, 1/2)` is open, and near `5/6` the image `g(U)` misses points of `g(I)`,
  -- so `g(U)` is not open in `g(I)`.
  refine ⟨tentI, zigI, isOpenMapping_tentI, isOpenMapping_zigI, ?_⟩
  intro hopen
  have hsame : ∀ a b : unitInterval,
      Set.rangeFactorization (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => unitInterval)
        ![tentI, zigI]) a =
      Set.rangeFactorization (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => unitInterval)
        ![tentI, zigI]) b → tentI a = tentI b ∧ zigI a = zigI b := by
    intro a b hab
    have h2 := congrArg Subtype.val hab
    exact ⟨congrFun h2 0, congrFun h2 1⟩
  set h := Set.rangeFactorization (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => unitInterval)
    ![tentI, zigI]) with hh
  obtain ⟨p16, hp16⟩ : ∃ p : unitInterval, (p : ℝ) = 1 / 6 :=
    ⟨⟨1 / 6, ⟨by norm_num, by norm_num⟩⟩, rfl⟩
  obtain ⟨p56, hp56⟩ : ∃ p : unitInterval, (p : ℝ) = 5 / 6 :=
    ⟨⟨5 / 6, ⟨by norm_num, by norm_num⟩⟩, rfl⟩
  have htent : tentI p16 = tentI p56 := by
    apply Subtype.ext
    rw [tentI_of_le p16 (by rw [hp16]; norm_num), tentI_of_gt p56 (by rw [hp56]; norm_num),
      hp16, hp56]
    norm_num
  have hzig : zigI p16 = zigI p56 := by
    apply Subtype.ext
    rw [zigI_of_le p16 (by rw [hp16]; norm_num), zigI_of_gt p56 (by rw [hp56]; norm_num),
      hp16, hp56]
    norm_num
  have hval : h p16 = h p56 := by
    apply Subtype.ext
    funext i
    fin_cases i
    · exact htent
    · exact hzig
  have hU : IsOpen {t : unitInterval | (t : ℝ) < 1 / 2} :=
    isOpen_lt continuous_subtypeVal continuous_const
  have hS : IsOpen (h ⁻¹' (h '' {t : unitInterval | (t : ℝ) < 1 / 2})) :=
    (hopen.2 _ hU).preimage hopen.1
  have hmem : p56 ∈ h ⁻¹' (h '' {t : unitInterval | (t : ℝ) < 1 / 2}) := by
    refine ⟨p16, ?_, hval⟩
    show (p16 : ℝ) < 1 / 2
    rw [hp16]
    norm_num
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hS p56 hmem
  set η : ℝ := min (ε / 2) (1 / 12) with hη_def
  have hη : 0 < η := lt_min (half_pos hε) (by norm_num)
  have hηε : η ≤ ε / 2 := min_le_left _ _
  have hη12 : η ≤ 1 / 12 := min_le_right _ _
  obtain ⟨p, hp⟩ : ∃ p : unitInterval, (p : ℝ) = 5 / 6 + η :=
    ⟨⟨5 / 6 + η, ⟨by linarith, by linarith⟩⟩, rfl⟩
  have hpball : p ∈ Metric.ball p56 ε := by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hp, hp56]
    rw [show 5 / 6 + η - 5 / 6 = η by ring, abs_of_pos hη]
    linarith
  obtain ⟨u, hu, hup⟩ := hball hpball
  have hu' : (u : ℝ) < 1 / 2 := hu
  obtain ⟨hte, hze⟩ := hsame u p hup
  have hte' : (tentI u : ℝ) = (tentI p : ℝ) := congrArg Subtype.val hte
  have hze' : (zigI u : ℝ) = (zigI p : ℝ) := congrArg Subtype.val hze
  have e1 : ((tentI u : unitInterval) : ℝ) = 2 * (u : ℝ) := tentI_of_le u hu'.le
  have e2 : ((tentI p : unitInterval) : ℝ) = 2 - 2 * (p : ℝ) :=
    tentI_of_gt p (by rw [hp]; linarith)
  have hu_le : (u : ℝ) ≤ 1 / 3 := by
    rw [hp] at e2
    linarith
  have e3 : ((zigI u : unitInterval) : ℝ) = 3 * (u : ℝ) := zigI_of_le u hu_le
  have e4 : ((zigI p : unitInterval) : ℝ) = 3 * (p : ℝ) - 2 :=
    zigI_of_gt p (by rw [hp]; linarith)
  rw [hp] at e2 e4
  linarith

end Engelking

end I2_3_33

section I2_3_8

open Set Topology

namespace Engelking

/-- Engelking 2.3.8. Reindexing a Cartesian product along a bijection `φ` of the index set
`S` onto itself gives a homeomorphic space: `∏_{s∈S} X_s` is homeomorphic to
`∏_{s∈S} X_{φ(s)}`. This is the commutativity of the Cartesian product. -/
theorem nonempty_homeomorph_pi_comp_bijective {S : Type*} (X : S → Type*)
    [∀ s, TopologicalSpace (X s)] (φ : S → S) (hφ : Function.Bijective φ) :
    Nonempty ((∀ s, X s) ≃ₜ (∀ s, X (φ s))) := by
  -- The bijection `φ` gives an equivalence of the index set; reindexing the product along it
  -- is a homeomorphism (Mathlib's `Homeomorph.piCongrLeft`, inverted to point the right way).
  exact ⟨(Homeomorph.piCongrLeft (Equiv.ofBijective φ hφ)).symm⟩

end Engelking

end I2_3_8

section I2_3_9

open Set Topology

namespace Engelking

/-- Engelking 2.3.9. For positive `n < m`, the subspace of Euclidean `m`-space consisting of the
points whose last `m - n` coordinates vanish is homeomorphic to Euclidean `n`-space. -/
theorem nonempty_homeomorph_subtype_lastCoordinatesZero (n m : ℕ) (hn : 0 < n) (hnm : n < m) :
    Nonempty (↥{x : Fin m → ℝ | ∀ i : Fin m, n ≤ (i : ℕ) → x i = 0} ≃ₜ (Fin n → ℝ)) := by
  -- Read off the first `n` coordinates to go from the subspace to `ℝⁿ`, and extend by zeros to
  -- go back. Both maps are coordinatewise, hence continuous. The hypothesis `0 < n` is not needed.
  have _hn0 : 0 < n := hn
  refine ⟨{
    toFun := fun x j => (x : Fin m → ℝ) (Fin.castLE hnm.le j)
    invFun := fun y => ⟨fun i => if h : (i : ℕ) < n then y ⟨i, h⟩ else 0, by
      intro i hi
      have : ¬ (i : ℕ) < n := by omega
      simp [this]⟩
    left_inv := fun x => by
      apply Subtype.ext
      funext i
      by_cases h : (i : ℕ) < n
      · simp [h, Fin.castLE]
      · have := x.2 i (by omega)
        simp only [h, dite_false]
        exact this.symm
    right_inv := fun y => by
      funext j
      simp [Fin.castLE]
    continuous_toFun := by
      refine continuous_pi fun j => ?_
      exact (continuous_apply _).comp continuous_subtypeVal
    continuous_invFun := by
      refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
      split_ifs with h
      · exact continuous_apply _
      · exact continuous_const }⟩

/-- Engelking 2.3.9. For positive `n < m`, Euclidean `n`-space embeds in Euclidean `m`-space.
This follows from the previous statement by composing with the inclusion of that subspace. -/
theorem isEmbeddableIn_euclidean_of_lt (n m : ℕ) (hn : 0 < n) (hnm : n < m) :
    IsEmbeddableIn (Fin n → ℝ) (Fin m → ℝ) := by
  obtain ⟨e⟩ := nonempty_homeomorph_subtype_lastCoordinatesZero n m hn hnm
  exact ⟨fun y => ((e.symm y : _) : Fin m → ℝ), Topology.IsEmbedding.subtypeVal.comp e.symm.isEmbedding⟩

end Engelking

end I2_3_9

section I2_3_D_T0_separation

open Set Topology

namespace Engelking

/-- If `x ∉ F` for a closed set `F` and `y ∈ F`, the separating family already tells the two
points apart: the image of `y` lies in the closure of the image of `F`, while the image of `x`
lies outside it. -/
private lemma exists_ne_of_not_mem_closed
    {X : Type*} [TopologicalSpace X]
    {S : Type*} {Y : S → Type*} [∀ s, TopologicalSpace (Y s)]
    {f : ∀ s, X → Y s} (hsep : FamilySeparatesPointsAndClosedSets f)
    {x y : X} {F : Set X} (hF : IsClosed F) (hx : x ∉ F) (hy : y ∈ F) :
    ∃ s, f s x ≠ f s y := by
  obtain ⟨s, hs⟩ := hsep x F hF hx
  refine ⟨s, fun h => hs ?_⟩
  rw [h]
  exact subset_closure ⟨y, hy, rfl⟩

/--Engelking 2.3.D.T0-separation. If `X` is a `T₀`-space, then every family of continuous
maps that separates points and closed sets also separates points. The proof uses that for two
distinct points some open set contains exactly one of them. -/
theorem familySeparatesPoints_of_t0_of_separatesPointsAndClosedSets
    {X : Type*} [TopologicalSpace X] [T0Space X]
    {S : Type*} {Y : S → Type*} [∀ s, TopologicalSpace (Y s)]
    (f : ∀ s, X → Y s) (hf : ∀ s, Continuous (f s))
    (hsep : FamilySeparatesPointsAndClosedSets f) :
    FamilySeparatesPoints f := by
  -- Continuity of the maps is not needed for this implication.
  have _keep := hf
  intro x y hne
  obtain ⟨U, hU, hxor⟩ := exists_isOpen_xor_mem hne
  by_cases hx : x ∈ U
  · have hy : y ∉ U := fun hy => by simp_all [Xor]
    exact exists_ne_of_not_mem_closed hsep hU.isClosed_compl
      (fun h => h hx) (fun h => hy h)
  · have hy : y ∈ U := by
      by_contra hy
      exact (by simp_all [Xor] : False)
    obtain ⟨s, hs⟩ := exists_ne_of_not_mem_closed hsep hU.isClosed_compl
      (fun h => h hy) (fun h => hx h)
    exact ⟨s, hs.symm⟩

end Engelking

end I2_3_D_T0_separation

section I2_3_D_cube_embedding

open Set Topology

namespace Engelking

/-- Engelking 2.3.D.cube-embedding. For `n ≤ m`, the unit `n`-cube `I^n` is embeddable in the
unit `m`-cube `I^m`. -/
theorem isEmbeddableIn_unitCube_of_le (n m : ℕ) (h : n ≤ m) :
    IsEmbeddableIn (Fin n → unitInterval) (Fin m → unitInterval) := by
  -- Pad a point of `I^n` with zeros to get a point of `I^m`. Restricting to the first `n`
  -- coordinates is a continuous left inverse, so the padding map is an embedding.
  refine ⟨fun x i => if hi : (i : ℕ) < n then x ⟨i, hi⟩ else 0, ?_⟩
  refine Function.LeftInverse.isEmbedding
    (f := fun z : Fin m → unitInterval => fun j => z (Fin.castLE h j)) ?_ ?_ ?_
  · intro x
    funext j
    simp [Fin.castLE]
  · refine continuous_pi fun j => ?_
    exact continuous_apply _
  · refine continuous_pi fun i => ?_
    split_ifs with hi
    · exact continuous_apply _
    · exact continuous_const

end Engelking

end I2_3_D_cube_embedding

section I2_3_D_diagonal_mapping_images

open Set Topology

namespace Engelking

universe u v w

/-- Engelking 2.3.D.diagonal-mapping-images. For the diagonal `f = △_{s∈S} f_s` of a family of
maps, the image of a set `A` lies in the product of the images `f_s(A)`. -/
theorem image_diagonalMap_subset_pi_image {X : Type u} {S : Type v} {Y : S → Type w}
    (f : ∀ s, X → Y s) (A : Set X) :
    diagonalMap f '' A ⊆ Set.pi Set.univ (fun s => f s '' A) := by
  -- A point `f(x)` has coordinate `f s x = f s x` with `x ∈ A` in each factor.
  rintro _ ⟨x, hx, rfl⟩ s _
  exact ⟨x, hx, rfl⟩

/-- Engelking 2.3.D.diagonal-mapping-images. For the diagonal `f = △_{s∈S} f_s` of a family of
maps, the preimage of a product `∏_{s∈S} B_s` is the intersection of the preimages `f_s⁻¹(B_s)`. -/
theorem preimage_diagonalMap_pi {X : Type u} {S : Type v} {Y : S → Type w}
    (f : ∀ s, X → Y s) (B : ∀ s, Set (Y s)) :
    diagonalMap f ⁻¹' Set.pi Set.univ B = ⋂ s, f s ⁻¹' B s := by
  -- Membership of `f x` in the product is coordinatewise membership of `f s x`.
  ext x
  simp [diagonalMap, Set.mem_iInter]

end Engelking

end I2_3_D_diagonal_mapping_images

section I2_3_D_power_independence

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.3.D.power-independence. For sets `S` and `T` of the same cardinality, the
Cartesian powers `X^S` and `X^T` of a space `X` are homeomorphic. So the power depends only on
the cardinality of the index set, not on the set itself. -/
theorem homeomorphic_pi_of_mk_eq {X : Type u} [TopologicalSpace X] {S T : Type v}
    (h : Cardinal.mk S = Cardinal.mk T) : Homeomorphic (S → X) (T → X) := by
  -- A bijection between the index sets permutes coordinates, which is a homeomorphism.
  obtain ⟨e⟩ := Cardinal.eq.1 h
  exact homeomorphic_iff_nonempty.2 ⟨Homeomorph.piCongrLeft (Y := fun _ : T => X) e⟩

/-- Engelking 2.3.D.power-independence. For a set `S`, the Cartesian power `X^S` of a space `X`
is homeomorphic to the power `X^m` where `m` is the cardinality of `S`, so `X^S` depends on `S`
only through `m`. -/
theorem homeomorphic_pi_power_mk {X : Type u} [TopologicalSpace X] {S : Type u} :
    Homeomorphic (S → X) (Power X (Cardinal.mk S)) := by
  -- Use the glossary bridge `power_homeomorph`: `Power X (mk S)` is `(mk S).out → X`, and the
  -- index sets `S` and `(mk S).out` have the same cardinality.
  obtain ⟨e⟩ := power_homeomorph (X := X) (S := S) (m := Cardinal.mk S) rfl
  exact homeomorphic_iff_nonempty.2 ⟨e.symm⟩

end Engelking

end I2_3_D_power_independence

section I2_3_D_product_mapping_images

open Set Topology

namespace Engelking

/-- Engelking 2.3.D.product-mapping-images. The image of a Cartesian product of sets under the
product of mappings `productMap f` is the Cartesian product of the images of the factor sets. -/
theorem image_productMap_pi {S : Type*} {X Y : S → Type*} (f : ∀ s, X s → Y s)
    (A : ∀ s, Set (X s)) :
    productMap f '' Set.pi univ A = Set.pi univ (fun s => f s '' A s) := by
  ext y
  constructor
  · -- A point `{f_s(x_s)}` with each `x_s ∈ A_s` has coordinate `f_s(x_s) ∈ f_s(A_s)`.
    rintro ⟨x, hx, rfl⟩ s _
    exact ⟨x s, hx s (mem_univ s), rfl⟩
  · -- Conversely, pick a preimage coordinate for each factor (choice over `S`).
    intro hy
    choose x hxA hxy using fun s => hy s (mem_univ s)
    exact ⟨x, fun s _ => hxA s, funext hxy⟩

/-- Engelking 2.3.D.product-mapping-images. The inverse image of a Cartesian product of sets under
the product of mappings `productMap f` is the Cartesian product of the inverse images of the
factor sets. -/
theorem preimage_productMap_pi {S : Type*} {X Y : S → Type*} (f : ∀ s, X s → Y s)
    (B : ∀ s, Set (Y s)) :
    productMap f ⁻¹' Set.pi univ B = Set.pi univ (fun s => f s ⁻¹' B s) := by
  ext x
  simp only [mem_preimage, mem_univ_pi, productMap]

end Engelking

end I2_3_D_product_mapping_images

section I2_3_D_subbase

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 2.3.D.subbase: the family of all Cartesian-product cylinders
`∏_{s∈S} W_s` in `∏_{s∈S} X_s`, where each `W_s` is open in `X_s` and `W_s ≠ X_s` for at most
one index `s`. The book requires exactly one such index; the at-most-one reading is used here so
that the family is also correct when `S` is empty (the family is then `{univ}`). -/
def cylinderFamily {S : Type u} (X : S → Type u) [∀ s, TopologicalSpace (X s)] :
    Set (Set (∀ s, X s)) :=
  {V | ∃ W : ∀ s, Set (X s), (∀ s, IsOpen (W s)) ∧ {s | W s ≠ univ}.Subsingleton ∧
    V = Set.pi univ W}

/-- A cylinder set is open in the product: it is a preimage of an open set under one projection,
or the whole space. -/
private theorem isOpen_of_mem_cylinderFamily {S : Type u} (X : S → Type u)
    [∀ s, TopologicalSpace (X s)] {V : Set (∀ s, X s)} (hV : V ∈ cylinderFamily X) :
    IsOpen V := by
  obtain ⟨W, hW, hsub, rfl⟩ := hV
  by_cases h : ∃ s0, W s0 ≠ univ
  · obtain ⟨s0, h0⟩ := h
    have key : ∀ s, s ≠ s0 → W s = univ := fun s hs => by
      by_contra h'
      exact hs (hsub h' h0)
    have heq : Set.pi univ W = (fun x : ∀ s, X s => x s0) ⁻¹' W s0 := by
      ext x
      simp only [Set.mem_pi, Set.mem_univ, true_implies, Set.mem_preimage]
      constructor
      · intro hx
        exact hx s0
      · intro hx s
        by_cases hs : s = s0
        · subst hs
          exact hx
        · rw [key s hs]
          exact Set.mem_univ _
    rw [heq]
    exact (hW s0).preimage (continuous_apply s0)
  · have h' : ∀ s, W s = univ := fun s => Classical.byContradiction fun hne => h ⟨s, hne⟩
    have : Set.pi univ W = univ := by
      ext x
      simp [Set.mem_pi, h']
    rw [this]
    exact isOpen_univ

/-- For an open `V ⊆ X_s`, the projection preimage `{x | x_s ∈ V}` is a cylinder set. -/
private theorem preimage_eval_mem_cylinderFamily {S : Type u} (X : S → Type u)
    [∀ s, TopologicalSpace (X s)] (s : S) {V : Set (X s)} (hV : IsOpen V) :
    (fun x : ∀ t, X t => x s) ⁻¹' V ∈ cylinderFamily X := by
  classical
  refine ⟨Function.update (fun t => (univ : Set (X t))) s V, ?_, ?_, ?_⟩
  · intro t
    by_cases ht : t = s
    · subst ht
      simpa using hV
    · simp [Function.update_of_ne ht]
  · intro a ha b hb
    simp only [Set.mem_ofPred_eq] at ha hb
    have ha' : a = s := by
      by_contra h
      exact ha (by simp [Function.update_of_ne h])
    have hb' : b = s := by
      by_contra h
      exact hb (by simp [Function.update_of_ne h])
    rw [ha', hb']
  · ext x
    simp only [Set.mem_preimage, Set.mem_pi, Set.mem_univ, true_implies]
    constructor
    · intro hx t
      by_cases ht : t = s
      · subst ht
        simpa using hx
      · simp [Function.update_of_ne ht]
    · intro hx
      simpa using hx s

/-- Engelking 2.3.D.subbase: the cylinder sets `∏_{s∈S} W_s` (each `W_s` open, and `W_s` the whole
factor for all but at most one index) form a subbase for the Tychonoff topology on the Cartesian
product `∏_{s∈S} X_s`, in Engelking's sense of `IsSubbase`. -/
theorem isSubbase_cylinderFamily {S : Type u} (X : S → Type u)
    [∀ s, TopologicalSpace (X s)] :
    IsSubbase (cylinderFamily X) := by
  rw [isSubbase_iff]
  refine ⟨fun V hV => isOpen_of_mem_cylinderFamily X hV, ?_, ?_⟩
  · refine le_antisymm ?_ ?_
    · have hc : Continuous[inferInstance, TopologicalSpace.generateFrom (cylinderFamily X)]
          (id : (∀ s, X s) → (∀ s, X s)) :=
        continuous_generateFrom_iff.2 fun V hV => isOpen_of_mem_cylinderFamily X hV
      exact continuous_id_iff_le.1 hc
    · show TopologicalSpace.generateFrom (cylinderFamily X) ≤
        ⨅ s, TopologicalSpace.induced (fun x : ∀ t, X t => x s) inferInstance
      refine le_iInf fun s => continuous_iff_le_induced.1 ?_
      exact continuous_def.2 fun V hV =>
        TopologicalSpace.isOpen_generateFrom_of_mem (preimage_eval_mem_cylinderFamily X s hV)
  · refine Set.eq_univ_of_forall fun x => ?_
    refine ⟨Set.univ, ?_, Set.mem_univ x⟩
    refine ⟨fun _ => Set.univ, fun _ => isOpen_univ, ?_, ?_⟩
    · intro a ha
      simp at ha
    · simp

end Engelking

end I2_3_D_subbase

section I2_3_E

open Set Topology

namespace Engelking

universe u

open scoped Classical

section Helpers

variable {S : Type u}

/-- Basic cylinder determined by a finite set of coordinates and their prescribed values. -/
private def cylSet_I2_3_E (p : Finset S × (S → ℕ)) : Set (S → ℕ) := {x | ∀ s ∈ p.1, x s = p.2 s}

private lemma isOpen_cylSet (p : Finset S × (S → ℕ)) : IsOpen (cylSet_I2_3_E p) := by
  have h : cylSet_I2_3_E p = ⋂ s ∈ p.1, (fun x : S → ℕ => x s) ⁻¹' {p.2 s} := by
    ext x
    simp [cylSet_I2_3_E]
  rw [h]
  exact isOpen_biInter_finset fun s _ => (isOpen_discrete _).preimage (continuous_apply s)

private lemma exists_cylSet_subset {W : Set (S → ℕ)} (hW : IsOpen W) {x : S → ℕ} (hx : x ∈ W) :
    ∃ p : Finset S × (S → ℕ), x ∈ cylSet_I2_3_E p ∧ cylSet_I2_3_E p ⊆ W := by
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hW x hx
  refine ⟨(I, x), fun s _ => rfl, fun y hy => hsub ?_⟩
  intro i hi
  have hi' : i ∈ I := hi
  have hyi : y i = x i := hy i hi'
  rw [hyi]
  exact (hu i hi').2

/-- Zorn: a maximal family of pairwise `E`-related elements of `T`. -/
private lemma exists_maximal_family_I2_3_E {α : Type u} (T : Set α) (E : α → α → Prop)
    (hE : ∀ p q, E p q → E q p) :
    ∃ M ⊆ T, (∀ p ∈ M, ∀ q ∈ M, p ≠ q → E p q) ∧ ∀ p ∈ T, p ∉ M → ∃ q ∈ M, ¬ E p q := by
  obtain ⟨m, _, hmS, hmax⟩ := zorn_subset_nonempty
    {M : Set α | M ⊆ T ∧ ∀ p ∈ M, ∀ q ∈ M, p ≠ q → E p q}
    (fun c hcS hc _ => by
      refine ⟨⋃₀ c, ?_, fun A hA => Set.subset_sUnion_of_mem hA⟩
      refine ⟨Set.sUnion_subset fun A hA => (hcS hA).1, ?_⟩
      intro p hp q hq hpq
      obtain ⟨A, hA, hpA⟩ := hp
      obtain ⟨B, hB, hqB⟩ := hq
      rcases hc.total hA hB with h | h
      · exact (hcS hB).2 p (h hpA) q hqB hpq
      · exact (hcS hA).2 p hpA q (h hqB) hpq)
    ∅ ⟨Set.empty_subset _, by simp⟩
  refine ⟨m, hmS.1, hmS.2, ?_⟩
  intro p hpT hpm
  by_contra hcon
  push Not at hcon
  have hins : insert p m ∈ {M : Set α | M ⊆ T ∧ ∀ p ∈ M, ∀ q ∈ M, p ≠ q → E p q} := by
    refine ⟨Set.insert_subset_iff.2 ⟨hpT, hmS.1⟩, ?_⟩
    intro x hx y hy hxy
    rcases Set.mem_insert_iff.1 hx with hx | hx <;> rcases Set.mem_insert_iff.1 hy with hy | hy
    · exact absurd (hx.trans hy.symm) hxy
    · rw [hx]; exact hcon y hy
    · rw [hy]; exact hE _ _ (hcon x hx)
    · exact hmS.2 x hx y hy hxy
  have := hmax hins (Set.subset_insert p m)
  exact hpm (this (Set.mem_insert p m))

/-- Erase the coordinate `s` from the domain of a cylinder. -/
private noncomputable def eraseCyl_I2_3_E (s : S) (p : Finset S × (S → ℕ)) : Finset S × (S → ℕ) := (p.1.erase s, p.2)

/-- Delta-system style core: a large subfamily of cylinders with equal domain sizes has a common
root `R` on which all members take the same values, and distinct members meet exactly in `R`. -/
private lemma delta_core_I2_3_E : ∀ n : ℕ, ∀ 𝓕 : Set (Finset S × (S → ℕ)), (∀ p ∈ 𝓕, p.1.card = n) →
    ¬ 𝓕.Countable → ∃ R : Finset S, ∃ r : S → ℕ, ∃ 𝓖 ⊆ 𝓕, ¬ 𝓖.Countable ∧
      (∀ p ∈ 𝓖, R ⊆ p.1 ∧ ∀ t ∈ R, p.2 t = r t) ∧
      (∀ p ∈ 𝓖, ∀ q ∈ 𝓖, p ≠ q → p.1 ∩ q.1 = R) := by
  intro n
  induction n with
  | zero =>
    intro 𝓕 hcard hunc
    have h0 : ∀ p ∈ 𝓕, p.1 = ∅ := fun p hp => Finset.card_eq_zero.1 (hcard p hp)
    refine ⟨∅, fun _ => 0, 𝓕, subset_rfl, hunc, fun p hp => by simp [h0 p hp],
      fun p hp q hq _ => by simp [h0 p hp, h0 q hq]⟩
  | succ n ih =>
    intro 𝓕 hcard hunc
    by_cases hA : ∃ s j, ¬ {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j}.Countable
    · obtain ⟨s, j, hsj⟩ := hA
      have hginj : Set.InjOn (eraseCyl_I2_3_E s) {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j} := by
        rintro p ⟨_, hp1, hp2⟩ q ⟨_, hq1, hq2⟩ hpq
        have h1 : p.1.erase s = q.1.erase s := by
          have := congrArg Prod.fst hpq
          simpa [eraseCyl_I2_3_E] using this
        have h2 : p.2 = q.2 := by
          have := congrArg Prod.snd hpq
          simpa [eraseCyl_I2_3_E] using this
        have h3 : p.1 = q.1 := by
          calc p.1 = insert s (p.1.erase s) := (Finset.insert_erase hp1).symm
            _ = insert s (q.1.erase s) := by rw [h1]
            _ = q.1 := Finset.insert_erase hq1
        exact Prod.ext h3 h2
      have hGu : ¬ (eraseCyl_I2_3_E s '' {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j}).Countable :=
        fun h => hsj (Set.countable_of_injective_of_countable_image hginj h)
      have hcard' : ∀ p' ∈ eraseCyl_I2_3_E s '' {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j}, p'.1.card = n := by
        rintro _ ⟨p, ⟨hp𝓕, hp1, _⟩, rfl⟩
        simp only [eraseCyl_I2_3_E]
        rw [Finset.card_erase_of_mem hp1, hcard p hp𝓕]
        simp
      obtain ⟨R', r', 𝓖', h𝓖'sub, hu', hval', hint'⟩ := ih _ hcard' hGu
      refine ⟨insert s R', Function.update r' s j,
        {p | p ∈ {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j} ∧ eraseCyl_I2_3_E s p ∈ 𝓖'},
        fun p hp => hp.1.1, ?_, ?_, ?_⟩
      · intro hc
        apply hu'
        have hsub : 𝓖' ⊆ eraseCyl_I2_3_E s '' {p | p ∈ {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j} ∧ eraseCyl_I2_3_E s p ∈ 𝓖'} := by
          intro x hx
          obtain ⟨p, hpF, rfl⟩ := h𝓖'sub hx
          exact ⟨p, ⟨hpF, hx⟩, rfl⟩
        exact Set.Countable.mono hsub (hc.image _)
      · intro p hp
        obtain ⟨hpF, hgp⟩ := hp
        obtain ⟨_, hp1, hp2⟩ := hpF
        obtain ⟨hR, hv⟩ := hval' _ hgp
        refine ⟨Finset.insert_subset_iff.2 ⟨hp1, fun t ht => Finset.mem_of_mem_erase (hR ht)⟩, ?_⟩
        intro t ht
        rcases Finset.mem_insert.1 ht with rfl | ht'
        · rw [Function.update_self]; exact hp2
        · have hts : t ≠ s := Finset.ne_of_mem_erase (hR ht')
          rw [Function.update_of_ne hts]
          exact hv t ht'
      · intro p hp q hq hpq
        obtain ⟨hpF, hgp⟩ := hp
        obtain ⟨hqF, hgq⟩ := hq
        obtain ⟨hp𝓕, hp1, hp2⟩ := hpF
        obtain ⟨hq𝓕, hq1, hq2⟩ := hqF
        have hne : eraseCyl_I2_3_E s p ≠ eraseCyl_I2_3_E s q := fun h =>
          hpq (hginj ⟨hp𝓕, hp1, hp2⟩ ⟨hq𝓕, hq1, hq2⟩ h)
        have hI := hint' _ hgp _ hgq hne
        ext t
        simp only [Finset.mem_inter, Finset.mem_insert]
        constructor
        · rintro ⟨h1, h2⟩
          by_cases hts : t = s
          · exact Or.inl hts
          · right
            have hmem : t ∈ (eraseCyl_I2_3_E s p).1 ∩ (eraseCyl_I2_3_E s q).1 := by
              simp only [eraseCyl_I2_3_E, Finset.mem_inter, Finset.mem_erase]
              exact ⟨⟨hts, h1⟩, ⟨hts, h2⟩⟩
            rw [hI] at hmem
            exact hmem
        · rintro (rfl | ht)
          · exact ⟨hp1, hq1⟩
          · exact ⟨Finset.mem_of_mem_erase ((hval' _ hgp).1 ht),
              Finset.mem_of_mem_erase ((hval' _ hgq).1 ht)⟩
    · push Not at hA
      have hfib : ∀ s, {p ∈ 𝓕 | s ∈ p.1}.Countable := by
        intro s
        refine Set.Countable.mono ?_ (Set.countable_iUnion fun j => hA s j)
        intro p hp
        exact Set.mem_iUnion.2 ⟨p.2 s, hp.1, hp.2, rfl⟩
      obtain ⟨M, hMT, hMpair, hMmax⟩ := exists_maximal_family_I2_3_E 𝓕
        (fun p q : Finset S × (S → ℕ) => p.1 ∩ q.1 = ∅)
        (fun p q (h : p.1 ∩ q.1 = ∅) => show q.1 ∩ p.1 = ∅ by rw [Finset.inter_comm]; exact h)
      have hMu : ¬ M.Countable := by
        intro hMc
        apply hunc
        have hP : (⋃ q ∈ M, (q.1 : Set S)).Countable :=
          hMc.biUnion fun q _ => q.1.finite_toSet.countable
        refine Set.Countable.mono ?_ (hP.biUnion fun s _ => hfib s)
        intro p hp
        by_cases hpM : p ∈ M
        · obtain ⟨s, hs1⟩ := Finset.card_pos.1 (by rw [hcard p hp]; exact Nat.succ_pos n)
          exact Set.mem_iUnion₂.2 ⟨s, Set.mem_iUnion₂.2 ⟨p, hpM, hs1⟩, hp, hs1⟩
        · obtain ⟨q, hqM, hne⟩ := hMmax p hp hpM
          obtain ⟨s, hs⟩ := Finset.ne_empty_iff_nonempty.1 hne
          obtain ⟨hs1, hs2⟩ := Finset.mem_inter.1 hs
          exact Set.mem_iUnion₂.2 ⟨s, Set.mem_iUnion₂.2 ⟨q, hqM, hs2⟩, hp, hs1⟩
      exact ⟨∅, fun _ => 0, M, hMT, hMu, fun p _ => by simp,
        fun p hp q hq hpq => hMpair p hp q hq hpq⟩

/-- Countable chain condition for disjoint cylinders in a product of countable discrete spaces. -/
private lemma countable_of_disjoint_cyl_I2_3_E (𝓕 : Set (Finset S × (S → ℕ)))
    (h : ∀ p ∈ 𝓕, ∀ q ∈ 𝓕, p ≠ q → Disjoint (cylSet_I2_3_E p) (cylSet_I2_3_E q)) : 𝓕.Countable := by
  by_contra hunc
  have hex : ∃ n : ℕ, ¬ {p ∈ 𝓕 | p.1.card = n}.Countable := by
    by_contra hall
    push Not at hall
    apply hunc
    refine Set.Countable.mono ?_ (Set.countable_iUnion fun n => hall n)
    intro p hp
    exact Set.mem_iUnion.2 ⟨p.1.card, hp, rfl⟩
  obtain ⟨n, hn⟩ := hex
  obtain ⟨R, r, 𝓖, h𝓖sub, hu, hval, hint⟩ :=
    delta_core_I2_3_E n {p ∈ 𝓕 | p.1.card = n} (fun p hp => hp.2) hn
  have hnt : ¬ 𝓖.Subsingleton := fun hs => hu hs.countable
  obtain ⟨p, hp, q, hq, hpq⟩ := Set.not_subsingleton_iff.1 hnt
  have hpF := (h𝓖sub hp).1
  have hqF := (h𝓖sub hq).1
  have hIpq := hint p hp q hq hpq
  have hxp : (fun s => if s ∈ p.1 then p.2 s else q.2 s) ∈ cylSet_I2_3_E p := by
    intro s hs
    simp [hs]
  have hxq : (fun s => if s ∈ p.1 then p.2 s else q.2 s) ∈ cylSet_I2_3_E q := by
    intro s hs
    by_cases h1 : s ∈ p.1
    · have hsR : s ∈ R := by
        rw [← hIpq]
        exact Finset.mem_inter.2 ⟨h1, hs⟩
      simp only [h1, ↓reduceIte]
      exact (((hval p hp).2 s hsR).trans ((hval q hq).2 s hsR).symm)
    · simp only [h1, ↓reduceIte]
  exact Set.disjoint_left.1 (h p hpF q hqF hpq) hxp hxq

/-- Saturation: for an open set `O`, a countable set `C` of coordinates such that any `y` agreeing
with a point `x ∈ O` on `C` lies in the closure of `O`. -/
private lemma exists_countable_saturate {O : Set (S → ℕ)} (hO : IsOpen O) :
    ∃ C : Set S, C.Countable ∧ ∀ x y : S → ℕ, (∀ s ∈ C, x s = y s) → x ∈ O → y ∈ closure O := by
  obtain ⟨M, hMT, hMpair, hMmax⟩ := exists_maximal_family_I2_3_E
    {p : Finset S × (S → ℕ) | cylSet_I2_3_E p ⊆ O} (fun p q => Disjoint (cylSet_I2_3_E p) (cylSet_I2_3_E q))
    (fun p q h => h.symm)
  have hMc : M.Countable := countable_of_disjoint_cyl_I2_3_E M (fun p hp q hq hpq => hMpair p hp q hq hpq)
  have hUO : (⋃ q ∈ M, cylSet_I2_3_E q) ⊆ O := Set.iUnion₂_subset fun q hq => hMT hq
  have hA : ∀ x ∈ O, x ∈ closure (⋃ q ∈ M, cylSet_I2_3_E q) := by
    intro x hx
    rw [mem_closure_iff]
    intro o ho hxo
    obtain ⟨p0, hxp0, hp0sub⟩ := exists_cylSet_subset (ho.inter hO) ⟨hxo, hx⟩
    have hT : p0 ∈ {p : Finset S × (S → ℕ) | cylSet_I2_3_E p ⊆ O} := fun z hz => (hp0sub hz).2
    obtain ⟨q, hqM, hnd⟩ : ∃ q ∈ M, ¬ Disjoint (cylSet_I2_3_E p0) (cylSet_I2_3_E q) := by
      by_cases hp0M : p0 ∈ M
      · exact ⟨p0, hp0M, Set.not_disjoint_iff.2 ⟨x, hxp0, hxp0⟩⟩
      · exact hMmax p0 hT hp0M
    obtain ⟨z, hz0, hzq⟩ := Set.not_disjoint_iff.1 hnd
    exact ⟨z, (hp0sub hz0).1, Set.mem_iUnion₂.2 ⟨q, hqM, hzq⟩⟩
  have hB : ∀ x y : S → ℕ, (∀ s ∈ ⋃ q ∈ M, (q.1 : Set S), x s = y s) →
      x ∈ closure (⋃ q ∈ M, cylSet_I2_3_E q) → y ∈ closure (⋃ q ∈ M, cylSet_I2_3_E q) := by
    intro x y hxy hx
    rw [mem_closure_iff] at hx ⊢
    intro o ho hyo
    obtain ⟨p, hyp, hpo⟩ := exists_cylSet_subset ho hyo
    obtain ⟨z, hzx, hzU⟩ := hx (cylSet_I2_3_E (p.1, x)) (isOpen_cylSet _) (fun s _ => rfl)
    obtain ⟨q, hqM, hzq⟩ := Set.mem_iUnion₂.1 hzU
    have hwq : (fun s => if s ∈ p.1 then y s else z s) ∈ cylSet_I2_3_E q := by
      intro s hs
      have hsC : s ∈ ⋃ q ∈ M, (q.1 : Set S) := Set.mem_iUnion₂.2 ⟨q, hqM, hs⟩
      by_cases h1 : s ∈ p.1
      · simp only [h1, ↓reduceIte]
        calc y s = x s := (hxy s hsC).symm
          _ = z s := (hzx s h1).symm
          _ = q.2 s := hzq s hs
      · simp only [h1, ↓reduceIte]
        exact hzq s hs
    have hwp : (fun s => if s ∈ p.1 then y s else z s) ∈ cylSet_I2_3_E p := by
      intro s hs
      simp only [hs, ↓reduceIte]
      exact hyp s hs
    exact ⟨_, hpo hwp, Set.mem_iUnion₂.2 ⟨q, hqM, hwq⟩⟩
  refine ⟨⋃ q ∈ M, (q.1 : Set S), hMc.biUnion fun q _ => q.1.finite_toSet.countable, ?_⟩
  intro x y hxy hxO
  exact closure_mono hUO (hB x y hxy (hA x hxO))

/-- Countable dependence: a continuous real function on `S → ℕ` depends on countably many
coordinates. -/
private lemma exists_countable_dep (f : (S → ℕ) → ℝ) (hf : Continuous f) :
    ∃ C : Set S, C.Countable ∧ ∀ x y : S → ℕ, (∀ s ∈ C, x s = y s) → f x = f y := by
  have hsat : ∀ ab : ℚ × ℚ, ∃ C : Set S, C.Countable ∧ ∀ x y : S → ℕ, (∀ s ∈ C, x s = y s) →
      x ∈ f ⁻¹' Ioo (ab.1 : ℝ) (ab.2 : ℝ) → y ∈ closure (f ⁻¹' Ioo (ab.1 : ℝ) (ab.2 : ℝ)) :=
    fun ab => exists_countable_saturate (isOpen_Ioo.preimage hf)
  choose C hCc hCsat using hsat
  refine ⟨⋃ ab, C ab, Set.countable_iUnion hCc, ?_⟩
  have key : ∀ x y : S → ℕ, (∀ s ∈ ⋃ ab, C ab, x s = y s) → f y < f x → False := by
    intro x y hxy hlt
    obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn hlt
    obtain ⟨b, hb1, _⟩ := exists_rat_btwn (lt_add_one (f x))
    have hyc := hCsat (a, b) x y (fun s hs => hxy s (Set.mem_iUnion.2 ⟨(a, b), hs⟩))
      (show f x ∈ Ioo (a : ℝ) (b : ℝ) from ⟨ha2, hb1⟩)
    have hsub : closure (f ⁻¹' Ioo (a : ℝ) (b : ℝ)) ⊆ f ⁻¹' Icc (a : ℝ) (b : ℝ) :=
      closure_minimal (fun z hz => ⟨hz.1.le, hz.2.le⟩) (isClosed_Icc.preimage hf)
    have h2 : (a : ℝ) ≤ f y := (hsub hyc).1
    linarith
  intro x y hxy
  apply le_antisymm
  · exact le_of_not_gt fun h => key x y hxy h
  · exact le_of_not_gt fun h => key y x (fun s hs => (hxy s hs).symm) h


/-- Points of `S → ℕ` in which every value `j ≠ c` is taken at most once. -/
private def Aset (S : Type u) (c : ℕ) : Set (S → ℕ) :=
  {x | ∀ j, j ≠ c → ∀ s t, x s = j → x t = j → s = t}

private lemma isClosed_Aset (S : Type u) (c : ℕ) : IsClosed (Aset S c) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  have hx' : ∃ j, j ≠ c ∧ ∃ s t, x s = j ∧ x t = j ∧ s ≠ t := by
    have := hx
    simp only [Aset, Set.mem_compl_iff, Set.mem_ofPred_eq, not_forall] at this
    obtain ⟨j, hj, s, t, h1, h2, h3⟩ := this
    exact ⟨j, hj, s, t, h1, h2, h3⟩
  obtain ⟨j, hjc, s, t, hxs, hxt, hst⟩ := hx'
  refine ⟨(fun y : S → ℕ => y s) ⁻¹' {j} ∩ (fun y : S → ℕ => y t) ⁻¹' {j}, ?_, ?_, ?_⟩
  · intro y hy
    obtain ⟨hy1, hy2⟩ := hy
    intro hyA
    exact hst (hyA j hjc s t hy1 hy2)
  · exact ((isOpen_discrete ({j} : Set ℕ)).preimage (continuous_apply s)).inter
      ((isOpen_discrete ({j} : Set ℕ)).preimage (continuous_apply t))
  · exact ⟨hxs, hxt⟩

/-- A point of the form "values `e + 3` on `C`, value `c` elsewhere" lies in `Aset S c`. -/
private lemma mem_Aset_vfun (C : Set S) (e : C → ℕ) (he : Function.Injective e) (c : ℕ) :
    (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else c) ∈ Aset S c := by
  intro j hj s t hs ht
  have hsC : s ∈ C := by
    by_contra h
    simp only [h, ↓reduceDIte] at hs
    exact hj (hs.symm)
  have htC : t ∈ C := by
    by_contra h
    simp only [h, ↓reduceDIte] at ht
    exact hj (ht.symm)
  simp only [hsC, ↓reduceDIte] at hs
  simp only [htC, ↓reduceDIte] at ht
  have h1 : e ⟨s, hsC⟩ = e ⟨t, htC⟩ := by omega
  exact congrArg Subtype.val (he h1)

end Helpers

/-- Engelking 2.3.E.(a) (Stone). The power `ℕ^{ℵ₁}` of the discrete natural numbers, indexed by a
set of cardinality `ℵ₁`, is not a normal space. -/
theorem not_isNormalSpace_power_nat_aleph_one :
    ¬ IsNormalSpace (Power ℕ (Cardinal.aleph 1)) := by
  intro hN
  have hS : ¬ Countable (Cardinal.aleph 1).out := by
    intro hc
    have h := Cardinal.mk_le_aleph0_iff.2 hc
    rw [Cardinal.mk_out] at h
    exact (not_le.2 Cardinal.aleph0_lt_aleph_one) h
  rw [isNormalSpace_iff] at hN
  obtain ⟨_, hN⟩ := hN
  have hdisj : Disjoint (Aset (Cardinal.aleph 1).out 1) (Aset (Cardinal.aleph 1).out 2) := by
    refine Set.disjoint_left.2 fun x h1 h2 => ?_
    have h1' : ∀ j, j ≠ 1 → ∀ s t, x s = j → x t = j → s = t := h1
    have h2' : ∀ j, j ≠ 2 → ∀ s t, x s = j → x t = j → s = t := h2
    have hinj : Function.Injective x := by
      intro s t hst
      by_cases hj : x s = 1
      · exact h2' (x s) (by rw [hj]; norm_num) s t rfl hst.symm
      · exact h1' (x s) hj s t rfl hst.symm
    exact hS (Function.Injective.countable hinj)
  have hA1 := isClosed_Aset (Cardinal.aleph 1).out 1
  have hA2 := isClosed_Aset (Cardinal.aleph 1).out 2
  obtain ⟨f, hf1, hf2, -⟩ := exists_continuous_zero_one_of_isClosed hA1 hA2 hdisj
  obtain ⟨C, hCc, hCdep⟩ := exists_countable_dep (⇑f) f.continuous
  have : Countable C := hCc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  have hv1 := mem_Aset_vfun C e he 1
  have hv2 := mem_Aset_vfun C e he 2
  have e1 : f (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else 1) = 0 := by
    simpa using hf1 hv1
  have e2 : f (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else 2) = 1 := by
    simpa using hf2 hv2
  have hagree : ∀ s ∈ C, (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else (1 : ℕ)) s =
      (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else (2 : ℕ)) s := by
    intro s hs
    simp [hs]
  have hcontra := hCdep _ _ hagree
  rw [e1, e2] at hcontra
  norm_num at hcontra

/-- The argument of part (a) for an arbitrary uncountable index set `S`: `ℕ^S` is not normal. -/
private lemma not_isNormalSpace_nat_pi {S : Type u} (hS : ¬ Countable S) :
    ¬ IsNormalSpace (S → ℕ) := by
  intro hN
  have hdisj : Disjoint (Aset S 1) (Aset S 2) := by
    refine Set.disjoint_left.2 fun x h1 h2 => ?_
    have h1' : ∀ j, j ≠ 1 → ∀ s t, x s = j → x t = j → s = t := h1
    have h2' : ∀ j, j ≠ 2 → ∀ s t, x s = j → x t = j → s = t := h2
    have hinj : Function.Injective x := by
      intro s t hst
      by_cases hj : x s = 1
      · exact h2' (x s) (by rw [hj]; norm_num) s t rfl hst.symm
      · exact h1' (x s) hj s t rfl hst.symm
    exact hS (Function.Injective.countable hinj)
  rw [isNormalSpace_iff] at hN
  obtain ⟨_, hN⟩ := hN
  have hA1 := isClosed_Aset S 1
  have hA2 := isClosed_Aset S 2
  obtain ⟨f, hf1, hf2, -⟩ := exists_continuous_zero_one_of_isClosed hA1 hA2 hdisj
  obtain ⟨C, hCc, hCdep⟩ := exists_countable_dep (⇑f) f.continuous
  have : Countable C := hCc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  have hv1 := mem_Aset_vfun C e he 1
  have hv2 := mem_Aset_vfun C e he 2
  have e1 : f (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else 1) = 0 := by
    simpa using hf1 hv1
  have e2 : f (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else 2) = 1 := by
    simpa using hf2 hv2
  have hagree : ∀ s ∈ C, (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else (1 : ℕ)) s =
      (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else (2 : ℕ)) s := by
    intro s hs
    simp [hs]
  have hcontra := hCdep _ _ hagree
  rw [e1, e2] at hcontra
  norm_num at hcontra

/-- Engelking 2.3.E.(b) (Pospíšil). A Cartesian product indexed by an uncountable set, of spaces
that each have more than one point, is not hereditarily normal. -/
theorem not_isHereditarilyNormal_pi_of_not_countable {S : Type u} (hS : ¬ Countable S)
    {X : S → Type u} [∀ s, TopologicalSpace (X s)] (hX : ∀ s, 1 < Cardinal.mk (X s)) :
    ¬ IsHereditarilyNormal (∀ s, X s) := by
  intro hH
  have hall : ∀ M : Set (∀ s, X s), IsNormalSpace M := isHereditarilyNormal_iff.1 hH
  -- every subspace is T1, so the product is T1, and so is each factor
  have hprod : T1Space (∀ s, X s) := by
    have : T1Space (Set.univ : Set (∀ s, X s)) := (isNormalSpace_iff.1 (hall Set.univ)).1
    exact (Homeomorph.Set.univ (∀ s, X s)).t1Space
  have hne : ∀ s, Nontrivial (X s) := fun s => Cardinal.one_lt_iff_nontrivial.1 (hX s)
  have := hne
  have hT1 : ∀ s, T1Space (X s) := by
    intro s
    have := hprod
    let c : ∀ t, X t := fun t => Classical.arbitrary (X t)
    refine ⟨fun y => ?_⟩
    have hcont : Continuous (fun z : X s => Function.update c s z) :=
      continuous_const.update s continuous_id
    have hpre : (fun z : X s => Function.update c s z) ⁻¹' {Function.update c s y} = {y} := by
      ext z
      simp only [Set.mem_preimage, Set.mem_singleton_iff]
      exact (Function.update_injective c s).eq_iff
    rw [← hpre]
    exact isClosed_singleton.preimage hcont
  have := hT1
  choose a b hab using fun s => exists_pair_ne (X s)
  -- a bijection between the index set and its product with ℕ
  have hS0 : Cardinal.aleph0 ≤ Cardinal.mk S := by
    by_contra h
    push Not at h
    exact hS (Cardinal.mk_le_aleph0_iff.1 h.le)
  have hSe : Nonempty (S ≃ S × ℕ) := by
    rw [← Cardinal.eq, Cardinal.mk_prod]
    simp only [Cardinal.lift_uzero, Cardinal.mk_nat, Cardinal.lift_aleph0]
    exact (Cardinal.mul_eq_left hS0 hS0 Cardinal.aleph0_ne_zero).symm
  obtain ⟨e⟩ := hSe
  -- the encoding: coordinate `s` is `b s` exactly when `p (e s).1 = (e s).2`, and `a s` otherwise
  let Φ : (S → ℕ) → (∀ s, X s) := fun p s => if p (e s).1 = (e s).2 then b s else a s
  have hΦc : Continuous Φ := by
    refine continuous_pi fun s => ?_
    have hg : Continuous (fun n : ℕ => if n = (e s).2 then b s else a s) :=
      continuous_of_discreteTopology
    exact hg.comp (continuous_apply (e s).1)
  have hΦb : ∀ (p : S → ℕ) (i : S) (k : ℕ),
      Φ p (e.symm (i, k)) = b (e.symm (i, k)) ↔ p i = k := by
    intro p i k
    simp only [Φ, Equiv.apply_symm_apply]
    by_cases h : p i = k
    · simp [h]
    · simp [h, hab]
  have hΦU : ∀ (p : S → ℕ) (s : S), Φ p s ≠ a s ↔ Φ p s = b s := by
    intro p s
    simp only [Φ]
    split_ifs
    · simp [(hab s).symm]
    · simp [hab s]
  -- the inverse: read off each coordinate `p i` as the unique `k` with `b` at `e.symm (i, k)`
  let Ψ : (∀ s, X s) → (S → ℕ) := fun y i =>
    if h : ∃ k : ℕ, y (e.symm (i, k)) = b (e.symm (i, k)) then h.choose else 0
  have hΨΦ : ∀ (p : S → ℕ) (i : S), Ψ (Φ p) i = p i := by
    intro p i
    have h : ∃ k : ℕ, Φ p (e.symm (i, k)) = b (e.symm (i, k)) :=
      ⟨p i, (hΦb p i (p i)).2 rfl⟩
    show (if h' : ∃ k : ℕ, Φ p (e.symm (i, k)) = b (e.symm (i, k)) then h'.choose else 0) = p i
    simp only [h, dite_true]
    exact ((hΦb p i _).1 h.choose_spec).symm
  have hΨp : ∀ p : S → ℕ, Ψ (Φ p) = p := fun p => funext (hΨΦ p)
  have hΨc : Continuous (fun y : Set.range Φ => Ψ y.1) := by
    refine continuous_pi fun i => ?_
    refine continuous_discrete_rng.2 fun k => ?_
    have hopen : IsOpen ((fun x : ∀ s, X s => x (e.symm (i, k))) ⁻¹'
        ({a (e.symm (i, k))}ᶜ : Set (X (e.symm (i, k))))) :=
      isOpen_compl_singleton.preimage (continuous_apply _)
    have hset : ((fun y : Set.range Φ => Ψ y.1 i) ⁻¹' {k}) = Subtype.val ⁻¹'
        ((fun x : ∀ s, X s => x (e.symm (i, k))) ⁻¹'
          ({a (e.symm (i, k))}ᶜ : Set (X (e.symm (i, k))))) := by
      ext ⟨y, hy⟩
      obtain ⟨p, rfl⟩ := hy
      show Ψ (Φ p) i = k ↔ Φ p (e.symm (i, k)) ≠ a (e.symm (i, k))
      rw [hΦU p (e.symm (i, k)), hΦb p i k, hΨΦ p i]
    rw [hset]
    exact hopen.preimage continuous_subtypeVal
  let H : (S → ℕ) ≃ₜ Set.range Φ :=
    { toFun := fun p => ⟨Φ p, p, rfl⟩
      invFun := fun y => Ψ y.1
      left_inv := fun p => hΨp p
      right_inv := by
        rintro ⟨y, p, rfl⟩
        apply Subtype.ext
        show Φ (Ψ (Φ p)) = Φ p
        rw [hΨp p]
      continuous_toFun := hΦc.subtype_mk _
      continuous_invFun := hΨc }
  obtain ⟨hT1r, hNr⟩ := isNormalSpace_iff.1 (hall (Set.range Φ))
  have := hT1r
  have := hNr
  exact not_isNormalSpace_nat_pi hS (isNormalSpace_iff.2 ⟨H.symm.t1Space, H.symm.normalSpace⟩)

end Engelking

end I2_3_E

section I2_4_1

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.4.1. A subset of a quotient space is closed exactly when its preimage under the
natural mapping is closed in the original space. -/
theorem isClosed_quotient_iff_isClosed_preimage_mk {X : Type u} [TopologicalSpace X]
    (E : Setoid X) (A : Set (Quotient E)) :
    IsClosed A ↔ IsClosed (Quotient.mk E ⁻¹' A) :=
  -- The natural map is a quotient map, and for quotient maps closedness of a set is
  -- equivalent to closedness of its preimage.
  (isQuotientMap_quotient_mk' (s := E)).isClosed_preimage.symm

end Engelking

end I2_4_1

section I2_4_10

open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.4.10 (closed case). For a quotient mapping `f`, the mapping is closed exactly when
the preimage of the image of every closed set is closed. -/
theorem isClosedMapping_iff_isClosed_preimage_image {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsQuotientMapping f) :
    IsClosedMapping f ↔ ∀ A : Set X, IsClosed A → IsClosed (f ⁻¹' (f '' A)) := by
  rw [isQuotientMapping_iff] at hf
  obtain ⟨hc, hq⟩ := hf
  constructor
  · rintro ⟨-, hcl⟩ A hA
    exact (hcl A hA).preimage hc
  · intro h
    refine ⟨hc, fun A hA => ?_⟩
    exact hq.isClosed_preimage.1 (h A hA)

/-- Engelking 2.4.10 (open case). For a quotient mapping `f`, the mapping is open exactly when
the preimage of the image of every open set is open. -/
theorem isOpenMapping_iff_isOpen_preimage_image {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsQuotientMapping f) :
    IsOpenMapping f ↔ ∀ A : Set X, IsOpen A → IsOpen (f ⁻¹' (f '' A)) := by
  rw [isQuotientMapping_iff] at hf
  obtain ⟨hc, hq⟩ := hf
  constructor
  · rintro ⟨-, hop⟩ A hA
    exact (hop A hA).preimage hc
  · intro h
    refine ⟨hc, fun A hA => ?_⟩
    exact hq.isOpen_preimage.1 (h A hA)

end Engelking

end I2_4_10

section I2_4_11

open Set Topology Filter

namespace Engelking

-- LOCAL DEF: the wrapping map `f : ℝ → S¹`, `f x = (cos 2πx, sin 2πx)`. It is defined in this
-- example only, so it is not in the glossary.
/-- Engelking 2.4.11 (local): the map wrapping the real line around the circle,
`x ↦ (cos 2πx, sin 2πx)`. -/
noncomputable def wrapMap (x : ℝ) : Circle :=
  ⟨![Real.cos (2 * Real.pi * x), Real.sin (2 * Real.pi * x)], by
    simp [unitSphere, Fin.sum_univ_two, Real.cos_sq_add_sin_sq]⟩

-- LOCAL DEF: the restriction `g = f | I` of the wrapping map to the unit interval `I`.
/-- Engelking 2.4.11 (local): the restriction of `wrapMap` to the unit interval `I`. -/
noncomputable def wrapMapI : unitInterval → Circle :=
  wrapMap ∘ Subtype.val

/-! ### Auxiliary facts about `wrapMap` -/

theorem continuous_wrapMap : Continuous wrapMap := by
  unfold wrapMap
  refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
  fin_cases i <;> simp <;> fun_prop

theorem continuous_wrapMapI : Continuous wrapMapI :=
  continuous_wrapMap.comp continuous_subtypeVal

theorem wrapMap_eq_iff_trig (x y : ℝ) :
    wrapMap x = wrapMap y ↔
      Real.cos (2 * Real.pi * x) = Real.cos (2 * Real.pi * y) ∧
      Real.sin (2 * Real.pi * x) = Real.sin (2 * Real.pi * y) := by
  constructor
  · intro h
    have h' := congrArg (fun p : Circle => (p.1 : Fin (1 + 1) → ℝ)) h
    exact ⟨congrFun h' 0, congrFun h' 1⟩
  · rintro ⟨h0, h1⟩
    apply Subtype.ext
    funext i
    fin_cases i
    · exact h0
    · exact h1

/-- Engelking 2.4.11. Two real numbers are identified by `E(f)` exactly when their difference is
an integer. -/
theorem wrapMap_ker_iff (x y : ℝ) :
    (Setoid.ker wrapMap).r x y ↔ ∃ n : ℤ, x - y = n := by
  change wrapMap x = wrapMap y ↔ _
  rw [wrapMap_eq_iff_trig]
  constructor
  · rintro ⟨h0, h1⟩
    -- cos(a - b) = cos a cos b + sin a sin b = 1, so a - b is an integer multiple of 2π
    have hc : Real.cos (2 * Real.pi * x - 2 * Real.pi * y) = 1 := by
      rw [Real.cos_sub, h0, h1]
      have := Real.sin_sq_add_cos_sq (2 * Real.pi * y)
      nlinarith
    obtain ⟨n, hn⟩ := (Real.cos_eq_one_iff _).1 hc
    refine ⟨n, ?_⟩
    have hprod : (2 * Real.pi) * (x - y - n) = 0 := by linear_combination -hn
    rcases mul_eq_zero.1 hprod with h | h
    · exact absurd h (by positivity)
    · linarith
  · rintro ⟨n, hn⟩
    have hxy : 2 * Real.pi * x = 2 * Real.pi * y + n * (2 * Real.pi) := by
      linear_combination (2 * Real.pi) * hn
    constructor
    · rw [hxy, Real.cos_add_int_mul_two_pi]
    · rw [hxy, Real.sin_add_int_mul_two_pi]

theorem wrapMap_eq_of_int (x y : ℝ) (n : ℤ) (h : x - y = n) : wrapMap x = wrapMap y :=
  (wrapMap_ker_iff x y).2 ⟨n, h⟩

theorem wrapMap_surj_of_angle (θ : ℝ) (c : Circle) (h0 : Real.cos θ = c.1 0)
    (h1 : Real.sin θ = c.1 1) : wrapMap (θ / (2 * Real.pi)) = c := by
  have hpi : (2 * Real.pi) ≠ 0 := by positivity
  have hθ : 2 * Real.pi * (θ / (2 * Real.pi)) = θ := by
    field_simp
  apply Subtype.ext
  funext i
  fin_cases i
  · show Real.cos (2 * Real.pi * (θ / (2 * Real.pi))) = c.1 0
    rw [hθ]
    exact h0
  · show Real.sin (2 * Real.pi * (θ / (2 * Real.pi))) = c.1 1
    rw [hθ]
    exact h1

theorem wrapMap_surj (c : Circle) : ∃ t : ℝ, wrapMap t = c := by
  have hc : c.1 0 ^ 2 + c.1 1 ^ 2 = 1 := by
    have h := c.2
    simpa [unitSphere, Fin.sum_univ_two] using h
  have hc0 : -1 ≤ c.1 0 := by nlinarith [sq_nonneg (c.1 1), sq_nonneg (c.1 0 + 1)]
  have hc1 : c.1 0 ≤ 1 := by nlinarith [sq_nonneg (c.1 1), sq_nonneg (c.1 0 - 1)]
  have hcos : Real.cos (Real.arccos (c.1 0)) = c.1 0 := Real.cos_arccos hc0 hc1
  have hsin : Real.sin (Real.arccos (c.1 0)) = |c.1 1| := by
    rw [Real.sin_arccos, show 1 - c.1 0 ^ 2 = c.1 1 ^ 2 by linarith, Real.sqrt_sq_eq_abs]
  rcases le_total 0 (c.1 1) with hpos | hneg
  · exact ⟨_, wrapMap_surj_of_angle _ c hcos (by rw [hsin, abs_of_nonneg hpos])⟩
  · refine ⟨_, wrapMap_surj_of_angle (-Real.arccos (c.1 0)) c ?_ ?_⟩
    · rw [Real.cos_neg, hcos]
    · rw [Real.sin_neg, hsin, abs_of_nonpos hneg]
      ring

theorem wrapMap_surj' : Function.Surjective wrapMap := fun c => wrapMap_surj c

theorem wrapMap_bijOn_Ioc_length_one_aux (x : ℝ) :
    Set.BijOn wrapMap (Ioc x (x + 1)) univ := by
  refine ⟨fun _ _ => mem_univ _, ?_, ?_⟩
  · intro s hs t ht h
    obtain ⟨n, hn⟩ := (wrapMap_ker_iff s t).1 h
    have h1 : (n : ℝ) < 1 := by linarith [hs.1, hs.2, ht.1, ht.2]
    have h2 : (-1 : ℝ) < n := by linarith [hs.1, hs.2, ht.1, ht.2]
    have h1' : n < 1 := by exact_mod_cast h1
    have h2' : -1 < n := by exact_mod_cast h2
    have hn0 : n = 0 := by omega
    subst hn0
    push_cast at hn
    linarith
  · intro c _
    obtain ⟨t0, ht0⟩ := wrapMap_surj c
    refine ⟨t0 + ((⌊x - t0⌋ + 1 : ℤ) : ℝ), ⟨?_, ?_⟩, ?_⟩
    · push_cast
      linarith [Int.lt_floor_add_one (x - t0)]
    · push_cast
      linarith [Int.floor_le (x - t0)]
    · exact (wrapMap_eq_of_int _ _ (⌊x - t0⌋ + 1) (by ring)).trans ht0

/-! ### Quotient and homeomorphism facts -/

theorem kerLift_bijective_of_surj {X Y : Type*} [TopologicalSpace X] (f : X → Y)
    (hs : Function.Surjective f) : Function.Bijective (Setoid.kerLift f) := by
  refine ⟨fun p q => ?_, fun c => ?_⟩
  · refine Quotient.inductionOn₂ p q ?_
    intro a b h
    exact Quotient.sound h
  · obtain ⟨t, ht⟩ := hs c
    exact ⟨Quotient.mk _ t, ht⟩

theorem kerLift_continuous_of {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) : Continuous (Setoid.kerLift f) :=
  hf.quotient_lift (fun _ _ h => h)

theorem homeomorphic_quotient_ker_of_surj {X Y : Type*} [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace Y] [T2Space Y] (f : X → Y) (hf : Continuous f)
    (hs : Function.Surjective f) : Homeomorphic (Quotient (Setoid.ker f)) Y :=
  homeomorphic_iff_nonempty.2 ⟨Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ (kerLift_bijective_of_surj f hs)) (kerLift_continuous_of f hf)⟩

theorem wrapMap_image_Icc : wrapMap '' Icc (0 : ℝ) 1 = univ := by
  refine eq_univ_of_forall fun c => ?_
  obtain ⟨s, hs, hsc⟩ := (wrapMap_bijOn_Ioc_length_one_aux 0).surjOn (mem_univ c)
  exact ⟨s, ⟨hs.1.le, by linarith [hs.2]⟩, hsc⟩

instance compactSpace_quotient_wrapMap : CompactSpace (Quotient (Setoid.ker wrapMap)) := by
  have hset : Quotient.mk (Setoid.ker wrapMap) '' Icc (0 : ℝ) 1 = univ := by
    refine eq_univ_of_forall fun q => ?_
    obtain ⟨x, rfl⟩ := Quotient.mk_surjective q
    have hx : wrapMap x ∈ wrapMap '' Icc (0 : ℝ) 1 := by
      rw [wrapMap_image_Icc]
      exact mem_univ _
    obtain ⟨x', hx', hxx'⟩ := hx
    exact ⟨x', hx', Quotient.sound hxx'⟩
  exact ⟨by rw [← hset]; exact isCompact_Icc.image (continuous_quotient_mk' (s := Setoid.ker wrapMap))⟩

/-- The homeomorphism `ℝ/E(wrapMap) ≃ S¹` induced by `wrapMap`. -/
noncomputable def wrapHomeo : Quotient (Setoid.ker wrapMap) ≃ₜ Circle :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ (kerLift_bijective_of_surj wrapMap wrapMap_surj'))
    (kerLift_continuous_of wrapMap continuous_wrapMap)

/-! ### Statements of 2.4.11 -/

/-- Engelking 2.4.11. For every real `x`, the map `wrapMap` is one-to-one from the half-open
interval `(x, x + 1]` onto the whole circle. -/
theorem wrapMap_bijOn_Ioc_length_one (x : ℝ) :
    Set.BijOn wrapMap (Ioc x (x + 1)) univ :=
  wrapMap_bijOn_Ioc_length_one_aux x

/-- Engelking 2.4.11. The map `wrapMap` is an open mapping. -/
theorem wrapMap_isOpenMapping : IsOpenMapping wrapMap := by
  refine ⟨continuous_wrapMap, fun U hU => ?_⟩
  have hq : IsOpen (Quotient.mk (Setoid.ker wrapMap) '' U) := by
    rw [isOpen_quotient_iff]
    have hpre : Quotient.mk (Setoid.ker wrapMap) ⁻¹' (Quotient.mk (Setoid.ker wrapMap) '' U) =
        ⋃ n : ℤ, (fun x : ℝ => x - (n : ℝ)) ⁻¹' U := by
      ext x
      simp only [mem_preimage, mem_image, mem_iUnion]
      constructor
      · rintro ⟨u, hu, hux⟩
        obtain ⟨n, hn⟩ := (wrapMap_ker_iff u x).1 (Quotient.exact hux)
        exact ⟨-n, by push_cast; convert hu using 1; linarith⟩
      · rintro ⟨n, hn⟩
        exact ⟨x - n, hn, Quotient.sound ((wrapMap_ker_iff (x - n) x).2 ⟨-n, by push_cast; ring⟩)⟩
    rw [hpre]
    exact isOpen_iUnion fun n => hU.preimage (continuous_sub_right _)
  have himg : wrapMap '' U = wrapHomeo '' (Quotient.mk (Setoid.ker wrapMap) '' U) := by
    rw [Set.image_image]
    exact Set.image_congr fun x _ => rfl
  rw [himg]
  exact wrapHomeo.isOpenMap _ hq

/-- Engelking 2.4.11. The map `wrapMap` is a quotient mapping (it is open, hence quotient). -/
theorem wrapMap_isQuotientMapping : IsQuotientMapping wrapMap :=
  have hom : IsOpenMap wrapMap := fun U hU => wrapMap_isOpenMapping.2 U hU
  isQuotientMapping_iff.2 ⟨continuous_wrapMap, IsOpenMap.isQuotientMap hom continuous_wrapMap wrapMap_surj'⟩

/-- Engelking 2.4.11. For `x < y` with `y - x < 1`, the image of the open interval `(x, y)` under
`wrapMap` is an open subset of the circle. -/
theorem wrapMap_image_Ioo_isOpen (x y : ℝ) (hxy : x < y) (hlen : y - x < 1) :
    IsOpen (wrapMap '' Ioo x y) := by
  have _h1 := hxy
  have _h2 := hlen
  exact wrapMap_isOpenMapping.2 _ isOpen_Ioo

/-- Engelking 2.4.11. For `x < y` with `y - x < 1`, the image of the open interval `(x, y)` under
`wrapMap` is connected, so it is an open arc. -/
theorem wrapMap_image_Ioo_isConnected (x y : ℝ) (hxy : x < y) (hlen : y - x < 1) :
    IsConnected (wrapMap '' Ioo x y) := by
  have _h := hlen
  exact (isConnected_Ioo hxy).image _ continuous_wrapMap.continuousOn

/-- Engelking 2.4.11. For `x < y` with `y - x < 1`, the image of the open interval `(x, y)` under
`wrapMap` is a proper subset of the circle, so it is a proper open arc. -/
theorem wrapMap_image_Ioo_ne_univ (x y : ℝ) (hxy : x < y) (hlen : y - x < 1) :
    wrapMap '' Ioo x y ≠ univ := by
  have _h := hxy
  intro h
  have hmem : wrapMap ((x + y) / 2 + 1 / 2) ∈ wrapMap '' Ioo x y := by
    rw [h]
    exact mem_univ _
  obtain ⟨s, ⟨hs1, hs2⟩, hs⟩ := hmem
  obtain ⟨n, hn⟩ := (wrapMap_ker_iff s ((x + y) / 2 + 1 / 2)).1 hs
  have h1 : (n : ℝ) < 0 := by linarith
  have h2 : (-1 : ℝ) < n := by linarith
  have h1' : n < 0 := by exact_mod_cast h1
  have h2' : -1 < n := by exact_mod_cast h2
  omega

/-- Engelking 2.4.11. The map `wrapMap` is not a closed mapping. -/
theorem wrapMap_not_isClosedMapping : ¬ IsClosedMapping wrapMap := by
  intro h
  -- A = {x | x² - 1/2 ∈ ℤ} is closed; it contains √(n² + 1/2), whose images accumulate at
  -- wrapMap 0, but wrapMap 0 is not in the image since no point of A is an integer.
  set A : Set ℝ := (fun x : ℝ => x ^ 2 - 1 / 2) ⁻¹' Set.range (Int.cast : ℤ → ℝ) with hA
  have hAc : IsClosed A :=
    Int.isClosedEmbedding_coe_real.isClosed_range.preimage (by fun_prop)
  have hcl : IsClosed (wrapMap '' A) := h.2 A hAc
  have hT : Tendsto (fun n : ℕ => Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) - n) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
      tendsto_one_div_atTop_nhds_zero_nat ?_ ?_
    · refine Eventually.of_forall fun n => ?_
      have hn : (n : ℝ) ≤ Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) := by
        calc (n : ℝ) = Real.sqrt ((n : ℝ) ^ 2) := (Real.sqrt_sq (Nat.cast_nonneg n)).symm
          _ ≤ Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) := Real.sqrt_le_sqrt (by linarith)
      show (0 : ℝ) ≤ Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) - n
      linarith
    · refine eventually_atTop.2 ⟨1, fun n hn => ?_⟩
      have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
      have hn0 : (n : ℝ) ≠ 0 := by positivity
      have hinv : (n : ℝ) * (1 / n) = 1 := mul_one_div_cancel hn0
      have hsq : (n : ℝ) ^ 2 + 1 / 2 ≤ ((n : ℝ) + 1 / n) ^ 2 := by
        nlinarith [sq_nonneg (1 / (n : ℝ))]
      have hup : Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) ≤ (n : ℝ) + 1 / n := by
        calc Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) ≤ Real.sqrt (((n : ℝ) + 1 / n) ^ 2) :=
              Real.sqrt_le_sqrt hsq
          _ = (n : ℝ) + 1 / n := Real.sqrt_sq (by positivity)
      show Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) - n ≤ 1 / n
      linarith
  have hw : Tendsto (fun n : ℕ => wrapMap (Real.sqrt ((n : ℝ) ^ 2 + 1 / 2))) atTop
      (𝓝 (wrapMap 0)) := by
    have h1 : Tendsto (fun n : ℕ => wrapMap (Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) - n)) atTop
        (𝓝 (wrapMap 0)) :=
      (continuous_wrapMap.tendsto 0).comp hT
    refine h1.congr (fun n => ?_)
    exact wrapMap_eq_of_int _ _ (-(n : ℤ)) (by push_cast; ring)
  have hmem : wrapMap 0 ∈ closure (wrapMap '' A) := by
    refine mem_closure_of_tendsto hw (Eventually.of_forall fun n => ⟨Real.sqrt ((n : ℝ) ^ 2 + 1 / 2),
      ?_, rfl⟩)
    show (Real.sqrt ((n : ℝ) ^ 2 + 1 / 2)) ^ 2 - 1 / 2 ∈ Set.range (Int.cast : ℤ → ℝ)
    exact ⟨(n : ℤ) ^ 2, by rw [Real.sq_sqrt (by positivity)]; push_cast; ring⟩
  rw [hcl.closure_eq] at hmem
  obtain ⟨x, hx, hxe⟩ := hmem
  obtain ⟨k, hk⟩ := (wrapMap_ker_iff x 0).1 hxe
  obtain ⟨m, hm⟩ := (hx : x ^ 2 - 1 / 2 ∈ Set.range (Int.cast : ℤ → ℝ))
  have hxk : x = k := by linarith
  rw [hxk] at hm
  have key : (2 : ℤ) * (k ^ 2 - m) = 1 := by
    have : (2 : ℝ) * ((k : ℝ) ^ 2 - (m : ℝ)) = 1 := by linarith
    exact_mod_cast this
  have hdvd : (2 : ℤ) ∣ 1 := ⟨k ^ 2 - m, key.symm⟩
  norm_num at hdvd

/-- Engelking 2.4.11. The quotient of the real line by the relation `E(wrapMap)` is homeomorphic
to the circle. -/
theorem quotient_ker_wrapMap_homeomorphic_circle :
    Homeomorphic (Quotient (Setoid.ker wrapMap)) Circle :=
  homeomorphic_iff_nonempty.2 ⟨wrapHomeo⟩

/-- Engelking 2.4.11. The restriction `wrapMapI` of the wrapping map to the unit interval is a
closed mapping. -/
theorem wrapMapI_isClosedMapping : IsClosedMapping wrapMapI :=
  ⟨continuous_wrapMapI, fun A hA => continuous_wrapMapI.isClosedMap A hA⟩

/-- Engelking 2.4.11. The restriction `wrapMapI` of the wrapping map to the unit interval is not
an open mapping. -/
theorem wrapMapI_not_isOpenMapping : ¬ IsOpenMapping wrapMapI := by
  intro h
  have hAo : IsOpen {x : unitInterval | (x : ℝ) < 1 / 2} :=
    isOpen_lt continuous_subtypeVal continuous_const
  have hU : IsOpen (wrapMap ⁻¹' (wrapMapI '' {x : unitInterval | (x : ℝ) < 1 / 2})) :=
    (h.2 _ hAo).preimage continuous_wrapMap
  have h0 : (0 : ℝ) ∈ wrapMap ⁻¹' (wrapMapI '' {x : unitInterval | (x : ℝ) < 1 / 2}) := by
    refine ⟨(0 : unitInterval), ?_, rfl⟩
    show ((0 : unitInterval) : ℝ) < 1 / 2
    norm_num
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hU 0 h0
  have hm : 0 < min δ 1 := lt_min hδ one_pos
  have hmδ : min δ 1 ≤ δ := min_le_left _ _
  have hm1 : min δ 1 ≤ 1 := min_le_right _ _
  have ht : (-(min δ 1) / 2) ∈ Metric.ball (0 : ℝ) δ := by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_lt]
    constructor <;> linarith
  obtain ⟨x, hx, hxt⟩ := hball ht
  obtain ⟨n, hn⟩ := (wrapMap_ker_iff (x : ℝ) (-(min δ 1) / 2)).1 hxt
  have hx0 : (0 : ℝ) ≤ x := x.2.1
  have hx1 : (x : ℝ) < 1 / 2 := hx
  have h1 : (0 : ℝ) < n := by linarith
  have h2 : (n : ℝ) < 1 := by linarith
  have h1' : (0 : ℤ) < n := by exact_mod_cast h1
  have h2' : n < 1 := by exact_mod_cast h2
  omega

theorem wrapMapI_surj : Function.Surjective wrapMapI := by
  intro c
  have hc : c ∈ wrapMap '' Icc (0 : ℝ) 1 := by
    rw [wrapMap_image_Icc]
    exact mem_univ _
  obtain ⟨t, ht, hct⟩ := hc
  exact ⟨⟨t, ht⟩, hct⟩

/-- Engelking 2.4.11. The restriction `wrapMapI` of the wrapping map to the unit interval is a
quotient mapping. -/
theorem wrapMapI_isQuotientMapping : IsQuotientMapping wrapMapI := by
  refine isQuotientMapping_iff.2 ⟨continuous_wrapMapI, ?_⟩
  exact continuous_wrapMapI.isClosedMap.isQuotientMap continuous_wrapMapI wrapMapI_surj

/-- Engelking 2.4.11. Two points of the unit interval are identified by `wrapMapI` exactly when
they are equal or they are the two endpoints `0` and `1`. -/
theorem wrapMapI_eq_iff (x y : unitInterval) :
    wrapMapI x = wrapMapI y ↔ x = y ∨ (x = 0 ∧ y = 1) ∨ (x = 1 ∧ y = 0) := by
  constructor
  · intro h
    obtain ⟨n, hn⟩ := (wrapMap_ker_iff (x : ℝ) (y : ℝ)).1 h
    have hx0 : (0 : ℝ) ≤ x := x.2.1
    have hx1 : (x : ℝ) ≤ 1 := x.2.2
    have hy0 : (0 : ℝ) ≤ y := y.2.1
    have hy1 : (y : ℝ) ≤ 1 := y.2.2
    have hnle : (n : ℝ) ≤ 1 := by linarith
    have hnge : (-1 : ℝ) ≤ n := by linarith
    have hnle' : n ≤ 1 := by exact_mod_cast hnle
    have hnge' : -1 ≤ n := by exact_mod_cast hnge
    interval_cases n
    · push_cast at hn
      have hx : (x : ℝ) = 0 := by linarith
      have hy : (y : ℝ) = 1 := by linarith
      right; left
      exact ⟨Subtype.ext (by rw [hx]; rfl), Subtype.ext (by rw [hy]; rfl)⟩
    · push_cast at hn
      left
      exact Subtype.ext (by linarith)
    · push_cast at hn
      have hx : (x : ℝ) = 1 := by linarith
      have hy : (y : ℝ) = 0 := by linarith
      right; right
      exact ⟨Subtype.ext (by rw [hx]; rfl), Subtype.ext (by rw [hy]; rfl)⟩
  · rintro (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · rfl
    · exact wrapMap_eq_of_int _ _ (-1) (by norm_num)
    · exact wrapMap_eq_of_int _ _ 1 (by norm_num)

/-- Engelking 2.4.11. The quotient of the unit interval by the relation `E(wrapMapI)` is
homeomorphic to the circle. -/
theorem quotient_ker_wrapMapI_homeomorphic_circle :
    Homeomorphic (Quotient (Setoid.ker wrapMapI)) Circle :=
  homeomorphic_quotient_ker_of_surj wrapMapI continuous_wrapMapI wrapMapI_surj

/-- Engelking 2.4.11. The Cartesian product `wrapMapI × wrapMapI` from `I²` onto the torus is a
quotient mapping. -/
theorem wrapMapI_prod_isQuotientMapping :
    IsQuotientMapping (Prod.map wrapMapI wrapMapI) := by
  have hc : Continuous (Prod.map wrapMapI wrapMapI) :=
    continuous_wrapMapI.prodMap continuous_wrapMapI
  have hs : Function.Surjective (Prod.map wrapMapI wrapMapI) :=
    wrapMapI_surj.prodMap wrapMapI_surj
  exact isQuotientMapping_iff.2 ⟨hc, hc.isClosedMap.isQuotientMap hc hs⟩

end Engelking

end I2_4_11

section I2_4_9

open Set Topology
namespace Engelking

universe u

/-- Saturation of a set `A` under `E`: the union of the classes meeting `A`, written `S(A)`
in the comments below. -/
private theorem preimage_mk_image {X : Type u} [TopologicalSpace X] (E : Setoid X) (A : Set X) :
    Quotient.mk E ⁻¹' (Quotient.mk E '' A) = {x : X | ∃ a ∈ A, E a x} := by
  ext x
  simp only [mem_preimage, mem_image, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨a, ha, hax⟩
    exact ⟨a, ha, Quotient.exact hax⟩
  · rintro ⟨a, ha, hax⟩
    exact ⟨a, ha, Quotient.sound hax⟩

/-- The set of points all of whose `E`-equivalents lie in `B`, written `T(B)` below. The
complement of `T(B)` is the saturation of the complement of `B`. -/
private theorem contained_eq_compl {X : Type u} [TopologicalSpace X] (E : Setoid X) (B : Set X) :
    {x : X | ∀ y : X, E x y → y ∈ B} = {x : X | ∃ a ∈ Bᶜ, E a x}ᶜ := by
  ext x
  simp only [Set.mem_ofPred_eq, mem_compl_iff, not_exists, not_and]
  constructor
  · intro h a ha hax
    exact ha (h a (E.symm hax))
  · intro h y hxy
    by_contra hy
    exact h y hy (E.symm hxy)

/-- Engelking 2.4.9. For an equivalence relation `E` on a space `X`, the natural mapping
onto the quotient is closed exactly when the union of the classes meeting a closed set is closed. -/
theorem isClosedEquivalence_iff_closed_meeting {X : Type u} [TopologicalSpace X]
    (E : Setoid X) :
    IsClosedEquivalence E ↔
      ∀ A : Set X, IsClosed A → IsClosed {x : X | ∃ a ∈ A, E a x} :=
  isClosedEquivalence_iff_union

/-- Engelking 2.4.9. For a closed equivalence relation, the union of the classes meeting a
closed set is closed exactly when the union of the classes contained in an open set is open.
Complementation swaps the two conditions. -/
theorem closed_meeting_iff_open_contained {X : Type u} [TopologicalSpace X]
    (E : Setoid X) :
    (∀ A : Set X, IsClosed A → IsClosed {x : X | ∃ a ∈ A, E a x}) ↔
      ∀ A : Set X, IsOpen A → IsOpen {x : X | ∀ y : X, E x y → y ∈ A} := by
  constructor
  · intro H A hA
    rw [contained_eq_compl E A]
    exact (H Aᶜ hA.isClosed_compl).isOpen_compl
  · intro H A hA
    have h1 := H Aᶜ hA.isOpen_compl
    rw [contained_eq_compl E, compl_compl] at h1
    exact isOpen_compl_iff.mp h1

/-- Engelking 2.4.9. For an equivalence relation `E` on a space `X`, the natural mapping
onto the quotient is open exactly when the union of the classes meeting an open set is open. -/
theorem isOpenEquivalence_iff_open_meeting {X : Type u} [TopologicalSpace X]
    (E : Setoid X) :
    IsOpenEquivalence E ↔
      ∀ A : Set X, IsOpen A → IsOpen {x : X | ∃ a ∈ A, E a x} := by
  have hq : IsQuotientMap (Quotient.mk E) := isQuotientMap_quotient_mk' (s := E)
  unfold IsOpenEquivalence IsOpenMapping
  constructor
  · rintro ⟨-, h⟩ A hA
    have h1 : IsOpen (Quotient.mk E ⁻¹' (Quotient.mk E '' A)) :=
      hq.isCoinducing.isOpen_preimage.2 (h A hA)
    rwa [preimage_mk_image] at h1
  · intro h
    refine ⟨continuous_quotient_mk' (s := E), fun A hA => ?_⟩
    apply hq.isCoinducing.isOpen_preimage.1
    rw [preimage_mk_image]
    exact h A hA

/-- Engelking 2.4.9. For an open equivalence relation, the union of the classes meeting an
open set is open exactly when the union of the classes contained in a closed set is closed.
Complementation swaps the two conditions. -/
theorem open_meeting_iff_closed_contained {X : Type u} [TopologicalSpace X]
    (E : Setoid X) :
    (∀ A : Set X, IsOpen A → IsOpen {x : X | ∃ a ∈ A, E a x}) ↔
      ∀ A : Set X, IsClosed A → IsClosed {x : X | ∀ y : X, E x y → y ∈ A} := by
  constructor
  · intro H A hA
    rw [contained_eq_compl E A]
    exact (H Aᶜ hA.isOpen_compl).isClosed_compl
  · intro H A hA
    have h1 := H Aᶜ hA.isClosed_compl
    rw [contained_eq_compl E, compl_compl] at h1
    exact isClosed_compl_iff.mp h1

end Engelking

end I2_4_9

section I2_4_12

open Set Topology
namespace Engelking

universe u

/-- Engelking 2.4.12. The union of the equivalence classes meeting a closed set `F` is
`F` together with those pieces `A i` that meet `F`. -/
theorem classes_meeting_closed_eq_union {X : Type u} [TopologicalSpace X] {k : ℕ}
    (A : Fin k → Set X) (hA_disj : ∀ i j, i ≠ j → Disjoint (A i) (A j))
    (hA_closed : ∀ i, IsClosed (A i)) (E : Setoid X)
    (hE : ∀ x y, E.r x y ↔ (x = y ∨ ∃ i, x ∈ A i ∧ y ∈ A i))
    (F : Set X) (hF : IsClosed F) :
    {y : X | ∃ x ∈ F, E.r x y} =
      F ∪ ⋃ (i : Fin k) (_ : (A i ∩ F).Nonempty), A i := by
  -- The identity holds without the disjointness, closedness and `F`-closedness hypotheses,
  -- which are kept in the statement for the setting of the book.
  have _u1 := hA_disj
  have _u2 := hA_closed
  have _u3 := hF
  ext y
  constructor
  · rintro ⟨x, hxF, hxy⟩
    rcases (hE x y).1 hxy with h | ⟨i, hxi, hyi⟩
    · exact Or.inl (h ▸ hxF)
    · refine Or.inr (mem_iUnion.2 ⟨i, mem_iUnion.2 ⟨⟨x, hxi, hxF⟩, hyi⟩⟩)
  · rintro (hyF | hy)
    · exact ⟨y, hyF, (hE y y).2 (Or.inl rfl)⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 hy
      obtain ⟨⟨x, hxi, hxF⟩, hyi⟩ := mem_iUnion.1 hi
      exact ⟨x, hxF, (hE x y).2 (Or.inr ⟨i, hxi, hyi⟩)⟩

/-- Engelking 2.4.12. The union of the equivalence classes meeting a closed set `F` is closed. -/
theorem isClosed_classes_meeting_closed {X : Type u} [TopologicalSpace X] {k : ℕ}
    (A : Fin k → Set X) (hA_disj : ∀ i j, i ≠ j → Disjoint (A i) (A j))
    (hA_closed : ∀ i, IsClosed (A i)) (E : Setoid X)
    (hE : ∀ x y, E.r x y ↔ (x = y ∨ ∃ i, x ∈ A i ∧ y ∈ A i))
    (F : Set X) (hF : IsClosed F) :
    IsClosed {y : X | ∃ x ∈ F, E.r x y} := by
  rw [classes_meeting_closed_eq_union A hA_disj hA_closed E hE F hF]
  have hcl : ∀ i, IsClosed (⋃ (_ : (A i ∩ F).Nonempty), A i) := fun i => by
    by_cases h : (A i ∩ F).Nonempty
    · simp [h, hA_closed i]
    · simp [h]
  exact hF.union (isClosed_iUnion_of_finite hcl)

/-- Engelking 2.4.12. For a decomposition of `X` into pairwise disjoint closed sets
`A 0, …, A (k-1)` and singletons, the natural map onto the quotient space is a closed mapping. -/
theorem isClosedEquivalence_of_disjoint_closed {X : Type u} [TopologicalSpace X] {k : ℕ}
    (A : Fin k → Set X) (hA_disj : ∀ i j, i ≠ j → Disjoint (A i) (A j))
    (hA_closed : ∀ i, IsClosed (A i)) (E : Setoid X)
    (hE : ∀ x y, E.r x y ↔ (x = y ∨ ∃ i, x ∈ A i ∧ y ∈ A i)) :
    IsClosedEquivalence E :=
  isClosedEquivalence_iff_union.2 fun F hF =>
    isClosed_classes_meeting_closed A hA_disj hA_closed E hE F hF

/-- Engelking 2.4.12. Removing the pieces `A i` from `X` gives a space homeomorphic to
removing their images (the points `q(A i)`) from the quotient space `X/E`. -/
theorem homeomorphic_complement_union_disjoint_closed {X : Type u} [TopologicalSpace X]
    {k : ℕ} (A : Fin k → Set X) (hA_disj : ∀ i j, i ≠ j → Disjoint (A i) (A j))
    (hA_closed : ∀ i, IsClosed (A i)) (E : Setoid X)
    (hE : ∀ x y, E.r x y ↔ (x = y ∨ ∃ i, x ∈ A i ∧ y ∈ A i)) :
    Homeomorphic (↥(⋃ i, A i)ᶜ) (↥(⋃ i, Quotient.mk E '' A i)ᶜ) := by
  -- If a point of a piece `A i` is equivalent to `x`, then `x` lies in `A i` too.
  have hsat : ∀ x a i, a ∈ A i → E.r x a → x ∈ A i := by
    intro x a i ha hxa
    rcases (hE x a).1 hxa with h | ⟨j, hxj, haj⟩
    · rw [h]; exact ha
    · by_cases hij : i = j
      · subst hij; exact hxj
      · exact (Set.disjoint_left.1 (hA_disj i j hij) ha haj).elim
  have hqmap : ∀ U : Set X, IsClosed U → IsClosed (Quotient.mk E '' U) :=
    (isClosedEquivalence_of_disjoint_closed A hA_disj hA_closed E hE).2
  have hWclosed : IsClosed (⋃ i, Quotient.mk E '' A i) :=
    isClosed_iUnion_of_finite fun i => hqmap (A i) (hA_closed i)
  -- The preimage of the complement of the images is the complement of the union.
  have hpre : Quotient.mk E ⁻¹' (⋃ i, Quotient.mk E '' A i)ᶜ = (⋃ i, A i)ᶜ := by
    ext x
    constructor
    · intro hx hx'
      obtain ⟨i, hi⟩ := mem_iUnion.1 hx'
      exact hx (mem_iUnion.2 ⟨i, mem_image_of_mem _ hi⟩)
    · intro hx hx'
      obtain ⟨i, hi⟩ := mem_iUnion.1 hx'
      obtain ⟨a, ha, hax⟩ := hi
      exact hx (mem_iUnion.2 ⟨i, hsat x a i ha (Quotient.exact hax.symm)⟩)
  have hqW : IsQuotientMap
      ((⋃ i, Quotient.mk E '' A i)ᶜ.restrictPreimage (Quotient.mk E)) :=
    isQuotientMap_quotient_mk'.restrictPreimage_isOpen hWclosed.isOpen_compl
  have hinj : Function.Injective
      ((⋃ i, Quotient.mk E '' A i)ᶜ.restrictPreimage (Quotient.mk E)) := by
    rintro ⟨a, ha⟩ ⟨b, hb⟩ hab
    have hmk : Quotient.mk E a = Quotient.mk E b := congrArg Subtype.val hab
    rcases (hE a b).1 (Quotient.exact hmk) with h | ⟨i, hai, hbi⟩
    · exact Subtype.ext h
    · exact ((Set.ext_iff.1 hpre b).1 hb (mem_iUnion.2 ⟨i, hbi⟩)).elim
  have hhom := isHomeomorph_iff_isQuotientMap_injective.2 ⟨hqW, hinj⟩
  refine ⟨_, isHomeomorphism_iff.2 (hhom.comp (Homeomorph.setCongr hpre).symm.isHomeomorph)⟩

end Engelking

end I2_4_12

section I2_4_13

open Set Topology
namespace Engelking

universe u

private theorem decomp_union_singletons_decomposition {X : Type u} [TopologicalSpace X]
    {M : Set X} {𝓔 : Set (Set M)} (hd : IsDecomposition 𝓔) :
    IsDecomposition
      {A : Set X | (∃ E ∈ 𝓔, A = Subtype.val '' E) ∨ ∃ x : X, x ∉ M ∧ A = {x}} := by
  obtain ⟨hne, hdis, hcov⟩ := hd
  refine ⟨?_, ?_, ?_⟩
  · rintro A (⟨E, hE, rfl⟩ | ⟨x, -, rfl⟩)
    · exact (hne E hE).image _
    · exact singleton_nonempty x
  · intro A hA B hB hAB
    show Disjoint A B
    rcases hA with ⟨E, hE, rfl⟩ | ⟨x, hx, rfl⟩ <;> rcases hB with ⟨F, hF, rfl⟩ | ⟨y, hy, rfl⟩
    · have hEF : E ≠ F := by rintro rfl; exact hAB rfl
      exact (disjoint_image_iff Subtype.val_injective).2 (hdis hE hF hEF)
    · rw [Set.disjoint_singleton_right]
      rintro ⟨m, -, rfl⟩
      exact hy m.2
    · rw [Set.disjoint_singleton_left]
      rintro ⟨m, -, rfl⟩
      exact hx m.2
    · have hxy : x ≠ y := by rintro rfl; exact hAB rfl
      exact Set.disjoint_singleton.2 hxy
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ M
    · have hxU : (⟨x, hx⟩ : M) ∈ ⋃₀ 𝓔 := hcov ▸ mem_univ _
      obtain ⟨E, hE, hxE⟩ := hxU
      exact ⟨Subtype.val '' E, Or.inl ⟨E, hE, rfl⟩, ⟨⟨x, hx⟩, hxE, rfl⟩⟩
    · exact ⟨{x}, Or.inr ⟨x, hx, rfl⟩, mem_singleton x⟩

/-- Helper: every point of `X` lies in some member of the enlarged decomposition. -/
private theorem decomp_union_singletons_cover {X : Type u} [TopologicalSpace X]
    {M : Set X} {𝓔 : Set (Set M)} (hd : IsDecomposition 𝓔) (x : X) :
    ∃ F ∈ {A : Set X | (∃ E ∈ 𝓔, A = Subtype.val '' E) ∨ ∃ x : X, x ∉ M ∧ A = {x}},
      x ∈ F := by
  have hdec := decomp_union_singletons_decomposition (M := M) hd
  have : x ∈ ⋃₀ {A : Set X | (∃ E ∈ 𝓔, A = Subtype.val '' E) ∨ ∃ x : X, x ∉ M ∧ A = {x}} :=
    hdec.2.2 ▸ mem_univ x
  obtain ⟨F, hF, hxF⟩ := this
  exact ⟨F, hF, hxF⟩

/-- Engelking 2.4.13. Let `M` be a closed subspace of `X`, and let `𝓔` be an upper semicontinuous
decomposition of `M`, with `M` carrying its subspace topology. Viewing the members of `𝓔` as subsets
of `X`, and adding the one-point sets `{x}` for `x ∉ M`, gives an upper semicontinuous decomposition
of `X`. -/
theorem isUpperSemicontinuousDecomposition_union_singletons {X : Type u} [TopologicalSpace X]
    {M : Set X} (hM : IsClosed M) {𝓔 : Set (Set M)}
    (h𝓔 : IsUpperSemicontinuousDecomposition 𝓔) :
    IsUpperSemicontinuousDecomposition
      {A : Set X | (∃ E ∈ 𝓔, A = Subtype.val '' E) ∨ ∃ x : X, x ∉ M ∧ A = {x}} := by
  obtain ⟨hd, hcl⟩ := h𝓔
  refine ⟨decomp_union_singletons_decomposition hd, ?_⟩
  apply isClosedEquivalence_iff_union.2
  intro A hA
  -- The union of members of the new decomposition meeting `A` is `val '' S ∪ A`,
  -- where `S` is the union of members of `𝓔` meeting `A ∩ M`.
  have hB : IsClosed (Subtype.val ⁻¹' A : Set M) := hA.preimage continuous_subtypeVal
  have hS : IsClosed {m : M | ∃ a ∈ (Subtype.val ⁻¹' A : Set M), ∃ E ∈ 𝓔, a ∈ E ∧ m ∈ E} :=
    isClosedEquivalence_iff_union.1 hcl _ hB
  have hSX : IsClosed (Subtype.val '' {m : M | ∃ a ∈ (Subtype.val ⁻¹' A : Set M),
      ∃ E ∈ 𝓔, a ∈ E ∧ m ∈ E}) := hM.isClosedMap_subtypeVal _ hS
  have hset : {x : X | ∃ a ∈ A, ∃ F ∈ {A : Set X | (∃ E ∈ 𝓔, A = Subtype.val '' E) ∨
      ∃ x : X, x ∉ M ∧ A = {x}}, a ∈ F ∧ x ∈ F} =
      Subtype.val '' {m : M | ∃ a ∈ (Subtype.val ⁻¹' A : Set M), ∃ E ∈ 𝓔, a ∈ E ∧ m ∈ E} ∪ A := by
    ext x
    constructor
    · rintro ⟨a, haA, F, hF, haF, hxF⟩
      rcases hF with ⟨E, hE, rfl⟩ | ⟨y, hy, rfl⟩
      · obtain ⟨a', ha'E, rfl⟩ := haF
        obtain ⟨m, hmE, rfl⟩ := hxF
        exact Or.inl ⟨m, ⟨a', by exact haA, E, hE, ha'E, hmE⟩, rfl⟩
      · rw [mem_singleton_iff] at haF hxF
        subst haF
        subst hxF
        exact Or.inr haA
    · rintro (⟨m, ⟨a', ha'A, E, hE, ha'E, hmE⟩, rfl⟩ | hxA)
      · refine ⟨↑a', ha'A, Subtype.val '' E, Or.inl ⟨E, hE, rfl⟩, ⟨a', ha'E, rfl⟩,
          ⟨m, hmE, rfl⟩⟩
      · obtain ⟨F, hF, hxF⟩ := decomp_union_singletons_cover hd x
        exact ⟨x, hxA, F, hF, hxF, hxF⟩
  have hfin : IsClosed (Subtype.val '' {m : M | ∃ a ∈ (Subtype.val ⁻¹' A : Set M),
      ∃ E ∈ 𝓔, a ∈ E ∧ m ∈ E} ∪ A) := hSX.union hA
  exact hset ▸ hfin

end Engelking

end I2_4_13

section I2_4_4

open Set Topology

namespace Engelking

universe u v w

/-- Engelking 2.4.4. The composition of two quotient mappings is again a quotient mapping. -/
theorem isQuotientMapping_comp {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {Z : Type w} [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z}
    (hf : IsQuotientMapping f) (hg : IsQuotientMapping g) :
    IsQuotientMapping (g ∘ f) := by
  -- Pass to Mathlib's notion: continuity is preserved under composition, and so is
  -- being a quotient map.
  obtain ⟨hfc, hfq⟩ := isQuotientMapping_iff.1 hf
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  exact isQuotientMapping_iff.2 ⟨hgc.comp hfc, hgq.comp hfq⟩

end Engelking

end I2_4_4

section I2_4_15

open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.4.15. The mapping `q|A : A/(E|A) → q(A)` induced by the natural mapping `q` of
an equivalence relation `E` on `X`, for a subset `A ⊆ X`: the class of a point `a ∈ A` in
`A/(E|A)` is sent to its class in `X/E`, which lies in the subspace `q(A)`.
-- LOCAL DEF -/
def restrictedQuotientMap {X : Type u} [TopologicalSpace X] (E : Setoid X) (A : Set X) :
    Quotient (Setoid.comap (Subtype.val : A → X) E) → ↥(Quotient.mk E '' A) :=
  Quotient.lift (fun a : A => (⟨Quotient.mk E a.1, a.1, a.2, rfl⟩ : ↥(Quotient.mk E '' A)))
    (fun _ _ h => Subtype.ext (Quotient.sound h))

/-- Engelking 2.4.15. The restriction of a quotient mapping to the preimage of a closed or open
set `B` is again a quotient mapping onto `B`. -/
theorem isQuotientMapping_restrictPreimage_of_isClosed_or_isOpen {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) (hf : IsQuotientMapping f)
    (B : Set Y) (hB : IsClosed B ∨ IsOpen B) :
    IsQuotientMapping (B.restrictPreimage f) := by
  obtain ⟨hc, hq⟩ := isQuotientMapping_iff.1 hf
  refine isQuotientMapping_iff.2 ⟨hc.restrictPreimage, ?_⟩
  rcases hB with hB | hB
  · -- For closed `B`, a set `S ⊆ B` is closed iff its preimage is closed in `f⁻¹(B)`: the
    -- preimage in `X` of the image of `S` in `Y` is a closed subset of `X` once `f⁻¹(B)` is.
    refine (isQuotientMap_iff _).2
      ⟨Topology.IsCoinducing.of_isClosed_preimage_iff_isClosed fun s => ⟨fun hs' => ?_,
        fun hs => hs.preimage hc.restrictPreimage⟩, hq.surjective.restrictPreimage B⟩
    obtain ⟨t, ht, hts⟩ := isClosed_induced_iff.1 hs'
    have hmem : ∀ x (hx : f x ∈ B), x ∈ t ↔ (⟨f x, hx⟩ : ↥B) ∈ s := by
      intro x hx
      exact Set.ext_iff.1 hts ⟨x, hx⟩
    have hCclosed : IsClosed (Subtype.val '' s) := by
      apply hq.isCoinducing.isClosed_preimage.1
      have hset : f ⁻¹' (Subtype.val '' s) = t ∩ f ⁻¹' B := by
        ext x
        constructor
        · rintro ⟨y, hy, hyx⟩
          have hxB : f x ∈ B := hyx ▸ y.2
          refine ⟨?_, hxB⟩
          rw [hmem x hxB]
          have : (⟨f x, hxB⟩ : ↥B) = y := Subtype.ext hyx.symm
          rw [this]
          exact hy
        · rintro ⟨hxt, hxB⟩
          exact ⟨⟨f x, hxB⟩, (hmem x hxB).1 hxt, rfl⟩
      rw [hset]
      exact ht.inter (hB.preimage hc)
    have hs_eq : s = Subtype.val ⁻¹' (Subtype.val '' s) := by
      ext y
      constructor
      · intro hy
        exact ⟨y, hy, rfl⟩
      · rintro ⟨z, hz, hzy⟩
        obtain rfl : z = y := Subtype.ext hzy
        exact hz
    rw [hs_eq]
    exact hCclosed.preimage continuous_subtypeVal
  · exact hq.restrictPreimage_isOpen hB

/-- Engelking 2.4.15. For an equivalence relation `E` on `X` and a closed or open subset `A` of
`X` that is saturated (`q⁻¹(q(A)) = A`), the mapping `q|A` from `A/(E|A)` onto the subspace
`q(A)` of `X/E` is a homeomorphism. -/
theorem isHomeomorphism_restrictedQuotientMap_of_saturated {X : Type u} [TopologicalSpace X]
    (E : Setoid X) (A : Set X) (hA : IsClosed A ∨ IsOpen A)
    (hsat : Quotient.mk E ⁻¹' (Quotient.mk E '' A) = A) :
    IsHomeomorphism (restrictedQuotientMap E A) := by
  have hqQ : IsQuotientMap (Quotient.mk E : X → Quotient E) := isQuotientMap_quotient_mk' (s := E)
  have hqM : IsQuotientMapping (Quotient.mk E : X → Quotient E) :=
    isQuotientMapping_iff.2 ⟨continuous_quotient_mk' (s := E), hqQ⟩
  -- `q(A)` is closed (resp. open) since `q⁻¹(q(A)) = A` and `q` is a quotient map.
  have hB : IsClosed (Quotient.mk E '' A) ∨ IsOpen (Quotient.mk E '' A) := by
    rcases hA with hA | hA
    · left
      exact hqQ.isCoinducing.isClosed_preimage.1 (by rw [hsat]; exact hA)
    · right
      exact hqQ.isCoinducing.isOpen_preimage.1 (by rw [hsat]; exact hA)
  -- The restriction of `q` to `q⁻¹(q(A)) = A` is a quotient map onto `q(A)`.
  have hr := (isQuotientMapping_iff.1
    (isQuotientMapping_restrictPreimage_of_isClosed_or_isOpen (Quotient.mk E) hqM _ hB)).2
  have hh : IsQuotientMap (fun a : A => (⟨Quotient.mk E a.1, a.1, a.2, rfl⟩ :
      ↥(Quotient.mk E '' A))) := by
    have heq : (fun a : A => (⟨Quotient.mk E a.1, a.1, a.2, rfl⟩ : ↥(Quotient.mk E '' A))) =
        (Quotient.mk E '' A).restrictPreimage (Quotient.mk E) ∘
          (Homeomorph.setCongr hsat).symm := rfl
    rw [heq]
    exact hr.comp (Homeomorph.isQuotientMap _)
  have hπ : IsQuotientMap (Quotient.mk (Setoid.comap (Subtype.val : A → X) E)) :=
    isQuotientMap_quotient_mk' (s := Setoid.comap (Subtype.val : A → X) E)
  -- Bijectivity: classes of `E|A` correspond exactly to points of `q(A)`.
  have hbij : Function.Bijective (restrictedQuotientMap E A) := by
    constructor
    · intro x y hxy
      obtain ⟨a, rfl⟩ := Quotient.exists_rep x
      obtain ⟨b, rfl⟩ := Quotient.exists_rep y
      have h1 : Quotient.mk E a.1 = Quotient.mk E b.1 := congrArg Subtype.val hxy
      have h2 : E a.1 b.1 := Quotient.exact h1
      exact Quotient.sound h2
    · rintro ⟨y, a, ha, hay⟩
      exact ⟨Quotient.mk _ ⟨a, ha⟩, Subtype.ext hay⟩
  let e := Equiv.ofBijective (restrictedQuotientMap E A) hbij
  have hcomp : e.symm ∘ (fun a : A => (⟨Quotient.mk E a.1, a.1, a.2, rfl⟩ :
      ↥(Quotient.mk E '' A))) = Quotient.mk (Setoid.comap (Subtype.val : A → X) E) := by
    funext a
    exact e.symm_apply_eq.2 rfl
  have hinv : Continuous e.symm := by
    apply hh.continuous_iff.2
    rw [hcomp]
    exact hπ.continuous
  exact ⟨hπ.continuous_iff.2 hh.continuous, hbij, e.symm, fun x => e.symm_apply_apply x, hinv⟩

end Engelking

end I2_4_15

section I2_4_5

open Set Topology

namespace Engelking

universe u v w

/-- Engelking 2.4.5. If the composite of two continuous mappings is a quotient mapping, then the
second mapping is a quotient mapping. -/
theorem isQuotientMapping_of_isQuotientMapping_comp {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {Z : Type w} [TopologicalSpace Z]
    (f : X → Y) (g : Y → Z) (hf : Continuous f) (hg : Continuous g)
    (hgf : IsQuotientMapping (g ∘ f)) :
    IsQuotientMapping g := by
  -- Translate to Mathlib's `IsQuotientMap`. `g` is continuous by hypothesis, and the book's
  -- argument for the quotient property (`U` open iff `g⁻¹ U` open) is exactly Mathlib's
  -- `IsQuotientMap.of_comp`: if `g ∘ f` is a quotient map and `f`, `g` are continuous, then so is `g`.
  obtain ⟨_, hgfq⟩ := isQuotientMapping_iff.1 hgf
  exact isQuotientMapping_iff.2 ⟨hg, IsQuotientMap.of_comp hf hg hgfq⟩

end Engelking

end I2_4_5

section I2_4_6

open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.4.6. Let `f : X → Y` be continuous, and let `A ⊆ X` be a set whose image under `f`
is all of `Y`. If the restriction of `f` to `A` is a quotient mapping, then `f` is a quotient
mapping. -/
theorem isQuotientMapping_of_restriction_isQuotientMapping
    {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) {A : Set X} (hA : f '' A = univ)
    (hres : IsQuotientMapping (fun a : A => f (a : X))) :
    IsQuotientMapping f := by
  -- The surjectivity `f '' A = univ` is not needed: the restriction is the composite of the
  -- inclusion `A ↪ X` (continuous) with `f`, so 2.4.5 applied to that composite gives the claim.
  have _unused := hA
  exact isQuotientMapping_of_isQuotientMapping_comp (fun a : A => (a : X)) f
    continuous_subtypeVal hf hres

end Engelking

end I2_4_6
