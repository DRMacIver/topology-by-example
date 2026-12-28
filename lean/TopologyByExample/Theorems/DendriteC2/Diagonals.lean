/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Contractions
public import TopologyByExample.Theorems.DendriteC2.Closures
public import TopologyByExample.Theorems.DendriteC2.Recognition
public import TopologyByExample.Theorems.DendriteC2.High
public import TopologyByExample.Theorems.DendriteC2.Incidence

/-!
# Simplicial components at singletons

At a singleton the simplicial components are exactly the diagonal regions
of the edges incident with the point. This reads the edge incidences at
a branch point purely from the topology of the hyperspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.NFoldCells

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] [ClosedEnds X] [Nontrivial X]
  {C D : Set (Member X)} {e f g h : Edge X} {x y : X}

/-- The low-dimensional components are precisely the regions. -/
theorem cell_iff : Cell C ↔ ∃ e f : Edge X, C = region e f := by
  constructor
  · rintro ⟨K, hk, rfl⟩
    obtain ⟨e, f, h⟩ := in_region ((low_regular K).mp hk)
    exact ⟨e, f, region_component low_regular h⟩
  · rintro ⟨e, f, rfl⟩
    obtain ⟨K, hk⟩ := region_nonempty e f
    exact ⟨K, (low_regular K).mpr (region_subset hk), (region_component low_regular hk).symm⟩

/-- Each region is such a component. -/
theorem cell_region (e f : Edge X) : Cell (region e f) := cell_iff.mpr ⟨e, f, rfl⟩

/-- The two-point member is incident with the prescribed component. -/
theorem pair_incident (hx : x ∈ closure e.val) (hy : y ∈ closure f.val) :
    Incident (Member.pair x y) (region e f) :=
  ⟨cell_region e f, pair_closed hx hy⟩

/-- Order the labels to agree with the given ordering of a two-point member. -/
theorem incidence_labels (hc : Incident (Member.pair x y) C) :
    ∃ e f : Edge X, C = region e f ∧ x ∈ closure e.val ∧ y ∈ closure f.val := by
  obtain ⟨e, f, rfl⟩ := cell_iff.mp hc.1
  rcases pair_labels hc.2 with h | h
  · exact ⟨e, f, rfl, h⟩
  · exact ⟨f, e, flip_region _ _, h⟩

omit [Nontrivial X] in
private theorem pair_left {u : X} (h : Member.pair u y = Member.pair x y) : u = x := by
  have he : ({u, y} : Set X) = {x, y} := by simpa only [Member.pair_val] using congrArg Member.val h
  rcases pair_eq_pair_iff.mp he with h | h
  · exact h.1
  · exact h.1.trans h.2

