/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointLate
public import Mathlib.Topology.Separation.Hausdorff

/-!
# A local trapping condition for bounded-memory blocks

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} [TopologicalSpace X]

/-- Every point belongs to one fixed bound throughout a neighbourhood. -/
def Bounds.Traps (B : Bounds X) : Prop :=
  ∀ x, ∃ i : ℕ, {y | x ∈ B.atPoint i y} ∈ 𝓝 x

namespace Blocks

variable {s : Strategy X} [T2Space X] [WeaklyLocallyCompactSpace X]

/-- Otherwise a legal play could repeatedly return to a compact
neighbourhood without ever forbidding its centre. -/
theorem traps (d : Blocks s) (hw : s.Wins) : d.toBounds.Traps := by
  intro x
  by_contra! hn
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  have h0 : x ∉ s.spent [] := by
    intro he
    apply hn 0
    exact mem_of_superset univ_mem fun y _ ↦ d.covers _ _ he
  let A := {h : List X // d.state h ∧ x ∉ s.spent h}
  let a : A := ⟨[], d.start, h0⟩
  apply hw.no_visits hk a Subtype.val (fun b ↦ d.legal b.val b.property.1)
  intro b
  obtain ⟨i, hi⟩ := d.step b.val b.property.1
  have hv : K \ s.spent b.val ∈ 𝓝 x :=
    inter_mem hx ((s.spent_compact b.val).isClosed.isOpen_compl.mem_nhds b.property.2)
  have he : ∃ y ∈ K \ s.spent b.val, x ∉ d.atPoint i y := by
    by_contra! hr
    exact hn i (mem_of_superset hv hr)
  obtain ⟨y, hy, he⟩ := he
  obtain ⟨l, hl, hp, hs⟩ := hi y hy.2
  exact ⟨y, hy.1, ⟨l, hl, fun hm ↦ (hs hm).elim b.property.2 he⟩, hp⟩

end Blocks

theorem Strategy.Wins.bounds [T2Space X] [WeaklyLocallyCompactSpace X]
    {s : Strategy X} (hw : s.Wins) : ∃ B : Bounds X, B.Late ∧ B.Traps := by
  by_cases hc : IsCompact (univ : Set X)
  · refine ⟨⟨fun _ _ ↦ univ, fun _ _ ↦ hc⟩, ?_, fun _ ↦ ⟨0, univ_mem⟩⟩
    intro p hp
    exact (hp 0 0 le_rfl 1 zero_lt_one (mem_univ _)).elim
  obtain ⟨d⟩ := hw.blocks hc
  exact ⟨d.toBounds, d.late hw, d.traps hw⟩

end TopologyByExample.CompactPoint
