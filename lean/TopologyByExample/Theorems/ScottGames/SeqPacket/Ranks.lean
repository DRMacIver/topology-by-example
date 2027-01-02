/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.SeqPacket.Diagonal

/-!
# Replacing each He rank by continuum many copies

Each row is gated by countably many finite tests. We charge an ordinal rank
only when the whole packet of tests at that rank is present.

The masks and ordinal bounds are from TopologyByExample.Spaces.HeOrder.
The arithmetic for the slack between exponents adapts HeCompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.SeqPacket

open PacketScott

open He
open scoped Ordinal

/-- The number of He ranks is at most the continuum, since singleton words are small. -/
theorem rank_card : #Rank ≤ 𝔠 := by
  rw [card_rank]
  have hsmall (x : Path) : Small {x} := by
    intro n
    refine ⟨fun _ k ↦ {x k}, fun _ k ↦ ?_, ?_⟩
    · rw [Finset.card_singleton]
      exact Nat.one_le_two_pow
    · rintro _ rfl
      exact ⟨0, Eventually.of_forall fun _ ↦ Finset.mem_singleton_self _⟩
  have hnot : ¬He.Small Set.univ := by
    intro h
    apply hierarchy.choose_spec.2.2
    intro n
    obtain ⟨M, hm, hc⟩ := h n
    exact ⟨M, hm, fun x _ ↦ hc x trivial⟩
  have hp : #Path ≤ 𝔠 := by
    have hinj : Function.Injective (fun p : Path ↦ fun n ↦ (p n).val) :=
      fun _ _ he ↦ funext fun n ↦ Fin.ext (congrFun he n)
    exact (mk_le_of_injective hinj).trans (seq_small (mk_nat.trans_le aleph0_lt_continuum.le))
  refine le_trans (b := #(range (fun x : Path ↦ ({x} : Set Path)))) ?_
    (mk_range_le.trans hp)
  refine csInf_le' ⟨_, ?_, ?_, rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact hsmall x
  · rwa [show ⋃₀ range (fun x : Path ↦ ({x} : Set Path)) = Set.univ from
      eq_univ_of_forall fun x ↦ ⟨_, mem_range_self x, rfl⟩]

theorem mask_small : #Mask ≤ 𝔠 := by
  let m : Mask → ℕ → ℕ := fun p k ↦ Encodable.encode (p k)
  have h : Function.Injective m := fun _ _ he ↦ funext fun k ↦
    Encodable.encode_injective (congrFun he k)
  exact (mk_le_of_injective h).trans (seq_small (mk_nat.le.trans aleph0_le_continuum))

theorem prod_small {A B : Type} (a : #A ≤ 𝔠) (b : #B ≤ 𝔠) : #(A × B) ≤ 𝔠 := by
  rw [mk_prod, lift_id, lift_id]
  exact (show #A * #B ≤ 𝔠 * 𝔠 by gcongr).trans_eq continuum_mul_self


/-- A well-ordered set of copies of size continuum. -/
abbrev Copy := (𝔠 : Cardinal.{0}).ord.ToType
/-- Each original rank has a block of continuum many copies. -/
abbrev Level := Rank ×ₗ Copy

theorem level_small : #Level ≤ 𝔠 := by
  change #(Rank × Copy) ≤ 𝔠
  exact prod_small rank_card (mk_ord_toType _).le

/-- A distinct real name for each copied rank. -/
def name : Level ↪ ℝ := Classical.choice (level_small.trans_eq mk_real.symm)

/-- Encode the membership bits of a table in a copy index. -/
def idCode : Set ℕ ↪ Copy := by
  have h : #(Set ℕ) ≤ #Copy := by rw [mk_set, mk_nat, two_power_aleph0, mk_ord_toType]
  exact Classical.choice h

theorem level_later (u : ℕ → Level) : ∃ a, ∀ n, u n < a := by
  obtain ⟨b, hb⟩ := He.later fun n ↦ (ofLex (u n)).1
  exact ⟨toLex (b, Classical.arbitrary Copy), fun n ↦ Prod.Lex.lt_iff.mpr (Or.inl (hb n))⟩

/-- A later rank with a prescribed code. -/
def jump (a : Level) (d : Set ℕ) : Level :=
  toLex ((He.later fun _ ↦ (ofLex a).1).choose, idCode d)

theorem jump_high (a : Level) (d : Set ℕ) : a < jump a d :=
  Prod.Lex.lt_iff.mpr (Or.inl ((He.later fun _ ↦ (ofLex a).1).choose_spec 0))

theorem jump_sep {a b d e} (h : jump a d = jump b e) : d = e :=
  idCode.injective (congrArg (fun x : Level ↦ (ofLex x).2) h)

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

/-- Choose one rank representing each letter. -/
def representative (k : ℕ) (x : Letter k) : Level :=
  toLex (Classical.arbitrary Rank, idCode {x.val})

theorem representative_inj (k : ℕ) : Function.Injective (representative k) := by
  intro x y h
  exact Fin.ext (singleton_injective (idCode.injective
    (congrArg (fun a : Level ↦ (ofLex a).2) h)))

/-- A letter attached to each rank, onto at every coordinate. -/
def colour (k : ℕ) : Level → Letter k := by
  have : Nonempty (Letter k) := ⟨⟨0, by positivity⟩⟩
  exact Function.invFun (representative k)

theorem colour_rep {k : ℕ} (x : Letter k) : colour k (representative k x) = x :=
  Function.leftInverse_invFun (representative_inj k) x

/-- Two colour tests followed by the original markers of He. -/
def mark (a : Level) (j k : ℕ) :=
  if j < 2 then {colour k a} else Γ (ofLex a).1 (j - 2) k

/-- One mask per natural number. -/
abbrev Masks := ℕ → Mask

/-- A width constraint on all the entries. -/
def Size (r : ℝ) (c : Cell) (g : Masks) :=
  ∀ j k, (g j k).card ≤ width r (weight (index c j k))

theorem size_mono {r s : ℝ} {c : Cell} {g : Masks} (h : r ≤ s) (hg : Size r c g) :
    Size s c g := fun j k ↦ (hg j k).trans (width_mono h _)

theorem size_mark (a : Level) (s : ℚ) (c : Cell) : Size (u s) c (mark a) := by
  apply size_mono (p_lt s).le
  intro j k
  by_cases hj : j < 2
  · rw [mark, ite_eq_left hj, Finset.card_singleton]
    exact Nat.one_le_two_pow
  simpa only [index, mark, ite_eq_right hj] using (marker_le (ofLex a).1 (index c j k)).trans
    ((Nat.le_mul_of_pos_left _ (by decide : 0 < 4)).trans (margin s _))

/-- Only the full packets matter in this bound. -/
theorem bound_level {s : ℚ} {c : Cell} {g : Masks} (hg : Size (u s) c g) :
    ∃ b : Level, ∀ a : Level, (∀ j k, mark a j k ⊆ g j k) → a < b := by
  obtain ⟨t, ht⟩ := exists_lt s
  let h : Data := fun i ↦ if i.1 = loc c then g (i.2.1 + 2) i.2.2 else ∅
  have ha : Allowed t h := by
    rintro ⟨q, j, k⟩
    by_cases hq : q = loc c
    · subst q
      simpa [h, index] using size_mono (gap ht).le hg (j + 2) k
    simp [h, hq]
  obtain ⟨b, hb⟩ := He.bound ha
  refine ⟨toLex (b, Classical.arbitrary Copy), fun a he ↦ Prod.Lex.lt_iff.mpr (Or.inl ?_)⟩
  apply hb _ (loc c)
  intro j k
  simpa [h, mark] using he (j + 2) k

/-- A row of a profile uses a different mask entry at each bit. -/
structure Rule where
  /-- The array of finite masks. -/
  g : Masks
  /-- A lower set of real names. -/
  left : Cut
  /-- A lower set applied to the negatives of names. -/
  right : Cut

/-- Require both real cuts and the specified mask test for an entry. -/
def accept (p : Rule) : Set (Entry Level) :=
  {x | name x.1 ∈ p.left.val ∧ -name x.1 ∈ p.right.val ∧
    mark x.1 x.2.1 x.2.2 ⊆ p.g x.2.1 x.2.2}

/-- The row is described by a single rule of the required size. -/
def Admissible (r : ℝ) (c : Cell) (E : Set (Entry Level)) :=
  ∃ p : Rule, Size r c p.g ∧ accept p = E

theorem few : #{D : Set (Entry Level) | ∃ s c, Admissible (u s) c D} ≤ 𝔠 := by
  let e (p : Rule) := (p.g, p.left, p.right)
  have he : Function.Injective e := by
    rintro ⟨_, _, _⟩ ⟨_, _, _⟩ h
    simpa [e] using h
  have hr : #Rule ≤ 𝔠 := (mk_le_of_injective he).trans
    (prod_small (seq_small mask_small) (prod_small cut_small cut_small))
  apply le_trans _ (mk_range_le (f := accept) |>.trans hr)
  refine mk_le_mk_of_subset ?_
  rintro _ ⟨_, _, p, _, rfl⟩
  exact ⟨p, rfl⟩

theorem bounded {s c D} (h : Admissible (u s) c D) :
    ∃ b : Level, ∀ a, (∀ i, (a, i) ∈ D) → a < b := by
  obtain ⟨p, hp, rfl⟩ := h
  obtain ⟨b, hb⟩ := bound_level hp
  exact ⟨b, fun a h ↦ hb a fun j k ↦ (h (j, k)).2.2⟩

theorem narrow_empty (s : ℚ) (c : Cell) : Admissible (p s) c ∅ := by
  refine ⟨⟨fun _ _ ↦ ∅, ⟨∅, isLowerSet_empty⟩, ⟨∅, isLowerSet_empty⟩⟩,
    fun _ _ ↦ Nat.zero_le _, ?_⟩
  exact eq_empty_iff_forall_notMem.mpr fun _ h ↦ h.1

theorem broad_one (s : ℚ) (c : Cell) (a : Level) : Admissible (u s) c (packet a) := by
  refine ⟨⟨mark a, ⟨Iic (name a), IsLowerSet.Iic _⟩,
    ⟨Iic (-name a), IsLowerSet.Iic _⟩⟩, size_mark a s c, ?_⟩
  ext x
  constructor
  · intro h
    exact name.injective (le_antisymm h.1 (neg_le_neg_iff.mp h.2.1))
  rintro (h : x.1 = a)
  subst a
  exact ⟨le_rfl, le_rfl, Finset.Subset.refl _⟩

theorem ad_mono {r t : ℝ} {c D} (h : r ≤ t) (ha : Admissible r c D) :
    Admissible t c D := by
  obtain ⟨p, hp, he⟩ := ha
  exact ⟨p, size_mono h hp, he⟩

/-- Number of early exceptions allowed at one coordinate. -/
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
end TopologyByExample.SeqPacket
