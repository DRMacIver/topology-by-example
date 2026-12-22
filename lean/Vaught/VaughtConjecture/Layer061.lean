/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.Finset.Sort
public import VaughtConjecture.Layer042

/-!
# `VaughtConjecture.Layer061`

DAG-level consolidated bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.GradeOneBottomLift
section _Consolidated_001

/-! # Bottom-cap grade-one sections by finite bottom-pattern branching

At bottom cap the ambient imposes no equations. Enumerate the bottom flags of
the target occurrences instead. A flag assignment must satisfy the source-block
bottom implications at every actual nested controller. Seed each nonbottom
occurrence with the least nonbottom grade-one-visible value, ordinal one, and
use the existing finite source-order closure for each full controller.

The test is necessary and sufficient, and a passing branch constructs its least
source-order-compatible section. The ordinal one used to encode the flags is
not a replacement external cap: the actual clause remains at bottom. This is
a finite test on supplied inputs, not an enumeration of all ordinal inputs, and
has no mixed-grade conclusion.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

namespace BottomPattern

/-- Ordinal one is the least nonbottom self-visible label at grade one. -/
theorem one_le_of_visible {x : ExtOrd} (hv : SelfVis 1 x) (hx : x ≠ ⊥) :
    ofOrd 1 ≤ x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact (hx rfl).elim
  · exact le_top
  · apply ofOrd_le_ofOrd.mpr
    have hf := selfVis_ofOrd_iff.mp hv
    calc
      (1 : Ordinal) ≤ (finitePart a : Ordinal) := by exact_mod_cast hf
      _ ≤ limitPart a + (finitePart a : Ordinal) := le_add_self
      _ = a := decomposition a

theorem one_visible : SelfVis 1 (ofOrd 1) := by
  rw [selfVis_ofOrd_iff]
  simpa only [Nat.cast_one] using (finitePart_natCast 1).ge

/-- True means bottom. A false flag is represented by ordinal one, not zero. -/
def seed {Y : Type*} (z : Y → Bool) (d : Y) : ExtOrd :=
  if z d then ⊥ else ofOrd 1

@[simp] theorem seed_eq_bot {Y : Type*} (z : Y → Bool) (d : Y) :
    seed z d = ⊥ ↔ z d = true := by
  cases hz : z d <;> simp [seed, hz]

theorem seed_visible {Y : Type*} (z : Y → Bool) (d : Y) : SelfVis 1 (seed z d) := by
  unfold seed
  split_ifs
  · exact selfVis_bot 1
  · exact one_visible

/-- Capping a visible labelling at ordinal one records exactly its bottom flags. -/
theorem seed_cap {Y : Type*} {r : Y → ExtOrd} (hr : ∀ d, SelfVis 1 (r d))
    {z : Y → Bool} (hz : ∀ d, z d = true ↔ r d = ⊥) (d : Y) :
    min (r d) (ofOrd 1) = min (seed z d) (ofOrd 1) := by
  by_cases hd : z d = true
  · rw [(hz d).mp hd]
    simp only [bot_le, inf_of_le_left, seed, hd, ↓reduceIte]
  · have hn : r d ≠ ⊥ := fun h => hd ((hz d).mpr h)
    simp only [seed, ite_eq_right hd, min_self,
      min_eq_right (one_le_of_visible (hr d) hn)]

end BottomPattern

namespace Propagation

/-- A passing propagation check certifies the displayed closure's boundary,
without any semantic hypothesis about its seed values. -/
theorem close_boundary {Y X S : Type*} [Fintype Y] [Fintype X]
    [LinearOrder S] [OrderBot S] {E : Y → S} {embed : X → Y}
    {p : X → ExtOrd} {q : Y → ExtOrd} {γ : ExtOrd} (h : Check E embed p q γ) :
    (∀ d, min (close E embed p q γ d) γ = min (q d) γ) ∧
      (∀ x, close E embed p q γ (embed x) = p x) := by
  constructor
  · intro d
    apply (cap_eq_iff_profile _ _ _).mpr
    constructor
    · intro hd
      apply le_antisymm (h.1 d hd)
      have hh := cap_le_close E embed p q γ d
      rwa [min_eq_left hd.le] at hh
    · intro hd
      have hh := cap_le_close E embed p q γ d
      rwa [min_eq_right hd] at hh
  · intro x
    exact le_antisymm (h.2.1 x) (prescribed_le_close E embed p q γ x)

end Propagation

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

noncomputable local instance : Fintype (D.below BJ) := Fintype.ofFinite _

namespace BottomPattern

/-- Boolean source-block implications at every actual controller and occurrence.
No row-locality witness or completion is part of this predicate. -/
def Compatible (sem : Semantics D) (z : D.below BJ → Bool) : Prop :=
  ∀ (c : D.below BJ) (d e : D.below (D.cell c.1)),
    blockFloor (sem.E c.1 d) = blockFloor (sem.E c.1 e) →
    (z (CellScheme.below.incl c d) = true ∨ z c = true) →
    (z (CellScheme.below.incl c e) = true ∨ z c = true)

theorem compatible_iff (z : D.below BJ → Bool) :
    Compatible sem z ↔ RowBlockBottom sem BJ (seed z) := by
  simp only [Compatible, RowBlockBottom, min_eq_bot, seed_eq_bot]

/-- Exact branch check: finite source-order propagation plus Boolean block laws. -/
def Check {X : Type*} [Fintype X] (c : Controller D BJ) (z : D.below BJ → Bool)
    (embed : X → D.below BJ) (p : X → ExtOrd) : Prop :=
  Propagation.Check (c.row sem) embed p (seed z) (ofOrd 1) ∧ Compatible sem z

end BottomPattern

/-- A visible source-monotone table is lawful exactly when the actual source-block
bottom laws hold. Consistency supplies the donor row, not the requested section. -/
theorem respects_of_order_and_blocks (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c : Controller D BJ) {r : D.below BJ → ExtOrd}
    (hv : ∀ d, SelfVis BJ.2 (r d))
    (hord : ∀ d e, c.row sem d ≤ c.row sem e → r d ≤ r e)
    (hbot : ∀ d, c.row sem d = ⊥ → r d = ⊥)
    (hblocks : RowBlockBottom sem BJ r) : RespectsSemanticsBelow sem BJ r := by
  have hE : ∀ d, SelfVis BJ.2 (c.row sem d) := by
    intro d
    have hh : SelfVis (D.grade d.1) (c.row sem d) := ((c.row_respects hc).orderly d).symm
    rwa [grade_eq_one hgrade d, ← hgrade] at hh
  have he := funext (orderInterpolate_read hord hbot)
  have hr := (map_respects_iff_rowBlockBottom (c.row_respects hc)
    (fun d => d.2.2) (orderInterpolate_bounded hE hv)).mpr (he.symm ▸ hblocks)
  exact he ▸ hr

