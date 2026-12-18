/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer036
public import VaughtConjecture.Layer061
public import VaughtConjecture.Layer068
public import VaughtConjecture.Layer080

/-!
# `VaughtConjecture.Layer082`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.DonorSourceRefinement
section _Consolidated_001

/-! # Refining a display by the actual donor sources

A donor's row, rather than its displayed labels, retains the distinctions that
lawful old sections may need. Padding that row gives a coded, lawful source
profile with exactly the same faithful targets. The outgoing witness is
constructed by precomposition with the replacement-commuting inverse, not by
transitivity of faithful transformations.

At a unique index, availability removes the cap on all same-grade occurrences.
At grade one this is the entire lower domain, so the padded row covers every
lawful old section literally. The original row itself witnesses every source
distinction; no separate separating-section existence hypothesis is needed.

This does not add a fresh column or construct mixed-row incidences. In
particular, a fixed fresh source still has to meet the required order, block,
and cap constraints. No bountifulness of an enlargement is claimed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.DonorSourceRefinement

open Transform Value ExtOrd SourceBlockPadding

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {o : Cell D}

def owner (o : Cell D) : D.below (D.cell o) := ⟨o, GradedLe.refl _⟩

/-- Uniqueness is only at the donor's index, not throughout the scheme. -/
def UniqueAt (o : Cell D) : Prop :=
  ∀ w : D.below (D.cell o), D.cell w.1 = D.cell o → w.1 = o

theorem label_le_owner {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : UniqueAt o)
    (d : D.below (D.cell o)) (hg : D.grade d.1 = D.grade o) : p d ≤ p (owner o) := by
  obtain ⟨w, hw, hle⟩ := hp.availability d (owner o) d.2.1 hg
  have he : w = owner o := Subtype.ext (hu w hw)
  rwa [he] at hle

/-- Normalize the donor's actual locality once. Every threshold clause is
part of the returned witness, including the bottom clauses above its grade. -/
theorem exact_witness {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (D.grade o)) τ ∧
      (∀ x, τ x ≤ p (owner o)) ∧
      ∀ d, τ (sem.E o d) = min (p d) (p (owner o)) := by
  have hl : TransformsTo (fun d : D.below (D.cell o) => D.grade d.1)
      (sem.E o) (fun d => min (p d) (p (owner o))) := hp.locality (owner o)
  exact exists_bounded_exact_capped_witness (fun d => d.2.2)
    (hp.orderly (owner o)).symm hl

/-- Padding the actual row is independent of the selected display. -/
noncomputable def refined (sem : Semantics D) (o : Cell D)
    (d : D.below (D.cell o)) : ExtOrd := pad (sem.E o d)

theorem refined_respects (hc : sem.IsConsistent) :
    RespectsSemanticsBelow sem (D.cell o) (refined sem o) :=
  pad_respects (hc o) (K := D.grade o) (fun d => d.2.2)

theorem refined_coded (hc : sem.IsCoded) (d : D.below (D.cell o)) :
    IsCodedLabel (D.grade o) (refined sem o d) := pad_coded (hc o d)

theorem refined_eq_iff (d e : D.below (D.cell o)) :
    refined sem o d = refined sem o e ↔ sem.E o d = sem.E o e := by
  constructor
  · intro h
    have hh := congrArg unpad h
    simpa only [refined, unpad_pad] using hh
  · exact congrArg pad

/-- This source change gains and loses no faithful targets, even targets
that are not respecting labellings of the old semantics. -/
theorem refined_targets_iff (q : D.below (D.cell o) → ExtOrd) :
    TransformsTo (fun d : D.below (D.cell o) => D.grade d.1) (refined sem o) q ↔
      TransformsTo (fun d : D.below (D.cell o) => D.grade d.1) (sem.E o) q :=
  transforms_padded_source_iff

theorem refined_witness {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (D.grade o)) τ ∧
      (∀ x, τ x ≤ p (owner o)) ∧
      ∀ d, τ (refined sem o d) = min (p d) (p (owner o)) := by
  obtain ⟨τ, hτ, hb, hr⟩ := exact_witness hp
  refine ⟨fun x => τ (unpad x), witness_precompose_unpad hτ,
    fun x => hb (unpad x), ?_⟩
  intro d
  simpa only [refined, unpad_pad] using hr d

/-- With a unique owner, its same-grade part is decoded literally. No
injectivity of the display or nonbottom label is required. -/
theorem same_grade_readback {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : UniqueAt o) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (D.grade o)) τ ∧
      ∀ d, D.grade d.1 = D.grade o → τ (refined sem o d) = p d := by
  obtain ⟨τ, hτ, _, hr⟩ := refined_witness hp
  exact ⟨τ, hτ, fun d hd => (hr d).trans (min_eq_left (label_le_owner hp hu d hd))⟩

/-- Grade one has no lower positive grades: the same fixed refined source
row faithfully covers every lawful old input on the entire lower domain. -/
theorem grade_one_covers {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : UniqueAt o)
    (ho : D.grade o = 1) :
    TransformsTo (fun d : D.below (D.cell o) => D.grade d.1) (refined sem o) p := by
  obtain ⟨τ, hτ, hr⟩ := same_grade_readback hp hu
  apply hτ.transformsTo
  intro d
  have hg : D.grade d.1 = D.grade o := by
    have hl : D.grade d.1 ≤ D.grade o := d.2.2
    have hpos := D.grade_pos d.1
    omega
  rw [hr d hg, gTop_of_le hg.le, min_top_right]

