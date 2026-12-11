/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo
public import TopologyByExample.Spaces.RigidDendrite

/-!
# Small sums witnessing homeomorphism-group rows

Profiles of a few disjoint sums of library spaces, used as witnesses for open rows of the
homeomorphism-group study. Throughout, `ℤᵘ` is the upper (right order) topology on `ℤ`
(`RightOrderIntegers`), whose homeomorphisms are the translations.

* `ℤᵘ ⊕ Unit`: an isolated point added to `ℤᵘ`. Every homeomorphism fixes the isolated point
  (a connected space with two points cannot be mapped into a totally disconnected summand), so the
  fixed-point property holds, while the orbits (`ℤᵘ` and the point) are open.
* `ℤᵘ ⊕ ℕᵘ` with `ℕᵘ` the upper topology on `ℕ`: the two connected summands are not
  homeomorphic (`ℕᵘ` is compact), so homeomorphisms preserve them, and the rigid infinite summand
  `ℕᵘ` contributes infinitely many orbits.
* `ℤᵘ ⊕ ℕ` with `ℕ` discrete, `ℤᵘ ⊕ ℤᵘ`, `ℤᵘ ⊕ Fin 3`, the cofinite topology on `ℕ` plus a
  point, the Sierpiński space plus a point, the upper topology on `ω₁` plus `ℤᵘ`, `Fin 3` times the
  Sierpiński space, and the rigid open dendrite plus a two-point discrete space.

All arguments are short arguments of our own; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

open TopologyByExample TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo

universe u v

/-! ### General helpers -/

section Helpers

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- If the left summand is not `T₂`, neither is the sum. -/
theorem not_t2Space_sum_left (h : ¬T2Space X) : ¬T2Space (X ⊕ Y) := fun _ ↦
  h (IsEmbedding.inl (X := X) (Y := Y)).t2Space

/-- If the left summand is not `T₁`, neither is the sum. -/
theorem not_t1Space_sum_left (h : ¬T1Space X) : ¬T1Space (X ⊕ Y) := fun _ ↦
  h (IsEmbedding.inl (X := X) (Y := Y)).t1Space

/-- If the left summand is not `T₂`, the sum is not metrizable. -/
theorem not_metrizableSpace_sum_left (h : ¬T2Space X) : ¬MetrizableSpace (X ⊕ Y) := fun _ ↦
  not_t2Space_sum_left (Y := Y) h inferInstance

/-- If the left summand is not strongly locally homogeneous, neither is the sum. -/
theorem not_slh_sum_left (h : ¬StronglyLocallyHomogeneousSpace X) :
    ¬StronglyLocallyHomogeneousSpace (X ⊕ Y) := fun hs ↦ h (sum_slh_iff.1 hs).1

/-- A bihomogeneous space is homogeneous. -/
theorem homogeneous_of_bihomogeneous [BihomogeneousSpace X] : HomogeneousSpace X :=
  ⟨fun x y ↦ let ⟨h, hx, _⟩ := BihomogeneousSpace.out x y; ⟨h, hx⟩⟩

/-- A non-homogeneous space is not bihomogeneous. -/
theorem not_bihomogeneous_of_not_homogeneous (h : ¬HomogeneousSpace X) :
    ¬BihomogeneousSpace X := fun _ ↦ h homogeneous_of_bihomogeneous

/-- A non-homogeneous space is not strongly 2-homogeneous. -/
theorem not_s2h_of_not_homogeneous (h : ¬HomogeneousSpace X) :
    ¬StronglyTwoHomogeneousSpace X := fun _ ↦
  not_bihomogeneous_of_not_homogeneous h stronglyTwoHomogeneous_bihomogeneous

/-- A non-homogeneous space is not uniquely homogeneous. -/
theorem not_uh_of_not_homogeneous (h : ¬HomogeneousSpace X) :
    ¬UniquelyHomogeneousSpace X := fun _ ↦ h uniquelyHomogeneous_homogeneous

