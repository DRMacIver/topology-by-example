/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.Geometry
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# A Gδ diagonal from translations

The projection detects unequal abscissae and all nontrivial pairs
meeting the upper square. For two lower points over the same abscissa,
a test made in any common chart measures the same vertical distance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold

/-- Pairs with vertical distance below the threshold in some common
chart. The test is open even at the lower points. -/
def vertical (n : ℕ) : Set (Surface × Surface) :=
  ⋃ i, Prod.map (param i) (param i) ''
    {d : D × D | |height d.1.2 - height d.2.2| < 1 / ((n : ℝ) + 1)}

theorem open_vertical (n : ℕ) : IsOpen (vertical n) := by
  refine isOpen_iUnion fun i ↦
    ((embedding i).isOpenMap.prodMap (embedding i).isOpenMap) _ ?_
  exact isOpen_lt ((height.continuous.comp continuous_fst.snd).sub
    (height.continuous.comp continuous_snd.snd)).abs continuous_const

/-- The test in a common chart controls the actual vertical distance
on each lower fibre. -/
theorem vertical_distance (x y z : I) (n : ℕ)
    (h : (point true (x, y), point true (x, z)) ∈ vertical n) :
    |height y - height z| < 1 / ((n : ℝ) + 1) := by
  obtain ⟨i, ⟨⟨a, b⟩, ⟨c, d⟩⟩, hd, he⟩ := mem_iUnion.mp h
  have ha : run (face i) (a, b) = incl true (x, y) := congrArg Prod.fst he
  have hc : run (face i) (c, d) = incl true (x, z) := congrArg Prod.snd he
  have hax : a = x := congrArg (fun u ↦ u.pos.1) ha
  have hcx : c = x := congrArg (fun u ↦ u.pos.1) hc
  subst a c
  have hy : (face i x).2 b = y := congrArg (fun u ↦ u.pos.2) ha
  have hz : (face i x).2 d = z := congrArg (fun u ↦ u.pos.2) hc
  have hb : (face i x).1 = true := congrArg Space.below ha
  rw [← hy, ← hz, difference hb]
  exact hd

/-- The translated surface has a Gδ diagonal. -/
theorem gdelta : IsGδ (Set.diagonal Surface) := by
  let f := Prod.map projection projection
  have h : Set.diagonal Surface =
      f ⁻¹' Set.diagonal (I × ℝ) ∩ ⋂ n, vertical n := by
    ext ⟨p, q⟩
    constructor
    · intro he
      change p = q at he
      subst q
      obtain ⟨i, d, rfl⟩ := cover p
      refine ⟨rfl, mem_iInter.mpr fun n ↦ mem_iUnion.mpr ⟨i, (d, d), ?_, rfl⟩⟩
      change |height d.2 - height d.2| < _
      simpa using Nat.one_div_pos_of_nat (α := ℝ) (n := n)
    · rintro ⟨he, ht⟩
      change p = q
      by_contra hn
      obtain ⟨x, y, z, rfl, rfl, hyz⟩ := common_fibre he hn
      have hp := abs_pos.mpr (sub_ne_zero.mpr (height.injective.ne hyz))
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hp
      exact hn.not_ge (vertical_distance x y z n (mem_iInter.mp ht n)).le
  rw [h]
  exact (isClosed_diagonal.isGδ.preimage
    (continuous_projection.prodMap continuous_projection)).inter
      (IsGδ.iInter fun n ↦ (open_vertical n).isGδ)

end TopologyByExample.RudinDiagonal
