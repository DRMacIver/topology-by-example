/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib.Analysis.Real.Pi.Irrational
import Engelking.Glossary.Ch2
import Engelking.Ch1.Part1
import Engelking.Ch1.Part2
import Engelking.Ch1.Part3
import Engelking.Ch2.Part1
import Engelking.Ch2.Part2

/-!
# `Engelking.Ch2.Part3` (part 3 of 3)

This module consolidates 54 items of the library, each in its own section, in dependency order:

* `Engelking.Ch2.S2_1.I2_1_D_extension_remarks`
* `Engelking.Ch2.S2_1.I2_1_D_hereditarily_normal_closed_mappings`
* `Engelking.Ch2.S2_1.I2_1_D_hereditary_examples`
* `Engelking.Ch2.S2_1.I2_1_D_niemytzki_not_normal`
* `Engelking.Ch2.S2_1.I2_1_D_perfectly_normal_is_hereditarily_normal`
* `Engelking.Ch2.S2_1.I2_1_D_restriction_of_closed_open_mapping`
* `Engelking.Ch2.S2_1.I2_1_D_separability_hereditary_open_subsets`
* `Engelking.Ch2.S2_3.I2_3_1`
* `Engelking.Ch2.S2_3.I2_3_3`
* `Engelking.Ch2.S2_3.I2_3_4`
* `Engelking.Ch2.S2_3.I2_3_11`
* `Engelking.Ch2.S2_3.I2_3_12`
* `Engelking.Ch2.S2_3.I2_3_13`
* `Engelking.Ch2.S2_3.I2_3_14`
* `Engelking.Ch2.S2_3.I2_3_5`
* `Engelking.Ch2.S2_3.I2_3_15`
* `Engelking.Ch2.S2_3.I2_3_16`
* `Engelking.Ch2.S2_3.I2_3_17`
* `Engelking.Ch2.S2_3.I2_3_18`
* `Engelking.Ch2.S2_3.I2_3_2`
* `Engelking.Ch2.S2_3.I2_3_23`
* `Engelking.Ch2.S2_3.I2_3_27`
* `Engelking.Ch2.S2_3.I2_3_34`
* `Engelking.Ch2.S2_3.I2_3_35`
* `Engelking.Ch2.S2_3.I2_3_36`
* `Engelking.Ch2.S2_3.I2_3_37`
* `Engelking.Ch2.S2_3.I2_3_6`
* `Engelking.Ch2.S2_3.I2_3_7`
* `Engelking.Ch2.S2_3.I2_3_D_cantor_dense_countable`
* `Engelking.Ch2.S2_3.I2_3_D_diagonal_closed`
* `Engelking.Ch2.S2_3.I2_3_D_power_idempotent`
* `Engelking.Ch2.S2_3.I2_3_D_product_embeddings`
* `Engelking.Ch2.S2_4.I2_4_3`
* `Engelking.Ch2.S2_4.I2_4_14`
* `Engelking.Ch2.S2_4.I2_4_17`
* `Engelking.Ch2.S2_4.I2_4_18`
* `Engelking.Ch2.S2_4.I2_4_20`
* `Engelking.Ch2.S2_4.I2_4_D_quotient_normal`
* `Engelking.Ch2.S2_4.I2_4_G`
* `Engelking.Ch2.S2_5.I2_5_1`
* `Engelking.Ch2.S2_5.I2_5_5`
* `Engelking.Ch2.S2_5.I2_5_10`
* `Engelking.Ch2.S2_5.I2_5_2`
* `Engelking.Ch2.S2_5.I2_5_6`
* `Engelking.Ch2.S2_5.I2_5_7`
* `Engelking.Ch2.S2_5.I2_5_8`
* `Engelking.Ch2.S2_5.I2_5_D_limit_mapping`
* `Engelking.Ch2.S2_6.I2_6_2`
* `Engelking.Ch2.S2_6.I2_6_4`
* `Engelking.Ch2.S2_6.I2_6_5`
* `Engelking.Ch2.S2_6.I2_6_7`
* `Engelking.Ch2.S2_6.I2_6_D_nabla_Delta_bijections`
* `Engelking.Ch2.S2_6.I2_6_D_pointwise_proper`
* `Engelking.Ch2.S2_6.I2_6_D_uniform_subspace_I`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I2_1_D_extension_remarks

open Set Topology
namespace Engelking

universe u

/-- Engelking 2.1.D.extension-remarks.
Some continuous mapping defined on a subspace has no continuous extension over the whole space:
there are a space `X`, a subspace `M` of `X`, a space `Y` and a continuous `f : M → Y` that is
not continuously extendable over `X`. -/
theorem exists_continuous_not_isContinuouslyExtendable :
    ∃ (X : Type u) (_ : TopologicalSpace X) (M : Set X) (Y : Type u) (_ : TopologicalSpace Y)
      (f : M → Y), Continuous f ∧ ¬ IsContinuouslyExtendable M f := by
  classical
  -- Take the real line, lifted to universe `u`, and remove `0`: the two half-lines are clopen
  -- in the subspace, so sending the positive half to `true` and the negative half to `false`
  -- is continuous. A continuous extension would be constant on the connected line, which is
  -- impossible since it takes the values `true` at `1` and `false` at `-1`.
  refine ⟨ULift.{u} ℝ, inferInstance, {x | x.down ≠ 0}, ULift.{u} Bool, inferInstance,
    fun x => ULift.up (decide (0 < x.1.down)), ?_, ?_⟩
  · rw [continuous_discrete_rng]
    intro b
    rcases b with ⟨_ | _⟩
    · have h : (fun x : {x : ULift.{u} ℝ | x.down ≠ 0} =>
          ULift.up (decide (0 < x.1.down))) ⁻¹' {ULift.up false} =
          Subtype.val ⁻¹' {x : ULift.{u} ℝ | x.down < 0} := by
        ext ⟨x, hx⟩
        simp only [mem_preimage, mem_singleton_iff, ULift.up_inj, mem_ofPred_eq,
          decide_eq_false_iff_not]
        constructor
        · intro h
          exact lt_of_le_of_ne (not_lt.1 h) hx
        · intro h
          exact not_lt.2 h.le
      rw [h]
      exact (isOpen_lt continuous_uliftDown continuous_const).preimage continuous_subtypeVal
    · have h : (fun x : {x : ULift.{u} ℝ | x.down ≠ 0} =>
          ULift.up (decide (0 < x.1.down))) ⁻¹' {ULift.up true} =
          Subtype.val ⁻¹' {x : ULift.{u} ℝ | 0 < x.down} := by
        ext ⟨x, hx⟩
        simp only [mem_preimage, mem_singleton_iff, ULift.up_inj, mem_ofPred_eq,
          decide_eq_true_iff]
      rw [h]
      exact (isOpen_lt continuous_const continuous_uliftDown).preimage continuous_subtypeVal
  · rintro ⟨F, hF, hFM⟩
    have hH : Continuous (fun t : ℝ => F (ULift.up t)) := hF.comp continuous_uliftUp
    have hp : (ULift.up (1 : ℝ) : ULift.{u} ℝ) ∈ {x : ULift.{u} ℝ | x.down ≠ 0} := by
      simp
    have hq : (ULift.up (-1 : ℝ) : ULift.{u} ℝ) ∈ {x : ULift.{u} ℝ | x.down ≠ 0} := by
      simp
    have hc := (isPreconnected_univ (α := ℝ)).constant hH.continuousOn
      (mem_univ (1 : ℝ)) (mem_univ (-1 : ℝ))
    have h1 : F (ULift.up 1) = ULift.up true := by
      have := congrFun hFM ⟨ULift.up 1, hp⟩
      simp only [Set.domRestrict_apply] at this
      simpa using this
    have h2 : F (ULift.up (-1)) = ULift.up false := by
      have := congrFun hFM ⟨ULift.up (-1), hq⟩
      simp only [Set.domRestrict_apply] at this
      have hd : decide ((0 : ℝ) < -1) = false := by norm_num
      simp only [hd] at this
      exact this
    rw [h1, h2] at hc
    simp at hc