/-- The least candidate in a passing bottom-pattern branch is an actual section.
No lawful ambient or ambient completion is needed at bottom cap. -/
theorem least_bottom_lift_of_check (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    {X : Type*} [Fintype X] {embed : X → D.below BJ} {p : X → ExtOrd}
    (hp : ∀ x, SelfVis BJ.2 (p x)) (c : Controller D BJ) (z : D.below BJ → Bool)
    (hcheck : BottomPattern.Check (sem := sem) c z embed p)
    (q : D.below BJ → ExtOrd) :
    RespectsSemanticsBelow sem BJ
        (Propagation.close (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1)) ∧
      Boundary embed p q ⊥
        (Propagation.close (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1)) := by
  have hb := Propagation.close_boundary hcheck.1
  have hpattern := bottom_pattern_of_cap_agreement (ofOrd_ne_bot 1) hb.1
  have hblocks := rowBlockBottom_of_same_pattern
    ((BottomPattern.compatible_iff z).mp hcheck.2) hpattern
  have hv : ∀ d, SelfVis BJ.2
      (Propagation.close (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1) d) := by
    intro d
    apply Propagation.close_visible (c.row sem) embed hp
    · intro e
      rw [hgrade]
      exact BottomPattern.seed_visible z e
    · rw [hgrade]
      exact BottomPattern.one_visible
  refine ⟨respects_of_order_and_blocks hc hgrade c hv
    (fun _ _ => Propagation.close_order _ _ _ _ _) hcheck.1.2.2 hblocks, ?_⟩
  exact ⟨fun _ => by simp only [min_bot_right], hb.2⟩

/-- Exact grade-one bottom-cap test. The only search variables are a full
controller and finitely many Boolean bottom flags; the output is propagated. -/
theorem bottom_lift_iff_exists_check (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {X : Type*} [Fintype X] {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} (hp : ∀ x, SelfVis BJ.2 (p x)) :
    HasLift (sem := sem) embed p q ⊥ ↔
      ∃ c : Controller D BJ, ∃ z : D.below BJ → Bool,
        BottomPattern.Check (sem := sem) c z embed p := by
  classical
  constructor
  · rintro ⟨r, hr, hb⟩
    obtain ⟨c, τ, hτ, _, he⟩ := exists_full_row_representation hgrade c₀ hr
    let z : D.below BJ → Bool := fun d => decide (r d = ⊥)
    have hz : ∀ d, z d = true ↔ r d = ⊥ := fun d => by simp only [decide_eq_true_eq, z]
    have hv : ∀ d, SelfVis 1 (r d) := by
      intro d
      have hh : SelfVis (D.grade d.1) (r d) := (hr.orderly d).symm
      rwa [grade_eq_one hgrade d] at hh
    refine ⟨c, z, Propagation.check_iff.mpr ⟨r, ?_, ?_,
      BottomPattern.seed_cap hv hz, hb.2⟩, ?_⟩
    · intro d e hde
      rw [← he d, ← he e]
      exact hτ.mono hde
    · intro d hd
      rw [← he d, hd, hτ.bot]
    · apply (BottomPattern.compatible_iff z).mpr
      apply rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects hr)
      intro d
      exact (BottomPattern.seed_eq_bot z d).trans (hz d)
  · rintro ⟨c, z, hcheck⟩
    exact ⟨_, least_bottom_lift_of_check hc hgrade hp c z hcheck q⟩

/-- Minimality is within a fixed controller and bottom-pattern branch. There
is no assertion that different controller branches share one least section. -/
theorem bottom_close_le {X : Type*} [Fintype X] {embed : X → D.below BJ}
    {p : X → ExtOrd} (c : Controller D BJ) (z : D.below BJ → Bool)
    {r : D.below BJ → ExtOrd} (hv : ∀ d, SelfVis 1 (r d))
    (hz : ∀ d, z d = true ↔ r d = ⊥)
    (hord : ∀ d e, c.row sem d ≤ c.row sem e → r d ≤ r e)
    (hface : ∀ x, r (embed x) = p x) (d : D.below BJ) :
    Propagation.close (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1) d ≤ r d := by
  apply Propagation.close_le hord _ (fun x => (hface x).ge)
  intro e
  rw [← BottomPattern.seed_cap hv hz]
  exact min_le_left _ _

/-- Finite output alphabet for bottom-cap sections: prescribed values together
with bottom and ordinal one suffice. Literal top, if prescribed, remains top. -/
theorem bottom_close_value {X : Type*} [Fintype X] (embed : X → D.below BJ)
    (p : X → ExtOrd) (c : Controller D BJ) (z : D.below BJ → Bool) (d : D.below BJ) :
    Propagation.close (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1) d = ⊥ ∨
      Propagation.close (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1) d = ofOrd 1 ∨
      ∃ x, Propagation.close (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1) d = p x := by
  rcases Propagation.close_value (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1) d
    with h | ⟨e, he⟩ | h
  · exact Or.inl h
  · cases hz : z e
    · exact Or.inr (Or.inl (by simpa [BottomPattern.seed, hz] using he))
    · exact Or.inl (by simpa [BottomPattern.seed, hz] using he)
  · exact Or.inr (Or.inr h)

/-- One exact grade-one criterion for all permitted caps, bottom and literal top
included. Positive caps retain their original value and need no flag search. -/
theorem lift_iff_all_cap_check (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {X : Type*} [Fintype X] {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hp : ∀ x, SelfVis BJ.2 (p x))
    (hγvis : SelfVis BJ.2 γ) :
    HasLift (sem := sem) embed p q γ ↔
      (γ = ⊥ ∧ ∃ c : Controller D BJ, ∃ z : D.below BJ → Bool,
        BottomPattern.Check (sem := sem) c z embed p) ∨
      (γ ≠ ⊥ ∧ ∃ c : Controller D BJ, Propagation.Check (c.row sem) embed p q γ) := by
  by_cases hγ : γ = ⊥
  · subst γ
    simpa only [true_and, ne_eq, not_true_eq_false, false_and, or_false] using
      (bottom_lift_iff_exists_check hc hgrade c₀ hp (q := q))
  · simpa only [hγ, false_and, ne_eq, not_false_eq_true, true_and, false_or] using
      (lift_iff_exists_check hc hgrade c₀ hq hp hγvis hγ)

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GradeOneInputEncoding
section _Consolidated_002

/-! # Finite ordered encoding of grade-one inputs

A finite inventory of self-visible grade-one values, including arbitrary
ordinals and literal top, can be encoded by bottom and bounded positive natural
ordinals. Explicit monotone, bottom-reflecting maps encode and decode the
inventory exactly. They commute with visibility replacement up to grade one.

Both maps preserve actual respect on grade-one lower domains, with rows fixed.
This uses source-block witness repair, not transitivity of faithful transforms.
The inverse is required only on the input inventory, not on all possible
outputs. That is enough to preserve lift existence in both directions.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

/-- A finite ordinal alphabet. Ordinal zero is omitted: it is not self-visible
at grade one. Bottom is different from ordinal zero. -/
def InAlphabet (N : ℕ) (x : ExtOrd) : Prop :=
  x = ⊥ ∨ ∃ n : ℕ, 1 ≤ n ∧ n ≤ N ∧ x = ofOrd n

theorem InAlphabet.visible {N : ℕ} {x : ExtOrd} (h : InAlphabet N x) : SelfVis 1 x := by
  rcases h with rfl | ⟨n, hn, _, rfl⟩
  · exact selfVis_bot 1
  · rwa [selfVis_ofOrd_iff, finitePart_natCast]

theorem InAlphabet.mono {N M : ℕ} {x : ExtOrd} (h : InAlphabet N x) (hNM : N ≤ M) :
    InAlphabet M x := by
  rcases h with h | ⟨n, hn, hN, he⟩
  · exact Or.inl h
  · exact Or.inr ⟨n, hn, hN.trans hNM, he⟩

/-- An interpolation between tables with matching bottom flags reflects bottom
on its entire domain, not just at the represented source values. -/
theorem orderInterpolate_bottom_iff {Y : Type*} [Fintype Y] {E r : Y → ExtOrd}
    (hbot : ∀ i, r i = ⊥ → E i = ⊥) (x : ExtOrd) :
    orderInterpolate E r x = ⊥ ↔ x = ⊥ := by
  classical
  constructor
  · intro h
    by_contra hx
    have hn : Finset.univ.inf (fun i => if x ≤ E i then r i else ⊤) ≠ (⊥ : ExtOrd) := by
      apply Finset.inf_induction (p := fun v : ExtOrd => v ≠ ⊥) top_ne_bot
        (fun _ ha _ hb => bot_lt_iff_ne_bot.mp
          (lt_min (bot_lt_iff_ne_bot.mpr ha) (bot_lt_iff_ne_bot.mpr hb)))
      intro i _
      split_ifs with hi
      · intro hz
        exact hx (le_bot_iff.mp ((hbot i hz) ▸ hi))
      · exact top_ne_bot
    exact hn (by simpa only [orderInterpolate, ite_eq_right hx] using h)
  · rintro rfl
    exact orderInterpolate_bot E r

namespace InputEncoding

open Classical in
/-- Positive values get their inventory order index plus one; bottom remains bottom. -/
noncomputable def code (S : Finset ExtOrd) (x : S) : ExtOrd :=
  if x.1 = ⊥ then ⊥ else ofOrd ((((S.orderIsoOfFin rfl).symm x).val + 1 : ℕ) : Ordinal)

theorem code_bot_iff (S : Finset ExtOrd) (x : S) : code S x = ⊥ ↔ x.1 = ⊥ := by
  classical
  by_cases hx : x.1 = ⊥ <;> simp [code, hx]

theorem code_le_iff (S : Finset ExtOrd) (x y : S) : code S x ≤ code S y ↔ x.1 ≤ y.1 := by
  classical
  by_cases hx : x.1 = ⊥
  · simp only [code, hx, ↓reduceIte, Nat.cast_add, Nat.cast_one, bot_le]
  by_cases hy : y.1 = ⊥
  · simp only [code, hx, ↓reduceIte, Nat.cast_add, Nat.cast_one, hy, le_bot_iff, ofOrd_ne_bot]
  simp only [code, ite_eq_right hx, ite_eq_right hy, ofOrd_le_ofOrd,
    Nat.cast_le, Nat.add_le_add_iff_right]
  change (S.orderIsoOfFin rfl).symm x ≤ (S.orderIsoOfFin rfl).symm y ↔ x ≤ y
  exact (S.orderIsoOfFin rfl).symm.le_iff_le

theorem code_alphabet (S : Finset ExtOrd) (x : S) : InAlphabet S.card (code S x) := by
  classical
  by_cases hx : x.1 = ⊥
  · exact Or.inl ((code_bot_iff S x).mpr hx)
  · refine Or.inr ⟨((S.orderIsoOfFin rfl).symm x).val + 1, by omega, ?_, ?_⟩
    · exact Nat.succ_le_of_lt ((S.orderIsoOfFin rfl).symm x).isLt
    · exact ite_eq_right hx

/-- The encoder is defined on all labels, although its bounded alphabet claim
is needed and stated only on the finite input inventory. -/
noncomputable def encode (S : Finset ExtOrd) : ExtOrd → ExtOrd :=
  orderInterpolate (fun x : S => x.1) (code S)

/-- Exact finite inverse, extended monotonically away from the encoded values. -/
noncomputable def decode (S : Finset ExtOrd) : ExtOrd → ExtOrd :=
  orderInterpolate (code S) (fun x : S => x.1)

theorem encode_read (S : Finset ExtOrd) (x : S) : encode S x.1 = code S x :=
  orderInterpolate_read (fun a b h => (code_le_iff S a b).mpr h)
    (fun a h => (code_bot_iff S a).mpr h) x

theorem decode_read (S : Finset ExtOrd) (x : S) : decode S (code S x) = x.1 :=
  orderInterpolate_read (fun a b h => (code_le_iff S a b).mp h)
    (fun a h => (code_bot_iff S a).mp h) x

theorem decode_encode {S : Finset ExtOrd} {x : ExtOrd} (hx : x ∈ S) :
    decode S (encode S x) = x := by
  rw [encode_read S ⟨x, hx⟩, decode_read]

theorem encode_alphabet {S : Finset ExtOrd} {x : ExtOrd} (hx : x ∈ S) :
    InAlphabet S.card (encode S x) := by
  rw [encode_read S ⟨x, hx⟩]
  exact code_alphabet S ⟨x, hx⟩

theorem encode_bounded {S : Finset ExtOrd} (hS : ∀ x ∈ S, SelfVis 1 x) :
    BoundedMap 1 (encode S) :=
  orderInterpolate_bounded (fun x => hS x.1 x.2) (fun x => (code_alphabet S x).visible)

theorem decode_bounded {S : Finset ExtOrd} (hS : ∀ x ∈ S, SelfVis 1 x) :
    BoundedMap 1 (decode S) :=
  orderInterpolate_bounded (fun x => (code_alphabet S x).visible) (fun x => hS x.1 x.2)

theorem encode_bot_iff (S : Finset ExtOrd) (x : ExtOrd) : encode S x = ⊥ ↔ x = ⊥ :=
  orderInterpolate_bottom_iff (fun a h => (code_bot_iff S a).mp h) x

theorem decode_bot_iff (S : Finset ExtOrd) (x : ExtOrd) : decode S x = ⊥ ↔ x = ⊥ :=
  orderInterpolate_bottom_iff (fun a h => (code_bot_iff S a).mpr h) x

end InputEncoding

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

/-- Bottom reflection supplies the exact source-block conditions needed for
transport by a bounded-commuting map. No global faithful outer map is assumed. -/
theorem map_respects_of_bounded_reflecting {K : ℕ} {f : ExtOrd → ExtOrd}
    (hf : BoundedMap K f) (hb : ∀ x, f x = ⊥ ↔ x = ⊥)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) {q : D.below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) :
    RespectsSemanticsBelow sem BJ (fun d => f (q d)) := by
  apply (map_respects_iff_rowBlockBottom hq hK hf).mpr
  exact rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects hq) (fun d => hb (q d))

/-- All cap equations and literal protected equations transport under a
monotone scalar map. The external cap is encoded along with the input. -/
theorem map_boundary {X : Type*} {embed : X → D.below BJ}
    {p : X → ExtOrd} {q r : D.below BJ → ExtOrd} {γ : ExtOrd}
    {f : ExtOrd → ExtOrd} (hf : Monotone f) (h : Boundary embed p q γ r) :
    Boundary embed (fun x => f (p x)) (fun d => f (q d)) (f γ) (fun d => f (r d)) := by
  constructor
  · intro d
    rw [← hf.map_min, ← hf.map_min, h.1 d]
  · intro x
    change f (r (embed x)) = f (p x)
    rw [h.2 x]

/-- Exact equivalence, not just counterexample preservation in one direction.
The decoded output need not have belonged to the input inventory. -/
theorem lift_iff_encoded {S : Finset ExtOrd} (hS : ∀ x ∈ S, SelfVis 1 x)
    (hgrade : BJ.2 = 1) {X : Type*} {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hp : ∀ x, p x ∈ S) (hq : ∀ d, q d ∈ S) (hγ : γ ∈ S) :
    HasLift (sem := sem) embed p q γ ↔
      HasLift (sem := sem) embed (fun x => InputEncoding.encode S (p x))
        (fun d => InputEncoding.encode S (q d)) (InputEncoding.encode S γ) := by
  have hK : ∀ d : D.below BJ, D.grade d.1 ≤ 1 := fun d => by
    rw [grade_eq_one hgrade d]
  constructor
  · rintro ⟨r, hr, hb⟩
    exact ⟨_, map_respects_of_bounded_reflecting (InputEncoding.encode_bounded hS)
      (InputEncoding.encode_bot_iff S) hK hr,
      map_boundary (InputEncoding.encode_bounded hS).mono hb⟩
  · rintro ⟨r, hr, hb⟩
    refine ⟨fun d => InputEncoding.decode S (r d),
      map_respects_of_bounded_reflecting (InputEncoding.decode_bounded hS)
        (InputEncoding.decode_bot_iff S) hK hr, ?_⟩
    have h := map_boundary (InputEncoding.decode_bounded hS).mono hb
    simpa only [InputEncoding.decode_encode (hp _), InputEncoding.decode_encode (hq _),
      InputEncoding.decode_encode hγ] using h

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GradeOneFiniteBountiful
section _Consolidated_003

/-! # A bounded universal test for a grade-one bountifulness clause

For a face with m occurrences and a target with n occurrences, all ordinal
inputs reduce to the alphabet {bottom, 1, ..., m+n+1}. Input lawfulness, cap
agreement, and the existence or nonexistence of a lift survive the reduction.

For consistent semantics and inhabited grade-one face and target indices,
lawfulness and lifting are then replaced by finite source-order and block-bottom
tests. Source rows and all occurrences remain literal. This proves a finite
universal characterization; it does not run an exhaustive solver on KVC's rows
or assert that any new construction passes. No mixed-grade claim is made.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

namespace InputEncoding

section Inventory

variable {X Y : Type*} [Fintype X] [Fintype Y]

open Classical in
/-- The joint input inventory, including the actual cap. -/
noncomputable def inventory (p : X → ExtOrd) (q : Y → ExtOrd) (γ : ExtOrd) : Finset ExtOrd :=
  insert γ ((Finset.univ.image p) ∪ (Finset.univ.image q))

theorem prescribed_mem (p : X → ExtOrd) (q : Y → ExtOrd) (γ : ExtOrd) (x : X) :
    p x ∈ inventory p q γ := by classical simp only [inventory, Finset.mem_insert,
        Finset.mem_union, Finset.mem_image, Finset.mem_univ, true_and, exists_apply_eq_apply,
        true_or, or_true]