/-- If the left summand is not separable, neither is the sum. -/
theorem not_separableSpace_sum_left (h : ¬SeparableSpace X) : ¬SeparableSpace (X ⊕ Y) := by
  rintro ⟨D, hc, hd⟩
  exact h ⟨⟨Sum.inl ⁻¹' D, hc.preimage Sum.inl_injective, hd.preimage isOpenMap_inl⟩⟩

/-- The Sierpiński space is connected. -/
theorem prop_preconnectedSpace : PreconnectedSpace Prop :=
  (preconnectedSpace_iff_clopen (α := Prop)).2 fun U hU ↦ by
    have key : ∀ V : Set Prop, IsOpen V → False ∈ V → V = univ := fun V hV hf ↦ by
      have : V ∈ 𝓝 False := hV.mem_nhds hf
      rw [nhds_false, Filter.mem_top] at this
      exact this
    by_cases hf : False ∈ U
    · exact Or.inr (key U hU.isOpen hf)
    · left
      by_contra hne
      have hc := key Uᶜ hU.isClosed.isOpen_compl hf
      exact hne (by simpa using hc)

/-- The Sierpiński space is not `T₁`. -/
theorem prop_not_t1Space : ¬T1Space Prop := by
  intro _
  have hs : True ⤳ False := by
    rw [specializes_iff_nhds, nhds_false]
    exact le_top
  exact (hs.eq ▸ trivial : False)

/-- The upper topology on `ℤ` is not `T₂`. -/
theorem rightOrderIntegers_not_t2Space : ¬T2Space RightOrderIntegers := fun _ ↦
  RightOrderIntegers.not_t1 inferInstance

instance : Countable RightOrderIntegers := inferInstanceAs (Countable ℤ)

instance : HomogeneousSpace RightOrderIntegers :=
  have : UniquelyHomogeneousSpace RightOrderIntegers := RightOrderIntegers.uniquelyHomogeneous
  uniquelyHomogeneous_homogeneous

instance : OpenOrbitsSpace RightOrderIntegers := homogeneous_openOrbits

instance : OpenOrbitsSpace Unit := subsingleton_openOrbitsSpace

instance : HomeomorphismFixedPointProperty Unit :=
  have : RigidSpace Unit := subsingleton_rigid
  rigid_nonempty_hfpp

instance : StronglyLocallyHomogeneousSpace Unit := subsingleton_stronglyLocallyHomogeneousSpace

instance : CountableHomeomorphismGroup RightOrderIntegers := RightOrderIntegers.countableHomeo

/-- The cofinite topology on `ℕ` is connected. -/
instance : PreconnectedSpace (CofiniteTopology ℕ) :=
  (CofiniteTopology.connectedSpace (X := ℕ)).toPreconnectedSpace

instance : Nontrivial (CofiniteTopology ℕ) := (CofiniteTopology.of (X := ℕ)).symm.nontrivial

instance : Countable (CofiniteTopology ℕ) := CofiniteTopology.countable

end Helpers

/-! ### `ℤᵘ ⊕ Unit` -/

namespace ZU

/-- The witness `ℤᵘ ⊕ Unit`. -/
abbrev Sp : Type := RightOrderIntegers ⊕ Unit

/-- Homeomorphisms of `ℤᵘ ⊕ Unit` preserve the summand `ℤᵘ`. -/
theorem hinv (h : Sp ≃ₜ Sp) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_connected_nontrivial_totallyDisconnected h

/-- `ℤᵘ ⊕ Unit` has the homeomorphism fixed-point property. -/
theorem hfpp : HomeomorphismFixedPointProperty Sp := sum_hfpp_of_right_of_inv hinv

/-- `ℤᵘ ⊕ Unit` has open orbits. -/
theorem openOrbits : OpenOrbitsSpace Sp := sum_openOrbits

