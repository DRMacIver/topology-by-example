/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.CantorScheme
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Tactic.Linarith

/-!
# Splitting a closed set with uncountable image

A countable base discards all values obtained only in neighbourhoods
with countable image. Two remaining distinct values yield disjoint
image neighbourhoods and arbitrarily small closed pieces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Metric

variable {X Y : Type*} [MetricSpace X] [SecondCountableTopology X]
  [TopologicalSpace Y] [T2Space Y] {g : X → Y}

/-- A closed piece on which the image is still uncountable. -/
structure Piece (g : X → Y) where
  /-- Source closed set. -/
  carrier : Set X
  closed : IsClosed carrier
  large : ¬(g '' carrier).Countable

namespace Piece

variable (K : Piece g)

/-- Points around which no neighbourhood accounts for only countably
many values. -/
def core : Set X :=
  {x | x ∈ K.carrier ∧ ∀ W ∈ 𝓝 x, ¬(g '' (K.carrier ∩ W)).Countable}

omit [T2Space Y] [TopologicalSpace Y] in
theorem core_large : ¬(g '' K.core).Countable := by
  intro h
  obtain ⟨B, hb, -, hB⟩ := exists_countable_basis X
  let C := {U ∈ B | (g '' (K.carrier ∩ U)).Countable}
  have hc : C.Countable := hb.mono (fun _ hu ↦ hu.1)
  have hm : (⋃ U ∈ C, g '' (K.carrier ∩ U)).Countable :=
    hc.biUnion fun _ hu ↦ hu.2
  apply K.large
  apply (h.union hm).mono
  rintro _ ⟨x, hx, rfl⟩
  by_cases hn : x ∈ K.core
  · exact Or.inl (mem_image_of_mem _ hn)
  have hh : ¬∀ W ∈ 𝓝 x, ¬(g '' (K.carrier ∩ W)).Countable := fun ht ↦ hn ⟨hx, ht⟩
  push Not at hh
  obtain ⟨W, hw, hw'⟩ := hh
  obtain ⟨V, hv, hx', hs⟩ := hB.mem_nhds_iff.mp hw
  have hv' : V ∈ C := ⟨hv, hw'.mono (image_mono (inter_subset_inter_right _ hs))⟩
  exact Or.inr (mem_iUnion₂.mpr ⟨V, hv', x, ⟨hx, hx'⟩, rfl⟩)

omit [SecondCountableTopology X] [T2Space Y] in
theorem shrink (hg : Continuous g) {x : X} (hx : x ∈ K.core)
    {U : Set Y} (hu : U ∈ 𝓝 (g x)) {ε : ℝ} (hε : 0 < ε) :
    ∃ L : Piece g, L.carrier ⊆ K.carrier ∧ ediam L.carrier ≤ ENNReal.ofReal ε ∧
      g '' L.carrier ⊆ U := by
  obtain ⟨r, hr, hs⟩ := nhds_basis_closedBall.mem_iff.mp (hg.continuousAt hu)
  let b := min r (ε / 2)
  have hb : 0 < b := lt_min hr (half_pos hε)
  refine ⟨⟨_, K.closed.inter isClosed_closedBall, hx.2 _ (closedBall_mem_nhds x hb)⟩,
    inter_subset_left, ?_, image_subset_iff.mpr (inter_subset_right.trans
      ((closedBall_subset_closedBall (min_le_left _ _)).trans hs))⟩
  apply ediam_le_of_forall_dist_le
  intro y hy z hz
  have hy' : dist y x ≤ b := hy.2
  have hz' : dist z x ≤ b := hz.2
  linarith [dist_triangle_right y z x, show b ≤ ε / 2 from min_le_right _ _]

theorem split (hg : Continuous g) {ε : ℝ} (hε : 0 < ε) :
    ∃ L : Bool → Piece g, (∀ b, (L b).carrier ⊆ K.carrier) ∧
      (∀ b, ediam (L b).carrier ≤ ENNReal.ofReal ε) ∧
      Disjoint (g '' (L false).carrier) (g '' (L true).carrier) := by
  have hn : ¬(g '' K.core).Subsingleton := fun h ↦ K.core_large h.countable
  obtain ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, h⟩ := not_subsingleton_iff.mp hn
  obtain ⟨U, V, ho, ho', hx', hy', hd⟩ := t2_separation h
  obtain ⟨P, hp, hp', hu⟩ := K.shrink hg hx (ho.mem_nhds hx') hε
  obtain ⟨Q, hq, hq', hv⟩ := K.shrink hg hy (ho'.mem_nhds hy') hε
  refine ⟨fun b ↦ if b then Q else P, ?_, ?_, hd.mono hu hv⟩
  · rintro (_ | _)
    · exact hp
    exact hq
  rintro (_ | _)
  · exact hp'
  exact hq'

end Piece

end TopologyByExample.JonesGraph