/-- One source-only choice supplies a fresh owner diagonal for every lawful
old grade-one section and every larger visible owner label, including top.
This is a row extension, not an independent fresh request column. -/
theorem exists_free_owner (hc : sem.IsCoded) (hu : UniqueAt o)
    (ho : D.grade o = 1) :
    ∃ n : ℕ, 0 < n ∧ ∀ p, RespectsSemanticsBelow sem (D.cell o) p →
      ∀ U, SelfVis (D.grade o) U → p (owner o) ≤ U →
        TransformsTo
          (FreeDiagonal.append (fun d : D.below (D.cell o) => D.grade d.1) (D.grade o))
          (FreeDiagonal.append (refined sem o) (FreeDiagonal.source (D.grade o) n))
          (FreeDiagonal.append p U) := by
  obtain ⟨n, hn, hcut⟩ := FreeDiagonal.exists_limit_above (refined sem o)
    (refined_coded hc)
  refine ⟨n, hn, ?_⟩
  intro p hp U hU hle
  have hun : ∀ d : D.below (D.cell o), min (p d) (p (owner o)) = p d := by
    intro d
    apply min_eq_left (label_le_owner hp hu d ?_)
    have hl : D.grade d.1 ≤ D.grade o := d.2.2
    have hpos := D.grade_pos d.1
    omega
  have hl : TransformsTo (fun d : D.below (D.cell o) => D.grade d.1)
      (refined sem o) (fun d => min (p d) (p (owner o))) :=
    transforms_padded_source (hp.locality (owner o))
  have h := FreeDiagonal.transforms_append
    (grade := fun d : D.below (D.cell o) => D.grade d.1) (c := owner o) (fun d => d.2.2)
    (hp.orderly (owner o)).symm hl hcut hU hle
  have howner : D.grade (owner o).1 = D.grade o := rfl
  simpa only [hun, howner] using h

/-- A unique donor's row gives exactly the order forced on every lawful
section of its same-grade part. The reverse direction uses the row itself. -/
theorem source_le_iff_forced (hc : sem.IsConsistent) (hu : UniqueAt o)
    (d e : D.below (D.cell o)) (hd : D.grade d.1 = D.grade o)
    (he : D.grade e.1 = D.grade o) :
    sem.E o d ≤ sem.E o e ↔
      ∀ p, RespectsSemanticsBelow sem (D.cell o) p → p d ≤ p e := by
  constructor
  · intro h p hp
    obtain ⟨τ, hτ, _, hr⟩ := exact_witness hp
    have hh := hτ.mono h
    rwa [hr d, hr e, min_eq_left (label_le_owner hp hu d hd),
      min_eq_left (label_le_owner hp hu e he)] at hh
  · intro h
    exact h (sem.E o) (hc o)

theorem source_eq_iff_forced (hc : sem.IsConsistent) (hu : UniqueAt o)
    (d e : D.below (D.cell o)) (hd : D.grade d.1 = D.grade o)
    (he : D.grade e.1 = D.grade o) :
    sem.E o d = sem.E o e ↔
      ∀ p, RespectsSemanticsBelow sem (D.cell o) p → p d = p e := by
  constructor
  · intro h p hp
    exact le_antisymm ((source_le_iff_forced hc hu d e hd he).mp h.le p hp)
      ((source_le_iff_forced hc hu e d he hd).mp h.ge p hp)
  · intro h
    exact h (sem.E o) (hc o)

/-- If a display merges distinct sources, the old row itself is a lawful
separating section. The collision is not another existence problem. -/
theorem collision_witness (hc : sem.IsConsistent)
    (p : D.below (D.cell o) → ExtOrd) (d e : D.below (D.cell o))
    (hdisplay : p d = p e) (hsource : sem.E o d ≠ sem.E o e) :
    ∃ q, RespectsSemanticsBelow sem (D.cell o) q ∧ p d = p e ∧ q d ≠ q e :=
  ⟨sem.E o, hc o, hdisplay, hsource⟩

/-- No scalar recoding of a collapsed display can cover the literal old
row. Equality of sources forces equality of targets at equal grades. -/
theorem display_recoding_misses_row (p : D.below (D.cell o) → ExtOrd)
    (d e : D.below (D.cell o)) (hg : D.grade d.1 = D.grade e.1)
    (hdisplay : p d = p e) (hsource : sem.E o d ≠ sem.E o e)
    (encode : ExtOrd → ExtOrd) :
    ¬ TransformsTo (fun d : D.below (D.cell o) => D.grade d.1)
      (fun d => encode (p d)) (sem.E o) := by
  rintro ⟨g, τ, _, _, _, _, _, hr⟩
  apply hsource
  rw [hr d, hr e]
  change min (τ (encode (p d))) (g (D.grade d.1)) =
    min (τ (encode (p e))) (g (D.grade e.1))
  rw [hdisplay, hg]

/-- The collision persists under any new controller cap dominating the old
diagonal. Non-strict domination suffices; no larger prescribed cap is needed. -/
theorem display_recoding_misses_capped_row (hc : sem.IsConsistent) (hu : UniqueAt o)
    (p : D.below (D.cell o) → ExtOrd) (d e : D.below (D.cell o))
    (hd : D.grade d.1 = D.grade o) (he : D.grade e.1 = D.grade o)
    (hdisplay : p d = p e) (hsource : sem.E o d ≠ sem.E o e)
    (encode : ExtOrd → ExtOrd) {C : ExtOrd} (hC : sem.E o (owner o) ≤ C) :
    ¬ TransformsTo (fun d : D.below (D.cell o) => D.grade d.1)
      (fun d => encode (p d)) (fun d => min (sem.E o d) C) := by
  rintro ⟨g, τ, _, _, _, _, _, hr⟩
  have hdC := (label_le_owner (hc o) hu d hd).trans hC
  have heC := (label_le_owner (hc o) hu e he).trans hC
  have hrd := hr d
  have hre := hr e
  change min (sem.E o d) C = min (τ (encode (p d))) (g (D.grade d.1)) at hrd
  change min (sem.E o e) C = min (τ (encode (p e))) (g (D.grade e.1)) at hre
  rw [min_eq_left hdC] at hrd
  rw [min_eq_left heC] at hre
  apply hsource
  rw [hrd, hre]
  rw [hdisplay, hd, he]

end VaughtConjecture.Knight.DonorSourceRefinement

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.FreshSourceSlots
section _Consolidated_002

/-! # A finite family of source slots for an independent grade-one reading

Old source values are ranked once, before any output labels are supplied.
Their nonbottom codes occupy even blocks; odd blocks provide fresh slots.
Every source-ordered old target and every visible fresh target fit one slot.
An explicit finite maximum of step witnesses decodes all targets literally.
Bottom, top, and ties are allowed. There is no composition of transformations.