/-- `ℤᵘ ⊕ Unit` is not `T₂`. -/
theorem not_t2 : ¬T2Space Sp := not_t2Space_sum_left rightOrderIntegers_not_t2Space

/-- `ℤᵘ ⊕ Unit` is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace Sp :=
  not_metrizableSpace_sum_left rightOrderIntegers_not_t2Space

/-- `ℤᵘ ⊕ Unit` is not connected. -/
theorem not_preconnected : ¬PreconnectedSpace Sp := not_preconnectedSpace_sum

/-- `ℤᵘ ⊕ Unit` is not strongly locally homogeneous. -/
theorem not_slh : ¬StronglyLocallyHomogeneousSpace Sp :=
  not_slh_sum_left rightOrderIntegers_not_slh

/-- The homeomorphism group of `ℤᵘ ⊕ Unit` is not compact-open topological. -/
theorem not_compactOpen : ¬CompactOpenHomeoGroup Sp :=
  not_compactOpenHomeoGroup_sum_left RightOrderIntegers.not_compactOpenHomeoGroup

/-- `ℤᵘ ⊕ Unit` is not homogeneous. -/
theorem not_homogeneous : ¬HomogeneousSpace Sp := sum_not_homogeneous_of_inv hinv

/-- `ℤᵘ ⊕ Unit` is not countable dense homogeneous (it is countable and not discrete). -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace Sp :=
  countable_not_discrete_not_cdh fun _ ↦ not_t2 inferInstance

end ZU

/-! ### `ℤᵘ ⊕ ℕᵘ` -/

namespace ZN

/-- The witness `ℤᵘ ⊕ ℕᵘ`, with `ℕᵘ` the upper topology on `ℕ`. -/
abbrev Sp : Type := RightOrderIntegers ⊕ WithUpper ℕ

instance : PreconnectedSpace (WithUpper ℕ) := withUpper_preconnectedSpace

/-- Homeomorphisms of `ℤᵘ ⊕ ℕᵘ` preserve the summand `ℤᵘ`. -/
theorem hinv (h : Sp ≃ₜ Sp) : h '' range Sum.inl = range Sum.inl := by
  refine sum_preserves_inl_of_connected_not_homeomorph ⟨fun e ↦ ?_⟩ h
  have : CompactSpace (WithUpper ℕ) := RightOrderTopologies.compactSpace ⟨⊥, isBot_bot⟩
  exact RightOrderIntegers.not_compact e.symm.compactSpace

/-- `ℤᵘ ⊕ ℕᵘ` has infinitely many homeomorphism orbits. -/
theorem not_finitelyManyOrbits : ¬FinitelyManyOrbitsSpace Sp := by
  intro _
  have : FinitelyManyOrbitsSpace (WithUpper ℕ) := (sum_finitelyManyOrbits_reflects_of_inv hinv).2
  have : RigidSpace (WithUpper ℕ) := withUpper_rigid
  have : Finite (WithUpper ℕ) := finitelyManyOrbits_rigid_finite
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℕ)
    (Finite.of_equiv _ WithUpper.ofUpper)

/-- The homeomorphism group of `ℤᵘ ⊕ ℕᵘ` is not compact-open topological. -/
theorem not_compactOpen : ¬CompactOpenHomeoGroup Sp :=
  not_compactOpenHomeoGroup_sum_left RightOrderIntegers.not_compactOpenHomeoGroup

/-- `ℤᵘ ⊕ ℕᵘ` is not connected. -/
theorem not_preconnected : ¬PreconnectedSpace Sp := not_preconnectedSpace_sum

/-- `ℤᵘ ⊕ ℕᵘ` is not `T₁`. -/
theorem not_t1 : ¬T1Space Sp := not_t1Space_sum_left RightOrderIntegers.not_t1

/-- `ℤᵘ ⊕ ℕᵘ` is not `T₂`. -/
theorem not_t2 : ¬T2Space Sp := not_t2Space_sum_left rightOrderIntegers_not_t2Space

