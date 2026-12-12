/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChenCapacity

/-!
# Adding individual points and chains

We adapt the two insertions of Lemma 6.1 in Yuxu Chen's
*A non-sober core-compact meet-continuous dcpo*. At a new stage,
a single choice of letters will exclude all earlier positive points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.Chen

/-- Height zero allows all masks. Other heights have bounded omissions. -/
@[ext] structure Point where
  /-- Height. -/
  h : ℝ
  /-- The letters omitted at each coordinate. -/
  A : Mask
  /-- Height is nonnegative. -/
  low : 0 ≤ h
  /-- No point has height one. -/
  high : h < 1
  /-- Capacity is respected at positive heights. -/
  fits : 0 < h → Fits h A

instance : PartialOrder Point where
  le p q := p.h ≤ q.h ∧ ∀ j, q.A j ⊆ p.A j
  le_refl _ := ⟨le_rfl, fun _ ↦ Finset.Subset.refl _⟩
  le_trans _ _ _ hp hq := ⟨hp.1.trans hq.1, fun j ↦ (hq.2 j).trans (hp.2 j)⟩
  le_antisymm p q hp hq :=
    Point.ext (hp.1.antisymm hq.1) (funext fun j ↦ (hp.2 j).antisymm (hq.2 j) |>.symm)

/-- A point of the full zero layer. -/
def floorPt (A : Mask) : Point := ⟨0, A, le_rfl, zero_lt_one, fun h ↦ (lt_irrefl _ h).elim⟩

/-- A finite initial sequence of masks. -/
abbrev Word := Σ n : ℕ, ∀ j : Fin n, Finset (Letter j.val)

/-- Initial word of a mask. -/
def initWord (A : Mask) (n : ℕ) : Word := ⟨n, fun j ↦ A j.val⟩

/-- A chain converging coordinatewise, eventually matching each finite prefix. -/
structure Approaches (s : ℕ → Point) (p : Point) : Prop where
  /-- Increasing order. -/
  mono : Monotone s
  /-- Upper bound. -/
  le : ∀ n, s n ≤ p
  /-- The heights converge from below. -/
  height : ∀ t < p.h, ∀ᶠ n in atTop, t < (s n).h
  /-- Each coordinate stabilizes. -/
  coord : ∀ j, ∀ᶠ n in atTop, (s n).A j = p.A j

/-- The cut determines where the prefix gives way to the enlarged tail. -/
def Tracks (s : ℕ → Point) (p : Point) (b : Key) : Prop :=
  Approaches s p ∧ ∀ n, (s n).h < p.h ∧ ∃ k ≥ n,
    (∀ j < k, (s n).A j = p.A j) ∧ ∀ j ≥ k, refMask b j ⊆ (s n).A j

/-- Data used to request points and chains. -/
abbrev Request := (ℚ × Word × Key) ⊕ (Stage × ℕ × Key)


/-- A legal request for a single point with the given prefix. -/
def Legal (t : ℝ) (w : Word) (b : Key) : Prop :=
  0 < t ∧ t < 1 ∧ (∀ i : Fin w.1, (w.2 i).card < cap t i.val) ∧
    ∀ j ≥ w.1, (refMask b j).card + 1 < cap t j

/-- A point fulfilling a prefix request. -/
def Matches (p : Point) (t : ℝ) (w : Word) (b : Key) : Prop :=
  p.h = t ∧ (∀ i : Fin w.1, p.A i.val = w.2 i) ∧ ∀ j ≥ w.1, refMask b j ⊆ p.A j

/-- The letters of the escape function are omitted throughout a tail. -/
def Omits (f : ∀ j, Letter j) (p : Point) : Prop := ∀ᶠ j in atTop, f j ∈ p.A j

