/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendroidHulls
public import TopologyByExample.Theorems.TwoBranches
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Endpoints, arcs and path components in dendroids

A set is path connected exactly when it is nonempty and contains
the hull of each pair of its points. Endpoints can be recognized
by puncturing or by the absence of two branches. The non-endpoints
are dense, even if one approaches along a specified arc.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.Dendroids

open scoped unitInterval

variable {X : Type} [TopologicalSpace X] {S T : Set X}


/-- A set containing the arc between any two of its points. -/
@[expose] def ArcConvex (S : Set X) : Prop :=
  ∀ ⦃a b⦄, a ∈ S → b ∈ S → hull a b ⊆ S

theorem ArcConvex.inter (hs : ArcConvex S) (ht : ArcConvex T) : ArcConvex (S ∩ T) :=
  fun _ _ ha hb _ hx ↦ ⟨hs ha.1 hb.1 hx, ht ha.2 hb.2 hx⟩

theorem arcConvex_of_compact [T2Space X] (hs : IsCompact S) (hc : IsPreconnected S) :
    ArcConvex S := fun _ _ ha hb ↦ hull_subset hs.isClosed hc ha hb

/-- No endpoint can lie strictly between two non-endpoints. -/
theorem arcConvex_nonends : ArcConvex {x : X | ¬IsEnd x} := by
  intro a b ha hb x hx he
  rcases he a b hx with rfl | rfl
  · exact ha he
  · exact hb he

variable (hX : Dendroid X)

include hX

/-- The arc joining two points lies in every path between them. -/
theorem joinedIn_iff {a b : X} : JoinedIn S a b ↔ hull a b ⊆ S := by
  have : T2Space X := hX.1.1.2.2.2
  constructor
  · rintro ⟨p, hp⟩
    exact (hull_subset (isCompact_range p.continuous).isClosed (isPreconnected_range p.continuous)
      p.source_mem_range p.target_mem_range).trans (range_subset_iff.mpr hp)
  intro h
  by_cases he : a = b
  · subst b
    exact JoinedIn.refl (h (left_mem a a))
  obtain ⟨γ, hc, hi, rfl, rfl⟩ := exists_arc hX he
  rw [hull_eq_range hX hc hi] at h
  exact ⟨⟨⟨γ, hc⟩, rfl, rfl⟩, range_subset_iff.mp h⟩

/-- The nonempty arc-convex sets are exactly the path-connected sets. -/
theorem pathConnected_iff : IsPathConnected S ↔ S.Nonempty ∧ ArcConvex S := by
  rw [isPathConnected_iff]
  exact and_congr_right fun _ ↦ ⟨fun h a b ha hb ↦ (joinedIn_iff hX).mp (h a ha b hb),
    fun h _ ha _ hb ↦ (joinedIn_iff hX).mpr (h ha hb)⟩

/-- An endpoint is exactly a point whose deletion preserves path connectedness. -/
theorem end_iff_pathConnected (x : X) : IsEnd x ↔ IsPathConnected {x}ᶜ := by
  have : Nontrivial X := hX.1.1.1
  rw [pathConnected_iff hX]
  constructor
  · intro he
    obtain ⟨y, hy⟩ := exists_ne x
    refine ⟨⟨y, hy⟩, fun a b ha hb z hz h ↦ ?_⟩
    change z = x at h
    subst z
    exact (he a b hz).elim (fun e ↦ ha e.symm) (fun e ↦ hb e.symm)
  · rintro ⟨-, h⟩ a b hx
    by_contra! hn
    exact h hn.1.symm hn.2.symm hx rfl

/-- Equivalently, an endpoint is exactly a point without two branches. -/
theorem end_iff_no_branches (x : X) : IsEnd x ↔ ¬TwoBranches x := by
  have : T2Space X := hX.1.1.2.2.2
  constructor
  · rintro he ⟨f, g, hf, hg, h⟩
    obtain ⟨a, ha, hb, hc⟩ := exists_median hX (f 1) x (g 1)
    obtain ⟨s, hs⟩ := hull_subset (isCompact_range f.continuous).isClosed
      (isPreconnected_range f.continuous) ⟨1, rfl⟩ ⟨0, hf⟩ ha
    obtain ⟨t, ht⟩ := hull_subset (isCompact_range g.continuous).isClosed
      (isPreconnected_range g.continuous) ⟨0, hg⟩ ⟨1, rfl⟩ hb
    have hax := hs.symm.trans ((congrArg f (h s t (hs.trans ht.symm)).1).trans hf)
    rcases he _ _ (hax ▸ hc) with h₁ | h₁
    · exact one_ne_zero (h 1 0 (h₁.symm.trans hg.symm)).1
    · exact one_ne_zero (h 0 1 (hf.trans h₁)).2
  · intro hn a b hx
    by_contra! he
    obtain ⟨f, hf, hi, hf₀, hf₁⟩ := exists_arc hX he.1
    obtain ⟨g, hg, hj, hg₀, hg₁⟩ := exists_arc hX he.2
    refine hn ⟨⟨f, hf⟩, ⟨g, hg⟩, hf₀, hg₀, fun s t h ↦ ?_⟩
    change f s = g t at h
    have hl : f s ∈ hull a x := by
      rw [hull_comm, ← hf₀, ← hf₁, hull_eq_range hX hf hi]
      exact ⟨s, rfl⟩
    have hr : f s ∈ hull x b := by
      rw [← hg₀, ← hg₁, hull_eq_range hX hg hj]
      exact ⟨t, h.symm⟩
    have h₀ := eq_of_mem hX hx hl hr
    exact ⟨hi (h₀.trans hf₀.symm), hj (h.symm.trans (h₀.trans hg₀.symm))⟩

