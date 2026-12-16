/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.SmallCardinalities

/-!
# Open and closed cut points

A closed separation of the punctured space lifts to two closed sets. They either meet
at the cut point, or miss it altogether. In the second case the cut point is isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem eq_singleton_of_misses_compl {p : X} {s : Set X}
    (h : ({p}ᶜ : Set X) ∩ s = ∅) (hs : s.Nonempty) : s = {p} := by
  obtain ⟨x, hx⟩ := hs
  have hsub : s ⊆ {p} := fun y hy ↦ by_contra fun hn ↦
    (show y ∈ (∅ : Set X) from h ▸ ⟨hn, hy⟩)
  exact Subset.antisymm hsub (singleton_subset_iff.mpr ((mem_singleton_iff.mp (hsub hx)) ▸ hx))

/-- A cut point of a connected space is closed or isolated. -/
theorem isClosed_or_isOpen_of_cut [PreconnectedSpace X] {p : X}
    (hp : ¬IsPreconnected ({p}ᶜ : Set X)) : IsClosed ({p} : Set X) ∨ IsOpen ({p} : Set X) := by
  rw [isPreconnected_closed_iff] at hp
  push Not at hp
  obtain ⟨U, V, hu, hv, hcov, ⟨x, -, hx⟩, ⟨y, -, hy⟩, hd⟩ := hp
  by_cases h : p ∈ U ∪ V
  · have hc : Set.univ ⊆ U ∪ V := fun z _ ↦ by
      by_cases hz : z = p
      · exact hz ▸ h
      exact hcov hz
    obtain ⟨z, -, hz⟩ := isPreconnected_closed_iff.mp isPreconnected_univ U V hu hv hc
      ⟨x, trivial, hx⟩ ⟨y, trivial, hy⟩
    exact .inl (eq_singleton_of_misses_compl hd ⟨z, hz⟩ ▸ hu.inter hv)
  · have he : (U ∪ V)ᶜ = {p} := by grind
    exact .inr (he ▸ (hu.union hv).isOpen_compl)

/-- A cut point in a space without closed points is isolated. -/
theorem HasCutPoint.hasIsolatedPoint [h : HasCutPoint X] (hn : ¬ HasClosedPoint X) :
    HasIsolatedPoint X := by
  obtain ⟨p, hp⟩ := h.exists_point
  exact ⟨p, (isClosed_or_isOpen_of_cut hp).resolve_left fun hc ↦ hn ⟨p, hc⟩⟩

/-- A cut-point space cannot have all points isolated. -/
theorem CutPointSpace.hasClosedPoint [CutPointSpace X] : HasClosedPoint X := by
  by_contra hn
  have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun p ↦
    (isClosed_or_isOpen_of_cut (CutPointSpace.cut p)).resolve_left fun hc ↦ hn ⟨p, hc⟩
  exact hn ⟨Classical.arbitrary X, isClosed_discrete _⟩

/-- In a hyperconnected space the two open sets separating a puncture meet at the cut point. -/
theorem HasCutPoint.isolated_of_hyperconnected [PreirreducibleSpace X] [h : HasCutPoint X] :
    HasIsolatedPoint X := by
  obtain ⟨p, hp⟩ := h.exists_point
  unfold IsPreconnected at hp
  push Not at hp
  obtain ⟨U, V, hu, hv, -, ⟨x, -, hx⟩, ⟨y, -, hy⟩, hd⟩ := hp
  have he := eq_singleton_of_misses_compl hd (nonempty_preirreducible_inter hu hv ⟨x, hx⟩ ⟨y, hy⟩)
  exact ⟨p, he ▸ hu.inter hv⟩

/-- In an ultraconnected space the two closed sets separating a puncture meet at the cut point. -/
theorem HasCutPoint.closed_of_ultraconnected [UltraconnectedSpace X] [h : HasCutPoint X] :
    HasClosedPoint X := by
  obtain ⟨p, hp⟩ := h.exists_point
  rw [isPreconnected_closed_iff] at hp
  push Not at hp
  obtain ⟨U, V, hu, hv, -, ⟨x, -, hx⟩, ⟨y, -, hy⟩, hd⟩ := hp
  obtain ⟨z, hzx, hzy⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
  have he := eq_singleton_of_misses_compl hd ⟨z,
    closure_minimal (singleton_subset_iff.mpr hx) hu hzx,
    closure_minimal (singleton_subset_iff.mpr hy) hv hzy⟩
  exact ⟨p, he ▸ hu.inter hv⟩

/-- Removing a dispersion point from a space with at least three points disconnects it. -/
theorem HasDispersionPoint.hasCutPoint [h : HasDispersionPoint X] (hs : 3 ≤ #X) :
    HasCutPoint X := by
  obtain ⟨p, hp⟩ := h.exists_point
  refine { exists_point := ⟨p, fun hc ↦ ?_⟩ }
  have he : insert p ({p}ᶜ : Set X) = Set.univ := by simp [← Set.singleton_union]
  rw [← mk_univ, ← he, mk_insert (by simp)] at hs
  have hb := mk_le_one_iff_set_subsingleton.mpr (hp _ Subset.rfl hc)
  exact (by norm_num : ¬ (3 : Cardinal) ≤ 1 + 1) (hs.trans (add_le_add_left hb _))

/-- A dispersion point cannot coexist with every other point being a cut point. -/
theorem HasDispersionPoint.not_cutPointSpace [h : HasDispersionPoint X] : ¬ CutPointSpace X := by
  intro hcut
  have : HasCutPoint X := CutPointSpace.hasCutPoint
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp
    (SmallCardinalities.not_subsingleton SmallCardinalities.three_of_hasCutPoint)
  obtain ⟨p, hp⟩ := h.exists_point
  obtain ⟨q, hq⟩ := exists_ne p
  obtain ⟨a, b, ha, hb, he, hd⟩ := exists_separatedPair (hcut.cut q)
  have aux {u v : Set X} (hu : u.Nonempty) (he : v ∪ u = {q}ᶜ) (hd : SeparatedPair v u)
      (hpu : p ∉ u) : False := by
    have hs : insert q u ⊆ ({p}ᶜ : Set X) := by grind
    obtain ⟨x, hx⟩ := hu
    have heq := hp _ hs (isPreconnected_insert_of_separatedPair he hd)
      (mem_insert_of_mem q hx) (mem_insert q u)
    have : x ∈ ({q}ᶜ : Set X) := he ▸ Or.inr hx
    exact this heq
  by_cases hpb : p ∈ b
  · exact aux ha ((union_comm b a).trans he) ⟨hd.2, hd.1⟩ fun hpa ↦
      disjoint_left.mp hd.1 hpa (subset_closure hpb)
  exact aux hb he hd hpb

end TopologyByExample
