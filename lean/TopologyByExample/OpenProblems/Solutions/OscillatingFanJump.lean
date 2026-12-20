/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Topology.Algebra.Order.Floor

/-!
# Countably many holes in every vertical line of a Cantor strip

Delete rational fractional linear images of both ends of the jumps of a monotone
function, allowing arbitrary finite changes of the binary coordinates. Each deletion
has closed graph. Over any open window of labels these graphs have jumps, which
will prevent them from supporting a separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Function
open scoped symmDiff
open TopologyByExample.PolishBiconnectedVL

namespace TopologyByExample.OpenProblems.Solutions.OscillatingFan

noncomputable section

/-- Change the bits of a Cantor label at a finite set of positions. -/
@[expose] public def flipAt (s : Finset ℕ) (p : Cantor) : Cantor :=
  fun i ↦ if i ∈ s then !p i else p i

private theorem flip_cont (s : Finset ℕ) : Continuous (flipAt s) := by
  apply continuous_pi
  intro i
  by_cases h : i ∈ s
  · simpa only [flipAt, h, ↓reduceIte, Function.comp_def] using
      (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply i (A := fun _ ↦ Bool))
  · simpa only [flipAt, h, ↓reduceIte] using continuous_apply i (A := fun _ ↦ Bool)

private theorem flip_flip (s : Finset ℕ) (p : Cantor) : flipAt s (flipAt s p) = p := by
  funext i
  by_cases h : i ∈ s <;> simp [flipAt, h]

private theorem flip_comp (s r : Finset ℕ) (p : Cantor) :
    flipAt s (flipAt r p) = flipAt (s ∆ r) p := by
  funext i
  by_cases h : i ∈ s <;> by_cases k : i ∈ r <;> simp [flipAt, Finset.mem_symmDiff, h, k]

private def lo (p : Cantor) := jumpL 0 p + cantorOrderVal p
private def hi (p : Cantor) := jumpU 0 p + cantorOrderVal p

private def Ends (p : Cantor) (z : ℝ) := z = lo p ∨ z = hi p

private theorem ends_bounds {p : Cantor} {z : ℝ} (h : Ends p z) :
    lo p ≤ z ∧ z ≤ hi p := by
  have hm : lo p ≤ hi p := add_le_add_left (jumpL_le_jumpU 0 p) _
  rcases h with rfl | rfl <;> exact ⟨by first | exact hm | exact le_rfl,
    by first | exact hm | exact le_rfl⟩

private theorem ends_gap {p q : Cantor} (h : cantorLt p q) : hi p < lo q :=
  add_lt_add_of_le_of_lt (jumpU_le_jumpL_of_lt 0 h) (cantorLt_iff_orderVal_lt.mp h)

private theorem ends_unique {p q : Cantor} {z : ℝ} (h : Ends p z) (k : Ends q z) : p = q := by
  apply cantorOrderVal_injective
  rcases lt_trichotomy (cantorOrderVal p) (cantorOrderVal q) with a | a | a
  · exact ((ends_gap (cantorLt_iff_orderVal_lt.mpr a)).not_ge
      ((ends_bounds k).1.trans (ends_bounds h).2)).elim
  · exact a
  · exact ((ends_gap (cantorLt_iff_orderVal_lt.mpr a)).not_ge
      ((ends_bounds h).1.trans (ends_bounds k).2)).elim

private theorem ends_closed : IsClosed {w : Cantor × ℝ | Ends w.1 w.2} := by
  apply isClosed_of_closure_subset
  rintro ⟨p, z⟩ h
  have hsub : {w : Cantor × ℝ | Ends w.1 w.2} ⊆
      (fun w : Cantor × ℝ ↦ (w.1, w.2 - cantorOrderVal w.1)) ⁻¹' HSet 0 := by
    rintro ⟨q, y⟩ hy
    obtain ⟨hl, hu⟩ := ends_bounds hy
    exact ⟨le_sub_iff_add_le.mpr hl, sub_le_iff_le_add.mpr hu⟩
  have hz : jumpL 0 p ≤ z - cantorOrderVal p ∧ z - cantorOrderVal p ≤ jumpU 0 p :=
    closure_minimal hsub ((isClosed_HSet 0).preimage
      (continuous_fst.prodMk (continuous_snd.sub (continuous_cantorOrderVal.comp
        continuous_fst)))) h
  change Ends p z
  by_contra hn
  have hl := lt_of_le_of_ne (le_sub_iff_add_le.mp hz.1)
    (show lo p ≠ z from fun e ↦ hn (.inl e.symm))
  have hu := lt_of_le_of_ne (sub_le_iff_le_add.mp hz.2)
    (show z ≠ hi p from fun e ↦ hn (.inr e))
  obtain ⟨⟨q, y⟩, ⟨-, hy⟩, he⟩ := mem_closure_iff.mp h
    (univ ×ˢ Ioo (lo p) (hi p)) (isOpen_univ.prod isOpen_Ioo) ⟨trivial, hl, hu⟩
  change Ends q y at he
  change y ∈ Ioo (lo p) (hi p) at hy
  rcases lt_trichotomy (cantorOrderVal p) (cantorOrderVal q) with a | a | a
  · exact hy.2.not_ge ((ends_gap (cantorLt_iff_orderVal_lt.mpr a)).le.trans (ends_bounds he).1)
  · obtain rfl := cantorOrderVal_injective a
    exact he.elim hy.1.ne' hy.2.ne
  · exact hy.1.not_ge ((ends_bounds he).2.trans (ends_gap (cantorLt_iff_orderVal_lt.mpr a)).le)