/-- Varying one point along a common edge gives adjacency. -/
theorem adjacent_along (hx : x ∈ closure e.val) (hy : y ∈ closure f.val)
    (hy' : y ∈ closure g.val) : Adjacent (Member.pair x y) (region e f) (region e g) := by
  intro U hu h
  let V := (fun z ↦ Member.pair z y) ⁻¹' U
  have hv : IsOpen V := hu.preimage
    (Member.continuous_pair.comp (continuous_id.prodMk continuous_const))
  obtain ⟨u, huv, hue, hne⟩ : ∃ u ∈ V, u ∈ e.val ∧ u ≠ x := by
    obtain ⟨z, hz, he⟩ := mem_closure_iff.mp hx V hv h
    by_cases hzx : z = x
    · subst z
      obtain ⟨a, ⟨ha, ha'⟩, hn⟩ := another (hv.inter e.isOpen) ⟨hz, he⟩
      exact ⟨a, ha, ha', hn⟩
    · exact ⟨z, hz, he, hzx⟩
  exact ⟨Member.pair u y, huv, fun he ↦ hne (pair_left he),
    pair_closed (subset_closure hue) hy, pair_closed (subset_closure hue) hy'⟩

/-- The analogous assertion when it is the second label that agrees. -/
theorem adjacent_second (hx : x ∈ closure e.val) (hx' : x ∈ closure g.val)
    (hy : y ∈ closure f.val) : Adjacent (Member.pair x y) (region e f) (region g f) := by
  rw [Member.pair_comm, flip_region e, flip_region g]
  exact adjacent_along hy hx hx'

omit [Nontrivial X] in
/-- When neither label of the second region agrees with the diagonal,
the two closures meet only at the given singleton. -/
theorem diagonal_inter {K : Member X} (he : x ∈ closure e.val)
    (hf : x ∈ closure f.val) (hg : x ∈ closure g.val) (hef : e ≠ f) (heg : e ≠ g)
    (hk : K ∈ closure (region e e)) (hl : K ∈ closure (region f g)) :
    K = Member.single x := by
  have sub : K.val ⊆ closure e.val :=
    (show K.val ⊆ closure e.val ∪ closure e.val from (closed_window hk).1).trans
      (union_subset subset_rfl subset_rfl)
  have heq (z) (hz : z ∈ K.val) : z = x := by
    rcases (closed_window hl).1 hz with h | h
    · exact Edge.common hef (sub hz) h he hf
    · exact Edge.common heg (sub hz) h he hg
  obtain ⟨y, hy⟩ := K.nonempty
  apply Member.ext
  rw [Member.single_val]
  exact Subset.antisymm (fun z hz ↦ heq z hz) (singleton_subset_iff.mpr (heq y hy ▸ hy))

private theorem neighbor_label (hx : x ∈ closure e.val) (hc : Incident (Member.single x) C)
    (ha : Adjacent (Member.single x) (region e e) C) :
    ∃ f : Edge X, C = region e f ∧ x ∈ closure f.val := by
  obtain ⟨f, g, rfl, hf, hg⟩ := incidence_labels hc
  by_cases hef : e = f
  · exact ⟨g, hef.symm ▸ rfl, hg⟩
  by_cases heg : e = g
  · exact ⟨f, (flip_region _ _).trans (by rw [heg]), hf⟩
  obtain ⟨K, -, hn, h₁, h₂⟩ := ha univ isOpen_univ trivial
  exact (hn (diagonal_inter hx hf hg hef heg h₁ h₂)).elim

/-- A diagonal region is simplicial at the singletons carried by its edge. -/
theorem diagonal_simplicial (hx : x ∈ closure e.val) :
    Simplicial (Member.single x) (region e e) := by
  refine ⟨pair_incident hx hx, ?_⟩
  intro C D hc hd ha hb
  obtain ⟨f, rfl, hf⟩ := neighbor_label hx hc ha
  obtain ⟨g, rfl, hg⟩ := neighbor_label hx hd hb
  exact adjacent_along hx hf hg

/-- Conversely a simplicial region at a singleton must be diagonal. -/
theorem simplicial_diagonal (hs : Simplicial (Member.single x) C) :
    ∃ e : Edge X, C = region e e ∧ x ∈ closure e.val := by
  obtain ⟨e, f, rfl, he, hf⟩ := incidence_labels hs.1
  by_cases h : e = f
  · subst f
    exact ⟨e, rfl, he⟩
  have ha := hs.2 _ _ (pair_incident he he) (pair_incident hf hf)
    (adjacent_along he hf he) (adjacent_second he hf hf)
  obtain ⟨K, -, hn, h₁, h₂⟩ := ha univ isOpen_univ trivial
  exact (hn (diagonal_inter he hf hf h h h₁ h₂)).elim

/-- Each branch singleton satisfies the recognition test. -/
theorem branch_recognized (hx : x ∈ branches X) : Recognized (Member.single x) := by
  obtain ⟨e, f, h, he, hf⟩ := incident_two hx
  exact ⟨⟨_, _, pair_incident he he, pair_incident hf hf,
    fun _ ↦ diagonal_inter he hf hf h h⟩, _, diagonal_simplicial he⟩

end TopologyByExample.DendriteC2
