/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Pairwise.Lattice
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# Rows of labelled cylinders

A row specifies cylinders over a common prefix that split in the next letter. Appending
a label to each cylinder lets us recover the row from one coordinate of a word in it.
This makes it possible to prescribe many rows at once with pairwise disjoint tails.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace PiNat Cardinal

namespace TopologyByExample.LabelledCylinders

/-- A discrete alphabet large enough to label all rows. -/
def Letter (ι : Type) := ℕ → ι

variable {ι : Type}

instance : TopologicalSpace (Letter ι) := ⊥

instance : DiscreteTopology (Letter ι) := ⟨rfl⟩

instance [Nonempty ι] : Inhabited (Letter ι) := ⟨fun _ ↦ Classical.arbitrary ι⟩

/-- The alphabet consists of sequences from the index set. -/
theorem mk_letter (ι : Type) : #(Letter ι) = #ι ^ ℵ₀ := by
  change #(ℕ → ι) = #ι ^ ℵ₀
  rw [mk_arrow, mk_nat, lift_id, lift_id]

/-- Taking countable powers again leaves this cardinal unchanged. -/
theorem mk_letter_pow (ι : Type) : #(Letter ι) ^ ℵ₀ = #(Letter ι) := by
  rw [mk_letter, ← power_mul, aleph0_mul_aleph0]

/-- Every infinite index set gives at least continuum many letters. -/
theorem continuum_le_letter (ι : Type) [Infinite ι] : 𝔠 ≤ #(Letter ι) := by
  rw [mk_letter, ← aleph0_power_aleph0]
  exact power_le_power_right (aleph0_le_mk ι)

instance [Infinite ι] : Uncountable (Letter ι) := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt_continuum.trans_le (continuum_le_letter ι)

/-- Infinite words with the product topology. -/
abbrev Word (ι : Type) := ℕ → Letter ι

/-- A sequence of cylinders branching at a fixed coordinate of their centres. -/
structure Row (ι : Type) where
  /-- The first coordinate at which the words differ. -/
  split : ℕ
  /-- The centres of the cylinders. -/
  word : ℕ → Word ι
  /-- The prescribed lengths before appending the label. -/
  len : ℕ → ℕ
  /-- All centres agree before the split. -/
  common : ∀ n, word n ∈ cylinder (word 0) split
  /-- At the split all letters differ. -/
  distinct : Injective fun n ↦ word n split
  /-- Each prescribed length includes the splitting coordinate. -/
  lt_len : ∀ n, split < len n

variable [Infinite ι]

/-- Give every row a distinct label. -/
def label (ι : Type) [Infinite ι] : Row ι ↪ Letter ι := by
  have h : #(ℕ × (ℕ → Word ι) × (ℕ → ℕ)) = #(Letter ι) := by
    simp only [Word, mk_prod, mk_arrow, lift_id, mk_nat, mk_letter_pow, aleph0_power_aleph0]
    rw [Cardinal.mul_eq_left (aleph0_le_mk _) (continuum_le_letter ι) continuum_ne_zero,
      aleph0_mul_mk_eq]
  let e := (Cardinal.eq.mp h).some
  refine ⟨fun r ↦ e (r.split, r.word, r.len), ?_⟩
  rintro ⟨s, u, l, _, _, _⟩ ⟨t, v, m, _, _, _⟩ he
  obtain ⟨rfl, rfl, rfl⟩ := (show s = t ∧ u = v ∧ l = m by
    simpa only [Prod.mk.injEq] using e.injective he)
  rfl

namespace Row

/-- Append the label in the first free coordinate of a cylinder. -/
def cell (r : Row ι) (n : ℕ) : Set (Word ι) :=
  cylinder (update (r.word n) (r.len n) (label ι r)) (r.len n + 1)

/-- All the labelled cylinders from index `k` onwards. -/
def tail (r : Row ι) (k : ℕ) : Set (Word ι) :=
  {x | ∃ n ≥ k, x ∈ r.cell n}

variable {r : Row ι} {n k : ℕ} {x : Word ι}

/-- Each cell contains the updated centre. -/
theorem cell_nonempty (r : Row ι) (n : ℕ) : (r.cell n).Nonempty :=
  ⟨_, self_mem_cylinder _ _⟩