theorem ambient_mem (p : X → ExtOrd) (q : Y → ExtOrd) (γ : ExtOrd) (y : Y) :
    q y ∈ inventory p q γ := by classical simp only [inventory, Finset.mem_insert,
        Finset.mem_union, Finset.mem_image, Finset.mem_univ, true_and, exists_apply_eq_apply,
        or_true]

theorem cap_mem (p : X → ExtOrd) (q : Y → ExtOrd) (γ : ExtOrd) :
    γ ∈ inventory p q γ := by classical simp only [inventory, Finset.mem_insert, Finset.mem_union,
        Finset.mem_image, Finset.mem_univ, true_and, true_or]

theorem inventory_card (p : X → ExtOrd) (q : Y → ExtOrd) (γ : ExtOrd) :
    (inventory p q γ).card ≤ Fintype.card X + Fintype.card Y + 1 := by
  classical
  calc
    (inventory p q γ).card ≤ ((Finset.univ.image p) ∪ (Finset.univ.image q)).card + 1 :=
      Finset.card_insert_le _ _
    _ ≤ (Finset.univ.image p).card + (Finset.univ.image q).card + 1 :=
      Nat.add_le_add_right (Finset.card_union_le _ _) _
    _ ≤ Fintype.card X + Fintype.card Y + 1 := by
      have hp := Finset.card_image_le (s := Finset.univ) (f := p)
      have hq := Finset.card_image_le (s := Finset.univ) (f := q)
      simpa only [Finset.card_univ] using Nat.add_le_add_right (Nat.add_le_add hp hq) 1

theorem inventory_visible {p : X → ExtOrd} {q : Y → ExtOrd} {γ : ExtOrd}
    (hp : ∀ x, SelfVis 1 (p x)) (hq : ∀ y, SelfVis 1 (q y)) (hγ : SelfVis 1 γ) :
    ∀ v ∈ inventory p q γ, SelfVis 1 v := by
  classical
  intro v hv
  simp only [inventory, Finset.mem_insert, Finset.mem_union, Finset.mem_image,
    Finset.mem_univ, true_and] at hv
  rcases hv with rfl | ⟨x, rfl⟩ | ⟨y, rfl⟩
  · exact hγ
  · exact hp x
  · exact hq y

end Inventory

end InputEncoding

/-- Explicit finite enumeration of the bounded alphabet. -/
noncomputable def finiteValue {N : ℕ} (i : Fin (N + 1)) : ExtOrd :=
  if i.val = 0 then ⊥ else ofOrd i.val

theorem finiteValue_mem {N : ℕ} (i : Fin (N + 1)) : InAlphabet N (finiteValue i) := by
  by_cases hi : i.val = 0
  · exact Or.inl (ite_eq_left hi)
  · exact Or.inr ⟨i.val, Nat.one_le_iff_ne_zero.mpr hi, Nat.le_of_lt_succ i.isLt,
      ite_eq_right hi⟩

theorem InAlphabet.exists_finiteValue {N : ℕ} {x : ExtOrd} (hx : InAlphabet N x) :
    ∃ i : Fin (N + 1), finiteValue i = x := by
  rcases hx with rfl | ⟨n, hn, hN, rfl⟩
  · exact ⟨0, rfl⟩
  · refine ⟨⟨n, Nat.lt_succ_of_le hN⟩, ?_⟩
    exact ite_eq_right (Nat.ne_of_gt (Nat.zero_lt_of_lt hn))

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {CI BJ : Finset ι × ℕ}

noncomputable local instance (J : Finset ι × ℕ) : Fintype (D.below J) := Fintype.ofFinite _

/-- Exactly one literal lifting clause; plan membership and strictness can be
supplied by the caller quantifying over the pairs in IsBountiful. -/
def LiftsAt (sem : Semantics D) (h : GradedLe CI BJ) : Prop :=
  ∀ (p : D.below CI → ExtOrd) (q : D.below BJ → ExtOrd) (γ : ExtOrd),
    RespectsSemanticsBelow sem CI p → RespectsSemanticsBelow sem BJ q →
    SelfVis BJ.2 γ →
    (∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) →
    HasLift (sem := sem) (CellScheme.below.mono h) p q γ

/-- Number of input labels, counting occurrences rather than their distinct values. -/
noncomputable def inputBound (D : CellScheme A) (CI BJ : Finset ι × ℕ) : ℕ :=
  Fintype.card (D.below CI) + Fintype.card (D.below BJ) + 1

/-- The same literal clause, restricted to a bounded finite alphabet. -/
def FiniteLiftsAt (N : ℕ) (sem : Semantics D) (h : GradedLe CI BJ) : Prop :=
  ∀ (p : D.below CI → ExtOrd) (q : D.below BJ → ExtOrd) (γ : ExtOrd),
    (∀ d, InAlphabet N (p d)) → (∀ d, InAlphabet N (q d)) → InAlphabet N γ →
    RespectsSemanticsBelow sem CI p → RespectsSemanticsBelow sem BJ q →
    (∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) →
    HasLift (sem := sem) (CellScheme.below.mono h) p q γ

/-- Every ordinal input is represented, with no assumption of consistency or
completeness needed for the encoding argument itself. -/
theorem liftsAt_iff_finite (h : GradedLe CI BJ) (hgrade : BJ.2 = 1) :
    LiftsAt sem h ↔ FiniteLiftsAt (inputBound D CI BJ) sem h := by
  constructor
  · intro hl p q γ _ _ hγ hp hq hag
    apply hl p q γ hp hq
    · rw [hgrade]
      exact hγ.visible
    · exact hag
  · intro hl p q γ hp hq hγ hag
    have hpv : ∀ d, SelfVis 1 (p d) := by
      intro d
      have hd : D.grade d.1 = 1 := grade_eq_one hgrade (CellScheme.below.mono h d)
      have hh : SelfVis (D.grade d.1) (p d) := (hp.orderly d).symm
      rwa [hd] at hh
    have hqv : ∀ d, SelfVis 1 (q d) := by
      intro d
      have hh : SelfVis (D.grade d.1) (q d) := (hq.orderly d).symm
      rwa [grade_eq_one hgrade d] at hh
    have hγv : SelfVis 1 γ := by rwa [hgrade] at hγ
    let S := InputEncoding.inventory p q γ
    have hS : ∀ v ∈ S, SelfVis 1 v := InputEncoding.inventory_visible hpv hqv hγv
    have hsize : S.card ≤ inputBound D CI BJ := InputEncoding.inventory_card p q γ
    let f := InputEncoding.encode S
    have hf := InputEncoding.encode_bounded hS
    have hsmall : ∀ d : D.below CI, D.grade d.1 ≤ 1 := fun d => by
      exact (grade_eq_one hgrade (CellScheme.below.mono h d)).le
    have hlarge : ∀ d : D.below BJ, D.grade d.1 ≤ 1 := fun d => by
      rw [grade_eq_one hgrade d]
    have hpm := InputEncoding.prescribed_mem p q γ
    have hqm := InputEncoding.ambient_mem p q γ
    have hγm := InputEncoding.cap_mem p q γ
    have hp' := map_respects_of_bounded_reflecting hf (InputEncoding.encode_bot_iff S) hsmall hp
    have hq' := map_respects_of_bounded_reflecting hf (InputEncoding.encode_bot_iff S) hlarge hq
    have hg' : ∀ d, min (f (q (CellScheme.below.mono h d))) (f γ) =
        min (f (p d)) (f γ) := by
      intro d
      rw [← hf.mono.map_min, ← hf.mono.map_min, hag d]
    have henc := hl (fun d => f (p d)) (fun d => f (q d)) (f γ)
      (fun d => (InputEncoding.encode_alphabet (hpm d)).mono hsize)
      (fun d => (InputEncoding.encode_alphabet (hqm d)).mono hsize)
      ((InputEncoding.encode_alphabet hγm).mono hsize) hp' hq' hg'
    exact (lift_iff_encoded hS hgrade hpm hqm hγm).mpr henc

/-- The bounded quantifiers can be over genuinely finite types, not over
ordinal-valued variables with an implicit promise to enumerate them. -/
theorem finiteLiftsAt_iff_codes (N : ℕ) (h : GradedLe CI BJ) :
    FiniteLiftsAt N sem h ↔
      ∀ (p : D.below CI → Fin (N + 1)) (q : D.below BJ → Fin (N + 1)) (γ : Fin (N + 1)),
        RespectsSemanticsBelow sem CI (fun d => finiteValue (p d)) →
        RespectsSemanticsBelow sem BJ (fun d => finiteValue (q d)) →
        (∀ d, min (finiteValue (q (CellScheme.below.mono h d))) (finiteValue γ) =
          min (finiteValue (p d)) (finiteValue γ)) →
        HasLift (sem := sem) (CellScheme.below.mono h)
          (fun d => finiteValue (p d)) (fun d => finiteValue (q d)) (finiteValue γ) := by
  classical
  constructor
  · intro hl p q γ hp hq hag
    exact hl _ _ _ (fun d => finiteValue_mem (p d)) (fun d => finiteValue_mem (q d))
      (finiteValue_mem γ) hp hq hag
  · intro hl p q γ hpN hqN hγN hp hq hag
    choose pc hpc using fun d => (hpN d).exists_finiteValue
    choose qc hqc using fun d => (hqN d).exists_finiteValue
    obtain ⟨gc, hgc⟩ := hγN.exists_finiteValue
    have hpce : (fun d => finiteValue (pc d)) = p := funext hpc
    have hqce : (fun d => finiteValue (qc d)) = q := funext hqc
    have hh := hl pc qc gc
    rw [hpce, hqce, hgc] at hh
    exact hh hp hq (fun d => by rw [hqc, hpc]; exact hag d)

/-- Input respect at a grade-one domain reduces to finite order and source-block
conditions, once the input labels are known visible. -/
def FiniteRespect (sem : Semantics D) (J : Finset ι × ℕ) (r : D.below J → ExtOrd) : Prop :=
  RowBlockBottom sem J r ∧ ∃ c : Controller D J,
    (∀ d e, c.row sem d ≤ c.row sem e → r d ≤ r e) ∧
    (∀ d, c.row sem d = ⊥ → r d = ⊥)

theorem respects_iff_finiteRespect (hc : sem.IsConsistent) {J : Finset ι × ℕ}
    (hgrade : J.2 = 1) (c₀ : Controller D J) {r : D.below J → ExtOrd}
    (hv : ∀ d, SelfVis J.2 (r d)) :
    RespectsSemanticsBelow sem J r ↔ FiniteRespect sem J r := by
  constructor
  · intro hr
    obtain ⟨c, τ, hτ, _, he⟩ := exists_full_row_representation hgrade c₀ hr
    refine ⟨rowBlockBottom_of_respects hr, c, ?_, ?_⟩
    · intro d e hde
      rw [← he d, ← he e]
      exact hτ.mono hde
    · intro d hd
      rw [← he d, hd, hτ.bot]
  · rintro ⟨hb, c, hord, hbot⟩
    exact respects_of_order_and_blocks hc hgrade c hv hord hbot hb

/-- The previously proved exact output test, with no ordinal output variables. -/
def CapCheck {X : Type*} [Fintype X] (sem : Semantics D) (embed : X → D.below BJ)
    (p : X → ExtOrd) (q : D.below BJ → ExtOrd) (γ : ExtOrd) : Prop :=
  (γ = ⊥ ∧ ∃ c : Controller D BJ, ∃ z : D.below BJ → Bool,
    BottomPattern.Check (sem := sem) c z embed p) ∨
  (γ ≠ ⊥ ∧ ∃ c : Controller D BJ, Propagation.Check (c.row sem) embed p q γ)

/-- A genuinely finite universal test, after the fixed row comparisons are
identified: finite input arrays, finite controller choices, and Boolean flags.
There is no respect, locality-witness, or extension-existence assumption inside. -/
def FiniteTest (N : ℕ) (sem : Semantics D) (h : GradedLe CI BJ) : Prop :=
  ∀ (p : D.below CI → Fin (N + 1)) (q : D.below BJ → Fin (N + 1)) (γ : Fin (N + 1)),
    FiniteRespect sem CI (fun d => finiteValue (p d)) →
    FiniteRespect sem BJ (fun d => finiteValue (q d)) →
    (∀ d, min (finiteValue (q (CellScheme.below.mono h d))) (finiteValue γ) =
      min (finiteValue (p d)) (finiteValue γ)) →
    CapCheck sem (CellScheme.below.mono h)
      (fun d => finiteValue (p d)) (fun d => finiteValue (q d)) (finiteValue γ)