end ZN

/-! ### `ℤᵘ ⊕ ℕ` with `ℕ` discrete -/

namespace ZD

/-- The witness `ℤᵘ ⊕ ℕ`, with `ℕ` discrete. -/
abbrev Sp : Type := RightOrderIntegers ⊕ ℕ

/-- The homeomorphism group of `ℤᵘ ⊕ ℕ` is uncountable. -/
theorem not_countableHomeo : ¬CountableHomeomorphismGroup Sp := by
  intro _
  have : CountableHomeomorphismGroup ℕ := (sum_countableHomeo_reflects (X := RightOrderIntegers)).2
  have : Finite ℕ := discrete_countableHomeo_finite
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℕ) this

/-- `ℤᵘ ⊕ ℕ` fails the homeomorphism fixed-point property. -/
theorem not_hfpp : ¬HomeomorphismFixedPointProperty Sp := by
  refine sum_not_hfpp_of_both RightOrderIntegers.not_hfpp fun _ ↦ ?_
  have : Subsingleton ℕ := discrete_hfpp_subsingleton
  exact zero_ne_one (Subsingleton.elim (0 : ℕ) 1)

/-- `ℤᵘ ⊕ ℕ` is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace Sp :=
  not_metrizableSpace_sum_left rightOrderIntegers_not_t2Space

/-- `ℤᵘ ⊕ ℕ` is not strongly locally homogeneous. -/
theorem not_slh : ¬StronglyLocallyHomogeneousSpace Sp :=
  not_slh_sum_left rightOrderIntegers_not_slh

end ZD

/-! ### `ℤᵘ ⊕ ℤᵘ` -/

namespace ZZ

/-- The witness `ℤᵘ ⊕ ℤᵘ`. -/
abbrev Sp : Type := RightOrderIntegers ⊕ RightOrderIntegers

/-- `ℤᵘ ⊕ ℤᵘ` is homogeneous: translate within a copy, and swap the copies. -/
theorem homogeneous : HomogeneousSpace Sp := by
  have hZ : ∀ a b : RightOrderIntegers, ∃ h : RightOrderIntegers ≃ₜ RightOrderIntegers, h a = b :=
    HomogeneousSpace.out
  let s : Sp ≃ₜ Sp := Homeomorph.sumComm _ _
  refine ⟨fun x y ↦ ?_⟩
  rcases x with a | a <;> rcases y with b | b
  · obtain ⟨h, hh⟩ := hZ a b
    exact ⟨sumMapLeft h, by simp [hh]⟩
  · obtain ⟨h, hh⟩ := hZ a b
    exact ⟨(sumMapLeft h).trans s, by simp [s, hh]⟩
  · obtain ⟨h, hh⟩ := hZ a b
    exact ⟨(sumMapRight h).trans s, by simp [s, hh]⟩
  · obtain ⟨h, hh⟩ := hZ a b
    exact ⟨sumMapRight h, by simp [hh]⟩

/-- `ℤᵘ ⊕ ℤᵘ` is not connected. -/
theorem not_preconnected : ¬PreconnectedSpace Sp := not_preconnectedSpace_sum

/-- `ℤᵘ ⊕ ℤᵘ` is not strongly locally homogeneous. -/
theorem not_slh : ¬StronglyLocallyHomogeneousSpace Sp :=
  not_slh_sum_left rightOrderIntegers_not_slh

end ZZ

/-! ### `ℤᵘ ⊕ Fin 3` -/

namespace ZF

/-- The witness `ℤᵘ ⊕ Fin 3`, with `Fin 3` discrete. -/
abbrev Sp : Type := RightOrderIntegers ⊕ Fin 3

/-- Homeomorphisms of `ℤᵘ ⊕ Fin 3` preserve the summand `ℤᵘ`. -/
theorem hinv (h : Sp ≃ₜ Sp) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_connected_nontrivial_totallyDisconnected h