/-- The labelled cell refines the specified cylinder. -/
theorem cell_subset (r : Row ι) (n : ℕ) : r.cell n ⊆ cylinder (r.word n) (r.len n) := by
  have he := mem_cylinder_iff_eq.mp (update_mem_cylinder (r.word n) (r.len n) (label ι r))
  exact (cylinder_anti _ (Nat.le_succ _)).trans he.subset

/-- Membership in a cell determines the label at its marking coordinate. -/
theorem letter_eq (hx : x ∈ r.cell n) : x (r.len n) = label ι r := by
  exact (hx _ (Nat.lt_succ_self _)).trans (update_self _ _ _)

/-- Cells inherit the common prefix. -/
theorem agrees (hx : x ∈ r.cell n) : x ∈ cylinder (r.word 0) r.split :=
  fun i hi ↦ (r.cell_subset n hx i (hi.trans (r.lt_len n))).trans (r.common n i hi)

/-- The letter of a cell at the splitting coordinate identifies its index. -/
theorem split_eq (hx : x ∈ r.cell n) : x r.split = r.word n r.split :=
  r.cell_subset n hx _ (r.lt_len n)

/-- The tails decrease with the cutoff. -/
theorem tail_anti (r : Row ι) : Antitone r.tail :=
  fun _ _ h _ ⟨n, hn, hx⟩ ↦ ⟨n, h.trans hn, hx⟩

/-- Every tail contains a word. -/
theorem tail_nonempty (r : Row ι) (k : ℕ) : (r.tail k).Nonempty := by
  obtain ⟨x, hx⟩ := r.cell_nonempty k
  exact ⟨x, k, le_rfl, hx⟩