These are row templates, not jointly consistent controllers. Simultaneous
family incidences, availability, and reference readback remain separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.FreshSourceSlots

open Transform Value ExtOrd SeparatedGradeOne

local notation "band" => SeparatedGradeOne.band

theorem band_lt {m n : ℕ} (h : m < n) : band m < band n :=
  ofOrd_lt_ofOrd.mpr ((code_add_lt_mul (Nat.cast_lt.mpr h) 1).trans_le le_self_add)

theorem band_le_iff (m n : ℕ) : band m ≤ band n ↔ m ≤ n := by
  constructor
  · intro h
    by_contra hn
    exact (not_le_of_gt (band_lt (not_le.mp hn))) h
  · exact band_mono

noncomputable def source : Option ℕ → ExtOrd
  | none => ⊥
  | some n => band n

theorem source_visible (n : Option ℕ) : SelfVis 1 (source n) := by
  cases n with
  | none => exact selfVis_bot _
  | some n => exact band_visible n

theorem source_coded (n : Option ℕ) : IsCodedLabel 1 (source n) := by
  cases n with
  | none => exact Or.inl rfl
  | some n => exact band_coded n 1

theorem step_band (m n : ℕ) (v : ExtOrd) :
    stepShifter m ⊥ v (band n) = if m ≤ n then v else ⊥ := by
  classical
  by_cases h : m ≤ n
  · rw [ite_eq_left h]
    apply stepShifter_of_ge
    exact ofOrd_le_ofOrd.mpr ((mul_le_mul_right (Nat.cast_le.mpr h) _).trans le_self_add)
  · rw [ite_eq_right h]
    apply stepShifter_of_lt (ofOrd_ne_bot _)
    exact ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (not_le.mp h)) 1)

section Decoder

variable {X : Type*} [Fintype X]

noncomputable def decoder (r : X → Option ℕ) (t : X → ExtOrd) (x : ExtOrd) : ExtOrd :=
  Finset.univ.sup fun d => match r d with
    | none => ⊥
    | some n => stepShifter n ⊥ (t d) x

theorem decoder_witness (r : X → Option ℕ) (t : X → ExtOrd)
    (hv : ∀ d, SelfVis 1 (t d)) : Witness (gTop 1) (decoder r t) := by
  apply Witness.finset_sup (MixedGradeInterpolation.zero_witness 1)
  intro d _
  cases h : r d with
  | none => simpa only [h] using MixedGradeInterpolation.zero_witness 1
  | some n =>
    simpa only [h] using Witness.stepLimit 1 n bot_le (selfVis_bot 1) (hv d)

theorem decoder_read (r : X → Option ℕ) (t : X → ExtOrd)
    (horder : ∀ d e, source (r d) ≤ source (r e) → t d ≤ t e)
    (hbot : ∀ d, r d = none → t d = ⊥) (d : X) : decoder r t (source (r d)) = t d := by
  classical
  cases hd : r d with
  | none =>
    simp only [source, decoder, hbot d hd]
    apply le_antisymm _ bot_le
    apply Finset.sup_le
    intro e _
    cases r e <;> simp only [stepShifter_bot, le_refl]
  | some n =>
    change decoder r t (band n) = t d
    apply le_antisymm
    · apply Finset.sup_le
      intro e _
      cases he : r e with
      | none => exact bot_le
      | some m =>
        change stepShifter m ⊥ (t e) (band n) ≤ t d
        rw [step_band]
        split_ifs with h
        · exact horder e d (by rw [he, hd]; exact band_mono h)
        · exact bot_le
    · have h := Finset.le_sup (s := Finset.univ)
        (f := fun e => match r e with
          | none => (⊥ : ExtOrd)
          | some m => stepShifter m ⊥ (t e) (band n)) (Finset.mem_univ d)
      simpa only [hd, step_band, le_refl, ↓reduceIte, decoder] using h

end Decoder

section Slots

variable {X : Type*} [Fintype X]

open Classical in
/-- Rank counts occurrences, not a quotient. Equal old values still get equal ranks. -/
noncomputable def rank (E : X → ExtOrd) (d : X) : ℕ :=
  (Finset.univ.filter fun e => E e < E d).card

theorem rank_mono {E : X → ExtOrd} {d e : X} (h : E d ≤ E e) : rank E d ≤ rank E e := by
  classical
  apply Finset.card_le_card
  intro a ha
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (Finset.mem_filter.mp ha).2.trans_le h⟩

theorem rank_strict {E : X → ExtOrd} {d e : X} (h : E d < E e) : rank E d < rank E e := by
  classical
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_subset_ne.mpr
  refine ⟨?_, ?_⟩
  · intro a ha
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (Finset.mem_filter.mp ha).2.trans h⟩
  · intro heq
    have hd : d ∈ Finset.univ.filter (fun a => E a < E e) := by
      simpa only [Finset.mem_filter, Finset.mem_univ, true_and] using h
    rw [← heq] at hd
    exact (lt_irrefl (E d)) (Finset.mem_filter.mp hd).2

theorem rank_le_iff (E : X → ExtOrd) (d e : X) : rank E d ≤ rank E e ↔ E d ≤ E e := by
  constructor
  · intro h
    by_contra hn
    exact (not_le_of_gt (rank_strict (not_le.mp hn))) h
  · exact rank_mono

theorem rank_lt_card (E : X → ExtOrd) (d : X) : rank E d < Fintype.card X := by
  classical
  change (Finset.univ.filter fun e => E e < E d).card < Finset.univ.card
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_subset_ne.mpr
  refine ⟨Finset.filter_subset _ _, ?_⟩
  intro heq
  have hd : d ∈ Finset.univ.filter (fun e => E e < E d) := heq.symm ▸ Finset.mem_univ d
  exact (lt_irrefl (E d)) (Finset.mem_filter.mp hd).2

open Classical in
noncomputable def oldBlock (E : X → ExtOrd) (d : X) : Option ℕ :=
  if E d = ⊥ then none else some (2 * rank E d + 2)

