/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Tactic.DeriveFintype
public import VaughtConjecture.Layer011
public import VaughtConjecture.Layer019
public import VaughtConjecture.Layer027
public import VaughtConjecture.Layer032
public import VaughtConjecture.Layer033

/-!
# `VaughtConjecture.Layer037`

DAG-level consolidated bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CappedCore
section _Consolidated_001

/-! # The provenance-preserving truncation: retain the witnesses, cap the evaluations

**The representation**, adopted after the level-two no-go for the recomputed truncation
(`docs/STATUS.md`, "Truncation representation"):
a truncated level-three cell **retains the base core's owned witnesses and their charts** and
**caps their decoded evaluations**: `ρ_ℓ^η(s) = min (ρ_ℓ(s), η)`.  The object is a base core
together with a cap (`CappedCore3`); its rows are the capped rows of the base.

**Acceptance tests, compiled.**

* `TransformsTo.capped` — the generic fact behind everything: capping the target of a faithful
  transformation at a `K`-self-visible constant (all grades `≤ K`) is again a faithful
  transformation, clause 5 included (shifter `min (σ ·) η`, suppressor `min (g k) η` through `K`).
  No controller is needed: the guard itself supplies `η ≤ g k` where the ambient output exceeds
  the cap.
* attainment of the new cap at the retained witness (`rho2_wit2C`), and every capped evaluation
  bounded by the cap;
* the cross-level localities `3 → 1` and `3 → 2` for the capped rows (`cross31C`, `cross32C`) by
  capping the base localities;
* the mixed square for the capped decoder (`mixed_squareC`);
* same-level agreement of the capped rows at the capped meet (`rowC_agree`) and the same-level
  locality with the identity shifter (`same3C`);
* repeated truncation reduces to the minimum cap (`recap`, `recap_row`, `recap_recap`), so retained
  provenance generates no history; and the **represented meet**: the capped meet of a cell with
  its own truncation is the cap (`meetC_recap`).

Level one: the capped evaluation `min (ρ₁ t H) η` coincides with the recomputed truncation's
value (`Core3.rho1_trunc`, scratch), so the two representations agree exactly where the recomputed
one is valid.  Sharp coding of the retained witness rows and of the capped rows, and locality on
the domain enlarged by the capped cells themselves, are in `Knight/CappedCoreCoding.lean`.
Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Capping a transformation -/

/-- **Capping the target of a faithful transformation** at a `K`-self-visible constant, all grades
at most `K`. -/
theorem TransformsTo.capped {D : Type*} {grade : D → ℕ} {E T : D → ExtOrd} {K : ℕ}
    (hmax : ∀ d, grade d ≤ K) {η : ExtOrd} (hvis : SelfVis K η) (h : TransformsTo grade E T) :
    TransformsTo grade E fun d => min (T d) η := by
  by_cases hne : η = ⊥
  · subst hne
    refine ⟨fun _ => ⊥, fun _ => ⊥, fun _ _ _ => le_rfl,
      fun n => (extVisibilityReplace_bot n n).symm, rfl, fun _ _ _ => le_rfl,
      fun _ _ _ _ _ => by rw [extVisibilityReplace_bot], fun d => ?_⟩
    change min (T d) ⊥ = min ⊥ ⊥
    rw [min_eq_right bot_le, min_self]
  obtain ⟨g, σ, hanti, hgvis, hbot, hmono, hevr, hrow⟩ := h
  have h5 : ∀ x k, min (σ x) η ≤ (if k ≤ K then min (g k) η else ⊥) → ∀ i, i ≤ k →
      min (σ (extVisibilityReplace x k i)) η = extVisibilityReplace (min (σ x) η) k i := by
    intro x k hact i hi
    split_ifs at hact with hk
    · have hcapk : SelfVis k η := selfVis_mono hvis hk
      rcases le_or_gt (σ x) η with hle | hlt
      · have hτ : min (σ x) η = σ x := min_eq_left hle
        rw [hτ] at hact ⊢
        have hσact : σ x ≤ g k := hact.trans (min_le_left _ _)
        rw [hevr x k hσact i hi, min_eq_left (extVisibilityReplace_le_of_le_selfVis hi hcapk hle)]
      · have hτ : min (σ x) η = η := min_eq_right hlt.le
        rw [hτ] at hact ⊢
        have hηg : η ≤ g k := hact.trans (min_le_left _ _)
        rw [min_eq_right (cap_le_of_evr hmono hevr hcapk hηg hlt hi), evr_eq_self_of_selfVis hcapk]
    · have hτbot : min (σ x) η = ⊥ := le_bot_iff.mp hact
      have hσbot : σ x = ⊥ := by
        rcases le_total (σ x) η with h | h
        · rwa [min_eq_left h] at hτbot
        · rw [min_eq_right h] at hτbot; exact absurd hτbot hne
      have hσact : σ x ≤ g k := by rw [hσbot]; exact bot_le
      rw [hevr x k hσact i hi, hσbot, extVisibilityReplace_bot, min_eq_left bot_le,
        extVisibilityReplace_bot]
  refine ⟨fun k => if k ≤ K then min (g k) η else ⊥, fun x => min (σ x) η, ?_, ?_, ?_, ?_, h5, ?_⟩
  · intro n m hnm
    dsimp only
    split_ifs with h1 h2 h2
    · exact min_le_min (hanti n m hnm) le_rfl
    · omega
    · exact bot_le
    · exact le_rfl
  · intro n
    dsimp only
    split_ifs with h
    · exact (selfVis_min (hgvis n).symm (selfVis_mono hvis h)).symm
    · exact (selfVis_bot n).symm
  · change min (σ ⊥) η = ⊥
    rw [hbot, min_eq_left bot_le]
  · exact fun _ _ h => min_le_min (hmono h) le_rfl
  · intro d
    have h := hrow d
    dsimp only
    rw [ite_eq_left (hmax d), h, min_min_min_comm, min_self]

/-! ## The capped core -/

variable {P : Type*} [Fintype P] [DecidableEq P] {gradeP : P → ℕ} {T : ℕ}

/-- A level-three cell with retained provenance: a base core and a cap. -/
structure CappedCore3 (gradeP : P → ℕ) (T : ℕ) where
  base : Core3 (gradeP := gradeP) (T := T)
  η : ExtOrd
  η_mem : η ∈ codedAlphabet 3 T
  η_vis : SelfVis 3 η
  η_le : η ≤ base.γ

namespace CappedCore3

variable (st : Setting gradeP T) (a b : CappedCore3 gradeP T)

/-- The capped proper row. -/
noncomputable def F (c : P) : ExtOrd := min (a.base.F c) a.η
/-- The capped level-one directed value. -/
noncomputable def rho1 (H : Row1 gradeP T) : ExtOrd := min (a.base.rho1 st H) a.η
/-- The capped level-two directed value. -/
noncomputable def rho2 (s : Core2 (gradeP := gradeP) (T := T)) : ExtOrd :=
  min (a.base.rho2 st s) a.η
/-- The capped grade-two decoder. -/
noncomputable def dec2 (x : ExtOrd) : ExtOrd := min (a.base.dec2 x) a.η

omit [DecidableEq P] in
/-- **Attainment**: the new cap is attained at the retained level-two witness. -/
theorem rho2_wit2C : a.rho2 st (a.base.wit2 st) = a.η := by
  unfold rho2; rw [Core3.rho2_wit2]; exact min_eq_right a.η_le

omit [DecidableEq P] in
theorem rho2_le_η (s : Core2 (gradeP := gradeP) (T := T)) : a.rho2 st s ≤ a.η := min_le_right _ _
omit [DecidableEq P] in
theorem rho1_le_η (H : Row1 gradeP T) : a.rho1 st H ≤ a.η := min_le_right _ _
omit [Fintype P] [DecidableEq P] in
theorem F_le_η (c : P) : a.F c ≤ a.η := min_le_right _ _

/-- The capped rows. -/
noncomputable def rowOn1 : Low1 gradeP T → ExtOrd := fun d => min (a.base.rowOn1 st d) a.η
noncomputable def rowOn2 : Low2 gradeP T → ExtOrd := fun d => min (a.base.rowOn2 st d) a.η

omit [DecidableEq P] in
/-- **Cross-level locality `3 → 1`** for the capped cell. -/
theorem cross31C (H : Row1 gradeP T) :
    TransformsTo Low1.grade H.row (fun d => min (a.rowOn1 st d) (a.rho1 st H)) := by
  have hmax : ∀ d : Low1 gradeP T, Low1.grade d ≤ 1 := fun d => by
    rcases d with d | d
    · exact d.2
    · exact le_rfl
  have h := TransformsTo.capped hmax (a.η_vis.mono (by omega)) (a.base.cross31 st H)
  have heq : (fun d => min (min (a.base.rowOn1 st d) (a.base.rho1 st H)) a.η) =
      fun d => min (a.rowOn1 st d) (a.rho1 st H) := by
    funext d
    change min (min (a.base.rowOn1 st d) (a.base.rho1 st H)) a.η =
      min (min (a.base.rowOn1 st d) a.η) (min (a.base.rho1 st H) a.η)
    rw [min_min_min_comm, min_self]
  rw [heq] at h
  exact h

omit [DecidableEq P] in
/-- **Cross-level locality `3 → 2`** for the capped cell. -/
theorem cross32C (s : Core2 (gradeP := gradeP) (T := T)) :
    TransformsTo Low2.grade (s.row st) (fun d => min (a.rowOn2 st d) (a.rho2 st s)) := by
  have hmax : ∀ d : Low2 gradeP T, Low2.grade d ≤ 2 := fun d => by
    rcases d with d | d | d
    · exact d.2
    · exact Nat.le_succ 1
    · exact le_rfl
  have h := TransformsTo.capped hmax (a.η_vis.mono (by omega)) (a.base.cross32 st s)
  have heq : (fun d => min (min (a.base.rowOn2 st d) (a.base.rho2 st s)) a.η) =
      fun d => min (a.rowOn2 st d) (a.rho2 st s) := by
    funext d
    change min (min (a.base.rowOn2 st d) (a.base.rho2 st s)) a.η =
      min (min (a.base.rowOn2 st d) a.η) (min (a.base.rho2 st s) a.η)
    rw [min_min_min_comm, min_self]
  rw [heq] at h
  exact h

omit [DecidableEq P] in
/-- **The mixed square** for the capped decoder. -/
theorem mixed_squareC (s : Core2 (gradeP := gradeP) (T := T)) (H : Row1 gradeP T) :
    min (a.dec2 (s.rho st H)) (a.rho2 st s) = min (a.rho1 st H) (a.rho2 st s) := by
  unfold dec2 rho2 rho1
  rw [min_min_min_comm, min_self, Core3.mixed_square, ← min_min_min_comm, min_self]

/-! ## Same-level agreement, the capped meet, and repeated truncation -/

/-- The capped level-three meet. -/
noncomputable def meetC : ExtOrd := min (meet₃ st a.base b.base) (min a.η b.η)

