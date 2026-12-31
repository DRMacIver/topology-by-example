/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Tiling

/-!
# Proper discontinuity of the triangle action

Only finitely many words take a compact set to the chamber. Apply this
to both source and target to get proper discontinuity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.TriangleGroups

namespace Signature

variable (t : Signature)

private def atCorners : Set t.W := ⋃ i, (t.corner i : Set t.W)

private theorem finite_corners : t.atCorners.Finite :=
  finite_iUnion t.corner_finite

private theorem bounded_walls {x : Coord} (hx : x ∈ t.sheet) {w} (h : w ∈ t.walls x) :
    w ∈ t.atCorners := by
  obtain ⟨i, hi⟩ := t.has_positive hx
  exact mem_iUnion.mpr ⟨i, t.walls_le hi.ne' h⟩

theorem chamber_words {K : Set Coord} (hK : IsCompact K) (hk : K ⊆ t.sheet) :
    ∃ S : Set t.W, S.Finite ∧ ∀ x ∈ K, ∃ u ∈ S, t.act u x ∈ t.chamber := by
  choose w hw using fun x (hx : x ∈ K) ↦ covers (hk hx)
  let U (x : Coord) (h : x ∈ K) := (t.act (w x h)) ⁻¹' t.patch (t.act (w x h) x)
  have hU (x) (h : x ∈ K) : U x h ∈ 𝓝 x :=
    (t.continuous_act _).continuousAt.preimage_mem_nhds (t.patch_mem (hw x h).1)
  obtain ⟨s, hs⟩ := hK.elim_nhds_subcover' U hU
  refine ⟨_, t.finite_corners.image2 (· * ·)
    (s.finite_toSet.image fun x : K ↦ w x x.property), ?_⟩
  intro y hy
  obtain ⟨x, hx, hp⟩ := mem_iUnion₂.mp (hs hy)
  obtain ⟨v, hv, he⟩ := t.nearby (hw x x.property) (t.act_mem (w x x.property) (hk hy)) hp
  exact ⟨v * w x x.property,
    ⟨v, t.bounded_walls (hw x x.property).1 hv, _, ⟨x, hx, rfl⟩, rfl⟩,
    by rw [act_mul]; exact he⟩

/-- A compact subset of the sheet meets only finitely many chambers. -/
theorem finite_tiles {K : Set Coord} (hK : IsCompact K) (hk : K ⊆ t.sheet) :
    {w | ∃ x ∈ K, t.act w x ∈ t.chamber}.Finite := by
  obtain ⟨S, hS, hs⟩ := t.chamber_words hK hk
  refine (t.finite_corners.image2 (· * ·) hS).subset ?_
  rintro w ⟨x, hx, hw⟩
  obtain ⟨u, hu, he⟩ := hs x hx
  have hm : w * u⁻¹ ∈ t.walls (t.act u x) := by
    apply t.tiles he
    rwa [act_mul, act_cancel']
  exact ⟨_, t.bounded_walls he.1 hm, u, hu, inv_mul_cancel_right _ _⟩

/-- Only finitely many group elements carry a point of one compact set
into another. -/
theorem proper {K L : Set Coord} (hK : IsCompact K) (hk : K ⊆ t.sheet)
    (hL : IsCompact L) (hl : L ⊆ t.sheet) :
    {w | ∃ x ∈ K, t.act w x ∈ L}.Finite := by
  refine ((t.finite_tiles hL hl).image2 (fun v u ↦ v⁻¹ * u)
    (t.finite_tiles hK hk)).subset ?_
  rintro w ⟨x, hx, hy⟩
  obtain ⟨v, hv⟩ := covers (hl hy)
  refine ⟨v, ⟨_, hy, hv⟩, v * w, ⟨x, hx, ?_⟩, inv_mul_cancel_left _ _⟩
  rwa [act_mul]

end Signature

end TopologyByExample.TriangleGroups