/-- Exact universal grade-one bountifulness test at the explicit bound m+n+1.
Failure of the universal test is equivalent to an actual failed lifting input,
not just to failure of one selected witness or branch. -/
theorem liftsAt_iff_finiteTest (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hsmall : CI.2 = 1) (hlarge : BJ.2 = 1)
    (csmall : Controller D CI) (clarge : Controller D BJ) :
    LiftsAt sem h ↔ FiniteTest (inputBound D CI BJ) sem h := by
  rw [liftsAt_iff_finite h hlarge, finiteLiftsAt_iff_codes]
  have hs (p : D.below CI → Fin (inputBound D CI BJ + 1)) :
      RespectsSemanticsBelow sem CI (fun d => finiteValue (p d)) ↔
        FiniteRespect sem CI (fun d => finiteValue (p d)) :=
    respects_iff_finiteRespect hc hsmall csmall (fun d => by
      rw [hsmall]; exact (finiteValue_mem (p d)).visible)
  have ht (q : D.below BJ → Fin (inputBound D CI BJ + 1)) :
      RespectsSemanticsBelow sem BJ (fun d => finiteValue (q d)) ↔
        FiniteRespect sem BJ (fun d => finiteValue (q d)) :=
    respects_iff_finiteRespect hc hlarge clarge (fun d => by
      rw [hlarge]; exact (finiteValue_mem (q d)).visible)
  constructor
  · intro hl p q γ hp hq hag
    have hr := hl p q γ ((hs p).mpr hp) ((ht q).mpr hq) hag
    exact (lift_iff_all_cap_check hc hlarge clarge ((ht q).mpr hq)
      (fun d => by rw [hlarge]; exact (finiteValue_mem (p d)).visible)
      (by rw [hlarge]; exact (finiteValue_mem γ).visible)).mp hr
  · intro hl p q γ hp hq hag
    exact (lift_iff_all_cap_check hc hlarge clarge hq
      (fun d => by rw [hlarge]; exact (finiteValue_mem (p d)).visible)
      (by rw [hlarge]; exact (finiteValue_mem γ).visible)).mpr
      (hl p q γ ((hs p).mp hp) ((ht q).mp hq) hag)

/-- Small-counterexample property: every failed grade-one clause has a lawful
counterexample in the same bounded finite alphabet, with every branch rejected. -/
theorem not_liftsAt_iff_finite_counterexample (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hsmall : CI.2 = 1) (hlarge : BJ.2 = 1)
    (csmall : Controller D CI) (clarge : Controller D BJ) :
    ¬ LiftsAt sem h ↔
      ∃ (p : D.below CI → Fin (inputBound D CI BJ + 1))
        (q : D.below BJ → Fin (inputBound D CI BJ + 1)) (γ : Fin (inputBound D CI BJ + 1)),
        FiniteRespect sem CI (fun d => finiteValue (p d)) ∧
        FiniteRespect sem BJ (fun d => finiteValue (q d)) ∧
        (∀ d, min (finiteValue (q (CellScheme.below.mono h d))) (finiteValue γ) =
          min (finiteValue (p d)) (finiteValue γ)) ∧
        ¬ CapCheck sem (CellScheme.below.mono h)
          (fun d => finiteValue (p d)) (fun d => finiteValue (q d)) (finiteValue γ) := by
  classical
  rw [liftsAt_iff_finiteTest hc h hsmall hlarge csmall clarge]
  simp only [FiniteTest, not_forall, exists_prop]

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GradeOneExecutable
section _Consolidated_004

/-! # Executable grade-one row queries

The executable data contains natural-number source ranks for every full
controller and triples recording the block-bottom implications at every nested
row. The interpretation of label zero is bottom, not ordinal zero. All other
label codes are proper natural ordinals. The checker uses only finite maxima,
natural comparisons, and Boolean flags; no ordinal comparison is executed.

The semantic adapter below requires exact source-order, source-bottom, and
nested-block identifications. A controller enumeration must be exhaustive.
Rejecting the resulting complete query is distinct from rejecting a proposed
witness. This file does not manufacture a consistent scheme from numerical data.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting.Executable

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

/-- Zero encodes bottom; positive codes encode proper natural ordinals. -/
noncomputable def value (n : ℕ) : ExtOrd := if n = 0 then ⊥ else ofOrd n

@[simp] theorem value_zero : value 0 = ⊥ := rfl

@[simp] theorem value_one : value 1 = ofOrd 1 := by simp [value]

@[simp] theorem value_eq_bot {n : ℕ} : value n = ⊥ ↔ n = 0 := by
  by_cases hn : n = 0 <;> simp [value, hn]

@[simp] theorem value_le {a b : ℕ} : value a ≤ value b ↔ a ≤ b := by
  by_cases ha : a = 0
  · simp only [ha, value_zero, bot_le, zero_le]
  by_cases hb : b = 0
  · simp only [hb, value_zero, le_bot_iff, value_eq_bot, ha, nonpos_iff_eq_zero]
  simp only [value, ite_eq_right ha, ite_eq_right hb, ofOrd_le_ofOrd]
  exact_mod_cast Iff.rfl

theorem value_mono : Monotone value := fun _ _ h => value_le.mpr h

@[simp] theorem value_lt {a b : ℕ} : value a < value b ↔ a < b := by
  simp only [lt_iff_le_not_ge, value_le]

@[simp] theorem value_inj {a b : ℕ} : value a = value b ↔ a = b := by
  simp only [le_antisymm_iff, value_le]

@[simp] theorem value_min (a b : ℕ) : value (min a b) = min (value a) (value b) :=
  value_mono.map_min

@[simp] theorem value_max (a b : ℕ) : value (max a b) = max (value a) (value b) :=
  value_mono.map_max

theorem value_visible (n : ℕ) : SelfVis 1 (value n) := by
  by_cases hn : n = 0
  · simp only [hn, value_zero]; exact selfVis_bot 1
  · simp only [value, ite_eq_right hn, selfVis_ofOrd_iff, finitePart_natCast]
    exact Nat.one_le_iff_ne_zero.mpr hn

theorem value_finiteValue {N : ℕ} (i : Fin (N + 1)) : value i.val = finiteValue i := rfl

section Propagation

variable {X Y : Type*} [Fintype X] [Fintype Y]

theorem value_sup (f : Y → ℕ) :
    value (Finset.univ.sup f) = Finset.univ.sup (fun y => value (f y)) :=
  Finset.apply_sup_eq_sup_comp_of_linearOrder value value_mono value_zero

/-- Exact interpretation of the numerical closure. Sources need only have the
same order; they are not changed in the semantic scheme. -/
theorem value_close {S : Type*} [LinearOrder S] (E : Y → ℕ) (F : Y → S)
    (horder : ∀ d e, E d ≤ E e ↔ F d ≤ F e)
    (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) (d : Y) :
    value (Propagation.close E embed p q γ d) =
      Propagation.close F embed (fun x => value (p x)) (fun y => value (q y)) (value γ) d := by
  unfold Propagation.close
  rw [value_max, value_sup, value_sup]
  congr 1 <;> apply Finset.sup_congr rfl <;> intro e _
  all_goals simp only [horder]; split_ifs <;> simp

theorem check_iff {E : Y → ℕ} {F : Y → ExtOrd}
    (horder : ∀ d e, E d ≤ E e ↔ F d ≤ F e)
    (hbot : ∀ d, E d = 0 ↔ F d = ⊥)
    (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) :
    Propagation.Check E embed p q γ ↔
      Propagation.Check F embed (fun x => value (p x)) (fun y => value (q y)) (value γ) := by
  simp only [Propagation.Check, ← value_close E F horder, value_le, value_lt,
    value_eq_bot, ← hbot]
  rfl

end Propagation

/-- Fixed finite data. A triple (c,d,e) records the implication at owner c
from a bottom capped reading at d to one at e. Cells remain distinct. -/
structure Data (Y C : Type*) where
  source : C → Y → ℕ
  blocks : Finset (Y × Y × Y)

namespace Data

variable {Y C X B : Type*} [Fintype Y] [Fintype C] [Fintype X] [Fintype B]
  [DecidableEq X] [DecidableEq Y]

/-- All nested-row bottom implications, including the actual owner cap. -/
def Blocks (T : Data Y C) (r : Y → ℕ) : Prop :=
  ∀ t ∈ T.blocks, (r t.2.1 = 0 ∨ r t.1 = 0) → (r t.2.2 = 0 ∨ r t.1 = 0)

/-- Lawfulness test: block implications and an exhaustive full-row order query. -/
def Respect (T : Data Y C) (r : Y → ℕ) : Prop :=
  T.Blocks r ∧ ∃ c, (∀ d e, T.source c d ≤ T.source c e → r d ≤ r e) ∧
    (∀ d, T.source c d = 0 → r d = 0)

/-- True flags denote bottom; the numerical seed one is the least positive label. -/
def seed (z : Y → Bool) (d : Y) : ℕ := if z d then 0 else 1

/-- Exact output query, not a test of a preselected witness. -/
def Lift (T : Data Y C) (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) : Prop :=
  (γ = 0 ∧ ∃ c, ∃ z : Y → Bool,
    Propagation.Check (T.source c) embed p (seed z) 1 ∧ T.Blocks (seed z)) ∨
  (γ ≠ 0 ∧ ∃ c, Propagation.Check (T.source c) embed p q γ)

instance (T : Data Y C) (r : Y → ℕ) : Decidable (T.Blocks r) :=
  inferInstanceAs (Decidable (∀ t ∈ T.blocks, _))

instance (T : Data Y C) (r : Y → ℕ) : Decidable (T.Respect r) :=
  inferInstanceAs (Decidable (T.Blocks r ∧ ∃ _, _))

instance (E : Y → ℕ) (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) :
    Decidable (Propagation.Check E embed p q γ) :=
  inferInstanceAs (Decidable ((_ : Prop) ∧ (_ : Prop) ∧ (_ : Prop)))

instance (T : Data Y C) (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) :
    Decidable (T.Lift embed p q γ) :=
  inferInstanceAs (Decidable ((_ : Prop) ∨ (_ : Prop)))

def liftCheck (T : Data Y C) (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) : Bool :=
  decide (T.Lift embed p q γ)

/-- At positive caps, do not evaluate the bottom-pattern search. -/
def fastLiftCheck (T : Data Y C) (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) : Bool :=
  if γ = 0 then
    decide (∃ c, ∃ z : Y → Bool,
      Propagation.Check (T.source c) embed p (seed z) 1 ∧ T.Blocks (seed z))
  else decide (∃ c, Propagation.Check (T.source c) embed p q γ)

omit [DecidableEq X] in
theorem fastLiftCheck_eq (T : Data Y C) (embed : X → Y)
    (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) :
    fastLiftCheck T embed p q γ = liftCheck T embed p q γ := by
  by_cases hγ : γ = 0 <;> simp [fastLiftCheck, liftCheck, Lift, hγ]

/-- Universal bounded test; no ordinal-valued variables occur. -/
def Universal (P : Data X B) (T : Data Y C) (embed : X → Y) (N : ℕ) : Prop :=
  ∀ (p : X → Fin (N + 1)) (q : Y → Fin (N + 1)) (γ : Fin (N + 1)),
    P.Respect (fun x => (p x).val) → T.Respect (fun y => (q y).val) →
    (∀ x, min (q (embed x)).val γ.val = min (p x).val γ.val) →
    T.Lift embed (fun x => (p x).val) (fun y => (q y).val) γ.val

instance (P : Data X B) (T : Data Y C) (embed : X → Y) (N : ℕ) :
    Decidable (Universal P T embed N) :=
  inferInstanceAs (Decidable (∀ (_ : X → Fin (N + 1)) (_ : Y → Fin (N + 1))
    (_ : Fin (N + 1)), _))

def universalCheck (P : Data X B) (T : Data Y C) (embed : X → Y) (N : ℕ) : Bool :=
  decide (Universal P T embed N)

