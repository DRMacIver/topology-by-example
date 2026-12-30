/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Spin
public import TopologyByExample.Theorems.HalfLineBridges.Gaps
import Mathlib.Order.Interval.Set.IsoIoo
import Mathlib.Tactic.Linarith

/-!
# Ordering the blocks within the two circles

All angles lie strictly between minus one and one. Reading them
in this order agrees with the block numbering, and every proper
initial segment meets only finitely many blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Paths

open Circles Bands

attribute [local instance] Bands.two_pos

theorem represent (v : Loop) : ∃ t ∈ Ico (-1 : ℝ) 1, (t : Loop) = v := by
  let z := AddCircle.equivIco 2 (-1) v
  exact ⟨z.val, by simpa only [show (-1 : ℝ) + 2 = 1 by norm_num] using z.property,
    AddCircle.coe_equivIco⟩

theorem increasing_right {f : ℝ → ℝ} (hf : IsOpenEmbedding f) (hi : StrictMono f)
    (a : ℝ) : map f (𝓝[>] a) = 𝓝[>] (f a) := by
  have he : f ⁻¹' Ioi (f a) = Ioi a := ext fun _ ↦ hi.lt_iff_lt
  simpa only [he] using hf.map_nhdsWithin_preimage_eq (Ioi (f a)) a

theorem increasing_left {f : ℝ → ℝ} (hf : IsOpenEmbedding f) (hi : StrictMono f)
    (a : ℝ) : map f (𝓝[<] a) = 𝓝[<] (f a) := by
  have he : f ⁻¹' Iio (f a) = Iio a := ext fun _ ↦ hi.lt_iff_lt
  simpa only [he] using hf.map_nhdsWithin_preimage_eq (Iio (f a)) a

variable {D : Type} [Countable D]

/-- The angle in the chosen interval of length two of a point of a block. -/
def angle (i : D) (s : ℝ) := coord (offset i s)

theorem angle_inside (i : D) (s : ℝ) : angle i s ∈ Ioo (-1 : ℝ) 1 :=
  (orderIsoIooNegOneOne ℝ (offset i s)).property

theorem angle_open (i : D) : IsOpenEmbedding (angle i) := by
  have h : IsOpenEmbedding coord := isOpen_Ioo.isOpenEmbedding_subtypeVal.comp
    (orderIsoIooNegOneOne ℝ).toHomeomorph.isOpenEmbedding
  exact h.comp (Homeomorph.addLeft (8 * (number i : ℝ))).isOpenEmbedding

theorem angle_mono (i : D) : StrictMono (angle i) :=
  fun _ _ h ↦ increasing (add_lt_add_right h _)

theorem angle_order {i j : D} (h : number i < number j) {s t : ℝ}
    (hs : s ≤ 4) (ht : -2 ≤ t) : angle i s < angle j t := by
  have hn : (number i : ℝ) + 1 ≤ number j := by exact_mod_cast h
  apply increasing
  unfold offset
  linarith

theorem late_angles {a : ℝ} (ha : a < 1) :
    ∃ N : ℕ, ∀ i : D, N ≤ number i → a < angle i (-2) := by
  obtain ⟨b, hb, hb'⟩ := exists_between (max_lt (show (-1 : ℝ) < 1 by norm_num) ha)
  obtain ⟨t, ht⟩ := (orderIsoIooNegOneOne ℝ).surjective
    ⟨b, (max_lt_iff.mp hb).1, hb'⟩
  have he : coord t = b := congrArg Subtype.val ht
  obtain ⟨N, hn⟩ := exists_nat_gt (t + 2)
  refine ⟨N, fun i hi ↦ (max_lt_iff.mp hb).2.trans (he.symm.trans_lt (increasing ?_))⟩
  have h' : (N : ℝ) ≤ number i := by exact_mod_cast hi
  unfold offset
  linarith [Nat.cast_nonneg (α := ℝ) (number i)]

end Paths

end TopologyByExample.HalfLineBridges
