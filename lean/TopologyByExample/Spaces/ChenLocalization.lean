/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DominatingScale
public import Mathlib.Data.Fintype.Pi

/-!
# Finite localization for a non-sober Scott dcpo

We adapt Appendix A of Yuxu Chen's *A non-sober core-compact meet-continuous
dcpo*. Rapid growth of the finite alphabets lets us use blocks of fixed length.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.Chen

/-- The next alphabet encodes the whole powerset of the preceding alphabet. -/
def size : ℕ → ℕ
  | 0 => 2
  | n+1 => 2 ^ size n + 2 ^ ((n + 2) ^ 2)

/-- The finite alphabet at position j. -/
abbrev Letter (j : ℕ) := Fin (size j)

/-- Sets of omitted letters. -/
abbrev Mask := ∀ j : ℕ, Finset (Letter j)

private theorem large (j : ℕ) : 2 ^ ((j + 1)^2) ≤ size j := by
  cases j with
  | zero => decide
  | succ j => exact Nat.le_add_left _ _

private theorem tall (j : ℕ) : j * 2 ^ j < size j := by
  have hl := Nat.lt_two_pow_self (n := j)
  calc
    _ < 2 ^ j * 2 ^ j := Nat.mul_lt_mul_of_pos_right hl (by positivity)
    _ = 2 ^ (j + j) := (pow_add _ _ _).symm
    _ ≤ 2 ^ ((j + 1)^2) := Nat.pow_le_pow_right (by decide) (by nlinarith)
    _ ≤ _ := large _

/-- The uncompressed width bound. -/
def Narrow (A : Mask) : Prop := ∀ j, (A j).card ≤ 2 ^ j

/-- Localization of every point by a family of narrow masks. -/
def Covers (S : Set Mask) : Prop :=
  (∀ A ∈ S, Narrow A) ∧ ∀ x : ∀ j, Letter j, ∃ A ∈ S, ∀ᶠ j in atTop, x j ∈ A j

