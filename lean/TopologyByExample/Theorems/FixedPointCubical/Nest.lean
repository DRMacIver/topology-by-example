/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.HalfValue

/-!
# Nested halves and disjoint seams

A connected set missing a seam must stay in one of its closed
halves. A second seam in a half therefore cuts off a smaller half
missing the first seam.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {A B C D E F K : Set X}

theorem Split.separated (h : Split S C A B) (hk : IsPreconnected K)
    (hs : K ⊆ S) (hn : Disjoint K C) : K ⊆ A ∨ K ⊆ B := by
  rw [← h.union] at hs
  by_contra! he
  obtain ⟨x, hx, ha⟩ := not_subset.mp he.1
  obtain ⟨y, hy, hb⟩ := not_subset.mp he.2
  obtain ⟨z, hz, hz'⟩ := isPreconnected_closed_iff.mp hk _ _
    h.left.isClosed h.right.isClosed hs ⟨y, hy, (hs hy).resolve_right hb⟩
    ⟨x, hx, (hs hx).resolve_left ha⟩
  exact disjoint_left.mp hn hz (h.inter ▸ hz')

theorem Split.inside (h : Split S C A B) (hk : IsPreconnected K)
    (hs : K ⊆ S) (hn : Disjoint K C) (ha : (K ∩ A).Nonempty) : K ⊆ A := by
  apply (h.separated hk hs hn).resolve_right
  obtain ⟨x, hx, hx'⟩ := ha
  exact fun hb ↦ disjoint_left.mp hn hx (h.inter ▸ ⟨hx', hb hx⟩)

theorem Split.nested (h : Split S C A B) (hj : Split S F D E) (hfb : Disjoint F B)
    (hbe : B ⊆ E) : D ⊆ A ∧ Disjoint D C := by
  have hn : Disjoint D B := disjoint_left.mpr fun _ hd hb ↦
    disjoint_left.mp hfb (hj.inter ▸ ⟨hd, hbe hb⟩) hb
  exact ⟨fun x hx ↦ (show x ∈ A ∪ B from h.union.symm ▸ hj.subset hx).resolve_right
    (disjoint_left.mp hn hx), hn.mono_right h.swap.into⟩

theorem Cut.inner (h : Cut π S T C A B) (hp : Sheet π)
    (hx : x ∈ A) (ht : x ∈ T) (hn : x ∉ C) :
    ∃ F D E, Cut π S T F D E ∧ D ⊆ A ∧ Disjoint D C := by
  let F := connectedComponentIn (S ∩ T) x
  have hf : Component (S ∩ T) F := component_of ⟨h.split.subset hx, ht⟩
  have hfx : x ∈ F := mem_connectedComponentIn ⟨h.split.subset hx, ht⟩
  have hd : Disjoint F C := by
    apply disjoint_left.mpr
    intro y hy hy'
    exact hn ((hf.unique h.crossing.component ⟨y, hy, hy'⟩) ▸ hfx)
  have ha := h.split.inside hf.connected.isPreconnected
    (hf.subset.trans inter_subset_left) hd ⟨x, hfx, hx⟩
  have hb : Disjoint F B := disjoint_left.mpr fun _ hy hy' ↦
    disjoint_left.mp hd hy (h.split.inter ▸ ⟨ha hy, hy'⟩)
  have hu : Crossing π S T F :=
    ⟨h.crossing.left, h.crossing.right, h.crossing.trans, hf⟩
  obtain ⟨D, E, hj⟩ := hu.cut hp
  rcases hj.split.separated h.split.right_connected.isPreconnected h.split.swap.subset hb.symm
    with he | he
  · exact ⟨F, E, D, hj.swap, h.split.nested hj.split.swap hb he⟩
  exact ⟨F, D, E, hj, h.split.nested hj.split hb he⟩

end TopologyByExample.FixedPointIndex.Cubical
