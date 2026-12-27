/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingMoreCrowded

/-!
# Splitting nonempty basic opens

In a crowded Hausdorff space each nonempty open contains two disjoint
nonempty basic opens whose closures avoid a specified point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Topology Filter

variable {X : Type} [TopologicalSpace X] (M : Data X)

/-- Nonempty basic open sets. -/
abbrev Node := {i : M.core.base // i.val.Nonempty}

theorem has_node [Nonempty X] : Nonempty M.Node := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨V, hv, hx, _⟩ := M.core.basis.exists_subset_of_mem_open (mem_univ x) isOpen_univ
  exact ⟨⟨⟨V, hv⟩, x, hx⟩⟩

variable [T2Space X] [PerfectSpace X]

omit [T2Space X] in
private theorem second_point {V : Set X} (ho : IsOpen V) (hv : V.Nonempty) (x : X) :
    ∃ y ∈ V, y ≠ x := by
  obtain ⟨z, hz⟩ := hv
  by_cases h : z = x
  · subst z
    obtain ⟨y, hy, hne⟩ := preperfect_iff_nhds.mp ho.preperfect x hz _ (ho.mem_nhds hz)
    exact ⟨y, hy.2, hne⟩
  exact ⟨z, hz, h⟩

omit [PerfectSpace X] in
private theorem avoiding {V : Set X} (ho : IsOpen V) {x y : X} (hy : y ∈ V) (hne : y ≠ x) :
    ∃ i : M.Node, i.val.val ⊆ V ∧ x ∉ closure i.val.val := by
  obtain ⟨U, W, hu, hw, hy', hx, hd⟩ := t2_separation hne
  obtain ⟨B, hb, hp, hs⟩ := M.core.basis.exists_subset_of_mem_open
    (show y ∈ V ∩ U from ⟨hy, hy'⟩) (ho.inter hu)
  refine ⟨⟨⟨B, hb⟩, y, hp⟩, hs.trans inter_subset_left, ?_⟩
  intro hc
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff_nhds.mp hc W (hw.mem_nhds hx)
  exact disjoint_left.mp hd (hs hz').2 hz

theorem split_node (x : X) (j : M.Node) :
    ∃ f : Bool → M.Node, (∀ b, (f b).val.val ⊆ j.val.val ∧
      x ∉ closure (f b).val.val) ∧ Disjoint (f false).val.val (f true).val.val := by
  have ho := M.core.basis.isOpen j.val.property
  obtain ⟨y, hy, hn⟩ := second_point ho j.property x
  have h' : IsOpen (j.val.val \ {x}) := ho.sdiff isClosed_singleton
  obtain ⟨z, ⟨hz, hzx⟩, hzy⟩ := second_point h' ⟨y, hy, hn⟩ y
  obtain ⟨U, W, hu, hw, hy', hz', hd⟩ := t2_separation hzy.symm
  obtain ⟨A, ha, hax⟩ := M.avoiding (ho.inter hu) ⟨hy, hy'⟩ hn
  obtain ⟨B, hb, hbx⟩ := M.avoiding (ho.inter hw) ⟨hz, hz'⟩ (show z ≠ x from hzx)
  refine ⟨fun b ↦ if b then B else A, ?_, hd.mono (ha.trans inter_subset_right)
    (hb.trans inter_subset_right)⟩
  rintro (_ | _)
  · exact ⟨ha.trans inter_subset_left, hax⟩
  exact ⟨hb.trans inter_subset_left, hbx⟩

end TopologyByExample.EscapingTraces.Data
