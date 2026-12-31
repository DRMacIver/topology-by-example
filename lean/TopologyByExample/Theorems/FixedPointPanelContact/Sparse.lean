/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanelContact.Change
import TopologyByExample.Theorems.FixedPointPanelContact.Baire
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Making both contact projections nowhere dense

Move the interior of a panel by a single isotopy. Avoiding
the source on each rational fibre and each test point above a
rational parameter of the bottom graph suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

local notation "V" => ℝ × ℝ × ℝ

open ArcAvoidance Crossing

variable {X : Type} [MetricSpace X] [CompactSpace X] {e : V → X} {a b : ℝ}
  {l r : ℝ → ℝ} {C O B : Set X} {f : X ≃ₜ X}

private theorem simultaneous (H : Clear f O C B e a b l r) :
    ∃ J ∈ Isotopy.supportedIn (patch O B e a b l r), ∀ q : ℚ, (q : ℝ) ∈ Icc a b →
      Disjoint (J.map 1 '' guide e l q (r q)) C ∧
      f.symm (e (q, 0, l q)) ∉ J.map 1 '' strip e a b l r := by
  let I := {q : ℚ // (q : ℝ) ∈ Icc a b}
  let t (q : I) : ℝ := q.val
  let A : I ⊕ I → Set X := Sum.elim
    (fun q ↦ guide e l (t q) (r (t q))) (fun _ ↦ strip e a b l r)
  let D : I ⊕ I → Set X := Sum.elim
    (fun _ ↦ C) (fun q ↦ {f.symm (e (t q, 0, l (t q)))})
  have ha (i) : IsCompact (A i) := by
    rcases i with q | q
    · exact compact_guide H.chart.continuous
    exact compact_strip H.chart.continuous H.heights
  have hd (i) : IsCompact (D i) := by
    rcases i with q | q
    · exact H.source
    exact isCompact_singleton
  have hs (i) : A i ∩ D i ⊆ patch O B e a b l r := by
    rcases i with q | q
    · rintro _ ⟨⟨z, hz, rfl⟩, hc⟩
      exact H.sub_patch ⟨⟨t q, q.property, z, hz, rfl⟩, hc⟩
    exact (inter_subset_inter_right _ (singleton_subset_iff.mpr
      (H.preimage_mem q.property))).trans H.sub_patch
  have hsep (i) : SeparablePair (A i) (D i) := by
    rcases i with q | q
    · exact (H.axis.separate (ha (.inl q)) (guide_axis H.chart)).symm
    exact strip_point H.chart H.heights (H.axis.point (H.preimage_mem q.property)) rfl
  obtain ⟨J, hJ, hj⟩ := avoid_countable A D H.open_patch ha hd hs hsep
  exact ⟨J, hJ, fun q hq ↦ ⟨hj (.inl ⟨q, hq⟩),
    fun hx ↦ disjoint_left.mp (hj (.inr ⟨q, hq⟩)) hx rfl⟩⟩

/-- A change of the interior of the panel makes both compact
parameter sets nowhere dense at once. -/
theorem Clear.sparse (H : Clear f O C B e a b l r) :
    ∃ g, SameEdges e g a b l r ∧ Clear f O C B g a b l r ∧
      interior (hits g a b l r C) = ∅ ∧ interior (returns f g a b l r) = ∅ := by
  obtain ⟨J, hJ, hv⟩ := simultaneous H
  obtain ⟨h, hg⟩ := H.moved hJ
  refine ⟨_, h, hg, empty_interior fun q hq ↦ ?_, empty_interior fun q hq ↦ ?_⟩
  · obtain ⟨hs, z, hz, hc⟩ := hq
    exact disjoint_left.mp (hv q hs).1
      (mem_image_of_mem _ (show e (q, 0, z) ∈ guide e l q (r q) from ⟨z, hz, rfl⟩)) hc
  · obtain ⟨hs, s, ht, z, hz, heq⟩ := hq
    apply (hv q hs).2
    rw [← (h q hs).1]
    exact ⟨_, ⟨s, ht, z, hz, rfl⟩, heq⟩

assert_standard_axioms Clear.sparse

end TopologyByExample.FixedPointIndex.PanelContact
