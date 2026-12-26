/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Blocks
public import TopologyByExample.Spaces.PengWuPowers.Multipliers

/-!
# The additive subgroup for the power threshold

Take all finite sums of selected columns multiplied by members of the countable family.
Every word vanishes on a final segment. A countable set of words therefore misses a
nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

namespace Blocks

variable {n : ℕ} (B : Blocks n)

/-- Columns selected in the separated blocks. -/
def selected : Set Ω := {b | ∃ ξ j, B.idx ξ j = b}

/-- All finite sums of selected columns with coefficients from the dense family.
The coefficient function may be evaluated over any larger finite support. -/
def group : AddSubgroup (Ω → ℝ) where
  carrier := {x | ∃ (s : Finset Ω) (f : Ω → coeff), (∀ b ∈ s, b ∈ B.selected) ∧
    ∀ t : Finset Ω, s ⊆ t → ∀ a, x a = ∑ b ∈ t, column n b a * (f b).val a}
  zero_mem' := ⟨∅, 0, by simp⟩
  add_mem' := by
    rintro x y ⟨s, f, hs, hx⟩ ⟨t, g, ht, hy⟩
    refine ⟨s ∪ t, f + g, ?_, fun u hu a ↦ ?_⟩
    · intro b hb
      exact (Finset.mem_union.mp hb).elim (hs b) (ht b)
    · rw [Pi.add_apply, hx u (Finset.subset_union_left.trans hu),
        hy u (Finset.subset_union_right.trans hu), ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun b _ ↦ (mul_add _ _ _).symm
  neg_mem' := by
    rintro x ⟨s, f, hs, hx⟩
    refine ⟨s, -f, hs, fun t ht a ↦ ?_⟩
    rw [Pi.neg_apply, hx _ ht, ← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun b _ ↦ (mul_neg _ _).symm

/-- Every scaled column from a chosen block lies in the group. -/
def scaled (ξ : Ω) (j : Fin (n + 1)) (c : coeff) : B.group := by
  let b := B.idx ξ j
  refine ⟨fun a ↦ column n b a * c.val a, {b}, fun z ↦ if z = b then c else 0,
    ?_, fun t ht a ↦ ?_⟩
  · intro z hz
    rw [Finset.mem_singleton.mp hz]
    exact ⟨ξ, j, rfl⟩
  · rw [Finset.sum_eq_single_of_mem b (ht (Finset.mem_singleton_self _))]
    · simp only [↓reduceIte]
    · intro z _ hz
      simp [hz]

/-- An unscaled column. -/
def point (ξ : Ω) (j : Fin (n + 1)) : B.group := B.scaled ξ j unit

theorem point_apply (ξ : Ω) (j : Fin (n + 1)) (a : Ω) :
    (B.point ξ j).val a = column n (B.idx ξ j) a := mul_one _

theorem bounded (x : B.group) : ∃ b, ∀ a ≥ b, x.val a = 0 := by
  obtain ⟨s, _, _, hx⟩ := x.property
  refine ⟨s.sup id, fun a ha ↦ ?_⟩
  rw [hx s le_rfl]
  refine Finset.sum_eq_zero fun b hb ↦ ?_
  rw [column_eq n (show b ≤ a from (Finset.le_sup (f := id) hb).trans ha), zero_mul]

theorem not_separable : ¬SeparableSpace B.group := by
  intro h
  obtain ⟨D, hd, hdense⟩ := h.exists_countable_dense
  choose f hf using B.bounded
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hd.image f)
  have ho : IsOpen {x : B.group | x.val a ≠ 0} :=
    isOpen_ne_fun ((continuous_apply a).comp continuous_subtypeVal) continuous_const
  have hn : (B.point a 0).val a ≠ 0 := by
    rw [point_apply]
    exact column_ne _ ((B.high a).trans (B.lt a 0))
  obtain ⟨x, hx, hxd⟩ := hdense.inter_open_nonempty _ ho ⟨B.point a 0, hn⟩
  exact hx (hf x a (ha (mem_image_of_mem f hxd)))

end Blocks

end TopologyByExample.PengWuPowers
