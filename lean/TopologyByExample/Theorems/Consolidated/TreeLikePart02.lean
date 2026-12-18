/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.ZMod.Units
public import TopologyByExample.Theorems.Consolidated.TreeLike
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TreeLikePart02`

Consolidated from 15 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TreeLike/PeriodicPointFree/TreeGraph.lean
section _Consolidated_001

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
  simp only [center, legMid, ne_eq, reduceCtorEq, not_false_eq_true]

/-- A centre is not a base vertex. -/
theorem center_ne_legBase (m m' : Fin (2 * D.Nh)) (c : C) : D.center m ≠ D.legBase m' c := by
  simp only [center, legBase, ne_eq, reduceCtorEq, not_false_eq_true]

/-- A middle vertex is not a base vertex. -/
theorem legMid_ne_legBase (m m' : Fin (2 * D.Nh)) (c c' : C) : D.legMid m c ≠ D.legBase m' c' := by
  simp only [legMid, legBase, ne_eq, Sum.inr.injEq, reduceCtorEq, not_false_eq_true]

/-- Middle vertices coincide iff the folded laps and the cells agree. -/
theorem legMid_eq_legMid_iff' {m m' : Fin (2 * D.Nh)} {c c' : C} :
    D.legMid m c = D.legMid m' c' ↔ D.foldLap m = D.foldLap m' ∧ c = c' := by
  simp only [legMid, Sum.inr.injEq, Sum.inl.injEq, Subtype.mk.injEq, Prod.mk.injEq, Fin.ext_iff]

/-- Base vertices coincide iff the base laps and the cells agree. -/
theorem legBase_eq_legBase_iff' {m m' : Fin (2 * D.Nh)} {c c' : C} :
    D.legBase m c = D.legBase m' c' ↔ D.baseLap m c = D.baseLap m' c' ∧ c = c' := by
  simp only [legBase, Sum.inr.injEq, Subtype.mk.injEq, Prod.mk.injEq, Fin.ext_iff]

/-- Centres coincide iff the representing D-pairs agree. -/
theorem center_eq_center_iff' {m m' : Fin (2 * D.Nh)} :
    D.center m = D.center m' ↔ D.cidx m = D.cidx m' := by
  simp only [center, Sum.inl.injEq, Subtype.mk.injEq, Fin.mk.injEq]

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
    simp only [center, D.cidx_of_even hs, Fin.eta]
  · refine Or.inr (Or.inl ⟨m, c, ?_⟩)
    simp only [legMid, D.foldLap_of_not_isRight hm, Fin.eta]
  · refine Or.inr (Or.inr ⟨m, c, ?_⟩)
    simp only [legBase, D.baseLap_of_not_baseFolds hm, Fin.eta]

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
  simp only [legMid, D.foldLap_of_not_isRight p.property, Fin.eta, Prod.mk.eta, Subtype.coe_eta]

/-- Distinct indices give distinct edges. -/
theorem edgeOf_injective : Function.Injective (edgeOf (D := D)) := by
  rintro ⟨p, _ | _⟩ ⟨q, _ | _⟩ h <;>
    simp only [edgeOf, Sym2.eq_iff, legMid_of_mem] at h
  · rcases h with ⟨-, h⟩ | ⟨h, -⟩
    · simp_all only [Sum.inr.injEq, Sum.inl.injEq]
    · simp only [legBase, Sum.inr.injEq, reduceCtorEq] at h
  · rcases h with ⟨h, -⟩ | ⟨h, -⟩
    · simp only [legBase, Sum.inr.injEq, reduceCtorEq] at h
    · simp only [legBase, center, reduceCtorEq] at h
  · rcases h with ⟨h, -⟩ | ⟨-, h⟩
    · simp only [legBase, Sum.inr.injEq, reduceCtorEq] at h
    · simp only [center, legBase, reduceCtorEq] at h
  · rcases h with ⟨h, -⟩ | ⟨-, h⟩
    · simp_all only [Sum.inr.injEq, Sum.inl.injEq]
    · simp only [center, reduceCtorEq] at h

/-- No edge is a loop. -/
theorem not_isDiag_edgeOf (e : D.MidIdx × Bool) : ¬ (edgeOf e).IsDiag := by
  rcases e with ⟨p, _ | _⟩
  · simpa only [edgeOf, Sym2.mk_isDiag_iff, ne_eq] using (legMid_ne_legBase _ _ _ _).symm
  · simpa only [edgeOf, Sym2.mk_isDiag_iff, ne_eq] using (center_ne_legMid _ _ _).symm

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
      Finset.univ.filter (fun t : Fin D.Nh => 1 ≤ (t : ℕ) ∧ ¬ D.merged t) := by simp only [
          Finset.mem_filter, Finset.mem_univ, nonpos_iff_eq_zero, one_ne_zero, false_and,
          and_false, not_false_eq_true]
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
    · obtain rfl : s = 0 := by simpa only using h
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
    simp only [Decidable.not_not, Finset.mem_filter, Finset.mem_univ, true_and]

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

end
end
end _Consolidated_001

-- Source: TreeLike/PeriodicPointFree/MincSpace.lean
section _Consolidated_002

/-!
# The continuum `X` and its self-map without periodic points

Fix a compact metric space `H` with a self-map `r` and a continuous map `w` from the punctured
set `E ∖ {e}` of the base to `H`, intertwining `r` with the base map `gmap` where both sides make
sense. Over every arc `s ↦ arc s a` of the base we place a copy of `H`, shrunk to a point at the
end `dEnd a`; at the end `eEnd a` the copies over different arcs with the same end are glued along
the single point `w (eEnd a)`. Instead of forming a quotient, we realise this space directly as the
image `X` of the map
`Φ (z, s, a) = (arc s a, (1 - s) • ι z, ρ (z, s, a))` on `H × [0, 1] × A`, where `ι` embeds `H` in
`ℕ → ℝ` (distances to a dense sequence) and `ρ` is a signed, scaled distance to `w (eEnd a)`
separating the two arcs with a common end. The points identified by `Φ` are classified exactly
(`Φ_eq_iff`).

The map `F` doubles each arc as the base map does: its left half is sent along `gm a` with `r` on
the fibre, its right half along `gp a`, with the fibre collapsed onto `w (eEnd (gp a))`. The map
`Φ ∘ F` is continuous and respects the identifications, so it descends to a continuous self-map
`fbar` of `X` (`descend` is the general tool, `Φ` being a quotient map onto `X`). The first
coordinate `baseProj : X → Base` semiconjugates `fbar` to `gmap`; since `gmap` has no periodic
points except `e` and the fibre over `e` is a copy of `H` on which `fbar` acts by `r`, the map
`fbar` has no periodic points as soon as `r` has none (`fbar_no_periodic`).

The construction follows P. Minc, *A weakly chainable tree-like continuum without the fixed point
property*, Trans. Amer. Math. Soc. 351 (1999), §§2-3, re-parametrised without quotients; the
re-parametrisation is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Filter Topology

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Compactness of `A` -/

/-- The set `A` is closed in the base. -/
theorem ms_isClosed_A : IsClosed A :=
  isClosed_eq (continuous_subtypeVal.comp ((continuous_apply 0).comp continuous_subtypeVal))
    continuous_const

instance ms_compactSpace_A : CompactSpace A :=
  isCompact_iff_compactSpace.mp ms_isClosed_A.isCompact

/-! ### Ends and sides -/

/-- The end `eEnd a` of the arc through `a ≠ a0`, as a point of `E ∖ {e}`. -/
def eEndPt (a : A) (ha : a ≠ a0) : {y : Base // y ∈ E ∧ y ≠ e} :=
  ⟨eEnd a, eEnd_mem_E a, eEnd_ne_e ha⟩

@[simp] theorem eEndPt_val (a : A) (ha : a ≠ a0) : (eEndPt a ha).val = eEnd a := rfl

/-- Points `eEndPt` with equal ends are equal. -/
theorem eEndPt_congr {a a' : A} (ha : a ≠ a0) (ha' : a' ≠ a0) (h : eEnd a = eEnd a') :
    eEndPt a ha = eEndPt a' ha' :=
  Subtype.ext h

/-- A thread with the same end as a thread `a ≠ a0` is not `a0` either. -/
theorem ne_a0_of_eEnd_eq {a a' : A} (ha : a ≠ a0) (h : eEnd a = eEnd a') : a' ≠ a0 := by
  rintro rfl
  exact eEnd_ne_e ha (h.trans (eEnd_eq_e_iff.mpr rfl))

/-- The sign `±1` of the side of a thread. -/
def sideSign (a : A) : ℝ := if side a then 1 else -1

/-- The sign of a side has absolute value `1`. -/
theorem abs_sideSign (a : A) : |sideSign a| = 1 := by
  unfold sideSign
  split_ifs <;> simp

/-- Two threads on different sides have opposite signs. -/
theorem sideSign_eq_neg {a a' : A} (h : side a ≠ side a') : sideSign a' = -sideSign a := by
  unfold sideSign
  cases ha : side a <;> cases ha' : side a' <;> simp_all

variable {H : Type} [MetricSpace H]

/-! ### The separating coordinate `ρ` -/

variable (r : C(H, H)) (w : C({y : Base // y ∈ E ∧ y ≠ e}, H))

open scoped Classical in
/-- The separating coordinate: for `a ≠ a0`, the distance from `z` to `w (eEnd a)`, scaled by
`1 - s` and by `2 ^ (-i0 (eEnd a))`, with the sign of the side of `a`; zero at `a = a0`. -/
def ρ (p : H × unitInterval × A) : ℝ :=
  if h : p.2.2 = a0 then 0
  else sideSign p.2.2 * dist p.1 (w (eEndPt p.2.2 h)) * (1 - (p.2.1 : ℝ)) *
    (1 / 2) ^ i0 (eEnd p.2.2)

/-- `ρ` away from `a0`. -/
theorem ρ_of_ne {z : H} {s : unitInterval} {a : A} (h : a ≠ a0) :
    ρ w (z, s, a) = sideSign a * dist z (w (eEndPt a h)) * (1 - (s : ℝ)) *
      (1 / 2) ^ i0 (eEnd a) := by
  simp only [ρ, h, ↓reduceDIte]

/-- `ρ` vanishes over `a0`. -/
theorem ρ_a0 (z : H) (s : unitInterval) : ρ w (z, s, a0) = 0 := by
  simp only [ρ, ↓reduceDIte]

/-- `ρ` vanishes at the parameter `1`. -/
theorem ρ_one (z : H) (a : A) : ρ w (z, 1, a) = 0 := by
  by_cases h : a = a0
  · subst h
    exact ρ_a0 w z 1
  · rw [ρ_of_ne w h]
    simp only [ne_eq, Icc.coe_one, sub_self, mul_zero, one_div, inv_pow, zero_mul]

/-- `ρ` vanishes at the glueing point `w (eEnd a)`. -/
theorem ρ_eq_zero_of_eq {z : H} {s : unitInterval} {a : A} (h : a ≠ a0)
    (hz : z = w (eEndPt a h)) : ρ w (z, s, a) = 0 := by
  rw [ρ_of_ne w h, hz, dist_self]
  ring

variable [CompactSpace H]

/-- The bound `|ρ| ≤ diam H · 2 ^ (-i0 (eEnd a))`. -/
theorem abs_ρ_le {z : H} {s : unitInterval} {a : A} (h : a ≠ a0) :
    |ρ w (z, s, a)| ≤ Metric.diam (univ : Set H) * (1 / 2) ^ i0 (eEnd a) := by
  have hs0 : 0 ≤ 1 - (s : ℝ) := by linarith [s.property.2]
  have hs1 : 1 - (s : ℝ) ≤ 1 := by linarith [s.property.1]
  have hd : dist z (w (eEndPt a h)) ≤ Metric.diam (univ : Set H) :=
    Metric.dist_le_diam_of_mem isCompact_univ.isBounded (mem_univ _) (mem_univ _)
  have hc : (0 : ℝ) < (1 / 2) ^ i0 (eEnd a) := by positivity
  rw [ρ_of_ne w h, abs_mul, abs_mul, abs_mul, abs_sideSign, abs_of_nonneg dist_nonneg,
    abs_of_nonneg hs0, abs_of_pos hc, one_mul]
  have h1 : dist z (w (eEndPt a h)) * (1 - (s : ℝ)) ≤ Metric.diam (univ : Set H) :=
    (mul_le_of_le_one_right dist_nonneg hs1).trans hd
  exact mul_le_mul_of_nonneg_right h1 hc.le

/-- The function `ρ` on the open part `a ≠ a0`, written on the subtype. -/
private def ρOff (q : H × unitInterval × {a : A // a ≠ a0}) : ℝ :=
  sideSign q.2.2.val * dist q.1 (w (eEndPt q.2.2.val q.2.2.property)) * (1 - (q.2.1 : ℝ)) *
    (1 / 2) ^ i0 (eEnd q.2.2.val)

omit [CompactSpace H] in
private theorem continuous_ρOff : Continuous (ρOff w) := by
  have hsg : Continuous fun b : {a : A // a ≠ a0} ↦ sideSign b.val :=
    (isLocallyConstant_side.comp fun t : Bool ↦ if t then (1 : ℝ) else -1).continuous
  have hpw : Continuous fun b : {a : A // a ≠ a0} ↦ (1 / 2 : ℝ) ^ i0 (eEnd b.val) :=
    (isLocallyConstant_i0.comp fun n : ℕ ↦ (1 / 2 : ℝ) ^ n).continuous
  have hW : Continuous fun b : {a : A // a ≠ a0} ↦ w (eEndPt b.val b.property) :=
    w.continuous.comp ((continuous_eEnd.comp continuous_subtypeVal).subtype_mk _)
  unfold ρOff
  have h22 : Continuous fun q : H × unitInterval × {a : A // a ≠ a0} ↦ q.2.2 :=
    continuous_snd.comp continuous_snd
  exact (((hsg.comp h22).mul (continuous_fst.dist (hW.comp h22))).mul
    (continuous_const.sub (continuous_subtypeVal.comp (continuous_fst.comp continuous_snd)))).mul
    (hpw.comp h22)

/-- `ρ` is continuous. -/
theorem continuous_ρ : Continuous (ρ w) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨z, s, a⟩
  by_cases ha : a = a0
  · subst ha
    rw [ContinuousAt, ρ_a0, Metric.tendsto_nhds]
    intro ε hε
    set D := Metric.diam (univ : Set H)
    have hD : 0 ≤ D := Metric.diam_nonneg
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (show 0 < ε / (D + 1) by positivity)
      (show (1 / 2 : ℝ) < 1 by norm_num)
    have hev : ∀ᶠ q : H × unitInterval × A in 𝓝 (z, s, a0), q.2.2 ≠ a0 → n ≤ i0 (eEnd q.2.2) :=
      ((continuous_snd.comp continuous_snd).tendsto (z, s, a0)).eventually (eventually_le_i0 n)
    filter_upwards [hev] with q hq
    obtain ⟨z', s', a'⟩ := q
    by_cases ha' : a' = a0
    · subst ha'
      rw [ρ_a0, dist_self]
      exact hε
    · rw [Real.dist_eq, sub_zero]
      have h1 := abs_ρ_le w (z := z') (s := s') ha'
      have h2 : (1 / 2 : ℝ) ^ i0 (eEnd a') ≤ (1 / 2) ^ n :=
        pow_le_pow_of_le_one (by norm_num) (by norm_num) (hq ha')
      have h3 : (1 / 2 : ℝ) ^ n * (D + 1) < ε := (lt_div_iff₀ (by positivity)).mp hn
      have h4 : (0 : ℝ) ≤ (1 / 2) ^ n := by positivity
      nlinarith
  · have hU : IsOpen {b : A | b ≠ a0} := isOpen_ne
    have hemb : IsOpenEmbedding
        (Prod.map (id : H → H) (Prod.map (id : unitInterval → unitInterval)
          (Subtype.val : {b : A // b ≠ a0} → A))) :=
      IsOpenEmbedding.id.prodMap (IsOpenEmbedding.id.prodMap hU.isOpenEmbedding_subtypeVal)
    have heq : ρ w ∘ Prod.map id (Prod.map id Subtype.val) = ρOff w := by
      funext ⟨z', s', b⟩
      exact ρ_of_ne w b.property
    have hc : ContinuousAt (ρ w ∘ Prod.map id (Prod.map id Subtype.val))
        ((z, s, ⟨a, ha⟩) : H × unitInterval × {b : A // b ≠ a0}) := by
      rw [heq]
      exact (continuous_ρOff w).continuousAt
    exact hemb.continuousAt_iff.mp hc

/-! ### The embedding `ι` -/

variable [Nonempty H]

/-- The embedding of `H` in `ℕ → ℝ` by the distances to a dense sequence. -/
def ι (z : H) : ℕ → ℝ := fun k ↦ dist z (TopologicalSpace.denseSeq H k)

/-- `ι` is continuous. -/
theorem continuous_ι : Continuous (ι : H → ℕ → ℝ) :=
  continuous_pi fun _ ↦ continuous_id.dist continuous_const

/-- `ι` is injective. -/
theorem ι_injective : Function.Injective (ι : H → ℕ → ℝ) := by
  intro z z' h
  have key : (fun u ↦ dist z u) = fun u ↦ dist z' u :=
    (TopologicalSpace.denseRange_denseSeq H).equalizer (continuous_const.dist continuous_id)
      (continuous_const.dist continuous_id) (funext fun k ↦ congrFun h k)
  have hz := congrFun key z
  simp only [dist_self] at hz
  exact (dist_eq_zero.mp hz.symm).symm

/-- `ι` is a closed embedding. -/
theorem isClosedEmbedding_ι : IsClosedEmbedding (ι : H → ℕ → ℝ) :=
  continuous_ι.isClosedEmbedding ι_injective

/-! ### The map `Φ` and the space `X` -/

/-- The parametrisation `Φ (z, s, a) = (arc s a, (1 - s) • ι z, ρ (z, s, a))`. -/
def Φ (p : H × unitInterval × A) : Base × (ℕ → ℝ) × ℝ :=
  (arc p.2.1 p.2.2, (1 - (p.2.1 : ℝ)) • ι p.1, ρ w p)

/-- `Φ` is continuous. -/
theorem continuous_Φ : Continuous (Φ w) :=
  (continuous_arc.comp continuous_snd).prodMk
    (((continuous_const.sub (continuous_subtypeVal.comp (continuous_fst.comp continuous_snd))).smul
      (continuous_ι.comp continuous_fst)).prodMk (continuous_ρ w))

/-- `Φ` at the parameter `1`: the end `dEnd a`, with vanishing other coordinates. -/
theorem Φ_one (z : H) (a : A) : Φ w (z, 1, a) = (dEnd a, 0, 0) := by
  simp only [Φ, ρ_one, Set.Icc.coe_one, sub_self, zero_smul]
  rfl

/-- `Φ` at the parameter `0`. -/
theorem Φ_zero (z : H) (a : A) : Φ w (z, 0, a) = (eEnd a, ι z, ρ w (z, 0, a)) := by
  simp only [Φ, Set.Icc.coe_zero, sub_zero, one_smul]
  rfl

/-- Over two threads `b, b' ≠ a0` with the same end, the glueing points coincide. -/
theorem Φ_glue {b b' : A} (hb : b ≠ a0) (hb' : b' ≠ a0) (h : eEnd b = eEnd b') :
    Φ w (w (eEndPt b hb), 0, b) = Φ w (w (eEndPt b' hb'), 0, b') := by
  rw [Φ_zero, Φ_zero, ρ_eq_zero_of_eq w hb rfl, ρ_eq_zero_of_eq w hb' rfl,
    eEndPt_congr hb hb' h, h]

/-- The continuum: the image of `Φ`. -/
abbrev X : Type := Set.range (Φ w)

instance compactSpace_X : CompactSpace (X w) :=
  isCompact_iff_compactSpace.mp (isCompact_range (continuous_Φ w))

instance nontrivial_X : Nontrivial (X w) := by
  obtain ⟨z⟩ := ‹Nonempty H›
  refine ⟨⟨⟨Φ w (z, 0, a0), _, rfl⟩, ⟨Φ w (z, 1, a0), _, rfl⟩, fun h ↦ ?_⟩⟩
  have h1 := congrArg (fun x : X w ↦ ((x.val.1.val 0 : unitInterval) : ℝ)) h
  simp only [Φ, arc_coord_zero, Set.Icc.coe_zero, Set.Icc.coe_one] at h1
  exact zero_ne_one h1

example : T2Space (X w) := inferInstance
example : TopologicalSpace.MetrizableSpace (X w) := inferInstance

/-- `Φ` as a continuous map onto `X`. -/
def Φx : C(H × unitInterval × A, X w) :=
  ⟨fun p ↦ ⟨Φ w p, p, rfl⟩, (continuous_Φ w).subtype_mk _⟩

@[simp] theorem Φx_val (p : H × unitInterval × A) : (Φx w p).val = Φ w p := rfl

/-- `Φx` is surjective. -/
theorem Φx_surjective : Function.Surjective (Φx w) := by
  rintro ⟨_, p, rfl⟩
  exact ⟨p, rfl⟩

/-- `Φx` identifies exactly the points identified by `Φ`. -/
theorem Φx_eq_iff {p p' : H × unitInterval × A} : Φx w p = Φx w p' ↔ Φ w p = Φ w p' :=
  Subtype.ext_iff

/-- `Φx` is a quotient map (a continuous surjection from a compact space onto a Hausdorff
space). -/
theorem isQuotientMap_Φx : IsQuotientMap (Φx w) :=
  (Φx w).continuous.isClosedMap.isQuotientMap (Φx w).continuous (Φx_surjective w)

/-- A continuous map on `H × [0, 1] × A` constant on the fibres of `Φ` descends to `X`. -/
def descend {Y : Type*} [TopologicalSpace Y] (g : C(H × unitInterval × A, Y))
    (hg : ∀ p p', Φ w p = Φ w p' → g p = g p') : C(X w, Y) where
  toFun x := g (Classical.choose (Φx_surjective w x))
  continuous_toFun := by
    rw [(isQuotientMap_Φx w).continuous_iff]
    convert g.continuous using 1
    funext p
    exact hg _ _ (congrArg Subtype.val (Classical.choose_spec (Φx_surjective w (Φx w p))))

/-- The defining property of `descend`. -/
theorem descend_Φx {Y : Type*} [TopologicalSpace Y] (g : C(H × unitInterval × A, Y))
    (hg : ∀ p p', Φ w p = Φ w p' → g p = g p') (p : H × unitInterval × A) :
    descend w g hg (Φx w p) = g p :=
  hg _ _ (congrArg Subtype.val (Classical.choose_spec (Φx_surjective w (Φx w p))))

/-! ### The identifications made by `Φ` -/

/-- The points identified by `Φ`: equal points; any two points at the parameter `1` over threads
with the same end `dEnd`; and at the parameter `0`, the glueing point `w (eEnd a)` over two
distinct threads `a ≠ a0` with the same end `eEnd`. -/
theorem Φ_eq_iff {z z' : H} {s s' : unitInterval} {a a' : A} :
    Φ w (z, s, a) = Φ w (z', s', a') ↔
      (z, s, a) = (z', s', a') ∨ (s = 1 ∧ s' = 1 ∧ dEnd a = dEnd a') ∨
      (s = 0 ∧ s' = 0 ∧ z = z' ∧ a ≠ a' ∧ eEnd a = eEnd a' ∧
        ∃ h : a ≠ a0, z = w (eEndPt a h)) := by
  constructor
  · intro h
    simp only [Φ, Prod.mk.injEq] at h
    obtain ⟨h1, h2, h3⟩ := h
    have hss : s = s' := by
      apply Subtype.ext
      have := congrArg (fun x : Base ↦ ((x.val 0 : unitInterval) : ℝ)) h1
      simpa only [arc_coord_zero] using this
    subst hss
    have hz : (1 - (s : ℝ)) ≠ 0 → z = z' := fun hne ↦
      ι_injective (smul_right_injective _ hne h2)
    rcases eq_or_lt_of_le s.property.2 with hs1 | hs1
    · have hs : s = 1 := Subtype.ext hs1
      subst hs
      exact Or.inr (Or.inl ⟨rfl, rfl, h1⟩)
    rcases eq_or_lt_of_le s.property.1 with hs0 | hs0
    · have hs : s = 0 := Subtype.ext hs0.symm
      subst hs
      have hzz := hz (by simp only [Icc.coe_zero, sub_zero, ne_eq, one_ne_zero, not_false_eq_true])
      subst hzz
      by_cases haa : a = a'
      · exact Or.inl (by rw [haa])
      have ha : a ≠ a0 := by
        rintro rfl
        exact haa ((eEnd_eq_e_iff.mp (h1.symm.trans (eEnd_eq_e_iff.mpr rfl)))).symm
      have he : eEnd a = eEnd a' := h1
      have ha' : a' ≠ a0 := ne_a0_of_eEnd_eq ha he
      refine Or.inr (Or.inr ⟨rfl, rfl, rfl, haa, he, ha, ?_⟩)
      rw [ρ_of_ne w ha, ρ_of_ne w ha', ← eEndPt_congr ha ha' he, ← he,
        sideSign_eq_neg (side_ne ha he haa)] at h3
      have hc : (0 : ℝ) < (1 / 2) ^ i0 (eEnd a) := by positivity
      have hsg : sideSign a ≠ 0 := by
        intro h0
        have := abs_sideSign a
        rw [h0, abs_zero] at this
        exact zero_ne_one this
      have hd : sideSign a * dist z (w (eEndPt a ha)) * (1 / 2) ^ i0 (eEnd a) = 0 := by
        simp only [Set.Icc.coe_zero, sub_zero, mul_one] at h3
        linarith
      rcases mul_eq_zero.mp hd with hd | hd
      · rcases mul_eq_zero.mp hd with hd | hd
        · exact absurd hd hsg
        · exact dist_eq_zero.mp hd
      · exact absurd hd hc.ne'
    · have hzz := hz (by linarith)
      subst hzz
      exact Or.inl (by rw [arc_inj_of_pos_of_lt_one hs0 hs1 h1])
  · rintro (h | ⟨rfl, rfl, h⟩ | ⟨rfl, rfl, rfl, -, he, ha, hz⟩)
    · rw [h]
    · rw [Φ_one, Φ_one]
      exact congrArg (fun y ↦ (y, (0 : ℕ → ℝ), (0 : ℝ))) h
    · have ha' : a' ≠ a0 := ne_a0_of_eEnd_eq ha he
      have hz' : z = w (eEndPt a' ha') := by rw [hz, eEndPt_congr ha ha' he]
      rw [Φ_zero, Φ_zero, ρ_eq_zero_of_eq w ha hz, ρ_eq_zero_of_eq w ha' hz', he]

/-! ### The map `F` and the self-map `fbar` of `X` -/

/-- The map doubling the arcs: the left half of the arc through `a` goes along `gm a`, with `r`
on the fibre; the right half goes along `gp a`, with the fibre collapsed onto the glueing point
`w (eEnd (gp a))`. -/
def F (p : H × unitInterval × A) : H × unitInterval × A :=
  if h : (p.2.1 : ℝ) ≤ 1 / 2 then (r p.1, ⟨2 * p.2.1, two_mul_mem_of_le _ h⟩, gm p.2.2)
  else (w (eEndPt (gp p.2.2) (gp_ne_a0 _)),
    ⟨2 - 2 * p.2.1, two_sub_two_mul_mem_of_ge _ (not_le.mp h).le⟩, gp p.2.2)

omit [CompactSpace H] [Nonempty H] in
/-- `F` on the left half. -/
theorem F_of_le {z : H} {s : unitInterval} {a : A} (h : (s : ℝ) ≤ 1 / 2) :
    F r w (z, s, a) = (r z, ⟨2 * s, two_mul_mem_of_le _ h⟩, gm a) := by
  simp only [F, h, ↓reduceDIte]

omit [CompactSpace H] [Nonempty H] in
/-- `F` on the right half. -/
theorem F_of_gt {z : H} {s : unitInterval} {a : A} (h : ¬(s : ℝ) ≤ 1 / 2) :
    F r w (z, s, a) = (w (eEndPt (gp a) (gp_ne_a0 _)),
      ⟨2 - 2 * s, two_sub_two_mul_mem_of_ge _ (not_le.mp h).le⟩, gp a) := by
  simp only [F, h, ↓reduceDIte]

omit [CompactSpace H] [Nonempty H] in
/-- `F` at the parameter `0`. -/
theorem F_zero (z : H) (a : A) : F r w (z, 0, a) = (r z, 0, gm a) := by
  rw [F_of_le r w (by simp only [Icc.coe_zero, one_div, inv_nonneg, Nat.ofNat_nonneg])]
  congr 2
  exact Subtype.ext (by simp only [Icc.coe_zero, mul_zero])

omit [CompactSpace H] [Nonempty H] in
/-- `F` at the parameter `1`. -/
theorem F_one (z : H) (a : A) :
    F r w (z, 1, a) = (w (eEndPt (gp a) (gp_ne_a0 _)), 0, gp a) := by
  rw [F_of_gt r w (by simp only [Icc.coe_one, one_div, not_le]; norm_num)]
  congr 2
  exact Subtype.ext (by simp only [Icc.coe_one, mul_one, sub_self, Icc.coe_zero])

private theorem projIcc_eq {t : ℝ} (ht : t ∈ unitInterval) :
    (Set.projIcc (0 : ℝ) 1 zero_le_one t : unitInterval) = ⟨t, ht⟩ :=
  Set.projIcc_of_mem _ ht

private theorem projIcc_eq_one {t : ℝ} (ht : t = 1) :
    (Set.projIcc (0 : ℝ) 1 zero_le_one t : unitInterval) = 1 := by
  subst ht
  exact Set.projIcc_right _

/-- `Φ ∘ F` is continuous. -/
theorem continuous_Φ_F : Continuous fun p ↦ Φ w (F r w p) := by
  set L : H × unitInterval × A → Base × (ℕ → ℝ) × ℝ := fun p ↦
    Φ w (r p.1, Set.projIcc (0 : ℝ) 1 zero_le_one (2 * p.2.1), gm p.2.2)
  set R : H × unitInterval × A → Base × (ℕ → ℝ) × ℝ := fun p ↦
    Φ w (w (eEndPt (gp p.2.2) (gp_ne_a0 _)), Set.projIcc (0 : ℝ) 1 zero_le_one (2 - 2 * p.2.1),
      gp p.2.2)
  have hs : Continuous fun p : H × unitInterval × A ↦ (p.2.1 : ℝ) :=
    continuous_subtypeVal.comp (continuous_fst.comp continuous_snd)
  have ha : Continuous fun p : H × unitInterval × A ↦ p.2.2 := continuous_snd.comp continuous_snd
  have hL : Continuous L :=
    (continuous_Φ w).comp ((r.continuous.comp continuous_fst).prodMk
      ((continuous_projIcc.comp (continuous_const.mul hs)).prodMk (continuous_gm.comp ha)))
  have hR : Continuous R :=
    (continuous_Φ w).comp
      ((w.continuous.comp ((continuous_eEnd.comp (continuous_gp.comp ha)).subtype_mk _)).prodMk
      ((continuous_projIcc.comp (continuous_const.sub (continuous_const.mul hs))).prodMk
        (continuous_gp.comp ha)))
  have heq : (fun p ↦ Φ w (F r w p)) = fun p ↦ if (p.2.1 : ℝ) ≤ 1 / 2 then L p else R p := by
    funext ⟨z, s, a⟩
    by_cases h : (s : ℝ) ≤ 1 / 2
    · rw [F_of_le r w h]
      simp only [h, ↓reduceIte]
      simp only [L]
      rw [projIcc_eq (two_mul_mem_of_le s h)]
    · rw [F_of_gt r w h]
      simp only [h, ↓reduceIte]
      simp only [R]
      rw [projIcc_eq (two_sub_two_mul_mem_of_ge s (not_le.mp h).le)]
  rw [heq]
  refine Continuous.if_le hL hR hs continuous_const ?_
  rintro ⟨z, s, a⟩ (h : (s : ℝ) = 1 / 2)
  simp only [L, R]
  rw [projIcc_eq_one (by rw [h]; norm_num), projIcc_eq_one (by rw [h]; norm_num), Φ_one, Φ_one,
    dEnd_gm, dEnd_gp]

omit [CompactSpace H] [Nonempty H] in
/-- With the intertwining `r ∘ w = w ∘ gmap`, the image under `r` of the glueing point over `b` is
the glueing point over `gm b`. -/
theorem r_glue
    (hrw : ∀ (y : {y : Base // y ∈ E ∧ y ≠ e}) (hy : gmap y.val ∈ E ∧ gmap y.val ≠ e),
      r (w y) = w ⟨gmap y.val, hy⟩)
    {b : A} (hb : b ≠ a0) :
    r (w (eEndPt b hb)) = w (eEndPt (gm b) (mt gm_eq_a0_iff.mp hb)) := by
  have hy : gmap (eEndPt b hb).val ∈ E ∧ gmap (eEndPt b hb).val ≠ e := by
    rw [eEndPt_val, ← eEnd_gm]
    exact ⟨eEnd_mem_E _, eEnd_ne_e (mt gm_eq_a0_iff.mp hb)⟩
  rw [hrw _ hy]
  congr 1
  exact Subtype.ext (eEnd_gm b).symm

/-- `Φ ∘ F` is constant on the fibres of `Φ`. -/
theorem Φ_F_eq_of_Φ_eq
    (hrw : ∀ (y : {y : Base // y ∈ E ∧ y ≠ e}) (hy : gmap y.val ∈ E ∧ gmap y.val ≠ e),
      r (w y) = w ⟨gmap y.val, hy⟩)
    {p p' : H × unitInterval × A} (h : Φ w p = Φ w p') : Φ w (F r w p) = Φ w (F r w p') := by
  obtain ⟨z, s, a⟩ := p
  obtain ⟨z', s', a'⟩ := p'
  rcases (Φ_eq_iff w).mp h with hp | ⟨rfl, rfl, hd⟩ | ⟨rfl, rfl, rfl, -, he, ha, hz⟩
  · rw [hp]
  · rw [F_one, F_one]
    apply Φ_glue
    rw [eEnd_gp, eEnd_gp, hd]
  · have ha' : a' ≠ a0 := ne_a0_of_eEnd_eq ha he
    have hz' : z = w (eEndPt a' ha') := by rw [hz, eEndPt_congr ha ha' he]
    rw [F_zero, F_zero]
    conv_lhs => rw [hz]
    conv_rhs => rw [hz']
    rw [r_glue r w hrw ha, r_glue r w hrw ha']
    apply Φ_glue
    rw [eEnd_gm, eEnd_gm, he]

variable (hrw : ∀ (y : {y : Base // y ∈ E ∧ y ≠ e}) (hy : gmap y.val ∈ E ∧ gmap y.val ≠ e),
  r (w y) = w ⟨gmap y.val, hy⟩)

/-- The self-map of `X` induced by `F`. -/
def fbar : C(X w, X w) :=
  descend w ⟨fun p ↦ Φx w (F r w p), (continuous_Φ_F r w).subtype_mk _⟩
    fun _ _ h ↦ Subtype.ext (Φ_F_eq_of_Φ_eq r w hrw h)

/-- The defining property of `fbar`: `fbar ∘ Φx = Φx ∘ F`. -/
theorem fbar_Φx (p : H × unitInterval × A) : fbar r w hrw (Φx w p) = Φx w (F r w p) :=
  descend_Φx w _ _ p

/-! ### The projection to the base and periodic points -/

/-- The projection of `X` to the base (the first coordinate). -/
def baseProj : C(X w, Base) := ⟨fun x ↦ x.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- The projection of `Φx (z, s, a)` is `arc s a`. -/
theorem baseProj_Φx (p : H × unitInterval × A) : baseProj w (Φx w p) = arc p.2.1 p.2.2 := rfl

/-- The projection semiconjugates `fbar` to the base map. -/
theorem baseProj_fbar (x : X w) : baseProj w (fbar r w hrw x) = gmap (baseProj w x) := by
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective w x
  rw [fbar_Φx, baseProj_Φx, baseProj_Φx]
  by_cases h : (s : ℝ) ≤ 1 / 2
  · rw [F_of_le r w h]
    exact (gmap_arc_of_le a h).symm
  · rw [F_of_gt r w h]
    exact (gmap_arc_of_ge a (not_le.mp h).le).symm

/-- On the fibre over `e`, `fbar` acts by `r`. -/
theorem fbar_iterate_a0 (n : ℕ) (z : H) :
    (fbar r w hrw)^[n] (Φx w (z, 0, a0)) = Φx w (r^[n] z, 0, a0) := by
  induction n generalizing z with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply, fbar_Φx, F_zero, gm_eq_a0_iff.mpr rfl, ih,
      ← Function.iterate_succ_apply]

/-- If `r` has no periodic points, neither has `fbar`. -/
theorem fbar_no_periodic (hr : ∀ n, 0 < n → ∀ z, r^[n] z ≠ z) :
    ∀ n, 0 < n → ∀ x, (fbar r w hrw)^[n] x ≠ x := by
  intro n hn x hx
  have hsemi : Function.Semiconj (baseProj w) (fbar r w hrw) gmap := fun x ↦
    baseProj_fbar r w hrw x
  have hproj : gmap^[n] (baseProj w x) = baseProj w x := by rw [← (hsemi.iterate_right n) x, hx]
  have he := eq_e_of_iterate_gmap_eq hn hproj
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective w x
  obtain ⟨hs, rfl⟩ := arc_eq_e_iff.mp he
  have hs' : s = 0 := Subtype.ext hs
  subst hs'
  rw [fbar_iterate_a0] at hx
  have h2 := congrArg (fun x : X w ↦ x.val.2.1) hx
  simp only [Φx_val, Φ, Set.Icc.coe_zero, sub_zero, one_smul] at h2
  exact hr n hn z (ι_injective h2)

end TopologyByExample.TreeLike.PeriodicPointFree

end
end
end _Consolidated_002

-- Source: TreeLike/PeriodicPointFree/Obs1.lean
section _Consolidated_003

/-!
# Observables on the punctured fibre, part 1: depth, index, renormalisation

On the punctured fibre `E' = E ∖ {e}` of the base continuum we study the restriction `gE` of the
base map. A thread `y ∈ E'` has a depth `d` (its coordinates vanish up to level `d`) and an index
`j = jIdx y` with `y (d + 1) = 2 j / deg d`, `1 ≤ j ≤ deg d / 2`. The depth and the index are
locally constant on `E'` (`eventually_depth_jIdx_eq`), because the coordinates of the threads of
`E` at a fixed level form a discrete set (`coord_eq_of_abs_sub_lt`).

The set `R⁻ = {j = deg d / 2}` is where the coordinate above the depth equals `1`: there the base
map raises the depth by one (`depth_gmap_of_isRm`). On its complement `R⁺` the base map keeps the
depth and sends `j` to `2 j` or `deg d - 2 j` (`depth_gmap_of_not_isRm`, `jIdx_gmap_of_not_isRm`).

The renormalisation `theta d` moves a thread down by `d` levels, recomputing its coordinates with
the bonds of the shifted levels; it commutes with the base map (`theta_gmap`) and sends a thread of
depth `d` into `E`. On `R⁺` the witness prime `wit` (the least prime factor of the odd part
`deg d / 2` not dividing `j`) is invariant under the base map (`wit_gmap_of_not_isRm`), and the
level-`p` index of the renormalised thread is prime to the witness prime `p`
(`not_dvd_Jlev_theta`).

The construction is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Real Filter Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Generalities -/

/-- A locally constant function is continuous. -/
theorem continuous_of_eventually_eq {X β : Type*} [TopologicalSpace X] [TopologicalSpace β]
    {f : X → β} (h : ∀ x, ∀ᶠ x' in 𝓝 x, f x' = f x) : Continuous f :=
  continuous_iff_continuousAt.mpr fun x ↦ by
    exact tendsto_nhds_of_eventually_eq (h x)

/-- The real-valued coordinate functions of the base are continuous. -/
theorem continuous_coord (k : ℕ) : Continuous fun x : Base ↦ (x.val k : ℝ) :=
  continuous_subtypeVal.comp ((continuous_apply k).comp continuous_subtypeVal)

/-- The fold equals `2 - y` on `[1, 2]`. -/
theorem fold_of_one_le {y : ℝ} (h1 : 1 ≤ y) (h2 : y ≤ 2) : fold y = 2 - y := by
  rw [← fold_neg, ← fold_add_two, show -y + 2 = 2 - y by ring]
  exact fold_of_mem ⟨by linarith, by linarith⟩

/-- `fold` at an even multiple of an integer over a number is that number when in range. -/
theorem fold_two_mul_div {m n : ℕ} (hn : 0 < n) (hm : 2 * m ≤ n) :
    fold (2 * m / n) = 2 * m / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  refine fold_of_mem ⟨by positivity, ?_⟩
  rw [div_le_one hn']
  exact_mod_cast hm

/-! ### The punctured fibre -/

/-- The punctured fibre `E ∖ {e}`. -/
abbrev E' : Type := {y : Base // y ∈ E ∧ y ≠ e}

/-- The base map preserves `E`. -/
theorem gmap_mem_E {x : Base} (hx : x ∈ E) : gmap x ∈ E := by
  change (fold (2 * (x.val 0 : ℝ))) = 0
  rw [show (x.val 0 : ℝ) = 0 from hx, mul_zero, fold_zero]

/-- The point `e` lies in `E`. -/
theorem e_mem_E : e ∈ E := rfl

/-- `E` is closed. -/
theorem isClosed_E : IsClosed E := isClosed_eq (continuous_coord 0) continuous_const

/-- The restriction of the base map to the punctured fibre. -/
def gE : C(E', E') where
  toFun y := ⟨gmap y.val, gmap_mem_E y.property.1,
    fun h ↦ y.property.2 ((gmap_eq_e_iff _).mp h)⟩
  continuous_toFun := (gmap.continuous.comp continuous_subtypeVal).subtype_mk _

/-- The values of `gE`. -/
@[simp] theorem gE_val (y : E') : (gE y).val = gmap y.val := rfl

/-- The iterates of `gE` are the iterates of the base map. -/
theorem iterate_gE_val (t : ℕ) (y : E') : (gE^[t] y).val = gmap^[t] y.val := by
  induction t generalizing y with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply, ih, Function.iterate_succ_apply, gE_val]

/-! ### Integer coordinates on `E` -/

/-- The level-`k` index of a thread: `⌊N k x_k / 2⌋`. For `x ∈ E`, `x_k = 2 Jlev k x / N k`. -/
def Jlev (k : ℕ) (x : Base) : ℕ := ⌊(N k : ℝ) * (x.val k : ℝ) / 2⌋₊

/-- The coordinates of a thread of `E` in terms of its level index. -/
theorem coord_eq_Jlev {x : Base} (hx : x ∈ E) (k : ℕ) :
    (x.val k : ℝ) = 2 * Jlev k x / N k ∧ 2 * Jlev k x ≤ N k := by
  obtain ⟨J, hJ, hxJ⟩ := exists_nat_coord_of_mem_E hx k
  have hN : (0 : ℝ) < N k := by exact_mod_cast N_pos k
  have : Jlev k x = J := by
    rw [Jlev, hxJ, show (N k : ℝ) * (2 * J / N k) / 2 = J by field_simp, Nat.floor_natCast]
  rw [this]
  exact ⟨hxJ, hJ⟩

/-- Two threads of `E` with the same level index have the same coordinate there. -/
theorem coord_eq_of_Jlev_eq {x x' : Base} (hx : x ∈ E) (hx' : x' ∈ E) {k : ℕ}
    (h : Jlev k x = Jlev k x') : x.val k = x'.val k := by
  apply Subtype.ext
  rw [(coord_eq_Jlev hx k).1, (coord_eq_Jlev hx' k).1, h]

/-- The coordinates of the threads of `E` at a fixed level form a discrete set. -/
theorem coord_eq_of_abs_sub_lt {x x' : Base} (hx : x ∈ E) (hx' : x' ∈ E) {k : ℕ}
    (h : |(x.val k : ℝ) - x'.val k| < 2 / N k) : x.val k = x'.val k := by
  apply coord_eq_of_Jlev_eq hx hx'
  have hN : (0 : ℝ) < N k := by exact_mod_cast N_pos k
  rw [(coord_eq_Jlev hx k).1, (coord_eq_Jlev hx' k).1, ← sub_div, abs_div, abs_of_pos hN,
    div_lt_div_iff_of_pos_right hN, ← mul_sub, abs_mul, abs_two] at h
  have h1 : |(Jlev k x : ℝ) - Jlev k x'| < 1 := by linarith
  rw [abs_lt] at h1
  have a : (Jlev k x : ℤ) < Jlev k x' + 1 := by
    exact_mod_cast (by linarith : (Jlev k x : ℝ) < Jlev k x' + 1)
  have b : (Jlev k x' : ℤ) < Jlev k x + 1 := by
    exact_mod_cast (by linarith : (Jlev k x' : ℝ) < Jlev k x + 1)
  omega

/-- Equal coordinates at a level give equal coordinates at every lower level. -/
theorem coord_eq_of_le {x x' : Base} {k : ℕ} (h : x.val k = x'.val k) {ℓ : ℕ} (hℓ : ℓ ≤ k) :
    x.val ℓ = x'.val ℓ := by
  rw [coord_eq_gfold_Nrel x ℓ (k - ℓ), coord_eq_gfold_Nrel x' ℓ (k - ℓ),
    Nat.add_sub_cancel' hℓ, h]

/-- Near a thread of `E`, the threads of `E` agree with it up to any given level. -/
theorem eventually_coord_eq (x : Base) (hx : x ∈ E) (k : ℕ) :
    ∀ᶠ x' in 𝓝 x, x' ∈ E → ∀ ℓ ≤ k, x'.val ℓ = x.val ℓ := by
  have hN : (0 : ℝ) < 2 / N k := by have := N_pos k; positivity
  filter_upwards [(continuous_coord k).tendsto x (Metric.ball_mem_nhds _ hN)] with x' hx' hE
  intro ℓ hℓ
  refine coord_eq_of_le (coord_eq_of_abs_sub_lt hE hx ?_) hℓ
  simpa only [mem_preimage, Metric.mem_ball, dist_eq] using hx'

/-- Near a point of `E'`, the points of `E'` agree with it up to any given level. -/
theorem eventually_coord_eq' (y : E') (k : ℕ) :
    ∀ᶠ y' in 𝓝 y, ∀ ℓ ≤ k, y'.val.val ℓ = y.val.val ℓ := by
  have := (continuous_subtypeVal.tendsto y).eventually (eventually_coord_eq y.val y.property.1 k)
  filter_upwards [this] with y' hy'
  exact hy' y'.property.1

/-! ### Depth and index -/

/-- Characterisation of the depth by the first nonzero coordinate. -/
theorem depth_eq_of {x : Base} {d : ℕ} (hd : (x.val (d + 1) : ℝ) ≠ 0)
    (hlow : ∀ n < d, (x.val (n + 1) : ℝ) = 0) : depth x = d := by
  have h : ∃ ℓ : ℕ, (x.val (ℓ + 1) : ℝ) ≠ 0 := ⟨d, hd⟩
  simp only [depth, h, ↓reduceDIte]
  rw [Nat.find_eq_iff]
  exact ⟨hd, fun n hn hne ↦ hne (hlow n hn)⟩

/-- The depth is determined by the coordinates up to one level above it. -/
theorem depth_eq_of_coord_eq {x x' : Base} (hx : x ∈ E) (hne : x ≠ e)
    (h : ∀ i ≤ depth x + 1, x'.val i = x.val i) : depth x' = depth x := by
  apply depth_eq_of
  · rw [h _ le_rfl]
    exact (coord_depth_succ_pos hx hne).ne'
  · intro n hn
    rw [h (n + 1) (by omega)]
    exact coord_eq_zero_of_le_depth hx hne (by omega)

/-- The index of a thread: `⌊deg d * x (d + 1) / 2⌋` where `d` is its depth. -/
def jIdx (x : Base) : ℕ := ⌊(deg (depth x) : ℝ) * (x.val (depth x + 1) : ℝ) / 2⌋₊

/-- The index is determined by the coordinates up to one level above the depth. -/
theorem jIdx_eq_of_coord_eq {x x' : Base} (hx : x ∈ E) (hne : x ≠ e)
    (h : ∀ i ≤ depth x + 1, x'.val i = x.val i) : jIdx x' = jIdx x := by
  rw [jIdx, jIdx, depth_eq_of_coord_eq hx hne h, h _ le_rfl]

/-- The index of a thread whose coordinate above its depth is `2 m / deg d`. -/
theorem jIdx_eq_of {x : Base} {m : ℕ} (h : (x.val (depth x + 1) : ℝ) = 2 * m / deg (depth x)) :
    jIdx x = m := by
  have hD : (0 : ℝ) < deg (depth x) := by exact_mod_cast deg_pos _
  rw [jIdx, h, show (deg (depth x) : ℝ) * (2 * m / deg (depth x)) / 2 = m by field_simp,
    Nat.floor_natCast]

/-- The coordinate of a thread of `E'` above its depth is `2 j / deg d` with
`1 ≤ j ≤ deg d / 2`. -/
theorem coord_depth_succ_eq {x : Base} (hx : x ∈ E) (hne : x ≠ e) :
    (x.val (depth x + 1) : ℝ) = 2 * jIdx x / deg (depth x) ∧ 1 ≤ jIdx x ∧
      2 * jIdx x ≤ deg (depth x) := by
  set d := depth x
  have hpos := coord_depth_succ_pos hx hne
  have hle : (x.val (d + 1) : ℝ) ≤ 1 := (x.val (d + 1)).property.2
  have hD : (0 : ℝ) < deg d := by exact_mod_cast deg_pos _
  have h0 : fold (deg d * (x.val (d + 1) : ℝ)) = 0 := by
    have h1 := congrArg Subtype.val (x.property d)
    have h2 := coord_eq_zero_of_le_depth hx hne (le_refl d)
    simp only [bond, coe_gfold] at h1
    rw [h1, h2]
  obtain ⟨k, hk⟩ := fold_eq_zero_iff.mp h0
  have hk0 : (0 : ℝ) < k := by nlinarith
  have hk0' : 0 < k := by exact_mod_cast hk0
  have hkn : ((k.toNat : ℕ) : ℝ) = k := by exact_mod_cast Int.toNat_of_nonneg hk0'.le
  have hx' : (x.val (d + 1) : ℝ) = 2 * (k.toNat : ℕ) / deg d := by
    rw [hkn, eq_div_iff hD.ne']
    linarith
  have hj := jIdx_eq_of hx'
  rw [hj]
  refine ⟨hx', by omega, ?_⟩
  have : (2 * (k.toNat : ℕ) : ℝ) ≤ deg d := by rw [hkn]; nlinarith
  exact_mod_cast this

/-- Near a point of `E'`, the depth and the index are constant. -/
theorem eventually_depth_jIdx_eq (y : E') :
    ∀ᶠ y' in 𝓝 y, depth y'.val = depth y.val ∧ jIdx y'.val = jIdx y.val := by
  filter_upwards [eventually_coord_eq' y (depth y.val + 1)] with y' hy'
  exact ⟨depth_eq_of_coord_eq y.property.1 y.property.2 hy',
    jIdx_eq_of_coord_eq y.property.1 y.property.2 hy'⟩

/-- The depth is locally constant on `E'`. -/
theorem continuous_depth : Continuous fun y : E' ↦ depth y.val :=
  continuous_of_eventually_eq fun y ↦ (eventually_depth_jIdx_eq y).mono fun _ h ↦ h.1

/-- The index is locally constant on `E'`. -/
theorem continuous_jIdx : Continuous fun y : E' ↦ jIdx y.val :=
  continuous_of_eventually_eq fun y ↦ (eventually_depth_jIdx_eq y).mono fun _ h ↦ h.2

/-- The part `R⁻` of `E'`: the coordinate above the depth is `1`, i.e. `j = deg d / 2`. -/
def IsRm (x : Base) : Prop := jIdx x = deg (depth x) / 2

/-- On `E'`, `R⁻` is where the coordinate above the depth equals `1`. -/
theorem isRm_iff {x : Base} (hx : x ∈ E) (hne : x ≠ e) :
    IsRm x ↔ (x.val (depth x + 1) : ℝ) = 1 := by
  obtain ⟨h1, -, h3⟩ := coord_depth_succ_eq hx hne
  have hD : (0 : ℝ) < deg (depth x) := by exact_mod_cast deg_pos _
  have h2 := Nat.two_mul_div_two_of_even (even_deg (depth x))
  rw [IsRm, h1, div_eq_one_iff_eq hD.ne']
  constructor
  · intro h
    rw [h]
    exact_mod_cast h2
  · intro h
    have : 2 * jIdx x = deg (depth x) := by exact_mod_cast h
    omega

/-- The split `R⁻`/`R⁺` is locally constant on `E'`. -/
theorem continuous_isRm :
    Continuous fun y : E' ↦ decide (jIdx y.val = deg (depth y.val) / 2) :=
  continuous_of_eventually_eq fun y ↦ (eventually_depth_jIdx_eq y).mono fun y' h ↦ by
    simp only [h.1, h.2]

/-! ### The base map on `R⁻` and `R⁺` -/

/-- The coordinates of the base map vanish wherever the thread's do. -/
theorem gmap_coord_eq_zero {x : Base} {ℓ : ℕ} (h : (x.val ℓ : ℝ) = 0) :
    ((gmap x).val ℓ : ℝ) = 0 := by
  rw [gmap_apply, coe_gfold, h, mul_zero, fold_zero]

/-- On `R⁻` the base map raises the depth by one. -/
theorem depth_gmap_of_isRm {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : IsRm x) :
    depth (gmap x) = depth x + 1 := by
  have h1 := (isRm_iff hx hne).mp h
  set d := depth x
  apply depth_eq_of
  · intro h0
    rw [gmap_apply, coe_gfold, Nat.cast_ofNat] at h0
    have hev : Even (deg (d + 1)) := even_deg _
    have hb := congrArg Subtype.val (x.property (d + 1))
    simp only [bond, coe_gfold] at hb
    rcases eq_zero_or_one_of_fold_two_mul (x.val (d + 1 + 1)).property h0 with h2 | h2
    · rw [h2, mul_zero, fold_zero, h1] at hb
      norm_num at hb
    · rw [h2, mul_one, h1] at hb
      have := fold_natCast_mul_intCast_of_even hev 1
      push_cast at this
      rw [mul_one] at this
      rw [this] at hb
      norm_num at hb
  · intro n hn
    rcases (show n + 1 ≤ d ∨ n = d by omega) with hn' | rfl
    · exact gmap_coord_eq_zero (coord_eq_zero_of_le_depth hx hne hn')
    · rw [gmap_apply, coe_gfold, h1, Nat.cast_ofNat, mul_one]
      simpa only [Int.cast_one, mul_one] using fold_intCast_mul_two 1

/-- The odd part of a bonding degree. -/
theorem two_mul_deg_div_two (d : ℕ) : 2 * (deg d / 2) = deg d :=
  Nat.two_mul_div_two_of_even (even_deg d)

/-- On `E'`, `R⁺` means `j < deg d / 2`. -/
theorem jIdx_lt_of_not_isRm {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : ¬ IsRm x) :
    jIdx x < deg (depth x) / 2 := by
  have := (coord_depth_succ_eq hx hne).2.2
  unfold IsRm at h
  have := two_mul_deg_div_two (depth x)
  omega

/-- The new index under the base map on `R⁺`. -/
def jNext (q j : ℕ) : ℕ := if 2 * j ≤ q then 2 * j else 2 * q - 2 * j

/-- The coordinate above the depth on `R⁺`, after the base map. -/
theorem gmap_coord_depth_succ_of_not_isRm {x : Base} (hx : x ∈ E) (hne : x ≠ e)
    (h : ¬ IsRm x) :
    ((gmap x).val (depth x + 1) : ℝ) = 2 * jNext (deg (depth x) / 2) (jIdx x) / deg (depth x) := by
  obtain ⟨h1, h2, h3⟩ := coord_depth_succ_eq hx hne
  set d := depth x
  set j := jIdx x
  set q := deg d / 2
  have hq : 2 * q = deg d := two_mul_deg_div_two d
  have hjq : j < q := jIdx_lt_of_not_isRm hx hne h
  have hD : (0 : ℝ) < deg d := by exact_mod_cast deg_pos _
  rw [gmap_apply, coe_gfold, h1, Nat.cast_ofNat, jNext]
  have hqR : (deg d : ℝ) = 2 * q := by rw [← hq]; push_cast; ring
  split_ifs with hj
  · rw [show (2 : ℝ) * (2 * j / deg d) = 2 * ((2 * j : ℕ) : ℝ) / deg d by push_cast; ring]
    exact fold_two_mul_div (deg_pos d) (by omega)
  · rw [fold_of_one_le]
    · rw [Nat.cast_sub (by omega)]
      push_cast
      rw [hqR]
      have : (0 : ℝ) < q := by rw [hqR] at hD; linarith
      field_simp
    · rw [hqR]
      have hq0 : (0 : ℝ) < q := by rw [hqR] at hD; linarith
      rw [show (2 : ℝ) * (2 * j / (2 * q)) = 2 * j / q by field_simp, le_div_iff₀ hq0]
      have : q ≤ 2 * j := by omega
      have : (q : ℝ) ≤ 2 * j := by exact_mod_cast this
      linarith
    · rw [hqR]
      have hq0 : (0 : ℝ) < q := by rw [hqR] at hD; linarith
      rw [show (2 : ℝ) * (2 * j / (2 * q)) = 2 * j / q by field_simp, div_le_iff₀ hq0]
      have : 2 * j ≤ 2 * q := by omega
      exact_mod_cast this

/-- The new index on `R⁺` stays in `[1, q)` (the odd part `q` is odd). -/
theorem jNext_bounds {q j : ℕ} (hq : Odd q) (h1 : 1 ≤ j) (h2 : j < q) :
    1 ≤ jNext q j ∧ jNext q j < q := by
  obtain ⟨r, rfl⟩ := hq
  unfold jNext
  split_ifs <;> omega

/-- On `R⁺` the base map keeps the depth. -/
theorem depth_gmap_of_not_isRm {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : ¬ IsRm x) :
    depth (gmap x) = depth x := by
  obtain ⟨-, h2, -⟩ := coord_depth_succ_eq hx hne
  have hjq : jIdx x < deg (depth x) / 2 := by
    have := (coord_depth_succ_eq hx hne).2.2
    unfold IsRm at h
    have := two_mul_deg_div_two (depth x)
    omega
  have hb := jNext_bounds (odd_deg_div_two (depth x)) h2 hjq
  apply depth_eq_of
  · rw [gmap_coord_depth_succ_of_not_isRm hx hne h]
    have : (0 : ℝ) < jNext (deg (depth x) / 2) (jIdx x) := by exact_mod_cast hb.1
    have hD : (0 : ℝ) < deg (depth x) := by exact_mod_cast deg_pos _
    positivity
  · intro n hn
    exact gmap_coord_eq_zero (coord_eq_zero_of_le_depth hx hne (by omega))

/-- On `R⁺` the base map sends the index `j` to `jNext q j`. -/
theorem jIdx_gmap_of_not_isRm {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : ¬ IsRm x) :
    jIdx (gmap x) = jNext (deg (depth x) / 2) (jIdx x) := by
  apply jIdx_eq_of
  rw [depth_gmap_of_not_isRm hx hne h]
  exact gmap_coord_depth_succ_of_not_isRm hx hne h

/-- `R⁺` is forward invariant under the base map. -/
theorem not_isRm_gmap {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : ¬ IsRm x) :
    ¬ IsRm (gmap x) := by
  have hb := jNext_bounds (odd_deg_div_two (depth x)) (coord_depth_succ_eq hx hne).2.1
    (jIdx_lt_of_not_isRm hx hne h)
  unfold IsRm
  rw [jIdx_gmap_of_not_isRm hx hne h, depth_gmap_of_not_isRm hx hne h]
  omega

/-! ### Renormalisation -/

/-- The total degree divides the relative degree at any shift. -/
theorem N_dvd_Nrel (d i : ℕ) : N i ∣ Nrel d i := by
  rw [N_eq_Nrel, Nrel, Nrel]
  exact Finset.prod_dvd_prod_of_dvd _ _ fun k _ ↦ deg_dvd_deg (by omega)

/-- Peeling off the top bond of a relative degree. -/
theorem Nrel_succ (d i : ℕ) : Nrel d (i + 1) = Nrel d i * deg (d + i) :=
  Finset.prod_range_succ _ _

/-- Peeling off the bottom bond of a relative degree. -/
theorem Nrel_succ' (d i : ℕ) : Nrel d (i + 1) = deg d * Nrel (d + 1) i := by
  rw [Nrel, Finset.prod_range_succ', Nrel, mul_comm]
  simp only [add_zero]
  congr 1
  exact Finset.prod_congr rfl fun k _ ↦ by rw [add_assoc, add_comm k 1]

/-- The degree identity behind the compatibility of the renormalisation. -/
theorem deg_mul_Nrel_div (d i : ℕ) :
    deg i * (Nrel d (i + 1) / N (i + 1)) = Nrel d i / N i * deg (d + i) := by
  obtain ⟨a, ha⟩ := N_dvd_Nrel d i
  obtain ⟨b, hb⟩ := deg_dvd_deg (Nat.le_add_left i d)
  have hNi := N_pos i
  have hdi := deg_pos i
  have e1 : Nrel d i / N i = a := by rw [ha, Nat.mul_div_cancel_left _ hNi]
  have e2 : Nrel d (i + 1) / N (i + 1) = a * b := by
    rw [Nrel_succ, ha, hb, N, show N i * a * (deg i * b) = N i * deg i * (a * b) by ring,
      Nat.mul_div_cancel_left _ (Nat.mul_pos hNi hdi)]
  rw [e1, e2, hb]
  ring

/-- The renormalisation by `d` levels: `(theta d x)_i = gfold (Nrel d i / N i) (x_(d+i))`. -/
def theta (d : ℕ) : C(Base, Base) where
  toFun x := ⟨fun i ↦ gfold (Nrel d i / N i) (x.val (d + i)), fun i ↦ by
    change gfold (deg i) (gfold (Nrel d (i + 1) / N (i + 1)) (x.val (d + (i + 1)))) =
      gfold (Nrel d i / N i) (x.val (d + i))
    rw [gfold_comp, deg_mul_Nrel_div, ← gfold_comp, ← add_assoc]
    congr 1
    exact x.property (d + i)⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun i ↦
      (gfold _).continuous.comp ((continuous_apply _).comp continuous_subtypeVal)

/-- The coordinates of the renormalisation. -/
theorem theta_apply (d : ℕ) (x : Base) (i : ℕ) :
    (theta d x).val i = gfold (Nrel d i / N i) (x.val (d + i)) := rfl

/-- The renormalisation commutes with the base map. -/
theorem theta_gmap (d : ℕ) (x : Base) : theta d (gmap x) = gmap (theta d x) := by
  apply Subtype.ext
  funext i
  change gfold _ (gfold 2 _) = gfold 2 (gfold _ _)
  exact gfold_comm _ _ _

/-- The renormalisation commutes with the iterates of the base map. -/
theorem theta_iterate_gmap (d t : ℕ) (x : Base) :
    theta d (gmap^[t] x) = gmap^[t] (theta d x) := by
  induction t generalizing x with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply, ih, theta_gmap, ← Function.iterate_succ_apply,
      Function.iterate_succ_apply']

/-- Coordinate `0` of the renormalisation by `d` is coordinate `d`. -/
theorem theta_apply_zero (d : ℕ) (x : Base) : ((theta d x).val 0 : ℝ) = x.val d := by
  rw [theta_apply, coe_gfold]
  simp only [Nrel, Finset.range_zero, Finset.prod_empty, N, Nat.div_one, Nat.cast_one, one_mul,
    add_zero]
  exact fold_of_mem (x.val d).property

/-- A thread of `E'`, renormalised by its depth, lies in `E`. -/
theorem theta_depth_mem_E {x : Base} (hx : x ∈ E) (hne : x ≠ e) : theta (depth x) x ∈ E := by
  change ((theta (depth x) x).val 0 : ℝ) = 0
  rw [theta_apply_zero]
  exact coord_eq_zero_of_le_depth hx hne le_rfl

/-! ### The witness prime -/

open Classical in
/-- The least natural number with a property (`0` if there is none). -/
def leastWith (P : ℕ → Prop) : ℕ := if h : ∃ n, P n then Nat.find h else 0

/-- If some number has the property, `leastWith` has it. -/
theorem leastWith_spec {P : ℕ → Prop} (h : ∃ n, P n) : P (leastWith P) := by
  classical
  simp only [leastWith, h, ↓reduceDIte]
  exact Nat.find_spec h

/-- The witness prime: the least prime factor of `q` not dividing `j`. -/
def wit (q j : ℕ) : ℕ := leastWith fun p ↦ p.Prime ∧ p ∣ q ∧ ¬ p ∣ j

/-- For squarefree `q` and `1 ≤ j < q`, the witness prime is a prime factor of `q` not dividing
`j`. -/
theorem wit_spec {q j : ℕ} (hq : Squarefree q) (h1 : 1 ≤ j) (h2 : j < q) :
    (wit q j).Prime ∧ wit q j ∣ q ∧ ¬ wit q j ∣ j := by
  unfold wit
  apply leastWith_spec (P := fun p ↦ p.Prime ∧ p ∣ q ∧ ¬ p ∣ j)
  by_contra hne
  push Not at hne
  have hqj : q ∣ j ^ q := dvd_pow_self_of_prime_dvd (by omega) (by omega) fun p hp hpq ↦
    hne p hp hpq
  have := (hq.dvd_pow_iff_dvd (by omega)).mp hqj
  have := Nat.le_of_dvd (by omega) this
  omega

/-- The witness prime only depends on which prime factors of `q` divide `j`. -/
theorem wit_congr {q j j' : ℕ} (h : ∀ p, p.Prime → p ∣ q → (p ∣ j' ↔ p ∣ j)) :
    wit q j' = wit q j := by
  unfold wit
  congr 1
  funext p
  apply propext
  constructor
  · rintro ⟨hp, hpq, hpj⟩
    exact ⟨hp, hpq, fun h' ↦ hpj ((h p hp hpq).mpr h')⟩
  · rintro ⟨hp, hpq, hpj⟩
    exact ⟨hp, hpq, fun h' ↦ hpj ((h p hp hpq).mp h')⟩

/-- An odd prime factor of `q` divides `jNext q j` iff it divides `j`. -/
theorem dvd_jNext_iff {q j p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) (hpq : p ∣ q) (hj : j < q) :
    p ∣ jNext q j ↔ p ∣ j := by
  have hc : Nat.Coprime p 2 := (Nat.coprime_primes hp Nat.prime_two).mpr hp2
  have h2j : p ∣ 2 * j ↔ p ∣ j := ⟨fun h ↦ hc.dvd_of_dvd_mul_left h, fun h ↦ h.mul_left 2⟩
  unfold jNext
  split_ifs
  · exact h2j
  · rw [← h2j]
    have h2q : p ∣ 2 * q := hpq.mul_left 2
    constructor
    · intro h
      have := Nat.dvd_sub h2q h
      rwa [Nat.sub_sub_self (by omega)] at this
    · intro h
      exact Nat.dvd_sub h2q h

/-- The odd part of a bonding degree is squarefree. -/
theorem squarefree_deg_div_two (d : ℕ) : Squarefree (deg d / 2) :=
  (squarefree_deg d).squarefree_of_dvd (Nat.div_dvd_of_dvd (even_iff_two_dvd.mp (even_deg d)))

/-- A prime factor of the odd part of a bonding degree is odd. -/
theorem ne_two_of_dvd_deg_div_two {p d : ℕ} (h : p ∣ deg d / 2) : p ≠ 2 := by
  rintro rfl
  exact (Nat.not_even_iff_odd.mpr (odd_deg_div_two d)) (even_iff_two_dvd.mpr h)

/-- On `R⁺` the witness prime is invariant under the base map. -/
theorem wit_gmap_of_not_isRm {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : ¬ IsRm x) :
    wit (deg (depth (gmap x)) / 2) (jIdx (gmap x)) = wit (deg (depth x) / 2) (jIdx x) := by
  rw [depth_gmap_of_not_isRm hx hne h, jIdx_gmap_of_not_isRm hx hne h]
  exact wit_congr fun p hp hpq ↦ dvd_jNext_iff hp (ne_two_of_dvd_deg_div_two hpq) hpq
    (jIdx_lt_of_not_isRm hx hne h)

/-- On `R⁺` the witness prime is a prime factor of `deg d / 2` not dividing the index. -/
theorem wit_spec_of_not_isRm {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : ¬ IsRm x) :
    (wit (deg (depth x) / 2) (jIdx x)).Prime ∧ wit (deg (depth x) / 2) (jIdx x) ∣ deg (depth x) / 2
      ∧ ¬ wit (deg (depth x) / 2) (jIdx x) ∣ jIdx x :=
  wit_spec (squarefree_deg_div_two _) (coord_depth_succ_eq hx hne).2.1
    (jIdx_lt_of_not_isRm hx hne h)

/-! ### The mod-`p` property of the renormalised thread -/

/-- **The mod-`p` fact.** Let `x ∈ E'` have depth `d` and index `j`, let `p` be a prime dividing
`deg d` and `N i` (for some level `i ≥ 1`), and suppose `p ∤ j`. Then the level-`i` index of the
renormalised thread `theta d x` is prime to `p`. (Its level-`i` index is congruent to
`± (j + u deg d)` modulo `N i`.) -/
theorem not_dvd_Jlev_theta {x : Base} (hx : x ∈ E) (hne : x ≠ e) {i p : ℕ} (hi : 1 ≤ i)
    (hpd : p ∣ deg (depth x)) (hpN : p ∣ N i) (hpj : ¬ p ∣ jIdx x) :
    ¬ p ∣ Jlev i (theta (depth x) x) := by
  set d := depth x
  set j := jIdx x
  obtain ⟨i, rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
  set y : ℝ := ((x.val (d + (i + 1)) : unitInterval) : ℝ)
  have hD : (0 : ℝ) < deg d := by exact_mod_cast deg_pos _
  have hNi : (0 : ℝ) < N (i + 1) := by exact_mod_cast N_pos _
  -- `x_d = 0` gives `Nrel d (i+1) * y = 2 K`.
  have hK : fold ((Nrel d (i + 1) : ℝ) * y) = 0 := by
    have h1 := congrArg Subtype.val (coord_eq_gfold_Nrel x d (i + 1))
    rw [coe_gfold, coord_eq_zero_of_le_depth hx hne le_rfl] at h1
    exact h1.symm
  obtain ⟨K, hK⟩ := fold_eq_zero_iff.mp hK
  -- `x_(d+1) = 2 j / deg d` gives `K ≡ ± j (mod deg d)`.
  have hj : fold ((Nrel (d + 1) i : ℝ) * y) = 2 * j / deg d := by
    have h1 := congrArg Subtype.val (coord_eq_gfold_Nrel x (d + 1) i)
    rw [coe_gfold, (coord_depth_succ_eq hx hne).1, show d + 1 + i = d + (i + 1) by ring] at h1
    exact h1.symm
  have hNrel : (Nrel d (i + 1) : ℝ) = deg d * Nrel (d + 1) i := by
    rw [Nrel_succ']; push_cast; ring
  have hy : (Nrel (d + 1) i : ℝ) * y = 2 * K / deg d := by
    rw [eq_div_iff hD.ne', ← hK, hNrel]; ring
  rw [hy] at hj
  have hjI : (2 * j / deg d : ℝ) ∈ unitInterval :=
    ⟨by positivity, by
      rw [div_le_one hD]; exact_mod_cast (coord_depth_succ_eq hx hne).2.2⟩
  obtain ⟨m, hm⟩ := (fold_eq_iff hjI).mp hj
  -- the level-`(i+1)` coordinate of `theta d x` is `fold (2 K / N (i+1))`.
  have hth : ((theta d x).val (i + 1) : ℝ) = fold (2 * K / N (i + 1)) := by
    rw [theta_apply, coe_gfold]
    congr 1
    obtain ⟨a, ha⟩ := N_dvd_Nrel d (i + 1)
    rw [ha, Nat.mul_div_cancel_left _ (N_pos _)]
    rw [eq_div_iff hNi.ne', ← hK]
    rw [ha]
    push_cast
    ring
  obtain ⟨hJ1, hJ2⟩ := coord_eq_Jlev (theta_depth_mem_E hx hne) (i + 1)
  set J := Jlev (i + 1) (theta d x)
  have hJI : (2 * J / N (i + 1) : ℝ) ∈ unitInterval :=
    ⟨by positivity, by rw [div_le_one hNi]; exact_mod_cast hJ2⟩
  rw [hth] at hJ1
  obtain ⟨m', hm'⟩ := (fold_eq_iff hJI).mp hJ1
  -- integer relations
  have hp : (p : ℤ) ∣ (deg d : ℤ) := by exact_mod_cast hpd
  have hpN' : (p : ℤ) ∣ (N (i + 1) : ℤ) := by exact_mod_cast hpN
  intro hpJ
  have hpJ' : (p : ℤ) ∣ (J : ℤ) := by exact_mod_cast hpJ
  apply hpj
  have hK1 : (p : ℤ) ∣ K := by
    rcases hm' with h | h
    · have : (K : ℤ) = m' * N (i + 1) + J := by
        have : (K : ℝ) = m' * N (i + 1) + J := by
          field_simp at h; linarith
        exact_mod_cast this
      rw [this]
      exact dvd_add (dvd_mul_of_dvd_right hpN' _) hpJ'
    · have : (K : ℤ) = m' * N (i + 1) - J := by
        have : (K : ℝ) = m' * N (i + 1) - J := by
          field_simp at h; linarith
        exact_mod_cast this
      rw [this]
      exact dvd_sub (dvd_mul_of_dvd_right hpN' _) hpJ'
  have : (p : ℤ) ∣ (j : ℤ) := by
    rcases hm with h | h
    · have : (j : ℤ) = K - m * deg d := by
        have : (j : ℝ) = K - m * deg d := by
          field_simp at h; linarith
        exact_mod_cast this
      rw [this]
      exact dvd_sub hK1 (dvd_mul_of_dvd_right hp _)
    · have : (j : ℤ) = m * deg d - K := by
        have : (j : ℝ) = m * deg d - K := by
          field_simp at h; linarith
        exact_mod_cast this
      rw [this]
      exact dvd_sub (dvd_mul_of_dvd_right hp _) hK1
  exact_mod_cast this

/-- A prime `p` divides `N p`. -/
theorem prime_dvd_N_self {p : ℕ} (hp : p.Prime) : p ∣ N p := by
  obtain ⟨i, hi⟩ : ∃ i, p = i + 1 := ⟨p - 1, by have := hp.two_le; omega⟩
  rw [hi, N]
  exact Dvd.dvd.mul_left (prime_dvd_deg (hi ▸ hp) (by omega)) _

/-- On `R⁺`, the level-`p` index of the renormalised thread is prime to the witness prime `p`;
in particular the level-`p` coordinate is at least `2 / N p`. -/
theorem coord_theta_wit_ge {x : Base} (hx : x ∈ E) (hne : x ≠ e) (h : ¬ IsRm x) :
    2 / (N (wit (deg (depth x) / 2) (jIdx x)) : ℝ) ≤
      (theta (depth x) x).val (wit (deg (depth x) / 2) (jIdx x)) := by
  obtain ⟨hp, hpq, hpj⟩ := wit_spec_of_not_isRm hx hne h
  set p := wit (deg (depth x) / 2) (jIdx x)
  have hpd : p ∣ deg (depth x) := hpq.trans (Nat.div_dvd_of_dvd (even_iff_two_dvd.mp (even_deg _)))
  have hJ := not_dvd_Jlev_theta hx hne (i := p) hp.one_lt.le hpd (prime_dvd_N_self hp) hpj
  have hJ0 : 1 ≤ Jlev p (theta (depth x) x) := by
    rcases Nat.eq_zero_or_pos (Jlev p (theta (depth x) x)) with h0 | h0
    · rw [h0] at hJ; exact absurd (dvd_zero p) hJ
    · exact h0
  rw [(coord_eq_Jlev (theta_depth_mem_E hx hne) p).1]
  have hN : (0 : ℝ) < N p := by exact_mod_cast N_pos _
  have : (1 : ℝ) ≤ Jlev p (theta (depth x) x) := by exact_mod_cast hJ0
  gcongr
  linarith

end TopologyByExample.TreeLike.PeriodicPointFree

end
end
end _Consolidated_003

-- Source: TreeLike/PeriodicPointFree/TreeMaps1.lean
section _Consolidated_004

/-!
# Points on the legs of a chain of stars

For a chain of stars `D : StarChainData C` (with finitely many cells), the point
`D.tmLegPt m c s` of the realization of `D.graph` runs along the leg `c` of lap `m`: from its base
vertex to its middle vertex for `s ∈ [0, 1/2]`, and from the middle vertex to the centre of the
star for `s ∈ [1/2, 1]`. We show that these points lie in the realization, depend continuously on
`s`, cover the realization, and we describe exactly when two of them coincide: the parameter `s`
is read off linearly from the point (`tmReadS_tmLegPt`), and then the point is determined by its
base vertex (for `s = 0`), its middle vertex (for `0 < s < 1`) or its centre (for `s = 1`).

These are the leg parametrisations of the tree maps, which follow P. Minc, *A weakly chainable
tree-like continuum without the fixed point property*, Trans. Amer. Math. Soc. 351 (1999), §4, in a
simplified form; the simplification is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.TreeLike.PeriodicPointFree

namespace StarChainData

variable {C : Type*} (D : StarChainData C)

/-! ### Identifications implied by equal middle vertices -/

variable {D} in
/-- Equal middle vertices have equal base vertices. -/
theorem tm_legBase_eq_of_legMid_eq {m m' : Fin (2 * D.Nh)} {c c' : C}
    (h : D.legMid m c = D.legMid m' c') : D.legBase m c = D.legBase m' c' := by
  obtain ⟨rfl, h | ⟨t, ht, hm⟩⟩ := legMid_eq_legMid_iff.mp h
  · rw [h]
  · exact legBase_eq_legBase_iff.mpr <| Or.inr
      ⟨rfl, t, (D.merged_bounds t ht).1.trans' (by norm_num), hm, Or.inl ht⟩

variable {D} in
/-- Equal middle vertices have equal centres. -/
theorem tm_center_eq_of_legMid_eq {m m' : Fin (2 * D.Nh)} {c c' : C}
    (h : D.legMid m c = D.legMid m' c') : D.center m = D.center m' := by
  obtain ⟨-, h | ⟨t, ht, hm⟩⟩ := legMid_eq_legMid_iff.mp h
  · rw [h]
  · have := D.merged_bounds t ht
    refine center_eq_center_iff.mpr (Or.inr ⟨t, ht, ?_⟩)
    rcases hm with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact Or.inl ⟨by omega, by omega⟩
    · exact Or.inr ⟨by omega, by omega⟩

/-! ### Leg points -/

variable [DecidableEq C]

/-- The point at parameter `s` of the leg `c` of lap `m`: base to middle vertex on `[0, 1/2]`,
middle vertex to centre on `[1/2, 1]`. -/
def tmLegPt (m : Fin (2 * D.Nh)) (c : C) (s : ℝ) : D.Vert → ℝ :=
  if s ≤ 1 / 2 then segPoint (D.legBase m c) (D.legMid m c) (2 * s)
  else segPoint (D.legMid m c) (D.center m) (2 * s - 1)

variable {D}

/-- Leg points on the first half. -/
theorem tmLegPt_of_le {m : Fin (2 * D.Nh)} {c : C} {s : ℝ} (hs : s ≤ 1 / 2) :
    D.tmLegPt m c s = segPoint (D.legBase m c) (D.legMid m c) (2 * s) := ite_eq_left hs

/-- Leg points on the second half. -/
theorem tmLegPt_of_gt {m : Fin (2 * D.Nh)} {c : C} {s : ℝ} (hs : 1 / 2 < s) :
    D.tmLegPt m c s = segPoint (D.legMid m c) (D.center m) (2 * s - 1) :=
  ite_eq_right (not_le.mpr hs)

/-- At `s = 0` the leg point is the base vertex. -/
theorem tmLegPt_zero (m : Fin (2 * D.Nh)) (c : C) :
    D.tmLegPt m c 0 = Pi.single (D.legBase m c) 1 := by
  rw [tmLegPt_of_le (by norm_num), mul_zero, segPoint_zero]

/-- At `s = 1/2` the leg point is the middle vertex. -/
theorem tmLegPt_half (m : Fin (2 * D.Nh)) (c : C) :
    D.tmLegPt m c (1 / 2) = Pi.single (D.legMid m c) 1 := by
  rw [tmLegPt_of_le le_rfl, show (2 : ℝ) * (1 / 2) = 1 by norm_num, segPoint_one]

/-- At `s = 1` the leg point is the centre. -/
theorem tmLegPt_one (m : Fin (2 * D.Nh)) (c : C) :
    D.tmLegPt m c 1 = Pi.single (D.center m) 1 := by
  rw [tmLegPt_of_gt (by norm_num), show (2 : ℝ) * 1 - 1 = 1 by norm_num, segPoint_one]

variable [Fintype C]

/-- Leg points lie in the realization. -/
theorem tmLegPt_mem (m : Fin (2 * D.Nh)) (c : C) {s : ℝ} (hs : s ∈ unitInterval) :
    D.tmLegPt m c s ∈ realization D.graph := by
  by_cases h : s ≤ 1 / 2
  · rw [tmLegPt_of_le h]
    exact segPoint_mem_realization (adj_base_mid m c) (by linarith [hs.1]) (by linarith)
  · rw [tmLegPt_of_gt (not_le.mp h)]
    exact segPoint_mem_realization (adj_mid_center m c) (by linarith) (by linarith [hs.2])

/-- Segment points depend continuously on the parameter. -/
theorem tm_continuous_segPoint {V : Type*} [DecidableEq V] (a b : V) :
    Continuous (segPoint a b : ℝ → V → ℝ) := by
  unfold segPoint
  fun_prop

omit [Fintype C] in
/-- Leg points depend continuously on the parameter. -/
theorem tm_continuous_tmLegPt (m : Fin (2 * D.Nh)) (c : C) : Continuous (D.tmLegPt m c) := by
  unfold tmLegPt
  refine Continuous.if_le ((tm_continuous_segPoint _ _).comp (continuous_const.mul continuous_id))
    ((tm_continuous_segPoint _ _).comp ((continuous_const.mul continuous_id).sub continuous_const))
    continuous_id continuous_const fun s hs ↦ ?_
  simp only [hs]
  rw [show (2 : ℝ) * (1 / 2) = 1 by norm_num, sub_self, segPoint_one, segPoint_zero]

/-! ### Reading off the parameter -/

variable (D) in
/-- The weight of a vertex: `1` for centres, `1/2` for middle vertices, `0` for base vertices. -/
def tmWeight : D.Vert → ℝ := Sum.elim (fun _ ↦ 1) (Sum.elim (fun _ ↦ 1 / 2) (fun _ ↦ 0))

variable (D) in
/-- The weighted sum of the coordinates of a point; on a leg point it is the parameter. -/
def tmReadS (x : D.Vert → ℝ) : ℝ := ∑ v, D.tmWeight v * x v

omit [DecidableEq C] [Fintype C] in
/-- The weight of a centre. -/
theorem tmWeight_center (m : Fin (2 * D.Nh)) : D.tmWeight (D.center m) = 1 := rfl

omit [DecidableEq C] [Fintype C] in
/-- The weight of a middle vertex. -/
theorem tmWeight_legMid (m : Fin (2 * D.Nh)) (c : C) : D.tmWeight (D.legMid m c) = 1 / 2 := rfl

omit [DecidableEq C] [Fintype C] in
/-- The weight of a base vertex. -/
theorem tmWeight_legBase (m : Fin (2 * D.Nh)) (c : C) : D.tmWeight (D.legBase m c) = 0 := rfl

/-- The weighted sum of a segment point. -/
theorem tmReadS_segPoint (a b : D.Vert) (t : ℝ) :
    D.tmReadS (segPoint a b t) = (1 - t) * D.tmWeight a + t * D.tmWeight b := by
  simp only [tmReadS, segPoint, Pi.add_apply, Pi.smul_apply, smul_eq_mul, mul_add,
    Finset.sum_add_distrib]
  simp only [Pi.single_apply, mul_ite, mul_comm, one_mul, zero_mul, Finset.sum_ite_eq',
      Finset.mem_univ, ↓reduceIte, mul_one, mul_zero]

/-- The weighted sum of a leg point is its parameter. -/
theorem tmReadS_tmLegPt (m : Fin (2 * D.Nh)) (c : C) (s : ℝ) : D.tmReadS (D.tmLegPt m c s) = s := by
  by_cases h : s ≤ 1 / 2
  · rw [tmLegPt_of_le h, tmReadS_segPoint, tmWeight_legBase, tmWeight_legMid]
    ring
  · rw [tmLegPt_of_gt (not_le.mp h), tmReadS_segPoint, tmWeight_legMid, tmWeight_center]
    ring

/-! ### When two leg points coincide -/

omit [Fintype C] in
/-- A positive coordinate of a segment point at its second endpoint. -/
private theorem segPoint_pos_right {a b : D.Vert} (hab : a ≠ b) {t : ℝ} (ht : 0 < t) :
    0 < segPoint a b t b := by
  rwa [segPoint_apply_right hab]

omit [Fintype C] in
/-- A positive coordinate of a segment point at its first endpoint. -/
private theorem segPoint_pos_left {a b : D.Vert} (hab : a ≠ b) {t : ℝ} (ht : t < 1) :
    0 < segPoint a b t a := by
  rw [segPoint_apply_left hab]
  linarith

omit [Fintype C] in
/-- Two leg points coincide iff their parameters agree and, according to the parameter, their
base vertices (`s = 0`), middle vertices (`0 < s < 1`) or centres (`s = 1`) agree. -/
theorem tmLegPt_eq_iff [Finite C] {m m' : Fin (2 * D.Nh)} {c c' : C} {s s' : ℝ}
    (hs : s ∈ unitInterval) :
    D.tmLegPt m c s = D.tmLegPt m' c' s' ↔ s = s' ∧ (s = 0 → D.legBase m c = D.legBase m' c') ∧
      (0 < s → s < 1 → D.legMid m c = D.legMid m' c') ∧ (s = 1 → D.center m = D.center m') := by
  have hBM : ∀ m c, D.legBase m c ≠ D.legMid m c := fun m c h ↦ legMid_ne_legBase _ _ _ _ h.symm
  have hMC : ∀ m c, D.legMid m c ≠ D.center m := fun m c h ↦ center_ne_legMid _ _ _ h.symm
  have one_ne : (1 : ℝ) ≠ 0 := one_ne_zero
  constructor
  · intro h
    have hss : s = s' := by
      have := Fintype.ofFinite C
      have := congrArg D.tmReadS h
      rwa [tmReadS_tmLegPt, tmReadS_tmLegPt] at this
    subst hss
    refine ⟨rfl, fun h0 ↦ ?_, fun h0 h1 ↦ ?_, fun h1 ↦ ?_⟩
    · subst h0
      rw [tmLegPt_zero, tmLegPt_zero] at h
      exact (Pi.single_left_inj one_ne).mp h
    · rcases lt_trichotomy s (1 / 2) with hlt | heq | hgt
      · rw [tmLegPt_of_le hlt.le, tmLegPt_of_le hlt.le] at h
        have hpos := segPoint_pos_right (hBM m c) (t := 2 * s) (by linarith)
        rw [h] at hpos
        rcases eq_or_eq_of_segPoint_pos hpos with h' | h'
        · exact absurd h' (legMid_ne_legBase _ _ _ _)
        · exact h'
      · subst heq
        rw [tmLegPt_half, tmLegPt_half] at h
        exact (Pi.single_left_inj one_ne).mp h
      · rw [tmLegPt_of_gt hgt, tmLegPt_of_gt hgt] at h
        have hpos := segPoint_pos_left (hMC m c) (t := 2 * s - 1) (by linarith)
        rw [h] at hpos
        rcases eq_or_eq_of_segPoint_pos hpos with h' | h'
        · exact h'
        · exact absurd h'.symm (center_ne_legMid _ _ _)
    · subst h1
      rw [tmLegPt_one, tmLegPt_one] at h
      exact (Pi.single_left_inj one_ne).mp h
  · rintro ⟨rfl, hB, hM, hC⟩
    rcases hs.1.eq_or_lt with h0 | h0
    · subst h0
      rw [tmLegPt_zero, tmLegPt_zero, hB rfl]
    rcases hs.2.lt_or_eq with h1 | h1
    · have hm := hM h0 h1
      by_cases hle : s ≤ 1 / 2
      · rw [tmLegPt_of_le hle, tmLegPt_of_le hle, hm, tm_legBase_eq_of_legMid_eq hm]
      · rw [tmLegPt_of_gt (not_le.mp hle), tmLegPt_of_gt (not_le.mp hle), hm,
          tm_center_eq_of_legMid_eq hm]
    · subst h1
      rw [tmLegPt_one, tmLegPt_one, hC rfl]

/-! ### Every point is a leg point -/

/-- Every point of the realization of `D.graph` is a leg point. -/
theorem exists_tmLegPt [Nonempty C] {x : D.Vert → ℝ} (hx : x ∈ realization D.graph) :
    ∃ m c, ∃ s ∈ unitInterval, x = D.tmLegPt m c s := by
  rcases eq_single_or_segPoint hx with ⟨v, rfl⟩ | ⟨u, v, huv, h0, h1, hx'⟩
  · rcases vert_cases v with ⟨m, rfl⟩ | ⟨m, c, rfl⟩ | ⟨m, c, rfl⟩
    · exact ⟨m, Classical.arbitrary C, 1, ⟨zero_le_one, le_rfl⟩, (tmLegPt_one _ _).symm⟩
    · exact ⟨m, c, 1 / 2, ⟨by norm_num, by norm_num⟩, (tmLegPt_half _ _).symm⟩
    · exact ⟨m, c, 0, ⟨le_rfl, zero_le_one⟩, (tmLegPt_zero _ _).symm⟩
  · rw [hx']
    set t := x v
    clear_value t
    obtain ⟨m, c, hcases⟩ := adj_iff.mp huv
    refine ⟨m, c, ?_⟩
    rcases hcases with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · refine ⟨t / 2, ⟨by linarith, by linarith⟩, ?_⟩
      rw [tmLegPt_of_le (by linarith), show 2 * (t / 2) = t by ring]
    · refine ⟨(1 - t) / 2, ⟨by linarith, by linarith⟩, ?_⟩
      rw [tmLegPt_of_le (by linarith), show 2 * ((1 - t) / 2) = 1 - t by ring, segPoint_comm]
    · rcases h0.eq_or_lt with ht | ht
      · subst ht
        refine ⟨1 / 2, ⟨by norm_num, by norm_num⟩, ?_⟩
        rw [tmLegPt_half, segPoint_zero]
      · refine ⟨(1 + t) / 2, ⟨by linarith, by linarith⟩, ?_⟩
        rw [tmLegPt_of_gt (by linarith), show 2 * ((1 + t) / 2) - 1 = t by ring]
    · rcases h1.lt_or_eq with ht | ht
      · refine ⟨1 - t / 2, ⟨by linarith, by linarith⟩, ?_⟩
        rw [tmLegPt_of_gt (by linarith), show 2 * (1 - t / 2) - 1 = 1 - t by ring, segPoint_comm]
      · subst ht
        refine ⟨1 / 2, ⟨by norm_num, by norm_num⟩, ?_⟩
        rw [tmLegPt_half, segPoint_one]

end StarChainData

end TopologyByExample.TreeLike.PeriodicPointFree

end
end
end _Consolidated_004

-- Source: TreeLike/TreeCoverGluing.lean
section _Consolidated_005

/-!
# One-point gluing of spaces with tree covers

`hasTreeCovers_union`: in a `T1` space, if two closed sets `A` and `B` meet in exactly one point
`p` and each has tree covers, then so does `A ∪ B`. This is an elementary fact, not
claimed as new.

Given a finite open cover of `A ∪ B`, fix a member containing `p` and remove `p` from all the
other members (possible because points are closed). Refine the traces of this cover on `A` and on
`B` by tree covers, and use the merge lemma so that `p` lies in exactly one member of each
(`exists_treeCover_trace_unique_mem`); those members lie in the chosen member of the cover. A
member of one side not containing `p` meets no member of the other side, so the family of all
members has as nerve the two trees joined by an edge between the two members containing `p`;
merging those two members gives a tree cover of `A ∪ B`. Openness in `A ∪ B` is checked through
the closedness of `A` and `B` (`isOpen_image_inclusion`, `isOpen_union_image_inclusion`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.TreeLike

variable {K : Type*} [TopologicalSpace K]

/-- One side of the gluing: a finite open cover of `S ⊇ A` in which only the member `i₀` contains
`p ∈ A` has its trace on `A` refined by a tree cover in which `p` lies in exactly one member,
and that member lies in the trace of `W i₀`. -/
theorem exists_treeCover_trace_unique_mem {A S : Set K} (hAS : A ⊆ S) (hTA : HasTreeCovers A)
    {n : ℕ} {W : Fin n → Set S} (hWo : ∀ i, IsOpen (W i)) (hWc : ⋃ i, W i = univ) {p : K}
    (hpA : p ∈ A) {i₀ : Fin n} (hWp : ∀ i, (⟨p, hAS hpA⟩ : S) ∈ W i → i = i₀) :
    ∃ (κ : Type) (_ : Fintype κ) (U : κ → Set A) (a : κ), IsTreeCover (nerveGraph U) U ∧
      (∀ j, ∃ i, U j ⊆ inclusion hAS ⁻¹' W i) ∧ U a ⊆ inclusion hAS ⁻¹' W i₀ ∧
      (⟨p, hpA⟩ : A) ∈ U a ∧ ∀ j, (⟨p, hpA⟩ : A) ∈ U j → j = a := by
  obtain ⟨ι, hι, G, U, hT, hR⟩ := hTA n (fun i ↦ inclusion hAS ⁻¹' W i)
    (fun i ↦ (hWo i).preimage (continuous_inclusion hAS))
    (by rw [← preimage_iUnion, hWc, preimage_univ])
  obtain ⟨κ, hκ, G', U', hT', hR', a, ha, hau⟩ := exists_treeCover_unique_mem hT ⟨p, hpA⟩
  have hG' := eq_nerveGraph_of_isTreeCover hT'
  subst hG'
  have hR2 : ∀ j, ∃ i, U' j ⊆ inclusion hAS ⁻¹' W i := by
    intro j
    obtain ⟨i, hi | hi⟩ := hR' j
    · obtain ⟨i', hi'⟩ := hR i
      exact ⟨i', hi.trans hi'⟩
    · refine ⟨i₀, hi.trans (iUnion₂_subset fun i' hi' ↦ ?_)⟩
      obtain ⟨i'', hi''⟩ := hR i'
      have h := hWp i'' (hi'' hi')
      subst h
      exact hi''
  refine ⟨κ, hκ, U', a, hT', hR2, ?_, ha, hau⟩
  obtain ⟨i, hi⟩ := hR2 a
  have h := hWp i (hi ha)
  subst h
  exact hi

/-- A relatively open subset of `A` that avoids the closed set `B` is open in any `S` with
`A ⊆ S ⊆ A ∪ B`. -/
theorem isOpen_image_inclusion {A B S : Set K} (hAS : A ⊆ S) (hS : S ⊆ A ∪ B)
    (hB : IsClosed B) {U : Set A} (hU : IsOpen U) (hUB : ∀ y ∈ U, (y : K) ∉ B) :
    IsOpen (inclusion hAS '' U) := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hU
  convert (hO.inter hB.isOpen_compl).preimage continuous_subtypeVal using 1
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact ⟨hy, hUB y hy⟩
  · rintro ⟨hxO, hxB⟩
    have hxA : (x : K) ∈ A := (hS x.property).resolve_right hxB
    exact ⟨⟨x, hxA⟩, hxO, rfl⟩

/-- If closed sets `A` and `B` meet only in `p`, the union of a relatively open subset of `A`
and a relatively open subset of `B`, both containing `p`, is open in `A ∪ B`. -/
theorem isOpen_union_image_inclusion {A B S : Set K} (hAS : A ⊆ S) (hBS : B ⊆ S)
    (hS : S ⊆ A ∪ B) (hA : IsClosed A) (hB : IsClosed B) {p : K}
    (hAB : ∀ x ∈ A, x ∈ B → x = p) (hpA : p ∈ A) (hpB : p ∈ B) {U : Set A} {V : Set B}
    (hU : IsOpen U) (hV : IsOpen V) (hpU : (⟨p, hpA⟩ : A) ∈ U) (hpV : (⟨p, hpB⟩ : B) ∈ V) :
    IsOpen (inclusion hAS '' U ∪ inclusion hBS '' V) := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨P, hP, rfl⟩ := isOpen_induced_iff.mp hV
  convert ((hO.union hA.isOpen_compl).inter (hP.union hB.isOpen_compl)).preimage
    continuous_subtypeVal using 1
  ext x
  constructor
  · rintro (⟨y, hy, rfl⟩ | ⟨y, hy, rfl⟩)
    · refine ⟨Or.inl hy, ?_⟩
      by_cases hyB : (y : K) ∈ B
      · left
        change (y : K) ∈ P
        rw [hAB y y.property hyB]
        exact hpV
      · exact Or.inr hyB
    · refine ⟨?_, Or.inl hy⟩
      by_cases hyA : (y : K) ∈ A
      · left
        change (y : K) ∈ O
        rw [hAB y hyA y.property]
        exact hpU
      · exact Or.inr hyA
  · rintro ⟨h1, h2⟩
    rcases hS x.property with hxA | hxB
    · exact Or.inl ⟨⟨x, hxA⟩, h1.resolve_right (not_not.mpr hxA), rfl⟩
    · exact Or.inr ⟨⟨x, hxB⟩, h2.resolve_right (not_not.mpr hxB), rfl⟩

/-- One-point gluing: in a `T1` space, the union of two closed sets meeting in exactly one point
has tree covers if each of the two sets has tree covers. -/
theorem hasTreeCovers_union [T1Space K] {A B : Set K} (hA : IsClosed A) (hB : IsClosed B)
    {p : K} (hAB : A ∩ B = {p}) (hTA : HasTreeCovers A) (hTB : HasTreeCovers B) :
    HasTreeCovers ↥(A ∪ B) := by
  classical
  have hpAB : p ∈ A ∩ B := hAB ▸ mem_singleton p
  obtain ⟨hpA, hpB⟩ := hpAB
  have hAB' : ∀ x ∈ A, x ∈ B → x = p := fun x hxA hxB ↦ by
    have hx : x ∈ A ∩ B := ⟨hxA, hxB⟩
    rwa [hAB] at hx
  have hAS : A ⊆ A ∪ B := subset_union_left
  have hBS : B ⊆ A ∪ B := subset_union_right
  intro n W hWo hWc
  let pS : ↥(A ∪ B) := ⟨p, hAS hpA⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hWc ▸ mem_univ pS : pS ∈ ⋃ i, W i)
  let W' : Fin n → Set ↥(A ∪ B) := fun i ↦ if i = i₀ then W i else W i \ {pS}
  have hW'0 : W' i₀ = W i₀ := by simp only [↓reduceIte, W']
  have hW'1 : ∀ i, i ≠ i₀ → W' i = W i \ {pS} := fun i h ↦ by simp only [h, ↓reduceIte, W']
  have hW'o : ∀ i, IsOpen (W' i) := by
    intro i
    by_cases h : i = i₀
    · rw [h, hW'0]
      exact hWo i₀
    · rw [hW'1 i h]
      exact (hWo i).sdiff isClosed_singleton
  have hW'c : ⋃ i, W' i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x = pS
    · subst hx
      exact mem_iUnion.mpr ⟨i₀, by rw [hW'0]; exact hi₀⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hWc ▸ mem_univ x : x ∈ ⋃ i, W i)
      refine mem_iUnion.mpr ⟨i, ?_⟩
      by_cases h : i = i₀
      · rw [h, hW'0]
        exact h ▸ hi
      · rw [hW'1 i h]
        exact ⟨hi, hx⟩
  have hW'p : ∀ i, pS ∈ W' i → i = i₀ := by
    intro i hi
    by_contra h
    rw [hW'1 i h] at hi
    exact hi.2 rfl
  have hW'W : ∀ i, W' i ⊆ W i := by
    intro i
    by_cases h : i = i₀
    · rw [h, hW'0]
    · rw [hW'1 i h]
      exact sdiff_subset
  obtain ⟨κA, _, UA, a, hTA', hRA, hRAa, ha, hau⟩ :=
    exists_treeCover_trace_unique_mem hAS hTA hW'o hW'c hpA hW'p
  obtain ⟨κB, _, UB, b, hTB', hRB, hRBb, hb, hbu⟩ :=
    exists_treeCover_trace_unique_mem hBS hTB hW'o hW'c hpB hW'p
  have hpUA : ∀ j, ∀ y ∈ UA j, (y : K) ∈ B → j = a := by
    intro j y hy hyB
    have : y = ⟨p, hpA⟩ := Subtype.ext (hAB' y y.property hyB)
    rw [this] at hy
    exact hau j hy
  have hpUB : ∀ j, ∀ y ∈ UB j, (y : K) ∈ A → j = b := by
    intro j y hy hyA
    have : y = ⟨p, hpB⟩ := Subtype.ext (hAB' y hyA y.property)
    rw [this] at hy
    exact hbu j hy
  let F : κA ⊕ κB → Set ↥(A ∪ B) :=
    Sum.elim (fun j ↦ inclusion hAS '' UA j) (fun j ↦ inclusion hBS '' UB j)
  have hcross : ∀ i j, (inclusion hAS '' UA i ∩ inclusion hBS '' UB j).Nonempty →
      i = a ∧ j = b := by
    rintro i j ⟨x, ⟨y, hy, rfl⟩, ⟨z, hz, hzy⟩⟩
    have hyz : (z : K) = y := congrArg Subtype.val hzy
    have hyB : (y : K) ∈ B := by
      rw [← hyz]
      exact z.property
    have hzA : (z : K) ∈ A := by
      rw [hyz]
      exact y.property
    exact ⟨hpUA i y hy hyB, hpUB j z hz hzA⟩
  have hpF : (inclusion hAS '' UA a ∩ inclusion hBS '' UB b).Nonempty :=
    ⟨pS, ⟨⟨p, hpA⟩, ha, rfl⟩, ⟨⟨p, hpB⟩, hb, rfl⟩⟩
  have hFT : (nerveGraph F).IsTree := isTree_nerveGraph_sumElim
    (by rw [nerveGraph_image (inclusion_injective hAS)]; exact hTA'.isTree)
    (by rw [nerveGraph_image (inclusion_injective hBS)]; exact hTB'.isTree) hpF hcross
  have hF3 : NoTripleMeets F := noTripleMeets_sumElim
    (noTripleMeets_image (inclusion_injective hAS) hTA'.inter_inter_eq_empty)
    (noTripleMeets_image (inclusion_injective hBS) hTB'.inter_inter_eq_empty) hcross
  have hab : (Sum.inl a : κA ⊕ κB) ≠ .inr b := Sum.inl_ne_inr
  refine ⟨{k // k ≠ Sum.inr b}, inferInstance, nerveGraph (mergeFam F hab), mergeFam F hab,
    isTreeCover_nerveGraph (isTree_nerveGraph_mergeFam hFT hab hpF) (fun k ↦ ?_)
      (mergeFam_nonempty hab ?_) ?_ (noTripleMeets_mergeFam hab hF3), fun k ↦ ?_⟩
  · rw [mergeFam_eq]
    split_ifs with hk
    · exact isOpen_union_image_inclusion hAS hBS subset_rfl hA hB hAB' hpA hpB
        (hTA'.isOpen a) (hTB'.isOpen b) ha hb
    · obtain ⟨i | j, hk'⟩ := k
      · exact isOpen_image_inclusion hAS subset_rfl hB (hTA'.isOpen i)
          fun y hy hyB ↦ hk (congrArg Sum.inl (hpUA i y hy hyB))
      · exact isOpen_image_inclusion hBS (fun x hx ↦ Or.symm hx) hA (hTB'.isOpen j)
          fun y hy hyA ↦ hk' (congrArg Sum.inr (hpUB j y hy hyA))
  · rintro (i | j)
    · exact (hTA'.nonempty i).image _
    · exact (hTB'.nonempty j).image _
  · rw [iUnion_mergeFam]
    refine eq_univ_of_forall fun x ↦ ?_
    rcases x.property with hxA | hxB
    · obtain ⟨j, hj⟩ := mem_iUnion.mp
        (hTA'.iUnion_eq ▸ mem_univ (⟨x, hxA⟩ : A) : (⟨x, hxA⟩ : A) ∈ ⋃ j, UA j)
      exact mem_iUnion.mpr ⟨.inl j, ⟨x, hxA⟩, hj, rfl⟩
    · obtain ⟨j, hj⟩ := mem_iUnion.mp
        (hTB'.iUnion_eq ▸ mem_univ (⟨x, hxB⟩ : B) : (⟨x, hxB⟩ : B) ∈ ⋃ j, UB j)
      exact mem_iUnion.mpr ⟨.inr j, ⟨x, hxB⟩, hj, rfl⟩
  · rw [mergeFam_eq]
    split_ifs with hk
    · exact ⟨i₀, union_subset (image_subset_iff.mpr (hRAa.trans (preimage_mono (hW'W i₀))))
        (image_subset_iff.mpr (hRBb.trans (preimage_mono (hW'W i₀))))⟩
    · obtain ⟨i | j, hk'⟩ := k
      · obtain ⟨r, hr⟩ := hRA i
        exact ⟨r, image_subset_iff.mpr (hr.trans (preimage_mono (hW'W r)))⟩
      · obtain ⟨r, hr⟩ := hRB j
        exact ⟨r, image_subset_iff.mpr (hr.trans (preimage_mono (hW'W r)))⟩

end TopologyByExample.TreeLike

end
end _Consolidated_005

-- Source: TreeLike/PeriodicPointFree/Obs2.lean
section _Consolidated_006

/-!
# Observables on the punctured fibre, part 2: phases, bits and the observable

For an odd prime `p`, the classes of `(ℤ / p)ˣ` modulo `± 1` form a finite group `Q1 p`, in which
the class of `2` has order `cOrd p`; since `2 ^ cOrd p ≡ ± 1 (mod p)`, we have
`p ≤ 2 ^ cOrd p + 1` (`le_two_pow_cOrd_add_one`). Choosing a base point in each coset of the
powers of `2`, the phase `phase p j ∈ [0, cOrd p)` of an index `j` prime to `p` is the exponent of
`2` taking the base point to the class of `j`; doubling `j` up to sign advances the phase by one
modulo `cOrd p` (`phase_next`).

With `α = √2 - 1` (irrational) and `a = ⌊α c⌋`, the bit of a point of `E'` is, on `R⁺`, the jump
of `⌊φ a / c⌋` at its phase `φ` for the witness prime, and on `R⁻` the jump of `⌊d α⌋` at its depth
`d`. The observable `obs : E' → Base × Bool` records the renormalised thread (or `e` on `R⁻`) and
the bit; it is continuous (`continuous_obs`). Along an orbit in `R⁺` the bits form a mechanical
word of slope `a / c` and the renormalised threads form an orbit of the base map
(`obs_iterate_of_not_isRm`); along a stretch in `R⁻` the bits are mechanical of slope `α`.

The construction is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Real Filter Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### The phase of an index modulo an odd prime -/

/-- The units modulo `p`, up to sign. -/
abbrev Q1 (p : ℕ) : Type := (ZMod p)ˣ ⧸ Subgroup.zpowers (-1 : (ZMod p)ˣ)

open Classical in
/-- The unit represented by a natural number (`1` if it is not a unit). -/
def unitOf (p j : ℕ) : (ZMod p)ˣ := if h : IsUnit (j : ZMod p) then h.unit else 1

/-- The value of `unitOf` at a unit. -/
theorem unitOf_val {p j : ℕ} (h : IsUnit (j : ZMod p)) : (unitOf p j : ZMod p) = j := by
  simp only [unitOf, h, ↓reduceDIte, IsUnit.unit_spec]

/-- The class of `j` up to sign. -/
def cls (p j : ℕ) : Q1 p := QuotientGroup.mk (unitOf p j)

/-- The class of `2` up to sign. -/
def two (p : ℕ) : Q1 p := cls p 2

/-- The order of `2` modulo `p` up to sign. -/
def cOrd (p : ℕ) : ℕ := orderOf (two p)

/-- A base point of the coset of the powers of `2` containing the class of `j`. -/
def basePt (p j : ℕ) : Q1 p :=
  (QuotientGroup.mk (cls p j) : Q1 p ⧸ Subgroup.zpowers (two p)).out

/-- The phase of `j`: the exponent `s < cOrd p` with `2 ^ s` taking the base point to the class
of `j`. -/
def phase (p j : ℕ) : ℕ :=
  leastWith fun s ↦ s < cOrd p ∧ two p ^ s = (basePt p j)⁻¹ * cls p j

/-- The units up to sign form a finite group. -/
instance finite_Q1 (p : ℕ) : Finite (Q1 p) := inferInstance

/-- `cOrd p` is positive. -/
theorem cOrd_pos (p : ℕ) : 0 < cOrd p := by
  exact orderOf_pos _

/-- The defining property of the phase. -/
theorem phase_spec (p j : ℕ) :
    phase p j < cOrd p ∧ two p ^ phase p j = (basePt p j)⁻¹ * cls p j := by
  classical
  refine leastWith_spec (P := fun s ↦ s < cOrd p ∧ two p ^ s = (basePt p j)⁻¹ * cls p j) ?_
  obtain ⟨h, hh⟩ := QuotientGroup.mk_out_eq_mul (Subgroup.zpowers (two p)) (cls p j)
  have hmem : (basePt p j)⁻¹ * cls p j ∈ Subgroup.zpowers (two p) := by
    rw [basePt, hh, mul_inv_rev, inv_mul_cancel_right]
    exact inv_mem h.property
  obtain ⟨s, hs, hs'⟩ := Finset.mem_image.mp (mem_zpowers_iff_mem_range_orderOf.mp hmem)
  exact ⟨s, Finset.mem_range.mp hs, hs'⟩

/-- Multiplying the class by `2` advances the phase by one modulo `cOrd p`. -/
theorem phase_next {p j j' : ℕ} (h : cls p j' = two p * cls p j) :
    phase p j' = (phase p j + 1) % cOrd p := by
  have hbase : basePt p j' = basePt p j := by
    unfold basePt
    congr 1
    apply QuotientGroup.eq.mpr
    rw [h, mul_inv_rev, mul_right_comm, inv_mul_cancel, one_mul]
    exact inv_mem (Subgroup.mem_zpowers _)
  obtain ⟨h1, h2⟩ := phase_spec p j'
  obtain ⟨h3, h4⟩ := phase_spec p j
  have hc := cOrd_pos p
  apply pow_injOn_Iio_orderOf (x := two p) h1 (Nat.mod_lt _ hc)
  change two p ^ phase p j' = two p ^ ((phase p j + 1) % orderOf (two p))
  rw [pow_mod_orderOf, h2, pow_succ, h4, hbase, h]
  rw [mul_comm (two p), mul_assoc]

section odd_prime

variable {p : ℕ} (hp : p.Prime)
include hp

/-- `p` is at most `2 ^ cOrd p + 1`. -/
theorem le_two_pow_cOrd_add_one (hp2 : p ≠ 2) : p ≤ 2 ^ cOrd p + 1 := by
  have hu : IsUnit ((2 : ℕ) : ZMod p) := by
    rw [ZMod.isUnit_iff_coprime]
    exact (Nat.coprime_primes Nat.prime_two hp).mpr (Ne.symm hp2)
  have hc := cOrd_pos p
  have h1 : two p ^ cOrd p = 1 := pow_orderOf_eq_one _
  rw [two, cls, ← QuotientGroup.mk_pow, QuotientGroup.eq_one_iff] at h1
  obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp h1
  have hval := congrArg (fun u : (ZMod p)ˣ ↦ (u : ZMod p)) hn
  simp only [Units.val_pow_eq_pow_val, unitOf_val hu] at hval
  have h2c : 1 ≤ 2 ^ cOrd p := Nat.one_le_two_pow
  rcases Int.even_or_odd n with hev | hodd
  · rw [hev.neg_one_zpow, Units.val_one] at hval
    have : ((2 ^ cOrd p - 1 : ℕ) : ZMod p) = 0 := by
      rw [Nat.cast_sub h2c]
      push_cast at hval ⊢
      rw [← hval]
      ring
    rw [ZMod.natCast_eq_zero_iff] at this
    have := Nat.le_of_dvd (by
      have : 2 ≤ 2 ^ cOrd p := by
        calc 2 = 2 ^ 1 := by norm_num
          _ ≤ 2 ^ cOrd p := Nat.pow_le_pow_right (by norm_num) hc
      omega) this
    omega
  · rw [hodd.neg_one_zpow, Units.val_neg, Units.val_one] at hval
    have : ((2 ^ cOrd p + 1 : ℕ) : ZMod p) = 0 := by
      push_cast at hval ⊢
      rw [← hval]
      ring
    rw [ZMod.natCast_eq_zero_iff] at this
    exact Nat.le_of_dvd (by omega) this

/-- The class of `2 j` or `- 2 j` is twice the class of `j`. -/
theorem cls_eq_two_mul {j j' : ℕ} (hp2 : p ≠ 2) (hj : ¬ p ∣ j) (hj' : ¬ p ∣ j')
    (h : (j' : ZMod p) = 2 * j ∨ (j' : ZMod p) = -(2 * j)) :
    cls p j' = two p * cls p j := by
  have hu : ∀ m : ℕ, ¬ p ∣ m → IsUnit (m : ZMod p) := fun m hm ↦ by
    rw [ZMod.isUnit_iff_coprime]
    exact Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hp).mpr hm)
  have h2 : ¬ p ∣ 2 := fun h ↦ hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h)
  rw [two, cls, cls, cls, ← QuotientGroup.mk_mul]
  rcases h with h | h
  · congr 1
    apply Units.ext
    rw [Units.val_mul, unitOf_val (hu _ hj'), unitOf_val (hu _ h2), unitOf_val (hu _ hj), h]
    push_cast
    ring
  · apply QuotientGroup.eq.mpr
    have : unitOf p 2 * unitOf p j = -unitOf p j' := by
      apply Units.ext
      rw [Units.val_mul, Units.val_neg, unitOf_val (hu _ hj'), unitOf_val (hu _ h2),
        unitOf_val (hu _ hj), h]
      push_cast
      ring
    rw [this, mul_neg, inv_mul_cancel]
    exact Subgroup.mem_zpowers _

/-- Under `jNext`, the class of the index is doubled. -/
theorem cls_jNext {q j : ℕ} (hp2 : p ≠ 2) (hpq : p ∣ q) (hjq : j < q) (hj : ¬ p ∣ j) :
    cls p (jNext q j) = two p * cls p j := by
  have hj' : ¬ p ∣ jNext q j := fun h ↦ hj ((dvd_jNext_iff hp hp2 hpq hjq).mp h)
  refine cls_eq_two_mul hp hp2 hj hj' ?_
  unfold jNext
  split_ifs with h2
  · left
    push_cast
    ring
  · right
    have hq0 : (q : ZMod p) = 0 := (ZMod.natCast_eq_zero_iff q p).mpr hpq
    rw [Nat.cast_sub (by omega)]
    push_cast
    rw [hq0]
    ring

end odd_prime

/-! ### Slopes and bits -/

/-- The irrational slope `α = √2 - 1`. -/
def alpha : ℝ := √2 - 1

/-- `α` is irrational. -/
theorem irrational_alpha : Irrational alpha := by
  have := irrational_sqrt_two.sub_natCast 1
  simpa only [alpha, Nat.cast_one] using this

/-- `1 < √2`. -/
theorem one_lt_sqrt_two : (1 : ℝ) < √2 := by
  rw [show (1 : ℝ) = √1 by simp only [sqrt_one]]
  exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)

/-- `√2 < 2`. -/
theorem sqrt_two_lt_two : √2 < (2 : ℝ) := by
  rw [show (2 : ℝ) = √4 by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
  exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)

/-- `α` is positive. -/
theorem alpha_pos : 0 < alpha := by unfold alpha; linarith [one_lt_sqrt_two]

/-- `α < 1`. -/
theorem alpha_lt_one : alpha < 1 := by unfold alpha; linarith [sqrt_two_lt_two]

/-- The numerator of the rational approximation of `α` with denominator `c`. -/
def aSl (c : ℕ) : ℕ := ⌊alpha * c⌋₊

/-- The rational slope `⌊α c⌋ / c`. -/
def slope (c : ℕ) : ℝ := (aSl c : ℝ) / c

/-- The rational slopes are nonnegative. -/
theorem slope_nonneg (c : ℕ) : 0 ≤ slope c := by unfold slope; positivity

/-- The rational slopes are at most `1`. -/
theorem slope_le_one (c : ℕ) : slope c ≤ 1 := by
  unfold slope aSl
  rcases Nat.eq_zero_or_pos c with rfl | hc
  · simp only [CharP.cast_eq_zero, mul_zero, Nat.floor_zero, div_zero, zero_le_one]
  have hc' : (0 : ℝ) < c := by exact_mod_cast hc
  rw [div_le_one hc']
  calc (⌊alpha * c⌋₊ : ℝ) ≤ alpha * c := Nat.floor_le (by have := alpha_pos; positivity)
    _ ≤ c := by nlinarith [alpha_lt_one]

/-- The rational slopes converge to `α`. -/
theorem tendsto_slope : Tendsto slope atTop (𝓝 alpha) := by
  have hlow : Tendsto (fun c : ℕ ↦ alpha - 1 / (c : ℝ)) atTop (𝓝 alpha) := by
    have := (tendsto_const_nhds (x := alpha) (f := (atTop : Filter ℕ))).sub
      tendsto_one_div_atTop_nhds_zero_nat
    simpa only [one_div, sub_zero] using this
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds ?_ ?_
  · filter_upwards [eventually_gt_atTop 0] with c hc
    have hc' : (0 : ℝ) < c := by exact_mod_cast hc
    unfold slope aSl
    rw [sub_le_iff_le_add, ← sub_le_iff_le_add', le_div_iff₀ hc', sub_mul,
      div_mul_cancel₀ _ hc'.ne']
    have := Nat.lt_floor_add_one (alpha * c)
    linarith
  · filter_upwards [eventually_gt_atTop 0] with c hc
    have hc' : (0 : ℝ) < c := by exact_mod_cast hc
    unfold slope aSl
    rw [div_le_iff₀ hc']
    exact Nat.floor_le (by have := alpha_pos; positivity)

/-- The jump of `⌊φ a / c⌋` at the phase `φ`. -/
def phaseBit (a c φ : ℤ) : Bool := decide (⌊((φ : ℝ) + 1) * a / c⌋ ≠ ⌊(φ : ℝ) * a / c⌋)

/-- The bit for depth `d` and index `j`: on `R⁻` (`j = deg d / 2`) the jump of `⌊d α⌋`, and on
`R⁺` the jump of `⌊φ a / c⌋` at the phase for the witness prime. -/
def bitOf (d j : ℕ) : Bool :=
  if j = deg d / 2 then mech 0 alpha d else
    phaseBit (aSl (cOrd (wit (deg d / 2) j))) (cOrd (wit (deg d / 2) j))
      (phase (wit (deg d / 2) j) j)

/-- The first component of the observable: `e` on `R⁻`, the renormalised thread on `R⁺`. -/
def obsE (y : Base) : Base := if jIdx y = deg (depth y) / 2 then e else theta (depth y) y

/-- **The observable** on the punctured fibre. -/
def obs (y : E') : Base × Bool := (obsE y.val, bitOf (depth y.val) (jIdx y.val))

/-- The observable is continuous. -/
theorem continuous_obs : Continuous obs := by
  refine continuous_iff_continuousAt.mpr fun y ↦ ?_
  let F : E' → Base × Bool := fun y' ↦
    (if jIdx y.val = deg (depth y.val) / 2 then e else theta (depth y.val) y'.val,
      bitOf (depth y.val) (jIdx y.val))
  have hF : Continuous F := by
    refine Continuous.prodMk ?_ continuous_const
    split_ifs
    · exact continuous_const
    · exact (theta _).continuous.comp continuous_subtypeVal
  refine hF.continuousAt.congr ?_
  filter_upwards [eventually_depth_jIdx_eq y] with y' hy'
  simp only [F, obs, obsE, hy'.1, hy'.2]

/-- The E-parts of the observable lie in `E`. -/
theorem obsE_mem_E (y : E') : obsE y.val ∈ E := by
  unfold obsE
  split_ifs
  · exact e_mem_E
  · exact theta_depth_mem_E y.property.1 y.property.2

/-! ### Orbits -/

/-- Along a stretch in `R⁻` the depth increases by one at each step. -/
theorem depth_iterate_of_isRm (y : E') {t : ℕ} (h : ∀ s < t, IsRm (gE^[s] y).val) :
    depth (gE^[t] y).val = depth y.val + t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [Function.iterate_succ_apply', gE_val,
      depth_gmap_of_isRm (gE^[t] y).property.1 (gE^[t] y).property.2 (h t (by omega)),
      ih fun s hs ↦ h s (by omega), add_assoc]

/-- Along a stretch in `R⁻` the bits are the mechanical bits of slope `α`, read from the depth. -/
theorem windowSum_of_isRm (y : E') {L : ℕ} (h : ∀ s < L, IsRm (gE^[s] y).val) :
    windowSum (fun t ↦ (obs (gE^[t] y)).snd) 0 L = windowSum (mech 0 alpha) (depth y.val) L := by
  unfold windowSum
  refine Finset.sum_congr rfl fun t ht ↦ ?_
  have ht' := Finset.mem_range.mp ht
  have hR : jIdx (gE^[t] y).val = deg (depth (gE^[t] y).val) / 2 := h t ht'
  rw [zero_add]
  simp only [obs, bitOf, hR, ↓reduceIte]
  rw [depth_iterate_of_isRm y fun s hs ↦ h s (by omega)]

/-- Along an orbit starting in `R⁺`, depth, witness prime and `R⁺` persist and the phase
advances by one at each step. -/
theorem iterate_of_not_isRm (z : E') (hz : ¬ IsRm z.val) (t : ℕ) :
    depth (gE^[t] z).val = depth z.val ∧ ¬ IsRm (gE^[t] z).val ∧
      wit (deg (depth z.val) / 2) (jIdx (gE^[t] z).val) = wit (deg (depth z.val) / 2) (jIdx z.val)
      ∧ phase (wit (deg (depth z.val) / 2) (jIdx z.val)) (jIdx (gE^[t] z).val) =
        (phase (wit (deg (depth z.val) / 2) (jIdx z.val)) (jIdx z.val) + t) %
          cOrd (wit (deg (depth z.val) / 2) (jIdx z.val)) := by
  set d := depth z.val
  set p := wit (deg d / 2) (jIdx z.val)
  obtain ⟨hp, hpq, -⟩ := wit_spec_of_not_isRm z.property.1 z.property.2 hz
  induction t with
  | zero =>
    refine ⟨rfl, hz, rfl, ?_⟩
    simp only [Function.iterate_zero, id_eq, add_zero]
    exact (Nat.mod_eq_of_lt (phase_spec p _).1).symm
  | succ t ih =>
    obtain ⟨h1, h2, h3, h4⟩ := ih
    set x := (gE^[t] z).val
    have hx := (gE^[t] z).property
    rw [Function.iterate_succ_apply', gE_val]
    have hw := wit_gmap_of_not_isRm hx.1 hx.2 h2
    rw [depth_gmap_of_not_isRm hx.1 hx.2 h2, h1] at hw
    refine ⟨by rw [depth_gmap_of_not_isRm hx.1 hx.2 h2, h1],
      not_isRm_gmap hx.1 hx.2 h2, by rw [hw, h3], ?_⟩
    obtain ⟨-, -, hpj⟩ := wit_spec_of_not_isRm hx.1 hx.2 h2
    rw [h1, h3] at hpj
    have hjq := jIdx_lt_of_not_isRm hx.1 hx.2 h2
    rw [h1] at hjq
    rw [jIdx_gmap_of_not_isRm hx.1 hx.2 h2, h1,
      phase_next (cls_jNext hp (ne_two_of_dvd_deg_div_two hpq) hpq hjq hpj), h4,
      Nat.add_mod _ 1, Nat.mod_mod, ← Nat.add_mod, add_assoc]

/-- Along an orbit starting in `R⁺`, the bits are the mechanical bits of slope `slope c`, and
the E-parts are the orbit of the renormalised starting point. -/
theorem obs_iterate_of_not_isRm (z : E') (hz : ¬ IsRm z.val) (t : ℕ) :
    obs (gE^[t] z) = (gmap^[t] (theta (depth z.val) z.val),
      mech ((phase (wit (deg (depth z.val) / 2) (jIdx z.val)) (jIdx z.val) : ℤ) *
          (aSl (cOrd (wit (deg (depth z.val) / 2) (jIdx z.val))) : ℤ) /
          (cOrd (wit (deg (depth z.val) / 2) (jIdx z.val)) : ℤ))
        (slope (cOrd (wit (deg (depth z.val) / 2) (jIdx z.val)))) t) := by
  obtain ⟨h1, h2, h3, h4⟩ := iterate_of_not_isRm z hz t
  obtain ⟨hp, -, -⟩ := wit_spec_of_not_isRm z.property.1 z.property.2 hz
  set p := wit (deg (depth z.val) / 2) (jIdx z.val)
  have hc : (0 : ℤ) < (cOrd p : ℤ) := by exact_mod_cast cOrd_pos p
  simp only [obs, obsE, bitOf, h1]
  have hR : ¬ jIdx (gE^[t] z).val = deg (depth z.val) / 2 := by
    have := h2; unfold IsRm at this; rwa [h1] at this
  simp only [hR, ↓reduceIte]
  rw [h3, h4, iterate_gE_val, theta_iterate_gmap]
  congr 1
  have := mech_mod (aSl (cOrd p) : ℤ) (cOrd p : ℤ) (phase p (jIdx z.val) : ℤ) hc t
  rw [slope]
  push_cast at this ⊢
  rw [← this]
  unfold phaseBit
  push_cast
  rfl

/-- Along an orbit starting in `R⁺`, the window sums of the bits take two values. -/
theorem windowSum_of_not_isRm (z : E') (hz : ¬ IsRm z.val) (L : ℕ) :
    (windowSum (fun t ↦ (obs (gE^[t] z)).snd) 0 L : ℤ) =
        ⌊(L : ℝ) * slope (cOrd (wit (deg (depth z.val) / 2) (jIdx z.val)))⌋ ∨
      (windowSum (fun t ↦ (obs (gE^[t] z)).snd) 0 L : ℤ) =
        ⌊(L : ℝ) * slope (cOrd (wit (deg (depth z.val) / 2) (jIdx z.val)))⌋ + 1 := by
  have : (fun t ↦ (obs (gE^[t] z)).snd) = mech _ _ := funext fun t ↦ by
    rw [obs_iterate_of_not_isRm z hz t]
  rw [this]
  exact windowSum_mech_mem (slope_nonneg _) (slope_le_one _) 0 L

end TopologyByExample.TreeLike.PeriodicPointFree

end
end
end _Consolidated_006

-- Source: TreeLike/SmallDisplacement/Staircase.lean
section _Consolidated_007

/-!
# Staircases have tree covers

For a Hausdorff space `T` with tree covers, a finite set `C ⊆ T` and a point `c`, the staircase
`stair c C n ⊆ T ^ (n + 1)` (tuples equal to `c` before some index and lying in `C` after it) has
tree covers (`hasTreeCovers_stair`).

The proof is by induction on `n`. The staircase in `T ^ 1` is the whole space, a copy of `T`. The
staircase in `T ^ (n + 2)` is the union of a copy of `T` (the tuples equal to `c` except in the
last coordinate) and, for each `c' ∈ C`, a copy of the staircase in `T ^ (n + 1)` (the tuples
with last coordinate `c'` whose initial part lies in that staircase). All these pieces are
closed, the first meets each of the others in a single point, and the others are pairwise
disjoint. Adding the pieces one at a time, each new piece meets the union so far in exactly one
point, so the one-point gluing lemma applies at every stage. The argument is elementary.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.TreeLike.SmallDisplacement

/-- For a Hausdorff space `T` with tree covers, a finite `C ⊆ T` and a point `c`, every staircase
`stair c C n` has tree covers. -/
theorem hasTreeCovers_stair {T : Type*} [TopologicalSpace T] [T2Space T] (hT : HasTreeCovers T)
    {C : Set T} (hC : C.Finite) (c : T) (n : ℕ) : HasTreeCovers (stair c C n) := by
  classical
  induction n with
  | zero =>
    exact hasTreeCovers_of_homeomorph
      ((Homeomorph.funUnique (Fin 1) T).symm.trans
        ((Homeomorph.Set.univ _).symm.trans (Homeomorph.setCongr (stair_zero c C).symm))) hT
  | succ n ih =>
    have hCc : IsClosed C := hC.isClosed
    have key : ∀ s : Finset T, IsClosed (stairTop c n ∪ ⋃ c' ∈ s, stairPiece c C n c') ∧
        HasTreeCovers ↥(stairTop c n ∪ ⋃ c' ∈ s, stairPiece c C n c') := by
      intro s
      induction s using Finset.induction_on with
      | empty =>
        have h0 : stairTop c n ∪ ⋃ c' ∈ (∅ : Finset T), stairPiece c C n c' = stairTop c n := by
          simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, empty_subset,
              sup_of_le_left]
        rw [h0]
        exact ⟨isClosed_stairTop c n,
          hasTreeCovers_of_homeomorph (stairTopHomeomorph c n).symm hT⟩
      | insert a s ha ihs =>
        have heq : stairTop c n ∪ ⋃ c' ∈ insert a s, stairPiece c C n c' =
            (stairTop c n ∪ ⋃ c' ∈ s, stairPiece c C n c') ∪ stairPiece c C n a := by
          rw [Finset.set_biUnion_insert, union_comm (stairPiece c C n a), union_assoc]
        have hint : (stairTop c n ∪ ⋃ c' ∈ s, stairPiece c C n c') ∩ stairPiece c C n a =
            {Fin.snoc (α := fun _ ↦ T) (fun _ ↦ c) a} := by
          rw [union_inter_distrib_right, iUnion₂_inter, stairTop_inter_stairPiece]
          have : ⋃ c' ∈ s, stairPiece c C n c' ∩ stairPiece c C n a = ∅ := by
            simp only [iUnion_eq_empty]
            refine fun c' hc' ↦ stairPiece_inter_stairPiece c C n ?_
            rintro rfl
            exact ha hc'
          rw [this, union_empty]
        have hQ := isClosed_stairPiece c hCc n a
        rw [heq]
        exact ⟨ihs.1.union hQ, hasTreeCovers_union ihs.1 hQ hint ihs.2
          (hasTreeCovers_of_homeomorph (stairPieceHomeomorph c C n a).symm ih)⟩
    have hS : stair c C (n + 1) = stairTop c n ∪ ⋃ c' ∈ hC.toFinset, stairPiece c C n c' := by
      rw [stair_succ]
      simp only [Finite.mem_toFinset]
    rw [hS]
    exact (key _).2

end TopologyByExample.TreeLike.SmallDisplacement

end
end _Consolidated_007

-- Source: TreeLike/PeriodicPointFree/Obs3.lean
section _Consolidated_008

/-!
# Observables on the punctured fibre, part 3: an aperiodic symbolic system

The itinerary space `ItinSpace gE obs` of the observable `obs` along the restricted base map `gE`
is a compact metrizable space, carrying the shift `itinShift gE obs` and the itinerary map
`itinMap` from `E'`, which intertwines `gE` with the shift. The main result is that the shift has
no periodic points on the itinerary space (`itinShift_iterate_ne`).

Proof. Let `κ` be a limit of itineraries of points `y i` and suppose it is `k`-periodic. If, for
every time `m`, the points `gE^[m] (y i)` are eventually in `R⁻`, then the bits of `κ` have the
window sums of a mechanical word of irrational slope `α`, which no periodic word has. Otherwise,
for some time `m`, the points `z i = gE^[m] (y i)` are frequently in `R⁺`, and we restrict to
those indices. If the witness prime takes some value `p` frequently, the E-parts of the shifted
limit form the orbit of a periodic point `η` of the base map, so `η = e`; but the level-`p`
coordinates of the renormalised points `z i` stay at least `2 / N p`, a closed condition that `e`
violates. If every prime is eventually avoided, the slopes of the mechanical bits along the orbits
of the `z i` converge to `α`, and the bits of the shifted limit again have the window sums of
slope `α`.

The construction and the argument are the agents' own and are not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Real Filter Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Nonemptiness -/

/-- The folds of positive degree are surjective. -/
theorem gfold_surjective {n : ℕ} (hn : 0 < n) : Function.Surjective (gfold n) := by
  intro s
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  refine ⟨⟨(s : ℝ) / n, div_nonneg s.property.1 hn'.le, ?_⟩, ?_⟩
  · rw [div_le_one hn']
    exact s.property.2.trans (by exact_mod_cast hn)
  · apply Subtype.ext
    rw [coe_gfold]
    change fold ((n : ℝ) * ((s : ℝ) / n)) = s
    rw [mul_div_cancel₀ _ hn'.ne']
    exact fold_of_mem s.property

/-- The punctured fibre is nonempty. -/
instance : Nonempty E' := by
  obtain ⟨x, hx⟩ := surjective_projection (X := fun _ : ℕ ↦ unitInterval) (f := bond)
    (fun n ↦ (gfold_surjective (deg_pos n) : Function.Surjective (bond n))) 1 1
  have hx1 : x.val 1 = 1 := hx
  refine ⟨⟨x, ?_, ?_⟩⟩
  · have h := congrArg Subtype.val (x.property 0)
    simp only [bond, coe_gfold, hx1] at h
    change (x.val 0 : ℝ) = 0
    rw [← h]
    simpa only [Icc.coe_one, mul_one,
        Int.cast_one] using fold_natCast_mul_intCast_of_even (even_deg 0) 1
  · intro h
    have := congrArg (fun y : Base ↦ (y.val 1 : ℝ)) h
    simp only [hx1] at this
    change (1 : ℝ) = 0 at this
    norm_num at this

/-! ### The itinerary space -/

/-- The itinerary space of the observable is nonempty. -/
instance : Nonempty (ItinSpace gE obs) :=
  ⟨itinMap gE.continuous continuous_obs (Classical.arbitrary E')⟩

/-- The itinerary space of the observable is compact. -/
instance compactSpace_itinSpace : CompactSpace (ItinSpace gE obs) := inferInstance

/-- The itinerary space of the observable is Hausdorff. -/
instance t2Space_itinSpace : T2Space (ItinSpace gE obs) := inferInstance

/-- The itinerary space of the observable is metrizable. -/
instance metrizableSpace_itinSpace : TopologicalSpace.MetrizableSpace (ItinSpace gE obs) :=
  inferInstance

/-- The E-parts of the points of the itinerary space lie in `E`. -/
theorem fst_mem_E (κ : ItinSpace gE obs) (t : ℕ) : (κ.val t).fst ∈ E := by
  have hS : IsClosed {κ : ℕ → Base × Bool | ∀ t, (κ t).fst ∈ E} := by
    simp only [Set.ofPred_forall]
    exact isClosed_iInter fun t ↦
      isClosed_E.preimage (continuous_fst.comp (continuous_apply t))
  have hsub : ItinSpace gE obs ⊆ {κ : ℕ → Base × Bool | ∀ t, (κ t).fst ∈ E} := by
    refine closure_minimal ?_ hS
    rintro _ ⟨y, rfl⟩ t
    exact obsE_mem_E _
  exact hsub κ.property t

/-- The iterates of the shift on the itinerary space. -/
theorem iterate_itinShift_val (k : ℕ) (κ : ItinSpace gE obs) (t : ℕ) :
    ((itinShift gE obs)^[k] κ).val t = κ.val (t + k) := by
  induction k generalizing κ with
  | zero => rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply, ih, itinShift_val, shiftMap_apply, add_assoc]

/-! ### Aperiodicity -/

/-- **Aperiodicity.** The shift has no periodic points on the itinerary space of the
observable. -/
theorem itinShift_iterate_ne {k : ℕ} (hk : 0 < k) (κ : ItinSpace gE obs) :
    (itinShift gE obs)^[k] κ ≠ κ := by
  intro hper
  have hper' : ∀ t, κ.val (t + k) = κ.val t := fun t ↦ by
    rw [← iterate_itinShift_val, hper]
  obtain ⟨y, hy⟩ := mem_ItinSpace_iff_seq.mp κ.property
  have hcoord : ∀ t, Tendsto (fun i ↦ obs (gE^[t] (y i))) atTop (𝓝 (κ.val t)) :=
    tendsto_seq_iff.mp hy
  by_cases hA : ∀ m, ∀ᶠ i in atTop, IsRm (gE^[m] (y i)).val
  · -- case (a): exit times from `R⁻` tend to infinity
    refine not_periodic_of_windowSum irrational_alpha (fun t ↦ (κ.val t).snd) ?_ k hk
      fun t ↦ by rw [hper' t]
    intro L
    have hev : ∀ᶠ i in atTop, (∀ s ∈ Finset.range L, IsRm (gE^[s] (y i)).val) ∧
        ∀ t ∈ Finset.range L, (obs (gE^[t] (y i))).snd = (κ.val t).snd :=
      ((Finset.eventually_all _).mpr fun s _ ↦ hA s).and
        ((Finset.eventually_all _).mpr fun t _ ↦ eventually_snd_eq_of_tendsto hy t)
    obtain ⟨i, hi1, hi2⟩ := hev.exists
    have : windowSum (fun t ↦ (κ.val t).snd) 0 L =
        windowSum (fun t ↦ (obs (gE^[t] (y i))).snd) 0 L :=
      windowSum_congr fun t ht ↦ (hi2 _ (Finset.mem_range.mpr (by omega))).symm
    rw [this, windowSum_of_isRm (y i) fun s hs ↦ hi1 s (Finset.mem_range.mpr hs)]
    exact windowSum_mech_mem alpha_pos.le alpha_lt_one.le _ _
  · -- case (b): a time `m` with frequently `gE^[m] (y i) ∈ R⁺`
    push Not at hA
    obtain ⟨m, hm⟩ := hA
    set z : ℕ → E' := fun i ↦ gE^[m] (y i)
    set l := atTop ⊓ 𝓟 {i | ¬ IsRm (z i).val}
    have hl : l.NeBot := frequently_iff_neBot.mp hm
    have hz : ∀ᶠ i in l, ¬ IsRm (z i).val := mem_inf_of_right (mem_principal_self _)
    set κ' : ℕ → Base × Bool := fun t ↦ κ.val (t + m)
    have hκ' : ∀ t, κ' (t + k) = κ' t := fun t ↦ by
      simp only [κ']
      rw [show t + k + m = t + m + k by ring, hper']
    have hconv : ∀ t, Tendsto (fun i ↦ obs (gE^[t] (z i))) l (𝓝 (κ' t)) := fun t ↦ by
      have := (hcoord (t + m)).mono_left (inf_le_left : l ≤ atTop)
      simpa only [z, κ', Function.iterate_add_apply] using this
    set P : ℕ → ℕ := fun i ↦ wit (deg (depth (z i).val) / 2) (jIdx (z i).val)
    by_cases hB : ∃ p, ∃ᶠ i in l, P i = p
    · -- (b1): the witness prime is frequently constant
      obtain ⟨p, hp⟩ := hB
      set l' := l ⊓ 𝓟 {i | P i = p}
      have hl' : l'.NeBot := frequently_iff_neBot.mp hp
      have hP : ∀ᶠ i in l', P i = p := mem_inf_of_right (mem_principal_self _)
      have hz' : ∀ᶠ i in l', ¬ IsRm (z i).val := hz.filter_mono inf_le_left
      have hconv' : ∀ t, Tendsto (fun i ↦ obs (gE^[t] (z i))) l' (𝓝 (κ' t)) :=
        fun t ↦ (hconv t).mono_left inf_le_left
      set θ : ℕ → Base := fun i ↦ theta (depth (z i).val) (z i).val
      have hE : ∀ t, ∀ᶠ i in l', (obs (gE^[t] (z i))).fst = gmap^[t] (θ i) := fun t ↦ by
        filter_upwards [hz'] with i hi
        rw [obs_iterate_of_not_isRm (z i) hi t]
      set η := (κ' 0).fst
      have hθ : Tendsto θ l' (𝓝 η) := by
        have := (continuous_fst.tendsto _).comp (hconv' 0)
        refine this.congr' ?_
        filter_upwards [hE 0] with i hi
        simpa only [Function.iterate_zero, id_eq, Function.comp_apply] using hi
      have hη : ∀ t, (κ' t).fst = gmap^[t] η := fun t ↦ by
        have h1 := (continuous_fst.tendsto _).comp (hconv' t)
        have h2 := ((gmap.continuous.iterate t).tendsto η).comp hθ
        refine tendsto_nhds_unique h1 (h2.congr' ?_)
        filter_upwards [hE t] with i hi
        simp only [Function.comp_apply, hi]
      have hηe : η = e := by
        refine eq_e_of_iterate_gmap_eq hk ?_
        rw [← hη k]
        simp only [η, κ']
        rw [show k + m = 0 + m + k by ring, hper']
      have hge : ∀ᶠ i in l', 2 / (N p : ℝ) ≤ (θ i).val p := by
        filter_upwards [hP, hz'] with i hi1 hi2
        have := coord_theta_wit_ge (z i).property.1 (z i).property.2 hi2
        simp only [P] at hi1
        rwa [hi1] at this
      have hlim := ge_of_tendsto (((continuous_coord p).tendsto η).comp hθ) hge
      rw [hηe] at hlim
      change 2 / (N p : ℝ) ≤ 0 at hlim
      have : (0 : ℝ) < 2 / N p := by have := N_pos p; positivity
      linarith
    · -- (b2): every prime is eventually avoided, so the slopes converge to `α`
      push Not at hB
      have hc : Tendsto (fun i ↦ cOrd (P i)) l atTop := by
        refine tendsto_atTop.mpr fun C ↦ ?_
        have hav : ∀ᶠ i in l, ∀ p ∈ Finset.range (2 ^ C + 2), P i ≠ p :=
          (Finset.eventually_all _).mpr fun p _ ↦ by
            simpa only [ne_eq] using hB p
        filter_upwards [hav, hz] with i hi1 hi2
        obtain ⟨hp, hpq, -⟩ := wit_spec_of_not_isRm (z i).property.1 (z i).property.2 hi2
        have hle : P i ≤ 2 ^ cOrd (P i) + 1 :=
          le_two_pow_cOrd_add_one hp (ne_two_of_dvd_deg_div_two hpq)
        by_contra hlt
        push Not at hlt
        have : 2 ^ cOrd (P i) ≤ 2 ^ C := Nat.pow_le_pow_right (by norm_num) hlt.le
        exact hi1 (P i) (Finset.mem_range.mpr (by omega)) rfl
      have hsl : Tendsto (fun i ↦ slope (cOrd (P i))) l (𝓝 alpha) := tendsto_slope.comp hc
      let bs : ℕ → ℕ → Bool := fun i ↦ if jIdx (z i).val = deg (depth (z i).val) / 2 then
        mech 0 (slope (cOrd (P i))) else (fun t ↦ (obs (gE^[t] (z i))).snd)
      have hbs : ∀ i L, (windowSum (bs i) 0 L : ℤ) = ⌊(L : ℝ) * slope (cOrd (P i))⌋ ∨
          (windowSum (bs i) 0 L : ℤ) = ⌊(L : ℝ) * slope (cOrd (P i))⌋ + 1 := by
        intro i L
        by_cases hi : jIdx (z i).val = deg (depth (z i).val) / 2
        · simp only [bs, hi, ↓reduceIte]
          exact windowSum_mech_mem (slope_nonneg _) (slope_le_one _) 0 L
        · simp only [bs, hi, ↓reduceIte]
          exact windowSum_of_not_isRm (z i) hi L
      have hbconv : ∀ t, ∀ᶠ i in l, bs i t = (κ' t).snd := fun t ↦ by
        filter_upwards [hz, eventually_snd_eq_of_tendsto (tendsto_seq_iff.mpr hconv) t]
          with i hi1 hi2
        have hi1' : ¬ jIdx (z i).val = deg (depth (z i).val) / 2 := hi1
        simp only [bs, hi1', ↓reduceIte]
        exact hi2
      refine not_periodic_of_windowSum irrational_alpha (fun t ↦ (κ' t).snd)
        (windowSum_limit irrational_alpha hsl hbconv hbs) k hk fun t ↦ by rw [hκ' t]

end TopologyByExample.TreeLike.PeriodicPointFree

end
end
end _Consolidated_008

-- Source: TreeLike/PeriodicPointFree/Obs4.lean
section _Consolidated_009

/-!
# Observables on the punctured fibre, part 4: cells of the itinerary space

The level-`k` cell of a point `κ` of the itinerary space records, for the first `k` times `t`,
the level-`k` index of the E-part of `κ t` (a thread of `E`, whose level-`k` coordinate is
`2 J / N k`) and the bit of `κ t`. Cells are locally constant (`continuous_cell`), each level
refines the previous one (`cell_eq_of_cell_succ_eq`), and together they separate points
(`eq_of_forall_cell_eq`). Finally, the level-`k` cell of the itinerary of a point `y` of `E'` of
depth at most `k` depends only on the coordinates of `y` up to level `3 k`
(`cell_itinMap_eq`): along the first `k` steps the depth grows by at most one per step, and the
data read at level `k` only involve coordinates up to the depth plus `k`.

The construction is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Real Filter Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-- A continuous map into a discrete space is locally constant. -/
theorem eventually_eq_of_continuous {X β : Type*} [TopologicalSpace X] [TopologicalSpace β]
    [DiscreteTopology β] {f : X → β} (hf : Continuous f) (x : X) :
    ∀ᶠ x' in 𝓝 x, f x' = f x := by
  have := hf.tendsto x
  rw [nhds_discrete β, tendsto_pure] at this
  exact this

/-- The level-`k` index, as an element of `Fin (N k + 1)`. -/
def Jcell (k : ℕ) (x : Base) : Fin (N k + 1) := ⟨min (Jlev k x) (N k), by omega⟩

/-- The level-`k` index only depends on the level-`k` coordinate. -/
theorem Jcell_congr {k : ℕ} {x x' : Base} (h : x.val k = x'.val k) : Jcell k x = Jcell k x' := by
  simp only [Jcell, Jlev, h]

/-- On `E`, equal level-`k` indices mean equal level-`k` coordinates. -/
theorem coord_eq_of_Jcell_eq {k : ℕ} {x x' : Base} (hx : x ∈ E) (hx' : x' ∈ E)
    (h : Jcell k x = Jcell k x') : x.val k = x'.val k := by
  apply coord_eq_of_Jlev_eq hx hx'
  have h1 := (coord_eq_Jlev hx k).2
  have h2 := (coord_eq_Jlev hx' k).2
  have := congrArg Fin.val h
  simp only [Jcell] at this
  omega

/-- The level-`k` cell of a point of the itinerary space: for each of the first `k` times, the
level-`k` index of the E-part and the bit. -/
def cell (k : ℕ) (κ : ItinSpace gE obs) : Fin k → Fin (N k + 1) × Bool :=
  fun t ↦ (Jcell k (κ.val t).fst, (κ.val t).snd)

/-- Cells are locally constant. -/
theorem continuous_cell (k : ℕ) : Continuous (cell k) := by
  refine continuous_of_eventually_eq fun κ ↦ ?_
  have hall : ∀ t : Fin k, ∀ᶠ κ' in 𝓝 κ, cell k κ' t = cell k κ t := fun t ↦ by
    have hfst : Continuous fun κ' : ItinSpace gE obs ↦ (κ'.val t).fst :=
      continuous_fst.comp ((continuous_apply _).comp continuous_subtypeVal)
    have hsnd : Continuous fun κ' : ItinSpace gE obs ↦ (κ'.val t).snd :=
      continuous_snd.comp ((continuous_apply _).comp continuous_subtypeVal)
    have h1 := (hfst.tendsto κ).eventually
      (eventually_coord_eq (κ.val t).fst (fst_mem_E κ t) k)
    filter_upwards [h1, eventually_eq_of_continuous hsnd κ] with κ' h1 h2
    simp only [cell]
    rw [Jcell_congr (h1 (fst_mem_E κ' t) k le_rfl), h2]
  filter_upwards [Filter.eventually_all.mpr hall] with κ' h
  exact funext h

/-- Each level of cells refines the previous one. -/
theorem cell_eq_of_cell_succ_eq {k : ℕ} {κ κ' : ItinSpace gE obs}
    (h : cell (k + 1) κ = cell (k + 1) κ') : cell k κ = cell k κ' := by
  funext t
  have ht := congrFun h (Fin.castSucc t)
  simp only [cell, Prod.mk.injEq, Fin.val_castSucc] at ht
  simp only [cell]
  refine Prod.ext (Jcell_congr ?_) ht.2
  exact coord_eq_of_le (coord_eq_of_Jcell_eq (fst_mem_E κ t) (fst_mem_E κ' t) ht.1)
    (Nat.le_succ k)

/-- Cells separate the points of the itinerary space. -/
theorem eq_of_forall_cell_eq {κ κ' : ItinSpace gE obs} (h : ∀ k, cell k κ = cell k κ') :
    κ = κ' := by
  apply Subtype.ext
  funext t
  have hK := congrFun (h (t + 1)) ⟨t, by omega⟩
  simp only [cell, Prod.mk.injEq] at hK
  refine Prod.ext ?_ hK.2
  apply Subtype.ext
  funext i
  have hI := congrFun (h (max i t + 1)) ⟨t, by omega⟩
  simp only [cell, Prod.mk.injEq] at hI
  exact coord_eq_of_le (coord_eq_of_Jcell_eq (fst_mem_E κ t) (fst_mem_E κ' t) hI.1)
    (by omega)

/-! ### Determination -/

/-- The base map raises the depth by at most one on `E'`. -/
theorem depth_gmap_le {x : Base} (hx : x ∈ E) (hne : x ≠ e) : depth (gmap x) ≤ depth x + 1 := by
  by_cases h : IsRm x
  · rw [depth_gmap_of_isRm hx hne h]
  · rw [depth_gmap_of_not_isRm hx hne h]
    omega

/-- Along an orbit in `E'` the depth grows by at most one per step. -/
theorem depth_iterate_le (y : E') (t : ℕ) : depth (gE^[t] y).val ≤ depth y.val + t := by
  induction t with
  | zero => simp only [ne_eq, Function.iterate_zero, id_eq, add_zero, Std.le_refl]
  | succ t ih =>
    rw [Function.iterate_succ_apply', gE_val]
    have := depth_gmap_le (gE^[t] y).property.1 (gE^[t] y).property.2
    omega

/-- **Determination.** The level-`k` cell of the itinerary of a point of depth at most `k`
depends only on its coordinates up to level `3 k`. -/
theorem cell_itinMap_eq {k : ℕ} {y y' : E'} (hd : depth y.val ≤ k)
    (h : ∀ i ≤ 3 * k, y.val.val i = y'.val.val i) :
    cell k (itinMap gE.continuous continuous_obs y) =
      cell k (itinMap gE.continuous continuous_obs y') := by
  funext t
  set x := (gE^[t.val] y).val
  set x' := (gE^[t.val] y').val
  have hxx : ∀ i ≤ 3 * k, x'.val i = x.val i := fun i hi ↦ by
    simp only [x, x', iterate_gE_val, iterate_gmap_apply, h i hi]
  have hdx : depth x ≤ k + t.val := (depth_iterate_le y t.val).trans (by omega)
  have htk := t.isLt
  have hlow : ∀ i ≤ depth x + 1, x'.val i = x.val i := fun i hi ↦ hxx i (by omega)
  have hx := (gE^[t.val] y).property
  have hdep : depth x' = depth x := depth_eq_of_coord_eq hx.1 hx.2 hlow
  have hj : jIdx x' = jIdx x := jIdx_eq_of_coord_eq hx.1 hx.2 hlow
  change (Jcell k (obs (gE^[t.val] y)).fst, (obs (gE^[t.val] y)).snd) =
    (Jcell k (obs (gE^[t.val] y')).fst, (obs (gE^[t.val] y')).snd)
  simp only [obs, obsE]
  change (Jcell k (if jIdx x = deg (depth x) / 2 then e else theta (depth x) x),
      bitOf (depth x) (jIdx x)) =
    (Jcell k (if jIdx x' = deg (depth x') / 2 then e else theta (depth x') x'),
      bitOf (depth x') (jIdx x'))
  rw [hdep, hj]
  refine Prod.ext (Jcell_congr ?_) rfl
  split_ifs
  · rfl
  · rw [theta_apply, theta_apply, hxx (depth x + k) (by omega)]

end TopologyByExample.TreeLike.PeriodicPointFree

end
end
end _Consolidated_009

-- Source: TreeLike/PeriodicPointFree/Observables.lean
section _Consolidated_010

/-!
# Observables on the punctured fibre

This file collects the four parts `Obs1`–`Obs4`: the depth, index and renormalisation on the
punctured fibre `E'`; the phases, bits and the continuous observable `obs`; the itinerary space
`ItinSpace gE obs`, on which the shift has no periodic points (`itinShift_iterate_ne`); and the
cells of the itinerary space, with the determination of the cells of an itinerary by finitely many
coordinates (`cell_itinMap_eq`).

The construction is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

end _Consolidated_010

-- Source: TreeLike/PeriodicPointFree/MincInstance.lean
section _Consolidated_011

/-!
# The continuum `Xm` and its self-map `fm` without periodic points

We instantiate the construction of `MincSpace` with the itinerary space `Hm` of the observable
`obs` along the punctured fibre map `gE`, the shift `rm` on it and the itinerary map `wm`. The
shift has no periodic points (`itinShift_iterate_ne`), so the resulting self-map `fm` of the
compact metrizable space `Xm` has none either (`fm_no_periodic`).

The type `Hm` is a synonym for the itinerary space carrying a compatible metric, so that the
metric does not compete with the uniform structure the itinerary space inherits from the product.

The construction follows P. Minc, *A weakly chainable tree-like continuum without the fixed point
property*, Trans. Amer. Math. Soc. 351 (1999); the fibre `Hm` with its maps `rm`, `wm` is the
agents' own ingredient and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-- The itinerary space of the observable, as the fibre of the construction. -/
def Hm : Type := ItinSpace gE obs

/-- The topology of `Hm`, that of the itinerary space. -/
instance : TopologicalSpace Hm := inferInstanceAs (TopologicalSpace (ItinSpace gE obs))

/-- `Hm` is metrizable. -/
instance : TopologicalSpace.MetrizableSpace Hm :=
  inferInstanceAs (TopologicalSpace.MetrizableSpace (ItinSpace gE obs))

/-- A metric on `Hm` compatible with its topology. -/
instance : MetricSpace Hm := TopologicalSpace.metrizableSpaceMetric Hm

/-- `Hm` is compact. -/
instance : CompactSpace Hm := inferInstanceAs (CompactSpace (ItinSpace gE obs))

/-- `Hm` is nonempty. -/
instance : Nonempty Hm := inferInstanceAs (Nonempty (ItinSpace gE obs))

/-- The shift on `Hm`. -/
def rm : C(Hm, Hm) := itinShift gE obs

/-- The itinerary map into `Hm`. -/
def wm : C({y : Base // y ∈ E ∧ y ≠ e}, Hm) := itinMap gE.continuous continuous_obs

/-- The shift intertwines the itinerary map with the base map. -/
theorem rm_wm (y : {y : Base // y ∈ E ∧ y ≠ e}) (hy : gmap y.val ∈ E ∧ gmap y.val ≠ e) :
    rm (wm y) = wm ⟨gmap y.val, hy⟩ :=
  itinShift_comp_itinMap gE.continuous continuous_obs y

/-- The continuum of the construction. -/
abbrev Xm : Type := X wm

/-- The self-map of `Xm`. -/
def fm : C(Xm, Xm) := fbar rm wm rm_wm

/-- The self-map `fm` has no periodic points. -/
theorem fm_no_periodic : ∀ n, 0 < n → ∀ x : Xm, fm^[n] x ≠ x :=
  fbar_no_periodic rm wm rm_wm fun _ hn z ↦ itinShift_iterate_ne hn z

end TopologyByExample.TreeLike.PeriodicPointFree

end
end
end _Consolidated_011

-- Source: TreeLike/PeriodicPointFree/TreeMaps2.lean
section _Consolidated_012

/-!
# The level-`k` chains of stars

For each `k` we build the chain of stars `tmD k` approximating the construction at level `k`. Its
laps are the laps of the composite fold of degree `N L` at the level `L = tmL k = 3 (k + 1)`, its
cells are the level-`(k + 1)` cells of the itinerary space, the E-pair `t` is merged when
`N (k + 2)` divides `t`, and a non-merged E-pair glues the cell of the itinerary of any end point
lying over it (`tmGamma`, well defined by the determination of cells, `tmGamma_spec`).

We also record the arithmetic of ends: at level `i`, `N i` times the coordinate of the end
`eEnd a` is `2 ((m + 1) / 2)` and that of the end `dEnd a` is `2 (m / 2) + 1`, where `m` is the lap
of `a`; and a thread whose level-`L` coordinate is `2 u / N L` vanishes at level `j ≤ L` exactly
when `N j` divides `u`.

The tree maps follow P. Minc, *A weakly chainable tree-like continuum without the fixed point
property*, Trans. Amer. Math. Soc. 351 (1999), §4, in a simplified form; the simplification is the
agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Fold arithmetic -/

/-- The fold is invariant under translation by even integers. -/
theorem tm_fold_add_two_mul_int (y : ℝ) (j : ℤ) : fold (y + 2 * j) = fold y := by
  apply fold_eq_of_cos_eq
  rw [show Real.pi * (y + 2 * j) = Real.pi * y + j * (2 * Real.pi) by ring,
    Real.cos_add_int_mul_two_pi]

/-- The total degrees divide each other. -/
theorem tm_N_dvd_N {i j : ℕ} (h : i ≤ j) : N i ∣ N j := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [N_add]
  exact dvd_mul_right _ _

/-- The total degrees above level `0` are at least `2`. -/
theorem tm_two_le_N_succ (i : ℕ) : 2 ≤ N (i + 1) := by
  have h1 := N_pos_arcs i
  have h2 : 2 ≤ deg i := Nat.le_of_dvd (deg_pos i) (two_dvd_deg i)
  change 2 ≤ N i * deg i
  nlinarith

/-- A thread whose level-`(j + d)` coordinate is `2 u / N (j + d)` vanishes at level `j` exactly
when `N j` divides `u`. -/
theorem tm_coord_eq_zero_iff {x : Base} {j d u : ℕ}
    (h : (N (j + d) : ℝ) * (x.val (j + d) : ℝ) = 2 * u) : (x.val j : ℝ) = 0 ↔ N j ∣ u := by
  have hx : (x.val j : ℝ) = fold (Nrel j d * (x.val (j + d) : ℝ)) :=
    congrArg Subtype.val (coord_eq_gfold_Nrel x j d)
  have hN : (N j : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs j).ne'
  have hR : (Nrel j d : ℝ) * (x.val (j + d) : ℝ) = 2 * u / N j := by
    rw [N_add, Nat.cast_mul] at h
    field_simp
    linarith
  rw [hx, hR, fold_eq_zero_iff]
  constructor
  · rintro ⟨i, hi⟩
    have hi' : (u : ℝ) = N j * i := by
      field_simp at hi
      linarith
    exact Int.natCast_dvd_natCast.mp ⟨i, by exact_mod_cast hi'⟩
  · rintro ⟨q, rfl⟩
    exact ⟨q, by push_cast; field_simp⟩

/-- Two threads whose level-`(j + d)` coordinates are symmetric about `2 u / N (j + d)`, where
`N j` divides `u`, agree at level `j`. -/
theorem tm_coord_eq_of_add {x x' : Base} {j d u : ℕ}
    (h : (N (j + d) : ℝ) * ((x.val (j + d) : ℝ) + (x'.val (j + d) : ℝ)) = 4 * u)
    (hu : N j ∣ u) : x.val j = x'.val j := by
  apply Subtype.ext
  have hx : (x.val j : ℝ) = fold (Nrel j d * (x.val (j + d) : ℝ)) :=
    congrArg Subtype.val (coord_eq_gfold_Nrel x j d)
  have hx' : (x'.val j : ℝ) = fold (Nrel j d * (x'.val (j + d) : ℝ)) :=
    congrArg Subtype.val (coord_eq_gfold_Nrel x' j d)
  obtain ⟨q, rfl⟩ := hu
  have hN : (N j : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs j).ne'
  have hR : (Nrel j d : ℝ) * (x'.val (j + d) : ℝ) =
      -(Nrel j d * (x.val (j + d) : ℝ)) + 2 * ((2 * q : ℕ) : ℤ) := by
    rw [N_add, Nat.cast_mul] at h
    push_cast at h ⊢
    have : (N j : ℝ) * (Nrel j d * (x.val (j + d) : ℝ) + Nrel j d * (x'.val (j + d) : ℝ)) =
        N j * (4 * q) := by linarith
    have := mul_left_cancel₀ hN this
    linarith
  rw [hx, hx', hR, tm_fold_add_two_mul_int, fold_neg]

/-! ### Ends of arcs at a level -/

/-- `N i` times the level-`i` coordinate of the end `eEnd a` is twice the E-pair index
`(m + 1) / 2` of the lap `m` of `a`. -/
theorem tm_mul_eEnd_coord (a : A) (i : ℕ) :
    (N i : ℝ) * ((eEnd a).val i : ℝ) = 2 * (((lapIdx a i + 1) / 2 : ℕ) : ℝ) := by
  rw [eEnd_coord, mul_lapPoint (N_pos_arcs i)]
  obtain ⟨q, hq | hq⟩ := Nat.even_or_odd' (lapIdx a i)
  · rw [hq, show (2 * q + 1) / 2 = q by omega, pow_mul]
    push_cast
    ring
  · rw [hq, show (2 * q + 1 + 1) / 2 = q + 1 by omega, pow_succ, pow_mul]
    push_cast
    ring

/-- `N i` times the level-`i` coordinate of the end `dEnd a` is `2 (m / 2) + 1`, where `m` is the
lap of `a`. -/
theorem tm_mul_dEnd_coord (a : A) (i : ℕ) :
    (N i : ℝ) * ((dEnd a).val i : ℝ) = 2 * ((lapIdx a i / 2 : ℕ) : ℝ) + 1 := by
  rw [dEnd, arc_coord, mul_lapPoint (N_pos_arcs i)]
  obtain ⟨q, hq | hq⟩ := Nat.even_or_odd' (lapIdx a i)
  · rw [hq, show 2 * q / 2 = q by omega, pow_mul]
    push_cast
    ring
  · rw [hq, show (2 * q + 1) / 2 = q by omega, pow_succ, pow_mul]
    push_cast
    ring

/-- Two ends `eEnd` agree at level `i` iff the laps at level `i` have the same E-pair index. -/
theorem tm_eEnd_coord_eq_iff {a a' : A} {i : ℕ} :
    (eEnd a).val i = (eEnd a').val i ↔ (lapIdx a i + 1) / 2 = (lapIdx a' i + 1) / 2 := by
  have hN : (N i : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs i).ne'
  have h := tm_mul_eEnd_coord a i
  have h' := tm_mul_eEnd_coord a' i
  constructor
  · intro he
    rw [he, h'] at h
    exact_mod_cast (mul_left_cancel₀ two_ne_zero h).symm
  · intro he
    apply Subtype.ext
    rw [he] at h
    exact mul_left_cancel₀ hN (h.trans h'.symm)

/-- Two ends `dEnd` agree at level `i` iff the laps at level `i` are in the same D-pair. -/
theorem tm_dEnd_coord_eq_iff {a a' : A} {i : ℕ} :
    (dEnd a).val i = (dEnd a').val i ↔ lapIdx a i / 2 = lapIdx a' i / 2 := by
  have hN : (N i : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs i).ne'
  have h := tm_mul_dEnd_coord a i
  have h' := tm_mul_dEnd_coord a' i
  constructor
  · intro he
    rw [he, h'] at h
    have : ((lapIdx a' i / 2 : ℕ) : ℝ) = (lapIdx a i / 2 : ℕ) := by linarith
    exact_mod_cast this.symm
  · intro he
    apply Subtype.ext
    rw [he] at h
    exact mul_left_cancel₀ hN (h.trans h'.symm)

/-- Equal coordinates give equal laps. -/
theorem tm_lapIdx_eq_of_coord_eq {a a' : A} {i : ℕ} (h : (a : Base).val i = (a' : Base).val i) :
    lapIdx a i = lapIdx a' i := by
  unfold lapIdx
  rw [h]

/-- Equal laps give equal coordinates. -/
theorem tm_coord_eq_of_lapIdx_eq {a a' : A} {i : ℕ} (h : lapIdx a i = lapIdx a' i) :
    (a : Base).val i = (a' : Base).val i :=
  Subtype.ext (by rw [coord_eq_lapPoint a.property, coord_eq_lapPoint a'.property, h])

/-! ### Threads with a prescribed lap -/

/-- Every lap at level `i` is the lap of a thread of `A`. -/
theorem tm_exists_lapIdx {i m : ℕ} (hm : m < N i) : ∃ a : A, lapIdx a i = m := by
  have hN := N_pos_arcs i
  let v : unitInterval :=
    ⟨lapPoint (N i) m (1 / 2), lapPoint_mem_unitInterval hN hm ⟨by norm_num, by norm_num⟩⟩
  obtain ⟨x, hx⟩ := surjective_projection (X := fun _ : ℕ ↦ unitInterval) (f := bond)
    (fun n ↦ (gfold_surjective (deg_pos n) : Function.Surjective (bond n))) i v
  have hxi : (x.val i : ℝ) = lapPoint (N i) m (1 / 2) := congrArg Subtype.val hx
  have hA : x ∈ A := by
    have h0 := congrArg Subtype.val (coord_zero_eq_gfold x i)
    rw [coe_gfold, hxi, fold_mul_lapPoint hN m ⟨by norm_num, by norm_num⟩] at h0
    exact h0
  refine ⟨⟨x, hA⟩, ?_⟩
  change ⌊(N i : ℝ) * (x.val i : ℝ)⌋₊ = m
  rw [hxi, mul_lapPoint hN, sub_self, mul_zero, add_zero, Nat.floor_eq_iff (by positivity)]
  constructor <;> linarith

open Classical in
/-- A thread of `A` with lap `m` at level `i` (when `m < N i`). -/
def tmALap (i m : ℕ) : A := if h : m < N i then Classical.choose (tm_exists_lapIdx h) else a0

/-- The lap of `tmALap i m` at level `i` is `m`. -/
theorem lapIdx_tmALap {i m : ℕ} (hm : m < N i) : lapIdx (tmALap i m) i = m := by
  simp only [tmALap, hm, ↓reduceDIte]
  exact Classical.choose_spec (tm_exists_lapIdx hm)

/-- A thread with a nonzero lap is not `a0`. -/
theorem tmALap_ne_a0 {i m : ℕ} (hm : m < N i) (h0 : m ≠ 0) : tmALap i m ≠ a0 := by
  intro h
  have := lapIdx_tmALap hm
  rw [h, lapIdx_a0] at this
  exact h0 this.symm

/-! ### Levels, cells and gluing cells -/

/-- The level of the laps of the `k`-th tree: `3 (k + 1)`. -/
def tmL (k : ℕ) : ℕ := 3 * (k + 1)

/-- The lap level splits as `(k + 2) + (2 k + 1)`. -/
theorem tmL_eq (k : ℕ) : tmL k = k + 2 + (2 * k + 1) := by unfold tmL; ring

/-- The number of D-pairs of the `k`-th tree. -/
def tmNh (k : ℕ) : ℕ := N (tmL k) / 2

/-- There are `N (tmL k)` laps. -/
theorem two_mul_tmNh (k : ℕ) : 2 * tmNh k = N (tmL k) := by
  unfold tmNh
  refine Nat.mul_div_cancel' ?_
  rw [show tmL k = 3 * k + 2 + 1 by unfold tmL; ring]
  exact dvd_mul_of_dvd_right (two_dvd_deg _) _

/-- There is at least one D-pair. -/
theorem one_le_tmNh (k : ℕ) : 1 ≤ tmNh k := by
  have h := two_mul_tmNh k
  have : 2 ≤ N (tmL k) := by
    rw [show tmL k = 3 * k + 2 + 1 by unfold tmL; ring]
    exact tm_two_le_N_succ _
  omega

/-- The itinerary map of the punctured fibre. -/
abbrev tmW : C(E', ItinSpace gE obs) := itinMap gE.continuous continuous_obs

/-- The cells of the `k`-th tree: the level-`(k + 1)` cells of the itinerary space. -/
abbrev tmC (k : ℕ) : Type := Set.range (cell (k + 1))

/-- There are finitely many cells. -/
instance (k : ℕ) : Fintype (tmC k) := Fintype.ofFinite _

/-- There is a cell. -/
instance (k : ℕ) : Nonempty (tmC k) := ⟨⟨_, Classical.arbitrary (ItinSpace gE obs), rfl⟩⟩

/-- The cell of a point of the itinerary space in the `k`-th tree. -/
def tmCellOf (k : ℕ) (z : ItinSpace gE obs) : tmC k := ⟨cell (k + 1) z, z, rfl⟩

/-- The cells are continuous. -/
theorem continuous_tmCellOf (k : ℕ) : Continuous (tmCellOf k) :=
  (continuous_cell (k + 1)).subtype_mk _

/-- The cells of the `(k + 1)`-th tree determine those of the `k`-th tree. -/
theorem tmCellOf_eq_of_succ {k : ℕ} {z z' : ItinSpace gE obs}
    (h : tmCellOf (k + 1) z = tmCellOf (k + 1) z') : tmCellOf k z = tmCellOf k z' :=
  Subtype.ext (cell_eq_of_cell_succ_eq (congrArg Subtype.val h))

/-- The gluing cell of the E-pair `u` of the `k`-th tree: the cell of the itinerary of the end of
the arc through a thread whose lap at level `tmL k` is `2 u`. -/
def tmGamma (k u : ℕ) : tmC k :=
  if h : 1 ≤ u ∧ 2 * u < N (tmL k) then
    tmCellOf k (tmW ⟨eEnd (tmALap (tmL k) (2 * u)), eEnd_mem_E _,
      eEnd_ne_e (tmALap_ne_a0 h.2 (by omega))⟩)
  else Classical.arbitrary _

/-- A thread with a nonzero coordinate above level `ℓ` has depth at most `ℓ`. -/
theorem tm_depth_le {x : Base} {ℓ : ℕ} (h : (x.val (ℓ + 1) : ℝ) ≠ 0) : depth x ≤ ℓ := by
  have hex : ∃ ℓ : ℕ, (x.val (ℓ + 1) : ℝ) ≠ 0 := ⟨ℓ, h⟩
  simp only [depth, hex, ↓reduceDIte]
  exact Nat.find_min' hex h

/-- **Gluing cells.** For a non-merged E-pair `u`, every point of the punctured fibre lying over
the E-point `2 u / N (tmL k)` has cell `tmGamma k u`. -/
theorem tmGamma_spec {k u : ℕ} (h1 : 1 ≤ u) (h2 : u < tmNh k) (hu : ¬ N (k + 2) ∣ u) (y : E')
    (hy : (N (tmL k) : ℝ) * (y.val.val (tmL k) : ℝ) = 2 * u) :
    tmGamma k u = tmCellOf k (tmW y) := by
  have h2' : 2 * u < N (tmL k) := by rw [← two_mul_tmNh]; omega
  have hc : 1 ≤ u ∧ 2 * u < N (tmL k) := ⟨h1, h2'⟩
  simp only [tmGamma, hc, and_self, ↓reduceDIte]
  apply Subtype.ext
  refine (cell_itinMap_eq ?_ ?_).symm
  · apply tm_depth_le
    intro h0
    rw [tmL_eq] at hy
    exact hu ((tm_coord_eq_zero_iff hy).mp h0)
  · intro i hi
    refine coord_eq_of_le ?_ (show i ≤ tmL k from hi)
    apply Subtype.ext
    have hN : (N (tmL k) : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs _).ne'
    refine mul_left_cancel₀ hN (hy.trans ?_)
    change 2 * (u : ℝ) = N (tmL k) * ((eEnd (tmALap (tmL k) (2 * u))).val (tmL k) : ℝ)
    rw [tm_mul_eEnd_coord, lapIdx_tmALap h2', show (2 * u + 1) / 2 = u by omega]

/-! ### The chains of stars -/

/-- The E-pair `t` of the `k`-th tree is merged when `N (k + 2)` divides it. -/
def tmMerged (k t : ℕ) : Prop := N (k + 2) ∣ t ∧ 1 ≤ t ∧ t < tmNh k

/-- The chain of stars of the `k`-th tree. -/
def tmD (k : ℕ) : StarChainData (tmC k) where
  Nh := tmNh k
  one_le_Nh := one_le_tmNh k
  merged := tmMerged k
  decMerged := fun _ ↦ inferInstanceAs (Decidable (_ ∧ _ ∧ _))
  merged_bounds := fun t ht ↦ by
    obtain ⟨hd, h1, h2⟩ := ht
    have := tm_two_le_N_succ (k + 1)
    exact ⟨(this.trans (Nat.le_of_dvd h1 hd)), h2⟩
  not_merged_succ := fun t ht ht' ↦ by
    have h := (Nat.dvd_add_right ht.1).mp ht'.1
    have : 2 ≤ N (k + 2) := tm_two_le_N_succ (k + 1)
    have := Nat.le_of_dvd one_pos h
    omega
  γ := tmGamma k

/-- The number of D-pairs of `tmD k`. -/
theorem tmD_Nh (k : ℕ) : (tmD k).Nh = tmNh k := rfl

/-- Mergedness in `tmD k`. -/
theorem tmD_merged (k t : ℕ) : (tmD k).merged t ↔ N (k + 2) ∣ t ∧ 1 ≤ t ∧ t < tmNh k := Iff.rfl

/-- The gluing cells of `tmD k`. -/
theorem tmD_γ (k t : ℕ) : (tmD k).γ t = tmGamma k t := rfl

/-- The lap of a thread of `A` in the `k`-th tree. -/
def tmLap (k : ℕ) (a : A) : Fin (2 * (tmD k).Nh) :=
  ⟨lapIdx a (tmL k), by rw [tmD_Nh, two_mul_tmNh]; exact lapIdx_lt a.property _⟩

/-- The value of `tmLap`. -/
@[simp] theorem tmLap_val (k : ℕ) (a : A) : (tmLap k a : ℕ) = lapIdx a (tmL k) := rfl

/-- Laps are continuous. -/
theorem continuous_tmLap (k : ℕ) : Continuous (tmLap k) :=
  continuous_of_eventually_eq fun a ↦ by
    filter_upwards [(isLocallyConstant_lapIdx (tmL k)).eventually_eq a] with b hb
    exact Fin.ext hb

/-! ### E-pairs at a level -/

/-- If two ends agree at level `tmL k`, the laps are equal or form an E-pair `u` of the `k`-th
tree, over the E-point `2 u / N (tmL k)`. -/
theorem tm_lap_cases_of_eEnd {k : ℕ} {a a' : A}
    (h : (eEnd a).val (tmL k) = (eEnd a').val (tmL k)) :
    tmLap k a = tmLap k a' ∨ ∃ u, 1 ≤ u ∧ u < tmNh k ∧
      (((tmLap k a : ℕ) = 2 * u - 1 ∧ (tmLap k a' : ℕ) = 2 * u) ∨
        ((tmLap k a : ℕ) = 2 * u ∧ (tmLap k a' : ℕ) = 2 * u - 1)) ∧
      (N (tmL k) : ℝ) * ((eEnd a).val (tmL k) : ℝ) = 2 * u := by
  have he := tm_eEnd_coord_eq_iff.mp h
  have hlt : lapIdx a (tmL k) < 2 * tmNh k := (tmLap k a).isLt
  have hlt' : lapIdx a' (tmL k) < 2 * tmNh k := (tmLap k a').isLt
  simp only [tmLap_val]
  by_cases heq : lapIdx a (tmL k) = lapIdx a' (tmL k)
  · exact Or.inl (Fin.ext heq)
  · refine Or.inr ⟨(lapIdx a (tmL k) + 1) / 2, by omega, by omega, by omega, ?_⟩
    rw [tm_mul_eEnd_coord]

/-- An E-pair of the `k`-th tree over an E-point at which the thread vanishes at level `k + 2` is
merged. -/
theorem tmMerged_of_coord {k u : ℕ} {x : Base} (h1 : 1 ≤ u) (h2 : u < tmNh k)
    (hx : (N (tmL k) : ℝ) * (x.val (tmL k) : ℝ) = 2 * u) (h0 : (x.val (k + 2) : ℝ) = 0) :
    (tmD k).merged u := by
  rw [tmL_eq] at hx
  exact ⟨(tm_coord_eq_zero_iff hx).mp h0, h1, h2⟩

/-- The laps of `a` and `a'` in the `k`-th tree are equal or form a merged E-pair. -/
def TmLapRel (k : ℕ) (a a' : A) : Prop :=
  tmLap k a = tmLap k a' ∨ ∃ t, (tmD k).merged t ∧
    (((tmLap k a : ℕ) = 2 * t - 1 ∧ (tmLap k a' : ℕ) = 2 * t) ∨
      ((tmLap k a : ℕ) = 2 * t ∧ (tmLap k a' : ℕ) = 2 * t - 1))

/-- If two ends agree at level `tmL k` and vanish at level `k + 2`, the laps are related. -/
theorem tmLapRel_of_eEnd {k : ℕ} {a a' : A} (h : (eEnd a).val (tmL k) = (eEnd a').val (tmL k))
    (h0 : ((eEnd a).val (k + 2) : ℝ) = 0) : TmLapRel k a a' := by
  rcases tm_lap_cases_of_eEnd h with h' | ⟨u, h1, h2, hm, hx⟩
  · exact Or.inl h'
  · exact Or.inr ⟨u, tmMerged_of_coord h1 h2 hx h0, hm⟩

/-- Related laps have the same middle vertices. -/
theorem TmLapRel.legMid_eq {k : ℕ} {a a' : A} (h : TmLapRel k a a') (c : tmC k) :
    (tmD k).legMid (tmLap k a) c = (tmD k).legMid (tmLap k a') c := by
  rcases h with h | ⟨t, ht, hm⟩
  · rw [h]
  · exact StarChainData.legMid_eq_legMid_iff.mpr ⟨rfl, Or.inr ⟨t, ht, hm⟩⟩

/-- Related laps have the same base vertices. -/
theorem TmLapRel.legBase_eq {k : ℕ} {a a' : A} (h : TmLapRel k a a') (c : tmC k) :
    (tmD k).legBase (tmLap k a) c = (tmD k).legBase (tmLap k a') c :=
  StarChainData.tm_legBase_eq_of_legMid_eq (h.legMid_eq c)

/-- Related laps have the same centres. -/
theorem TmLapRel.center_eq {k : ℕ} {a a' : A} (h : TmLapRel k a a') :
    (tmD k).center (tmLap k a) = (tmD k).center (tmLap k a') :=
  StarChainData.tm_center_eq_of_legMid_eq (h.legMid_eq (Classical.arbitrary _))

end TopologyByExample.TreeLike.PeriodicPointFree

end
end
end _Consolidated_012

-- Source: TreeLike/PeriodicPointFree/TreeMaps3.lean
section _Consolidated_013

/-!
# The tree maps

On the parameter space `tmP = H × [0, 1] × A` (with `H` the itinerary space) we define the maps
`σt k : tmP → tmT k` onto the realizations of the level-`k` chains of stars: the point `(z, s, a)`
goes to the point at parameter `s` of the leg of `tmT k` given by the lap of `a` and the cell of
`z`. These maps are continuous and surjective, respect the identifications of the continuum built
from `tmP` (`σt_eq_of_dEnd`, `σt_eq_of_eEnd`), and each determines the previous one (`σt_mono`).

The tree maps follow P. Minc, *A weakly chainable tree-like continuum without the fixed point
property*, Trans. Amer. Math. Soc. 351 (1999), §4, in a simplified form; the simplification is the
agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### The maps -/

/-- The parameter space of the construction. -/
abbrev tmP : Type := ItinSpace gE obs × unitInterval × A

/-- The `k`-th tree: the realization of the chain of stars `tmD k`. -/
abbrev tmT (k : ℕ) : Type := Realization (tmD k).graph

/-- The `k`-th tree has tree covers refining its finite open covers. -/
theorem tmT_hasTreeCovers (k : ℕ) : HasTreeCovers (tmT k) :=
  hasTreeCovers_realization (tmD k).isTree

/-- The `k`-th tree map: `(z, s, a)` goes to the point at parameter `s` of the leg of the lap of `a`
and the cell of `z`. -/
def σt (k : ℕ) : C(tmP, tmT k) where
  toFun p := ⟨(tmD k).tmLegPt (tmLap k p.2.2) (tmCellOf k p.1) p.2.1,
    StarChainData.tmLegPt_mem _ _ p.2.1.property⟩
  continuous_toFun := by
    let F : (Fin (2 * (tmD k).Nh) × tmC k) × ℝ → ((tmD k).Vert → ℝ) :=
      fun q ↦ (tmD k).tmLegPt q.1.1 q.1.2 q.2
    have hF : Continuous F := continuous_prod_of_discrete_left.mpr fun q ↦
      StarChainData.tm_continuous_tmLegPt q.1 q.2
    have hg : Continuous fun p : tmP ↦ ((tmLap k p.2.2, tmCellOf k p.1), (p.2.1 : ℝ)) :=
      (((continuous_tmLap k).comp (continuous_snd.comp continuous_snd)).prodMk
        ((continuous_tmCellOf k).comp continuous_fst)).prodMk
        (continuous_subtypeVal.comp (continuous_fst.comp continuous_snd))
    exact (hF.comp hg).subtype_mk _

/-- The underlying point of `σt k p`. -/
theorem coe_σt (k : ℕ) (p : tmP) :
    (σt k p : (tmD k).Vert → ℝ) = (tmD k).tmLegPt (tmLap k p.2.2) (tmCellOf k p.1) p.2.1 := rfl

/-- Two points have the same image under `σt k` iff their parameters agree and, according to the
parameter, the base vertices, middle vertices or centres of their legs agree. -/
theorem σt_eq_iff {k : ℕ} {p p' : tmP} : σt k p = σt k p' ↔ p.2.1 = p'.2.1 ∧
    ((p.2.1 : ℝ) = 0 → (tmD k).legBase (tmLap k p.2.2) (tmCellOf k p.1) =
      (tmD k).legBase (tmLap k p'.2.2) (tmCellOf k p'.1)) ∧
    (0 < (p.2.1 : ℝ) → (p.2.1 : ℝ) < 1 → (tmD k).legMid (tmLap k p.2.2) (tmCellOf k p.1) =
      (tmD k).legMid (tmLap k p'.2.2) (tmCellOf k p'.1)) ∧
    ((p.2.1 : ℝ) = 1 → (tmD k).center (tmLap k p.2.2) = (tmD k).center (tmLap k p'.2.2)) := by
  rw [Subtype.ext_iff, coe_σt, coe_σt, StarChainData.tmLegPt_eq_iff p.2.1.property,
    ← Subtype.ext_iff]

/-! ### Surjectivity -/

/-- The tree maps are surjective. -/
theorem σt_surjective (k : ℕ) : Function.Surjective (σt k) := by
  rintro ⟨x, hx⟩
  obtain ⟨m, c, s, hs, rfl⟩ := StarChainData.exists_tmLegPt hx
  obtain ⟨z, hz⟩ := c.property
  have hm : (m : ℕ) < N (tmL k) := by
    have : (m : ℕ) < 2 * tmNh k := m.isLt
    rwa [two_mul_tmNh] at this
  refine ⟨(z, ⟨s, hs⟩, tmALap (tmL k) m), Subtype.ext ?_⟩
  rw [coe_σt]
  have h1 : tmLap k (tmALap (tmL k) m) = m := Fin.ext (lapIdx_tmALap hm)
  have h2 : tmCellOf k z = c := Subtype.ext hz
  rw [h1, h2]

/-! ### Respecting the identifications -/

/-- The laps at level `tmL k` lie below those at level `tmL (k + 1)`. -/
theorem tmL_le_succ (k : ℕ) : tmL k ≤ tmL (k + 1) := by unfold tmL; omega

/-- If two ends agree at level `tmL k`, the base vertices on the cell of `z` agree, provided that
`z` has the cell of the itinerary of the end whenever the E-pair is not merged. -/
theorem tm_legBase_eq_of_eEnd {k : ℕ} {a a' : A} {z : ItinSpace gE obs}
    (he : (eEnd a).val (tmL k) = (eEnd a').val (tmL k))
    (hz : ∀ hne : eEnd a ≠ e, ((eEnd a).val (k + 2) : ℝ) ≠ 0 →
      tmCellOf k z = tmCellOf k (tmW ⟨eEnd a, eEnd_mem_E a, hne⟩)) :
    (tmD k).legBase (tmLap k a) (tmCellOf k z) = (tmD k).legBase (tmLap k a') (tmCellOf k z) := by
  rcases tm_lap_cases_of_eEnd he with h | ⟨u, h1, h2, hm, hx⟩
  · rw [h]
  refine StarChainData.legBase_eq_legBase_iff.mpr (Or.inr ⟨rfl, u, h1, hm, ?_⟩)
  by_cases hmu : (tmD k).merged u
  · exact Or.inl hmu
  refine Or.inr ?_
  have hu : ¬ N (k + 2) ∣ u := fun hd ↦ hmu ⟨hd, h1, h2⟩
  have hx' := hx
  rw [tmL_eq] at hx'
  have h0 : ((eEnd a).val (k + 2) : ℝ) ≠ 0 := fun h0 ↦ hu ((tm_coord_eq_zero_iff hx').mp h0)
  have hne : eEnd a ≠ e := fun h ↦ h0 (by rw [h]; rfl)
  rw [tmD_γ, tmGamma_spec h1 h2 hu ⟨eEnd a, eEnd_mem_E a, hne⟩ hx, hz hne h0]

/-- `σt k` identifies the points over a common end `dEnd`. -/
theorem σt_eq_of_dEnd (k : ℕ) {z z' : ItinSpace gE obs} {s s' : unitInterval} {a a' : A}
    (hs : s = 1) (hs' : s' = 1) (hd : dEnd a = dEnd a') : σt k (z, s, a) = σt k (z', s', a') := by
  subst hs hs'
  refine σt_eq_iff.mpr ⟨rfl, fun h ↦ absurd h one_ne_zero, fun _ h ↦ absurd h (lt_irrefl _),
    fun _ ↦ StarChainData.center_eq_of_div_two_eq ?_⟩
  exact tm_dEnd_coord_eq_iff.mp (congrArg (fun x : Base ↦ x.val (tmL k)) hd)

/-- `σt k` identifies the points `(z, 0, a)` and `(z, 0, a')` over a common end `eEnd a = eEnd a'`
when `z` is the itinerary of that end. -/
theorem σt_eq_of_eEnd (k : ℕ) {z z' : ItinSpace gE obs} {s s' : unitInterval} {a a' : A}
    (hs : s = 0) (hs' : s' = 0) (hz : z = z') (he : eEnd a = eEnd a') (ha : a ≠ a0)
    (hw : z = tmW ⟨eEnd a, eEnd_mem_E a, eEnd_ne_e ha⟩) : σt k (z, s, a) = σt k (z', s', a') := by
  subst hs hs' hz
  refine σt_eq_iff.mpr ⟨rfl, fun _ ↦ ?_, fun h ↦ absurd h (lt_irrefl _),
    fun h ↦ absurd h zero_ne_one⟩
  refine tm_legBase_eq_of_eEnd (congrArg (fun x : Base ↦ x.val (tmL k)) he) fun hne _ ↦ ?_
  rw [hw]

/-! ### Monotonicity -/

/-- Equal laps at level `tmL (k + 1)` give equal laps at level `tmL k`. -/
theorem tmLap_eq_of_succ {k : ℕ} {a a' : A} (h : tmLap (k + 1) a = tmLap (k + 1) a') :
    tmLap k a = tmLap k a' := by
  apply Fin.ext
  simp only [tmLap_val]
  exact tm_lapIdx_eq_of_coord_eq
    (coord_eq_of_le (tm_coord_eq_of_lapIdx_eq (congrArg Fin.val h)) (tmL_le_succ k))

/-- A thread over an E-point `2 t / N (tmL (k + 1))` with `N (k + 3) ∣ t` vanishes at level
`k + 2`. -/
theorem tm_coord_eq_zero_of_succ {x : Base} {k t : ℕ}
    (hx : (N (tmL (k + 1)) : ℝ) * (x.val (tmL (k + 1)) : ℝ) = 2 * t) (hd : N (k + 3) ∣ t) :
    (x.val (k + 2) : ℝ) = 0 := by
  rw [show tmL (k + 1) = k + 2 + (2 * k + 4) by unfold tmL; ring] at hx
  exact (tm_coord_eq_zero_iff hx).mpr ((tm_N_dvd_N (by omega)).trans hd)

/-- A merged E-pair of the `(k + 1)`-th tree gives related laps in the `k`-th tree. -/
theorem tmLapRel_of_merged_succ {k t : ℕ} {a a' : A} (ht : (tmD (k + 1)).merged t)
    (hm : ((tmLap (k + 1) a : ℕ) = 2 * t - 1 ∧ (tmLap (k + 1) a' : ℕ) = 2 * t) ∨
      ((tmLap (k + 1) a : ℕ) = 2 * t ∧ (tmLap (k + 1) a' : ℕ) = 2 * t - 1)) :
    TmLapRel k a a' := by
  obtain ⟨hd, h1, -⟩ := ht
  simp only [tmLap_val] at hm
  have hp : (lapIdx a (tmL (k + 1)) + 1) / 2 = t := by omega
  have hp' : (lapIdx a' (tmL (k + 1)) + 1) / 2 = t := by omega
  refine tmLapRel_of_eEnd (coord_eq_of_le (tm_eEnd_coord_eq_iff.mpr (hp.trans hp'.symm))
    (tmL_le_succ k)) (tm_coord_eq_zero_of_succ (t := t) ?_ hd)
  rw [tm_mul_eEnd_coord, hp]

/-- Middle vertices of the `(k + 1)`-th tree determine those of the `k`-th tree. -/
theorem tm_legMid_mono {k : ℕ} {a a' : A} {z z' : ItinSpace gE obs}
    (h : (tmD (k + 1)).legMid (tmLap (k + 1) a) (tmCellOf (k + 1) z) =
      (tmD (k + 1)).legMid (tmLap (k + 1) a') (tmCellOf (k + 1) z')) :
    (tmD k).legMid (tmLap k a) (tmCellOf k z) = (tmD k).legMid (tmLap k a') (tmCellOf k z') := by
  obtain ⟨hc, hm | ⟨t, ht, hm⟩⟩ := StarChainData.legMid_eq_legMid_iff.mp h
  · rw [tmCellOf_eq_of_succ hc, tmLap_eq_of_succ hm]
  · rw [tmCellOf_eq_of_succ hc]
    exact (tmLapRel_of_merged_succ ht hm).legMid_eq _

/-- Base vertices of the `(k + 1)`-th tree determine those of the `k`-th tree. -/
theorem tm_legBase_mono {k : ℕ} {a a' : A} {z z' : ItinSpace gE obs}
    (h : (tmD (k + 1)).legBase (tmLap (k + 1) a) (tmCellOf (k + 1) z) =
      (tmD (k + 1)).legBase (tmLap (k + 1) a') (tmCellOf (k + 1) z')) :
    (tmD k).legBase (tmLap k a) (tmCellOf k z) =
      (tmD k).legBase (tmLap k a') (tmCellOf k z') := by
  rcases StarChainData.legBase_eq_legBase_iff.mp h with ⟨hm, hc⟩ | ⟨hc, t, h1, hm, hγ⟩
  · rw [tmCellOf_eq_of_succ hc, tmLap_eq_of_succ hm]
  rw [← tmCellOf_eq_of_succ (k := k) hc]
  by_cases hmt : (tmD (k + 1)).merged t
  · exact (tmLapRel_of_merged_succ hmt hm).legBase_eq _
  have hγ' : tmCellOf (k + 1) z = tmGamma (k + 1) t := by
    rcases hγ with hγ | hγ
    · exact absurd hγ hmt
    · exact hγ
  have h2 : t < tmNh (k + 1) := by
    have : lapIdx a (tmL (k + 1)) < 2 * tmNh (k + 1) := (tmLap (k + 1) a).isLt
    have : lapIdx a' (tmL (k + 1)) < 2 * tmNh (k + 1) := (tmLap (k + 1) a').isLt
    simp only [tmLap_val] at hm
    omega
  simp only [tmLap_val] at hm
  have hp : (lapIdx a (tmL (k + 1)) + 1) / 2 = t := by omega
  have hp' : (lapIdx a' (tmL (k + 1)) + 1) / 2 = t := by omega
  have hx : (N (tmL (k + 1)) : ℝ) * ((eEnd a).val (tmL (k + 1)) : ℝ) = 2 * t := by
    rw [tm_mul_eEnd_coord, hp]
  refine tm_legBase_eq_of_eEnd (coord_eq_of_le (tm_eEnd_coord_eq_iff.mpr (hp.trans hp'.symm))
    (tmL_le_succ k)) fun hne _ ↦ tmCellOf_eq_of_succ ?_
  rw [hγ']
  exact tmGamma_spec h1 h2 (fun hd ↦ hmt ⟨hd, h1, h2⟩) _ hx

/-- The centres of the `k`-th tree agree on two laps straddling a merged E-pair of the
`(k + 1)`-th tree. -/
theorem tm_center_straddle {k t : ℕ} {a a' : A} (ht : (tmD (k + 1)).merged t)
    (h1 : lapIdx a (tmL (k + 1)) / 2 = t - 1) (h2 : lapIdx a' (tmL (k + 1)) / 2 = t) :
    (tmD k).center (tmLap k a) = (tmD k).center (tmLap k a') := by
  obtain ⟨hd, ht1, ht2⟩ := ht
  have hlt : 2 * t < N (tmL (k + 1)) := by rw [← two_mul_tmNh]; omega
  set b := tmALap (tmL (k + 1)) (2 * t - 1)
  set b' := tmALap (tmL (k + 1)) (2 * t)
  have hb : lapIdx b (tmL (k + 1)) = 2 * t - 1 := lapIdx_tmALap (by omega)
  have hb' : lapIdx b' (tmL (k + 1)) = 2 * t := lapIdx_tmALap hlt
  have hdown : ∀ x y : A, lapIdx x (tmL (k + 1)) / 2 = lapIdx y (tmL (k + 1)) / 2 →
      (tmD k).center (tmLap k x) = (tmD k).center (tmLap k y) := fun x y hxy ↦
    StarChainData.center_eq_of_div_two_eq (tm_dEnd_coord_eq_iff.mp
      (coord_eq_of_le (tm_dEnd_coord_eq_iff.mpr hxy) (tmL_le_succ k)))
  have hab := hdown a b (by rw [hb, h1]; omega)
  have hab' := hdown a' b' (by rw [hb', h2]; omega)
  have hp : (lapIdx b (tmL (k + 1)) + 1) / 2 = t := by omega
  have hp' : (lapIdx b' (tmL (k + 1)) + 1) / 2 = t := by omega
  have hbb : TmLapRel k b b' := by
    refine tmLapRel_of_eEnd (coord_eq_of_le (tm_eEnd_coord_eq_iff.mpr (hp.trans hp'.symm))
      (tmL_le_succ k)) (tm_coord_eq_zero_of_succ (t := t) ?_ hd)
    rw [tm_mul_eEnd_coord, hp]
  rw [hab, hbb.center_eq, hab']

/-- Centres of the `(k + 1)`-th tree determine those of the `k`-th tree. -/
theorem tm_center_mono {k : ℕ} {a a' : A}
    (h : (tmD (k + 1)).center (tmLap (k + 1) a) = (tmD (k + 1)).center (tmLap (k + 1) a')) :
    (tmD k).center (tmLap k a) = (tmD k).center (tmLap k a') := by
  rcases StarChainData.center_eq_center_iff.mp h with hd | ⟨t, ht, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
  · exact StarChainData.center_eq_of_div_two_eq (tm_dEnd_coord_eq_iff.mp
      (coord_eq_of_le (tm_dEnd_coord_eq_iff.mpr hd) (tmL_le_succ k)))
  · exact tm_center_straddle ht h1 h2
  · exact (tm_center_straddle ht h2 h1).symm

/-- **Monotonicity.** The `(k + 1)`-th tree map determines the `k`-th one. -/
theorem σt_mono {k : ℕ} {p p' : tmP} (h : σt (k + 1) p = σt (k + 1) p') : σt k p = σt k p' := by
  obtain ⟨hs, hB, hM, hC⟩ := σt_eq_iff.mp h
  exact σt_eq_iff.mpr ⟨hs, fun h0 ↦ tm_legBase_mono (hB h0),
    fun h0 h1 ↦ tm_legMid_mono (hM h0 h1), fun h1 ↦ tm_center_mono (hC h1)⟩

end TopologyByExample.TreeLike.PeriodicPointFree

end
end
end _Consolidated_013

-- Source: TreeLike/PeriodicPointFree/TreeMaps4.lean
section _Consolidated_014

/-!
# The tree maps separate the continuum

If all the tree maps `σt k` agree on two points `(z, s, a)` and `(z', s', a')` of the parameter
space, then the points are equal, or they are two points over a common end `dEnd a = dEnd a'`
(`s = s' = 1`), or two points `(z, 0, a)`, `(z, 0, a')` over a common end `eEnd a = eEnd a'` with
`z` the itinerary of that end (`σt_sep`). These are exactly the identifications of the continuum
built from the parameter space, so the tree maps descend to maps that together separate its
points.

The parameter is read off each tree. For `0 < s < 1` the middle vertices determine the cells, hence
`z`, and the laps at every level up to merged E-pairs; merged pairs at all large levels would put
both ends at `e`. For `s = 1` the centres determine the end `dEnd` at every level. For `s = 0` the
base vertices determine the cells and the end `eEnd`; when `a ≠ a'` the gluing must eventually be by
bridges, whose cells are those of the itinerary of the end.

The tree maps follow P. Minc, *A weakly chainable tree-like continuum without the fixed point
property*, Trans. Amer. Math. Soc. 351 (1999), §4, in a simplified form; the simplification is the
agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Auxiliary facts -/

/-- Cells at a level determine the cells at all lower levels. -/
theorem tmCellOf_eq_of_le {i j : ℕ} {z z' : ItinSpace gE obs} (h : tmCellOf j z = tmCellOf j z')
    (hij : i ≤ j) : tmCellOf i z = tmCellOf i z' := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hij
  induction d with
  | zero => exact h
  | succ d ih => exact ih (tmCellOf_eq_of_succ h) (by omega)

/-- Points of the itinerary space with the same cells from some level on are equal. -/
theorem tm_eq_of_eventually_tmCellOf {z z' : ItinSpace gE obs} (k0 : ℕ)
    (h : ∀ k, k0 ≤ k → tmCellOf k z = tmCellOf k z') : z = z' := by
  have h' : ∀ k, tmCellOf k z = tmCellOf k z' := fun k ↦
    tmCellOf_eq_of_le (h (max k k0) (le_max_right _ _)) (le_max_left _ _)
  refine eq_of_forall_cell_eq fun k ↦ ?_
  rcases k with _ | k
  · exact cell_eq_of_cell_succ_eq (congrArg Subtype.val (h' 0))
  · exact congrArg Subtype.val (h' k)

/-- Threads agreeing at arbitrarily high levels are equal. -/
theorem tm_base_eq_of_frequently {x x' : Base} (h : ∀ k, ∃ i, k ≤ i ∧ x.val i = x'.val i) :
    x = x' := by
  apply Subtype.ext
  funext j
  obtain ⟨i, hi, hx⟩ := h j
  exact coord_eq_of_le hx hi

/-- Distinct threads of `A` have distinct laps at all large levels. -/
theorem tm_exists_lapIdx_ne {a a' : A} (hne : a ≠ a') :
    ∃ j, ∀ i, j ≤ i → lapIdx a i ≠ lapIdx a' i := by
  by_contra hcon
  push Not at hcon
  apply hne
  apply Subtype.ext
  refine tm_base_eq_of_frequently fun k ↦ ?_
  obtain ⟨i, hi, he⟩ := hcon k
  exact ⟨i, hi, tm_coord_eq_of_lapIdx_eq he⟩

/-- The end of a thread whose lap is in a merged E-pair of the `k`-th tree vanishes at level
`k + 2`. -/
theorem tm_coord_eq_zero_of_merged {k t : ℕ} {a : A} (ht : (tmD k).merged t)
    (hp : (lapIdx a (tmL k) + 1) / 2 = t) : ((eEnd a).val (k + 2) : ℝ) = 0 := by
  have hx : (N (tmL k) : ℝ) * ((eEnd a).val (tmL k) : ℝ) = 2 * t := by
    rw [tm_mul_eEnd_coord, hp]
  rw [tmL_eq] at hx
  exact (tm_coord_eq_zero_iff hx).mpr ht.1

/-- The lap level is at least `k + 2`. -/
theorem le_tmL (k : ℕ) : k + 2 ≤ tmL k := by unfold tmL; omega

/-! ### Separation -/

/-- On the open legs, the tree maps separate the points of the parameter space. -/
theorem tm_sep_mid {z z' : ItinSpace gE obs} {s : unitInterval} {a a' : A}
    (h0 : 0 < (s : ℝ)) (h1 : (s : ℝ) < 1) (h : ∀ k, σt k (z, s, a) = σt k (z', s, a')) :
    z = z' ∧ a = a' := by
  have hM : ∀ k, (tmD k).legMid (tmLap k a) (tmCellOf k z) =
      (tmD k).legMid (tmLap k a') (tmCellOf k z') := fun k ↦ (σt_eq_iff.mp (h k)).2.2.1 h0 h1
  refine ⟨tm_eq_of_eventually_tmCellOf 0 fun k _ ↦
    (StarChainData.legMid_eq_legMid_iff.mp (hM k)).1, ?_⟩
  by_contra hne
  obtain ⟨j, hj⟩ := tm_exists_lapIdx_ne hne
  have hzero : ∀ k, j ≤ k →
      ((eEnd a).val (k + 2) : ℝ) = 0 ∧ ((eEnd a').val (k + 2) : ℝ) = 0 := by
    intro k hk
    have hlap := hj (tmL k) (hk.trans ((Nat.le_add_right k 2).trans (le_tmL k)))
    rcases (StarChainData.legMid_eq_legMid_iff.mp (hM k)).2 with he | ⟨t, ht, hm⟩
    · exact absurd (congrArg Fin.val he) hlap
    · simp only [tmLap_val] at hm
      exact ⟨tm_coord_eq_zero_of_merged ht (by omega), tm_coord_eq_zero_of_merged ht (by omega)⟩
  have hea : eEnd a = e := eq_e_of_coord_eq_zero (j + 2) fun i hi ↦ by
    simpa only [Icc.coe_eq_zero, show i - 2 + 2 = i by omega] using (hzero (i - 2) (by omega)).1
  have hea' : eEnd a' = e := eq_e_of_coord_eq_zero (j + 2) fun i hi ↦ by
    simpa only [Icc.coe_eq_zero, show i - 2 + 2 = i by omega] using (hzero (i - 2) (by omega)).2
  exact hne ((eEnd_eq_e_iff.mp hea).trans (eEnd_eq_e_iff.mp hea').symm)

/-- At the centres, the tree maps determine the end `dEnd`. -/
theorem tm_sep_one {z z' : ItinSpace gE obs} {s : unitInterval} {a a' : A} (hs : (s : ℝ) = 1)
    (h : ∀ k, σt k (z, s, a) = σt k (z', s, a')) : dEnd a = dEnd a' := by
  refine tm_base_eq_of_frequently fun k ↦ ⟨k + 2, by omega, ?_⟩
  have hC := (σt_eq_iff.mp (h k)).2.2.2 hs
  have hle := le_tmL k
  rcases StarChainData.center_eq_center_iff.mp hC with hd | ⟨t, ht, hm⟩
  · exact coord_eq_of_le (tm_dEnd_coord_eq_iff.mpr hd) hle
  · simp only [tmLap_val] at hm
    obtain ⟨hdv, h1, -⟩ := ht
    have hsum : (N (k + 2 + (2 * k + 1)) : ℝ) *
        (((dEnd a).val (k + 2 + (2 * k + 1)) : ℝ) + ((dEnd a').val (k + 2 + (2 * k + 1)) : ℝ)) =
        4 * t := by
      rw [← tmL_eq, mul_add, tm_mul_dEnd_coord, tm_mul_dEnd_coord]
      have h4 : lapIdx a (tmL k) / 2 + lapIdx a' (tmL k) / 2 + 1 = 2 * t := by omega
      have h4' : ((lapIdx a (tmL k) / 2 : ℕ) : ℝ) + ((lapIdx a' (tmL k) / 2 : ℕ) : ℝ) + 1 =
          2 * t := by exact_mod_cast h4
      linarith
    exact tm_coord_eq_of_add hsum hdv

/-- At the bases, the tree maps determine the cell and the end `eEnd`, and, for distinct threads,
force the point of the itinerary space to be the itinerary of the end. -/
theorem tm_sep_zero {z z' : ItinSpace gE obs} {s : unitInterval} {a a' : A} (hs : (s : ℝ) = 0)
    (h : ∀ k, σt k (z, s, a) = σt k (z', s, a')) :
    z = z' ∧ eEnd a = eEnd a' ∧ (a ≠ a' → ∃ h : a ≠ a0,
      z = tmW ⟨eEnd a, eEnd_mem_E a, eEnd_ne_e h⟩) := by
  have hB : ∀ k, (tmD k).legBase (tmLap k a) (tmCellOf k z) =
      (tmD k).legBase (tmLap k a') (tmCellOf k z') := fun k ↦ (σt_eq_iff.mp (h k)).2.1 hs
  have hc : ∀ k, tmCellOf k z = tmCellOf k z' := fun k ↦ by
    rcases StarChainData.legBase_eq_legBase_iff.mp (hB k) with ⟨-, hc⟩ | ⟨hc, -⟩ <;> exact hc
  have hzz : z = z' := tm_eq_of_eventually_tmCellOf 0 fun k _ ↦ hc k
  subst hzz
  have he : eEnd a = eEnd a' := by
    refine tm_base_eq_of_frequently fun k ↦ ⟨tmL k, (Nat.le_add_right k 2).trans (le_tmL k), ?_⟩
    rcases StarChainData.legBase_eq_legBase_iff.mp (hB k) with ⟨hm, -⟩ | ⟨-, t, h1, hm, -⟩
    · exact tm_eEnd_coord_eq_iff.mpr (by rw [← tmLap_val, ← tmLap_val, hm])
    · simp only [tmLap_val] at hm
      exact tm_eEnd_coord_eq_iff.mpr (by omega)
  refine ⟨rfl, he, fun hne ↦ ?_⟩
  have ha0 : a ≠ a0 := by
    rintro rfl
    apply hne
    rw [eEnd_eq_e_iff.mpr rfl, eq_comm, eEnd_eq_e_iff] at he
    exact he.symm
  refine ⟨ha0, ?_⟩
  obtain ⟨j, hj⟩ := tm_exists_lapIdx_ne hne
  have hy := eEnd_ne_e ha0
  refine tm_eq_of_eventually_tmCellOf (j + i0 (eEnd a)) fun k hk ↦ ?_
  have hlap := hj (tmL k) (by have := le_tmL k; omega)
  have hnz : ((eEnd a).val (k + 2) : ℝ) ≠ 0 :=
    (coord_mem_Ioo_of_i0_le hy (by omega)).1.ne'
  rcases StarChainData.legBase_eq_legBase_iff.mp (hB k) with ⟨hm, -⟩ | ⟨-, t, h1, hm, hmc⟩
  · exact absurd (congrArg Fin.val hm) hlap
  have hlt : lapIdx a (tmL k) < 2 * tmNh k := (tmLap k a).isLt
  have hlt' : lapIdx a' (tmL k) < 2 * tmNh k := (tmLap k a').isLt
  simp only [tmLap_val] at hm
  have hp : (lapIdx a (tmL k) + 1) / 2 = t := by omega
  have h2 : t < tmNh k := by omega
  have hmt : ¬ (tmD k).merged t := fun ht ↦ hnz (tm_coord_eq_zero_of_merged ht hp)
  have hγ : tmCellOf k z = tmGamma k t := by
    rcases hmc with hmc | hmc
    · exact absurd hmc hmt
    · exact hmc
  rw [hγ]
  refine tmGamma_spec h1 h2 (fun hd ↦ hmt ⟨hd, h1, h2⟩) _ ?_
  change (N (tmL k) : ℝ) * ((eEnd a).val (tmL k) : ℝ) = 2 * t
  rw [tm_mul_eEnd_coord, hp]

/-- **Separation.** If all the tree maps agree on two points of the parameter space, the points
are equal or are identified in the continuum: they lie over a common end `dEnd` (at `s = 1`), or
over a common end `eEnd` at `s = 0` with the same point of the itinerary space, which is the
itinerary of that end. -/
theorem σt_sep {z z' : ItinSpace gE obs} {s s' : unitInterval} {a a' : A}
    (h : ∀ k, σt k (z, s, a) = σt k (z', s', a')) :
    (z, s, a) = (z', s', a') ∨ (s = 1 ∧ s' = 1 ∧ dEnd a = dEnd a') ∨
      (s = 0 ∧ s' = 0 ∧ z = z' ∧ a ≠ a' ∧ eEnd a = eEnd a' ∧
        ∃ h : a ≠ a0, z = tmW ⟨eEnd a, eEnd_mem_E a, eEnd_ne_e h⟩) := by
  obtain ⟨hss, -⟩ := σt_eq_iff.mp (h 0)
  change s = s' at hss
  subst hss
  rcases s.property.1.eq_or_lt with h0 | h0
  · have hs0 : s = 0 := Subtype.ext h0.symm
    obtain ⟨rfl, he, hz⟩ := tm_sep_zero h0.symm h
    by_cases haa : a = a'
    · exact Or.inl (by rw [haa])
    · exact Or.inr (Or.inr ⟨hs0, hs0, rfl, haa, he, hz haa⟩)
  rcases s.property.2.lt_or_eq with h1 | h1
  · obtain ⟨rfl, rfl⟩ := tm_sep_mid h0 h1 h
    exact Or.inl rfl
  · have hs1 : s = 1 := Subtype.ext h1
    exact Or.inr (Or.inl ⟨hs1, hs1, tm_sep_one h1 h⟩)

end TopologyByExample.TreeLike.PeriodicPointFree

end
end
end _Consolidated_014

-- Source: TreeLike/PeriodicPointFree/TreeMaps.lean
section _Consolidated_015

/-!
# Tree maps of the construction

This file collects the four parts `TreeMaps1`–`TreeMaps4`. On the parameter space
`tmP = H × [0, 1] × A` (with `H` the itinerary space) we define continuous surjections
`σt k : tmP → tmT k` onto the realizations of finite trees `tmT k` (chains of stars with gluings),
which have tree covers (`tmT_hasTreeCovers`). Each map respects the identifications of the
continuum built from `tmP` (`σt_eq_of_dEnd`, `σt_eq_of_eEnd`), determines the previous one
(`σt_mono`), and together they separate the points of the continuum (`σt_sep`).

The tree maps follow P. Minc, *A weakly chainable tree-like continuum without the fixed point
property*, Trans. Amer. Math. Soc. 351 (1999), §4, in a simplified form; the simplification is the
agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

end _Consolidated_015
