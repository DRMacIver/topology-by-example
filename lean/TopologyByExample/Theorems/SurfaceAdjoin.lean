/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceAtlas
import Mathlib.Topology.Separation.Hausdorff

/-!
# Adding a chart to an atlas on a compact set

For two compact sets in a Hausdorff space it suffices to check
compatibility at their common points. Shrink both neighbourhoods so
that every point of their overlap is a point of compatibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.FixedPointIndex.Surface

variable {X : Type*} [TopologicalSpace X] {K L U : Set X} {A : Atlas X} {f : Chart X}

theorem Smoothed.mono (h : Smoothed K) (hl : L ⊆ K) : Smoothed L := by
  obtain ⟨B, hb⟩ := h
  exact ⟨B, hl.trans hb⟩

theorem Atlas.adjoin (ho : IsOpen U) (h : ∀ x ∈ A.domain, x ∈ U → x ∈ f.source →
    x ∈ A.admits f) : Smoothed (A.domain ∩ U ∪ f.source) := by
  let E := (fun e : Chart X ↦ e.restrOpen U ho) '' A.charts
  have hs (e : Chart X) (he : e ∈ E) (x : X) (hx : x ∈ e.source) :
      x ∈ U ∧ x ∈ A.admits e := by
    obtain ⟨a, ha, rfl⟩ := he
    exact ⟨hx.2, a, ha, hx.1, hx, (Fits.refl (e := a) hx.1).change⟩
  have hf (e : Chart X) (he : e ∈ E) (x : X) (hx : x ∈ e.source) (hy : x ∈ f.source) :
      Fits e f x := by
    obtain ⟨hu, hd⟩ := hs e he x hx
    exact fits_admitted hd (h x (admits_domain hd) hu hy)
  refine ⟨⟨insert f E, ?_⟩, ?_⟩
  · intro e he g hg x hx hy
    rcases mem_insert_iff.mp he with rfl | he' <;> rcases mem_insert_iff.mp hg with rfl | hg'
    · exact Fits.refl hx
    · exact (hf g hg' x hy hx).symm
    · exact hf e he' x hx hy
    exact fits_admitted (hs e he' x hx).2 (hs g hg' x hy).2
  · rintro x (⟨⟨e, he, hx⟩, hu⟩ | hx)
    · exact ⟨_, mem_insert_of_mem f (mem_image_of_mem _ he), hx, hu⟩
    exact ⟨f, mem_insert _ _, hx⟩

variable [T2Space X]

theorem Atlas.union_chart (hk : IsCompact K) (hl : IsCompact L)
    (ha : K ⊆ A.domain) (hf : L ⊆ f.source) (h : K ∩ L ⊆ A.admits f) :
    Smoothed (K ∪ L) := by
  let W := A.admits f
  have hw : IsOpen W := A.open_admits _
  have hd : Disjoint (K \ W) (L \ W) :=
    disjoint_left.mpr fun _ hx hy ↦ hx.2 (h ⟨hx.1, hy.1⟩)
  obtain ⟨P, Q, hp, hq, hK, hL, hpq⟩ := SeparatedNhds.of_isCompact_isCompact
    (hk.inter_right hw.isClosed_compl) (hl.inter_right hw.isClosed_compl) hd
  let g := f.restrOpen (Q ∪ W) (hq.union hw)
  refine (Atlas.adjoin (A := A) (f := g) (hp.union hw) ?_).mono ?_
  · intro x _ hx hy
    have hx' : x ∈ W := by
      by_contra hn
      exact disjoint_left.mp hpq (hx.resolve_right hn) (hy.2.resolve_right hn)
    obtain ⟨a, ha, hx⟩ := hx'
    exact ⟨a, ha, hx.left, hy, hx.change⟩
  · rintro x (hx | hx)
    · exact Or.inl ⟨ha hx, or_iff_not_imp_right.mpr fun hn ↦ hK ⟨hx, hn⟩⟩
    exact Or.inr ⟨hf hx, or_iff_not_imp_right.mpr fun hn ↦ hL ⟨hx, hn⟩⟩

theorem Smoothed.add_point (h : Smoothed K) (hk : IsCompact K)
    {x : X} (hx : x ∈ f.source) : Smoothed (insert x K) := by
  by_cases hx' : x ∈ K
  · rwa [insert_eq_of_mem hx']
  obtain ⟨A, ha⟩ := h
  rw [← union_singleton]
  refine Atlas.union_chart hk isCompact_singleton ha (singleton_subset_iff.mpr hx) ?_
  rintro y ⟨hy, rfl : y = x⟩
  exact (hx' hy).elim

end TopologyByExample.FixedPointIndex.Surface