/-- The localization cardinal for these alphabets. -/
def κ : Cardinal.{0} := sInf {k | ∃ S : Set Mask, Covers S ∧ #S = k}

private theorem chosen : ∃ S : Set Mask, Covers S ∧ #S = κ := by
  change κ ∈ {k | ∃ S : Set Mask, Covers S ∧ #S = k}
  refine csInf_mem ⟨_, range (fun x : ∀ j, Letter j ↦ fun j ↦ ({x j} : Finset _)),
    ⟨?_, ?_⟩, rfl⟩
  · rintro _ ⟨x, rfl⟩ j
    simp only [Finset.card_singleton]
    exact Nat.one_le_two_pow
  · exact fun x ↦ ⟨_, mem_range_self x, Eventually.of_forall fun _ ↦ Finset.mem_singleton_self _⟩


private def zeroLetter (j : ℕ) : Letter j := ⟨0, (Nat.zero_le _).trans_lt (tall j)⟩

/-- The cardinal of the recursion is uncountable. -/
theorem large_κ : ℵ₀ < κ := by
  obtain ⟨S, hs, hc⟩ := chosen
  rw [← hc]
  by_contra! h
  obtain ⟨A, ha, _⟩ := hs.2 zeroLetter
  obtain ⟨s, rfl⟩ := (le_aleph0_iff_set_countable.mp h).exists_eq_range ⟨A, ha⟩
  have avoid (j : ℕ) : ∃ l : Letter j, l ∉ (Finset.range j).biUnion fun i ↦ s i j := by
    have hle := Finset.card_biUnion_le_card_mul (Finset.range j) (fun i ↦ s i j)
      (2 ^ j) fun i _ ↦ hs.1 _ (mem_range_self i) j
    rw [Finset.card_range] at hle
    obtain ⟨l, _, hl⟩ := Finset.exists_mem_notMem_of_card_lt_card
      (t := (Finset.univ : Finset (Letter j)))
      (by simpa [Letter] using hle.trans_lt (tall j))
    exact ⟨l, hl⟩
  choose x hx using avoid
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hs.2 x
  obtain ⟨j, hj, hij⟩ := (hi.and (eventually_gt_atTop i)).exists
  exact hx j (Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr hij, hj⟩)

/-- The stages of the construction. -/
abbrev Stage := κ.ord.ToType

/-- The initial ordinal has the required cardinality. -/
theorem card_stage : #Stage = κ := mk_ord_toType _

/-- A smaller family misses a tail choice. -/
theorem escape {H : Set Mask} (hc : #H < κ) (hw : ∀ A ∈ H, ∀ j, (A j).card ≤ 2 ^ j) :
    ∃ f : ∀ j, Letter j, ∀ A ∈ H, ∃ᶠ j in atTop, f j ∉ A j := by
  by_contra! h
  exact hc.not_ge (csInf_le' (s := {k | ∃ S : Set Mask, Covers S ∧ #S = k})
    ⟨H, ⟨hw, h⟩, rfl⟩)

private theorem enum : ∃ S : Stage → Mask, (∀ i, Narrow (S i)) ∧
    ∀ x : ∀ j, Letter j, ∃ i, ∀ᶠ j in atTop, x j ∈ S i j := by
  obtain ⟨F, hf, hc⟩ := chosen
  let e := Classical.choice (Cardinal.eq.mp (card_stage.trans hc.symm))
  refine ⟨fun i ↦ (e i).val, fun i ↦ hf.1 _ (e i).property, fun x ↦ ?_⟩
  obtain ⟨A, ha, he⟩ := hf.2 x
  obtain ⟨i, hi⟩ := e.surjective ⟨A, ha⟩
  exact ⟨i, by simpa only [hi]⟩

private def code (j : ℕ) : Finset (Letter j) ↪ Letter (j + 1) :=
  Classical.choice (Function.Embedding.nonempty_of_card_le (by
    rw [Fintype.card_finset, Fintype.card_fin, Fintype.card_fin]
    exact Nat.le_add_right _ _))

private def pre {α β : Type} (e : α ↪ β) (F : Finset β) :=
  F.preimage e e.injective.injOn

private theorem pre_card {α β : Type} (e : α ↪ β) (F : Finset β) :
    (pre e F).card ≤ F.card :=
  Finset.card_le_card_of_injOn e (fun _ h ↦ Finset.mem_preimage.mp h) e.injective.injOn


private def first (a : Stage) : ∀ j, Finset (Finset (Letter j)) :=
  fun j ↦ pre (code j) (enum.choose a (j + 1))

private theorem first_width (a : Stage) (j : ℕ) : (first a j).card ≤ 2 ^ (j+1) :=
  (pre_card _ _).trans (enum.choose_spec.1 a _)

private theorem first_hits (x : Mask) :
    ∃ a, ∀ᶠ j in atTop, x j ∈ first a j := by
  let f : ∀ j, Letter j
    | 0 => zeroLetter 0
    | j+1 => code j (x j)
  obtain ⟨a, ha⟩ := enum.choose_spec.2 f
  obtain ⟨n, hn⟩ := eventually_atTop.mp ha
  exact ⟨a, eventually_atTop.mpr ⟨n, fun j hj ↦
    (Finset.mem_preimage (hf := (code j).injective.injOn)).mpr (hn (j+1) (by omega))⟩⟩

private abbrev Block (m i : ℕ) (a : Stage) :=
  ∀ r : Fin m, ↥(first a (m * i+r.val))

private def blockCode (m i : ℕ) (a : Stage) (hi : m * m ≤ i) :
    Block m i a ↪ Letter i := by
  apply Classical.choice
  apply Function.Embedding.nonempty_of_card_le
  rw [Fintype.card_pi, Fintype.card_fin]
  calc
    _ ≤ ∏ _r : Fin m, 2 ^ (m * (i+1)) := by
      apply Finset.prod_le_prod
      intro r _
      rw [Fintype.card_coe]
      exact (first_width _ _).trans (Nat.pow_le_pow_right (by decide)
        (by rw [Nat.mul_add, Nat.mul_one]; omega))
    _ = 2 ^ (m * (i+1) * m) := by
      rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin, ← pow_mul]
    _ ≤ 2 ^ ((i+1)^2) := by
      apply Nat.pow_le_pow_right (by decide)
      nlinarith [Nat.mul_le_mul_right (i + 1) hi]
    _ ≤ _ := large _


private def project {m i : ℕ} {a : Stage} (j : ℕ) (hm : 0 < m) (he : i = j / m)
    (v : Block m i a) : Finset (Letter j) :=
  let r : Fin m := ⟨j % m, Nat.mod_lt j hm⟩
  let eq : m * i+r.val = j := he.symm ▸ Nat.div_add_mod j m
  eq ▸ (v r).val

private def compress (m : ℕ) (hm : 0 < m) (a b : Stage) (j : ℕ) :
    Finset (Finset (Letter j)) :=
  if h : m * m ≤ j / m then
    (pre (blockCode m (j / m) a h) (enum.choose b (j / m))).image
      (project j hm rfl)
  else ∅

private theorem compress_width (m : ℕ) (hm : 0 < m) (a b : Stage) (j : ℕ) :
    (compress m hm a b j).card ≤ 2 ^ (j / m) := by
  unfold compress
  split
  · exact Finset.card_image_le.trans ((pre_card _ _).trans (enum.choose_spec.1 b _))
  · simp

private theorem compress_hits (m : ℕ) (hm : 0 < m) (x : Mask) :
    ∃ a b, ∀ᶠ j in atTop, x j ∈ compress m hm a b j := by
  obtain ⟨a, ha⟩ := first_hits x
  obtain ⟨n, hn⟩ := eventually_atTop.mp ha
  let v (i : ℕ) (hi : n ≤ i) : Block m i a :=
    fun r ↦ ⟨x _, hn _ (hi.trans ((Nat.le_mul_of_pos_left i hm).trans (Nat.le_add_right _ _)))⟩
  let f (i : ℕ) : Letter i :=
    if h : m * m ≤ i ∧ n ≤ i then blockCode m i a h.1 (v i h.2) else zeroLetter i
  obtain ⟨b, hb⟩ := enum.choose_spec.2 f
  obtain ⟨l, hl⟩ := eventually_atTop.mp hb
  refine ⟨a, b, eventually_atTop.mpr ⟨(m * m + n + l) * m, fun j hj ↦ ?_⟩⟩
  have hdiv := (Nat.le_div_iff_mul_le hm).mpr hj
  have hi : m * m ≤ j / m ∧ n ≤ j / m := by omega
  have hcode := hl (j / m) (by omega)
  change f _ ∈ _ at hcode
  rw [show f (j / m) = _ from dite_eq_left hi] at hcode
  rw [compress, dite_eq_left hi.1]
  refine Finset.mem_image.mpr ⟨v _ hi.2, ?_, ?_⟩
  · rw [pre, Finset.mem_preimage]
    exact hcode
  · have cast_x {l k : ℕ} (h : l = k) : (h ▸ x l : Finset (Letter k)) = x k := by
      subst l; rfl
    exact cast_x (Nat.div_add_mod j m)

/-- We can localize arbitrary sequences of subsets with a reduced width exponent. -/
theorem localization (m : ℕ) (hm : 0 < m) :
    ∃ F : Stage → ∀ j, Finset (Finset (Letter j)),
      (∀ a j, (F a j).card ≤ 2 ^ (j / m)) ∧ ∀ x : Mask, ∃ a, ∀ᶠ j in atTop, x j ∈ F a j := by
  let e : Stage ≃ Stage × Stage := Classical.choice (Cardinal.eq.mp (by
    simp only [mk_prod, lift_id, card_stage, Cardinal.mul_eq_self large_κ.le]))
  refine ⟨fun a ↦ compress m hm (e a).1 (e a).2, fun _ ↦ compress_width _ _ _ _, fun x ↦ ?_⟩
  obtain ⟨a, b, hab⟩ := compress_hits m hm x
  obtain ⟨i, hi⟩ := e.surjective (a,b)
  exact ⟨i, by simpa only [hi]⟩

end TopologyByExample.Chen