/-- An admissible singleton request can always be served. -/
theorem seed_for (f : ∀ j, Letter j) {t : ℝ} {w : Word} {b : Key} (h : Legal t w b) :
    ∃ p : Point, Matches p t w b ∧ Omits f p := by
  let A : Mask := fun j ↦ if hj : j < w.1 then w.2 ⟨j, hj⟩ else insert (f j) (refMask b j)
  have ha : Fits t A := by
    intro j
    dsimp [A]
    split
    · exact h.2.2.1 _
    · rename_i hj
      exact (Finset.card_insert_le _ _).trans_lt (h.2.2.2 _ (le_of_not_gt hj))
  refine ⟨⟨t, A, h.1.le, h.2.1, fun _ ↦ ha⟩, ⟨rfl, ?_, ?_⟩, ?_⟩
  · intro i
    simp [A, i.isLt]
  · intro j hj
    change refMask b j ⊆ A j
    simp only [A, hj.not_gt, ↓reduceDIte]
    exact Finset.subset_insert _ _
  · filter_upwards [eventually_ge_atTop w.1] with j hj
    simp [A, hj.not_gt]

/-- Every reference fitting the target height can be added to the tails of a
chain approximating the target point. -/
theorem chain_for (f : ∀ j, Letter j) {p : Point} (hp : 0 < p.h)
    {b : Key} (hb : Fits p.h (refMask b)) :
    ∃ s, Tracks s p b ∧ ∀ n, Omits f (s n) := by
  obtain ⟨u, hu, hr, ht⟩ := exists_seq_strictMono_tendsto' hp
  have hgap (n : ℕ) := eventually_atTop.mp (double (hr n).2 p.high.le)
  choose l hl using hgap
  let k := fun n ↦ max n ((Finset.range (n + 1)).sup l)
  have hk : Monotone k := by
    intro n m h
    exact max_le_max h (Finset.sup_mono (Finset.range_mono (Nat.succ_le_succ h)))
  have hnk (n) : n ≤ k n := le_max_left _ _
  let tail : Mask := fun j ↦ insert (f j) (p.A j ∪ refMask b j)
  let A := fun n j ↦ if j < k n then p.A j else tail j
  have ha (n : ℕ) : Fits (u n) (A n) := by
    intro j
    dsimp [A]
    split
    · exact (p.fits hp j).trans_le (cap_anti (hr n).2.le j)
    · rename_i hj
      have hlk : l n ≤ k n := le_trans (Finset.le_sup (f := l) (Finset.mem_range.mpr
        (Nat.lt_succ_self n))) (le_max_right _ _)
      have hcap := hl n j (hlk.trans (le_of_not_gt hj))
      have h1 := p.fits hp j
      have h2 := hb j
      have h3 := Finset.card_union_le (p.A j) (refMask b j)
      exact lt_of_le_of_lt (Finset.card_insert_le _ _) (by omega)
  let s : ℕ → Point := fun n ↦ ⟨u n, A n, (hr n).1.le,
    (hr n).2.trans p.high, fun _ ↦ ha n⟩
  have hs (j) : p.A j ⊆ tail j :=
    Finset.Subset.trans Finset.subset_union_left (Finset.subset_insert _ _)
  refine ⟨s, ⟨⟨?_, ?_, (tendsto_order.mp ht).1, ?_⟩, ?_⟩, ?_⟩
  · intro n m h
    refine ⟨hu.monotone h, fun j ↦ ?_⟩
    change A m j ⊆ A n j
    have := hk h
    dsimp [A]
    split_ifs <;> first | exact Finset.Subset.refl _ | exact hs j | omega
  · intro n
    refine ⟨(hr n).2.le, fun j ↦ ?_⟩
    change p.A j ⊆ A n j
    dsimp [A]
    split <;> first | exact Finset.Subset.refl _ | exact hs j
  · intro j
    filter_upwards [eventually_gt_atTop j] with n hn
    simp [s, A, hn.trans_le (hnk n)]
  · intro n
    refine ⟨(hr n).2, k n, hnk n, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · simp [s, A, hj]
    · change refMask b j ⊆ A n j
      simp only [A, hj.not_gt, ↓reduceIte]
      exact Finset.Subset.trans Finset.subset_union_right (Finset.subset_insert _ _)
  · intro n
    filter_upwards [eventually_ge_atTop (k n)] with j hj
    simp [s, A, hj.not_gt, tail]

end TopologyByExample.Chen
