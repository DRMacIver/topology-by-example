/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer008
public import VaughtConjecture.Layer065
public import VaughtConjecture.Layer067

/-!
# `VaughtConjecture.Layer070`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CoupledBountifulReduction
section _Consolidated_001

/-! # Bountifulness of the coupled semantics, reduced by scope

The three modified rows of `rows₃` are frozen.  **The reduction** (`rows₃_isBountiful_of`):
bountifulness (Def. 2.5.14) of `rows₃` follows from the **scope-changing obligation at grades
at most three** (`ProperToFull₃Low`: a proper pair below `(univ, j)`, `j ≤ 3`).  The cases with a
proper target pair are the fixed glue's (`bountiful₂_A`, `bountiful₂_B`): every row in a proper
lower set is unchanged (`respects₃_iff_of_proper`).  The full-scope pairs are the general
full-scope extension (`bountiful_full_scope`), and grade four reduces to grade three exactly as
for the fixed glue.  Under the obligation the coupled domain is a `SemScheme`
(`semSchemeCoupled`).

**The smallest remaining case, grade one** (`(C, 1)` below `(univ, 1)`, `C` proper): the
constraints a respecting labelling `q` of `(univ, 1)` must satisfy, extracted from actual
respecting inputs — the separation deliberately breaks the old glue's controller-probe
equalities and creates new ones:
* every label is at most the controller's (`le_U_H_of_respects`; the controller `U_H` is the
  unique cell of graded index `(univ, 1)`, `eq_U_H_of_cell`);
* **the new probe equality** `q H₀new = q U_H` (`H₀new_eq_U_H_of_respects`): the copy and the
  diagonal read the same separating source `ω·2+2` at the controller — in the fixed glue the
  three occurrences were identified, now the copy is tied to the controller instead;
* **the clause-5 coupling at the bottom label** (`U_H_eq_bot_of_H₀old`): the old occurrence's
  source `ω·2+1` and the separating source `ω·2+2` sit in one `ω`-block one step apart, so a
  shifter sending the first to `⊥` sends the second to `⊥`: `q H₀old = ⊥ → q U_H = ⊥`.  A
  retuning rule choosing the controller's label freely above a bottom old label is refuted by
  this constraint alone.

**A witness for the retuning** (`Witness.stepLimit`): the two-valued shifter `c₀` below a
*limit* cutoff `ω·n`, `c₁` from it on, is a witness unconditionally in the values (the bottom
fibre allowed), because visibility replacement never crosses a limit (`evr_lt_limit`,
`evr_ge_limit`) — the modification `Witness.raise`/`Witness.lower` cannot express (their cutoff
needs finite part above the threshold).  It is the witness at the level-one witness rows (sources
`ω+1` at the proper cells, `ω·2+1` at the diagonal), where the free labels at the proper cells
and at the old occurrence are chosen independently.

Not done: the obligation `ProperToFull₃Low` itself (the retuning at grades one to three).
Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

section Reduction

/-- Rows at cells of proper scope are unchanged. -/
theorem rows₃_E_of_proper_scope {Sig : Cell D₂} (h : D₂.scope Sig ≠ Finset.univ) :
    rows₃.E Sig = rows₂.E Sig := by
  funext d
  refine E₃_of_ne ?_ ?_ ?_ d
  · rintro rfl; exact h (congrArg Prod.fst cell_U_H)
  · rintro rfl; exact h (congrArg Prod.fst cell_U_S)
  · rintro rfl; exact h (congrArg Prod.fst cell_ub₁)

theorem scope_ne_univ_of_below {BJ : Finset (Fin 4) × ℕ} (hB : BJ.1 ≠ Finset.univ)
    (d : D₂.below BJ) : D₂.scope d.1 ≠ Finset.univ := fun h =>
  hB (Finset.univ_subset_iff.mp (h ▸ d.2.1))

/-- **Respect below a proper pair is the same for the two semantics.** -/
theorem respects₃_iff_of_proper {BJ : Finset (Fin 4) × ℕ} (hB : BJ.1 ≠ Finset.univ)
    (r : D₂.below BJ → ExtOrd) :
    RespectsSemanticsBelow rows₃ BJ r ↔ RespectsSemanticsBelow rows₂ BJ r :=
  ⟨fun h => h.congr_sem fun Sig => (rows₃_E_of_proper_scope (scope_ne_univ_of_below hB Sig)).symm,
   fun h => h.congr_sem fun Sig => rows₃_E_of_proper_scope (scope_ne_univ_of_below hB Sig)⟩