/-- Any neighbourhood of the initial point contains a nondegenerate initial piece
of a specified arc that ends at a non-endpoint. -/
theorem short_arc {x y : X} (hne : x ≠ y) {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ z ∈ hull x y, x ≠ z ∧ ¬IsEnd z ∧ hull x z ⊆ U := by
  have : T2Space X := hX.1.1.2.2.2
  obtain ⟨f, hf, hi, rfl, rfl⟩ := exists_arc hX hne
  obtain ⟨b, hb, hs⟩ := (nhdsGE_basis_of_exists_gt
    (show ∃ b : I, 0 < b from ⟨1, zero_lt_one⟩)).mem_iff.mp
    (nhdsWithin_le_nhds (hf.continuousAt.preimage_mem_nhds hu))
  obtain ⟨t, ht, ht'⟩ := exists_between hb
  have hz : f t ∈ hull (f 0) (f 1) := by
    rw [hull_eq_range hX hf hi]
    exact ⟨t, rfl⟩
  refine ⟨f t, hz, hi.ne ht.ne, fun he ↦ ?_, ?_⟩
  · rcases he _ _ hz with h | h
    · exact ht.ne' (hi h)
    · exact (ht'.trans_le le_top).ne (hi h)
  refine (hull_subset (isCompact_Icc.image hf).isClosed
    (isPreconnected_Icc.image f hf.continuousOn) ⟨0, left_mem_Icc.mpr ht.le, rfl⟩
    ⟨t, right_mem_Icc.mpr ht.le, rfl⟩).trans ?_
  exact image_subset_iff.mpr ((Icc_subset_Ico_right ht').trans hs)

/-- Non-endpoints occur arbitrarily close to every point. -/
theorem near_nonend (x : X) {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ z, ¬IsEnd z ∧ hull x z ⊆ U := by
  have : Nontrivial X := hX.1.1.1
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨z, -, -, hz, hs⟩ := short_arc hX hy.symm hu
  exact ⟨z, hz, hs⟩

/-- The non-endpoints form a dense path-connected subset. -/
theorem nonends : Dense {x : X | ¬IsEnd x} ∧ IsPathConnected {x : X | ¬IsEnd x} := by
  have hd : Dense {x : X | ¬IsEnd x} := by
    intro x
    refine mem_closure_iff_nhds.mpr fun _ h ↦ ?_
    obtain ⟨z, hz, hs⟩ := near_nonend hX x h
    exact ⟨z, hs (right_mem x z), hz⟩
  have : Nontrivial X := hX.1.1.1
  exact ⟨hd, (pathConnected_iff hX).mpr ⟨hd.nonempty, arcConvex_nonends⟩⟩

/-- No endpoint has an open orbit. -/
theorem not_openOrbits : ¬OpenOrbitsSpace X := by
  intro ho
  obtain ⟨x⟩ := hX.1.1.1.to_nonempty
  obtain ⟨e, he, -⟩ := exists_isEnd hX x x
  obtain ⟨z, hz, hs⟩ := near_nonend hX e ((ho.out e).mem_nhds ⟨Homeomorph.refl X, rfl⟩)
  obtain ⟨g, rfl⟩ := hs (right_mem e z)
  exact hz ((end_iff_no_branches hX _).mpr
    (fun h ↦ (end_iff_no_branches hX e).mp he ((TwoBranches.congr g).mpr h)))

omit hX in
/-- Every nontrivial compact contractible metrizable space of dimension at most one
has a homeomorphism orbit which is not open. -/
theorem contractible_not_openOrbits {Y : Type*} [TopologicalSpace Y]
    [CompactSpace Y] [MetrizableSpace Y] [Nontrivial Y] [ContractibleSpace Y]
    [DimAtMostOneSpace Y] : ¬OpenOrbitsSpace Y := by
  obtain ⟨g, hg⟩ := exists_embedding_l_infty Y
  let e : Y ≃ₜ range g := hg.toHomeomorph
  have : CompactSpace (range g) := e.compactSpace
  have : Nontrivial (range g) := e.injective.nontrivial
  have : ContractibleSpace (range g) := (Homeomorph.contractibleSpace_iff e).mp ‹_›
  have : DimAtMostOneSpace (range g) := (Homeomorph.dimAtMostOneSpace_iff e).mp ‹_›
  exact fun ho ↦ not_openOrbits of_contractible ((Homeomorph.openOrbitsSpace_iff e).mp ho)

end TopologyByExample.Dendroids
