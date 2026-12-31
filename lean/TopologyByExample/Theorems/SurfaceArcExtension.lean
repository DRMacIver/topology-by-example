/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceAdjoin
public import TopologyByExample.Theorems.SurfaceGapCover
import TopologyByExample.Theorems.SurfaceTwoGerms
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Extending a smoothable region across a chart arc

The part of the arc outside the current atlas lies in finitely many
open gaps with endpoints on the old compact set. Fill the gaps one at
a time using compatibility at their two endpoints. No condition is
needed on how the rest of the arc meets the compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.FixedPointIndex.Surface

variable {X : Type*} [TopologicalSpace X] [T2Space X]
variable {K L : Set X} {d : Chart X} {a b : ℝ} {u : ℝ → X}

private theorem bridge (h : Smoothed K) (hk : IsCompact K) (hl : IsCompact L)
    (hd : L ⊆ d.source) {x y : X} (hx : x ∈ K ∩ L) (hy : y ∈ K ∩ L)
    (hne : x ≠ y) (hp : K ∩ L ⊆ {x, y}) : Smoothed (K ∪ L) := by
  obtain ⟨A, ha⟩ := h
  obtain ⟨e, he, hx'⟩ := ha hx.1
  obtain ⟨f, hf, hy'⟩ := ha hy.1
  obtain ⟨g, hg, hg₁, hg₂⟩ := two_germs (hd hx.2) (hd hy.2) hne hx' hy'
  have hL : L ⊆ g.source := by rwa [hg]
  refine Atlas.union_chart hk hl ha hL ?_
  intro z hz
  rcases mem_insert_iff.mp (hp hz) with rfl | heq
  · exact ⟨e, he, hx', hL hz.2, hg₁⟩
  obtain rfl := mem_singleton_iff.mp heq
  exact ⟨f, hf, hy', hL hz.2, hg₂⟩

private theorem fill_gaps (hk : IsCompact K) (hu : Continuous u) (hi : InjOn u (Icc a b))
    (hd : MapsTo u (Icc a b) d.source) {F : Set (ℝ × ℝ)} (hf : F.Finite)
    (hs : F ⊆ gaps (Icc a b ∩ u ⁻¹' K)) (h : Smoothed (K ∪ u '' remainder a b F)) :
    Smoothed (K ∪ u '' Icc a b) := by
  induction F, hf using Set.Finite.induction_on with
  | empty => simpa [remainder] using h
  | @insert p F _ _ ih =>
    have hp := hs (mem_insert p F)
    obtain ⟨⟨ha, hx⟩, ⟨hb, hy⟩, hlt, hg⟩ := hp
    have hsub : Icc p.1 p.2 ⊆ Icc a b := Icc_subset_Icc ha.1 hb.2
    have hb' : u '' Icc p.1 p.2 ⊆ d.source := (hd.mono_left hsub).image_subset
    have hw := bridge h (hk.union ((compact_remainder _ _ _).image hu))
      (isCompact_Icc.image hu) hb'
      ⟨Or.inl hx, mem_image_of_mem u (left_mem_Icc.mpr hlt.le)⟩
      ⟨Or.inl hy, mem_image_of_mem u (right_mem_Icc.mpr hlt.le)⟩
      (hi.ne ha hb hlt.ne)
    refine ih ((subset_insert p F).trans hs) ((hw ?_).mono ?_)
    · rintro _ ⟨hK, ⟨z, hz, rfl⟩⟩
      have hn : z ∉ Ioo p.1 p.2 := by
        intro hz'
        rcases hK with hK | ⟨w, hw, he⟩
        · exact disjoint_left.mp hg ⟨hsub hz, hK⟩ hz'
        obtain rfl := hi hw.1 (hsub hz) he
        exact hw.2 (mem_biUnion (mem_insert p F) hz')
      rcases hz.1.eq_or_lt with h₁ | h₁
      · exact Or.inl (congrArg u h₁.symm)
      rcases hz.2.eq_or_lt with h₂ | h₂
      · exact Or.inr (mem_singleton_iff.mpr (congrArg u h₂))
      exact (hn ⟨h₁, h₂⟩).elim
    · rintro _ (hK | ⟨z, hz, rfl⟩)
      · exact Or.inl (Or.inl hK)
      rcases remainder_step a b F p hz with h | h
      · exact Or.inl (Or.inr (mem_image_of_mem _ h))
      exact Or.inr (mem_image_of_mem _ h)

private theorem arc_ends (hk : IsCompact K) (h : Smoothed K)
    (hu : Continuous u) (hi : InjOn u (Icc a b)) (hd : MapsTo u (Icc a b) d.source)
    (hab : a ≤ b) (ha : u a ∈ K) (hb : u b ∈ K) : Smoothed (K ∪ u '' Icc a b) := by
  obtain ⟨A, ha'⟩ := h
  obtain ⟨F, hs, hf, hF⟩ := finite_gaps
    (isCompact_Icc.inter_right (hk.isClosed.preimage hu))
    ⟨left_mem_Icc.mpr hab, ha⟩ ⟨right_mem_Icc.mpr hab, hb⟩
    (A.open_domain.preimage hu) (fun _ hx ↦ ha' hx.2)
  exact fill_gaps hk hu hi hd hf hs ⟨A, union_subset ha' (image_subset_iff.mpr hF)⟩

/-- A compact set admitting a smooth atlas on a neighbourhood retains this
property on adjoining an embedded arc contained in a single plane chart. -/
theorem Smoothed.arc (h : Smoothed K) (hk : IsCompact K)
    (hu : Continuous u) (hi : InjOn u (Icc a b)) (hd : MapsTo u (Icc a b) d.source)
    (hab : a ≤ b) : Smoothed (K ∪ u '' Icc a b) := by
  have ha := h.add_point hk (hd (left_mem_Icc.mpr hab))
  have hb := ha.add_point (hk.insert _) (hd (right_mem_Icc.mpr hab))
  exact (arc_ends ((hk.insert _).insert _) hb hu hi hd hab
    (mem_insert_of_mem _ (mem_insert _ _)) (mem_insert _ _)).mono
    (union_subset_union_left _ ((subset_insert _ _).trans (subset_insert _ _)))

assert_standard_axioms Smoothed.arc

end TopologyByExample.FixedPointIndex.Surface