noncomputable def oldSource (E : X → ExtOrd) (d : X) : ExtOrd := source (oldBlock E d)

theorem oldSource_bot_iff (E : X → ExtOrd) (d : X) : oldSource E d = ⊥ ↔ E d = ⊥ := by
  classical
  by_cases h : E d = ⊥ <;> simp [oldSource, oldBlock, source, h, SeparatedGradeOne.band]

theorem oldSource_le_iff (E : X → ExtOrd) (d e : X) :
    oldSource E d ≤ oldSource E e ↔ E d ≤ E e := by
  classical
  by_cases hd : E d = ⊥
  · simp only [oldSource, source, oldBlock, hd, ↓reduceIte, bot_le]
  by_cases he : E e = ⊥
  · simp only [oldSource, source, oldBlock, hd, ↓reduceIte, SeparatedGradeOne.band, Nat.cast_add,
      Ordinal.natCast_mul, Nat.cast_ofNat, Nat.cast_one, he, le_bot_iff, ofOrd_ne_bot]
  simp only [oldSource, oldBlock, ite_eq_right hd, ite_eq_right he, source, band_le_iff]
  rw [← rank_le_iff E d e]
  omega

noncomputable def blocks (E : X → ExtOrd) (j : ℕ) : Option X → Option ℕ
  | none => some (2 * j + 1)
  | some d => oldBlock E d

noncomputable def row (E : X → ExtOrd) (j : ℕ) (d : Option X) : ExtOrd := source (blocks E j d)

theorem fresh_ne_old (E : X → ExtOrd) (j : ℕ) (d : X) : row E j none ≠ row E j (some d) := by
  classical
  by_cases hd : E d = ⊥
  · simp only [row, source, blocks, SeparatedGradeOne.band, Nat.cast_add, Ordinal.natCast_mul,
      Nat.cast_ofNat, Nat.cast_one, oldBlock, hd, ↓reduceIte, ne_eq, ofOrd_ne_bot,
      not_false_eq_true]
  · intro h
    have hf : band (2 * j + 1) = band (2 * rank E d + 2) := by
      simpa only [row, blocks, oldBlock, ite_eq_right hd, source] using h
    have h1 := (band_le_iff _ _).mp hf.le
    have h2 := (band_le_iff _ _).mp hf.ge
    omega

open Classical in
/-- The slot is computed from a finite lower cut in the output order. -/
noncomputable def chooseSlot (E q : X → ExtOrd) (v : ExtOrd) : ℕ :=
  Finset.univ.sup fun d => if E d ≠ ⊥ ∧ q d < v then rank E d + 1 else 0

theorem chooseSlot_le (E q : X → ExtOrd) (v : ExtOrd) : chooseSlot E q v ≤ Fintype.card X := by
  classical
  apply Finset.sup_le
  intro d _
  split_ifs
  · exact Nat.succ_le_of_lt (rank_lt_card E d)
  · exact Nat.zero_le _

theorem before_slot {E q : X → ExtOrd} {v : ExtOrd}
    (horder : ∀ d e, E d ≤ E e → q d ≤ q e) {d : X}
    (hd : rank E d < chooseSlot E q v) : q d ≤ v := by
  classical
  obtain ⟨e, _, he⟩ := Finset.lt_sup_iff.mp hd
  split_ifs at he with h
  · have hr : rank E d ≤ rank E e := by omega
    exact (horder d e ((rank_le_iff E d e).mp hr)).trans h.2.le
  · omega

theorem after_slot {E q : X → ExtOrd} {v : ExtOrd} {d : X}
    (hn : E d ≠ ⊥) (hd : chooseSlot E q v ≤ rank E d) : v ≤ q d := by
  classical
  by_contra h
  have ht := Finset.le_sup (s := Finset.univ)
    (f := fun e => if E e ≠ ⊥ ∧ q e < v then rank E e + 1 else 0) (Finset.mem_univ d)
  rw [ite_eq_left ⟨hn, not_le.mp h⟩] at ht
  change rank E d + 1 ≤ chooseSlot E q v at ht
  omega

/-- The computed slot fits the full old table and the independent fresh target. -/
theorem chosen_order {E q : X → ExtOrd} (v : ExtOrd)
    (horder : ∀ d e, E d ≤ E e → q d ≤ q e) (hbot : ∀ d, E d = ⊥ → q d = ⊥) :
    ∀ d e : Option X, row E (chooseSlot E q v) d ≤ row E (chooseSlot E q v) e →
      FreeDiagonal.append q v d ≤ FreeDiagonal.append q v e := by
  classical
  intro d e h
  cases d with
  | none =>
    cases e with
    | none => exact le_rfl
    | some e =>
      by_cases he : E e = ⊥
      · have hh : band (2 * chooseSlot E q v + 1) ≤ ⊥ := by
          simpa only [row, blocks, oldBlock, ite_eq_left he, source] using h
        exact False.elim ((not_ofOrd_le_bot _) hh)
      · have hh : 2 * chooseSlot E q v + 1 ≤ 2 * rank E e + 2 := by
          apply (band_le_iff _ _).mp
          simpa only [row, blocks, oldBlock, ite_eq_right he, source] using h
        change v ≤ q e
        exact after_slot he (by omega)
  | some d =>
    cases e with
    | none =>
      by_cases hd : E d = ⊥
      · change q d ≤ v
        rw [hbot d hd]
        exact bot_le
      · have hh : 2 * rank E d + 2 ≤ 2 * chooseSlot E q v + 1 := by
          apply (band_le_iff _ _).mp
          simpa only [row, blocks, oldBlock, ite_eq_right hd, source] using h
        change q d ≤ v
        exact before_slot horder (by omega)
    | some e => exact horder d e ((oldSource_le_iff E d e).mp h)

