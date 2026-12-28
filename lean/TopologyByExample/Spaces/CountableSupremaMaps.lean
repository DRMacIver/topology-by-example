/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableSuprema
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# The endpoint passes the tests from compact Hausdorff spaces

Choose a bounded set of ordinals closed under taking strict upper bounds
of countable subsets and under the witnesses for finite intersections of
closed neighbourhoods. The strict upper bounds of this set form an open
set, leading to a contradiction by compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.CountableSuprema

open RankedP

private theorem control (a : Set Height → Height) :
    ∃ M : Set Height, IsOpen {x : Space | ∀ r ∈ M, pt r < x} ∧
      ∀ F : Set Height, F.Finite → F ⊆ M → a F ∈ M := by
  have aux (A : Set Height) : ∃ b, A.Countable → ∀ r ∈ A, r < b := by
    by_cases hc : A.Countable
    · obtain ⟨b, hb⟩ := bound_height (countable_le hc) (fun r : A ↦ r.val)
      exact ⟨b, fun _ r hr ↦ hb ⟨r, hr⟩⟩
    exact ⟨a A, fun h ↦ (hc h).elim⟩
  choose b hb using aux
  obtain ⟨M, hm, hc⟩ := closed_hull (fun A ↦ {a A, b A})
    (fun _ _ ↦ countable_le ((countable_singleton _).insert _))
  refine ⟨M, ?_, fun F hf hs ↦ hc F ⟨hf.countable, hs⟩ (.inl rfl)⟩
  refine ⟨fun _ _ h hx r hr ↦ (hx r hr).trans_le h, fun _ ↦ ?_, fun f hf ↦ ?_⟩
  · obtain ⟨t, ht⟩ := bound_height hm (fun r : M ↦ r.val)
    exact ⟨t, fun r hr ↦ pt_lt.mpr (ht ⟨r, hr⟩)⟩
  change ∀ n, ¬ (∀ r ∈ M, pt r < f n) at hf
  push Not at hf
  choose r hr hle using hf
  have hmb : b (range r) ∈ M :=
    hc _ ⟨countable_range r, range_subset_iff.mpr hr⟩ (.inr rfl)
  refine ⟨pt (b (range r)), fun h ↦ lt_irrefl _ (h _ hmb), fun n ↦ ?_⟩
  exact (hle n).trans (pt_lt.mpr (hb _ (countable_range r) _ (mem_range_self n))).le

private theorem preimage_top {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    (f : K → Space) (hf : Continuous f) : IsOpen (f ⁻¹' {⊤}) := by
  classical
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  change f x = ⊤ at hx
  by_contra hn
  choose L hl hc hs using fun h : Height ↦ exists_mem_nhds_isClosed_subset
    (((isOpen_above h).preimage hf).mem_nhds
      (show pt h < f x by rw [hx]; exact pt_lt_top _))
  have aux (F : Set Height) :
      ∃ v, F.Finite → ∃ y, f y = pt v ∧ ∀ r ∈ F, y ∈ L r := by
    by_cases h : F.Finite
    · have he : ∃ y ∈ ⋂ r ∈ F, L r, ∃ a, f y = pt a := by
        by_contra! hno
        refine hn (mem_of_superset ((biInter_mem h).mpr fun i _ ↦ hl i) fun y hy ↦ ?_)
        exact (eq_or_pt _).resolve_right fun ⟨a, ha⟩ ↦ hno y hy a ha
      obtain ⟨y, hy, v, hv⟩ := he
      exact ⟨v, fun _ ↦ ⟨y, hv, mem_iInter₂.mp hy⟩⟩
    exact point.elim fun v ↦ ⟨v, fun hf ↦ (h hf).elim⟩
  choose a ha using aux
  obtain ⟨M, ho, hm⟩ := control a
  let U := {x : Space | ∀ r ∈ M, pt r < x}
  have cover : (f ⁻¹' U)ᶜ ⊆ ⋃ r : M, (L r.val)ᶜ := by
    intro y hy
    by_contra h
    apply hy
    intro r hr
    exact hs r (show y ∈ L r from by_contra fun h' ↦ h (mem_iUnion.mpr ⟨⟨r, hr⟩, h'⟩))
  obtain ⟨s, hs⟩ := (ho.preimage hf).isClosed_compl.isCompact.elim_finite_subcover
    _ (fun r : M ↦ (hc r.val).isOpen_compl) cover
  let F : Set Height := Subtype.val '' (s : Set M)
  have hF : F.Finite := s.finite_toSet.image _
  have hsub : F ⊆ M := image_subset_iff.mpr fun i _ ↦ i.property
  obtain ⟨y, hy, hL⟩ := ha F hF
  have hout : y ∈ (f ⁻¹' U)ᶜ := fun h ↦ (h _ (hm _ hF hsub)).ne hy.symm
  obtain ⟨r, hr, hn⟩ := mem_iUnion₂.mp (hs hout)
  exact hn (hL _ (mem_image_of_mem _ hr))

/-- The endpoint singleton passes all compact Hausdorff openness tests
although it is not open. -/
theorem not_k2 : ¬ CompactlyGeneratedSpace Space := by
  intro _
  have ho := CompactlyGeneratedSpace.isOpen' (s := ({⊤} : Set Space))
    (fun _ _ _ _ f hf ↦ preimage_top f hf)
  obtain ⟨a, ha⟩ := ho.2.1 rfl
  exact (pt_lt_top _).ne ha

end TopologyByExample.CountableSuprema