/-- Screen each ambient once, then each prescription, before trying the caps.
This avoids recomputing the same row-law tests for every cap and boundary. -/
def screenedCheck (P : Data X B) (T : Data Y C) (embed : X → Y) (N : ℕ) : Bool :=
  decide (∀ (q : Y → Fin (N + 1)), T.Respect (fun y => (q y).val) →
    ∀ (p : X → Fin (N + 1)), P.Respect (fun x => (p x).val) →
    ∀ (γ : Fin (N + 1)),
      (∀ x, min (q (embed x)).val γ.val = min (p x).val γ.val) →
      T.fastLiftCheck embed (fun x => (p x).val) (fun y => (q y).val) γ.val = true)

/-- Screening changes only evaluation order; every input and output branch is retained. -/
theorem screenedCheck_eq (P : Data X B) (T : Data Y C) (embed : X → Y) (N : ℕ) :
    screenedCheck P T embed N = universalCheck P T embed N := by
  unfold screenedCheck universalCheck
  simp only [fastLiftCheck_eq, liftCheck, decide_eq_true_eq]
  congr 1
  apply propext
  constructor
  · intro hs p q γ hp hq hag
    exact hs q hq p hp γ hag
  · intro hs q hq p hp γ hag
    exact hs p q γ hp hq hag

end Data

section Semantics

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ CI : Finset ι × ℕ} {C B : Type*}

/-- Exact identification with an existing scheme. The block soundness field
excludes spurious triples; completeness retains every actual nested occurrence.
No respect or lifting assumption is concealed in the data identification. -/
structure Realizes (T : Data (D.below BJ) C) (sem : Semantics D) where
  owner : C → Controller D BJ
  covers : Function.Surjective owner
  source_order : ∀ c d e, T.source c d ≤ T.source c e ↔
    (owner c).row sem d ≤ (owner c).row sem e
  source_bottom : ∀ c d, T.source c d = 0 ↔ (owner c).row sem d = ⊥
  blocks_sound : ∀ c d e, (c, d, e) ∈ T.blocks →
    ∃ hd : GradedLe (D.cell d.1) (D.cell c.1),
    ∃ he : GradedLe (D.cell e.1) (D.cell c.1),
      blockFloor (sem.E c.1 ⟨d.1, hd⟩) = blockFloor (sem.E c.1 ⟨e.1, he⟩)
  blocks_complete : ∀ (c : D.below BJ) (d e : D.below (D.cell c.1)),
    blockFloor (sem.E c.1 d) = blockFloor (sem.E c.1 e) →
    (c, CellScheme.below.incl c d, CellScheme.below.incl c e) ∈ T.blocks

namespace Realizes

variable {T : Data (D.below BJ) C} (R : Realizes T sem)

include R

theorem blocks_iff (r : D.below BJ → ℕ) :
    T.Blocks r ↔ RowBlockBottom sem BJ (fun d => value (r d)) := by
  constructor
  · intro h c d e heq hz
    have hh := h _ (R.blocks_complete c d e heq)
    simpa only [min_eq_bot, value_eq_bot] using
      hh (by simpa only [min_eq_bot, value_eq_bot] using hz)
  · intro h ⟨c, d, e⟩ ht hz
    obtain ⟨hd, he, hb⟩ := R.blocks_sound c d e ht
    have hh := h c ⟨d.1, hd⟩ ⟨e.1, he⟩ hb
    change min (value (r d)) (value (r c)) = ⊥ →
      min (value (r e)) (value (r c)) = ⊥ at hh
    simpa only [min_eq_bot, value_eq_bot] using
      hh (by simpa only [min_eq_bot, value_eq_bot] using hz)

theorem finiteRespect_iff (r : D.below BJ → ℕ) :
    T.Respect r ↔ FiniteRespect sem BJ (fun d => value (r d)) := by
  constructor
  · rintro ⟨hb, c, hord, hbot⟩
    refine ⟨(R.blocks_iff r).mp hb, R.owner c, ?_, ?_⟩
    · intro d e hde
      exact value_le.mpr (hord d e ((R.source_order c d e).mpr hde))
    · intro d hd
      exact value_eq_bot.mpr (hbot d ((R.source_bottom c d).mpr hd))
  · rintro ⟨hb, c, hord, hbot⟩
    obtain ⟨i, rfl⟩ := R.covers c
    refine ⟨(R.blocks_iff r).mpr hb, i, ?_, ?_⟩
    · intro d e hde
      exact value_le.mp (hord d e ((R.source_order i d e).mp hde))
    · intro d hd
      exact value_eq_bot.mp (hbot d ((R.source_bottom i d).mp hd))

theorem respects_iff (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) (r : D.below BJ → ℕ) :
    T.Respect r ↔ RespectsSemanticsBelow sem BJ (fun d => value (r d)) := by
  rw [respects_iff_finiteRespect hc hgrade c₀ (fun d => hgrade ▸ value_visible (r d))]
  exact R.finiteRespect_iff r

omit R in
theorem seed_value (z : D.below BJ → Bool) :
    (fun d => value (Data.seed z d)) = BottomPattern.seed z := by
  funext d
  cases h : z d <;> simp [Data.seed, BottomPattern.seed, h, value]

theorem seed_blocks_iff (z : D.below BJ → Bool) :
    T.Blocks (Data.seed z) ↔ BottomPattern.Compatible sem z := by
  rw [R.blocks_iff, seed_value, BottomPattern.compatible_iff]

variable {X : Type*} [Fintype X] [Fintype (D.below BJ)]

/-- Every branch of the finite output query is identified with the semantic
test, in both directions. This theorem uses no consistency assumption. -/
theorem capCheck_iff (embed : X → D.below BJ) (p : X → ℕ)
    (q : D.below BJ → ℕ) (γ : ℕ) :
    T.Lift embed p q γ ↔
      CapCheck sem embed (fun x => value (p x)) (fun d => value (q d)) (value γ) := by
  have hp c : Propagation.Check (T.source c) embed p q γ ↔
      Propagation.Check ((R.owner c).row sem) embed
        (fun x => value (p x)) (fun d => value (q d)) (value γ) :=
    check_iff (R.source_order c) (R.source_bottom c) embed p q γ
  have hb c z : Propagation.Check (T.source c) embed p (Data.seed z) 1 ↔
      Propagation.Check ((R.owner c).row sem) embed
        (fun x => value (p x)) (BottomPattern.seed z) (ofOrd 1) := by
    simpa only [seed_value, value_one] using
      check_iff (R.source_order c) (R.source_bottom c) embed p (Data.seed z) 1
  constructor
  · rintro (⟨hg, c, z, hc, hz⟩ | ⟨hg, c, hc⟩)
    · refine Or.inl ⟨value_eq_bot.mpr hg, R.owner c, z, ?_,
        (R.seed_blocks_iff z).mp hz⟩
      simpa only [Propagation.check_iff] using (hb c z).mp hc
    · refine Or.inr ⟨fun h => hg (value_eq_bot.mp h), R.owner c, ?_⟩
      simpa only [Propagation.check_iff] using (hp c).mp hc
  · rintro (⟨hg, c, z, hc, hz⟩ | ⟨hg, c, hc⟩)
    · obtain ⟨i, rfl⟩ := R.covers c
      refine Or.inl ⟨value_eq_bot.mp hg, i, z, (hb i z).mpr ?_,
        (R.seed_blocks_iff z).mpr hz⟩
      simpa only [Propagation.check_iff] using hc
    · obtain ⟨i, rfl⟩ := R.covers c
      refine Or.inr ⟨fun h => hg (value_eq_bot.mpr h), i, (hp i).mpr ?_⟩
      simpa only [Propagation.check_iff] using hc

variable [Fintype C]

/-- A passing computation is equivalent to an actual lift; the ambient's
lawfulness is checked by the numerical test, not assumed as an ordinal completion. -/
theorem liftCheck_iff [DecidableEq (D.below BJ)]
    (hc : sem.IsConsistent) (hgrade : BJ.2 = 1) (c₀ : Controller D BJ)
    (embed : X → D.below BJ) (p : X → ℕ) (q : D.below BJ → ℕ) (γ : ℕ)
    (hq : T.Respect q) :
    T.liftCheck embed p q γ = true ↔
      HasLift (sem := sem) embed (fun x => value (p x))
        (fun d => value (q d)) (value γ) := by
  rw [Data.liftCheck, decide_eq_true_eq, R.capCheck_iff]
  exact (lift_iff_all_cap_check hc hgrade c₀ ((R.respects_iff hc hgrade c₀ q).mp hq)
    (fun x => hgrade ▸ value_visible (p x)) (hgrade ▸ value_visible γ)).symm

/-- With the exact data and lawful ambient, a false *complete* check rules out
every lift, unlike rejection of a single serialized witness. -/
theorem liftCheck_false_iff [DecidableEq (D.below BJ)]
    (hc : sem.IsConsistent) (hgrade : BJ.2 = 1) (c₀ : Controller D BJ)
    (embed : X → D.below BJ) (p : X → ℕ) (q : D.below BJ → ℕ) (γ : ℕ)
    (hq : T.Respect q) :
    T.liftCheck embed p q γ = false ↔
      ¬ HasLift (sem := sem) embed (fun x => value (p x))
        (fun d => value (q d)) (value γ) := by
  rw [← R.liftCheck_iff hc hgrade c₀ embed p q γ hq]
  exact Bool.eq_false_iff

end Realizes

variable [Fintype B] [Fintype C] [Fintype (D.below CI)] [Fintype (D.below BJ)]
  [DecidableEq (D.below CI)] [DecidableEq (D.below BJ)]

/-- The executable universal test is equivalent to the literal unrestricted
grade-one clause. The numerical bound is identified explicitly, so executing
the test never has to compute a classical cardinality or an ordinal. -/
theorem universalCheck_iff (P : Data (D.below CI) B) (T : Data (D.below BJ) C)
    (RP : Realizes P sem) (RT : Realizes T sem) (hc : sem.IsConsistent)
    (h : GradedLe CI BJ) (hsmall : CI.2 = 1) (hlarge : BJ.2 = 1)
    (csmall : Controller D CI) (clarge : Controller D BJ)
    (N : ℕ) (hN : N = inputBound D CI BJ) :
    Data.universalCheck P T (CellScheme.below.mono h) N = true ↔ LiftsAt sem h := by
  rw [Data.universalCheck, decide_eq_true_eq,
    liftsAt_iff_finiteTest hc h hsmall hlarge csmall clarge, ← hN]
  unfold Data.Universal FiniteTest
  simp only [← value_finiteValue, ← RP.finiteRespect_iff, ← RT.finiteRespect_iff,
    ← RT.capCheck_iff, ← value_min, value_inj]
  simp only [Data.Lift, Propagation.check_iff]

end Semantics

end VaughtConjecture.Knight.FullRowLifting.Executable

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GradeOneSectionLifting
section _Consolidated_005

/-! # Grade-one sections give capped lifts under a common full-row order

A lawful section and a lawful ambient that follow the same full-row source
order can be joined by the finite least-order closure. Positive cap agreement
retains the ambient's bottom pattern, so the existing locality-repair theorem
proves respect without assuming composition of faithful transformations.

In particular, a unique full controller makes the common-order condition
automatic. At such a grade-one target, arbitrary sections are equivalent to
unrestricted capped lifting. Every target occurrence is retained, and neither
the external cap nor any prescribed label is changed. Bottom uses the supplied
section itself. This does not identify a KVC scheme or apply to mixed grades.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

namespace Propagation

section Order

variable {X Y S L : Type*} [Fintype X] [Fintype Y]
  [LinearOrder S] [OrderBot S] [LinearOrder L] [OrderBot L]