/-- The homeomorphism group of `ℤᵘ ⊕ Fin 3` is countable (it is `ℤ × S₃`). -/
theorem countableHomeo : CountableHomeomorphismGroup Sp :=
  have : FiniteHomeomorphismGroup (Fin 3) := finite_finiteHomeomorphismGroup
  have : CountableHomeomorphismGroup (Fin 3) := finiteHomeomorphismGroup_countableHomeomorphismGroup
  sum_countableHomeo_of_inv hinv

/-- The homeomorphism group of `ℤᵘ ⊕ Fin 3` is not abelian. -/
theorem not_abelian : ¬AbelianHomeomorphismGroup Sp := fun _ ↦
  ThreePointDiscrete.not_abelian (sum_abelian_reflects (X := RightOrderIntegers)).2

/-- The homeomorphism group of `ℤᵘ ⊕ Fin 3` is not torsion. -/
theorem not_torsion : ¬TorsionHomeomorphismGroup Sp := fun _ ↦
  RightOrderIntegers.not_torsion (sum_torsion_reflects (Y := Fin 3)).1

end ZF

/-! ### The cofinite topology on `ℕ` plus a point -/

namespace CU

/-- The witness `CofiniteTopology ℕ ⊕ Unit`. -/
abbrev Sp : Type := CofiniteTopology ℕ ⊕ Unit

/-- Homeomorphisms of `CofiniteTopology ℕ ⊕ Unit` preserve the cofinite summand. -/
theorem hinv (h : Sp ≃ₜ Sp) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_connected_nontrivial_totallyDisconnected h

/-- `CofiniteTopology ℕ ⊕ Unit` has the homeomorphism fixed-point property. -/
theorem hfpp : HomeomorphismFixedPointProperty Sp := sum_hfpp_of_right_of_inv hinv

/-- `CofiniteTopology ℕ ⊕ Unit` is strongly locally homogeneous. -/
theorem slh : StronglyLocallyHomogeneousSpace Sp :=
  sum_slh_iff.2 ⟨cofiniteNat_slh, inferInstance⟩

/-- `CofiniteTopology ℕ ⊕ Unit` is not `T₂`. -/
theorem not_t2 : ¬T2Space Sp := not_t2Space_sum_left CofiniteTopology.not_t2Space

/-- `CofiniteTopology ℕ ⊕ Unit` is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace Sp :=
  not_metrizableSpace_sum_left CofiniteTopology.not_t2Space

/-- `CofiniteTopology ℕ ⊕ Unit` is not homogeneous. -/
theorem not_homogeneous : ¬HomogeneousSpace Sp := sum_not_homogeneous_of_inv hinv

/-- `CofiniteTopology ℕ ⊕ Unit` is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace Sp :=
  countable_not_discrete_not_cdh fun _ ↦ not_t2 inferInstance

end CU

/-! ### The Sierpiński space plus a point -/

namespace PU

/-- The witness `Prop ⊕ Unit` (Sierpiński space plus an isolated point). -/
abbrev Sp : Type := Prop ⊕ Unit

instance : PreconnectedSpace Prop := prop_preconnectedSpace

/-- `Prop ⊕ Unit` is rigid. -/
theorem rigid : RigidSpace Sp :=
  have : RigidSpace Prop := sierpinski_rigid
  have : RigidSpace Unit := subsingleton_rigid
  sum_rigid_of_inv fun h ↦ sum_preserves_inl_of_connected_nontrivial_totallyDisconnected h

/-- `Prop ⊕ Unit` has an abelian homeomorphism group. -/
theorem abelian : AbelianHomeomorphismGroup Sp :=
  have := rigid
  rigid_abelianHomeomorphismGroup

/-- `Prop ⊕ Unit` has the homeomorphism fixed-point property. -/
theorem hfpp : HomeomorphismFixedPointProperty Sp :=
  have := rigid
  rigid_nonempty_hfpp

