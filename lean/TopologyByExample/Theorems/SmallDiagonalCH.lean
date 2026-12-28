/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTests
public import TopologyByExample.Theorems.SmallDiagonalReflection
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace

/-!
# Metrizability of compact spaces with a small diagonal

The reflection theorem gives metrizability in the presence of ℵ₁ separating
open sets. Under CH this suffices on every separable closed subspace.
To handle arbitrary universes, test the compact theorem on closures of
sequences of length ω₁. Any nonseparable space has a left-separated such
sequence, whose closure cannot be compact metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.SmallDiagonal

section Reflection

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]

private theorem metrizable_of_tests (h : SmallDiagonal Y)
    {B : Set (Set Y)} (hb : #B ≤ ℵ₁) (ho : ∀ U ∈ B, IsOpen U)
    (hs : ∀ x y : Y, x ≠ y → ∃ U ∈ B, x ∈ U ∧ y ∉ U) : MetrizableSpace Y := by
  obtain ⟨j⟩ : Nonempty (B ↪ OmegaOne) := (Cardinal.le_def _ _).mp
    (hb.trans_eq OrdinalCardinalities.omegaOne.symm)
  let O (a : OmegaOne) := ⋃ V : B, ⋃ _ : j V = a, V.val
  apply SmallDiagonalReflection.metrizable_of_fibres h continuous_id O
  · exact fun _ ↦ isOpen_iUnion fun V ↦ isOpen_iUnion fun _ ↦ ho _ V.property
  · intro x y hxy
    obtain ⟨U, hu, hx, hy⟩ := hs x y hxy
    refine ⟨j ⟨U, hu⟩, mem_iUnion₂.mpr ⟨⟨U, hu⟩, rfl, hx⟩, fun h ↦ ?_⟩
    obtain ⟨V, hv, hyV⟩ := mem_iUnion₂.mp h
    have he : V.val = U := congrArg Subtype.val (j.injective hv)
    exact hy (he ▸ hyV)
  intro x
  change MetrizableSpace ({x} : Set Y)
  infer_instance

private theorem metrizable_of_ch_small (hCH : continuum.{0} = ℵ₁)
    (h : SmallDiagonal Y) : MetrizableSpace Y := by
  refine SmallDiagonalReflection.metrizable_of_separable_closures h fun S hc ↦ ?_
  have := hc.to_subtype
  have : CompactSpace (closure S) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : SeparableSpace (closure S) :=
    (denseRange_inclusion_iff (subset_closure (s := S))).mpr Subset.rfl |>.separableSpace'
  obtain ⟨B, hb, hB⟩ := (CompactHausdorff.separable_regular_weightAtMostContinuum
    (X := closure S)).out
  refine metrizable_of_tests (of_injective continuous_subtypeVal Subtype.val_injective h)
    (hB.trans_eq hCH) (fun U hU ↦ hb.isOpen hU) fun x y hxy ↦ ?_
  obtain ⟨U, hu, hx, hy⟩ := hb.exists_subset_of_mem_open
    (show x ∈ ({y} : Set (closure S))ᶜ from hxy) isOpen_compl_singleton
  exact ⟨U, hu, hx, fun hh ↦ hy hh rfl⟩

end Reflection

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X]