/-- A finite, prechosen family covers every ordered old input with any fresh
visible value. Slot choice changes no old source and no output label. -/
theorem exists_slot {E q : X → ExtOrd} {v : ExtOrd}
    (hq : ∀ d, SelfVis 1 (q d)) (hv : SelfVis 1 v)
    (horder : ∀ d e, E d ≤ E e → q d ≤ q e) (hbot : ∀ d, E d = ⊥ → q d = ⊥) :
    ∃ j : Fin (Fintype.card X + 1),
      TransformsTo (fun _ : Option X => 1) (row E j.val) (FreeDiagonal.append q v) := by
  classical
  let j := chooseSlot E q v
  have hbottom : ∀ d : Option X, blocks E j d = none → FreeDiagonal.append q v d = ⊥ := by
    rintro (_ | d) h
    · cases h
    · have hd : E d = ⊥ := by
        by_contra hd
        simp only [blocks, oldBlock, ite_eq_right hd, Option.some_ne_none] at h
      exact hbot d hd
  have hvisible : ∀ d : Option X, SelfVis 1 (FreeDiagonal.append q v d) := by
    rintro (_ | d)
    · exact hv
    · exact hq d
  refine ⟨⟨j, Nat.lt_succ_of_le (chooseSlot_le E q v)⟩, ?_⟩
  apply (decoder_witness (blocks E j) (FreeDiagonal.append q v) hvisible).transformsTo
  intro d
  rw [gTop_of_le le_rfl, min_top_right]
  exact (decoder_read (blocks E j) (FreeDiagonal.append q v)
    (chosen_order v horder hbot) hbottom d).symm

/-- A source-only diagonal strictly above every source in every allowed slot. -/
noncomputable def ownerBlock (X : Type*) [Fintype X] : ℕ := 2 * Fintype.card X + 4

theorem row_lt_owner (E : X → ExtOrd) (j : Fin (Fintype.card X + 1)) (d : Option X) :
    row E j.val d < band (ownerBlock X) := by
  classical
  cases d with
  | none =>
    apply band_lt
    have hj := j.isLt
    unfold ownerBlock
    omega
  | some d =>
    by_cases hd : E d = ⊥
    · simp only [row, blocks, oldBlock, ite_eq_left hd, source]
      exact bot_lt_ofOrd _
    · simp only [row, blocks, oldBlock, ite_eq_right hd, source]
      apply band_lt
      have hr := rank_lt_card E d
      unfold ownerBlock
      omega

/-- The same chosen slot also admits an independent dominating owner label.
This appends a row occurrence, not a controller in an enlarged scheme. -/
theorem exists_slot_with_owner {E q : X → ExtOrd} {v U : ExtOrd}
    (hq : ∀ d, SelfVis 1 (q d)) (hv : SelfVis 1 v) (hU : SelfVis 1 U)
    (horder : ∀ d e, E d ≤ E e → q d ≤ q e) (hbot : ∀ d, E d = ⊥ → q d = ⊥)
    (hqU : ∀ d, q d ≤ U) (hvU : v ≤ U) :
    ∃ j : Fin (Fintype.card X + 1),
      TransformsTo (fun _ : Option (Option X) => 1)
        (FreeDiagonal.append (row E j.val) (band (ownerBlock X)))
        (FreeDiagonal.append (FreeDiagonal.append q v) U) := by
  classical
  let j : Fin (Fintype.card X + 1) :=
    ⟨chooseSlot E q v, Nat.lt_succ_of_le (chooseSlot_le E q v)⟩
  let r := FreeDiagonal.append (blocks E j.val) (some (ownerBlock X))
  let t := FreeDiagonal.append (FreeDiagonal.append q v) U
  have hr : ∀ d, source (r d) =
      FreeDiagonal.append (row E j.val) (band (ownerBlock X)) d := by
    rintro (_ | d) <;> rfl
  have ht : ∀ d, SelfVis 1 (t d) := by
    rintro (_ | (_ | d))
    · exact hU
    · exact hv
    · exact hq d
  have hb : ∀ d, r d = none → t d = ⊥ := by
    rintro (_ | (_ | d)) h
    · cases h
    · cases h
    · change oldBlock E d = none at h
      by_cases hd : E d = ⊥
      · exact hbot d hd
      · simp only [oldBlock, ite_eq_right hd, Option.some_ne_none] at h
  have ho : ∀ d e, source (r d) ≤ source (r e) → t d ≤ t e := by
    intro d e h
    rw [hr d, hr e] at h
    cases d with
    | none =>
      cases e with
      | none => exact le_rfl
      | some e => exact False.elim ((not_le_of_gt (row_lt_owner E j e)) h)
    | some d =>
      cases e with
      | none =>
        cases d with
        | none => exact hvU
        | some d => exact hqU d
      | some e => exact chosen_order v horder hbot d e h
  refine ⟨j, (decoder_witness r t ht).transformsTo ?_⟩
  intro d
  rw [gTop_of_le le_rfl, min_top_right, ← hr d]
  exact (decoder_read r t ho hb d).symm

end Slots

end VaughtConjecture.Knight.FreshSourceSlots

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.DonorFreshSlots
section _Consolidated_003

/-! # Independent fresh readings over an actual grade-one donor

The even-block profile is lawful for the unchanged old semantics. This uses
bounded-map source-block repair, not composition of faithful transformations.
At a unique grade-one donor, every lawful old input follows the donor's source
order and bottom flags. The finite slot family therefore covers that entire
input and any independent visible fresh value, literally.

The family is fixed before the input is given. It is not yet a family of cells
in a consistent enlarged scheme: sibling incidences and ambient-active coverage
remain to be constructed. No reference forcing or bountiful extension is claimed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.DonorFreshSlots

open Transform Value ExtOrd FreshSourceSlots DonorSourceRefinement FullRowLifting

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {o : Cell D} [Fintype (D.below (D.cell o))]

omit [Fintype (D.below (D.cell o))] in
theorem grade_one (ho : D.grade o = 1) (d : D.below (D.cell o)) : D.grade d.1 = 1 := by
  have hl : D.grade d.1 ≤ D.grade o := d.2.2
  have hp := D.grade_pos d.1
  omega