/-- The complete capped lower row. -/
noncomputable def row : Low3 gradeP T → ExtOrd := fun d =>
  match d with
  | Sum.inl c => a.F c.1
  | Sum.inr (Sum.inl H) => a.rho1 st H
  | Sum.inr (Sum.inr (Sum.inl s)) => a.rho2 st s
  | Sum.inr (Sum.inr (Sum.inr t')) => min (meet₃ st a.base t') a.η

omit [DecidableEq P] in
theorem meetC_comm : a.meetC st b = b.meetC st a := by
  unfold meetC; rw [meet₃_comm, min_comm a.η]

omit [DecidableEq P] in
theorem meetC_le_left : a.meetC st b ≤ a.η := (min_le_right _ _).trans (min_le_left _ _)
omit [DecidableEq P] in
theorem meetC_le_right : a.meetC st b ≤ b.η := (min_le_right _ _).trans (min_le_right _ _)
omit [DecidableEq P] in
theorem meetC_le_meet : a.meetC st b ≤ meet₃ st a.base b.base := min_le_left _ _

omit [DecidableEq P] in
theorem meetC_selfVis : SelfVis 3 (a.meetC st b) :=
  selfVis_min (meet₃_selfVis st _ _) (selfVis_min a.η_vis b.η_vis)

omit [DecidableEq P] in
/-- **Same-level agreement of the capped rows at the capped meet**: every entry of the complete
lower row agrees below `meetC`. -/
theorem rowC_agree (d : Low3 gradeP T) :
    min (b.row st d) (b.meetC st a) = min (a.row st d) (b.meetC st a) := by
  have hm : b.meetC st a ≤ meet₃ st b.base a.base := b.meetC_le_meet st a
  have hagree := meet₃_agree st b.base a.base
  rcases d with c | H | s | c'
  · -- proper cells
    change min (min (b.base.F c.1) b.η) (b.meetC st a) = min (min (a.base.F c.1) a.η) (b.meetC st a)
    rw [min_assoc, min_eq_right (b.meetC_le_left st a), min_assoc,
      min_eq_right (b.meetC_le_right st a)]
    by_cases hc : gradeP c.1 ≤ 3
    · have := hagree.1 c.1 hc
      rw [← min_eq_right hm, ← min_assoc, this, min_assoc]
    · rw [b.base.F_bot c.1 (by omega), a.base.F_bot c.1 (by omega)]
  · change min (min (b.base.rho1 st H) b.η) (b.meetC st a) =
      min (min (a.base.rho1 st H) a.η) (b.meetC st a)
    rw [min_assoc, min_eq_right (b.meetC_le_left st a), min_assoc,
      min_eq_right (b.meetC_le_right st a)]
    have := hagree.2.1 H
    rw [← min_eq_right hm, ← min_assoc, this, min_assoc]
  · change min (min (b.base.rho2 st s) b.η) (b.meetC st a) =
      min (min (a.base.rho2 st s) a.η) (b.meetC st a)
    rw [min_assoc, min_eq_right (b.meetC_le_left st a), min_assoc,
      min_eq_right (b.meetC_le_right st a)]
    have := hagree.2.2 s
    rw [← min_eq_right hm, ← min_assoc, this, min_assoc]
  · -- level-three cells: the ultrametric identity on the base meets, then the caps
    change min (min (meet₃ st b.base c') b.η) (b.meetC st a) =
      min (min (meet₃ st a.base c') a.η) (b.meetC st a)
    have h1 := min_meet₃_le st b.base a.base c'
    have h2 := min_meet₃_le st a.base b.base c'
    rw [meet₃_comm st a.base b.base] at h2
    have hMb : b.meetC st a ≤ b.η := b.meetC_le_left st a
    have hMa : b.meetC st a ≤ a.η := b.meetC_le_right st a
    have hMm : b.meetC st a ≤ meet₃ st b.base a.base := b.meetC_le_meet st a
    apply le_antisymm
    · refine le_min (le_min ?_ ((min_le_right _ _).trans hMa)) (min_le_right _ _)
      calc min (min (meet₃ st b.base c') b.η) (b.meetC st a)
          ≤ min (meet₃ st b.base a.base) (meet₃ st b.base c') :=
            le_min ((min_le_right _ _).trans hMm) ((min_le_left _ _).trans (min_le_left _ _))
        _ ≤ meet₃ st a.base c' := h1
    · refine le_min (le_min ?_ ((min_le_right _ _).trans hMb)) (min_le_right _ _)
      calc min (min (meet₃ st a.base c') a.η) (b.meetC st a)
          ≤ min (meet₃ st b.base a.base) (meet₃ st a.base c') :=
            le_min ((min_le_right _ _).trans hMm) ((min_le_left _ _).trans (min_le_left _ _))
        _ ≤ meet₃ st b.base c' := h2

omit [Fintype P] [DecidableEq P] in
theorem Low3.grade_le_three (d : Low3 gradeP T) : Low3.grade d ≤ 3 := by
  rcases d with d | (d | (d | d))
  · exact d.2
  · exact by simp only [Low3.grade, Nat.one_le_ofNat]
  · exact by simp only [Low3.grade, Nat.reduceLeDiff]
  · exact le_rfl

omit [DecidableEq P] in
/-- **Same-level locality of the capped cells**, with the identity shifter and the capped meet as
suppressor through grade three. -/
theorem same3C : TransformsTo Low3.grade (a.row st) (fun d => min (b.row st d) (b.meetC st a)) := by
  refine ⟨fun k => if k ≤ 3 then b.meetC st a else ⊥, id, ?_, ?_, rfl, fun _ _ h => h,
    fun _ _ _ _ _ => rfl, ?_⟩
  · intro n m hnm
    dsimp only
    split_ifs with h1 h2 h2
    · exact le_rfl
    · omega
    · exact bot_le
    · exact le_rfl
  · intro n
    dsimp only
    split_ifs with h
    · exact (selfVis_mono (b.meetC_selfVis st a) h).symm
    · rfl
  · intro d
    dsimp only
    rw [ite_eq_left (Low3.grade_le_three d)]
    exact rowC_agree st a b d

/-! ### Repeated truncation and the represented meet -/

/-- Truncating a capped cell again: the same base, the minimum cap. -/
noncomputable def recap (η' : ExtOrd) (hη' : η' ∈ codedAlphabet 3 T) (hvis' : SelfVis 3 η') :
    CappedCore3 gradeP T where
  base := a.base
  η := min a.η η'
  η_mem := (codedAlphabet_isAlph 3 T).min_mem _ a.η_mem _ hη'
  η_vis := selfVis_min a.η_vis hvis'
  η_le := (min_le_left _ _).trans a.η_le

omit [Fintype P] [DecidableEq P] in
theorem recap_F (η') (hη' hvis') (c : P) : (a.recap η' hη' hvis').F c = min (a.F c) η' := by
  unfold F recap; dsimp only; rw [min_assoc]
omit [DecidableEq P] in
theorem recap_rho1 (η') (hη' hvis') (H : Row1 gradeP T) :
    (a.recap η' hη' hvis').rho1 st H = min (a.rho1 st H) η' := by
  unfold rho1 recap; dsimp only; rw [min_assoc]
omit [DecidableEq P] in
theorem recap_rho2 (η') (hη' hvis') (s : Core2 (gradeP := gradeP) (T := T)) :
    (a.recap η' hη' hvis').rho2 st s = min (a.rho2 st s) η' := by
  unfold rho2 recap; dsimp only; rw [min_assoc]

omit [Fintype P] [DecidableEq P] in
/-- **Repeated truncation reduces to the minimum cap** (provenance generates no history): the base
is retained and the caps combine by `min`. -/
theorem recap_recap_base (η' η'' : ExtOrd) (hη' hvis' hη'' hvis'') :
    ((a.recap η' hη' hvis').recap η'' hη'' hvis'').base = a.base := rfl
omit [Fintype P] [DecidableEq P] in
theorem recap_recap_η (η' η'' : ExtOrd) (hη' hvis' hη'' hvis'') :
    ((a.recap η' hη' hvis').recap η'' hη'' hvis'').η = min a.η (min η' η'') := by
  change min (min a.η η') η'' = _; rw [min_assoc]

omit [DecidableEq P] in
/-- The level-three meet of a core with itself is its cap. -/
theorem meet₃_self' (t : Core3 (gradeP := gradeP) (T := T)) : meet₃ st t t = t.γ := by
  apply le_antisymm
  · exact (meet₃_le st t t).trans (min_le_left _ _)
  · apply le_meet₃ st
    rw [mem_agreeSet₃ st]
    exact ⟨t.γ_mem, le_min le_rfl le_rfl, t.γ_vis, fun _ _ => rfl, fun _ => rfl, fun _ => rfl⟩

omit [DecidableEq P] in
/-- **The represented meet**: the capped meet of a cell with its own truncation is the truncation's
cap. -/
theorem meetC_recap (η') (hη' hvis') : a.meetC st (a.recap η' hη' hvis') = min a.η η' := by
  unfold meetC recap; dsimp only
  rw [meet₃_self', min_eq_right ((min_le_left _ _).trans a.η_le), ← min_assoc, min_self]

end CappedCore3

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CappedCoreCoding
section _Consolidated_002

/-! # Sharp coding and locality of the capped cores on the enlarged domain

Checks on the provenance-preserving capped cores (`Knight/CappedCore.lean`): the retained
grade-two witness row is sharply coded at its own grade (`retained_witness_row_coded`), the
capped grade-three rows are sharply coded at grade three (`capped_old_row_mem`,
`expandedRow_coded`), the domain enlarged by the capped cells themselves carries the same-level
locality (`expanded_same3`, on `ExpandedLow3`), repeated capping preserves the whole expanded row
(`expandedRow_recap`), a represented meet cell exists with the literal capped-row identity
(`represented_meet_rows`), and the bounded-alphabet core families are finite (`finite_core3`,
`finite_cappedCore3`).  Contributed as a review scout (2026-09-05) and graduated unchanged.
It does not construct a `SemScheme`; that is `Knight/FiniteAssembly.lean`.
Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

namespace VaughtConjecture.Knight.CappedCore3
open Transform Value ExtOrd
variable {P : Type*} [Fintype P] [DecidableEq P] {gradeP : P → ℕ} {T : ℕ}
variable (st : Setting gradeP T)

omit [Fintype P] [DecidableEq P] in
/-- Bounded alphabets really give finite core families; proof fields add no choices. -/
theorem finite_core3 [Finite P] : Finite (Core3 (gradeP := gradeP) (T := T)) := by
  let key (a : Core3 (gradeP := gradeP) (T := T)) :
      (P → ↥(codedAlphabet 3 T)) × ↥(codedAlphabet 3 T) :=
    (fun c => ⟨a.F c, by
      by_cases hc : gradeP c ≤ 3
      · exact a.F_mem c hc
      · rw [a.F_bot c (by omega)]
        exact bot_mem_codedAlphabet 3 T⟩, ⟨a.γ, a.γ_mem⟩)
  apply Finite.of_injective key
  intro a b hab
  have hF : a.F = b.F := by
    funext c
    exact congrArg (fun p => (p.1 c).val) hab
  have hγ : a.γ = b.γ := congrArg (fun p => p.2.val) hab
  cases a
  cases b
  dsimp only at hF hγ
  cases hF
  cases hγ
  rfl

omit [Fintype P] [DecidableEq P] in
/-- Provenance-retaining caps do not introduce an infinite history space. -/
theorem finite_cappedCore3 [Finite P] : Finite (CappedCore3 gradeP T) := by
  have : Finite (Core3 (gradeP := gradeP) (T := T)) := finite_core3
  let key (a : CappedCore3 gradeP T) :
      Core3 (gradeP := gradeP) (T := T) × ↥(codedAlphabet 3 T) :=
    (a.base, ⟨a.η, a.η_mem⟩)
  apply Finite.of_injective key
  intro a b hab
  have hbase : a.base = b.base := congrArg Prod.fst hab
  have hη : a.η = b.η := congrArg (fun p => p.2.val) hab
  cases a
  cases b
  dsimp only at hbase hη
  cases hbase
  cases hη
  rfl

omit [DecidableEq P] in
theorem core2_row_mem (s : Core2 (gradeP := gradeP) (T := T)) (d : Low2 gradeP T) :
    s.row st d ∈ codedAlphabet 2 T := by
  rcases d with c | H | t
  · exact s.F_mem c.1 c.2
  · exact s.rho_mem st H
  · exact meet₂_mem_V st s t

omit [DecidableEq P] in
/-- Retaining the original lower witness preserves its OWN owner's sharp code bound.
Its key set need not equal the truncated upper row's primitive range. -/
theorem retained_witness_row_coded (a : CappedCore3 gradeP T) (d : Low2 gradeP T) :
    IsCodedLabel 2 ((a.base.wit2 st).row st d) :=
  (codedAlphabet_isAlph 2 T).coded _ (core2_row_mem st (a.base.wit2 st) d)

omit [DecidableEq P] in
theorem capped_old_row_mem (a : CappedCore3 gradeP T) (d : Low3 gradeP T) :
    a.row st d ∈ codedAlphabet 3 T := by
  rcases d with c | H | s | t
  · exact (codedAlphabet_isAlph 3 T).min_mem _ (a.base.F_mem c.1 c.2) _ a.η_mem
  · exact (codedAlphabet_isAlph 3 T).min_mem _ (a.base.rho1_mem st H) _ a.η_mem
  · exact (codedAlphabet_isAlph 3 T).min_mem _ (a.base.rho2_mem st s) _ a.η_mem
  · exact (codedAlphabet_isAlph 3 T).min_mem _ (meet₃_mem_V st a.base t) _ a.η_mem

abbrev ExpandedLow3 :=
  {c : P // gradeP c ≤ 3} ⊕ Row1 gradeP T ⊕
    Core2 (gradeP := gradeP) (T := T) ⊕ CappedCore3 gradeP T

def project : ExpandedLow3 (gradeP := gradeP) (T := T) → Low3 gradeP T
  | .inl c => .inl c
  | .inr (.inl H) => .inr (.inl H)
  | .inr (.inr (.inl s)) => .inr (.inr (.inl s))
  | .inr (.inr (.inr a)) => .inr (.inr (.inr a.base))

noncomputable def entryCap : ExpandedLow3 (gradeP := gradeP) (T := T) → ExtOrd
  | .inl _ => ⊤
  | .inr (.inl _) => ⊤
  | .inr (.inr (.inl _)) => ⊤
  | .inr (.inr (.inr a)) => a.η

noncomputable def expandedRow (a : CappedCore3 gradeP T)
    (d : ExpandedLow3 (gradeP := gradeP) (T := T)) : ExtOrd :=
  min (a.row st (project d)) (entryCap d)

omit [DecidableEq P] in
/-- The genuinely new entries are precisely the capped meets. -/
theorem expandedRow_at_capped (a b : CappedCore3 gradeP T) :
    expandedRow st a (.inr (.inr (.inr b))) = a.meetC st b := by
  change min (min (meet₃ st a.base b.base) a.η) b.η = _
  exact min_assoc _ _ _

omit [DecidableEq P] in
theorem expandedRow_coded (a : CappedCore3 gradeP T)
    (d : ExpandedLow3 (gradeP := gradeP) (T := T)) :
    IsCodedLabel 3 (expandedRow st a d) := by
  apply (codedAlphabet_isAlph 3 T).coded
  rcases d with c | H | s | b
  · simpa only [expandedRow, entryCap, project, min_eq_left le_top] using
      capped_old_row_mem st a (.inl c)
  · simpa only [expandedRow, entryCap, project, min_eq_left le_top] using
      capped_old_row_mem st a (.inr (.inl H))
  · simpa only [expandedRow, entryCap, project, min_eq_left le_top] using
      capped_old_row_mem st a (.inr (.inr (.inl s)))
  · exact (codedAlphabet_isAlph 3 T).min_mem _
      (capped_old_row_mem st a (project (.inr (.inr (.inr b))))) _ b.η_mem

omit [DecidableEq P] in
theorem expandedRow_agree (a b : CappedCore3 gradeP T)
    (d : ExpandedLow3 (gradeP := gradeP) (T := T)) :
    min (expandedRow st b d) (b.meetC st a) =
      min (expandedRow st a d) (b.meetC st a) := by
  have h := rowC_agree st a b (project d)
  calc min (expandedRow st b d) (b.meetC st a)
      = min (min (b.row st (project d)) (b.meetC st a)) (entryCap d) := by
        unfold expandedRow; ac_rfl
    _ = min (min (a.row st (project d)) (b.meetC st a)) (entryCap d) :=
      congrArg (fun v => min v (entryCap d)) h
    _ = min (expandedRow st a d) (b.meetC st a) := by
        unfold expandedRow; ac_rfl

omit [DecidableEq P] in
/-- Repeated capping preserves the complete expanded row, including new/new entries. -/
theorem expandedRow_recap (a : CappedCore3 gradeP T) (η : ExtOrd)
    (hη : η ∈ codedAlphabet 3 T) (hv : SelfVis 3 η)
    (d : ExpandedLow3 (gradeP := gradeP) (T := T)) :
    expandedRow st (a.recap η hη hv) d = min (expandedRow st a d) η := by
  have hrow : (a.recap η hη hv).row st (project d) = min (a.row st (project d)) η := by
    rcases d with c | H | s | b <;>
      simp only [project, row, F, rho1, rho2, recap] <;> exact (min_assoc _ _ _).symm
  unfold expandedRow
  rw [hrow]
  ac_rfl

omit [DecidableEq P] in
/-- A represented meet cell with the literal capped-row identity on the expanded domain. -/
theorem represented_meet_rows (a b : CappedCore3 gradeP T) :
    ∃ m : CappedCore3 gradeP T, m.η = a.meetC st b ∧
      ∀ d : ExpandedLow3 (gradeP := gradeP) (T := T),
        expandedRow st m d = min (expandedRow st a d) (a.meetC st b) ∧
        expandedRow st m d = min (expandedRow st b d) (a.meetC st b) := by
  have hm : a.meetC st b ∈ codedAlphabet 3 T :=
    (codedAlphabet_isAlph 3 T).min_mem _ (meet₃_mem_V st a.base b.base) _
      ((codedAlphabet_isAlph 3 T).min_mem _ a.η_mem _ b.η_mem)
  let m := a.recap (a.meetC st b) hm (a.meetC_selfVis st b)
  refine ⟨m, min_eq_right (a.meetC_le_left st b), fun d => ?_⟩
  have he := expandedRow_recap st a (a.meetC st b) hm (a.meetC_selfVis st b) d
  exact ⟨he, he.trans (expandedRow_agree st b a d)⟩

omit [DecidableEq P] in
/-- Same-level locality now includes ALL of the newly capped cells as arguments. -/
theorem expanded_same3 (a b : CappedCore3 gradeP T) :
    TransformsTo (fun d => Low3.grade (project d)) (expandedRow st a)
      (fun d => min (expandedRow st b d) (b.meetC st a)) := by
  refine ⟨fun k => if k ≤ 3 then b.meetC st a else ⊥, id, ?_, ?_, rfl,
    fun _ _ h => h, fun _ _ _ _ _ => rfl, ?_⟩
  · intro n m hnm
    dsimp only
    split_ifs with h1 h2 h2
    · exact le_rfl
    · omega
    · exact bot_le
    · exact le_rfl
  · intro n
    dsimp only
    split_ifs with h
    · exact (selfVis_mono (b.meetC_selfVis st a) h).symm
    · rfl
  · intro d
    dsimp only
    rw [ite_eq_left (Low3.grade_le_three (project d))]
    exact expandedRow_agree st a b d

end VaughtConjecture.Knight.CappedCore3

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.FullScopeBountiful
section _Consolidated_003

/-! # Bountifulness between full-scope pairs holds for every semantics

For a cell scheme on `A` and any semantics on it, the instances of Knight's bountifulness
(Def. 2.5.14, `Semantics.IsBountiful`) at pairs `⟨A,i⟩ ≤ ⟨A,j⟩` of **full scope** hold
unconditionally (`bountiful_full_scope`): the extension is `p` on the cells of grade `≤ i` and
`q ∧ γ` on the rest.  Locality at a cell of grade `> i` is the capped locality of `q`
(`TransformsTo.capped`), which agrees with `p` below the cap by the agreement hypothesis;
availability never crosses the grade boundary, since a witness has the grade of its request.

Consequently the content of bountifulness lies entirely in the pairs `⟨C,i⟩ ≺ ⟨B,j⟩` with
`C ⊊ B`; for a scheme assembled over a proper part this is the relabelling obligation of
`Knight/FiniteAssembly.lean`, and its reduction to grade one
(`Family.relabel_iff_gradeOne`) is by this theorem.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-- `TransformsTo` is invariant under propositional equality of its three functions. -/
theorem transformsTo_congr {D : Type*} {g g' : D → ℕ} {p p' q q' : D → ExtOrd} (hg : g = g')
    (hp : p = p') (hq : q = q') (h : TransformsTo g p q) : TransformsTo g' p' q' := by
  subst hg hp hq; exact h

section FullScope

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

theorem dite_of_pos {c : Prop} [Decidable c] {α : Sort*} {a : c → α} {b : ¬c → α} (h : c) :
    dite c a b = a h := by simp only [h, ↓reduceDIte]
theorem dite_of_neg {c : Prop} [Decidable c] {α : Sort*} {a : c → α} {b : ¬c → α} (h : ¬c) :
    dite c a b = b h := by simp only [h, ↓reduceDIte]

/-- Same-scope grade extension for any semantics and any scope. Only the
grade tail is capped; the prescribed lower-grade part stays literal. -/
theorem bountiful_same_scope (sem : Semantics D) {B : Finset ι} {i j : ℕ}
    (h : GradedLe (B, i) (B, j))
    (p : D.below (B, i) → ExtOrd) (q : D.below (B, j) → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow sem (B, i) p) (hq : RespectsSemanticsBelow sem (B, j) q)
    (hγ : SelfVis j γ)
    (hag : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ r : D.below (B, j) → ExtOrd, RespectsSemanticsBelow sem (B, j) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ d, r (CellScheme.below.mono h d) = p d := by
  let u : D.below (B, j) → ExtOrd := fun d => min (q d) γ
  have hu : RespectsSemanticsBelow sem (B, j) u := hq.cap hγ
  have hcap : ∀ d, min (p d) γ =
      min (u (GradeTailRestoration.lowerIncl (BJ := (B, j)) h.2 d)) γ := by
    intro d
    change min (p d) γ = min (min (q (CellScheme.below.mono h d)) γ) γ
    rw [min_assoc, min_self]
    exact (hag d).symm
  refine ⟨GradeTailRestoration.splice u p,
    GradeTailRestoration.splice_respects h.2 hu hp (fun _ _ => min_le_right _ _) hcap,
    ?_, fun d => GradeTailRestoration.splice_low u p (CellScheme.below.mono h d) d.2.2⟩
  intro d
  exact (GradeTailRestoration.splice_cap h.2 hcap d).trans (by
    dsimp only [u]
    rw [min_assoc, min_self])

/-- **Bountifulness between full-scope pairs holds for every semantics**: for `(A,i) ≤ (A,j)` the
extension is `p` on the cells of grade `≤ i` and `q ∧ γ` on the rest.  Locality at a cell of grade
`> i` is the capped locality of `q` (`TransformsTo.capped`), which agrees with `p` below the cap;
availability never crosses the grade boundary (a witness has the grade of its request). -/
theorem bountiful_full_scope (sem : Semantics D) {i j : ℕ} (h : GradedLe (A, i) (A, j))
    (p : D.below (A, i) → ExtOrd) (q : D.below (A, j) → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow sem (A, i) p) (hq : RespectsSemanticsBelow sem (A, j) q)
    (hγ : extVisibilityReplace γ j j = γ)
    (hagree : ∀ d : D.below (A, i), min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D.below (A, j) → ExtOrd, RespectsSemanticsBelow sem (A, j) q' ∧
      (∀ d : D.below (A, j), min (q' d) γ = min (q d) γ) ∧
      (∀ d : D.below (A, i), q' (CellScheme.below.mono h d) = p d) :=
  bountiful_same_scope sem h p q γ hp hq hγ hagree

end FullScope

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.FiniteAssembly
section _Consolidated_004

/-! # The fixed finite assembly over a constant proper part

A genuine finite scheme assembled from the provenance-preserving capped cores
(`Knight/CappedCore.lean`), with an explicit valid proper part and full-scope cells at every grade
its scope requires.

**The scheme.**  Scope `Fin 3`, plan `{∅, {0}, {1}, {2}, {0,1}, {1,2}, univ}` (a support plan:
step with pivots `0, 2`, `Prop3.isPlan`).  Required grades: `({x},1)`, `(B,1)`, `(B,2)` for the two
pairs `B`, and `(univ,1)`, `(univ,2)`, `(univ,3)` — exactly the three levels of the fragment.

* **Proper part** (seven cells, `Prop3`): the three singletons and the pair cells at grades
  `1, 2`.  Its rows are the **constant proper part**: every grade-one proper row is the constant
  `v ≠ ⊥` (self-visible at one), every grade-two proper row is `⊥`.  This is consistent, and it is
  compatible with every full-scope row whose proper values are constant on the grade-one cells and
  `⊥` on the grade-two cells: locality at a grade-one proper cell is a constant-to-constant
  transform (`transformsTo_const_const`, by `constNonbot`), at a grade-two proper cell the target
  is forced to `⊥` (`TransformsTo.to_bot`).
* **Full-scope cells** (`Family`): finite families `S₁ ⊆ Row1`, `S₂ ⊆ Core2`, `S₃ ⊆ CappedCore3`,
  nonempty, closed under the owned witnesses (`Core2.wit`, `witness1`, `Core3.wit2`) — the
  availability witnesses — with constant proper values.  Rows are the fragment rows (`Row1.row`,
  `Core2.row`, `CappedCore3.expandedRow`).  Cells are enumerated from the finite type
  `Prop3 ⊕ (S₁ ⊕ (S₂ ⊕ S₃))` (`CellScheme.ofFintype`).

**Proved for every family**: owner-grade coding (`Family.rows_isCoded`), completeness
(`Family.scheme_isComplete`), consistency (`Family.rows_isConsistent`: ambient locality by the
fragment localities reindexed along the lower sets, availability by the owned witnesses, on the
enlarged cell set including the capped cells).

**Bountifulness** splits by the scopes of the pair `⟨C,i⟩ ≺ ⟨B,j⟩`:

* `C = A = B`: `bountiful_full_scope` (every semantics);
* `B ≠ A`: `Family.bountiful_proper` — respecting labellings of a proper lower set are the constant
  labellings (`respects_proper_const`, `respects_constLabel`);
* `C ≠ A = B`: **the remaining obligation** `Family.ProperToFull`, sharpened to the relabelling
  lemma `Family.Relabel` (`properToFull_of_relabel`) and reduced to its grade-one case
  (`relabel_iff_gradeOne`).  The conditional domain is `Family.toSemScheme`.

The unconditional concrete instance is `Knight/FiniteAssemblyInstance.lean`; bountifulness for a
general `Family` remains open.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Constant-to-constant transforms at grade one -/

/-- A nonbottom constant row on cells of grade `≤ 1` transforms to any constant row whose value is
self-visible at one. -/
theorem transformsTo_const_const {D : Type*} {grade : D → ℕ} (hK : ∀ d, grade d ≤ 1)
    {v w : ExtOrd} (hv : v ≠ ⊥) (hw : SelfVis 1 w) :
    TransformsTo grade (fun _ => v) (fun _ => w) := by
  by_cases hw0 : w = ⊥
  · subst hw0; exact TransformsTo.to_bot _
  have h := (isStepShifter_constNonbot (K := 1) hw0 hw).transformsTo hK (fun _ : D => v)
  have e : (fun _ : D => constNonbot w v) = fun _ => w := by
    funext _; simp only [constNonbot, hv, ↓reduceIte]
  rwa [e] at h

/-! ## The concrete proper part: seven cells over `Fin 3` -/

/-- The proper cells: singletons `s0 s1 s2` (grade one), pair cells `p01a p12a` (grade one) and
`p01b p12b` (grade two). -/
inductive Prop3 : Type
  | s0 | s1 | s2 | p01a | p01b | p12a | p12b
  deriving DecidableEq

namespace Prop3

instance : Fintype Prop3 :=
  ⟨{s0, s1, s2, p01a, p01b, p12a, p12b}, fun x => by cases x <;> decide⟩

def scope : Prop3 → Finset (Fin 3)
  | s0 => {0} | s1 => {1} | s2 => {2}
  | p01a => {0, 1} | p01b => {0, 1} | p12a => {1, 2} | p12b => {1, 2}

def gradeP : Prop3 → ℕ
  | p01b => 2 | p12b => 2 | _ => 1

theorem gradeP_pos (c : Prop3) : 1 ≤ gradeP c := by cases c <;> decide
theorem gradeP_le_two (c : Prop3) : gradeP c ≤ 2 := by cases c <;> decide
theorem scope_ne_univ (c : Prop3) : scope c ≠ Finset.univ := by cases c <;> decide
theorem card_eq : Fintype.card Prop3 = 7 := rfl

/-- The singleton cell of a point. -/
def single : Fin 3 → Prop3
  | 0 => s0 | 1 => s1 | 2 => s2

theorem scope_single (x : Fin 3) : (single x).scope = {x} := by revert x; decide
theorem gradeP_single (x : Fin 3) : (single x).gradeP = 1 := by revert x; decide

/-- Every grade-one cell lies inside one of the two pair cells. -/
theorem grade_one_in_pair : ∀ c : Prop3, gradeP c = 1 →
    scope c ⊆ scope p01a ∨ scope c ⊆ scope p12a := by decide

theorem eq_of_grade_two {c c' : Prop3} (hc : c.gradeP = 2) (hc' : c'.gradeP = 2)
    (hs : c'.scope ⊆ c.scope) : c' = c := by
  revert c c'; decide

/-- The plan: the empty face, the singletons, the pairs `{0,1}` and `{1,2}`, and the domain. -/
def plan : Finset (Finset (Fin 3)) := {∅, {0}, {1}, {2}, {0, 1}, {1, 2}, Finset.univ}

theorem isPlan : AmalgamationPlan.Plan.IsPlan (Finset.univ : Finset (Fin 3)) plan := by
  have hQ : AmalgamationPlan.Plan.IsPlan ({1, 2} : Finset (Fin 3)) {∅, {1}, {2}, {1, 2}} := by
    refine AmalgamationPlan.Plan.IsPlan.step (a := 1) (b := 2) (Q := {∅, {2}}) (R := {∅, {1}})
      (by decide) (by decide) (by decide) ?_ ?_ (by decide) (by decide) (by decide)
    · rw [show ({1, 2} : Finset (Fin 3)).erase 1 = {2} by decide]
      exact AmalgamationPlan.Plan.IsPlan.singleton 2
    · rw [show ({1, 2} : Finset (Fin 3)).erase 2 = {1} by decide]
      exact AmalgamationPlan.Plan.IsPlan.singleton 1
  have hR : AmalgamationPlan.Plan.IsPlan ({0, 1} : Finset (Fin 3)) {∅, {0}, {1}, {0, 1}} := by
    refine AmalgamationPlan.Plan.IsPlan.step (a := 0) (b := 1) (Q := {∅, {1}}) (R := {∅, {0}})
      (by decide) (by decide) (by decide) ?_ ?_ (by decide) (by decide) (by decide)
    · rw [show ({0, 1} : Finset (Fin 3)).erase 0 = {1} by decide]
      exact AmalgamationPlan.Plan.IsPlan.singleton 1
    · rw [show ({0, 1} : Finset (Fin 3)).erase 1 = {0} by decide]
      exact AmalgamationPlan.Plan.IsPlan.singleton 0
  refine AmalgamationPlan.Plan.IsPlan.step (a := 0) (b := 2) (Q := {∅, {1}, {2}, {1, 2}})
    (R := {∅, {0}, {1}, {0, 1}}) (by decide) (by decide) (by decide) ?_ ?_ (by decide)
    (by decide) (by decide)
  · rw [show (Finset.univ : Finset (Fin 3)).erase 0 = {1, 2} by decide]; exact hQ
  · rw [show (Finset.univ : Finset (Fin 3)).erase 2 = {0, 1} by decide]; exact hR

theorem cell_mem (c : Prop3) : (scope c, gradeP c) ∈ AmalgamationPlan.Plan.gradedPlan plan := by
  rw [AmalgamationPlan.Plan.mem_gradedPlan]
  cases c <;> exact ⟨by decide, by decide, by decide⟩

/-- Inside a proper face, two grade-one cells coincide or are both inside the grade-one pair
cell of that face. -/
theorem grade_one_connected : ∀ B ∈ plan, B ≠ Finset.univ → ∀ c c' : Prop3,
    gradeP c = 1 → gradeP c' = 1 → scope c ⊆ B → scope c' ⊆ B →
    c = c' ∨ ∃ c₁, gradeP c₁ = 1 ∧ scope c₁ ⊆ B ∧ scope c ⊆ scope c₁ ∧ scope c' ⊆ scope c₁ := by
  decide

/-- The fragment's setting for the proper part, at any alphabet bound `T ≥ 8`. -/
theorem setting {T : ℕ} (hT : 8 ≤ T) : Setting gradeP T :=
  ⟨gradeP_pos, by rw [card_eq]; omega⟩

end Prop3

/-! ## A cell scheme from a finite type of cells -/

/-- A cell scheme whose cells are enumerated from a finite type `X` by `Fintype.equivFin`. -/
noncomputable def CellScheme.ofFintype {ι : Type*} [DecidableEq ι] {A : Finset ι} (X : Type*)
    [Fintype X] (plan : Finset (Finset ι)) (hplan : AmalgamationPlan.Plan.IsPlan A plan)
    (cellX : X → Finset ι × ℕ) (hmem : ∀ x, cellX x ∈ AmalgamationPlan.Plan.gradedPlan plan) :
    CellScheme A where
  plan := plan
  isPlan := hplan
  card := Fintype.card X
  cell i := cellX ((Fintype.equivFin X).symm i)
  cell_mem _ := hmem _

/-! ## The families and the cells -/

section Assembly

variable {T : ℕ} (st : Setting Prop3.gradeP T)

open Prop3 in
/-- **A constant-proper-part family**: the proper constant `v`, and finite families of level-one,
level-two and level-three (capped) cells, nonempty, with constant grade-one proper values and
`⊥` grade-two proper values, closed under the owned availability witnesses. -/
structure Family where
  v : ExtOrd
  v_ne : v ≠ ⊥
  v_vis : SelfVis 1 v
  v_coded : IsCodedLabel 1 v
  S₁ : Finset (Row1 Prop3.gradeP T)
  S₂ : Finset (Core2 (gradeP := Prop3.gradeP) (T := T))
  S₃ : Finset (CappedCore3 Prop3.gradeP T)
  ne₁ : S₁.Nonempty
  ne₂ : S₂.Nonempty
  ne₃ : S₃.Nonempty
  const₁ : ∀ H ∈ S₁, ∀ c c', gradeP c ≤ 1 → gradeP c' ≤ 1 → H.G c = H.G c'
  const₂ : ∀ s ∈ S₂, ∀ c c', gradeP c ≤ 1 → gradeP c' ≤ 1 → s.F c = s.F c'
  bot₂ : ∀ s ∈ S₂, ∀ c, gradeP c = 2 → s.F c = ⊥
  const₃ : ∀ a ∈ S₃, ∀ c c', gradeP c ≤ 1 → gradeP c' ≤ 1 → a.base.F c = a.base.F c'
  bot₃ : ∀ a ∈ S₃, ∀ c, gradeP c = 2 → a.base.F c = ⊥
  wit₂ : ∀ s ∈ S₂, s.wit st ∈ S₁
  wit₃₁ : ∀ a ∈ S₃, witness1 st.hT a.base.F (a.base.orderly st) ∈ S₁
  wit₃₂ : ∀ a ∈ S₃, a.base.wit2 st ∈ S₂

namespace Family

variable {st} (F : Family st)

/-- The cells: the proper cells and the three families. -/
abbrev X : Type 1 := Prop3 ⊕ (↥F.S₁ ⊕ (↥F.S₂ ⊕ ↥F.S₃))

/-- The graded index of a cell. -/
def cellX : F.X → Finset (Fin 3) × ℕ
  | .inl c => (c.scope, c.gradeP)
  | .inr (.inl _) => (Finset.univ, 1)
  | .inr (.inr (.inl _)) => (Finset.univ, 2)
  | .inr (.inr (.inr _)) => (Finset.univ, 3)

theorem cellX_mem (x : F.X) : F.cellX x ∈ AmalgamationPlan.Plan.gradedPlan Prop3.plan := by
  rcases x with c | H | s | a
  · exact Prop3.cell_mem c
  · change (Finset.univ, 1) ∈ _
    exact AmalgamationPlan.Plan.mem_gradedPlan.mpr ⟨by decide, by decide, by decide⟩
  · change (Finset.univ, 2) ∈ _
    exact AmalgamationPlan.Plan.mem_gradedPlan.mpr ⟨by decide, by decide, by decide⟩
  · change (Finset.univ, 3) ∈ _
    exact AmalgamationPlan.Plan.mem_gradedPlan.mpr ⟨by decide, by decide, by decide⟩

/-- Default cells (for the junk branches of the lower-set embeddings). -/
noncomputable def H₀ : Row1 Prop3.gradeP T := F.ne₁.choose
noncomputable def s₀ : Core2 (gradeP := Prop3.gradeP) (T := T) := F.ne₂.choose
noncomputable def a₀ : CappedCore3 Prop3.gradeP T := F.ne₃.choose

/-- The lower-set embeddings into the fragment's lower sets (junk off the lower sets). -/
noncomputable def toLow1 : F.X → Low1 Prop3.gradeP T
  | .inl c => if h : c.gradeP ≤ 1 then .inl ⟨c, h⟩ else .inr F.H₀
  | .inr (.inl H) => .inr H.1
  | .inr (.inr _) => .inr F.H₀

noncomputable def toLow2 : F.X → Low2 Prop3.gradeP T
  | .inl c => .inl ⟨c, c.gradeP_le_two⟩
  | .inr (.inl H) => .inr (.inl H.1)
  | .inr (.inr (.inl s)) => .inr (.inr s.1)
  | .inr (.inr (.inr _)) => .inr (.inr F.s₀)

noncomputable def toLow3 : F.X → CappedCore3.ExpandedLow3 (gradeP := Prop3.gradeP) (T := T)
  | .inl c => .inl ⟨c, c.gradeP_le_two.trans (by omega)⟩
  | .inr (.inl H) => .inr (.inl H.1)
  | .inr (.inr (.inl s)) => .inr (.inr (.inl s.1))
  | .inr (.inr (.inr a)) => .inr (.inr (.inr a.1))

/-- **The rows**, as total functions on pairs of cells (only the values at cells of the lower set
are read).  Proper rows: the constant `v` at grade one, `⊥` at grade two.  Full-scope rows: the
fragment rows. -/
noncomputable def rowX : F.X → F.X → ExtOrd
  | .inl c, _ => if c.gradeP ≤ 1 then F.v else ⊥
  | .inr (.inl H), y => H.1.row (F.toLow1 y)
  | .inr (.inr (.inl s)), y => s.1.row st (F.toLow2 y)
  | .inr (.inr (.inr a)), y => CappedCore3.expandedRow st a.1 (F.toLow3 y)

/-- The scheme. -/
noncomputable def scheme : CellScheme (ι := Fin 3) Finset.univ :=
  CellScheme.ofFintype F.X Prop3.plan Prop3.isPlan F.cellX F.cellX_mem

/-- The enumeration of the cells. -/
noncomputable def e : F.X ≃ Fin F.scheme.card := Fintype.equivFin F.X

theorem cell_e (x : F.X) : F.scheme.cell (F.e x) = F.cellX x := by
  change F.cellX ((Fintype.equivFin F.X).symm ((Fintype.equivFin F.X) x)) = _
  rw [Equiv.symm_apply_apply]

theorem cell_eq (i : Cell F.scheme) : F.scheme.cell i = F.cellX (F.e.symm i) := rfl

theorem grade_eq (i : Cell F.scheme) : F.scheme.grade i = (F.cellX (F.e.symm i)).2 := rfl
theorem scope_eq (i : Cell F.scheme) : F.scheme.scope i = (F.cellX (F.e.symm i)).1 := rfl

/-! ### Reading the rows -/

theorem toLow1_inl (c : Prop3) (h : c.gradeP ≤ 1) : F.toLow1 (.inl c) = .inl ⟨c, h⟩ := by
  simp only [toLow1, h, ↓reduceDIte]

theorem rowX_H_inl (H : ↥F.S₁) (c : Prop3) (h : c.gradeP ≤ 1) :
    F.rowX (.inr (.inl H)) (.inl c) = H.1.G c := by
  change H.1.row (F.toLow1 (.inl c)) = _
  rw [toLow1_inl F c h]; rfl

theorem rowX_H_H (H H' : ↥F.S₁) : F.rowX (.inr (.inl H)) (.inr (.inl H')) = meet₁ H.1 H'.1 := rfl

theorem rowX_s_inl (s : ↥F.S₂) (c : Prop3) : F.rowX (.inr (.inr (.inl s))) (.inl c) = s.1.F c := rfl
theorem rowX_s_H (s : ↥F.S₂) (H : ↥F.S₁) :
    F.rowX (.inr (.inr (.inl s))) (.inr (.inl H)) = s.1.rho st H.1 := rfl
theorem rowX_s_s (s s' : ↥F.S₂) :
    F.rowX (.inr (.inr (.inl s))) (.inr (.inr (.inl s'))) = meet₂ st s.1 s'.1 := rfl

theorem expandedRow_inl (a : CappedCore3 Prop3.gradeP T) (c : {c : Prop3 // c.gradeP ≤ 3}) :
    CappedCore3.expandedRow st a (.inl c) = a.F c.1 := min_top_right _
theorem expandedRow_H (a : CappedCore3 Prop3.gradeP T) (H : Row1 Prop3.gradeP T) :
    CappedCore3.expandedRow st a (.inr (.inl H)) = a.rho1 st H := min_top_right _
theorem expandedRow_s (a : CappedCore3 Prop3.gradeP T)
    (s : Core2 (gradeP := Prop3.gradeP) (T := T)) :
    CappedCore3.expandedRow st a (.inr (.inr (.inl s))) = a.rho2 st s := min_top_right _

theorem rowX_a_inl (a : ↥F.S₃) (c : Prop3) :
    F.rowX (.inr (.inr (.inr a))) (.inl c) = a.1.F c := expandedRow_inl a.1 _
theorem rowX_a_H (a : ↥F.S₃) (H : ↥F.S₁) :
    F.rowX (.inr (.inr (.inr a))) (.inr (.inl H)) = a.1.rho1 st H.1 := expandedRow_H a.1 _
theorem rowX_a_s (a : ↥F.S₃) (s : ↥F.S₂) :
    F.rowX (.inr (.inr (.inr a))) (.inr (.inr (.inl s))) = a.1.rho2 st s.1 := expandedRow_s a.1 _
theorem rowX_a_a (a b : ↥F.S₃) :
    F.rowX (.inr (.inr (.inr a))) (.inr (.inr (.inr b))) = a.1.meetC st b.1 :=
  CappedCore3.expandedRow_at_capped st a.1 b.1

/-! ### The graded order on the cells -/

theorem gradedLe_inl_full {c : Prop3} {k : ℕ} :
    GradedLe (F.cellX (.inl c)) (Finset.univ, k) ↔ c.gradeP ≤ k :=
  ⟨fun h => h.2, fun h => ⟨Finset.subset_univ _, h⟩⟩

theorem not_gradedLe_full_inl {k : ℕ} {c : Prop3}
    (h : GradedLe (Finset.univ, k) (F.cellX (.inl c))) :
    False :=
  c.scope_ne_univ (Finset.univ_subset_iff.mp h.1)

/-- The cells below a proper cell are proper. -/
theorem below_inl {c : Prop3} {y : F.X} (h : GradedLe (F.cellX y) (F.cellX (.inl c))) :
    ∃ c' : Prop3, y = .inl c' ∧ c'.scope ⊆ c.scope ∧ c'.gradeP ≤ c.gradeP := by
  rcases y with c' | H | s | a
  · exact ⟨c', rfl, h.1, h.2⟩
  all_goals exact absurd h F.not_gradedLe_full_inl

/-! ### Self-visibility and coding of the rows -/

theorem isCodedLabel_mono {k k' : ℕ} {x : ExtOrd} (h : IsCodedLabel k x) (hk : k ≤ k') :
    IsCodedLabel k' x := by
  rcases h with rfl | ⟨i, j, hj, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨i, j, by omega, rfl⟩

/-- Every row value is self-visible at the grade of its cell (orderliness). -/
theorem rowX_selfVis (x y : F.X) (h : GradedLe (F.cellX y) (F.cellX x)) :
    SelfVis (F.cellX y).2 (F.rowX x y) := by
  rcases x with c | H | s | a
  · obtain ⟨c', rfl, -, hg⟩ := F.below_inl h
    change SelfVis c'.gradeP (if c.gradeP ≤ 1 then F.v else ⊥)
    split_ifs with hc
    · exact F.v_vis.mono (hg.trans hc)
    · exact selfVis_bot _
  · rcases y with c' | H' | s' | a'
    · have hc : c'.gradeP ≤ 1 := (F.gradedLe_inl_full).mp h
      rw [rowX_H_inl F H c' hc]; exact H.1.G_orderly c' hc
    · rw [rowX_H_H]; exact meet₁_selfVis _ _
    · exact absurd h.2 (by decide : ¬ ((2 : ℕ) ≤ 1))
    · exact absurd h.2 (by decide : ¬ ((3 : ℕ) ≤ 1))
  · rcases y with c' | H' | s' | a'
    · rw [rowX_s_inl]; exact s.1.F_orderly c' ((F.gradedLe_inl_full).mp h)
    · rw [rowX_s_H]; exact s.1.rho_selfVis st H'.1
    · rw [rowX_s_s]; exact meet₂_selfVis st _ _
    · exact absurd h.2 (by decide : ¬ ((3 : ℕ) ≤ 2))
  · rcases y with c' | H' | s' | a'
    · rw [rowX_a_inl]
      exact selfVis_min (a.1.base.F_orderly c' (c'.gradeP_le_two.trans (by omega)))
        (a.1.η_vis.mono ((F.gradedLe_inl_full).mp h))
    · rw [rowX_a_H]; change SelfVis 1 _
      exact selfVis_min (a.1.base.rho1_selfVis st H'.1) (a.1.η_vis.mono (by omega))
    · rw [rowX_a_s]; change SelfVis 2 _
      exact selfVis_min (a.1.base.rho2_selfVis st s'.1) (a.1.η_vis.mono (by omega))
    · rw [rowX_a_a]; exact CappedCore3.meetC_selfVis st _ _

/-- Every row value is coded at the grade of the row's owner (sharp coding). -/
theorem rowX_coded (x y : F.X) (h : GradedLe (F.cellX y) (F.cellX x)) :
    IsCodedLabel (F.cellX x).2 (F.rowX x y) := by
  rcases x with c | H | s | a
  · change IsCodedLabel c.gradeP (if c.gradeP ≤ 1 then F.v else ⊥)
    split_ifs with hc
    · exact isCodedLabel_mono F.v_coded c.gradeP_pos
    · exact Or.inl rfl
  · rcases y with c' | H' | s' | a'
    · have hc : c'.gradeP ≤ 1 := (F.gradedLe_inl_full).mp h
      rw [rowX_H_inl F H c' hc]
      exact (codedAlphabet_isAlph 1 T).coded _ (H.1.G_mem c' hc)
    · rw [rowX_H_H]; exact (codedAlphabet_isAlph 1 T).coded _ (meet₁_mem_V _ _)
    · exact absurd h.2 (by decide : ¬ ((2 : ℕ) ≤ 1))
    · exact absurd h.2 (by decide : ¬ ((3 : ℕ) ≤ 1))
  · rcases y with c' | H' | s' | a'
    · rw [rowX_s_inl]
      exact (codedAlphabet_isAlph 2 T).coded _ (s.1.F_mem c' ((F.gradedLe_inl_full).mp h))
    · rw [rowX_s_H]; exact (codedAlphabet_isAlph 2 T).coded _ (s.1.rho_mem st H'.1)
    · rw [rowX_s_s]; exact (codedAlphabet_isAlph 2 T).coded _ (meet₂_mem_V st _ _)
    · exact absurd h.2 (by decide : ¬ ((3 : ℕ) ≤ 2))
  · exact CappedCore3.expandedRow_coded st a.1 _

/-! ### The semantics -/

/-- The rows of the scheme, read through the enumeration. -/
noncomputable def rows : Semantics F.scheme where
  E Sig d := F.rowX (F.e.symm Sig) (F.e.symm d.1)
  orderly Sig d := (F.rowX_selfVis (F.e.symm Sig) (F.e.symm d.1) d.2).symm

theorem rows_E (Sig : Cell F.scheme) (d : F.scheme.below (F.scheme.cell Sig)) :
    F.rows.E Sig d = F.rowX (F.e.symm Sig) (F.e.symm d.1) := rfl

/-- **Owner-grade coding.** -/
theorem rows_isCoded : F.rows.IsCoded := fun Sig d =>
  F.rowX_coded (F.e.symm Sig) (F.e.symm d.1) d.2

/-- **Completeness**: every graded pair of the plan is the index of a cell. -/
theorem scheme_isComplete : F.scheme.IsComplete := by
  rintro ⟨B, j⟩ hBJ
  obtain ⟨hB, hj0, hjB⟩ := AmalgamationPlan.Plan.mem_gradedPlan.mp hBJ
  dsimp only at hj0 hjB
  have hcases : ∀ B ∈ Prop3.plan, B = ∅ ∨ B = {0} ∨ B = {1} ∨ B = {2} ∨ B = {0, 1} ∨
      B = {1, 2} ∨ B = Finset.univ := by decide
  rcases hcases B hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · rw [Finset.card_empty] at hjB; omega
  · rw [Finset.card_singleton] at hjB
    obtain rfl : j = 1 := by omega
    exact ⟨F.e (.inl .s0), by rw [cell_e]; rfl⟩
  · rw [Finset.card_singleton] at hjB
    obtain rfl : j = 1 := by omega
    exact ⟨F.e (.inl .s1), by rw [cell_e]; rfl⟩
  · rw [Finset.card_singleton] at hjB
    obtain rfl : j = 1 := by omega
    exact ⟨F.e (.inl .s2), by rw [cell_e]; rfl⟩
  · rw [show ({0, 1} : Finset (Fin 3)).card = 2 by decide] at hjB
    obtain rfl | rfl : j = 1 ∨ j = 2 := by omega
    · exact ⟨F.e (.inl .p01a), by rw [cell_e]; rfl⟩
    · exact ⟨F.e (.inl .p01b), by rw [cell_e]; rfl⟩
  · rw [show ({1, 2} : Finset (Fin 3)).card = 2 by decide] at hjB
    obtain rfl | rfl : j = 1 ∨ j = 2 := by omega
    · exact ⟨F.e (.inl .p12a), by rw [cell_e]; rfl⟩
    · exact ⟨F.e (.inl .p12b), by rw [cell_e]; rfl⟩
  · rw [Finset.card_univ, Fintype.card_fin] at hjB
    obtain rfl | rfl | rfl : j = 1 ∨ j = 2 ∨ j = 3 := by omega
    · exact ⟨F.e (.inr (.inl ⟨F.H₀, F.ne₁.choose_spec⟩)), by rw [cell_e]; rfl⟩
    · exact ⟨F.e (.inr (.inr (.inl ⟨F.s₀, F.ne₂.choose_spec⟩))), by rw [cell_e]; rfl⟩
    · exact ⟨F.e (.inr (.inr (.inr ⟨F.a₀, F.ne₃.choose_spec⟩))), by rw [cell_e]; rfl⟩

/-! ### Consistency: the constant proper values and the locality core -/

/-- Every row is constant on the grade-one proper cells. -/
theorem rowX_proper_const (x : F.X) {c c' : Prop3} (hc : c.gradeP ≤ 1) (hc' : c'.gradeP ≤ 1) :
    F.rowX x (.inl c) = F.rowX x (.inl c') := by
  rcases x with c₀ | H | s | a
  · rfl
  · rw [rowX_H_inl F H c hc, rowX_H_inl F H c' hc']; exact F.const₁ H.1 H.2 c c' hc hc'
  · rw [rowX_s_inl, rowX_s_inl]; exact F.const₂ s.1 s.2 c c' hc hc'
  · rw [rowX_a_inl, rowX_a_inl]
    change min _ _ = min _ _
    rw [F.const₃ a.1 a.2 c c' hc hc']

/-- Every row is `⊥` at a grade-two proper cell of its lower set. -/
theorem rowX_proper_bot (x : F.X) {c : Prop3} (hc : c.gradeP = 2)
    (hx : GradedLe (F.cellX (.inl c)) (F.cellX x)) : F.rowX x (.inl c) = ⊥ := by
  rcases x with c₀ | H | s | a
  · have h2 : c.gradeP ≤ c₀.gradeP := hx.2
    change (if c₀.gradeP ≤ 1 then F.v else ⊥) = ⊥
    rw [ite_eq_right (by omega)]
  · exfalso
    have h2 : c.gradeP ≤ 1 := hx.2
    omega
  · rw [rowX_s_inl]; exact F.bot₂ s.1 s.2 c hc
  · rw [rowX_a_inl]
    change min _ _ = ⊥
    rw [F.bot₃ a.1 a.2 c hc, min_eq_left bot_le]

/-- **The locality core**: for `y` below `x`, the row of `y` transforms to the row of `x` capped at
its value at `y`, along any indexing `ψ` of the lower set of `y`. -/
theorem locality_core (x y : F.X) (hxy : GradedLe (F.cellX y) (F.cellX x)) {D : Type*}
    (ψ : D → F.X) (hψ : ∀ d, GradedLe (F.cellX (ψ d)) (F.cellX y)) :
    TransformsTo (fun d => (F.cellX (ψ d)).2) (fun d => F.rowX y (ψ d))
      (fun d => min (F.rowX x (ψ d)) (F.rowX x y)) := by
  rcases y with c | H | s | a
  · -- a proper cell: constant-to-constant, or forced to `⊥`
    by_cases hc : c.gradeP ≤ 1
    · have hgr : ∀ d, (F.cellX (ψ d)).2 ≤ 1 := fun d => by
        obtain ⟨c', hd, -, hg⟩ := F.below_inl (hψ d)
        rw [hd]; exact hg.trans hc
      have hvis : SelfVis 1 (F.rowX x (.inl c)) :=
        (F.rowX_selfVis x (.inl c) hxy).mono c.gradeP_pos
      refine transformsTo_congr rfl ?_ ?_ (transformsTo_const_const hgr F.v_ne hvis)
      · funext d
        obtain ⟨c', hd, -, -⟩ := F.below_inl (hψ d)
        rw [hd]
        change F.v = if c.gradeP ≤ 1 then F.v else ⊥
        rw [ite_eq_left hc]
      · funext d
        obtain ⟨c', hd, -, hg⟩ := F.below_inl (hψ d)
        rw [hd, F.rowX_proper_const x (hg.trans hc) hc, min_self]
    · have hc2 : c.gradeP = 2 := by have := c.gradeP_le_two; omega
      have hbot : F.rowX x (.inl c) = ⊥ := F.rowX_proper_bot x hc2 hxy
      refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
      funext d
      rw [hbot, min_eq_right bot_le]
  · -- a level-one cell
    have hgr : ∀ d, (F.cellX (ψ d)).2 ≤ 1 := fun d => (hψ d).2
    have hg : (Low1.grade ∘ fun d => F.toLow1 (ψ d)) = fun d => (F.cellX (ψ d)).2 := by
      funext d
      have h := hgr d
      dsimp only [Function.comp_apply]
      rcases hd : ψ d with c' | H'' | s'' | a''
      · rw [hd] at h
        change Low1.grade (F.toLow1 (.inl c')) = c'.gradeP
        rw [toLow1_inl F c' h]; rfl
      · rfl
      · rw [hd] at h; exact absurd h (by decide : ¬ ((2 : ℕ) ≤ 1))
      · rw [hd] at h; exact absurd h (by decide : ¬ ((3 : ℕ) ≤ 1))
    rcases x with c₀ | H' | s' | a'
    · exact absurd hxy F.not_gradedLe_full_inl
    · exact transformsTo_congr hg rfl rfl ((Row1.same1 H.1 H'.1).reindex fun d => F.toLow1 (ψ d))
    · refine transformsTo_congr hg rfl ?_
        ((Core2.cross21 st s'.1 H.1).reindex fun d => F.toLow1 (ψ d))
      funext d
      have h := hgr d
      dsimp only [Function.comp_apply]
      rcases hd : ψ d with c' | H'' | s'' | a''
      · rw [hd] at h
        change min (s'.1.rowOn1 st (F.toLow1 (.inl c'))) _ = min (s'.1.F c') _
        rw [toLow1_inl F c' h]; rfl
      · rfl
      · rw [hd] at h; exact absurd h (by decide : ¬ ((2 : ℕ) ≤ 1))
      · rw [hd] at h; exact absurd h (by decide : ¬ ((3 : ℕ) ≤ 1))
    · refine transformsTo_congr hg rfl ?_
        ((CappedCore3.cross31C st a'.1 H.1).reindex fun d => F.toLow1 (ψ d))
      funext d
      have h := hgr d
      dsimp only [Function.comp_apply]
      rcases hd : ψ d with c' | H'' | s'' | a''
      · rw [hd] at h
        change min (a'.1.rowOn1 st (F.toLow1 (.inl c'))) _ =
          min (CappedCore3.expandedRow st a'.1 (.inl ⟨c', _⟩)) _
        rw [toLow1_inl F c' h, expandedRow_inl, rowX_a_H]; rfl
      · change min (a'.1.rowOn1 st (.inr H''.1)) _ =
          min (CappedCore3.expandedRow st a'.1 (.inr (.inl H''.1))) _
        rw [expandedRow_H, rowX_a_H]; rfl
      · rw [hd] at h; exact absurd h (by decide : ¬ ((2 : ℕ) ≤ 1))
      · rw [hd] at h; exact absurd h (by decide : ¬ ((3 : ℕ) ≤ 1))
  · -- a level-two cell
    have hgr : ∀ d, (F.cellX (ψ d)).2 ≤ 2 := fun d => (hψ d).2
    have hg : (Low2.grade ∘ fun d => F.toLow2 (ψ d)) = fun d => (F.cellX (ψ d)).2 := by
      funext d
      have h := hgr d
      dsimp only [Function.comp_apply]
      rcases hd : ψ d with c' | H'' | s'' | a''
      · rfl
      · rfl
      · rfl
      · rw [hd] at h; exact absurd h (by decide : ¬ ((3 : ℕ) ≤ 2))
    rcases x with c₀ | H' | s' | a'
    · exact absurd hxy F.not_gradedLe_full_inl
    · exact absurd hxy.2 (by decide : ¬ ((2 : ℕ) ≤ 1))
    · exact transformsTo_congr hg rfl rfl
        ((Core2.same2 st s.1 s'.1).reindex fun d => F.toLow2 (ψ d))
    · refine transformsTo_congr hg rfl ?_
        ((CappedCore3.cross32C st a'.1 s.1).reindex fun d => F.toLow2 (ψ d))
      funext d
      have h := hgr d
      dsimp only [Function.comp_apply]
      rcases hd : ψ d with c' | H'' | s'' | a''
      · change min (a'.1.rowOn2 st (.inl ⟨c', _⟩)) _ =
          min (CappedCore3.expandedRow st a'.1 (.inl ⟨c', _⟩)) _
        rw [expandedRow_inl, rowX_a_s]; rfl
      · change min (a'.1.rowOn2 st (.inr (.inl H''.1))) _ =
          min (CappedCore3.expandedRow st a'.1 (.inr (.inl H''.1))) _
        rw [expandedRow_H, rowX_a_s]; rfl
      · change min (a'.1.rowOn2 st (.inr (.inr s''.1))) _ =
          min (CappedCore3.expandedRow st a'.1 (.inr (.inr (.inl s''.1)))) _
        rw [expandedRow_s, rowX_a_s]; rfl
      · rw [hd] at h; exact absurd h (by decide : ¬ ((3 : ℕ) ≤ 2))
  · -- a level-three (capped) cell
    have hg : ((fun d => Low3.grade (CappedCore3.project d)) ∘ fun d => F.toLow3 (ψ d)) =
        fun d => (F.cellX (ψ d)).2 := by
      funext d
      dsimp only [Function.comp_apply]
      rcases ψ d with c' | H'' | s'' | a'' <;> rfl
    rcases x with c₀ | H' | s' | b
    · exact absurd hxy F.not_gradedLe_full_inl
    · exact absurd hxy.2 (by decide : ¬ ((3 : ℕ) ≤ 1))
    · exact absurd hxy.2 (by decide : ¬ ((3 : ℕ) ≤ 2))
    · refine transformsTo_congr hg rfl ?_
        ((CappedCore3.expanded_same3 st a.1 b.1).reindex fun d => F.toLow3 (ψ d))
      funext d
      dsimp only [Function.comp_apply]
      rw [rowX_a_a]
      rfl

/-- **The availability core**: for `y, z` below `x` with the scope of `y` inside that of `z` and
equal grades, a cell `w` of the index of `z` below `x` dominates `y` in the row of `x`. -/
theorem availability_core (x y z : F.X) (hy : GradedLe (F.cellX y) (F.cellX x))
    (hz : GradedLe (F.cellX z) (F.cellX x)) (hs : (F.cellX y).1 ⊆ (F.cellX z).1)
    (hg : (F.cellX y).2 = (F.cellX z).2) :
    ∃ w : F.X, GradedLe (F.cellX w) (F.cellX x) ∧ F.cellX w = F.cellX z ∧
      F.rowX x y ≤ F.rowX x w := by
  rcases z with c | H | s | a
  · -- a proper target: `y` is proper of the same grade; the rows agree there
    rcases y with c' | H' | s' | a'
    · refine ⟨.inl c, hz, rfl, le_of_eq ?_⟩
      have hg' : c'.gradeP = c.gradeP := hg
      by_cases hc : c.gradeP ≤ 1
      · exact F.rowX_proper_const x (by rw [hg']; exact hc) hc
      · have hc2 : c.gradeP = 2 := by have := c.gradeP_le_two; omega
        have hs' : c'.scope ⊆ c.scope := hs
        rw [Prop3.eq_of_grade_two hc2 (hg'.trans hc2) hs']
    all_goals exact absurd (Finset.univ_subset_iff.mp hs) c.scope_ne_univ
  · -- a level-one target
    rcases y with c' | H' | s' | a'
    · have hc : c'.gradeP ≤ 1 := hg.le
      rcases x with c₀ | H'' | s'' | a''
      · exact absurd hz F.not_gradedLe_full_inl
      · refine ⟨.inr (.inl H''), ⟨Finset.subset_univ _, le_rfl⟩, rfl, ?_⟩
        rw [rowX_H_inl F H'' c' hc, rowX_H_H, meet₁_self]
        exact H''.1.G_le c'
      · refine ⟨.inr (.inl ⟨s''.1.wit st, F.wit₂ s''.1 s''.2⟩),
          ⟨Finset.subset_univ _, (by decide : (1 : ℕ) ≤ 2)⟩, rfl, ?_⟩
        rw [rowX_s_inl, rowX_s_H, Core2.rho_wit]
        exact s''.1.F_le c'
      · refine ⟨.inr (.inl ⟨witness1 st.hT a''.1.base.F (a''.1.base.orderly st),
          F.wit₃₁ a''.1 a''.2⟩), ⟨Finset.subset_univ _, (by decide : (1 : ℕ) ≤ 3)⟩, rfl, ?_⟩
        rw [rowX_a_inl, rowX_a_H]
        change min _ _ ≤ min _ _
        rw [Core3.rho1_wit1]
        exact min_le_min (a''.1.base.F_le c') le_rfl
    · exact ⟨.inr (.inl H'), hy, rfl, le_rfl⟩
    · exact absurd hg (by decide : (2 : ℕ) ≠ 1)
    · exact absurd hg (by decide : (3 : ℕ) ≠ 1)
  · -- a level-two target
    rcases y with c' | H' | s' | a'
    · have hc : c'.gradeP = 2 := hg
      refine ⟨.inr (.inr (.inl s)), hz, rfl, ?_⟩
      rw [F.rowX_proper_bot x hc hy]
      exact bot_le
    · exact absurd hg (by decide : (1 : ℕ) ≠ 2)
    · exact ⟨.inr (.inr (.inl s')), hy, rfl, le_rfl⟩
    · exact absurd hg (by decide : (3 : ℕ) ≠ 2)
  · -- a level-three target
    rcases y with c' | H' | s' | a'
    · have hc : c'.gradeP = 3 := hg
      exact absurd hc (by have := c'.gradeP_le_two; omega)
    · exact absurd hg (by decide : (1 : ℕ) ≠ 3)
    · exact absurd hg (by decide : (2 : ℕ) ≠ 3)
    · exact ⟨.inr (.inr (.inr a')), hy, rfl, le_rfl⟩

theorem below_gradedLe {y : F.X} (d : F.scheme.below (F.scheme.cell (F.e y))) :
    GradedLe (F.cellX (F.e.symm d.1)) (F.cellX y) := by
  obtain ⟨i, hi⟩ := d
  rw [cell_e] at hi
  exact hi

/-- **Consistency** (Def. 2.5.12): every row respects the restricted semantics. -/
theorem rows_isConsistent : F.rows.IsConsistent := by
  intro Sig
  obtain ⟨x, rfl⟩ := F.e.surjective Sig
  have hx : F.e.symm (F.e x) = x := F.e.symm_apply_apply x
  refine ⟨F.rows.orderly (F.e x), ?_, ?_⟩
  · rintro ⟨i, hi⟩
    obtain ⟨y, rfl⟩ := F.e.surjective i
    have hy : F.e.symm (F.e y) = y := F.e.symm_apply_apply y
    have hxy : GradedLe (F.cellX y) (F.cellX x) := by rwa [cell_e, cell_e] at hi
    have key := F.locality_core x y hxy (fun d : F.scheme.below (F.scheme.cell (F.e y)) =>
      F.e.symm d.1) F.below_gradedLe
    refine transformsTo_congr rfl ?_ ?_ key
    · funext d
      change F.rowX y (F.e.symm d.1) = F.rowX (F.e.symm (F.e y)) (F.e.symm d.1)
      rw [hy]
    · funext d
      change min (F.rowX x (F.e.symm d.1)) (F.rowX x y) =
        min (F.rowX (F.e.symm (F.e x)) (F.e.symm d.1))
          (F.rowX (F.e.symm (F.e x)) (F.e.symm (F.e y)))
      rw [hx, hy]
  · rintro ⟨i, hi⟩ ⟨i', hi'⟩ hs hg
    obtain ⟨y, rfl⟩ := F.e.surjective i
    obtain ⟨z, rfl⟩ := F.e.surjective i'
    have hy : F.e.symm (F.e y) = y := F.e.symm_apply_apply y
    have hz : F.e.symm (F.e z) = z := F.e.symm_apply_apply z
    have hy' : GradedLe (F.cellX y) (F.cellX x) := by rwa [cell_e, cell_e] at hi
    have hz' : GradedLe (F.cellX z) (F.cellX x) := by rwa [cell_e, cell_e] at hi'
    have hs' : (F.cellX y).1 ⊆ (F.cellX z).1 := by rwa [scope_eq, scope_eq, hy, hz] at hs
    have hg' : (F.cellX y).2 = (F.cellX z).2 := by rwa [grade_eq, grade_eq, hy, hz] at hg
    obtain ⟨w, hw₁, hw₂, hw₃⟩ := F.availability_core x y z hy' hz' hs' hg'
    refine ⟨⟨F.e w, by rw [cell_e, cell_e]; exact hw₁⟩, by rw [cell_e, cell_e]; exact hw₂, ?_⟩
    change F.rowX (F.e.symm (F.e x)) (F.e.symm (F.e y)) ≤
      F.rowX (F.e.symm (F.e x)) (F.e.symm (F.e w))
    rw [hx, hy, F.e.symm_apply_apply w]
    exact hw₃

end Family

end Assembly

/-! ## Bountifulness for the assembled scheme -/

section Bountiful

variable {T : ℕ} {st : Setting Prop3.gradeP T} (F : Family st)

namespace Family

/-- The cell of the scheme carried by `x`, in a lower set. -/
noncomputable def cellOf {BJ : Finset (Fin 3) × ℕ} (x : F.X) (h : GradedLe (F.cellX x) BJ) :
    F.scheme.below BJ := ⟨F.e x, by rw [cell_e]; exact h⟩

theorem cellOf_val {BJ : Finset (Fin 3) × ℕ} (x : F.X) (h : GradedLe (F.cellX x) BJ) :
    (F.cellOf x h).1 = F.e x := rfl

/-- Graded indices determine proper cells. -/
theorem eq_inl_of_cellX_eq {w : F.X} {c : Prop3} (h : F.cellX w = F.cellX (.inl c)) :
    w = .inl c := by
  rcases w with c' | H | s | a
  · have : (c'.scope, c'.gradeP) = (c.scope, c.gradeP) := h
    have hinj : ∀ c c' : Prop3, (c'.scope, c'.gradeP) = (c.scope, c.gradeP) → c' = c := by decide
    rw [hinj c c' this]
  all_goals
    exact absurd (congrArg Prod.fst h) (fun e => c.scope_ne_univ e.symm)

/-- Every cell of a lower set is `cellOf` its underlying `X`-cell. -/
theorem eq_cellOf {BJ : Finset (Fin 3) × ℕ} (d : F.scheme.below BJ) :
    d = F.cellOf (F.e.symm d.1) (by rw [← cell_eq]; exact d.2) := by
  apply Subtype.ext
  rw [cellOf_val, Equiv.apply_symm_apply]

/-- A respecting labelling of a lower set containing a grade-one pair cell takes the same value at
the pair cell and at any grade-one proper cell inside its scope: locality at the pair cell (a
nonbottom constant source) forces the target to be constant, and availability lifts the smaller
cell to the pair cell (the unique cell of its graded index). -/
theorem respects_pair_const {BJ : Finset (Fin 3) × ℕ} {r : F.scheme.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow F.rows BJ r) {c₁ x : Prop3} (hc₁ : c₁.gradeP = 1)
    (hx : x.gradeP = 1) (hxs : x.scope ⊆ c₁.scope) (h₁ : GradedLe (F.cellX (.inl c₁)) BJ) :
    r (F.cellOf (.inl x) ⟨hxs.trans h₁.1,
        by rw [show (F.cellX (.inl x)).2 = 1 from hx]; exact hc₁ ▸ h₁.2⟩) =
      r (F.cellOf (.inl c₁) h₁) := by
  set hx' : GradedLe (F.cellX (.inl x)) BJ :=
    ⟨hxs.trans h₁.1, by rw [show (F.cellX (.inl x)).2 = 1 from hx]; exact hc₁ ▸ h₁.2⟩
  have hxc : GradedLe (F.cellX (.inl x)) (F.cellX (.inl c₁)) :=
    ⟨hxs, by change x.gradeP ≤ c₁.gradeP; rw [hx, hc₁]⟩
  apply le_antisymm
  · -- availability lifts `x` to the (unique) cell of index `c₁`
    obtain ⟨Xi, hcell, hle⟩ := hr.availability (F.cellOf (.inl x) hx') (F.cellOf (.inl c₁) h₁)
      (by rw [scope_eq, scope_eq, cellOf_val, cellOf_val, Equiv.symm_apply_apply,
        Equiv.symm_apply_apply]; exact hxs)
      (by rw [grade_eq, grade_eq, cellOf_val, cellOf_val, Equiv.symm_apply_apply,
        Equiv.symm_apply_apply]; change x.gradeP = c₁.gradeP; rw [hx, hc₁])
    have hXi : Xi = F.cellOf (.inl c₁) h₁ := by
      have h1 : F.cellX (F.e.symm Xi.1) = F.cellX (.inl c₁) := by
        have := hcell
        rw [cellOf_val, cell_e] at this
        exact this
      rw [F.eq_cellOf Xi]
      apply Subtype.ext
      rw [cellOf_val, cellOf_val, F.eq_inl_of_cellX_eq h1]
    rw [hXi] at hle
    exact hle
  · -- locality at `c₁`: constant source, hence constant target
    obtain ⟨g, σ, -, -, -, -, -, hrow⟩ := hr.locality (F.cellOf (.inl c₁) h₁)
    have e₁ : min (r (F.cellOf (.inl x) hx')) (r (F.cellOf (.inl c₁) h₁)) =
        min (σ (F.rowX (F.e.symm (F.e (.inl c₁))) (F.e.symm (F.e (.inl x)))))
          (g (F.scheme.grade (F.e (.inl x)))) :=
      hrow ⟨F.e (.inl x), by
        change GradedLe (F.scheme.cell (F.e (.inl x))) (F.scheme.cell (F.e (.inl c₁)))
        rw [cell_e, cell_e]; exact hxc⟩
    have e₂ : min (r (F.cellOf (.inl c₁) h₁)) (r (F.cellOf (.inl c₁) h₁)) =
        min (σ (F.rowX (F.e.symm (F.e (.inl c₁))) (F.e.symm (F.e (.inl c₁)))))
          (g (F.scheme.grade (F.e (.inl c₁)))) :=
      hrow ⟨F.e (.inl c₁), by
        change GradedLe (F.scheme.cell (F.e (.inl c₁))) (F.scheme.cell (F.e (.inl c₁)))
        exact GradedLe.refl _⟩
    rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply] at e₁
    rw [Equiv.symm_apply_apply] at e₂
    have hsrc : F.rowX (.inl c₁) (.inl x) = F.rowX (.inl c₁) (.inl c₁) := rfl
    have hgr : F.scheme.grade (F.e (.inl x)) = F.scheme.grade (F.e (.inl c₁)) := by
      rw [grade_eq, grade_eq, Equiv.symm_apply_apply, Equiv.symm_apply_apply]
      change x.gradeP = c₁.gradeP
      rw [hx, hc₁]
    rw [hsrc, hgr, ← e₂, min_self] at e₁
    exact min_eq_right_iff.mp e₁

/-- A respecting labelling is `⊥` at every grade-two proper cell of its lower set (the mute row). -/
theorem respects_bot_grade_two {BJ : Finset (Fin 3) × ℕ} {r : F.scheme.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow F.rows BJ r) {c : Prop3} (hc : c.gradeP = 2)
    (h : GradedLe (F.cellX (.inl c)) BJ) : r (F.cellOf (.inl c) h) = ⊥ := by
  obtain ⟨g, σ, -, -, hbot, -, -, hrow⟩ := hr.locality (F.cellOf (.inl c) h)
  have e : min (r (F.cellOf (.inl c) h)) (r (F.cellOf (.inl c) h)) =
      min (σ (F.rowX (F.e.symm (F.e (.inl c))) (F.e.symm (F.e (.inl c)))))
        (g (F.scheme.grade (F.e (.inl c)))) :=
    hrow ⟨F.e (.inl c), by
      change GradedLe (F.scheme.cell (F.e (.inl c))) (F.scheme.cell (F.e (.inl c)))
      exact GradedLe.refl _⟩
  rw [Equiv.symm_apply_apply, min_self] at e
  have hsrc : F.rowX (.inl c) (.inl c) = ⊥ := by
    change (if c.gradeP ≤ 1 then F.v else ⊥) = ⊥
    rw [ite_eq_right (by omega)]
  rw [hsrc, hbot, min_eq_left bot_le] at e
  exact e

/-- **The remaining obligation**: the instances of bountifulness from a proper-scope pair to a
full-scope pair.  For the constant proper part every respecting labelling of a proper lower set
is a constant `u'` on its grade-one cells; the obligation is a **relabelling of the full-scope
cells**: given `q` respecting `E⟨A,j⟩` (constant `u` on the grade-one proper cells) and `u'`
with `u' ∧ γ = u ∧ γ`, produce `q'` respecting `E⟨A,j⟩` with proper value `u'` and
`q' ∧ γ = q ∧ γ`.  When `u < γ` this is `q' = q` (then `u' = u`); the content is the case
`γ ≤ u, u'`, where the full-scope labels above `γ` must be re-fitted to the new proper value. -/
def ProperToFull : Prop :=
  ∀ (CI : Finset (Fin 3) × ℕ) (j : ℕ), CI ∈ AmalgamationPlan.Plan.gradedPlan Prop3.plan →
    CI.1 ≠ Finset.univ → (Finset.univ, j) ∈ AmalgamationPlan.Plan.gradedPlan Prop3.plan →
    (h : GradedLe CI (Finset.univ, j)) →
    ∀ (p : F.scheme.below CI → ExtOrd) (q : F.scheme.below (Finset.univ, j) → ExtOrd)
      (γ : ExtOrd), RespectsSemanticsBelow F.rows CI p →
      RespectsSemanticsBelow F.rows (Finset.univ, j) q →
      extVisibilityReplace γ j j = γ →
      (∀ d : F.scheme.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) →
      ∃ q' : F.scheme.below (Finset.univ, j) → ExtOrd,
        RespectsSemanticsBelow F.rows (Finset.univ, j) q' ∧
        (∀ d, min (q' d) γ = min (q d) γ) ∧
        (∀ d : F.scheme.below CI, q' (CellScheme.below.mono h d) = p d)

/-- Every cell of a proper lower set is a proper cell. -/
theorem exists_inl_of_proper {B : Finset (Fin 3)} (hB : B ≠ Finset.univ) {j : ℕ}
    (d : F.scheme.below (B, j)) : ∃ c : Prop3, F.e.symm d.1 = .inl c := by
  have h : GradedLe (F.cellX (F.e.symm d.1)) (B, j) := by rw [← cell_eq]; exact d.2
  rcases hx : F.e.symm d.1 with c | H | s' | a
  · exact ⟨c, rfl⟩
  all_goals
    rw [hx] at h
    exact absurd (Finset.univ_subset_iff.mp h.1) hB

/-- **Respecting labellings of a proper lower set are constant on its grade-one cells.** -/
theorem respects_proper_const {B : Finset (Fin 3)} (hBp : B ∈ Prop3.plan) (hB : B ≠ Finset.univ)
    {j : ℕ} {r : F.scheme.below (B, j) → ExtOrd} (hr : RespectsSemanticsBelow F.rows (B, j) r)
    {c c' : Prop3} (hc : c.gradeP = 1) (hc' : c'.gradeP = 1)
    (h : GradedLe (F.cellX (.inl c)) (B, j)) (h' : GradedLe (F.cellX (.inl c')) (B, j)) :
    r (F.cellOf (.inl c) h) = r (F.cellOf (.inl c') h') := by
  rcases Prop3.grade_one_connected B hBp hB c c' hc hc' h.1 h'.1 with
    rfl | ⟨c₁, hc₁, hs₁, hcs, hcs'⟩
  · rfl
  · have h₁ : GradedLe (F.cellX (.inl c₁)) (B, j) :=
      ⟨hs₁, by change c₁.gradeP ≤ j; rw [hc₁]; exact hc ▸ h.2⟩
    rw [F.respects_pair_const hr hc₁ hc hcs h₁, F.respects_pair_const hr hc₁ hc' hcs' h₁]

/-- **Respecting labellings of a full-scope lower set are constant on the grade-one proper
cells** (the two pair cells connect the three singletons). -/
theorem respects_full_const {j : ℕ} {r : F.scheme.below (Finset.univ, j) → ExtOrd}
    (hr : RespectsSemanticsBelow F.rows (Finset.univ, j) r) (hj : 1 ≤ j)
    {c c' : Prop3} (hc : c.gradeP = 1) (hc' : c'.gradeP = 1) :
    r (F.cellOf (.inl c) ⟨Finset.subset_univ _, by change c.gradeP ≤ j; omega⟩) =
      r (F.cellOf (.inl c') ⟨Finset.subset_univ _, by change c'.gradeP ≤ j; omega⟩) := by
  have h01 : GradedLe (F.cellX (.inl .p01a)) (Finset.univ, j) := ⟨Finset.subset_univ _, hj⟩
  have h12 : GradedLe (F.cellX (.inl .p12a)) (Finset.univ, j) := ⟨Finset.subset_univ _, hj⟩
  -- every grade-one cell agrees with `s1`
  have key : ∀ c : Prop3, (hc : c.gradeP = 1) →
      r (F.cellOf (.inl c) ⟨Finset.subset_univ _, by change c.gradeP ≤ j; omega⟩) =
        r (F.cellOf (.inl .s1) ⟨Finset.subset_univ _, hj⟩) := by
    intro c hc
    rcases Prop3.grade_one_in_pair c hc with hs | hs
    · exact (F.respects_pair_const hr rfl hc hs h01).trans
        (F.respects_pair_const hr rfl rfl (by decide) h01).symm
    · exact (F.respects_pair_const hr rfl hc hs h12).trans
        (F.respects_pair_const hr rfl rfl (by decide) h12).symm
  rw [key c hc, key c' hc']

/-- The constant labelling of a lower set: `u` at the grade-one cells, `⊥` at the others. -/
noncomputable def constLabel (BJ : Finset (Fin 3) × ℕ) (u : ExtOrd) : F.scheme.below BJ → ExtOrd :=
  fun d => if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u else ⊥

/-- **Constant labellings respect the constant proper part** on every proper lower set. -/
theorem respects_constLabel {B : Finset (Fin 3)} (hB : B ≠ Finset.univ) (j : ℕ) {u : ExtOrd}
    (hu : SelfVis 1 u) : RespectsSemanticsBelow F.rows (B, j) (F.constLabel (B, j) u) := by
  refine ⟨?_, ?_, ?_⟩
  · intro d
    have : SelfVis (F.cellX (F.e.symm d.1)).2 (F.constLabel (B, j) u d) := by
      change SelfVis (F.cellX (F.e.symm d.1)).2 (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u else ⊥)
      split_ifs with hd
      · exact hu.mono hd
      · exact selfVis_bot _
    exact this.symm
  · intro Sig
    obtain ⟨c, hc⟩ := F.exists_inl_of_proper hB Sig
    have hSig : ∀ d : F.scheme.below (F.scheme.cell Sig.1),
        (F.cellX (F.e.symm d.1)).2 ≤ c.gradeP := fun d => by
      have h2 : (F.cellX (F.e.symm d.1)).2 ≤ (F.cellX (F.e.symm Sig.1)).2 := d.2.2
      rw [hc] at h2
      exact h2
    by_cases hc1 : c.gradeP ≤ 1
    · have hgr : ∀ d : F.scheme.below (F.scheme.cell Sig.1), F.scheme.grade d.1 ≤ 1 :=
        fun d => (hSig d).trans hc1
      refine transformsTo_congr rfl ?_ ?_ (transformsTo_const_const hgr F.v_ne hu)
      · funext d
        change F.v = F.rowX (F.e.symm Sig.1) (F.e.symm d.1)
        rw [hc]
        change F.v = if c.gradeP ≤ 1 then F.v else ⊥
        rw [ite_eq_left hc1]
      · funext d
        change u = min (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u else ⊥)
          (if (F.cellX (F.e.symm Sig.1)).2 ≤ 1 then u else ⊥)
        rw [ite_eq_left ((hSig d).trans hc1), hc]
        change u = min u (if c.gradeP ≤ 1 then u else ⊥)
        rw [ite_eq_left hc1, min_self]
    · refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
      funext d
      change ⊥ = min (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u else ⊥)
        (if (F.cellX (F.e.symm Sig.1)).2 ≤ 1 then u else ⊥)
      rw [hc]
      change ⊥ = min (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u else ⊥)
        (if c.gradeP ≤ 1 then u else ⊥)
      rw [ite_eq_right hc1, min_eq_right bot_le]
  · intro Sig Xi₀ hs hg
    refine ⟨Xi₀, rfl, le_of_eq ?_⟩
    change (if (F.cellX (F.e.symm Sig.1)).2 ≤ 1 then u else ⊥) =
      if (F.cellX (F.e.symm Xi₀.1)).2 ≤ 1 then u else ⊥
    have : (F.cellX (F.e.symm Sig.1)).2 = (F.cellX (F.e.symm Xi₀.1)).2 := hg
    rw [this]

/-- **Bountifulness between proper-scope pairs**: the extension is the constant labelling at the
grade-one value of `p`. -/
theorem bountiful_proper {CI BJ : Finset (Fin 3) × ℕ}
    (hCI : CI ∈ AmalgamationPlan.Plan.gradedPlan Prop3.plan)
    (hBJ : BJ ∈ AmalgamationPlan.Plan.gradedPlan Prop3.plan) (h : GradedLe CI BJ)
    (hB : BJ.1 ≠ Finset.univ)
    (p : F.scheme.below CI → ExtOrd) (q : F.scheme.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow F.rows CI p) (hq : RespectsSemanticsBelow F.rows BJ q)
    (hagree : ∀ d : F.scheme.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : F.scheme.below BJ → ExtOrd, RespectsSemanticsBelow F.rows BJ q' ∧
      (∀ d : F.scheme.below BJ, min (q' d) γ = min (q d) γ) ∧
      (∀ d : F.scheme.below CI, q' (CellScheme.below.mono h d) = p d) := by
  obtain ⟨B, j⟩ := BJ
  obtain ⟨C, i⟩ := CI
  have hBp : B ∈ Prop3.plan := (AmalgamationPlan.Plan.mem_gradedPlan.mp hBJ).1
  obtain ⟨hCp, hi0, hiC⟩ := AmalgamationPlan.Plan.mem_gradedPlan.mp hCI
  dsimp only at hi0 hiC hB
  have hC : C ≠ Finset.univ := fun e => hB (Finset.univ_subset_iff.mp (e ▸ h.1))
  -- a point of the smaller face, and its singleton cell
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (lt_of_lt_of_le hi0 hiC)
  have hxC : GradedLe (F.cellX (.inl (Prop3.single x))) (C, i) := by
    refine ⟨?_, ?_⟩
    · change (Prop3.single x).scope ⊆ C
      rw [Prop3.scope_single]; exact Finset.singleton_subset_iff.mpr hx
    · change (Prop3.single x).gradeP ≤ i
      rw [Prop3.gradeP_single]; exact hi0
  set u' := p (F.cellOf (.inl (Prop3.single x)) hxC) with hu'
  have hu'vis : SelfVis 1 u' := by
    have h1 : SelfVis (F.scheme.grade (F.e (.inl (Prop3.single x)))) u' :=
      (hp.orderly (F.cellOf (.inl (Prop3.single x)) hxC)).symm
    rw [grade_eq, Equiv.symm_apply_apply] at h1
    have h2 : (F.cellX (.inl (Prop3.single x))).2 = 1 := Prop3.gradeP_single x
    rw [h2] at h1
    exact h1
  -- the values of `p` and `q` on their lower sets
  have hp_val : ∀ d : F.scheme.below (C, i), p d = F.constLabel (C, i) u' d := by
    intro d
    obtain ⟨c, hc⟩ := F.exists_inl_of_proper hC d
    have hd : GradedLe (F.cellX (.inl c)) (C, i) := by rw [← hc, ← cell_eq]; exact d.2
    have hd_eq : d = F.cellOf (.inl c) hd := by
      apply Subtype.ext; rw [cellOf_val, ← hc, Equiv.apply_symm_apply]
    change p d = if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u' else ⊥
    rw [hc, hd_eq]
    change p (F.cellOf (.inl c) hd) = if c.gradeP ≤ 1 then u' else ⊥
    split_ifs with hc1
    · have hc1' : c.gradeP = 1 := by have := c.gradeP_pos; omega
      rw [hu']
      exact F.respects_proper_const hCp hC hp hc1' (Prop3.gradeP_single x) hd hxC
    · exact F.respects_bot_grade_two hp (by have := c.gradeP_le_two; omega) hd
  have hq_val : ∀ d : F.scheme.below (B, j), q d =
      F.constLabel (B, j)
        (q (CellScheme.below.mono h (F.cellOf (.inl (Prop3.single x)) hxC))) d := by
    intro d
    obtain ⟨c, hc⟩ := F.exists_inl_of_proper hB d
    have hd : GradedLe (F.cellX (.inl c)) (B, j) := by rw [← hc, ← cell_eq]; exact d.2
    have hd_eq : d = F.cellOf (.inl c) hd := by
      apply Subtype.ext; rw [cellOf_val, ← hc, Equiv.apply_symm_apply]
    change q d = if (F.cellX (F.e.symm d.1)).2 ≤ 1 then _ else ⊥
    rw [hc, hd_eq]
    change q (F.cellOf (.inl c) hd) = if c.gradeP ≤ 1 then _ else ⊥
    have hxB : GradedLe (F.cellX (.inl (Prop3.single x))) (B, j) := hxC.trans h
    have e' : CellScheme.below.mono h (F.cellOf (.inl (Prop3.single x)) hxC) =
        F.cellOf (.inl (Prop3.single x)) hxB := rfl
    rw [e']
    split_ifs with hc1
    · have hc1' : c.gradeP = 1 := by have := c.gradeP_pos; omega
      exact F.respects_proper_const hBp hB hq hc1' (Prop3.gradeP_single x) hd hxB
    · exact F.respects_bot_grade_two hq (by have := c.gradeP_le_two; omega) hd
  refine ⟨F.constLabel (B, j) u', F.respects_constLabel hB j hu'vis, ?_, ?_⟩
  · intro d
    rw [hq_val d]
    change min (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u' else ⊥) γ =
      min (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then _ else ⊥) γ
    split_ifs
    · have := hagree (F.cellOf (.inl (Prop3.single x)) hxC)
      rw [this]
    · rfl
  · intro d
    rw [hp_val d]
    rfl

/-- **Bountifulness from the remaining obligation**: full-scope pairs by `bountiful_full_scope`,
proper-scope pairs by `bountiful_proper`, and proper-to-full by the hypothesis. -/
theorem isBountiful_of_properToFull (H : F.ProperToFull) : F.rows.IsBountiful := by
  intro CI BJ hCI hBJ h hne p q γ hp hq hγ hagree
  by_cases hB : BJ.1 = Finset.univ
  · by_cases hC : CI.1 = Finset.univ
    · obtain ⟨B, j⟩ := BJ
      obtain ⟨C, i⟩ := CI
      dsimp only at hB hC
      subst hB hC
      exact bountiful_full_scope F.rows h p q γ hp hq hγ hagree
    · obtain ⟨B, j⟩ := BJ
      dsimp only at hB
      subst hB
      exact H CI j hCI hC hBJ h p q γ hp hq hγ hagree
  · exact F.bountiful_proper hCI hBJ h hB p q γ hp hq hagree

/-- **The assembled domain with its associated semantics**, conditional on the remaining
proper-to-full bountifulness obligation. -/
noncomputable def toSemScheme (H : F.ProperToFull) : SemScheme 3 where
  scheme := F.scheme
  rows := F.rows
  rows_coded := F.rows_isCoded
  consistent := F.rows_isConsistent
  bountiful := F.isBountiful_of_properToFull H
  complete := F.scheme_isComplete

/-- **The remaining obligation, sharpened — the relabelling lemma.**  For a full-scope lower set
`D⟨A,j⟩`, a respecting labelling `q`, a cap `γ` self-visible at `j`, and a new grade-one proper
value `u'` (self-visible at one) agreeing with the old one below `γ`: a respecting `q'` agreeing
with `q` below `γ` and taking the value `u'` at the singleton cell `s0` (hence, by
`respects_full_const`, at every grade-one proper cell).  Only the case `γ ≤ u, u'` has content. -/
def Relabel : Prop :=
  ∀ (j : ℕ) (hj : 1 ≤ j), j ≤ 3 →
    ∀ (q : F.scheme.below (Finset.univ, j) → ExtOrd),
      RespectsSemanticsBelow F.rows (Finset.univ, j) q →
      ∀ (γ u' : ExtOrd), extVisibilityReplace γ j j = γ → SelfVis 1 u' →
        min u' γ = min (q (F.cellOf (.inl .s0) ⟨Finset.subset_univ _, hj⟩)) γ →
        ∃ q' : F.scheme.below (Finset.univ, j) → ExtOrd,
          RespectsSemanticsBelow F.rows (Finset.univ, j) q' ∧
          (∀ d, min (q' d) γ = min (q d) γ) ∧
          q' (F.cellOf (.inl .s0) ⟨Finset.subset_univ _, hj⟩) = u'

/-- **The reduction**: the relabelling lemma gives every proper-to-full instance of bountifulness
(the constant proper part forces `p` to be its grade-one constant and `⊥` at grade two). -/
theorem properToFull_of_relabel (H : F.Relabel) : F.ProperToFull := by
  intro CI j hCI hC hj h p q γ hp hq hγ hagree
  obtain ⟨C, i⟩ := CI
  obtain ⟨hCp, hi0, hiC⟩ := AmalgamationPlan.Plan.mem_gradedPlan.mp hCI
  obtain ⟨-, hj0, hj3⟩ := AmalgamationPlan.Plan.mem_gradedPlan.mp hj
  dsimp only at hCp hi0 hiC hC hj0 hj3
  rw [Finset.card_univ, Fintype.card_fin] at hj3
  have hj1 : 1 ≤ j := hj0
  -- the singleton cell of a point of `C`
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (lt_of_lt_of_le hi0 hiC)
  have hxC : GradedLe (F.cellX (.inl (Prop3.single x))) (C, i) := by
    refine ⟨?_, ?_⟩
    · change (Prop3.single x).scope ⊆ C
      rw [Prop3.scope_single]; exact Finset.singleton_subset_iff.mpr hx
    · change (Prop3.single x).gradeP ≤ i
      rw [Prop3.gradeP_single]; exact hi0
  set u' := p (F.cellOf (.inl (Prop3.single x)) hxC) with hu'
  have hu'vis : SelfVis 1 u' := by
    have h1 : SelfVis (F.scheme.grade (F.e (.inl (Prop3.single x)))) u' :=
      (hp.orderly (F.cellOf (.inl (Prop3.single x)) hxC)).symm
    rw [grade_eq, Equiv.symm_apply_apply] at h1
    have h2 : (F.cellX (.inl (Prop3.single x))).2 = 1 := Prop3.gradeP_single x
    rw [h2] at h1
    exact h1
  have hs0 : GradedLe (F.cellX (.inl .s0)) (Finset.univ, j) := ⟨Finset.subset_univ _, hj1⟩
  -- agreement transported to `s0` through the constancy of `q`
  have hag : min u' γ = min (q (F.cellOf (.inl .s0) hs0)) γ := by
    have e := hagree (F.cellOf (.inl (Prop3.single x)) hxC)
    have e' : CellScheme.below.mono h (F.cellOf (.inl (Prop3.single x)) hxC) =
        F.cellOf (.inl (Prop3.single x)) (hxC.trans h) := rfl
    rw [e', F.respects_full_const hq hj1 (c' := Prop3.s0) (Prop3.gradeP_single x) rfl] at e
    exact e.symm
  obtain ⟨q', hq', hq'γ, hq's0⟩ := H j hj1 hj3 q hq γ u' hγ hu'vis hag
  refine ⟨q', hq', hq'γ, ?_⟩
  intro d
  obtain ⟨c, hc⟩ := F.exists_inl_of_proper hC d
  have hd : GradedLe (F.cellX (.inl c)) (C, i) := by rw [← hc, ← cell_eq]; exact d.2
  have hd_eq : d = F.cellOf (.inl c) hd := by
    apply Subtype.ext; rw [cellOf_val, ← hc, Equiv.apply_symm_apply]
  rw [hd_eq]
  have e' : CellScheme.below.mono h (F.cellOf (.inl c) hd) = F.cellOf (.inl c) (hd.trans h) := rfl
  rw [e']
  by_cases hc1 : c.gradeP ≤ 1
  · have hc1' : c.gradeP = 1 := by have := c.gradeP_pos; omega
    rw [F.respects_full_const hq' hj1 (c' := Prop3.s0) hc1' rfl, hq's0, hu']
    exact F.respects_proper_const hCp hC hp (Prop3.gradeP_single x) hc1' hxC hd
  · have hc2 : c.gradeP = 2 := by have := c.gradeP_le_two; omega
    rw [F.respects_bot_grade_two hq' hc2 (hd.trans h), F.respects_bot_grade_two hp hc2 hd]

/-- **The grade-one reduction of the relabelling obligation** (contributed as a review scout,
2026-09-05): `Relabel` is equivalent to its case `j = 1`.  Restrict the labelling to `⟨A,1⟩`
(`RespectsSemanticsBelow.mono`), relabel there, and extend back to `⟨A,j⟩` by
`bountiful_full_scope`, so the higher-grade labels become `q ∧ γ` and their locality witnesses
are the capped originals — no higher-grade shifter is synthesized. -/
theorem relabel_iff_gradeOne :
    F.Relabel ↔
      ∀ (q : F.scheme.below (Finset.univ, 1) → ExtOrd),
        RespectsSemanticsBelow F.rows (Finset.univ, 1) q →
        ∀ (γ u' : ExtOrd), SelfVis 1 γ → SelfVis 1 u' →
          min u' γ = min (q (F.cellOf (.inl .s0)
            ⟨Finset.subset_univ _, le_rfl⟩)) γ →
          ∃ q' : F.scheme.below (Finset.univ, 1) → ExtOrd,
            RespectsSemanticsBelow F.rows (Finset.univ, 1) q' ∧
            (∀ d, min (q' d) γ = min (q d) γ) ∧
            q' (F.cellOf (.inl .s0) ⟨Finset.subset_univ _, le_rfl⟩) = u' := by
  constructor
  · intro H
    exact H 1 le_rfl (by omega)
  · intro H j hj _ q hq γ u' hγ hu' he
    let h : GradedLe ((Finset.univ : Finset (Fin 3)), 1) (Finset.univ, j) :=
      ⟨Finset.Subset.refl _, hj⟩
    let q₁ := fun d => q (CellScheme.below.mono h d)
    have hq₁ := hq.mono h
    obtain ⟨p, hp, he₁, hu₁⟩ := H q₁ hq₁ γ u'
      ((show SelfVis j γ from hγ).mono hj) hu' he
    obtain ⟨q', hq', he', hrestrict⟩ := bountiful_full_scope F.rows h p q γ hp hq hγ
      (fun d => (he₁ d).symm)
    refine ⟨q', hq', he', ?_⟩
    exact (hrestrict (F.cellOf (.inl .s0)
      ⟨Finset.subset_univ _, le_rfl⟩)).trans hu₁

end Family

end Bountiful

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.FullScopeZeroExtension
section _Consolidated_005

/-!
# Extending a full-scope lower labelling by bottom

This explicit extension preserves respect for every semantics: lower-grade controllers see
the original labelling, and every higher controller has bottom target. Availability stays
within a grade. No consistency, completeness, or bountifulness assumption is required.
This is a grade extension, not an extension across a proper scope.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {K : ℕ}

namespace CellScheme

/-- A lower labelling at full scope, with bottom at every higher-grade cell. -/
noncomputable def zeroAbove (q : D.below (A, K) → ExtOrd) (d : Cell D) : ExtOrd :=
  if hd : D.grade d ≤ K then
    q ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩ else ⊥

theorem zeroAbove_low (q : D.below (A, K) → ExtOrd) (d : D.below (A, K)) :
    zeroAbove q d.1 = q d := by
  have hd : D.grade d.1 ≤ K := d.2.2
  rw [zeroAbove, dite_of_pos hd]
  rfl

theorem zeroAbove_high (q : D.below (A, K) → ExtOrd) {d : Cell D} (hd : ¬ D.grade d ≤ K) :
    zeroAbove q d = ⊥ := by rw [zeroAbove, dite_of_neg hd]

end CellScheme

/-- Extending a respecting full-scope lower labelling by bottom preserves respect. -/
theorem RespectsSemanticsBelow.zeroAbove {sem : Semantics D} {q : D.below (A, K) → ExtOrd}
    (hq : RespectsSemanticsBelow sem (A, K) q) :
    RespectsSemantics sem (CellScheme.zeroAbove q) := by
  have mem (d : Cell D) (hd : D.grade d ≤ K) : GradedLe (D.cell d) (A, K) :=
    ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩
  refine ⟨?_, ?_, ?_⟩
  · intro d
    by_cases hd : D.grade d ≤ K
    · rw [CellScheme.zeroAbove_low q ⟨d, mem d hd⟩]
      exact hq.orderly ⟨d, mem d hd⟩
    · rw [CellScheme.zeroAbove_high q hd]
      exact (extVisibilityReplace_bot _ _).symm
  · intro Sig
    by_cases hSig : D.grade Sig ≤ K
    · refine transformsTo_congr rfl rfl ?_ (hq.locality ⟨Sig, mem Sig hSig⟩)
      funext d
      rw [CellScheme.zeroAbove_low q ⟨Sig, mem Sig hSig⟩,
        CellScheme.zeroAbove_low q ⟨d.1, mem d.1 (d.2.2.trans hSig)⟩]
      rfl
    · refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
      funext d
      rw [CellScheme.zeroAbove_high q hSig, min_eq_right bot_le]
  · intro Sig Xi₀ hs hg
    by_cases hSig : D.grade Sig ≤ K
    · have hXi₀ : D.grade Xi₀ ≤ K := hg ▸ hSig
      obtain ⟨Xi, hc, hle⟩ :=
        hq.availability ⟨Sig, mem Sig hSig⟩ ⟨Xi₀, mem Xi₀ hXi₀⟩ hs hg
      refine ⟨Xi.1, hc, ?_⟩
      rw [CellScheme.zeroAbove_low q ⟨Sig, mem Sig hSig⟩, CellScheme.zeroAbove_low q Xi]
      exact hle
    · exact ⟨Xi₀, rfl, by rw [CellScheme.zeroAbove_high q hSig]; exact bot_le⟩

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GradeTailCap
section _Consolidated_006

/-! # Explicit grade-tail capping

This exposes the unchanged-prefix special case of the construction in
`bountiful_full_scope`. Grades at most `i` stay literal; only larger grades
are capped. In particular the cap need not fix the lower-grade values.
No source row is changed and no extension-existence hypothesis is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {BJ : Finset ι × ℕ}

/-- Keep the lower-grade prefix, capping only the grade tail. -/
noncomputable def gradeTailCap (i : ℕ) (η : ExtOrd)
    (q : D.below BJ → ExtOrd) (d : D.below BJ) : ExtOrd :=
  if D.grade d.1 ≤ i then q d else min (q d) η

/-- Explicit respect preservation, including the original availability witnesses. -/
theorem RespectsSemanticsBelow.gradeTailCap {sem : Semantics D}
    {q : D.below BJ → ExtOrd} (hq : RespectsSemanticsBelow sem BJ q)
    (i : ℕ) {η : ExtOrd} (hη : SelfVis BJ.2 η) :
    RespectsSemanticsBelow sem BJ (gradeTailCap i η q) := by
  classical
  by_cases hi : i ≤ BJ.2
  · let u : D.below BJ → ExtOrd := fun d => min (q d) η
    let v : D.below (BJ.1, i) → ExtOrd :=
      fun d => q (GradeTailRestoration.lowerIncl hi d)
    have hv : RespectsSemanticsBelow sem (BJ.1, i) v :=
      hq.mono (show GradedLe (BJ.1, i) BJ from ⟨Finset.Subset.refl _, hi⟩)
    have hcap : ∀ d, min (v d) η = min (u (GradeTailRestoration.lowerIncl hi d)) η := by
      intro d
      dsimp only [v, u]
      rw [min_assoc, min_self]
    have he : Knight.gradeTailCap i η q = GradeTailRestoration.splice u v := by
      funext d
      dsimp only [Knight.gradeTailCap, GradeTailRestoration.splice]
      split_ifs <;> rfl
    rw [he]
    exact GradeTailRestoration.splice_respects hi (hq.cap hη) hv
      (fun _ _ => min_le_right _ _) hcap
  · have he : Knight.gradeTailCap i η q = q := by
      funext d
      exact ite_eq_left (d.2.2.trans (not_le.mp hi).le)
    rw [he]
    exact hq

theorem gradeTailCap_eq {q : D.below BJ → ExtOrd} {i : ℕ} {η : ExtOrd}
    {d : D.below BJ} (hd : D.grade d.1 ≤ i) : gradeTailCap i η q d = q d :=
  ite_eq_left hd

theorem gradeTailCap_capped (q : D.below BJ → ExtOrd) (i : ℕ) (η : ExtOrd)
    (d : D.below BJ) : min (gradeTailCap i η q d) η = min (q d) η := by
  unfold gradeTailCap
  split_ifs <;> simp only [min_assoc, min_self]

end VaughtConjecture.Knight

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.PullbackSemantics
section _Consolidated_007

/-! # Pullback semantics along a graded retraction, with mute cells

A scheme `D'` whose cells retract onto the cells of a scheme `D` carrying a semantics `sem`:
`ret : Cell D' → Cell D` preserves grades and scope inclusions on the non-mute cells.  The
**pullback semantics** (`Semantics.pullback`) gives a non-mute cell `x` the row of `ret x` read
through `ret`, and a mute cell the row `⊥`.

* It is **coded** when `sem` is, and **consistent** when `sem` is, provided mute cells never lie
  below non-mute cells and `ret` has **sections over graded indices**: for every non-mute cell `Xi₀`
  and old cell `Xi'` of the graded index of `ret Xi₀`, some cell of the graded index of `Xi₀`
  retracts to `Xi'` (availability witnesses lift; `Semantics.pullback_isConsistent`).
* **Respect transports** both ways along a bijective retraction of lower sets
  (`RespectsSemanticsBelow.of_pullback`, `RespectsSemanticsBelow.pullback`), and the pullback of a
  respecting labelling along a retraction with sections respects (`pullback_of_sect`).
* **Bountifulness transports** along bijective retractions of both lower sets
  (`bountiful_pullback_of_bij`).
* **Controller probes** (`RespectsSemanticsBelow.eq_of_controller_probes`): two cells of the same
  grade at which every full-scope controller of that grade reads the same value carry the same
  label under every respecting labelling.  For a pullback along a retraction this gives
  **uniqueness of extension over a fixed old labelling**: respecting labellings factor through the
  retraction (`Knight/FourPointDuplication.lean`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

section Pullback

variable {ι ι' : Type*} [DecidableEq ι] [DecidableEq ι'] {A : Finset ι} {A' : Finset ι'}
  {D : CellScheme A} {D' : CellScheme A'} (sem : Semantics D) (ret : Cell D' → Cell D)
  (mute : Cell D' → Prop) [DecidablePred mute]
  (hgrade : ∀ x, ¬ mute x → D'.grade x = D.grade (ret x))
  (hscope : ∀ x y, ¬ mute x → ¬ mute y → D'.scope x ⊆ D'.scope y →
    D.scope (ret x) ⊆ D.scope (ret y))
  (hmute_below : ∀ x d, ¬ mute x → GradedLe (D'.cell d) (D'.cell x) → ¬ mute d)

omit [DecidablePred mute] in
include hgrade hscope hmute_below in
/-- The graded preorder is preserved by the retraction below a non-mute cell. -/
theorem gradedLe_ret {a b : Cell D'} (hb : ¬ mute b) (h : GradedLe (D'.cell a) (D'.cell b)) :
    GradedLe (D.cell (ret a)) (D.cell (ret b)) :=
  have ha : ¬ mute a := hmute_below b a hb h
  ⟨hscope a b ha hb h.1, by
    change D.grade (ret a) ≤ D.grade (ret b)
    rw [← hgrade a ha, ← hgrade b hb]; exact h.2⟩

/-- The lower set of a non-mute cell maps into the lower set of its retraction. -/
def retBelow {x : Cell D'} (hx : ¬ mute x) (d : D'.below (D'.cell x)) : D.below (D.cell (ret x)) :=
  ⟨ret d.1, gradedLe_ret ret mute hgrade hscope hmute_below hx d.2⟩

/-- **The pullback semantics.** -/
noncomputable def Semantics.pullback : Semantics D' where
  E x d := if hx : mute x then ⊥ else
    sem.E (ret x) (retBelow ret mute hgrade hscope hmute_below hx d)
  orderly x d := by
    change (if hx : mute x then ⊥ else
      sem.E (ret x) (retBelow ret mute hgrade hscope hmute_below hx d)) =
      extVisibilityReplace _ (D'.grade d.1) (D'.grade d.1)
    split_ifs with hx
    · exact (extVisibilityReplace_bot _ _).symm
    · rw [hgrade d.1 (hmute_below x d.1 hx d.2)]
      exact sem.orderly (ret x) (retBelow ret mute hgrade hscope hmute_below hx d)

variable {sem ret mute hgrade hscope hmute_below}

theorem Semantics.pullback_E_of_mute {x : Cell D'} (hx : mute x) (d : D'.below (D'.cell x)) :
    (sem.pullback ret mute hgrade hscope hmute_below).E x d = ⊥ := by
  change (if hx : mute x then ⊥ else _) = ⊥
  rw [dite_of_pos hx]

theorem Semantics.pullback_E_of_not_mute {x : Cell D'} (hx : ¬ mute x) (d : D'.below (D'.cell x)) :
    (sem.pullback ret mute hgrade hscope hmute_below).E x d =
      sem.E (ret x) (retBelow ret mute hgrade hscope hmute_below hx d) := by
  change (if hx : mute x then ⊥ else _) = _
  rw [dite_of_neg hx]

/-- Coding pulls back (the grade of the owner is preserved). -/
theorem Semantics.pullback_isCoded (h : sem.IsCoded) :
    (sem.pullback ret mute hgrade hscope hmute_below).IsCoded := by
  intro x d
  by_cases hx : mute x
  · rw [Semantics.pullback_E_of_mute hx]; exact Or.inl rfl
  · rw [Semantics.pullback_E_of_not_mute hx, hgrade x hx]; exact h (ret x) _

/-- **Consistency pulls back**: locality at a non-mute cell is the old locality reindexed along
the retraction of lower sets; availability lifts the old witness through a section. -/
theorem Semantics.pullback_isConsistent (hcons : sem.IsConsistent)
    (hsect : ∀ (Xi₀ : Cell D') (Xi' : Cell D), ¬ mute Xi₀ → D.cell Xi' = D.cell (ret Xi₀) →
      ∃ Xi : Cell D', D'.cell Xi = D'.cell Xi₀ ∧ ret Xi = Xi') :
    (sem.pullback ret mute hgrade hscope hmute_below).IsConsistent := by
  intro x
  by_cases hx : mute x
  · refine ⟨(sem.pullback ret mute hgrade hscope hmute_below).orderly x, ?_, ?_⟩
    · intro Sig
      refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
      funext d
      rw [Semantics.pullback_E_of_mute hx (CellScheme.below.incl Sig d),
        Semantics.pullback_E_of_mute hx Sig, min_self]
    · intro Sig Xi₀ _ _
      exact ⟨Xi₀, rfl, by rw [Semantics.pullback_E_of_mute hx, Semantics.pullback_E_of_mute hx]⟩
  · have hold := hcons (ret x)
    refine ⟨(sem.pullback ret mute hgrade hscope hmute_below).orderly x, ?_, ?_⟩
    · intro Sig
      have hSig : ¬ mute Sig.1 := hmute_below x Sig.1 hx Sig.2
      have key := (hold.locality (retBelow ret mute hgrade hscope hmute_below hx Sig)).reindex
        (retBelow ret mute hgrade hscope hmute_below hSig)
      refine transformsTo_congr ?_ ?_ ?_ key
      · funext d; exact (hgrade d.1 (hmute_below Sig.1 d.1 hSig d.2)).symm
      · funext d; exact (Semantics.pullback_E_of_not_mute hSig d).symm
      · funext d
        rw [Semantics.pullback_E_of_not_mute hx, Semantics.pullback_E_of_not_mute hx]
        rfl
    · intro Sig Xi₀ hs hg
      have hSig : ¬ mute Sig.1 := hmute_below x Sig.1 hx Sig.2
      have hXi₀ : ¬ mute Xi₀.1 := hmute_below x Xi₀.1 hx Xi₀.2
      obtain ⟨Xi', hcell, hle⟩ := hold.availability
        (retBelow ret mute hgrade hscope hmute_below hx Sig)
        (retBelow ret mute hgrade hscope hmute_below hx Xi₀) (hscope _ _ hSig hXi₀ hs)
        (by
          change D.grade (ret Sig.1) = D.grade (ret Xi₀.1)
          rw [← hgrade _ hSig, ← hgrade _ hXi₀]; exact hg)
      obtain ⟨Xi, hXi, hret⟩ := hsect Xi₀.1 Xi'.1 hXi₀ hcell
      set XiB : D'.below (D'.cell x) := ⟨Xi, by rw [hXi]; exact Xi₀.2⟩ with hXiB
      refine ⟨XiB, hXi, ?_⟩
      rw [Semantics.pullback_E_of_not_mute hx Sig, Semantics.pullback_E_of_not_mute hx XiB]
      have e : retBelow ret mute hgrade hscope hmute_below hx XiB = Xi' := Subtype.ext hret
      rw [e]
      exact hle

/-! ### Transport of respect and bountifulness along a bijective retraction of lower sets -/

theorem GradedLe.antisymm' {κ : Type*} {X Y : Finset κ × ℕ} (h₁ : GradedLe X Y)
    (h₂ : GradedLe Y X) :
    X = Y :=
  Prod.ext (Finset.Subset.antisymm h₁.1 h₂.1) (le_antisymm h₁.2 h₂.2)

section Transport

variable {BJ : Finset ι' × ℕ} {BJ' : Finset ι × ℕ}

theorem ret_symm_val (e : D'.below BJ ≃ D.below BJ') (he : ∀ a, (e a).1 = ret a.1)
    (d' : D.below BJ') : ret (e.symm d').1 = d'.1 := by
  rw [← he, Equiv.apply_symm_apply]

omit [DecidablePred mute] in
theorem grade_symm (hg : ∀ x, ¬ mute x → D'.grade x = D.grade (ret x))
    (hnm : ∀ a : D'.below BJ, ¬ mute a.1) (e : D'.below BJ ≃ D.below BJ')
    (he : ∀ a, (e a).1 = ret a.1) (d' : D.below BJ') : D'.grade (e.symm d').1 = D.grade d'.1 := by
  rw [hg _ (hnm _), ret_symm_val e he]

theorem gradedLe_symm_iff (e : D'.below BJ ≃ D.below BJ') (he : ∀ a, (e a).1 = ret a.1)
    (hle : ∀ a b : D'.below BJ, GradedLe (D'.cell a.1) (D'.cell b.1) ↔
      GradedLe (D.cell (ret a.1)) (D.cell (ret b.1))) (a' b' : D.below BJ') :
    GradedLe (D'.cell (e.symm a').1) (D'.cell (e.symm b').1) ↔
      GradedLe (D.cell a'.1) (D.cell b'.1) := by
  rw [hle, ret_symm_val e he, ret_symm_val e he]

/-- The inverse bijection on the lower set of a cell. -/
def belowInv (e : D'.below BJ ≃ D.below BJ') (he : ∀ a, (e a).1 = ret a.1)
    (hle : ∀ a b : D'.below BJ, GradedLe (D'.cell a.1) (D'.cell b.1) ↔
      GradedLe (D.cell (ret a.1)) (D.cell (ret b.1)))
    (Sig' : D.below BJ') (d' : D.below (D.cell Sig'.1)) : D'.below (D'.cell (e.symm Sig').1) :=
  ⟨(e.symm ⟨d'.1, d'.2.trans Sig'.2⟩).1, (gradedLe_symm_iff e he hle _ _).mpr d'.2⟩

/-- **Respect transports from the pullback to the old semantics** along a bijective retraction of
lower sets. -/
theorem RespectsSemanticsBelow.of_pullback (hnm : ∀ a : D'.below BJ, ¬ mute a.1)
    (e : D'.below BJ ≃ D.below BJ') (he : ∀ a, (e a).1 = ret a.1)
    (hle : ∀ a b : D'.below BJ, GradedLe (D'.cell a.1) (D'.cell b.1) ↔
      GradedLe (D.cell (ret a.1)) (D.cell (ret b.1)))
    {r : D'.below BJ → ExtOrd}
    (h : RespectsSemanticsBelow (sem.pullback ret mute hgrade hscope hmute_below) BJ r) :
    RespectsSemanticsBelow sem BJ' (r ∘ e.symm) where
  orderly d' := by
    have := h.orderly (e.symm d')
    dsimp only at this ⊢
    rw [grade_symm hgrade hnm e he] at this
    exact this
  locality Sig' := by
    have hSig : ¬ mute (e.symm Sig').1 := hnm _
    have key := (h.locality (e.symm Sig')).reindex (belowInv e he hle Sig')
    refine transformsTo_congr ?_ ?_ ?_ key
    · funext d'
      exact grade_symm hgrade hnm e he _
    · funext d'
      change (sem.pullback ret mute hgrade hscope hmute_below).E (e.symm Sig').1
        (belowInv e he hle Sig' d') = sem.E Sig'.1 d'
      rw [Semantics.pullback_E_of_not_mute hSig]
      exact sem.E_congr (ret_symm_val e he Sig') (ret_symm_val e he _)
    · funext d'
      rfl
  availability Sig' Xi₀' hs hg := by
    have hs' : D'.scope (e.symm Sig').1 ⊆ D'.scope (e.symm Xi₀').1 :=
      ((gradedLe_symm_iff e he hle _ _).mpr ⟨hs, hg.le⟩).1
    have hg' : D'.grade (e.symm Sig').1 = D'.grade (e.symm Xi₀').1 := by
      rw [grade_symm hgrade hnm e he, grade_symm hgrade hnm e he]; exact hg
    obtain ⟨Xi, hcell, hle'⟩ := h.availability (e.symm Sig') (e.symm Xi₀') hs' hg'
    refine ⟨e Xi, ?_, ?_⟩
    · have h1 : GradedLe (D'.cell Xi.1) (D'.cell (e.symm Xi₀').1) := hcell ▸ GradedLe.refl _
      have h2 : GradedLe (D'.cell (e.symm Xi₀').1) (D'.cell Xi.1) := hcell ▸ GradedLe.refl _
      have h1' := (hle _ _).mp h1
      have h2' := (hle _ _).mp h2
      rw [ret_symm_val e he] at h1' h2'
      rw [he]
      exact GradedLe.antisymm' h1' h2'
    · simpa only [Function.comp_apply, Equiv.symm_apply_apply] using hle'

/-- **Respect transports from the old semantics to the pullback** along a bijective retraction of
lower sets. -/
theorem RespectsSemanticsBelow.pullback (hnm : ∀ a : D'.below BJ, ¬ mute a.1)
    (e : D'.below BJ ≃ D.below BJ') (he : ∀ a, (e a).1 = ret a.1)
    (hle : ∀ a b : D'.below BJ, GradedLe (D'.cell a.1) (D'.cell b.1) ↔
      GradedLe (D.cell (ret a.1)) (D.cell (ret b.1)))
    {r' : D.below BJ' → ExtOrd} (h : RespectsSemanticsBelow sem BJ' r') :
    RespectsSemanticsBelow (sem.pullback ret mute hgrade hscope hmute_below) BJ (r' ∘ e) where
  orderly d := by
    have := h.orderly (e d)
    dsimp only at this ⊢
    rw [he, ← hgrade _ (hnm d)] at this
    exact this
  locality Sig := by
    have hSig : ¬ mute Sig.1 := hnm Sig
    let φ : D'.below (D'.cell Sig.1) → D.below (D.cell (e Sig).1) := fun d =>
      ⟨ret d.1, by rw [he Sig]; exact gradedLe_ret ret mute hgrade hscope hmute_below hSig d.2⟩
    have key := (h.locality (e Sig)).reindex φ
    refine transformsTo_congr ?_ ?_ ?_ key
    · funext d
      exact (hgrade _ (hmute_below Sig.1 d.1 hSig d.2)).symm
    · funext d
      change sem.E (e Sig).1 (φ d) = (sem.pullback ret mute hgrade hscope hmute_below).E Sig.1 d
      rw [Semantics.pullback_E_of_not_mute hSig]
      exact sem.E_congr (he Sig) rfl
    · funext d
      change min (r' (CellScheme.below.incl (e Sig) (φ d))) (r' (e Sig)) =
        min (r' (e (CellScheme.below.incl Sig d))) (r' (e Sig))
      congr 2
      apply Subtype.ext
      rw [he]
      rfl
  availability Sig Xi₀ hs hg := by
    have hs' : D.scope (e Sig).1 ⊆ D.scope (e Xi₀).1 := by
      rw [he, he]; exact hscope _ _ (hnm Sig) (hnm Xi₀) hs
    have hg' : D.grade (e Sig).1 = D.grade (e Xi₀).1 := by
      rw [he, he, ← hgrade _ (hnm Sig), ← hgrade _ (hnm Xi₀)]; exact hg
    obtain ⟨Xi', hcell, hle'⟩ := h.availability (e Sig) (e Xi₀) hs' hg'
    refine ⟨e.symm Xi', ?_, ?_⟩
    · have h1 : GradedLe (D.cell Xi'.1) (D.cell (e Xi₀).1) := hcell ▸ GradedLe.refl _
      have h2 : GradedLe (D.cell (e Xi₀).1) (D.cell Xi'.1) := hcell ▸ GradedLe.refl _
      rw [he] at h1 h2
      have h1' : GradedLe (D.cell (ret (e.symm Xi').1)) (D.cell (ret Xi₀.1)) := by
        rwa [ret_symm_val e he]
      have h2' : GradedLe (D.cell (ret Xi₀.1)) (D.cell (ret (e.symm Xi').1)) := by
        rwa [ret_symm_val e he]
      exact GradedLe.antisymm' ((hle _ _).mpr h1') ((hle _ _).mpr h2')
    · simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hle'

end Transport

/-- **Bountifulness transports along bijective retractions of lower sets**: an instance of
Def. 2.5.14 for the pullback at `CI ≤ BJ` follows from the instance for the old semantics at
`CI' ≤ BJ'` when the retraction is a bijection of both lower sets. -/
theorem bountiful_pullback_of_bij {CI BJ : Finset ι' × ℕ} {CI' BJ' : Finset ι × ℕ}
    (h : GradedLe CI BJ) (h' : GradedLe CI' BJ')
    (hnmB : ∀ a : D'.below BJ, ¬ mute a.1) (hnmC : ∀ a : D'.below CI, ¬ mute a.1)
    (eB : D'.below BJ ≃ D.below BJ') (heB : ∀ a, (eB a).1 = ret a.1)
    (hleB : ∀ a b : D'.below BJ, GradedLe (D'.cell a.1) (D'.cell b.1) ↔
      GradedLe (D.cell (ret a.1)) (D.cell (ret b.1)))
    (eC : D'.below CI ≃ D.below CI') (heC : ∀ a, (eC a).1 = ret a.1)
    (hleC : ∀ a b : D'.below CI, GradedLe (D'.cell a.1) (D'.cell b.1) ↔
      GradedLe (D.cell (ret a.1)) (D.cell (ret b.1)))
    (hb : ∀ (p : D.below CI' → ExtOrd) (q : D.below BJ' → ExtOrd) (γ : ExtOrd),
      RespectsSemanticsBelow sem CI' p → RespectsSemanticsBelow sem BJ' q →
      extVisibilityReplace γ BJ'.2 BJ'.2 = γ →
      (∀ d : D.below CI', min (q (CellScheme.below.mono h' d)) γ = min (p d) γ) →
      ∃ q' : D.below BJ' → ExtOrd, RespectsSemanticsBelow sem BJ' q' ∧
        (∀ d : D.below BJ', min (q' d) γ = min (q d) γ) ∧
        (∀ d : D.below CI', q' (CellScheme.below.mono h' d) = p d))
    (hgradeBJ : BJ.2 = BJ'.2)
    (p : D'.below CI → ExtOrd) (q : D'.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow (sem.pullback ret mute hgrade hscope hmute_below) CI p)
    (hq : RespectsSemanticsBelow (sem.pullback ret mute hgrade hscope hmute_below) BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (hagree : ∀ d : D'.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D'.below BJ → ExtOrd,
      RespectsSemanticsBelow (sem.pullback ret mute hgrade hscope hmute_below) BJ q' ∧
      (∀ d : D'.below BJ, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D'.below CI, q' (CellScheme.below.mono h d) = p d) := by
  -- the bijections commute with the inclusions of lower sets
  have hmonoE : ∀ d : D'.below CI, eB (CellScheme.below.mono h d) =
      CellScheme.below.mono h' (eC d) := fun d => by
    apply Subtype.ext; rw [heB]; change ret d.1 = (eC d).1; rw [heC]
  obtain ⟨q₀, hq₀, hq₀γ, hq₀p⟩ := hb (p ∘ eC.symm) (q ∘ eB.symm) γ
    (RespectsSemanticsBelow.of_pullback hnmC eC heC hleC hp)
    (RespectsSemanticsBelow.of_pullback hnmB eB heB hleB hq)
    (by rwa [← hgradeBJ])
    (fun d' => by
      have e1 : CellScheme.below.mono h' d' = eB (CellScheme.below.mono h (eC.symm d')) := by
        rw [hmonoE, Equiv.apply_symm_apply]
      simp only [Function.comp_apply]
      rw [e1, Equiv.symm_apply_apply]
      exact hagree _)
  refine ⟨q₀ ∘ eB, RespectsSemanticsBelow.pullback hnmB eB heB hleB hq₀, fun d => ?_, fun d => ?_⟩
  · simp only [Function.comp_apply]
    rw [hq₀γ, Function.comp_apply, Equiv.symm_apply_apply]
  · simp only [Function.comp_apply]
    rw [hmonoE, hq₀p, Function.comp_apply, Equiv.symm_apply_apply]

/-- **Pullback of a respecting labelling** along the retraction (not necessarily bijective): when
every cell of the lower set is non-mute, the retraction maps it into the old lower set, and
sections exist, the pullback of a labelling respecting the old semantics respects the pullback. -/
theorem RespectsSemanticsBelow.pullback_of_sect {BJ : Finset ι' × ℕ} {BJ' : Finset ι × ℕ}
    (hnm : ∀ a : D'.below BJ, ¬ mute a.1)
    (hretB : ∀ a : D'.below BJ, GradedLe (D.cell (ret a.1)) BJ')
    (hsect : ∀ (Xi₀ : Cell D') (Xi' : Cell D), ¬ mute Xi₀ → D.cell Xi' = D.cell (ret Xi₀) →
      ∃ Xi : Cell D', D'.cell Xi = D'.cell Xi₀ ∧ ret Xi = Xi')
    {r' : D.below BJ' → ExtOrd} (h : RespectsSemanticsBelow sem BJ' r') :
    RespectsSemanticsBelow (sem.pullback ret mute hgrade hscope hmute_below) BJ
      (fun a => r' ⟨ret a.1, hretB a⟩) where
  orderly a := by
    have := h.orderly ⟨ret a.1, hretB a⟩
    dsimp only at this ⊢
    rw [← hgrade _ (hnm a)] at this
    exact this
  locality Sig := by
    have hSig : ¬ mute Sig.1 := hnm Sig
    have key := (h.locality ⟨ret Sig.1, hretB Sig⟩).reindex
      (retBelow ret mute hgrade hscope hmute_below hSig)
    refine transformsTo_congr ?_ ?_ ?_ key
    · funext d
      exact (hgrade _ (hmute_below Sig.1 d.1 hSig d.2)).symm
    · funext d
      exact (Semantics.pullback_E_of_not_mute hSig d).symm
    · funext d
      rfl
  availability Sig Xi₀ hs hg := by
    have hSig : ¬ mute Sig.1 := hnm Sig
    have hXi₀ : ¬ mute Xi₀.1 := hnm Xi₀
    obtain ⟨Xi', hcell, hle⟩ := h.availability ⟨ret Sig.1, hretB Sig⟩ ⟨ret Xi₀.1, hretB Xi₀⟩
      (hscope _ _ hSig hXi₀ hs)
      (by change D.grade (ret Sig.1) = D.grade (ret Xi₀.1)
          rw [← hgrade _ hSig, ← hgrade _ hXi₀]; exact hg)
    obtain ⟨Xi, hXi, hret⟩ := hsect Xi₀.1 Xi'.1 hXi₀ hcell
    refine ⟨⟨Xi, by rw [hXi]; exact Xi₀.2⟩, hXi, ?_⟩
    have e : (⟨ret Xi, hretB ⟨Xi, by rw [hXi]; exact Xi₀.2⟩⟩ : D.below BJ') = Xi' :=
      Subtype.ext hret
    dsimp only
    rw [e]
    exact hle

end Pullback

section ControllerProbes

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ} {q : D.below BJ → ExtOrd}

/-- **Equal readings at every full-scope controller force equal labels** (review lemma,
2026-09-05): for two cells of the same grade in a lower set, if every controller at the full-scope
index of that grade reads the same value at both, then every respecting labelling agrees at them —
locality at each controller equalizes the probes `min (q x) (q Ξ) = min (q y) (q Ξ)`, and
availability supplies a controller dominating `q x` (respectively `q y`), giving each inequality.
Respecting labellings therefore factor through any retraction whose rows are pulled back. -/
theorem RespectsSemanticsBelow.eq_of_controller_probes
    (hq : RespectsSemanticsBelow sem BJ q) (x y : D.below BJ)
    (hgrade : D.grade x.1 = D.grade y.1)
    (hc : ∃ c : D.below BJ, D.cell c.1 = (BJ.1, D.grade x.1))
    (hrows : ∀ (c : D.below BJ) (hx : GradedLe (D.cell x.1) (D.cell c.1))
      (hy : GradedLe (D.cell y.1) (D.cell c.1)),
      D.cell c.1 = (BJ.1, D.grade x.1) →
      sem.E c.1 ⟨x.1, hx⟩ = sem.E c.1 ⟨y.1, hy⟩) : q x = q y := by
  obtain ⟨c0, hc0⟩ := hc
  have hc0scope : D.scope c0.1 = BJ.1 := by
    change (D.cell c0.1).1 = BJ.1
    rw [hc0]
  have hc0grade : D.grade c0.1 = D.grade x.1 := by
    change (D.cell c0.1).2 = D.grade x.1
    rw [hc0]
  have probes : ∀ c : D.below BJ, D.cell c.1 = (BJ.1, D.grade x.1) →
      min (q x) (q c) = min (q y) (q c) := by
    intro c hc
    have hx : GradedLe (D.cell x.1) (D.cell c.1) := by
      rw [hc]; exact ⟨x.2.1, le_rfl⟩
    have hy : GradedLe (D.cell y.1) (D.cell c.1) := by
      rw [hc]; exact ⟨y.2.1, hgrade.symm.le⟩
    obtain ⟨g, σ, _, _, _, _, _, heq⟩ := hq.locality c
    have ex := heq ⟨x.1, hx⟩
    have ey := heq ⟨y.1, hy⟩
    change min (q x) (q c) = min (σ (sem.E c.1 ⟨x.1, hx⟩)) (g (D.grade x.1)) at ex
    change min (q y) (q c) = min (σ (sem.E c.1 ⟨y.1, hy⟩)) (g (D.grade y.1)) at ey
    rw [ex, ey, hrows c hx hy hc, hgrade]
  obtain ⟨cx, hcx, hxle⟩ := hq.availability x c0
    (hc0scope.symm ▸ x.2.1) hc0grade.symm
  obtain ⟨cy, hcy, hyle⟩ := hq.availability y c0
    (hc0scope.symm ▸ y.2.1) (hgrade.symm.trans hc0grade.symm)
  apply le_antisymm
  · calc q x = min (q x) (q cx) := (min_eq_left hxle).symm
         _ = min (q y) (q cx) := probes cx (hcx.trans hc0)
         _ ≤ q y := min_le_left _ _
  · calc q y = min (q y) (q cy) := (min_eq_left hyle).symm
         _ = min (q x) (q cy) := (probes cy (hcy.trans hc0)).symm
         _ ≤ q x := min_le_left _ _
end ControllerProbes

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.SameScopeBountiful
section _Consolidated_008

/-! # Same-scope grade extension: compatibility import

The general theorem `bountiful_same_scope` now lives with its full-scope
specialization in `FullScopeBountiful`. Both are derived from the common
bounded-tail splice; this path preserves all previous imports.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

end

end _Consolidated_008
