/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RandomCoupling

/-!
# Couplings and their refinements

A coupling assigns to each position `j` a level and a letter. It describes the compact set of all
sequences that arise when a letter is chosen for each level, and is multiplied at each position of
that level by the letter of the position. Couplings are ordered by refinement modulo finite sets.
Decreasing sequences of couplings have lower bounds, and each null set of choices can be avoided by
a refinement. The positions are divided into infinitely many columns, and the construction ensures
that all but finitely many levels with positions in a given column have no positions in other
columns.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.RandomTowers

/-- The column of an index. -/
def col (l : ℕ) : ℕ := l.unpair.2

/-- An index is pure if its row number is not less than its column number. -/
def Pure (l : ℕ) : Prop := l.unpair.2 ≤ l.unpair.1

open Classical in
/-- The index in row `i` to which the index `m` is assigned: pure indices in the first columns
remain in their column, and the other ones are collected in the first index that is not pure. -/
noncomputable def merge (i m : ℕ) : ℕ :=
  Nat.pair i (if Pure m ∧ col m ≤ i then col m else i + 1)

theorem merge_lt (i m : ℕ) : merge i m < (i + 2) ^ 2 := by
  refine (Nat.pair_lt_max_add_one_sq _ _).trans_le (Nat.pow_le_pow_left ?_ 2)
  refine Nat.add_le_add_right (max_le (Nat.le_succ i) ?_) 1
  split_ifs with h
  · exact h.2.trans (Nat.le_succ i)
  · exact le_rfl

theorem le_merge (i m : ℕ) : i ≤ merge i m := Nat.left_le_pair _ _

theorem pure_merge {i m : ℕ} : Pure (merge i m) ↔ Pure m ∧ col m ≤ i := by
  rw [Pure, merge, Nat.unpair_pair]
  split_ifs with h
  · simp [h]
  · simp [h]

theorem col_merge {i m : ℕ} (h : Pure (merge i m)) : col (merge i m) = col m := by
  rw [col, merge, Nat.unpair_pair, ite_eq_left (pure_merge.mp h)]

/-- A coupling: each position has a level and a letter. Each level has finitely many positions.
All but finitely many positions with a pure level are in the column of the level, and in each
column all but finitely many positions have a pure level. -/
structure Coupling where
  /-- The level of a position. -/
  lev : ℕ → ℕ
  /-- The letter of a position. -/
  letter : ℕ → ℕ × ℕ
  tendsto : Tendsto lev atTop atTop
  col_eq : ∀ᶠ j in atTop, Pure (lev j) → col (lev j) = col j
  pure : ∀ n, ∀ᶠ j in atTop, col j = n → Pure (lev j)
  mem : ∀ᶠ j in atTop, ∀ e ∈ letters (lev j), comp (letter j) e ∈ letters j

namespace Coupling

/-- The sequences described by a coupling, up to finite changes. -/
def points (A : Coupling) : Set (ℕ → ℕ × ℕ) :=
  {x | ∃ e : ℕ → ℕ × ℕ, (∀ l, e l ∈ letters l) ∧
    ∀ᶠ j in atTop, x j = comp (A.letter j) (e (A.lev j))}

theorem letter_mem_points (A : Coupling) : A.letter ∈ A.points :=
  ⟨0, zero_mem_letters, .of_forall fun j ↦ by simp⟩

theorem points_congr {A : Coupling} {x y : ℕ → ℕ × ℕ} (h : ∀ᶠ j in atTop, x j = y j)
    (hy : y ∈ A.points) : x ∈ A.points := by
  obtain ⟨e, he, hye⟩ := hy
  exact ⟨e, he, by filter_upwards [h, hye] with j h1 h2 using h1.trans h2⟩

theorem mem_letters_of_mem_points {A : Coupling} {x : ℕ → ℕ × ℕ} (hx : x ∈ A.points) :
    ∀ᶠ j in atTop, x j ∈ letters j := by
  obtain ⟨e, he, hxe⟩ := hx
  filter_upwards [hxe, A.mem] with j h1 h2
  exact h1 ▸ h2 _ (he _)