/-- Recoding any lawful grade-one profile into separated even blocks preserves
respect of the old rows, including all incoming witnesses and availability. -/
theorem oldSource_respects {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (ho : D.grade o = 1) :
    RespectsSemanticsBelow sem (D.cell o) (oldSource p) := by
  have hv : ∀ d, SelfVis 1 (p d) := by
    intro d
    simpa only [grade_one ho d] using (hp.orderly d).symm
  have hr := map_respects_of_bounded_reflecting
    (orderInterpolate_bounded hv (fun d => source_visible (oldBlock p d)))
    (orderInterpolate_bottom_iff (fun d h => (oldSource_bot_iff p d).mp h))
    (fun d => (grade_one ho d).le) hp
  have he : ∀ d, orderInterpolate p (oldSource p) (p d) = oldSource p d :=
    orderInterpolate_read (fun d e h => (oldSource_le_iff p d e).mpr h)
      (fun d h => (oldSource_bot_iff p d).mpr h)
  change RespectsSemanticsBelow sem (D.cell o)
    (fun d => orderInterpolate p (oldSource p) (p d)) at hr
  simpa only [he] using hr

theorem donor_profile_respects (hc : sem.IsConsistent) (ho : D.grade o = 1) :
    RespectsSemanticsBelow sem (D.cell o) (oldSource (sem.E o)) :=
  oldSource_respects (hc o) ho

theorem donor_profile_coded (d : D.below (D.cell o)) :
    IsCodedLabel 1 (oldSource (sem.E o) d) := source_coded _

omit [Fintype (D.below (D.cell o))] in
/-- No displayed ties or order are imposed: the source order is the old donor's. -/
theorem lawful_order {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : UniqueAt o)
    (ho : D.grade o = 1) (d e : D.below (D.cell o))
    (h : sem.E o d ≤ sem.E o e) : p d ≤ p e := by
  obtain ⟨τ, hτ, _, hr⟩ := exact_witness hp
  have hd : D.grade d.1 = D.grade o := (grade_one ho d).trans ho.symm
  have he : D.grade e.1 = D.grade o := (grade_one ho e).trans ho.symm
  have hh := hτ.mono h
  rwa [hr d, hr e, min_eq_left (label_le_owner hp hu d hd),
    min_eq_left (label_le_owner hp hu e he)] at hh

omit [Fintype (D.below (D.cell o))] in
theorem lawful_bottom {p : D.below (D.cell o) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : UniqueAt o)
    (ho : D.grade o = 1) (d : D.below (D.cell o)) (hd : sem.E o d = ⊥) : p d = ⊥ := by
  obtain ⟨τ, hτ, _, hr⟩ := exact_witness hp
  have hg : D.grade d.1 = D.grade o := (grade_one ho d).trans ho.symm
  have hh := hr d
  rw [hd, hτ.bot, min_eq_left (label_le_owner hp hu d hg)] at hh
  exact hh.symm

/-- A family of at most one more than the old occurrence count serves every
lawful old input and every independent fresh grade-one value. The sources are
chosen from the old row alone, not from the input or its displayed order. -/
theorem covers {p : D.below (D.cell o) → ExtOrd} {v : ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : UniqueAt o)
    (ho : D.grade o = 1) (hv : SelfVis 1 v) :
    ∃ j : Fin (Fintype.card (D.below (D.cell o)) + 1),
      TransformsTo (fun _ : Option (D.below (D.cell o)) => 1)
        (row (sem.E o) j.val) (FreeDiagonal.append p v) := by
  apply exists_slot
  · intro d
    simpa only [grade_one ho d] using (hp.orderly d).symm
  · exact hv
  · exact lawful_order hp hu ho
  · exact lawful_bottom hp hu ho

/-- The old owner's bound suffices for a freely prescribed dominating owner
of the appended row; the independent fresh label is bounded separately. -/
theorem covers_with_owner {p : D.below (D.cell o) → ExtOrd} {v U : ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell o) p) (hu : UniqueAt o)
    (ho : D.grade o = 1) (hv : SelfVis 1 v) (hU : SelfVis 1 U)
    (hpU : p (owner o) ≤ U) (hvU : v ≤ U) :
    ∃ j : Fin (Fintype.card (D.below (D.cell o)) + 1),
      TransformsTo (fun _ : Option (Option (D.below (D.cell o))) => 1)
        (FreeDiagonal.append (row (sem.E o) j.val)
          (SeparatedGradeOne.band (ownerBlock (D.below (D.cell o)))))
        (FreeDiagonal.append (FreeDiagonal.append p v) U) := by
  apply exists_slot_with_owner
  · intro d
    simpa only [grade_one ho d] using (hp.orderly d).symm
  · exact hv
  · exact hU
  · exact lawful_order hp hu ho
  · exact lawful_bottom hp hu ho
  · intro d
    exact (label_le_owner hp hu d ((grade_one ho d).trans ho.symm)).trans hpU
  · exact hvU

theorem old_reading (j : ℕ) (d : D.below (D.cell o)) :
    row (sem.E o) j (some d) = oldSource (sem.E o) d := rfl

theorem fresh_distinct (j : ℕ) (d : D.below (D.cell o)) :
    row (sem.E o) j none ≠ row (sem.E o) j (some d) := fresh_ne_old _ _ _

theorem template_coded (j : ℕ) (d : Option (D.below (D.cell o))) :
    IsCodedLabel 1 (row (sem.E o) j d) := source_coded _

end VaughtConjecture.Knight.DonorFreshSlots

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.SlotControllerFamily
section _Consolidated_004

/-! # Joint rows for an arbitrary finite family of insertion slots

Old levels occupy even blocks and one independent fresh reading occupies an
odd block. Controllers read each other at their first order disagreement.
The two directed cross-readings need not coincide. All incoming row-family
localities follow from a natural-number source-order identity and explicit
faithful interpolation. No transformation is composed.

This is a grade-one row layer, not a support plan or a bountiful domain.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SlotControllerFamily

open Transform Value ExtOrd FreshSourceSlots

/-- Bottom occurrence, fresh occurrence, old levels, and the slot controllers. -/
abbrev Point (n : ℕ) := Option (Option (Fin n)) ⊕ Fin (n + 1)