/-- Engelking 2.1.D.extension-remarks (Urysohn's lemma restated as an extension theorem).
Let `X` be a normal space and let the subspace `M` be the union of two disjoint closed subsets
`A` and `B` of `X`. If `f : M → I` is `0` on `A` and `1` on `B`, then `f` is continuously
extendable over `X`. -/
theorem isContinuouslyExtendable_of_urysohn
    {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (M A B : Set X) (hA : IsClosed A) (hB : IsClosed B)
    (hAB : Disjoint A B) (hM : A ∪ B = M) (f : M → unitInterval)
    (hf0 : ∀ x : M, (x : X) ∈ A → f x = 0) (hf1 : ∀ x : M, (x : X) ∈ B → f x = 1) :
    IsContinuouslyExtendable M f := by
  -- Urysohn's lemma gives a separating map `g : X → I` for `A` and `B`; it extends `f`.
  obtain ⟨g, hgc, hg0, hg1⟩ :=
    exists_separates_of_isNormalSpace X hX A B hA hB (Set.disjoint_iff_inter_eq_empty.1 hAB)
  refine ⟨g, hgc, ?_⟩
  funext x
  rw [Set.domRestrict_apply]
  have hxAB : (x : X) ∈ A ∪ B := by
    rw [hM]
    exact x.2
  rcases hxAB with hxA | hxB
  · rw [hg0 _ hxA, hf0 x hxA]
  · rw [hg1 _ hxB, hf1 x hxB]

end Engelking

end I2_1_D_extension_remarks

section I2_1_D_hereditarily_normal_closed_mappings

open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.1.D.hereditarily-normal-closed-mappings.
Hereditary normality is invariant under closed mappings: if `X` is hereditarily normal and
`f : X → Y` is a closed mapping onto `Y`, then `Y` is hereditarily normal. -/
theorem isHereditarilyNormal_of_isClosedMapping_surjective (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (hf : IsClosedMapping f) (hsurj : Function.Surjective f) (hX : IsHereditarilyNormal X) :
    IsHereditarilyNormal Y := by
  -- Every subspace `M` of `Y` is normal: restrict `f` to `f⁻¹(M)`. By 2.1.4 this is a closed
  -- map onto `M`, and `f⁻¹(M)` is normal because it is a subspace of `X`. Then 1.5.20 applies.
  intro M
  have hc := isClosedMapping_restrict_preimage_of_isClosedMapping hf M
  have hs : Function.Surjective (Set.MapsTo.restrict f (f ⁻¹' M) M (Set.mapsTo_preimage f M)) := by
    intro y
    obtain ⟨x, hx⟩ := hsurj y.1
    exact ⟨⟨x, by show f x ∈ M; rw [hx]; exact y.2⟩, Subtype.ext hx⟩
  exact isNormalSpace_of_isClosedMapping_surjective (f ⁻¹' M) M _ hc hs (hX (f ⁻¹' M))

end Engelking

end I2_1_D_hereditarily_normal_closed_mappings

section I2_1_D_hereditary_examples

open Set Topology

namespace Engelking

universe u

/-! Helper facts. Weight and character can only drop when passing to a subspace: the traces
`M ∩ U` of the members of a base (resp. of a local base) form a base (resp. a local base) of the
subspace, and there are no more of them. -/

/-- The weight of a subspace is at most the weight of the space. -/
private theorem weight_subtype_le {X : Type u} [TopologicalSpace X] (M : Set X) :
    weight M ≤ weight X := by
  obtain ⟨B, hB, hc⟩ := exists_isBase_mk_eq_weight (X := X)
  have hB' : IsBase ((fun U : Set X => (Subtype.val : M → X) ⁻¹' U) '' B) := by
    rw [isBase_iff_isTopologicalBasis] at hB ⊢
    exact Topology.IsInducing.subtypeVal.isTopologicalBasis hB
  calc weight M ≤ Cardinal.mk ((fun U : Set X => (Subtype.val : M → X) ⁻¹' U) '' B) :=
        weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight X := hc

/-- The character of a point of a subspace is at most the character of the point in the space. -/
private theorem charAt_subtype_le {X : Type u} [TopologicalSpace X] (M : Set X) (x : M) :
    charAt x ≤ charAt (x : X) := by
  obtain ⟨B, hB, hc⟩ := exists_isBaseAt_mk_eq_charAt (x : X)
  have hB' : IsBaseAt x ((fun U : Set X => (Subtype.val : M → X) ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact ⟨(hB.1 U hU).1.preimage continuous_subtypeVal, (hB.1 U hU).2⟩
    · intro V hV
      obtain ⟨hVo, hxV⟩ := hV
      obtain ⟨W, hW, hWV⟩ := isOpen_induced_iff.1 hVo
      have hxW : (x : X) ∈ W := by
        rw [← hWV] at hxV
        exact hxV
      obtain ⟨U, hU, hxU, hUW⟩ := hB.2 W ⟨hW, hxW⟩
      refine ⟨(Subtype.val : M → X) ⁻¹' U, ⟨U, hU, rfl⟩, hxU, ?_⟩
      rw [← hWV]
      exact Set.preimage_mono hUW
  calc charAt x ≤ Cardinal.mk ((fun U : Set X => (Subtype.val : M → X) ⁻¹' U) '' B) :=
        charAt_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = charAt (x : X) := hc

/-- The character of a subspace is at most the character of the space. -/
private theorem character_subtype_le {X : Type u} [TopologicalSpace X] (M : Set X) :
    character M ≤ character X :=
  character_le_iff.2 fun x => (charAt_subtype_le M x).trans (charAt_le_character (x : X))

/-- A non-separable subspace of a separable space: the discrete line `L₁` of the Niemytzki plane
has cardinality `𝔠` and is discrete, so it is not separable. -/
private theorem not_separableSpace_niemytzkiL1 :
    ¬ TopologicalSpace.SeparableSpace ↥niemytzkiL1 := by
  intro hL
  -- `L₁` is discrete: each of its points is isolated in `L₁`.
  have hdisc : DiscreteTopology ↥niemytzkiL1 := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨x, hx⟩
    have hx0 : x.1.2 = 0 := hx
    obtain ⟨W, hWo, hxW, hWline⟩ := niemytzki_open_nbhd_line hx0
    refine isOpen_induced_iff.2 ⟨W, hWo, ?_⟩
    ext ⟨y, hy⟩
    simp only [Set.mem_preimage, Set.mem_singleton_iff, Subtype.mk.injEq]
    constructor
    · intro hyW
      have hy0 : y.1.2 = 0 := hy
      exact hWline y hyW hy0
    · intro hyx
      rw [hyx]
      exact hxW
  -- A separable discrete space is countable, but `L₁` has cardinality `𝔠 > ℵ₀`.
  have hc : Countable ↥niemytzkiL1 := TopologicalSpace.separableSpace_iff_countable.1 hL
  have h1 : Cardinal.mk ↥niemytzkiL1 ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [mk_niemytzkiL1_eq_continuum] at h1
  exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)

/-- Engelking 2.1.D.hereditary-examples. Having weight at most a cardinal `m` is a hereditary
property: every subspace of a space of weight `≤ m` has weight `≤ m`. -/
theorem isHereditary_weight_le (m : Cardinal.{u}) :
    IsHereditary (fun (X : Type u) [TopologicalSpace X] => weight X ≤ m) := by
  intro X _ hX M
  exact (weight_subtype_le M).trans hX

/-- Engelking 2.1.D.hereditary-examples. Having character at most a cardinal `m` is a hereditary
property: every subspace of a space of character `≤ m` has character `≤ m`. -/
theorem isHereditary_character_le (m : Cardinal.{u}) :
    IsHereditary (fun (X : Type u) [TopologicalSpace X] => character X ≤ m) := by
  intro X _ hX M
  exact (character_subtype_le M).trans hX

/-- Engelking 2.1.D.hereditary-examples. The second axiom of countability is a hereditary
property. -/
theorem isHereditary_secondCountable : IsHereditary SecondCountable := by
  intro X _ hX M
  exact (weight_subtype_le M).trans hX

/-- Engelking 2.1.D.hereditary-examples. The first axiom of countability is a hereditary
property. -/
theorem isHereditary_firstCountable : IsHereditary FirstCountable := by
  intro X _ hX M
  exact (character_subtype_le M).trans hX

/-- The contradiction behind the non-hereditary example, stated in a fixed universe `u`. The
space `ULift NiemytzkiPlane` is separable (a homeomorphic copy of the separable Niemytzki plane),
and the copy of `L₁` inside it is homeomorphic to `L₁`, which is not separable. -/
private theorem false_of_isHereditary_separable (h : IsHereditary.{u} (Separable : SpaceProperty.{u})) :
    False := by
  have : TopologicalSpace.SeparableSpace NiemytzkiPlane := separable_iff.1 separable_niemytzkiPlane
  have hX : Separable (ULift.{u, 0} NiemytzkiPlane) :=
    separable_iff.2 (Homeomorph.ulift.{u, 0}).symm.isQuotientMap.separableSpace
  have hM := h (ULift.{u, 0} NiemytzkiPlane) hX ((Homeomorph.ulift.{u, 0}).symm '' niemytzkiL1)
  have hsub : TopologicalSpace.SeparableSpace ↥((Homeomorph.ulift.{u, 0}).symm '' niemytzkiL1) :=
    separable_iff.1 hM
  have hL : TopologicalSpace.SeparableSpace ↥niemytzkiL1 :=
    ((Homeomorph.ulift.{u, 0}).symm.image niemytzkiL1).symm.isQuotientMap.separableSpace
  exact not_separableSpace_niemytzkiL1 hL

/-- Engelking 2.1.D.hereditary-examples. Separability is not a hereditary property (the book
gives the counterexample in 2.1.5). -/
theorem not_isHereditary_separable : ¬ IsHereditary Separable :=
  fun h => false_of_isHereditary_separable h

/-- Engelking 2.1.D.hereditary-examples. Separability is hereditary with respect to open
subsets: every open subspace of a separable space is separable. -/
theorem isHereditaryWrtOpen_separable : IsHereditaryWrtOpen Separable := by
  intro X _ hX M hM
  have : TopologicalSpace.SeparableSpace X := separable_iff.mp hX
  exact separable_iff.mpr hM.isOpenEmbedding_subtypeVal.separableSpace

end Engelking

end I2_1_D_hereditary_examples

section I2_1_D_niemytzki_not_normal

open Set Topology
namespace Engelking

universe u

/-- Engelking 2.1.D.niemytzki-not-normal, the derivation step. Assuming Corollary 2.1.10 (in the
form: no separable normal space contains a closed discrete subspace of cardinality continuum,
here for spaces in the base universe `Type`), the Niemytzki plane is not normal. The book calls
this immediate. -/
theorem niemytzkiPlane_not_isNormalSpace_of_corollary
    (hCor : ∀ (Y : Type) [TopologicalSpace Y], Engelking.Separable Y →
      Engelking.IsNormalSpace Y →
      ¬ ∃ A : Set Y, IsClosed A ∧ DiscreteTopology A ∧ Cardinal.mk A = Cardinal.continuum.{0}) :
    ¬ IsNormalSpace NiemytzkiPlane := by
  intro hN
  -- The Niemytzki plane is separable: its rational points with positive second coordinate are a
  -- countable dense set (from Example 1.5.10).
  have hsep : Engelking.Separable NiemytzkiPlane :=
    separable_iff.2 ⟨⟨niemytzkiRatPts, niemytzkiRatPts_countable, niemytzkiRatPts_dense⟩⟩
  -- The line `L₁ = {(a, 0)}` is a closed discrete subspace of cardinality continuum.
  refine hCor NiemytzkiPlane hsep hN ⟨niemytzkiL1, ?_, ?_, ?_⟩
  · exact niemytzki_isClosed_of_subset_line Set.Subset.rfl
  · -- Discreteness: each point of `L₁` is isolated in `L₁` by a neighbourhood meeting `L₁` only there.
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨x, hx⟩
    have hx0 : x.1.2 = 0 := hx
    obtain ⟨W, hWo, hxW, hWline⟩ := niemytzki_open_nbhd_line hx0
    refine isOpen_induced_iff.2 ⟨W, hWo, ?_⟩
    ext ⟨y, hy⟩
    simp only [Set.mem_preimage, Set.mem_singleton_iff, Subtype.mk.injEq]
    constructor
    · intro hyW
      have hy0 : y.1.2 = 0 := hy
      exact hWline y hyW hy0
    · intro hyx
      rw [hyx]
      exact hxW
  · -- Cardinality: the map `a ↦ (a, 0)` is a bijection from `ℝ` onto `L₁`.
    let e : ℝ ≃ ↥niemytzkiL1 :=
      { toFun := fun a => ⟨⟨(a, 0), le_refl 0⟩, rfl⟩
        invFun := fun z => z.1.1.1
        left_inv := fun _ => rfl
        right_inv := fun z => Subtype.ext (Subtype.ext (Prod.ext rfl
          (show z.1.1.2 = 0 from z.2).symm)) }
    exact (Cardinal.mk_congr e.symm).trans Cardinal.mk_real

/-- Engelking 2.1.D.niemytzki-not-normal. The Niemytzki plane is not a normal space. The book
obtains this from Corollary 2.1.10 (a separable normal space has no closed discrete subspace of
cardinality continuum); the derivation is recorded in `niemytzkiPlane_not_isNormalSpace_of_corollary`
above. -/
theorem niemytzkiPlane_not_isNormalSpace : ¬ IsNormalSpace NiemytzkiPlane :=
  niemytzkiPlane_not_isNormalSpace_of_corollary fun _ _ hs hn =>
    not_exists_isClosed_discrete_card_eq_continuum hs hn

/-- Engelking 2.1.D.niemytzki-not-normal. The remark also says that the argument used for the
Niemytzki plane in Example 1.5.10 gives another proof of Corollary 2.1.10. This declaration records
the content of that corollary: a separable normal space has no closed discrete subspace of
cardinality continuum. The claim about the method of proof is not formalized. -/
theorem not_exists_closed_discrete_continuum_of_separable_normal_via_niemytzki
    {X : Type u} [TopologicalSpace X] (hX : Separable X) (hN : IsNormalSpace X) :
    ¬ ∃ A : Set X, IsClosed A ∧ DiscreteTopology A ∧ Cardinal.mk A = Cardinal.continuum.{u} :=
  not_exists_isClosed_discrete_card_eq_continuum hX hN

end Engelking

end I2_1_D_niemytzki_not_normal

section I2_1_D_perfectly_normal_is_hereditarily_normal

open Set Topology
namespace Engelking

universe u

/-- Engelking 2.1.D.perfectly-normal-is-hereditarily-normal.
Every perfectly normal space is hereditarily normal: each of its subspaces is normal. -/
theorem isHereditarilyNormal_of_isPerfectlyNormal (X : Type u) [TopologicalSpace X]
    (hX : IsPerfectlyNormal X) : IsHereditarilyNormal X := by
  -- Every subspace `M` of `X` is perfectly normal by 2.1.6, and a perfectly normal space
  -- is in particular normal; the first component of the definition gives normality.
  rw [isHereditarilyNormal_iff]
  intro M
  exact (isPerfectlyNormal_of_subspace (M := M) hX).1

end Engelking

end I2_1_D_perfectly_normal_is_hereditarily_normal

section I2_1_D_restriction_of_closed_open_mapping

open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.1.D.restriction-of-closed-open-mapping.
The restriction of a closed mapping to a closed subset of its domain is a closed mapping. -/
theorem isClosedMapping_domRestrict_of_isClosedMapping_of_isClosed
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsClosedMapping f) {M : Set X} (hM : IsClosed M) :
    IsClosedMapping (M.domRestrict f) := by
  -- The inclusion of a closed subspace is a closed mapping; composing with `f` gives the
  -- restriction, since `M.domRestrict f` is definitionally `f ∘ Subtype.val`.
  have hincl : IsClosedMapping (Subtype.val : M → X) :=
    isClosedMapping_iff.mpr ⟨continuous_subtypeVal, hM.isClosedEmbedding_subtypeVal.isClosedMap⟩
  exact isClosedMapping_comp hincl hf

/-- Engelking 2.1.D.restriction-of-closed-open-mapping.
The restriction of an open mapping to an open subset of its domain is an open mapping. -/
theorem isOpenMapping_domRestrict_of_isOpenMapping_of_isOpen
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenMapping f) {M : Set X} (hM : IsOpen M) :
    IsOpenMapping (M.domRestrict f) := by
  -- Same argument: the inclusion of an open subspace is an open mapping.
  have hincl : IsOpenMapping (Subtype.val : M → X) :=
    isOpenMapping_iff.mpr ⟨continuous_subtypeVal, hM.isOpenEmbedding_subtypeVal.isOpenMap⟩
  exact isOpenMapping_comp hincl hf

end Engelking

end I2_1_D_restriction_of_closed_open_mapping

section I2_1_D_separability_hereditary_open_subsets

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.1.D.separability-hereditary-open-subsets. Separability is hereditary with respect
to open subsets: in every separable space, every open subspace is separable. -/
theorem isHereditaryWrtOpen_separable' : IsHereditaryWrtOpen (Separable : SpaceProperty.{u}) := by
  -- An open subset `M` of `X` is open-embedded by `Subtype.val`, and an open embedding
  -- carries separability from the target space to the source.
  intro X _ hX M hM
  have : TopologicalSpace.SeparableSpace X := separable_iff.mp hX
  exact separable_iff.mpr hM.isOpenEmbedding_subtypeVal.separableSpace

end Engelking

end I2_1_D_separability_hereditary_open_subsets

section I2_3_1

open Set Topology

namespace Engelking

/-- Engelking 2.3.1. The canonical base of a Cartesian product, consisting of the products
`∏ W_s` of open sets `W_s` that are proper (`W_s ≠ X_s`) for only finitely many indices, is a
base for the product topology. -/
theorem isBase_canonicalBase_product {S : Type*} {X : S → Type*} [∀ s, TopologicalSpace (X s)] :
    IsBase (canonicalBase (X := X)) := by
  -- The bridge lemma for the canonical base (glossary, item 2.3.D.canonical-base) is exactly
  -- this statement, so it is used directly.
  exact isBase_canonicalBase

/-- Engelking 2.3.1. Given a base `B_s` for each factor, the products `∏ W_s` of open sets with
only finitely many proper factors, where each proper factor `W_s` is taken from `B_s`, still form
a base for the product topology. -/
theorem isBase_pi_of_factorBases {S : Type*} {X : S → Type*} [∀ s, TopologicalSpace (X s)]
    (B : ∀ s, Set (Set (X s))) (hB : ∀ s, IsBase (B s)) :
    IsBase {P : Set (∀ s, X s) | ∃ W : ∀ s, Set (X s), (∀ s, IsOpen (W s)) ∧
      {s | W s ≠ univ}.Finite ∧ (∀ s, W s ≠ univ → W s ∈ B s) ∧ P = Set.pi univ W} := by
  classical
  rw [isBase_iff_forall_isNbhd]
  constructor
  · -- Members are open: factors equal to `univ` are harmless, and the others are basic open sets.
    rintro _ ⟨W, hW, hfin, _, rfl⟩
    have heq : Set.pi univ W = Set.pi {s | W s ≠ univ} W := by
      ext x
      simp only [Set.mem_pi, Set.mem_univ, true_implies, Set.mem_ofPred_eq]
      constructor
      · intro h s _
        exact h s
      · intro h s
        by_cases hs : W s = univ
        · rw [hs]
          trivial
        · exact h s hs
    rw [heq]
    exact isOpen_set_pi hfin fun s _ => hW s
  · -- Given a neighbourhood `V` of `x`, shrink each relevant factor to a basic set inside it.
    rintro x V ⟨hV, hxV⟩
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hV x hxV
    have hb : ∀ s, s ∈ I → ∃ b ∈ B s, x s ∈ b ∧ b ⊆ u s := fun s hs =>
      (isBase_iff_forall_isNbhd.1 (hB s)).2 (x s) (u s) ⟨(hu s hs).1, (hu s hs).2⟩
    choose! b hbB hxb hbu using hb
    let W : ∀ s, Set (X s) := fun s => if s ∈ I then b s else univ
    have hWI : ∀ s ∈ I, W s = b s := fun s hs => by simp [W, hs]
    have hWn : ∀ s, s ∉ I → W s = univ := fun s hs => by simp [W, hs]
    refine ⟨Set.pi univ W, ⟨W, fun s => ?_, ?_, fun s hs => ?_, rfl⟩, ?_, ?_⟩
    · by_cases hs : s ∈ I
      · rw [hWI s hs]
        exact (isBase_iff_forall_isNbhd.1 (hB s)).1 (b s) (hbB s hs)
      · rw [hWn s hs]
        exact isOpen_univ
    · refine I.finite_toSet.subset ?_
      intro s hs
      by_contra hsI
      exact absurd (hWn s hsI) hs
    · by_cases hsI : s ∈ I
      · rw [hWI s hsI]
        exact hbB s hsI
      · exact absurd (hWn s hsI) hs
    · rw [Set.mem_pi]
      intro i _
      by_cases hi : i ∈ I
      · rw [hWI i hi]
        exact hxb i hi
      · rw [hWn i hi]
        exact mem_univ _
    · intro y hy
      apply hsub
      rw [Set.mem_pi]
      intro i hi
      have hyi := hy i (mem_univ i)
      rw [hWI i hi] at hyi
      exact hbu i hi hyi

end Engelking

end I2_3_1

section I2_3_3

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.3. For a family of subsets `A s ⊆ X s` of a family of spaces, the closure of
the product `∏ A s` in the Tychonoff product `∏ X s` is the product of the closures `closure (A s)`. -/
theorem closure_pi_eq_pi_closure {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (A : ∀ s, Set (X s)) :
    closure (Set.pi univ A) = Set.pi univ (fun s => closure (A s)) := by
  -- A point lies in the closure of the product exactly when every coordinate lies in the closure
  -- of the corresponding factor: this is the neighbourhood argument of the book, packaged in
  -- Mathlib's `closure_pi_set`.
  exact closure_pi_set univ A

end Engelking

end I2_3_3

section I2_3_4

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.3.4. For a family of spaces `X s`, indexed by `S`, and a family of nonempty
subsets `A s`, the product `∏ A s` is closed in the Cartesian product `∏ X s` if and only if
each `A s` is closed in `X s`. -/
theorem isClosed_pi_iff_forall_isClosed {S : Type u} {X : S → Type v}
    [∀ s, TopologicalSpace (X s)] (A : ∀ s, Set (X s)) (hA : ∀ s, A s ≠ ∅) :
    IsClosed (univ.pi A) ↔ ∀ s, IsClosed (A s) := by
  classical
  constructor
  · intro h s
    rw [← closure_subset_iff_isClosed]
    intro z hz
    obtain ⟨y, hy⟩ : (univ.pi A).Nonempty :=
      Set.univ_pi_nonempty_iff.2 fun t => Set.ne_empty_iff_nonempty.1 (hA t)
    -- the point `y` with its `s`-coordinate replaced by `z` lies in the closure of the product
    have hw : Function.update y s z ∈ closure (univ.pi A) := by
      rw [closure_pi_set, mem_univ_pi]
      intro i
      by_cases hi : i = s
      · rw [hi]
        simpa using hz
      · rw [Function.update_of_ne hi]
        exact subset_closure (hy i (mem_univ i))
    -- the product is closed, so this point is in it, and its `s`-coordinate is `z`
    rw [h.closure_eq] at hw
    simpa using hw s (mem_univ s)
  · intro h
    rw [← closure_subset_iff_isClosed]
    intro x hx
    simp only [closure_pi_set, mem_univ_pi] at hx
    rw [mem_univ_pi]
    intro s
    have hs := hx s
    rwa [(h s).closure_eq] at hs

end Engelking

end I2_3_4

section I2_3_11

open Set Topology

namespace Engelking

universe u

/-- A copy of the factor `X s` inside the product: put a point `a` at coordinate `s` and keep the
coordinates of a fixed point `y` elsewhere. This is a continuous injection that has the projection
`x ↦ x s` as a continuous left inverse, so it is an embedding. -/
private theorem isEmbedding_update {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    [DecidableEq S] (y : ∀ s, X s) (s : S) :
    IsEmbedding (fun a : X s => Function.update y s a) := by
  have hc : Continuous (fun a : X s => Function.update y s a) :=
    (continuous_const (y := y)).update s continuous_id
  exact Function.LeftInverse.isEmbedding (f := fun x : ∀ t, X t => x s)
    (fun a => Function.update_self s a y) (continuous_apply s) hc

/-- The same copy of `X s` is closed in the product when the other factors are `T₁`: it is the
intersection of the closed sets `{x | x t = y t}` over `t ≠ s`. -/
private theorem isClosedEmbedding_update {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] [DecidableEq S] (y : ∀ s, X s) (s : S)
    (hT1 : ∀ t, T1Space (X t)) :
    IsClosedEmbedding (fun a : X s => Function.update y s a) := by
  refine ⟨isEmbedding_update y s, ?_⟩
  have hrange : Set.range (fun a : X s => Function.update y s a) =
      ⋂ t, ⋂ (_ : t ≠ s), {x : ∀ t, X t | x t = y t} := by
    ext x
    simp only [Set.mem_range, Set.mem_iInter, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨a, rfl⟩ t ht
      exact Function.update_of_ne ht a y
    · intro hx
      refine ⟨x s, ?_⟩
      funext t
      by_cases ht : t = s
      · subst ht
        simp
      · rw [Function.update_of_ne ht]
        exact (hx t ht).symm
  rw [hrange]
  refine isClosed_iInter fun t => isClosed_iInter fun _ => ?_
  have := hT1 t
  exact (isClosed_singleton (x := y t)).preimage (continuous_apply t)

/-- Engelking 2.3.11. A Cartesian product of `T₀`-spaces is a `T₀`-space. -/
theorem t0Space_pi {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, T0Space (X s)) : T0Space (∀ s, X s) := by
  have : ∀ s, T0Space (X s) := h
  infer_instance

/-- Engelking 2.3.11. A Cartesian product of `T₁`-spaces is a `T₁`-space. -/
theorem t1Space_pi {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, T1Space (X s)) : T1Space (∀ s, X s) := by
  have : ∀ s, T1Space (X s) := h
  infer_instance

/-- Engelking 2.3.11. A Cartesian product of Hausdorff (`T₂`) spaces is a Hausdorff space. -/
theorem t2Space_pi {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, T2Space (X s)) : T2Space (∀ s, X s) := by
  have : ∀ s, T2Space (X s) := h
  infer_instance

/-- Engelking 2.3.11. A Cartesian product of regular (`T₃`) spaces is a regular space. -/
theorem isRegularSpace_pi {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsRegularSpace (X s)) : IsRegularSpace (∀ s, X s) := by
  have : ∀ s, T3Space (X s) := fun s => isRegularSpace_iff_t3Space.1 (h s)
  exact isRegularSpace_iff_t3Space.2 inferInstance

/-- Engelking 2.3.11. A Cartesian product of Tychonoff (`T₃½`) spaces is a Tychonoff space. -/
theorem isTychonoff_pi {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (h : ∀ s, IsTychonoff (X s)) : IsTychonoff (∀ s, X s) := by
  have : ∀ s, T35Space (X s) := fun s => isTychonoff_iff_t35Space.1 (h s)
  exact isTychonoff_iff_t35Space.2 inferInstance

/-- Engelking 2.3.11. If a non-empty Cartesian product is a `T₀`-space, so is each factor. -/
theorem t0Space_of_pi_t0Space {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : T0Space (∀ s, X s)) : ∀ s, T0Space (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  exact (isEmbedding_update y s).t0Space

/-- Engelking 2.3.11. If a non-empty Cartesian product is a `T₁`-space, so is each factor. -/
theorem t1Space_of_pi_t1Space {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : T1Space (∀ s, X s)) : ∀ s, T1Space (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  exact (isEmbedding_update y s).t1Space

/-- Engelking 2.3.11. If a non-empty Cartesian product is a Hausdorff (`T₂`) space, so is each
factor. -/
theorem t2Space_of_pi_t2Space {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : T2Space (∀ s, X s)) : ∀ s, T2Space (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  exact (isEmbedding_update y s).t2Space

/-- Engelking 2.3.11. If a non-empty Cartesian product is a regular (`T₃`) space, so is each
factor. -/
theorem isRegularSpace_of_pi_isRegularSpace {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : IsRegularSpace (∀ s, X s)) : ∀ s, IsRegularSpace (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  have h3 : T3Space (∀ s, X s) := isRegularSpace_iff_t3Space.1 h
  exact isRegularSpace_iff_t3Space.2 (isEmbedding_update y s).t3Space

/-- Engelking 2.3.11. If a non-empty Cartesian product is a Tychonoff (`T₃½`) space, so is each
factor. -/
theorem isTychonoff_of_pi_isTychonoff {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : IsTychonoff (∀ s, X s)) : ∀ s, IsTychonoff (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  have h35 : T35Space (∀ s, X s) := isTychonoff_iff_t35Space.1 h
  exact isTychonoff_iff_t35Space.2 (isEmbedding_update y s).t35Space

/-- Engelking 2.3.11. If a non-empty Cartesian product is a normal (`T₄`) space, so is each
factor. -/
theorem isNormalSpace_of_pi_isNormalSpace {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : IsNormalSpace (∀ s, X s)) : ∀ s, IsNormalSpace (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  have h4 : T4Space (∀ s, X s) := isNormalSpace_iff_t4Space.1 h
  have hT1 : ∀ t, T1Space (X t) := fun t => (isEmbedding_update y t).t1Space
  exact isNormalSpace_iff_t4Space.2 (isClosedEmbedding_update y s hT1).t4Space

/-- Engelking 2.3.11. If a non-empty Cartesian product is a `T₅`-space (hereditarily normal), so is
each factor. -/
theorem isT5Space_of_pi_isT5Space {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : IsT5Space (∀ s, X s)) : ∀ s, IsT5Space (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  have h5 : T5Space (∀ s, X s) := isT5Space_iff_t5Space.1 h
  exact isT5Space_iff_t5Space.2 (isEmbedding_update y s).t5Space

/-- Engelking 2.3.11. If a non-empty Cartesian product is a `T₆`-space (perfectly normal), so is
each factor. -/
theorem isT6Space_of_pi_isT6Space {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)]
    (hne : Nonempty (∀ s, X s)) (h : IsT6Space (∀ s, X s)) : ∀ s, IsT6Space (X s) := by
  classical
  intro s
  obtain ⟨y⟩ := hne
  have h6 : T6Space (∀ s, X s) := isPerfectlyNormal_iff_t6Space.1 h
  exact isPerfectlyNormal_iff_t6Space.2 (isEmbedding_update y s).t6Space

end Engelking

end I2_3_11

section I2_3_12

open Set Topology
namespace Engelking

-- LOCAL DEF: the discrete space `D(𝔠)`, a set of cardinality continuum with the discrete topology.
-- Only used by 2.3.12; the book's notation `D(𝔪)` is not otherwise needed here.
def DiscreteContinuum : Type := (Cardinal.continuum.{0}).out

-- LOCAL DEF
instance : TopologicalSpace DiscreteContinuum := ⊥

-- LOCAL DEF
instance : DiscreteTopology DiscreteContinuum := ⟨rfl⟩

-- LOCAL DEF: the set of pairs `(x, y)` in `K × K` with `y = -x`, as named in 2.3.12.
def sorgenfreyAntidiagonal : Set (SorgenfreyLine × SorgenfreyLine) :=
  {p | (p.2 : ℝ) = @Neg.neg ℝ _ (p.1 : ℝ)}

-- LOCAL DEF: the set of pairs in `K × K` whose two coordinates are both rational, as named in 2.3.12.
def sorgenfreyRationalPoints : Set (SorgenfreyLine × SorgenfreyLine) :=
  {p | (p.1 : ℝ) ∈ Set.range (Rat.cast : ℚ → ℝ) ∧ (p.2 : ℝ) ∈ Set.range (Rat.cast : ℚ → ℝ)}

/-- A point of the Sorgenfrey line read as a real number (the two topologies share the carrier). -/
private def toR (x : SorgenfreyLine) : ℝ := x

/-! Auxiliary facts used in the proofs below. -/

/-- A half-open interval `[x, r)` with rational right end is open in the Sorgenfrey line. -/
private theorem sorg_isOpen_Ico_I2_3_12 (x : ℝ) (r : ℚ) (h : x < r) :
    IsOpen {p : SorgenfreyLine | x ≤ (id p : ℝ) ∧ (id p : ℝ) < (r : ℝ)} :=
  (isClopen_sorgenfreyLine_Ico x r h).isOpen

/-- The antidiagonal is closed. For a point `(a, b)` with `a + b ≠ 0`, a product of two small
Sorgenfrey intervals around it misses the antidiagonal. -/
private theorem antidiagonal_isClosed_aux : IsClosed sorgenfreyAntidiagonal := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  rintro ⟨a, b⟩ hab
  have hab' : toR b ≠ -(toR a) := hab
  have hs : toR a + toR b ≠ 0 := fun h => hab' (by linarith)
  have hpos : 0 < |toR a + toR b| := abs_pos.2 hs
  obtain ⟨q, hq1, hq2⟩ :=
    exists_rat_btwn (show toR a < toR a + |toR a + toR b| / 2 by linarith)
  obtain ⟨r, hr1, hr2⟩ :=
    exists_rat_btwn (show toR b < toR b + |toR a + toR b| / 2 by linarith)
  refine ⟨{p : SorgenfreyLine | toR a ≤ (id p : ℝ) ∧ (id p : ℝ) < (q : ℝ)} ×ˢ
      {p : SorgenfreyLine | toR b ≤ (id p : ℝ) ∧ (id p : ℝ) < (r : ℝ)}, ?_, ?_, ?_⟩
  · rintro ⟨y, z⟩ ⟨⟨hy1, hy2⟩, ⟨hz1, hz2⟩⟩ hyz
    have hy1' : toR a ≤ toR y := hy1
    have hy2' : toR y < (q : ℝ) := hy2
    have hz1' : toR b ≤ toR z := hz1
    have hz2' : toR z < (r : ℝ) := hz2
    have hyz' : toR z = -(toR y) := hyz
    rcases lt_or_gt_of_ne hs with h | h
    · have habs := abs_of_neg h
      linarith
    · have habs := abs_of_pos h
      linarith
  · exact (sorg_isOpen_Ico_I2_3_12 (toR a) q (by linarith)).prod
      (sorg_isOpen_Ico_I2_3_12 (toR b) r (by linarith))
  · exact ⟨⟨le_refl _, hq1⟩, ⟨le_refl _, hr1⟩⟩

/-- The antidiagonal is a discrete subspace: each of its points is isolated by a product of
Sorgenfrey intervals, since any other point of the antidiagonal in that box would have to be equal
to it. -/
private theorem antidiagonal_discrete_aux : DiscreteTopology sorgenfreyAntidiagonal := by
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨⟨a, b⟩, hab⟩
  have hab' : toR b = -(toR a) := hab
  obtain ⟨q, hq⟩ := exists_rat_gt (toR a)
  obtain ⟨r, hr⟩ := exists_rat_gt (toR b)
  rw [isOpen_induced_iff]
  refine ⟨{p : SorgenfreyLine | toR a ≤ (id p : ℝ) ∧ (id p : ℝ) < (q : ℝ)} ×ˢ
      {p : SorgenfreyLine | toR b ≤ (id p : ℝ) ∧ (id p : ℝ) < (r : ℝ)},
    (sorg_isOpen_Ico_I2_3_12 (toR a) q hq).prod (sorg_isOpen_Ico_I2_3_12 (toR b) r hr), ?_⟩
  ext ⟨⟨y, z⟩, hyz⟩
  have hyz' : toR z = -(toR y) := hyz
  constructor
  · rintro ⟨⟨hy1, _⟩, hz1, _⟩
    have hy1' : toR a ≤ toR y := hy1
    have hz1' : toR b ≤ toR z := hz1
    have hy : toR y = toR a := by linarith
    have hz : toR z = toR b := by linarith
    exact Subtype.ext (Prod.ext hy hz)
  · intro h
    have h' : (y, z) = (a, b) := congrArg Subtype.val h
    have hy : toR y = toR a := congrArg (fun p : SorgenfreyLine × SorgenfreyLine => toR p.1) h'
    have hz : toR z = toR b := congrArg (fun p : SorgenfreyLine × SorgenfreyLine => toR p.2) h'
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · exact le_of_eq hy.symm
    · show toR y < (q : ℝ)
      rw [hy]; exact hq
    · exact le_of_eq hz.symm
    · show toR z < (r : ℝ)
      rw [hz]; exact hr

/-- The antidiagonal has cardinality continuum: `x ↦ (x, -x)` is a bijection from `ℝ`. -/
private theorem antidiagonal_card_aux :
    Cardinal.mk sorgenfreyAntidiagonal = Cardinal.continuum.{0} := by
  let e : ℝ ≃ sorgenfreyAntidiagonal :=
    { toFun := fun x => ⟨(((x : ℝ) : SorgenfreyLine), ((-x : ℝ) : SorgenfreyLine)), rfl⟩
      invFun := fun p => toR p.1.1
      left_inv := fun x => rfl
      right_inv := by
        intro p
        obtain ⟨⟨y, z⟩, hyz⟩ := p
        have hyz' : toR z = -(toR y) := hyz
        apply Subtype.ext
        apply Prod.ext
        · rfl
        · exact hyz'.symm }
  rw [← Cardinal.mk_real]
  exact (Cardinal.mk_congr e).symm

/-- The rational points of `K × K` form a countable set. -/
private theorem rationalPoints_countable_aux : sorgenfreyRationalPoints.Countable := by
  let f : ℚ × ℚ → SorgenfreyLine × SorgenfreyLine :=
    fun p => (((p.1 : ℝ) : SorgenfreyLine), ((p.2 : ℝ) : SorgenfreyLine))
  refine (Set.countable_range f).mono ?_
  rintro ⟨x, y⟩ ⟨⟨q1, hq1⟩, ⟨q2, hq2⟩⟩
  exact ⟨(q1, q2), Prod.ext hq1 hq2⟩

/-- The rational points of `K × K` are dense in `K × K`: they form the product of two dense sets. -/
private theorem rationalPoints_dense_aux : Dense sorgenfreyRationalPoints :=
  Dense.prod dense_ratSet_sorgenfrey dense_ratSet_sorgenfrey

/-- Engelking 2.3.12. The Sorgenfrey line is perfectly normal; this is recalled from the
earlier section on normality, where it was proved. -/
theorem sorgenfreyLine_isPerfectlyNormal_recalled : IsPerfectlyNormal SorgenfreyLine :=
  sorgenfreyLine_isPerfectlyNormal

/-- Engelking 2.3.12. Since the Sorgenfrey line is perfectly normal, it is also hereditarily normal. -/
theorem sorgenfreyLine_isHereditarilyNormal : IsHereditarilyNormal SorgenfreyLine :=
  isHereditarilyNormal_of_isPerfectlyNormal SorgenfreyLine sorgenfreyLine_isPerfectlyNormal_recalled

/-- Engelking 2.3.12. The product of the Sorgenfrey line with itself is not normal, even though
the factor is hereditarily normal. -/
theorem sorgenfreyLine_prod_sorgenfreyLine_not_isNormalSpace :
    ¬ IsNormalSpace (SorgenfreyLine × SorgenfreyLine) := by
  intro hN
  have hsep : Engelking.Separable (SorgenfreyLine × SorgenfreyLine) :=
    separable_iff.2 ⟨⟨sorgenfreyRationalPoints, rationalPoints_countable_aux,
      rationalPoints_dense_aux⟩⟩
  have : DiscreteTopology sorgenfreyAntidiagonal := antidiagonal_discrete_aux
  exact not_exists_isClosed_discrete_card_eq_continuum hsep hN
    ⟨sorgenfreyAntidiagonal, antidiagonal_isClosed_aux, antidiagonal_discrete_aux,
      antidiagonal_card_aux⟩

/-- Engelking 2.3.12. The antidiagonal `{(x, y) : y = -x}` is a closed subset of `K × K`. -/
theorem sorgenfreyAntidiagonal_isClosed : IsClosed sorgenfreyAntidiagonal :=
  antidiagonal_isClosed_aux

/-- Engelking 2.3.12. The antidiagonal of `K × K` is homeomorphic to the discrete space of
cardinality continuum. -/
theorem sorgenfreyAntidiagonal_homeomorphic_discreteContinuum :
    Homeomorphic (↥sorgenfreyAntidiagonal) DiscreteContinuum := by
  rw [homeomorphic_iff_nonempty]
  have : DiscreteTopology sorgenfreyAntidiagonal := antidiagonal_discrete_aux
  have hcard : Cardinal.mk sorgenfreyAntidiagonal = Cardinal.mk DiscreteContinuum := by
    rw [antidiagonal_card_aux]
    unfold DiscreteContinuum
    rw [Cardinal.mk_out]
  obtain ⟨e⟩ := Cardinal.eq.1 hcard
  exact ⟨{ toEquiv := e,
           continuous_toFun := _root_.continuous_of_discreteTopology,
           continuous_invFun := _root_.continuous_of_discreteTopology }⟩

/-- Engelking 2.3.12. The set of points of `K × K` with both coordinates rational is countable. -/
theorem sorgenfreyRationalPoints_countable : sorgenfreyRationalPoints.Countable :=
  rationalPoints_countable_aux

/-- Engelking 2.3.12. The set of points of `K × K` with both coordinates rational is dense in `K × K`. -/
theorem sorgenfreyRationalPoints_dense : Dense sorgenfreyRationalPoints :=
  rationalPoints_dense_aux

end Engelking

end I2_3_12

section I2_3_13

open Set Topology

namespace Engelking

universe u

/-- The family of products `∏ W_s` where `W_s` is taken from `B_s` for all but finitely many
indices `s`, and is the whole space `X_s` for the remaining ones. -/
private def pifam {S : Type u} {X : S → Type u} (B : ∀ s, Set (Set (X s))) :
    Set (Set (∀ s, X s)) :=
  {P | ∃ W : ∀ s, Set (X s), {s | W s ≠ univ}.Finite ∧ (∀ s, W s ≠ univ → W s ∈ B s) ∧
    P = Set.pi univ W}

/-- Counting: if `|S| ≤ m`, `m` is infinite and every `B_s` has cardinality at most `m`, then the
family `pifam B` has cardinality at most `m`. A member is determined by a finite set of indices
together with a choice of a basic set for each of them. -/
private theorem card_pifam_le {S : Type u} {X : S → Type u} {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m) (hS : Cardinal.mk S ≤ m) (B : ∀ s, Set (Set (X s)))
    (hB : ∀ s, Cardinal.mk (B s) ≤ m) : Cardinal.mk (pifam B) ≤ m := by
  classical
  let F : (Σ I : Finset S, ∀ s : I, ↥(B (s : S))) → Set (∀ s, X s) := fun p =>
    Set.pi univ (fun s => if h : s ∈ p.1 then (p.2 ⟨s, h⟩).1 else univ)
  have hsub : pifam B ⊆ Set.range F := by
    rintro P ⟨W, hfin, hW, rfl⟩
    refine ⟨⟨hfin.toFinset, fun s => ⟨W s.1, hW s.1 ((hfin.mem_toFinset).1 s.2)⟩⟩, ?_⟩
    show Set.pi univ _ = Set.pi univ W
    congr 1
    funext s
    by_cases h : s ∈ hfin.toFinset
    · simp [h]
    · have hWs : W s = univ := by
        by_contra hne
        exact h ((hfin.mem_toFinset).2 hne)
      simp [h, hWs]
  have hFS : Cardinal.mk (Finset S) ≤ m := by
    rcases finite_or_infinite S with hfin | hinf
    · exact (Cardinal.mk_le_aleph0).trans hm
    · rw [Cardinal.mk_finset_of_infinite]
      exact hS
  have hT : Cardinal.mk (Σ I : Finset S, ∀ s : I, ↥(B (s : S))) ≤ m := by
    rw [Cardinal.mk_sigma]
    calc Cardinal.sum (fun I : Finset S => Cardinal.mk (∀ s : I, ↥(B (s : S))))
        ≤ Cardinal.sum (fun _ : Finset S => m) := by
          apply Cardinal.sum_le_sum
          intro I
          rw [Cardinal.mk_pi]
          calc Cardinal.prod (fun s : I => Cardinal.mk ↥(B (s : S)))
              ≤ Cardinal.prod (fun _ : I => m) :=
                Cardinal.prod_le_prod _ _ (fun s => hB (s : S))
            _ = m ^ Cardinal.mk I := Cardinal.prod_const' _ _
            _ ≤ m := by
              rw [Cardinal.mk_fintype]
              exact Cardinal.power_nat_le hm
      _ = Cardinal.mk (Finset S) * m := Cardinal.sum_const' _ _
      _ ≤ m * m := by gcongr
      _ = m := Cardinal.mul_eq_self hm
  exact (Cardinal.mk_le_mk_of_subset hsub).trans (Cardinal.mk_range_le.trans hT)

/-- The family `pifam B` is a local base at `x` as soon as each `B_s` is a local base at `x_s`. -/
private theorem isBaseAt_pifam {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {x : ∀ s, X s} {B : ∀ s, Set (Set (X s))} (hB : ∀ s, IsBaseAt (x s) (B s)) :
    IsBaseAt x (pifam B) := by
  classical
  refine ⟨?_, ?_⟩
  · rintro _ ⟨W, hfin, hW, rfl⟩
    have hWo : ∀ s, IsOpen (W s) := fun s => by
      by_cases h : W s = univ
      · rw [h]
        exact isOpen_univ
      · exact ((hB s).1 (W s) (hW s h)).1
    have hWx : ∀ s, x s ∈ W s := fun s => by
      by_cases h : W s = univ
      · rw [h]
        exact mem_univ _
      · exact ((hB s).1 (W s) (hW s h)).2
    refine ⟨?_, fun s _ => hWx s⟩
    have heq : Set.pi univ W = Set.pi {s | W s ≠ univ} W := by
      ext y
      simp only [Set.mem_pi, Set.mem_univ, true_implies, Set.mem_ofPred_eq]
      constructor
      · intro h s _
        exact h s
      · intro h s
        by_cases hs : W s = univ
        · rw [hs]
          trivial
        · exact h s hs
    rw [heq]
    exact isOpen_set_pi hfin fun s _ => hWo s
  · intro V hV
    obtain ⟨hVo, hxV⟩ := hV
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hVo x hxV
    have hb : ∀ s : S, s ∈ I → ∃ b ∈ B s, x s ∈ b ∧ b ⊆ u s := fun s hs =>
      (hB s).2 (u s) ⟨(hu s hs).1, (hu s hs).2⟩
    choose! b hbB hxb hbu using hb
    let W : ∀ s, Set (X s) := fun s => if s ∈ I then b s else univ
    have hWI : ∀ s ∈ I, W s = b s := fun s hs => by simp [W, hs]
    have hWn : ∀ s, s ∉ I → W s = univ := fun s hs => by simp [W, hs]
    refine ⟨Set.pi univ W, ⟨W, ?_, ?_, rfl⟩, ?_, ?_⟩
    · refine I.finite_toSet.subset ?_
      intro s hs
      by_contra hsI
      exact absurd (hWn s hsI) hs
    · intro s hs
      by_cases hsI : s ∈ I
      · rw [hWI s hsI]
        exact hbB s hsI
      · exact absurd (hWn s hsI) hs
    · rw [Set.mem_pi]
      intro i _
      by_cases hi : i ∈ I
      · rw [hWI i hi]
        exact hxb i hi
      · rw [hWn i hi]
        exact mem_univ _
    · intro y hy
      apply hsub
      rw [Set.mem_pi]
      intro i hi
      have hyi := hy i (mem_univ i)
      rw [hWI i hi] at hyi
      exact hbu i hi hyi

/-- Engelking 2.3.13. The weight of a Cartesian product of at most `m` spaces, each of weight at
most `m`, is at most `m`, where `m` is an infinite cardinal. -/
theorem weight_pi_le_of_forall_weight_le {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (hX : ∀ s, weight (X s) ≤ m) (hS : Cardinal.mk S ≤ m) :
    weight (∀ s, X s) ≤ m := by
  choose B hBase hBm using fun s => weight_le_iff.1 (hX s)
  have hsub : {P : Set (∀ s, X s) | ∃ W : ∀ s, Set (X s), (∀ s, IsOpen (W s)) ∧
      {s | W s ≠ univ}.Finite ∧ (∀ s, W s ≠ univ → W s ∈ B s) ∧ P = Set.pi univ W} ⊆
      pifam B := by
    rintro P ⟨W, _, h1, h2, h3⟩
    exact ⟨W, h1, h2, h3⟩
  calc weight (∀ s, X s)
      ≤ Cardinal.mk {P : Set (∀ s, X s) | ∃ W : ∀ s, Set (X s), (∀ s, IsOpen (W s)) ∧
          {s | W s ≠ univ}.Finite ∧ (∀ s, W s ≠ univ → W s ∈ B s) ∧ P = Set.pi univ W} :=
        weight_le_mk (isBase_pi_of_factorBases B hBase)
    _ ≤ Cardinal.mk (pifam B) := Cardinal.mk_le_mk_of_subset hsub
    _ ≤ m := card_pifam_le hm hS B hBm

/-- Engelking 2.3.13. The character of a Cartesian product of at most `m` spaces, each of
character at most `m`, is at most `m`, where `m` is an infinite cardinal. -/
theorem character_pi_le_of_forall_character_le {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (hX : ∀ s, character (X s) ≤ m) (hS : Cardinal.mk S ≤ m) :
    character (∀ s, X s) ≤ m := by
  have hloc : ∀ (s : S) (y : X s), ∃ B : Set (Set (X s)), IsBaseAt y B ∧ Cardinal.mk B ≤ m :=
    fun s y => charAt_le_iff.1 (character_le_iff.1 (hX s) y)
  choose! B hBase hBm using hloc
  rw [character_le_iff]
  intro x
  exact charAt_le_iff.2 ⟨pifam (fun s => B s (x s)), isBaseAt_pifam (fun s => hBase s (x s)),
    card_pifam_le hm hS (fun s => B s (x s)) (fun s => hBm s (x s))⟩

end Engelking

end I2_3_13

section I2_3_14

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.14. The property of being first-countable is `ℵ₀`-multiplicative: a
countable Cartesian product of first-countable spaces is first-countable. -/
theorem isMMultiplicative_aleph0_firstCountable :
    IsMMultiplicative.{u} Cardinal.aleph0.{u} FirstCountable := by
  intro S X _ hS hX
  exact character_pi_le_of_forall_character_le le_rfl hX hS

/-- Engelking 2.3.14. The property of being second-countable is `ℵ₀`-multiplicative: a
countable Cartesian product of second-countable spaces is second-countable. -/
theorem isMMultiplicative_aleph0_secondCountable :
    IsMMultiplicative.{u} Cardinal.aleph0.{u} SecondCountable := by
  intro S X _ hS hX
  exact weight_pi_le_of_forall_weight_le le_rfl hX hS

end Engelking

end I2_3_14

section I2_3_5

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.5. A product of subsets `A s ⊆ X s` of a family of nonempty spaces is dense in the
Tychonoff product `∏ X s` exactly when each factor `A s` is dense in `X s`. -/
theorem dense_pi_univ_iff_forall_dense {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hX : ∀ s, Nonempty (X s)) (A : ∀ s, Set (X s)) :
    Dense (Set.pi univ A) ↔ ∀ s, Dense (A s) := by
  classical
  constructor
  · intro h s
    rw [dense_iff_closure_eq]
    refine Set.eq_univ_of_forall fun y => ?_
    -- Pad `y` with arbitrary points in the other factors to get a point of `∏ X s`.
    set z : ∀ t, X t := Function.update (fun t => (hX t).some) s y with hz
    have hzmem : z ∈ closure (Set.pi univ A) := by
      rw [h.closure_eq]
      exact Set.mem_univ z
    rw [closure_pi_set] at hzmem
    have hys : z s ∈ closure (A s) := hzmem s (Set.mem_univ s)
    simpa [hz] using hys
  · intro h
    exact dense_pi univ fun s _ => h s

end Engelking

end I2_3_5

section I2_3_15

open Set Topology

namespace Engelking

universe u

/-- A basic "piece" of `Set M`: the subsets `t` that agree with a finite pattern `P` of
(point, membership-bit) requirements. -/
private def hmpPiece {M : Type u} (P : Finset (M × Bool)) : Set (Set M) :=
  {t | ∀ p ∈ P, (p.1 ∈ t ↔ p.2 = true)}

open Classical in
/-- A function `Set M → M` determined by a finite list of pieces with values: on a point `t`
take the value of a matching piece, and the default value `c` if no piece contains `t`. -/
private noncomputable def hmpPoint {M : Type u} (c : M)
    (K : Finset (Finset (M × Bool) × M)) : Set M → M :=
  fun t => if h : ∃ p ∈ K, t ∈ hmpPiece p.1 then (Classical.choose h).2 else c

private lemma hmpPoint_eq {M : Type u} (c : M) (K : Finset (Finset (M × Bool) × M))
    (t : Set M) (p : Finset (M × Bool) × M) (hp : p ∈ K) (ht : t ∈ hmpPiece p.1)
    (huniq : ∀ q ∈ K, t ∈ hmpPiece q.1 → q.2 = p.2) : hmpPoint c K t = p.2 := by
  have h : ∃ q ∈ K, t ∈ hmpPiece q.1 := ⟨p, hp, ht⟩
  have hspec := Classical.choose_spec h
  simp only [hmpPoint]
  simp only [h, dite_true]
  exact huniq _ hspec.1 hspec.2

/-- The index family of the construction has cardinality at most that of `M` (for infinite `M`). -/
private lemma hmp_card (M : Type u) [Infinite M] :
    Cardinal.mk (Finset (Finset (M × Bool) × M)) ≤ Cardinal.mk M := by
  have hI : Infinite (Finset (M × Bool)) :=
    Infinite.of_injective (fun x : M => ({(x, true)} : Finset (M × Bool)))
      (fun a b h => (Prod.mk.inj (Finset.singleton_inj.1 h)).1)
  rw [Cardinal.mk_finset_of_infinite]
  have hMinf : Cardinal.aleph0 ≤ Cardinal.mk M := Cardinal.infinite_iff.1 inferInstance
  have h2 : (2 : Cardinal) ≤ Cardinal.mk M :=
    le_trans (le_of_lt (by exact_mod_cast Cardinal.natCast_lt_aleph0 (n := 2))) hMinf
  simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_uzero,
    Cardinal.mk_finset_of_infinite, Cardinal.mk_bool, Cardinal.lift_ofNat]
  calc _ ≤ Cardinal.mk M * Cardinal.mk M * Cardinal.mk M := by gcongr
    _ = Cardinal.mk M := by rw [Cardinal.mul_eq_self hMinf, Cardinal.mul_eq_self hMinf]

/-- Engelking 2.3.15 (Hewitt-Marczewski-Pondiczery). If every factor `X s` of a family indexed by `S`
has density at most `m`, where `m` is an infinite cardinal, and the index set has size at most `2 ^ m`,
then the Tychonoff product `∏ X s` also has density at most `m`. -/
theorem density_pi_le_of_density_le {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (hX : ∀ s, density (X s) ≤ m) (hS : Cardinal.mk S ≤ (2 : Cardinal.{u}) ^ m) :
    density (∀ s, X s) ≤ m := by
  classical
  by_cases hall : ∀ s, Nonempty (X s)
  swap
  · -- Some factor is empty, so the product is empty and the empty set is dense in it.
    obtain ⟨s0, hs0⟩ := not_forall.1 hall
    have hempty : IsEmpty (X s0) := not_nonempty_iff.1 hs0
    exact density_le_iff.2 ⟨∅, fun x => (IsEmpty.false (x s0)).elim, by simp⟩
  -- A discrete index set `M` of cardinality `m`; each `X s` is covered by `M` through a dense set.
  obtain ⟨M, hM⟩ : ∃ M : Type u, Cardinal.mk M = m := ⟨m.out, Cardinal.mk_out m⟩
  have : Infinite M := Cardinal.infinite_iff.2 (hM ▸ hm)
  have c : M := Classical.arbitrary M
  -- Dense sets `A s` of cardinality at most `m`.
  choose A hAd hAc using fun s => density_le_iff.1 (hX s)
  have hAne : ∀ s, (A s).Nonempty := fun s => by
    have := hall s
    exact (hAd s).nonempty
  have hι : ∀ s, Nonempty (A s ↪ M) := fun s =>
    (Cardinal.le_def _ _).1 (by rw [hM]; exact hAc s)
  have ι : ∀ s, A s ↪ M := fun s => Classical.choice (hι s)
  -- Maps `g s : M → X s` whose range contains `A s`.
  obtain ⟨g, hg⟩ : ∃ g : ∀ s, M → X s, ∀ s (y : A s), g s (ι s y) = y.1 := by
    refine ⟨fun s m' => have := (hAne s).to_subtype; (Function.invFun (ι s) m').1, fun s y => ?_⟩
    have := (hAne s).to_subtype
    exact congrArg Subtype.val (Function.leftInverse_invFun (ι s).injective y)
  -- Points of `Set M` that are separated by a point of `M`.
  have hsepE : ∀ a b : Set M, a ≠ b → ∃ x : M, (x ∈ a ↔ x ∉ b) := by
    intro a b hab
    by_contra h
    apply hab
    ext x
    by_contra hne
    exact h ⟨x, by tauto⟩
  choose! sep hsep using hsepE
  -- Injection of the index set `S` into the subsets of `M`.
  have hS' : Cardinal.mk S ≤ Cardinal.mk (Set M) := by
    rw [Cardinal.mk_set, hM]
    exact hS
  have e : S ↪ Set M := Classical.choice ((Cardinal.le_def _ _).1 hS')
  -- The candidate dense set.
  obtain ⟨Ψ, hΨ⟩ : ∃ Ψ : Finset (Finset (M × Bool) × M) → ∀ s, X s,
      ∀ K s, Ψ K s = g s (hmpPoint c K (e s)) := ⟨fun K s => g s (hmpPoint c K (e s)), fun _ _ => rfl⟩
  refine density_le_iff.2 ⟨Set.range Ψ, ?_, ?_⟩
  swap
  · exact Cardinal.mk_range_le.trans ((hmp_card M).trans hM.le)
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨x, hxU⟩ := hne
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU x hxU
  -- Choose, for each factor, a point of `A s` (inside `u s` for `s ∈ I`).
  have hpt : ∀ s, ∃ a : X s, a ∈ A s ∧ (s ∈ I → a ∈ u s) := by
    intro s
    by_cases hs : s ∈ I
    · obtain ⟨a, haA, hau⟩ := (hAd s).exists_mem_open (hu s hs).1 ⟨x s, (hu s hs).2⟩
      exact ⟨a, haA, fun _ => hau⟩
    · obtain ⟨a, ha⟩ := hAne s
      exact ⟨a, ha, fun h => absurd h hs⟩
  choose a haA hau using hpt
  obtain ⟨mv, hmv⟩ : ∃ mv : ∀ s, M, ∀ s, g s (mv s) = a s :=
    ⟨fun s => ι s ⟨a s, haA s⟩, fun s => hg s ⟨a s, haA s⟩⟩
  -- Finitely many separating points for the points `e s`, `s ∈ I`.
  obtain ⟨Fp, hFp⟩ : ∃ Fp : Finset M, ∀ s s', s ∈ I → s' ∈ I → sep (e s) (e s') ∈ Fp :=
    ⟨(I ×ˢ I).image (fun p : S × S => sep (e p.1) (e p.2)), fun s s' hs hs' =>
      Finset.mem_image.2 ⟨(s, s'), Finset.mem_product.2 ⟨hs, hs'⟩, rfl⟩⟩
  -- The finite family of pieces determined by `I`.
  obtain ⟨K, hKmem⟩ : ∃ K : Finset (Finset (M × Bool) × M),
      ∀ q, q ∈ K ↔ ∃ s ∈ I, (Fp.image (fun x => (x, decide (x ∈ e s))), mv s) = q :=
    ⟨I.image (fun s => (Fp.image (fun x => (x, decide (x ∈ e s))), mv s)),
      fun q => Finset.mem_image⟩
  have hval : ∀ s ∈ I, hmpPoint c K (e s) = mv s := by
    intro s hs
    have hmem : (Fp.image (fun x => (x, decide (x ∈ e s))), mv s) ∈ K :=
      (hKmem _).2 ⟨s, hs, rfl⟩
    have hpt' : e s ∈ hmpPiece (Fp.image (fun x => (x, decide (x ∈ e s)))) := by
      simp only [hmpPiece, Set.mem_ofPred_eq]
      intro p hp
      obtain ⟨x, -, rfl⟩ := Finset.mem_image.1 hp
      simp
    refine hmpPoint_eq c K (e s) _ hmem hpt' ?_
    intro q hq hqt
    obtain ⟨s', hs', rfl⟩ := (hKmem q).1 hq
    have hss : s' = s := by
      by_contra hne
      have hne' : e s ≠ e s' := fun h => hne (e.injective h).symm
      have h1 := hqt
      simp only [hmpPiece, Set.mem_ofPred_eq] at h1
      have h2 : sep (e s) (e s') ∈ e s ↔ sep (e s) (e s') ∈ e s' := by
        simpa using h1 _ (Finset.mem_image.2 ⟨sep (e s) (e s'), hFp s s' hs hs', rfl⟩)
      have h3 := hsep _ _ hne'
      tauto
    subst hss
    rfl
  have hmemPi : Ψ K ∈ (I : Set S).pi u := by
    intro s hs
    rw [hΨ K s, hval s hs, hmv s]
    exact hau s hs
  exact ⟨Ψ K, hsub hmemPi, ⟨K, rfl⟩⟩

end Engelking

end I2_3_15

section I2_3_16

open Set Topology
namespace Engelking

universe u

/-- Engelking 2.3.16. Separability is a `𝔠`-multiplicative property: a Cartesian product of at most
`𝔠` separable spaces is separable. -/
theorem separable_isMMultiplicative_continuum :
    IsMMultiplicative (Cardinal.continuum.{u}) Separable := by
  intro S X _ hS hX
  -- Each factor has density at most `ℵ₀`, and `|S| ≤ 𝔠 = 2^ℵ₀`, so 2.3.15 applies with `m = ℵ₀`.
  have hcard : Cardinal.mk S ≤ (2 : Cardinal.{u}) ^ Cardinal.aleph0.{u} := by
    rw [Cardinal.two_power_aleph0]
    exact hS
  exact density_pi_le_of_density_le Cardinal.aleph0 le_rfl hX hcard

end Engelking

end I2_3_16

section I2_3_17

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.17, reduced form. The index set has cardinality at most `2 ^ m`; the finite
supports of the basic boxes give a subset `S0` of cardinality at most `2 ^ m`, and the density
theorem 2.3.15 yields a dense set `A` of size at most `m` in the product over `S0`. Each member of
the family contains a point of `A`, and disjointness makes these points distinct. -/
private theorem card_le_of_pairwise_disjoint_open_of_card_le_two_pow
    {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m) (hd : ∀ s, density (X s) ≤ m)
    {ι : Type u} (U : ι → Set (∀ s, X s))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disj : Pairwise fun t t' => Disjoint (U t) (U t'))
    (hι : Cardinal.mk ι ≤ (2 : Cardinal.{u}) ^ m) :
    Cardinal.mk ι ≤ m := by
  classical
  choose x hx using hU_nonempty
  choose I u hIu hsub using fun t => (isOpen_pi_iff.mp (hU_open t)) (x t) (hx t)
  set S0 : Set S := ⋃ t, ((I t : Finset S) : Set S) with hS0def
  have h3 : Cardinal.aleph0 ≤ (2 : Cardinal.{u}) ^ m := hm.trans (Cardinal.cantor m).le
  have hS0card : Cardinal.mk S0 ≤ (2 : Cardinal.{u}) ^ m := by
    have h1 : Cardinal.mk S0 ≤ Cardinal.mk ι * ⨆ t, Cardinal.mk ((I t : Finset S) : Set S) :=
      Cardinal.mk_iUnion_le _
    have h2 : (⨆ t, Cardinal.mk ((I t : Finset S) : Set S)) ≤ Cardinal.aleph0 :=
      ciSup_le' fun t => Cardinal.mk_le_aleph0_iff.2 (I t).countable_toSet
    calc Cardinal.mk S0 ≤ Cardinal.mk ι * Cardinal.aleph0 := h1.trans (mul_le_mul' le_rfl h2)
      _ ≤ (2 : Cardinal.{u}) ^ m * (2 : Cardinal.{u}) ^ m := mul_le_mul' hι h3
      _ = (2 : Cardinal.{u}) ^ m := Cardinal.mul_eq_self h3
  -- Theorem 2.3.15 applied to the product over the finite-support index set `S0`.
  obtain ⟨A, hA, hAcard⟩ := density_le_iff.mp
    (density_pi_le_of_density_le (S := S0) (X := fun s : S0 => X s.1) m hm
      (fun s => hd s.1) hS0card)
  -- The box in the `S0`-product corresponding to `U t`.
  have hJfin : ∀ t, ({s : S0 | s.1 ∈ I t}).Finite := fun t =>
    (I t).finite_toSet.preimage Subtype.val_injective.injOn
  have hBopen : ∀ t, IsOpen (Set.pi {s : S0 | s.1 ∈ I t} (fun s => u t s.1)) := fun t =>
    isOpen_set_pi (hJfin t) (fun s hs => (hIu t s.1 hs).1)
  have hBne : ∀ t, (Set.pi {s : S0 | s.1 ∈ I t} (fun s => u t s.1)).Nonempty := fun t =>
    ⟨fun s => x t s.1, Set.mem_pi.2 fun s hs => (hIu t s.1 hs).2⟩
  choose a ha haB using fun t => hA.exists_mem_open (hBopen t) (hBne t)
  have hinj : Function.Injective (fun t => (⟨a t, ha t⟩ : A)) := by
    intro t t' htt
    have hat : a t = a t' := congrArg Subtype.val htt
    by_contra hne
    let z : ∀ s, X s := fun s => if h : s ∈ S0 then a t ⟨s, h⟩ else x t s
    have hzU : ∀ τ, a τ = a t → z ∈ U τ := by
      intro τ hτ
      refine hsub τ (Set.mem_pi.2 ?_)
      intro s hs
      have hsS0 : s ∈ S0 := Set.mem_iUnion.2 ⟨τ, hs⟩
      have hzs : z s = a t ⟨s, hsS0⟩ := by simp [z, hsS0]
      rw [hzs]
      have hb : a t ∈ Set.pi {s : S0 | s.1 ∈ I τ} (fun s => u τ s.1) := by
        rw [← hτ]
        exact haB τ
      exact Set.mem_pi.1 hb ⟨s, hsS0⟩ hs
    exact Set.disjoint_left.mp (hU_disj hne) (hzU t rfl) (hzU t' hat.symm)
  exact (Cardinal.mk_le_of_injective hinj).trans hAcard

/-- Engelking 2.3.17. Let `m` be an infinite cardinal such that every factor `X_s` of a Cartesian
product has density at most `m`. Then any family of pairwise disjoint non-empty open subsets of the
product has cardinality at most `m`. Here the family is indexed by `T`, and its cardinality is
`Cardinal.mk T`. -/
theorem pairwise_disjoint_open_card_le_of_density_le {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (hd : ∀ s, density (X s) ≤ m) {T : Type u} (U : T → Set (∀ s, X s))
    (hU_open : ∀ t, IsOpen (U t)) (hU_nonempty : ∀ t, (U t).Nonempty)
    (hU_disj : Pairwise fun t t' => Disjoint (U t) (U t')) :
    Cardinal.mk T ≤ m := by
  classical
  by_contra hlt
  have hlt' : m < Cardinal.mk T := not_le.mp hlt
  -- Without loss of generality the index set has size at most `2 ^ m`: pass to a subfamily of
  -- size `min |T| (2 ^ m)`, which still exceeds `m`.
  have hlt2 : m < min (Cardinal.mk T) ((2 : Cardinal.{u}) ^ m) :=
    lt_min hlt' (Cardinal.cantor m)
  obtain ⟨p, hp⟩ := Cardinal.le_mk_iff_exists_set.mp
    (min_le_left (Cardinal.mk T) ((2 : Cardinal.{u}) ^ m))
  have hι : Cardinal.mk p ≤ (2 : Cardinal.{u}) ^ m := by
    rw [hp]
    exact min_le_right _ _
  have hle := card_le_of_pairwise_disjoint_open_of_card_le_two_pow hm hd
    (fun t : p => U t.1) (fun t => hU_open t.1) (fun t => hU_nonempty t.1)
    (fun t t' htt => hU_disj (fun h => htt (Subtype.ext h))) hι
  rw [hp] at hle
  exact absurd hle (not_le.mpr hlt2)

end Engelking

end I2_3_17

section I2_3_18

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.18. In a Cartesian product of separable spaces, every family of pairwise disjoint
non-empty open sets is countable. The family is indexed by `ι`, and the conclusion is that `ι` is
countable (counting by index, as in D1). -/
theorem countable_index_of_pairwise_disjoint_nonempty_open_in_separable_pi
    {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, Separable (X s))
    {ι : Type u} (U : ι → Set (∀ s, X s))
    (hopen : ∀ i, IsOpen (U i))
    (hne : ∀ i, (U i).Nonempty)
    (hdisj : Pairwise fun i j => Disjoint (U i) (U j)) :
    Countable ι := by
  -- Separable factors have density at most ℵ₀, so 2.3.17 with `m = ℵ₀` bounds `#ι` by ℵ₀.
  have hd : ∀ s, density (X s) ≤ Cardinal.aleph0 := fun s => hX s
  have h := pairwise_disjoint_open_card_le_of_density_le (le_refl Cardinal.aleph0) hd U hopen hne
    hdisj
  exact Cardinal.mk_le_aleph0_iff.mp h

end Engelking

end I2_3_18

section I2_3_2

open Set Topology

namespace Engelking

universe u

/-- The natural bijection between the product of the subspaces `A s` and the set `∏ A s`
inside the Cartesian product. It is the identity on coordinates. -/
private def piSubtypeEquiv {S : Type u} {X : S → Type u} (A : ∀ s, Set (X s)) :
    (∀ s, ↥(A s)) ≃ ↥(Set.pi univ A) where
  toFun x := ⟨fun s => (x s : X s), fun s _ => (x s).2⟩
  invFun y := fun s => ⟨y.1 s, y.2 s (Set.mem_univ s)⟩
  left_inv := fun _ => rfl
  right_inv := fun _ => Subtype.ext rfl

/-- Engelking 2.3.2. For a family of subspaces `A s ⊆ X s`, the Cartesian product of the subspaces
`A s` (with the product topology) and the subspace `∏ A s` of the Cartesian product `∏ X s`
(with the subspace topology) carry the same topology on the common underlying set. The statement
asserts a homeomorphism between the two spaces that sends each point to itself, which is the same
as equality of the two topologies on that set. -/
theorem product_of_subspaces_homeomorph_subspace_of_product {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (A : ∀ s, Set (X s)) :
    ∃ e : (∀ s, ↥(A s)) ≃ₜ ↥(Set.pi univ A),
      ∀ x : ∀ s, ↥(A s), (e x : ∀ s, X s) = fun s => (x s : X s) := by
  -- The underlying bijection is continuous, and the map to the ambient product is an
  -- inducing map (a product of subspace inclusions), so the bijection is inducing as well.
  have hcont : Continuous (piSubtypeEquiv A) :=
    Continuous.subtype_mk
      (continuous_pi fun s => continuous_subtypeVal.comp (continuous_apply s)) _
  have hind : IsInducing (piSubtypeEquiv A) := by
    refine IsInducing.of_comp hcont continuous_subtypeVal ?_
    exact IsInducing.piMap fun s => IsInducing.subtypeVal
  exact ⟨(piSubtypeEquiv A).toHomeomorphOfIsInducing hind, fun x => rfl⟩

end Engelking

end I2_3_2

section I2_3_23

open Set Topology

namespace Engelking

universe u

/-- A discrete space is Tychonoff: the indicator of a point is a continuous function. -/
private theorem isTychonoff_of_discrete (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    IsTychonoff X := by
  classical
  refine ⟨inferInstance, fun x F _ hx => ?_⟩
  refine ⟨fun y => if y = x then 0 else 1, _root_.continuous_of_discreteTopology, by simp, ?_⟩
  intro y hy
  have hyx : y ≠ x := fun h => hx (h ▸ hy)
  simp [hyx]

/-- The weight of a discrete space is its cardinality. -/
private theorem weight_of_discrete (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    weight X = Cardinal.mk X := by
  apply le_antisymm
  · have hB : IsBase (Set.range fun x : X => ({x} : Set X)) := by
      refine ⟨?_, fun V _ _ => ⟨(fun x => ({x} : Set X)) '' V, ?_, ?_⟩⟩
      · rintro _ ⟨x, rfl⟩
        exact isOpen_discrete _
      · rintro _ ⟨x, _, rfl⟩
        exact ⟨x, rfl⟩
      · ext y
        simp
    exact (weight_le_mk hB).trans Cardinal.mk_range_le
  · obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
    have hsing : ∀ x : X, ({x} : Set X) ∈ B := by
      intro x
      obtain ⟨A, hAB, hA⟩ := hB.2 {x} (isOpen_discrete _) (Set.singleton_nonempty x)
      have hxA : x ∈ ⋃₀ A := by
        rw [← hA]
        exact Set.mem_singleton x
      obtain ⟨U, hUA, hxU⟩ := Set.mem_sUnion.1 hxA
      have hUsub : U ⊆ {x} := by
        rw [hA]
        exact Set.subset_sUnion_of_mem hUA
      have hU : U = {x} := Set.Subset.antisymm hUsub (Set.singleton_subset_iff.2 hxU)
      have := hAB hUA
      rwa [hU] at this
    have hinj : Function.Injective (fun x : X => (⟨{x}, hsing x⟩ : B)) := fun x y h => by
      have := congrArg Subtype.val h
      exact Set.singleton_injective this
    rw [← hcard]
    exact Cardinal.mk_le_of_injective hinj

/-- A continuous injection cannot increase the weight: pulling back a base of the target along
an embedding gives a base of the source. -/
private theorem weight_le_of_isEmbedding_I2_3_23 {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

/-- A Tychonoff space of weight at most `m` carries a family of continuous functions to `I`,
indexed by `m.out`, that separates points and closed sets. Following the book, take the
functionally open sets `{g ≠ 0}` as a base, extract a sub-base of size at most `m` (1.1.15),
and index the functions by it. -/
private theorem exists_family_of_isTychonoff {Y : Type u} [TopologicalSpace Y] {m : Cardinal.{u}}
    (hT : IsTychonoff Y) (hw : weight Y ≤ m) :
    ∃ f : m.out → Y → unitInterval, (∀ s, Continuous (f s)) ∧
      FamilySeparatesPoints f ∧ FamilySeparatesPointsAndClosedSets f := by
  obtain ⟨hT1, hTy⟩ := hT
  have _h1 := hT1
  -- The functionally open sets form a base.
  let Fn : Set (Set Y) := {U | ∃ g : Y → unitInterval, Continuous g ∧ U = {y | g y ≠ 0}}
  have hFn : IsBase Fn := by
    rw [isBase_iff_forall_isNbhd]
    refine ⟨?_, ?_⟩
    · rintro _ ⟨g, hg, rfl⟩
      exact (isOpen_ne (x := (0 : unitInterval))).preimage hg
    · intro x V hxV
      obtain ⟨f, hf, hfx, hf1⟩ := hTy x Vᶜ hxV.1.isClosed_compl (fun h => h hxV.2)
      refine ⟨{y | unitInterval.symm (f y) ≠ 0},
        ⟨fun y => unitInterval.symm (f y), unitInterval.continuous_symm.comp hf, rfl⟩, ?_, ?_⟩
      · show unitInterval.symm (f x) ≠ 0
        rw [hfx, unitInterval.symm_zero]
        exact one_ne_zero
      · intro y hy
        by_contra hyV
        have h1 : f y = 1 := hf1 y hyV
        have hy' : unitInterval.symm (f y) ≠ 0 := hy
        rw [h1, unitInterval.symm_one] at hy'
        exact hy' rfl
  obtain ⟨B₀, hB₀, hcard, hsub⟩ := exists_isBase_subset_card_le_of_weight_le hw hFn
  have hG : ∀ U ∈ B₀, ∃ g : Y → unitInterval, Continuous g ∧ U = {y | g y ≠ 0} :=
    fun U hU => hsub hU
  choose! g hgc hgU using hG
  -- An injection of the base into the index set `m.out`.
  have hle : Cardinal.mk B₀ ≤ Cardinal.mk m.out := hcard.trans (Cardinal.mk_out m).ge
  obtain ⟨ι⟩ := (Cardinal.le_def _ _).1 hle
  let fam : m.out → Y → unitInterval :=
    Function.extend ι (fun U : B₀ => g U.1) (fun _ => fun _ => 0)
  have hfam : ∀ (U : Set Y) (hU : U ∈ B₀), fam (ι ⟨U, hU⟩) = g U :=
    fun U hU => Function.Injective.extend_apply ι.injective _ _ _
  have hcont : ∀ s, Continuous (fam s) := by
    intro s
    by_cases hs : ∃ U : B₀, ι U = s
    · rcases hs with ⟨⟨U, hU⟩, rfl⟩
      rw [hfam U hU]
      exact hgc U hU
    · rw [show fam s = fun _ => 0 from Function.extend_apply' _ _ _ hs]
      exact continuous_const
  have hsepc : FamilySeparatesPointsAndClosedSets (Y := fun _ : m.out => unitInterval) fam := by
    intro x F hF hxF
    obtain ⟨U, hUB, hxU, hUF⟩ := (isBase_iff_forall_isNbhd.1 hB₀).2 x Fᶜ
      ⟨hF.isOpen_compl, hxF⟩
    have hx0 : g U x ≠ 0 := by
      have h := hxU
      rw [hgU U hUB] at h
      exact h
    refine ⟨ι ⟨U, hUB⟩, ?_⟩
    rw [hfam U hUB]
    intro hmem
    have hsub0 : g U '' F ⊆ {0} := by
      rintro _ ⟨y, hyF, rfl⟩
      rw [Set.mem_singleton_iff]
      by_contra hne
      have hyU : y ∈ U := by
        rw [hgU U hUB]
        exact hne
      exact hUF hyU hyF
    have h0 := closure_minimal hsub0 isClosed_singleton hmem
    exact hx0 (Set.mem_singleton_iff.1 h0)
  have hsep : FamilySeparatesPoints (Y := fun _ : m.out => unitInterval) fam := by
    intro x y hxy
    obtain ⟨s, hs⟩ := hsepc x {y} isClosed_singleton
      (fun h => hxy (Set.mem_singleton_iff.1 h))
    refine ⟨s, fun h => hs ?_⟩
    rw [Set.image_singleton, h]
    exact subset_closure (Set.mem_singleton _)
  exact ⟨fam, hcont, hsep, hsepc⟩

/-- Engelking 2.3.23. For an infinite cardinal `m`, the Tychonoff cube `I^m` is a Tychonoff space. -/
theorem isTychonoff_tychonoffCube (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsTychonoff (TychonoffCube m) := by
  have _unused := hm
  exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 2.3.23. For an infinite cardinal `m`, every Tychonoff space of weight `m` embeds
in the Tychonoff cube `I^m`. -/
theorem isEmbeddableIn_tychonoffCube (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (Y : Type u) [TopologicalSpace Y] (hY : IsTychonoffOfWeight m Y) :
    IsEmbeddableIn Y (TychonoffCube m) := by
  have _unused := hm
  obtain ⟨hT, hw⟩ := hY
  obtain ⟨fam, hcont, hsep, hsepc⟩ := exists_family_of_isTychonoff hT hw.le
  unfold IsEmbeddableIn
  exact ⟨diagonalMap fam, isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets fam hcont
    hsep hsepc⟩

/-- Engelking 2.3.23. For an infinite cardinal `m`, the Tychonoff cube `I^m` has weight exactly `m`. -/
theorem weight_tychonoffCube (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    weight (TychonoffCube m) = m := by
  apply le_antisymm
  · have hwU : weight (ULift.{u} unitInterval) ≤ Cardinal.aleph0 :=
      secondCountable_iff.2 inferInstance
    have hcube : weight (TychonoffCube m) ≤ weight (m.out → ULift.{u} unitInterval) :=
      weight_le_of_isEmbedding_I2_3_23 (Homeomorph.piCongrRight
        (fun _ : m.out => (Homeomorph.ulift.{u, 0} (X := unitInterval)).symm)).isEmbedding
    have hP : weight (m.out → ULift.{u} unitInterval) ≤ m :=
      weight_pi_le_of_forall_weight_le (X := fun _ : m.out => ULift.{u} unitInterval) hm
        (fun _ => hwU.trans hm) (Cardinal.mk_out m).le
    exact hcube.trans hP
  · let _inst : TopologicalSpace m.out := ⊥
    have _disc : DiscreteTopology m.out := ⟨rfl⟩
    have hD : IsTychonoff m.out ∧ weight m.out = m :=
      ⟨isTychonoff_of_discrete m.out, by rw [weight_of_discrete, Cardinal.mk_out]⟩
    obtain ⟨f, hf⟩ := isEmbeddableIn_tychonoffCube m hm m.out hD
    exact (le_of_eq hD.2.symm).trans (weight_le_of_isEmbedding_I2_3_23 hf)
/-- Engelking 2.3.23. For an infinite cardinal `m`, the Tychonoff cube `I^m` is universal for the
Tychonoff spaces of weight `m`. -/
theorem tychonoffCube_isUniversalFor (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsUniversalFor (IsTychonoffOfWeight m) (TychonoffCube m) := by
  unfold IsUniversalFor
  refine And.intro (And.intro (isTychonoff_tychonoffCube m hm) (weight_tychonoffCube m hm)) ?_
  intro Y _ hY
  exact isEmbeddableIn_tychonoffCube m hm Y hY

end Engelking

end I2_3_23

section I2_3_27

open Set Topology

namespace Engelking

/-- Engelking 2.3.27. If the Cartesian product `∏_{s∈S} f_s` of a family of mappings
`f_s : X_s → Y_s`, with every `X_s` nonempty, is a closed mapping, then each `f_s` is a closed
mapping. -/
theorem isClosedMapping_of_isClosedMapping_productMap {S : Type*} {X Y : S → Type*}
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)]
    (hX : ∀ s, Nonempty (X s)) {f : ∀ s, X s → Y s}
    (hf : IsClosedMapping (productMap f)) :
    ∀ s, IsClosedMapping (f s) := by
  classical
  intro s0
  unfold IsClosedMapping at hf ⊢
  -- continuity of the factor `f s0`, read off from the continuous product map
  have hcont : Continuous (f s0) := by
    let c : ∀ s, X s := fun s => (hX s).some
    have h1 : Continuous fun x : X s0 => productMap f (Function.update c s0 x) :=
      hf.1.comp (continuous_const.update s0 continuous_id)
    have h2 : (fun x : X s0 => productMap f (Function.update c s0 x) s0) = f s0 :=
      funext fun x => by simp [productMap]
    rw [← h2]
    exact (continuous_apply s0).comp h1
  refine ⟨hcont, fun F hFc => ?_⟩
  by_cases hF : F = ∅
  · subst hF
    simp
  -- the closed box which is `F` in the coordinate `s0` and the whole space elsewhere
  set D : ∀ s, Set (X s) := Function.update (fun s => (univ : Set (X s))) s0 F with hDdef
  have hD0 : D s0 = F := by simp [hDdef]
  have hDne : ∀ s, (D s).Nonempty := by
    intro s
    by_cases h : s = s0
    · rw [h, hD0]
      exact Set.ne_empty_iff_nonempty.1 hF
    · rw [hDdef, Function.update_of_ne h]
      exact ⟨(hX s).some, mem_univ _⟩
  have hDc : ∀ s, IsClosed (D s) := by
    intro s
    by_cases h : s = s0
    · rw [h, hD0]
      exact hFc
    · rw [hDdef, Function.update_of_ne h]
      exact isClosed_univ
  -- the image of the box under the product map is the box of images
  have himg : productMap f '' (univ.pi D) = univ.pi (fun s => f s '' D s) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩ s _
      exact ⟨x s, hx s (mem_univ s), rfl⟩
    · intro hy
      choose g hgD hgy using fun s => hy s (mem_univ s)
      exact ⟨g, fun s _ => hgD s, funext fun s => hgy s⟩
  have hclosed : IsClosed (univ.pi (fun s => f s '' D s)) := by
    rw [← himg]
    exact hf.2 _ (isClosed_set_pi fun s _ => hDc s)
  have hA : ∀ s, f s '' D s ≠ ∅ := fun s => ((hDne s).image (f s)).ne_empty
  have key := (isClosed_pi_iff_forall_isClosed _ hA).1 hclosed s0
  rwa [hD0] at key

end Engelking

end I2_3_27

section I2_3_34

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.3.34. A net in a Cartesian product converges to a point of the product if and
only if each coordinate net (the image of the net under the projection to that factor)
converges to the corresponding coordinate of the point. -/
theorem isLimit_pi_iff_forall_isLimit_eval {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (T : Net.{u, v} (∀ s, X s)) (x : ∀ s, X s) :
    T.IsLimit x ↔ ∀ s, (Net.map (fun y : (∀ s, X s) => y s) T).IsLimit (x s) := by
  -- Convergence of nets is convergence along `atTop`; in a product this is coordinatewise
  -- convergence, which is Mathlib's `tendsto_pi_nhds`.
  rw [Net.isLimit_iff_tendsto, tendsto_pi_nhds]
  refine forall_congr' fun s => ?_
  rw [Net.isLimit_iff_tendsto]
  rfl

end Engelking

end I2_3_34

section I2_3_35

open Set Topology

namespace Engelking

universe u v

/-- Helper for 2.3.35: if the coordinate image of some member `A` of an Engelking filter `F` lies
in `B`, then `B` is a member of the family of coordinate images. The witness is
`A ∪ p_s⁻¹(B)`, whose coordinate image is exactly `B`. -/
private theorem mem_image_family_of_subset {S : Type v} {X : S → Type u}
    {F : Set (Set (∀ t, X t))} (hF : IsEFilter F) (s : S) {A : Set (∀ t, X t)} (hA : A ∈ F)
    {B : Set (X s)} (hAB : (fun y : ∀ t, X t => y s) '' A ⊆ B) :
    B ∈ (fun A : Set (∀ t, X t) => (fun y : ∀ t, X t => y s) '' A) '' F := by
  classical
  have hne : A.Nonempty :=
    Set.ne_empty_iff_nonempty.1 (fun h => IsFilterIn.empty_notMem hF (h ▸ hA))
  obtain ⟨y0, hy0⟩ := hne
  refine ⟨A ∪ (fun y : ∀ t, X t => y s) ⁻¹' B,
    IsFilterIn.superset_mem hF A hA _ (mem_univ _) subset_union_left, ?_⟩
  ext b
  constructor
  · rintro ⟨y, hy | hy, rfl⟩
    · exact hAB ⟨y, hy, rfl⟩
    · exact hy
  · intro hb
    exact ⟨Function.update y0 s b, Or.inr (by simpa using hb), by simp⟩

/-- Engelking 2.3.35. The family of coordinate images `{p_s(F) : F ∈ 𝓕}` of an Engelking
filter `𝓕` on a Cartesian product is an Engelking filter on the factor `X s`. -/
theorem isEFilter_image_eval {S : Type v} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {F : Set (Set (∀ s, X s))} (hF : IsEFilter F) (s : S) :
    IsEFilter ((fun A : Set (∀ t, X t) => (fun y : ∀ t, X t => y s) '' A) '' F) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rintro B ⟨A, -, rfl⟩
    exact mem_univ _
  · obtain ⟨A, hA⟩ := IsFilterIn.nonempty hF
    exact ⟨_, A, hA, rfl⟩
  · rintro ⟨A, hA, hAe⟩
    simp only [Set.image_eq_empty] at hAe
    exact IsFilterIn.empty_notMem hF (hAe ▸ hA)
  · rintro _ ⟨A₁, h₁, rfl⟩ _ ⟨A₂, h₂, rfl⟩
    exact mem_image_family_of_subset hF s (IsFilterIn.inter_mem hF A₁ h₁ A₂ h₂)
      (Set.image_inter_subset _ _ _)
  · rintro B ⟨A, hA, rfl⟩ _ _ hsub
    exact mem_image_family_of_subset hF s hA hsub

/-- Engelking 2.3.35. An Engelking filter `𝓕` on a Cartesian product converges to a point `x`
if and only if, for every coordinate `s`, the coordinate filter `{p_s(F) : F ∈ 𝓕}` converges to
the coordinate `x s`. -/
theorem isFilterLimit_iff_forall_isFilterLimit_image_eval {S : Type v} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {F : Set (Set (∀ s, X s))} (hF : IsEFilter F)
    (x : ∀ s, X s) :
    IsFilterLimit F x ↔ ∀ s, IsFilterLimit
      ((fun A : Set (∀ t, X t) => (fun y : ∀ t, X t => y s) '' A) '' F) (x s) := by
  -- A set `B` is a coordinate-image member exactly when its preimage lies in `F`.
  have hmem : ∀ (s : S) (B : Set (X s)),
      B ∈ (fun A : Set (∀ t, X t) => (fun y : ∀ t, X t => y s) '' A) '' F ↔
        (fun y : ∀ t, X t => y s) ⁻¹' B ∈ F := by
    intro s B
    constructor
    · rintro ⟨A, hA, rfl⟩
      refine IsFilterIn.superset_mem hF A hA _ (mem_univ _) ?_
      exact fun y hy => ⟨y, hy, rfl⟩
    · intro hB
      exact mem_image_family_of_subset hF s hB (Set.image_preimage_subset _ _)
  unfold IsFilterLimit
  constructor
  · intro hx s V hV
    rw [hmem]
    exact hx _ ⟨hV.1.preimage (continuous_apply s), hV.2⟩
  · intro hx U hU
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU.1 x hU.2
    have hmemI : ∀ a ∈ I, (fun y : ∀ t, X t => y a) ⁻¹' u a ∈ F := fun a ha =>
      (hmem a (u a)).1 (hx a (u a) ⟨(hu a ha).1, (hu a ha).2⟩)
    have hint : (⋂ a ∈ (I : Set S), (fun y : ∀ t, X t => y a) ⁻¹' u a) ∈ hF.toFilter :=
      (Filter.biInter_mem I.finite_toSet).2 fun a ha => hF.mem_toFilter.2 (hmemI a ha)
    refine IsFilterIn.superset_mem hF _ (hF.mem_toFilter.1 hint) U (mem_univ _) ?_
    intro y hy
    exact hsub (fun a ha => Set.mem_iInter₂.1 hy a ha)

end Engelking

end I2_3_35

section I2_3_36

open Set Topology

namespace Engelking

/-- Engelking 2.3.36 (local construction). The set `S` regarded as a discrete space `D(𝔪)`,
the underlying type of the example's discrete spaces. -/
-- LOCAL DEF
def DiscreteCopy (S : Type) : Type := S

/-- Engelking 2.3.36 (local construction). The discrete topology on `DiscreteCopy S`. -/
-- LOCAL DEF
instance discreteCopyTopology (S : Type) : TopologicalSpace (DiscreteCopy S) := ⊥

/-- Engelking 2.3.36 (local construction). Engelking's one-point space `A(𝔪)` over a set `S`
of cardinality `𝔪`: the Alexandroff extension of the discrete space on `S`, realised as Mathlib's
`OnePoint` of the discrete space. Its accumulation point is `OnePoint.infty`. -/
-- LOCAL DEF
abbrev AlexOfDiscrete (S : Type) : Type := OnePoint (DiscreteCopy S)

/-- Engelking 2.3.36 (local construction). The subspace `Z = X × Y \ {(x₀, y₀)}` of
`X × Y`, where `X = A(ℵ₀)`, `Y = A(𝔠)` and `x₀`, `y₀` are their accumulation points
`OnePoint.infty`. Here `X` is `AlexOfDiscrete ℕ` and `Y` is `AlexOfDiscrete ℝ`. -/
-- LOCAL DEF
def exampleZ : Set (AlexOfDiscrete ℕ × AlexOfDiscrete ℝ) :=
  {(OnePoint.infty, OnePoint.infty)}ᶜ

instance discreteCopy_discreteTopology (S : Type) : DiscreteTopology (DiscreteCopy S) :=
  ⟨rfl⟩

/-- Auxiliary: a point of `Z` is any pair except `(∞, ∞)`. -/
private theorem mem_exampleZ_iff {a : AlexOfDiscrete ℕ} {b : AlexOfDiscrete ℝ} :
    (a, b) ∈ exampleZ ↔ ¬ (a = OnePoint.infty ∧ b = OnePoint.infty) := by
  simp [exampleZ, Prod.ext_iff]

/-- Auxiliary: a neighbourhood of the accumulation point of a one-point space over a discrete
set misses only finitely many points of the set. -/
private theorem finite_not_mem_of_isOpen {S : Type} {Q : Set (AlexOfDiscrete S)}
    (hQ : IsOpen Q) (h : (OnePoint.infty : AlexOfDiscrete S) ∈ Q) :
    {s : S | OnePoint.some (s : DiscreteCopy S) ∉ Q}.Finite :=
  ((OnePoint.isOpen_iff_of_mem h).1 hQ).2.finite_of_discrete

/-- Engelking 2.3.36. The Cartesian product `A(ℵ₀) × A(𝔠)` is a normal space. -/
theorem isNormalSpace_prod_alexOfDiscrete :
    IsNormalSpace (AlexOfDiscrete ℕ × AlexOfDiscrete ℝ) := by
  rw [isNormalSpace_iff_t4Space]
  infer_instance

/-- Engelking 2.3.36. The subspace `Z = X × Y \ {(x₀, y₀)}` of `A(ℵ₀) × A(𝔠)` is not normal. -/
theorem not_isNormalSpace_exampleZ : ¬ IsNormalSpace ↥exampleZ := by
  rintro ⟨-, hN⟩
  -- The two disjoint closed sets: the points over the accumulation point of `Y`, and those
  -- over the accumulation point of `X`.
  have hAc : IsClosed {z : ↥exampleZ | z.1.2 = OnePoint.infty} :=
    isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  have hBc : IsClosed {z : ↥exampleZ | z.1.1 = OnePoint.infty} :=
    isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  have hdisj : {z : ↥exampleZ | z.1.2 = OnePoint.infty} ∩
      {z : ↥exampleZ | z.1.1 = OnePoint.infty} = ∅ := by
    ext z
    simp only [Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false,
      not_and]
    intro h1 h2
    exact (mem_exampleZ_iff (a := z.1.1) (b := z.1.2)).1 z.2 ⟨h2, h1⟩
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hN _ _ hAc hBc hdisj
  obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 hU
  obtain ⟨O', hO', hOV⟩ := isOpen_induced_iff.1 hV
  have memU : ∀ z : ↥exampleZ, z ∈ U ↔ z.1 ∈ O := fun z => by rw [← hOU]; rfl
  have memV : ∀ z : ↥exampleZ, z ∈ V ↔ z.1 ∈ O' := fun z => by rw [← hOV]; rfl
  -- Every point `(x, ∞)` with `x` finite lies in `U`.
  have hA_mem : ∀ x : ℕ, (OnePoint.some (x : DiscreteCopy ℕ), OnePoint.infty) ∈ O := by
    intro x
    have hzZ : (OnePoint.some (x : DiscreteCopy ℕ), (OnePoint.infty : AlexOfDiscrete ℝ)) ∈
        exampleZ := mem_exampleZ_iff.2 fun h => OnePoint.coe_ne_infty _ h.1
    have hmem := hAU (show (⟨_, hzZ⟩ : ↥exampleZ) ∈ {z : ↥exampleZ | z.1.2 = OnePoint.infty}
      from rfl)
    exact (memU _).1 hmem
  choose u v hu hv hxu hyv hsub using
    fun x : ℕ => isOpen_prod_iff.1 hO _ _ (hA_mem x)
  -- The finitely many bad points of each `v x` form a countable set; pick `y` outside it.
  have hfin : ∀ x : ℕ, {s : ℝ | OnePoint.some (s : DiscreteCopy ℝ) ∉ v x}.Finite :=
    fun x => finite_not_mem_of_isOpen (hv x) (hyv x)
  have hcount : (⋃ x : ℕ, {s : ℝ | OnePoint.some (s : DiscreteCopy ℝ) ∉ v x}).Countable :=
    Set.countable_iUnion fun x => (hfin x).countable
  obtain ⟨y, hy⟩ : ∃ y : ℝ, y ∉ ⋃ x : ℕ, {s : ℝ | OnePoint.some (s : DiscreteCopy ℝ) ∉ v x} := by
    by_contra hcon
    simp only [not_exists, not_not] at hcon
    exact Cardinal.not_countable_real (Set.Countable.mono (fun t _ => hcon t) hcount)
  have hyv' : ∀ x : ℕ, (OnePoint.some (y : DiscreteCopy ℝ)) ∈ v x := by
    intro x
    by_contra h
    exact hy (Set.mem_iUnion.2 ⟨x, h⟩)
  -- Hence the whole "row" over `y` lies in `O`, i.e. in `U`.
  have hrowO : ∀ x : ℕ,
      (OnePoint.some (x : DiscreteCopy ℕ), OnePoint.some (y : DiscreteCopy ℝ)) ∈ O :=
    fun x => hsub x (Set.mk_mem_prod (hxu x) (hyv' x))
  -- The point `(∞, y)` lies in `V`; a neighbourhood of it in `V` meets the row over `y`.
  have hzB : (OnePoint.infty, OnePoint.some (y : DiscreteCopy ℝ)) ∈ exampleZ :=
    mem_exampleZ_iff.2 fun h => OnePoint.coe_ne_infty _ h.2
  have hBy := hBV (show (⟨_, hzB⟩ : ↥exampleZ) ∈ {z : ↥exampleZ | z.1.1 = OnePoint.infty}
    from rfl)
  obtain ⟨u', v', hu', hv', hinf, hyy, hsub'⟩ :=
    isOpen_prod_iff.1 hO' _ _ ((memV _).1 hBy)
  have hfin' := finite_not_mem_of_isOpen hu' hinf
  obtain ⟨x, hx⟩ : ∃ x : ℕ, OnePoint.some (x : DiscreteCopy ℕ) ∈ u' := by
    by_contra hcon
    simp only [not_exists] at hcon
    exact Set.infinite_univ (hfin'.subset fun t _ => hcon t)
  have hzZ : (OnePoint.some (x : DiscreteCopy ℕ), OnePoint.some (y : DiscreteCopy ℝ)) ∈
      exampleZ := mem_exampleZ_iff.2 fun h => OnePoint.coe_ne_infty _ h.1
  have hboth : (⟨_, hzZ⟩ : ↥exampleZ) ∈ U ∩ V :=
    ⟨(memU _).2 (hrowO x), (memV _).2 (hsub' (Set.mk_mem_prod hx hyy))⟩
  rw [hUV] at hboth
  simp at hboth

/-- Engelking 2.3.36. Normality is not a hereditary property: some subspace of the normal
space `A(ℵ₀) × A(𝔠)` is not normal. -/
theorem not_isHereditary_isNormalSpace' : ¬ IsHereditary.{0} IsNormalSpace := by
  intro h
  exact not_isNormalSpace_exampleZ (h _ isNormalSpace_prod_alexOfDiscrete exampleZ)

end Engelking

end I2_3_36

section I2_3_37

open Set Topology

namespace Engelking

universe u

/-- A neighbourhood `U` of `x` in a subspace `Y` of a product of two-point spaces contains a
"cylinder" at `x`: the points agreeing with `x` on some finite set of coordinates. -/
private theorem cylinder_of_isNbhd {ι : Type u} {Y : Set (ι → TwoPoint)} (x : Y) (U : Set Y)
    (hU : IsNbhd x U) :
    ∃ F : Finset ι, ∀ y : Y, (∀ s ∈ F, (y : ι → TwoPoint) s = (x : ι → TwoPoint) s) → y ∈ U := by
  obtain ⟨hUo, hxU⟩ := hU
  obtain ⟨W, hW, hWU⟩ := isOpen_induced_iff.1 hUo
  have hx : (x : ι → TwoPoint) ∈ W := by
    rw [← hWU] at hxU
    exact hxU
  obtain ⟨I, v, hv, hsub⟩ := isOpen_pi_iff.1 hW _ hx
  refine ⟨I, fun y hy => ?_⟩
  rw [← hWU]
  apply hsub
  intro a ha
  rw [hy a (Finset.mem_coe.1 ha)]
  exact (hv a (Finset.mem_coe.1 ha)).2

/-- The set of points that agree with `x0` on the finite set `F` and differ from it at `s0`
is open in the Cantor cube. -/
private theorem isOpen_cyl_ne {ι : Type u} (F : Finset ι) (x0 : ι → TwoPoint) (s0 : ι) :
    IsOpen {y : ι → TwoPoint | (∀ s ∈ F, y s = x0 s) ∧ y s0 ≠ x0 s0} := by
  have h1 : IsOpen {y : ι → TwoPoint | ∀ s ∈ F, y s = x0 s} := by
    have h : {y : ι → TwoPoint | ∀ s ∈ F, y s = x0 s} =
        ⋂ s ∈ F, (fun y : ι → TwoPoint => y s) ⁻¹' {x0 s} := by
      ext y
      simp
    rw [h]
    exact isOpen_biInter_finset fun s _ =>
      IsOpen.preimage (continuous_apply s) (isOpen_discrete _)
  have h2 : IsOpen ((fun y : ι → TwoPoint => y s0) ⁻¹' {x0 s0}ᶜ) :=
    IsOpen.preimage (continuous_apply s0) (isOpen_discrete _)
  exact h1.inter h2

/-- Any two-point space has a point different from a given one. -/
private theorem twoPoint_exists_ne (a : TwoPoint) : ∃ t : TwoPoint, t ≠ a := by
  by_cases h : a = (true : TwoPoint)
  · exact ⟨false, fun h' => Bool.false_ne_true (h'.trans h)⟩
  · exact ⟨true, fun h' => h h'.symm⟩

/-- Engelking 2.3.37. Let `X` be a countable dense subspace of the Cantor cube `D^𝔠`, the
product of `𝔠` copies of the two-point discrete space. Then every point of `X` has character
greater than `ℵ₀` in `X`, so `X` is not first-countable at any of its points. -/
theorem aleph0_lt_charAt_of_countable_dense_subset_cantorCube
    (X : Set (CantorCube.{u} Cardinal.continuum.{u}))
    (hX : X.Countable) (hdense : Dense X) :
    ∀ x : X, Cardinal.aleph0 < charAt x := by
  have _hXcount : X.Countable := hX
  intro x
  by_contra hle
  rw [not_lt] at hle
  obtain ⟨B, hB, hcard⟩ := charAt_le_iff.1 hle
  have hBc : B.Countable := Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hcard)
  -- every member of the base contains a cylinder at `x`
  have hF : ∀ U ∈ B, ∃ F : Finset (Cardinal.continuum.{u}).out, ∀ y : X,
      (∀ s ∈ F, (y : CantorCube.{u} Cardinal.continuum.{u}) s =
        (x : CantorCube.{u} Cardinal.continuum.{u}) s) → y ∈ U :=
    fun U hU => cylinder_of_isNbhd x U (hB.1 U hU)
  choose! F hF using hF
  -- the coordinates used by the cylinders form a countable set, so some coordinate is free
  have hunc : ¬ Countable (Cardinal.continuum.{u}).out := by
    intro h
    have h1 : Cardinal.mk (Cardinal.continuum.{u}).out ≤ Cardinal.aleph0 :=
      Cardinal.mk_le_aleph0
    rw [Cardinal.mk_out] at h1
    exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)
  have hcount : (⋃ U ∈ B, (F U : Set (Cardinal.continuum.{u}).out)).Countable :=
    hBc.biUnion fun U _ => (F U).finite_toSet.countable
  obtain ⟨s0, hs0⟩ : (⋃ U ∈ B, (F U : Set (Cardinal.continuum.{u}).out))ᶜ.Nonempty := by
    rw [Set.nonempty_compl]
    intro h
    exact hunc (Set.countable_univ_iff.1 (h ▸ hcount))
  classical
  -- the neighbourhood `U0 = {y | y s0 = x s0}` of `x` in `X`
  have hU0 : IsNbhd x {y : X | (y : CantorCube.{u} Cardinal.continuum.{u}) s0 =
      (x : CantorCube.{u} Cardinal.continuum.{u}) s0} := by
    refine ⟨?_, rfl⟩
    have hc : IsOpen ((fun z : CantorCube.{u} Cardinal.continuum.{u} => z s0) ⁻¹'
        {(x : CantorCube.{u} Cardinal.continuum.{u}) s0}) :=
      IsOpen.preimage (continuous_apply s0) (isOpen_discrete _)
    exact isOpen_induced_iff.2 ⟨_, hc, rfl⟩
  obtain ⟨U, hUB, _, hUU0⟩ := hB.2 _ hU0
  obtain ⟨t, ht⟩ := twoPoint_exists_ne ((x : CantorCube.{u} Cardinal.continuum.{u}) s0)
  -- an open set of the cube: cylinder at `x` over `F U`, with coordinate `s0` changed
  have hsF : ∀ s ∈ F U, s ≠ s0 := fun s hs h =>
    hs0 (mem_biUnion hUB (Finset.mem_coe.2 (h ▸ hs)))
  have hAne : ({y : CantorCube.{u} Cardinal.continuum.{u} |
      (∀ s ∈ F U, y s = (x : CantorCube.{u} Cardinal.continuum.{u}) s) ∧
        y s0 ≠ (x : CantorCube.{u} Cardinal.continuum.{u}) s0}).Nonempty := by
    refine ⟨Function.update (x : CantorCube.{u} Cardinal.continuum.{u}) s0 t, ?_, ?_⟩
    · intro s hs
      rw [Function.update_of_ne (hsF s hs)]
    · rw [Function.update_self]
      exact ht
  obtain ⟨z, hzX, hzA⟩ := hdense.exists_mem_open (isOpen_cyl_ne (F U)
    (x : CantorCube.{u} Cardinal.continuum.{u}) s0) hAne
  have hzU : (⟨z, hzX⟩ : X) ∈ U := hF U hUB ⟨z, hzX⟩ (fun s hs => hzA.1 s hs)
  exact hzA.2 (hUU0 hzU)

/-- Engelking 2.3.37. There is a countable space, namely a countable dense subspace of the
Cantor cube `D^𝔠`, in which every point has character greater than `ℵ₀`. -/
theorem exists_countable_space_charAt_gt_aleph0 :
    ∃ X : Set (CantorCube.{u} Cardinal.continuum.{u}), X.Countable ∧ Dense X ∧
      ∀ x : X, Cardinal.aleph0 < charAt x := by
  -- The cube is separable: a product of at most `𝔠` separable spaces (2.3.16). The factors are
  -- placed in `Type u` via `ULift`, and the product is transported back by a homeomorphism.
  have hfac : ∀ _ : (Cardinal.continuum.{u}).out, Separable (ULift.{u} TwoPoint) := fun _ =>
    density_le_iff.2 ⟨univ, dense_univ, by
      have : Countable TwoPoint := inferInstanceAs (Countable Bool)
      exact Cardinal.mk_le_aleph0⟩
  have hcard : Cardinal.mk (Cardinal.continuum.{u}).out ≤ Cardinal.continuum.{u} :=
    (Cardinal.mk_out _).le
  have hsepP := separable_isMMultiplicative_continuum.{u} (Cardinal.continuum.{u}).out
    (fun _ => ULift.{u} TwoPoint) hcard hfac
  have hsp : TopologicalSpace.SeparableSpace ((s : (Cardinal.continuum.{u}).out) → ULift.{u} TwoPoint) :=
    separable_iff.1 hsepP
  let e : ((s : (Cardinal.continuum.{u}).out) → ULift.{u} TwoPoint) ≃ₜ
      CantorCube.{u} Cardinal.continuum.{u} :=
    Homeomorph.piCongrRight fun _ => Homeomorph.ulift
  have hsep : Separable (CantorCube.{u} Cardinal.continuum.{u}) :=
    separable_iff.2 (e.surjective.denseRange.separableSpace e.continuous)
  obtain ⟨A, hA, hmk⟩ := density_le_iff.1 hsep
  have hAc : A.Countable := Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hmk)
  exact ⟨A, hAc, hA,
    aleph0_lt_charAt_of_countable_dense_subset_cantorCube A hAc hA⟩

end Engelking

end I2_3_37

section I2_3_6

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.3.6. A map into a Cartesian product of spaces, with the Tychonoff topology, is
continuous exactly when its composition with each coordinate projection is continuous. The
projection onto the coordinate `s` is `y ↦ y s`. -/
theorem continuous_iff_forall_continuous_comp_proj {X : Type u} [TopologicalSpace X]
    {S : Type v} {Y : S → Type u} [∀ s, TopologicalSpace (Y s)] (f : X → ∀ s, Y s) :
    Continuous f ↔ ∀ s, Continuous ((fun y : ∀ s, Y s => y s) ∘ f) := by
  -- The Tychonoff topology on the product is the product topology, and Mathlib's
  -- `continuous_pi_iff` says exactly that continuity can be checked coordinatewise.
  exact continuous_pi_iff

end Engelking

end I2_3_6

section I2_3_7

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.7. Regrouping the coordinates of a Cartesian product along a partition of the
index set gives a homeomorphic space: the product over `S` is homeomorphic to the product over the
blocks `t ∈ T` of the products over each block. In other words, the Cartesian product is
associative. -/
theorem nonempty_homeomorph_pi_pi_of_partition {S T : Type u} (X : S → Type u)
    [∀ s, TopologicalSpace (X s)] (St : T → Set S)
    (hdisj : ∀ t t' : T, t ≠ t' → St t ∩ St t' = ∅)
    (hcover : ⋃ t : T, St t = univ) :
    Nonempty ((∀ s, X s) ≃ₜ (∀ t : T, ∀ s : ↥(St t), X s)) := by
  -- every coordinate `s` lies in exactly one block; `τ s` names that block
  have hmem : ∀ s, ∃ t, s ∈ St t := fun s => by
    have hs : s ∈ ⋃ t : T, St t := by rw [hcover]; trivial
    exact Set.mem_iUnion.mp hs
  choose τ hτ using hmem
  have huniq : ∀ s t, s ∈ St t → τ s = t := by
    intro s t h
    by_contra hne
    have hinter : s ∈ St t ∩ St (τ s) := ⟨h, hτ s⟩
    rw [hdisj t (τ s) (fun h' => hne h'.symm)] at hinter
    exact hinter
  let e : (∀ s, X s) ≃ (∀ t : T, ∀ s : ↥(St t), X s) :=
    { toFun := fun x t s => x s.1
      invFun := fun y s => y (τ s) ⟨s, hτ s⟩
      left_inv := fun x => by
        funext s
        rfl
      right_inv := fun y => by
        funext t s
        obtain ⟨s, hs⟩ := s
        have hτt : τ s = t := huniq s t hs
        subst hτt
        rfl }
  refine ⟨{ toEquiv := e
            continuous_toFun := ?_
            continuous_invFun := ?_ }⟩
  · exact continuous_pi fun t => continuous_pi fun s => continuous_apply s.1
  · exact continuous_pi fun s =>
      (continuous_apply (⟨s, hτ s⟩ : ↥(St (τ s)))).comp (continuous_apply (τ s))

end Engelking

end I2_3_7

section I2_3_D_cantor_dense_countable

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.D.cantor-dense-countable. The Cantor cube `∏_{s∈S} D` over an index set `S` of
cardinality the continuum contains a dense countable subspace. This is a consequence of 2.3.16
(cited in the book without proof). -/
theorem exists_countable_dense_cantorCube_of_mk_eq_continuum {S : Type u}
    (hS : Cardinal.mk S = Cardinal.continuum.{u}) :
    ∃ A : Set (∀ _s : S, TwoPoint), A.Countable ∧ Dense A := by
  -- `TwoPoint` lives in `Type`, while 2.3.16 is stated in universe `u`, so lift each factor.
  have hcount : Countable (ULift.{u} TwoPoint) := by
    unfold TwoPoint
    infer_instance
  have hsepFactor : TopologicalSpace.SeparableSpace (ULift.{u} TwoPoint) := inferInstance
  -- 2.3.16: a product of at most `𝔠` separable spaces is separable.
  have hprod : Separable (∀ s : S, ULift.{u} TwoPoint) :=
    separable_isMMultiplicative_continuum.{u} S (fun _ => ULift.{u} TwoPoint)
      hS.le (fun _ => separable_iff.mpr hsepFactor)
  have : TopologicalSpace.SeparableSpace (∀ s : S, ULift.{u} TwoPoint) :=
    separable_iff.mp hprod
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense (∀ s : S, ULift.{u} TwoPoint)
  -- Transfer the countable dense set along the homeomorphism removing the `ULift` wrappers.
  let e : (∀ s : S, ULift.{u} TwoPoint) ≃ₜ (∀ s : S, TwoPoint) :=
    Homeomorph.piCongrRight fun _ => Homeomorph.ulift
  refine ⟨e '' D, hDc.image e, ?_⟩
  rw [dense_iff_closure_eq, ← e.image_closure, hDd.closure_eq, Set.image_univ,
    e.surjective.range_eq]

end Engelking

end I2_3_D_cantor_dense_countable

section I2_3_D_diagonal_closed

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.D.diagonal-closed. For a Hausdorff space `X` and a cardinal `m`, the diagonal of
the power `X^m`, written as the intersection over pairs of indices of the points whose coordinates at
those two indices agree, is closed in `X^m`. -/
theorem isClosed_diagonal_power {X : Type u} [TopologicalSpace X] [T2Space X] (m : Cardinal.{u}) :
    IsClosed (⋂ s' : m.out, ⋂ s'' : m.out, {z : Power X m | z s' = z s''}) := by
  -- Each coordinate projection is continuous, and the set where two of them agree is closed
  -- by 1.5.4 since X is Hausdorff. The diagonal is an intersection of such closed sets.
  refine isClosed_iInter fun s' => isClosed_iInter fun s'' => ?_
  exact isClosed_eq_set_of_continuous_of_t2Space (continuous_apply s') (continuous_apply s'')

end Engelking

end I2_3_D_diagonal_closed

section I2_3_D_power_idempotent

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.D.power-idempotent. For a space `X` and an infinite cardinal `m`, the `m`-th
power of `X^m` is homeomorphic to `X^m`. This follows from the associativity of the Cartesian
product (2.3.7) together with the fact that a power depends only on the cardinality of its index set. -/
theorem homeomorphic_power_power_of_aleph0_le {X : Type u} [TopologicalSpace X]
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) :
    Homeomorphic (Power (Power X m) m) (Power X m) := by
  -- The index set `m.out × m.out` has cardinality `m`, since `m · m = m` for infinite `m`.
  have hprod : Cardinal.mk (m.out × m.out) = m := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_out, Cardinal.mul_eq_self hm]
  -- Blocks: the coordinates `(a, b)` with a fixed first component `a = t`.
  let St : m.out → Set (m.out × m.out) := fun t => {p | p.1 = t}
  have hdisj : ∀ t t' : m.out, t ≠ t' → St t ∩ St t' = ∅ := by
    intro t t' h
    ext p
    constructor
    · rintro ⟨h1, h2⟩
      exact (h ((show p.1 = t from h1).symm.trans (show p.1 = t' from h2))).elim
    · intro h0
      exact h0.elim
  have hcover : ⋃ t : m.out, St t = univ :=
    Set.eq_univ_of_forall fun p => Set.mem_iUnion.mpr ⟨p.1, rfl⟩
  -- Step 1 (2.3.7): regroup the coordinates of `(m.out × m.out → X)` by their first component.
  obtain ⟨eA⟩ := nonempty_homeomorph_pi_pi_of_partition (fun _ : m.out × m.out => X) St hdisj hcover
  -- Step 2: each block `St t` has cardinality `m`, so each block power is homeomorphic to `X^m`.
  have hblock : ∀ t : m.out, Nonempty ((↥(St t) → X) ≃ₜ Power X m) := by
    intro t
    have hcard : Cardinal.mk ↥(St t) = m := by
      have e : ↥(St t) ≃ m.out :=
        { toFun := fun s => s.1.2
          invFun := fun b => ⟨(t, b), rfl⟩
          left_inv := fun s => by
            obtain ⟨⟨a, b⟩, ha⟩ := s
            have ha' : a = t := ha
            subst ha'
            rfl
          right_inv := fun b => rfl }
      exact (Cardinal.mk_congr e).trans (Cardinal.mk_out m)
    obtain ⟨h⟩ := power_homeomorph (X := X) (S := ↥(St t)) hcard
    exact ⟨h.symm⟩
  have hb : ∀ t : m.out, (↥(St t) → X) ≃ₜ Power X m := fun t => Classical.choice (hblock t)
  -- Step 3: transport the blocks through the outer index set `m.out`.
  obtain ⟨eB⟩ : Nonempty ((∀ t : m.out, ↥(St t) → X) ≃ₜ (∀ _ : m.out, Power X m)) :=
    ⟨Homeomorph.piCongrRight hb⟩
  -- Step 4: `X^{m × m}` is homeomorphic to `X^m` since the index set has cardinality `m`.
  obtain ⟨eC⟩ := power_homeomorph (X := X) (S := m.out × m.out) hprod
  -- Chain: `(X^m)^m ≅ X^{m × m} ≅ X^m`.
  exact homeomorphic_iff_nonempty.mpr ⟨eB.symm.trans (eA.symm.trans eC.symm)⟩

end Engelking

end I2_3_D_power_idempotent

section I2_3_D_product_embeddings

open Set Topology

namespace Engelking

/-- Engelking 2.3.D.product-embeddings. The Cartesian product of a family of homeomorphic
embeddings (Mathlib's `Topology.IsEmbedding`) is a homeomorphic embedding of the product spaces. -/
theorem isEmbedding_productMap {S : Type*} {X Y : S → Type*}
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)]
    (f : ∀ s, X s → Y s) (hf : ∀ s, Topology.IsEmbedding (f s)) :
    Topology.IsEmbedding (productMap f) :=
  -- `productMap f` is definitionally `Pi.map f`, the product of the embeddings.
  Topology.IsEmbedding.piMap hf

/-- Engelking 2.3.D.product-embeddings. If the Cartesian product of a family of mappings is a
homeomorphic embedding and every factor space is nonempty, then each factor mapping is a
homeomorphic embedding. -/
theorem isEmbedding_of_isEmbedding_productMap {S : Type*} {X Y : S → Type*}
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)]
    (f : ∀ s, X s → Y s) (hne : ∀ s, Nonempty (X s))
    (hf : Topology.IsEmbedding (productMap f)) :
    ∀ s, Topology.IsEmbedding (f s) := by
  classical
  intro s
  -- Fix a base point `x0` in every factor. Inserting a point `x` into coordinate `s` gives a
  -- section `g` of the evaluation at `s`, and `H y` inserts `y` into the coordinate `s` of
  -- the product image of `x0`. Then `H ∘ f s` equals `productMap f ∘ g`, which is an embedding.
  let x0 : ∀ t, X t := fun t => (hne t).some
  let g : X s → ∀ t, X t := fun x => Function.update x0 s x
  let H : Y s → ∀ t, Y t := fun y => Function.update (productMap f x0) s y
  have hgc : Continuous g :=
    (continuous_const : Continuous fun _ : X s => x0).update s continuous_id
  have hg : Topology.IsEmbedding g :=
    Topology.IsEmbedding.of_leftInverse (f := fun v : ∀ t, X t => v s) (g := g)
      (fun x => by simp [g]) (continuous_apply s) hgc
  have hH : Continuous H :=
    (continuous_const : Continuous fun _ : Y s => productMap f x0).update s continuous_id
  have hkey : ∀ x : X s, productMap f (g x) = H (f s x) := by
    intro x
    funext t
    by_cases h : t = s
    · subst h; simp [g, H, productMap]
    · simp [g, H, productMap, Function.update_of_ne h]
  have hcomp : Topology.IsEmbedding (H ∘ f s) := by
    have : H ∘ f s = productMap f ∘ g := funext fun x => (hkey x).symm
    rw [this]
    exact hf.comp hg
  have hfs : Continuous (f s) := by
    have : f s = fun x => productMap f (g x) s := funext fun x => by simp [g, productMap]
    rw [this]
    exact (continuous_apply s).comp (hf.continuous.comp hg.continuous)
  exact Topology.IsEmbedding.of_comp hfs hH hcomp

end Engelking

end I2_3_D_product_embeddings

section I2_4_3

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.4.3. For a continuous surjection `f` of `X` onto `Y`, the following are
equivalent: `f` is a quotient mapping; a set `U ⊆ Y` is open exactly when its preimage is open;
a set `F ⊆ Y` is closed exactly when its preimage is closed; and the induced map from the
quotient by the relation `E(f)` onto `Y` is a homeomorphism. -/
theorem isQuotientMapping_tfae {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) (hs : Function.Surjective f) :
    [IsQuotientMapping f,
      ∀ U : Set Y, IsOpen (f ⁻¹' U) ↔ IsOpen U,
      ∀ F : Set Y, IsClosed (f ⁻¹' F) ↔ IsClosed F,
      IsHomeomorphism (Setoid.kerLift f)].TFAE := by
  classical
  -- `g` is the map induced on the quotient by `E(f)`, and `q` the natural mapping; `f = g ∘ q`.
  set g : Quotient (Setoid.ker f) → Y := Setoid.kerLift f with hg_def
  set q : X → Quotient (Setoid.ker f) := Quotient.mk (Setoid.ker f) with hq_def
  have hfg : ∀ x, f x = g (q x) := fun x => rfl
  have hqQ : IsQuotientMap q := isQuotientMap_quotient_mk'
  have hgb : Function.Bijective g := by
    refine ⟨Setoid.kerLift_injective f, fun y => ?_⟩
    obtain ⟨x, rfl⟩ := hs y
    exact ⟨q x, rfl⟩
  have hgc : Continuous g := by
    refine hqQ.continuous_iff.2 ?_
    have : g ∘ q = f := funext fun x => (hfg x).symm
    rw [this]
    exact hf
  tfae_have 1 → 2 := by
    intro h
    exact fun U => (isQuotientMapping_iff.1 h).2.isCoinducing.isOpen_preimage
  tfae_have 2 → 1 := by
    intro h
    exact isQuotientMapping_iff.2 ⟨hf, ⟨IsCoinducing.of_isOpen_preimage_iff_isOpen h, hs⟩⟩
  tfae_have 2 → 3 := by
    intro h F
    simpa only [Set.preimage_compl, isOpen_compl_iff] using h Fᶜ
  tfae_have 3 → 2 := by
    intro h U
    simpa only [Set.preimage_compl, isClosed_compl_iff] using h Uᶜ
  tfae_have 1 → 4 := by
    intro h
    have hqf : IsQuotientMap f := (isQuotientMapping_iff.1 h).2
    have hopen : IsOpenMap g := by
      intro V hV
      have key : f ⁻¹' (g '' V) = q ⁻¹' V := by
        ext x
        constructor
        · rintro ⟨v, hv, hvx⟩
          have hv' : v = q x := hgb.1 (hvx.trans (hfg x).symm)
          rw [hv'] at hv
          exact hv
        · intro hx
          exact ⟨q x, hx, (hfg x).symm⟩
      have hopenPre : IsOpen (f ⁻¹' (g '' V)) := by
        rw [key]
        exact continuous_quotient_mk'.isOpen_preimage _ hV
      exact hqf.isCoinducing.isOpen_preimage.1 hopenPre
    exact isHomeomorphism_iff.2 ⟨hgc, hopen, hgb⟩
  tfae_have 4 → 1 := by
    intro h
    have hg' : IsQuotientMap g := (isHomeomorphism_iff.1 h).isOpenMap.isQuotientMap
      (isHomeomorphism_iff.1 h).continuous hgb.2
    refine isQuotientMapping_iff.2 ⟨hf, ?_⟩
    have : f = g ∘ q := funext hfg
    rw [this]
    exact hg'.comp hqQ
  tfae_finish

end Engelking

end I2_4_3

section I2_4_14

open Set Topology

namespace Engelking

universe u

/-- The composite `q'q` of the natural mappings `q : X → X/E` and `q' : X/E → (X/E)/E'`. -/
private def compQuot {X : Type u} [TopologicalSpace X] (E : Setoid X) (E' : Setoid (Quotient E))
    (x : X) : Quotient E' :=
  Quotient.mk E' (Quotient.mk E x)

/-- The composite `q'q` is a quotient mapping, by 2.4.4 applied to the two natural mappings. -/
private theorem isQuotientMapping_compQuot {X : Type u} [TopologicalSpace X]
    (E : Setoid X) (E' : Setoid (Quotient E)) :
    IsQuotientMapping (compQuot E E') := by
  have hq1 : IsQuotientMapping (Quotient.mk E : X → Quotient E) :=
    isQuotientMapping_iff.2 ⟨continuous_quotient_mk', isQuotientMap_quotient_mk'⟩
  have hq2 : IsQuotientMapping (Quotient.mk E' : Quotient E → Quotient E') :=
    isQuotientMapping_iff.2 ⟨continuous_quotient_mk', isQuotientMap_quotient_mk'⟩
  exact isQuotientMapping_comp hq1 hq2

/-- The map induced by `q'q` on `X/E(q'q)` is a homeomorphism, by 2.4.3 (i)⇔(iv). -/
private theorem isHomeomorphism_kerLift_compQuot {X : Type u} [TopologicalSpace X]
    (E : Setoid X) (E' : Setoid (Quotient E)) :
    IsHomeomorphism (Setoid.kerLift (compQuot E E')) := by
  have hQ := isQuotientMapping_compQuot E E'
  have hc : Continuous (compQuot E E') := (isQuotientMapping_iff.1 hQ).1
  have hs : Function.Surjective (compQuot E E') :=
    Quotient.mk_surjective.comp Quotient.mk_surjective
  exact ((isQuotientMapping_tfae (compQuot E E') hc hs).out 1 4).1 hQ

/-- Engelking 2.4.14. A quotient space of a quotient space of `X` is (homeomorphic to) a quotient
space of `X`: for an equivalence relation `E` on `X` and an equivalence relation `E'` on `X/E`,
there is an equivalence relation `F` on `X` with `(X/E)/E'` homeomorphic to `X/F`. -/
theorem exists_quotient_homeomorphic_quotient_quotient {X : Type u} [TopologicalSpace X]
    (E : Setoid X) (E' : Setoid (Quotient E)) :
    ∃ F : Setoid X, ∃ φ : Quotient E' → Quotient F, IsHomeomorphism φ := by
  refine ⟨Setoid.ker (compQuot E E'), ?_⟩
  obtain ⟨h, _⟩ := isHomeomorphism_iff_exists_homeomorph.1
    (isHomeomorphism_kerLift_compQuot E E')
  exact ⟨h.symm, isHomeomorphism_iff_exists_homeomorph.2 ⟨h.symm, rfl⟩⟩

/-- Engelking 2.4.14. For equivalence relations `E` on `X` and `E'` on `X/E`, the induced
bijection `X/E(q'q) → (X/E)/E'` from the kernel of the composite of the natural mappings `q` and
`q'` is a homeomorphism. Here `φ` is any map with `φ ∘ q_{E(q'q)} = q' ∘ q`, which determines
the induced map uniquely. -/
theorem isHomeomorphism_induced_quotient_quotient {X : Type u} [TopologicalSpace X]
    (E : Setoid X) (E' : Setoid (Quotient E))
    (φ : Quotient (Setoid.ker (fun x : X => Quotient.mk E' (Quotient.mk E x))) → Quotient E')
    (hφ : ∀ x : X, φ (Quotient.mk (Setoid.ker (fun x : X => Quotient.mk E' (Quotient.mk E x))) x)
      = Quotient.mk E' (Quotient.mk E x)) :
    IsHomeomorphism φ := by
  have heq : φ = Setoid.kerLift (compQuot E E') := by
    funext q
    induction q using Quotient.inductionOn with
    | h x => exact hφ x
  rw [heq]
  exact isHomeomorphism_kerLift_compQuot E E'

end Engelking

end I2_4_14

section I2_4_17

open Set Topology

namespace Engelking

-- LOCAL DEF: the underlying subset `(0, 1/2] ∪ {1} ∪ {1 + 1/n : n ≥ 2}` of `ℝ` for the space of 2.4.17.
-- It is not in the glossary because it is defined only inside this example.
/-- Engelking 2.4.17 (local): the set `(0, 1/2] ∪ {1, 1 + 1/2, 1 + 1/3, …}` of real numbers. -/
noncomputable def ex217Set : Set ℝ :=
  Set.Ioc 0 (1 / 2) ∪ ({1} ∪ {y | ∃ n : ℕ, 2 ≤ n ∧ y = 1 + 1 / (n : ℝ)})

-- LOCAL DEF: the space `X` of 2.4.17, the subspace of `ℝ` on `ex217Set`.
/-- Engelking 2.4.17 (local): the space `X`, carrying the subspace topology from `ℝ`. -/
abbrev Ex217X : Type := ↥ex217Set

/-- Engelking 2.4.17 (helper, proved): every point of `ex217Set` lies in `(0, 3/2]`. -/
theorem ex217_bounds {x : ℝ} (hx : x ∈ ex217Set) : 0 < x ∧ x ≤ 3 / 2 := by
  rcases hx with h | h | h
  · exact ⟨h.1, by linarith [h.2]⟩
  · have hx1 : x = 1 := h
    subst hx1
    norm_num
  · obtain ⟨n, hn, rfl⟩ := h
    have h2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
    have hnpos : (0 : ℝ) < n := by linarith
    have hpos : 0 < 1 / (n : ℝ) := one_div_pos.mpr hnpos
    have hle : 1 / (n : ℝ) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) h2
    constructor <;> linarith

-- LOCAL DEF: the equivalence relation `x E y ⇔ x = y ∨ |x - y| = 1` on `X` of 2.4.17.
/-- Engelking 2.4.17 (local): the equivalence relation `E` on `X`, with `x E y` iff `x = y` or `|x - y| = 1`.
Reflexivity, symmetry and transitivity are proved here, using the bounds of `ex217_bounds`. -/
def ex217Setoid : Setoid Ex217X where
  r x y := x.1 = y.1 ∨ |x.1 - y.1| = 1
  iseqv := by
    refine ⟨fun x => Or.inl rfl, ?_, ?_⟩
    · intro x y h
      rcases h with h | h
      · exact Or.inl h.symm
      · exact Or.inr (by rw [abs_sub_comm]; exact h)
    · intro x y z hxy hyz
      rcases hxy with h1 | h1
      · rw [h1]
        exact hyz
      · rcases hyz with h2 | h2
        · rw [← h2]
          exact Or.inr h1
        · left
          obtain ⟨hx1, hx2⟩ := ex217_bounds x.2
          obtain ⟨hz1, hz2⟩ := ex217_bounds z.2
          rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).mp h1 with h1' | h1' <;>
            rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).mp h2 with h2' | h2' <;>
            linarith

-- LOCAL DEF: the set `A = {1} ∪ ((0, 1/2] \ {1/2, 1/3, …})` of 2.4.17, as a subset of `X`.
/-- Engelking 2.4.17 (local): the set `A = {1} ∪ ((0, 1/2] \ {1/n : n ≥ 2})`, a subset of `X`. -/
def ex217A : Set Ex217X :=
  {x | x.1 = 1 ∨ (x.1 ∈ Set.Ioc 0 (1 / 2) ∧ ∀ n : ℕ, 2 ≤ n → x.1 ≠ 1 / (n : ℝ))}

-- LOCAL DEF: the point `1 ∈ X`.
/-- Engelking 2.4.17 (local): the point `1` of `X`. -/
def ex217One : Ex217X := ⟨1, by simp [ex217Set]⟩

-- LOCAL DEF: the point `1` viewed as a point of the subspace `A`.
/-- Engelking 2.4.17 (local): the point `1` of the subspace `A`. -/
def ex217Pt : ↥ex217A := ⟨ex217One, Or.inl rfl⟩

-- LOCAL DEF: the restriction `q_B : A → q(A)` of the natural map `q : X → X/E`, with codomain `q(A)`.
/-- Engelking 2.4.17 (local): the restriction of the natural map `q` to `A`, as a map onto `q(A)`. -/
def ex217QB : ↥ex217A → ↥(Quotient.mk ex217Setoid '' ex217A) :=
  Set.MapsTo.restrict (Quotient.mk ex217Setoid) ex217A (Quotient.mk ex217Setoid '' ex217A)
    (fun _ hx => Set.mem_image_of_mem _ hx)

/-! Auxiliary facts for 2.4.17. -/

private lemma ex217_mk_of_rel {x y : Ex217X} (h : x.1 = y.1 ∨ |x.1 - y.1| = 1) :
    Quotient.mk ex217Setoid x = Quotient.mk ex217Setoid y :=
  Quotient.sound h

private lemma ex217_of_mk_eq {x y : Ex217X} (h : Quotient.mk ex217Setoid x = Quotient.mk ex217Setoid y) :
    x.1 = y.1 ∨ |x.1 - y.1| = 1 :=
  Quotient.exact h

private lemma ex217_mem_A_iff {a : Ex217X} :
    a ∈ ex217A ↔ a.1 = 1 ∨ ((0 < a.1 ∧ a.1 ≤ 1 / 2) ∧ ∀ n : ℕ, 2 ≤ n → a.1 ≠ 1 / (n : ℝ)) :=
  Iff.rfl

private lemma ex217_mem_A_small {a : Ex217X} (ha : a ∈ ex217A) :
    a.1 = 1 ∨ (0 < a.1 ∧ a.1 ≤ 1 / 2) :=
  (ex217_mem_A_iff.1 ha).imp id (fun h => h.1)

/-- Two points of `A` are never at distance one. -/
private lemma ex217_abs_ne_one {a b : ℝ} (ha : a = 1 ∨ (0 < a ∧ a ≤ 1 / 2))
    (hb : b = 1 ∨ (0 < b ∧ b ≤ 1 / 2)) : |a - b| ≠ 1 := by
  intro h
  rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).1 h with h' | h' <;>
    rcases ha with rfl | ⟨ha1, ha2⟩ <;> rcases hb with rfl | ⟨hb1, hb2⟩ <;> linarith

/-- A positive integer-indexed small reciprocal. -/
private lemma ex217_exists_small (ε : ℝ) (hε : 0 < ε) : ∃ m : ℕ, 2 ≤ m ∧ 1 / (m : ℝ) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨n + 2, by omega, lt_of_le_of_lt ?_ hn⟩
  apply one_div_le_one_div_of_le (by positivity)
  push_cast
  linarith

/-- Engelking 2.4.17. The set `A` is saturated: it equals the preimage under the natural map `q`
of its image `q(A)`. -/
theorem ex217A_eq_preimage_image :
    ex217A = Quotient.mk ex217Setoid ⁻¹' (Quotient.mk ex217Setoid '' ex217A) := by
  ext x
  simp only [Set.mem_preimage]
  constructor
  · intro hx
    exact Set.mem_image_of_mem _ hx
  · rintro ⟨a, ha, hax⟩
    rcases ex217_of_mk_eq hax with h | h
    · have hx : x = a := Subtype.ext h.symm
      rw [hx]
      exact ha
    · exfalso
      obtain ⟨hb0, hb1⟩ := ex217_bounds x.2
      rcases ex217_mem_A_iff.1 ha with ha1 | ⟨⟨ha2, ha3⟩, ha4⟩
      · rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).1 h with h' | h' <;>
          linarith
      · rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).1 h with h' | h'
        · linarith
        · rcases x.2 with hx | hx | ⟨n, hn, hxn⟩
          · linarith [hx.2]
          · have hx1 : x.1 = 1 := hx
            linarith
          · exact ha4 n hn (by linarith)

/-- Engelking 2.4.17. The restriction of the natural map `q` to `A`, as a map onto `q(A)`, is one-to-one. -/
theorem ex217QB_injective : Function.Injective ex217QB := by
  intro a b h
  have h2 : Quotient.mk ex217Setoid a.1 = Quotient.mk ex217Setoid b.1 := congrArg Subtype.val h
  rcases ex217_of_mk_eq h2 with hr | hr
  · exact Subtype.ext (Subtype.ext hr)
  · exact absurd hr (ex217_abs_ne_one (ex217_mem_A_small a.2) (ex217_mem_A_small b.2))

/-- Engelking 2.4.17. The point `1` is an isolated point of the subspace `A`. -/
theorem ex217_one_isIsolatedPoint : Engelking.IsIsolatedPoint ex217Pt := by
  rw [Engelking.isIsolatedPoint_iff_isOpen_singleton]
  refine isOpen_induced_iff.2 ⟨Subtype.val ⁻¹' Set.Ioi (3 / 4), isOpen_Ioi.preimage continuous_subtypeVal, ?_⟩
  ext x
  simp only [Set.mem_preimage, Set.mem_Ioi, Set.mem_singleton_iff]
  constructor
  · intro hx
    apply Subtype.ext
    apply Subtype.ext
    rcases ex217_mem_A_small x.2 with h | ⟨_, h2⟩
    · exact h
    · exfalso
      linarith
  · intro hx
    rw [hx]
    show (3 : ℝ) / 4 < 1
    norm_num

/-- Engelking 2.4.17. The image of the point `1` under the restricted natural map is not an isolated
point of the subspace `q(A)` of `X/E`. -/
theorem ex217QB_one_not_isIsolatedPoint : ¬ Engelking.IsIsolatedPoint (ex217QB ex217Pt) := by
  intro hiso
  rw [Engelking.isIsolatedPoint_iff_isOpen_singleton] at hiso
  obtain ⟨V, hV, hpre⟩ := isOpen_induced_iff.1 hiso
  have hUo : IsOpen (Quotient.mk ex217Setoid ⁻¹' V) := isOpen_quotient_iff.1 hV
  obtain ⟨W, hW, hUW⟩ := isOpen_induced_iff.1 hUo
  have key : ∀ z : Ex217X, z.1 ∈ W ↔ Quotient.mk ex217Setoid z ∈ V :=
    fun z => Set.ext_iff.1 hUW z
  have key2 : ∀ w : ↥(Quotient.mk ex217Setoid '' ex217A),
      w.1 ∈ V ↔ w = ex217QB ex217Pt :=
    fun w => Set.ext_iff.1 hpre w
  have hp : Quotient.mk ex217Setoid ex217One ∈ V := (key2 (ex217QB ex217Pt)).2 rfl
  have h1W : (1 : ℝ) ∈ W := (key ex217One).2 hp
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hW 1 h1W
  obtain ⟨m, hm2, hmε⟩ := ex217_exists_small ε hε
  have hmpos : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hm2r : (2 : ℝ) ≤ m := by exact_mod_cast hm2
  have hm_half : 1 / (m : ℝ) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) hm2r
  have hm_mem : (1 / (m : ℝ)) ∈ ex217Set := Or.inl ⟨one_div_pos.2 hmpos, hm_half⟩
  have hy_mem : (1 + 1 / (m : ℝ)) ∈ ex217Set := Or.inr (Or.inr ⟨m, hm2, rfl⟩)
  have hdist : dist (1 + 1 / (m : ℝ)) 1 < ε := by
    rw [Real.dist_eq, show (1 + 1 / (m : ℝ)) - 1 = 1 / (m : ℝ) by ring,
      abs_of_pos (one_div_pos.2 hmpos)]
    exact hmε
  have hyW : (1 + 1 / (m : ℝ)) ∈ W := hball (Metric.mem_ball.2 hdist)
  have hmk_y : Quotient.mk ex217Setoid (⟨1 + 1 / (m : ℝ), hy_mem⟩ : Ex217X) ∈ V :=
    (key ⟨1 + 1 / (m : ℝ), hy_mem⟩).1 hyW
  have heq1 : Quotient.mk ex217Setoid (⟨1 + 1 / (m : ℝ), hy_mem⟩ : Ex217X) =
      Quotient.mk ex217Setoid (⟨1 / (m : ℝ), hm_mem⟩ : Ex217X) := by
    apply ex217_mk_of_rel
    right
    show |(1 + 1 / (m : ℝ)) - 1 / (m : ℝ)| = 1
    rw [show (1 + 1 / (m : ℝ)) - 1 / (m : ℝ) = 1 by ring]
    exact abs_one
  have hmk_m : Quotient.mk ex217Setoid (⟨1 / (m : ℝ), hm_mem⟩ : Ex217X) ∈ V := by
    rw [← heq1]
    exact hmk_y
  have h1mW : (1 / (m : ℝ)) ∈ W := (key ⟨1 / (m : ℝ), hm_mem⟩).2 hmk_m
  obtain ⟨δ, hδ, hballm⟩ := Metric.isOpen_iff.1 hW (1 / (m : ℝ)) h1mW
  have hmax : max 0 (1 / (m : ℝ) - δ) < 1 / (m : ℝ) :=
    max_lt (one_div_pos.2 hmpos) (by linarith)
  obtain ⟨a, ha_irr, ha_lo, ha_hi⟩ := exists_irrational_btwn hmax
  have ha0 : 0 < a := lt_of_le_of_lt (le_max_left _ _) ha_lo
  have ha_lo' : 1 / (m : ℝ) - δ < a := lt_of_le_of_lt (le_max_right _ _) ha_lo
  have ha_half : a ≤ 1 / 2 := by linarith
  have ha_mem : a ∈ ex217Set := Or.inl ⟨ha0, ha_half⟩
  have haW : a ∈ W := hballm (Metric.mem_ball.2 (by
    rw [Real.dist_eq]
    exact abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩))
  have haA : (⟨a, ha_mem⟩ : Ex217X) ∈ ex217A := by
    refine ex217_mem_A_iff.2 (Or.inr ⟨⟨ha0, ha_half⟩, fun n _ h => ha_irr ⟨1 / (n : ℚ), ?_⟩⟩)
    push_cast
    exact h.symm
  have hmkA : Quotient.mk ex217Setoid (⟨a, ha_mem⟩ : Ex217X) ∈ V := (key ⟨a, ha_mem⟩).1 haW
  have hw : (⟨Quotient.mk ex217Setoid (⟨a, ha_mem⟩ : Ex217X), Set.mem_image_of_mem _ haA⟩ :
      ↥(Quotient.mk ex217Setoid '' ex217A)) = ex217QB ex217Pt :=
    (key2 _).1 hmkA
  have hval : Quotient.mk ex217Setoid (⟨a, ha_mem⟩ : Ex217X) = Quotient.mk ex217Setoid ex217One :=
    congrArg Subtype.val hw
  rcases ex217_of_mk_eq hval with h1 | h1
  · have h1' : a = 1 := h1
    linarith
  · have h1' : |a - 1| = 1 := h1
    rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).1 h1' with h2 | h2 <;> linarith

/-- Engelking 2.4.17. The restriction `q_B : A → q(A)` of the natural map is not a homeomorphism. -/
theorem ex217QB_not_isHomeomorphism : ¬ Engelking.IsHomeomorphism ex217QB := by
  intro hh
  apply ex217QB_one_not_isIsolatedPoint
  have h1 := ex217_one_isIsolatedPoint
  rw [Engelking.isIsolatedPoint_iff_isOpen_singleton] at h1
  have himg := (Engelking.isHomeomorphism_iff.1 hh).isOpenMap _ h1
  rw [Set.image_singleton] at himg
  rw [Engelking.isIsolatedPoint_iff_isOpen_singleton]
  exact himg

/-- Engelking 2.4.17. The restriction `q_B : A → q(A)` of the natural map is not a quotient mapping. -/
theorem ex217QB_not_isQuotientMapping : ¬ Engelking.IsQuotientMapping ex217QB := by
  intro hq
  have hq' := (Engelking.isQuotientMapping_iff.1 hq).2
  apply ex217QB_one_not_isIsolatedPoint
  have h1 := ex217_one_isIsolatedPoint
  rw [Engelking.isIsolatedPoint_iff_isOpen_singleton] at h1
  rw [Engelking.isIsolatedPoint_iff_isOpen_singleton, ← hq'.isOpen_preimage]
  have hpre : ex217QB ⁻¹' {ex217QB ex217Pt} = {ex217Pt} := by
    ext x
    simp only [Set.mem_preimage, Set.mem_singleton_iff]
    exact ex217QB_injective.eq_iff
  rw [hpre]
  exact h1

end Engelking

end I2_4_17

section I2_4_18

open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.4.18. Let `g` be the continuous combination of compatible continuous mappings
`f_s : A_s → Y` of a cover `{A_s}` of `X`. Suppose that for every index in `S0` the restriction of
`f_s` to its image `f_s(A_s)` is a quotient mapping, and that the images `{f_s(A_s)}_{s ∈ S0}` form
either an open cover of `Y` or a locally finite closed cover of `Y`. Then `g` is a quotient
mapping. -/
theorem isQuotientMapping_combination_of_quotient_restrictions {S : Type*}
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (A : S → Set X) (hA : IsCover A)
    (f : ∀ s, A s → Y) (hf_cont : ∀ s, Continuous (f s)) (hcompat : AreCompatible A f)
    (g : X → Y) (hg : IsCombination A f g) (hg_cont : Continuous g)
    (S0 : Set S)
    (hS0_quot : ∀ s ∈ S0, IsQuotientMapping (Set.rangeFactorization (f s)))
    (hS0_cover :
      IsOpenCover (fun s : S0 => Set.range (f s)) ∨
        (IsClosedCover (fun s : S0 => Set.range (f s)) ∧
          LocallyFiniteFamily (fun s : S0 => Set.range (f s)))) :
    IsQuotientMapping g := by
  -- The cover, continuity and compatibility hypotheses are not needed for this argument.
  have _ := hA
  have _ := hf_cont
  have _ := hcompat
  -- Both cases of the hypothesis on `S0` give a cover of `Y` by the ranges `f_s(A_s)`, `s ∈ S0`.
  have hcov : (⋃ s : S0, Set.range (f s)) = univ :=
    hS0_cover.elim (fun h => h.1) (fun h => h.1.1)
  -- `g` is surjective: each point of `Y` lies in some `f_s(A_s)`, and `g` agrees with `f_s` on `A_s`.
  have hsurj : Function.Surjective g := by
    intro y
    have hy : y ∈ ⋃ s : S0, Set.range (f s) := by rw [hcov]; trivial
    obtain ⟨s, a, ha⟩ := mem_iUnion.1 hy
    exact ⟨a.1, (hg s a).trans ha⟩
  -- Coinduction: a set `U` with open (resp. closed) preimage is open (resp. closed), using that
  -- each restriction `f_s|A_s : A_s → f_s(A_s)` is quotient, plus the cover hypothesis.
  have hcoind : IsCoinducing g := by
    rcases hS0_cover with hopen | hclosed
    · have hRo : ∀ s : S0, IsOpen (Set.range (f s)) := fun s => hopen.2 s
      have hiff : ∀ U : Set Y, IsOpen (g ⁻¹' U) ↔ IsOpen U := by
        intro U
        refine ⟨fun hU => ?_, fun hU => hg_cont.isOpen_preimage U hU⟩
        have hsub : ∀ s : S0, IsOpen (Set.range (f s) ∩ U) := by
          intro s
          have hq := isQuotientMapping_iff.1 (hS0_quot s s.2)
          have hpre : IsOpen (Set.rangeFactorization (f s) ⁻¹'
              (Subtype.val ⁻¹' U : Set (Set.range (f s)))) := by
            have heq : Set.rangeFactorization (f s) ⁻¹' (Subtype.val ⁻¹' U : Set (Set.range (f s)))
                = Subtype.val ⁻¹' (g ⁻¹' U) := by
              ext a
              simp [Set.rangeFactorization, hg s a]
            rw [heq]
            exact hU.preimage continuous_subtypeVal
          have hV : IsOpen (Subtype.val ⁻¹' U : Set (Set.range (f s))) :=
            hq.2.isCoinducing.isOpen_preimage.1 hpre
          have himg := (hRo s).isOpenMap_subtypeVal _ hV
          rwa [Subtype.image_preimage_coe] at himg
        have h1 : (⋃ s : S0, Set.range (f s) ∩ U) = (⋃ s : S0, Set.range (f s)) ∩ U :=
          (Set.iUnion_inter _ _).symm
        rw [hcov, univ_inter] at h1
        rw [← h1]
        exact isOpen_iUnion hsub
      exact IsCoinducing.of_isOpen_preimage_iff_isOpen hiff
    · have hRc : ∀ s : S0, IsClosed (Set.range (f s)) := fun s => hclosed.1.2 s
      have hiff : ∀ F : Set Y, IsClosed (g ⁻¹' F) ↔ IsClosed F := by
        intro F
        refine ⟨fun hF => ?_, fun hF => hF.preimage hg_cont⟩
        have hsub : ∀ s : S0, IsClosed (Set.range (f s) ∩ F) := by
          intro s
          have hq := isQuotientMapping_iff.1 (hS0_quot s s.2)
          have hpre : IsClosed (Set.rangeFactorization (f s) ⁻¹'
              (Subtype.val ⁻¹' F : Set (Set.range (f s)))) := by
            have heq : Set.rangeFactorization (f s) ⁻¹' (Subtype.val ⁻¹' F : Set (Set.range (f s)))
                = Subtype.val ⁻¹' (g ⁻¹' F) := by
              ext a
              simp [Set.rangeFactorization, hg s a]
            rw [heq]
            exact hF.preimage continuous_subtypeVal
          have hV : IsClosed (Subtype.val ⁻¹' F : Set (Set.range (f s))) :=
            hq.2.isCoinducing.isClosed_preimage.1 hpre
          have himg := (hRc s).isClosedMap_subtypeVal _ hV
          rwa [Subtype.image_preimage_coe] at himg
        have hloc : LocallyFinite (fun s : S0 => Set.range (f s) ∩ F) :=
          (locallyFiniteFamily_iff.1 hclosed.2).subset fun s => inter_subset_left
        have h1 : (⋃ s : S0, Set.range (f s) ∩ F) = (⋃ s : S0, Set.range (f s)) ∩ F :=
          (Set.iUnion_inter _ _).symm
        rw [hcov, univ_inter] at h1
        rw [← h1]
        exact hloc.isClosed_iUnion hsub
      exact IsCoinducing.of_isClosed_preimage_iff_isClosed hiff
  exact isQuotientMapping_iff.2 ⟨hg_cont, ⟨hcoind, hsurj⟩⟩

end Engelking

end I2_4_18

section I2_4_20

open Set Topology

namespace Engelking

-- LOCAL DEF: the subspace `ℝ ∖ {1/2, 1/3, …}` of `ℝ`, used for `X₁ = Y₁` in 2.4.20.
-- It is not in the glossary because it is defined only inside this example.
/-- Engelking 2.4.20 (local): the set of real numbers different from every `1/n` with `n ≥ 2`. -/
def ex2420Set : Set ℝ := {x : ℝ | ∀ n : ℕ, 2 ≤ n → x ≠ 1 / (n : ℝ)}

-- LOCAL DEF: the space `X₁ = Y₁`, the subspace of `ℝ` on `ex2420Set`.
/-- Engelking 2.4.20 (local): the space `ℝ ∖ {1/2, 1/3, …}` with the subspace topology from `ℝ`. -/
abbrev Ex2420X1 : Type := ↥ex2420Set

-- LOCAL DEF: the point `0` of `X₁ = Y₁`.
/-- Engelking 2.4.20 (local): the point `0` of `ℝ ∖ {1/2, 1/3, …}`. -/
def ex2420Zero : Ex2420X1 := ⟨0, fun n hn h => by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hpos : (0 : ℝ) < 1 / (n : ℝ) := one_div_pos.mpr (by linarith)
  linarith⟩

-- LOCAL DEF: the set `F = {(1/i + π/j, i + 1/j) : i, j = 2, 3, …}` of 2.4.20, as a subset of `X₁ × X₂`.
/-- Engelking 2.4.20 (local): the set of pairs `(1/i + π/j, i + 1/j)` with `i, j ≥ 2`, a subset of `X₁ × ℝ`. -/
def ex2420F : Set (Ex2420X1 × ℝ) :=
  {p | ∃ i j : ℕ, 2 ≤ i ∧ 2 ≤ j ∧ (p.1 : ℝ) = 1 / (i : ℝ) + Real.pi / (j : ℝ) ∧ p.2 = (i : ℝ) + 1 / (j : ℝ)}

-- LOCAL DEF: the map `f = f₁ × f₂ : X₁ × X₂ → Y₁ × Y₂`, with `f₁ = id` and `f₂` the natural map onto `Y₂`.
/-- Engelking 2.4.20 (local): the product `f = id × f₂ : ℝ-subspace × ℝ → ℝ-subspace × Y₂`. -/
noncomputable def ex2420Map : Ex2420X1 × ℝ → Ex2420X1 × Example1417Space :=
  Prod.map id example1417Map

/-! Helpers for 2.4.20. The set `S = {0} ∪ {1/j : j ≥ 2}` is compact, so each piece
`{(1/i + π s, i + s) : s ∈ S}` is compact, and the pieces (indexed by `i ≥ 2`) form a locally
finite family in `ℝ × ℝ`. Their union `G` is closed, and `F` is the part of `G` lying over `X₁`:
the point with `s = 0` has first coordinate `1/i`, which is excluded from `X₁`. -/

/-- The set `{0} ∪ {1/j : j ≥ 2}` (the values `1/(n+2)` together with `0`). -/
private noncomputable def ex2420S : Set ℝ := insert 0 (Set.range fun n : ℕ => 1 / ((n : ℝ) + 2))

private lemma ex2420S_nonneg {s : ℝ} (hs : s ∈ ex2420S) : 0 ≤ s := by
  rcases hs with rfl | ⟨n, rfl⟩
  · exact le_rfl
  · show (0 : ℝ) ≤ 1 / ((n : ℝ) + 2)
    positivity

private lemma ex2420S_isCompact : IsCompact ex2420S := by
  have ht : Filter.Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 2)) Filter.atTop (nhds 0) := by
    have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp
      (Filter.tendsto_add_atTop_nat 1)
    refine Filter.Tendsto.congr (fun n => ?_) h
    simp only [Function.comp_apply]
    congr 1
    push_cast
    ring
  exact ht.isCompact_insert_range

/-- The piece of `G` over the index `i`: the points `(1/i + π s, i + s)` with `s ∈ S`,
for `i ≥ 2` (empty otherwise). -/
private noncomputable def ex2420Piece (i : ℕ) : Set (ℝ × ℝ) :=
  (fun s : ℝ => (1 / (i : ℝ) + Real.pi * s, (i : ℝ) + s)) '' {s : ℝ | 2 ≤ i ∧ s ∈ ex2420S}

private lemma isClosed_ex2420Piece (i : ℕ) : IsClosed (ex2420Piece i) := by
  unfold ex2420Piece
  by_cases hi : 2 ≤ i
  · have hset : {s : ℝ | 2 ≤ i ∧ s ∈ ex2420S} = ex2420S := by
      ext s
      simp [hi]
    rw [hset]
    exact (ex2420S_isCompact.image (by fun_prop)).isClosed
  · have hset : {s : ℝ | 2 ≤ i ∧ s ∈ ex2420S} = ∅ := by
      ext s
      simp [hi]
    rw [hset]
    simp

private lemma locallyFinite_ex2420Piece : LocallyFinite ex2420Piece := by
  intro p
  refine ⟨{q : ℝ × ℝ | q.2 < p.2 + 1}, ?_, ?_⟩
  · exact (isOpen_lt continuous_snd continuous_const).mem_nhds (by
      show p.2 < p.2 + 1
      linarith)
  · apply (Set.finite_Iic ⌈p.2 + 1⌉₊).subset
    rintro i ⟨q, ⟨s, hsmem, hsq⟩, hq2⟩
    have hq2' : (i : ℝ) + s < p.2 + 1 := by
      rw [← hsq] at hq2
      exact hq2
    have hs0 := ex2420S_nonneg hsmem.2
    have hi : (i : ℝ) ≤ p.2 + 1 := by linarith
    exact Set.mem_Iic.2 (by exact_mod_cast hi.trans (Nat.le_ceil _))

private lemma ex2420F_eq_preimage_union :
    ex2420F = (Prod.map Subtype.val id) ⁻¹' (⋃ i, ex2420Piece i) := by
  ext ⟨a, b⟩
  simp only [Set.mem_preimage, Set.mem_iUnion, Prod.map_apply, id_eq, ex2420Piece,
    Set.mem_image, Set.mem_ofPred_eq, Prod.mk.injEq]
  constructor
  · rintro ⟨i, j, hi, hj, ha, hb⟩
    obtain ⟨k, rfl⟩ : ∃ k, j = k + 2 := ⟨j - 2, by omega⟩
    refine ⟨i, 1 / ((k : ℝ) + 2), ⟨hi, Set.mem_insert_of_mem _ ⟨k, rfl⟩⟩, ?_, ?_⟩
    · rw [ha]
      push_cast
      ring
    · have hb' : b = (i : ℝ) + 1 / ((k + 2 : ℕ) : ℝ) := hb
      rw [hb']
      push_cast
      ring
  · rintro ⟨i, s, ⟨hi, hsS⟩, h1, h2⟩
    rcases hsS with hs0 | ⟨n, rfl⟩
    · exfalso
      apply (a.2 i hi)
      rw [← h1, hs0]
      ring
    · refine ⟨i, n + 2, hi, by omega, ?_, ?_⟩
      · rw [← h1]
        push_cast
        ring
      · rw [← h2]
        push_cast
        ring

/-- The set `F` is closed in `X₁ × ℝ`. -/
private lemma isClosed_ex2420F' : IsClosed ex2420F := by
  have hT : IsClosed (⋃ i, ex2420Piece i) :=
    locallyFinite_ex2420Piece.isClosed_iUnion isClosed_ex2420Piece
  rw [ex2420F_eq_preimage_union]
  exact hT.preimage (continuous_subtypeVal.prodMap continuous_id)

/-- The irrationality of `π` gives that `1/i + π/j` never equals some `1/n` with `n ≥ 2`. -/
private lemma mem_ex2420Set_of (i j : ℕ) (hj : 2 ≤ j) :
    (1 / (i : ℝ) + Real.pi / (j : ℝ)) ∈ ex2420Set := by
  intro n _hn heq
  have hjR : (0 : ℝ) < (j : ℝ) := by
    have : (2 : ℝ) ≤ j := by exact_mod_cast hj
    linarith
  have h2 : Real.pi / (j : ℝ) = 1 / (n : ℝ) - 1 / (i : ℝ) := by linarith
  have h3 : Real.pi = (1 / (n : ℝ) - 1 / (i : ℝ)) * (j : ℝ) := by
    rw [div_eq_iff hjR.ne'] at h2
    exact h2
  exact irrational_pi (Set.mem_range.2 ⟨(1 / (n : ℚ) - 1 / (i : ℚ)) * (j : ℚ), by
    push_cast
    exact h3.symm⟩)

/-- For `j ≥ 2`, the number `i + 1/j` is not a positive integer. -/
private lemma ex2420_nonint (i j : ℕ) (hj : 2 ≤ j) : ((i : ℝ) + 1 / (j : ℝ)) ∉ posIntegers := by
  rintro ⟨n, _hn, hx⟩
  have hjR : (0 : ℝ) < (j : ℝ) := by
    have : (2 : ℝ) ≤ j := by exact_mod_cast hj
    linarith
  have hjpos : (0 : ℝ) < 1 / (j : ℝ) := one_div_pos.mpr hjR
  have hjlt : 1 / (j : ℝ) < 1 := by
    rw [div_lt_one hjR]
    have : (2 : ℝ) ≤ j := by exact_mod_cast hj
    linarith
  have h0 : (0 : ℝ) < (((n : ℤ) - (i : ℤ) : ℤ) : ℝ) := by
    push_cast
    linarith
  have h1 : (((n : ℤ) - (i : ℤ) : ℤ) : ℝ) < 1 := by
    push_cast
    linarith
  have h0' : (0 : ℤ) < (n : ℤ) - (i : ℤ) := by exact_mod_cast h0
  have h1' : (n : ℤ) - (i : ℤ) < 1 := by exact_mod_cast h1
  omega

/-- Engelking 2.4.20. The natural map `f₂ : ℝ → Y₂` onto the space obtained by identifying the
positive integers to a point is a closed mapping. -/
theorem isClosedMapping_example1417Map : IsClosedMapping example1417Map :=
  example1417Map_isClosedMapping

/-- Engelking 2.4.20. The set `F` is closed in `X₁ × X₂`. -/
theorem isClosed_ex2420F : IsClosed ex2420F :=
  isClosed_ex2420F'

/-- Engelking 2.4.20. The point `(0, f₂(1))` lies in the closure of `f(F)`. -/
theorem ex2420_zero_point_mem_closure_image :
    (ex2420Zero, example1417Map 1) ∈ closure (ex2420Map '' ex2420F) := by
  rw [mem_closure_iff_nhds]
  intro t ht
  rw [nhds_prod_eq, Filter.mem_prod_iff] at ht
  obtain ⟨A, hA, B, hB, hAB⟩ := ht
  rw [nhds_subtype] at hA
  obtain ⟨V, hV, hVA⟩ := Filter.mem_comap.1 hA
  have hz : ((ex2420Zero : Ex2420X1) : ℝ) = 0 := rfl
  obtain ⟨ε, hε, hεV⟩ := Metric.mem_nhds_iff.1 hV
  rw [hz] at hεV
  obtain ⟨O, hOB, hO, hO1⟩ := mem_nhds_iff.1 hB
  have h1pos : (1 : ℝ) ∈ posIntegers := ⟨1, Nat.one_pos, by norm_num⟩
  have hnone : ∀ n : ℕ, 0 < n → example1417Map (n : ℝ) = example1417Map 1 := by
    intro n hn
    rw [example1417Map_of_mem (x := (n : ℝ)) ⟨n, hn, rfl⟩, example1417Map_of_mem h1pos]
  have hUo : IsOpen (example1417Map ⁻¹' O) := hO.preimage continuous_coinduced_rng
  -- Choose a large index `I ≥ 2` with `1/I < ε/2`.
  obtain ⟨I, hI2, hIε⟩ : ∃ I : ℕ, 2 ≤ I ∧ 1 / (I : ℝ) < ε / 2 := by
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (show (0 : ℝ) < ε / 2 by linarith)
    refine ⟨m + 2, by omega, lt_of_le_of_lt ?_ hm⟩
    exact one_div_le_one_div_of_le (by positivity) (by push_cast; linarith)
  have hIU : (I : ℝ) ∈ example1417Map ⁻¹' O := by
    show example1417Map (I : ℝ) ∈ O
    rw [hnone I (by omega)]
    exact hO1
  obtain ⟨δ, hδ, hδU⟩ := Metric.isOpen_iff.1 hUo _ hIU
  -- Choose a large index `J ≥ 2` with `1/J < min δ (ε/8)`.
  obtain ⟨J, hJ2, hJδ, hJε⟩ : ∃ J : ℕ, 2 ≤ J ∧ 1 / (J : ℝ) < δ ∧ 1 / (J : ℝ) < ε / 8 := by
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (lt_min hδ (show (0 : ℝ) < ε / 8 by linarith))
    have hmJ : 1 / ((m : ℝ) + 2) < min δ (ε / 8) :=
      lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) (by linarith)) hm
    refine ⟨m + 2, by omega, ?_, ?_⟩
    · push_cast
      exact lt_of_lt_of_le hmJ (min_le_left _ _)
    · push_cast
      exact lt_of_lt_of_le hmJ (min_le_right _ _)
  have hJpos : (0 : ℝ) < (J : ℝ) := by
    have : (2 : ℝ) ≤ J := by exact_mod_cast hJ2
    linarith
  -- The point `x = I + 1/J` lies in `U = f₂⁻¹(O)`.
  have hxU : (I : ℝ) + 1 / (J : ℝ) ∈ example1417Map ⁻¹' O := by
    apply hδU
    rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (one_div_pos.mpr hJpos)]
    exact hJδ
  have hBmem : example1417Map ((I : ℝ) + 1 / (J : ℝ)) ∈ B := hOB hxU
  -- The point `a = 1/I + π/J` lies in `X₁` and close to `0`.
  have ha : (1 / (I : ℝ) + Real.pi / (J : ℝ)) ∈ ex2420Set := mem_ex2420Set_of I J hJ2
  have hpos : 0 < 1 / (I : ℝ) + Real.pi / (J : ℝ) := by
    have : (0 : ℝ) < 1 / (I : ℝ) := by
      apply one_div_pos.mpr
      have : (2 : ℝ) ≤ I := by exact_mod_cast hI2
      linarith
    have : 0 < Real.pi / (J : ℝ) := div_pos Real.pi_pos hJpos
    linarith
  have hsmall : 1 / (I : ℝ) + Real.pi / (J : ℝ) < ε := by
    have hπJ : Real.pi / (J : ℝ) ≤ 4 * (1 / (J : ℝ)) := by
      rw [div_eq_mul_one_div]
      exact mul_le_mul_of_nonneg_right Real.pi_le_four (by positivity)
    linarith
  set a : Ex2420X1 := ⟨1 / (I : ℝ) + Real.pi / (J : ℝ), ha⟩ with ha_def
  have haA : a ∈ A := by
    apply hVA
    apply hεV
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hpos]
    exact hsmall
  have hq : ((a, (I : ℝ) + 1 / (J : ℝ)) : Ex2420X1 × ℝ) ∈ ex2420F :=
    ⟨I, J, hI2, hJ2, rfl, rfl⟩
  exact ⟨ex2420Map (a, (I : ℝ) + 1 / (J : ℝ)), hAB (Set.mk_mem_prod haA hBmem),
    (a, (I : ℝ) + 1 / (J : ℝ)), hq, rfl⟩

/-- Engelking 2.4.20. The point `(0, f₂(1))` does not lie in `f(F)`. -/
theorem ex2420_zero_point_not_mem_image :
    (ex2420Zero, example1417Map 1) ∉ ex2420Map '' ex2420F := by
  rintro ⟨q, ⟨i, j, hi, hj, hq1, -⟩, hq⟩
  have h0 : ((q.1 : Ex2420X1) : ℝ) = 0 :=
    congrArg (fun p : Ex2420X1 × Example1417Space => ((p.1 : Ex2420X1) : ℝ)) hq
  have hsum : 1 / (i : ℝ) + Real.pi / (j : ℝ) = 0 := by
    rw [← hq1]
    exact h0
  have hipos : (0 : ℝ) < (i : ℝ) := by
    have : (2 : ℝ) ≤ i := by exact_mod_cast hi
    linarith
  have hjpos : (0 : ℝ) < (j : ℝ) := by
    have : (2 : ℝ) ≤ j := by exact_mod_cast hj
    linarith
  have h1 : 0 < 1 / (i : ℝ) := one_div_pos.mpr hipos
  have h2 : 0 < Real.pi / (j : ℝ) := div_pos Real.pi_pos hjpos
  linarith

/-- Engelking 2.4.20. The image `f(F)` is not closed in `Y₁ × Y₂`. -/
theorem not_isClosed_image_ex2420F : ¬ IsClosed (ex2420Map '' ex2420F) := by
  intro hc
  have hmem := ex2420_zero_point_mem_closure_image
  rw [hc.closure_eq] at hmem
  exact ex2420_zero_point_not_mem_image hmem

/-- Engelking 2.4.20. The set `F` is the full preimage of its image under `f`. -/
theorem ex2420F_eq_preimage_image : ex2420F = ex2420Map ⁻¹' (ex2420Map '' ex2420F) := by
  ext q
  constructor
  · intro hq
    exact ⟨q, hq, rfl⟩
  · rintro ⟨p, hp, hpq⟩
    have hpq' : (p.1, example1417Map p.2) = (q.1, example1417Map q.2) := hpq
    obtain ⟨h1, h2⟩ := Prod.mk.inj hpq'
    obtain ⟨i, j, hi, hj, -, hp2⟩ := id hp
    have hpN : p.2 ∉ posIntegers := by
      rw [hp2]
      exact ex2420_nonint i j hj
    have hqN : q.2 ∉ posIntegers := by
      intro hm
      rw [example1417Map_of_mem hm, example1417Map_of_not_mem hpN] at h2
      exact Option.some_ne_none _ h2
    rw [example1417Map_of_not_mem hpN, example1417Map_of_not_mem hqN] at h2
    have h2' : q.2 = p.2 := (congrArg Subtype.val (Option.some.inj h2)).symm
    have hqp : q = p := Prod.ext h1.symm h2'
    rw [hqp]
    exact hp

/-- Engelking 2.4.20. The product `f = f₁ × f₂` is not a quotient mapping. -/
theorem not_isQuotientMapping_ex2420Map : ¬ IsQuotientMapping ex2420Map := by
  intro h
  obtain ⟨-, hq⟩ := isQuotientMapping_iff.1 h
  apply not_isClosed_image_ex2420F
  apply (hq.isCoinducing.isClosed_preimage).1
  rw [← ex2420F_eq_preimage_image]
  exact isClosed_ex2420F

end Engelking

end I2_4_20

section I2_4_D_quotient_normal

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.4.D.quotient-normal. The quotient space of a normal space by a closed
equivalence relation is again normal. -/
theorem isNormalSpace_quotient_of_isClosedEquivalence {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (E : Setoid X) (hE : IsClosedEquivalence E) :
    IsNormalSpace (Quotient E) := by
  -- The natural mapping is a closed surjection, so Theorem 1.5.20 transfers normality to `X/E`.
  exact isNormalSpace_of_isClosedMapping_surjective X (Quotient E) (Quotient.mk E) hE
    Quotient.mk_surjective hX

end Engelking

end I2_4_D_quotient_normal

section I2_4_G

open Set Topology

namespace Engelking

universe u v

/-! Exercise 2.4.G: sequential and Fréchet spaces under quotient mappings. -/

-- LOCAL DEF
/-- Engelking 2.4.G. The space `{0, 1, 1/2, 1/3, …}` carrying the topology of a subspace of `ℝ`. -/
abbrev ConvergentSeqPts : Type := ↥(Set.range fun n : ℕ => (1 : ℝ) / (n : ℝ))

-- LOCAL DEF
/-- Engelking 2.4.G. The index `i` of a point `1/i` of `{0, 1, 1/2, …}` (and `0` for the point `0`),
computed as `⌊1/t⌋₊`; in Lean `1/0 = 0`, so the point `0` gets index `0`. -/
noncomputable def seqIndex (t : ℝ) : ℕ := ⌊1 / t⌋₊

-- LOCAL DEF
/-- Engelking 2.4.G. The family `𝒞` of sequences `x₀, x₁, …` in `X` with `x₀ ∈ lim xᵢ`. -/
def SeqCode (X : Type u) [TopologicalSpace X] : Type u :=
  {s : ℕ → X // s 0 ∈ seqLim s}

-- LOCAL DEF
/-- Engelking 2.4.G. The mapping `f_c : X_c → X` for `c = {xᵢ}`, where `X_c = {c} × {0,1,1/2,…}`
sends `(c, 0)` to `x₀` and `(c, 1/i)` to `xᵢ`. -/
noncomputable def fibreMap {X : Type u} [TopologicalSpace X] (c : SeqCode X) :
    Unit × ConvergentSeqPts → X :=
  fun p => c.1 (seqIndex p.2.1)

-- LOCAL DEF
/-- Engelking 2.4.G. The combined mapping `f_X : ⊕_{c∈𝒞} X_c → X`, defined by the mappings `f_c`. -/
noncomputable def sumMap (X : Type u) [TopologicalSpace X] :
    (Σ _ : SeqCode X, Unit × ConvergentSeqPts) → X :=
  fun p => fibreMap p.1 p.2

-- Fréchet spaces are sequential (bridge to Mathlib).
private theorem frechet_isSequential {Z : Type*} [TopologicalSpace Z] (h : IsFrechetSpace Z) :
    IsSequentialSpace Z := by
  have : FrechetUrysohnSpace Z := isFrechetSpace_iff.1 h
  exact isSequentialSpace_iff.2 inferInstance

-- Subspaces of Fréchet spaces are Fréchet.
private theorem frechet_subspace {Z : Type*} [TopologicalSpace Z] (h : IsFrechetSpace Z)
    (M : Set Z) : IsFrechetSpace ↥M := by
  have : FrechetUrysohnSpace Z := isFrechetSpace_iff.1 h
  exact isFrechetSpace_iff.2 inferInstance

-- A space all of whose subspaces are sequential is Fréchet.
private theorem frechet_of_hereditarily_sequential {Z : Type*} [TopologicalSpace Z]
    (h : ∀ M : Set Z, IsSequentialSpace ↥M) : IsFrechetSpace Z := by
  unfold IsFrechetSpace
  intro A x hx
  by_cases hxA : x ∈ A
  · exact ⟨fun _ => x, fun _ => hxA, mem_seqLim_iff.2 tendsto_const_nhds⟩
  · set M : Set Z := insert x A with hMdef
    have : SequentialSpace ↥M := isSequentialSpace_iff.1 (h M)
    set S : Set ↥M := {p | p.1 ∈ A} with hSdef
    have hS : ¬ IsClosed S := by
      intro hc
      have hmem : (⟨x, Set.mem_insert x A⟩ : ↥M) ∈ closure S := by
        rw [closure_subtype]
        have himg : Subtype.val '' S = A := by
          ext y
          constructor
          · rintro ⟨p, hp, rfl⟩
            exact hp
          · intro hy
            exact ⟨⟨y, Set.mem_insert_of_mem x hy⟩, hy, rfl⟩
        rw [himg]
        exact hx
      rw [hc.closure_eq] at hmem
      exact hxA hmem
    have hnsc : ¬ IsSeqClosed S := fun h' => hS (isSeqClosed_iff_isClosed.1 h')
    simp only [IsSeqClosed, not_forall] at hnsc
    obtain ⟨s, p, hs, hp, hpS⟩ := hnsc
    have hpx : p.1 = x := by
      rcases Set.mem_insert_iff.1 p.2 with h1 | h1
      · exact h1
      · exact absurd h1 hpS
    refine ⟨fun n => (s n).1, fun n => hs n, mem_seqLim_iff.2 ?_⟩
    have := (continuous_subtypeVal.tendsto p).comp hp
    rw [hpx] at this
    exact this

open Filter

/-! Helpers for the combined mapping `sumMap X`. -/

-- The index of `1/m` in `{0, 1, 1/2, …}` is `m`.
private theorem seqIndex_recip (m : ℕ) : seqIndex (1 / (m : ℝ)) = m := by
  simp [seqIndex]

private theorem seqIndex_zero : seqIndex 0 = 0 := by
  simp [seqIndex]

-- Distinct points `1/m`, `1/n` (with `n ≥ 1`) are at least `1/(n(n+1))` apart.
private theorem recip_sep (n : ℕ) (hn : 0 < n) (m : ℕ) (hm : m ≠ n) :
    1 / ((n : ℝ) * ((n : ℝ) + 1)) ≤ |1 / (m : ℝ) - 1 / (n : ℝ)| := by
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  have hkey : 1 / ((n : ℝ) * ((n : ℝ) + 1)) = 1 / (n : ℝ) - 1 / ((n : ℝ) + 1) := by
    field_simp
    ring
  rcases Nat.eq_zero_or_pos m with h0 | hmpos
  · subst h0
    simp only [Nat.cast_zero, div_zero, zero_sub, abs_neg]
    rw [abs_of_pos (by positivity)]
    apply one_div_le_one_div_of_le (by positivity)
    nlinarith
  · have hmR : (0 : ℝ) < m := by exact_mod_cast hmpos
    rcases lt_or_gt_of_ne hm with hlt | hgt
    · have hlt' : (m : ℝ) + 1 ≤ n := by exact_mod_cast hlt
      have hdiff : 1 / (m : ℝ) - 1 / (n : ℝ) = ((n : ℝ) - m) / ((m : ℝ) * n) := by
        field_simp
      rw [hdiff, abs_of_nonneg (div_nonneg (by linarith) (by positivity))]
      rw [div_le_div_iff₀ (by positivity) (by positivity)]
      have h1 : (1 : ℝ) ≤ n - m := by linarith
      nlinarith [mul_le_mul_of_nonneg_right h1 (by positivity : (0 : ℝ) ≤ n * (n + 1)),
        mul_le_mul_of_nonneg_left (show (m : ℝ) ≤ n + 1 by linarith) hnR.le]
    · have hgt' : (n : ℝ) + 1 ≤ m := by exact_mod_cast hgt
      have h1 : 1 / (m : ℝ) ≤ 1 / ((n : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) hgt'
      have h2 : 1 / (m : ℝ) - 1 / (n : ℝ) ≤ 0 := by
        have : 1 / (m : ℝ) ≤ 1 / (n : ℝ) := one_div_le_one_div_of_le hnR (by linarith)
        linarith
      rw [abs_of_nonpos h2, hkey]
      linarith

-- The sequence `1/1, 1/2, …` in `ConvergentSeqPts` and the point `0`.
private noncomputable def ptSeq (k : ℕ) : ConvergentSeqPts := ⟨1 / ((k + 1 : ℕ) : ℝ), ⟨k + 1, rfl⟩⟩

private def zeroSeq : ConvergentSeqPts := ⟨0, ⟨0, by simp⟩⟩

private theorem tendsto_ptSeq : Tendsto ptSeq atTop (𝓝 zeroSeq) := by
  refine tendsto_subtype_rng.2 ?_
  show Tendsto (fun k : ℕ => 1 / ((k + 1 : ℕ) : ℝ)) atTop (𝓝 0)
  simp only [Nat.cast_add, Nat.cast_one]
  exact tendsto_one_div_add_atTop_nhds_zero_nat

-- Continuity of `t ↦ c (seqIndex t)` on `ConvergentSeqPts`, for a convergent sequence `c`.
private theorem continuous_seqIndex_comp {X : Type u} [TopologicalSpace X] (c : ℕ → X)
    (hc : Tendsto c atTop (𝓝 (c 0))) :
    Continuous (fun t : ConvergentSeqPts => c (seqIndex t.1)) := by
  rw [continuous_iff_continuousAt]
  intro t
  obtain ⟨m, hm⟩ := t.2
  dsimp only at hm
  rcases Nat.eq_zero_or_pos m with h0 | hmpos
  · -- the point `0`
    subst h0
    have ht0 : t.1 = 0 := by rw [← hm]; simp
    have hgt : (fun t : ConvergentSeqPts => c (seqIndex t.1)) t = c 0 := by
      simp only [ht0, seqIndex_zero]
    unfold ContinuousAt
    rw [hgt]
    intro V hV
    rw [Filter.mem_map]
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hc.eventually_mem hV)
    have hsmall : ∀ᶠ t' in 𝓝 t, t'.1 < 1 / ((N : ℝ) + 1) :=
      (continuous_subtypeVal.tendsto t).eventually
        (gt_mem_nhds (by rw [ht0]; positivity))
    filter_upwards [hsmall] with t' ht'
    obtain ⟨k, hk⟩ := t'.2
    dsimp only at hk
    rcases Nat.eq_zero_or_pos k with hk0 | hkpos
    · subst hk0
      have : t'.1 = 0 := by rw [← hk]; simp
      simp only [Set.mem_preimage, this, seqIndex_zero]
      exact mem_of_mem_nhds hV
    · rw [← hk] at ht'
      have hkR : (0 : ℝ) < k := by exact_mod_cast hkpos
      have hlt := (one_div_lt_one_div hkR (by positivity)).1 ht'
      have hNk : N ≤ k := by
        have : (N : ℝ) ≤ k := by linarith
        exact_mod_cast this
      simp only [Set.mem_preimage]
      rw [← hk, seqIndex_recip]
      exact hN k hNk
  · -- an isolated point `1/m`
    have hfilter : ∀ᶠ t' in 𝓝 t, t' = t := by
      rw [Metric.eventually_nhds_iff]
      refine ⟨1 / ((m : ℝ) * ((m : ℝ) + 1)), by positivity, fun y hy => ?_⟩
      rw [Subtype.dist_eq, Real.dist_eq] at hy
      obtain ⟨k, hk⟩ := y.2
      dsimp only at hk
      rw [← hk, ← hm] at hy
      have hkm : k = m := by
        by_contra hne
        exact absurd hy (not_lt.2 (recip_sep m hmpos k hne))
      apply Subtype.ext
      rw [← hk, ← hm, hkm]
    unfold ContinuousAt
    have hev : (fun _ : ConvergentSeqPts => c (seqIndex t.1)) =ᶠ[𝓝 t]
        (fun t' : ConvergentSeqPts => c (seqIndex t'.1)) :=
      hfilter.mono fun y hy => by rw [hy]
    exact tendsto_const_nhds.congr' hev

private theorem continuous_fibreMap {X : Type u} [TopologicalSpace X] (c : SeqCode X) :
    Continuous (fibreMap c) :=
  (continuous_seqIndex_comp c.1 (mem_seqLim_iff.1 c.2)).comp continuous_snd

private theorem continuous_sumMap (X : Type u) [TopologicalSpace X] :
    Continuous (sumMap X) :=
  continuous_sigma fun c => continuous_fibreMap c

-- A quotient-type criterion: a continuous surjection whose closed preimages are closed.
private theorem isQuotientMap_of_closed {Z W : Type*} [TopologicalSpace Z] [TopologicalSpace W]
    {g : Z → W} (hc : Continuous g) (hs : Function.Surjective g)
    (h : ∀ A : Set W, IsClosed (g ⁻¹' A) → IsClosed A) : IsQuotientMap g :=
  isQuotientMap_iff_isClosed.2 ⟨hs, fun s => ⟨fun hs' => hs'.preimage hc, h s⟩⟩

-- Shifting a sequence, with a prescribed value `p` at index `0`.
private def shiftSeq {X : Type u} (p : X) (s : ℕ → X) : ℕ → X :=
  fun k => if k = 0 then p else s (k - 1)

private theorem shiftSeq_zero {X : Type u} (p : X) (s : ℕ → X) : shiftSeq p s 0 = p := by
  simp [shiftSeq]

private theorem shiftSeq_succ {X : Type u} (p : X) (s : ℕ → X) (k : ℕ) :
    shiftSeq p s (k + 1) = s k := by
  simp [shiftSeq]

private theorem tendsto_shiftSeq {X : Type u} [TopologicalSpace X] {p : X} {s : ℕ → X}
    (h : Tendsto s atTop (𝓝 p)) : Tendsto (shiftSeq p s) atTop (𝓝 p) := by
  refine (h.comp (tendsto_sub_atTop_nat 1)).congr' ?_
  filter_upwards [eventually_ge_atTop 1] with k hk
  show s (k - 1) = shiftSeq p s k
  unfold shiftSeq
  simp [show k ≠ 0 by omega]

-- The sequence `c` with `c 0 = p`, `c (k+1) = s k` lies in the family `SeqCode X`.
private def codeOf {X : Type u} [TopologicalSpace X] (p : X) (s : ℕ → X)
    (h : Tendsto s atTop (𝓝 p)) : SeqCode X :=
  ⟨shiftSeq p s, by
    rw [shiftSeq_zero]
    exact mem_seqLim_iff.2 (tendsto_shiftSeq h)⟩

private theorem sumMap_point {X : Type u} [TopologicalSpace X] (c : SeqCode X) (k : ℕ) :
    sumMap X ⟨c, ((), ptSeq k)⟩ = c.1 (k + 1) := by
  show c.1 (seqIndex (ptSeq k).1) = c.1 (k + 1)
  have h : seqIndex (ptSeq k).1 = k + 1 := seqIndex_recip (k + 1)
  rw [h]

private theorem sumMap_zero {X : Type u} [TopologicalSpace X] (c : SeqCode X) :
    sumMap X ⟨c, ((), zeroSeq)⟩ = c.1 0 := by
  show c.1 (seqIndex (zeroSeq).1) = c.1 0
  have h : seqIndex (zeroSeq).1 = 0 := seqIndex_zero
  rw [h]

private theorem sum_point_tendsto {X : Type u} [TopologicalSpace X] (c : SeqCode X) :
    Tendsto (fun k => (⟨c, ((), ptSeq k)⟩ : Σ _ : SeqCode X, Unit × ConvergentSeqPts)) atTop
      (𝓝 ⟨c, ((), zeroSeq)⟩) :=
  (continuous_sigmaMk.tendsto _).comp (tendsto_const_nhds.prodMk_nhds tendsto_ptSeq)

private theorem sumMap_surjective (X : Type u) [TopologicalSpace X] :
    Function.Surjective (sumMap X) := by
  intro x
  let c : SeqCode X := ⟨fun _ => x, mem_seqLim_iff.2 tendsto_const_nhds⟩
  exact ⟨⟨c, ((), zeroSeq)⟩, (sumMap_zero c).trans rfl⟩

private instance instFirstCountableSum (X : Type u) [TopologicalSpace X] :
    FirstCountableTopology (Σ _ : SeqCode X, Unit × ConvergentSeqPts) :=
  ⟨fun x => by
    rw [Sigma.nhds_eq]
    exact Filter.map.isCountablyGenerated _ _⟩

private theorem firstCountableTopology_isSequential {Z : Type*} [TopologicalSpace Z]
    [FirstCountableTopology Z] : IsSequentialSpace Z :=
  isSequentialSpace_iff.2 inferInstance

-- Closed-set test for `sumMap` (the core of Engelking 2.4.G(b), for a sequential `X`).
private theorem isClosed_of_sumMap_preimage_closed {X : Type u} [TopologicalSpace X]
    [SequentialSpace X] (A : Set X) (hA : IsClosed (sumMap X ⁻¹' A)) : IsClosed A := by
  refine IsSeqClosed.isClosed ?_
  intro s p hs hp
  let c : SeqCode X := codeOf p s hp
  have hmem : ∀ k, (⟨c, ((), ptSeq k)⟩ : Σ _ : SeqCode X, Unit × ConvergentSeqPts) ∈
      sumMap X ⁻¹' A := by
    intro k
    show sumMap X ⟨c, ((), ptSeq k)⟩ ∈ A
    rw [sumMap_point]
    show shiftSeq p s (k + 1) ∈ A
    rw [shiftSeq_succ]
    exact hs k
  have h0 := hA.mem_of_tendsto (sum_point_tendsto c) (Filter.Eventually.of_forall hmem)
  have hz : sumMap X ⟨c, ((), zeroSeq)⟩ = p := by
    rw [sumMap_zero]
    exact shiftSeq_zero p s
  have h0' : sumMap X ⟨c, ((), zeroSeq)⟩ ∈ A := h0
  rwa [hz] at h0'

private theorem isQuotientMapping_sumMap_aux (X : Type u) [TopologicalSpace X]
    [SequentialSpace X] : IsQuotientMapping (sumMap X) :=
  isQuotientMapping_iff.2 ⟨continuous_sumMap X, isQuotientMap_of_closed (continuous_sumMap X)
    (sumMap_surjective X) fun A hA => isClosed_of_sumMap_preimage_closed A hA⟩

private theorem restrict_surjective {X : Type u} [TopologicalSpace X] (M : Set X) :
    Function.Surjective (M.restrictPreimage (sumMap X)) := by
  intro m
  obtain ⟨y, hy⟩ := sumMap_surjective X m.1
  refine ⟨⟨y, ?_⟩, Subtype.ext hy⟩
  rw [Set.mem_preimage, hy]
  exact m.2

-- The restriction of `sumMap` to the preimage of a sequential subspace `M` is closed-reflecting.
private theorem restrict_isClosed {X : Type u} [TopologicalSpace X] (M : Set X)
    [SequentialSpace ↥M] (A : Set ↥M)
    (hA : IsClosed (M.restrictPreimage (sumMap X) ⁻¹' A)) : IsClosed A := by
  refine IsSeqClosed.isClosed ?_
  intro s p hs hp
  have hp' : Tendsto (fun k => (s k).1) atTop (𝓝 p.1) :=
    (continuous_subtypeVal.tendsto p).comp hp
  let c : SeqCode X := codeOf p.1 (fun k => (s k).1) hp'
  have hD : ∀ k, sumMap X ⟨c, ((), ptSeq k)⟩ ∈ M := by
    intro k
    rw [sumMap_point]
    show shiftSeq p.1 (fun k => (s k).1) (k + 1) ∈ M
    rw [shiftSeq_succ]
    exact (s k).2
  have hD0 : sumMap X ⟨c, ((), zeroSeq)⟩ ∈ M := by
    rw [sumMap_zero]
    show shiftSeq p.1 (fun k => (s k).1) 0 ∈ M
    rw [shiftSeq_zero]
    exact p.2
  let D : ℕ → ↥(sumMap X ⁻¹' M) := fun k => ⟨⟨c, ((), ptSeq k)⟩, hD k⟩
  let D0 : ↥(sumMap X ⁻¹' M) := ⟨⟨c, ((), zeroSeq)⟩, hD0⟩
  have hlim : Tendsto D atTop (𝓝 D0) := tendsto_subtype_rng.2 (sum_point_tendsto c)
  have hmemA : M.restrictPreimage (sumMap X) D0 ∈ A := by
    refine hA.mem_of_tendsto hlim (Filter.Eventually.of_forall fun k => ?_)
    show M.restrictPreimage (sumMap X) (D k) ∈ A
    have hDk : M.restrictPreimage (sumMap X) (D k) = s k := by
      apply Subtype.ext
      show sumMap X ⟨c, ((), ptSeq k)⟩ = (s k).1
      rw [sumMap_point]
      show shiftSeq p.1 (fun k => (s k).1) (k + 1) = (s k).1
      rw [shiftSeq_succ]
    rw [hDk]
    exact hs k
  have hgD0 : M.restrictPreimage (sumMap X) D0 = p := by
    apply Subtype.ext
    show sumMap X ⟨c, ((), zeroSeq)⟩ = p.1
    rw [sumMap_zero]
    exact shiftSeq_zero p.1 (fun k => (s k).1)
  rwa [hgD0] at hmemA

private theorem isQuotientMapping_restrict_of_sequential {X : Type u} [TopologicalSpace X]
    (M : Set X) (hM : IsSequentialSpace ↥M) :
    IsQuotientMapping (M.restrictPreimage (sumMap X)) := by
  have : SequentialSpace ↥M := isSequentialSpace_iff.1 hM
  have hc : Continuous (M.restrictPreimage (sumMap X)) := (continuous_sumMap X).restrictPreimage
  exact isQuotientMapping_iff.2 ⟨hc, isQuotientMap_of_closed hc (restrict_surjective M)
    fun A hA => restrict_isClosed M A hA⟩


/-- Engelking 2.4.G (a). The image of a sequential space under a quotient mapping is sequential. -/
theorem isSequentialSpace_of_isQuotientMapping {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hX : IsSequentialSpace X) (hf : IsQuotientMapping f) : IsSequentialSpace Y := by
  have : SequentialSpace X := isSequentialSpace_iff.1 hX
  exact isSequentialSpace_iff.2 (isQuotientMapping_iff.1 hf).2.sequentialSpace

-- The co-countable extension of a discrete set: a set containing `none` is open iff its
-- complement in the remaining points is countable.
private abbrev cocExt (α : Type u) : TopologicalSpace (Option α) where
  IsOpen U := none ∈ U → {x : α | some x ∉ U}.Countable
  isOpen_univ := fun _ => by simp
  isOpen_inter := by
    intro s t hs ht hn
    have hsub : {x : α | some x ∉ s ∩ t} ⊆ {x : α | some x ∉ s} ∪ {x : α | some x ∉ t} := by
      intro x hx
      by_contra hc
      simp only [Set.mem_union, Set.mem_ofPred_eq, not_or, not_not] at hc
      exact hx ⟨hc.1, hc.2⟩
    exact ((hs hn.1).union (ht hn.2)).mono hsub
  isOpen_sUnion := by
    intro S hS hn
    obtain ⟨U, hU, hnU⟩ := Set.mem_sUnion.1 hn
    have hsub : {x : α | some x ∉ ⋃₀ S} ⊆ {x : α | some x ∉ U} :=
      fun x hx hxU => hx (Set.mem_sUnion_of_mem hxU hU)
    exact (hS U hU hnU).mono hsub

private theorem not_countable_ulift :
    ¬ (Set.univ : Set (ULift.{u} ℝ)).Countable := by
  intro h
  apply Cardinal.not_countable_real
  rw [Set.countable_univ_iff] at h ⊢
  exact Countable.of_equiv _ Equiv.ulift

private theorem discrete_bot (Z : Type*) : @DiscreteTopology Z ⊥ :=
  @DiscreteTopology.mk Z ⊥ rfl

private theorem seq_of_discrete {Z : Type*} [TopologicalSpace Z] [DiscreteTopology Z] :
    IsSequentialSpace Z :=
  isSequentialSpace_iff.2 ⟨fun s _ => isClosed_discrete s⟩

/-- Engelking 2.4.G (a), remark. The image of a sequential space under a continuous mapping need
not be sequential: there is a continuous surjection from a sequential space onto a non-sequential
space. -/
theorem exists_continuous_surjection_not_sequential :
    ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y)
      (f : X → Y), IsSequentialSpace X ∧ Continuous f ∧ Function.Surjective f ∧
        ¬ IsSequentialSpace Y := by
  refine ⟨Option (ULift.{u} ℝ), Option (ULift.{u} ℝ), ⊥, cocExt (ULift.{u} ℝ), id, ?_, ?_, ?_, ?_⟩
  · exact @seq_of_discrete (Option (ULift.{u} ℝ)) ⊥ (discrete_bot _)
  · refine continuous_def.2 fun U _ => ?_
    exact @isOpen_discrete (Option (ULift.{u} ℝ)) ⊥ (discrete_bot _) _
  · exact Function.surjective_id
  · let _ : TopologicalSpace (Option (ULift.{u} ℝ)) := cocExt (ULift.{u} ℝ)
    intro h
    have hS : SequentialSpace (Option (ULift.{u} ℝ)) := isSequentialSpace_iff.1 h
    -- the set of all non-`none` points is sequentially closed
    have hA : IsSeqClosed {x : Option (ULift.{u} ℝ) | x ≠ none} := by
      intro x p hx hp
      by_contra hpA
      have hpn : p = none := by
        by_contra hne
        exact hpA hne
      subst hpn
      let U : Set (Option (ULift.{u} ℝ)) := {y | ∀ n, y ≠ x n}
      have hUo : IsOpen[cocExt (ULift.{u} ℝ)] U := by
        intro hnoneU
        have hsing : ∀ n : ℕ, {a : ULift.{u} ℝ | some a = x n}.Subsingleton := by
          intro n a ha b hb
          simp only [Set.mem_ofPred_eq] at ha hb
          exact Option.some_injective _ (ha.trans hb.symm)
        have hsub : {a : ULift.{u} ℝ | some a ∉ U} ⊆
            ⋃ n : ℕ, {a : ULift.{u} ℝ | some a = x n} := by
          intro a ha
          simp only [U, Set.mem_ofPred_eq, not_forall, not_not] at ha
          obtain ⟨n, hn⟩ := ha
          exact Set.mem_iUnion.2 ⟨n, hn⟩
        exact Set.Countable.mono hsub
          (Set.countable_iUnion fun n => (hsing n).finite.countable)
      obtain ⟨n, hn⟩ := (hp.eventually (hUo.mem_nhds (fun m heq => hx m heq.symm))).exists
      exact hn n rfl
    have hcl := hS.isClosed_of_seq _ hA
    have hn : (none : Option (ULift.{u} ℝ)) ∈ {x : Option (ULift.{u} ℝ) | x ≠ none}ᶜ :=
      fun h' => h' rfl
    have hcount := hcl.isOpen_compl hn
    exact not_countable_ulift (hcount.mono fun x _ => fun hx => hx (Option.some_ne_none x))

/-- Engelking 2.4.G (a). The image of a Fréchet space under a hereditarily quotient mapping is a
Fréchet space. -/
theorem isFrechetSpace_of_isHereditarilyQuotient {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hX : IsFrechetSpace X) (hf : IsHereditarilyQuotient f) : IsFrechetSpace Y := by
  obtain ⟨_, _, hq⟩ := hf
  apply frechet_of_hereditarily_sequential
  intro B
  exact isSequentialSpace_of_isQuotientMapping (frechet_isSequential (frechet_subspace hX _))
    (hq B)

/-- Engelking 2.4.G (a), remark. The image of a Fréchet space under a quotient mapping need not be
a Fréchet space. -/
theorem exists_isQuotientMapping_not_frechet :
    ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y)
      (f : X → Y), IsFrechetSpace X ∧ IsQuotientMapping f ∧ ¬ IsFrechetSpace Y := by
  -- A universe-`u` copy of the sequential, non-Fréchet space of Example 1.6.19.
  let hu : ULift.{u} Example1619Space ≃ₜ Example1619Space := Homeomorph.ulift
  have hseq : IsSequentialSpace (ULift.{u} Example1619Space) :=
    isSequentialSpace_of_isQuotientMapping isSequentialSpace_example1619
      (isQuotientMapping_iff.2 ⟨hu.symm.continuous, hu.symm.isQuotientMap⟩)
  have hnf : ¬ IsFrechetSpace (ULift.{u} Example1619Space) := by
    intro h
    apply not_isFrechetSpace_example1619
    have : FrechetUrysohnSpace (ULift.{u} Example1619Space) := isFrechetSpace_iff.1 h
    exact isFrechetSpace_iff.2 (Topology.IsInducing.frechetUrysohnSpace hu.symm.isInducing)
  exact ⟨Σ _ : SeqCode (ULift.{u} Example1619Space), Unit × ConvergentSeqPts,
    ULift.{u} Example1619Space, inferInstance, inferInstance,
    sumMap (ULift.{u} Example1619Space), isFrechetSpace_iff.2 inferInstance,
    (by have := isSequentialSpace_iff.1 hseq; exact isQuotientMapping_sumMap_aux _), hnf⟩

/-- Engelking 2.4.G (b). For a sequential space `X`, the combined mapping `f_X` of the sum of the
spaces `X_c` onto `X` is a quotient mapping. -/
theorem isQuotientMapping_sumMap {X : Type u} [TopologicalSpace X] (hX : IsSequentialSpace X) :
    IsQuotientMapping (sumMap X) := by
  have := isSequentialSpace_iff.1 hX
  exact isQuotientMapping_sumMap_aux X

/-- Engelking 2.4.G (b). Sequential spaces are exactly the images of first-countable spaces under
quotient mappings. -/
theorem isSequentialSpace_iff_exists_firstCountable_isQuotientMapping {X : Type u}
    [TopologicalSpace X] :
    IsSequentialSpace X ↔
      ∃ (Y : Type u) (_ : TopologicalSpace Y) (f : Y → X),
        FirstCountable Y ∧ IsQuotientMapping f := by
  constructor
  · intro hX
    exact ⟨Σ _ : SeqCode X, Unit × ConvergentSeqPts, inferInstance, sumMap X,
      firstCountable_iff.2 inferInstance, isQuotientMapping_sumMap hX⟩
  · rintro ⟨Y, inst, f, hY, hf⟩
    have := firstCountable_iff.1 hY
    exact isSequentialSpace_of_isQuotientMapping firstCountableTopology_isSequential hf

/-- Engelking 2.4.G (b). For a subspace `M` of a sequential space `X`, `M` is sequential if and only
if the restriction of `f_X` to `f_X⁻¹(M) → M` is a quotient mapping. -/
theorem isSequentialSpace_subspace_iff_isQuotientMapping_restrictPreimage {X : Type u}
    [TopologicalSpace X] (hX : IsSequentialSpace X) (M : Set X) :
    IsSequentialSpace M ↔ IsQuotientMapping (M.restrictPreimage (sumMap X)) := by
  have _ := hX
  constructor
  · intro hM
    exact isQuotientMapping_restrict_of_sequential M hM
  · intro hq
    exact isSequentialSpace_of_isQuotientMapping
      (firstCountableTopology_isSequential (Z := ↥(sumMap X ⁻¹' M))) hq

/-- Engelking 2.4.G (b). A space is hereditarily sequential if and only if it is a Fréchet space. -/
theorem isHereditarily_isSequentialSpace_iff_isFrechetSpace {X : Type u} [TopologicalSpace X] :
    IsHereditarily IsSequentialSpace X ↔ IsFrechetSpace X := by
  constructor
  · intro h
    exact frechet_of_hereditarily_sequential h
  · intro h M
    exact frechet_isSequential (frechet_subspace h M)

/-- Engelking 2.4.G (b). Fréchet spaces are exactly the images of first-countable spaces under
hereditarily quotient mappings. -/
theorem isFrechetSpace_iff_exists_firstCountable_isHereditarilyQuotient {X : Type u}
    [TopologicalSpace X] :
    IsFrechetSpace X ↔
      ∃ (Y : Type u) (_ : TopologicalSpace Y) (f : Y → X),
        FirstCountable Y ∧ IsHereditarilyQuotient f := by
  constructor
  · intro hX
    have hH : ∀ B : Set X, IsSequentialSpace ↥B :=
      isHereditarily_isSequentialSpace_iff_isFrechetSpace.2 hX
    refine ⟨Σ _ : SeqCode X, Unit × ConvergentSeqPts, inferInstance, sumMap X,
      firstCountable_iff.2 inferInstance, ?_⟩
    exact isHereditarilyQuotient_iff.2 ⟨continuous_sumMap X, sumMap_surjective X, fun B =>
      (isQuotientMapping_iff.1 (isQuotientMapping_restrict_of_sequential B (hH B))).2⟩
  · rintro ⟨Y, inst, f, hY, hf⟩
    have := firstCountable_iff.1 hY
    obtain ⟨_, _, hq⟩ := hf
    apply frechet_of_hereditarily_sequential
    intro M
    exact isSequentialSpace_of_isQuotientMapping
      (firstCountableTopology_isSequential (Z := ↥(f ⁻¹' M))) (hq M)

/-! Part (c). Notation: `E := Example1417Space`, `f := example1417Map`, `N := posIntegers`. -/

private lemma c_nonint (i j : ℕ) (hj : 2 ≤ j) : ((i : ℝ) + 1 / (j : ℝ)) ∉ posIntegers := by
  rintro ⟨n, _hn, hx⟩
  have hjR : (0 : ℝ) < (j : ℝ) := by
    have : (2 : ℝ) ≤ j := by exact_mod_cast hj
    linarith
  have hjpos : (0 : ℝ) < 1 / (j : ℝ) := one_div_pos.mpr hjR
  have hjlt : 1 / (j : ℝ) < 1 := by
    rw [div_lt_one hjR]
    have : (2 : ℝ) ≤ j := by exact_mod_cast hj
    linarith
  have h0 : (0 : ℝ) < (((n : ℤ) - (i : ℤ) : ℤ) : ℝ) := by
    push_cast
    linarith
  have h1 : (((n : ℤ) - (i : ℤ) : ℤ) : ℝ) < 1 := by
    push_cast
    linarith
  have h0' : (0 : ℤ) < (n : ℤ) - (i : ℤ) := by exact_mod_cast h0
  have h1' : (n : ℤ) - (i : ℤ) < 1 := by exact_mod_cast h1
  omega

private lemma c_one_mem : (1 : ℝ) ∈ posIntegers := ⟨1, Nat.one_pos, by norm_num⟩

private lemma c_cont : Continuous example1417Map := continuous_coinduced_rng

private lemma c_f_eq (x y : ℝ) :
    example1417Map x = example1417Map y ↔ (x = y ∨ (x ∈ posIntegers ∧ y ∈ posIntegers)) := by
  by_cases hx : x ∈ posIntegers <;> by_cases hy : y ∈ posIntegers
  · rw [example1417Map_of_mem hx, example1417Map_of_mem hy]
    exact ⟨fun _ => Or.inr ⟨hx, hy⟩, fun _ => rfl⟩
  · rw [example1417Map_of_mem hx, example1417Map_of_not_mem hy]
    constructor
    · intro h
      cases h
    · rintro (h | ⟨-, h⟩)
      · exact absurd (h ▸ hx) hy
      · exact absurd h hy
  · rw [example1417Map_of_not_mem hx, example1417Map_of_mem hy]
    constructor
    · intro h
      cases h
    · rintro (h | ⟨h, -⟩)
      · exact absurd (h ▸ hy) hx
      · exact absurd h hx
  · rw [example1417Map_of_not_mem hx, example1417Map_of_not_mem hy]
    constructor
    · intro h
      exact Or.inl (congrArg Subtype.val (Option.some.inj h))
    · rintro (h | ⟨h, -⟩)
      · subst h
        rfl
      · exact absurd h hx

private lemma c_f_surj (y : Example1417Space) : ∃ c : ℝ, example1417Map c = y := by
  rcases y with _ | ⟨b, hb⟩
  · exact ⟨1, example1417Map_of_mem c_one_mem⟩
  · exact ⟨b, example1417Map_of_not_mem hb⟩

private lemma c_mem_of_img (U : Set ℝ) (hN : posIntegers ⊆ U) {x : ℝ}
    (hx : example1417Map x ∈ example1417Map '' U) : x ∈ U := by
  obtain ⟨u, hu, hux⟩ := hx
  rcases (c_f_eq u x).1 hux with h | ⟨-, h2⟩
  · rw [h] at hu
    exact hu
  · exact hN h2

private lemma c_mem_of_img' (U : Set ℝ) (hD : ∀ x ∈ U, x ∉ posIntegers) {x : ℝ}
    (hx : example1417Map x ∈ example1417Map '' U) : x ∈ U := by
  obtain ⟨u, hu, hux⟩ := hx
  rcases (c_f_eq u x).1 hux with h | ⟨h1, -⟩
  · rw [h] at hu
    exact hu
  · exact absurd h1 (hD u hu)

private lemma c_open_sub (U : Set ℝ) (hU : IsOpen U) (hN : posIntegers ⊆ U) :
    IsOpen (example1417Map '' U) := by
  apply isOpen_coinduced.2
  have hpre : example1417Map ⁻¹' (example1417Map '' U) = U := by
    ext x
    constructor
    · intro hx
      exact c_mem_of_img U hN hx
    · intro hx
      exact ⟨x, hx, rfl⟩
  rw [hpre]
  exact hU

private lemma c_open_disj (U : Set ℝ) (hU : IsOpen U) (hD : ∀ x ∈ U, x ∉ posIntegers) :
    IsOpen (example1417Map '' U) := by
  apply isOpen_coinduced.2
  have hpre : example1417Map ⁻¹' (example1417Map '' U) = U := by
    ext x
    constructor
    · intro hx
      exact c_mem_of_img' U hD hx
    · intro hx
      exact ⟨x, hx, rfl⟩
  rw [hpre]
  exact hU

private lemma c_eventually_const (k : ℕ → ℕ) (c : ℝ)
    (h : Tendsto (fun n => (k n : ℝ)) atTop (𝓝 c)) :
    ∃ K : ℕ, ∀ᶠ n in atTop, k n = K := by
  have hball : ∀ᶠ n in atTop, dist ((k n : ℝ)) c < 1 / 2 :=
    h.eventually (Metric.ball_mem_nhds c (show (0 : ℝ) < 1 / 2 by norm_num))
  obtain ⟨N0, hN0⟩ := Filter.eventually_atTop.1 hball
  refine ⟨k N0, Filter.eventually_atTop.2 ⟨N0, fun n hn => ?_⟩⟩
  have h1 := hN0 n hn
  have h2 := hN0 N0 le_rfl
  rw [Real.dist_eq] at h1 h2
  have h3 : |(k n : ℝ) - (k N0 : ℝ)| < 1 := by
    have := abs_sub_le (k n : ℝ) c (k N0 : ℝ)
    rw [abs_sub_comm c] at this
    linarith
  have h4 := abs_sub_lt_iff.1 h3
  have h5 : (k n : ℝ) < (k N0 : ℝ) + 1 := by linarith [h4.1]
  have h6 : (k N0 : ℝ) < (k n : ℝ) + 1 := by linarith [h4.2]
  have h7 : k n < k N0 + 1 := by exact_mod_cast h5
  have h8 : k N0 < k n + 1 := by exact_mod_cast h6
  omega

private lemma c_frechet_Y : IsFrechetSpace Example1417Space := by
  unfold IsFrechetSpace
  intro A x hx
  have key : ∃ c : ℝ, example1417Map c = x ∧ c ∈ closure (example1417Map ⁻¹' A) := by
    rcases x with _ | ⟨b, hb⟩
    · by_contra hno
      have hcl : ∀ m : ℝ, m ∈ posIntegers → m ∉ closure (example1417Map ⁻¹' A) :=
        fun m hm hmc => hno ⟨m, example1417Map_of_mem hm, hmc⟩
      have hr : ∀ m : ℝ, ∃ r > 0, m ∈ posIntegers →
          Metric.ball m r ∩ (example1417Map ⁻¹' A) = ∅ := by
        intro m
        by_cases hm : m ∈ posIntegers
        · obtain ⟨r, hr0, hball⟩ :=
            Metric.isOpen_iff.1 isClosed_closure.isOpen_compl m (hcl m hm)
          refine ⟨r, hr0, fun _ => ?_⟩
          refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
          exact hball hy.1 (subset_closure hy.2)
        · exact ⟨1, one_pos, fun h => absurd h hm⟩
      choose r hr0 hrA using hr
      set U : Set ℝ := ⋃ m ∈ posIntegers, Metric.ball m (r m) with hUdef
      have hUo : IsOpen U := isOpen_biUnion fun m _ => Metric.isOpen_ball
      have hNU : posIntegers ⊆ U := fun m hm =>
        Set.mem_biUnion hm (Metric.mem_ball_self (hr0 m))
      have hUA : U ∩ (example1417Map ⁻¹' A) = ∅ := by
        refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
        obtain ⟨hyU, hyA⟩ := hy
        obtain ⟨m, hm, hym⟩ := Set.mem_iUnion₂.1 hyU
        have hmem : y ∈ Metric.ball m (r m) ∩ (example1417Map ⁻¹' A) := ⟨hym, hyA⟩
        rw [hrA m hm] at hmem
        exact hmem
      have hG := c_open_sub U hUo hNU
      have hnoneG : (none : Example1417Space) ∈ example1417Map '' U :=
        ⟨1, hNU c_one_mem, example1417Map_of_mem c_one_mem⟩
      obtain ⟨y, ⟨u, hu, rfl⟩, hyA⟩ := mem_closure_iff.1 hx _ hG hnoneG
      have hmem : u ∈ U ∩ (example1417Map ⁻¹' A) := ⟨hu, hyA⟩
      rw [hUA] at hmem
      exact hmem
    · refine ⟨b, example1417Map_of_not_mem hb, ?_⟩
      by_contra hbc
      have hWo : IsOpen ((closure (example1417Map ⁻¹' A))ᶜ ∩ (posIntegers)ᶜ) :=
        isClosed_closure.isOpen_compl.inter isClosed_posIntegers.isOpen_compl
      have hG := c_open_disj _ hWo (fun z hz => hz.2)
      have hmemG : (some ⟨b, hb⟩ : Example1417Space) ∈
          example1417Map '' ((closure (example1417Map ⁻¹' A))ᶜ ∩ (posIntegers)ᶜ) :=
        ⟨b, ⟨hbc, hb⟩, example1417Map_of_not_mem hb⟩
      obtain ⟨y, ⟨u, hu, rfl⟩, hyA⟩ := mem_closure_iff.1 hx _ hG hmemG
      exact hu.1 (subset_closure (show u ∈ example1417Map ⁻¹' A from hyA))
  obtain ⟨c, hc, hcl⟩ := key
  obtain ⟨t, ht, htl⟩ := mem_closure_iff_seq_limit.1 hcl
  refine ⟨fun n => example1417Map (t n), fun n => ht n, ?_⟩
  rw [mem_seqLim_iff, ← hc]
  exact (c_cont.tendsto c).comp htl

private lemma c_t1_Y : T1Space Example1417Space := by
  refine ⟨fun y => ?_⟩
  obtain ⟨c, rfl⟩ := c_f_surj y
  have h := example1417Map_isClosedMapping.2 _ (isClosed_singleton (x := c))
  rwa [Set.image_singleton] at h

private lemma c_normal_Y : IsNormalSpace Example1417Space := by
  unfold IsNormalSpace
  refine ⟨c_t1_Y, fun A B hA hB hAB => ?_⟩
  have hA' : IsClosed (example1417Map ⁻¹' A) := (isClosed_example1417_iff A).1 hA
  have hB' : IsClosed (example1417Map ⁻¹' B) := (isClosed_example1417_iff B).1 hB
  have hd : Disjoint (example1417Map ⁻¹' A) (example1417Map ⁻¹' B) :=
    Disjoint.preimage _ (Set.disjoint_iff_inter_eq_empty.2 hAB)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := NormalSpace.normal _ _ hA' hB' hd
  have hOA : IsOpen ((example1417Map '' Uᶜ)ᶜ) :=
    (example1417Map_isClosedMapping.2 _ hU.isClosed_compl).isOpen_compl
  have hOB : IsOpen ((example1417Map '' Vᶜ)ᶜ) :=
    (example1417Map_isClosedMapping.2 _ hV.isClosed_compl).isOpen_compl
  refine ⟨(example1417Map '' Uᶜ)ᶜ, (example1417Map '' Vᶜ)ᶜ, hOA, hOB, ?_, ?_, ?_⟩
  · intro a ha hmem
    obtain ⟨c, hcU, hca⟩ := hmem
    have hcA : c ∈ example1417Map ⁻¹' A := by
      show example1417Map c ∈ A
      rw [hca]
      exact ha
    exact hcU (hAU hcA)
  · intro a ha hmem
    obtain ⟨c, hcV, hca⟩ := hmem
    have hcB : c ∈ example1417Map ⁻¹' B := by
      show example1417Map c ∈ B
      rw [hca]
      exact ha
    exact hcV (hBV hcB)
  · refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
    obtain ⟨hyA, hyB⟩ := hy
    obtain ⟨c, rfl⟩ := c_f_surj y
    have hcU : c ∈ U := by
      by_contra h
      exact hyA ⟨c, h, rfl⟩
    have hcV : c ∈ V := by
      by_contra h
      exact hyB ⟨c, h, rfl⟩
    exact Set.disjoint_left.1 hUV hcU hcV

/-- Part (c) sequential argument: the set `S = f(F)` is sequentially closed in `X × E`. -/
private lemma c_seq_closed (s : ℕ → Ex2420X1 × Example1417Space)
    (hs : ∀ n, s n ∈ ex2420Map '' ex2420F) (w : Ex2420X1 × Example1417Space)
    (hw : Tendsto s atTop (𝓝 w)) : w ∈ ex2420Map '' ex2420F := by
  obtain ⟨α, β⟩ := w
  have hrep : ∀ n, ∃ i j : ℕ, 2 ≤ i ∧ 2 ≤ j ∧ (((s n).1 : Ex2420X1) : ℝ) =
      1 / (i : ℝ) + Real.pi / (j : ℝ) ∧
      (s n).2 = example1417Map ((i : ℝ) + 1 / (j : ℝ)) := by
    intro n
    obtain ⟨q, ⟨i, j, hi, hj, hq1, hq2⟩, hq⟩ := hs n
    refine ⟨i, j, hi, hj, ?_, ?_⟩
    · rw [← hq]
      exact hq1
    · rw [← hq]
      show example1417Map q.2 = _
      rw [hq2]
  choose I J hI hJ hA hB using hrep
  have hI2 : ∀ n, (2 : ℝ) ≤ I n := fun n => by exact_mod_cast hI n
  have hJ2 : ∀ n, (2 : ℝ) ≤ J n := fun n => by exact_mod_cast hJ n
  have hepos : ∀ n, 0 < 1 / (J n : ℝ) := fun n => by
    have := hJ2 n
    positivity
  have hehalf : ∀ n, 1 / (J n : ℝ) ≤ 1 / 2 := fun n =>
    one_div_le_one_div_of_le (by norm_num) (hJ2 n)
  have hsA : Tendsto (fun n => 1 / (I n : ℝ) + Real.pi / (J n : ℝ)) atTop (𝓝 (α : ℝ)) := by
    have h1 : Tendsto (fun n => (s n).1) atTop (𝓝 α) := (continuous_fst.tendsto _).comp hw
    have h1r : Tendsto (fun n => ((s n).1 : ℝ)) atTop (𝓝 (α : ℝ)) :=
      (continuous_subtypeVal.tendsto _).comp h1
    exact h1r.congr hA
  have hsB : Tendsto (fun n => example1417Map ((I n : ℝ) + 1 / (J n : ℝ))) atTop (𝓝 β) := by
    have h2 : Tendsto (fun n => (s n).2) atTop (𝓝 β) := (continuous_snd.tendsto _).comp hw
    exact h2.congr hB
  rcases β with _ | ⟨b, hb⟩
  · -- the point `(α, f(1))`-type limit: the `none` coordinate
    exfalso
    have hev : ∀ η : ℝ, 0 < η → η ≤ 1 / 2 → ∀ᶠ n in atTop, 1 / (J n : ℝ) < η := by
      intro η hη0 hη1
      have hUo : IsOpen (⋃ m : ℕ, Metric.ball (m : ℝ) η) :=
        isOpen_iUnion fun m => Metric.isOpen_ball
      have hNU : posIntegers ⊆ ⋃ m : ℕ, Metric.ball (m : ℝ) η := by
        rintro z ⟨m, hm, rfl⟩
        exact Set.mem_iUnion.2 ⟨m, Metric.mem_ball_self hη0⟩
      have hG := c_open_sub _ hUo hNU
      have hnone : (none : Example1417Space) ∈
          example1417Map '' (⋃ m : ℕ, Metric.ball (m : ℝ) η) :=
        ⟨1, hNU c_one_mem, example1417Map_of_mem c_one_mem⟩
      refine (hsB.eventually (hG.mem_nhds hnone)).mono fun n hn => ?_
      have htU := c_mem_of_img _ hNU hn
      obtain ⟨m, hm⟩ := Set.mem_iUnion.1 htU
      rw [Metric.mem_ball, Real.dist_eq] at hm
      obtain ⟨hm1, hm2⟩ := abs_lt.1 hm
      have hmI : m = I n := by
        by_contra hne
        rcases Nat.lt_or_gt_of_ne hne with h | h
        · have h' : ((m + 1 : ℕ) : ℝ) ≤ (I n : ℝ) := Nat.cast_le.2 h
          push_cast at h'
          linarith [hepos n]
        · have h' : ((I n + 1 : ℕ) : ℝ) ≤ (m : ℝ) := Nat.cast_le.2 h
          push_cast at h'
          linarith [hehalf n]
      subst hmI
      linarith [hepos n]
    have hE0 : Tendsto (fun n => 1 / (J n : ℝ)) atTop (𝓝 0) := by
      rw [Metric.tendsto_nhds]
      intro ε hε
      refine (hev (min ε (1 / 2)) (lt_min hε (by norm_num)) (min_le_right _ _)).mono
        fun n hn => ?_
      rw [Real.dist_eq, sub_zero, abs_of_pos (hepos n)]
      exact lt_of_lt_of_le hn (min_le_left _ _)
    have hπ0 : Tendsto (fun n => Real.pi / (J n : ℝ)) atTop (𝓝 0) := by
      have := hE0.const_mul Real.pi
      rw [mul_zero] at this
      exact this.congr (fun n => mul_one_div _ _)
    have hI0 : Tendsto (fun n => 1 / (I n : ℝ)) atTop (𝓝 (α : ℝ)) := by
      have := hsA.sub hπ0
      rw [sub_zero] at this
      exact this.congr (fun n => add_sub_cancel_right _ _)
    by_cases hα : (α : ℝ) = 0
    · rw [hα] at hI0
      have hbig : ∀ K : ℕ, ∀ᶠ n in atTop, (K : ℝ) < I n := by
        intro K
        have hpos : (0 : ℝ) < 1 / ((K : ℝ) + 1) := by positivity
        have hK : (0 : ℝ) < (K : ℝ) + 1 := by positivity
        refine (hI0.eventually (Iio_mem_nhds hpos)).mono fun n hn => ?_
        have h1 := (one_div_lt_one_div (by linarith [hI2 n] : (0 : ℝ) < I n) hK).1 hn
        linarith
      have hlf : LocallyFinite
          (fun n => ({(I n : ℝ) + 1 / (J n : ℝ)} : Set ℝ)) := by
        intro x
        refine ⟨Metric.ball x 1, Metric.ball_mem_nhds x one_pos, ?_⟩
        obtain ⟨N0, hN0⟩ := Filter.eventually_atTop.1 (hbig ⌈x + 1⌉₊)
        apply (Set.finite_lt_nat N0).subset
        intro n hn
        obtain ⟨z, hz⟩ := hn
        have hz1 : z ∈ ({(I n : ℝ) + 1 / (J n : ℝ)} : Set ℝ) := hz.1
        have hz2 : z ∈ Metric.ball x 1 := hz.2
        rw [Set.mem_singleton_iff] at hz1
        subst hz1
        rw [Metric.mem_ball, Real.dist_eq] at hz2
        have h1 := (abs_lt.1 hz2).2
        show n < N0
        by_contra hcon
        rw [not_lt] at hcon
        have hbigK := hN0 n hcon
        have hceil : x + 1 ≤ (⌈x + 1⌉₊ : ℝ) := Nat.le_ceil _
        linarith [hepos n]
      have hcl : IsClosed (Set.range (fun n => (I n : ℝ) + 1 / (J n : ℝ))) := by
        rw [← Set.iUnion_singleton_eq_range]
        exact LocallyFinite.isClosed_iUnion hlf (fun n => isClosed_singleton)
      have hNU : posIntegers ⊆ (Set.range (fun n => (I n : ℝ) + 1 / (J n : ℝ)))ᶜ := by
        rintro z hz ⟨n, hn⟩
        have hz' : (I n : ℝ) + 1 / (J n : ℝ) ∈ posIntegers := by
          rw [show (I n : ℝ) + 1 / (J n : ℝ) = z from hn]
          exact hz
        exact c_nonint (I n) (J n) (hJ n) hz'
      have hG := c_open_sub _ hcl.isOpen_compl hNU
      have hnone : (none : Example1417Space) ∈
          example1417Map '' (Set.range (fun n => (I n : ℝ) + 1 / (J n : ℝ)))ᶜ :=
        ⟨1, hNU c_one_mem, example1417Map_of_mem c_one_mem⟩
      obtain ⟨n, hn⟩ := (hsB.eventually (hG.mem_nhds hnone)).exists
      have htU := c_mem_of_img _ hNU hn
      exact htU ⟨n, rfl⟩
    · have hinv : Tendsto (fun n => (I n : ℝ)) atTop (𝓝 ((α : ℝ))⁻¹) := by
        have := hI0.inv₀ hα
        exact this.congr (fun n => by rw [one_div, inv_inv])
      obtain ⟨M, hM⟩ := c_eventually_const (fun n => I n) _ hinv
      have hc : Tendsto (fun n => 1 / (I n : ℝ)) atTop (𝓝 (1 / (M : ℝ))) :=
        tendsto_const_nhds.congr' (hM.mono fun n hn => by
          show (1 / (M : ℝ)) = 1 / (I n : ℝ)
          rw [hn])
      have hαM : (α : ℝ) = 1 / (M : ℝ) := tendsto_nhds_unique hI0 hc
      obtain ⟨n0, hn0⟩ := hM.exists
      have hM2 : (2 : ℝ) ≤ M := by
        rw [← hn0]
        exact hI2 n0
      have hM2' : 2 ≤ M := by exact_mod_cast hM2
      have hmemα : ∀ n : ℕ, 2 ≤ n → (α : ℝ) ≠ 1 / (n : ℝ) := α.2
      exact hmemα M hM2' hαM
  · -- the point `some b` with `b ∉ N`
    have hB1 : Tendsto (fun n => (I n : ℝ) + 1 / (J n : ℝ)) atTop (𝓝 b) := by
      obtain ⟨ρ, hρ, hρball⟩ := Metric.isOpen_iff.1 isClosed_posIntegers.isOpen_compl b hb
      rw [Metric.tendsto_nhds]
      intro ε hε
      have hδ : 0 < min ε ρ := lt_min hε hρ
      have hWN : ∀ x ∈ Metric.ball b (min ε ρ), x ∉ posIntegers := fun x hx hxN =>
        hρball (Metric.ball_subset_ball (min_le_right _ _) hx) hxN
      have hG := c_open_disj _ Metric.isOpen_ball hWN
      have hbG : (some ⟨b, hb⟩ : Example1417Space) ∈
          example1417Map '' Metric.ball b (min ε ρ) :=
        ⟨b, Metric.mem_ball_self hδ, example1417Map_of_not_mem hb⟩
      refine (hsB.eventually (hG.mem_nhds hbG)).mono fun n hn => ?_
      have hmem := c_mem_of_img' _ hWN hn
      exact lt_of_lt_of_le (Metric.mem_ball.1 hmem) (min_le_left _ _)
    have hb2 : (2 : ℝ) ≤ b :=
      ge_of_tendsto hB1 (Filter.Eventually.of_forall fun n => by linarith [hI2 n, hepos n])
    have hbN : ∀ m : ℕ, (m : ℝ) ≠ b := fun m hm => by
      apply hb
      refine ⟨m, ?_, hm.symm⟩
      have h2 : (2 : ℝ) ≤ m := by
        rw [hm]
        exact hb2
      have h3 : 2 ≤ m := by exact_mod_cast h2
      omega
    obtain ⟨m, hmle, hmlt⟩ : ∃ m : ℕ, (m : ℝ) < b ∧ b < (m : ℝ) + 1 := by
      refine ⟨⌊b⌋₊, ?_, Nat.lt_floor_add_one b⟩
      have h1 : ((⌊b⌋₊ : ℕ) : ℝ) ≤ b := Nat.floor_le (by linarith)
      exact lt_of_le_of_ne h1 (hbN _)
    have hδ1 := min_le_left (b - m) ((m : ℝ) + 1 - b)
    have hδ2 := min_le_right (b - m) ((m : ℝ) + 1 - b)
    have hδpos : 0 < min (b - m) ((m : ℝ) + 1 - b) := lt_min (by linarith) (by linarith)
    have hB3 : ∀ᶠ n in atTop, I n = m := by
      refine (hB1.eventually (Metric.ball_mem_nhds b hδpos)).mono fun n hn => ?_
      rw [Real.dist_eq] at hn
      obtain ⟨hn1, hn2⟩ := abs_lt.1 hn
      have hA1 : (I n : ℝ) < (m : ℝ) + 1 := by linarith [hepos n]
      have hA2 : (m : ℝ) < (I n : ℝ) + 1 := by linarith [hehalf n]
      have hA1' : I n < m + 1 := by exact_mod_cast hA1
      have hA2' : m < I n + 1 := by exact_mod_cast hA2
      omega
    have hB4 : Tendsto (fun n => 1 / (J n : ℝ)) atTop (𝓝 (b - m)) := by
      refine Tendsto.congr' ?_ (hB1.sub_const (m : ℝ))
      exact hB3.mono fun n hn => by
        show (I n : ℝ) + 1 / (J n : ℝ) - m = 1 / (J n : ℝ)
        rw [hn]
        ring
    have hbm : 0 < b - m := by linarith
    have hJinv : Tendsto (fun n => (J n : ℝ)) atTop (𝓝 ((b - m)⁻¹)) := by
      have := hB4.inv₀ hbm.ne'
      exact this.congr (fun n => by rw [one_div, inv_inv])
    obtain ⟨Jst, hJst⟩ := c_eventually_const J _ hJinv
    obtain ⟨n1, hn1⟩ := hJst.exists
    have hJst2 : 2 ≤ Jst := by
      rw [← hn1]
      exact hJ n1
    have hbJ : b - (m : ℝ) = 1 / (Jst : ℝ) := by
      have hc : Tendsto (fun n => 1 / (J n : ℝ)) atTop (𝓝 (1 / (Jst : ℝ))) :=
        tendsto_const_nhds.congr' (hJst.mono fun n hn => by
          show (1 / (Jst : ℝ)) = 1 / (J n : ℝ)
          rw [hn])
      exact tendsto_nhds_unique hB4 hc
    obtain ⟨n2, hn2⟩ := hB3.exists
    have hm2 : 2 ≤ m := by
      rw [← hn2]
      exact hI n2
    have hαval : (α : ℝ) = 1 / (m : ℝ) + Real.pi / (Jst : ℝ) := by
      have hc : Tendsto (fun n => 1 / (I n : ℝ) + Real.pi / (J n : ℝ)) atTop
          (𝓝 (1 / (m : ℝ) + Real.pi / (Jst : ℝ))) :=
        tendsto_const_nhds.congr' ((hB3.and hJst).mono fun n hn => by
          show (1 / (m : ℝ) + Real.pi / (Jst : ℝ)) = 1 / (I n : ℝ) + Real.pi / (J n : ℝ)
          rw [hn.1, hn.2])
      exact tendsto_nhds_unique hsA hc
    have hmem : ((α, b) : Ex2420X1 × ℝ) ∈ ex2420F :=
      ⟨m, Jst, hm2, hJst2, hαval, by
        show b = (m : ℝ) + 1 / (Jst : ℝ)
        linarith⟩
    refine ⟨(α, b), hmem, ?_⟩
    show (α, example1417Map b) = (α, some ⟨b, hb⟩)
    exact Prod.ext rfl (example1417Map_of_not_mem hb)

private lemma c_not_seq : ¬ IsSequentialSpace (Ex2420X1 × Example1417Space) := by
  intro h
  have hcl := (h (ex2420Map '' ex2420F)).2
    (fun s hs x hx => c_seq_closed s hs x (mem_seqLim_iff.1 hx))
  exact not_isClosed_image_ex2420F hcl

/-- Engelking 2.4.G (c). The Cartesian product of a normal second-countable space and a normal
Fréchet space need not be sequential. -/
theorem exists_prod_not_sequential_of_normal_secondCountable_frechet :
    ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsNormalSpace X ∧ SecondCountable X ∧ IsNormalSpace Y ∧ IsFrechetSpace Y ∧
        ¬ IsSequentialSpace (X × Y) := by
  have hh : ULift.{u} Ex2420X1 × ULift.{u} Example1417Space ≃ₜ Ex2420X1 × Example1417Space :=
    Homeomorph.prodCongr Homeomorph.ulift Homeomorph.ulift
  refine ⟨ULift.{u} Ex2420X1, ULift.{u} Example1417Space, inferInstance, inferInstance,
    ?_, ?_, ?_, ?_, ?_⟩
  · exact isNormalSpace_iff_t4Space.2 inferInstance
  · exact secondCountable_iff.2 (Topology.IsInducing.secondCountableTopology
      Homeomorph.ulift.isInducing)
  · exact isNormalSpace_iff_t4Space.2
      (haveI := isNormalSpace_iff_t4Space.1 c_normal_Y; inferInstance)
  · exact isFrechetSpace_iff.2
      (haveI := isFrechetSpace_iff.1 c_frechet_Y
       Topology.IsInducing.frechetUrysohnSpace Homeomorph.ulift.isInducing)
  · intro hseq
    apply c_not_seq
    exact isSequentialSpace_of_isQuotientMapping hseq
      (isQuotientMapping_iff.2 ⟨hh.continuous, hh.isQuotientMap⟩)

end Engelking

end I2_4_G

section I2_5_1

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.5.1. The limit of an inverse system of Hausdorff spaces, realised as the set of its
threads inside the Cartesian product of the spaces, is a closed subset of that product. -/
theorem isClosed_threads_of_t2 {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] [∀ σ, T2Space (X σ)] (S : InverseSystem Idx X) :
    IsClosed {x : ∀ σ, X σ | S.IsThread x} := by
  -- A point is a thread when, for every pair `ρ ≤ σ`, the bonding map sends its `σ`-coordinate
  -- to its `ρ`-coordinate. Each such condition is the agreement set of two continuous maps into a
  -- Hausdorff space, hence closed; the thread set is an intersection of these closed sets.
  have hset : {x : ∀ σ, X σ | S.IsThread x} =
      ⋂ σ, ⋂ ρ, ⋂ (_ : ρ ≤ σ), {x : ∀ σ, X σ | S.bond σ ρ (x σ) = x ρ} := by
    ext x
    simp only [mem_ofPred_eq, mem_iInter]
    exact Iff.rfl
  rw [hset]
  refine isClosed_iInter fun σ => isClosed_iInter fun ρ => isClosed_iInter fun hρ => ?_
  exact isClosed_eq ((S.continuous_bond σ ρ hρ).comp (continuous_apply σ))
    (continuous_apply ρ)

end Engelking

end I2_5_1

section I2_5_5

open Set Topology

namespace Engelking

universe u v

/-- Any finite set of indices in a directed preorder has a common upper bound. -/
private theorem exists_upper_bound_finset {ι : Type v} [Preorder ι] [Nonempty ι]
    (hd : ∀ a b : ι, ∃ c, a ≤ c ∧ b ≤ c) (I : Finset ι) : ∃ M, ∀ i ∈ I, i ≤ M := by
  classical
  refine Finset.induction_on I ?_ ?_
  · obtain ⟨a⟩ := ‹Nonempty ι›
    exact ⟨a, fun i hi => by simp at hi⟩
  · intro a J _ ih
    obtain ⟨M, hM⟩ := ih
    obtain ⟨c, ha, hc⟩ := hd a M
    refine ⟨c, fun i hi => ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact ha
    · exact le_trans (hM i hi) hc

/-- Engelking 2.5.5. For an inverse system over a nonempty directed set, the preimages under the
projections `π_σ` of open sets `U_σ ⊆ X_σ`, where `σ` ranges over a cofinal subset `Σ'`, form a base
of the limit. The index set is assumed nonempty, as the book's argument implicitly requires
(for an empty index set the limit is a point and the family is empty). -/
theorem isBase_limit_preimage_projections_of_cofinal {Idx : Type v} [Preorder Idx] [Nonempty Idx]
    {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (Cof : Set Idx)
    (hcof : ∀ σ : Idx, ∃ τ ∈ Cof, σ ≤ τ) :
    IsBase {W : Set S.Limit | ∃ σ ∈ Cof, ∃ U : Set (X σ), IsOpen U ∧ W = S.limProj σ ⁻¹' U} := by
  classical
  rw [isBase_iff_forall_isNbhd]
  refine ⟨?_, ?_⟩
  · rintro _ ⟨σ, -, U, hU, rfl⟩
    exact (S.continuous_limProj σ).isOpen_preimage U hU
  · intro x V hxV
    obtain ⟨hVo, hxV⟩ := hxV
    -- Write the neighbourhood as the preimage of an open set of the product.
    obtain ⟨V', hV'o, hV'eq⟩ := isOpen_induced_iff.1 hVo
    subst hV'eq
    -- Finitely many coordinates of `x` that a basic product neighbourhood constrains.
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hV'o x.1 hxV
    obtain ⟨M, hM⟩ := exists_upper_bound_finset S.directed I
    obtain ⟨τ, hτCof, hMτ⟩ := hcof M
    have hIτ : ∀ i ∈ I, i ≤ τ := fun i hi => le_trans (hM i hi) hMτ
    refine ⟨S.limProj τ ⁻¹' (⋂ i ∈ I, S.bond τ i ⁻¹' u i),
      ⟨τ, hτCof, _, ?_, rfl⟩, ?_, ?_⟩
    · exact isOpen_biInter_finset fun i hi =>
        (S.continuous_bond τ i (hIτ i hi)).isOpen_preimage _ (hu i hi).1
    · show x.1 τ ∈ ⋂ i ∈ I, S.bond τ i ⁻¹' u i
      refine Set.mem_iInter₂.2 fun i hi => ?_
      show S.bond τ i (x.1 τ) ∈ u i
      rw [x.2 τ i (hIτ i hi)]
      exact (hu i hi).2
    · rintro y hy
      have hy' : y.1 τ ∈ ⋂ i ∈ I, S.bond τ i ⁻¹' u i := hy
      show y.1 ∈ V'
      refine hsub ?_
      rw [Set.mem_pi]
      intro i hi
      have h1 : y.1 τ ∈ S.bond τ i ⁻¹' u i := Set.mem_iInter₂.1 hy' i hi
      have h2 : S.bond τ i (y.1 τ) = y.1 i := y.2 τ i (hIτ i hi)
      rw [← h2]
      exact h1

/-- Engelking 2.5.5 (second part). Fix a base `B σ` of each space `X_σ`. Then the preimages
`π_σ⁻¹(U_σ)` with `σ` in the cofinal subset `Σ'` and `U_σ ∈ B σ` form a base of the limit.
The nonemptiness of the index set is assumed as in the first part. -/
theorem isBase_limit_preimage_projections_of_bases {Idx : Type v} [Preorder Idx] [Nonempty Idx]
    {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (Cof : Set Idx)
    (hcof : ∀ σ : Idx, ∃ τ ∈ Cof, σ ≤ τ) (B : ∀ σ : Idx, Set (Set (X σ)))
    (hB : ∀ σ : Idx, IsBase (B σ)) :
    IsBase {W : Set S.Limit | ∃ σ ∈ Cof, ∃ U ∈ B σ, W = S.limProj σ ⁻¹' U} := by
  rw [isBase_iff_forall_isNbhd]
  refine ⟨?_, ?_⟩
  · rintro _ ⟨σ, -, U, hU, rfl⟩
    exact (S.continuous_limProj σ).isOpen_preimage U ((hB σ).1 U hU)
  · intro x V hxV
    -- Use the first part to get a basic set inside `V`, then shrink its factor to a member of `B σ`.
    obtain ⟨W, ⟨σ, hσ, U, hU, rfl⟩, hxW, hWV⟩ :=
      (isBase_iff_forall_isNbhd.1 (isBase_limit_preimage_projections_of_cofinal S Cof hcof)).2 x V hxV
    obtain ⟨b, hbB, hxb, hbU⟩ := (isBase_iff_forall_isNbhd.1 (hB σ)).2 (x.1 σ) U ⟨hU, hxW⟩
    exact ⟨S.limProj σ ⁻¹' b, ⟨σ, hσ, b, hbB, rfl⟩, hxb, fun y hy => hWV (hbU hy)⟩

end Engelking

end I2_5_5

section I2_5_10

open Set Topology

namespace Engelking

universe u v w t

/-- Engelking 2.5.10. If every map `f σ'` in a mapping of inverse systems is a homeomorphism,
then the limit mapping induced by that mapping is also a homeomorphism. -/
theorem isHomeomorphism_limitMap_of_forall_isHomeomorphism
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : InverseSystem.Mapping S T) (hF : ∀ σ' : Idx', IsHomeomorphism (F.f σ')) :
    IsHomeomorphism F.limitMap := by
  -- Each `f σ'` is a bijection, so Lemmas 2.5.9 apply to the limit mapping.
  have hinj : ∀ σ' : Idx', Function.Injective (F.f σ') := fun σ' => (hF σ').2.1.1
  have hsurj : ∀ σ' : Idx', Function.Surjective (F.f σ') := fun σ' => (hF σ').2.1.2
  have hbij : Function.Bijective F.limitMap :=
    ⟨injective_limitMap_of_forall_injective_f F hinj,
      surjective_limitMap_of_forall_bijective_f F hinj hsurj⟩
  -- The limit mapping is an open map.
  have hopen : ∀ W : Set S.Limit, IsOpen W → IsOpen (F.limitMap '' W) := by
    rcases isEmpty_or_nonempty Idx with hIdx | hIdx
    · -- Empty index set: both limits are subsingletons, hence discrete.
      have : IsEmpty Idx' := ⟨fun σ' => isEmptyElim (F.phi σ')⟩
      have : Subsingleton T.Limit := ⟨fun x y => Subtype.ext (funext fun σ' => isEmptyElim σ')⟩
      exact fun _ _ => isOpen_discrete _
    · -- Nonempty index set: the preimages of open sets under projections form a base (2.5.5).
      have hcof : ∀ σ : Idx, ∃ τ ∈ Set.range F.phi, σ ≤ τ := fun σ => by
        obtain ⟨σ', h⟩ := F.phi_cofinal σ
        exact ⟨F.phi σ', ⟨σ', rfl⟩, h⟩
      have hbase := isBase_iff_forall_isNbhd.1
        (isBase_limit_preimage_projections_of_cofinal S (Set.range F.phi) hcof)
      -- Images of basic sets are open: `f (π_{φ τ}⁻¹ U) = π'_τ⁻¹ (f_τ U)`, and `f_τ U` is open.
      have key : ∀ (τ : Idx') (U : Set (X (F.phi τ))), IsOpen U →
          IsOpen (F.limitMap '' (S.limProj (F.phi τ) ⁻¹' U)) := by
        intro τ U hU
        have himg : F.limitMap '' (S.limProj (F.phi τ) ⁻¹' U) =
            T.limProj τ ⁻¹' (F.f τ '' U) := by
          ext y
          constructor
          · rintro ⟨x, hx, rfl⟩
            exact ⟨x.1 (F.phi τ), hx, rfl⟩
          · rintro ⟨u, hu, hfu⟩
            obtain ⟨x, rfl⟩ := hbij.2 y
            have h1 : F.f τ (x.1 (F.phi τ)) = F.f τ u := hfu.symm
            have h2 : x.1 (F.phi τ) = u := hinj τ h1
            refine ⟨x, ?_, rfl⟩
            show x.1 (F.phi τ) ∈ U
            rw [h2]
            exact hu
        have hFU : IsOpen (F.f τ '' U) := by
          obtain ⟨_, _, g, hl, hg⟩ := hF τ
          have hgi : F.f τ '' U = g ⁻¹' U := by
            ext y
            constructor
            · rintro ⟨u, hu, rfl⟩
              show g (F.f τ u) ∈ U
              rw [hl u]
              exact hu
            · intro hy
              obtain ⟨x, rfl⟩ := hsurj τ y
              have hy' : g (F.f τ x) ∈ U := hy
              rw [hl x] at hy'
              exact ⟨x, hy', rfl⟩
          rw [hgi]
          exact hg.isOpen_preimage U hU
        rw [himg]
        exact (T.continuous_limProj τ).isOpen_preimage _ hFU
      intro W hW
      rw [isOpen_iff_forall_mem_open]
      rintro _ ⟨x, hxW, rfl⟩
      obtain ⟨B, ⟨σ, ⟨τ, rfl⟩, U, hU, rfl⟩, hxB, hBW⟩ := hbase.2 x W ⟨hW, hxW⟩
      exact ⟨F.limitMap '' (S.limProj (F.phi τ) ⁻¹' U), Set.image_mono hBW,
        key τ U hU, ⟨x, hxB, rfl⟩⟩
  -- The inverse of the bijection is continuous, since the limit mapping is open.
  set e : S.Limit ≃ T.Limit := Equiv.ofBijective F.limitMap hbij with he
  have hgc : Continuous e.symm := by
    rw [continuous_def]
    intro U hU
    have hpre : e.symm ⁻¹' U = F.limitMap '' U := by
      ext y
      constructor
      · intro hy
        exact ⟨e.symm y, hy, e.apply_symm_apply y⟩
      · rintro ⟨x, hx, rfl⟩
        show e.symm (e x) ∈ U
        rw [e.symm_apply_apply]
        exact hx
    rw [hpre]
    exact hopen U hU
  exact ⟨F.continuous_limitMap, hbij, e.symm, fun x => e.symm_apply_apply x, hgc⟩

end Engelking

end I2_5_10

section I2_5_2

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.5.2. The limit of an inverse system of `T₀`-spaces is a `T₀`-space. -/
theorem limit_t0Space {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (h : ∀ σ, T0Space (X σ)) :
    T0Space S.Limit := by
  -- The limit is a subspace of the product, and products and subspaces keep `T₀`.
  have : ∀ σ, T0Space (X σ) := h
  infer_instance

/-- Engelking 2.5.2. The limit of an inverse system of `T₁`-spaces is a `T₁`-space. -/
theorem limit_t1Space {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (h : ∀ σ, T1Space (X σ)) :
    T1Space S.Limit := by
  -- Same argument as for `T₀`: product, then subspace.
  have : ∀ σ, T1Space (X σ) := h
  infer_instance

/-- Engelking 2.5.2. The limit of an inverse system of Hausdorff (`T₂`) spaces is a Hausdorff space. -/
theorem limit_t2Space {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (h : ∀ σ, T2Space (X σ)) :
    T2Space S.Limit := by
  have : ∀ σ, T2Space (X σ) := h
  infer_instance

/-- Engelking 2.5.2. The limit of an inverse system of regular (`T₃`) spaces is a regular space. -/
theorem limit_isRegularSpace {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (h : ∀ σ, IsRegularSpace (X σ)) :
    IsRegularSpace S.Limit := by
  -- Split "regular" into `T₁` plus Mathlib's `RegularSpace` (glossary bridge), then use the
  -- product and subspace instances for each.
  have h' : ∀ σ, T1Space (X σ) ∧ RegularSpace (X σ) := fun σ => Engelking.isRegularSpace_iff.1 (h σ)
  have : ∀ σ, T1Space (X σ) := fun σ => (h' σ).1
  have : ∀ σ, RegularSpace (X σ) := fun σ => (h' σ).2
  exact Engelking.isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 2.5.2. The limit of an inverse system of Tychonoff (`T₃½`) spaces is a Tychonoff space. -/
theorem limit_isTychonoff {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (h : ∀ σ, IsTychonoff (X σ)) :
    IsTychonoff S.Limit := by
  -- Split "Tychonoff" into `T₁` plus Mathlib's `CompletelyRegularSpace` (glossary bridge).
  have h' : ∀ σ, T1Space (X σ) ∧ CompletelyRegularSpace (X σ) :=
    fun σ => Engelking.isTychonoff_iff.1 (h σ)
  have : ∀ σ, T1Space (X σ) := fun σ => (h' σ).1
  have : ∀ σ, CompletelyRegularSpace (X σ) := fun σ => (h' σ).2
  exact Engelking.isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

end Engelking

end I2_5_2

section I2_5_6

open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.5.6. For a limit `S.Limit` of an inverse system and a subset `A` of it, the closures
`closure (π_σ(A))` in the spaces `X σ` are closed under the bonding maps: for `ρ ≤ σ`, the bonding map
`π^σ_ρ` sends a point of `closure (π_σ(A))` into `closure (π_ρ(A))`. This is what makes the family of closures
an inverse system. -/
theorem subspace_limit_closure_bond_mem {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (σ ρ : Idx) (h : ρ ≤ σ) :
    ∀ x : X σ, x ∈ closure (S.limProj σ '' A) → S.bond σ ρ x ∈ closure (S.limProj ρ '' A) := by
  intro x hx
  -- The bonding map is continuous, so it carries the closure into the closure of the image.
  have hc := image_closure_subset_closure_image (S.continuous_bond σ ρ h) ⟨x, hx, rfl⟩
  have hfun : (fun y : S.Limit => S.bond σ ρ (S.limProj σ y)) = S.limProj ρ :=
    funext fun y => congrFun (S.bond_comp_limProj h) y
  have himg : S.bond σ ρ '' (S.limProj σ '' A) = S.limProj ρ '' A := by
    rw [Set.image_image, hfun]
  rw [himg] at hc
  exact hc

/-- Engelking 2.5.6. The bonding maps of the closures `closure (π_σ(A))`, for `ρ ≤ σ`, are continuous (as maps
on those closures, with the restricted bonding maps of `S`). -/
theorem subspace_limit_closure_bond_continuousOn {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (σ ρ : Idx) (h : ρ ≤ σ) :
    ContinuousOn (S.bond σ ρ) (closure (S.limProj σ '' A)) :=
  (S.continuous_bond σ ρ h).continuousOn

/-- Engelking 2.5.6. Composition law for the restricted bonding maps of the closures `closure (π_σ(A))`:
for `τ ≤ ρ ≤ σ`, going from `σ` to `ρ` and then from `ρ` to `τ` agrees with going from `σ` to `τ`. -/
theorem subspace_limit_closure_bond_comp {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (σ ρ τ : Idx)
    (hτρ : τ ≤ ρ) (hρσ : ρ ≤ σ) :
    ∀ x : X σ, x ∈ closure (S.limProj σ '' A) → S.bond ρ τ (S.bond σ ρ x) = S.bond σ τ x := by
  intro x _
  exact congrFun (S.bond_comp σ ρ τ hτρ hρσ) x

/-- Engelking 2.5.6. Identity law for the restricted bonding maps of the closures `closure (π_σ(A))`:
the bonding map from `σ` to itself is the identity on `closure (π_σ(A))`. -/
theorem subspace_limit_closure_bond_self {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (σ : Idx) :
    ∀ x : X σ, x ∈ closure (S.limProj σ '' A) → S.bond σ σ x = x := by
  intro x _
  exact congrFun (S.bond_self σ) x

/-- Engelking 2.5.6. The limit of the system of closures, viewed inside the limit `S.Limit`, is exactly the
closure of `A`: a point of `S.Limit` all of whose coordinates lie in the closures `closure (π_σ(A))` is
a point of `closure A`, and conversely. The index set is assumed non-empty: for an empty index set the
limit is a single point and the claim fails for `A = ∅`. -/
theorem subspace_limit_closure_threads_eq_closure {Idx : Type v} [Preorder Idx] [Nonempty Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) :
    {x : S.Limit | ∀ σ : Idx, x.1 σ ∈ closure (S.limProj σ '' A)} = closure A := by
  apply Set.Subset.antisymm
  · intro x hx
    have hx' : ∀ σ : Idx, x.1 σ ∈ closure (S.limProj σ '' A) := hx
    rw [mem_closure_iff]
    intro V hV hxV
    -- Basic neighbourhoods of the limit from Proposition 2.5.5, with the cofinal set being everything.
    have hcof : ∀ σ : Idx, ∃ τ ∈ (Set.univ : Set Idx), σ ≤ τ := fun σ => ⟨σ, mem_univ _, le_rfl⟩
    obtain ⟨W, ⟨σ, -, U, hU, rfl⟩, hxW, hWV⟩ :=
      (isBase_iff_forall_isNbhd.1 (isBase_limit_preimage_projections_of_cofinal S Set.univ hcof)).2
        x V ⟨hV, hxV⟩
    have hxU : x.1 σ ∈ U := hxW
    obtain ⟨y, hyU, a, haA, hay⟩ := mem_closure_iff.1 (hx' σ) U hU hxU
    have haV : a ∈ V := hWV (show S.limProj σ a ∈ U from hay ▸ hyU)
    exact ⟨a, haV, haA⟩
  · intro x hx
    show ∀ σ : Idx, x.1 σ ∈ closure (S.limProj σ '' A)
    intro σ
    exact image_closure_subset_closure_image (S.continuous_limProj σ) ⟨x, hx, rfl⟩

/-- Engelking 2.5.6. The limit of the system of closures, viewed as a subset of the limit `S.Limit`, is a
closed subspace of `S.Limit`. -/
theorem subspace_limit_closure_threads_isClosed {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) :
    IsClosed {x : S.Limit | ∀ σ : Idx, x.1 σ ∈ closure (S.limProj σ '' A)} := by
  have hEq : {x : S.Limit | ∀ σ : Idx, x.1 σ ∈ closure (S.limProj σ '' A)} =
      ⋂ σ : Idx, S.limProj σ ⁻¹' closure (S.limProj σ '' A) := by
    ext x
    exact ⟨fun h => Set.mem_iInter.2 fun σ => h σ, fun h σ => Set.mem_iInter.1 h σ⟩
  rw [hEq]
  exact isClosed_iInter fun σ => isClosed_closure.preimage (S.continuous_limProj σ)

end Engelking

end I2_5_6

section I2_5_7

open Set Topology

namespace Engelking

universe u v

-- LOCAL DEF
/-- Engelking 2.5.7. For a subset `A` of the limit of an inverse system `S`, the set `Ā_σ`: the closure in `X_σ`
of the projection `π_σ(A)`. -/
def projClosure {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (A : Set S.Limit) (σ : Idx) : Set (X σ) :=
  closure (S.limProj σ '' A)

/-- Engelking 2.5.7. Helper for the local construction: a bonding map of `S` carries `π_σ(A)` onto `π_ρ(A)`
when `ρ ≤ σ`. -/
theorem image_bond_limProj_eq {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) {σ ρ : Idx} (h : ρ ≤ σ) :
    S.bond σ ρ '' (S.limProj σ '' A) = S.limProj ρ '' A := by
  rw [← Set.image_comp, S.bond_comp_limProj h]

/-- Engelking 2.5.7. Helper for the local construction: the bonding map `π^σ_ρ` (for `ρ ≤ σ`) sends the closure
`Ā_σ` into `Ā_ρ`, by continuity. -/
theorem bond_mem_projClosure {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) {σ ρ : Idx} (h : ρ ≤ σ)
    {x : X σ} (hx : x ∈ projClosure S A σ) : S.bond σ ρ x ∈ projClosure S A ρ := by
  unfold projClosure at hx ⊢
  rw [← image_bond_limProj_eq S A h]
  exact image_closure_subset_closure_image (S.continuous_bond σ ρ h) (mem_image_of_mem _ hx)

-- LOCAL DEF
/-- Engelking 2.5.7. Helper for the local construction: the restriction `π^σ_ρ | Ā_σ : Ā_σ → Ā_ρ` for `ρ ≤ σ`. -/
def restrictBond {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (A : Set S.Limit) {σ ρ : Idx} (h : ρ ≤ σ) :
    projClosure S A σ → projClosure S A ρ :=
  fun x => ⟨S.bond σ ρ x.1, bond_mem_projClosure S A h x.2⟩

open Classical in
-- LOCAL DEF
/-- Engelking 2.5.7. Bonding maps of the local system `S_A`. For `ρ ≤ σ` this is the restriction of `π^σ_ρ`.
For other pairs the book assigns no values; here we take an arbitrary point, which exists because a
nonempty point of `Ā_σ` forces `A` to be nonempty. -/
noncomputable def bondProj {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (A : Set S.Limit) (σ ρ : Idx) :
    projClosure S A σ → projClosure S A ρ :=
  if h : ρ ≤ σ then restrictBond S A h
  else if hA : A.Nonempty then
    fun _ => ⟨S.limProj ρ hA.some, subset_closure (mem_image_of_mem _ hA.some_mem)⟩
  else fun x => absurd x.2 (by simp [projClosure, Set.not_nonempty_iff_eq_empty.mp hA])

-- LOCAL DEF
/-- Engelking 2.5.7. The inverse system `S_A = {Ā_σ, π̄^σ_ρ, Idx}` of closed subspaces `Ā_σ` of the spaces `X_σ`,
with bonding maps `bondProj`. -/
noncomputable def subspaceSystem {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (A : Set S.Limit) :
    InverseSystem Idx (fun σ => ↥(projClosure S A σ)) where
  bond := bondProj S A
  continuous_bond := fun σ ρ h => by
    have e : bondProj S A σ ρ = restrictBond S A h := by simp only [bondProj, h, dite_true]
    rw [e]
    exact Continuous.subtype_mk ((S.continuous_bond σ ρ h).comp continuous_subtypeVal) _
  bond_comp := fun σ ρ τ hτ hρ => by
    funext x
    apply Subtype.ext
    have h1 : τ ≤ σ := hτ.trans hρ
    simp only [Function.comp_apply, bondProj, hτ, hρ, h1, dite_true, restrictBond]
    exact congrFun (S.bond_comp σ ρ τ hτ hρ) x.1
  bond_self := fun σ => by
    funext x
    apply Subtype.ext
    simp only [bondProj, le_refl, dite_true, restrictBond, id_eq]
    exact congrFun (S.bond_self σ) x.1
  directed := S.directed

/-- Engelking 2.5.7. The sets `Ā_σ` are closed subspaces of the spaces `X_σ`. -/
theorem isClosed_projClosure {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (σ : Idx) :
    IsClosed (projClosure S A σ) := by
  unfold projClosure
  exact isClosed_closure

/-- Engelking 2.5.7 (helper). The coordinates of a thread of `S_A` form a thread of `S`. -/
private theorem isThread_coords {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit)
    (y : (subspaceSystem S A).Limit) : S.IsThread (fun σ => (y.1 σ).1) := by
  intro σ ρ h
  have e : ∀ z : projClosure S A σ, ((subspaceSystem S A).bond σ ρ z).1 = S.bond σ ρ z.1 := by
    intro z
    simp only [subspaceSystem, bondProj, h, dite_true, restrictBond]
  have h2 := congrArg Subtype.val (y.2 σ ρ h)
  rw [e] at h2
  exact h2

/-- Engelking 2.5.7 (helper). The point of `S.Limit` determined by a point of `S_A.Limit`. -/
private def toSubLimit {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit)
    (y : (subspaceSystem S A).Limit) : S.Limit :=
  ⟨fun σ => (y.1 σ).1, isThread_coords S A y⟩

/-- Engelking 2.5.7 (helper). The point `toSubLimit y` lies in `A`: all its coordinates lie in the closures,
so by 2.5.6 it lies in the closure of `A`, which is `A` since `A` is closed. -/
private theorem toSubLimit_mem {Idx : Type v} [Preorder Idx] [Nonempty Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (hA : IsClosed A)
    (y : (subspaceSystem S A).Limit) : toSubLimit S A y ∈ A := by
  have h : toSubLimit S A y ∈ {x : S.Limit | ∀ σ : Idx, x.1 σ ∈ closure (S.limProj σ '' A)} :=
    fun σ => (y.1 σ).2
  rw [subspace_limit_closure_threads_eq_closure S A, hA.closure_eq] at h
  exact h

/-- Engelking 2.5.7 (helper). Membership of a point of `S.Limit` in `A` gives a coordinate in each closure. -/
private theorem limProj_mem_projClosure {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (x : S.Limit) (hx : x ∈ A)
    (σ : Idx) : S.limProj σ x ∈ projClosure S A σ :=
  subset_closure (mem_image_of_mem _ hx)

/-- Engelking 2.5.7 (helper). The thread of `S_A` built from a point of `A`. -/
private theorem ofSubLimit_thread {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (x : A) :
    (subspaceSystem S A).IsThread
      (fun σ => (⟨S.limProj σ x.1, limProj_mem_projClosure S A x.1 x.2 σ⟩ : projClosure S A σ)) := by
  intro σ ρ h
  apply Subtype.ext
  simp only [subspaceSystem, bondProj, h, dite_true, restrictBond]
  exact congrFun (S.bond_comp_limProj h) x.1

/-- Engelking 2.5.7 (helper). The point of `S_A.Limit` determined by a point of `A`. -/
private def ofSubLimit {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (x : A) :
    (subspaceSystem S A).Limit :=
  ⟨fun σ => ⟨S.limProj σ x.1, limProj_mem_projClosure S A x.1 x.2 σ⟩, ofSubLimit_thread S A x⟩

private theorem continuous_toSubLimit {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) :
    Continuous (toSubLimit S A) := by
  refine Continuous.subtype_mk (continuous_pi fun σ => ?_) (isThread_coords S A)
  exact continuous_subtypeVal.comp ((continuous_apply σ).comp continuous_subtypeVal)

private theorem continuous_ofSubLimit {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) :
    Continuous (ofSubLimit S A) := by
  refine Continuous.subtype_mk (continuous_pi fun σ => ?_) (ofSubLimit_thread S A)
  exact Continuous.subtype_mk ((S.continuous_limProj σ).comp continuous_subtypeVal)
    (fun x => limProj_mem_projClosure S A x.1 x.2 σ)

/-- Engelking 2.5.7. Closed subspaces are limits: if `A` is a closed subspace of the limit of an inverse system `S`,
then `A` is homeomorphic to the limit of the system `S_A` of the closures `Ā_σ`, and the homeomorphism is
compatible with the coordinates of threads. -/
theorem closed_subspace_homeomorph_limit_subspaceSystem {Idx : Type v} [Preorder Idx] [Nonempty Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (A : Set S.Limit) (hA : IsClosed A) :
    ∃ e : (subspaceSystem S A).Limit ≃ₜ A, ∀ (y : (subspaceSystem S A).Limit) (σ : Idx),
      (e y).1.1 σ = (y.1 σ).1 := by
  refine ⟨{ toFun := fun y => ⟨toSubLimit S A y, toSubLimit_mem S A hA y⟩
            invFun := ofSubLimit S A
            left_inv := fun y => Subtype.ext (funext fun σ => Subtype.ext rfl)
            right_inv := fun x => Subtype.ext (Subtype.ext (funext fun σ => rfl))
            continuous_toFun := Continuous.subtype_mk (continuous_toSubLimit S A) (toSubLimit_mem S A hA)
            continuous_invFun := continuous_ofSubLimit S A }, fun _ _ => rfl⟩

end Engelking

end I2_5_7

section I2_5_8

open Set Topology

namespace Engelking

universe u

namespace I258

-- Auxiliary constructions for 2.5.8 (LOCAL DEFS). A closed `M` in `∏_t Z_t` is the limit of the
-- system indexed by the finite subsets of `T`: each `Ā_σ` is the closure of the projection of `M`
-- to the coordinates in `σ`, bonded by restriction.

variable {T : Type u} {Z : T → Type u} [∀ t, TopologicalSpace (Z t)]

/-- The coordinates of a point of `∏_t Z_t` on a finite index set `σ`. -/
def coordsOn (σ : Finset T) (p : ∀ t, Z t) : ∀ s : σ, Z s.1 :=
  fun s => p s.1

theorem continuous_coordsOn (σ : Finset T) : Continuous (coordsOn (Z := Z) σ) :=
  continuous_pi fun s => continuous_apply s.1

/-- Restriction of coordinates from a finite set `σ` to a smaller finite set `ρ`. -/
def restrictFin {σ ρ : Finset T} (h : ρ ≤ σ) (x : ∀ s : σ, Z s.1) : ∀ s : ρ, Z s.1 :=
  fun s => x ⟨s.1, h s.2⟩

theorem continuous_restrictFin {σ ρ : Finset T} (h : ρ ≤ σ) :
    Continuous (restrictFin (Z := Z) h) :=
  continuous_pi fun _ => continuous_apply _

/-- The closure of the projection of `M` to the coordinates in `σ`. -/
abbrev sysSet (M : Set (∀ t, Z t)) (σ : Finset T) : Set (∀ s : σ, Z s.1) :=
  closure (coordsOn σ '' M)

theorem restrictFin_mem (M : Set (∀ t, Z t)) {σ ρ : Finset T} (h : ρ ≤ σ)
    {x : ∀ s : σ, Z s.1} (hx : x ∈ sysSet M σ) : restrictFin h x ∈ sysSet M ρ := by
  have hc : restrictFin (Z := Z) h '' closure (coordsOn σ '' M) ⊆ closure (coordsOn ρ '' M) := by
    refine (image_closure_subset_closure_image (continuous_restrictFin h)).trans (closure_mono ?_)
    rintro _ ⟨_, ⟨m, hm, rfl⟩, rfl⟩
    exact ⟨m, hm, rfl⟩
  exact hc (mem_image_of_mem _ hx)

open Classical in
/-- Bonding maps of the system: restriction when `ρ ≤ σ`. The book gives no values otherwise; we take
an arbitrary point, which exists unless `M` is empty, and then every `Ā_σ` is empty. -/
noncomputable def bondSys (M : Set (∀ t, Z t)) (σ ρ : Finset T) (x : sysSet M σ) : sysSet M ρ :=
  if h : ρ ≤ σ then ⟨restrictFin h x.1, restrictFin_mem M h x.2⟩
  else if hM : M.Nonempty then ⟨coordsOn ρ hM.some, subset_closure (mem_image_of_mem _ hM.some_mem)⟩
  else absurd x.2 (by simp [sysSet, Set.not_nonempty_iff_eq_empty.mp hM])

theorem bondSys_val (M : Set (∀ t, Z t)) {σ ρ : Finset T} (h : ρ ≤ σ) (x : sysSet M σ) :
    (bondSys M σ ρ x).1 = restrictFin h x.1 := by
  unfold bondSys
  simp only [h, ↓reduceDIte]

theorem continuous_bondSys (M : Set (∀ t, Z t)) {σ ρ : Finset T} (h : ρ ≤ σ) :
    Continuous (bondSys M σ ρ) := by
  have e : bondSys M σ ρ = fun x => ⟨restrictFin h x.1, restrictFin_mem M h x.2⟩ := by
    funext x
    exact Subtype.ext (bondSys_val M h x)
  rw [e]
  exact Continuous.subtype_mk ((continuous_restrictFin h).comp continuous_subtypeVal)
    (fun x => restrictFin_mem M h x.2)

open Classical in
/-- The inverse system `{Ā_σ, bonds, Finset T}`. -/
noncomputable def finSystem (M : Set (∀ t, Z t)) :
    InverseSystem (Finset T) (fun σ => ↥(sysSet M σ)) where
  bond := bondSys M
  continuous_bond := fun _ _ h => continuous_bondSys M h
  bond_comp := by
    intro σ ρ τ hτ hρ
    funext x
    apply Subtype.ext
    rw [Function.comp_apply, bondSys_val M hτ, bondSys_val M hρ, bondSys_val M (hτ.trans hρ)]
    rfl
  bond_self := by
    intro σ
    funext x
    apply Subtype.ext
    rw [bondSys_val M (le_refl σ)]
    rfl
  directed := fun σ ρ => ⟨σ ⊔ ρ, le_sup_left, le_sup_right⟩

theorem mem_of_coords_closure {M : Set (∀ t, Z t)} (hM : IsClosed M) {p : ∀ t, Z t}
    (hp : ∀ σ : Finset T, coordsOn σ p ∈ closure (coordsOn σ '' M)) : p ∈ M := by
  by_contra hpM
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hM.isOpen_compl p hpM
  have hV : IsOpen (Set.pi (Set.univ : Set ↥I) fun s => u s.1) :=
    isOpen_set_pi Set.finite_univ fun s _ => (hu s.1 s.2).1
  have hpV : coordsOn I p ∈ Set.pi (Set.univ : Set ↥I) fun s => u s.1 :=
    Set.mem_univ_pi.mpr fun s => (hu s.1 s.2).2
  obtain ⟨w, hwV, m, hm, hmw⟩ := mem_closure_iff.mp (hp I) _ hV hpV
  have hbox : m ∈ (I : Set T).pi u := by
    refine Set.mem_pi.mpr fun a ha => ?_
    have h1 := Set.mem_univ_pi.mp hwV ⟨a, ha⟩
    rw [← hmw] at h1
    exact h1
  exact hsub hbox hm

/-- The set of threads of a system of Hausdorff spaces is closed in the product (the content of 2.5.1,
proved here directly). -/
theorem isClosed_threads_t2 {Idx : Type u} [Preorder Idx] {W : Idx → Type u}
    [∀ σ, TopologicalSpace (W σ)] [∀ σ, T2Space (W σ)] (S : InverseSystem Idx W) :
    IsClosed {x : ∀ σ, W σ | S.IsThread x} := by
  have hset : {x : ∀ σ, W σ | S.IsThread x} =
      ⋂ σ, ⋂ ρ, ⋂ (_ : ρ ≤ σ), {x : ∀ σ, W σ | S.bond σ ρ (x σ) = x ρ} := by
    ext x
    simp only [mem_ofPred_eq, mem_iInter]
    exact Iff.rfl
  rw [hset]
  refine isClosed_iInter fun σ => isClosed_iInter fun ρ => isClosed_iInter fun hρ => ?_
  exact isClosed_eq ((S.continuous_bond σ ρ hρ).comp (continuous_apply σ))
    (continuous_apply ρ)

theorem thread_coord (M : Set (∀ t, Z t)) (y : (finSystem M).Limit) {σ : Finset T} (s : σ) :
    (y.1 σ).1 s = (y.1 {s.1}).1 ⟨s.1, Finset.mem_singleton_self s.1⟩ := by
  have hle : ({s.1} : Finset T) ≤ σ := Finset.singleton_subset_iff.mpr s.2
  have h1 : bondSys M σ {s.1} (y.1 σ) = y.1 {s.1} := y.2 σ {s.1} hle
  have h2 : (bondSys M σ {s.1} (y.1 σ)).1 ⟨s.1, Finset.mem_singleton_self s.1⟩
      = (y.1 {s.1}).1 ⟨s.1, Finset.mem_singleton_self s.1⟩ := by
    rw [h1]
  rw [bondSys_val M hle] at h2
  exact h2

/-- The point of `∏_t Z_t` determined by a thread. -/
def limPoint (M : Set (∀ t, Z t)) (y : (finSystem M).Limit) : ∀ t, Z t :=
  fun t => (y.1 {t}).1 ⟨t, Finset.mem_singleton_self t⟩

theorem limPoint_mem {M : Set (∀ t, Z t)} (hM : IsClosed M) (y : (finSystem M).Limit) :
    limPoint M y ∈ M := by
  apply mem_of_coords_closure hM
  intro σ
  have e : coordsOn σ (limPoint M y) = (y.1 σ).1 :=
    funext fun s => (thread_coord M y s).symm
  rw [e]
  exact (y.1 σ).2

/-- The map `M → Lim(finSystem M)`, `m ↦ (π_σ m)_σ`. -/
def fwdFun (M : Set (∀ t, Z t)) (m : M) : ∀ σ : Finset T, ↥(sysSet M σ) :=
  fun σ => ⟨coordsOn σ m.1, subset_closure (mem_image_of_mem _ m.2)⟩

theorem fwdFun_isThread (M : Set (∀ t, Z t)) (m : M) : (finSystem M).IsThread (fwdFun M m) := by
  intro σ ρ h
  change bondSys M σ ρ (fwdFun M m σ) = fwdFun M m ρ
  apply Subtype.ext
  rw [bondSys_val M h]
  rfl

theorem continuous_fwdFun (M : Set (∀ t, Z t)) : Continuous (fwdFun M) := by
  apply continuous_pi
  intro σ
  exact Continuous.subtype_mk ((continuous_coordsOn σ).comp continuous_subtypeVal)
    (fun m : M => subset_closure (mem_image_of_mem (coordsOn σ) m.2))

noncomputable def fwd (M : Set (∀ t, Z t)) (m : M) : (finSystem M).Limit :=
  ⟨fwdFun M m, fwdFun_isThread M m⟩

theorem continuous_fwd (M : Set (∀ t, Z t)) : Continuous (fwd M) :=
  Continuous.subtype_mk (continuous_fwdFun M) (fun m => fwdFun_isThread M m)

theorem continuous_limPoint (M : Set (∀ t, Z t)) : Continuous (limPoint M) := by
  apply continuous_pi
  intro t
  exact (continuous_apply (⟨t, Finset.mem_singleton_self t⟩ : ↥({t} : Finset T))).comp
    (continuous_subtypeVal.comp ((continuous_apply ({t} : Finset T)).comp continuous_subtypeVal))

noncomputable def bwd (M : Set (∀ t, Z t)) (hM : IsClosed M) (y : (finSystem M).Limit) : M :=
  ⟨limPoint M y, limPoint_mem hM y⟩

theorem continuous_bwd (M : Set (∀ t, Z t)) (hM : IsClosed M) : Continuous (bwd M hM) :=
  Continuous.subtype_mk (continuous_limPoint M) (fun y => limPoint_mem hM y)

/-- A closed subspace `M` of a product is homeomorphic to the limit of the system of its closures
`Ā_σ` over finite index sets `σ`. -/
noncomputable def homeoLimit (M : Set (∀ t, Z t)) (hM : IsClosed M) :
    M ≃ₜ (finSystem M).Limit where
  toFun := fwd M
  invFun := bwd M hM
  left_inv _ := Subtype.ext (funext fun _ => rfl)
  right_inv y := Subtype.ext (funext fun _ => Subtype.ext (funext fun s => (thread_coord M y s).symm))
  continuous_toFun := continuous_fwd M
  continuous_invFun := continuous_bwd M hM

end I258

/-- Engelking 2.5.8. For a property `P` that passes to closed subspaces and to finite products:
limits of inverse systems of Hausdorff `P`-spaces are, up to homeomorphism, exactly the closed
subspaces of products of Hausdorff `P`-spaces. (Index sets and spaces live in `Type u`.) -/
theorem homeomorphic_limit_iff_closed_subspace_of_product {P : SpaceProperty.{u}}
    (hHer : IsHereditaryWrtClosed P) (hMul : IsFinitelyMultiplicative P)
    (X : Type u) [TopologicalSpace X] :
    (∃ (Idx : Type u) (_ : Preorder Idx) (Y : Idx → Type u) (_ : ∀ σ, TopologicalSpace (Y σ))
        (S : InverseSystem Idx Y),
        (∀ σ, T2Space (Y σ) ∧ P (Y σ)) ∧ Nonempty (X ≃ₜ S.Limit)) ↔
    (∃ (T : Type u) (Z : T → Type u) (_ : ∀ t, TopologicalSpace (Z t)) (M : Set (∀ t, Z t)),
        (∀ t, T2Space (Z t) ∧ P (Z t)) ∧ IsClosed M ∧ Nonempty (X ≃ₜ ↥M)) := by
  constructor
  · rintro ⟨Idx, _, Y, inst, S, hY, ⟨e⟩⟩
    have : ∀ σ, T2Space (Y σ) := fun σ => (hY σ).1
    exact ⟨Idx, Y, inst, {x | S.IsThread x}, hY, I258.isClosed_threads_t2 S, ⟨e⟩⟩
  · rintro ⟨T, Z, inst, M, hZ, hM, ⟨e⟩⟩
    have : ∀ t, T2Space (Z t) := fun t => (hZ t).1
    have hP : ∀ σ : Finset T, P ↥(I258.sysSet M σ) := fun σ =>
      hHer (∀ s : σ, Z s.1)
        (hMul ↥σ (fun s : ↥σ => Z s.1) inferInstance (fun s => (hZ s.1).2))
        (I258.sysSet M σ) isClosed_closure
    exact ⟨Finset T, inferInstance, fun σ => ↥(I258.sysSet M σ), fun σ => inferInstance,
      I258.finSystem M, fun σ => ⟨inferInstance, hP σ⟩, ⟨e.trans (I258.homeoLimit M hM)⟩⟩

end Engelking

end I2_5_8

section I2_5_D_limit_mapping

open Set Topology

namespace Engelking

universe u v w t

variable {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}

/-- Engelking 2.5.D.limit-mapping. For a mapping of inverse systems `F` and a thread `x` of `S`,
the family obtained by applying each `f σ'` to the coordinate `x_{φ σ'}` is a thread of `T`. -/
theorem limitMapping_family_isThread (F : InverseSystem.Mapping S T) (x : S.Limit) :
    T.IsThread (fun σ' => F.f σ' (x.1 (F.phi σ'))) :=
  -- The thread property is proved in the glossary as `Mapping.isThread_map`.
  F.isThread_map x

/-- Engelking 2.5.D.limit-mapping. The limit mapping induced by a mapping of inverse systems sends a
thread `x` of `S` to the thread whose `σ'`-coordinate is `f σ' (x_{φ σ'})`. -/
theorem limitMapping_apply_coord (F : InverseSystem.Mapping S T) (x : S.Limit) (σ' : Idx') :
    (F.limitMap x).1 σ' = F.f σ' (x.1 (F.phi σ')) :=
  -- Unfolding the definition of the limit mapping gives this directly.
  rfl

/-- Engelking 2.5.D.limit-mapping. The limit mapping induced by a mapping of inverse systems is
continuous from `lim S` to `lim T`. -/
theorem continuous_limitMapping (F : InverseSystem.Mapping S T) :
    Continuous F.limitMap :=
  F.continuous_limitMap

/-- Engelking 2.5.D.limit-mapping (equation (6)). Composing the limit mapping with the projection
onto the `σ'`-th coordinate of `lim T` gives `f σ'` composed with the projection of `lim S` onto the
`φ σ'`-th coordinate. -/
theorem limProj_comp_limitMapping (F : InverseSystem.Mapping S T) (σ' : Idx') :
    T.limProj σ' ∘ F.limitMap = F.f σ' ∘ S.limProj (F.phi σ') :=
  F.limProj_limitMap σ'

end Engelking

end I2_5_D_limit_mapping

section I2_6_2

open Set Topology
namespace Engelking

universe u

/-- Engelking 2.6.2. For every topological space `X`, the set of maps `f : X → ℝ` with values in
the closed unit interval (the set `I^X` inside `ℝ^X = C(X, ℝ)`) is closed in `ℝ^X` with the
topology of uniform convergence. -/
theorem isClosed_unitInterval_maps_uniformTopology {X : Type u} [TopologicalSpace X] :
    IsClosed[uniformTopology X] {f : C(X, ℝ) | ∀ x, f x ∈ Icc (0 : ℝ) 1} := by
  -- A set is closed iff it contains the closure; the closure is the set of uniform limits
  -- of sequences in it (formula (1)).
  refine @isClosed_of_closure_subset C(X, ℝ) (uniformTopology X) _ ?_
  intro f hf
  rw [closure_uniformTopology] at hf
  obtain ⟨fi, hfi, hlim⟩ := hf
  -- The approximating maps are `I`-valued, so the uniform limit is `I`-valued by 1.4.7.
  let F : ℕ → X → unitInterval := fun i x => ⟨fi i x, hfi i x⟩
  have hF : ∀ i, Continuous (F i) := fun i =>
    Continuous.subtype_mk (fi i).continuous (fun x => hfi i x)
  obtain ⟨h, _, hh⟩ := exists_continuous_unitInterval_of_isUniformLimitI (g := ⇑f) hF hlim
  show ∀ x, f x ∈ Icc (0 : ℝ) 1
  intro x
  rw [← hh x]
  exact (h x).2

end Engelking

end I2_6_2

section I2_6_4

open Set Topology

namespace Engelking

universe u

/-- The map `f ↦ (f : X → Y)` from `Y^X` (with the topology of pointwise convergence) into the
product `∏_{x ∈ X} Y` is an embedding: the pointwise topology is by definition the topology
induced from the product, and the map is injective. (This is the content of Proposition 2.6.3.) -/
private theorem isEmbedding_coe_pointwise {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] :
    @Topology.IsEmbedding C(X, Y) (X → Y) (pointwiseTopology X Y) _
      (fun f : C(X, Y) => (f : X → Y)) :=
  by
    let : TopologicalSpace C(X, Y) := pointwiseTopology X Y
    exact ⟨⟨rfl⟩, ContinuousMap.coe_injective⟩

/-- Engelking 2.6.4. If `Y` is a `T₀`-space, then `Y^X` (the continuous maps `X → Y`) with the
topology of pointwise convergence is a `T₀`-space. Erratum (docs/DECISIONS.md D3): the book's
hypothesis is written as `T₁` for all levels `i ≤ 3½`; that reading is false for `i ≥ 2` (take `X`
a point, so `Y^X ≅ Y`), so each level is stated with its own hypothesis `T_i`. -/
theorem t0Space_pointwiseTopology_of_t0Space {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hY : T0Space Y) :
    @T0Space C(X, Y) (pointwiseTopology X Y) := by
  have h : T0Space (X → Y) := t0Space_pi (fun _ => hY)
  let : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  exact isEmbedding_coe_pointwise.t0Space

/-- Engelking 2.6.4. If `Y` is a `T₁`-space, then `Y^X` with the topology of pointwise convergence is
a `T₁`-space. (Here the book's hypothesis and conclusion agree; no erratum applies.) -/
theorem t1Space_pointwiseTopology_of_t1Space {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hY : T1Space Y) :
    @T1Space C(X, Y) (pointwiseTopology X Y) := by
  have h : T1Space (X → Y) := t1Space_pi (fun _ => hY)
  let : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  exact isEmbedding_coe_pointwise.t1Space

/-- Engelking 2.6.4. If `Y` is a `T₂`-space, then `Y^X` with the topology of pointwise convergence is
a `T₂`-space. Erratum (docs/DECISIONS.md D3): the hypothesis is `T₂` rather than the book's `T₁`,
since the `T₁` reading is false (take `X` a point, so `Y^X ≅ Y`). -/
theorem t2Space_pointwiseTopology_of_t2Space {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hY : T2Space Y) :
    @T2Space C(X, Y) (pointwiseTopology X Y) := by
  have h : T2Space (X → Y) := t2Space_pi (fun _ => hY)
  let : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  exact isEmbedding_coe_pointwise.t2Space

/-- Engelking 2.6.4. If `Y` is a regular (`T₃`) space, then `Y^X` with the topology of pointwise
convergence is a regular (`T₃`) space. Erratum (docs/DECISIONS.md D3): the hypothesis is regularity
rather than the book's `T₁`, since the `T₁` reading is false (take `X` a point, so `Y^X ≅ Y`). -/
theorem isRegularSpace_pointwiseTopology_of_isRegularSpace {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hY : Engelking.IsRegularSpace Y) :
    @Engelking.IsRegularSpace C(X, Y) (pointwiseTopology X Y) := by
  have h : T3Space (X → Y) := isRegularSpace_iff_t3Space.1 (isRegularSpace_pi (fun _ => hY))
  let : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  exact isRegularSpace_iff_t3Space.2 isEmbedding_coe_pointwise.t3Space

/-- Engelking 2.6.4. If `Y` is a Tychonoff (`T₃½`) space, then `Y^X` with the topology of pointwise
convergence is a Tychonoff (`T₃½`) space. Erratum (docs/DECISIONS.md D3): the hypothesis is
Tychonoff rather than the book's `T₁`, since the `T₁` reading is false (take `X` a point, so
`Y^X ≅ Y`). -/
theorem isTychonoff_pointwiseTopology_of_isTychonoff {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hY : Engelking.IsTychonoff Y) :
    @Engelking.IsTychonoff C(X, Y) (pointwiseTopology X Y) := by
  have h : T35Space (X → Y) := isTychonoff_iff_t35Space.1 (isTychonoff_pi (fun _ => hY))
  let : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  exact isTychonoff_iff_t35Space.2 isEmbedding_coe_pointwise.t35Space

end Engelking

end I2_6_4

section I2_6_5

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.6.5. A net of continuous maps `X → Y` converges in `Y^X` with the topology of
pointwise convergence to `f` if and only if, for every point `x` of `X`, the net of values at `x`
converges to `f x` in `Y`. -/
theorem isLimit_pointwiseTopology_iff_forall_isLimit_eval {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (S : Net.{u, v} C(X, Y)) (f : C(X, Y)) :
    @Net.IsLimit C(X, Y) (pointwiseTopology X Y) S f ↔
      ∀ x : X, (Net.map (fun g : C(X, Y) => g x) S).IsLimit (f x) := by
  -- The topology of pointwise convergence is induced by the coercion to `X → Y`, which carries
  -- it to the product topology; so convergence of nets reduces to coordinatewise convergence.
  have hind := @Topology.IsInducing.induced C(X, Y) (X → Y) Pi.topologicalSpace
    (fun g : C(X, Y) => (g : X → Y))
  rw [@Net.isLimit_iff_tendsto C(X, Y) (pointwiseTopology X Y) S f]
  rw [@Topology.IsInducing.tendsto_nhds_iff C(X, Y) (X → Y) _ (fun g : C(X, Y) => (g : X → Y))
    (pointwiseTopology X Y) Pi.topologicalSpace _ _ _ hind, tendsto_pi_nhds]
  refine forall_congr' fun x => ?_
  rw [Net.isLimit_iff_tendsto]
  rfl

end Engelking

end I2_6_5

section I2_6_7

open Set Topology
namespace Engelking

/-- Engelking 2.6.7. The Sorgenfrey line is perfectly normal (cited from Section 1.5). -/
theorem isPerfectlyNormal_sorgenfreyLine : IsPerfectlyNormal SorgenfreyLine :=
  sorgenfreyLine_isPerfectlyNormal

/-- The point of the two-point discrete space `D` given by a Boolean value. -/
private def twoPointPt (b : Bool) : TwoPoint := b

/-- The evaluation map `f ↦ (f(0), f(1))` on maps `D → K`. Since `D` is discrete, every such map is
continuous, and the pair determines the map. -/
private def pointEval (f : C(TwoPoint, SorgenfreyLine)) : SorgenfreyLine × SorgenfreyLine :=
  (f (twoPointPt true), f (twoPointPt false))

/-- The inverse direction: a pair `(x, y)` gives the map sending `true ↦ x` and `false ↦ y`. -/
private def pointFun (p : SorgenfreyLine × SorgenfreyLine) : TwoPoint → SorgenfreyLine :=
  fun t => cond (t : Bool) p.1 p.2

private theorem continuous_pointFun (p : SorgenfreyLine × SorgenfreyLine) :
    Continuous (pointFun p) :=
  _root_.continuous_of_discreteTopology

/-- Bijection between maps `D → K` and pairs of points of `K`. -/
private def pointEquiv : C(TwoPoint, SorgenfreyLine) ≃ SorgenfreyLine × SorgenfreyLine where
  toFun := pointEval
  invFun p := ⟨pointFun p, continuous_pointFun p⟩
  left_inv f := by
    apply ContinuousMap.ext
    intro t
    obtain ⟨b, rfl⟩ : ∃ b : Bool, twoPointPt b = t := ⟨(t : Bool), rfl⟩
    cases b <;> rfl
  right_inv p := by
    simp [pointEval, pointFun, twoPointPt]

/-- Evaluation at a point of `D` is continuous for the topology of pointwise convergence. -/
private theorem continuous_eval_pointwise_I2_6_7 (b : Bool) :
    @Continuous C(TwoPoint, SorgenfreyLine) SorgenfreyLine (pointwiseTopology TwoPoint SorgenfreyLine)
      _ (fun f => f (twoPointPt b)) := by
  let : TopologicalSpace C(TwoPoint, SorgenfreyLine) := pointwiseTopology TwoPoint SorgenfreyLine
  exact (continuous_apply (twoPointPt b)).comp continuous_induced_dom

/-- The bijection `pointEquiv` is a homeomorphism when `C(D, K)` carries the topology of pointwise
convergence. This is the product topology on `K × K`, as in Proposition 2.6.3. -/
private def pointHomeomorph :
    @Homeomorph C(TwoPoint, SorgenfreyLine) (SorgenfreyLine × SorgenfreyLine)
      (pointwiseTopology TwoPoint SorgenfreyLine) _ :=
  letI : TopologicalSpace C(TwoPoint, SorgenfreyLine) := pointwiseTopology TwoPoint SorgenfreyLine
  { toEquiv := pointEquiv
    continuous_toFun := by
      exact (continuous_eval_pointwise_I2_6_7 true).prodMk (continuous_eval_pointwise_I2_6_7 false)
    continuous_invFun := by
      refine continuous_induced_rng.2 ?_
      refine continuous_pi fun t => ?_
      obtain ⟨b, rfl⟩ : ∃ b : Bool, twoPointPt b = t := ⟨(t : Bool), rfl⟩
      cases b
      · exact continuous_snd
      · exact continuous_fst }

/-- Engelking 2.6.7. For the two-point discrete space `D` and the Sorgenfrey line `K`, the space
`K^D` of continuous maps with the topology of pointwise convergence is not normal. This uses that
the pointwise topology agrees with the product topology (Proposition 2.6.3) and that `K × K` is not
normal (Example 2.3.12). -/
theorem not_isNormalSpace_pointwiseTopology_twoPoint_sorgenfreyLine :
    ¬ @IsNormalSpace C(TwoPoint, SorgenfreyLine)
      (pointwiseTopology TwoPoint SorgenfreyLine) := by
  intro hN
  apply sorgenfreyLine_prod_sorgenfreyLine_not_isNormalSpace
  obtain ⟨hT1, hNorm⟩ := (@isNormalSpace_iff C(TwoPoint, SorgenfreyLine)
    (pointwiseTopology TwoPoint SorgenfreyLine)).1 hN
  let : TopologicalSpace C(TwoPoint, SorgenfreyLine) := pointwiseTopology TwoPoint SorgenfreyLine
  exact (isNormalSpace_iff).2 ⟨pointHomeomorph.symm.isEmbedding.t1Space, pointHomeomorph.normalSpace⟩

end Engelking

end I2_6_7

section I2_6_D_nabla_Delta_bijections

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.6.D.nabla-Delta-bijections. Local construction, not in the glossary: the diagonal
`Δ` of a family `f_s : X → Y_s` of continuous maps, packaged as a continuous map `X → ∏_s Y_s`.
The underlying function is the glossary's `diagonalMap`; this adds the continuity proof, so that
the diagonal is a map between the function spaces `∏_s Y_s^X` and `(∏_s Y_s)^X` of the book. -/
-- LOCAL DEF
def diagonalContMap {S : Type u} {X : Type u} [TopologicalSpace X] {Y : S → Type u}
    [∀ s, TopologicalSpace (Y s)] (f : ∀ s, C(X, Y s)) : C(X, ∀ s, Y s) :=
  ⟨diagonalMap fun s => (f s : X → Y s), continuous_diagonalMap fun s => (f s).continuous⟩

/-- Engelking 2.6.D.nabla-Delta-bijections. The combination `∇` maps the product `∏_s Y^{X_s}` one-to-one
onto `Y^{⊕_s X_s}`, provided every `X_s` is nonempty (the book's hypothesis `X_s ≠ ∅`). -/
theorem nablaMap_bijective {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] (hX : ∀ s, Nonempty (X s)) :
    Function.Bijective (fun f : ∀ s, C(X s, Y) => nablaMap f) := by
  -- The argument does not need the nonemptiness hypothesis: a map on a sum is determined by its
  -- restrictions to the summands, and every family of restrictions is realised.
  have _ := hX
  constructor
  · intro f g hfg
    funext s
    ext x
    have h := congrArg (fun k : C(Σ s, X s, Y) => k ⟨s, x⟩) hfg
    simpa [nablaMap] using h
  · intro g
    refine ⟨fun s => ⟨fun x => g ⟨s, x⟩, g.continuous.comp continuous_sigmaMk⟩, ?_⟩
    ext ⟨s, x⟩
    rfl

/-- Engelking 2.6.D.nabla-Delta-bijections. The diagonal `Δ` maps the product `∏_s Y_s^X` one-to-one
onto `(∏_s Y_s)^X`. -/
theorem diagonalContMap_bijective {S : Type u} {X : Type u} [TopologicalSpace X]
    {Y : S → Type u} [∀ s, TopologicalSpace (Y s)] :
    Function.Bijective (fun f : ∀ s, C(X, Y s) => diagonalContMap f) := by
  -- A map into a product is determined by its coordinates, and each coordinate of a map into a
  -- product is again continuous.
  constructor
  · intro f g hfg
    funext s
    ext x
    have h := congrArg (fun k : C(X, ∀ s, Y s) => k x s) hfg
    simpa [diagonalContMap, diagonalMap] using h
  · intro h
    refine ⟨fun s => ⟨fun x => h x s, (continuous_apply s).comp h.continuous⟩, ?_⟩
    ext x s
    rfl

end Engelking

end I2_6_D_nabla_Delta_bijections

section I2_6_D_pointwise_proper

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.6.D.pointwise-proper. The topology of pointwise convergence on the function space
`Y^X = C(X, Y)` is proper in the sense of 2.6.D.proper. -/
theorem isProperTopology_pointwiseTopology {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] :
    IsProperTopology (pointwiseTopology X Y) := by
  intro Z _ f
  -- The pointwise topology is induced from the product `X → Y`, so a map into `C(X, Y)` is
  -- continuous exactly when its coercion to `X → Y` is, and that is checked coordinatewise.
  unfold pointwiseTopology
  rw [continuous_induced_rng]
  refine continuous_pi fun x => ?_
  -- The `x`-th coordinate of `curry f z` is `f (z, x)`, which is continuous in `z`.
  exact f.continuous.comp (continuous_id.prodMk continuous_const)

end Engelking

end I2_6_D_pointwise_proper

section I2_6_D_uniform_subspace_I

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 2.6.D.uniform-subspace-I. The inclusion of `I^X` in `ℝ^X`: a continuous map into the
unit interval is regarded as a continuous real-valued map. -/
def unitIntervalIncl (X : Type u) [TopologicalSpace X] : C(X, unitInterval) → C(X, ℝ) :=
  fun f => ⟨fun x => (f x : ℝ), continuous_subtypeVal.comp f.continuous⟩

-- LOCAL DEF
/-- Engelking 2.6.D.uniform-subspace-I. Formula (1) for `I^X`: `f` lies in the closure of `A ⊂ I^X`
when `f` is the uniform limit of a sequence of members of `A`. -/
def uniformClosureUnitInterval (X : Type u) [TopologicalSpace X] (A : Set C(X, unitInterval)) :
    Set C(X, unitInterval) :=
  {f | ∃ fi : ℕ → C(X, unitInterval), (∀ i, fi i ∈ A) ∧
    IsUniformLimitI (fun i x => fi i x) (fun x => (f x : ℝ))}

-- LOCAL DEF
/-- Engelking 2.6.D.uniform-subspace-I. The topology of uniform convergence on `I^X`, generated by the
closure operator `uniformClosureUnitInterval` (as in Proposition 1.2.7). -/
@[instance_reducible]
def uniformTopologyUnitInterval (X : Type u) [TopologicalSpace X] :
    TopologicalSpace C(X, unitInterval) :=
  topologyOfClosureOp (uniformClosureUnitInterval X)

/-- Closure in the subspace topology on `I^X` is formula (1) for `I^X`. The real-valued limit of
`I`-valued functions is `I`-valued, so the two notions of sequential limit line up. -/
private theorem closure_induced_uniformTopology_unitInterval (X : Type u) [TopologicalSpace X]
    (A : Set C(X, unitInterval)) :
    @closure _ (TopologicalSpace.induced (unitIntervalIncl X) (uniformTopology X)) A =
      uniformClosureUnitInterval X A := by
  ext f
  show f ∈ @closure _ (TopologicalSpace.induced (unitIntervalIncl X) (uniformTopology X)) A ↔
    f ∈ uniformClosureUnitInterval X A
  rw [closure_induced (t := uniformTopology X), closure_uniformTopology]
  constructor
  · rintro ⟨fi, hfi, hlim⟩
    choose g hgA hg using hfi
    refine ⟨g, hgA, ?_⟩
    have hfun : (fun i => ((fi i : C(X, ℝ)) : X → ℝ)) =
        fun i x => ((g i x : unitInterval) : ℝ) := by
      funext i x
      rw [← hg i]
      rfl
    rw [hfun] at hlim
    exact hlim
  · rintro ⟨g, hgA, hlim⟩
    exact ⟨fun i => unitIntervalIncl X (g i), fun i => ⟨g i, hgA i, rfl⟩, hlim⟩

/-- A topology is determined by a closure operator that is the closure of its own topology: if
`cl A = closure A` for every `A`, then the topology is the one generated by `cl`. Both topologies
have the same closed sets, namely the fixed points of `cl`. -/
private theorem eq_topologyOfClosureOp_of_closure_eq {Y : Type*} [T : TopologicalSpace Y]
    (cl : Set Y → Set Y) (h : ∀ A, cl A = closure A) : T = topologyOfClosureOp cl := by
  have hax : ClosureOpAxioms cl := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp only [h]
      exact closure_empty
    · intro A
      simp only [h]
      exact subset_closure
    · intro A B
      simp only [h]
      exact closure_union
    · intro A
      simp only [h]
      exact closure_closure
  rw [TopologicalSpace.ext_iff_isClosed]
  intro F
  rw [hax.isClosed_topologyOfClosureOp_iff, ← closure_eq_iff_isClosed, h F]

/-- Engelking 2.6.D.uniform-subspace-I. The topology of uniform convergence on `ℝ^X` induces, on the
subset `I^X` of `ℝ^X`, the topology of uniform convergence on `I^X`. -/
theorem induced_uniformTopology_eq_uniformTopologyUnitInterval (X : Type u) [TopologicalSpace X] :
    TopologicalSpace.induced (unitIntervalIncl X) (uniformTopology X) =
      uniformTopologyUnitInterval X := by
  unfold uniformTopologyUnitInterval
  exact @eq_topologyOfClosureOp_of_closure_eq C(X, unitInterval)
    (TopologicalSpace.induced (unitIntervalIncl X) (uniformTopology X))
    (uniformClosureUnitInterval X) (fun A => (closure_induced_uniformTopology_unitInterval X A).symm)

end Engelking

end I2_6_D_uniform_subspace_I