/-- In a Hausdorff space the closure of the range of a map from a type
in the smallest universe is itself small. -/
theorem small_closure {ι : Type} (f : ι → X) : Small.{0} (closure (range f)) := by
  let g (x : closure (range f)) := {s : Set ι | x.val ∈ closure (f '' s)}
  apply small_of_injective (f := g)
  intro x y hxy
  apply Subtype.ext
  by_contra hn
  obtain ⟨A, B, ha, hb, hx, hy, hd⟩ := t2_separation hn
  have hm : f ⁻¹' A ∈ g x := by
    change x.val ∈ closure (f '' (f ⁻¹' A))
    rw [image_preimage_eq_inter_range]
    exact ha.inter_closure ⟨hx, x.property⟩
  rw [hxy] at hm
  obtain ⟨z, hz, t, ht, rfl⟩ := mem_closure_iff.mp hm B hb hy
  exact disjoint_left.mp hd ht hz

variable [CompactSpace X]

private theorem ch_of_small [Small.{0} X] (hCH : continuum.{0} = ℵ₁)
    (h : SmallDiagonal X) : MetrizableSpace X := by
  let e := (equivShrink.{0} X).symm
  let : TopologicalSpace (Shrink.{0} X) := TopologicalSpace.induced e inferInstance
  let p := e.toHomeomorphOfIsInducing ⟨rfl⟩
  have := p.symm.compactSpace
  have := p.isEmbedding.t2Space
  have := metrizable_of_ch_small hCH ((invariant p).mpr h)
  exact p.symm.isEmbedding.metrizableSpace

/-- Under CH every compact Hausdorff space with a small diagonal is metrizable. -/
theorem metrizable_of_ch (hCH : continuum.{0} = ℵ₁)
    (h : SmallDiagonal X) : MetrizableSpace X := by
  have : SeparableSpace X := by
    by_contra hn
    obtain ⟨f, hf⟩ := Szentmiklossy.exists_leftSeparated hn
    let K := closure (range f)
    let p (a : OmegaOne) : K := ⟨f a, subset_closure (mem_range_self a)⟩
    have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
    have : Small.{0} K := small_closure f
    have : MetrizableSpace K :=
      ch_of_small hCH (of_injective continuous_subtypeVal Subtype.val_injective h)
    obtain ⟨B, hb, _, hB⟩ := exists_countable_basis K
    choose V hv hp hs using fun a ↦ hB.exists_subset_of_mem_open
      (show p a ∈ Subtype.val ⁻¹' (closure (f '' Iio a))ᶜ from hf a)
      (isClosed_closure.isOpen_compl.preimage continuous_subtypeVal)
    have hne (a b) (hab : a < b) : V a ≠ V b := fun he ↦
      hs b (he ▸ hp a) (subset_closure ⟨a, hab, rfl⟩)
    have : Countable B := hb.to_subtype
    exact not_countable (Injective.countable (f := fun a ↦ (⟨V a, hv a⟩ : B)) fun a b he ↦
      le_antisymm (le_of_not_gt fun hg ↦ hne b a hg (congrArg Subtype.val he.symm))
        (le_of_not_gt fun hg ↦ hne a b hg (congrArg Subtype.val he)))
  cases isEmpty_or_nonempty X
  · infer_instance
  obtain ⟨f, hf⟩ := exists_dense_seq X
  have hc := small_closure f
  rw [hf.closure_range] at hc
  have := small_univ_iff.mp hc
  exact ch_of_small hCH h

/-- At cardinality ℵ₁, complements of singletons give enough separating tests in ZFC. -/
theorem metrizable_of_aleph_one (h : SmallDiagonal X) (hc : #X = ℵ₁) :
    MetrizableSpace X := by
  have : Small.{0} X := small_of_lift_mk_le_lift (c := ℵ₁) (by simpa using hc.le)
  let e := (equivShrink.{0} X).symm
  let : TopologicalSpace (Shrink.{0} X) := TopologicalSpace.induced e inferInstance
  let p := e.toHomeomorphOfIsInducing ⟨rfl⟩
  have := p.symm.compactSpace
  have := p.isEmbedding.t2Space
  have hcard : #(Shrink.{0} X) ≤ ℵ₁ := by
    rw [← Cardinal.lift_le.{u}, Cardinal.lift_mk_shrink' X, hc]
    simp
  let B (x : Shrink.{0} X) := ({x} : Set (Shrink.{0} X))ᶜ
  have hm : MetrizableSpace (Shrink.{0} X) := by
    refine metrizable_of_tests ((invariant p).mpr h) (B := range B) (mk_range_le.trans hcard) ?_ ?_
    · rintro _ ⟨x, rfl⟩
      exact isOpen_compl_singleton
    exact fun x y hxy ↦ ⟨B y, mem_range_self _, hxy, fun hh ↦ hh rfl⟩
  exact p.symm.isEmbedding.metrizableSpace

end TopologyByExample.SmallDiagonal