def bottomPoint {n : ℕ} : Point n := .inl none
def fresh {n : ℕ} : Point n := .inl (some none)
def old {n : ℕ} (i : Fin n) : Point n := .inl (some (some i))
def controller {n : ℕ} (j : Fin (n + 1)) : Point n := .inr j

def height (n : ℕ) : ℕ := 2 * n + 4

/-- The first divergence is read in the owner's source order, not symmetrically. -/
def cross {n : ℕ} (q p : Fin (n + 1)) : ℕ :=
  if q = p then height n else if p < q then 2 * p.val + 2 else 2 * q.val + 1

def index {n : ℕ} (q : Fin (n + 1)) : Point n → ℕ
  | .inl none => 0
  | .inl (some none) => 2 * q.val + 1
  | .inl (some (some i)) => 2 * i.val + 2
  | .inr p => cross q p

theorem cross_pos {n : ℕ} (q p : Fin (n + 1)) : 0 < cross q p := by
  unfold cross height
  split_ifs <;> omega

theorem index_zero_iff {n : ℕ} (q : Fin (n + 1)) (d : Point n) :
    index q d = 0 ↔ d = bottomPoint := by
  rcases d with (_ | (_ | d)) | d
  · simp only [index, bottomPoint]
  · simp only [index, Nat.add_eq_zero_iff, mul_eq_zero, OfNat.ofNat_ne_zero, Fin.val_eq_zero_iff,
      false_or, one_ne_zero, and_false, bottomPoint, Sum.inl.injEq, reduceCtorEq]
  · simp only [index, Nat.add_eq_zero_iff, mul_eq_zero, OfNat.ofNat_ne_zero, false_or, and_false,
      bottomPoint, Sum.inl.injEq, reduceCtorEq]
  · simp only [index, bottomPoint, Sum.inr_ne_inl, iff_false]
    exact Nat.ne_of_gt (cross_pos q d)

theorem index_le_height {n : ℕ} (q : Fin (n + 1)) (d : Point n) :
    index q d ≤ height n := by
  rcases d with (_ | (_ | d)) | d
  · exact Nat.zero_le _
  · have hq := q.isLt
    simp only [index, height]
    omega
  · have hd := d.isLt
    simp only [index, height]
    omega
  · have hq := q.isLt
    have hd := d.isLt
    simp only [index, cross, height]
    split_ifs <;> omega

@[simp] theorem index_diagonal {n : ℕ} (q : Fin (n + 1)) :
    index q (controller q) = height n := by simp only [index, controller, cross, ↓reduceIte]

set_option maxHeartbeats 1200000 in
-- The finite point-class and directed-cross cases require many Presburger branches.
/-- Every upper row, capped at its actual reading of a lower controller,
is ordered by that controller's source table, on every occurrence. -/
theorem capped_order {n : ℕ} (p q : Fin (n + 1)) (d e : Point n)
    (h : index p d ≤ index p e) :
    min (index q d) (cross q p) ≤ min (index q e) (cross q p) := by
  have hp := p.isLt
  have hq := q.isLt
  rcases d with (_ | (_ | d)) | d <;>
    rcases e with (_ | (_ | e)) | e <;>
    simp only [index, cross, height] at h ⊢ <;>
    split_ifs at * <;> omega

noncomputable def value (i : ℕ) : ExtOrd :=
  if i = 0 then ⊥ else SeparatedGradeOne.band i

theorem value_visible (i : ℕ) : SelfVis 1 (value i) := by
  unfold value
  split_ifs
  · exact selfVis_bot 1
  · exact SeparatedGradeOne.band_visible i

theorem value_coded (i : ℕ) : IsCodedLabel 1 (value i) := by
  unfold value
  split_ifs
  · exact Or.inl rfl
  · exact SeparatedGradeOne.band_coded i 1

theorem value_le_iff (i j : ℕ) : value i ≤ value j ↔ i ≤ j := by
  by_cases hi : i = 0
  · simp only [value, hi, ↓reduceIte, bot_le, zero_le]
  by_cases hj : j = 0
  · simp only [value, hi, ↓reduceIte, SeparatedGradeOne.band, Nat.cast_one, hj, le_bot_iff,
      ofOrd_ne_bot, nonpos_iff_eq_zero]
  simp only [value, ite_eq_right hi, ite_eq_right hj, band_le_iff]

theorem value_mono : Monotone value := fun i j h => (value_le_iff i j).mpr h

noncomputable def row {n : ℕ} (q : Fin (n + 1)) (d : Point n) : ExtOrd := value (index q d)

noncomputable def label {n : ℕ} (q : Fin (n + 1)) (f : ℕ → ExtOrd)
    (d : Point n) : ExtOrd := f (index q d)

/-- Any ordered, visible table with bottom at index zero is a faithful target
of the corresponding row. The witness is constructed directly. -/
theorem transforms_of_order {n : ℕ} (p : Fin (n + 1)) (t : Point n → ExtOrd)
    (hv : ∀ d, SelfVis 1 (t d)) (hb : t bottomPoint = ⊥)
    (hm : ∀ d e, index p d ≤ index p e → t d ≤ t e) :
    TransformsTo (fun _ : Point n => 1) (row p) t := by
  classical
  let r : Point n → Option ℕ := fun d => if index p d = 0 then none else some (index p d)
  have hr : ∀ d, source (r d) = row p d := by
    intro d
    dsimp only [r, row, value]
    split_ifs <;> rfl
  have hbot : ∀ d, r d = none → t d = ⊥ := by
    intro d hd
    by_cases hz : index p d = 0
    · exact (index_zero_iff p d).mp hz ▸ hb
    · simp only [r, ite_eq_right hz, Option.some_ne_none] at hd
  apply (decoder_witness r t hv).transformsTo
  intro d
  rw [gTop_of_le le_rfl, min_top_right, ← hr d]
  apply (decoder_read r t ?_ hbot d).symm
  intro a b hab
  rw [hr a, hr b] at hab
  exact hm a b ((value_le_iff _ _).mp hab)

