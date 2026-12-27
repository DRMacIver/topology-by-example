/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofPowers
import all TopologyByExample.Theorems.CoverGames
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Relative compactness and ultrafilters

An ultrafilter containing a relatively compact piece must
have some limit in the ambient space. The criterion yields
preservation of σ-relative compactness by products,
continuous images and proper preimages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A subset of the space covered by finitely many members of
each open cover of the ambient space. -/
@[expose] def RelativePiece (s : Set X) : Prop :=
  ∀ U : Set (Set X), Legal .point U → ∃ V ⊆ U, V.Finite ∧ s ⊆ ⋃₀ V

namespace RelativePiece

variable {s : Set X} {t : Set Y}

/-- A relatively compact piece has a limit in the ambient space
for each ultrafilter containing it. -/
theorem exists_limit (hs : RelativePiece s) (u : Ultrafilter X) (hu : s ∈ u) :
    ∃ x, (u : Filter X) ≤ 𝓝 x := by
  classical
  by_contra! hn
  let U := {V : Set X | IsOpen V ∧ V ∉ u}
  have H (x : X) : ∃ V ∈ U, x ∈ V := by
    by_contra! h
    refine hn x (tendsto_id'.mp ((nhds_basis_opens x).tendsto_right_iff.mpr ?_))
    intro V hv
    by_contra hh
    exact h V ⟨hv.2, hh⟩ hv.1
  obtain ⟨x, _⟩ := Filter.nonempty_of_mem (show s ∈ (u : Filter X) from hu)
  obtain ⟨V, hv, _⟩ := H x
  have hl : Legal .point U := by
    refine ⟨⟨_, hv⟩, fun _ hw ↦ hw.1, fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨y, rfl⟩
    obtain ⟨W, hw, hy⟩ := H y
    exact ⟨W, hw, singleton_subset_iff.mpr hy⟩
  obtain ⟨W, hw, hf, hc⟩ := hs U hl
  obtain ⟨w, hm, hmu⟩ := (Ultrafilter.finite_sUnion_mem_iff (f := u) hf).mp
    (mem_of_superset hu hc)
  exact (hw hm).2 hmu

/-- The ultrafilter criterion for compactness relative to a space. -/
theorem iff_ultrafilter : RelativePiece s ↔
    ∀ u : Ultrafilter X, s ∈ u → ∃ x, (u : Filter X) ≤ 𝓝 x := by
  refine ⟨exists_limit, fun h U hu ↦ ?_⟩
  by_contra! hn
  have hf (T : Finset (Set X)) (ht : (T : Set (Set X)) ⊆ insert s (compl '' U)) :
      (⋂₀ (T : Set (Set X))).Nonempty := by
    let V := compl '' (T : Set (Set X)) ∩ U
    have hv : V.Finite := (T.finite_toSet.image compl).subset inter_subset_left
    obtain ⟨x, hx, hnx⟩ := not_subset.mp (hn V inter_subset_right hv)
    refine ⟨x, mem_sInter.mpr fun W hw ↦ ?_⟩
    rcases ht hw with rfl | ⟨A, ha, rfl⟩
    · exact hx
    exact fun h ↦ hnx (mem_sUnion.mpr ⟨A, ⟨⟨Aᶜ, hw, compl_compl _⟩, ha⟩, h⟩)
  obtain ⟨u, hu'⟩ := Ultrafilter.exists_ultrafilter_of_finite_inter_nonempty _ hf
  obtain ⟨x, hx⟩ := h u (hu' (mem_insert _ _))
  obtain ⟨V, hv, hV⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
  exact compl_notMem (hx ((hu.2.1 V hv).mem_nhds (hV rfl)))
    (hu' (mem_insert_of_mem _ (mem_image_of_mem compl hv)))

/-- Relative compactness passes to continuous images. -/
theorem image (hs : RelativePiece s) {f : X → Y} (hf : Continuous f) :
    RelativePiece (f '' s) := by
  refine iff_ultrafilter.mpr fun u hu ↦ ?_
  obtain ⟨x, hx⟩ := hs.exists_limit _ (Ultrafilter.ofComapInfPrincipal_mem hu)
  refine ⟨f x, ?_⟩
  have he := Ultrafilter.ofComapInfPrincipal_eq_of_map hu
  exact he ▸ (hf.tendsto x).mono_left hx

/-- Relative compactness pulls back along proper maps. -/
theorem preimage (ht : RelativePiece t) {f : X → Y} (hf : IsProperMap f) :
    RelativePiece (f ⁻¹' t) := by
  refine iff_ultrafilter.mpr fun u hu ↦ ?_
  obtain ⟨y, hy⟩ := ht.exists_limit (u.map f) hu
  obtain ⟨x, -, hx⟩ := (isProperMap_iff_ultrafilter.mp hf).2 (𝒰 := u) (y := y) hy
  exact ⟨x, hx⟩

/-- A product of two relatively compact pieces is relatively compact. -/
theorem prod (hs : RelativePiece s) (ht : RelativePiece t) : RelativePiece (s ×ˢ t) := by
  refine iff_ultrafilter.mpr fun u hu ↦ ?_
  have hs' : Prod.fst ⁻¹' s ∈ (u : Filter (X × Y)) := mem_of_superset hu fun _ h ↦ h.1
  have ht' : Prod.snd ⁻¹' t ∈ (u : Filter (X × Y)) := mem_of_superset hu fun _ h ↦ h.2
  obtain ⟨x, hx⟩ := hs.exists_limit (u.map Prod.fst) hs'
  obtain ⟨y, hy⟩ := ht.exists_limit (u.map Prod.snd) ht'
  exact ⟨(x, y), tendsto_id'.mp
    ((show Tendsto Prod.fst (u : Filter (X × Y)) (𝓝 x) from hx).prodMk_nhds
      (show Tendsto Prod.snd (u : Filter (X × Y)) (𝓝 y) from hy))⟩

end RelativePiece

namespace SigmaRelative

/-- Continuous surjections preserve σ-relative compactness. -/
theorem image [SigmaRelative X] {f : X → Y} (hf : Continuous f) (hs : Surjective f) :
    SigmaRelative Y := by
  obtain ⟨s, he, hc⟩ := SigmaRelative.out (X := X)
  refine ⟨fun n ↦ f '' s n, ?_, fun n ↦ RelativePiece.image (hc n) hf⟩
  rw [← image_iUnion, he, image_univ, hs.range_eq]

/-- Proper preimages preserve σ-relative compactness. -/
theorem preimage [SigmaRelative Y] {f : X → Y} (hf : IsProperMap f) :
    SigmaRelative X := by
  obtain ⟨s, he, hc⟩ := SigmaRelative.out (X := Y)
  refine ⟨fun n ↦ f ⁻¹' s n, ?_, fun n ↦ RelativePiece.preimage (hc n) hf⟩
  rw [← preimage_iUnion, he, preimage_univ]

/-- Binary products preserve σ-relative compactness. -/
theorem prod [SigmaRelative X] [SigmaRelative Y] : SigmaRelative (X × Y) := by
  obtain ⟨s, he, hc⟩ := SigmaRelative.out (X := X)
  obtain ⟨t, he', hc'⟩ := SigmaRelative.out (X := Y)
  refine ⟨fun n ↦ s (Nat.unpair n).1 ×ˢ t (Nat.unpair n).2, ?_,
    fun _ ↦ RelativePiece.prod (hc _) (hc' _)⟩
  refine eq_univ_of_forall fun z ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm ▸ mem_univ z.1)
  obtain ⟨j, hj⟩ := mem_iUnion.mp (he'.symm ▸ mem_univ z.2)
  exact mem_iUnion.mpr ⟨Nat.pair i j, by simpa using (show z ∈ s i ×ˢ t j from ⟨hi, hj⟩)⟩

end SigmaRelative

end TopologyByExample.CoverGames
