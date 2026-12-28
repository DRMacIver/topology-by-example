/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Resolved.BlumbergColumns
import TopologyByExample.OpenProblems.Resolved.IrreducibleCover
import TopologyByExample.Spaces.CantorSet
import TopologyByExample.Theorems.PolishSpacesZeroDimChar
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.BoxNormality.Irrationals
import TopologyByExample.Theorems.SparseTwin004
import Mathlib.Topology.Instances.Irrational

/-!
# Blumberg's property for the two cubes

Weiss asks about uncountable powers of the interval and the two-point
space in Questions A1 and A2 of Open Problems in Topology (1990), p. 79.
These questions are equivalent, already for each fixed infinite exponent.

An irreducible surjection from Cantor space onto the interval gives one
direction. We use Gleason's minimal closed subspace lemma and the core
of an open set as in Deklan Webster's IrreducibleCover. In the other
direction we pass from Cantor columns to Baire columns, which embed
densely in the interval. Grouping coordinates into countable columns
does not change the exponent.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal
open TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Resolved.Blumberg

private theorem toCantor (ι : Type) :
    Property (ι → unitInterval) → Property (ι → ℕ → Bool) := by
  obtain ⟨f, hf, hs⟩ := CantorSet.exists_continuous_surjective_of_compactSpace unitInterval
  obtain ⟨K, hk, hkf, hm⟩ := exists_compact_surjective_zorn_subset hf hs
  let p := K.domRestrict f
  have hp : Continuous p := hf.comp continuous_subtypeVal
  have hsurj : Function.Surjective p := fun y ↦ by
    obtain ⟨x, hx, rfl⟩ := hkf.ge (mem_univ y)
    exact ⟨⟨x, hx⟩, rfl⟩
  have hi (F : Set K) (hc : IsClosed F) (h : p '' F = Set.univ) : F = Set.univ := by
    by_contra hne
    exact hm F hne hc h
  have hc : Covers p := fun U ho hn ↦
    ⟨ScheepersDenseGame.core p U, ScheepersDenseGame.isOpen_core hp ho,
      ScheepersDenseGame.core_nonempty hi ho hn, fun _ hy ↦ ScheepersDenseGame.mem_of_mem_core hy⟩
  have : Nonempty K := hsurj.nonempty
  have : ZeroDimensionalSpace K := zeroDimensionalSpace_of_isInducing
    IsEmbedding.subtypeVal.isInducing
  have hn : ¬HasIsolatedPoint K := by
    rintro ⟨x, h⟩
    obtain ⟨W, ho, ⟨y, hy⟩, hw⟩ := hc _ h (singleton_nonempty x)
    have sub (z : unitInterval) (hz : z ∈ W) : z = p x := by
      obtain ⟨k, rfl⟩ := hsurj z
      exact congrArg p (show k = x from hw hz)
    have he : W = {p x} := Subset.antisymm (fun z hz ↦ sub z hz)
      (singleton_subset_iff.mpr ((sub y hy) ▸ hy))
    have : HasIsolatedPoint unitInterval := ⟨p x, he ▸ ho⟩
    exact not_subsingleton unitInterval connected_t1_hasIsolatedPoint_subsingleton
  obtain ⟨e⟩ := nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint hn
  exact fun h ↦ along (Homeomorph.piCongrRight fun _ ↦ e) (section_power ι hp hsurj hc h)

private theorem toInterval (ι : Type) :
    Property (ι → ℕ → ℕ) → Property (ι → unitInterval) := by
  obtain ⟨e⟩ := BoxNormality.irrationals
  let r := (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one).symm
  let s : Ioo (0 : ℝ) 1 → unitInterval := inclusion Ioo_subset_Icc_self
  have he : IsEmbedding s := IsEmbedding.inclusion _
  have hd : DenseRange s :=
    (denseRange_inclusion_iff Ioo_subset_Icc_self).mpr (by rw [closure_Ioo zero_ne_one])
  have hirr : DenseRange (Subtype.val : {x : ℝ // Irrational x} → ℝ) := by
    rw [DenseRange, Subtype.range_coe]
    exact dense_irrational
  let g := s ∘ r ∘ Subtype.val ∘ e.symm
  have hg : IsEmbedding g := he.comp (r.isEmbedding.comp
    (IsEmbedding.subtypeVal.comp e.symm.isEmbedding))
  have hgd : DenseRange g := hd.comp (r.surjective.denseRange.comp
    (hirr.comp e.symm.surjective.denseRange continuous_subtypeVal) r.continuous) he.continuous
  exact embed (IsEmbedding.piMap (fun _ : ι ↦ hg)) (DenseRange.piMap (fun _ : ι ↦ hgd))

/-- The two cubes have the Blumberg property at exactly the same infinite exponents. -/
public theorem cubes (ι : Type) [Infinite ι] :
    Property (ι → unitInterval) ↔ Property (ι → Bool) := by
  have hc : #(ι × ℕ) = #ι := by rw [mk_prod, lift_id, lift_id, mk_nat, mk_mul_aleph0_eq]
  obtain ⟨e⟩ := Cardinal.eq.mp hc
  let c : (ι → ℕ → Bool) ≃ₜ (ι → Bool) :=
    Homeomorph.piCurry.symm.trans (Homeomorph.piCongrLeft (Y := fun _ : ι ↦ Bool) e)
  exact ⟨fun h ↦ along c (toCantor ι h),
    fun h ↦ toInterval ι (toBaire ι (along c.symm h))⟩

/-- Weiss's Questions A1 and A2, TBE-OP-0260 and TBE-OP-0182. -/
public theorem op0260_iff_op0182 :
    Opit1SetTheoretic.WeissUnitIntervalUncountablePowerBlumberg ↔
      Opit1SetTheoretic.WeissCantorCubeUncountablePowerBlumberg := by
  constructor <;> intro h ι hi
  · have : Uncountable ι := ⟨hi⟩
    exact (cubes ι).mp (h ι hi)
  · have : Uncountable ι := ⟨hi⟩
    exact (cubes ι).mpr (h ι hi)

end TopologyByExample.OpenProblems.Resolved.Blumberg