/-- All sibling localities hold for a single ordered branch. These are the
actual controller caps of this labelling, not freely chosen overlap caps. -/
theorem label_locality {n : ℕ} (p q : Fin (n + 1)) (f : ℕ → ExtOrd)
    (hm : Monotone f) (hb : f 0 = ⊥) (hv : ∀ d : Point n, SelfVis 1 (label q f d)) :
    TransformsTo (fun _ : Point n => 1) (row p)
      (fun d => min (label q f d) (label q f (controller p))) := by
  apply transforms_of_order
  · intro d
    exact selfVis_min (hv d) (hv (controller p))
  · simp only [label, bottomPoint, index, hb, min_bot_left]
  · intro d e h
    change min (f (index q d)) (f (cross q p)) ≤ min (f (index q e)) (f (cross q p))
    rw [← hm.map_min, ← hm.map_min]
    exact hm (capped_order p q d e h)

/-- All controller localities and full-index availability, with distinct
occurrences retained. Proper-index availability is not part of this predicate. -/
def Joint {n : ℕ} (p : Point n → ExtOrd) : Prop :=
  (∀ d, SelfVis 1 (p d)) ∧ p bottomPoint = ⊥ ∧
  (∀ c, TransformsTo (fun _ : Point n => 1) (row c)
    (fun d => min (p d) (p (controller c)))) ∧
  ∀ d, ∃ c, p d ≤ p (controller c)

theorem label_joint {n : ℕ} (q : Fin (n + 1)) (f : ℕ → ExtOrd)
    (hm : Monotone f) (hb : f 0 = ⊥) (hv : ∀ d : Point n, SelfVis 1 (label q f d)) :
    Joint (label q f) := by
  refine ⟨hv, hb, fun c => label_locality c q f hm hb hv, ?_⟩
  intro d
  refine ⟨q, ?_⟩
  change f (index q d) ≤ f (index q (controller q))
  rw [index_diagonal]
  exact hm (index_le_height q d)

/-- Every row is jointly consistent with every controller and supplies
availability at the common full index, for arbitrary family size. -/
theorem rows_joint {n : ℕ} (q : Fin (n + 1)) : Joint (row q) :=
  label_joint q value value_mono rfl (fun _ => value_visible _)

/-- A faithful target of band sources extends to a monotone visible table on
all natural source indices. This reuses one witness, without composing it. -/
theorem table_of_transform {Y : Type*} {a : Y → ℕ} {t : Y → ExtOrd}
    (h : TransformsTo (fun _ : Y => 1) (fun d => value (a d)) t) :
    ∃ f : ℕ → ExtOrd, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧
      ∀ d, f (a d) = t d := by
  obtain ⟨g, σ, _, hg, hb, hm, h5, hr⟩ := h
  refine ⟨fun i => min (σ (value i)) (g 1),
    fun _ _ h => min_le_min_right _ (hm (value_mono h)), ?_, ?_, fun d => (hr d).symm⟩
  · simp only [value, ↓reduceIte, hb, min_bot_left]
  · intro i
    change SelfVis 1 (min (σ (value i)) (g 1))
    by_cases hi : σ (value i) ≤ g 1
    · rw [min_eq_left hi]
      have he := h5 (value i) 1 hi 1 le_rfl
      rw [value_visible i] at he
      exact he.symm
    · rw [min_eq_right (not_le.mp hi).le]
      exact (hg 1).symm

/-- Finite ordered targets of separated natural block codes have an explicit
faithful witness, even when the inventory skips source levels. -/
theorem transforms_of_table {Y : Type*} [Finite Y] (a : Y → ℕ) (t : Y → ExtOrd)
    (hv : ∀ d, SelfVis 1 (t d)) (hb : ∀ d, a d = 0 → t d = ⊥)
    (hm : ∀ d e, a d ≤ a e → t d ≤ t e) :
    TransformsTo (fun _ : Y => 1) (fun d => value (a d)) t := by
  classical
  let : Fintype Y := Fintype.ofFinite Y
  let r : Y → Option ℕ := fun d => if a d = 0 then none else some (a d)
  have hr : ∀ d, source (r d) = value (a d) := by
    intro d
    dsimp only [r, value]
    split_ifs <;> rfl
  have hbot : ∀ d, r d = none → t d = ⊥ := by
    intro d hd
    by_cases hz : a d = 0
    · exact hb d hz
    · simp only [r, ite_eq_right hz, Option.some_ne_none] at hd
  apply (decoder_witness r t hv).transformsTo
  intro d
  rw [gTop_of_le le_rfl, min_top_right, ← hr d]
  apply (decoder_read r t ?_ hbot d).symm
  intro x y hxy
  rw [hr x, hr y] at hxy
  exact hm x y ((value_le_iff _ _).mp hxy)

/-- Finite full-index availability yields an actual dominating controller. -/
theorem Joint.exists_dominator {n : ℕ} {p : Point n → ExtOrd} (hp : Joint p) :
    ∃ q, ∀ d, p d ≤ p (controller q) := by
  obtain ⟨q, hq⟩ := Finite.exists_max (fun q : Fin (n + 1) => p (controller q))
  refine ⟨q, ?_⟩
  intro d
  obtain ⟨r, hr⟩ := hp.2.2.2 d
  exact hr.trans (hq r)

/-- Every lawful row-layer ambient is represented by an ordered branch.
No assumption that it was selected or was already a member row is made. -/
theorem Joint.exists_shape {n : ℕ} {p : Point n → ExtOrd} (hp : Joint p) :
    ∃ q f, Monotone f ∧ f 0 = ⊥ ∧ (∀ i, SelfVis 1 (f i)) ∧ p = label q f := by
  obtain ⟨q, hq⟩ := hp.exists_dominator
  have hl := hp.2.2.1 q
  have he : (fun d => min (p d) (p (controller q))) = p :=
    funext (fun d => min_eq_left (hq d))
  rw [he] at hl
  obtain ⟨f, hm, hb, hv, hf⟩ := table_of_transform hl
  exact ⟨q, f, hm, hb, hv, funext (fun d => (hf d).symm)⟩

end VaughtConjecture.Knight.SlotControllerFamily

end

end _Consolidated_004
