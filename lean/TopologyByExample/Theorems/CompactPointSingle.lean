/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointPointFinite
public import TopologyByExample.Theorems.CompactPointTactics

/-!
# The local neighbourhood test for a single compact-valued map

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} [TopologicalSpace X] {R : X → Set X}

theorem rule_reply (hc : ∀ x, IsCompact (R x)) (h : List X) (y : X) :
    (rule hc).reply (h ++ [y]) = R y := by
  simp [Strategy.reply, Strategy.recent, rule]

theorem Sparse.traps [WeaklyLocallyCompactSpace X] [T2Space X]
    (hs : Sparse R) (hc : ∀ x, IsCompact (R x)) (x : X) : {y | x ∈ R y} ∈ 𝓝 x := by
  let d : Blocks (rule hc) := {
    atPoint := fun _ ↦ R
    compact := fun _ ↦ hc
    state := (rule hc).Legal
    start := (rule hc).legal_nil
    legal := fun _ h ↦ h
    covers := by
      intro i y
      rw [Strategy.spent_nil]
      exact empty_subset _
    step := by
      intro h hl
      refine ⟨0, fun y hy ↦ ⟨h ++ [y], (rule hc).legal_append hl hy, List.prefix_refl _, ?_⟩⟩
      rw [Strategy.spent_append, rule_reply] }
  obtain ⟨_, ht⟩ := d.traps (hs.wins hc) x
  exact ht

theorem Sparse.point_finite [WeaklyLocallyCompactSpace X] [T2Space X]
    (hs : Sparse R) (hc : ∀ x, IsCompact (R x)) {U : X → Set X}
    (ho : ∀ x, IsOpen (U x)) (hu : ∀ x, x ∈ U x) :
    ∃ F : Set (Set X), (∀ V ∈ F, IsOpen V ∧ ∃ x, V ⊆ U x) ∧
      ⋃₀ F = univ ∧ ∀ y, {V ∈ F | y ∈ V}.Finite := by
  choose C hk hm using fun x : X ↦ exists_compact_mem_nhds x
  let B : Bounds X := ⟨fun _ y ↦ R y ∪ C y, fun _ y ↦ (hc y).union (hk y)⟩
  have hl : B.Late := by
    intro p hp K hK
    exact (hs p (fun i j hij hy ↦ hp i 0 (Nat.zero_le _) j hij (Or.inl hy))).finite hK
  choose V hv hv' hx using fun x ↦ mem_nhds_iff.mp
    (inter_mem ((ho x).mem_nhds (hu x)) (inter_mem (hm x) (hs.traps hc x)))
  obtain ⟨F, hf, he⟩ := Bounds.point_finite hl hv' hx
    (fun x _ hy ↦ Or.inr (hv x hy).2.1) fun x _ hy ↦ Or.inl (hv x hy).2.2
  refine ⟨F, ?_, he⟩
  intro W hw
  obtain ⟨hw', x, h⟩ := hf W hw
  exact ⟨hw', x, h.trans ((hv x).trans inter_subset_left)⟩

end TopologyByExample.CompactPoint
