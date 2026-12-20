/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Replacement
public import TopologyByExample.Slices.Dispersion.Wedges
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DimensionPairs
import all TopologyByExample.Slices.Dispersion.BridgeAlpha
import all TopologyByExample.Slices.Dispersion.BridgeBases
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Tactic.TypeStar

/-!
# Bases, dimension and α₁ after replacing one point

A section and the prescribed fibre cover the space. Their bases give a basis
indexed by pairs, and their zero-dimensional decompositions combine to give
a countable decomposition. For α₁ use a section passing through the limit,
so the two traces can be treated separately.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Pilot.Replacement

variable {B : Type*} {F : B → Type*} [TopologicalSpace B] [∀ b, TopologicalSpace (F b)]

omit [TopologicalSpace B] [∀ b, TopologicalSpace (F b)] in
/-- A section and the prescribed fibre cover the replacement. -/
theorem section_cover (o : B) (outside : ∀ b, b ≠ o → Subsingleton (F b))
    (s : ∀ b, F b) (x : Replacement F) :
    x ∈ range (select s) ∪ range (mk o) := by
  obtain ⟨b, x⟩ := x
  rcases eq_or_ne b o with rfl | hn
  · exact Or.inr ⟨x, rfl⟩
  · exact Or.inl ⟨b, congrArg (mk b) ((outside b hn).elim (s b) x)⟩

variable [T1Space B] [∀ b, Nonempty (F b)]

/-- The weight bound holds precisely when it holds on the base and the fibre. -/
theorem weight_iff (o : B) (outside : ∀ b, b ≠ o → Subsingleton (F b)) :
    WeightAtMostContinuum (Replacement F) ↔ WeightAtMostContinuum B ∧
      WeightAtMostContinuum (F o) := by
  let s (b : B) : F b := Classical.ofNonempty
  constructor
  · exact fun _ ↦ ⟨PilotBridge.weight_subspace (embedding_select s),
      PilotBridge.weight_subspace (embedding_mk o)⟩
  rintro ⟨hb, hf⟩
  obtain ⟨P, hp, hcp⟩ := hb.out
  obtain ⟨D, hd, hcd⟩ := hf.out
  let W (p : P × D) : Set (Replacement F) :=
    base ⁻¹' p.1.val ∩ (mk o '' p.2.val ∪ base ⁻¹' {o}ᶜ)
  refine ⟨⟨range W, ?_, ?_⟩⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨⟨u, v⟩, rfl⟩
      exact ((hp.isOpen u.property).preimage continuous_base).inter
        (extend_open (hd.isOpen v.property))
    rintro ⟨b, x⟩ U hx hu
    obtain ⟨T, ht, hxt, htu⟩ := collar hu hx
    obtain ⟨u, hpu, hxu, hut⟩ := hp.exists_subset_of_mem_open hxt ht
    rcases eq_or_ne b o with rfl | hn
    · obtain ⟨v, hdv, hxv, hvu⟩ := hd.exists_subset_of_mem_open
        (show x ∈ mk b ⁻¹' U from hx) (hu.preimage (continuous_mk b))
      let p : P × D := (⟨u, hpu⟩, ⟨v, hdv⟩)
      refine ⟨W p, mem_range_self p, ⟨hxu, Or.inl (mem_image_of_mem _ hxv)⟩, ?_⟩
      rintro z ⟨hz, ⟨y, hy, rfl⟩ | hz'⟩
      · exact hvu hy
      · exact htu z (hut hz) hz'
    · obtain ⟨v, hdv, -⟩ := hd.exists_subset_of_mem_open (mem_univ (s o)) isOpen_univ
      let p : P × D := (⟨u, hpu⟩, ⟨v, hdv⟩)
      refine ⟨W p, mem_range_self p, ⟨hxu, Or.inr hn⟩, ?_⟩
      rintro ⟨a, y⟩ hz
      rcases eq_or_ne a b with rfl | h
      · exact congrArg (mk a) ((outside a hn).elim x y) ▸ hx
      · exact htu _ (hut hz.1) h
  · refine mk_range_le.trans ?_
    rw [mk_prod, ← mul_eq_self aleph0_lt_continuum.le]
    exact mul_le_mul' (by simpa only [lift_continuum] using Cardinal.lift_le.mpr hcp)
      (by simpa only [lift_continuum] using Cardinal.lift_le.mpr hcd)

/-- The section and the fibre contribute two countable decompositions. -/
theorem countableDimensional_iff (o : B) (outside : ∀ b, b ≠ o → Subsingleton (F b)) :
    CountableDimensionalSpace (Replacement F) ↔ CountableDimensionalSpace B ∧
      CountableDimensionalSpace (F o) := by
  let s (b : B) : F b := Classical.ofNonempty
  have hs := embedding_select s
  have hi := embedding_mk (F := F) o
  constructor
  · exact fun _ ↦ ⟨PolishSpaces.countableDimensionalSpace_of_isEmbedding hs,
      PolishSpaces.countableDimensionalSpace_of_isEmbedding hi⟩
  rintro ⟨hb, hf⟩
  let A : ℕ → Set (Replacement F)
    | 0 => range (select s)
    | _ + 1 => range (mk o)
  refine CountableDimensionalSpace.of_cover A (fun x _ ↦ mem_iUnion.mpr ?_) ?_
  · rcases section_cover o outside s x with h | h
    · exact ⟨0, h⟩
    · exact ⟨1, h⟩
  rintro (_ | n)
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff hs.toHomeomorph).mp hb
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff hi.toHomeomorph).mp hf

