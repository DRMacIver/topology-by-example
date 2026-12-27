/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Diagonals

/-!
# Reading off the singleton branch points

A singleton intersection of two region closures must be a pair of
branch points, possibly repeated. At a pair of distinct branch points
each incident component has two neighbors which fail to be adjacent.
Thus the intrinsic test keeps just the singleton branch points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.NFoldCells

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] [ClosedEnds X] [Nontrivial X]
  {x y : X} {K : Member X} {e f g h : Edge X} {C D : Set (Member X)}

private theorem isolated_match (h₁ : (closure e.val ∩ closure g.val).Nonempty)
    (h₂ : (closure f.val ∩ closure h.val).Nonempty)
    (he : ∀ L, L ∈ closure (region e f) → L ∈ closure (region g h) → L = K) :
    ∃ x ∈ branches X, ∃ y ∈ branches X, K = Member.pair x y := by
  obtain ⟨x, hx, hx'⟩ := h₁
  obtain ⟨y, hy, hy'⟩ := h₂
  have eq := he _ (pair_closed hx hy) (pair_closed hx' hy')
  have hn : ¬ Adjacent (Member.pair x y) (region e f) (region g h) := by
    intro ha
    obtain ⟨L, -, hl, hL, hL'⟩ := ha univ isOpen_univ trivial
    exact hl ((he L hL hL').trans eq.symm)
  have heg : e ≠ g := by
    rintro rfl
    exact hn (adjacent_along hx hy hy')
  have hfh : f ≠ h := by
    rintro rfl
    exact hn (adjacent_second hx hx' hy)
  exact ⟨x, Edge.common_branch heg hx hx', y, Edge.common_branch hfh hy hy', eq.symm⟩

/-- A member isolated by intersecting two component closures is a pair
of branch points, with repetition allowed. -/
theorem isolated_pair (hc : Incident K C) (hd : Incident K D)
    (he : ∀ L, L ∈ closure C → L ∈ closure D → L = K) :
    ∃ x ∈ branches X, ∃ y ∈ branches X, K = Member.pair x y := by
  obtain ⟨e, f, rfl⟩ := cell_iff.mp hc.1
  obtain ⟨g, h, rfl⟩ := cell_iff.mp hd.1
  rcases match_windows (closed_window hc.2) (closed_window hd.2) with ⟨ha, hb⟩ | ⟨ha, hb⟩
  · exact isolated_match ha hb he
  · rw [flip_region g h] at he
    exact isolated_match ha hb he

omit [Nontrivial X] in
private theorem pair_of_window {U V : Set X} (hw : K ∈ window U V)
    (hu : ∀ z ∈ K.val ∩ U, z = x) (hv : ∀ z ∈ K.val ∩ V, z = y) :
    K = Member.pair x y := by
  apply Member.ext
  rw [Member.pair_val]
  refine Subset.antisymm ?_ (pair_subset ?_ ?_)
  · intro z hz
    exact (hw.1 hz).imp (fun h ↦ hu z ⟨hz, h⟩) (fun h ↦ hv z ⟨hz, h⟩)
  · obtain ⟨a, ha⟩ := hw.2.1
    exact hu a ha ▸ ha.1
  · obtain ⟨a, ha⟩ := hw.2.2
    exact hv a ha ▸ ha.1

omit [Nontrivial X] in
private theorem no_adjacency (hne : x ≠ y)
    (hx : x ∈ closure e.val) (hx' : x ∈ closure g.val)
    (hy : y ∈ closure f.val) (hy' : y ∈ closure h.val)
    (hg : g ≠ e) (hh : h ≠ f) (hgy : y ∉ closure g.val) (hhx : x ∉ closure h.val) :
    ¬ Adjacent (Member.pair x y) (region g f) (region e h) := by
  obtain ⟨U₀, V₀, hu, hv, hxu, hyv, hd⟩ := t2_separation hne
  let U := U₀ \ closure h.val
  let V := V₀ \ closure g.val
  have huo : IsOpen U := hu.sdiff isClosed_closure
  have hvo : IsOpen V := hv.sdiff isClosed_closure
  have hd' : Disjoint U V := hd.mono sdiff_subset sdiff_subset
  have hu' : Disjoint U h.val :=
    disjoint_left.mpr fun _ h h' ↦ h.2 (subset_closure h')
  have hv' : Disjoint V g.val :=
    disjoint_left.mpr fun _ h h' ↦ h.2 (subset_closure h')
  intro ha
  have hxy : Member.pair x y ∈ window U V := pair_in ⟨hxu, hhx⟩ ⟨hyv, hgy⟩
  obtain ⟨L, hl, hn, he₁, he₂⟩ := ha _ (window_open huo hvo) hxy
  have hl' : L ∈ window V U := by
    unfold window
    rw [union_comm, inter_comm (Member.meets V)]
    exact hl
  have h₁ := local_sides hl huo hvo hd' hv' he₁
  rw [flip_region e h] at he₂
  have h₂ := local_sides hl' hvo huo hd'.symm hu' he₂
  exact hn (pair_of_window hl
    (fun _ hz ↦ Edge.common hg (h₁.1 hz) (h₂.2 hz) hx' hx)
    (fun _ hz ↦ Edge.common hh (h₂.1 hz) (h₁.2 hz) hy' hy))

/-- No pair of distinct branch points admits a simplicial incident region. -/
theorem pair_not_simplicial (hx : x ∈ branches X) (hy : y ∈ branches X) (hne : x ≠ y) :
    ¬ Simplicial (Member.pair x y) C := by
  intro hs
  obtain ⟨e, f, rfl, he, hf⟩ := incidence_labels hs.1
  obtain ⟨g, hg, hx', hgy⟩ := alternative hx hne e
  obtain ⟨h, hh, hy', hhx⟩ := alternative hy hne.symm f
  exact no_adjacency hne he hx' hf hy' hg hh hgy hhx
    (hs.2 _ _ (pair_incident hx' hf) (pair_incident he hy')
      (adjacent_second he hx' hf) (adjacent_along he hf hy'))

/-- Exact intrinsic characterization of the singleton branch points. -/
theorem recognized_iff : Recognized K ↔ ∃ x ∈ branches X, K = Member.single x := by
  constructor
  · rintro ⟨⟨C, D, hc, hd, he⟩, E, hs⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := isolated_pair hc hd he
    have h : x = y := by_contra fun hn ↦ pair_not_simplicial hx hy hn hs
    exact ⟨x, hx, by rw [h]; rfl⟩
  · rintro ⟨x, hx, rfl⟩
    exact branch_recognized hx

end TopologyByExample.DendriteC2