/-- If the prescription and ambient obey one source order, cap agreement
is enough for the least closure to pass. No assumption on the cap is needed
for this purely ordered statement. -/
theorem check_of_compatible_order {E : Y → S} {embed : X → Y}
    {p : X → L} {q : Y → L} {γ : L}
    (hp : ∀ x y, E (embed x) ≤ E (embed y) → p x ≤ p y)
    (hq : ∀ d e, E d ≤ E e → q d ≤ q e)
    (hpb : ∀ x, E (embed x) = ⊥ → p x = ⊥)
    (hqb : ∀ d, E d = ⊥ → q d = ⊥)
    (hag : ∀ x, min (q (embed x)) γ = min (p x) γ) :
    Check E embed p q γ := by
  refine ⟨?_, ?_, ?_⟩
  · intro d hd
    apply max_le
    · apply Finset.sup_le
      intro e _
      split_ifs with he
      · exact (min_le_left _ _).trans (hq e d he)
      · exact bot_le
    · apply Finset.sup_le
      intro x _
      split_ifs with hx
      · have he : q (embed x) < γ := (hq _ _ hx).trans_lt hd
        have hpin := ((cap_eq_iff_profile _ _ _).mp (hag x).symm).1 he
        exact hpin ▸ hq _ _ hx
      · exact bot_le
  · intro x
    apply max_le
    · apply Finset.sup_le
      intro e _
      split_ifs with he
      · calc
          min (q e) γ ≤ min (q (embed x)) γ := min_le_min_right _ (hq _ _ he)
          _ = min (p x) γ := hag x
          _ ≤ p x := min_le_left _ _
      · exact bot_le
    · apply Finset.sup_le
      intro y _
      split_ifs with hy
      · exact hp y x hy
      · exact bot_le
  · intro d hd
    apply le_bot_iff.mp
    apply max_le
    · apply Finset.sup_le
      intro e _
      split_ifs with he
      · rw [hqb e (le_bot_iff.mp (he.trans_eq hd)), min_bot_left]
      · exact bot_le
    · apply Finset.sup_le
      intro x _
      split_ifs with hx
      · exact (hpb x (le_bot_iff.mp (hx.trans_eq hd))).le
      · exact bot_le

end Order

end Propagation

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ CI : Finset ι × ℕ}

noncomputable local instance (J : Finset ι × ℕ) : Fintype (D.below J) := Fintype.ofFinite _

/-- One full row whose source comparisons and bottom sources hold in every
full row. This is structural data, not an assumed existence of sections. -/
structure CommonOrder (c : Controller D BJ) : Prop where
  order : ∀ a : Controller D BJ, ∀ d e,
    c.row sem d ≤ c.row sem e → a.row sem d ≤ a.row sem e
  bottom : ∀ a : Controller D BJ, ∀ d,
    c.row sem d = ⊥ → a.row sem d = ⊥

/-- Uniqueness at this target, not global index injectivity, suffices. -/
theorem commonOrder_of_unique (c : Controller D BJ)
    (hu : ∀ a : Controller D BJ, a = c) : CommonOrder (sem := sem) c where
  order a d e h := by simpa only [hu a] using h
  bottom a d h := by simpa only [hu a] using h

/-- Every lawful labelling follows the common row order and its bottom set. -/
theorem CommonOrder.of_respects {c : Controller D BJ}
    (H : CommonOrder (sem := sem) c) (hgrade : BJ.2 = 1)
    {q : D.below BJ → ExtOrd} (hq : RespectsSemanticsBelow sem BJ q) :
    (∀ d e, c.row sem d ≤ c.row sem e → q d ≤ q e) ∧
      (∀ d, c.row sem d = ⊥ → q d = ⊥) := by
  obtain ⟨a, τ, hτ, _, he⟩ := exists_full_row_representation hgrade c hq
  constructor
  · intro d e hde
    rw [← he d, ← he e]
    exact hτ.mono (H.order a d e hde)
  · intro d hd
    rw [← he d, H.bottom a d hd, hτ.bot]