private theorem trace {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {i : X → Y}
    (hi : IsEmbedding i) (h : AlphaOne X) {y : Y} (hy : y ∈ range i ∨ (range i)ᶜ ∈ 𝓝 y)
    (s : ℕ → Set Y) (hc : ∀ n, (s n).Countable)
    (hs : ∀ n, ∀ U ∈ 𝓝 y, (s n \ U).Finite) :
    ∃ A, (∀ U ∈ 𝓝 y, (A \ U).Finite) ∧ ∀ n, ((s n ∩ range i) \ A).Finite := by
  rcases hy with ⟨x, rfl⟩ | hn
  · have ht (n : ℕ) (U : Set X) (hu : U ∈ 𝓝 x) : (i ⁻¹' s n \ U).Finite := by
      rw [hi.isInducing.nhds_eq_comap] at hu
      obtain ⟨V, hv, hvu⟩ := Filter.mem_comap.mp hu
      exact ((hs n V hv).preimage hi.injective.injOn).subset fun _ hz ↦
        ⟨hz.1, fun h ↦ hz.2 (hvu h)⟩
    obtain ⟨A, ha, hn⟩ := PilotBridge.alpha_finite h x (fun n ↦ i ⁻¹' s n)
      (fun n ↦ (hc n).preimage hi.injective) ht
    refine ⟨i '' A, fun U hu ↦ ?_, fun n ↦ ?_⟩
    · refine ((ha _ (hi.continuous.continuousAt.preimage_mem_nhds hu)).image i).subset ?_
      rintro _ ⟨⟨z, hz, rfl⟩, hne⟩
      exact ⟨z, ⟨hz, hne⟩, rfl⟩
    · refine ((hn n).image i).subset ?_
      rintro _ ⟨⟨hz, ⟨z, rfl⟩⟩, hne⟩
      exact ⟨z, ⟨hz, fun h ↦ hne (mem_image_of_mem _ h)⟩, rfl⟩
  refine ⟨∅, by simp, fun n ↦ ?_⟩
  exact (hs n _ hn).subset fun _ hz ↦ ⟨hz.1.1, fun h ↦ h hz.1.2⟩

/-- A single replacement has α₁ precisely when the base and the fibre have α₁.
Choose a section passing through the limit before taking traces. -/
theorem alpha_iff (o : B) (outside : ∀ b, b ≠ o → Subsingleton (F b)) :
    AlphaOne (Replacement F) ↔ AlphaOne B ∧ AlphaOne (F o) := by
  classical
  let r (b : B) : F b := Classical.ofNonempty
  constructor
  · intro h
    have := alphaOne_iff.mp h
    exact ⟨alphaOne_iff.mpr (Alpha.of_embedding (embedding_select r)),
      alphaOne_iff.mpr (Alpha.of_embedding (embedding_mk o))⟩
  rintro ⟨hb, hf⟩ ⟨b, z⟩ s hs
  let x := mk b z
  let f := Function.update r b z
  have hx : x ∈ range (select f) := ⟨b, by simp [select, f, x]⟩
  have ho : x ∈ range (mk o) ∨ (range (mk o))ᶜ ∈ 𝓝 x := by
    rw [range_mk]
    exact or_iff_not_imp_left.mpr fun hn ↦
      (isClosed_singleton.preimage continuous_base).isOpen_compl.mem_nhds hn
  obtain ⟨A, ha, ha'⟩ := trace (embedding_select f) hb (Or.inl hx) s
    (fun n ↦ (hs n).1) (fun n ↦ (hs n).2.2)
  obtain ⟨D, hd, hd'⟩ := trace (embedding_mk o) hf ho s
    (fun n ↦ (hs n).1) (fun n ↦ (hs n).2.2)
  let C := (⋃ n, s n) ∩ (A ∪ D)
  have hfin (n : ℕ) : (s n \ C).Finite := by
    refine ((ha' n).union (hd' n)).subset ?_
    rintro w ⟨hw, hw'⟩
    have hn : w ∉ A ∪ D := fun h ↦ hw' ⟨mem_iUnion.mpr ⟨n, hw⟩, h⟩
    rcases section_cover o outside f w with h | h
    · exact Or.inl ⟨⟨hw, h⟩, fun e ↦ hn (Or.inl e)⟩
    · exact Or.inr ⟨⟨hw, h⟩, fun e ↦ hn (Or.inr e)⟩
  refine ⟨C, inter_subset_left, (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_left,
    ((hs 0).2.1.sdiff (hfin 0)).mono ?_, fun U hu ↦ ?_, hfin⟩
  · exact fun _ hz ↦ by_contra fun h ↦ hz.2 ⟨hz.1, h⟩
  · refine ((ha U hu).union (hd U hu)).subset ?_
    rintro w ⟨⟨_, h | h⟩, hn⟩
    · exact Or.inl ⟨h, hn⟩
    · exact Or.inr ⟨h, hn⟩

end TopologyByExample.Pilot.Replacement
