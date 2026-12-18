/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer001
public import TopologyByExample.Theorems.CompactOpenPermutations
public import TopologyByExample.Theorems.CompactParacompactTransfers
public import TopologyByExample.Theorems.Consolidated.GeneralLayer002
public import TopologyByExample.Theorems.Consolidated.Sweep30Part03
public import TopologyByExample.Theorems.ScatteredOpenOrbits
public import TopologyByExample.Theorems.TinyBundle058
import TopologyByExample.Spaces.RationalErdosDimension

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedDEF`

Consolidated from 20 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp5591.lean
section _Consolidated_001

/-!
# Open orbits in scattered spaces

Every open orbit in a scattered space contains a point isolated in that orbit. Openness
makes it isolated in the ambient space, and transitivity carries isolation to every point
of the orbit. The product of the discrete naturals with their one-point compactification
is scattered and contains a nondiscrete copy of the second factor.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5591

/-- The product of the discrete naturals and their one-point compactification has an orbit
which is not open. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchDiscreteNaturalsTimesOpcDiscreteNaturalsHasOpenOrbits := by
  intro h
  let _ : OpenOrbitsSpace (ℕ × OnePoint ℕ) := h
  let _ : ScatteredSpace (OnePoint ℕ) := scatteredSpace_onePoint_iff.2 inferInstance
  let _ : ScatteredSpace (ℕ × OnePoint ℕ) :=
    scatteredSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩
  have hd := discrete_of_scattered_open_orbits (X := ℕ × OnePoint ℕ)
  apply not_discreteTopology_onePoint_of_not_compactSpace (X := ℕ) _
    (discreteTopology_prod_iff.mp hd).2
  intro hc
  exact Set.infinite_univ (isCompact_univ.finite_of_discrete (X := ℕ))

end TopologyByExample.OpenProblems.Solutions.TbeOp5591

end
end _Consolidated_001

-- Source: TbeOp5592.lean
section _Consolidated_002

/-!
# Resolution of TBE-OP-5592

The two-point double of the complete Erdős dispersion space has the fixed-point property:
it is covered by two continuous copies of the complete Erdős dispersion space meeting at
the common dispersion point, so `CompleteErdosInfinity.fixed_of_branches` applies directly.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

/-- Resolution of `TBE-OP-5592`: the dispersion-point double has the fixed-point property. -/
theorem tbe_op_5592 :
    FrontierMined.PartialMatchDispersionPointDoubleHasFixedPointProperty :=
  DispersionDouble.fixedPointProperty

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_002

-- Source: TbeOp5598.lean
section _Consolidated_003

/-!
# Homeomorphisms in the either-or topology

All points of the either-or space are isolated except the distinguished point of its open
extension. A neighbourhood of that point contains the entire open extension and can omit at
most the two points of the other summand. Thus in every compact-open test the compact source
is finite or the open target is cofinite.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5598

/-- The either-or space has a topological compact-open homeomorphism group. -/
theorem proved : FrontierMined.PartialMatchEitherOrHasCompactOpenHomeoGroup := by
  let A := WithDiscreteTopology ℝ
  let p : OpenExtension A ⊕ Bool := Sum.inl OpenExtension.point
  have iso : ∀ x ≠ p, IsOpen ({x} : Set (OpenExtension A ⊕ Bool)) := by
    rintro (a|b) hne
    · cases a with
      | point => exact (hne rfl).elim
      | coe a =>
        have hopen : IsOpen ({(a : OpenExtension A)} : Set (OpenExtension A)) := by
          simpa using OpenExtension.isOpen_image_some (X := A) (isOpen_discrete ({a} : Set A))
        simpa only [image_singleton] using (isOpenMap_inl (Y := Bool) _ hopen)
    · simpa using (isOpenMap_inr (X := OpenExtension A) _ (isOpen_discrete ({b} : Set Bool)))
  apply CompactOpenPermutations.of_scattered
  intro K U hK hU sub
  by_cases hp : p ∈ U
  · right
    have heq : Sum.inl ⁻¹' U = (univ : Set (OpenExtension A)) :=
      OpenExtension.eq_univ_of_isOpen_of_point_mem (hU.preimage continuous_inl) hp
    refine (finite_range (Sum.inr (α := OpenExtension A) (β := Bool))).subset ?_
    rintro (a|b) h
    · exact (h (show a ∈ Sum.inl ⁻¹' U by rw [heq]; exact mem_univ _)).elim
    · exact mem_range_self b
  · exact Or.inl (CompactOpenPermutations.finite_of_isolated hK
      (fun x hx ↦ iso x (fun he ↦ hp (he ▸ sub hx))))

end TopologyByExample.OpenProblems.Solutions.TbeOp5598

end
end _Consolidated_003

-- Source: TbeOp5604.lean
section _Consolidated_004

/-!
# TBE-OP-5604: the Erdős norm-graph extension is countable-dimensional

We prove `FrontierMined.PartialMatchErdosNormExtensionHasCountableDimensional`. The space is the
norm graph of dyadic complete Erdős space with one extra point adjoined. Removing the extra point
leaves a copy of dyadic complete Erdős space, which has small inductive dimension at most `1`, so
it is the union of two zero-dimensional subspaces; adjoining one point to a separable metric space
of this kind again gives a union of two zero-dimensional subspaces. Hence the space has covering
dimension at most `1`, and a second-countable regular space of covering dimension at most `1` is
countable-dimensional. A short argument from the library's dimension theory; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5604

open TopologyByExample TopologyByExample.OpenProblems Set Topology TopologicalSpace
open ErdosNormExtension

/-- TBE-OP-5604 holds: the Erdős norm-graph extension is countable-dimensional. -/
theorem proved : FrontierMined.PartialMatchErdosNormExtensionHasCountableDimensional := by
  unfold FrontierMined.PartialMatchErdosNormExtensionHasCountableDimensional
  have hemb : IsEmbedding ofErdos := by
    exact isEmbedding_embed.codRestrict carrier (fun x ↦ Or.inl ⟨x, rfl⟩)
  have hE : HasSmallInductiveDimensionLE CompleteErdosSpace 1 :=
    CompleteErdosSpace.isometry_inclusion.isEmbedding.isInducing.hasSmallInductiveDimensionLT
      ErdosSpace.smallInductiveDimensionLE_one
  let Y := {z : ErdosNormExtension // z ≠ point}
  have hmem : ∀ z : Y, z.val ∈ range ofErdos := fun z ↦
    (eq_point_or_mem_range z.val).resolve_left z.property
  let g : Y → range ofErdos := fun z ↦ ⟨z.val, hmem z⟩
  have hg : IsInducing g :=
    (IsInducing.of_comp_iff IsInducing.subtypeVal).mp
      (IsInducing.subtypeVal (t := {z | z ≠ point}))
  have hY : HasSmallInductiveDimensionLE Y 1 :=
    (hemb.toHomeomorph.symm.isInducing.comp hg).hasSmallInductiveDimensionLE hE
  let _ := metrizableSpaceMetric ErdosNormExtension
  obtain ⟨T₁, T₂, hcov, h1, h2⟩ :=
    PolishSpaces.exists_two_zeroDimensional_cover_insert_point point
      (PolishSpaces.exists_two_zeroDimensional_cover_of_ind_le_one (X := Y))
  have := PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional T₁ T₂ hcov
  exact PolishSpaces.dimAtMostOne_secondCountable_regular_countableDimensional

end TopologyByExample.OpenProblems.Solutions.TbeOp5604

end
end _Consolidated_004

-- Source: TbeOp5605.lean
section _Consolidated_005

/-!
# TBE-OP-5605: the Erdős norm-graph extension is not homogeneous

By `ErdosNormExtension.zero_mem_of_isClopen`, every clopen neighbourhood of `point` contains
`ErdosNormExtension.ofErdos 0`, so `point` cannot be separated from `ofErdos 0` by a clopen set.
By contrast, any point `z ∉ {point, ofErdos 0}` is the unique point in its fibre of the continuous
map `ErdosNormExtension.coordinates : ErdosNormExtension → (ℕ → dyadicValues)` into a
zero-dimensional Hausdorff space, and therefore can be separated from every other point by a clopen
set. Since this property is preserved by homeomorphisms, no autohomeomorphism maps `point` to any
point outside `{point, ofErdos 0}`. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5605

open TopologyByExample TopologyByExample.OpenProblems Set Topology
open scoped lp
open ErdosNormExtension

/-- Any point `z` of `ErdosNormExtension` outside `{point, ofErdos 0}` can be separated from any
other point `w ≠ z` by a clopen set. -/
theorem exists_isClopen_sep {z w : ErdosNormExtension}
    (hzp : z ≠ point) (hz0 : z ≠ ofErdos 0) (hzw : z ≠ w) :
    ∃ U : Set ErdosNormExtension, IsClopen U ∧ z ∈ U ∧ w ∉ U := by
  have hcoord_ne : coordinates z ≠ coordinates w := by
    intro hEq
    rcases eq_point_or_mem_range z with rfl | ⟨x, rfl⟩
    · exact hzp rfl
    rcases eq_point_or_mem_range w with rfl | ⟨y, rfl⟩
    · apply hz0
      congr 1
      apply Subtype.ext
      apply lp.ext
      funext n
      exact congrArg Subtype.val (congrFun hEq n)
    · exact hzw (congrArg ofErdos (original_eq_of_coordinates_eq hEq))
  have hd : dyadicValues.Countable := (Set.countable_range _).insert 0
  let _ : ZeroDimensionalSpace dyadicValues := hd.zeroDimensionalSpace
  obtain ⟨V, hVcl, hzV, hwV⟩ :=
    exists_isClopen_mem_of_isOpen (isOpen_ne (x := coordinates w)) hcoord_ne
  exact ⟨coordinates ⁻¹' V, hVcl.preimage continuous_coordinates, hzV, fun hw ↦ hwV hw rfl⟩

/-- Every autohomeomorphism of `ErdosNormExtension` sends `point` into `{point, ofErdos 0}`. -/
theorem image_point_mem_pair (h : ErdosNormExtension ≃ₜ ErdosNormExtension) :
    h point = point ∨ h point = ofErdos 0 := by
  by_contra hnot
  push Not at hnot
  have hne : h point ≠ h (ofErdos 0) := h.injective.ne (ofErdos_ne_point 0).symm
  obtain ⟨U, hUcl, hpU, h0U⟩ := exists_isClopen_sep hnot.1 hnot.2 hne
  exact h0U (zero_mem_of_isClopen (hUcl.preimage h.continuous) hpU)

/-- TBE-OP-5605: `ErdosNormExtension` is not homogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchErdosNormExtensionHasHomogeneous := by
  intro hhom
  let e0 : CompleteErdosSpace :=
    ⟨lp.single 2 (0 : ℕ) (1 : ℝ), fun n ↦ by
      by_cases hn : n = 0
      · subst hn; right; exact ⟨0, by simp⟩
      · left; simp [lp.single_apply, hn]⟩
  let z0 : ErdosNormExtension := ofErdos e0
  obtain ⟨h, hh⟩ := hhom.out point z0
  rcases image_point_mem_pair h with hp | h0
  · exact ofErdos_ne_point e0 (hh.symm.trans hp)
  · have heq := congrArg (fun z : ErdosNormExtension ↦ z.val.1 0) (hh.symm.trans h0)
    change (lp.single 2 (0 : ℕ) (1 : ℝ) : ℓ²(ℕ, ℝ)) 0 = (0 : ℓ²(ℕ, ℝ)) 0 at heq
    simp only [lp.single_apply, Pi.single_eq_same, ZeroMemClass.coe_zero, PreLp.zero_apply,
        one_ne_zero] at heq

end TopologyByExample.OpenProblems.Solutions.TbeOp5605

end
end _Consolidated_005

-- Source: TbeOp5606.lean
section _Consolidated_006

/-!
# TBE-OP-5606: the Erdős norm-graph extension is not rigid

Swapping coordinates `0` and `1` of `(ℕ → ℝ) × ℝ` via `(f, r) ↦ (f ∘ Equiv.swap 0 1, r)` is an
involutive autohomeomorphism of `(ℕ → ℝ) × ℝ` that fixes `(0, 1)`, preserves dyadic coordinates, and
preserves the `ℓ²`-norm. It therefore restricts to a nontrivial autohomeomorphism of
`ErdosNormExtension` (moving the graph point above `lp.single 2 0 1` to `lp.single 2 1 1`), showing
that the space is not rigid. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5606

open TopologyByExample TopologyByExample.OpenProblems Set
open scoped lp

private def swapAmbientFun (p : (ℕ → ℝ) × ℝ) : (ℕ → ℝ) × ℝ :=
  (fun n ↦ p.1 (Equiv.swap (0 : ℕ) 1 n), p.2)

private theorem continuous_swapAmbientFun : Continuous swapAmbientFun :=
  (continuous_pi fun _ ↦ (continuous_apply _).comp continuous_fst).prodMk continuous_snd

private theorem swapAmbientFun_invol (p : (ℕ → ℝ) × ℝ) :
    swapAmbientFun (swapAmbientFun p) = p := by
  ext n
  · simp only [swapAmbientFun, Equiv.swap_apply_self, Prod.mk.eta]
  · rfl

private noncomputable def swapL2 (x : ℓ²(ℕ, ℝ)) : ℓ²(ℕ, ℝ) :=
  ⟨fun n ↦ x (Equiv.swap (0 : ℕ) 1 n), by
    have hx := lp.memℓp x
    rw [memℓp_gen_iff (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal)] at hx
    change Memℓp (fun n ↦ x (Equiv.swap (0 : ℕ) 1 n)) 2
    rw [memℓp_gen_iff (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal)]
    exact (Equiv.swap (0 : ℕ) 1).summable_iff.2 hx⟩

private theorem norm_swapL2 (x : ℓ²(ℕ, ℝ)) : ‖swapL2 x‖ = ‖x‖ := by
  rw [lp.norm_eq_tsum_rpow (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal),
    lp.norm_eq_tsum_rpow (by norm_num : (0 : ℝ) < (2 : ENNReal).toReal)]
  congr 1
  exact (Equiv.swap (0 : ℕ) 1).tsum_eq (fun n ↦ ‖x n‖ ^ (2 : ENNReal).toReal)

private noncomputable def swapCompleteErdos (x : CompleteErdosSpace) : CompleteErdosSpace :=
  ⟨swapL2 x.val, fun n ↦ x.property (Equiv.swap (0 : ℕ) 1 n)⟩

private theorem swapAmbientFun_mem_carrier {p : (ℕ → ℝ) × ℝ}
    (hp : p ∈ ErdosNormExtension.carrier) : swapAmbientFun p ∈ ErdosNormExtension.carrier := by
  rcases hp with ⟨x, rfl⟩ | rfl
  · left
    refine ⟨swapCompleteErdos x, ?_⟩
    apply Prod.ext
    · rfl
    · exact norm_swapL2 x.val
  · right
    apply Prod.ext
    · rfl
    · rfl

private noncomputable def swapHomeo : ErdosNormExtension ≃ₜ ErdosNormExtension where
  toEquiv :=
    { toFun := fun z ↦ ⟨swapAmbientFun z.val, swapAmbientFun_mem_carrier z.property⟩
      invFun := fun z ↦ ⟨swapAmbientFun z.val, swapAmbientFun_mem_carrier z.property⟩
      left_inv := fun z ↦ Subtype.ext (swapAmbientFun_invol z.val)
      right_inv := fun z ↦ Subtype.ext (swapAmbientFun_invol z.val) }
  continuous_toFun := (continuous_swapAmbientFun.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_swapAmbientFun.comp continuous_subtypeVal).subtype_mk _

/-- TBE-OP-5606: `ErdosNormExtension` is not rigid. -/
theorem disproved : ¬ FrontierMined.PartialMatchErdosNormExtensionHasRigid := by
  intro hrig
  let e0 : CompleteErdosSpace :=
    ⟨lp.single 2 (0 : ℕ) (1 : ℝ), fun n ↦ by
      by_cases hn : n = 0
      · subst hn
        right
        refine ⟨0, ?_⟩
        simp only [one_div, pow_zero, lp.single_apply, Pi.single_eq_same]
      · left
        simp [lp.single_apply, hn]⟩
  let z0 : ErdosNormExtension := ErdosNormExtension.ofErdos e0
  have heq := congrArg (fun h : ErdosNormExtension ≃ₜ ErdosNormExtension ↦ (h z0).val.1 0)
    (hrig.out swapHomeo)
  change (swapAmbientFun (ErdosNormExtension.ofErdos e0).val).1 0 =
    (ErdosNormExtension.ofErdos e0).val.1 0 at heq
  change (lp.single 2 (0 : ℕ) (1 : ℝ) : ℓ²(ℕ, ℝ)) 1 =
    (lp.single 2 (0 : ℕ) (1 : ℝ) : ℓ²(ℕ, ℝ)) 0 at heq
  have h0 : (lp.single 2 (0 : ℕ) (1 : ℝ) : ℓ²(ℕ, ℝ)) 0 = 1 := by simp only [lp.single_apply,
      Pi.single_eq_same]
  have h1 : (lp.single 2 (0 : ℕ) (1 : ℝ) : ℓ²(ℕ, ℝ)) 1 = 0 := by simp only [lp.single_apply, ne_eq,
      one_ne_zero, not_false_eq_true, Pi.single_eq_of_ne]
  rw [h0, h1] at heq
  norm_num at heq

end TopologyByExample.OpenProblems.Solutions.TbeOp5606

end
end _Consolidated_006

-- Source: TbeOp5611.lean
section _Consolidated_007

/-!
# TBE-OP-5611: the complement of the fourteen-set example is not homogeneous

The complement in `ℝ` of the subset giving fourteen closure–complement sets contains the point
`3` as an isolated point (the open intervals `(2, 3)` and `(3, 4)` are removed), while every point
above `8` lies in a whole interval of the complement and so is not isolated. A homeomorphism
carries isolated points to isolated points, so no homeomorphism maps `3` to `10`. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5611

open TopologyByExample TopologyByExample.OpenProblems Set Filter Topology
open ClosureComplementSubsets ReciprocalSubsets

private theorem reciprocal_le_one (n : ℕ) : reciprocal n ≤ 1 := by
  unfold reciprocal
  rw [div_le_one (by positivity)]
  linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

private theorem not_mem_original_of_gt {x : ℝ} (hx : 8 < x) : x ∉ original := by
  rintro ((((⟨n, rfl⟩ | h) | ⟨_, h⟩) | ((h | h) | h)))
  · linarith [reciprocal_le_one n]
  · rw [mem_singleton_iff] at h; linarith
  · exact absurd h.2 (by linarith)
  · exact absurd h.2 (by linarith)
  · exact absurd h.2 (by linarith)
  · exact absurd h.2 (by linarith)

private theorem three_not_mem : (3 : ℝ) ∉ original := by
  rintro ((((⟨n, hn⟩ | h) | ⟨_, h⟩) | ((h | h) | h)))
  · linarith [reciprocal_le_one n]
  · rw [mem_singleton_iff] at h; norm_num at h
  · exact absurd h.1 (by norm_num)
  · exact absurd h.2 (by norm_num)
  · exact absurd h.1 (by norm_num)
  · exact absurd h.1 (by norm_num)

private def three : ComplementSpace := ⟨3, three_not_mem⟩

private def ten : ComplementSpace := ⟨10, not_mem_original_of_gt (by norm_num)⟩

private theorem isOpen_three : IsOpen ({three} : Set ComplementSpace) := by
  have heq : ({three} : Set ComplementSpace) = Subtype.val ⁻¹' Ioo 2 4 := by
    ext ⟨x, hx⟩
    simp only [mem_singleton_iff, mem_preimage, mem_Ioo, three, Subtype.mk.injEq]
    constructor
    · rintro rfl; norm_num
    · rintro ⟨h2, h4⟩
      by_contra hne
      rcases lt_or_gt_of_ne hne with h | h
      · exact hx (Or.inr (Or.inl (Or.inl ⟨h2, h⟩)))
      · exact hx (Or.inr (Or.inl (Or.inr ⟨h, h4⟩)))
  rw [heq]
  exact isOpen_Ioo.preimage continuous_subtypeVal

private theorem not_isOpen_ten : ¬IsOpen ({ten} : Set ComplementSpace) := by
  intro hopen
  let u : ℕ → ComplementSpace := fun n ↦
    ⟨10 + 1 / ((n : ℝ) + 1), not_mem_original_of_gt
      (by have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
          linarith)⟩
  have hu : Tendsto u atTop (𝓝 ten) := by
    rw [tendsto_subtype_rng]
    have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_add 10
    simpa [u, ten] using this
  obtain ⟨n, hn⟩ := (hu.eventually (hopen.mem_nhds rfl)).exists
  have h := congrArg Subtype.val (mem_singleton_iff.1 hn)
  simp only [u, ten] at h
  have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  linarith

/-- TBE-OP-5611: the complement of the fourteen-set example is not homogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchFourteenSetComplementHasHomogeneous := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out three ten
  apply not_isOpen_ten
  have := h.isOpenMap _ isOpen_three
  rwa [image_singleton, hh] at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5611

end
end _Consolidated_007

-- Source: TbeOp5608.lean
section _Consolidated_008

/-!
# TBE-OP-5608: the Fort space of cardinality `2^𝔠` has uncountably many autohomeomorphisms

We prove `¬ FrontierMined.PartialMatchFortTwoToCHasCountableHomeomorphismGroup`. The Fort space
of cardinality `2^𝔠` is the one-point compactification of the discrete space on `Set ℝ`. Every
permutation of a discrete space is a homeomorphism, and it extends to a homeomorphism of the
one-point compactification fixing the point at infinity. Since `Set ℝ` is uncountable, there are
uncountably many such homeomorphisms. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5608

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms

private instance : Uncountable (WithDiscreteTopology (Set ℝ)) :=
  have : Uncountable (Set ℝ) := Set.singleton_injective.uncountable
  (WithTopology.equiv (Set ℝ) ⊥).symm.injective.uncountable

/-- TBE-OP-5608 fails: the Fort space of cardinality `2^𝔠` does not have a countable
homeomorphism group, since every permutation of its isolated points is a homeomorphism. -/
theorem disproved : ¬FrontierMined.PartialMatchFortTwoToCHasCountableHomeomorphismGroup :=
  not_countable_of_perm
    (fun σ ↦ (HomeoGroups.discreteHomeomorph σ).onePointCongr) OnePoint.some
    OnePoint.coe_injective (fun _ _ ↦ rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp5608

end
end _Consolidated_008

-- Source: TbeOp5609.lean
section _Consolidated_009

/-!
# TBE-OP-5609: the fortissimo space glued to Sierpiński space has a non-abelian homeomorphism group

We prove `¬ FrontierMined.PartialMatchFortissimoSierpinskiHasAbelianHomeomorphismGroup`. Every
permutation of the countable ordinals, acting on the isolated points `pt a` and fixing `p` and `q`,
is a homeomorphism of the space, because the open sets are described by membership of `p` and `q`
and by countability of a set of indices. Two transpositions of countable ordinals sharing one point
do not commute. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5609

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms Order

/-- TBE-OP-5609 fails: the fortissimo space glued to Sierpiński space does not have an abelian
homeomorphism group. -/
theorem disproved : ¬FrontierMined.PartialMatchFortissimoSierpinskiHasAbelianHomeomorphismGroup :=
  not_abelian_of_perm FortissimoSierpinski.lift TopologyByExample.FortissimoSierpinski.pt
    TopologyByExample.FortissimoSierpinski.pt_injective (fun _ _ ↦ rfl)
    (a := (⊥ : OmegaOne)) (b := succ ⊥) (c := succ (succ ⊥))
    (lt_succ _).ne (lt_succ _).ne ((lt_succ _).trans (lt_succ _)).ne

end TopologyByExample.OpenProblems.Solutions.TbeOp5609

end
end _Consolidated_009

-- Source: TbeOp5610.lean
section _Consolidated_010

/-!
# TBE-OP-5610: the fortissimo space glued to Sierpiński space has finitely many orbits

We prove `FrontierMined.PartialMatchFortissimoSierpinskiHasFinitelyManyOrbits`. Every permutation
of the countable ordinals, acting on the isolated points `pt a` and fixing `p` and `q`, is a
homeomorphism, so all the points `pt a` lie in one orbit of the homeomorphism group. Hence there
are at most three orbits: those of `p`, of `q` and of the points `pt a`. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5610

open TopologyByExample TopologyByExample.OpenProblems PointPermutationHomeomorphisms
open TopologyByExample.FortissimoSierpinski

/-- TBE-OP-5610 holds: the fortissimo space glued to Sierpiński space has finitely many orbits
under its homeomorphism group. -/
theorem proved : FrontierMined.PartialMatchFortissimoSierpinskiHasFinitelyManyOrbits := by
  classical
  refine ⟨Finite.of_surjective
    (fun i : Fin 3 ↦ Quotient.mk (homeoOrbitSetoid TopologyByExample.FortissimoSierpinski)
      (![p, q, pt ⊥] i)) ?_⟩
  rintro ⟨x⟩
  rcases x with a | _ | _
  · refine ⟨2, Quotient.sound ⟨FortissimoSierpinski.lift (Equiv.swap ⊥ a), ?_⟩⟩
    simp only [Nat.succ_eq_add_one, Nat.reduceAdd, Fin.isValue, Matrix.cons_val,
        FortissimoSierpinski.lift_pt, Equiv.swap_apply_left]
  · exact ⟨0, rfl⟩
  · exact ⟨1, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5610

end
end _Consolidated_010

-- Source: TbeOp5597.lean
section _Consolidated_011

/-!
# TBE-OP-5597: the either–or space has a non-abelian homeomorphism group

The either–or space is represented here as `OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool`.
Every permutation of the discrete reals is a homeomorphism, and extends (fixing the new point) to
a homeomorphism of the open extension, since the open sets there are the open sets of the
discrete reals and the whole space; together with any permutation of `Bool` this gives a
homeomorphism of the sum.
The homeomorphisms induced by `x ↦ x + 1` and `x ↦ -x` do not commute (at `0` one composite
gives `-1` and the other `1`). A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5597

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms


/-- TBE-OP-5597 fails: the homeomorphism group of the either–or space is not abelian. -/
theorem disproved : ¬ FrontierMined.PartialMatchEitherOrHasAbelianHomeomorphismGroup := by
  intro h
  have := congrArg (fun g ↦ g (Sum.inl (OpenExtension.some ((WithTopology.equiv ℝ ⊥).symm 0))))
    (h.out (eitherOrHomeomorph (discreteRealEquiv (Equiv.addRight 1)) (Equiv.refl Bool))
      (eitherOrHomeomorph (discreteRealEquiv (Equiv.neg ℝ)) (Equiv.refl Bool)))
  simp only [Homeomorph.trans_apply, eitherOrHomeomorph_inl_some, Sum.inl.injEq,
    OpenExtension.some_inj, discreteRealEquiv_symm_apply, EmbeddingLike.apply_eq_iff_eq] at this
  norm_num at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5597

end
end _Consolidated_011

-- Source: TbeOp5599.lean
section _Consolidated_012

/-!
# TBE-OP-5599: the either–or space has uncountably many homeomorphisms

The either–or space is represented here as `OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool`.
Every permutation of the discrete reals is a homeomorphism, and extends (fixing the new point) to
a homeomorphism of the open extension, since the open sets there are the open sets of the
discrete reals and the whole space; together with any permutation of `Bool` this gives a
homeomorphism of the sum.
The translations `x ↦ x + r` therefore give an injective family of homeomorphisms indexed by
`ℝ`, so the homeomorphism group is uncountable. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5599

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms


/-- The homeomorphism induced by translating the reals by `r`. -/
private noncomputable def tr (r : ℝ) :
    OpenExtension DiscreteReal ⊕ Bool ≃ₜ OpenExtension DiscreteReal ⊕ Bool :=
  eitherOrHomeomorph (discreteRealEquiv (Equiv.addRight r)) (Equiv.refl Bool)

private theorem tr_injective : Function.Injective tr := by
  intro r s hrs
  have h := congrArg (fun g ↦ g (Sum.inl (OpenExtension.some ((WithTopology.equiv ℝ ⊥).symm 0))))
    hrs
  simpa only [tr, eitherOrHomeomorph_inl_some, discreteRealEquiv_symm_apply, Equiv.coe_addRight,
      zero_add, Sum.inl.injEq, OpenExtension.some_inj, EmbeddingLike.apply_eq_iff_eq] using h

/-- TBE-OP-5599 fails: the either–or space has uncountably many autohomeomorphisms. -/
theorem disproved : ¬ FrontierMined.PartialMatchEitherOrHasCountableHomeomorphismGroup := by
  intro h
  have := h.out
  exact not_countable (α := ℝ) tr_injective.countable

end TopologyByExample.OpenProblems.Solutions.TbeOp5599

end
end _Consolidated_012

-- Source: TbeOp5601.lean
section _Consolidated_013

/-!
# TBE-OP-5601: the either–or space has finitely many homeomorphism orbits

The either–or space is represented here as `OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool`.
Every permutation of the discrete reals is a homeomorphism, and extends (fixing the new point) to
a homeomorphism of the open extension, since the open sets there are the open sets of the
discrete reals and the whole space; together with any permutation of `Bool` this gives a
homeomorphism of the sum.
Transpositions of the reals and of `Bool` then show that every point lies in the orbit of the new
point, of one fixed real, or of one fixed point of `Bool`, so there are at most three orbits. A
short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5601

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.SmallSpaceHomeomorphisms
open Set


/-- TBE-OP-5601 holds: the either–or space has finitely many homeomorphism orbits. -/
theorem proved : FrontierMined.PartialMatchEitherOrHasFinitelyManyOrbits := by
  classical
  let w₀ : DiscreteReal := (WithTopology.equiv ℝ ⊥).symm 0
  refine finitelyManyOrbitsSpace_of_reps
    (![Sum.inl OpenExtension.point, Sum.inl (OpenExtension.some w₀), Sum.inr false] :
      Fin 3 → OpenExtension DiscreteReal ⊕ Bool) ?_
  rintro (z | b)
  · induction z with
    | point => exact ⟨0, Homeomorph.refl _, rfl⟩
    | coe w =>
      refine ⟨1, eitherOrHomeomorph (Equiv.swap w₀ w) (Equiv.refl Bool), ?_⟩
      simp only [Fin.isValue, Matrix.cons_val_one, Matrix.cons_val_zero,
          eitherOrHomeomorph_inl_some, Equiv.swap_apply_left]
  · refine ⟨2, eitherOrHomeomorph (Equiv.refl _) (Equiv.swap false b), ?_⟩
    simp only [Fin.isValue, Matrix.cons_val, eitherOrHomeomorph_inr, Equiv.swap_apply_left]

end TopologyByExample.OpenProblems.Solutions.TbeOp5601

end
end _Consolidated_013

-- Source: TbeOp5594.lean
section _Consolidated_014

/-!
# TBE-OP-5594: the double arrow space has an uncountable homeomorphism group

We prove `¬ FrontierMined.PartialMatchDoubleArrowHasCountableHomeomorphismGroup`. For each
`s > 0` the map `t ↦ t ^ s` is an order automorphism of `[0, 1]` fixing `0` and `1`; applying it
to the first coordinate, `(t, b) ↦ (t ^ s, b)`, is an order automorphism of the double arrow, hence
a homeomorphism of its order topology. These homeomorphisms are pairwise distinct (they send the
point `(1/2, 1)` to `((1/2) ^ s, 1)`), so there are uncountably many. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5594

open Set TopologyByExample TopologyByExample.OpenProblems Prod.Lex
open TopologyByExample.OpenProblems.Solutions.StickHomeomorphisms

/-- The order automorphism `t ↦ t ^ s` of `[0, 1]`, for `s > 0`. -/
def iccPow (s : ℝ) (hs : 0 < s) : unitInterval ≃o unitInterval where
  toFun t := ⟨t.val ^ s, Real.rpow_nonneg t.property.1 s,
    Real.rpow_le_one t.property.1 t.property.2 hs.le⟩
  invFun t := ⟨t.val ^ s⁻¹, Real.rpow_nonneg t.property.1 _,
    Real.rpow_le_one t.property.1 t.property.2 (inv_pos.2 hs).le⟩
  left_inv t := Subtype.ext (Real.rpow_rpow_inv t.property.1 hs.ne')
  right_inv t := Subtype.ext (Real.rpow_inv_rpow t.property.1 hs.ne')
  map_rel_iff' {t u} := Real.rpow_le_rpow_iff t.property.1 u.property.1 hs

/-- Apply an order automorphism of `[0, 1]` to the first coordinate of `[0, 1] ×ₗ {0, 1}`. -/
def lexMap (e : unitInterval ≃o unitInterval) : unitInterval ×ₗ Bool ≃o unitInterval ×ₗ Bool where
  toFun x := toLex (e (ofLex x).1, (ofLex x).2)
  invFun x := toLex (e.symm (ofLex x).1, (ofLex x).2)
  left_inv x := by simp only [ofLex_toLex, OrderIso.symm_apply_apply, Prod.mk.eta, toLex_ofLex]
  right_inv x := by simp only [ofLex_toLex, OrderIso.apply_symm_apply, Prod.mk.eta, toLex_ofLex]
  map_rel_iff' {x y} := by simp only [Equiv.coe_fn_mk, le_iff, ofLex_toLex, OrderIso.lt_iff_lt,
      EmbeddingLike.apply_eq_iff_eq]

/-- An order automorphism of `[0, 1]` fixes `0`. -/
theorem orderIso_zero (e : unitInterval ≃o unitInterval) : e 0 = 0 := e.map_bot

/-- An order automorphism of `[0, 1]` fixes `1`. -/
theorem orderIso_one (e : unitInterval ≃o unitInterval) : e 1 = 1 := e.map_top

/-- The order automorphism of the double arrow induced by one of `[0, 1]`. -/
def arrowMap (e : unitInterval ≃o unitInterval) : DoubleArrow ≃o DoubleArrow where
  toFun p := ⟨lexMap e p.val, by
    have h0 : lexMap e DoubleArrow.leftEnd = DoubleArrow.leftEnd := by
      simp only [lexMap, RelIso.coe_fn_mk, Equiv.coe_fn_mk, ofLex_toLex, orderIso_zero]
    have h1 : lexMap e DoubleArrow.rightEnd = DoubleArrow.rightEnd := by
      simp only [lexMap, RelIso.coe_fn_mk, Equiv.coe_fn_mk, ofLex_toLex, orderIso_one]
    exact ⟨h0.symm.trans_le ((lexMap e).monotone p.property.1),
      ((lexMap e).monotone p.property.2).trans_eq h1⟩⟩
  invFun p := ⟨(lexMap e).symm p.val, by
    have h0 : (lexMap e).symm DoubleArrow.leftEnd = DoubleArrow.leftEnd := by
      rw [OrderIso.symm_apply_eq]; simp only [lexMap, RelIso.coe_fn_mk, Equiv.coe_fn_mk,
          ofLex_toLex, orderIso_zero]
    have h1 : (lexMap e).symm DoubleArrow.rightEnd = DoubleArrow.rightEnd := by
      rw [OrderIso.symm_apply_eq]; simp only [lexMap, RelIso.coe_fn_mk, Equiv.coe_fn_mk,
          ofLex_toLex, orderIso_one]
    exact ⟨h0.symm.trans_le ((lexMap e).symm.monotone p.property.1),
      ((lexMap e).symm.monotone p.property.2).trans_eq h1⟩⟩
  left_inv p := Subtype.ext ((lexMap e).symm_apply_apply p.val)
  right_inv p := Subtype.ext ((lexMap e).apply_symm_apply p.val)
  map_rel_iff' {p q} := (lexMap e).le_iff_le

/-- TBE-OP-5594 fails: the double arrow space has uncountably many autohomeomorphisms. -/
theorem disproved : ¬FrontierMined.PartialMatchDoubleArrowHasCountableHomeomorphismGroup := by
  refine not_countableHomeomorphismGroup_of_injective
    (fun c : ℝ ↦ (arrowMap (iccPow (Real.exp c) (Real.exp_pos c))).toHomeomorph)
    fun c d hcd ↦ Real.exp_injective ?_
  let x : DoubleArrow := DoubleArrow.upper ⟨1 / 2, by norm_num, by norm_num⟩
    (by change (1 / 2 : ℝ) < 1; norm_num)
  have h := congrArg (fun k : DoubleArrow ≃ₜ DoubleArrow ↦ (((ofLex (k x).val).1 : ℝ))) hcd
  change (1 / 2 : ℝ) ^ Real.exp c = (1 / 2 : ℝ) ^ Real.exp d at h
  exact (Real.rpow_right_inj (by norm_num) (by norm_num)).1 h

end TopologyByExample.OpenProblems.Solutions.TbeOp5594

end
end
end _Consolidated_014

-- Source: TbeOp5607.lean
section _Consolidated_015

/-!
# TBE-OP-5607: the figure-eight has a countable dispersion set

We prove `FrontierMined.PartialMatchFigureEightHasHasCountableDispersionSet`.
Take the function equal to `min t (1 - t)` at parameter `t` along each of the two loops (and
`0` at the wedge point); it is continuous and takes each value at most four times.
A continuous real function with countable fibres on a completely regular Hausdorff space makes
the preimage of the rationals a countable dispersion set: a connected set avoiding it is mapped
onto a connected set of irrationals, a single point, so it lies in one countable fibre and is a
point. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5607

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5607 holds: the figure-eight has a countable dispersion set. -/
theorem proved : FrontierMined.PartialMatchFigureEightHasHasCountableDispersionSet := by
  have := FigureEight.compactSpace
  exact Sweep29CDispersion.hasCountableDispersionSet_of_countable_fibers
    Sweep29CDispersion.continuous_bouquetHeight Sweep29CDispersion.bouquetHeight_fiber

end TopologyByExample.OpenProblems.Solutions.TbeOp5607

end
end _Consolidated_015

-- Source: TbeOp5593.lean
section _Consolidated_016

/-!
# TBE-OP-5593: the double arrow is bihomogeneous

We prove
`FrontierMined.PartialMatchDoubleArrowHasBihomogeneous`: any two points of the double
arrow space can be interchanged by a self-homeomorphism.

The double arrow is strongly 2-homogeneous (any ordered pair of distinct points can be carried to
any other by a self-homeomorphism; see `Sweep30HDoubleArrow.stronglyTwoHomogeneousSpace`).
Applying this to the pairs `(x, y)` and `(y, x)` interchanges two distinct points `x` and `y`; for
`x = y` the identity does. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5593

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5593 holds: the double arrow space is bihomogeneous. -/
theorem proved : FrontierMined.PartialMatchDoubleArrowHasBihomogeneous := by
  refine ⟨fun x y ↦ ?_⟩
  by_cases hxy : x = y
  · subst hxy
    exact ⟨Homeomorph.refl _, rfl, rfl⟩
  · exact (Sweep30HDoubleArrow.stronglyTwoHomogeneousSpace).out x y y x hxy (Ne.symm hxy)

end TopologyByExample.OpenProblems.Solutions.TbeOp5593

end
end _Consolidated_016

-- Source: TbeOp5595.lean
section _Consolidated_017

/-!
# TBE-OP-5595: the double arrow is strongly 2-homogeneous

We prove
`FrontierMined.PartialMatchDoubleArrowHasStrongly2Homogeneous`: any ordered pair of
distinct points of the double arrow space can be carried to any other ordered pair of distinct
points by a self-homeomorphism.

Cutting the double arrow at a jump `(c, 0) ⋖ (c, 1)` splits it into two clopen intervals, each
order-isomorphic (by an affine change of the first coordinate) and hence homeomorphic to the whole
space. Swapping the two halves moves any point of the upper arrow to the least point, and the
order-reversing homeomorphism `(x, i) ↦ (1 - x, 1 - i)` handles points of the lower arrow. Given
`p < q`, cutting at a jump between them and moving `p` to the least point of the left half and `q`
to the greatest point of the right half carries `(p, q)` to (least point, greatest point); the
reversal handles pairs in the opposite order. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5595

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5595 holds: the double arrow space is strongly 2-homogeneous. -/
theorem proved : FrontierMined.PartialMatchDoubleArrowHasStrongly2Homogeneous :=
  Sweep30HDoubleArrow.stronglyTwoHomogeneousSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp5595

end
end _Consolidated_017

-- Source: TbeOp5602.lean
section _Consolidated_018

/-!
# TBE-OP-5602: the Erdős norm-graph extension is not bihomogeneous

Every bihomogeneous space is homogeneous, and `ErdosNormExtension` is not homogeneous by
TBE-OP-5605 (`TbeOp5605.disproved`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5602

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5602: `ErdosNormExtension` is not bihomogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchErdosNormExtensionHasBihomogeneous := by
  intro hbi
  exact TbeOp5605.disproved ⟨fun x y ↦ let ⟨h, hxy, _⟩ := hbi.out x y; ⟨h, hxy⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5602

end
end _Consolidated_018

-- Source: TbeOp5603.lean
section _Consolidated_019

/-!
# TBE-OP-5603: the Erdős norm-graph extension is not countable dense homogeneous

`ErdosNormExtension` is second countable (hence separable), and neither `point` nor `ofErdos 0` is
isolated (if either singleton were open it would be clopen, contradicting
`ErdosNormExtension.zero_mem_of_isClopen`). Taking any countable dense set `D₀`, both
`D₁ = insert point D₀` and `D₂ = D₀ \ {point, ofErdos 0}` are countable dense subsets. By
`TbeOp5605.image_point_mem_pair`, every autohomeomorphism maps `point` into `{point, ofErdos 0}`,
so no autohomeomorphism can carry `D₁` onto `D₂`. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5603

open TopologyByExample TopologyByExample.OpenProblems Set TopologicalSpace
open ErdosNormExtension

private theorem not_isOpen_singleton_point :
    ¬IsOpen ({point} : Set ErdosNormExtension) := fun hopen ↦
  (ofErdos_ne_point 0) (zero_mem_of_isClopen ⟨isClosed_singleton, hopen⟩ rfl)

private theorem not_isOpen_singleton_zero :
    ¬IsOpen ({ofErdos 0} : Set ErdosNormExtension) := fun hopen ↦ by
  have hcl : IsClopen ({ofErdos 0}ᶜ : Set ErdosNormExtension) :=
    ⟨hopen.isClosed_compl, isClosed_singleton.isOpen_compl⟩
  exact zero_mem_of_isClopen hcl (ofErdos_ne_point 0).symm rfl

/-- TBE-OP-5603: `ErdosNormExtension` is not countable dense homogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchErdosNormExtensionHasCountableDenseHomogeneous := by
  intro hcdh
  obtain ⟨D₀, hD₀c, hD₀d⟩ := SeparableSpace.exists_countable_dense (α := ErdosNormExtension)
  let D₁ : Set ErdosNormExtension := insert point D₀
  let D₂ : Set ErdosNormExtension := D₀ \ {point, ofErdos 0}
  have hD₁c : D₁.Countable := hD₀c.insert point
  have hD₁d : Dense D₁ := hD₀d.mono (subset_insert point D₀)
  have hD₂c : D₂.Countable := hD₀c.mono sdiff_subset
  have hD₂d : Dense D₂ := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    have hU'o : IsOpen (U \ {point, ofErdos 0}) :=
      hUo.sdiff (isClosed_singleton.union isClosed_singleton)
    have hU'ne : (U \ {point, ofErdos 0}).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      have hUsub : U ⊆ {point, ofErdos 0} := sdiff_eq_empty.1 hemp
      obtain ⟨u, huU⟩ := hUne
      rcases hUsub huU with rfl | rfl
      · apply not_isOpen_singleton_point
        have heq : ({point} : Set ErdosNormExtension) = U \ {ofErdos 0} := by
          ext z
          simp only [mem_singleton_iff, mem_sdiff]
          refine ⟨fun hz ↦ ⟨hz ▸ huU, hz ▸ (ofErdos_ne_point 0).symm⟩, fun ⟨hzU, hzne⟩ ↦ ?_⟩
          exact (hUsub hzU).resolve_right hzne
        rw [heq]
        exact hUo.sdiff isClosed_singleton
      · apply not_isOpen_singleton_zero
        have heq : ({ofErdos 0} : Set ErdosNormExtension) = U \ {point} := by
          ext z
          simp only [mem_singleton_iff, mem_sdiff]
          refine ⟨fun hz ↦ ⟨hz ▸ huU, hz ▸ ofErdos_ne_point 0⟩, fun ⟨hzU, hzne⟩ ↦ ?_⟩
          exact (hUsub hzU).resolve_left hzne
        rw [heq]
        exact hUo.sdiff isClosed_singleton
    obtain ⟨y, hyU', hyD₀⟩ := hD₀d.inter_open_nonempty _ hU'o hU'ne
    exact ⟨y, hyU'.1, hyD₀, hyU'.2⟩
  obtain ⟨h, hh⟩ := hcdh.out D₁ D₂ hD₁c hD₁d hD₂c hD₂d
  have hmem : h point ∈ D₂ := hh ▸ ⟨point, mem_insert point D₀, rfl⟩
  rcases TbeOp5605.image_point_mem_pair h with hp | h0
  · exact hmem.2 (Or.inl hp)
  · exact hmem.2 (Or.inr h0)

end TopologyByExample.OpenProblems.Solutions.TbeOp5603

end
end _Consolidated_019

-- Source: TbeOp5600.lean
section _Consolidated_020

/-!
# TBE-OP-5600: the either–or space has infinitely many homeomorphisms

The either–or space, represented here as `OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool`, has
uncountably many autohomeomorphisms (TBE-OP-5599, `TbeOp5599.disproved`), so in particular
infinitely many. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5600

open TopologyByExample TopologyByExample.OpenProblems


/-- TBE-OP-5600 fails: the either–or space has infinitely many autohomeomorphisms. -/
theorem disproved : ¬ FrontierMined.PartialMatchEitherOrHasFiniteHomeomorphismGroup := by
  intro h
  have := h.out
  exact TbeOp5599.disproved ⟨inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5600

end
end _Consolidated_020
