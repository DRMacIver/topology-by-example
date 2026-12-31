/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Join

/-!
# Realising the normal of an active plane

Each coordinate on which the mask depends is the normal of a
quadrant in the wall, even after cutting by an independent mask.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mask

open Function

variable {f g : Mask} {p b c : Bits} {d e : Dir} {i j k : Axis}

theorem uses.panel (h : f.uses i) (ha : f.apart g) (hm : g.meets center) :
    ∃ b, f.piece g (quad i b) := by
  classical
  obtain ⟨c, -, hc⟩ := hm
  obtain ⟨a, t, ht, hu⟩ := h
  let b : Bits := fun i ↦ if f.uses i then a i else c i
  have hf : f.wall (quad i a) :=
    ⟨⟨_, quad_part.mpr (fun _ _ ↦ rfl), ht⟩,
      ⟨_, quad_part.mpr (fun _ hj ↦ update_of_ne hj ..), hu⟩⟩
  refine ⟨b, (wall_congr ?_).mp hf, ⟨_, quad_part.mpr (fun _ _ ↦ rfl), (agrees ?_).mp hc⟩⟩
  · intro j hj
    by_cases hji : j = i
    · subst j
      rw [quad_self, quad_self]
    rw [quad_other hji, quad_other hji]
    exact congrArg some (ite_eq_left hj).symm
  intro j hj
  exact (ite_eq_right (ha.symm hj)).symm

theorem piece.sector (h : f.piece g center) (ha : f.apart g) :
    ∃ d, IsQuad d ∧ f.piece g d := by
  obtain ⟨i, hi, -⟩ := h.1.free
  obtain ⟨b, hb⟩ := hi.panel ha h.2
  exact ⟨_, ⟨i, b, rfl⟩, hb⟩

theorem apart.singleton (ha : f.apart g) (hf : f.wall center) (hg : g.wall center) :
    (∃ i, f.uses i ∧ ∀ j, f.uses j → j = i) ∨ (∃ i, g.uses i ∧ ∀ j, g.uses j → j = i) := by
  obtain ⟨i, hi, -⟩ := hf.free
  obtain ⟨j, hj, -⟩ := hg.free
  by_cases ht : ∀ k, f.uses k → k = i
  · exact .inl ⟨i, hi, ht⟩
  push Not at ht
  obtain ⟨k, hk, hki⟩ := ht
  have h : Tri k i j := ⟨hki, fun e ↦ ha hk (e.symm ▸ hj), fun e ↦ ha hi (e.symm ▸ hj)⟩
  refine .inr ⟨j, hj, fun l hl ↦ ?_⟩
  rcases h.covers l with rfl | rfl | rfl
  · exact (ha hk hl).elim
  · exact (ha hi hl).elim
  rfl

theorem uses.singleton (hi : f.uses i) (h : ∀ j, f.uses j → j = i) :
    f.wall d ↔ d i = none := by
  constructor
  · intro hw
    obtain ⟨j, hj, he⟩ := hw.free
    exact h _ hj ▸ he
  intro hd
  exact (wall_congr fun j hj ↦ by rw [h _ hj]; exact hd).mpr (wall.of_uses hi)

end TopologyByExample.FixedPointIndex.Cubical.Mask
