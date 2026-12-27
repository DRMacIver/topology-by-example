/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.OpenI0.Boxes
public import TopologyByExample.Theorems.OpenI0.Twist
public import TopologyByExample.Theorems.OpenI0.Finite

/-!
# Local character interpolation

A finite net for each of the missing factors partitions the tail into a
fixed number of pieces. Since the size of this partition is independent
of the final neighbourhood, one can choose the smaller neighbourhood
needed for gluing in advance.


This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section


open Metric

variable {E : Set ℤ}

theorem Raw.characters (h : Raw E) {V : Set Circle} (hv : V ∈ 𝓝 (1 : Circle)) :
    Characters (univ : Set E) V := by
  classical
  obtain ⟨m, K, hk, hi⟩ := h.interior
  obtain ⟨δ, hδ, hsize⟩ := exists_pos_mul_lt (by norm_num : 0 < (1 / 8 : ℝ)) (m * K)
  obtain ⟨J, -, hj, hcov⟩ := finite_cover_balls_of_compact
    (isCompact_univ (X := Circle)) hδ
  have : Finite J := hj.to_subtype
  have aux (z : Circle) : ∃ x : J, dist z x.val ≤ δ := by
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp (hcov (mem_univ z))
    exact ⟨⟨x, hx⟩, (mem_ball.mp hzx).le⟩
  choose near hnear using aux
  obtain ⟨W, hw, hW⟩ := union_neighborhood (E := E) hv
  obtain ⟨D, hd, hD⟩ := iUnion_neighborhood (E := E) (Fin m → J) hw
  obtain ⟨F, c, ha⟩ := localized hi hd
  let S (d : Fin m → J) := {n : E | n ∉ F ∧ ∀ i, dist (c i ^ n.val) (d i).val ≤ δ}
  have he : (univ : Set E) = (F : Set E) ∪ ⋃ d, S d := by
    refine (eq_univ_of_forall fun n ↦ ?_).symm
    by_cases hn : n ∈ F
    · exact Or.inl hn
    exact Or.inr (mem_iUnion.mpr ⟨fun i ↦ near (c i ^ n.val), hn, fun i ↦ hnear _⟩)
  rw [he]
  refine hW _ _ (characters_finite hw F.finite_toSet) (hD S fun d ↦ ?_)
  suffices Step (S d) D (m * K) from this.characters
  refine ⟨by positivity, fun f hf ↦ ?_⟩
  obtain ⟨a, hka, z, hz, he⟩ := ha (S d) (fun _ h ↦ h.1) f hf
  let b (i : Fin m) := (d i).val
  refine ⟨twist a z c b, twist_inside a b hz, twist_mass hka _ _ _, fun n hn ↦ ?_⟩
  have ht := twist_error (c := c) (d := b) hka z n.val hn.2
  exact (norm_sub_le_norm_sub_add_norm_sub _ _ _).trans
    ((add_le_add (he n hn) (ht.trans hsize.le)).trans (by norm_num))

end
end TopologyByExample.OpenI0