private def Box := Icc (0 : ℝ) 2

private instance : CompactSpace Box := isCompact_iff_compactSpace.mp isCompact_Icc

private theorem ends_box {p : Cantor} {z : ℝ} (h : Ends p z) : z ∈ Box := by
  have hm := ends_bounds h
  unfold lo hi jumpL jumpU at hm
  simp only [jumpOffset_zero, jumpScale, zero_add, one_mul] at hm
  constructor <;> linarith [baseL_nonneg 0 p, baseU_le_one 0 p,
    cantorOrderVal_nonneg p, cantorOrderVal_le_one p]

private abbrev Matrix := {m : ℚ × ℚ × ℚ × ℚ // m.1 * m.2.2.2 ≠ m.2.1 * m.2.2.1}

private def Rel (m : Matrix) (t z : ℝ) : Prop :=
  (m.val.1 * z + m.val.2.1) * t + (m.val.2.2.1 * z + m.val.2.2.2) = 0

private theorem rel_closed (m : Matrix) : IsClosed {x : ℝ × ℝ | Rel m x.1 x.2} := by
  unfold Rel
  exact isClosed_eq (by fun_prop) continuous_const

private theorem rel_t {m : Matrix} {t u z : ℝ} (h : Rel m t z) (k : Rel m u z) :
    t = u := by
  obtain ⟨⟨a, b, c, d⟩, hm⟩ := m
  change a * d ≠ b * c at hm
  have hd : (a : ℝ) * d ≠ b * c := by exact_mod_cast hm
  change (a * z + b) * t + (c * z + d) = 0 at h
  change (a * z + b) * u + (c * z + d) = 0 at k
  apply mul_left_cancel₀ (show (a : ℝ) * z + b ≠ 0 from ?_)
  · linarith
  intro e
  rw [e, zero_mul, zero_add] at h
  exact hd (by linear_combination (a : ℝ) * h - (c : ℝ) * e)

private theorem rel_z {m : Matrix} {t z w : ℝ} (h : Rel m t z) (k : Rel m t w) :
    z = w := by
  obtain ⟨⟨a, b, c, d⟩, hm⟩ := m
  change a * d ≠ b * c at hm
  have hd : (a : ℝ) * d ≠ b * c := by exact_mod_cast hm
  change (a * z + b) * t + (c * z + d) = 0 at h
  change (a * w + b) * t + (c * w + d) = 0 at k
  have hn : (a : ℝ) * t + c ≠ 0 := by
    intro e
    have e' : (b : ℝ) * t + d = 0 := by linear_combination h - z * e
    exact hd (by linear_combination (a : ℝ) * e' - (b : ℝ) * e)
  apply mul_left_cancel₀ hn
  linear_combination h - k

private def Hole (s : Finset ℕ) (m : Matrix) (p : Cantor) (t : ℝ) :=
  ∃ z : ℝ, Ends (flipAt s p) z ∧ Rel m t z

private theorem proj_closed {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace Y] {P : X → Y → Prop} (h : IsClosed {w : X × Y | P w.1 w.2}) :
    IsClosed {x | ∃ y, P x y} := by
  convert isClosedMap_fst_of_compactSpace _ h using 1
  ext x
  simp

private theorem hole_closed (s : Finset ℕ) (m : Matrix) :
    IsClosed {w : Cantor × ℝ | Hole s m w.1 w.2} := by
  have he : {w : Cantor × ℝ | Hole s m w.1 w.2} =
      {w : Cantor × ℝ | ∃ z : Box, Ends (flipAt s w.1) z.val ∧ Rel m w.2 z.val} := by
    ext w
    exact ⟨fun ⟨z, hz, hr⟩ ↦ ⟨⟨z, ends_box hz⟩, hz, hr⟩, fun ⟨z, hz, hr⟩ ↦ ⟨z, hz, hr⟩⟩
  rw [he]
  apply proj_closed
  exact (ends_closed.preimage (((flip_cont s).comp continuous_fst.fst).prodMk
    (continuous_subtypeVal.comp continuous_snd))).inter
    ((rel_closed m).preimage (continuous_fst.snd.prodMk
      (continuous_subtypeVal.comp continuous_snd)))

private def Safe (p : Cantor) (t : ℝ) := ∀ s m, ¬Hole s m p t

private theorem bad_countable (p : Cantor) : {t | ¬Safe p t}.Countable := by
  have hs (z : ℝ) (m : Matrix) : {t | Rel m t z}.Countable :=
    (show {t | Rel m t z}.Subsingleton from fun _ h _ h' ↦ rel_t h h').countable
  refine (countable_iUnion fun s : Finset ℕ ↦ countable_iUnion fun m : Matrix ↦
    (hs (lo (flipAt s p)) m).union (hs (hi (flipAt s p)) m)).mono ?_
  intro t h
  by_contra hn
  apply h
  rintro s m ⟨z, hz, he⟩
  apply hn
  apply mem_iUnion₂.mpr
  refine ⟨s, m, ?_⟩
  rcases hz with rfl | rfl
  · exact Or.inl he
  · exact Or.inr he

private theorem safe_label : ∃ p, Safe p 1 := by
  have hc (s : Finset ℕ) (m : Matrix) : {p | Hole s m p 1}.Countable := by
    apply Set.Subsingleton.countable
    rintro p ⟨z, hz, hr⟩ q ⟨w, hw, hu⟩
    obtain rfl := rel_z hr hu
    simpa only [flip_flip] using congrArg (flipAt s) (ends_unique hz hw)
  by_contra! hn
  apply uncountable_cylinder []
  refine (countable_iUnion fun s ↦ countable_iUnion (hc s)).mono ?_
  intro p _
  by_contra h
  exact hn p (fun s m hm ↦ h (mem_iUnion₂.mpr ⟨s, m, hm⟩))

private theorem hole_dense (p : Cantor) {x y : ℝ} (h : x < y) :
    ∃ t ∈ Ioo x y, ¬Safe p t := by
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
  obtain ⟨r, hr, hr'⟩ := exists_rat_btwn hq'
  let e := (r - q) / 3
  have he : (0 : ℚ) < e := by
    have hqr : q < r := by exact_mod_cast hr
    unfold e
    linarith
  let z := lo p
  have hz : Ends p z := Or.inl rfl
  have hb : z ∈ Icc (0 : ℝ) 2 := ends_box hz
  have h0 : 0 < (e : ℝ) := by exact_mod_cast he
  have he' : (e : ℝ) = (r - (q : ℝ)) / 3 := by unfold e; push_cast; rfl
  refine ⟨q + (e : ℝ) * z, ⟨by nlinarith [hb.1], by nlinarith [hb.2]⟩, ?_⟩
  intro hs
  let m : Matrix := ⟨(0, 1, -e, -q), by
    simp only [mul_neg, zero_mul, neg_zero, one_mul, ne_eq, zero_eq_neg]
    exact he.ne'⟩
  apply hs ∅ m
  refine ⟨z, ?_, ?_⟩
  · rw [show flipAt ∅ p = p by funext i; simp [flipAt]]
    exact hz
  · simp only [Rel, m]
    push_cast
    ring

private theorem rel_inv {t z : ℝ} (ht : t ≠ 0) (q r : ℚ) (hq : q ≠ 0)
    (m : Matrix) (h : Rel m (q / t + r) z) : ∃ n : Matrix, Rel n t z := by
  obtain ⟨⟨a, b, c, d⟩, hm⟩ := m
  change a * d ≠ b * c at hm
  refine ⟨⟨(a * r + c, b * r + d, a * q, b * q), ?_⟩, ?_⟩
  · change (a * r + c) * (b * q) ≠ (b * r + d) * (a * q)
    intro he
    apply hm
    apply mul_right_cancel₀ hq
    linear_combination -he
  · change (a * z + b) * (q / t + r) + (c * z + d) = 0 at h
    simp only [Rel]
    push_cast
    field_simp at h
    linear_combination h

end

end TopologyByExample.OpenProblems.Solutions.OscillatingFan
