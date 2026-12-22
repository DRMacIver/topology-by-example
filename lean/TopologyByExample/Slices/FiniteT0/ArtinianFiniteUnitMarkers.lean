/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitProducts
import Mathlib.Tactic.TypeStar

/-!
# Rooted orders for finite products

Two nine-point orders satisfy the filter divisibility criterion. The first
is rigid and the second admits just one nonidentity symmetry. They are
families of nonempty subsets of a four-point set ordered by reverse
inclusion, with all singletons present.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open Set FastCap

namespace Markers

private def sizes {c : Code} (x : c.Space) : ℕ × ℕ :=
  (Fintype.card {y : c.Space // y ≤ x}, Fintype.card {y : c.Space // x ≤ y})

private theorem criterion {c : Code}
    (hc : ∀ x : c.Space, (sizes x).1 = 2 → ¬ (sizes x).2 ∣ c.n) :
    FilterDivisibility c.Space := by
  intro x
  rw [Code.natCard_space, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
  exact hc x

private theorem sizes_apply {c : Code} {e : Equiv.Perm c.Space} (he : PreservesOrder e)
    (x : c.Space) : sizes (e x) = sizes x := by
  symm
  exact Prod.ext (Fintype.card_congr (e.subtypeEquiv (p := fun y ↦ y ≤ x)
      (q := fun y ↦ y ≤ e x) (fun y ↦ (he y x).symm)))
    (Fintype.card_congr (e.subtypeEquiv (p := fun y ↦ x ≤ y)
      (q := fun y ↦ e x ≤ y) (fun y ↦ (he x y).symm)))

/-- All singletons, the full set and the four sets `012,013,01,02`. -/
def fixed : Code := ⟨[1, 3, 5, 15, 19, 63, 79, 147, 261], by decide +kernel⟩

/-- All singletons, the full set and the four sets `012,013,023,01`. -/
def paired : Code := ⟨[1, 3, 5, 9, 23, 63, 87, 139, 269], by decide +kernel⟩

/-- The full set, labelled zero, is least in the reverse inclusion order. -/
local instance : OrderBot fixed.Space where
  bot := ⟨0, by decide⟩
  bot_le := by decide +kernel

/-- The full set, labelled zero, is least in the reverse inclusion order. -/
local instance : OrderBot paired.Space where
  bot := ⟨0, by decide⟩
  bot_le := by decide +kernel

local instance : Nontrivial fixed.Space :=
  ⟨⟨⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩⟩

local instance : Nontrivial paired.Space :=
  ⟨⟨⟨0, by decide⟩, ⟨1, by decide⟩, by decide⟩⟩

local instance : SemiregularSpace fixed.Space :=
  Code.checkSemiregular_eq_true_iff.mp (by decide +kernel)

local instance : SemiregularSpace paired.Space :=
  Code.checkSemiregular_eq_true_iff.mp (by decide +kernel)

/-- The sizes of the two principal sets identify each point. -/
theorem rigid_fixed : RigidSpace fixed.Space := by
  have key : ∀ x y : fixed.Space, sizes x = sizes y → x = y := by decide +kernel
  exact rigidSpace_iff.mpr fun _ he x ↦ key _ _ (sizes_apply he x)

private def a : paired.Space := ⟨7, by decide⟩
private def b : paired.Space := ⟨8, by decide⟩
private def swap : Equiv.Perm paired.Space :=
  (Equiv.swap a b).trans (Equiv.swap ⟨1, by decide⟩ ⟨2, by decide⟩)

/-- The two indistinguishable size profiles are interchanged together. -/
theorem not_rigid_paired : ¬ RigidSpace paired.Space := fun h ↦
  (by decide : swap a ≠ a) (rigidSpace_iff.mp h swap (by decide +kernel) a)

private theorem fixation (e : paired.Space ≃ₜ paired.Space) (he : e a = a) :
    e = Homeomorph.refl _ := by
  have key : ∀ x y : paired.Space, sizes x = sizes y → (x ≤ a ↔ y ≤ a) → x = y :=
    by decide +kernel
  refine Homeomorph.ext fun x ↦ key _ x (sizes_apply (preservesOrder_toEquiv e) x) ?_
  have h : e x ≤ e a ↔ x ≤ a := preservesOrder_toEquiv e x a
  rwa [he] at h

/-- The reflection has a two-point orbit with trivial stabilizer. -/
theorem not_stabilizers_paired : ¬ Stabilizers paired.Space := by
  intro h
  obtain ⟨e, he, hn⟩ := h a
  exact hn (fixation e he)

/-- There are at most two symmetries, so the group is abelian. -/
theorem abelian_paired : AbelianHomeomorphismGroup paired.Space := by
  have key : ∀ x : paired.Space, sizes x = sizes a → x = a ∨ x = b := by decide +kernel
  have dichotomy (u : paired.Space ≃ₜ paired.Space) : u = Homeomorph.refl _ ∨ u a = b :=
    (key (u a) (sizes_apply (preservesOrder_toEquiv u) a)).imp_left (fixation u)
  constructor
  intro u v
  rcases dichotomy u with rfl | hu
  · rfl
  rcases dichotomy v with rfl | hv
  · rfl
  have he := fixation (u.trans v.symm) (v.symm_apply_eq.mpr (hu.trans hv.symm))
  have he' : u = v := Homeomorph.ext fun x ↦
    v.symm_apply_eq.mp (DFunLike.congr_fun he x)
  rw [he']

variable {r : Slices.Row 32} {s : Bool}

/-- The rigid marker removes cut points without changing the symmetry data. -/
theorem fixed_product (hr : Supported r s) (hn : r 8 = false)
    (he : r 11 = false) (hc : r 13 = true) :
    Realises (decoratedRow r (r 6) (r 7) (r 10) (r 20)) false s := by
  have ha : AbelianHomeomorphismGroup fixed.Space := by
    constructor
    intro f g
    rw [rigid_fixed.out f, rigid_fixed.out g]
  have ht : ¬ Stabilizers fixed.Space := by
    intro h
    obtain ⟨_, _, hn⟩ := h ⊥
    exact hn (rigid_fixed.out _)
  simpa only [Bool.and_true, Bool.or_false] using
    hr.prod hn he hc (criterion (c := fixed) (by decide +kernel))
      (iff_of_true rigid_fixed rfl) (iff_of_true ha rfl) (iff_of_false ht Bool.false_ne_true)

/-- The second marker adds a commuting involution and removes cut points. -/
theorem paired_product (hr : Supported r s) (hn : r 8 = false)
    (he : r 11 = false) (hc : r 13 = true) :
    Realises (decoratedRow r false (r 7) (r 10) (r 20)) false s := by
  simpa only [Bool.and_true, Bool.and_false, Bool.or_false] using
    hr.prod hn he hc (criterion (c := paired) (by decide +kernel))
      (iff_of_false not_rigid_paired Bool.false_ne_true) (iff_of_true abelian_paired rfl)
      (iff_of_false not_stabilizers_paired Bool.false_ne_true)

end Markers

variable {r : Slices.Row 32}

/-- Starting with a connected rigid model, supply a short leaf and set
semiregularity. The positive setting uses the lower leaves and consequently
requires dimension greater than one. -/
theorem supportedRigid (hr : r ∈ realisedRows) (hn : r 8 = false) (he : r 11 = false)
    (hg : r 6 = true) (ha : r 7 = true) (hc : r 13 = true) (hf : r 20 = true)
    {semi : Bool} (hd : semi = true → r 12 = false) :
    Supported (decoratedRow r true true semi true) false := by
  cases semi with
  | true => exact supportedRigidSemi hr hn he (hd rfl) hg hc
  | false =>
    obtain ⟨_, h, _⟩ := rigid hr hn hg
    simpa only [capRow, hg, ha, hf] using supportedSingle h hn he

/-- Set the rigidity and semiregularity signs, keeping an abelian action
with a fixed point for each symmetry. -/
def markedWord (w : ℕ) (rig semi : Bool) : ℕ :=
  (if rig then 64 else 0) ||| (if semi then 1024 else 0) ||| 1048704 ||| (4293406720 &&& w)

private theorem marked_eq (w : ℕ) (rig semi : Bool) :
    decoratedRow (wordRow32 w) rig true semi true = wordRow32 (markedWord w rig semi) := by
  funext i
  unfold markedWord wordRow32
  simp only [Nat.testBit_or, Nat.testBit_and]
  cases rig <;> cases semi <;> fin_cases i <;> rfl

/-- A second decoration overwrites just the same four parameters. -/
theorem decorate_twice {a b c d : Bool} {a' b' c' d' : Bool} :
    decoratedRow (decoratedRow r a b c d) a' b' c' d' = decoratedRow r a' b' c' d' := by
  funext i
  fin_cases i <;> rfl

/-- The rigid marker preserves all the coordinates of a decoration. -/
theorem fixed_product_decorated {a b c d s : Bool} (hr : Supported (decoratedRow r a b c d) s)
    (hc : r 13 = true) : Realises (decoratedRow r a b c d) false s := by
  have h := Markers.fixed_product hr rfl rfl hc
  rw [decorate_twice] at h
  exact h

/-- The marker with two symmetries changes only rigidity in a decoration. -/
theorem paired_product_decorated {a b c d s : Bool} (hr : Supported (decoratedRow r a b c d) s)
    (hc : r 13 = true) : Realises (decoratedRow r false b c d) false s := by
  have h := Markers.paired_product hr rfl rfl hc
  rw [decorate_twice] at h
  exact h

/-- A connected rigid model supplies a model with no cut points and a
trivial stabilizer. Choose rigidity or a group of order two by bit six,
and choose semiregularity by bit ten of the target. -/
theorem markedWord_noCut {w v : ℕ} (hr : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 6 = true ∧
      w.testBit 7 = true ∧ w.testBit 13 = true ∧ w.testBit 20 = true ∧
      (v.testBit 10 = true → w.testBit 12 = false) ∧
      markedWord w (v.testBit 6) (v.testBit 10) = v) :
    Realises (wordRow32 v) false false := by
  obtain ⟨hn, he, hg, ha, h13, hf, hd, ht⟩ := hc
  have hs := supportedRigid hr hn he hg ha h13 hf hd
  have key : Realises (decoratedRow (wordRow32 w) (v.testBit 6) true (v.testBit 10) true)
      false false := by
    cases v.testBit 6 with
    | true => exact fixed_product_decorated hs h13
    | false => exact paired_product_decorated hs h13
  rwa [marked_eq, ht] at key

/-- A paired-leaf model supplies a model with no cut points and nontrivial
point stabilizers. Bit ten of the target selects the optional single leaves. -/
theorem twinsWord_noCut {w v : ℕ} (hr : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 13 = true ∧
      (if v.testBit 10 then Twins.word w else Compact.cap (Twins.word w)) = v) :
    Realises (wordRow32 v) false true := by
  obtain ⟨hn, he, h13, h⟩ := hc
  have ht := supportedTwins hr hn he
  split at h
  · rw [← h, ← funext (Twins.word_eq w)]
    exact fixed_product_decorated ht h13
  rw [← h, ← funext (Compact.cap_eq _), ← funext (Twins.word_eq w)]
  exact fixed_product_decorated (supportedSingle ht.realises rfl rfl) h13

end TopologyByExample.FinitePoset.Extended