/-- The coupling in which each position has its own level. -/
instance instInhabited : Inhabited Coupling where
  default :=
    { lev := id
      letter := 0
      tendsto := tendsto_id
      col_eq := .of_forall fun _ _ ↦ rfl
      pure := fun n ↦ by
        have h : Tendsto (fun j : ℕ ↦ (j.unpair.1, j.unpair.2)) cofinite cofinite :=
          Nat.pairEquiv.symm.injective.tendsto_cofinite
        have h1 : {p : ℕ × ℕ | p.2 = n ∧ p.1 < n}.Finite :=
          ((finite_Iio n).prod (finite_singleton n)).subset fun p hp ↦ ⟨hp.2, hp.1⟩
        rw [← Nat.cofinite_eq_atTop]
        filter_upwards [h.eventually h1.compl_mem_cofinite] with j hj hjn
        exact not_lt.mp fun h2 ↦ hj ⟨hjn, by simpa [hjn, col, Pure] using h2.trans_le hjn.le⟩
      mem := .of_forall fun j e he ↦ by simpa using he }

/-- Admissible changes of levels. -/
structure IsStep (ρ : ℕ → ℕ) (q : ℕ → ℕ × ℕ) : Prop where
  le : ∀ m, ρ m ≤ m
  mem : ∀ m, ∀ e ∈ letters (ρ m), comp (q m) e ∈ letters m

