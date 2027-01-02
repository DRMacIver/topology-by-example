/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.PacketScott.Grid
public import TopologyByExample.Spaces.OmegaOne

/-!
# The ranks and widths for sparse packets

An ordinal records a bound on the earlier entries. A second ordinal
will index a covering family of functions, and the natural number
stores an extra tag. All three together require only ℵ₁ ranks.

The masks and ordinal bounds are from TopologyByExample.Spaces.HeOrder.
The arithmetic for the slack between exponents adapts HeCompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.PacketScott

open He
open scoped Ordinal

theorem prod_small {A B : Type} (a : #A ≤ 𝔠) (b : #B ≤ 𝔠) : #(A × B) ≤ 𝔠 := by
  rw [mk_prod, lift_id, lift_id]
  exact (show #A * #B ≤ 𝔠 * 𝔠 by gcongr).trans_eq continuum_mul_self


/-- The first coordinate controls growth. The last two can code
a member of an ℵ₁-sized family and a natural number. -/
abbrev Level := OmegaOne ×ₗ (OmegaOne ×ₗ ℕ)

/-- Construct a level from its three coordinates. -/
def address (a b : OmegaOne) (n : ℕ) : Level := toLex (a, toLex (b, n))

theorem address_eq {a b c d : OmegaOne} {m n : ℕ} (he : address a b m = address c d n) :
    a = c ∧ b = d ∧ m = n :=
  ⟨(Prod.mk.inj (congrArg ofLex he)).1, Prod.mk.inj
    (congrArg ofLex (Prod.mk.inj (congrArg ofLex he)).2)⟩

theorem level_card : #Level = ℵ₁ := by
  change #(OmegaOne × (OmegaOne × ℕ)) = ℵ₁
  simp [OmegaOne, Cardinal.mul_eq_left, Cardinal.mul_eq_self]

theorem level_small : #Level ≤ 𝔠 :=
  level_card.trans_le (aleph_one_le_iff.mpr aleph0_lt_continuum)

theorem level_later (u : ℕ → Level) : ∃ a, ∀ n, u n < a := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    (countable_range fun n ↦ (ofLex (u n)).1)
  obtain ⟨a, ha⟩ := exists_gt b
  exact ⟨address a ⊥ 0, fun n ↦ Prod.Lex.lt_iff.mpr
    (Or.inl ((hb (mem_range_self n)).trans_lt ha))⟩

/-- Encode an entire cell into the rational coordinate of He’s arrays. -/
def loc (c : Cell) : ℚ := (Encodable.encode c : ℚ)

theorem loc_inj : Function.Injective loc :=
  fun _ _ h ↦ Encodable.encode_injective (Nat.cast_injective (R := ℚ) h)

/-- Two extra tests are useful in the finite-tree application.
Their coordinates are kept disjoint from the masks in He's bound. -/
def index (c : Cell) (j k : ℕ) : Coord :=
  (if j < 2 then -1 else loc c, if j < 2 then Encodable.encode (c, j) else j - 2, k)

theorem index_inj : Function.Injective (fun i : Cell × ℕ × ℕ ↦ index i.1 i.2.1 i.2.2) := by
  rintro ⟨c, j, k⟩ ⟨d, l, m⟩ h
  have hn (x : Cell) : 0 ≤ loc x := Nat.cast_nonneg _
  by_cases hj : j < 2 <;> by_cases hl : l < 2 <;>
    simp only [index, hj, hl, ↓reduceIte, Prod.mk.injEq, true_and, eq_self] at h
  · obtain ⟨e, rfl⟩ := h
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Encodable.encode_injective e)
    rfl
  · linarith [h.1, hn d]
  · linarith [h.1, hn c]
  obtain ⟨h, e, rfl⟩ := h
  obtain rfl := loc_inj h
  obtain rfl : j = l := by omega
  rfl

/-- A representative for each letter at the given coordinate. -/
def representative (k : ℕ) (x : Letter k) : Level := address ⊥ ⊥ x.val

theorem representative_inj (k : ℕ) : Function.Injective (representative k) :=
  fun _ _ h ↦ Fin.ext (address_eq h).2.2

/-- Both colour tests on the same rank give the same answer. -/
def colour (k : ℕ) : Level → Letter k := by
  have : Nonempty (Letter k) := ⟨⟨0, by positivity⟩⟩
  exact Function.invFun (representative k)

theorem colour_rep {k : ℕ} (x : Letter k) : colour k (representative k x) = x :=
  Function.leftInverse_invFun (representative_inj k) x

/-- A countable array of masks. -/
abbrev Masks := ℕ → Mask

/-- Every entry respects the exponential width bound at that coordinate. -/
def Size (r : ℝ) (c : Cell) (g : Masks) :=
  ∀ j k, (g j k).card ≤ width r (weight (index c j k))

theorem size_mono {r s : ℝ} {c : Cell} {g : Masks} (h : r ≤ s) (hg : Size r c g) :
    Size s c g := fun j k ↦ (hg j k).trans (width_mono h _)

/-- A witnessing array for one row. -/
structure Rule where
  /-- The sets of available letters. -/
  g : Masks

/-- How many additional narrow masks fit alongside the limiting one. -/
def cost (s : ℚ) (i : He.Coord) := width (He.u s - He.p s) (He.weight i) - 1

theorem finite_cost (s : ℚ) (n : ℕ) : {i | cost s i ≤ n}.Finite := by
  have hp := sub_pos.mpr (He.p_lt s)
  obtain ⟨m, hm⟩ := exists_nat_gt (((n : ℝ) + 2) / (He.u s - He.p s))
  apply (He.finite_weight m).subset
  intro i hi
  change He.weight i ≤ m
  by_contra! h
  have he : n + 2 ≤ ⌊(He.u s - He.p s) * He.weight i⌋₊ := by
    apply Nat.le_floor
    push_cast
    rw [mul_comm]
    exact ((div_lt_iff₀ hp).mp hm).le.trans
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr h.le) hp.le)
  change 2 ^ ⌊(He.u s - He.p s) * He.weight i⌋₊ - 1 ≤ n at hi
  have := @Nat.lt_two_pow_self ⌊(He.u s - He.p s) * He.weight i⌋₊
  omega

theorem enough (s : ℚ) (i : He.Coord) :
    (cost s i + 1) * width (He.p s) (He.weight i) ≤ width (He.u s) (He.weight i) := by
  have hp : 0 ≤ He.p s := by linarith [He.p_low s, He.ε_pos]
  have h := He.width_mul (sub_nonneg.mpr (He.p_lt s).le) hp (He.weight i)
  rw [sub_add_cancel] at h
  apply le_trans _ h
  apply Nat.mul_le_mul_right
  exact (Nat.sub_add_cancel (show 1 ≤ width (He.u s - He.p s) (He.weight i) by
    exact Nat.one_le_two_pow)).le
end TopologyByExample.PacketScott