/-- `Prop ⊕ Unit` is not connected. -/
theorem not_preconnected : ¬PreconnectedSpace Sp := not_preconnectedSpace_sum

/-- `Prop ⊕ Unit` is not `T₁`. -/
theorem not_t1 : ¬T1Space Sp := not_t1Space_sum_left prop_not_t1Space

/-- `Prop ⊕ Unit` is not `T₂`. -/
theorem not_t2 : ¬T2Space Sp := fun _ ↦ not_t1 inferInstance

end PU

/-! ### The upper topology on `ω₁` alone and plus `ℤᵘ` -/

namespace W

/-- The upper topology on `ω₁` has a finite homeomorphism group. -/
theorem finiteHomeo : FiniteHomeomorphismGroup UpperOmegaOne :=
  have := upperOmegaOne_rigid
  rigid_finiteHomeomorphismGroup

/-- The upper topology on `ω₁` has a countable homeomorphism group. -/
theorem countableHomeo : CountableHomeomorphismGroup UpperOmegaOne :=
  have := finiteHomeo
  finiteHomeomorphismGroup_countableHomeomorphismGroup

/-- The upper topology on `ω₁` has an abelian homeomorphism group. -/
theorem abelian : AbelianHomeomorphismGroup UpperOmegaOne :=
  have := upperOmegaOne_rigid
  rigid_abelianHomeomorphismGroup

/-- The homeomorphism group of the upper topology on `ω₁` is compact-open topological. -/
theorem compactOpen : CompactOpenHomeoGroup UpperOmegaOne :=
  have := upperOmegaOne_rigid
  rigid_compactOpenHomeoGroup

instance : Nontrivial UpperOmegaOne := inferInstanceAs (Nontrivial OmegaOne)

/-- The upper topology on `ω₁` is not homogeneous. -/
theorem not_homogeneous : ¬HomogeneousSpace UpperOmegaOne :=
  have := upperOmegaOne_rigid
  not_homogeneous_of_rigid

/-- The upper topology on `ω₁` is not `T₂`. -/
theorem not_t2 : ¬T2Space UpperOmegaOne := fun _ ↦
  withUpper_not_t1Space (α := OmegaOne) inferInstance

/-- The witness `UpperOmegaOne ⊕ ℤᵘ`. -/
abbrev WZ : Type := UpperOmegaOne ⊕ RightOrderIntegers

instance : PreconnectedSpace UpperOmegaOne := withUpper_preconnectedSpace

/-- Homeomorphisms of `UpperOmegaOne ⊕ ℤᵘ` preserve the summands. -/
theorem hinv (h : WZ ≃ₜ WZ) : h '' range Sum.inl = range Sum.inl := by
  refine sum_preserves_inl_of_connected_not_homeomorph ⟨fun e ↦ ?_⟩ h
  have : CompactSpace UpperOmegaOne := upperOmegaOne_compactSpace
  exact RightOrderIntegers.not_compact e.compactSpace

/-- `UpperOmegaOne ⊕ ℤᵘ` is countable dense homogeneous (vacuously: it is not separable). -/
theorem wz_cdh : CountableDenseHomogeneousSpace WZ :=
  cdh_of_not_separableSpace (not_separableSpace_sum_left upperOmegaOne_not_separableSpace)

/-- The homeomorphism group of `UpperOmegaOne ⊕ ℤᵘ` is not compact-open topological. -/
theorem wz_not_compactOpen : ¬CompactOpenHomeoGroup WZ :=
  not_compactOpenHomeoGroup_sum_right RightOrderIntegers.not_compactOpenHomeoGroup

/-- `UpperOmegaOne ⊕ ℤᵘ` is not homogeneous. -/
theorem wz_not_homogeneous : ¬HomogeneousSpace WZ := sum_not_homogeneous_of_inv hinv

end W

/-! ### `Fin 3` times the Sierpiński space -/

namespace FP