theorem IsStep.comp {ρ ρ' : ℕ → ℕ} {q q' : ℕ → ℕ × ℕ} (h : IsStep ρ q) (h' : IsStep ρ' q') :
    IsStep (fun m ↦ ρ' (ρ m)) fun m ↦ RandomTowers.comp (q m) (q' (ρ m)) :=
  ⟨fun m ↦ (h'.le _).trans (h.le m), fun m e he ↦ by
    rw [comp_assoc]
    exact h.mem m _ (h'.mem _ e he)⟩

/-- The coupling `B` refines `A` modulo a finite set of positions. -/
def Refines (B A : Coupling) : Prop :=
  ∃ ρ q, IsStep ρ q ∧ ∀ᶠ j in atTop,
    B.lev j = ρ (A.lev j) ∧ B.letter j = RandomTowers.comp (A.letter j) (q (A.lev j))

theorem Refines.refl (A : Coupling) : A.Refines A :=
  ⟨id, 0, ⟨fun _ ↦ le_rfl, fun m e he ↦ by simpa using he⟩, .of_forall fun j ↦ by simp⟩

theorem Refines.trans {A B C : Coupling} (h : C.Refines B) (h' : B.Refines A) : C.Refines A := by
  obtain ⟨ρ, q, hq, h⟩ := h
  obtain ⟨ρ', q', hq', h'⟩ := h'
  refine ⟨_, _, hq'.comp hq, ?_⟩
  filter_upwards [h, h'] with j h1 h2
  rw [h1.1, h1.2, h2.1, h2.2, comp_assoc]
  exact ⟨rfl, rfl⟩

theorem Refines.points_subset {A B : Coupling} (h : B.Refines A) : B.points ⊆ A.points := by
  rintro x ⟨e, he, hx⟩
  obtain ⟨ρ, q, hq, h⟩ := h
  refine ⟨fun m ↦ RandomTowers.comp (q m) (e (ρ m)), fun m ↦ hq.mem m _ (he _), ?_⟩
  filter_upwards [h, hx] with j h1 h2
  rw [h2, h1.1, h1.2, comp_assoc]

theorem Refines.below {A B : Coupling} (h : B.Refines A) :
    ∀ᶠ j in atTop, Below (A.letter j) (B.letter j) := by
  obtain ⟨ρ, q, -, h⟩ := h
  filter_upwards [h] with j hj
  exact ⟨_, hj.2⟩

/-- For each null set of choices there is a refinement all points of which come from choices
outside the null set. -/
theorem exists_refines_avoiding (A : Coupling) {N : Set (ℕ → ℕ × ℕ)} (hN : coin N = 0) :
    ∃ B : Coupling, B.Refines A ∧ ∀ x ∈ B.points, ∃ e ∉ N, (∀ l, e l ∈ letters l) ∧
      ∀ᶠ j in atTop, x j = RandomTowers.comp (A.letter j) (e (A.lev j)) := by
  classical
  obtain ⟨k, hk, hk2, h⟩ := exists_avoiding hN
  let b (m : ℕ) : ℕ := Nat.findGreatest (fun i ↦ k i ≤ m) m
  let ρ (m : ℕ) : ℕ := if m < k 0 then 0 else merge (b m) m
  have hb {m : ℕ} (hm : k 0 ≤ m) : k (b m) ≤ m :=
    Nat.findGreatest_spec (P := fun i ↦ k i ≤ m) (Nat.zero_le m) hm
  have hb' {i m : ℕ} (hm : k i ≤ m) : i ≤ b m := Nat.le_findGreatest (hk.le_apply.trans hm) hm
  have hρ {m : ℕ} (hm : k 0 ≤ m) : ρ m = merge (b m) m := ite_eq_right hm.not_gt
  obtain ⟨q, hq, hqN⟩ := h ρ (fun m hm ↦ ite_eq_left hm) fun i m hm ↦ by
    rcases lt_or_ge m (k 0) with h0 | h0
    · simp [ρ, h0]
    · rw [hρ h0]
      refine (merge_lt _ _).trans_le (Nat.pow_le_pow_left (Nat.add_le_add_right ?_ 2) 2)
      exact Nat.lt_succ_iff.mp (hk.lt_iff_lt.mp ((hb h0).trans_lt hm))
  have hstep : IsStep ρ q := ⟨fun m ↦ by
    rcases lt_or_ge m (k 0) with h0 | h0
    · simp [ρ, h0]
    · rw [hρ h0]
      exact (merge_lt _ _).le.trans ((hk2 _).trans (hb h0)), hq⟩
  have hρt : Tendsto ρ atTop atTop := tendsto_atTop.mpr fun i ↦ by
    filter_upwards [eventually_ge_atTop (k 0), eventually_ge_atTop (k i)] with m h0 hm
    exact hρ h0 ▸ (hb' hm).trans (le_merge _ _)
  refine ⟨⟨fun j ↦ ρ (A.lev j), fun j ↦ RandomTowers.comp (A.letter j) (q (A.lev j)),
    hρt.comp A.tendsto, ?_, fun n ↦ ?_, ?_⟩, ⟨ρ, q, hstep, .of_forall fun j ↦ ⟨rfl, rfl⟩⟩, ?_⟩
  · filter_upwards [A.col_eq, A.tendsto.eventually_ge_atTop (k 0)] with j h1 h2 h3
    rw [hρ h2] at h3 ⊢
    rw [col_merge h3, h1 (pure_merge.mp h3).1]
  · filter_upwards [A.col_eq, A.pure n, A.tendsto.eventually_ge_atTop (k 0),
      A.tendsto.eventually_ge_atTop (k n)] with j h1 h2 h3 h4 h5
    rw [hρ h3]
    exact pure_merge.mpr ⟨h2 h5, ((h1 (h2 h5)).trans h5).le.trans (hb' h4)⟩
  · filter_upwards [A.mem] with j hj e he
    rw [comp_assoc]
    exact hj _ (hq _ e he)
  · rintro x ⟨e, he, hx⟩
    refine ⟨_, hqN e he, fun l ↦ hq l _ (he _), ?_⟩
    filter_upwards [hx] with j hj
    exact hj.trans (comp_assoc _ _ _)

/-- Decreasing sequences of couplings have lower bounds. -/
theorem exists_lower (A : ℕ → Coupling) (hA : ∀ i, (A (i + 1)).Refines (A i)) :
    ∃ D : Coupling, ∀ i, D.Refines (A i) := by
  classical
  choose ρ q hstep hρ using hA
  -- the sequence with exact relations
  let F (j : ℕ) : ℕ → ℕ × (ℕ × ℕ) := fun i ↦ Nat.rec ((A 0).lev j, (A 0).letter j)
    (fun i r ↦ (ρ i r.1, RandomTowers.comp r.2 (q i r.1))) i
  let L (i j : ℕ) : ℕ := (F j i).1
  let P (i j : ℕ) : ℕ × ℕ := (F j i).2
  have hLs (i j) : L (i + 1) j = ρ i (L i j) := rfl
  have hPs (i j) : P (i + 1) j = RandomTowers.comp (P i j) (q i (L i j)) := rfl
  have hF (i) : ∀ᶠ j in atTop, L i j = (A i).lev j ∧ P i j = (A i).letter j := by
    induction i with
    | zero => exact .of_forall fun j ↦ ⟨rfl, rfl⟩
    | succ i ih =>
      filter_upwards [ih, hρ i] with j h1 h2
      rw [hLs, hPs, h1.1, h1.2]
      exact ⟨h2.1.symm, h2.2.symm⟩
  have hLt (i) : Tendsto (L i) atTop atTop :=
    (A i).tendsto.congr' ((hF i).mono fun j hj ↦ hj.1.symm)
  have hL0 (i j) : L i j ≤ L 0 j := by
    induction i with
    | zero => exact le_rfl
    | succ i ih => exact ((hstep i).le _).trans ih
  have hrun {i s : ℕ} (his : i ≤ s) : ∃ ρ' q', IsStep ρ' q' ∧ ∀ j, L s j = ρ' (L i j) ∧
      P s j = RandomTowers.comp (P i j) (q' (L i j)) := by
    induction s, his using Nat.le_induction with
    | base => exact ⟨id, 0, ⟨fun _ ↦ le_rfl, fun m e he ↦ by simpa using he⟩, fun j ↦ by simp⟩
    | succ s _ ih =>
      obtain ⟨ρ', q', h1, h2⟩ := ih
      refine ⟨_, _, h1.comp (hstep s), fun j ↦ ?_⟩
      rw [hLs, hPs, (h2 j).1, (h2 j).2, comp_assoc]
      exact ⟨rfl, rfl⟩
  -- thresholds
  have hthr (i) : ∃ k, (i + 2) ^ 2 ≤ k ∧ ∀ j, k ≤ L i j →
      (Pure (L i j) → col (L i j) = col j) ∧ (col j ≤ i → Pure (L i j)) ∧
        ∀ e ∈ letters (L i j), RandomTowers.comp (P i j) e ∈ letters j := by
    have h1 : ∀ᶠ j in atTop, (Pure (L i j) → col (L i j) = col j) ∧
        (col j ≤ i → Pure (L i j)) ∧
          ∀ e ∈ letters (L i j), RandomTowers.comp (P i j) e ∈ letters j := by
      filter_upwards [hF i, (A i).col_eq, (A i).mem,
        (eventually_all_finite (finite_Iic i)).mpr fun n _ ↦ (A i).pure n] with j h1 h2 h3 h4
      rw [h1.1, h1.2]
      exact ⟨h2, fun h ↦ h4 _ h rfl, h3⟩
    obtain ⟨J, hJ⟩ := eventually_atTop.mp h1
    obtain ⟨K, hK⟩ := ((finite_Iio J).image (L i)).bddAbove
    refine ⟨max ((i + 2) ^ 2) (K + 1), le_max_left _ _, fun j hj ↦ hJ j ?_⟩
    by_contra! h
    exact ((le_max_right _ _).trans hj).not_gt (Nat.lt_succ_of_le (hK (mem_image_of_mem _ h)))
  choose k hk2 hk using hthr
  have hki (i) : i ≤ k i := by nlinarith [hk2 i]
  -- the stage of a position
  let st (j : ℕ) : ℕ := Nat.findGreatest (fun i ↦ k i ≤ L i j) (L 0 j)
  have hst {i j : ℕ} (h : k i ≤ L i j) : i ≤ st j ∧ k (st j) ≤ L (st j) j := by
    have h1 : i ≤ L 0 j := (hki i).trans (h.trans (hL0 i j))
    exact ⟨Nat.le_findGreatest h1 h, Nat.findGreatest_spec (P := fun i ↦ k i ≤ L i j) h1 h⟩
  have hste (i) : ∀ᶠ j in atTop, i ≤ st j ∧ k (st j) ≤ L (st j) j :=
    ((hLt i).eventually_ge_atTop (k i)).mono fun j hj ↦ hst hj
  have hmle {i m : ℕ} (h : k i ≤ m) : merge i m ≤ m := (merge_lt _ _).le.trans ((hk2 i).trans h)
  let D : Coupling :=
    { lev := fun j ↦ merge (st j) (L (st j) j)
      letter := fun j ↦ P (st j) j
      tendsto := tendsto_atTop.mpr fun i ↦ (hste i).mono fun j hj ↦ hj.1.trans (le_merge _ _)
      col_eq := (hste 0).mono fun j hj h ↦ by
        rw [col_merge h, (hk _ j hj.2).1 (pure_merge.mp h).1]
      pure := fun n ↦ (hste n).mono fun j hj h ↦ by
        have h1 := (hk _ j hj.2).2.1 (h.le.trans hj.1)
        exact pure_merge.mpr ⟨h1, ((hk _ j hj.2).1 h1).le.trans (h.le.trans hj.1)⟩
      mem := (hste 0).mono fun j hj e he ↦ (hk _ j hj.2).2.2 e (letters_mono (hmle hj.2) he) }
  refine ⟨D, fun i ↦ ?_⟩
  choose R Q hRQ hR using fun s : Ici i ↦ hrun s.property
  let W (m : ℕ) : Prop := ∃ j, L i j = m ∧ k i ≤ m
  let ρ' (m : ℕ) : ℕ := if h : W m then D.lev h.choose else 0
  let q' (m : ℕ) : ℕ × ℕ := if h : W m then
    if h' : i ≤ st h.choose then Q ⟨_, h'⟩ m else 0 else 0
  refine ⟨ρ', q', ⟨fun m ↦ ?_, fun m e he ↦ ?_⟩, ?_⟩
  · by_cases h : W m
    · obtain ⟨h1, h2⟩ := h.choose_spec
      have h3 := hst (h1.symm ▸ h2 : k i ≤ L i h.choose)
      simp only [ρ', dite_eq_left h]
      refine (hmle h3.2).trans ?_
      rw [(hR ⟨_, h3.1⟩ _).1, h1]
      exact (hRQ _).le m
    · simp [ρ', h]
  · by_cases h : W m
    · obtain ⟨h1, h2⟩ := h.choose_spec
      have h3 := hst (h1.symm ▸ h2 : k i ≤ L i h.choose)
      simp only [ρ', q', dite_eq_left h, dite_eq_left h3.1] at he ⊢
      refine (hRQ ⟨_, h3.1⟩).mem m e ?_
      have h4 := letters_mono (hmle h3.2) he
      rwa [(hR ⟨_, h3.1⟩ _).1, h1] at h4
    · simp only [ρ', q', dite_eq_right h, mem_letters_zero] at he ⊢
      rw [he, comp_zero]
      exact zero_mem_letters m
  · filter_upwards [(hLt i).eventually_ge_atTop (k i), hF i] with j hj hjF
    have h : W (L i j) := ⟨j, rfl, hj⟩
    obtain ⟨h1, -⟩ := h.choose_spec
    set j' := h.choose
    have h3 := hst hj
    have h3' := hst (h1.symm ▸ hj : k i ≤ L i j')
    have h4 (s) (hs : i ≤ s) : L s j' = L s j := by
      rw [(hR ⟨s, hs⟩ j').1, (hR ⟨s, hs⟩ j).1, h1]
    have h5 : st j' = st j := le_antisymm
      (hst (h4 _ h3'.1 ▸ h3'.2)).1 (hst ((h4 _ h3.1).symm ▸ h3.2)).1
    rw [← hjF.1, ← hjF.2]
    simp only [ρ', q', dite_eq_left h]
    change merge (st j) (L (st j) j) = merge (st j') (L (st j') j') ∧ P (st j) j = _
    rw [dite_eq_left h3'.1]
    refine ⟨by rw [h5, h4 _ h3.1], (hR ⟨_, h3.1⟩ j).2.trans ?_⟩
    exact congrArg (fun s ↦ RandomTowers.comp (P i j) (Q s (L i j))) (Subtype.ext h5.symm)

end Coupling

end TopologyByExample.OpenProblems.Resolved.RandomTowers