/-- Each tail meets any cylinder specifying the splitting letter in at most one cell.
Moving the cutoff past that cell leaves disjoint sets. -/
theorem avoids (r : Row ι) (x : Word ι) :
    ∃ k, Disjoint (r.tail k) (cylinder x (r.split + 1)) := by
  by_cases h : ∃ n, r.word n r.split = x r.split
  · obtain ⟨n, hn⟩ := h
    refine ⟨n + 1, disjoint_left.mpr ?_⟩
    rintro y ⟨m, hm, hy⟩ hy'
    have he := r.distinct ((split_eq hy).symm.trans
      ((hy' _ (Nat.lt_succ_self _)).trans hn.symm))
    exact (Nat.ne_of_lt hm) he.symm
  · refine ⟨0, disjoint_left.mpr ?_⟩
    rintro y ⟨m, -, hy⟩ hy'
    exact h ⟨m, (split_eq hy).symm.trans (hy' _ (Nat.lt_succ_self _))⟩

/-- Rows separate if some pair of tails are disjoint. -/
def Separated (r s : Row ι) : Prop := ∃ a b, Disjoint (r.tail a) (s.tail b)

instance : Std.Symm (Separated (ι := ι)) where
  symm _ _ := fun ⟨a, b, h⟩ ↦ ⟨b, a, h.symm⟩

/-- Two tails of the same row always meet. -/
theorem not_separated_self (r : Row ι) : ¬ r.Separated r := by
  rintro ⟨a, b, h⟩
  obtain ⟨x, hx⟩ := r.tail_nonempty (max a b)
  exact disjoint_left.mp h (r.tail_anti (le_max_left _ _) hx) (r.tail_anti (le_max_right _ _) hx)

/-- The first letters of the centres of a row. -/
def first (r : Row ι) : Set (Letter ι) := range fun n ↦ r.word n 0

/-- A word uses the label of a row and starts with one of its first letters. -/
def marked (r : Row ι) (d : Word ι) : Prop := d 0 ∈ r.first ∧ label ι r ∈ range d

/-- A sequence of centres for which each row marks only finitely many terms. -/
def Sparse (d : ℕ → Word ι) : Prop :=
  Injective (fun n ↦ d n 0) ∧ ∀ r : Row ι, ∀ᶠ n in atTop, ¬ r.marked (d n)

/-- First letters that could make a later word share a mark with this one. -/
def forbidden (d : Word ι) : Set (Letter ι) :=
  insert (d 0) (⋃ r : Row ι, ⋃ (_ : label ι r ∈ range d), r.first)

/-- A word contains only countably many labels, each forbidding countably many letters. -/
theorem forbidden_countable (d : Word ι) : (forbidden d).Countable := by
  have hc : {r | label ι r ∈ range d}.Countable :=
    (countable_range d).preimage (label ι).injective
  exact (hc.biUnion fun _ _ ↦ countable_range _).insert _

/-- Any set meeting uncountably many first-letter cylinders contains a sparse sequence. -/
theorem exists_sparse {P : Word ι → Prop}
    (h : ∀ S : Set (Letter ι), S.Countable → ∃ d, d 0 ∉ S ∧ P d) :
    ∃ d : ℕ → Word ι, (∀ n, P (d n)) ∧ Sparse d := by
  have hex : ∀ B : Finset (Word ι), (∀ d ∈ B, P d) →
      ∃ e, P e ∧ ∀ d ∈ B, e 0 ∉ forbidden d := by
    intro B _
    obtain ⟨e, he, he'⟩ := h _ (B.countable_toSet.biUnion fun d _ ↦ forbidden_countable d)
    exact ⟨e, he', fun d hd hmem ↦ he (mem_iUnion₂.mpr ⟨d, hd, hmem⟩)⟩
  obtain ⟨d, hd, hsep⟩ := exists_seq_of_forall_finset_exists P
    (fun e f ↦ f 0 ∉ forbidden e) hex
  refine ⟨d, hd, Injective.of_lt_imp_ne ?_, fun r ↦ ?_⟩
  · intro i j hij he
    exact hsep i j hij (Or.inl he.symm)
  · by_cases hr : ∃ i, r.marked (d i)
    · obtain ⟨i, _, hi⟩ := hr
      exact (eventually_gt_atTop i).mono fun j hj hmark ↦ hsep i j hj
        (Or.inr (mem_iUnion₂.mpr ⟨r, hi, hmark.1⟩))
    · exact Eventually.of_forall fun i hi ↦ hr ⟨i, hi⟩

/-- A row prescribed before taking the maximal family. -/
def seed (d : ℕ → Word ι) (hd : Sparse d) (m : ℕ) : Row ι where
  split := 0
  word := d
  len := fun _ ↦ m + 1
  common := fun _ _ h ↦ (Nat.not_lt_zero _ h).elim
  distinct := hd.1
  lt_len := fun _ ↦ Nat.zero_lt_succ _

/-- The set of all prescribed rows. -/
def seeds (ι : Type) [Infinite ι] : Set (Row ι) :=
  {r | ∃ (d : ℕ → Word ι) (hd : Sparse d) (m : ℕ), r = seed d hd m}

private theorem separated_of_lt {r s : Row ι} {m : ℕ}
    (hm : ∀ j, r.len j = m) (h : ∀ n, m < s.len n) (hs : Sparse s.word) :
    r.Separated s := by
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hs.2 r)
  refine ⟨0, k, disjoint_left.mpr ?_⟩
  rintro w ⟨j, _, hj⟩ ⟨n, hn, h'⟩
  have he : w 0 = r.word j 0 := r.cell_subset j hj _ ((Nat.zero_le _).trans_lt (r.lt_len j))
  have he' : w 0 = s.word n 0 := s.cell_subset n h' _ ((Nat.zero_le _).trans_lt (s.lt_len n))
  apply hk n hn
  exact ⟨⟨j, he.symm.trans he'⟩, r.len j,
    (s.cell_subset n h' _ ((hm j).trans_lt (h n))).symm.trans (letter_eq hj)⟩

/-- Two distinct prescribed rows have disjoint tails. For equal lengths use the two
different labels at the common marking coordinate. For unequal lengths use sparsity. -/
theorem seeds_pairwise : (seeds ι).Pairwise Separated := by
  rintro _ ⟨d, hd, m, rfl⟩ _ ⟨e, he, n, rfl⟩ hne
  rcases lt_trichotomy m n with h | rfl | h
  · exact separated_of_lt (m := m + 1) (fun _ ↦ rfl) (fun _ ↦ Nat.succ_lt_succ h) he
  · refine ⟨0, 0, disjoint_left.mpr ?_⟩
    rintro w ⟨i, -, hi⟩ ⟨j, -, hj⟩
    exact hne ((label ι).injective ((letter_eq hi).symm.trans (letter_eq hj)))
  · exact Std.Symm.symm _ _ (separated_of_lt (m := n + 1) (fun _ ↦ rfl)
      (fun _ ↦ Nat.succ_lt_succ h) hd)

end Row

end TopologyByExample.LabelledCylinders