/-- **The scope-changing obligation** for the coupled semantics, at grades at most three. -/
def ProperToFull₃Low : Prop :=
  ∀ (CI : Finset (Fin 4) × ℕ) (j : ℕ), j ≤ 3 → CI ∈ Plan.gradedPlan plan₄ →
    CI.1 ≠ Finset.univ → (Finset.univ, j) ∈ Plan.gradedPlan plan₄ →
    (h : GradedLe CI (Finset.univ, j)) →
    ∀ (p : D₂.below CI → ExtOrd) (q : D₂.below (Finset.univ, j) → ExtOrd) (γ : ExtOrd),
      RespectsSemanticsBelow rows₃ CI p → RespectsSemanticsBelow rows₃ (Finset.univ, j) q →
      extVisibilityReplace γ j j = γ →
      (∀ d : D₂.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) →
      ∃ q' : D₂.below (Finset.univ, j) → ExtOrd, RespectsSemanticsBelow rows₃ (Finset.univ, j) q' ∧
        (∀ d, min (q' d) γ = min (q d) γ) ∧
        (∀ d : D₂.below CI, q' (CellScheme.below.mono h d) = p d)

/-- **Bountifulness of the coupled semantics, reduced to the scope-changing obligation.** -/
theorem rows₃_isBountiful_of (H : ProperToFull₃Low) : rows₃.IsBountiful := by
  intro CI BJ hCI hBJ h hne p q γ hp hq hγ hagree
  by_cases hB : BJ.1 = Finset.univ
  · by_cases hC : CI.1 = Finset.univ
    · obtain ⟨B, j⟩ := BJ
      obtain ⟨C, i⟩ := CI
      dsimp only at hB hC
      subst hB hC
      exact bountiful_full_scope rows₃ h p q γ hp hq hγ hagree
    · obtain ⟨B, j⟩ := BJ
      dsimp only at hB
      subst hB
      by_cases hj3 : j ≤ 3
      · exact H CI j hj3 hCI hC hBJ h p q γ hp hq hγ hagree
      · have hj4 : j = 4 := by
          obtain ⟨-, -, hjc⟩ := Plan.mem_gradedPlan.mp hBJ
          change j ≤ (Finset.univ : Finset (Fin 4)).card at hjc
          rw [Finset.card_univ, Fintype.card_fin] at hjc
          omega
        subst hj4
        have h₃ : GradedLe ((Finset.univ : Finset (Fin 4)), 3) (Finset.univ, 4) :=
          ⟨Finset.Subset.refl _, by omega⟩
        have hC3 : GradedLe CI (Finset.univ, 3) := by
          refine ⟨Finset.subset_univ _, ?_⟩
          obtain ⟨-, -, hiC⟩ := Plan.mem_gradedPlan.mp hCI
          have h4 : CI.1.card ≤ 4 := (Finset.card_le_univ _).trans (by simp)
          have hne4 : CI.1.card ≠ 4 := fun e =>
            hC (Finset.eq_univ_of_card _ (by rw [Fintype.card_fin]; exact e))
          exact hiC.trans (by omega)
        have hu3 : ((Finset.univ : Finset (Fin 4)), 3) ∈ Plan.gradedPlan plan₄ :=
          Plan.mem_gradedPlan.mpr ⟨by decide, by decide, by decide⟩
        obtain ⟨q₃, hq₃, hq₃γ, hq₃ext⟩ := H CI 3 le_rfl hCI hC hu3 hC3
          p (fun d => q (CellScheme.below.mono h₃ d)) γ hp (hq.mono h₃)
          ((show SelfVis 4 γ from hγ).mono (by omega)) (fun d => hagree d)
        obtain ⟨q', hq', hq'γ, hq'ext⟩ := bountiful_full_scope rows₃ h₃ q₃ q γ hq₃ hq hγ
          (fun d => (hq₃γ d).symm)
        refine ⟨q', hq', hq'γ, fun d => ?_⟩
        have e : CellScheme.below.mono h d =
            CellScheme.below.mono h₃ (CellScheme.below.mono hC3 d) := rfl
        rw [e, hq'ext, hq₃ext]
  · have hC : CI.1 ≠ Finset.univ := fun e => hB (Finset.univ_subset_iff.mp (e ▸ h.1))
    rw [respects₃_iff_of_proper hC] at hp
    rw [respects₃_iff_of_proper hB] at hq
    have hBp : BJ.1 ∈ plan₄ := (Plan.mem_gradedPlan.mp hBJ).1
    rcases proper_side BJ.1 hBp hB with h3 | h0
    · obtain ⟨q', hq', hq'γ, hq'ext⟩ := bountiful₂_A CI BJ hCI hBJ h h3 p q γ hp hq hγ hagree
      exact ⟨q', (respects₃_iff_of_proper hB q').mpr hq', hq'γ, hq'ext⟩
    · obtain ⟨q', hq', hq'γ, hq'ext⟩ := bountiful₂_B CI BJ hCI hBJ h h0 p q γ hp hq hγ hagree
      exact ⟨q', (respects₃_iff_of_proper hB q').mpr hq', hq'γ, hq'ext⟩

/-- **The coupled domain**, conditional on the scope-changing obligation. -/
noncomputable def semSchemeCoupled (H : ProperToFull₃Low) : SemScheme 4 where
  scheme := D₂
  rows := rows₃
  rows_coded := rows₃_coded
  consistent := rows₃_consistent
  bountiful := rows₃_isBountiful_of H
  complete := D₂_complete

end Reduction

/-! ## The smallest scope-changing case: grade one -/

section GradeOne

theorem memU₁ : GradedLe (D₂.cell U_H) (Finset.univ, 1) := by rw [cell_U_H]; exact GradedLe.refl _

/-- The unique cell of graded index `(univ, 1)` is the grade-one controller. -/
theorem eq_U_H_of_cell {d : Cell D₂} (h : D₂.cell d = (Finset.univ, 1)) : d = U_H := by
  have hnm : ¬ mute₂ d := by
    intro hm; change D₂.cell d = _ at hm; rw [h] at hm
    exact absurd (congrArg Prod.snd hm) (by decide)
  rcases cell_cases d hnm with ⟨i, rfl⟩ | hB | rfl | rfl | rfl | rfl | rfl
  · exfalso
    exact three_not_mem_scope_castAdd i (by
      change (3 : Fin 4) ∈ (D₂.cell _).1; rw [h]; exact Finset.mem_univ _)
  · exfalso
    have : (0 : Fin 4) ∈ D₂.scope d := by
      change (0 : Fin 4) ∈ (D₂.cell d).1; rw [h]; exact Finset.mem_univ _
    exact absurd (hB.1 this) (by decide)
  · rfl
  · exfalso; rw [cell_U_S] at h; exact absurd (congrArg Prod.snd h) (by decide)
  · exfalso; rw [cell_A₁c] at h; exact absurd (congrArg Prod.snd h) (by decide)
  · exfalso; rw [cell_A₂c] at h; exact absurd (congrArg Prod.snd h) (by decide)
  · exfalso; rw [cell_ub₁] at h; exact absurd (congrArg Prod.snd h) (by decide)

theorem evr_δ_two : extVisibilityReplace (ofOrd (ω2 1)) 2 2 = ofOrd (ω2 2) := by
  rw [extVisibilityReplace_ofOrd]
  unfold visibilityReplace
  rw [ite_eq_left (by rw [fp_ω2]; omega)]
  unfold ordinalReplace
  rw [limitPart_mul_add]

variable {q : D₂.below (Finset.univ, 1) → ExtOrd}
  (hq : RespectsSemanticsBelow rows₃ (Finset.univ, 1) q)
include hq

/-- **Availability at grade one**: every label is at most the controller's. -/
theorem le_U_H_of_respects (d : D₂.below (Finset.univ, 1)) : q d ≤ q ⟨U_H, memU₁⟩ := by
  obtain ⟨Xi, hXi, hle⟩ := hq.availability d ⟨U_H, memU₁⟩ (by
      change D₂.scope d.1 ⊆ (D₂.cell U_H).1; rw [cell_U_H]; exact Finset.subset_univ _)
    (by
      change (D₂.cell d.1).2 = (D₂.cell U_H).2
      rw [cell_U_H]; exact le_antisymm d.2.2 (D₂.grade_pos _))
  rw [cell_U_H] at hXi
  have : Xi = ⟨U_H, memU₁⟩ := Subtype.ext (eq_U_H_of_cell hXi)
  rw [this] at hle; exact hle

/-- **The new controller-probe equality**: the copy and the controller read the same separating
source at the controller, so they are labelled equally. -/
theorem H₀new_eq_U_H_of_respects : q ⟨H₀new, memB le_rfl⟩ = q ⟨U_H, memU₁⟩ := by
  refine le_antisymm (le_U_H_of_respects hq _) ?_
  have h := hq.probe_eq_of_row_eq ⟨U_H, memU₁⟩ ⟨H₀new, memB_U⟩ ⟨U_H, refl_U⟩ (by
      exact (E₃_U_H ⟨H₀new, memB_U⟩).trans
        ((vU_of_new ⟨ret₂_H₀new, H₀old_ne_H₀new.symm⟩).trans
          ((vU_of_new ⟨ret₂_U_H, H₀old_ne_U_H.symm⟩).symm.trans (E₃_U_H ⟨U_H, refl_U⟩).symm)))
    (by rw [grade_H₀new, grade_U_H])
  have e1 : CellScheme.below.incl ⟨U_H, memU₁⟩ ⟨H₀new, memB_U⟩ = ⟨H₀new, memB le_rfl⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨U_H, memU₁⟩ ⟨U_H, refl_U⟩ = ⟨U_H, memU₁⟩ := Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.symm ▸ min_le_left _ _

/-- **The clause-5 coupling at the bottom label**: the old occurrence's source `ω·2+1` and the
separating source `ω·2+2` sit in one block one step apart, so a shifter sending the first to `⊥`
sends the second to `⊥` — the controller's label is `⊥` whenever the old occurrence's is. -/
theorem U_H_eq_bot_of_H₀old (h : q ⟨H₀old, memA le_rfl⟩ = ⊥) : q ⟨U_H, memU₁⟩ = ⊥ := by
  obtain ⟨g, σ, hw, heq⟩ := TransformsTo.witness (hq.locality ⟨U_H, memU₁⟩)
  have h0 : min (q ⟨H₀old, memA le_rfl⟩) (q ⟨U_H, memU₁⟩) =
      min (σ (rows₃.E U_H ⟨H₀old, memA_U⟩)) (g (D₂.grade H₀old)) := heq ⟨H₀old, memA_U⟩
  have h2 : min (q ⟨U_H, memU₁⟩) (q ⟨U_H, memU₁⟩) =
      min (σ (rows₃.E U_H ⟨U_H, refl_U⟩)) (g (D₂.grade U_H)) := heq ⟨U_H, refl_U⟩
  have e0 : rows₃.E U_H ⟨H₀old, memA_U⟩ = ofOrd (ω2 1) :=
    (E₃_U_H _).trans (vU_H₀old.trans H₀c_δ_num)
  have e2 : rows₃.E U_H ⟨U_H, refl_U⟩ = ofOrd (ω2 2) :=
    (E₃_U_H _).trans ((vU_of_new ⟨ret₂_U_H, H₀old_ne_U_H.symm⟩).trans wSep_num)
  rw [h, e0, grade_H₀old, min_eq_left bot_le] at h0
  rw [min_self, e2, grade_U_H] at h2
  rcases min_eq_bot.mp h0.symm with hσ | hg
  · have h5 := hw.clause5 (ofOrd (ω2 1)) 2 (by rw [hσ]; exact bot_le) 2 le_rfl
    rw [hσ, extVisibilityReplace_bot, evr_δ_two] at h5
    rw [h2, h5]; exact min_eq_left bot_le
  · rw [h2, hg]; exact min_eq_right bot_le

end GradeOne

/-! ## A step witness at a limit cutoff -/

section StepLimit

open Classical in
/-- The two-valued shifter: `c₀` below the limit cutoff `ω·n`, `c₁` from it on. -/
noncomputable def stepShifter (n : ℕ) (c₀ c₁ : ExtOrd) : ExtOrd → ExtOrd :=
  fun a => if a = ⊥ then ⊥ else if a < ofOrd (Ordinal.omega0 * (n : Ordinal)) then c₀ else c₁

theorem stepShifter_bot (n : ℕ) (c₀ c₁ : ExtOrd) : stepShifter n c₀ c₁ ⊥ = ⊥ := by
  classical
  unfold stepShifter; rw [ite_eq_left rfl]
theorem stepShifter_of_lt {n : ℕ} {c₀ c₁ a : ExtOrd} (ha : a ≠ ⊥)
    (h : a < ofOrd (Ordinal.omega0 * (n : Ordinal))) : stepShifter n c₀ c₁ a = c₀ := by
  classical
  unfold stepShifter; rw [ite_eq_right ha, ite_eq_left h]
theorem stepShifter_of_ge {n : ℕ} {c₀ c₁ a : ExtOrd}
    (h : ofOrd (Ordinal.omega0 * (n : Ordinal)) ≤ a) : stepShifter n c₀ c₁ a = c₁ := by
  classical
  unfold stepShifter
  rw [ite_eq_right (fun hb => not_ofOrd_le_bot _ (hb ▸ h)), ite_eq_right (not_lt.mpr h)]

theorem limitPart_omega_mul (n : ℕ) : limitPart (Ordinal.omega0 * (n : Ordinal)) =
    Ordinal.omega0 * (n : Ordinal) := by
  have := limitPart_mul_add n 0
  rw [Nat.cast_zero, add_zero] at this; exact this

/-- Visibility replacement never crosses a limit cutoff, in either direction. -/
theorem evr_lt_limit {n : ℕ} {a : ExtOrd} (h : a < ofOrd (Ordinal.omega0 * (n : Ordinal)))
    (k i : ℕ) :
    extVisibilityReplace a k i < ofOrd (Ordinal.omega0 * (n : Ordinal)) := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot]; exact bot_lt_ofOrd _
  · exact absurd h (not_lt.mpr le_top)
  · rw [extVisibilityReplace_ofOrd, ofOrd_lt_ofOrd]
    have hα := ofOrd_lt_ofOrd.mp h
    have hl : limitPart (visibilityReplace α k i) < limitPart (Ordinal.omega0 * (n : Ordinal)) := by
      rw [limitPart_visibilityReplace, limitPart_omega_mul]
      exact lt_of_le_of_lt (limitPart_le α) hα
    exact lt_of_lt_of_le (lt_limitPart_of_limitPart_lt hl) (limitPart_le _)
theorem evr_ge_limit {n : ℕ} {a : ExtOrd} (h : ofOrd (Ordinal.omega0 * (n : Ordinal)) ≤ a)
    (k i : ℕ) :
    ofOrd (Ordinal.omega0 * (n : Ordinal)) ≤ extVisibilityReplace a k i := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · exact absurd h (not_ofOrd_le_bot _)
  · rw [extVisibilityReplace_top]; exact le_top
  · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
    have hα := ofOrd_le_ofOrd.mp h
    calc Ordinal.omega0 * (n : Ordinal) = limitPart (Ordinal.omega0 * (n : Ordinal)) :=
          (limitPart_omega_mul n).symm
      _ ≤ limitPart α := limitPart_mono hα
      _ = limitPart (visibilityReplace α k i) := (limitPart_visibilityReplace α k i).symm
      _ ≤ visibilityReplace α k i := limitPart_le _

/-- **The step witness at a limit cutoff**: unconditional in the values (the bottom fibre is
allowed), because visibility replacement never crosses a limit. -/
theorem Witness.stepLimit (K n : ℕ) {c₀ c₁ : ExtOrd} (h : c₀ ≤ c₁) (hc₀ : SelfVis K c₀)
    (hc₁ : SelfVis K c₁) : Witness (gTop K) (stepShifter n c₀ c₁) where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := stepShifter_bot n c₀ c₁
  mono := by
    intro a b hab
    by_cases ha : a = ⊥
    · rw [ha, stepShifter_bot]; exact bot_le
    have hb : b ≠ ⊥ := fun hb => ha (le_bot_iff.mp (hb ▸ hab))
    by_cases hal : a < ofOrd (Ordinal.omega0 * (n : Ordinal))
    · rw [stepShifter_of_lt ha hal]
      by_cases hbl : b < ofOrd (Ordinal.omega0 * (n : Ordinal))
      · rw [stepShifter_of_lt hb hbl]
      · rw [stepShifter_of_ge (not_lt.mp hbl)]; exact h
    · have hbl : ¬ b < ofOrd (Ordinal.omega0 * (n : Ordinal)) :=
        fun hbl => hal (lt_of_le_of_lt hab hbl)
      rw [stepShifter_of_ge (not_lt.mp hal), stepShifter_of_ge (not_lt.mp hbl)]
  clause5 := by
    intro α k hk i hi
    by_cases hα : α = ⊥
    · rw [hα, stepShifter_bot, extVisibilityReplace_bot, stepShifter_bot]
    have hα' : extVisibilityReplace α k i ≠ ⊥ := extVisibilityReplace_ne_bot hα k i
    by_cases hkK : k ≤ K
    · by_cases hal : α < ofOrd (Ordinal.omega0 * (n : Ordinal))
      · rw [stepShifter_of_lt hα hal, stepShifter_of_lt hα' (evr_lt_limit hal k i),
          evr_eq_self_of_selfVis (hc₀.mono hkK)]
      · rw [stepShifter_of_ge (not_lt.mp hal), stepShifter_of_ge (evr_ge_limit (not_lt.mp hal) k i),
          evr_eq_self_of_selfVis (hc₁.mono hkK)]
    · rw [gTop_of_gt (by omega)] at hk
      have hσ := le_bot_iff.mp hk
      by_cases hal : α < ofOrd (Ordinal.omega0 * (n : Ordinal))
      · rw [stepShifter_of_lt hα hal] at hσ
        rw [stepShifter_of_lt hα hal, stepShifter_of_lt hα' (evr_lt_limit hal k i), hσ,
          extVisibilityReplace_bot]
      · rw [stepShifter_of_ge (not_lt.mp hal)] at hσ
        rw [stepShifter_of_ge (not_lt.mp hal), stepShifter_of_ge (evr_ge_limit (not_lt.mp hal) k i),
          hσ, extVisibilityReplace_bot]

end StepLimit

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CoupledGradeOne
section _Consolidated_002

/-! # The grade-one scope-changing case of the coupled semantics' bountifulness

**The complete grade-one retuning** (`properToFull₃_one`): the scope-changing obligation
`ProperToFull₃Low` at `j = 1` against the frozen rows `rows₃` — a labelling `p` respecting the
rows on a proper pair `(C, 1)` and a labelling `q` respecting them on `(univ, 1)`, agreeing below
`γ` on the pair, have a common respecting labelling of `(univ, 1)` extending `p` **literally** and
agreeing with `q` **below `γ`**.

**The parameter reduction, on the actual cells.**  A respecting labelling of `(univ, 1)` is a
triple: one value `v` on the seven proper cells (`const_of_respects`: locality at the top cell
reads `ω+1` at every proper cell, availability and cell uniqueness bound every proper label by
the top's — cells of grade at most two are determined by their graded index, `cell_inj_low`),
`x₀` at the old occurrence `H₀old`, and `x₁` at both the copy `H₀new` and the controller `U_H`
(`H₀new_eq_U_H_of_respects`), with `v ≤ x₀ ≤ x₁` and the bottom coupling `x₀ = ⊥ → x₁ = ⊥`
(`U_H_eq_bot_of_H₀old`).  A proper pair protects `v` alone, or `(v, x₀)` (the old face
`{0,1,2}`), or `(v, x₁)` (the copy face `{1,2,3}`) — never both witnesses.

**The explicit face-sensitive rule** (`retune₁` with the free labels chosen in
`properToFull₃_one`): keep `p` on the pair and its proper value `vP` on every proper cell; with
the whole `q = (vq, x₀q, x₁q)`:
* old face protected: `x₀' = p H₀old`, `x₁' = max x₁q x₀'`;
* copy face protected: `x₁' = p H₀new`, `x₀' = min (max x₀q vP) x₁'`;
* only `v` protected: `x₀' = max x₀q vP`, `x₁' = max x₁q x₀'`;
* `γ = ⊥` (agreement vacuous): both free labels equal the protected witness label, else `vP`.
The bottom coupling holds because agreement below a nonbottom `γ` transports `x₀q = ⊥` (hence
`x₁q = ⊥`) to the chosen labels.  Capped agreement is the distributivity of `min` over `max`
together with `vq ≤ x₀q ≤ x₁q`.

**The witnesses**: the constant witness at proper cells (`transformsTo_const_of_ne_bot`), the
limit step `Witness.stepLimit` at `2ω` from `v` to `x₀` at the old occurrence (and to `x₁` at the
copy), and at the controller the limit step followed by `Witness.raise` at `2ω+2` to `x₁`, with the
bottom case separated (a bottom `x₀'` blocks the raise and the coupling makes `x₁' = ⊥`).  The
limit-cutoff witness is used only at limit cutoffs; the finite-offset cutoff `2ω+2` is handled by
`Witness.raise` as before.

Reviewed against the SMT handoff `research/smt/COUPLED-GRADE-ONE.md` (the same triple model and
face-sensitive choices, checked externally on the scalar model); the Lean bridges that handoff
lists as remaining — that every actual respecting labelling has the triple form, and the
identification of the named cells with the scheme's cells — are the theorems above.

Not done: grades two and three of `ProperToFull₃Low`.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-! ## Cell uniqueness at grades at most two -/

section Unique

theorem Prop3.eq_of_cell {c c' : Prop3} (h : (c.scope, c.gradeP) = (c'.scope, c'.gradeP)) :
    c = c' := by
  revert h; cases c <;> cases c' <;> decide

/-- Input A's cells of grade at most two are determined by their graded index. -/
theorem family₀_cellX_inj {x y : family₀.X} (h : family₀.cellX x = family₀.cellX y)
    (hg : (family₀.cellX x).2 ≤ 2) : x = y := by
  rcases x with c | H | s | a <;> rcases y with c' | H' | s' | a'
  · exact congrArg Sum.inl (Prop3.eq_of_cell h)
  · exact absurd (congrArg Prod.fst h) (Prop3.scope_ne_univ c)
  · exact absurd (congrArg Prod.fst h) (Prop3.scope_ne_univ c)
  · exact absurd (congrArg Prod.fst h) (Prop3.scope_ne_univ c)
  · exact absurd (congrArg Prod.fst h).symm (Prop3.scope_ne_univ c')
  · rw [eq_H₀X₀ H, eq_H₀X₀ H']
  · have := congrArg Prod.snd h; change (1 : ℕ) = 2 at this; omega
  · have := congrArg Prod.snd h; change (1 : ℕ) = 3 at this; omega
  · exact absurd (congrArg Prod.fst h).symm (Prop3.scope_ne_univ c')
  · have := congrArg Prod.snd h; change (2 : ℕ) = 1 at this; omega
  · rw [eq_s₀X₀ s, eq_s₀X₀ s']
  · have := congrArg Prod.snd h; change (2 : ℕ) = 3 at this; omega
  · change (3 : ℕ) ≤ 2 at hg; omega
  · change (3 : ℕ) ≤ 2 at hg; omega
  · change (3 : ℕ) ≤ 2 at hg; omega
  · change (3 : ℕ) ≤ 2 at hg; omega

/-- Input B's cells of grade at most two are determined by their graded index. -/
theorem family₁_cellX_inj {x y : family₁.X} (h : family₁.cellX x = family₁.cellX y)
    (hg : (family₁.cellX x).2 ≤ 2) : x = y := by
  rcases img_cases x with ⟨c, rfl⟩ | rfl | rfl | rfl <;>
    rcases img_cases y with ⟨c', rfl⟩ | rfl | rfl | rfl
  · exact congrArg Sum.inl (Prop3.eq_of_cell h)
  · exact absurd (congrArg Prod.fst h) (Prop3.scope_ne_univ c)
  · exact absurd (congrArg Prod.fst h) (Prop3.scope_ne_univ c)
  · exact absurd (congrArg Prod.fst h) (Prop3.scope_ne_univ c)
  · exact absurd (congrArg Prod.fst h).symm (Prop3.scope_ne_univ c')
  · rfl
  · exact absurd (congrArg Prod.snd h) (by decide)
  · exact absurd (congrArg Prod.snd h) (by decide)
  · exact absurd (congrArg Prod.fst h).symm (Prop3.scope_ne_univ c')
  · exact absurd (congrArg Prod.snd h) (by decide)
  · rfl
  · exact absurd (congrArg Prod.snd h) (by decide)
  · exact absurd hg (by decide)
  · exact absurd hg (by decide)
  · exact absurd hg (by decide)
  · exact absurd hg (by decide)

theorem castAdd_inj_cell {i i' : Cell C₀}
    (h : D₂.cell (Fin.castAdd (Fintype.card New₂) i) = D₂.cell (Fin.castAdd (Fintype.card New₂) i'))
    (hg : D₂.grade (Fin.castAdd (Fintype.card New₂) i) ≤ 2) :
    Fin.castAdd (Fintype.card New₂) i = Fin.castAdd (Fintype.card New₂) i' := by
  rw [D₂_cell_castAdd, D₂_cell_castAdd] at h
  unfold pushGraded at h
  have hf := congrArg Prod.fst h
  have hs := congrArg Prod.snd h
  dsimp only at hf hs
  have h1 : C₀.cell i = C₀.cell i' :=
    Prod.ext (Finset.image_injective Fin.castSuccEmb.injective hf) hs
  rw [Family.cell_eq, Family.cell_eq] at h1
  have hg' : (family₀.cellX (family₀.e.symm i)).2 ≤ 2 := by
    rw [← Family.grade_eq, ← D₂_grade_castAdd]; exact hg
  have := family₀_cellX_inj h1 hg'
  rw [← Equiv.apply_symm_apply family₀.e i, this, Equiv.apply_symm_apply]

/-- A B-face cell whose scope misses the fresh point is an A-face cell. -/
theorem eq_castAdd_of_B_of_three {d : Cell D₂} (hd : ¬ mute₂ d) (h3 : (3 : Fin 4) ∉ D₂.scope d)
    (hB : GradedLe (D₂.cell d) (({1, 2, 3} : Finset (Fin 4)), 3)) :
    ∃ i, d = Fin.castAdd (Fintype.card New₂) i := by
  induction d using Fin.addCases with
  | left i => exact ⟨i, rfl⟩
  | right j =>
    exfalso
    rcases hy : (Fintype.equivFin New₂).symm j with p | f | u
    · apply h3
      change (3 : Fin 4) ∈ (D₂.cell _).1
      rw [D₂_cell_natAdd, hy]
      exact last_mem_newFacesB _ p.1.1.2
    · have : (0 : Fin 4) ∈ D₂.scope (Fin.natAdd C₀.card j) := by
        change (0 : Fin 4) ∈ (D₂.cell _).1
        rw [D₂_cell_natAdd, hy]; exact Finset.mem_univ _
      exact absurd (hB.1 this) (by decide)
    · exact hd (mute₂_natAdd_unit hy)

/-- **Cells of grade at most two are determined by their graded index.** -/
theorem cell_inj_low {d d' : Cell D₂} (h : D₂.cell d = D₂.cell d') (hg : D₂.grade d ≤ 2) :
    d = d' := by
  have hg' : D₂.grade d' ≤ 2 := by change (D₂.cell d').2 ≤ 2; rw [← h]; exact hg
  have hnm : ¬ mute₂ d := fun hm => by
    change D₂.cell d = _ at hm; have := congrArg Prod.snd hm; change D₂.grade d = 4 at this; omega
  have hnm' : ¬ mute₂ d' := fun hm => by
    change D₂.cell d' = _ at hm; have := congrArg Prod.snd hm; change D₂.grade d' = 4 at this; omega
  -- reduce both to the A face, the B face, or the two low full cells
  have key : ∀ x : Cell D₂, ¬ mute₂ x → D₂.grade x ≤ 2 →
      (∃ i, x = Fin.castAdd (Fintype.card New₂) i) ∨
      ((3 : Fin 4) ∈ D₂.scope x ∧ GradedLe (D₂.cell x) (({1, 2, 3} : Finset (Fin 4)), 3)) ∨
      x = U_H ∨ x = U_S := by
    intro x hx hgx
    rcases cell_cases x hx with ⟨i, rfl⟩ | hB | rfl | rfl | rfl | rfl | rfl
    · exact Or.inl ⟨i, rfl⟩
    · by_cases h3 : (3 : Fin 4) ∈ D₂.scope x
      · exact Or.inr (Or.inl ⟨h3, hB⟩)
      · exact Or.inl (eq_castAdd_of_B_of_three hx h3 hB)
    · exact Or.inr (Or.inr (Or.inl rfl))
    · exact Or.inr (Or.inr (Or.inr rfl))
    · exfalso; change (D₂.cell A₁c).2 ≤ 2 at hgx; rw [cell_A₁c] at hgx; exact absurd hgx (by decide)
    · exfalso; change (D₂.cell A₂c).2 ≤ 2 at hgx; rw [cell_A₂c] at hgx; exact absurd hgx (by decide)
    · exfalso; change (D₂.cell ub₁).2 ≤ 2 at hgx; rw [cell_ub₁] at hgx; exact absurd hgx (by decide)
  have hsc : D₂.scope d = D₂.scope d' := congrArg Prod.fst h
  rcases key d hnm hg with ⟨i, rfl⟩ | ⟨h3, hB⟩ | rfl | rfl <;>
    rcases key d' hnm' hg' with ⟨i', rfl⟩ | ⟨h3', hB'⟩ | rfl | rfl
  · exact castAdd_inj_cell h hg
  · exact absurd (hsc ▸ h3') (three_not_mem_scope_castAdd i)
  · exfalso; apply three_not_mem_scope_castAdd i; rw [hsc]
    change (3 : Fin 4) ∈ (D₂.cell U_H).1; rw [cell_U_H]; exact Finset.mem_univ _
  · exfalso; apply three_not_mem_scope_castAdd i; rw [hsc]
    change (3 : Fin 4) ∈ (D₂.cell U_S).1; rw [cell_U_S]; exact Finset.mem_univ _
  · exact absurd (hsc.symm ▸ h3) (three_not_mem_scope_castAdd i')
  · -- both on the B face: retract to input B
    rw [eq_copyB_of_B hB, eq_copyB_of_B hB']
    congr 1
    have h1 := cell_retB zero_not_mem_B ⟨d, hB⟩
    have h2 := cell_retB zero_not_mem_B ⟨d', hB'⟩
    have h12 : C₁.cell (retB d) = C₁.cell (retB d') := by
      rw [h1, h2, hsc, show D₂.grade d = D₂.grade d' from congrArg Prod.snd h]
    rw [Family.cell_eq, Family.cell_eq] at h12
    have hg1 : (family₁.cellX (family₁.e.symm (retB d))).2 ≤ 2 := by
      rw [← Family.grade_eq, show C₁.grade (retB d) = D₂.grade d from congrArg Prod.snd h1]
      exact hg
    have := family₁_cellX_inj h12 hg1
    rw [← Equiv.apply_symm_apply family₁.e (retB d), this, Equiv.apply_symm_apply]
  · exfalso
    have : (0 : Fin 4) ∈ D₂.scope d := by
      rw [hsc]; change (0 : Fin 4) ∈ (D₂.cell U_H).1; rw [cell_U_H]; exact Finset.mem_univ _
    exact absurd (hB.1 this) (by decide)
  · exfalso
    have : (0 : Fin 4) ∈ D₂.scope d := by
      rw [hsc]; change (0 : Fin 4) ∈ (D₂.cell U_S).1; rw [cell_U_S]; exact Finset.mem_univ _
    exact absurd (hB.1 this) (by decide)
  · exfalso; apply three_not_mem_scope_castAdd i'; rw [← hsc]
    change (3 : Fin 4) ∈ (D₂.cell U_H).1; rw [cell_U_H]; exact Finset.mem_univ _
  · exfalso
    have : (0 : Fin 4) ∈ D₂.scope d' := by
      rw [← hsc]; change (0 : Fin 4) ∈ (D₂.cell U_H).1; rw [cell_U_H]; exact Finset.mem_univ _
    exact absurd (hB'.1 this) (by decide)
  · rfl
  · exfalso; rw [cell_U_H, cell_U_S] at h; exact absurd (congrArg Prod.snd h) (by decide)
  · exfalso; apply three_not_mem_scope_castAdd i'; rw [← hsc]
    change (3 : Fin 4) ∈ (D₂.cell U_S).1; rw [cell_U_S]; exact Finset.mem_univ _
  · exfalso
    have : (0 : Fin 4) ∈ D₂.scope d' := by
      rw [← hsc]; change (0 : Fin 4) ∈ (D₂.cell U_S).1; rw [cell_U_S]; exact Finset.mem_univ _
    exact absurd (hB'.1 this) (by decide)
  · exfalso; rw [cell_U_H, cell_U_S] at h; exact absurd (congrArg Prod.snd h) (by decide)
  · rfl

end Unique

/-! ## Rows and labellings at grade one -/

section One

/-- A cell retracting to a proper cell of the three-cell family. -/
def IsProper (d : Cell D₂) : Prop := ∃ c : Prop3, family₂.e.symm (ret₂ d) = .inl c

theorem one_cases {d : Cell D₂} (hd : ¬ mute₂ d) (hg : D₂.grade d ≤ 1) :
    d = H₀old ∨ d = H₀new ∨ d = U_H ∨ IsProper d := by
  rcases vU_cases d hd hg with h | h | ⟨c, -, hc⟩
  · exact Or.inl h
  · rcases ret_H₀_cases hd h.1 with h' | h' | h'
    · exact Or.inl h'
    · exact Or.inr (Or.inl h')
    · exact Or.inr (Or.inr (Or.inl h'))
  · exact Or.inr (Or.inr (Or.inr ⟨c, hc⟩))

theorem gradeP_le_of_proper {d : Cell D₂} (hd : ¬ mute₂ d) {c : Prop3}
    (hc : family₂.e.symm (ret₂ d) = .inl c) : c.gradeP = D₂.grade d := by
  rw [grade_ret_eq hd, hc]; rfl

theorem not_isProper_of_ret {d : Cell D₂} {x : family₂.X} (hx : (family₂.cellX x).1 = Finset.univ)
    (h : ret₂ d = family₂.e x) : ¬ IsProper d := fun ⟨_, hc⟩ => ret_ne_of_inl' hc hx h

theorem isProper_of_below {Sig d : Cell D₂} (hSig : ¬ mute₂ Sig) (hd : ¬ mute₂ d)
    (hle : GradedLe (D₂.cell d) (D₂.cell Sig)) (hg : D₂.grade d ≤ 1) (hp : IsProper Sig) :
    IsProper d := by
  obtain ⟨c, hc⟩ := hp
  rcases one_cases hd hg with rfl | rfl | rfl | h
  · exact absurd ret₂_H₀old (ret_ne_full_of_below hSig hd hle hc rfl)
  · exact absurd ret₂_H₀new (ret_ne_full_of_below hSig hd hle hc rfl)
  · exact absurd ret₂_U_H (ret_ne_full_of_below hSig hd hle hc rfl)
  · exact h

/-- **The rows at grade one read `ω+1` at every proper cell.** -/
theorem rows₃_E_one_proper {T : Cell D₂} (hT : D₂.grade T = 1) (d : D₂.below (D₂.cell T))
    (hd : IsProper d.1) : rows₃.E T d = v₀ := by
  obtain ⟨c, hc⟩ := hd
  have hnmT : ¬ mute₂ T := fun hm => by
    change D₂.cell T = _ at hm; have := congrArg Prod.snd hm; change D₂.grade T = 4 at this; omega
  have hnmd : ¬ mute₂ d.1 := hmute_below₂ T d.1 hnmT d.2
  have hc1 : c.gradeP ≤ 1 := by rw [gradeP_le_of_proper hnmd hc]; exact d.2.2.trans hT.le
  have hA : AFace H₀old := aFace_castAdd _
  rcases one_cases hnmT hT.le with rfl | rfl | rfl | ⟨c', hc'⟩
  · rw [E₃_of_A hA, rows₂_E_eq_pull not_mute_H₀old, ret₂_H₀old,
      Equiv.symm_apply_apply, pull_of_not_mute _ hnmd, hc, family₂.rowX_H_inl _ c hc1]
    exact H₀c_G_v₀ hc1
  · rw [E₃_of_B bFace_H₀new, rows₂_E_eq_pull not_mute_H₀new, ret₂_H₀new,
      Equiv.symm_apply_apply, pull_of_not_mute _ hnmd, hc, family₂.rowX_H_inl _ c hc1]
    exact H₀c_G_v₀ hc1
  · rw [rows₃_E, E₃_U_H]; exact vU_of_proper hnmd hc1 hc
  · rw [E₃_of_proper hc', rows₂_E_eq_pull hnmT, hc', pull_of_not_mute _ hnmd, hc]
    change (if c'.gradeP ≤ 1 then family₂.v else ⊥) = v₀
    rw [ite_eq_left (by rw [gradeP_le_of_proper hnmT hc']; exact hT.le)]; rfl

theorem rows₃_E_H₀old_self (d : D₂.below (D₂.cell H₀old)) (hd : d.1 = H₀old) :
    rows₃.E H₀old d = ofOrd (ω2 1) := by
  have hA : AFace H₀old := aFace_castAdd _
  rw [E₃_of_A hA, rows₂_E_eq_pull not_mute_H₀old, ret₂_H₀old, Equiv.symm_apply_apply,
    hd, pull_of_ret not_mute_H₀old ret₂_H₀old, rowX_H₀X_H₀X, H₀c_δ_num]
theorem rows₃_E_H₀new_self (d : D₂.below (D₂.cell H₀new)) (hd : d.1 = H₀new) :
    rows₃.E H₀new d = ofOrd (ω2 1) := by
  rw [E₃_of_B bFace_H₀new, rows₂_E_eq_pull not_mute_H₀new, ret₂_H₀new, Equiv.symm_apply_apply,
    hd, pull_of_ret not_mute_H₀new ret₂_H₀new, rowX_H₀X_H₀X, H₀c_δ_num]
theorem rows₃_E_U_H_H₀old (d : D₂.below (D₂.cell U_H)) (hd : d.1 = H₀old) :
    rows₃.E U_H d = ofOrd (ω2 1) := by
  rw [rows₃_E, E₃_U_H, hd, vU_H₀old, H₀c_δ_num]
theorem rows₃_E_U_H_new (d : D₂.below (D₂.cell U_H)) (hd : d.1 = H₀new ∨ d.1 = U_H) :
    rows₃.E U_H d = ofOrd (ω2 2) := by
  rw [rows₃_E, E₃_U_H, vU_eq_row₃, row₃_of_eq d hd, wSep_num]

/-- Below the old occurrence: itself or a proper cell. -/
theorem below_H₀old_cases (d : D₂.below (D₂.cell H₀old)) : d.1 = H₀old ∨ IsProper d.1 := by
  have hd : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_H₀old d.2
  rcases one_cases hd (d.2.2.trans grade_H₀old.le) with h | h | h | h
  · exact Or.inl h
  · exfalso
    have h3 : (3 : Fin 4) ∈ D₂.scope d.1 := by rw [h, scope_H₀new]; decide
    exact three_not_mem_scope_castAdd (family₀.e H₀X₀) (d.2.1 h3)
  · exfalso
    apply three_not_mem_scope_castAdd (family₀.e H₀X₀) (d.2.1 _)
    rw [h, cell_U_H]; exact Finset.mem_univ _
  · exact Or.inr h
theorem below_H₀new_cases' (d : D₂.below (D₂.cell H₀new)) : d.1 = H₀new ∨ IsProper d.1 := by
  rcases below_H₀new_cases d with h | ⟨c, -, hc⟩
  · exact Or.inl h
  · exact Or.inr ⟨c, hc⟩

theorem memU₁' : GradedLe (D₂.cell U_H) (Finset.univ, 1) := memU₁

/-- **Proper-cell constancy**: a labelling respecting the rows on a lower set of grade one with a
top cell is constant on the proper cells (locality at the top cell reads `ω+1` everywhere;
availability and cell uniqueness bound every proper label by the top's). -/
theorem const_of_respects {BJ : Finset (Fin 4) × ℕ} (hBJ : BJ.2 = 1) {r : D₂.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow rows₃ BJ r) (T : D₂.below BJ) (hT : D₂.cell T.1 = BJ)
    (d sc : D₂.below BJ) (hd : IsProper d.1) (hsc : IsProper sc.1) : r d = r sc := by
  have hgT : D₂.grade T.1 = 1 := by change (D₂.cell T.1).2 = 1; rw [hT, hBJ]
  have hdT : GradedLe (D₂.cell d.1) (D₂.cell T.1) := by rw [hT]; exact d.2
  have hscT : GradedLe (D₂.cell sc.1) (D₂.cell T.1) := by rw [hT]; exact sc.2
  have hprobe := hr.probe_eq_of_row_eq T ⟨d.1, hdT⟩ ⟨sc.1, hscT⟩
    ((rows₃_E_one_proper hgT ⟨d.1, hdT⟩ hd).trans (rows₃_E_one_proper hgT ⟨sc.1, hscT⟩ hsc).symm)
    (by
      change (D₂.cell d.1).2 = (D₂.cell sc.1).2
      have h1 : D₂.grade d.1 = 1 := le_antisymm (d.2.2.trans hBJ.le) (D₂.grade_pos _)
      have h2 : D₂.grade sc.1 = 1 := le_antisymm (sc.2.2.trans hBJ.le) (D₂.grade_pos _)
      exact h1.trans h2.symm)
  have e1 : CellScheme.below.incl T ⟨d.1, hdT⟩ = d := Subtype.ext rfl
  have e2 : CellScheme.below.incl T ⟨sc.1, hscT⟩ = sc := Subtype.ext rfl
  rw [e1, e2] at hprobe
  -- every proper label is at most the top's
  have hle : ∀ x : D₂.below BJ, r x ≤ r T := by
    intro x
    obtain ⟨Xi, hXi, hle⟩ := hr.availability x T (by
        change (D₂.cell x.1).1 ⊆ (D₂.cell T.1).1; rw [hT]; exact x.2.1) (by
      change (D₂.cell x.1).2 = (D₂.cell T.1).2
      rw [hT]; exact le_antisymm x.2.2 (hBJ ▸ D₂.grade_pos _))
    have : Xi = T := Subtype.ext (cell_inj_low hXi (by
      change (D₂.cell Xi.1).2 ≤ 2; rw [hXi, hT, hBJ]; decide))
    rw [this] at hle; exact hle
  rw [min_eq_left (hle d), min_eq_left (hle sc)] at hprobe
  exact hprobe

end One

/-! ## Self-visibility of minima and maxima -/

theorem selfVis_max {K : ℕ} {a b : ExtOrd} (ha : SelfVis K a) (hb : SelfVis K b) :
    SelfVis K (max a b) := by
  change extVisibilityReplace (max a b) K K = max a b
  rw [extVisibilityReplace_max a b le_rfl]
  change extVisibilityReplace a K K = a at ha
  change extVisibilityReplace b K K = b at hb
  rw [ha, hb]
theorem selfVis_min' {K : ℕ} {a b : ExtOrd} (ha : SelfVis K a) (hb : SelfVis K b) :
    SelfVis K (min a b) := by
  change extVisibilityReplace (min a b) K K = min a b
  have hm : Monotone (fun z : ExtOrd => extVisibilityReplace z K K) :=
    fun x y h => evr_mono h le_rfl
  rw [hm.map_min]
  change extVisibilityReplace a K K = a at ha
  change extVisibilityReplace b K K = b at hb
  rw [ha, hb]

/-! ## The grade-one retuning -/

section Retune

theorem singleton_mem_plan₄ : ∀ c : Fin 4, ({c} : Finset (Fin 4)) ∈ plan₄ := by decide

theorem v₀_ne_bot : v₀ ≠ ⊥ := ofOrd_ne_bot _
theorem ω2_zero : ω2 0 = Ordinal.omega0 * ((2 : ℕ) : Ordinal) := by
  unfold ω2; rw [Nat.cast_zero, add_zero]
theorem v₀_lt_ω2' : v₀ < ofOrd (Ordinal.omega0 * ((2 : ℕ) : Ordinal)) := by
  rw [v₀_num, ← ω2_zero]
  exact ofOrd_lt_ofOrd.mpr (ω1j_lt_ω2 1 0)
theorem ω2_ge (j : ℕ) : ofOrd (Ordinal.omega0 * ((2 : ℕ) : Ordinal)) ≤ ofOrd (ω2 j) :=
  ofOrd_le_ofOrd.mpr le_self_add

open Classical in
/-- **The retuned labelling**: the pair's labelling literally, the free labels at the old
occurrence, at the copy and the controller, and the pair's proper value elsewhere. -/
noncomputable def retune₁ (C : Finset (Fin 4)) (p : D₂.below (C, 1) → ExtOrd) (x₀' x₁' vP : ExtOrd)
    (d : D₂.below (Finset.univ, 1)) : ExtOrd :=
  if hd : GradedLe (D₂.cell d.1) (C, 1) then p ⟨d.1, hd⟩
  else if d.1 = H₀old then x₀' else if d.1 = H₀new ∨ d.1 = U_H then x₁' else vP

theorem retune₁_in {C : Finset (Fin 4)} {p : D₂.below (C, 1) → ExtOrd} {x₀' x₁' vP : ExtOrd}
    (d : D₂.below (Finset.univ, 1)) (hd : GradedLe (D₂.cell d.1) (C, 1)) :
    retune₁ C p x₀' x₁' vP d = p ⟨d.1, hd⟩ := by
  classical
  unfold retune₁; rw [dite_of_pos hd]
theorem retune₁_H₀old {C : Finset (Fin 4)} {p : D₂.below (C, 1) → ExtOrd} {x₀' x₁' vP : ExtOrd}
    (hA : ¬ GradedLe (D₂.cell H₀old) (C, 1)) :
    retune₁ C p x₀' x₁' vP ⟨H₀old, memA le_rfl⟩ = x₀' := by
  classical
  unfold retune₁; rw [dite_of_neg hA, ite_eq_left rfl]
theorem retune₁_H₀new {C : Finset (Fin 4)} {p : D₂.below (C, 1) → ExtOrd} {x₀' x₁' vP : ExtOrd}
    (hB : ¬ GradedLe (D₂.cell H₀new) (C, 1)) :
    retune₁ C p x₀' x₁' vP ⟨H₀new, memB le_rfl⟩ = x₁' := by
  classical
  unfold retune₁; rw [dite_of_neg hB, ite_eq_right H₀old_ne_H₀new.symm, ite_eq_left (Or.inl rfl)]
theorem retune₁_U_H {C : Finset (Fin 4)} {p : D₂.below (C, 1) → ExtOrd} {x₀' x₁' vP : ExtOrd}
    (hU : ¬ GradedLe (D₂.cell U_H) (C, 1)) :
    retune₁ C p x₀' x₁' vP ⟨U_H, memU₁⟩ = x₁' := by
  classical
  unfold retune₁; rw [dite_of_neg hU, ite_eq_right H₀old_ne_U_H.symm, ite_eq_left (Or.inr rfl)]
theorem retune₁_proper {C : Finset (Fin 4)} {p : D₂.below (C, 1) → ExtOrd} {x₀' x₁' vP : ExtOrd}
    (d : D₂.below (Finset.univ, 1)) (hd : IsProper d.1) (hdC : ¬ GradedLe (D₂.cell d.1) (C, 1)) :
    retune₁ C p x₀' x₁' vP d = vP := by
  classical
  have h1 : ¬ d.1 = H₀old := fun e => not_isProper_of_ret rfl ret₂_H₀old (e ▸ hd)
  have h2 : ¬ (d.1 = H₀new ∨ d.1 = U_H) := by
    rintro (e | e)
    · exact not_isProper_of_ret rfl ret₂_H₀new (e ▸ hd)
    · exact not_isProper_of_ret rfl ret₂_U_H (e ▸ hd)
  unfold retune₁
  rw [dite_of_neg hdC, ite_eq_right h1, ite_eq_right h2]

/-- **The grade-one scope-changing case**: a respecting labelling of a proper pair `(C, 1)` and a
respecting labelling of `(univ, 1)` agreeing below `γ` on the pair have a common respecting
labelling of `(univ, 1)` — literal on the pair, agreeing with the second below `γ`. -/
theorem properToFull₃_one (C : Finset (Fin 4)) (hCI : (C, 1) ∈ Plan.gradedPlan plan₄)
    (hC : C ≠ Finset.univ) (h : GradedLe (C, 1) (Finset.univ, 1))
    (p : D₂.below (C, 1) → ExtOrd) (q : D₂.below (Finset.univ, 1) → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow rows₃ (C, 1) p)
    (hq : RespectsSemanticsBelow rows₃ (Finset.univ, 1) q)
    (_hγ : extVisibilityReplace γ 1 1 = γ)
    (hagree : ∀ d : D₂.below (C, 1), min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D₂.below (Finset.univ, 1) → ExtOrd, RespectsSemanticsBelow rows₃ (Finset.univ, 1) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D₂.below (C, 1), q' (CellScheme.below.mono h d) = p d) := by
  classical
  -- the singleton cells: one inside `C`, and the cell `{1}`
  obtain ⟨c, hc⟩ : C.Nonempty := Finset.card_pos.mp (by
    obtain ⟨-, -, h1⟩ := Plan.mem_gradedPlan.mp hCI; exact h1)
  have hsing : ∀ c : Fin 4, (({c} : Finset (Fin 4)), 1) ∈ Plan.gradedPlan plan₄ := fun c =>
    Plan.mem_gradedPlan.mpr ⟨singleton_mem_plan₄ c, Nat.one_pos, by simp⟩
  obtain ⟨sc, hsc⟩ := D₂_complete _ (hsing c)
  obtain ⟨s1, hs1⟩ := D₂_complete _ (hsing 1)
  obtain ⟨T, hT⟩ := D₂_complete _ hCI
  have hscC : GradedLe (D₂.cell sc) (C, 1) := by
    rw [hsc]; exact ⟨Finset.singleton_subset_iff.mpr hc, le_rfl⟩
  have hscU : GradedLe (D₂.cell sc) (Finset.univ, 1) := by
    rw [hsc]; exact ⟨Finset.subset_univ _, le_rfl⟩
  have hs1U : GradedLe (D₂.cell s1) (Finset.univ, 1) := by
    rw [hs1]; exact ⟨Finset.subset_univ _, le_rfl⟩
  -- singleton cells are proper
  have hproper_sing : ∀ (x : Cell D₂) (c : Fin 4), D₂.cell x = ({c}, 1) → IsProper x := by
    intro x c hx
    have hnm : ¬ mute₂ x := fun hm => by
      change D₂.cell x = _ at hm; rw [hx] at hm
      have := congrArg Prod.snd hm; change (1 : ℕ) = 4 at this; omega
    have hg : D₂.grade x ≤ 1 := by change (D₂.cell x).2 ≤ 1; rw [hx]
    have hcard : (D₂.scope x).card = 1 := by change (D₂.cell x).1.card = 1; rw [hx]; simp
    rcases one_cases hnm hg with rfl | rfl | rfl | hp
    · exfalso
      have : (D₂.scope H₀old).card = 3 := by
        change (D₂.cell H₀old).1.card = 3; unfold H₀old; rw [cell_castAdd_X]; decide
      omega
    · exfalso; rw [scope_H₀new] at hcard; exact absurd hcard (by decide)
    · exfalso
      change (D₂.cell U_H).1.card = 1 at hcard
      rw [cell_U_H, Finset.card_univ, Fintype.card_fin] at hcard; omega
    · exact hp
  have hscP : IsProper sc := hproper_sing sc c hsc
  have hs1P : IsProper s1 := hproper_sing s1 1 hs1
  -- the constants
  set vP := p ⟨sc, hscC⟩ with hvP
  set vq := q ⟨sc, hscU⟩ with hvq
  set x₀q := q ⟨H₀old, memA le_rfl⟩ with hx₀q
  set x₁q := q ⟨U_H, memU₁⟩ with hx₁q
  have hpc : ∀ d : D₂.below (C, 1), IsProper d.1 → p d = vP := fun d hd =>
    const_of_respects rfl hp ⟨T, by rw [hT]; exact GradedLe.refl _⟩ hT d ⟨sc, hscC⟩ hd hscP
  have hqc : ∀ d : D₂.below (Finset.univ, 1), IsProper d.1 → q d = vq := fun d hd =>
    const_of_respects rfl hq ⟨U_H, memU₁⟩ cell_U_H d ⟨sc, hscU⟩ hd hscP
  have hq1 : q ⟨H₀new, memB le_rfl⟩ = x₁q := H₀new_eq_U_H_of_respects hq
  have hq01 : x₀q ≤ x₁q := le_U_H_of_respects hq _
  have hcoup : x₀q = ⊥ → x₁q = ⊥ := U_H_eq_bot_of_H₀old hq
  have hvq0 : vq ≤ x₀q := by
    rw [← hqc ⟨s1, hs1U⟩ hs1P]
    obtain ⟨Xi, hXi, hle⟩ := hq.availability ⟨s1, hs1U⟩ ⟨H₀old, memA le_rfl⟩ (by
        change (D₂.cell s1).1 ⊆ D₂.scope H₀old; rw [hs1]
        exact Finset.singleton_subset_iff.mpr (by
          change (1 : Fin 4) ∈ (D₂.cell H₀old).1; unfold H₀old; rw [cell_castAdd_X]; decide))
      (by change (D₂.cell s1).2 = D₂.grade H₀old; rw [hs1, grade_H₀old])
    have : Xi = ⟨H₀old, memA le_rfl⟩ :=
      Subtype.ext (cell_inj_low hXi (by
        change (D₂.cell Xi.1).2 ≤ 2; rw [hXi]
        exact (show D₂.grade H₀old ≤ 2 by rw [grade_H₀old]; decide)))
    rw [this] at hle; exact hle
  have hvq1 : vq ≤ x₁q := hvq0.trans hq01
  have hagree_sc : min vq γ = min vP γ := by
    have := hagree ⟨sc, hscC⟩
    rwa [hqc (CellScheme.below.mono h ⟨sc, hscC⟩) hscP] at this
  -- self-visibility of the constants
  have hvP_vis : SelfVis 1 vP := by
    have := (hp.orderly ⟨sc, hscC⟩).symm
    change extVisibilityReplace vP (D₂.grade sc) (D₂.grade sc) = vP at this
    rwa [show D₂.grade sc = 1 by change (D₂.cell sc).2 = 1; rw [hsc]] at this
  have hx₀q_vis : SelfVis 1 x₀q := by
    have := (hq.orderly ⟨H₀old, memA le_rfl⟩).symm
    change extVisibilityReplace x₀q (D₂.grade H₀old) (D₂.grade H₀old) = x₀q at this
    rwa [grade_H₀old] at this
  have hx₁q_vis : SelfVis 1 x₁q := by
    have := (hq.orderly ⟨U_H, memU₁⟩).symm
    change extVisibilityReplace x₁q (D₂.grade U_H) (D₂.grade U_H) = x₁q at this
    rwa [grade_U_H] at this
  -- membership of the two witness occurrences in the pair
  have hAB : ¬ (GradedLe (D₂.cell H₀old) (C, 1) ∧ GradedLe (D₂.cell H₀new) (C, 1)) := by
    rintro ⟨hA, hB⟩
    apply hC
    apply Finset.eq_univ_of_forall
    intro i
    have h0 : ({0, 1, 2} : Finset (Fin 4)) ⊆ C := by
      have := hA.1; change D₂.scope H₀old ⊆ C at this
      refine (le_of_eq ?_).trans this
      change _ = (D₂.cell H₀old).1; unfold H₀old; rw [cell_castAdd_X]; decide
    have h3 : ({1, 2, 3} : Finset (Fin 4)) ⊆ C := by
      have := hB.1; change D₂.scope H₀new ⊆ C at this; rw [scope_H₀new] at this; exact this
    fin_cases i
    · exact h0 (by decide)
    · exact h0 (by decide)
    · exact h0 (by decide)
    · exact h3 (by decide)
  have hUC : ¬ GradedLe (D₂.cell U_H) (C, 1) := fun hU => hC (Finset.univ_subset_iff.mp (by
    have := hU.1; rw [cell_U_H] at this; exact this))
  -- the free labels
  have hpA : ∀ hA : GradedLe (D₂.cell H₀old) (C, 1), vP ≤ p ⟨H₀old, hA⟩ := by
    intro hA
    have hs1C : GradedLe (D₂.cell s1) (C, 1) := by
      rw [hs1]; refine ⟨Finset.singleton_subset_iff.mpr (hA.1 ?_), le_rfl⟩
      unfold H₀old; rw [cell_castAdd_X]; decide
    rw [← hpc ⟨s1, hs1C⟩ hs1P]
    obtain ⟨Xi, hXi, hle⟩ := hp.availability ⟨s1, hs1C⟩ ⟨H₀old, hA⟩ (by
        change (D₂.cell s1).1 ⊆ D₂.scope H₀old; rw [hs1]
        exact Finset.singleton_subset_iff.mpr (by
          change (1 : Fin 4) ∈ (D₂.cell H₀old).1; unfold H₀old; rw [cell_castAdd_X]; decide))
      (by change (D₂.cell s1).2 = D₂.grade H₀old; rw [hs1, grade_H₀old])
    have : Xi = ⟨H₀old, hA⟩ :=
      Subtype.ext (cell_inj_low hXi (by
        change (D₂.cell Xi.1).2 ≤ 2; rw [hXi]
        exact (show D₂.grade H₀old ≤ 2 by rw [grade_H₀old]; decide)))
    rw [this] at hle; exact hle
  have hpB : ∀ hB : GradedLe (D₂.cell H₀new) (C, 1), vP ≤ p ⟨H₀new, hB⟩ := by
    intro hB
    have hs1C : GradedLe (D₂.cell s1) (C, 1) := by
      rw [hs1]; refine ⟨Finset.singleton_subset_iff.mpr (hB.1 ?_), le_rfl⟩
      change (1 : Fin 4) ∈ D₂.scope H₀new; rw [scope_H₀new]; decide
    rw [← hpc ⟨s1, hs1C⟩ hs1P]
    obtain ⟨Xi, hXi, hle⟩ := hp.availability ⟨s1, hs1C⟩ ⟨H₀new, hB⟩ (by
        change (D₂.cell s1).1 ⊆ D₂.scope H₀new; rw [hs1, scope_H₀new]; decide)
      (by change (D₂.cell s1).2 = D₂.grade H₀new; rw [hs1, grade_H₀new])
    have : Xi = ⟨H₀new, hB⟩ :=
      Subtype.ext (cell_inj_low hXi (by
        change (D₂.cell Xi.1).2 ≤ 2; rw [hXi]
        exact (show D₂.grade H₀new ≤ 2 by rw [grade_H₀new]; decide)))
    rw [this] at hle; exact hle
  have hagA : ∀ hA : GradedLe (D₂.cell H₀old) (C, 1), min x₀q γ = min (p ⟨H₀old, hA⟩) γ :=
    fun hA => hagree ⟨H₀old, hA⟩
  have hagB : ∀ hB : GradedLe (D₂.cell H₀new) (C, 1), min x₁q γ = min (p ⟨H₀new, hB⟩) γ :=
    fun hB => by rw [← hq1]; exact hagree ⟨H₀new, hB⟩
  -- **the explicit rule for the free labels**
  obtain ⟨x₀', x₁', hvx0, hx01, hcoup', hx0v, hx1v, hag0, hag1, hxA, hxB⟩ :
      ∃ x₀' x₁' : ExtOrd, vP ≤ x₀' ∧ x₀' ≤ x₁' ∧ (x₀' = ⊥ → x₁' = ⊥) ∧ SelfVis 1 x₀' ∧
        SelfVis 1 x₁' ∧ min x₀' γ = min x₀q γ ∧ min x₁' γ = min x₁q γ ∧
        (∀ hA : GradedLe (D₂.cell H₀old) (C, 1), x₀' = p ⟨H₀old, hA⟩) ∧
        (∀ hB : GradedLe (D₂.cell H₀new) (C, 1), x₁' = p ⟨H₀new, hB⟩) := by
    have hle_min : min x₀q γ ≤ min x₁q γ := min_le_min hq01 le_rfl
    have hvq_min : min vq γ ≤ min x₀q γ := min_le_min hvq0 le_rfl
    by_cases hA : GradedLe (D₂.cell H₀old) (C, 1)
    · -- the old occurrence is inside the pair
      have hB : ¬ GradedLe (D₂.cell H₀new) (C, 1) := fun hB => hAB ⟨hA, hB⟩
      have ha_vis : SelfVis 1 (p ⟨H₀old, hA⟩) := by
        have := (hp.orderly ⟨H₀old, hA⟩).symm
        change extVisibilityReplace _ (D₂.grade H₀old) (D₂.grade H₀old) = _ at this
        rwa [grade_H₀old] at this
      by_cases hγ : γ = ⊥
      · refine ⟨p ⟨H₀old, hA⟩, p ⟨H₀old, hA⟩, hpA hA, le_rfl, fun h => h, ha_vis, ha_vis, ?_, ?_,
          fun _ => rfl, fun hB' => absurd hB' hB⟩
        · rw [hγ, min_eq_right bot_le, min_eq_right bot_le]
        · rw [hγ, min_eq_right bot_le, min_eq_right bot_le]
      · refine ⟨p ⟨H₀old, hA⟩, max x₁q (p ⟨H₀old, hA⟩), hpA hA, le_max_right _ _, ?_, ha_vis,
          selfVis_max hx₁q_vis ha_vis, (hagA hA).symm, ?_, fun _ => rfl, fun hB' => absurd hB' hB⟩
        · intro h0
          have h1 : min x₀q γ = ⊥ := by rw [hagA hA, h0, min_eq_left bot_le]
          rcases min_eq_bot.mp h1 with h2 | h2
          · rw [hcoup h2, h0, max_self]
          · exact absurd h2 hγ
        · rw [min_max_distrib_right, ← hagA hA, max_eq_left hle_min]
    · by_cases hB : GradedLe (D₂.cell H₀new) (C, 1)
      · -- the copy is inside the pair
        have hb_vis : SelfVis 1 (p ⟨H₀new, hB⟩) := by
          have := (hp.orderly ⟨H₀new, hB⟩).symm
          change extVisibilityReplace _ (D₂.grade H₀new) (D₂.grade H₀new) = _ at this
          rwa [grade_H₀new] at this
        by_cases hγ : γ = ⊥
        · refine ⟨p ⟨H₀new, hB⟩, p ⟨H₀new, hB⟩, hpB hB, le_rfl, fun h => h, hb_vis, hb_vis, ?_, ?_,
            fun hA' => absurd hA' hA, fun _ => rfl⟩
          · rw [hγ, min_eq_right bot_le, min_eq_right bot_le]
          · rw [hγ, min_eq_right bot_le, min_eq_right bot_le]
        · refine ⟨min (max x₀q vP) (p ⟨H₀new, hB⟩), p ⟨H₀new, hB⟩,
            le_min (le_max_right _ _) (hpB hB), min_le_right _ _, ?_,
            selfVis_min' (selfVis_max hx₀q_vis hvP_vis) hb_vis, hb_vis, ?_, (hagB hB).symm,
            fun hA' => absurd hA' hA, fun _ => rfl⟩
          · intro h0
            rcases min_eq_bot.mp h0 with h2 | h2
            · have h3 : x₀q = ⊥ := le_bot_iff.mp (h2 ▸ le_max_left x₀q vP)
              have h4 : min (p ⟨H₀new, hB⟩) γ = ⊥ := by rw [← hagB hB, hcoup h3, min_eq_left bot_le]
              rcases min_eq_bot.mp h4 with h5 | h5
              · exact h5
              · exact absurd h5 hγ
            · exact h2
          · rw [min_right_comm, min_max_distrib_right, ← hagree_sc, max_eq_left hvq_min]
            exact min_eq_left (hle_min.trans ((hagB hB).le.trans (min_le_left _ _)))
      · -- neither occurrence is inside the pair
        by_cases hγ : γ = ⊥
        · refine ⟨vP, vP, le_rfl, le_rfl, fun h => h, hvP_vis, hvP_vis, ?_, ?_,
            fun hA' => absurd hA' hA, fun hB' => absurd hB' hB⟩
          · rw [hγ, min_eq_right bot_le, min_eq_right bot_le]
          · rw [hγ, min_eq_right bot_le, min_eq_right bot_le]
        · refine ⟨max x₀q vP, max x₁q (max x₀q vP), le_max_right _ _, le_max_right _ _, ?_,
            selfVis_max hx₀q_vis hvP_vis, selfVis_max hx₁q_vis (selfVis_max hx₀q_vis hvP_vis),
            ?_, ?_, fun hA' => absurd hA' hA, fun hB' => absurd hB' hB⟩
          · intro h0
            have h3 : x₀q = ⊥ := le_bot_iff.mp (h0 ▸ le_max_left x₀q vP)
            rw [h0, hcoup h3, max_self]
          · rw [min_max_distrib_right, ← hagree_sc, max_eq_left hvq_min]
          · rw [min_max_distrib_right, min_max_distrib_right, ← hagree_sc, max_eq_left hvq_min,
              max_eq_left hle_min]
  have hvx1 : vP ≤ x₁' := hvx0.trans hx01
  -- **the retuned labelling**
  set q' := retune₁ C p x₀' x₁' vP with hq'def
  have hv_H₀old : q' ⟨H₀old, memA le_rfl⟩ = x₀' := by
    by_cases hA : GradedLe (D₂.cell H₀old) (C, 1)
    · rw [hq'def, retune₁_in ⟨H₀old, memA le_rfl⟩ hA, hxA hA]
    · exact retune₁_H₀old hA
  have hv_H₀new : q' ⟨H₀new, memB le_rfl⟩ = x₁' := by
    by_cases hB : GradedLe (D₂.cell H₀new) (C, 1)
    · rw [hq'def, retune₁_in ⟨H₀new, memB le_rfl⟩ hB, hxB hB]
    · exact retune₁_H₀new hB
  have hv_U_H : q' ⟨U_H, memU₁⟩ = x₁' := retune₁_U_H hUC
  have hv_proper : ∀ d : D₂.below (Finset.univ, 1), IsProper d.1 → q' d = vP := by
    intro d hd
    by_cases hdC : GradedLe (D₂.cell d.1) (C, 1)
    · rw [hq'def, retune₁_in d hdC]; exact hpc ⟨d.1, hdC⟩ hd
    · exact retune₁_proper d hd hdC
  have hnm : ∀ d : D₂.below (Finset.univ, 1), ¬ mute₂ d.1 := fun d =>
    not_mute₂_of_low (by decide) d
  have hg1 : ∀ d : D₂.below (Finset.univ, 1), D₂.grade d.1 = 1 := fun d =>
    le_antisymm d.2.2 (D₂.grade_pos _)
  -- every label is at most the controller's
  have hle_top : ∀ d : D₂.below (Finset.univ, 1), q' d ≤ x₁' := by
    intro d
    rcases one_cases (hnm d) d.2.2 with h | h | h | h
    · rw [show d = ⟨H₀old, memA le_rfl⟩ from Subtype.ext h, hv_H₀old]; exact hx01
    · rw [show d = ⟨H₀new, memB le_rfl⟩ from Subtype.ext h, hv_H₀new]
    · rw [show d = ⟨U_H, memU₁⟩ from Subtype.ext h, hv_U_H]
    · rw [hv_proper d h]; exact hvx1
  refine ⟨q', ⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · -- orderly
    intro d
    change q' d = extVisibilityReplace (q' d) (D₂.grade d.1) (D₂.grade d.1)
    rw [hg1 d]
    rcases one_cases (hnm d) d.2.2 with h | h | h | h
    · rw [show d = ⟨H₀old, memA le_rfl⟩ from Subtype.ext h, hv_H₀old]; exact hx0v.symm
    · rw [show d = ⟨H₀new, memB le_rfl⟩ from Subtype.ext h, hv_H₀new]; exact hx1v.symm
    · rw [show d = ⟨U_H, memU₁⟩ from Subtype.ext h, hv_U_H]; exact hx1v.symm
    · rw [hv_proper d h]; exact hvP_vis.symm
  · -- locality
    intro Sig
    obtain ⟨x, hx⟩ := Sig
    rcases one_cases (hnm ⟨x, hx⟩) hx.2 with rfl | rfl | rfl | hxP
    · -- the old occurrence: the limit step
      refine (Witness.stepLimit 1 2 hvx0 hvP_vis hx0v).transformsTo fun d => ?_
      rw [gTop_of_le (K := 1) (k := D₂.grade d.1) (d.2.2.trans grade_H₀old.le), min_eq_left le_top]
      change min (q' (CellScheme.below.incl ⟨H₀old, hx⟩ d)) (q' ⟨H₀old, memA le_rfl⟩) = _
      rw [hv_H₀old]
      rcases below_H₀old_cases d with hd | hd
      · rw [show CellScheme.below.incl ⟨H₀old, hx⟩ d = ⟨H₀old, memA le_rfl⟩ from Subtype.ext hd,
          hv_H₀old, min_self, rows₃_E_H₀old_self d hd, stepShifter_of_ge (ω2_ge 1)]
      · rw [hv_proper _ hd, min_eq_left hvx0, rows₃_E_one_proper grade_H₀old d hd,
          stepShifter_of_lt (a := v₀) v₀_ne_bot v₀_lt_ω2']
    · -- the copy: the limit step
      refine (Witness.stepLimit 1 2 hvx1 hvP_vis hx1v).transformsTo fun d => ?_
      rw [gTop_of_le (K := 1) (k := D₂.grade d.1) (d.2.2.trans grade_H₀new.le), min_eq_left le_top]
      change min (q' (CellScheme.below.incl ⟨H₀new, hx⟩ d)) (q' ⟨H₀new, memB le_rfl⟩) = _
      rw [hv_H₀new]
      rcases below_H₀new_cases' d with hd | hd
      · rw [show CellScheme.below.incl ⟨H₀new, hx⟩ d = ⟨H₀new, memB le_rfl⟩ from Subtype.ext hd,
          hv_H₀new, min_self, rows₃_E_H₀new_self d hd, stepShifter_of_ge (ω2_ge 1)]
      · rw [hv_proper _ hd, min_eq_left hvx1, rows₃_E_one_proper grade_H₀new d hd,
          stepShifter_of_lt (a := v₀) v₀_ne_bot v₀_lt_ω2']
    · -- the controller: the limit step raised at the separating value
      refine ((Witness.stepLimit 1 2 hvx0 hvP_vis hx0v).raise 1 (fun _ hk => gTop_bot hk)
        (ξ := ω2 2) (by rw [fp_ω2]; omega) hx1v).transformsTo fun d => ?_
      rw [gTop_of_le (K := 1) (k := D₂.grade d.1) (below_U_H_mem d).2, min_eq_left le_top]
      change min (q' (CellScheme.below.incl ⟨U_H, hx⟩ d)) (q' ⟨U_H, memU₁⟩) = _
      rw [hv_U_H]
      rcases one_cases (not_mute_below_U_H d) (below_U_H_mem d).2 with hd | hd | hd | hd
      · rw [show CellScheme.below.incl ⟨U_H, hx⟩ d = ⟨H₀old, memA le_rfl⟩ from Subtype.ext hd,
          hv_H₀old, min_eq_left hx01, rows₃_E_U_H_H₀old d hd,
          raiseShifter_of_lt (ofOrd_lt_ofOrd.mpr (ω2_lt_ω2 (a := 1) (b := 2) (by decide))),
          stepShifter_of_ge (ω2_ge 1)]
      · rw [show CellScheme.below.incl ⟨U_H, hx⟩ d = ⟨H₀new, memB le_rfl⟩ from Subtype.ext hd,
          hv_H₀new, min_self, rows₃_E_U_H_new d (Or.inl hd)]
        by_cases hb : x₀' = ⊥
        · rw [raiseShifter_of_bot (σ := stepShifter 2 vP x₀') (ξ := ω2 2) (c := x₁')
            (a := ofOrd (ω2 2)) (by rw [stepShifter_of_ge (ω2_ge 2)]; exact hb)]
          exact hcoup' hb
        · rw [raiseShifter_of_ge (σ := stepShifter 2 vP x₀') (c := x₁') le_rfl
            (by rw [stepShifter_of_ge (ω2_ge 2)]; exact hb),
            stepShifter_of_ge (ω2_ge 2), max_eq_right hx01]
      · rw [show CellScheme.below.incl ⟨U_H, hx⟩ d = ⟨U_H, memU₁⟩ from Subtype.ext hd,
          hv_U_H, min_self, rows₃_E_U_H_new d (Or.inr hd)]
        by_cases hb : x₀' = ⊥
        · rw [raiseShifter_of_bot (σ := stepShifter 2 vP x₀') (ξ := ω2 2) (c := x₁')
            (a := ofOrd (ω2 2)) (by rw [stepShifter_of_ge (ω2_ge 2)]; exact hb)]
          exact hcoup' hb
        · rw [raiseShifter_of_ge (σ := stepShifter 2 vP x₀') (c := x₁') le_rfl
            (by rw [stepShifter_of_ge (ω2_ge 2)]; exact hb),
            stepShifter_of_ge (ω2_ge 2), max_eq_right hx01]
      · rw [hv_proper _ hd, min_eq_left hvx1, rows₃_E_one_proper grade_U_H d hd,
          raiseShifter_of_lt (v₀_lt_ω2 2), stepShifter_of_lt (a := v₀) v₀_ne_bot v₀_lt_ω2']
    · -- a proper cell: the constant row
      have hgx : D₂.grade x = 1 := hg1 ⟨x, hx⟩
      have hnx : ¬ mute₂ x := hnm ⟨x, hx⟩
      have hbelow : ∀ d : D₂.below (D₂.cell x), IsProper d.1 := fun d =>
        isProper_of_below hnx (hmute_below₂ x d.1 hnx d.2) d.2 (d.2.2.trans hgx.le) hxP
      refine transformsTo_congr rfl rfl ?_ (transformsTo_const_of_ne_bot (w := vP)
        (fun d => d.2.2.trans hgx.le) (p := rows₃.E x)
        (fun d => by rw [rows₃_E_one_proper hgx d (hbelow d)]; exact ofOrd_ne_bot _) hvP_vis)
      funext d
      rw [hv_proper _ (hbelow d), hv_proper _ hxP, min_self]
  · -- availability
    intro Sig Xi₀ hs hg
    rcases one_cases (hnm Xi₀) Xi₀.2.2 with h | h | h | h
    · refine ⟨Xi₀, rfl, ?_⟩
      rw [show Xi₀ = ⟨H₀old, memA le_rfl⟩ from Subtype.ext h, hv_H₀old]
      rw [h] at hs
      rcases one_cases (hnm Sig) Sig.2.2 with h' | h' | h' | h'
      · rw [show Sig = ⟨H₀old, memA le_rfl⟩ from Subtype.ext h', hv_H₀old]
      · exfalso
        exact three_not_mem_scope_castAdd (family₀.e H₀X₀) (hs (by rw [h', scope_H₀new]; decide))
      · exfalso
        refine three_not_mem_scope_castAdd (family₀.e H₀X₀) (hs ?_)
        rw [h']; change (3 : Fin 4) ∈ (D₂.cell U_H).1; rw [cell_U_H]; exact Finset.mem_univ _
      · rw [hv_proper Sig h']; exact hvx0
    · refine ⟨Xi₀, rfl, ?_⟩
      rw [show Xi₀ = ⟨H₀new, memB le_rfl⟩ from Subtype.ext h, hv_H₀new]
      rw [h, scope_H₀new] at hs
      rcases one_cases (hnm Sig) Sig.2.2 with h' | h' | h' | h'
      · exfalso
        refine absurd (hs ?_) (by decide : (0 : Fin 4) ∉ ({1, 2, 3} : Finset (Fin 4)))
        rw [h']; exact zero_mem_scope_castAdd H₀X₀ rfl
      · rw [show Sig = ⟨H₀new, memB le_rfl⟩ from Subtype.ext h', hv_H₀new]
      · exfalso
        refine absurd (hs ?_) (by decide : (0 : Fin 4) ∉ ({1, 2, 3} : Finset (Fin 4)))
        rw [h']; change (0 : Fin 4) ∈ (D₂.cell U_H).1; rw [cell_U_H]; exact Finset.mem_univ _
      · rw [hv_proper Sig h']; exact hvx1
    · refine ⟨Xi₀, rfl, ?_⟩
      rw [show Xi₀ = ⟨U_H, memU₁⟩ from Subtype.ext h, hv_U_H]
      exact hle_top Sig
    · refine ⟨Xi₀, rfl, ?_⟩
      have hS : IsProper Sig.1 :=
        isProper_of_below (hnm Xi₀) (hnm Sig)
          ⟨hs, by change D₂.grade Sig.1 ≤ D₂.grade Xi₀.1; rw [hg1 Sig, hg1 Xi₀]⟩ Sig.2.2 h
      rw [hv_proper Sig hS, hv_proper Xi₀ h]
  · -- capped agreement
    intro d
    by_cases hdC : GradedLe (D₂.cell d.1) (C, 1)
    · rw [hq'def, retune₁_in d hdC]
      have := hagree ⟨d.1, hdC⟩
      rw [show CellScheme.below.mono h ⟨d.1, hdC⟩ = d from Subtype.ext rfl] at this
      exact this.symm
    · rcases one_cases (hnm d) d.2.2 with h' | h' | h' | h'
      · rw [show d = ⟨H₀old, memA le_rfl⟩ from Subtype.ext h', hv_H₀old]; exact hag0
      · rw [show d = ⟨H₀new, memB le_rfl⟩ from Subtype.ext h', hv_H₀new, hq1]; exact hag1
      · rw [show d = ⟨U_H, memU₁⟩ from Subtype.ext h', hv_U_H]; exact hag1
      · rw [hv_proper d h', hqc d h']; exact hagree_sc.symm
  · -- literal preservation
    intro d
    exact retune₁_in _ d.2

end Retune

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CoupledGradeTwoConstraints
section _Consolidated_003

/-! # Grade two of the coupled semantics' bountifulness: the parameter reduction on the cells

For a labelling `q` respecting the frozen rows `rows₃` on `(univ, 2)`, write `x₀ = q H₀old`,
`Y = q U_S` (the grade-two controller, the unique cell of graded index `(univ, 2)`,
`eq_U_S_of_cell`).  On the actual cells:
* `q s₀new = Y` (`s₀new_eq_U_S_of_respects`): the copy of `s₀` and the controller read the same
  separating source `ω·2+3` at the controller;
* `Y ≤ q U_H` (`U_S_le_U_H_of_respects`): the antitone suppressor at the separating source, read
  at grades one and two;
* **`q s₀old = min x₀ Y`** (`s₀old_eq_min_of_respects`): the controller reads the same source
  `ω·2+2` at the two old witnesses; the antitone suppressor bounds the grade-two probe by the
  grade-one probe, and the controller's own value (at most its grade-two suppressor) gives the
  reverse bound;
* every grade-two proper cell is labelled `⊥` (`proper_two_eq_bot`): its row is `⊥` everywhere;
* `q s₀old = ⊥ → Y = ⊥` (`U_S_eq_bot_of_s₀old`): the sources `ω·2+2` and `ω·2+3` sit one step
  apart in one block (clause 5 at threshold three).
Together with the grade-one triple `(v, x₀, x₁)` on the restriction to `(univ, 1)`, a respecting
labelling of `(univ, 2)` is the triple plus **one high label** `Y ≤ x₁`, with the level-two
witnesses reading `min x₀ Y` and `Y`, the grade-two proper cells `⊥`, and the visibility
constraints (`Y` and `min x₀ Y` self-visible at two) and the bottom coupling.

Not done: the grade-two retuning (`ProperToFull₃Low` at `j = 2`).  Construction-private.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

section GradeTwo

theorem memU₂ : GradedLe (D₂.cell U_S) (Finset.univ, 2) := by rw [cell_U_S]; exact GradedLe.refl _
theorem memH₀old₂ : GradedLe (D₂.cell H₀old) (Finset.univ, 2) := memA (by decide)
theorem memH₀new₂ : GradedLe (D₂.cell H₀new) (Finset.univ, 2) := memB (by decide)
theorem memU_H₂ : GradedLe (D₂.cell U_H) (Finset.univ, 2) := by
  rw [cell_U_H]; exact ⟨Finset.subset_univ _, by decide⟩
theorem mems₀old₂ : GradedLe (D₂.cell s₀old) (Finset.univ, 2) :=
  ⟨Finset.subset_univ _, by change D₂.grade s₀old ≤ 2; rw [grade_s₀old]⟩
theorem mems₀new₂ : GradedLe (D₂.cell s₀new) (Finset.univ, 2) :=
  ⟨Finset.subset_univ _, by change D₂.grade s₀new ≤ 2; rw [grade_s₀new]⟩
theorem H₀old_below_U_S' : GradedLe (D₂.cell H₀old) (D₂.cell U_S) := H₀old_below_U_S
theorem s₀old_below_U_S : GradedLe (D₂.cell s₀old) (D₂.cell U_S) := by
  rw [cell_U_S]; exact mems₀old₂
theorem s₀new_below_U_S : GradedLe (D₂.cell s₀new) (D₂.cell U_S) := by
  rw [cell_U_S]; exact mems₀new₂
theorem U_H_below_U_S : GradedLe (D₂.cell U_H) (D₂.cell U_S) := by
  rw [cell_U_S]; exact memU_H₂
theorem refl_U_S : GradedLe (D₂.cell U_S) (D₂.cell U_S) := GradedLe.refl _

/-- The unique cell of graded index `(univ, 2)` is the grade-two controller. -/
theorem eq_U_S_of_cell {d : Cell D₂} (h : D₂.cell d = (Finset.univ, 2)) : d = U_S :=
  cell_inj_low (h.trans cell_U_S.symm) (by change (D₂.cell d).2 ≤ 2; rw [h])

/-- The row of the grade-two controller at the six cells. -/
theorem rows₃_U_S_H₀old : rows₃.E U_S ⟨H₀old, H₀old_below_U_S⟩ = ofOrd (ω2 2) :=
  (E₃_U_S _).trans (by change vS H₀old = _; rw [vS_H₀old, s₀c_γ_num])
theorem rows₃_U_S_s₀old : rows₃.E U_S ⟨s₀old, s₀old_below_U_S⟩ = ofOrd (ω2 2) :=
  (E₃_U_S _).trans (by change vS s₀old = _; rw [vS_s₀old, s₀c_γ_num])
theorem rows₃_U_S_s₀new : rows₃.E U_S ⟨s₀new, s₀new_below_U_S⟩ = ofOrd (ω2 3) :=
  (E₃_U_S _).trans (by change vS s₀new = _; rw [vS_s₀new]; rfl)
theorem rows₃_U_S_U_H : rows₃.E U_S ⟨U_H, U_H_below_U_S⟩ = ofOrd (ω2 3) :=
  (E₃_U_S _).trans (by change vS U_H = _; rw [vS_U_H]; rfl)
theorem rows₃_U_S_self : rows₃.E U_S ⟨U_S, refl_U_S⟩ = ofOrd (ω2 3) :=
  (E₃_U_S _).trans (by
    change vS U_S = _; rw [vS_of_new ⟨Or.inr ret₂_U_S, fullCell_ne_old s₀X rfl⟩]; rfl)

theorem evr_ρ_three : extVisibilityReplace (ofOrd (ω2 2)) 3 3 = ofOrd (ω2 3) := by
  rw [extVisibilityReplace_ofOrd]
  unfold visibilityReplace
  rw [ite_eq_left (by rw [fp_ω2]; omega)]
  unfold ordinalReplace
  rw [limitPart_mul_add]

variable {q : D₂.below (Finset.univ, 2) → ExtOrd}
  (hq : RespectsSemanticsBelow rows₃ (Finset.univ, 2) q)
include hq

/-- **Availability at grade two**: every grade-two label is at most the controller's. -/
theorem le_U_S_of_respects (d : D₂.below (Finset.univ, 2)) (hd : D₂.grade d.1 = 2) :
    q d ≤ q ⟨U_S, memU₂⟩ := by
  obtain ⟨Xi, hXi, hle⟩ := hq.availability d ⟨U_S, memU₂⟩ (by
      change D₂.scope d.1 ⊆ (D₂.cell U_S).1; rw [cell_U_S]; exact Finset.subset_univ _)
    (by change D₂.grade d.1 = (D₂.cell U_S).2; rw [cell_U_S, hd])
  rw [cell_U_S] at hXi
  have : Xi = ⟨U_S, memU₂⟩ := Subtype.ext (eq_U_S_of_cell hXi)
  rw [this] at hle; exact hle

/-- **The copy of `s₀` is labelled like the controller.** -/
theorem s₀new_eq_U_S_of_respects : q ⟨s₀new, mems₀new₂⟩ = q ⟨U_S, memU₂⟩ := by
  refine le_antisymm (le_U_S_of_respects hq _ grade_s₀new) ?_
  have h := hq.probe_eq_of_row_eq ⟨U_S, memU₂⟩ ⟨s₀new, s₀new_below_U_S⟩ ⟨U_S, refl_U_S⟩
    (rows₃_U_S_s₀new.trans rows₃_U_S_self.symm) (by rw [grade_s₀new, grade_U_S])
  have e1 : CellScheme.below.incl ⟨U_S, memU₂⟩ ⟨s₀new, s₀new_below_U_S⟩ = ⟨s₀new, mems₀new₂⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨U_S, memU₂⟩ ⟨U_S, refl_U_S⟩ = ⟨U_S, memU₂⟩ := Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.symm ▸ min_le_left _ _

/-- **The grade-two controller is dominated by the grade-one controller** (antitone probe at
the separating source). -/
theorem U_S_le_U_H_of_respects : q ⟨U_S, memU₂⟩ ≤ q ⟨U_H, memU_H₂⟩ := by
  have h := hq.probe_ge_of_row_eq ⟨U_S, memU₂⟩ ⟨U_H, U_H_below_U_S⟩ ⟨U_S, refl_U_S⟩
    (rows₃_U_S_U_H.trans rows₃_U_S_self.symm) (by rw [grade_U_H, grade_U_S]; decide)
  have e1 : CellScheme.below.incl ⟨U_S, memU₂⟩ ⟨U_H, U_H_below_U_S⟩ = ⟨U_H, memU_H₂⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨U_S, memU₂⟩ ⟨U_S, refl_U_S⟩ = ⟨U_S, memU₂⟩ := Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.trans (min_le_left _ _)

/-- **The old level-two witness reads the minimum**: `q s₀old = min (q H₀old) (q U_S)` — the
controller reads the same source `ω·2+2` at the two old witnesses; the antitone suppressor gives
one inequality, the controller's own value (at most its grade-two suppressor) the other. -/
theorem s₀old_eq_min_of_respects :
    q ⟨s₀old, mems₀old₂⟩ = min (q ⟨H₀old, memH₀old₂⟩) (q ⟨U_S, memU₂⟩) := by
  obtain ⟨g, σ, hw, heq⟩ := TransformsTo.witness (hq.locality ⟨U_S, memU₂⟩)
  have h0 : min (q ⟨H₀old, memH₀old₂⟩) (q ⟨U_S, memU₂⟩) =
      min (σ (rows₃.E U_S ⟨H₀old, H₀old_below_U_S⟩)) (g (D₂.grade H₀old)) :=
    heq ⟨H₀old, H₀old_below_U_S⟩
  have hs : min (q ⟨s₀old, mems₀old₂⟩) (q ⟨U_S, memU₂⟩) =
      min (σ (rows₃.E U_S ⟨s₀old, s₀old_below_U_S⟩)) (g (D₂.grade s₀old)) :=
    heq ⟨s₀old, s₀old_below_U_S⟩
  have hU : min (q ⟨U_S, memU₂⟩) (q ⟨U_S, memU₂⟩) =
      min (σ (rows₃.E U_S ⟨U_S, refl_U_S⟩)) (g (D₂.grade U_S)) := heq ⟨U_S, refl_U_S⟩
  rw [rows₃_U_S_H₀old, grade_H₀old] at h0
  rw [rows₃_U_S_s₀old, grade_s₀old,
    min_eq_left (le_U_S_of_respects hq ⟨s₀old, mems₀old₂⟩ grade_s₀old)] at hs
  rw [min_self, rows₃_U_S_self, grade_U_S] at hU
  have hY2 : q ⟨U_S, memU₂⟩ ≤ g 2 := hU.le.trans (min_le_right _ _)
  have hg21 : g 2 ≤ g 1 := hw.anti 1 2 (by decide)
  rcases le_total (σ (ofOrd (ω2 2))) (g 2) with hle | hle
  · rw [hs, h0, min_eq_left hle, min_eq_left (hle.trans hg21)]
  · have hy : q ⟨s₀old, mems₀old₂⟩ = g 2 := by rw [hs, min_eq_right hle]
    have hYeq : q ⟨U_S, memU₂⟩ = g 2 :=
      le_antisymm hY2 (hy ▸ le_U_S_of_respects hq ⟨s₀old, mems₀old₂⟩ grade_s₀old)
    rw [hy]
    apply le_antisymm
    · rw [h0]; exact le_min hle hg21
    · exact (min_le_right _ _).trans hYeq.le

/-- **Grade-two proper cells are labelled `⊥`**: their rows are `⊥` at every cell. -/
theorem proper_two_eq_bot (d : D₂.below (Finset.univ, 2)) (hd : IsProper d.1)
    (hg : D₂.grade d.1 = 2) : q d = ⊥ := by
  obtain ⟨c, hc⟩ := hd
  have hnm : ¬ mute₂ d.1 := not_mute₂_of_low (by decide) d
  obtain ⟨g, σ, hw, heq⟩ := TransformsTo.witness (hq.locality d)
  have h := heq ⟨d.1, GradedLe.refl _⟩
  have e : CellScheme.below.incl d ⟨d.1, GradedLe.refl _⟩ = d := Subtype.ext rfl
  rw [e, min_self] at h
  have hrow : rows₃.E d.1 ⟨d.1, GradedLe.refl _⟩ = ⊥ := by
    refine (E₃_of_proper hc _).trans ((rows₂_E_eq_pull hnm _).trans ?_)
    rw [hc]
    change pull (Sum.inl c) d.1 = ⊥
    rw [pull_of_not_mute _ hnm, hc]
    change (if c.gradeP ≤ 1 then family₂.v else ⊥) = ⊥
    rw [ite_eq_right (by rw [gradeP_le_of_proper hnm hc, hg]; decide)]
  rw [hrow, hw.bot] at h
  rw [h]; exact min_eq_left bot_le

/-- **The clause-5 coupling at grade two**: the old level-two witness's source `ω·2+2` and the
controller's separating source `ω·2+3` sit one step apart, so `q s₀old = ⊥ → q U_S = ⊥`. -/
theorem U_S_eq_bot_of_s₀old (h : q ⟨s₀old, mems₀old₂⟩ = ⊥) : q ⟨U_S, memU₂⟩ = ⊥ := by
  obtain ⟨g, σ, hw, heq⟩ := TransformsTo.witness (hq.locality ⟨U_S, memU₂⟩)
  have hs : min (q ⟨s₀old, mems₀old₂⟩) (q ⟨U_S, memU₂⟩) =
      min (σ (rows₃.E U_S ⟨s₀old, s₀old_below_U_S⟩)) (g (D₂.grade s₀old)) :=
    heq ⟨s₀old, s₀old_below_U_S⟩
  have hU : min (q ⟨U_S, memU₂⟩) (q ⟨U_S, memU₂⟩) =
      min (σ (rows₃.E U_S ⟨U_S, refl_U_S⟩)) (g (D₂.grade U_S)) := heq ⟨U_S, refl_U_S⟩
  rw [h, rows₃_U_S_s₀old, grade_s₀old, min_eq_left bot_le] at hs
  rw [min_self, rows₃_U_S_self, grade_U_S] at hU
  rcases min_eq_bot.mp hs.symm with hσ | hg
  · have h5 := hw.clause5 (ofOrd (ω2 2)) 3 (by rw [hσ]; exact bot_le) 3 le_rfl
    rw [hσ, extVisibilityReplace_bot, evr_ρ_three] at h5
    rw [hU, h5]; exact min_eq_left bot_le
  · rw [hU, hg]; exact min_eq_right bot_le

end GradeTwo

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GradeEnvelope
section _Consolidated_004

/-! # The grade envelope: bounded-output lifting and high-tail release

Two corollaries of the grade-cap clipping `RespectsSemanticsBelow.gradeCap` (a lawful section
capped by an antitone, gradewise-visible family of caps is lawful), from the reviewer's
notes5 (`plan11.md` §2, `plan16.md` §2, 2026-09-18).

**Bounded-output lifting** (`bounded_lift`, `bounded_lift_of_bountiful`).  Given a lift `t` of
a prescription `p` against an ambient `q` at cap `γ`, and a bound `B ≥ γ` above every
prescribed value, clipping `t` at the **grade envelope**
`G i = max γ (max {p d : grade d ≥ i})` gives a lift with the same prescription and the same
`γ`-reading whose output is at most `B`.  `G` is antitone and `G i` is `i`-visible (every
contributing value is visible at a grade at least `i`), so the clipping is lawful; a
prescribed grade-`i` value contributes to `G i` and is retained; every `G i ≥ γ` keeps the
cap reading.  `B` need not be visible at the target grade — that is why the envelope is
gradewise rather than a uniform clip.

**High-tail release** (`high_tail_release`).  Clipping a lawful section at `⊤` below grade
`H` and at `γ` from grade `H` on is lawful, keeps every reading below `H` literal, and turns
every reading of grade at least `H` into its `γ`-reading.  **What it does and does not do**
(the reviewer's correction): it retains a prescribed face literally exactly when that face's
coordinates of grade at least `H` are already bottom (`high_tail_release_face`); it does *not*
address a prescribed high above the cap on an active face — that obstruction is untouched.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

/-- Lower sets are finite; a local `Fintype` instance for finite maxima. -/
noncomputable abbrev fintypeBelow (BJ : Finset ι × ℕ) : Fintype (D.below BJ) :=
  Fintype.ofFinite _

attribute [local instance] fintypeBelow

/-! ## The grade envelope -/

/-- The grade envelope of a prescription: the maximum of the cap and of every prescribed value
of grade at least `i`. -/
noncomputable def gradeEnvelope {CI : Finset ι × ℕ} (p : D.below CI → ExtOrd) (γ : ExtOrd)
    (i : ℕ) : ExtOrd :=
  max γ ((Finset.univ.filter fun d : D.below CI => i ≤ D.grade d.1).sup p)

theorem le_gradeEnvelope {CI : Finset ι × ℕ} (p : D.below CI → ExtOrd) (γ : ExtOrd) (i : ℕ) :
    γ ≤ gradeEnvelope p γ i := le_max_left _ _

theorem le_gradeEnvelope_of_grade {CI : Finset ι × ℕ} (p : D.below CI → ExtOrd) (γ : ExtOrd)
    {i : ℕ} {d : D.below CI} (hd : i ≤ D.grade d.1) : p d ≤ gradeEnvelope p γ i :=
  le_max_of_le_right (Finset.le_sup (f := p) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩))

theorem gradeEnvelope_le {CI : Finset ι × ℕ} {p : D.below CI → ExtOrd} {γ B : ExtOrd}
    (hγB : γ ≤ B) (hpB : ∀ d, p d ≤ B) (i : ℕ) : gradeEnvelope p γ i ≤ B :=
  max_le hγB (Finset.sup_le fun d _ => hpB d)

theorem gradeEnvelope_anti {CI : Finset ι × ℕ} (p : D.below CI → ExtOrd) (γ : ExtOrd) :
    ∀ k k', k ≤ k' → gradeEnvelope p γ k' ≤ gradeEnvelope p γ k := by
  intro k k' hk
  refine max_le_max le_rfl (Finset.sup_mono ?_)
  intro d hd
  rw [Finset.mem_filter] at hd ⊢
  exact ⟨hd.1, hk.trans hd.2⟩

/-- The envelope at grade `i` is `i`-visible: the cap is, and every contributing prescribed
value is visible at a grade at least `i`. -/
theorem gradeEnvelope_selfVis {CI : Finset ι × ℕ} {p : D.below CI → ExtOrd}
    (hp : RespectsSemanticsBelow sem CI p) {K : ℕ} {γ : ExtOrd} (hγ : SelfVis K γ) {i : ℕ}
    (hi : i ≤ K) : SelfVis i (gradeEnvelope p γ i) := by
  refine selfVis_max (hγ.mono hi) ?_
  refine Finset.sup_induction (selfVis_bot i) (fun a ha b hb => selfVis_max ha hb) ?_
  intro d hd
  have hv : SelfVis (D.grade d.1) (p d) := (hp.orderly d).symm
  exact hv.mono (Finset.mem_filter.mp hd).2

/-! ## Bounded-output lifting -/

/-- **Bounded-output lifting**: a lift of `p` against `q` at `γ`, clipped at the grade
envelope, is a lift with the same prescription and `γ`-reading and output at most `B`. -/
theorem bounded_lift {CI BJ : Finset ι × ℕ} (h : GradedLe CI BJ) {p : D.below CI → ExtOrd}
    {q t : D.below BJ → ExtOrd} (hp : RespectsSemanticsBelow sem CI p)
    (ht : RespectsSemanticsBelow sem BJ t) (hface : ∀ d, t (CellScheme.below.mono h d) = p d)
    {γ : ExtOrd} (hcap : ∀ d, min (t d) γ = min (q d) γ) (hγ : SelfVis BJ.2 γ) {B : ExtOrd}
    (hγB : γ ≤ B) (hpB : ∀ d, p d ≤ B) :
    ∃ r : D.below BJ → ExtOrd, RespectsSemanticsBelow sem BJ r ∧
      (∀ d, r (CellScheme.below.mono h d) = p d) ∧ (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ d, r d ≤ B := by
  refine ⟨fun d => min (t d) (gradeEnvelope p γ (D.grade d.1)),
    ht.gradeCap (gradeEnvelope p γ) (gradeEnvelope_anti p γ)
      (fun k hk => gradeEnvelope_selfVis hp hγ hk), ?_, ?_, ?_⟩
  · intro d
    change min (t (CellScheme.below.mono h d)) (gradeEnvelope p γ (D.grade d.1)) = p d
    rw [hface d]
    exact min_eq_left (le_gradeEnvelope_of_grade p γ le_rfl)
  · intro d
    change min (min (t d) (gradeEnvelope p γ (D.grade d.1))) γ = min (q d) γ
    rw [min_assoc, min_eq_right (le_gradeEnvelope p γ _), hcap d]
  · intro d
    exact (min_le_right _ _).trans (gradeEnvelope_le hγB hpB _)

/-- **Bounded-output bountiful lifting**: bountifulness at a graded pair, with a bound above
the cap and the prescription, gives a lift with bounded output. -/
theorem bounded_lift_of_bountiful (hb : sem.IsBountiful) {CI BJ : Finset ι × ℕ}
    (hCI : CI ∈ Plan.gradedPlan D.plan) (hBJ : BJ ∈ Plan.gradedPlan D.plan) (h : GradedLe CI BJ)
    (hne : CI ≠ BJ) {p : D.below CI → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hp : RespectsSemanticsBelow sem CI p) (hq : RespectsSemanticsBelow sem BJ q)
    (hγ : SelfVis BJ.2 γ) (hag : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ)
    {B : ExtOrd} (hγB : γ ≤ B) (hpB : ∀ d, p d ≤ B) :
    ∃ r : D.below BJ → ExtOrd, RespectsSemanticsBelow sem BJ r ∧
      (∀ d, r (CellScheme.below.mono h d) = p d) ∧ (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ d, r d ≤ B := by
  obtain ⟨t, ht, hcap, hface⟩ := hb CI BJ hCI hBJ h hne p q γ hp hq hγ hag
  exact bounded_lift h hp ht hface hcap hγ hγB hpB

/-! ## High-tail release -/

/-- The tail caps: `⊤` below grade `H`, `γ` from `H` on. -/
noncomputable def tailCaps (H : ℕ) (γ : ExtOrd) (i : ℕ) : ExtOrd := if i < H then ⊤ else γ

theorem tailCaps_of_lt {H : ℕ} (γ : ExtOrd) {i : ℕ} (h : i < H) : tailCaps H γ i = ⊤ :=
  ite_eq_left h

theorem tailCaps_of_le {H : ℕ} (γ : ExtOrd) {i : ℕ} (h : H ≤ i) : tailCaps H γ i = γ :=
  ite_eq_right (not_lt.mpr h)

theorem tailCaps_anti (H : ℕ) (γ : ExtOrd) :
    ∀ k k', k ≤ k' → tailCaps H γ k' ≤ tailCaps H γ k := by
  intro k k' hk
  by_cases h' : k' < H
  · rw [tailCaps_of_lt γ h', tailCaps_of_lt γ (hk.trans_lt h')]
  · rw [tailCaps_of_le γ (not_lt.mp h')]
    by_cases h : k < H
    · rw [tailCaps_of_lt γ h]; exact le_top
    · rw [tailCaps_of_le γ (not_lt.mp h)]

theorem tailCaps_selfVis {H K : ℕ} {γ : ExtOrd} (hγ : SelfVis K γ) {k : ℕ} (hk : k ≤ K) :
    SelfVis k (tailCaps H γ k) := by
  unfold tailCaps
  split_ifs
  · exact extVisibilityReplace_top _ _
  · exact hγ.mono hk

/-- **High-tail release**: clipping at `⊤` below `H` and at `γ` from `H` on is lawful, keeps
readings below `H` literal, and reads every cell of grade at least `H` at its `γ`-reading. -/
theorem high_tail_release {BJ : Finset ι × ℕ} {t : D.below BJ → ExtOrd}
    (ht : RespectsSemanticsBelow sem BJ t) {γ : ExtOrd} (hγ : SelfVis BJ.2 γ) (H : ℕ) :
    RespectsSemanticsBelow sem BJ (fun d => min (t d) (tailCaps H γ (D.grade d.1))) ∧
      (∀ d, D.grade d.1 < H → min (t d) (tailCaps H γ (D.grade d.1)) = t d) ∧
      (∀ d, H ≤ D.grade d.1 → min (t d) (tailCaps H γ (D.grade d.1)) = min (t d) γ) ∧
      ∀ d, min (min (t d) (tailCaps H γ (D.grade d.1))) γ = min (t d) γ := by
  refine ⟨ht.gradeCap (tailCaps H γ) (tailCaps_anti H γ)
    (fun k hk => tailCaps_selfVis hγ hk), ?_, ?_, ?_⟩
  · intro d hd
    rw [tailCaps_of_lt γ hd]
    exact min_eq_left le_top
  · intro d hd
    rw [tailCaps_of_le γ hd]
  · intro d
    rw [min_assoc]
    congr 1
    by_cases hd : D.grade d.1 < H
    · rw [tailCaps_of_lt γ hd]; exact min_eq_right le_top
    · rw [tailCaps_of_le γ (not_lt.mp hd)]; exact min_self γ

/-- **The released lift keeps a prescribed face literal exactly when that face's coordinates of
grade at least `H` are bottom.**  This is the only sense in which release preserves a
prescription; a prescribed high above the cap on an active face is not addressed. -/
theorem high_tail_release_face {CI BJ : Finset ι × ℕ} (h : GradedLe CI BJ)
    {p : D.below CI → ExtOrd} {t : D.below BJ → ExtOrd}
    (hface : ∀ d, t (CellScheme.below.mono h d) = p d) {γ : ExtOrd} (H : ℕ)
    (hbot : ∀ d : D.below CI, H ≤ D.grade d.1 → p d = ⊥) (d : D.below CI) :
    min (t (CellScheme.below.mono h d)) (tailCaps H γ (D.grade (CellScheme.below.mono h d).1)) =
      p d := by
  change min (t (CellScheme.below.mono h d)) (tailCaps H γ (D.grade d.1)) = p d
  rw [hface d]
  by_cases hd : D.grade d.1 < H
  · rw [tailCaps_of_lt γ hd]; exact min_eq_left le_top
  · rw [hbot d (not_lt.mp hd)]; exact min_eq_left bot_le

end VaughtConjecture.Knight

end

end _Consolidated_004
