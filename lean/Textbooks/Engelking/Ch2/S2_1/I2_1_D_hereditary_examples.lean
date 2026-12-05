import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_3.I1_3_9
import Engelking.Ch1.S1_5.I1_5_10
import Engelking.Ch2.S2_1.I2_1_5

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
      exact ⟨(hB.1 U hU).1.preimage continuous_subtype_val, (hB.1 U hU).2⟩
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