/-- The witness `Fin 3 × Prop`. -/
abbrev Sp : Type := Fin 3 × Prop

/-- The homeomorphism group of `Fin 3 × Prop` is not abelian. -/
theorem not_abelian : ¬AbelianHomeomorphismGroup Sp := fun _ ↦
  ThreePointDiscrete.not_abelian (prod_abelian_reflects (X := Fin 3) (Y := Prop)).1

/-- The homeomorphism group of `Fin 3 × Prop` is compact-open topological (it is finite). -/
theorem compactOpen : CompactOpenHomeoGroup Sp := finite_t0_compactOpenHomeoGroup

/-- `Fin 3 × Prop` fails the homeomorphism fixed-point property: rotate the first factor. -/
theorem not_hfpp : ¬HomeomorphismFixedPointProperty Sp := by
  intro h
  obtain ⟨⟨i, p⟩, hx⟩ := h.out (prodMapLeft (discreteHomeomorph (finRotate 3)))
  have : finRotate 3 i = i := congrArg Prod.fst hx
  revert this
  fin_cases i <;> decide

/-- `Fin 3 × Prop` is not `T₁`. -/
theorem not_t1 : ¬T1Space Sp := fun _ ↦
  prop_not_t1Space (isEmbedding_prodMkRight (Y := Prop) (0 : Fin 3)).t1Space

end FP

/-! ### The rigid open dendrite plus two points -/

namespace DB

/-- The witness `OpenRigidDendrite ⊕ Bool`. -/
abbrev Sp : Type := OpenRigidDendrite ⊕ Bool

instance : PreconnectedSpace OpenRigidDendrite :=
  OpenRigidDendrite.connectedSpace.toPreconnectedSpace

instance : Nontrivial OpenRigidDendrite := OpenRigidDendrite.nontrivial

instance : RigidSpace OpenRigidDendrite := OpenRigidDendrite.rigidSpace

/-- Homeomorphisms of `OpenRigidDendrite ⊕ Bool` preserve the dendrite. -/
theorem hinv (h : Sp ≃ₜ Sp) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_connected_nontrivial_totallyDisconnected h

/-- `OpenRigidDendrite ⊕ Bool` has a finite homeomorphism group. -/
theorem finiteHomeo : FiniteHomeomorphismGroup Sp :=
  have : FiniteHomeomorphismGroup OpenRigidDendrite := rigid_finiteHomeomorphismGroup
  have : FiniteHomeomorphismGroup Bool := finite_finiteHomeomorphismGroup
  sum_finiteHomeo_of_inv hinv

/-- `OpenRigidDendrite ⊕ Bool` has a torsion homeomorphism group. -/
theorem torsion : TorsionHomeomorphismGroup Sp :=
  have := finiteHomeo
  finiteHomeomorphismGroup_torsionHomeomorphismGroup

/-- `OpenRigidDendrite ⊕ Bool` has the homeomorphism fixed-point property. -/
theorem hfpp : HomeomorphismFixedPointProperty Sp :=
  have : HomeomorphismFixedPointProperty OpenRigidDendrite := rigid_nonempty_hfpp
  sum_hfpp_of_left_of_inv hinv

/-- `OpenRigidDendrite ⊕ Bool` is not rigid: swap the two isolated points. -/
theorem not_rigid : ¬RigidSpace Sp := by
  intro h
  have := congrArg (fun k : Sp ≃ₜ Sp ↦ k (Sum.inr true))
    (h.out (sumMapRight (discreteHomeomorph (Equiv.swap true false))))
  simp [discreteHomeomorph] at this

/-- `OpenRigidDendrite ⊕ Bool` is not compact. -/
theorem not_compact : ¬CompactSpace Sp := fun _ ↦
  OpenRigidDendrite.not_compactSpace
    (IsClosedEmbedding.inl (X := OpenRigidDendrite) (Y := Bool)).compactSpace

end DB

end TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses
