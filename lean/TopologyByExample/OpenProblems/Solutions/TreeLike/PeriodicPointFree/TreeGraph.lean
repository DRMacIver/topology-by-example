/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib
public import TopologyByExample.OpenProblems.Solutions.TreeLike.Realization

/-!
# A chain of stars with gluings

The finite trees that approximate the construction are built from a chain of stars. There are
`2 * Nh` laps, grouped into `Nh` consecutive D-pairs `{2s, 2s + 1}`; for `1 ≤ t < Nh` the laps
`2t - 1` and `2t` form an E-pair. Every lap carries a star whose legs are indexed by a finite type
`C` of cells; a leg runs from a base vertex through a middle vertex to the centre of the star. The
two laps of a D-pair share their centre. A non-merged E-pair `t` glues the bases of the legs
indexed by its gluing cell `γ t` into one bridge vertex; a merged E-pair identifies its two stars
leg by leg, together with the centres of the D-pairs `t - 1` and `t`.

The data are packaged in `StarChainData`. We build the vertex type `StarChainData.Vert` (one
canonical representative per vertex), the graph `StarChainData.graph`, the position maps
`center`, `legMid` and `legBase`, and prove that the graph is a tree (`isTree`, by counting:
there is one more centre than bridges, so the vertices outnumber the edges by one). We also
describe exactly when two positions give the same vertex, and list the edges.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-- The data of a chain of stars with gluings: `Nh` D-pairs of laps, the set of merged E-pairs
(never two consecutive ones, never the first one), and the gluing cell of each E-pair. -/
structure StarChainData (C : Type*) where
  /-- The number of D-pairs; the laps are `Fin (2 * Nh)`. -/
  Nh : ℕ
  one_le_Nh : 1 ≤ Nh
  /-- The merged E-pairs. -/
  merged : ℕ → Prop
  /-- Mergedness is decidable. -/
  decMerged : DecidablePred merged
  merged_bounds : ∀ t, merged t → 2 ≤ t ∧ t < Nh
  not_merged_succ : ∀ t, merged t → ¬ merged (t + 1)
  /-- The gluing cell of a non-merged E-pair. -/
  γ : ℕ → C

attribute [instance] StarChainData.decMerged

namespace StarChainData

variable {C : Type*} (D : StarChainData C)

/-! ### Arithmetic of laps -/

/-- The lap `m` is the right lap `2t` of a merged E-pair `t`. -/
def IsRight (m : ℕ) : Prop := m % 2 = 0 ∧ D.merged (m / 2)

/-- Being a right lap of a merged pair is decidable. -/
instance (m : ℕ) : Decidable (D.IsRight m) := inferInstanceAs (Decidable (_ ∧ _))

/-- The base of leg `(m, c)` is represented by the left lap `m - 1`: the lap `m = 2t` is the right
lap of an E-pair `t` that is merged or glues the cell `c`. -/
def BaseFolds (m : ℕ) (c : C) : Prop :=
  m % 2 = 0 ∧ 1 ≤ m / 2 ∧ (D.merged (m / 2) ∨ c = D.γ (m / 2))

/-- Whether a base folds is decidable. -/
instance [DecidableEq C] (m : ℕ) (c : C) : Decidable (D.BaseFolds m c) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- The lap whose legs represent the legs of lap `m` (a right lap of a merged pair is folded to
its left partner). -/
def foldLap (m : ℕ) : ℕ := if D.IsRight m then m - 1 else m

open Classical in
/-- The lap representing the base of leg `(m, c)`. -/
def baseLap (m : ℕ) (c : C) : ℕ := if D.BaseFolds m c then m - 1 else m

/-- The D-pair representing the centre of lap `m`. -/
def cidx (m : ℕ) : ℕ := if D.merged (m / 2) then m / 2 - 1 else m / 2

/-- The E-pair before a merged one is not merged. -/
theorem not_merged_pred {t : ℕ} (ht : D.merged t) : ¬ D.merged (t - 1) := fun h =>
  D.not_merged_succ _ h (by rwa [show t - 1 + 1 = t by have := D.merged_bounds t ht; omega])

/-- The index `0` is not merged. -/
theorem not_merged_zero : ¬ D.merged 0 := fun h => by have := D.merged_bounds 0 h; omega

/-- The first E-pair is not merged. -/
theorem not_merged_one : ¬ D.merged 1 := fun h => by have := D.merged_bounds 1 h; omega

/-- Unfolding `IsRight`. -/
theorem isRight_iff {m : ℕ} : D.IsRight m ↔ m % 2 = 0 ∧ D.merged (m / 2) := Iff.rfl

/-- Every base on a right lap of a merged pair folds. -/
theorem baseFolds_of_isRight {m : ℕ} (h : D.IsRight m) (c : C) : D.BaseFolds m c :=
  ⟨h.1, by have := D.merged_bounds _ h.2; omega, Or.inl h.2⟩

/-- An odd lap is not a right lap. -/
theorem not_isRight_of_odd {m : ℕ} (h : m % 2 = 1) : ¬ D.IsRight m := fun h' => by
  have := h'.1; omega

/-- No base on an odd lap folds. -/
theorem not_baseFolds_of_odd {m : ℕ} (h : m % 2 = 1) (c : C) : ¬ D.BaseFolds m c := fun h' => by
  have := h'.1; omega

/-- Folding does not increase a lap. -/
theorem foldLap_le (m : ℕ) : D.foldLap m ≤ m := by
  unfold foldLap; split_ifs <;> omega

/-- Folding a base does not increase its lap. -/
theorem baseLap_le (m : ℕ) (c : C) : D.baseLap m c ≤ m := by
  unfold baseLap; split_ifs <;> omega

/-- The representing D-pair of lap `m` is at most `m / 2`. -/
theorem cidx_le (m : ℕ) : D.cidx m ≤ m / 2 := by
  unfold cidx; split_ifs <;> omega

/-- A folded lap is kept. -/
theorem not_isRight_foldLap (m : ℕ) : ¬ D.IsRight (D.foldLap m) := by
  unfold foldLap
  split_ifs with h
  · have := D.merged_bounds _ h.2
    exact D.not_isRight_of_odd (by have := h.1; omega)
  · exact h

/-- The lap of a folded base does not fold again. -/
theorem not_baseFolds_baseLap (m : ℕ) (c : C) : ¬ D.BaseFolds (D.baseLap m c) c := by
  unfold baseLap
  split_ifs with h
  · exact D.not_baseFolds_of_odd (by have := h.1; have := h.2.1; omega) c
  · exact h

/-- The representing D-pair of a centre is not merged. -/
theorem not_merged_cidx (m : ℕ) : ¬ D.merged (D.cidx m) := by
  unfold cidx
  split_ifs with h
  · exact D.not_merged_pred h
  · exact h

/-- A kept lap is its own fold. -/
theorem foldLap_of_not_isRight {m : ℕ} (h : ¬ D.IsRight m) : D.foldLap m = m := ite_eq_right h

/-- A base that does not fold stays on its lap. -/
theorem baseLap_of_not_baseFolds {m : ℕ} {c : C} (h : ¬ D.BaseFolds m c) : D.baseLap m c = m :=
  ite_eq_right h

/-- Folding laps is idempotent. -/
theorem foldLap_foldLap (m : ℕ) : D.foldLap (D.foldLap m) = D.foldLap m :=
  D.foldLap_of_not_isRight (D.not_isRight_foldLap m)

/-- Bases are unchanged by folding the lap first. -/
theorem baseLap_foldLap (m : ℕ) (c : C) : D.baseLap (D.foldLap m) c = D.baseLap m c := by
  by_cases h : D.IsRight m
  · have hb := D.merged_bounds _ h.2
    have h1 : D.foldLap m = m - 1 := ite_eq_left h
    rw [h1, baseLap_of_not_baseFolds _ (D.not_baseFolds_of_odd (by have := h.1; omega) c),
      baseLap, ite_eq_left (D.baseFolds_of_isRight h c)]
  · rw [D.foldLap_of_not_isRight h]

/-- Centres are unchanged by folding the lap first. -/
theorem cidx_foldLap (m : ℕ) : D.cidx (D.foldLap m) = D.cidx m := by
  by_cases h : D.IsRight m
  · have hb := D.merged_bounds _ h.2
    have h1 : D.foldLap m = m - 1 := ite_eq_left h
    have h2 : (m - 1) / 2 = m / 2 - 1 := by have := h.1; omega
    rw [h1, cidx, cidx, h2, ite_eq_right (D.not_merged_pred h.2), ite_eq_left h.2]
  · rw [D.foldLap_of_not_isRight h]

/-- The centre of the even lap of a non-merged D-pair `s` is represented by `s`. -/
theorem cidx_of_even {s : ℕ} (hs : ¬ D.merged s) : D.cidx (2 * s) = s := by
  rw [cidx, show 2 * s / 2 = s by omega, ite_eq_right hs]

/-- A right lap of a merged pair folds to its left partner. -/
theorem foldLap_of_isRight {m : ℕ} (h : D.IsRight m) : D.foldLap m = m - 1 := ite_eq_left h

/-- A folding base moves to the previous lap. -/
theorem baseLap_of_baseFolds {m : ℕ} {c : C} (h : D.BaseFolds m c) : D.baseLap m c = m - 1 :=
  ite_eq_left h

/-- Two laps have the same fold iff they are equal or form a merged E-pair. -/
theorem foldLap_eq_iff (m m' : ℕ) :
    D.foldLap m = D.foldLap m' ↔ m = m' ∨ ∃ t, D.merged t ∧
      ((m = 2 * t - 1 ∧ m' = 2 * t) ∨ (m = 2 * t ∧ m' = 2 * t - 1)) := by
  constructor
  · intro h
    by_cases h1 : D.IsRight m <;> by_cases h2 : D.IsRight m'
    · rw [D.foldLap_of_isRight h1, D.foldLap_of_isRight h2] at h
      have := D.merged_bounds _ h1.2; have := D.merged_bounds _ h2.2; omega
    · rw [D.foldLap_of_isRight h1, D.foldLap_of_not_isRight h2] at h
      have := D.merged_bounds _ h1.2; have := h1.1
      exact Or.inr ⟨m / 2, h1.2, Or.inr ⟨by omega, by omega⟩⟩
    · rw [D.foldLap_of_not_isRight h1, D.foldLap_of_isRight h2] at h
      have := D.merged_bounds _ h2.2; have := h2.1
      exact Or.inr ⟨m' / 2, h2.2, Or.inl ⟨by omega, by omega⟩⟩
    · rw [D.foldLap_of_not_isRight h1, D.foldLap_of_not_isRight h2] at h
      exact Or.inl h
  · have key : ∀ t, D.merged t → D.foldLap (2 * t - 1) = D.foldLap (2 * t) := by
      intro t ht
      have := D.merged_bounds t ht
      rw [D.foldLap_of_not_isRight (D.not_isRight_of_odd (by omega)), D.foldLap_of_isRight]
      exact ⟨by omega, by rwa [show 2 * t / 2 = t by omega]⟩
    rintro (h | ⟨t, ht, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩)
    · rw [h]
    · rw [h1, h2]; exact key t ht
    · rw [h1, h2]; exact (key t ht).symm

/-- Two legs on one cell `c` have the same base lap iff they are equal or lie over an
E-pair that is merged or glues `c`. -/
theorem baseLap_eq_iff (m m' : ℕ) (c : C) :
    D.baseLap m c = D.baseLap m' c ↔ m = m' ∨ ∃ t, 1 ≤ t ∧
      ((m = 2 * t - 1 ∧ m' = 2 * t) ∨ (m = 2 * t ∧ m' = 2 * t - 1)) ∧
      (D.merged t ∨ c = D.γ t) := by
  constructor
  · intro h
    by_cases h1 : D.BaseFolds m c <;> by_cases h2 : D.BaseFolds m' c
    · rw [D.baseLap_of_baseFolds h1, D.baseLap_of_baseFolds h2] at h
      have := h1.2.1; have := h2.2.1; omega
    · rw [D.baseLap_of_baseFolds h1, D.baseLap_of_not_baseFolds h2] at h
      have := h1.1; have := h1.2.1
      exact Or.inr ⟨m / 2, h1.2.1, Or.inr ⟨by omega, by omega⟩, h1.2.2⟩
    · rw [D.baseLap_of_not_baseFolds h1, D.baseLap_of_baseFolds h2] at h
      have := h2.1; have := h2.2.1
      exact Or.inr ⟨m' / 2, h2.2.1, Or.inl ⟨by omega, by omega⟩, h2.2.2⟩
    · rw [D.baseLap_of_not_baseFolds h1, D.baseLap_of_not_baseFolds h2] at h
      exact Or.inl h
  · have key : ∀ t, 1 ≤ t → (D.merged t ∨ c = D.γ t) →
        D.baseLap (2 * t - 1) c = D.baseLap (2 * t) c := by
      intro t h1 ht
      rw [D.baseLap_of_not_baseFolds (D.not_baseFolds_of_odd (by omega) c),
        D.baseLap_of_baseFolds]
      exact ⟨by omega, by omega, by rwa [show 2 * t / 2 = t by omega]⟩
    rintro (h | ⟨t, h0, ⟨h1, h2⟩ | ⟨h1, h2⟩, ht⟩)
    · rw [h]
    · rw [h1, h2]; exact key t h0 ht
    · rw [h1, h2]; exact (key t h0 ht).symm

/-- Two laps have the same representing D-pair iff they are in one D-pair or in the D-pairs
`t - 1`, `t` of a merged E-pair `t`. -/
theorem cidx_eq_iff (m m' : ℕ) :
    D.cidx m = D.cidx m' ↔ m / 2 = m' / 2 ∨ ∃ t, D.merged t ∧
      ((m / 2 = t - 1 ∧ m' / 2 = t) ∨ (m / 2 = t ∧ m' / 2 = t - 1)) := by
  unfold cidx
  generalize m / 2 = a
  generalize m' / 2 = a'
  constructor
  · intro h
    by_cases h1 : D.merged a <;> by_cases h2 : D.merged a'
    · rw [ite_eq_left h1, ite_eq_left h2] at h
      have := D.merged_bounds _ h1; have := D.merged_bounds _ h2; omega
    · rw [ite_eq_left h1, ite_eq_right h2] at h
      exact Or.inr ⟨a, h1, Or.inr ⟨rfl, h.symm⟩⟩
    · rw [ite_eq_right h1, ite_eq_left h2] at h
      exact Or.inr ⟨a', h2, Or.inl ⟨h, rfl⟩⟩
    · rw [ite_eq_right h1, ite_eq_right h2] at h
      exact Or.inl h
  · have key : ∀ t, D.merged t →
        (if D.merged (t - 1) then t - 1 - 1 else t - 1) = if D.merged t then t - 1 else t := by
      intro t ht
      rw [ite_eq_right (D.not_merged_pred ht), ite_eq_left ht]
    rintro (h | ⟨t, ht, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩)
    · rw [h]
    · rw [h1, h2]; exact key t ht
    · rw [h1, h2]; exact (key t ht).symm

/-! ### Vertices -/

/-- The centres: one per D-pair, the D-pair `t` being dropped for merged `t` (its centre is that
of `t - 1`). -/
abbrev CentreIdx := {s : Fin D.Nh // ¬ D.merged s}

/-- The middle vertices: one per leg of a kept lap. -/
abbrev MidIdx := {p : Fin (2 * D.Nh) × C // ¬ D.IsRight p.fst}

/-- The base vertices, each indexed by its canonical leg (a bridge by its left leg). -/
abbrev BaseIdx := {p : Fin (2 * D.Nh) × C // ¬ D.BaseFolds p.fst p.snd}

/-- The vertices of the tree. -/
abbrev Vert := D.CentreIdx ⊕ D.MidIdx ⊕ D.BaseIdx

variable {D}

/-- The representing D-pair is a D-pair. -/
theorem cidx_lt (m : Fin (2 * D.Nh)) : D.cidx m < D.Nh :=
  lt_of_le_of_lt (D.cidx_le m) (by omega)

/-- The folded lap is a lap. -/
theorem foldLap_lt (m : Fin (2 * D.Nh)) : D.foldLap m < 2 * D.Nh :=
  lt_of_le_of_lt (D.foldLap_le m) m.isLt

/-- The lap of a base is a lap. -/
theorem baseLap_lt (m : Fin (2 * D.Nh)) (c : C) : D.baseLap m c < 2 * D.Nh :=
  lt_of_le_of_lt (D.baseLap_le m c) m.isLt

variable (D)

/-- The centre of the star of lap `m`. -/
def center (m : Fin (2 * D.Nh)) : D.Vert :=
  Sum.inl ⟨⟨D.cidx m, cidx_lt m⟩, D.not_merged_cidx m⟩

/-- The middle vertex of the leg `c` of lap `m`. -/
def legMid (m : Fin (2 * D.Nh)) (c : C) : D.Vert :=
  Sum.inr (Sum.inl ⟨(⟨D.foldLap m, foldLap_lt m⟩, c), D.not_isRight_foldLap m⟩)

/-- The base vertex of the leg `c` of lap `m`. -/
def legBase (m : Fin (2 * D.Nh)) (c : C) : D.Vert :=
  Sum.inr (Sum.inr ⟨(⟨D.baseLap m c, baseLap_lt m c⟩, c), D.not_baseFolds_baseLap m c⟩)

variable {D}

/-- The lap obtained by folding: the representative lap of the legs of `m`. -/
def foldFin (m : Fin (2 * D.Nh)) : Fin (2 * D.Nh) := ⟨D.foldLap m, foldLap_lt m⟩

/-- Middle vertices are unchanged by folding the lap. -/
theorem legMid_foldFin (m : Fin (2 * D.Nh)) (c : C) : D.legMid (foldFin m) c = D.legMid m c := by
  simp only [legMid, foldFin, D.foldLap_foldLap]

/-- Base vertices are unchanged by folding the lap. -/
theorem legBase_foldFin (m : Fin (2 * D.Nh)) (c : C) :
    D.legBase (foldFin m) c = D.legBase m c := by
  simp only [legBase, foldFin, D.baseLap_foldLap]

/-- Centres are unchanged by folding the lap. -/
theorem center_foldFin (m : Fin (2 * D.Nh)) : D.center (foldFin m) = D.center m := by
  simp only [center, foldFin, D.cidx_foldLap]

/-! ### When two positions are the same vertex -/

/-- A centre is not a middle vertex. -/
theorem center_ne_legMid (m m' : Fin (2 * D.Nh)) (c : C) : D.center m ≠ D.legMid m' c := by
  simp [center, legMid]

/-- A centre is not a base vertex. -/
theorem center_ne_legBase (m m' : Fin (2 * D.Nh)) (c : C) : D.center m ≠ D.legBase m' c := by
  simp [center, legBase]

/-- A middle vertex is not a base vertex. -/
theorem legMid_ne_legBase (m m' : Fin (2 * D.Nh)) (c c' : C) : D.legMid m c ≠ D.legBase m' c' := by
  simp [legMid, legBase]

/-- Middle vertices coincide iff the folded laps and the cells agree. -/
theorem legMid_eq_legMid_iff' {m m' : Fin (2 * D.Nh)} {c c' : C} :
    D.legMid m c = D.legMid m' c' ↔ D.foldLap m = D.foldLap m' ∧ c = c' := by
  simp [legMid, Fin.ext_iff]

/-- Base vertices coincide iff the base laps and the cells agree. -/
theorem legBase_eq_legBase_iff' {m m' : Fin (2 * D.Nh)} {c c' : C} :
    D.legBase m c = D.legBase m' c' ↔ D.baseLap m c = D.baseLap m' c' ∧ c = c' := by
  simp [legBase, Fin.ext_iff]

/-- Centres coincide iff the representing D-pairs agree. -/
theorem center_eq_center_iff' {m m' : Fin (2 * D.Nh)} :
    D.center m = D.center m' ↔ D.cidx m = D.cidx m' := by
  simp [center]

/-- Two middle vertices coincide iff they are on the same cell and on the same lap or on the two
laps of a merged E-pair. -/
theorem legMid_eq_legMid_iff {m m' : Fin (2 * D.Nh)} {c c' : C} :
    D.legMid m c = D.legMid m' c' ↔ c = c' ∧ (m = m' ∨ ∃ t, D.merged t ∧
      (((m : ℕ) = 2 * t - 1 ∧ (m' : ℕ) = 2 * t) ∨ ((m : ℕ) = 2 * t ∧ (m' : ℕ) = 2 * t - 1))) := by
  rw [legMid_eq_legMid_iff', D.foldLap_eq_iff, Fin.ext_iff, and_comm]

/-- Two base vertices coincide iff they are on the same leg, or on the legs of one cell over the
two laps of an E-pair that is merged or glues that cell. -/
theorem legBase_eq_legBase_iff {m m' : Fin (2 * D.Nh)} {c c' : C} :
    D.legBase m c = D.legBase m' c' ↔ (m = m' ∧ c = c') ∨ (c = c' ∧ ∃ t, 1 ≤ t ∧
      (((m : ℕ) = 2 * t - 1 ∧ (m' : ℕ) = 2 * t) ∨ ((m : ℕ) = 2 * t ∧ (m' : ℕ) = 2 * t - 1)) ∧
      (D.merged t ∨ c = D.γ t)) := by
  rw [legBase_eq_legBase_iff']
  constructor
  · rintro ⟨h, rfl⟩
    rcases (D.baseLap_eq_iff m m' c).1 h with h' | h'
    · exact Or.inl ⟨Fin.ext h', rfl⟩
    · exact Or.inr ⟨rfl, h'⟩
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, h⟩)
    · exact ⟨rfl, rfl⟩
    · exact ⟨(D.baseLap_eq_iff m m' c).2 (Or.inr h), rfl⟩

/-- Two centres coincide iff the laps are in the same D-pair or in the D-pairs `t - 1` and `t`
of a merged E-pair `t`. -/
theorem center_eq_center_iff {m m' : Fin (2 * D.Nh)} :
    D.center m = D.center m' ↔ (m : ℕ) / 2 = (m' : ℕ) / 2 ∨ ∃ t, D.merged t ∧
      (((m : ℕ) / 2 = t - 1 ∧ (m' : ℕ) / 2 = t) ∨ ((m : ℕ) / 2 = t ∧ (m' : ℕ) / 2 = t - 1)) := by
  rw [center_eq_center_iff', D.cidx_eq_iff]

/-! ### Identifications -/

/-- The two laps of a D-pair share their centre. -/
theorem center_eq_of_div_two_eq {m m' : Fin (2 * D.Nh)} (h : (m : ℕ) / 2 = (m' : ℕ) / 2) :
    D.center m = D.center m' :=
  center_eq_center_iff.2 (Or.inl h)

/-- A merged E-pair identifies the middle vertices of its two stars. -/
theorem legMid_eq_of_merged {t : ℕ} (ht : D.merged t) {m m' : Fin (2 * D.Nh)}
    (hm : (m : ℕ) = 2 * t - 1) (hm' : (m' : ℕ) = 2 * t) (c : C) :
    D.legMid m c = D.legMid m' c :=
  legMid_eq_legMid_iff.2 ⟨rfl, Or.inr ⟨t, ht, Or.inl ⟨hm, hm'⟩⟩⟩

/-- A merged E-pair identifies the base vertices of its two stars. -/
theorem legBase_eq_of_merged {t : ℕ} (ht : D.merged t) {m m' : Fin (2 * D.Nh)}
    (hm : (m : ℕ) = 2 * t - 1) (hm' : (m' : ℕ) = 2 * t) (c : C) :
    D.legBase m c = D.legBase m' c :=
  legBase_eq_legBase_iff.2 <| Or.inr ⟨rfl, t, (D.merged_bounds t ht).1.trans' (by norm_num),
    Or.inl ⟨hm, hm'⟩, Or.inl ht⟩

/-- A merged E-pair identifies the centres of its two stars. -/
theorem center_eq_of_merged {t : ℕ} (ht : D.merged t) {m m' : Fin (2 * D.Nh)}
    (hm : (m : ℕ) = 2 * t - 1) (hm' : (m' : ℕ) = 2 * t) :
    D.center m = D.center m' := by
  have := D.merged_bounds t ht
  exact center_eq_center_iff.2 (Or.inr ⟨t, ht, Or.inl ⟨by omega, by omega⟩⟩)

/-- A non-merged E-pair `t` glues the bases of its two legs on the cell `γ t` (the bridge). -/
theorem legBase_eq_of_bridge {t : ℕ} (h1 : 1 ≤ t) {m m' : Fin (2 * D.Nh)}
    (hm : (m : ℕ) = 2 * t - 1) (hm' : (m' : ℕ) = 2 * t) :
    D.legBase m (D.γ t) = D.legBase m' (D.γ t) :=
  legBase_eq_legBase_iff.2 <| Or.inr ⟨rfl, t, h1, Or.inl ⟨hm, hm'⟩, Or.inr rfl⟩

/-! ### Every vertex is a position -/

/-- Every vertex is a centre, a middle vertex or a base vertex. -/
theorem vert_cases (v : D.Vert) :
    (∃ m, v = D.center m) ∨ (∃ m c, v = D.legMid m c) ∨ ∃ m c, v = D.legBase m c := by
  rcases v with ⟨s, hs⟩ | ⟨⟨m, c⟩, hm⟩ | ⟨⟨m, c⟩, hm⟩
  · refine Or.inl ⟨⟨2 * s, by omega⟩, ?_⟩
    simp [center, D.cidx_of_even hs]
  · refine Or.inr (Or.inl ⟨m, c, ?_⟩)
    simp [legMid, D.foldLap_of_not_isRight hm]
  · refine Or.inr (Or.inr ⟨m, c, ?_⟩)
    simp [legBase, D.baseLap_of_not_baseFolds hm]

/-! ### The graph -/

/-- The edges, indexed by a middle vertex and a side: its edge to the base (`false`) or to the
centre (`true`). -/
def edgeOf : D.MidIdx × Bool → Sym2 D.Vert
  | (p, false) => s(D.legBase p.val.fst p.val.snd, D.legMid p.val.fst p.val.snd)
  | (p, true) => s(D.legMid p.val.fst p.val.snd, D.center p.val.fst)

variable (D) in
/-- The tree: each leg is a path base — middle — centre. -/
def graph : SimpleGraph D.Vert := SimpleGraph.fromEdgeSet (Set.range edgeOf)

/-- The middle vertex of a kept leg is the vertex it indexes. -/
theorem legMid_of_mem (p : D.MidIdx) : D.legMid p.val.fst p.val.snd = Sum.inr (Sum.inl p) := by
  simp [legMid, D.foldLap_of_not_isRight p.property]

/-- Distinct indices give distinct edges. -/
theorem edgeOf_injective : Function.Injective (edgeOf (D := D)) := by
  rintro ⟨p, _ | _⟩ ⟨q, _ | _⟩ h <;>
    simp only [edgeOf, Sym2.eq_iff, legMid_of_mem] at h
  · rcases h with ⟨-, h⟩ | ⟨h, -⟩
    · simp_all
    · simp [legBase] at h
  · rcases h with ⟨h, -⟩ | ⟨h, -⟩
    · simp [legBase] at h
    · simp [legBase, center] at h
  · rcases h with ⟨h, -⟩ | ⟨-, h⟩
    · simp [legBase] at h
    · simp [legBase, center] at h
  · rcases h with ⟨h, -⟩ | ⟨-, h⟩
    · simp_all
    · simp [center] at h

/-- No edge is a loop. -/
theorem not_isDiag_edgeOf (e : D.MidIdx × Bool) : ¬ (edgeOf e).IsDiag := by
  rcases e with ⟨p, _ | _⟩
  · simpa [edgeOf] using (legMid_ne_legBase _ _ _ _).symm
  · simpa [edgeOf] using (center_ne_legMid _ _ _).symm

/-- The edges of the tree are exactly the edges `edgeOf`. -/
theorem edgeSet_graph : D.graph.edgeSet = Set.range edgeOf := by
  rw [graph, SimpleGraph.edgeSet_fromEdgeSet, sdiff_eq_left, Set.disjoint_left]
  rintro _ ⟨e, rfl⟩
  exact not_isDiag_edgeOf e

/-- The base and the middle vertex of a leg are adjacent. -/
theorem adj_base_mid (m : Fin (2 * D.Nh)) (c : C) : D.graph.Adj (D.legBase m c) (D.legMid m c) := by
  rw [graph, SimpleGraph.fromEdgeSet_adj]
  refine ⟨⟨(⟨(foldFin m, c), D.not_isRight_foldLap m⟩, false), ?_⟩,
    legMid_ne_legBase _ _ _ _ |>.symm⟩
  simp only [edgeOf, legMid_foldFin, legBase_foldFin]

/-- The middle vertex of a leg and the centre of its star are adjacent. -/
theorem adj_mid_center (m : Fin (2 * D.Nh)) (c : C) : D.graph.Adj (D.legMid m c) (D.center m) := by
  rw [graph, SimpleGraph.fromEdgeSet_adj]
  refine ⟨⟨(⟨(foldFin m, c), D.not_isRight_foldLap m⟩, true), ?_⟩,
    center_ne_legMid _ _ _ |>.symm⟩
  simp only [edgeOf, legMid_foldFin, center_foldFin]

/-- Every edge joins the base and the middle vertex of a leg, or the middle vertex of a leg and
the centre of its star. -/
theorem adj_iff {u v : D.Vert} : D.graph.Adj u v ↔ ∃ m c,
    (u = D.legBase m c ∧ v = D.legMid m c) ∨ (u = D.legMid m c ∧ v = D.legBase m c) ∨
    (u = D.legMid m c ∧ v = D.center m) ∨ (u = D.center m ∧ v = D.legMid m c) := by
  constructor
  · intro h
    rw [graph, SimpleGraph.fromEdgeSet_adj] at h
    obtain ⟨⟨⟨p, b⟩, he⟩, -⟩ := h
    refine ⟨p.val.fst, p.val.snd, ?_⟩
    cases b <;> simp only [edgeOf, Sym2.eq_iff] at he <;> tauto
  · rintro ⟨m, c, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩
    · exact adj_base_mid m c
    · exact (adj_base_mid m c).symm
    · exact adj_mid_center m c
    · exact (adj_mid_center m c).symm

/-! ### The graph is a tree -/

/-- The first lap. -/
def lap0 : Fin (2 * D.Nh) := ⟨0, by have := D.one_le_Nh; omega⟩

/-- The centres of consecutive laps are joined in the graph. -/
theorem reachable_center_succ (m : Fin (2 * D.Nh)) (h : (m : ℕ) + 1 < 2 * D.Nh) :
    D.graph.Reachable (D.center m) (D.center ⟨m + 1, h⟩) := by
  rcases Nat.even_or_odd (m : ℕ) with ⟨k, hk⟩ | ⟨k, hk⟩
  · rw [center_eq_of_div_two_eq (m' := ⟨m + 1, h⟩) (by simp only; omega)]
  · set t := k + 1
    by_cases ht : D.merged t
    · rw [center_eq_of_merged ht (m' := ⟨m + 1, h⟩) (by omega) (by simp only; omega)]
    · have hb := legBase_eq_of_bridge (D := D) (t := t) (by omega) (m := m) (m' := ⟨m + 1, h⟩)
        (by omega) (by simp only; omega)
      refine ((adj_mid_center m (D.γ t)).symm.reachable.trans
        (adj_base_mid m (D.γ t)).symm.reachable).trans ?_
      rw [hb]
      exact (adj_base_mid _ _).reachable.trans (adj_mid_center _ _).reachable

/-- Every centre is joined to the centre of the first lap. -/
theorem reachable_center (m : Fin (2 * D.Nh)) : D.graph.Reachable (D.center lap0) (D.center m) := by
  obtain ⟨n, hn⟩ := m
  induction n with
  | zero => rfl
  | succ n ih => exact (ih (by omega)).trans (reachable_center_succ ⟨n, by omega⟩ hn)

/-- The graph is connected. -/
theorem connected_graph : D.graph.Connected := by
  rw [SimpleGraph.connected_iff_exists_forall_reachable]
  refine ⟨D.center lap0, fun v => ?_⟩
  rcases vert_cases v with ⟨m, rfl⟩ | ⟨m, c, rfl⟩ | ⟨m, c, rfl⟩
  · exact reachable_center m
  · exact (reachable_center m).trans (adj_mid_center m c).symm.reachable
  · exact ((reachable_center m).trans (adj_mid_center m c).symm.reachable).trans
      (adj_base_mid m c).symm.reachable

variable (D) in
/-- The bridges: the non-merged E-pairs `t`, with `1 ≤ t`. -/
abbrev BridgeIdx := {t : Fin D.Nh // 1 ≤ (t : ℕ) ∧ ¬ D.merged t}

/-- There is one more centre than bridges. -/
theorem card_centreIdx : Nat.card D.CentreIdx = Nat.card D.BridgeIdx + 1 := by
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Fintype.card_subtype,
    Fintype.card_subtype]
  have h0 : (⟨0, by have := D.one_le_Nh; omega⟩ : Fin D.Nh) ∉
      Finset.univ.filter (fun t : Fin D.Nh => 1 ≤ (t : ℕ) ∧ ¬ D.merged t) := by simp
  rw [← Finset.card_insert_of_notMem h0]
  congr 1
  ext ⟨s, hs⟩
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert, Fin.ext_iff]
  constructor
  · intro h
    rcases Nat.eq_zero_or_pos s with rfl | h'
    · exact Or.inl rfl
    · exact Or.inr ⟨h', h⟩
  · rintro (h | ⟨-, h⟩)
    · obtain rfl : s = 0 := by simpa using h
      exact D.not_merged_zero
    · exact h

variable (D) in
/-- The right legs of the bridges: legs `(2t, γ t)` of non-merged E-pairs `t`. -/
abbrev RightBridgeIdx :=
  {p : Fin (2 * D.Nh) × C // ¬ D.IsRight p.fst ∧ D.BaseFolds p.fst p.snd}

/-- The right legs of the bridges correspond to the bridges. -/
theorem card_rightBridgeIdx : Nat.card D.RightBridgeIdx = Nat.card D.BridgeIdx := by
  refine Nat.card_congr
    { toFun := fun p => ⟨⟨(p.val.fst : ℕ) / 2, by omega⟩, p.property.2.2.1, fun h =>
        p.property.1 ⟨p.property.2.1, h⟩⟩
      invFun := fun t => ⟨(⟨2 * t.val, by omega⟩, D.γ t.val), fun h => t.property.2 (by
        have := h.2; rwa [show 2 * (t.val : ℕ) / 2 = t.val by omega] at this), by
        refine ⟨by simp, by simp only; have := t.property.1; omega, Or.inr ?_⟩
        simp only; rw [show 2 * (t.val : ℕ) / 2 = t.val by omega]⟩
      left_inv := ?_
      right_inv := ?_ }
  · rintro ⟨⟨m, c⟩, h1, h2, h3, h4⟩
    dsimp only at h1 h2 h3 h4
    have h5 : c = D.γ ((m : ℕ) / 2) := h4.resolve_left fun h => h1 ⟨h2, h⟩
    subst h5
    simp only [Subtype.mk.injEq, Prod.mk.injEq, and_true]
    ext
    simp only
    omega
  · rintro ⟨t, h⟩
    ext
    simp only
    omega

/-- The kept legs split into the canonical legs of the base vertices and the right legs of the
bridges. -/
theorem card_midIdx [Finite C] :
    Nat.card D.MidIdx = Nat.card D.BaseIdx + Nat.card D.RightBridgeIdx := by
  classical
  have := Fintype.ofFinite C
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
  simp only [Fintype.card_subtype]
  rw [← Finset.card_filter_add_card_filter_not
    (s := Finset.univ.filter fun p : Fin (2 * D.Nh) × C => ¬ D.IsRight p.fst)
    (fun p => ¬ D.BaseFolds p.fst p.snd), Finset.filter_filter, Finset.filter_filter]
  congr 2
  · ext p
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨fun h => h.2, fun h => ⟨fun h' => h (D.baseFolds_of_isRight h' _), h⟩⟩
  · ext p
    simp

/-- The chain of stars with gluings is a tree. -/
theorem isTree [Finite C] : D.graph.IsTree := by
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨connected_graph, ?_⟩
  rw [edgeSet_graph, Nat.card_range_of_injective edgeOf_injective, Nat.card_prod,
    Nat.card_eq_fintype_card (α := Bool), Fintype.card_bool, Nat.card_sum, Nat.card_sum,
    card_centreIdx, card_midIdx, card_rightBridgeIdx]
  ring

end StarChainData

end TopologyByExample.TreeLike.PeriodicPointFree