/-- Any lawful section gives a cap-preserving lift against any compatible
lawful ambient under the common-order condition. The protected map is arbitrary;
it need not be injective or enumerate an entire face. -/
theorem lift_of_section_commonOrder (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    {c : Controller D BJ} (H : CommonOrder (sem := sem) c)
    {X : Type*} [Finite X] {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hγ : SelfVis BJ.2 γ)
    (hag : ∀ x, min (q (embed x)) γ = min (p x) γ)
    (hs : ∃ s, RespectsSemanticsBelow sem BJ s ∧ ∀ x, s (embed x) = p x) :
    HasLift (sem := sem) embed p q γ := by
  let := Fintype.ofFinite X
  obtain ⟨s, hs, hsp⟩ := hs
  by_cases hb : γ = ⊥
  · exact ⟨s, hs, by simp [hb], hsp⟩
  obtain ⟨hsord, hsbot⟩ := H.of_respects hgrade hs
  obtain ⟨hqord, hqbot⟩ := H.of_respects hgrade hq
  have hpord : ∀ x y, c.row sem (embed x) ≤ c.row sem (embed y) → p x ≤ p y := by
    intro x y hxy
    rw [← hsp x, ← hsp y]
    exact hsord _ _ hxy
  have hpbot : ∀ x, c.row sem (embed x) = ⊥ → p x = ⊥ := by
    intro x hx
    rw [← hsp x]
    exact hsbot _ hx
  have hpvis : ∀ x, SelfVis BJ.2 (p x) := by
    intro x
    have hv : SelfVis (D.grade (embed x).1) (s (embed x)) := (hs.orderly (embed x)).symm
    rw [grade_eq_one hgrade (embed x), hsp x, ← hgrade] at hv
    exact hv
  exact ⟨_, least_lift_of_check hc hgrade hq hpvis hγ hb c
    (Propagation.check_of_compatible_order hpord hqord hpbot hqbot hag)⟩

/-- At a unique grade-one target the only existence obligation is a section. -/
theorem lift_iff_section_of_unique (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c : Controller D BJ) (hu : ∀ a : Controller D BJ, a = c)
    {X : Type*} [Finite X] {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hγ : SelfVis BJ.2 γ)
    (hag : ∀ x, min (q (embed x)) γ = min (p x) γ) :
    HasLift (sem := sem) embed p q γ ↔
      ∃ s, RespectsSemanticsBelow sem BJ s ∧ ∀ x, s (embed x) = p x := by
  constructor
  · rintro ⟨s, hs, _, hsp⟩
    exact ⟨s, hs, hsp⟩
  · exact lift_of_section_commonOrder hc hgrade (commonOrder_of_unique c hu) hq hγ hag

/-- The full literal clause reduces to arbitrary lawful face sections.
The reverse implication uses an actual consistent row at bottom cap. -/
theorem liftsAt_iff_sections_of_unique (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hgrade : BJ.2 = 1) (c : Controller D BJ) (hu : ∀ a : Controller D BJ, a = c) :
    LiftsAt sem h ↔ ∀ p : D.below CI → ExtOrd,
      RespectsSemanticsBelow sem CI p → ∃ s, RespectsSemanticsBelow sem BJ s ∧
        ∀ x, s (CellScheme.below.mono h x) = p x := by
  constructor
  · intro hl p hp
    obtain ⟨s, hs, _, hsp⟩ := hl p (c.row sem) ⊥ hp (c.row_respects hc)
      (selfVis_bot _) (by simp)
    exact ⟨s, hs, hsp⟩
  · intro hsec p q γ hp hq hγ hag
    exact (lift_iff_section_of_unique hc hgrade c hu hq hγ hag).mpr (hsec p hp)

/-- Source information at a face: comparisons and bottom reads required by
the target row are already required by the face row. No label appears here. -/
structure RowTrace (h : GradedLe CI BJ) (b : Controller D CI) (c : Controller D BJ) : Prop where
  order : ∀ d e, c.row sem (CellScheme.below.mono h d) ≤
    c.row sem (CellScheme.below.mono h e) → b.row sem d ≤ b.row sem e
  bottom : ∀ d, c.row sem (CellScheme.below.mono h d) = ⊥ → b.row sem d = ⊥

/-- Literal restriction of the row supplies the trace condition. This is the
form used by a family of mixed rows obtained by restricting one donor row. -/
theorem rowTrace_of_restriction (h : GradedLe CI BJ)
    (b : Controller D CI) (c : Controller D BJ)
    (he : ∀ d, c.row sem (CellScheme.below.mono h d) = b.row sem d) :
    RowTrace (sem := sem) h b c where
  order d e hd := by simpa only [he] using hd
  bottom d hd := by simpa only [he] using hd

/-- Positive-cap lifting follows directly from structural row traces and
common full-row orders on the face and target. No face-completion hypothesis
is required. Bottom-cap sections remain a separate obligation. -/
theorem positive_lift_of_rowTrace (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    {b : Controller D CI} {c : Controller D BJ}
    (Hb : CommonOrder (sem := sem) b) (Hc : CommonOrder (sem := sem) c)
    (Ht : RowTrace (sem := sem) h b c)
    {p : D.below CI → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hp : RespectsSemanticsBelow sem CI p) (hq : RespectsSemanticsBelow sem BJ q)
    (hγ : SelfVis BJ.2 γ) (hne : γ ≠ ⊥)
    (hag : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    HasLift (sem := sem) (CellScheme.below.mono h) p q γ := by
  obtain ⟨hpo, hpb⟩ := Hb.of_respects hface hp
  obtain ⟨hqo, hqb⟩ := Hc.of_respects htarget hq
  have hv : ∀ d, SelfVis BJ.2 (p d) := by
    intro d
    have hh : SelfVis (D.grade d.1) (p d) := (hp.orderly d).symm
    rwa [grade_eq_one hface d, ← htarget] at hh
  exact ⟨_, least_lift_of_check hc htarget hq hv hγ hne c
    (Propagation.check_of_compatible_order
      (fun d e he => hpo d e (Ht.order d e he)) hqo
      (fun d he => hpb d (Ht.bottom d he)) hqb hag)⟩

/-- Structural index injectivity supplies the unique-controller specialization. -/
theorem liftsAt_iff_sections_of_cell_injective (hc : sem.IsConsistent)
    (hinj : Function.Injective D.cell) (h : GradedLe CI BJ)
    (hgrade : BJ.2 = 1) (c : Controller D BJ) :
    LiftsAt sem h ↔ ∀ p : D.below CI → ExtOrd,
      RespectsSemanticsBelow sem CI p → ∃ s, RespectsSemanticsBelow sem BJ s ∧
        ∀ x, s (CellScheme.below.mono h x) = p x :=
  liftsAt_iff_sections_of_unique hc h hgrade c
    (fun a => Subtype.ext (hinj (a.2.trans c.2.symm)))

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GradeOneBottomCuts
section _Consolidated_006

/-! # Bottom patterns are source cuts

For a fixed full row, every source-monotone labelling has an initial-segment
bottom set. Thus at most n+1 cuts replace the 2^n Boolean bottom patterns in
the exact grade-one query. All nested block implications are still checked.
This is an equivalence, not heuristic pruning or a new consistency theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

namespace BottomCut

variable {Y X S L : Type*} [LinearOrder S] [LinearOrder L] [OrderBot L]

/-- None is the empty bottom set. A selected occurrence supplies a closed
source cut, retaining ties and all distinct occurrences. -/
def flag (E : Y → S) : Option Y → Y → Bool
  | none, _ => false
  | some a, d => decide (E d ≤ E a)

/-- The binary seed for any nonbottom value u. -/
def seed (u : L) (z : Y → Bool) (d : Y) : L := if z d then ⊥ else u

theorem seed_eq_bot {u : L} (hu : u ≠ ⊥) (z : Y → Bool) (d : Y) :
    seed u z d = ⊥ ↔ z d = true := by
  cases hz : z d <;> simp [seed, hz, hu]

/-- A finite source-monotone labelling has one of the n+1 source-cut patterns. -/
theorem exists_flag [Finite Y] {E : Y → S} {r : Y → L}
    (hr : ∀ d e, E d ≤ E e → r d ≤ r e) :
    ∃ a : Option Y, ∀ d, flag E a d = true ↔ r d = ⊥ := by
  classical
  by_cases hb : ∃ d, r d = ⊥
  · let Z := {d : Y // r d = ⊥}
    have : Nonempty Z := ⟨⟨hb.choose, hb.choose_spec⟩⟩
    obtain ⟨a, ha⟩ := Finite.exists_max (fun d : Z => E d.1)
    refine ⟨some a.1, fun d => ?_⟩
    simp only [flag, decide_eq_true_eq]
    constructor
    · intro hd
      exact le_bot_iff.mp ((hr d a.1 hd).trans_eq a.2)
    · intro hd
      exact ha ⟨d, hd⟩
  · refine ⟨none, fun d => ?_⟩
    simp only [flag, Bool.false_eq_true, false_iff]
    exact fun hd => hb ⟨d, hd⟩

variable [Fintype X] [Fintype Y] [OrderBot S]

/-- Passing an order-closure check forces its chosen Boolean flags to be a
source cut. Hence replacing arbitrary flags by cuts loses no passing branch. -/
theorem flag_of_check {E : Y → S} {embed : X → Y} {p : X → L}
    {u : L} (hu : u ≠ ⊥) {z : Y → Bool}
    (h : Propagation.Check E embed p (seed u z) u) :
    ∃ a : Option Y, flag E a = z := by
  obtain ⟨r, hr, _, hcap, _⟩ := Propagation.check_iff.mp h
  obtain ⟨a, ha⟩ := exists_flag hr
  refine ⟨a, funext fun d => Bool.eq_iff_iff.mpr ?_⟩
  have hb : r d = ⊥ ↔ seed u z d = ⊥ := by
    have he : min (r d) u = ⊥ ↔ min (seed u z d) u = ⊥ := by rw [hcap d]
    simpa only [min_eq_bot, hu, or_false] using he
  exact (ha d).trans (hb.trans (seed_eq_bot hu z d))

end BottomCut

section Semantic

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

noncomputable local instance : Fintype (D.below BJ) := Fintype.ofFinite _

/-- Exact bottom-cap test with source cuts rather than arbitrary flags.
The complete controller disjunction and every block condition are retained. -/
theorem bottom_lift_iff_exists_cut (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {X : Type*} [Fintype X] {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} (hp : ∀ x, SelfVis BJ.2 (p x)) :
    HasLift (sem := sem) embed p q ⊥ ↔
      ∃ c : Controller D BJ, ∃ a : Option (D.below BJ),
        BottomPattern.Check (sem := sem) c (BottomCut.flag (c.row sem) a) embed p := by
  rw [bottom_lift_iff_exists_check hc hgrade c₀ hp]
  constructor
  · rintro ⟨c, z, hz⟩
    obtain ⟨a, ha⟩ := BottomCut.flag_of_check (ofOrd_ne_bot 1) hz.1
    exact ⟨c, a, ha.symm ▸ hz⟩
  · rintro ⟨c, a, ha⟩
    exact ⟨c, BottomCut.flag (c.row sem) a, ha⟩

/-- At a unique grade-one target, all cap-compatible lawful ambients have
the same lift-existence answer: the prescription's n+1 section-cut tests. -/
theorem lift_iff_fixed_cut_of_unique (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c : Controller D BJ) (hu : ∀ a : Controller D BJ, a = c)
    {X : Type*} [Fintype X] {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hp : ∀ x, SelfVis BJ.2 (p x))
    (hγ : SelfVis BJ.2 γ)
    (hag : ∀ x, min (q (embed x)) γ = min (p x) γ) :
    HasLift (sem := sem) embed p q γ ↔
      ∃ a : Option (D.below BJ),
        BottomPattern.Check (sem := sem) c (BottomCut.flag (c.row sem) a) embed p := by
  have he : HasLift (sem := sem) embed p q γ ↔ HasLift (sem := sem) embed p q ⊥ := by
    rw [lift_iff_section_of_unique hc hgrade c hu hq hγ hag,
      lift_iff_section_of_unique hc hgrade c hu hq (selfVis_bot _) (by simp)]
  rw [he, bottom_lift_iff_exists_cut hc hgrade c hp]
  constructor
  · rintro ⟨b, a, ha⟩
    exact ⟨a, hu b ▸ ha⟩
  · rintro ⟨a, ha⟩
    exact ⟨c, a, ha⟩

end Semantic

namespace Executable.Data

variable {X Y C : Type*} [Fintype X] [Fintype Y] [Fintype C] [DecidableEq Y]

/-- Only the n+1 initial-segment bottom patterns are needed. The positive
branch is unchanged; the external bottom cap is never replaced by the seed. -/
def cutLiftCheck (T : Data Y C) (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) : Bool :=
  if γ = 0 then
    decide (∃ c, ∃ a : Option Y,
      Propagation.Check (T.source c) embed p (seed (BottomCut.flag (T.source c) a)) 1 ∧
        T.Blocks (seed (BottomCut.flag (T.source c) a)))
  else decide (∃ c, Propagation.Check (T.source c) embed p q γ)

/-- Equality holds for all raw finite data, not merely semantically lawful
inputs. The old nested block tests are transported without changing flags. -/
theorem cutLiftCheck_eq
    (T : Data Y C) (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) :
    T.cutLiftCheck embed p q γ = T.liftCheck embed p q γ := by
  rw [← fastLiftCheck_eq]
  unfold cutLiftCheck fastLiftCheck
  by_cases hγ : γ = 0
  · simp only [hγ, ↓reduceIte]
    congr 1
    apply propext
    constructor
    · rintro ⟨c, a, ha⟩
      exact ⟨c, BottomCut.flag (T.source c) a, ha⟩
    · rintro ⟨c, z, hz⟩
      obtain ⟨a, ha⟩ := BottomCut.flag_of_check (by decide : (1 : ℕ) ≠ ⊥) hz.1
      exact ⟨c, a, ha.symm ▸ hz⟩
  · simp only [hγ, ↓reduceIte]

/-- The universal checker with the same input domain, now using cut branches. -/
def cutUniversalCheck [DecidableEq X] {B : Type*} [Fintype B]
    (P : Data X B) (T : Data Y C) (embed : X → Y) (N : ℕ) : Bool :=
  decide (∀ (q : Y → Fin (N + 1)), T.Respect (fun y => (q y).val) →
    ∀ (p : X → Fin (N + 1)), P.Respect (fun x => (p x).val) →
    ∀ (γ : Fin (N + 1)),
      (∀ x, min (q (embed x)).val γ.val = min (p x).val γ.val) →
      T.cutLiftCheck embed (fun x => (p x).val) (fun y => (q y).val) γ.val = true)

theorem cutUniversalCheck_eq [DecidableEq X]
    {B : Type*} [Fintype B] (P : Data X B) (T : Data Y C) (embed : X → Y) (N : ℕ) :
    cutUniversalCheck P T embed N = universalCheck P T embed N := by
  rw [← screenedCheck_eq]
  simp only [cutUniversalCheck, screenedCheck, cutLiftCheck_eq, fastLiftCheck_eq]

end Executable.Data

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.GradeOneCutExtension
section _Consolidated_007

/-! # Appending a source above the inherited inventory

Inherited cuts extend with the new occurrence nonbottom. If the new owner's
old block triples copy a source-maximal donor, their bottom implications add
no restriction on those cuts. The new all-bottom cut is also permitted.

The block table is an explicit hypothesis, not a constructed row or scheme.
This proves bottom-pattern preservation only: source witnesses, geometry,
availability, prescribed labels, and successor closure are not supplied.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting.BottomCut

variable {Y S : Type*} [LinearOrder S]

/-- The new occurrence is none; every old occurrence is retained by some. -/
def adjoin (E : Y → S) (κ : S) : Option Y → S
  | none => κ
  | some d => E d

/-- Extend flags without killing the new occurrence. -/
def extend (z : Y → Bool) : Option Y → Bool
  | none => false
  | some d => z d

theorem flag_adjoin_old (E : Y → S) (κ : S) (hκ : ∀ d, E d < κ) (a : Option Y) :
    flag (adjoin E κ) (a.map some) = extend (flag E a) := by
  funext d
  cases a with
  | none => cases d <;> rfl
  | some a =>
    cases d with
    | none => simp only [flag, Option.map_some, adjoin, not_le_of_gt (hκ a), decide_false, extend]
    | some d => rfl

theorem flag_adjoin_top (E : Y → S) (κ : S) (hκ : ∀ d, E d ≤ κ) :
    flag (adjoin E κ) (some none) = fun _ => true := by
  funext d
  cases d <;> simp [flag, adjoin, hκ]

/-- Nested block implications, written directly on the bottom flags. -/
def Closed (B : Y → Y → Y → Prop) (z : Y → Bool) : Prop :=
  ∀ c d e, B c d e → (z d = true ∨ z c = true) → (z e = true ∨ z c = true)

instance [Fintype Y] (B : Y → Y → Y → Prop) [∀ c d e, Decidable (B c d e)]
    (z : Y → Bool) : Decidable (Closed B z) :=
  inferInstanceAs (Decidable (∀ c d e, B c d e →
    (z d = true ∨ z c = true) → (z e = true ∨ z c = true)))

/-- Retain all old triples, copy a donor's old triples to the new owner,
and give the fresh occurrence its own block. No cross-block triple is added. -/
def donorBlocks (B : Y → Y → Y → Prop) (t : Y) :
    Option Y → Option Y → Option Y → Prop
  | some c, some d, some e => B c d e
  | none, some d, some e => B t d e
  | none, none, none => True
  | _, _, _ => False

instance (B : Y → Y → Y → Prop) [∀ c d e, Decidable (B c d e)]
    (t : Y) (c d e : Option Y) : Decidable (donorBlocks B t c d e) := by
  cases c <;> cases d <;> cases e <;> unfold donorBlocks <;> infer_instance

/-- If killing the donor kills all old occurrences, copying its blocks
introduces no additional bottom restriction when the new owner is nonbottom. -/
theorem closed_extend_iff (B : Y → Y → Y → Prop) (t : Y) (z : Y → Bool)
    (ht : z t = true → ∀ d, z d = true) :
    Closed (donorBlocks B t) (extend z) ↔ Closed B z := by
  constructor
  · intro h c d e hb hz
    exact h (some c) (some d) (some e) hb hz
  · intro h c d e hb hz
    cases c with
    | some c =>
      cases d <;> cases e <;> simp only [donorBlocks] at hb
      exact h _ _ _ hb hz
    | none =>
      cases d with
      | none => simp only [extend, Bool.false_eq_true, or_self] at hz
      | some d =>
        cases e with
        | none => exact False.elim hb
        | some e =>
          have hd : z d = true := by simpa only [extend, Bool.false_eq_true, or_false] using hz
          have he : z e = true := by
            rcases h t d e hb (Or.inl hd) with he | ht'
            · exact he
            · exact ht ht' e
          exact Or.inl he

/-- At a source-maximal donor, every inherited cut satisfies the needed
condition. The new source and copied blocks therefore preserve all old cuts. -/
theorem closed_adjoin_cut_iff (E : Y → S) (κ : S) (hκ : ∀ d, E d < κ)
    (B : Y → Y → Y → Prop) (t : Y) (ht : ∀ d, E d ≤ E t) (a : Option Y) :
    Closed (donorBlocks B t) (flag (adjoin E κ) (a.map some)) ↔
      Closed B (flag E a) := by
  rw [flag_adjoin_old E κ hκ]
  apply closed_extend_iff
  intro hz d
  cases a with
  | none => contradiction
  | some a =>
    simp only [flag, decide_eq_true_eq] at hz ⊢
    exact (ht d).trans hz

theorem closed_all_bottom (B : Y → Y → Y → Prop) : Closed B (fun _ => true) := by
  intro c d e _ _
  exact Or.inl rfl

theorem closed_adjoin_top (E : Y → S) (κ : S) (hκ : ∀ d, E d ≤ κ)
    (B : Y → Y → Y → Prop) (t : Y) :
    Closed (donorBlocks B t) (flag (adjoin E κ) (some none)) := by
  rw [flag_adjoin_top E κ hκ]
  exact closed_all_bottom _

/-- The Boolean predicate is exactly the executable check's nested blocks. -/
theorem blocks_seed_iff {C : Type*} (T : Executable.Data Y C) (z : Y → Bool) :
    T.Blocks (Executable.Data.seed z) ↔ Closed (fun c d e => (c, d, e) ∈ T.blocks) z := by
  simp only [Executable.Data.Blocks, Closed]
  have hs (d : Y) : Executable.Data.seed z d = 0 ↔ z d = true := by
    cases hz : z d <;> simp [Executable.Data.seed, hz]
  simp only [hs, Prod.forall]

end VaughtConjecture.Knight.FullRowLifting.BottomCut

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.GradeOneCutTrace
section _Consolidated_008

/-! # A structural criterion for all grade-one face lifts

With common full-row orders on the face and target, unrestricted lifting
is equivalent to source-order trace and extension of admissible bottom cuts.
Both conditions concern the source rows only: no section, lawful completion,
ambient, or output-label search is hidden in the structural criterion.

Unique full controllers supply common order. All actual nested block laws,
bottom sources, and distinct occurrences are retained. This is grade one
only, and is not a native identification of KVC's semantics.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

namespace BottomCut

variable {Y S : Type*} [LinearOrder S]

/-- The binary seed of a source cut is source-monotone. -/
theorem seed_order (E : Y → S) (a : Option Y) (d e : Y) (hde : E d ≤ E e) :
    BottomPattern.seed (flag E a) d ≤ BottomPattern.seed (flag E a) e := by
  by_cases he : flag E a e = true
  · have hd : flag E a d = true := by
      cases a with
      | none => contradiction
      | some a =>
        simp only [flag, decide_eq_true_eq] at he ⊢
        exact hde.trans he
    simp only [BottomPattern.seed, hd, ↓reduceIte, he, Std.le_refl]
  · simp only [BottomPattern.seed, ite_eq_right he]
    split_ifs <;> simp

end BottomCut

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ CI : Finset ι × ℕ}

noncomputable local instance (J : Finset ι × ℕ) : Fintype (D.below J) := Fintype.ofFinite _

namespace BottomCut

/-- Admissible source cuts satisfy every nested block implication and kill
every bottom source. This definition has no semantic existence hypothesis. -/
def Admissible (c : Controller D BJ) (a : Option (D.below BJ)) : Prop :=
  BottomPattern.Compatible sem (flag (c.row sem) a) ∧
    ∀ d, c.row sem d = ⊥ → flag (c.row sem) a d = true

/-- Every admissible cut has a canonical lawful binary labelling. -/
theorem seed_respects (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c : Controller D BJ) (a : Option (D.below BJ))
    (ha : Admissible (sem := sem) c a) :
    RespectsSemanticsBelow sem BJ (BottomPattern.seed (flag (c.row sem) a)) := by
  apply respects_of_order_and_blocks hc hgrade c
  · intro d
    rw [hgrade]
    exact BottomPattern.seed_visible _ d
  · exact seed_order _ a
  · intro d hd
    exact (BottomPattern.seed_eq_bot _ d).mpr (ha.2 d hd)
  · exact (BottomPattern.compatible_iff _).mp ha.1

/-- A common row order identifies every lawful labelling's bottom pattern
with an admissible cut, including bottom sources and all block conditions. -/
theorem admissible_of_respects (hgrade : BJ.2 = 1) {c : Controller D BJ}
    (H : CommonOrder (sem := sem) c) {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) :
    ∃ a, Admissible (sem := sem) c a ∧
      ∀ d, flag (c.row sem) a d = true ↔ p d = ⊥ := by
  obtain ⟨hord, hbot⟩ := H.of_respects hgrade hp
  obtain ⟨a, ha⟩ := exists_flag hord
  refine ⟨a, ⟨?_, fun d hd => (ha d).mpr (hbot d hd)⟩, ha⟩
  apply (BottomPattern.compatible_iff _).mpr
  apply rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects hp)
  intro d
  exact (BottomPattern.seed_eq_bot _ d).trans (ha d)

end BottomCut

/-- Every admissible source cut on the face extends to an admissible cut
of the target, with the same bottom flags at every actual face occurrence. -/
def CutTrace (h : GradedLe CI BJ) (b : Controller D CI) (c : Controller D BJ) : Prop :=
  ∀ a : Option (D.below CI), BottomCut.Admissible (sem := sem) b a →
    ∃ t : Option (D.below BJ), BottomCut.Admissible (sem := sem) c t ∧
      ∀ d, BottomCut.flag (c.row sem) t (CellScheme.below.mono h d) =
        BottomCut.flag (b.row sem) a d

/-- Source-order trace and finite cut extension construct a section of
every lawful prescribed face. No section or ambient is an input hypothesis. -/
theorem section_of_cutTrace (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    {b : Controller D CI} {c : Controller D BJ}
    (Hb : CommonOrder (sem := sem) b) (Ht : RowTrace (sem := sem) h b c)
    (Hz : CutTrace (sem := sem) h b c)
    {p : D.below CI → ExtOrd} (hp : RespectsSemanticsBelow sem CI p) :
    ∃ s, RespectsSemanticsBelow sem BJ s ∧
      ∀ d, s (CellScheme.below.mono h d) = p d := by
  obtain ⟨a, ha, hpa⟩ := BottomCut.admissible_of_respects hface Hb hp
  obtain ⟨t, ht, hta⟩ := Hz a ha
  obtain ⟨hpo, hpb⟩ := Hb.of_respects hface hp
  have hv : ∀ d, SelfVis 1 (p d) := by
    intro d
    have hh : SelfVis (D.grade d.1) (p d) := (hp.orderly d).symm
    rwa [grade_eq_one hface d] at hh
  have hm : ∀ d, BottomCut.flag (c.row sem) t (CellScheme.below.mono h d) = true ↔
      p d = ⊥ := by
    intro d
    rw [hta d]
    exact hpa d
  have hcheck : BottomPattern.Check (sem := sem) c (BottomCut.flag (c.row sem) t)
      (CellScheme.below.mono h) p := by
    refine ⟨Propagation.check_of_compatible_order ?_ (BottomCut.seed_order _ t) ?_ ?_ ?_, ht.1⟩
    · exact fun d e hde => hpo d e (Ht.order d e hde)
    · exact fun d hd => hpb d (Ht.bottom d hd)
    · intro d hd
      exact (BottomPattern.seed_eq_bot _ d).mpr (ht.2 d hd)
    · intro d
      exact (BottomPattern.seed_cap hv hm d).symm
  obtain ⟨hr, _, he⟩ := least_bottom_lift_of_check hc htarget
    (by simpa only [htarget] using hv) c _ hcheck (fun _ => ⊥)
  exact ⟨_, hr, he⟩

/-- Any all-face section theorem forces the source trace: use the face's
own lawful row as the prescription and read its section in the target order. -/
theorem rowTrace_of_sections (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (htarget : BJ.2 = 1) (b : Controller D CI) {c : Controller D BJ}
    (Hc : CommonOrder (sem := sem) c)
    (hs : ∀ p : D.below CI → ExtOrd, RespectsSemanticsBelow sem CI p →
      ∃ s, RespectsSemanticsBelow sem BJ s ∧ ∀ d, s (CellScheme.below.mono h d) = p d) :
    RowTrace (sem := sem) h b c := by
  obtain ⟨s, hs, he⟩ := hs (b.row sem) (b.row_respects hc)
  obtain ⟨ho, hb⟩ := Hc.of_respects htarget hs
  refine ⟨?_, ?_⟩
  · intro d e hde
    rw [← he d, ← he e]
    exact ho _ _ hde
  · intro d hd
    rw [← he d]
    exact hb _ hd

/-- The binary seed of each admissible face cut makes cut extension
necessary for any all-face section theorem. -/
theorem cutTrace_of_sections (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1) (b : Controller D CI)
    {c : Controller D BJ} (Hc : CommonOrder (sem := sem) c)
    (hs : ∀ p : D.below CI → ExtOrd, RespectsSemanticsBelow sem CI p →
      ∃ s, RespectsSemanticsBelow sem BJ s ∧ ∀ d, s (CellScheme.below.mono h d) = p d) :
    CutTrace (sem := sem) h b c := by
  intro a ha
  obtain ⟨s, hs, he⟩ := hs _ (BottomCut.seed_respects hc hface b a ha)
  obtain ⟨t, ht, hst⟩ := BottomCut.admissible_of_respects htarget Hc hs
  refine ⟨t, ht, fun d => Bool.eq_iff_iff.mpr ?_⟩
  rw [hst, he d]
  exact BottomPattern.seed_eq_bot _ d

/-- Exact structural characterization of arbitrary sections under common
full-row orders. CutTrace quantifies only over finite source-cut indices. -/
theorem sections_iff_traces (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    {b : Controller D CI} {c : Controller D BJ}
    (Hb : CommonOrder (sem := sem) b) (Hc : CommonOrder (sem := sem) c) :
    (∀ p : D.below CI → ExtOrd, RespectsSemanticsBelow sem CI p →
      ∃ s, RespectsSemanticsBelow sem BJ s ∧ ∀ d, s (CellScheme.below.mono h d) = p d) ↔
      RowTrace (sem := sem) h b c ∧ CutTrace (sem := sem) h b c := by
  constructor
  · intro hs
    exact ⟨rowTrace_of_sections hc h htarget b Hc hs,
      cutTrace_of_sections hc h hface htarget b Hc hs⟩
  · rintro ⟨Ht, Hz⟩ p hp
    exact section_of_cutTrace hc h hface htarget Hb Ht Hz hp

/-- Under unique full controllers, the entire all-ordinal lifting clause
is equivalent to source-order trace and finite admissible-cut extension. -/
theorem liftsAt_iff_traces_of_unique (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    (b : Controller D CI) (c : Controller D BJ)
    (hb : ∀ b' : Controller D CI, b' = b) (hc' : ∀ c' : Controller D BJ, c' = c) :
    LiftsAt sem h ↔ RowTrace (sem := sem) h b c ∧ CutTrace (sem := sem) h b c := by
  rw [liftsAt_iff_sections_of_unique hc h htarget c hc']
  exact sections_iff_traces hc h hface htarget
    (commonOrder_of_unique b hb) (commonOrder_of_unique c hc')

/-- A missing admissible cut gives an explicit lawful binary prescribed
face with no section, not merely a rejected proposed witness. -/
theorem no_section_of_missing_cut (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1) (b : Controller D CI)
    {c : Controller D BJ} (Hc : CommonOrder (sem := sem) c)
    (a : Option (D.below CI)) (ha : BottomCut.Admissible (sem := sem) b a)
    (hmiss : ¬ ∃ t : Option (D.below BJ), BottomCut.Admissible (sem := sem) c t ∧
      ∀ d, BottomCut.flag (c.row sem) t (CellScheme.below.mono h d) =
        BottomCut.flag (b.row sem) a d) :
    RespectsSemanticsBelow sem CI (BottomPattern.seed (BottomCut.flag (b.row sem) a)) ∧
      ¬ ∃ s, RespectsSemanticsBelow sem BJ s ∧
        ∀ d, s (CellScheme.below.mono h d) =
          BottomPattern.seed (BottomCut.flag (b.row sem) a) d := by
  refine ⟨BottomCut.seed_respects hc hface b a ha, ?_⟩
  rintro ⟨s, hs, he⟩
  obtain ⟨t, ht, hst⟩ := BottomCut.admissible_of_respects htarget Hc hs
  apply hmiss
  refine ⟨t, ht, fun d => Bool.eq_iff_iff.mpr ?_⟩
  rw [hst, he d]
  exact BottomPattern.seed_eq_bot _ d

/-- Source traces compose along literal lower-domain inclusions. -/
theorem RowTrace.comp {AJ : Finset ι × ℕ} {h : GradedLe AJ CI} {h' : GradedLe CI BJ}
    {a : Controller D AJ} {b : Controller D CI} {c : Controller D BJ}
    (H : RowTrace (sem := sem) h a b) (H' : RowTrace (sem := sem) h' b c) :
    RowTrace (sem := sem) ⟨h.1.trans h'.1, h.2.trans h'.2⟩ a c where
  order d e hd := H.order d e (H'.order _ _ hd)
  bottom d hd := H.bottom d (H'.bottom _ hd)

/-- Cut-extension certificates compose; no faithful transformations are
composed, and every intermediate bottom flag is retained exactly. -/
theorem CutTrace.comp {AJ : Finset ι × ℕ} {h : GradedLe AJ CI} {h' : GradedLe CI BJ}
    {a : Controller D AJ} {b : Controller D CI} {c : Controller D BJ}
    (H : CutTrace (sem := sem) h a b) (H' : CutTrace (sem := sem) h' b c) :
    CutTrace (sem := sem) ⟨h.1.trans h'.1, h.2.trans h'.2⟩ a c := by
  intro x hx
  obtain ⟨y, hy, hxy⟩ := H x hx
  obtain ⟨z, hz, hyz⟩ := H' y hy
  exact ⟨z, hz, fun d => (hyz (CellScheme.below.mono h d)).trans (hxy d)⟩

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_008
