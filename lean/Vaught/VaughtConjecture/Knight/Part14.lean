/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part01
public import VaughtConjecture.Knight.Part05
public import VaughtConjecture.Knight.Part07
public import VaughtConjecture.Knight.Part09
public import VaughtConjecture.Knight.Part13

/-!
# `VaughtConjecture.Knight.Part14`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.CoupledNotBountiful
section _Consolidated_001

/-! # The frozen coupled semantics is not bountiful

A no-go for the frozen rows `rows₃`, after the research scout `BottomFace.lean` (draft #319,
2026-09-06).  Nothing in the construction is changed: coding, consistency, availability and the
realization of the prescribed pair (`coupled_realization`) stand; the reduction
`rows₃_isBountiful_of` stands; what fails is its hypothesis `ProperToFull₃Low`, hence
`rows₃.IsBountiful` (`rows₃_not_bountiful`), so `semSchemeCoupled` has no instance.

**The legal input** (`bottomFaceB_respects`, `bottomFace_respects`): on input B's own family put
`⊥` at every proper cell and the ordinal `3` at the three full-scope cells `H₀`, `s₀`, `b₁`.  This
respects input B's semantics — locality at the full cells by the limit step at `ω·2`
(`Witness.stepLimit`: the proper sources are `⊥` or in the block at `ω`, the witness and cap
sources in the block at `ω·2`), the all-bottom transformation at the proper cells, availability
because every full label is `3` — and, transported to the actual B face `({1,2,3}, 3)` of the
coupled scheme, respects the frozen rows there (they are input B's).

**The obstruction** (`ub₁_eq_bot_of_proper_bot`), from the necessary constraints already
compiled: a bottom proper grade-one label `v` gives `z₁ ≤ R₃ v = ⊥` (the moving orbit
`A₁c_le_R₃_of_respects`), then `z₂ = ⊥` (`A₂c_eq_bot_of_A₁c`), then `min x₀ w = ⊥`
(`A₂c_eq_min_of_respects`); if `w ≠ ⊥` then `x₀ = ⊥`, so `x₁ = ⊥` (`U_H_eq_bot_of_H₀old`), and
`w ≤ q U_S ≤ x₁` (`ub₁_le_U_S_of_respects`, `U_S_le_U_H_of_respects`) forces `w = ⊥`.  But the
copy of `b₁` is labelled like `b₁`'s controller (`b₁new_eq_ub₁_of_respects`), and the face puts
`3` there (`bottomFace_no_extension`).  So the obligation fails at the pair `({1,2,3}, 3)`, cap
`⊥`, second labelling `qL` (`not_properToFull₃Low`).

**What the chain identifies.**  Every link is a construction-owned full row or an inherited
orbit: `ω+1 ↦ ω+3` in `a₁`'s controller's row (inherited from input A's cap `a₁`, and equally
present in the old cap's own row); `ω+3 ↦ ω+4` in `a₂`'s controller's row (inherited from `a₂`);
`b₁`'s controller reading the *same* source `ω+4` at the old occurrence `H₀old` and at `a₂`'s
controller (construction-owned: the lowered labelling `qL` is that row); the separating source
pair `ω·2+1 ↦ ω·2+2` in the grade-one controller's row (construction-owned); the antitone
suppressor chain `w ≤ q U_S ≤ q U_H`.  A repair must support this bottom face *and* the original
prescribed pair; moving one source to a new block need not suffice, since locality with the
inherited A rows can force the same interaction back.  Construction-private.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-- **A bottom proper label forces the high label to bottom**: `v = ⊥` gives `z₁ ≤ R₃ ⊥ = ⊥`,
then `z₂ = ⊥`, then `min x₀ w = ⊥`; if `w ≠ ⊥` then `x₀ = ⊥`, the grade-one coupling gives
`x₁ = ⊥`, and `w ≤ q U_S ≤ x₁` — so `w = ⊥` either way. -/
theorem ub₁_eq_bot_of_proper_bot
    {q : D₂.below (Finset.univ, 3) → ExtOrd}
    (hq : RespectsSemanticsBelow rows₃ (Finset.univ, 3) q)
    (d : D₂.below (Finset.univ, 3)) (hp : IsProper d.1)
    (hg : D₂.grade d.1 = 1) (hb : q d = ⊥) :
    q ⟨ub₁, memub₁₃⟩ = ⊥ := by
  have hA : q ⟨A₁c, memA₁c₃⟩ = ⊥ := by
    have h := A₁c_le_R₃_of_respects hq d hp hg
    rw [hb, extVisibilityReplace_bot] at h
    exact le_bot_iff.mp h
  have hA2 := A₂c_eq_bot_of_A₁c hq hA
  rw [A₂c_eq_min_of_respects hq] at hA2
  rcases min_eq_bot.mp hA2 with h0 | hw
  · have h1 := U_H_eq_bot_of_H₀old
      (hq.mono (show GradedLe (Finset.univ, 1) (Finset.univ, 3) from
        ⟨Finset.Subset.refl _, by decide⟩)) h0
    have h2 := U_S_le_U_H_of_respects
      (hq.mono (show GradedLe (Finset.univ, 2) (Finset.univ, 3) from
        ⟨Finset.Subset.refl _, by decide⟩))
    exact le_bot_iff.mp ((ub₁_le_U_S_of_respects hq).trans (h2.trans h1.le))
  · exact hw

/-- The bottom face on input B's family: `⊥` at every proper cell, the ordinal `3` at the three
full-scope cells. -/
noncomputable def bottomFaceX : family₁.X → ExtOrd
  | .inl _ => ⊥
  | .inr _ => ofOrd 3

/-- The bottom face as a labelling of input B's full lower set. -/
noncomputable def bottomFaceB (d : C₁.below (Finset.univ, 3)) : ExtOrd :=
  bottomFaceX (family₁.e.symm d.1)

theorem bottomFaceX_selfVis (x : family₁.X) : SelfVis (family₁.cellX x).2 (bottomFaceX x) := by
  rcases img_cases x with ⟨c, rfl⟩ | rfl | rfl | rfl
  · exact selfVis_bot _
  all_goals
    simp only [bottomFaceX, Family.cellX]
    rw [selfVis_ofOrd_iff, show (3 : Ordinal) = ((3 : ℕ) : Ordinal) from rfl,
      Value.finitePart_natCast]
  all_goals omega

/-- The limit step at `ω·2` sends every source of a full-scope row of input B to the bottom
face's value: proper sources are `⊥` or in the block at `ω`, witness and cap sources in the block
at `ω·2`. -/
theorem bottomFace_step (x y : family₁.X)
    (hx : (family₁.cellX x).1 = Finset.univ)
    (hxy : GradedLe (family₁.cellX y) (family₁.cellX x)) :
    stepShifter 2 ⊥ (ofOrd 3) (family₁.rowX x y) = bottomFaceX y := by
  rcases img_cases x with ⟨c, rfl⟩ | rfl | rfl | rfl
  · have hn : c.scope ≠ Finset.univ := by cases c <;> decide
    exact False.elim (hn hx)
  · rcases img_cases y with ⟨c, rfl⟩ | rfl | rfl | rfl
    · have hc : c.gradeP ≤ 1 := hxy.2
      rw [family₁.rowX_H_inl _ c hc, H₀c_G_v₀ hc, v₀_num]
      exact stepShifter_of_lt (ofOrd_ne_bot _)
        (ofOrd_lt_ofOrd.mpr (ω2_zero ▸ ω1j_lt_ω2 1 0))
    · rw [family₁.rowX_H_H, meet₁_self, H₀c_δ_num]
      exact stepShifter_of_ge (ofOrd_le_ofOrd.mpr (le_self_add))
    · have : (2 : ℕ) ≤ 1 := hxy.2; omega
    · have : (3 : ℕ) ≤ 1 := hxy.2; omega
  · rw [rowX₁_eq, embX₁_s₀]
    rcases img_cases y with ⟨c, rfl⟩ | rfl | rfl | rfl
    · rw [show embX₁ (.inl c) = .inl c from rfl, rowX_s₀_inl]
      by_cases hc : c.gradeP ≤ 1
      · rw [s₀c_F_v₀ hc, v₀_num]
        exact stepShifter_of_lt (ofOrd_ne_bot _)
          (ofOrd_lt_ofOrd.mpr (ω2_zero ▸ ω1j_lt_ω2 1 0))
      · rw [s₀c_F_bot (by have := c.gradeP_le_two; omega), stepShifter_bot]; rfl
    · rw [embX₁_H₀, rowX_s₀_H, s₀c_γ_num]
      exact stepShifter_of_ge (ofOrd_le_ofOrd.mpr (le_self_add))
    · rw [embX₁_s₀, rowX_s₀_s, s₀c_γ_num]
      exact stepShifter_of_ge (ofOrd_le_ofOrd.mpr (le_self_add))
    · have : (3 : ℕ) ≤ 2 := hxy.2; omega
  · rw [rowX₁_eq, embX₁_b₁]
    rcases img_cases y with ⟨c, rfl⟩ | rfl | rfl | rfl
    · rw [show embX₁ (.inl c) = .inl c from rfl, rowX_b₁_inl]
      by_cases hc : c.gradeP ≤ 1
      · rw [t₀_F_v₀ hc, v₀_num]
        exact stepShifter_of_lt (ofOrd_ne_bot _)
          (ofOrd_lt_ofOrd.mpr (ω2_zero ▸ ω1j_lt_ω2 1 0))
      · rw [t₀_F_bot (by have := c.gradeP_le_two; omega), stepShifter_bot]; rfl
    · rw [embX₁_H₀, rowX_b₁_H, γ₁_num]
      exact stepShifter_of_ge (ofOrd_le_ofOrd.mpr (le_self_add))
    · rw [embX₁_s₀, rowX_b₁_s, γ₁_num]
      exact stepShifter_of_ge (ofOrd_le_ofOrd.mpr (le_self_add))
    · rw [embX₁_b₁, rowX_b₁_b₁, γ₁_num]
      exact stepShifter_of_ge (ofOrd_le_ofOrd.mpr (le_self_add))

theorem bottomFaceX_of_full {x : family₁.X} (hx : (family₁.cellX x).1 = Finset.univ) :
    bottomFaceX x = ofOrd 3 := by
  rcases img_cases x with ⟨c, rfl⟩ | rfl | rfl | rfl
  · have hn : c.scope ≠ Finset.univ := by cases c <;> decide
    exact False.elim (hn hx)
  all_goals rfl

theorem bottomFaceX_le (x : family₁.X) : bottomFaceX x ≤ ofOrd 3 := by
  cases x <;> simp only [bottomFaceX, bot_le, le_refl]

/-- **The bottom face respects input B's semantics** (locality by `Witness.stepLimit` at the full
cells, the all-bottom transformation at the proper cells; availability since every full label is
`3`). -/
theorem bottomFaceB_respects :
    RespectsSemanticsBelow family₁.rows (Finset.univ, 3) bottomFaceB where
  orderly d := (bottomFaceX_selfVis (family₁.e.symm d.1)).symm
  locality Sig := by
    by_cases hf : C₁.scope Sig.1 = Finset.univ
    · have hv : bottomFaceB Sig = ofOrd 3 := bottomFaceX_of_full hf
      have vis3 : SelfVis 3 (ofOrd 3) := by
        rw [selfVis_ofOrd_iff, show (3 : Ordinal) = ((3 : ℕ) : Ordinal) from rfl,
          Value.finitePart_natCast]
      refine (Witness.stepLimit 3 2 bot_le (selfVis_bot _) vis3).transformsTo fun d => ?_
      have hg : C₁.grade d.1 ≤ 3 := (d.2.trans Sig.2).2
      rw [gTop_of_le hg, min_top_right, hv]
      change min (bottomFaceX (family₁.e.symm d.1)) (ofOrd 3) =
        stepShifter 2 ⊥ (ofOrd 3)
          (family₁.rowX (family₁.e.symm Sig.1) (family₁.e.symm d.1))
      rw [min_eq_left (bottomFaceX_le _)]
      exact (bottomFace_step _ _ hf d.2).symm
    · have hv : bottomFaceB Sig = ⊥ := by
        change bottomFaceX (family₁.e.symm Sig.1) = ⊥
        rcases img_cases (family₁.e.symm Sig.1) with ⟨c, he⟩ | he | he | he
        · rw [he]; rfl
        all_goals
          exfalso; apply hf
          change (family₁.cellX (family₁.e.symm Sig.1)).1 = Finset.univ
          rw [he]; rfl
      refine ⟨fun _ => ⊥, fun _ => ⊥, fun _ _ _ => le_rfl,
        fun n => (extVisibilityReplace_bot n n).symm, rfl,
        fun _ _ _ => le_rfl, fun _ k _ i _ => (extVisibilityReplace_bot k i).symm, ?_⟩
      intro d
      change min (bottomFaceB (CellScheme.below.incl Sig d)) (bottomFaceB Sig) = ⊥
      rw [hv, min_bot_right]
  availability Sig Xi₀ hs _ := by
    refine ⟨Xi₀, rfl, ?_⟩
    by_cases hf : C₁.scope Sig.1 = Finset.univ
    · have hfx : C₁.scope Xi₀.1 = Finset.univ := by
        change C₁.scope Sig.1 ⊆ C₁.scope Xi₀.1 at hs
        rw [hf] at hs
        exact Finset.univ_subset_iff.mp hs
      change bottomFaceX (family₁.e.symm Sig.1) ≤ bottomFaceX (family₁.e.symm Xi₀.1)
      exact (bottomFaceX_of_full (x := family₁.e.symm Sig.1) hf).le.trans
        (bottomFaceX_of_full (x := family₁.e.symm Xi₀.1) hfx).ge
    · change bottomFaceX (family₁.e.symm Sig.1) ≤ _
      rcases img_cases (family₁.e.symm Sig.1) with ⟨c, he⟩ | he | he | he
      · rw [he]; exact bot_le
      all_goals
        exfalso; apply hf
        change (family₁.cellX (family₁.e.symm Sig.1)).1 = Finset.univ
        rw [he]; rfl

/-- The bottom face transported to the actual B face `({1,2,3}, 3)` of the coupled scheme. -/
noncomputable def bottomFace (d : D₂.below ({1, 2, 3}, 3)) : ExtOrd :=
  bottomFaceX (family₁.e.symm (retB d.1))

/-- **The bottom face respects the frozen rows on the B face** (the rows there are input B's). -/
theorem bottomFace_respects : RespectsSemanticsBelow rows₃ ({1, 2, 3}, 3) bottomFace := by
  apply (respects₃_iff_of_proper (by decide) bottomFace).mpr
  apply (respects_iff_B B_face_mem zero_not_mem_B 3 bottomFace).mpr
  have h := RespectsSemanticsBelow.cast image_fold_B.symm bottomFaceB_respects
  convert h using 1
  funext d
  change bottomFaceX (family₁.e.symm (retB ((eB B_face_mem zero_not_mem_B 3).symm d).1)) =
    bottomFaceX (family₁.e.symm d.1)
  apply congrArg (fun i => bottomFaceX (family₁.e.symm i))
  exact congrArg Subtype.val ((eB B_face_mem zero_not_mem_B 3).apply_symm_apply d)

theorem bottomFace_copyB (x : family₁.X) :
    bottomFace ⟨copyB (family₁.e x), copyB_mem _⟩ = bottomFaceX x := by
  change bottomFaceX (family₁.e.symm (retB (copyB (family₁.e x)))) = bottomFaceX x
  rw [retB_copyB, Equiv.symm_apply_apply]

/-- **No respecting labelling of `(univ, 3)` extends the bottom face**: the face puts `⊥` at the
proper cell `{1}` and `3` at the copy of `b₁`, but the copy is labelled like `b₁`'s controller,
which a bottom proper label forces to `⊥`. -/
theorem bottomFace_no_extension
    {q : D₂.below (Finset.univ, 3) → ExtOrd}
    (hq : RespectsSemanticsBelow rows₃ (Finset.univ, 3) q)
    (he : ∀ d : D₂.below ({1, 2, 3}, 3),
      q ⟨d.1, d.2.trans ⟨Finset.subset_univ _, le_rfl⟩⟩ = bottomFace d) : False := by
  let d : D₂.below (Finset.univ, 3) :=
    ⟨copyB (family₁.e (.inl Prop3.s1)),
      (copyB_mem _).trans ⟨Finset.subset_univ _, le_rfl⟩⟩
  have hp : IsProper d.1 := by
    refine ⟨Prop3.s1, ?_⟩
    change family₂.e.symm (ret₂ (copyB (family₁.e (.inl Prop3.s1)))) = .inl Prop3.s1
    rw [ret₂_copyB_X, Equiv.symm_apply_apply]; rfl
  have hg : D₂.grade d.1 = 1 := grade_copyB_eq _
  have hb : q d = ⊥ := (he ⟨d.1, copyB_mem _⟩).trans (bottomFace_copyB _)
  have hw := ub₁_eq_bot_of_proper_bot hq d hp hg hb
  have hbp := (he ⟨b₁new, copyB_mem _⟩).trans (bottomFace_copyB b₁X₁)
  have hbw := b₁new_eq_ub₁_of_respects hq
  have : (ofOrd 3 : ExtOrd) = ⊥ := hbp.symm.trans (hbw.trans hw)
  exact ofOrd_ne_bot _ this

/-- **The scope-changing obligation fails at grade three** (cap `⊥`, the second labelling `qL`). -/
theorem not_properToFull₃Low : ¬ ProperToFull₃Low := by
  intro H
  obtain ⟨q', hq', _, he⟩ := H ({1, 2, 3}, 3) 3 le_rfl
    (AmalgamationPlan.Plan.mem_gradedPlan.mpr ⟨B_face_mem, by decide, by decide⟩)
    (by decide)
    (AmalgamationPlan.Plan.mem_gradedPlan.mpr ⟨by decide, by decide, by decide⟩)
    ⟨Finset.subset_univ _, le_rfl⟩ bottomFace (fun d => qL d.1) ⊥ bottomFace_respects qL_respects
    (extVisibilityReplace_bot 3 3) (fun _ => by simp only [min_bot_right])
  exact bottomFace_no_extension hq' he

/-- **The frozen coupled semantics is not bountiful.** -/
theorem rows₃_not_bountiful : ¬ rows₃.IsBountiful := by
  intro H
  apply not_properToFull₃Low
  intro CI j _ hCI hC hBJ h p q γ hp hq hγ ha
  exact H CI (Finset.univ, j) hCI hBJ h
    (fun he => hC (congrArg Prod.fst he)) p q γ hp hq hγ ha

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CoupledRepair
section _Consolidated_002

/-! # The single-row repair of the coupled semantics

The frozen `rows₃` is not bountiful (`CoupledNotBountiful`): a bottom proper label forces `b₁`'s
controller to `⊥` through the chain `z₁ ≤ R₃ v`, `z₁ = ⊥ → z₂ = ⊥`, `z₂ = min x₀ w`, where the last
link comes from `b₁`'s controller reading **one** source `ω+4` at the old occurrence and at `a₂`'s
controller.  **The repair** (after the reviewer's research handoff `SOURCE-REPAIR-HANDOFF.md`,
draft #319) changes that one row and nothing else: `qM` reads `ω·2+3` at the two old witnesses
`H₀old`, `s₀old` and `ω·2+4` at the six separated cells (the copies of `H₀`, `s₀`, `b₁` and the
three controllers), and `qL` elsewhere — eight changed entries, no new ordinal block, both new
finite parts fixed by every replacement at thresholds at most three.  `rowsR` is `rows₃` with that
row (`E_R`).  The old witnesses no longer share a source with `a₂`'s controller.

**Acceptance 1 — faces literal, other rows unchanged**: `rowsR_E_of_A`, `rowsR_E_of_B`,
`rowsR_E_of_ne`, `rowsR_E_of_proper_scope`.

**Acceptance 2 — coding and consistency, both directions at the changed cell**: `rowsR_coded`
(finite parts `3`, `4` at grade three); `rowsR_consistent`.  Rows whose cell does not lie above
`b₁`'s controller are consistent as before (`consistentR_of_not_above`, by agreement of the
semantics below them).  Above it lie exactly `a₁`'s and `a₂`'s controllers (the same graded
index) and the mute cell (`ub₁_below_cases`); the **reverse incidences** — those two rows
respecting the repaired row — are the clamp at `ω·2+4` with constant `ω+3`, resp. `ω+4`
(`A₁c_locality_ub₁R`, `A₂c_locality_ub₁R`, through `min_qM_η₁`/`min_qM_γ₀`: the repaired row reads
`a₁`'s, resp. `a₂`'s, row below those caps).  The **forward incidences** — the repaired row as a
labelling of `(univ, 3)` respecting every row (`qM_respects`) — use one new witness shape,
`Witness.idConst` (the identity below a limit cutoff, a self-visible constant above; its bottom
fibre is `{⊥}`, so clause 5 above the grade reduces to the bottom-input case, where both sides
are bottom), raised by `Witness.raise` at `ω·2+2`
(grade-one controller) and `ω·2+3` (grade-two controller).

**Acceptance 3 — both displays**: the prescribed labelling `qL` respects `rowsR`
(`qL_respectsR`; at the changed row by the clamp at `ω·2+4` with constants `ω+4`, `ω·2+3`,
`qL_locality_ub₁R`), and `qL_realizes` is unchanged; the bottom face of the no-go extends
(`bottomFace_extendsR`): `bottomFull` is `3` where the repaired row is in the block at `ω·2` and
`⊥` elsewhere — its grade-two part by the sufficiency lemma `respects_of_shape₂` with parameters
`(⊥, 3, 3, 3)`, its grade-three localities by the all-bottom transformation at the `a₁`/`a₂` cells,
the face's own locality at the copy of `b₁`, and the limit step at `ω·2` at the changed row.

**Transfers**: below grade three the repaired semantics is the frozen one
(`respectsR_iff_low`), so the grade-one and grade-two endpoints transfer
(`properToFullR_of_le_two`), and bountifulness reduces to the scope-changing obligation
`ProperToFullRLow` (`rowsR_isBountiful_of`).

**Acceptance 4 — the grade-three constraints, re-extracted** (for `q` respecting `rowsR` on
`(univ, 3)`).  Surviving, with the same proofs (rows other than the changed one, or its unchanged
entries): `z₁ ≤ z₂ ≤ w`, every grade-three label `≤ w`, the collapses `q b₁new = w`,
`q a₂old = z₂`, `q a₁old = z₁`, `w ≤ q U_S`, the bottom coupling `z₁ = ⊥ → z₂ = ⊥`, the
moving-orbit bound `z₁ ≤ R₃ v` and its sharp form.  **Dead**: `z₂ = min x₀ w`
(`not_A₂c_eq_minR`: the bottom display has `z₂ = ⊥` under `min x₀ w = 3`).  **Newly induced**:
`z₂ ≤ x₀` (`A₂c_le_H₀old_of_respectsR`, `a₂`'s row), hence `z₂ ≤ min x₀ w`
(`A₂c_le_min_of_respectsR`); and the explicit bottom fibre of the changed row at threshold four,
`min x₀ w = ⊥ → w = ⊥` (`ub₁_eq_bot_of_min_botR`: `ω·2+3 ↦ ω·2+4`).

A tested repair candidate with its acceptance tests compiled; **not** a proof of bountifulness.
Not done: the grade-three face obligations of `ProperToFullRLow`.  The no-go for the frozen
`rows₃` stands unchanged.  Construction-private.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-! ## The repaired row -/

section Row

/-- **The repaired row of `b₁`'s controller**: `ω·2+3` at the old witnesses, `ω·2+4` at the six
separated cells (the copies of `H₀`, `s₀`, `b₁` and the three controllers), `qL` elsewhere. -/
noncomputable def qM (d : Cell D₂) : ExtOrd :=
  if d = H₀old ∨ d = s₀old then ofOrd (ω2 3)
  else if ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X ∨ ret₂ d = family₂.e b₁X then
    ofOrd (ω2 4)
  else qL d

theorem qM_of_old {d : Cell D₂} (h : d = H₀old ∨ d = s₀old) : qM d = ofOrd (ω2 3) := by
  unfold qM; rw [ite_eq_left h]
theorem qM_of_sep {d : Cell D₂} (h1 : ¬ (d = H₀old ∨ d = s₀old))
    (h2 : ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X ∨ ret₂ d = family₂.e b₁X) :
    qM d = ofOrd (ω2 4) := by
  unfold qM; rw [ite_eq_right h1, ite_eq_left h2]
theorem qM_of_other {d : Cell D₂} (h1 : ¬ (d = H₀old ∨ d = s₀old))
    (h2 : ¬ (ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X ∨ ret₂ d = family₂.e b₁X)) :
    qM d = qL d := by
  unfold qM; rw [ite_eq_right h1, ite_eq_right h2]

theorem qM_H₀old : qM H₀old = ofOrd (ω2 3) := qM_of_old (Or.inl rfl)
theorem qM_s₀old : qM s₀old = ofOrd (ω2 3) := qM_of_old (Or.inr rfl)
theorem qM_H₀new : qM H₀new = ofOrd (ω2 4) :=
  qM_of_sep (by rintro (h | h); exacts [H₀old_ne_H₀new h.symm, s₀old_ne_H₀new h.symm])
    (Or.inl ret₂_H₀new)
theorem qM_U_H : qM U_H = ofOrd (ω2 4) :=
  qM_of_sep (by rintro (h | h); exacts [H₀old_ne_U_H h.symm, s₀old_ne_U_H h.symm])
    (Or.inl ret₂_U_H)
theorem qM_s₀new : qM s₀new = ofOrd (ω2 4) :=
  qM_of_sep (by rintro (h | h); exacts [s₀new_ne_H₀old h, s₀new_ne_s₀old h])
    (Or.inr (Or.inl ret₂_s₀new))
theorem qM_U_S : qM U_S = ofOrd (ω2 4) :=
  qM_of_sep (by rintro (h | h); exacts [U_S_ne_H₀old h, U_S_ne_s₀old h])
    (Or.inr (Or.inl ret₂_U_S))
theorem b₁new_ne_old : ¬ (b₁new = H₀old ∨ b₁new = s₀old) := by
  rintro (h | h)
  · exact zero_not_mem_scope_copyB _ (h ▸ zero_mem_scope_H₀old)
  · exact zero_not_mem_scope_copyB _ (h ▸ zero_mem_scope_s₀old)
theorem ub₁_ne_old : ¬ (ub₁ = H₀old ∨ ub₁ = s₀old) := fullCell_ne_old b₁X rfl
theorem qM_b₁new : qM b₁new = ofOrd (ω2 4) := qM_of_sep b₁new_ne_old (Or.inr (Or.inr ret₂_b₁new))
theorem qM_ub₁ : qM ub₁ = ofOrd (ω2 4) := qM_of_sep ub₁_ne_old (Or.inr (Or.inr ret₂_ub₁))

theorem qM_of_ret_a₁ {d : Cell D₂} (h : ret₂ d = family₂.e a₁X) : qM d = qL d := by
  apply qM_of_other
  · rintro (e | e)
    · rw [e, ret₂_H₀old] at h; cases family₂.e.injective h
    · rw [e, ret₂_s₀old] at h; cases family₂.e.injective h
  · rw [h]
    rintro (e | e | e)
    · cases family₂.e.injective e
    · cases family₂.e.injective e
    · exact a₁_ne_b₁ (congrArg Subtype.val (Sum.inr.inj (Sum.inr.inj (Sum.inr.inj
        (family₂.e.injective e)))))
theorem qM_of_ret_a₂ {d : Cell D₂} (h : ret₂ d = family₂.e a₂X) : qM d = qL d := by
  apply qM_of_other
  · rintro (e | e)
    · rw [e, ret₂_H₀old] at h; cases family₂.e.injective h
    · rw [e, ret₂_s₀old] at h; cases family₂.e.injective h
  · rw [h]
    rintro (e | e | e)
    · cases family₂.e.injective e
    · cases family₂.e.injective e
    · exact a₂_ne_b₁ (congrArg Subtype.val (Sum.inr.inj (Sum.inr.inj (Sum.inr.inj
        (family₂.e.injective e)))))
theorem qM_of_proper {d : Cell D₂} (hd : ¬ mute₂ d) {c : Prop3}
    (hc : family₂.e.symm (ret₂ d) = .inl c) : qM d = t₀.F c := by
  rw [← qL_of_proper hd hc]
  apply qM_of_other
  · rintro (e | e)
    · rw [e, ret₂_H₀old, Equiv.symm_apply_apply] at hc; cases hc
    · rw [e, ret₂_s₀old, Equiv.symm_apply_apply] at hc; cases hc
  · rintro (e | e | e)
    · exact ret_ne_of_inl' hc rfl e
    · exact ret_ne_of_inl' hc rfl e
    · exact ret_ne_of_inl' hc rfl e

theorem qM_a₁old : qM a₁old = η₁ := (qM_of_ret_a₁ ret₂_a₁old).trans
  ((qL_castAdd _).trans ((pull_eq_rowX _ not_mute_a₁old ret₂_a₁old).trans rowX_a₂_a₁))
theorem qM_A₁c : qM A₁c = η₁ := (qM_of_ret_a₁ ret₂_A₁c).trans qL_A₁c
theorem qM_a₂old : qM a₂old = γ₀ := (qM_of_ret_a₂ ret₂_a₂old).trans qL_a₂old
theorem qM_A₂c : qM A₂c = γ₀ := (qM_of_ret_a₂ ret₂_A₂c).trans qL_A₂c

theorem ω2_three_lt_four : ofOrd (ω2 3) < ofOrd (ω2 4) :=
  ofOrd_lt_ofOrd.mpr (ω2_lt_ω2 (by decide))
theorem ω2_one_lt_two' : ofOrd (ω2 1) < ofOrd (ω2 2) :=
  ofOrd_lt_ofOrd.mpr (ω2_lt_ω2 (by decide))
theorem ω2_lt_ω2_four (j : ℕ) (h : j < 4) : ofOrd (ω2 j) < ofOrd (ω2 4) :=
  ofOrd_lt_ofOrd.mpr (ω2_lt_ω2 h)
theorem η₁_lt_ω2 (j : ℕ) : η₁ < ofOrd (ω2 j) := by
  rw [η₁_num]; exact ofOrd_lt_ofOrd.mpr (ω1j_lt_ω2 _ _)
theorem γ₀_lt_ω2 (j : ℕ) : γ₀ < ofOrd (ω2 j) := by
  rw [γ₀_num']; exact ofOrd_lt_ofOrd.mpr (ω1j_lt_ω2 _ _)
theorem selfVis_ω2 (K j : ℕ) (h : K ≤ j) : SelfVis K (ofOrd (ω2 j)) := by
  rw [selfVis_ofOrd_iff, fp_ω2]; exact h

/-- The repaired row is self-visible at every grade at most three. -/
theorem qM_selfVis (d : D₂.below (D₂.cell ub₁)) : SelfVis (D₂.grade d.1) (qM d.1) := by
  have hg := grade_le_below_ub₁ d
  by_cases h1 : d.1 = H₀old ∨ d.1 = s₀old
  · rw [qM_of_old h1]; exact selfVis_ω2 _ _ hg
  by_cases h2 : ret₂ d.1 = family₂.e H₀X ∨ ret₂ d.1 = family₂.e s₀X ∨ ret₂ d.1 = family₂.e b₁X
  · rw [qM_of_sep h1 h2]; exact selfVis_ω2 _ _ (by omega)
  · rw [qM_of_other h1 h2]; exact qL_selfVis d

/-- **The repaired semantics' rows**: `rows₃` except at `b₁`'s controller. -/
noncomputable def E_R (Sig : Cell D₂) (d : D₂.below (D₂.cell Sig)) : ExtOrd :=
  if Sig = ub₁ then qM d.1 else E₃ Sig d

theorem E_R_ub₁ (d : D₂.below (D₂.cell ub₁)) : E_R ub₁ d = qM d.1 := by
  unfold E_R; rw [ite_eq_left rfl]
theorem E_R_of_ne {Sig : Cell D₂} (h : Sig ≠ ub₁) (d : D₂.below (D₂.cell Sig)) :
    E_R Sig d = rows₃.E Sig d := by
  unfold E_R; rw [ite_eq_right h]; rfl

/-- **The repaired semantics.** -/
noncomputable def rowsR : Semantics D₂ where
  E := E_R
  orderly Sig d := by
    change E_R Sig d = extVisibilityReplace (E_R Sig d) (D₂.grade d.1) (D₂.grade d.1)
    by_cases h : Sig = ub₁
    · subst h; rw [E_R_ub₁]; exact (qM_selfVis d).symm
    · rw [E_R_of_ne h]; exact rows₃.orderly Sig d

theorem rowsR_E (Sig : Cell D₂) (d : D₂.below (D₂.cell Sig)) : rowsR.E Sig d = E_R Sig d := rfl
theorem rowsR_E_ub₁ (d : D₂.below (D₂.cell ub₁)) : rowsR.E ub₁ d = qM d.1 := E_R_ub₁ d
theorem rowsR_E_of_ne {Sig : Cell D₂} (h : Sig ≠ ub₁) : rowsR.E Sig = rows₃.E Sig :=
  funext (E_R_of_ne h)

/-! ### Acceptance 1: both faces literal, every other row unchanged -/

theorem rowsR_E_of_A {Sig : Cell D₂} (h : AFace Sig) (d : D₂.below (D₂.cell Sig)) :
    rowsR.E Sig d = rows₂.E Sig d := by
  rw [rowsR_E_of_ne (aFace_ne_fullCell h b₁X rfl)]; exact E₃_of_A h d
theorem rowsR_E_of_B {Sig : Cell D₂} (h : BFace Sig) (d : D₂.below (D₂.cell Sig)) :
    rowsR.E Sig d = rows₂.E Sig d := by
  rw [rowsR_E_of_ne (B_face_ne_fullCell h b₁X rfl)]; exact E₃_of_B h d
theorem rowsR_E_of_proper_scope {Sig : Cell D₂} (h : D₂.scope Sig ≠ Finset.univ) :
    rowsR.E Sig = rows₂.E Sig := by
  rw [rowsR_E_of_ne (fun e => h (by rw [e]; exact congrArg Prod.fst cell_ub₁))]
  exact rows₃_E_of_proper_scope h

/-! ### Acceptance 2a: coded -/

theorem rowsR_coded : rowsR.IsCoded := by
  intro Sig d
  by_cases h : Sig = ub₁
  · subst h
    rw [rowsR_E_ub₁, grade_ub₁]
    by_cases h1 : d.1 = H₀old ∨ d.1 = s₀old
    · rw [qM_of_old h1]; exact Or.inr ⟨2, 3, by omega, rfl⟩
    by_cases h2 : ret₂ d.1 = family₂.e H₀X ∨ ret₂ d.1 = family₂.e s₀X ∨
        ret₂ d.1 = family₂.e b₁X
    · rw [qM_of_sep h1 h2]; exact Or.inr ⟨2, 4, by omega, rfl⟩
    · rw [qM_of_other h1 h2]
      have := rows₃_coded ub₁ d
      rwa [rows₃_E, E₃_ub₁, grade_ub₁] at this
  · rw [rowsR_E_of_ne h]; exact rows₃_coded Sig d

end Row

/-! ## Acceptance 2b: consistency, both directions at `b₁`'s controller -/

section Consistency

/-- The cells with `b₁`'s controller below them: the three controllers and the mute cell. -/
theorem ub₁_below_cases {Sig : Cell D₂} (h : GradedLe (D₂.cell ub₁) (D₂.cell Sig)) :
    Sig = A₁c ∨ Sig = A₂c ∨ Sig = ub₁ ∨ mute₂ Sig := by
  rw [cell_ub₁] at h
  have hs : D₂.scope Sig = Finset.univ := Finset.univ_subset_iff.mp h.1
  have hg3 : 3 ≤ D₂.grade Sig := h.2
  have hg4 : D₂.grade Sig ≤ 4 := by
    have := D₂.grade_le_card_scope Sig
    rwa [hs, Finset.card_univ, Fintype.card_fin] at this
  by_cases hg : D₂.grade Sig = 3
  · have : D₂.cell Sig = (Finset.univ, 3) := Prod.ext hs hg
    rcases eq_three_of_cell this with e | e | e
    · exact Or.inl e
    · exact Or.inr (Or.inl e)
    · exact Or.inr (Or.inr (Or.inl e))
  · right; right; right
    change D₂.cell Sig = (Finset.univ, 4)
    exact Prod.ext hs (show D₂.grade Sig = 4 by omega)

/-- A row whose cell does not lie above `b₁`'s controller is consistent as before. -/
theorem consistentR_of_not_above {Sig : Cell D₂} (h : ¬ GradedLe (D₂.cell ub₁) (D₂.cell Sig)) :
    RespectsSemanticsBelow rowsR (D₂.cell Sig) (rowsR.E Sig) := by
  have hne : Sig ≠ ub₁ := fun e => h (e ▸ GradedLe.refl _)
  rw [rowsR_E_of_ne hne]
  exact (rows₃_consistent Sig).congr_sem fun Sig' => rowsR_E_of_ne fun e => h (e ▸ Sig'.2)

theorem rowsR_E_mute {Sig : Cell D₂} (h : mute₂ Sig) (d : D₂.below (D₂.cell Sig)) :
    rowsR.E Sig d = ⊥ := by
  rw [rowsR_E_of_ne (fun e => not_mute_ub₁ (e ▸ h))]; exact rows₃_E_mute h d

theorem consistentR_mute {Sig : Cell D₂} (h : mute₂ Sig) :
    RespectsSemanticsBelow rowsR (D₂.cell Sig) (rowsR.E Sig) where
  orderly := rowsR.orderly Sig
  locality Sig' := by
    refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
    funext d; rw [rowsR_E_mute h, rowsR_E_mute h, min_self]
  availability Sig' Xi₀ _ _ := ⟨Xi₀, rfl, by rw [rowsR_E_mute h, rowsR_E_mute h]⟩

/-- The value of the repaired row against a cap `c` between `ω+4` and `ω·2+4`: the clamp at
`ω·2+4` with constants `c`, `c`. -/
theorem clamp_qM {c : ExtOrd} (hc' : c < ofOrd (ω2 4)) (d : Cell D₂) :
    clampShifter c (ω2 4) c (qM d) = min (qM d) c := by
  by_cases h1 : d = H₀old ∨ d = s₀old
  · rw [qM_of_old h1, clampShifter_of_lt ω2_three_lt_four]
  by_cases h2 : ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X ∨ ret₂ d = family₂.e b₁X
  · rw [qM_of_sep h1 h2, clampShifter_of_ge le_rfl, min_eq_right hc'.le]
  · rw [qM_of_other h1 h2, clampShifter_of_lt ((qL_le_γ₁ d).trans_lt
      (by rw [γ₁_num]; exact ω2_lt_ω2_four 3 (by decide)))]

end Consistency

/-! ## A witness shape: the identity below a limit cutoff, a constant above -/

section IdConst

open Classical in
/-- The identity below `ω·n`, the constant `c` from `ω·n` on. -/
noncomputable def idConstShifter (n : ℕ) (c : ExtOrd) : ExtOrd → ExtOrd :=
  fun a => if a < ofOrd (Ordinal.omega0 * (n : Ordinal)) then a else c

theorem idConst_of_lt {n : ℕ} {c a : ExtOrd} (h : a < ofOrd (Ordinal.omega0 * (n : Ordinal))) :
    idConstShifter n c a = a := by
  classical
  unfold idConstShifter; rw [ite_eq_left h]
theorem idConst_of_ge {n : ℕ} {c a : ExtOrd} (h : ofOrd (Ordinal.omega0 * (n : Ordinal)) ≤ a) :
    idConstShifter n c a = c := by
  classical
  unfold idConstShifter; rw [ite_eq_right (not_lt.mpr h)]

/-- **The identity-then-constant witness**: `c` self-visible at `K` and at least the cutoff. -/
theorem Witness.idConst (K n : ℕ) {c : ExtOrd} (hc : SelfVis K c)
    (hnc : ofOrd (Ordinal.omega0 * (n : Ordinal)) ≤ c) : Witness (gTop K) (idConstShifter n c) where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := idConst_of_lt (bot_lt_ofOrd _)
  mono := by
    intro a b hab
    by_cases hal : a < ofOrd (Ordinal.omega0 * (n : Ordinal))
    · rw [idConst_of_lt hal]
      by_cases hbl : b < ofOrd (Ordinal.omega0 * (n : Ordinal))
      · rw [idConst_of_lt hbl]; exact hab
      · rw [idConst_of_ge (not_lt.mp hbl)]; exact hal.le.trans hnc
    · have hbl : ¬ b < ofOrd (Ordinal.omega0 * (n : Ordinal)) :=
        fun hbl => hal (lt_of_le_of_lt hab hbl)
      rw [idConst_of_ge (not_lt.mp hal), idConst_of_ge (not_lt.mp hbl)]
  clause5 := by
    intro α k hk i hi
    by_cases hkK : k ≤ K
    · by_cases hal : α < ofOrd (Ordinal.omega0 * (n : Ordinal))
      · rw [idConst_of_lt hal, idConst_of_lt (evr_lt_limit hal k i)]
      · rw [idConst_of_ge (not_lt.mp hal), idConst_of_ge (evr_ge_limit (not_lt.mp hal) k i),
          evr_eq_self_of_selfVis (hc.mono hkK)]
    · rw [gTop_of_gt (by omega)] at hk
      have hσ := le_bot_iff.mp hk
      by_cases hal : α < ofOrd (Ordinal.omega0 * (n : Ordinal))
      · rw [idConst_of_lt hal] at hσ
        rw [hσ, extVisibilityReplace_bot, idConst_of_lt (bot_lt_ofOrd _), extVisibilityReplace_bot]
      · rw [idConst_of_ge (not_lt.mp hal)] at hσ
        exact absurd hσ (ne_bot_of_le_ne_bot (ofOrd_ne_bot _) hnc)

theorem ω2_zero' : Ordinal.omega0 * ((2 : ℕ) : Ordinal) = ω2 0 := ω2_zero.symm
theorem ofOrd_ω2_le (j : ℕ) : ofOrd (Ordinal.omega0 * ((2 : ℕ) : Ordinal)) ≤ ofOrd (ω2 j) :=
  ω2_ge j
theorem idConst_ω2 {c : ExtOrd} (j : ℕ) : idConstShifter 2 c (ofOrd (ω2 j)) = c :=
  idConst_of_ge (ω2_ge j)
theorem idConst_v₀ {c : ExtOrd} : idConstShifter 2 c v₀ = v₀ := idConst_of_lt v₀_lt_ω2'
theorem idConst_bot' {c : ExtOrd} : idConstShifter 2 c ⊥ = ⊥ := idConst_of_lt (bot_lt_ofOrd _)
theorem idConst_lt_ω2 {c a : ExtOrd} (h : a < ofOrd (Ordinal.omega0 * ((2 : ℕ) : Ordinal))) :
    idConstShifter 2 c a = a := idConst_of_lt h

end IdConst

/-! ## The values of the repaired row against the caps -/

section MinQM

theorem qM_le_ω2_four (d : Cell D₂) : qM d ≤ ofOrd (ω2 4) := by
  by_cases h1 : d = H₀old ∨ d = s₀old
  · rw [qM_of_old h1]; exact ω2_three_lt_four.le
  by_cases h2 : ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X ∨ ret₂ d = family₂.e b₁X
  · rw [qM_of_sep h1 h2]
  · rw [qM_of_other h1 h2]
    exact (qL_le_γ₁ d).trans (by rw [γ₁_num]; exact ω2_three_lt_four.le)

theorem pull_of_sep {x : family₂.X} {d : Cell D₂} (hd : ¬ mute₂ d)
    (h : ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X ∨ ret₂ d = family₂.e b₁X)
    {v : ExtOrd} (hH : family₂.rowX x H₀X = v) (hs : family₂.rowX x s₀X = v)
    (hb : family₂.rowX x b₁X = v) : pull x d = v := by
  rcases h with h | h | h
  · rw [pull_eq_rowX _ hd h, hH]
  · rw [pull_eq_rowX _ hd h, hs]
  · rw [pull_eq_rowX _ hd h, hb]

/-- `min (qM d) η₁ = pull a₁X d`: the repaired row reads `a₁`'s row below `ω+3`. -/
theorem min_qM_η₁ {d : Cell D₂} (hd : ¬ mute₂ d) : min (qM d) η₁ = pull a₁X d := by
  by_cases h1 : d = H₀old ∨ d = s₀old
  · rw [qM_of_old h1, min_eq_right (η₁_lt_ω2 3).le]
    rcases h1 with rfl | rfl
    · exact (pull_eq_rowX _ hd ret₂_H₀old).trans rowX_a₁_H |>.symm
    · exact (pull_eq_rowX _ hd ret₂_s₀old).trans rowX_a₁_s |>.symm
  by_cases h2 : ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X ∨ ret₂ d = family₂.e b₁X
  · rw [qM_of_sep h1 h2, min_eq_right (η₁_lt_ω2 4).le,
      pull_of_sep hd h2 rowX_a₁_H rowX_a₁_s rowX_a₁_b₁]
  · rw [qM_of_other h1 h2]; exact min_qL_η₁ hd

/-- `min (qM d) γ₀ = pull a₂X d`: the repaired row reads `a₂`'s row below `ω+4`. -/
theorem min_qM_γ₀ {d : Cell D₂} (hd : ¬ mute₂ d) : min (qM d) γ₀ = pull a₂X d := by
  by_cases h1 : d = H₀old ∨ d = s₀old
  · rw [qM_of_old h1, min_eq_right (γ₀_lt_ω2 3).le]
    rcases h1 with rfl | rfl
    · exact (pull_eq_rowX _ hd ret₂_H₀old).trans rowX_a₂_H |>.symm
    · exact (pull_eq_rowX _ hd ret₂_s₀old).trans rowX_a₂_s |>.symm
  by_cases h2 : ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X ∨ ret₂ d = family₂.e b₁X
  · rw [qM_of_sep h1 h2, min_eq_right (γ₀_lt_ω2 4).le,
      pull_of_sep hd h2 rowX_a₂_H rowX_a₂_s rowX_a₂_b₁]
  · rw [qM_of_other h1 h2]; exact min_qL_γ₀ hd

theorem pull_a₁_le (d : Cell D₂) : pull a₁X d ≤ η₁ := by
  by_cases hd : mute₂ d
  · unfold pull; rw [ite_eq_left hd]; exact bot_le
  · rw [← min_qM_η₁ hd]; exact min_le_right _ _
theorem pull_a₂_le (d : Cell D₂) : pull a₂X d ≤ γ₀ := by
  by_cases hd : mute₂ d
  · unfold pull; rw [ite_eq_left hd]; exact bot_le
  · rw [← min_qM_γ₀ hd]; exact min_le_right _ _

end MinQM

/-! ## Acceptance 2b, continued: the two reverse incidences and the changed row itself -/

section ConsistencyR

/-- **`a₁`'s controller's row respects the repaired row** (the reverse incidence): the clamp at
`ω+3` reads the repaired row as `a₁`'s. -/
theorem A₁c_locality_ub₁R (hy : GradedLe (D₂.cell ub₁) (D₂.cell A₁c)) :
    TransformsTo (fun d : D₂.below (D₂.cell ub₁) => D₂.grade d.1) (rowsR.E ub₁)
      (fun d => min (rowsR.E A₁c (CellScheme.below.incl ⟨ub₁, hy⟩ d)) (rowsR.E A₁c ⟨ub₁, hy⟩)) := by
  refine (Witness.clamp 3 (ξ := ω2 4) (by rw [fp_ω2]; omega) (c := η₁) (c' := η₁) η₁_vis η₁_vis
    le_rfl (ofOrd_ne_bot _) (ofOrd_ne_bot _)).transformsTo fun d => ?_
  rw [gTop_of_le (K := 3) (k := D₂.grade d.1) (grade_le_below_ub₁ d), min_eq_left le_top,
    rowsR_E_ub₁, clamp_qM (c := η₁) (η₁_lt_ω2 4) d.1, min_qM_η₁ (not_mute_below_ub₁ d)]
  rw [rowsR_E_of_ne A₁c_ne_ub₁, E₃_A₁c (CellScheme.below.incl ⟨ub₁, hy⟩ d), E₃_A₁c ⟨ub₁, hy⟩]
  change min (pull a₁X d.1) (pull a₁X ub₁) = pull a₁X d.1
  rw [pull_eq_rowX _ not_mute_ub₁ ret₂_ub₁, rowX_a₁_b₁]
  exact min_eq_left (pull_a₁_le _)

theorem A₂c_locality_ub₁R (hy : GradedLe (D₂.cell ub₁) (D₂.cell A₂c)) :
    TransformsTo (fun d : D₂.below (D₂.cell ub₁) => D₂.grade d.1) (rowsR.E ub₁)
      (fun d => min (rowsR.E A₂c (CellScheme.below.incl ⟨ub₁, hy⟩ d)) (rowsR.E A₂c ⟨ub₁, hy⟩)) := by
  refine (Witness.clamp 3 (ξ := ω2 4) (by rw [fp_ω2]; omega) (c := γ₀) (c' := γ₀) γ₀_vis γ₀_vis
    le_rfl (ofOrd_ne_bot _) (ofOrd_ne_bot _)).transformsTo fun d => ?_
  rw [gTop_of_le (K := 3) (k := D₂.grade d.1) (grade_le_below_ub₁ d), min_eq_left le_top,
    rowsR_E_ub₁, clamp_qM (c := γ₀) (γ₀_lt_ω2 4) d.1, min_qM_γ₀ (not_mute_below_ub₁ d)]
  rw [rowsR_E_of_ne A₂c_ne_ub₁, E₃_A₂c (CellScheme.below.incl ⟨ub₁, hy⟩ d), E₃_A₂c ⟨ub₁, hy⟩]
  change min (pull a₂X d.1) (pull a₂X ub₁) = pull a₂X d.1
  rw [pull_eq_rowX _ not_mute_ub₁ ret₂_ub₁, rowX_a₂_b₁]
  exact min_eq_left (pull_a₂_le _)

theorem consistentR_A₁c : RespectsSemanticsBelow rowsR (D₂.cell A₁c) (rowsR.E A₁c) where
  orderly := rowsR.orderly A₁c
  locality Sig' := by
    by_cases h : Sig'.1 = ub₁
    · have e : Sig' = ⟨ub₁, by rw [← h]; exact Sig'.2⟩ := Subtype.ext h
      rw [e]; exact A₁c_locality_ub₁R _
    · have key := consistent_A₁c.locality Sig'
      rw [rowsR_E_of_ne A₁c_ne_ub₁, rowsR_E_of_ne h]
      exact key
  availability := by
    rw [rowsR_E_of_ne A₁c_ne_ub₁]; exact consistent_A₁c.availability

theorem consistentR_A₂c : RespectsSemanticsBelow rowsR (D₂.cell A₂c) (rowsR.E A₂c) where
  orderly := rowsR.orderly A₂c
  locality Sig' := by
    by_cases h : Sig'.1 = ub₁
    · have e : Sig' = ⟨ub₁, by rw [← h]; exact Sig'.2⟩ := Subtype.ext h
      rw [e]; exact A₂c_locality_ub₁R _
    · have key := consistent_A₂c.locality Sig'
      rw [rowsR_E_of_ne A₂c_ne_ub₁, rowsR_E_of_ne h]
      exact key
  availability := by
    rw [rowsR_E_of_ne A₂c_ne_ub₁]; exact consistent_A₂c.availability

end ConsistencyR

/-! ## Acceptance 2b, concluded: the repaired row respects every row below it -/

section RespectR

theorem qM_proper_one {d : Cell D₂} (hd : ¬ mute₂ d) (hp : IsProper d) (hg : D₂.grade d ≤ 1) :
    qM d = v₀ := by
  obtain ⟨c, hc⟩ := hp
  rw [qM_of_proper hd hc, t₀_F_v₀ (by rw [gradeP_le_of_proper hd hc]; exact hg)]
theorem qM_proper_two {d : Cell D₂} (hd : ¬ mute₂ d) (hp : IsProper d) (hg : D₂.grade d = 2) :
    qM d = ⊥ := by
  obtain ⟨c, hc⟩ := hp
  rw [qM_of_proper hd hc, t₀_F_bot (by rw [gradeP_le_of_proper hd hc]; exact hg)]
theorem qM_proper_le {d : Cell D₂} (hd : ¬ mute₂ d) (hp : IsProper d) : qM d ≤ v₀ := by
  obtain ⟨c, hc⟩ := hp
  rw [qM_of_proper hd hc]
  rcases t₀_F_cases c with h | h
  · rw [h]
  · rw [h]; exact bot_le

theorem a₁old_ne_ub₁ : a₁old ≠ ub₁ := fun h => castAdd_ne_fullCell _ b₁X rfl (h.trans ub₁_eq)
theorem H₀old_ne_ub₁ : H₀old ≠ ub₁ := fun h => castAdd_ne_fullCell _ b₁X rfl (h.trans ub₁_eq)
theorem s₀old_ne_ub₁ : s₀old ≠ ub₁ := fun h => castAdd_ne_fullCell _ b₁X rfl (h.trans ub₁_eq)
theorem H₀new_ne_ub₁ : H₀new ≠ ub₁ := fun h =>
  B_face_ne_fullCell (copyB_mem _) b₁X rfl (h.trans ub₁_eq)
theorem s₀new_ne_ub₁ : s₀new ≠ ub₁ := fun h =>
  B_face_ne_fullCell (copyB_mem _) b₁X rfl (h.trans ub₁_eq)
theorem b₁new_ne_ub₁ : b₁new ≠ ub₁ := fun h =>
  B_face_ne_fullCell (copyB_mem _) b₁X rfl (h.trans ub₁_eq)

theorem below_b₁new_mem (d : D₂.below (D₂.cell b₁new)) :
    GradedLe (D₂.cell d.1) (({1, 2, 3} : Finset (Fin 4)), 3) := d.2.trans (copyB_mem _)

/-- Below the copy of `b₁`: the three copies or a proper cell. -/
theorem below_b₁new_cases (d : D₂.below (D₂.cell b₁new)) :
    d.1 = b₁new ∨ d.1 = H₀new ∨ d.1 = s₀new ∨ IsProper d.1 := by
  have hr := ret₂_eq_emb₁_retB zero_not_mem_B ⟨d.1, below_b₁new_mem d⟩
  rcases img_cases (family₁.e.symm (retB d.1)) with ⟨c, hc⟩ | hc | hc | hc
  · right; right; right
    refine ⟨c, ?_⟩
    rw [hr]
    change family₂.e.symm (family₂.e (embX₁ (family₁.e.symm (retB d.1)))) = _
    rw [Equiv.symm_apply_apply, hc]; rfl
  · right; left
    have h1 : retB d.1 = family₁.e H₀X₁ := by rw [← hc, Equiv.apply_symm_apply]
    have := retB_inj zero_not_mem_B ⟨d.1, below_b₁new_mem d⟩ ⟨H₀new, copyB_mem _⟩
      (h1.trans (retB_copyB _).symm)
    exact congrArg Subtype.val this
  · right; right; left
    have h1 : retB d.1 = family₁.e s₀X₁ := by rw [← hc, Equiv.apply_symm_apply]
    have := retB_inj zero_not_mem_B ⟨d.1, below_b₁new_mem d⟩ ⟨s₀new, copyB_mem _⟩
      (h1.trans (retB_copyB _).symm)
    exact congrArg Subtype.val this
  · left
    have h1 : retB d.1 = family₁.e b₁X₁ := by rw [← hc, Equiv.apply_symm_apply]
    have := retB_inj zero_not_mem_B ⟨d.1, below_b₁new_mem d⟩ ⟨b₁new, copyB_mem _⟩
      (h1.trans (retB_copyB _).symm)
    exact congrArg Subtype.val this

theorem scope_b₁new : D₂.scope b₁new = {1, 2, 3} := by
  apply fold_univ_of_B _ (D₂.scope_mem_plan _) (zero_not_mem_scope_copyB _)
  have h := cell_copyB (family₁.e b₁X₁)
  rw [Family.cell_e] at h
  exact (congrArg Prod.fst h).symm
theorem three_mem_scope_b₁new : (3 : Fin 4) ∈ D₂.scope b₁new := by rw [scope_b₁new]; decide
theorem three_mem_scope_A₁c : (3 : Fin 4) ∈ D₂.scope A₁c := by
  change (3 : Fin 4) ∈ (D₂.cell A₁c).1; rw [cell_A₁c]; exact Finset.mem_univ _
theorem three_mem_scope_A₂c : (3 : Fin 4) ∈ D₂.scope A₂c := by
  change (3 : Fin 4) ∈ (D₂.cell A₂c).1; rw [cell_A₂c]; exact Finset.mem_univ _
theorem three_mem_scope_ub₁ : (3 : Fin 4) ∈ D₂.scope ub₁ := by
  change (3 : Fin 4) ∈ (D₂.cell ub₁).1; rw [cell_ub₁]; exact Finset.mem_univ _

theorem rowsR_E_b₁new (d : D₂.below (D₂.cell b₁new)) :
    rowsR.E b₁new d = family₂.rowX b₁X (family₂.e.symm (ret₂ d.1)) := by
  have hB : BFace b₁new := copyB_mem _
  rw [rowsR_E_of_B hB d, rows₂_E_eq_pull not_mute_b₁new, ret₂_b₁new,
    Equiv.symm_apply_apply, pull_of_not_mute _ (hmute_below₂ _ d.1 not_mute_b₁new d.2)]

theorem v₀_le_ω2 (j : ℕ) : v₀ ≤ ofOrd (ω2 j) := (v₀_lt_ω2 j).le

theorem witness_idConst₃ : Witness (gTop 1) (idConstShifter 2 (ofOrd (ω2 3))) :=
  Witness.idConst 1 2 (selfVis_ω2 1 3 (by decide)) (ω2_ge 3)
theorem witness_idConst₃' : Witness (gTop 2) (idConstShifter 2 (ofOrd (ω2 3))) :=
  Witness.idConst 2 2 (selfVis_ω2 2 3 (by decide)) (ω2_ge 3)
theorem witness_idConst₄ (K : ℕ) (hK : K ≤ 3) :
    Witness (gTop K) (idConstShifter 2 (ofOrd (ω2 4))) :=
  Witness.idConst K 2 (selfVis_ω2 K 4 (by omega)) (ω2_ge 4)
theorem idConst₃_ne_bot (j : ℕ) : idConstShifter 2 (ofOrd (ω2 3)) (ofOrd (ω2 j)) ≠ ⊥ := by
  rw [idConst_ω2]; exact ofOrd_ne_bot _

/-- **The repaired row respects every row below `b₁`'s controller** (the forward incidences). -/
theorem qM_respects : RespectsSemanticsBelow rowsR (Finset.univ, 3) (fun d => qM d.1) where
  orderly d := (qM_selfVis ⟨d.1, by rw [cell_ub₁]; exact d.2⟩).symm
  locality := by
    intro Sig
    obtain ⟨x, hx⟩ := Sig
    have hnm : ¬ mute₂ x := not_mute₂_of_low le_rfl ⟨x, hx⟩
    by_cases hg3 : D₂.grade x = 3
    · rcases three_cases hnm hg3 with rfl | rfl | rfl | rfl | rfl | rfl
      · -- the old cap `a₁`: the target is the source
        refine transformsTo_congr rfl rfl ?_ (TransformsTo.refl _)
        funext d
        change rowsR.E a₁old d = min (qM d.1) (qM a₁old)
        rw [rowsR_E_of_ne a₁old_ne_ub₁, rows₃_a₁old_eq, qM_a₁old,
          min_qM_η₁ (hmute_below₂ _ d.1 not_mute_a₁old d.2)]
      · -- the old cap `a₂`
        refine transformsTo_congr rfl rfl ?_ (TransformsTo.refl _)
        funext d
        change rowsR.E a₂old d = min (qM d.1) (qM a₂old)
        have hA : AFace a₂old := aFace_castAdd _
        rw [rowsR_E_of_A hA d, rows₂_a₂old_eq, qM_a₂old,
          min_qM_γ₀ (hmute_below₂ _ d.1 not_mute_a₂old d.2)]
      · -- the copy of `b₁`: raised to `ω·2+4`
        refine (witness_idConst₄ 3 le_rfl).transformsTo fun d => ?_
        rw [gTop_of_le (K := 3) (k := D₂.grade d.1) (d.2.2.trans grade_b₁new.le),
          min_eq_left le_top]
        change min (qM d.1) (qM b₁new) = _
        rw [qM_b₁new, rowsR_E_b₁new]
        rcases below_b₁new_cases d with hd | hd | hd | hd
        · rw [hd, ret₂_b₁new, Equiv.symm_apply_apply, rowX_b₁_b₁, γ₁_num, idConst_ω2, qM_b₁new,
            min_self]
        · rw [hd, ret₂_H₀new, Equiv.symm_apply_apply, rowX_b₁_H, γ₁_num, idConst_ω2, qM_H₀new,
            min_self]
        · rw [hd, ret₂_s₀new, Equiv.symm_apply_apply, rowX_b₁_s, γ₁_num, idConst_ω2, qM_s₀new,
            min_self]
        · have hnd : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_b₁new d.2
          obtain ⟨c, hc⟩ := hd
          rw [hc, rowX_b₁_inl, qM_of_proper hnd hc]
          rcases t₀_F_cases c with h | h
          · rw [h, idConst_v₀, min_eq_left (v₀_le_ω2 4)]
          · rw [h, idConst_bot', min_eq_left bot_le]
      · -- `a₁`'s controller: the target is the source
        refine transformsTo_congr rfl rfl ?_ (TransformsTo.refl _)
        funext d
        change rowsR.E A₁c d = min (qM d.1) (qM A₁c)
        rw [rowsR_E_of_ne A₁c_ne_ub₁, E₃_A₁c d, qM_A₁c,
          min_qM_η₁ (hmute_below₂ _ d.1 not_mute_A₁c d.2)]
      · -- `a₂`'s controller
        refine transformsTo_congr rfl rfl ?_ (TransformsTo.refl _)
        funext d
        change rowsR.E A₂c d = min (qM d.1) (qM A₂c)
        rw [rowsR_E_of_ne A₂c_ne_ub₁, E₃_A₂c d, qM_A₂c,
          min_qM_γ₀ (hmute_below₂ _ d.1 not_mute_A₂c d.2)]
      · -- `b₁`'s controller: its own row
        refine transformsTo_congr rfl rfl ?_ (TransformsTo.refl _)
        funext d
        change rowsR.E ub₁ d = min (qM d.1) (qM ub₁)
        rw [rowsR_E_ub₁, qM_ub₁, min_eq_left (qM_le_ω2_four _)]
    · have hg2 : D₂.grade x ≤ 2 := by have := hx.2; change D₂.grade x ≤ 3 at this; omega
      rcases two_cases hnm hg2 with rfl | rfl | rfl | rfl | rfl | rfl | ⟨hP, hg⟩ | ⟨hP, hg⟩
      · -- the old occurrence: `ω·2+1 ↦ ω·2+3`
        refine witness_idConst₃.transformsTo fun d => ?_
        rw [gTop_of_le (K := 1) (k := D₂.grade d.1) (d.2.2.trans grade_H₀old.le),
          min_eq_left le_top]
        change min (qM d.1) (qM H₀old) = _
        rw [qM_H₀old, rowsR_E_of_ne H₀old_ne_ub₁]
        rcases below_H₀old_cases d with hd | hd
        · rw [rows₃_E_H₀old_self d hd, idConst_ω2, hd, qM_H₀old, min_self]
        · have hnd : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_H₀old d.2
          rw [rows₃_E_one_proper grade_H₀old d hd, idConst_v₀,
            qM_proper_one hnd hd (d.2.2.trans grade_H₀old.le), min_eq_left (v₀_le_ω2 3)]
      · -- the copy of `H₀`: `ω·2+1 ↦ ω·2+4`
        refine (witness_idConst₄ 1 (by decide)).transformsTo fun d => ?_
        rw [gTop_of_le (K := 1) (k := D₂.grade d.1) (d.2.2.trans grade_H₀new.le),
          min_eq_left le_top]
        change min (qM d.1) (qM H₀new) = _
        rw [qM_H₀new, rowsR_E_of_ne H₀new_ne_ub₁]
        rcases below_H₀new_cases' d with hd | hd
        · rw [rows₃_E_H₀new_self d hd, idConst_ω2, hd, qM_H₀new, min_self]
        · have hnd : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_H₀new d.2
          rw [rows₃_E_one_proper grade_H₀new d hd, idConst_v₀,
            qM_proper_one hnd hd (d.2.2.trans grade_H₀new.le), min_eq_left (v₀_le_ω2 4)]
      · -- the grade-one controller: `ω·2+1 ↦ ω·2+3`, `ω·2+2 ↦ ω·2+4`
        refine (witness_idConst₃.raise 1 (fun _ hk => gTop_bot hk) (ξ := ω2 2)
          (by rw [fp_ω2]; omega) (selfVis_ω2 1 4 (by decide))).transformsTo fun d => ?_
        rw [gTop_of_le (K := 1) (k := D₂.grade d.1) (below_U_H_mem d).2, min_eq_left le_top]
        change min (qM d.1) (qM U_H) = _
        rw [qM_U_H, rowsR_E_of_ne ub₁_ne_U_H.symm]
        rcases one_cases (not_mute_below_U_H d) (below_U_H_mem d).2 with hd | hd | hd | hd
        · rw [rows₃_E_U_H_H₀old d hd, raiseShifter_of_lt ω2_one_lt_two', idConst_ω2, hd, qM_H₀old,
            min_eq_left ω2_three_lt_four.le]
        · rw [rows₃_E_U_H_new d (Or.inl hd), raiseShifter_of_ge le_rfl (idConst₃_ne_bot 2),
            idConst_ω2, max_eq_right ω2_three_lt_four.le, hd, qM_H₀new, min_self]
        · rw [rows₃_E_U_H_new d (Or.inr hd), raiseShifter_of_ge le_rfl (idConst₃_ne_bot 2),
            idConst_ω2, max_eq_right ω2_three_lt_four.le, hd, qM_U_H, min_self]
        · rw [rows₃_E_one_proper grade_U_H d hd, raiseShifter_of_lt (v₀_lt_ω2 2), idConst_v₀,
            qM_proper_one (not_mute_below_U_H d) hd (below_U_H_mem d).2, min_eq_left (v₀_le_ω2 4)]
      · -- the old level-two witness: `ω·2+2 ↦ ω·2+3`
        refine witness_idConst₃'.transformsTo fun d => ?_
        rw [gTop_of_le (K := 2) (k := D₂.grade d.1) (d.2.2.trans grade_s₀old.le),
          min_eq_left le_top]
        change min (qM d.1) (qM s₀old) = _
        rw [qM_s₀old, rowsR_E_of_ne s₀old_ne_ub₁, rows₃_E_s₀old d]
        have hnd : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_s₀old d.2
        rcases below_s₀old_cases d with hd | hd | hd
        · rw [hd, ret₂_H₀old, Equiv.symm_apply_apply, rowX_s₀_H, s₀c_γ_num, idConst_ω2, qM_H₀old,
            min_self]
        · rw [hd, ret₂_s₀old, Equiv.symm_apply_apply, rowX_s₀_s, s₀c_γ_num, idConst_ω2, qM_s₀old,
            min_self]
        · rw [rowX_s₀_of_proper hnd hd]
          by_cases hg1 : D₂.grade d.1 ≤ 1
          · rw [ite_eq_left hg1, idConst_v₀, qM_proper_one hnd hd hg1, min_eq_left (v₀_le_ω2 3)]
          · have h2 : D₂.grade d.1 ≤ 2 := d.2.2.trans grade_s₀old.le
            rw [ite_eq_right hg1, idConst_bot', qM_proper_two hnd hd (by omega), min_eq_left bot_le]
      · -- the copy of the level-two witness: `ω·2+2 ↦ ω·2+4`
        refine (witness_idConst₄ 2 (by decide)).transformsTo fun d => ?_
        rw [gTop_of_le (K := 2) (k := D₂.grade d.1) (d.2.2.trans grade_s₀new.le),
          min_eq_left le_top]
        change min (qM d.1) (qM s₀new) = _
        rw [qM_s₀new, rowsR_E_of_ne s₀new_ne_ub₁, rows₃_E_s₀new d]
        have hnd : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_s₀new d.2
        rcases below_s₀new_cases₂ d with hd | hd | hd
        · rw [hd, ret₂_H₀new, Equiv.symm_apply_apply, rowX_s₀_H, s₀c_γ_num, idConst_ω2, qM_H₀new,
            min_self]
        · rw [hd, ret₂_s₀new, Equiv.symm_apply_apply, rowX_s₀_s, s₀c_γ_num, idConst_ω2, qM_s₀new,
            min_self]
        · rw [rowX_s₀_of_proper hnd hd]
          by_cases hg1 : D₂.grade d.1 ≤ 1
          · rw [ite_eq_left hg1, idConst_v₀, qM_proper_one hnd hd hg1, min_eq_left (v₀_le_ω2 4)]
          · have h2 : D₂.grade d.1 ≤ 2 := d.2.2.trans grade_s₀new.le
            rw [ite_eq_right hg1, idConst_bot', qM_proper_two hnd hd (by omega), min_eq_left bot_le]
      · -- the grade-two controller: `ω·2+2 ↦ ω·2+3`, `ω·2+3 ↦ ω·2+4`
        refine (witness_idConst₃'.raise 2 (fun _ hk => gTop_bot hk) (ξ := ω2 3)
          (by rw [fp_ω2]; omega) (selfVis_ω2 2 4 (by decide))).transformsTo fun d => ?_
        rw [gTop_of_le (K := 2) (k := D₂.grade d.1) (below_U_S_mem d).2, min_eq_left le_top]
        change min (qM d.1) (qM U_S) = _
        rw [qM_U_S, rowsR_E_of_ne ub₁_ne_U_S.symm, rows₃_E, E₃_U_S]
        have hnd := not_mute_below_U_S d
        rcases two_cases hnd (below_U_S_mem d).2 with hd | hd | hd | hd | hd | hd | ⟨hd, hg⟩ |
          ⟨hd, hg⟩
        · rw [hd, vS_H₀old, s₀c_γ_num, raiseShifter_of_lt ω2_two_lt_three, idConst_ω2, qM_H₀old,
            min_eq_left ω2_three_lt_four.le]
        · rw [hd, vS_H₀new, γ₁_num, raiseShifter_of_ge le_rfl (idConst₃_ne_bot 3), idConst_ω2,
            max_eq_right ω2_three_lt_four.le, qM_H₀new, min_self]
        · rw [hd, vS_U_H, γ₁_num, raiseShifter_of_ge le_rfl (idConst₃_ne_bot 3), idConst_ω2,
            max_eq_right ω2_three_lt_four.le, qM_U_H, min_self]
        · rw [hd, vS_s₀old, s₀c_γ_num, raiseShifter_of_lt ω2_two_lt_three, idConst_ω2, qM_s₀old,
            min_eq_left ω2_three_lt_four.le]
        · rw [hd, vS_s₀new, γ₁_num, raiseShifter_of_ge le_rfl (idConst₃_ne_bot 3), idConst_ω2,
            max_eq_right ω2_three_lt_four.le, qM_s₀new, min_self]
        · rw [hd, vS_of_new ⟨Or.inr ret₂_U_S, fullCell_ne_old s₀X rfl⟩, γ₁_num,
            raiseShifter_of_ge le_rfl (idConst₃_ne_bot 3), idConst_ω2,
            max_eq_right ω2_three_lt_four.le, qM_U_S, min_self]
        · rw [vS_of_proper' hnd hd, ite_eq_left hg.le, raiseShifter_of_lt (v₀_lt_ω2 3), idConst_v₀,
            qM_proper_one hnd hd hg.le, min_eq_left (v₀_le_ω2 4)]
        · rw [vS_of_proper' hnd hd, ite_eq_right (by omega), raiseShifter_of_lt (bot_lt_ofOrd _),
            idConst_bot', qM_proper_two hnd hd hg, min_eq_left bot_le]
      · -- a proper grade-one cell: the constant row
        refine transformsTo_congr rfl rfl ?_ (TransformsTo.refl _)
        funext d
        have hnd : ¬ mute₂ d.1 := hmute_below₂ x d.1 hnm d.2
        have hdP : IsProper d.1 := isProper_of_below hnm hnd d.2 (d.2.2.trans hg.le) hP
        change rowsR.E x d = min (qM d.1) (qM x)
        rw [rowsR_E_of_ne (fun e => not_isProper_of_ret rfl ret₂_ub₁ (e ▸ hP)),
          rows₃_E_one_proper hg d hdP, qM_proper_one hnd hdP (d.2.2.trans hg.le),
          qM_proper_one hnm hP hg.le, min_self]
      · -- a proper grade-two cell: the bottom row
        refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
        funext d
        change ⊥ = min (qM d.1) (qM x)
        rw [qM_proper_two hnm hP hg, min_eq_right bot_le]
  availability := by
    intro Sig Xi₀ hs hg
    have hnmX : ¬ mute₂ Xi₀.1 := not_mute₂_of_low le_rfl Xi₀
    have hnmS : ¬ mute₂ Sig.1 := not_mute₂_of_low le_rfl Sig
    by_cases hg3 : D₂.grade Xi₀.1 = 3
    · rcases three_cases hnmX hg3 with h | h | h | h | h | h
      · -- the old cap `a₁`: dominate by the old cap `a₂`, same graded index
        refine ⟨⟨a₂old, mema₂old₃⟩, by rw [h, cell_a₂old, cell_a₁old], ?_⟩
        change qM Sig.1 ≤ qM a₂old
        rw [qM_a₂old]
        rw [h] at hs hg
        rcases three_cases hnmS (hg.trans grade_a₁old) with h' | h' | h' | h' | h' | h'
        · rw [h', qM_a₁old]; exact η₁_le_γ₀
        · rw [h', qM_a₂old]
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_b₁new)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_A₁c)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_A₂c)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_ub₁)
      · refine ⟨Xi₀, rfl, ?_⟩
        rw [h, qM_a₂old]
        rw [h] at hs hg
        rcases three_cases hnmS (hg.trans grade_a₂old) with h' | h' | h' | h' | h' | h'
        · rw [h', qM_a₁old]; exact η₁_le_γ₀
        · rw [h', qM_a₂old]
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_b₁new)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_A₁c)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_A₂c)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_ub₁)
      · refine ⟨Xi₀, rfl, ?_⟩; rw [h, qM_b₁new]
        exact qM_le_ω2_four _
      · refine ⟨⟨ub₁, memub₁₃⟩, by rw [h, cell_ub₁, cell_A₁c], ?_⟩
        change qM Sig.1 ≤ qM ub₁; rw [qM_ub₁]; exact qM_le_ω2_four _
      · refine ⟨⟨ub₁, memub₁₃⟩, by rw [h, cell_ub₁, cell_A₂c], ?_⟩
        change qM Sig.1 ≤ qM ub₁; rw [qM_ub₁]; exact qM_le_ω2_four _
      · refine ⟨Xi₀, rfl, ?_⟩; rw [h, qM_ub₁]
        exact qM_le_ω2_four _
    · have hg2 : D₂.grade Xi₀.1 ≤ 2 := by
        have := Xi₀.2.2; change D₂.grade Xi₀.1 ≤ 3 at this; omega
      refine ⟨Xi₀, rfl, ?_⟩
      rcases two_cases hnmX hg2 with h | h | h | h | h | h | ⟨h, hgX⟩ | ⟨h, hgX⟩
      · -- the old occurrence: only itself and proper cells lie below
        rw [h, qM_H₀old]
        rw [h] at hs hg
        rw [grade_H₀old] at hg
        rcases two_cases hnmS (by omega) with h' | h' | h' | h' | h' | h' | ⟨h', -⟩ | ⟨-, h'⟩
        · rw [h', qM_H₀old]
        · exact absurd (hs (h' ▸ three_mem_scope_H₀new)) three_not_mem_scope_H₀old'
        · exact absurd (hs (h' ▸ three_mem_scope_U_H)) three_not_mem_scope_H₀old'
        · rw [h', grade_s₀old] at hg; omega
        · rw [h', grade_s₀new] at hg; omega
        · rw [h', grade_U_S] at hg; omega
        · exact (qM_proper_le hnmS h').trans (v₀_le_ω2 3)
        · omega
      · rw [h, qM_H₀new]; exact qM_le_ω2_four _
      · rw [h, qM_U_H]; exact qM_le_ω2_four _
      · rw [h, qM_s₀old]
        rw [h] at hs hg
        rw [grade_s₀old] at hg
        rcases two_cases hnmS (by omega) with h' | h' | h' | h' | h' | h' | ⟨-, h'⟩ | ⟨h', -⟩
        · rw [h', grade_H₀old] at hg; omega
        · rw [h', grade_H₀new] at hg; omega
        · rw [h', grade_U_H] at hg; omega
        · rw [h', qM_s₀old]
        · exact absurd (hs (h' ▸ three_mem_scope_s₀new)) three_not_mem_scope_s₀old
        · exact absurd (hs (h' ▸ three_mem_scope_U_S)) three_not_mem_scope_s₀old
        · omega
        · exact (qM_proper_le hnmS h').trans (v₀_le_ω2 3)
      · rw [h, qM_s₀new]; exact qM_le_ω2_four _
      · rw [h, qM_U_S]; exact qM_le_ω2_four _
      · -- a proper grade-one cell dominates only proper cells
        rw [qM_proper_one hnmX h hgX.le]
        have hS : IsProper Sig.1 :=
          isProper_of_below hnmX hnmS ⟨hs, by change D₂.grade Sig.1 ≤ D₂.grade Xi₀.1; rw [hg]⟩
            (by rw [hg, hgX]) h
        exact qM_proper_le hnmS hS
      · -- a proper grade-two cell dominates only proper grade-two cells
        rw [qM_proper_two hnmX h hgX]
        rw [hgX] at hg
        rcases two_cases hnmS (by omega) with h' | h' | h' | h' | h' | h' | ⟨-, h'⟩ | ⟨h', -⟩
        · rw [h', grade_H₀old] at hg; omega
        · rw [h', grade_H₀new] at hg; omega
        · rw [h', grade_U_H] at hg; omega
        · exfalso; rw [h', scope_s₀old] at hs; exact not_isProper_of_A_sub hnmX hs h
        · exfalso; rw [h', scope_s₀new] at hs; exact not_isProper_of_B_sub hnmX hs h
        · exfalso
          have : ({0, 1, 2} : Finset (Fin 4)) ⊆ D₂.scope Xi₀.1 := fun i _ => hs (by
            rw [h']; change i ∈ (D₂.cell U_S).1; rw [cell_U_S]; exact Finset.mem_univ _)
          exact not_isProper_of_A_sub hnmX this h
        · omega
        · rw [qM_proper_two hnmS h' hg]

/-- **Consistency at `b₁`'s controller.** -/
theorem consistentR_ub₁ : RespectsSemanticsBelow rowsR (D₂.cell ub₁) (rowsR.E ub₁) := by
  rw [show rowsR.E ub₁ = fun d => qM d.1 from funext rowsR_E_ub₁]
  exact respects_of_cell_eq cell_ub₁.symm qM_respects

/-- **The repaired semantics is consistent.** -/
theorem rowsR_consistent : rowsR.IsConsistent := by
  intro Sig
  by_cases h : GradedLe (D₂.cell ub₁) (D₂.cell Sig)
  · rcases ub₁_below_cases h with rfl | rfl | rfl | hm
    · exact consistentR_A₁c
    · exact consistentR_A₂c
    · exact consistentR_ub₁
    · exact consistentR_mute hm
  · exact consistentR_of_not_above h

end RespectR

/-! ## Acceptance 3: the two displays -/

section Displays

theorem eq_ret_of_symm {d : Cell D₂} {x : family₂.X} (h : family₂.e.symm (ret₂ d) = x) :
    ret₂ d = family₂.e x := by rw [← h, Equiv.apply_symm_apply]

theorem qL_le_γ₀_of_other {d : Cell D₂} (hd : ¬ mute₂ d)
    (h2 : ¬ (ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X ∨ ret₂ d = family₂.e b₁X)) :
    qL d ≤ γ₀ := by
  rcases hw : family₂.e.symm (ret₂ d) with c | H | s | a
  · rw [qL_of_proper hd hw]; exact (t₀_F_le_η₁ c).trans η₁_le_γ₀
  · exact absurd (Or.inl (eq_ret_of_symm (hw.trans (eq_H₀X H)))) h2
  · exact absurd (Or.inr (Or.inl (eq_ret_of_symm (hw.trans (eq_s₀X s))))) h2
  · have hne : ¬ (d = H₀old ∨ d = s₀old) := by
      rintro (e | e)
      · exact h2 (Or.inl (by rw [e]; exact ret₂_H₀old))
      · exact h2 (Or.inr (Or.inl (by rw [e]; exact ret₂_s₀old)))
    rw [qL_of_ne hne, labelQ_eq_pull, pull_of_not_mute _ hd, hw]
    rcases a_cases a with ha | ha | ha
    · rw [ha, rowX_b₁_a₁]; exact η₁_le_γ₀
    · rw [ha, rowX_b₁_a₂]
    · exact absurd (Or.inr (Or.inr (eq_ret_of_symm (hw.trans ha)))) h2

/-- **The prescribed labelling's locality at the repaired row**: the clamp at `ω·2+4` with
constants `ω+4`, `ω·2+3` lowers the old witnesses' new source to `ω+4` and the separated cells'
to `ω·2+3`. -/
theorem qL_locality_ub₁R (hx : GradedLe (D₂.cell ub₁) (Finset.univ, 3)) :
    TransformsTo (fun d : D₂.below (D₂.cell ub₁) => D₂.grade d.1) (rowsR.E ub₁)
      (fun d => min (qL (CellScheme.below.incl ⟨ub₁, hx⟩ d).1) (qL ub₁)) := by
  refine (Witness.clamp 3 (ξ := ω2 4) (by rw [fp_ω2]; omega) (c := γ₀) (c' := γ₁) γ₀_vis γ₁_vis
    γ₀_le_γ₁ (ofOrd_ne_bot _) (ofOrd_ne_bot _)).transformsTo fun d => ?_
  rw [gTop_of_le (K := 3) (k := D₂.grade d.1) (grade_le_below_ub₁ d), min_eq_left le_top,
    rowsR_E_ub₁]
  change min (qL d.1) (qL ub₁) = _
  rw [qL_ub₁, min_eq_left (qL_le_γ₁ _)]
  have hnd := not_mute_below_ub₁ d
  by_cases h1 : d.1 = H₀old ∨ d.1 = s₀old
  · rw [qM_of_old h1, clampShifter_of_lt ω2_three_lt_four, min_eq_right (γ₀_lt_ω2 3).le,
      qL_of_eq h1]
  by_cases h2 : ret₂ d.1 = family₂.e H₀X ∨ ret₂ d.1 = family₂.e s₀X ∨ ret₂ d.1 = family₂.e b₁X
  · rw [qM_of_sep h1 h2, clampShifter_of_ge le_rfl]
    rcases h2 with h | h | h
    · exact qL_of_ret_H₀ hnd h (fun e => h1 (Or.inl e))
    · exact qL_of_ret_s₀ hnd h (fun e => h1 (Or.inr e))
    · rw [qL_of_ne h1, labelQ_eq_pull, pull_eq_rowX _ hnd h, rowX_b₁_b₁]
  · rw [qM_of_other h1 h2,
      clampShifter_of_lt ((qL_le_γ₁ _).trans_lt (by rw [γ₁_num]; exact ω2_three_lt_four)),
      min_eq_left (qL_le_γ₀_of_other hnd h2)]

/-- **Display one: the prescribed labelling respects the repaired semantics.** -/
theorem qL_respectsR : RespectsSemanticsBelow rowsR (Finset.univ, 3) (fun d => qL d.1) where
  orderly := qL_respects.orderly
  locality Sig := by
    by_cases h : Sig.1 = ub₁
    · have e : Sig = ⟨ub₁, by rw [← h]; exact Sig.2⟩ := Subtype.ext h
      rw [e]; exact qL_locality_ub₁R _
    · rw [rowsR_E_of_ne h]; exact qL_respects.locality Sig
  availability := qL_respects.availability

/-! ### Display two: the bottom face extends -/

/-- **The extension of the bottom face**: `3` where the repaired row is in the block at `ω·2`
(the old witnesses and the six separated cells), `⊥` elsewhere. -/
noncomputable def bottomFull (d : D₂.below (Finset.univ, 3)) : ExtOrd :=
  stepShifter 2 ⊥ (ofOrd 3) (qM d.1)

theorem three_vis (K : ℕ) (hK : K ≤ 3) : SelfVis K (ofOrd 3) := by
  rw [selfVis_ofOrd_iff, show (3 : Ordinal) = ((3 : ℕ) : Ordinal) from rfl,
    Value.finitePart_natCast]
  exact hK

theorem stepShifter_le_three (a : ExtOrd) : stepShifter 2 ⊥ (ofOrd 3) a ≤ ofOrd 3 := by
  by_cases ha : a = ⊥
  · rw [ha, stepShifter_bot]; exact bot_le
  by_cases hal : a < ofOrd (Ordinal.omega0 * ((2 : ℕ) : Ordinal))
  · rw [stepShifter_of_lt ha hal]; exact bot_le
  · rw [stepShifter_of_ge (not_lt.mp hal)]
theorem stepShifter_cases (a : ExtOrd) :
    stepShifter 2 ⊥ (ofOrd 3) a = ⊥ ∨ stepShifter 2 ⊥ (ofOrd 3) a = ofOrd 3 := by
  by_cases ha : a = ⊥
  · left; rw [ha, stepShifter_bot]
  by_cases hal : a < ofOrd (Ordinal.omega0 * ((2 : ℕ) : Ordinal))
  · left; rw [stepShifter_of_lt ha hal]
  · right; rw [stepShifter_of_ge (not_lt.mp hal)]
theorem stepShifter_of_le_γ₀ {a : ExtOrd} (h : a ≤ γ₀) : stepShifter 2 ⊥ (ofOrd 3) a = ⊥ := by
  by_cases ha : a = ⊥
  · rw [ha, stepShifter_bot]
  · exact stepShifter_of_lt ha (h.trans_lt (by rw [ω2_zero']; exact γ₀_lt_ω2 0))

theorem bottomFull_le_three (d : D₂.below (Finset.univ, 3)) : bottomFull d ≤ ofOrd 3 :=
  stepShifter_le_three _
theorem bottomFull_of_low {d : D₂.below (Finset.univ, 3)} (h : qM d.1 ≤ γ₀) :
    bottomFull d = ⊥ := stepShifter_of_le_γ₀ h
theorem bottomFull_of_high {d : D₂.below (Finset.univ, 3)}
    (h : ofOrd (Ordinal.omega0 * ((2 : ℕ) : Ordinal)) ≤ qM d.1) : bottomFull d = ofOrd 3 :=
  stepShifter_of_ge h

theorem h₂₃ : GradedLe ((Finset.univ : Finset (Fin 4)), 2) (Finset.univ, 3) :=
  ⟨Finset.Subset.refl _, by decide⟩

theorem bottomFull_legal : Legal₂ ⊥ (ofOrd 3) (ofOrd 3) (ofOrd 3) :=
  ⟨selfVis_bot 1, bot_le, le_rfl, fun h => absurd h (ofOrd_ne_bot _), three_vis 1 (by decide),
    three_vis 1 (by decide), three_vis 2 (by decide), le_rfl,
    by rw [min_self]; exact three_vis 2 (by decide)⟩

theorem bottomFull_shape :
    Shape₂ (fun d => bottomFull (CellScheme.below.mono h₂₃ d)) ⊥ (ofOrd 3) (ofOrd 3) (ofOrd 3) where
  at_H₀old := bottomFull_of_high (d := CellScheme.below.mono h₂₃ ⟨H₀old, memH₀old₂⟩)
    (by change _ ≤ qM H₀old; rw [qM_H₀old]; exact ω2_ge 3)
  at_H₀new := bottomFull_of_high (d := CellScheme.below.mono h₂₃ ⟨H₀new, memH₀new₂⟩)
    (by change _ ≤ qM H₀new; rw [qM_H₀new]; exact ω2_ge 4)
  at_U_H := bottomFull_of_high (d := CellScheme.below.mono h₂₃ ⟨U_H, memU_H₂⟩)
    (by change _ ≤ qM U_H; rw [qM_U_H]; exact ω2_ge 4)
  at_s₀old := by
    rw [min_self]
    exact bottomFull_of_high (d := CellScheme.below.mono h₂₃ ⟨s₀old, mems₀old₂⟩)
      (by change _ ≤ qM s₀old; rw [qM_s₀old]; exact ω2_ge 3)
  at_s₀new := bottomFull_of_high (d := CellScheme.below.mono h₂₃ ⟨s₀new, mems₀new₂⟩)
    (by change _ ≤ qM s₀new; rw [qM_s₀new]; exact ω2_ge 4)
  at_U_S := bottomFull_of_high (d := CellScheme.below.mono h₂₃ ⟨U_S, memU₂⟩)
    (by change _ ≤ qM U_S; rw [qM_U_S]; exact ω2_ge 4)
  at_proper d hd := by
    have h0 : bottomFull (CellScheme.below.mono h₂₃ d) = ⊥ :=
      bottomFull_of_low ((qM_proper_le (not_mute_of_two d) hd).trans v₀_le_γ₀)
    rw [h0]; split_ifs <;> rfl

theorem bottomFull_respects₂ : RespectsSemanticsBelow rows₃ (Finset.univ, 2)
    (fun d => bottomFull (CellScheme.below.mono h₂₃ d)) :=
  respects_of_shape₂ bottomFull_legal bottomFull_shape

/-- **The extension restricts to the bottom face.** -/
theorem bottomFull_eq_bottomFace (d : D₂.below (({1, 2, 3} : Finset (Fin 4)), 3)) :
    bottomFull ⟨d.1, d.2.trans ⟨Finset.subset_univ _, le_rfl⟩⟩ = bottomFace d := by
  have hr := ret₂_eq_emb₁_retB zero_not_mem_B d
  have hnd : ¬ mute₂ d.1 :=
    not_mute₂_of_low (by decide) ⟨d.1, d.2.trans ⟨Finset.subset_univ _, le_rfl⟩⟩
  change stepShifter 2 ⊥ (ofOrd 3) (qM d.1) = bottomFaceX (family₁.e.symm (retB d.1))
  rcases img_cases (family₁.e.symm (retB d.1)) with ⟨c, hc⟩ | hc | hc | hc
  · have hp : family₂.e.symm (ret₂ d.1) = .inl c := by
      rw [hr]
      change family₂.e.symm (family₂.e (embX₁ (family₁.e.symm (retB d.1)))) = _
      rw [Equiv.symm_apply_apply, hc]; rfl
    rw [hc, stepShifter_of_le_γ₀ ((qM_proper_le hnd ⟨c, hp⟩).trans v₀_le_γ₀)]; rfl
  · have h1 : retB d.1 = family₁.e H₀X₁ := by rw [← hc, Equiv.apply_symm_apply]
    have := retB_inj zero_not_mem_B d ⟨H₀new, copyB_mem _⟩ (h1.trans (retB_copyB _).symm)
    rw [hc, congrArg Subtype.val this, qM_H₀new, stepShifter_of_ge (ω2_ge 4)]; rfl
  · have h1 : retB d.1 = family₁.e s₀X₁ := by rw [← hc, Equiv.apply_symm_apply]
    have := retB_inj zero_not_mem_B d ⟨s₀new, copyB_mem _⟩ (h1.trans (retB_copyB _).symm)
    rw [hc, congrArg Subtype.val this, qM_s₀new, stepShifter_of_ge (ω2_ge 4)]; rfl
  · have h1 : retB d.1 = family₁.e b₁X₁ := by rw [← hc, Equiv.apply_symm_apply]
    have := retB_inj zero_not_mem_B d ⟨b₁new, copyB_mem _⟩ (h1.trans (retB_copyB _).symm)
    rw [hc, congrArg Subtype.val this, qM_b₁new, stepShifter_of_ge (ω2_ge 4)]; rfl

theorem bottomFull_A₁c (h : GradedLe (D₂.cell A₁c) (Finset.univ, 3)) : bottomFull ⟨A₁c, h⟩ = ⊥ :=
  bottomFull_of_low (by change qM A₁c ≤ γ₀; rw [qM_A₁c]; exact η₁_le_γ₀)
theorem bottomFull_A₂c (h : GradedLe (D₂.cell A₂c) (Finset.univ, 3)) : bottomFull ⟨A₂c, h⟩ = ⊥ :=
  bottomFull_of_low (by change qM A₂c ≤ γ₀; rw [qM_A₂c])
theorem bottomFull_a₁old (h : GradedLe (D₂.cell a₁old) (Finset.univ, 3)) :
    bottomFull ⟨a₁old, h⟩ = ⊥ :=
  bottomFull_of_low (by change qM a₁old ≤ γ₀; rw [qM_a₁old]; exact η₁_le_γ₀)
theorem bottomFull_a₂old (h : GradedLe (D₂.cell a₂old) (Finset.univ, 3)) :
    bottomFull ⟨a₂old, h⟩ = ⊥ :=
  bottomFull_of_low (by change qM a₂old ≤ γ₀; rw [qM_a₂old])
theorem bottomFull_b₁new (h : GradedLe (D₂.cell b₁new) (Finset.univ, 3)) :
    bottomFull ⟨b₁new, h⟩ = ofOrd 3 :=
  bottomFull_of_high (by change _ ≤ qM b₁new; rw [qM_b₁new]; exact ω2_ge 4)
theorem bottomFull_ub₁ (h : GradedLe (D₂.cell ub₁) (Finset.univ, 3)) :
    bottomFull ⟨ub₁, h⟩ = ofOrd 3 :=
  bottomFull_of_high (by change _ ≤ qM ub₁; rw [qM_ub₁]; exact ω2_ge 4)

/-- **Display two: the bottom face's extension respects the repaired semantics.** -/
theorem bottomFull_respects : RespectsSemanticsBelow rowsR (Finset.univ, 3) bottomFull where
  orderly d := by
    change bottomFull d = extVisibilityReplace (bottomFull d) (D₂.grade d.1) (D₂.grade d.1)
    rcases stepShifter_cases (qM d.1) with h | h
    · rw [show bottomFull d = ⊥ from h]; exact (selfVis_bot _).symm
    · rw [show bottomFull d = ofOrd 3 from h]
      exact (three_vis _ (by have := d.2.2; change D₂.grade d.1 ≤ 3 at this; exact this)).symm
  locality := by
    intro Sig
    obtain ⟨x, hx⟩ := Sig
    have hnm : ¬ mute₂ x := not_mute₂_of_low le_rfl ⟨x, hx⟩
    by_cases hg3 : D₂.grade x = 3
    · rcases three_cases hnm hg3 with rfl | rfl | rfl | rfl | rfl | rfl
      · refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
        funext d
        rw [bottomFull_a₁old hx, min_eq_right bot_le]
      · refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
        funext d
        rw [bottomFull_a₂old hx, min_eq_right bot_le]
      · -- the copy of `b₁`: the face's own locality
        refine transformsTo_congr rfl (rowsR_E_of_ne b₁new_ne_ub₁).symm ?_
          (bottomFace_respects.locality ⟨b₁new, copyB_mem _⟩)
        funext d
        rw [← bottomFull_eq_bottomFace (CellScheme.below.incl ⟨b₁new, copyB_mem _⟩ d),
          ← bottomFull_eq_bottomFace ⟨b₁new, copyB_mem _⟩]
        rfl
      · refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
        funext d
        rw [bottomFull_A₁c hx, min_eq_right bot_le]
      · refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
        funext d
        rw [bottomFull_A₂c hx, min_eq_right bot_le]
      · -- `b₁`'s controller: the limit step at `ω·2`, by definition of the extension
        refine (Witness.stepLimit 3 2 bot_le (selfVis_bot 3) (three_vis 3 le_rfl)).transformsTo
          fun d => ?_
        rw [gTop_of_le (K := 3) (k := D₂.grade d.1) (grade_le_below_ub₁ d), min_eq_left le_top,
          rowsR_E_ub₁]
        change min (stepShifter 2 ⊥ (ofOrd 3) (qM d.1)) (stepShifter 2 ⊥ (ofOrd 3) (qM ub₁)) = _
        rw [qM_ub₁, stepShifter_of_ge (ω2_ge 4)]
        exact min_eq_left (stepShifter_le_three _)
    · -- grade at most two: the grade-two sufficiency lemma
      have hg2 : D₂.grade x ≤ 2 := by have := hx.2; change D₂.grade x ≤ 3 at this; omega
      have hne : x ≠ ub₁ := fun e => hg3 (by rw [e]; exact grade_ub₁)
      have hx₂ : GradedLe (D₂.cell x) (Finset.univ, 2) := ⟨Finset.subset_univ _, hg2⟩
      refine transformsTo_congr rfl (rowsR_E_of_ne hne).symm ?_
        (bottomFull_respects₂.locality ⟨x, hx₂⟩)
      funext d
      rw [show CellScheme.below.mono h₂₃ (CellScheme.below.incl ⟨x, hx₂⟩ d) =
          CellScheme.below.incl ⟨x, hx⟩ d from Subtype.ext rfl,
        show CellScheme.below.mono h₂₃ ⟨x, hx₂⟩ = ⟨x, hx⟩ from Subtype.ext rfl]
  availability := by
    intro Sig Xi₀ hs hg
    have hnmX : ¬ mute₂ Xi₀.1 := not_mute₂_of_low le_rfl Xi₀
    have hnmS : ¬ mute₂ Sig.1 := not_mute₂_of_low le_rfl Sig
    by_cases hg3 : D₂.grade Xi₀.1 = 3
    · rcases three_cases hnmX hg3 with h | h | h | h | h | h
      · refine ⟨Xi₀, rfl, ?_⟩
        rw [show Xi₀ = ⟨a₁old, mema₁old₃⟩ from Subtype.ext h, bottomFull_a₁old _]
        rw [h] at hs hg
        rcases three_cases hnmS (hg.trans grade_a₁old) with h' | h' | h' | h' | h' | h'
        · rw [show Sig = ⟨a₁old, mema₁old₃⟩ from Subtype.ext h', bottomFull_a₁old _]
        · rw [show Sig = ⟨a₂old, mema₂old₃⟩ from Subtype.ext h', bottomFull_a₂old _]
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_b₁new)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_A₁c)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_A₂c)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_ub₁)
      · refine ⟨Xi₀, rfl, ?_⟩
        rw [show Xi₀ = ⟨a₂old, mema₂old₃⟩ from Subtype.ext h, bottomFull_a₂old _]
        rw [h] at hs hg
        rcases three_cases hnmS (hg.trans grade_a₂old) with h' | h' | h' | h' | h' | h'
        · rw [show Sig = ⟨a₁old, mema₁old₃⟩ from Subtype.ext h', bottomFull_a₁old _]
        · rw [show Sig = ⟨a₂old, mema₂old₃⟩ from Subtype.ext h', bottomFull_a₂old _]
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_b₁new)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_A₁c)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_A₂c)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_ub₁)
      · refine ⟨Xi₀, rfl, ?_⟩
        rw [show Xi₀ = ⟨b₁new, memb₁new₃⟩ from Subtype.ext h, bottomFull_b₁new _]
        exact bottomFull_le_three _
      · refine ⟨⟨ub₁, memub₁₃⟩, by rw [h, cell_ub₁, cell_A₁c], ?_⟩
        rw [bottomFull_ub₁ _]; exact bottomFull_le_three _
      · refine ⟨⟨ub₁, memub₁₃⟩, by rw [h, cell_ub₁, cell_A₂c], ?_⟩
        rw [bottomFull_ub₁ _]; exact bottomFull_le_three _
      · refine ⟨Xi₀, rfl, ?_⟩
        rw [show Xi₀ = ⟨ub₁, memub₁₃⟩ from Subtype.ext h, bottomFull_ub₁ _]
        exact bottomFull_le_three _
    · have hg2 : D₂.grade Xi₀.1 ≤ 2 := by
        have := Xi₀.2.2; change D₂.grade Xi₀.1 ≤ 3 at this; omega
      have hS2 : D₂.grade Sig.1 ≤ 2 := hg ▸ hg2
      obtain ⟨Xi, hc, hle⟩ := bottomFull_respects₂.availability
        ⟨Sig.1, ⟨Finset.subset_univ _, hS2⟩⟩ ⟨Xi₀.1, ⟨Finset.subset_univ _, hg2⟩⟩ hs hg
      refine ⟨CellScheme.below.mono h₂₃ Xi, hc, ?_⟩
      rw [show CellScheme.below.mono h₂₃ ⟨Sig.1, ⟨Finset.subset_univ _, hS2⟩⟩ = Sig from
        Subtype.ext rfl] at hle
      exact hle

/-- **The bottom face extends to a labelling respecting the repaired semantics** — the input of
the no-go against the frozen rows. -/
theorem bottomFace_extendsR : ∃ q : D₂.below (Finset.univ, 3) → ExtOrd,
    RespectsSemanticsBelow rowsR (Finset.univ, 3) q ∧
    ∀ d : D₂.below (({1, 2, 3} : Finset (Fin 4)), 3),
      q ⟨d.1, d.2.trans ⟨Finset.subset_univ _, le_rfl⟩⟩ = bottomFace d :=
  ⟨bottomFull, bottomFull_respects, bottomFull_eq_bottomFace⟩

end Displays

/-! ## The transfers: grades one and two are frozen -/

section Transfer

theorem respectsR_iff_of_proper {BJ : Finset (Fin 4) × ℕ} (hB : BJ.1 ≠ Finset.univ)
    (r : D₂.below BJ → ExtOrd) :
    RespectsSemanticsBelow rowsR BJ r ↔ RespectsSemanticsBelow rows₂ BJ r :=
  ⟨fun h => h.congr_sem fun Sig => (rowsR_E_of_proper_scope (scope_ne_univ_of_below hB Sig)).symm,
   fun h => h.congr_sem fun Sig => rowsR_E_of_proper_scope (scope_ne_univ_of_below hB Sig)⟩

theorem ne_ub₁_of_low {j : ℕ} (hj : j ≤ 2) (Sig : D₂.below (Finset.univ, j)) : Sig.1 ≠ ub₁ :=
  fun e => by
    have := Sig.2.2
    rw [e] at this
    change D₂.grade ub₁ ≤ j at this
    rw [grade_ub₁] at this
    omega

/-- **Below grade three the repaired semantics is the frozen one.** -/
theorem respectsR_iff_low {j : ℕ} (hj : j ≤ 2) (r : D₂.below (Finset.univ, j) → ExtOrd) :
    RespectsSemanticsBelow rowsR (Finset.univ, j) r ↔
      RespectsSemanticsBelow rows₃ (Finset.univ, j) r :=
  ⟨fun h => h.congr_sem fun Sig => (rowsR_E_of_ne (ne_ub₁_of_low hj Sig)).symm,
   fun h => h.congr_sem fun Sig => rowsR_E_of_ne (ne_ub₁_of_low hj Sig)⟩

/-- **The scope-changing obligation** for the repaired semantics, at grades at most three. -/
def ProperToFullRLow : Prop :=
  ∀ (CI : Finset (Fin 4) × ℕ) (j : ℕ), j ≤ 3 → CI ∈ Plan.gradedPlan plan₄ →
    CI.1 ≠ Finset.univ → (Finset.univ, j) ∈ Plan.gradedPlan plan₄ →
    (h : GradedLe CI (Finset.univ, j)) →
    ∀ (p : D₂.below CI → ExtOrd) (q : D₂.below (Finset.univ, j) → ExtOrd) (γ : ExtOrd),
      RespectsSemanticsBelow rowsR CI p → RespectsSemanticsBelow rowsR (Finset.univ, j) q →
      extVisibilityReplace γ j j = γ →
      (∀ d : D₂.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) →
      ∃ q' : D₂.below (Finset.univ, j) → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, j) q' ∧
        (∀ d, min (q' d) γ = min (q d) γ) ∧
        (∀ d : D₂.below CI, q' (CellScheme.below.mono h d) = p d)

/-- **Bountifulness of the repaired semantics, reduced to the scope-changing obligation.** -/
theorem rowsR_isBountiful_of (H : ProperToFullRLow) : rowsR.IsBountiful := by
  intro CI BJ hCI hBJ h hne p q γ hp hq hγ hagree
  by_cases hB : BJ.1 = Finset.univ
  · by_cases hC : CI.1 = Finset.univ
    · obtain ⟨B, j⟩ := BJ
      obtain ⟨C, i⟩ := CI
      dsimp only at hB hC
      subst hB hC
      exact bountiful_full_scope rowsR h p q γ hp hq hγ hagree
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
        obtain ⟨q', hq', hq'γ, hq'ext⟩ := bountiful_full_scope rowsR h₃ q₃ q γ hq₃ hq hγ
          (fun d => (hq₃γ d).symm)
        refine ⟨q', hq', hq'γ, fun d => ?_⟩
        have e : CellScheme.below.mono h d =
            CellScheme.below.mono h₃ (CellScheme.below.mono hC3 d) := rfl
        rw [e, hq'ext, hq₃ext]
  · have hC : CI.1 ≠ Finset.univ := fun e => hB (Finset.univ_subset_iff.mp (e ▸ h.1))
    rw [respectsR_iff_of_proper hC] at hp
    rw [respectsR_iff_of_proper hB] at hq
    have hBp : BJ.1 ∈ plan₄ := (Plan.mem_gradedPlan.mp hBJ).1
    rcases proper_side BJ.1 hBp hB with h3 | h0
    · obtain ⟨q', hq', hq'γ, hq'ext⟩ := bountiful₂_A CI BJ hCI hBJ h h3 p q γ hp hq hγ hagree
      exact ⟨q', (respectsR_iff_of_proper hB q').mpr hq', hq'γ, hq'ext⟩
    · obtain ⟨q', hq', hq'γ, hq'ext⟩ := bountiful₂_B CI BJ hCI hBJ h h0 p q γ hp hq hγ hagree
      exact ⟨q', (respectsR_iff_of_proper hB q').mpr hq', hq'γ, hq'ext⟩

/-- **The grade-one and grade-two endpoints transfer**: the obligation at every target grade
`j ≤ 2` holds for the repaired semantics. -/
theorem properToFullR_of_le_two (CI : Finset (Fin 4) × ℕ) (j : ℕ) (hj : j ≤ 2)
    (hCI : CI ∈ Plan.gradedPlan plan₄) (hC : CI.1 ≠ Finset.univ)
    (hU : (Finset.univ, j) ∈ Plan.gradedPlan plan₄) (h : GradedLe CI (Finset.univ, j))
    (p : D₂.below CI → ExtOrd) (q : D₂.below (Finset.univ, j) → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow rowsR CI p) (hq : RespectsSemanticsBelow rowsR (Finset.univ, j) q)
    (hγ : extVisibilityReplace γ j j = γ)
    (hagree : ∀ d : D₂.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D₂.below (Finset.univ, j) → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, j) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D₂.below CI, q' (CellScheme.below.mono h d) = p d) := by
  have hp₃ : RespectsSemanticsBelow rows₃ CI p :=
    (respects₃_iff_of_proper hC p).mpr ((respectsR_iff_of_proper hC p).mp hp)
  have hq₃ : RespectsSemanticsBelow rows₃ (Finset.univ, j) q := (respectsR_iff_low hj q).mp hq
  obtain ⟨q', hq', h1, h2⟩ := properToFull₃_of_le_two CI j hj hCI hC hU h p q γ hp₃ hq₃ hγ hagree
  exact ⟨q', (respectsR_iff_low hj q').mpr hq', h1, h2⟩

/-- The B-face input of the no-go respects the repaired semantics on the B face. -/
theorem bottomFace_respectsR :
    RespectsSemanticsBelow rowsR (({1, 2, 3} : Finset (Fin 4)), 3) bottomFace :=
  (respectsR_iff_of_proper (by decide) bottomFace).mpr
    ((respects₃_iff_of_proper (by decide) bottomFace).mp bottomFace_respects)

end Transfer

/-! ## Acceptance 4: the grade-three constraints, re-extracted -/

section ConstraintsR

theorem a₁old_below_ub₁ : GradedLe (D₂.cell a₁old) (D₂.cell ub₁) := by
  rw [cell_ub₁]; exact mema₁old₃
theorem A₁c_below_ub₁ : GradedLe (D₂.cell A₁c) (D₂.cell ub₁) := by
  rw [cell_ub₁]; exact memA₁c₃

theorem rowsR_ub₁_H₀old : rowsR.E ub₁ ⟨H₀old, H₀old_below_ub₁⟩ = ofOrd (ω2 3) :=
  (rowsR_E_ub₁ _).trans qM_H₀old
theorem rowsR_ub₁_U_S : rowsR.E ub₁ ⟨U_S, U_S_below_ub₁⟩ = ofOrd (ω2 4) :=
  (rowsR_E_ub₁ _).trans qM_U_S
theorem rowsR_ub₁_a₂old : rowsR.E ub₁ ⟨a₂old, a₂old_below_ub₁⟩ = γ₀ :=
  (rowsR_E_ub₁ _).trans qM_a₂old
theorem rowsR_ub₁_A₂c : rowsR.E ub₁ ⟨A₂c, A₂c_below_ub₁⟩ = γ₀ := (rowsR_E_ub₁ _).trans qM_A₂c
theorem rowsR_ub₁_b₁new : rowsR.E ub₁ ⟨b₁new, b₁new_below_ub₁⟩ = ofOrd (ω2 4) :=
  (rowsR_E_ub₁ _).trans qM_b₁new
theorem rowsR_ub₁_self : rowsR.E ub₁ ⟨ub₁, refl_ub₁⟩ = ofOrd (ω2 4) :=
  (rowsR_E_ub₁ _).trans qM_ub₁
theorem rowsR_ub₁_a₁old : rowsR.E ub₁ ⟨a₁old, a₁old_below_ub₁⟩ = η₁ :=
  (rowsR_E_ub₁ _).trans qM_a₁old
theorem rowsR_ub₁_A₁c : rowsR.E ub₁ ⟨A₁c, A₁c_below_ub₁⟩ = η₁ := (rowsR_E_ub₁ _).trans qM_A₁c
theorem rowsR_E_A₁c (d : D₂.below (D₂.cell A₁c)) : rowsR.E A₁c d = rows₃.E A₁c d :=
  congrFun (rowsR_E_of_ne A₁c_ne_ub₁) d
theorem rowsR_E_A₂c (d : D₂.below (D₂.cell A₂c)) : rowsR.E A₂c d = rows₃.E A₂c d :=
  congrFun (rowsR_E_of_ne A₂c_ne_ub₁) d
theorem rowsR_E_a₁old (d : D₂.below (D₂.cell a₁old)) : rowsR.E a₁old d = rows₃.E a₁old d :=
  congrFun (rowsR_E_of_ne a₁old_ne_ub₁) d

theorem evr_ω2_three_four : extVisibilityReplace (ofOrd (ω2 3)) 4 4 = ofOrd (ω2 4) := by
  rw [extVisibilityReplace_ofOrd]
  unfold visibilityReplace
  rw [ite_eq_left (by rw [fp_ω2]; omega)]
  unfold ordinalReplace
  rw [limitPart_mul_add]

variable {q : D₂.below (Finset.univ, 3) → ExtOrd}
  (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q)
include hq

/-! ### Surviving constraints (rows other than `b₁`'s controller's, or unchanged entries) -/

theorem le_controller_of_respectsR (d : D₂.below (Finset.univ, 3)) (hd : D₂.grade d.1 = 3) :
    q d ≤ q ⟨A₁c, memA₁c₃⟩ ∨ q d ≤ q ⟨A₂c, memA₂c₃⟩ ∨ q d ≤ q ⟨ub₁, memub₁₃⟩ := by
  obtain ⟨Xi, hXi, hle⟩ := hq.availability d ⟨ub₁, memub₁₃⟩ (by
      change D₂.scope d.1 ⊆ (D₂.cell ub₁).1; rw [cell_ub₁]; exact Finset.subset_univ _)
    (by change D₂.grade d.1 = (D₂.cell ub₁).2; rw [cell_ub₁, hd])
  rw [cell_ub₁] at hXi
  rcases eq_three_of_cell hXi with h | h | h
  · left; rw [show Xi = ⟨A₁c, memA₁c₃⟩ from Subtype.ext h] at hle; exact hle
  · right; left; rw [show Xi = ⟨A₂c, memA₂c₃⟩ from Subtype.ext h] at hle; exact hle
  · right; right; rw [show Xi = ⟨ub₁, memub₁₃⟩ from Subtype.ext h] at hle; exact hle

theorem A₁c_le_A₂c_of_respectsR : q ⟨A₁c, memA₁c₃⟩ ≤ q ⟨A₂c, memA₂c₃⟩ := by
  have h := hq.probe_eq_of_row_eq ⟨A₁c, memA₁c₃⟩ ⟨A₂c, A₂c_below_A₁c⟩ ⟨A₁c, refl_A₁c⟩
    ((rowsR_E_A₁c ⟨A₂c, A₂c_below_A₁c⟩).trans (rows₃_A₁c_A₂c.trans
      (rows₃_A₁c_self.symm.trans (rowsR_E_A₁c ⟨A₁c, refl_A₁c⟩).symm)))
    (by rw [grade_A₂c, grade_A₁c])
  have e1 : CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₂c, A₂c_below_A₁c⟩ = ⟨A₂c, memA₂c₃⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₁c, refl_A₁c⟩ = ⟨A₁c, memA₁c₃⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.symm.le.trans (min_le_left _ _)

theorem A₂c_le_ub₁_of_respectsR : q ⟨A₂c, memA₂c₃⟩ ≤ q ⟨ub₁, memub₁₃⟩ := by
  have h := hq.probe_eq_of_row_eq ⟨A₂c, memA₂c₃⟩ ⟨ub₁, ub₁_below_A₂c⟩ ⟨A₂c, refl_A₂c⟩
    ((rowsR_E_A₂c ⟨ub₁, ub₁_below_A₂c⟩).trans (rows₃_A₂c_ub₁.trans
      (rows₃_A₂c_self.symm.trans (rowsR_E_A₂c ⟨A₂c, refl_A₂c⟩).symm)))
    (by rw [grade_ub₁, grade_A₂c])
  have e1 : CellScheme.below.incl ⟨A₂c, memA₂c₃⟩ ⟨ub₁, ub₁_below_A₂c⟩ = ⟨ub₁, memub₁₃⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨A₂c, memA₂c₃⟩ ⟨A₂c, refl_A₂c⟩ = ⟨A₂c, memA₂c₃⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.symm.le.trans (min_le_left _ _)

theorem le_ub₁_of_respectsR (d : D₂.below (Finset.univ, 3)) (hd : D₂.grade d.1 = 3) :
    q d ≤ q ⟨ub₁, memub₁₃⟩ := by
  rcases le_controller_of_respectsR hq d hd with h | h | h
  · exact h.trans ((A₁c_le_A₂c_of_respectsR hq).trans (A₂c_le_ub₁_of_respectsR hq))
  · exact h.trans (A₂c_le_ub₁_of_respectsR hq)
  · exact h

/-- The copy of `b₁` is labelled like its controller (unchanged entries `ω·2+4`). -/
theorem b₁new_eq_ub₁_of_respectsR : q ⟨b₁new, memb₁new₃⟩ = q ⟨ub₁, memub₁₃⟩ := by
  refine le_antisymm (le_ub₁_of_respectsR hq _ grade_b₁new) ?_
  have h := hq.probe_eq_of_row_eq ⟨ub₁, memub₁₃⟩ ⟨b₁new, b₁new_below_ub₁⟩ ⟨ub₁, refl_ub₁⟩
    (rowsR_ub₁_b₁new.trans rowsR_ub₁_self.symm) (by rw [grade_b₁new, grade_ub₁])
  have e1 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨b₁new, b₁new_below_ub₁⟩ =
      ⟨b₁new, memb₁new₃⟩ := Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨ub₁, refl_ub₁⟩ = ⟨ub₁, memub₁₃⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.symm.le.trans (min_le_left _ _)

/-- The old cap `a₂` is labelled like its controller (unchanged entries `ω+4`). -/
theorem a₂old_eq_A₂c_of_respectsR : q ⟨a₂old, mema₂old₃⟩ = q ⟨A₂c, memA₂c₃⟩ := by
  have h := hq.probe_eq_of_row_eq ⟨ub₁, memub₁₃⟩ ⟨a₂old, a₂old_below_ub₁⟩ ⟨A₂c, A₂c_below_ub₁⟩
    (rowsR_ub₁_a₂old.trans rowsR_ub₁_A₂c.symm) (by rw [grade_a₂old, grade_A₂c])
  have e1 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨a₂old, a₂old_below_ub₁⟩ =
      ⟨a₂old, mema₂old₃⟩ := Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨A₂c, A₂c_below_ub₁⟩ = ⟨A₂c, memA₂c₃⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_eq_left (le_ub₁_of_respectsR hq ⟨a₂old, mema₂old₃⟩ grade_a₂old),
    min_eq_left (A₂c_le_ub₁_of_respectsR hq)] at h
  exact h

theorem a₁old_le_a₂old_of_respectsR : q ⟨a₁old, mema₁old₃⟩ ≤ q ⟨a₂old, mema₂old₃⟩ := by
  have h := hq.probe_eq_of_row_eq ⟨a₁old, mema₁old₃⟩ ⟨a₂old, a₂old_below_a₁old⟩
    ⟨a₁old, refl_a₁old⟩
    ((rowsR_E_a₁old ⟨a₂old, a₂old_below_a₁old⟩).trans (rows₃_a₁old_a₂old.trans
      (rows₃_a₁old_self.symm.trans (rowsR_E_a₁old ⟨a₁old, refl_a₁old⟩).symm)))
    (by rw [grade_a₂old, grade_a₁old])
  have e1 : CellScheme.below.incl ⟨a₁old, mema₁old₃⟩ ⟨a₂old, a₂old_below_a₁old⟩ =
      ⟨a₂old, mema₂old₃⟩ := Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨a₁old, mema₁old₃⟩ ⟨a₁old, refl_a₁old⟩ =
      ⟨a₁old, mema₁old₃⟩ := Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.symm.le.trans (min_le_left _ _)

/-- The old cap `a₁` is labelled like its controller (`a₂`'s row, unchanged). -/
theorem a₁old_eq_A₁c_of_respectsR : q ⟨a₁old, mema₁old₃⟩ = q ⟨A₁c, memA₁c₃⟩ := by
  have h := hq.probe_eq_of_row_eq ⟨A₂c, memA₂c₃⟩ ⟨a₁old, a₁old_below_A₂c⟩ ⟨A₁c, A₁c_below_A₂c⟩
    ((rowsR_E_A₂c ⟨a₁old, a₁old_below_A₂c⟩).trans (rows₃_A₂c_a₁old.trans
      (rows₃_A₂c_A₁c.symm.trans (rowsR_E_A₂c ⟨A₁c, A₁c_below_A₂c⟩).symm)))
    (by rw [grade_a₁old, grade_A₁c])
  have e1 : CellScheme.below.incl ⟨A₂c, memA₂c₃⟩ ⟨a₁old, a₁old_below_A₂c⟩ =
      ⟨a₁old, mema₁old₃⟩ := Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨A₂c, memA₂c₃⟩ ⟨A₁c, A₁c_below_A₂c⟩ = ⟨A₁c, memA₁c₃⟩ :=
    Subtype.ext rfl
  have hle : q ⟨a₁old, mema₁old₃⟩ ≤ q ⟨A₂c, memA₂c₃⟩ :=
    (a₁old_le_a₂old_of_respectsR hq).trans (a₂old_eq_A₂c_of_respectsR hq).le
  rw [e1, e2, min_eq_left hle, min_eq_left (A₁c_le_A₂c_of_respectsR hq)] at h
  exact h

/-- `b₁`'s controller is below the grade-two controller (unchanged entries `ω·2+4`). -/
theorem ub₁_le_U_S_of_respectsR : q ⟨ub₁, memub₁₃⟩ ≤ q ⟨U_S, memU_S₃⟩ := by
  have h := hq.probe_ge_of_row_eq ⟨ub₁, memub₁₃⟩ ⟨U_S, U_S_below_ub₁⟩ ⟨ub₁, refl_ub₁⟩
    (rowsR_ub₁_U_S.trans rowsR_ub₁_self.symm) (by rw [grade_U_S, grade_ub₁]; decide)
  have e1 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨U_S, U_S_below_ub₁⟩ = ⟨U_S, memU_S₃⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨ub₁, refl_ub₁⟩ = ⟨ub₁, memub₁₃⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.trans (min_le_left _ _)

/-- The clause-5 coupling `z₁ = ⊥ → z₂ = ⊥` (`a₂`'s controller's row, unchanged). -/
theorem A₂c_eq_bot_of_A₁cR (h : q ⟨A₁c, memA₁c₃⟩ = ⊥) : q ⟨A₂c, memA₂c₃⟩ = ⊥ := by
  obtain ⟨g, σ, hw, heq⟩ := TransformsTo.witness (hq.locality ⟨A₂c, memA₂c₃⟩)
  have h1 : min (q ⟨A₁c, memA₁c₃⟩) (q ⟨A₂c, memA₂c₃⟩) =
      min (σ (rowsR.E A₂c ⟨A₁c, A₁c_below_A₂c⟩)) (g (D₂.grade A₁c)) :=
    heq ⟨A₁c, A₁c_below_A₂c⟩
  have hA : min (q ⟨A₂c, memA₂c₃⟩) (q ⟨A₂c, memA₂c₃⟩) =
      min (σ (rowsR.E A₂c ⟨A₂c, refl_A₂c⟩)) (g (D₂.grade A₂c)) := heq ⟨A₂c, refl_A₂c⟩
  rw [h, rowsR_E_A₂c ⟨A₁c, A₁c_below_A₂c⟩, rows₃_A₂c_A₁c, grade_A₁c, min_eq_left bot_le] at h1
  rw [min_self, rowsR_E_A₂c ⟨A₂c, refl_A₂c⟩, rows₃_A₂c_self, grade_A₂c] at hA
  rcases min_eq_bot.mp h1.symm with hσ | hg
  · have h5 := hw.clause5 η₁ 4 (by rw [hσ]; exact bot_le) 4 le_rfl
    rw [hσ, extVisibilityReplace_bot, evr_η₁_four] at h5
    rw [hA, h5]; exact min_eq_left bot_le
  · rw [hA, hg]; exact min_eq_right bot_le

/-- The moving-orbit bound `z₁ ≤ R₃ v` (`a₁`'s controller's row, unchanged). -/
theorem A₁c_le_R₃_of_respectsR (d : D₂.below (Finset.univ, 3)) (hp : IsProper d.1)
    (hg : D₂.grade d.1 = 1) :
    q ⟨A₁c, memA₁c₃⟩ ≤ extVisibilityReplace (q d) 3 3 := by
  have h := orbit_bounds_probe (fun e : D₂.below (D₂.cell A₁c) => D₂.grade e.1) (rowsR.E A₁c)
    (fun e => q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ e)) (c := ⟨A₁c, refl_A₁c⟩)
    (d := ⟨d.1, proper_below_A₁c d⟩)
    (by change D₂.grade d.1 ≤ D₂.grade A₁c; rw [hg, grade_A₁c]; decide)
    (hq.locality ⟨A₁c, memA₁c₃⟩) (e := ⟨A₁c, refl_A₁c⟩) (by
      change rowsR.E A₁c ⟨A₁c, refl_A₁c⟩ =
        extVisibilityReplace (rowsR.E A₁c ⟨d.1, proper_below_A₁c d⟩) (D₂.grade A₁c) (D₂.grade A₁c)
      rw [rowsR_E_A₁c ⟨A₁c, refl_A₁c⟩, rowsR_E_A₁c ⟨d.1, proper_below_A₁c d⟩, rows₃_A₁c_self,
        rows₃_A₁c_proper ⟨d.1, proper_below_A₁c d⟩ hp hg, grade_A₁c, v₀_orbit_three])
  have e1 : CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₁c, refl_A₁c⟩ = ⟨A₁c, memA₁c₃⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨d.1, proper_below_A₁c d⟩ = d :=
    Subtype.ext rfl
  change min (q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₁c, refl_A₁c⟩))
    (q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₁c, refl_A₁c⟩)) ≤
    extVisibilityReplace (q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨d.1, proper_below_A₁c d⟩))
      (D₂.grade A₁c) (D₂.grade A₁c) at h
  rwa [e1, e2, min_self, grade_A₁c] at h

theorem proper_fix_of_lt_A₁cR (d : D₂.below (Finset.univ, 3)) (hp : IsProper d.1)
    (hg : D₂.grade d.1 = 1) (hlt : q d < q ⟨A₁c, memA₁c₃⟩) :
    extVisibilityReplace (q d) 3 1 = q d := by
  have e1 : CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₁c, refl_A₁c⟩ = ⟨A₁c, memA₁c₃⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨d.1, proper_below_A₁c d⟩ = d :=
    Subtype.ext rfl
  have h := orbit_fixes_label (fun e : D₂.below (D₂.cell A₁c) => D₂.grade e.1) (rowsR.E A₁c)
    (fun e => q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ e)) (c := ⟨A₁c, refl_A₁c⟩)
    (d := ⟨d.1, proper_below_A₁c d⟩)
    (by change D₂.grade d.1 ≤ D₂.grade A₁c; rw [hg, grade_A₁c]; decide)
    (hq.locality ⟨A₁c, memA₁c₃⟩) (by
      change q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨d.1, proper_below_A₁c d⟩) <
        q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₁c, refl_A₁c⟩)
      rw [e1, e2]; exact hlt)
    (i := 1) (by change 1 ≤ D₂.grade A₁c; rw [grade_A₁c]; decide) (by
      change extVisibilityReplace (rowsR.E A₁c ⟨d.1, proper_below_A₁c d⟩) (D₂.grade A₁c) 1 =
        rowsR.E A₁c ⟨d.1, proper_below_A₁c d⟩
      rw [rowsR_E_A₁c ⟨d.1, proper_below_A₁c d⟩, rows₃_A₁c_proper ⟨d.1, proper_below_A₁c d⟩ hp hg,
        grade_A₁c, v₀_orbit_three_one])
  change extVisibilityReplace (q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨d.1, proper_below_A₁c d⟩))
    (D₂.grade A₁c) 1 = q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨d.1, proper_below_A₁c d⟩) at h
  rwa [e2, grade_A₁c] at h

theorem selfVis_A₁c_of_respectsR : SelfVis 3 (q ⟨A₁c, memA₁c₃⟩) := by
  have := (hq.orderly ⟨A₁c, memA₁c₃⟩).symm
  change SelfVis (D₂.grade A₁c) _ at this
  rwa [grade_A₁c] at this

/-- The sharp orbit law `v < z₁ → z₁ = R₃ v` survives. -/
theorem A₁c_eq_R₃_of_ltR (d : D₂.below (Finset.univ, 3)) (hp : IsProper d.1)
    (hg : D₂.grade d.1 = 1) (hlt : q d < q ⟨A₁c, memA₁c₃⟩) :
    q ⟨A₁c, memA₁c₃⟩ = extVisibilityReplace (q d) 3 3 :=
  eq_R₃_of_orbit hlt (selfVis_A₁c_of_respectsR hq) (A₁c_le_R₃_of_respectsR hq d hp hg)
    (proper_fix_of_lt_A₁cR hq d hp hg hlt)

/-! ### Newly induced constraints -/

/-- **`a₂`'s controller is below the old occurrence** (`a₂`'s row reads `ω+4` at both). -/
theorem A₂c_le_H₀old_of_respectsR : q ⟨A₂c, memA₂c₃⟩ ≤ q ⟨H₀old, memH₀old₃⟩ := by
  have hb : GradedLe (D₂.cell H₀old) (D₂.cell A₂c) := by rw [cell_A₂c]; exact memH₀old₃
  have h := hq.probe_ge_of_row_eq ⟨A₂c, memA₂c₃⟩ ⟨H₀old, hb⟩ ⟨A₂c, refl_A₂c⟩
    ((rowsR_E_A₂c ⟨H₀old, hb⟩).trans
      (((E₃_A₂c _).trans ((pull_eq_rowX _ not_mute_H₀old ret₂_H₀old).trans rowX_a₂_H)).trans
        (rows₃_A₂c_self.symm.trans (rowsR_E_A₂c ⟨A₂c, refl_A₂c⟩).symm)))
    (by rw [grade_H₀old, grade_A₂c]; decide)
  have e1 : CellScheme.below.incl ⟨A₂c, memA₂c₃⟩ ⟨H₀old, hb⟩ = ⟨H₀old, memH₀old₃⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨A₂c, memA₂c₃⟩ ⟨A₂c, refl_A₂c⟩ = ⟨A₂c, memA₂c₃⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.trans (min_le_left _ _)

/-- **The replacement of the dead identity**: `z₂ ≤ min x₀ w`, an inequality only. -/
theorem A₂c_le_min_of_respectsR :
    q ⟨A₂c, memA₂c₃⟩ ≤ min (q ⟨H₀old, memH₀old₃⟩) (q ⟨ub₁, memub₁₃⟩) :=
  le_min (A₂c_le_H₀old_of_respectsR hq) (A₂c_le_ub₁_of_respectsR hq)

/-- **The bottom fibre of the repaired row at threshold four** (explicit, as the sources
`ω·2+3` at the old witnesses and `ω·2+4` at the separated cells sit one step apart in one
block): `min x₀ w = ⊥ → w = ⊥`. -/
theorem ub₁_eq_bot_of_min_botR (h : min (q ⟨H₀old, memH₀old₃⟩) (q ⟨ub₁, memub₁₃⟩) = ⊥) :
    q ⟨ub₁, memub₁₃⟩ = ⊥ := by
  obtain ⟨g, σ, hw, heq⟩ := TransformsTo.witness (hq.locality ⟨ub₁, memub₁₃⟩)
  have h0 : min (q ⟨H₀old, memH₀old₃⟩) (q ⟨ub₁, memub₁₃⟩) =
      min (σ (rowsR.E ub₁ ⟨H₀old, H₀old_below_ub₁⟩)) (g (D₂.grade H₀old)) :=
    heq ⟨H₀old, H₀old_below_ub₁⟩
  have hU : min (q ⟨ub₁, memub₁₃⟩) (q ⟨ub₁, memub₁₃⟩) =
      min (σ (rowsR.E ub₁ ⟨ub₁, refl_ub₁⟩)) (g (D₂.grade ub₁)) := heq ⟨ub₁, refl_ub₁⟩
  rw [h, rowsR_ub₁_H₀old, grade_H₀old] at h0
  rw [min_self, rowsR_ub₁_self, grade_ub₁] at hU
  rcases min_eq_bot.mp h0.symm with hσ | hg
  · have h5 := hw.clause5 (ofOrd (ω2 3)) 4 (by rw [hσ]; exact bot_le) 4 le_rfl
    rw [hσ, extVisibilityReplace_bot, evr_ω2_three_four] at h5
    rw [hU, h5]; exact min_eq_left bot_le
  · have hg3 : g 3 = ⊥ := le_bot_iff.mp ((hw.anti 1 3 (by decide)).trans hg.le)
    rw [hU, hg3]; exact min_eq_right bot_le

end ConstraintsR

/-- **The dead identity is really dead**: the bottom face's extension has `z₂ = ⊥` under
`min x₀ w = 3`. -/
theorem not_A₂c_eq_minR : ∃ q : D₂.below (Finset.univ, 3) → ExtOrd,
    RespectsSemanticsBelow rowsR (Finset.univ, 3) q ∧
    q ⟨A₂c, memA₂c₃⟩ ≠ min (q ⟨H₀old, memH₀old₃⟩) (q ⟨ub₁, memub₁₃⟩) := by
  refine ⟨bottomFull, bottomFull_respects, ?_⟩
  rw [bottomFull_A₂c, bottomFull_ub₁,
    bottomFull_of_high (d := ⟨H₀old, memH₀old₃⟩)
      (by change _ ≤ qM H₀old; rw [qM_H₀old]; exact ω2_ge 3), min_self]
  exact (ofOrd_ne_bot _).symm

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CoupledRepairSufficiency
section _Consolidated_003

/-! # The repaired semantics at grade three: exact probes, the admissible parameters, and the
two face sections

**The exact capped-probe laws** (`probe_orbit`, `probe_ordered`, `probe_fixed`,
`probe_bottom_orbit`, `label_of_probe_orbit`; after the research scout `CappedProbeLaws.lean`,
draft #319): in a row transformed onto the probes `min (p d) (p c)` of a controller `c` of
maximal grade with `p c` self-visible there, a source orbit `E e = replace (E d) k i` is an
**exact equation** on the capped probes for every `i ≤ k ≤ grade c`, sources order the probes,
fixed sources give self-visible probes, and bottom propagates along orbits at *every* threshold
(so the threshold-four obligation at a grade-three controller is never vacuous).  All from the
existing controller-capped witness `exists_cappedWitness`.

**Instantiated on the repaired rows** (`q` respecting `rowsR` on `(univ, 3)`): at `b₁`'s
controller, `z₁ = R₃ (min v w)` exactly (`A₁c_eq_R₃_min_of_respectsR`, the source `ω+1` reaching
the `a₁` cells' `ω+3`), `min v w` is fixed by the replacement `(3, 1)`
(`min_proper_ub₁_fixed_of_respectsR`, kept separately), and `min x₀ w` is grade-three
self-visible (`selfVis_min_H₀old_ub₁_of_respectsR`, the old witnesses' new source `ω·2+3` is).

**The admissible parameters** (`Legal₃`): legal grade-two parameters plus `z₁ ≤ z₂ ≤ x₀`,
`z₂ ≤ w ≤ H`, grade-three visibility of `z₁, z₂, w, min x₀ w`, the exact orbit, the fixing law,
and the two bottom couplings `z₁ = ⊥ → z₂ = ⊥`, `min x₀ w = ⊥ → w = ⊥`.  **The value shape**
(`Shape₃`): the seven parameters at the twelve named cells (the old level-two witness at
`min x₀ H`, the duplicates on their controllers), `⊥` at proper grade-two cells, `v` at proper
grade-one cells.

**Sufficiency** (`respects_of_shape₃`): admissible parameters in the value shape respect `rowsR`
on `(univ, 3)`.  Grades one and two are the grade-two sufficiency lemma; every grade-three row is
witnessed by one new shape, **the two-block strip** (`Witness.twoStrip`: `⊥` below `ω`; on the
block at `ω` the threshold-three orbit of `t` up to finite part three and a constant from four; on
the block at `ω·2` a constant up to three and another from four; the last constant beyond) — with
`t = min v z₁`, `min v z₂`, `min v w` at the `a₁`, `a₂`, `b₁` rows respectively, the orbit values
computed by the threshold-`K` orbit calculus `orbit_eq_K` and the block arithmetic at every block
(`blockIdx_eq`, `limitPart_of_block'`, `fp_le_of_block'`).  The one algebraic fact behind the
three instantiations: for any cap `a` between `z₁` and `w`, `R₃ (min v a) = z₁`
(`Legal₃.R₃_min_eq`; if `z₁ < v` then `z₁ = w`).  **No further condition appeared.**

**Necessity** (`shape_legal_of_respectsR`): every respecting labelling has the value shape with
admissible parameters — the characterization is an iff.

**The two face sections** (`faceA_extendsR`, `faceB_extendsR`): every labelling respecting
`rowsR` on the old face `({0,1,2}, 3)`, resp. the copy face `({1,2,3}, 3)`, extends to one
respecting it on `(univ, 3)`, by the explicit sections `(v, x, x, y, a, b, b)` (`sectA`) and
`(v, x, x, y, r, r, b)` with `r = R₃ (min v b)` (`sectB`), no block-specific constants; the face
constraints are read off the faces' own rows (`a₁old_le_a₂old'`, `a₂old_le_H₀old'`,
`a₂old_le_s₀old'`, `a₁old_eq_R₃_min'`, `fix_min_a₂old'`, `a₂old_eq_bot_of_a₁old'`,
`b₁new_le_H₀new'`, `b₁new_le_s₀new'`, `fix_min_b₁new'`).  These are the cap-`⊥` instances of the
two grade-three face obligations of `ProperToFullRLow`.

Not done: the capped lift (a nonbottom comparison cap `γ` and a second labelling `q`) — the
relative pasting rule of the research handoff — and hence the two face obligations in full and
bountifulness.  Construction-private.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-! ## The exact capped-probe laws (after the research scout `CappedProbeLaws.lean`) -/

section ProbeLaws

variable {D : Type*} {grade : D → ℕ} {E p : D → ExtOrd} {c : D}
  (hmax : ∀ d, grade d ≤ grade c) (hvis : SelfVis (grade c) (p c))
  (hloc : TransformsTo grade E (fun d => min (p d) (p c)))

include hmax hvis hloc

/-- **A source orbit is an exact equation on the capped probes**, at every threshold up to the
controller's grade. -/
theorem probe_orbit {d e : D} {k i : ℕ} (hk : k ≤ grade c) (hi : i ≤ k)
    (he : E e = extVisibilityReplace (E d) k i) :
    min (p e) (p c) = extVisibilityReplace (min (p d) (p c)) k i := by
  by_cases hb : p c = ⊥
  · rw [hb, min_eq_right bot_le, min_eq_right bot_le, extVisibilityReplace_bot]
  · obtain ⟨_, τ, _, _, _, _, _, _, _, hsrc, hcomm, _⟩ :=
      exists_cappedWitness grade E p c hmax hvis hb hloc
    rw [← hsrc e, he, hcomm _ k i hk hi, hsrc d]

/-- Capped probes are ordered like their sources. -/
theorem probe_ordered {d e : D} (he : E d ≤ E e) : min (p d) (p c) ≤ min (p e) (p c) := by
  by_cases hb : p c = ⊥
  · rw [hb, min_eq_right bot_le, min_eq_right bot_le]
  · obtain ⟨_, τ, _, _, _, hm, _, _, _, hsrc, _, _⟩ :=
      exists_cappedWitness grade E p c hmax hvis hb hloc
    rw [← hsrc d, ← hsrc e]
    exact hm he

/-- A fixed source gives a self-visible capped probe. -/
theorem probe_fixed {d : D} {k : ℕ} (hk : k ≤ grade c) (hd : SelfVis k (E d)) :
    SelfVis k (min (p d) (p c)) :=
  (probe_orbit hmax hvis hloc hk le_rfl hd.symm).symm

/-- **Bottom propagates along orbits at every threshold**, above the controller's grade too. -/
theorem probe_bottom_orbit {d e : D} {k i : ℕ} (hi : i ≤ k)
    (he : E e = extVisibilityReplace (E d) k i) (hd : min (p d) (p c) = ⊥) :
    min (p e) (p c) = ⊥ := by
  by_cases hb : p c = ⊥
  · rw [hb, min_eq_right bot_le]
  · obtain ⟨_, τ, _, _, _, _, _, _, _, hsrc, _, hprop⟩ :=
      exists_cappedWitness grade E p c hmax hvis hb hloc
    rw [← hsrc e, he]
    exact hprop _ ((hsrc d).trans hd) k i hi

/-- An orbit determines a label already below the cap. -/
theorem label_of_probe_orbit {d e : D} {k i : ℕ} (hk : k ≤ grade c) (hi : i ≤ k)
    (he : E e = extVisibilityReplace (E d) k i) (hle : p e ≤ p c) :
    p e = extVisibilityReplace (min (p d) (p c)) k i := by
  have h := probe_orbit hmax hvis hloc hk hi he
  rwa [min_eq_left hle] at h

end ProbeLaws

/-! ## Instantiation on the repaired rows -/

section Instances

theorem incl_ub₁_eq (d : D₂.below (Finset.univ, 3)) :
    CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨d.1, proper_below_ub₁ d⟩ = d := Subtype.ext rfl
theorem incl_ub₁_self :
    CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨ub₁, refl_ub₁⟩ = ⟨ub₁, memub₁₃⟩ := Subtype.ext rfl
theorem grade_le_grade_ub₁ (e : D₂.below (D₂.cell ub₁)) : D₂.grade e.1 ≤ D₂.grade ub₁ := by
  rw [grade_ub₁]; exact grade_le_below_ub₁ e

variable {q : D₂.below (Finset.univ, 3) → ExtOrd}
  (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q)
include hq

theorem selfVis_ub₁_of_respectsR : SelfVis 3 (q ⟨ub₁, memub₁₃⟩) := by
  have := (hq.orderly ⟨ub₁, memub₁₃⟩).symm
  change SelfVis (D₂.grade ub₁) _ at this
  rwa [grade_ub₁] at this

theorem selfVis_incl_ub₁ :
    SelfVis (D₂.grade ub₁) (q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨ub₁, refl_ub₁⟩)) := by
  rw [grade_ub₁, incl_ub₁_self]; exact selfVis_ub₁_of_respectsR hq

/-- **The exact orbit at the repaired row**: `z₁ = R₃ (min v w)`. -/
theorem A₁c_eq_R₃_min_of_respectsR (d : D₂.below (Finset.univ, 3)) (hp : IsProper d.1)
    (hg : D₂.grade d.1 = 1) :
    q ⟨A₁c, memA₁c₃⟩ = extVisibilityReplace (min (q d) (q ⟨ub₁, memub₁₃⟩)) 3 3 := by
  have h := label_of_probe_orbit (grade := fun e : D₂.below (D₂.cell ub₁) => D₂.grade e.1)
    (E := rowsR.E ub₁) (p := fun e => q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ e))
    (c := ⟨ub₁, refl_ub₁⟩) grade_le_grade_ub₁ (selfVis_incl_ub₁ hq)
    (hq.locality ⟨ub₁, memub₁₃⟩) (d := ⟨d.1, proper_below_ub₁ d⟩) (e := ⟨A₁c, A₁c_below_ub₁⟩)
    (k := 3) (i := 3) (by change 3 ≤ D₂.grade ub₁; rw [grade_ub₁]) le_rfl
    (by rw [rowsR_ub₁_A₁c, rowsR_E_ub₁ ⟨d.1, proper_below_ub₁ d⟩,
          qM_proper_one (not_mute₂_of_low le_rfl d) hp hg.le, v₀_orbit_three])
    (by change q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨A₁c, A₁c_below_ub₁⟩) ≤
          q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨ub₁, refl_ub₁⟩)
        rw [show CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨A₁c, A₁c_below_ub₁⟩ = ⟨A₁c, memA₁c₃⟩ from
          Subtype.ext rfl, incl_ub₁_self]
        exact (A₁c_le_A₂c_of_respectsR hq).trans (A₂c_le_ub₁_of_respectsR hq))
  change q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨A₁c, A₁c_below_ub₁⟩) =
    extVisibilityReplace (min (q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨d.1, proper_below_ub₁ d⟩))
      (q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨ub₁, refl_ub₁⟩))) 3 3 at h
  rwa [show CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨A₁c, A₁c_below_ub₁⟩ = ⟨A₁c, memA₁c₃⟩ from
    Subtype.ext rfl, incl_ub₁_eq, incl_ub₁_self] at h

/-- **The fixing law at the repaired row**: `min v w` is fixed by the replacement `(3, 1)`. -/
theorem min_proper_ub₁_fixed_of_respectsR (d : D₂.below (Finset.univ, 3)) (hp : IsProper d.1)
    (hg : D₂.grade d.1 = 1) :
    extVisibilityReplace (min (q d) (q ⟨ub₁, memub₁₃⟩)) 3 1 = min (q d) (q ⟨ub₁, memub₁₃⟩) := by
  have h := probe_orbit (grade := fun e : D₂.below (D₂.cell ub₁) => D₂.grade e.1)
    (E := rowsR.E ub₁) (p := fun e => q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ e))
    (c := ⟨ub₁, refl_ub₁⟩) grade_le_grade_ub₁ (selfVis_incl_ub₁ hq)
    (hq.locality ⟨ub₁, memub₁₃⟩) (d := ⟨d.1, proper_below_ub₁ d⟩) (e := ⟨d.1, proper_below_ub₁ d⟩)
    (k := 3) (i := 1) (by change 3 ≤ D₂.grade ub₁; rw [grade_ub₁]) (by decide)
    (by rw [rowsR_E_ub₁ ⟨d.1, proper_below_ub₁ d⟩,
          qM_proper_one (not_mute₂_of_low le_rfl d) hp hg.le, v₀_orbit_three_one])
  change min (q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨d.1, proper_below_ub₁ d⟩))
      (q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨ub₁, refl_ub₁⟩)) =
    extVisibilityReplace (min (q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨d.1, proper_below_ub₁ d⟩))
      (q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨ub₁, refl_ub₁⟩))) 3 1 at h
  rw [incl_ub₁_eq, incl_ub₁_self] at h
  exact h.symm

/-- **The old witnesses' capped probe is grade-three self-visible** (their new source `ω·2+3`
is). -/
theorem selfVis_min_H₀old_ub₁_of_respectsR :
    SelfVis 3 (min (q ⟨H₀old, memH₀old₃⟩) (q ⟨ub₁, memub₁₃⟩)) := by
  have h := probe_fixed (grade := fun e : D₂.below (D₂.cell ub₁) => D₂.grade e.1)
    (E := rowsR.E ub₁) (p := fun e => q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ e))
    (c := ⟨ub₁, refl_ub₁⟩) grade_le_grade_ub₁ (selfVis_incl_ub₁ hq)
    (hq.locality ⟨ub₁, memub₁₃⟩) (d := ⟨H₀old, H₀old_below_ub₁⟩) (k := 3)
    (by change 3 ≤ D₂.grade ub₁; rw [grade_ub₁])
    (by rw [rowsR_ub₁_H₀old]; exact selfVis_ω2 3 3 le_rfl)
  change SelfVis 3 (min (q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨H₀old, H₀old_below_ub₁⟩))
    (q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨ub₁, refl_ub₁⟩))) at h
  rwa [show CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨H₀old, H₀old_below_ub₁⟩ = ⟨H₀old, memH₀old₃⟩
    from Subtype.ext rfl, incl_ub₁_self] at h

end Instances

/-! ## Block arithmetic at every block, and the threshold-`K` orbit calculus -/

section Blocks

theorem blockIdx_eq (n : ℕ) {α : Ordinal.{0}} (h1 : ωn n ≤ α) (h2 : α < ωn (n + 1)) :
    blockIdx α = ((n : ℕ) : Ordinal) := by
  have hb1 : ((n : ℕ) : Ordinal) ≤ blockIdx α := by
    have := blockIdx_mono h1
    rwa [show ωn n = Ordinal.omega0 * ((n : ℕ) : Ordinal) + ((0 : ℕ) : Ordinal) by
      rw [Nat.cast_zero, add_zero], blockIdx_mul_add] at this
  have hb2 : blockIdx α < ((n + 1 : ℕ) : Ordinal) := by
    by_contra h
    rw [not_lt] at h
    have : ωn (n + 1) ≤ limitPart α := by
      rw [limitPart_eq_mul_blockIdx]; exact mul_le_mul_right h _
    exact absurd h2 (not_lt.mpr (this.trans (limitPart_le α)))
  have hb2' : blockIdx α < ((n : ℕ) : Ordinal) + 1 := by rw [← Nat.cast_add_one]; exact hb2
  exact le_antisymm (Order.lt_add_one_iff.mp hb2') hb1

theorem limitPart_of_block' (n : ℕ) {α : Ordinal.{0}} (h1 : ωn n ≤ α) (h2 : α < ωn (n + 1)) :
    limitPart α = ωn n := by
  rw [limitPart_eq_mul_blockIdx, blockIdx_eq n h1 h2]

theorem fp_le_of_block' (n : ℕ) {α β : Ordinal.{0}} (hα1 : ωn n ≤ α) (hα2 : α < ωn (n + 1))
    (hβ1 : ωn n ≤ β) (hβ2 : β < ωn (n + 1)) (h : α ≤ β) : finitePart α ≤ finitePart β := by
  have eα := decomposition α
  have eβ := decomposition β
  rw [limitPart_of_block' n hα1 hα2] at eα
  rw [limitPart_of_block' n hβ1 hβ2] at eβ
  rw [← eα, ← eβ] at h
  exact Nat.cast_le.mp ((add_le_add_iff_left _).mp h)

theorem ofOrd_of_block' (n : ℕ) {a : ExtOrd} (h1 : ofOrd (ωn n) ≤ a) (h2 : a < ofOrd (ωn (n + 1))) :
    ∃ α : Ordinal.{0}, a = ofOrd α ∧ ωn n ≤ α ∧ α < ωn (n + 1) := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · exact absurd h1 (not_ofOrd_le_bot _)
  · exact absurd h2 (not_lt.mpr le_top)
  · exact ⟨α, rfl, ofOrd_le_ofOrd.mp h1, ofOrd_lt_ofOrd.mp h2⟩

theorem ωn_succ (n : ℕ) : ωn (n + 1) = ωn n + Ordinal.omega0 := by
  change Ordinal.omega0 * ((n + 1 : ℕ) : Ordinal) = Ordinal.omega0 * ((n : ℕ) : Ordinal) + _
  rw [Nat.cast_add_one, mul_add_one]

theorem block_add_nat (n j : ℕ) : ωn n ≤ ωn n + (j : Ordinal) ∧ ωn n + (j : Ordinal) < ωn (n + 1) :=
  ⟨le_self_add, by rw [ωn_succ]; exact add_lt_add_right (Ordinal.natCast_lt_omega0 j) _⟩

theorem ωn_le_succ (n : ℕ) : ωn n ≤ ωn (n + 1) :=
  mul_le_mul_right (Nat.cast_le.mpr (Nat.le_succ n)) _

/-- Replacement inside a block stays in the block, with the expected finite part. -/
theorem visReplace_of_block' (n : ℕ) {α : Ordinal.{0}} (h1 : ωn n ≤ α) (h2 : α < ωn (n + 1))
    (k i : ℕ) :
    visibilityReplace α k i =
      ωn n + ((if finitePart α < k then i else finitePart α : ℕ) : Ordinal) := by
  rw [visReplace_eq, limitPart_of_block' n h1 h2]

theorem fp_ωn_add (n j : ℕ) : finitePart (ωn n + (j : Ordinal)) = j := finitePart_mul_add n j

/-- The orbit calculus at threshold `K`: for `k ≤ K`, `i ≤ k`. -/
theorem orbit_eq_K (K : ℕ) {m : ExtOrd} (hm : SelfVis 1 m) {j k i : ℕ} (hk : k ≤ K) (hi : i ≤ k) :
    extVisibilityReplace (extVisibilityReplace m K (min j K)) k i =
      extVisibilityReplace m K (min (if j < k then i else j) K) := by
  rcases ExtOrd.cases m with rfl | rfl | ⟨μ, rfl⟩
  · rw [extVisibilityReplace_bot, extVisibilityReplace_bot, extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top, extVisibilityReplace_top, extVisibilityReplace_top]
  · have h1 : 1 ≤ finitePart μ := selfVis_ofOrd_iff.mp hm
    rw [extVisibilityReplace_ofOrd, extVisibilityReplace_ofOrd, extVisibilityReplace_ofOrd,
      ofOrd_inj, visReplace_eq (visibilityReplace μ K (min j K)), limitPart_visibilityReplace,
      finitePart_visibilityReplace, visReplace_eq μ K]
    congr 1
    norm_cast
    split_ifs <;> omega

theorem evr_arg_mono_K (K : ℕ) (m : ExtOrd) {s s' : ℕ} (h : s ≤ s') :
    extVisibilityReplace m K s ≤ extVisibilityReplace m K s' := by
  rcases ExtOrd.cases m with rfl | rfl | ⟨μ, rfl⟩
  · rw [extVisibilityReplace_bot, extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top, extVisibilityReplace_top]
  · rw [extVisibilityReplace_ofOrd, extVisibilityReplace_ofOrd, ofOrd_le_ofOrd, visReplace_eq,
      visReplace_eq]
    split_ifs
    · exact add_le_add_right (Nat.cast_le.mpr h) _
    · exact le_rfl

theorem evr_fixed_of_ge {a : ExtOrd} {α : Ordinal.{0}} (ha : a = ofOrd α) {k i : ℕ}
    (h : k ≤ finitePart α) : extVisibilityReplace a k i = a := by
  rw [ha, extVisibilityReplace_ofOrd, ofOrd_inj, visReplace_eq, ite_eq_right (not_lt.mpr h),
    decomposition]

theorem R₃_eq_bot_iff (t : ExtOrd) : extVisibilityReplace t 3 3 = ⊥ ↔ t = ⊥ := by
  constructor
  · intro h; by_contra hne; exact extVisibilityReplace_ne_bot hne 3 3 h
  · rintro rfl; exact extVisibilityReplace_bot _ _

theorem fix₃₁_of_selfVis₃ {a : ExtOrd} (h : SelfVis 3 a) : extVisibilityReplace a 3 1 = a :=
  evr_eq_self_of_selfVis h 1

end Blocks

/-! ## The two-block strip witness at threshold three -/

section TwoStrip

open Classical in
/-- **The two-block strip**: `⊥` below `ω`; on the block at `ω`, the threshold-three orbit of `t`
up to finite part three and the constant `c₂` from finite part four; on the block at `ω·2`, the
constant `c₃` up to finite part three and `c₄` from four; `c₄` from `ω·3` on. -/
noncomputable def twoStripShifter (t c₂ c₃ c₄ : ExtOrd) : ExtOrd → ExtOrd := fun a =>
  if a = ⊥ then ⊥ else if a < ofOrd (ωn 1) then ⊥
  else if a < ofOrd (ωn 2) then (if fpE a ≤ 3 then extVisibilityReplace t 3 (fpE a) else c₂)
  else if a < ofOrd (ωn 3) then (if fpE a ≤ 3 then c₃ else c₄) else c₄

variable {t c₂ c₃ c₄ : ExtOrd}

theorem ts_bot : twoStripShifter t c₂ c₃ c₄ ⊥ = ⊥ := by
  classical
  unfold twoStripShifter; rw [ite_eq_left rfl]
theorem ts_of_lt_one {a : ExtOrd} (ha : a ≠ ⊥) (h : a < ofOrd (ωn 1)) :
    twoStripShifter t c₂ c₃ c₄ a = ⊥ := by
  classical
  unfold twoStripShifter; rw [ite_eq_right ha, ite_eq_left h]
theorem ts_of_block₁ {a : ExtOrd} (h1 : ofOrd (ωn 1) ≤ a) (h2 : a < ofOrd (ωn 2)) :
    twoStripShifter t c₂ c₃ c₄ a =
      if fpE a ≤ 3 then extVisibilityReplace t 3 (fpE a) else c₂ := by
  classical
  unfold twoStripShifter
  rw [ite_eq_right (fun hb => not_ofOrd_le_bot _ (hb ▸ h1)), ite_eq_right (not_lt.mpr h1),
    ite_eq_left h2]
theorem ts_of_block₂ {a : ExtOrd} (h1 : ofOrd (ωn 2) ≤ a) (h2 : a < ofOrd (ωn 3)) :
    twoStripShifter t c₂ c₃ c₄ a = if fpE a ≤ 3 then c₃ else c₄ := by
  classical
  unfold twoStripShifter
  have h1' : ofOrd (ωn 1) ≤ a := (ofOrd_le_ofOrd.mpr (ωn_le_succ 1)).trans h1
  rw [ite_eq_right (fun hb => not_ofOrd_le_bot _ (hb ▸ h1)), ite_eq_right (not_lt.mpr h1'),
    ite_eq_right (not_lt.mpr h1), ite_eq_left h2]
theorem ts_of_ge_three {a : ExtOrd} (h : ofOrd (ωn 3) ≤ a) : twoStripShifter t c₂ c₃ c₄ a = c₄ := by
  classical
  unfold twoStripShifter
  have h2 : ofOrd (ωn 2) ≤ a := (ofOrd_le_ofOrd.mpr (ωn_le_succ 2)).trans h
  have h1 : ofOrd (ωn 1) ≤ a := (ofOrd_le_ofOrd.mpr (ωn_le_succ 1)).trans h2
  rw [ite_eq_right (fun hb => not_ofOrd_le_bot _ (hb ▸ h1)), ite_eq_right (not_lt.mpr h1),
    ite_eq_right (not_lt.mpr h2), ite_eq_right (not_lt.mpr h)]

/-- The values at the ordinals `ω+j` and `ω·2+j`. -/
theorem ts_ω1 (j : ℕ) (hj : j ≤ 3) :
    twoStripShifter t c₂ c₃ c₄ (ofOrd (ωn 1 + j)) = extVisibilityReplace t 3 j := by
  rw [ts_of_block₁ (ofOrd_le_ofOrd.mpr (block_add_nat 1 j).1)
    (ofOrd_lt_ofOrd.mpr (block_add_nat 1 j).2), fpE_ofOrd, fp_ωn_add, ite_eq_left hj]
theorem ts_ω1_hi (j : ℕ) (hj : 4 ≤ j) : twoStripShifter t c₂ c₃ c₄ (ofOrd (ωn 1 + j)) = c₂ := by
  rw [ts_of_block₁ (ofOrd_le_ofOrd.mpr (block_add_nat 1 j).1)
    (ofOrd_lt_ofOrd.mpr (block_add_nat 1 j).2), fpE_ofOrd, fp_ωn_add, ite_eq_right (by omega)]
theorem ts_ω2 (j : ℕ) (hj : j ≤ 3) : twoStripShifter t c₂ c₃ c₄ (ofOrd (ωn 2 + j)) = c₃ := by
  rw [ts_of_block₂ (ofOrd_le_ofOrd.mpr (block_add_nat 2 j).1)
    (ofOrd_lt_ofOrd.mpr (block_add_nat 2 j).2), fpE_ofOrd, fp_ωn_add, ite_eq_left hj]
theorem ts_ω2_hi (j : ℕ) (hj : 4 ≤ j) : twoStripShifter t c₂ c₃ c₄ (ofOrd (ωn 2 + j)) = c₄ := by
  rw [ts_of_block₂ (ofOrd_le_ofOrd.mpr (block_add_nat 2 j).1)
    (ofOrd_lt_ofOrd.mpr (block_add_nat 2 j).2), fpE_ofOrd, fp_ωn_add, ite_eq_right (by omega)]

/-- The block-`ω` part is all `⊥` once `t = ⊥` and `c₂ = ⊥`. -/
theorem ts_block₁_bot (ht : t = ⊥) (hc₂ : c₂ = ⊥) {a : ExtOrd} (h1 : ofOrd (ωn 1) ≤ a)
    (h2 : a < ofOrd (ωn 2)) : twoStripShifter t c₂ c₃ c₄ a = ⊥ := by
  rw [ts_of_block₁ h1 h2, ht, hc₂, extVisibilityReplace_bot]
  split_ifs <;> rfl
theorem ts_block₂_bot (hc₃ : c₃ = ⊥) (hc₄ : c₄ = ⊥) {a : ExtOrd} (h1 : ofOrd (ωn 2) ≤ a)
    (h2 : a < ofOrd (ωn 3)) : twoStripShifter t c₂ c₃ c₄ a = ⊥ := by
  rw [ts_of_block₂ h1 h2, hc₃, hc₄]
  split_ifs <;> rfl

theorem ts_le_R₃ (a : ExtOrd) (h1 : ofOrd (ωn 1) ≤ a) (h2 : a < ofOrd (ωn 2)) (hlo : fpE a ≤ 3) :
    twoStripShifter t c₂ c₃ c₄ a ≤ extVisibilityReplace t 3 3 := by
  rw [ts_of_block₁ h1 h2, ite_eq_left hlo]; exact evr_arg_mono_K 3 t hlo

/-- **The two-block strip is a witness at threshold three.** -/
theorem Witness.twoStrip (ht : SelfVis 1 t) (hc₂ : SelfVis 3 c₂) (hc₃ : SelfVis 3 c₃)
    (hc₄ : SelfVis 3 c₄) (h12 : extVisibilityReplace t 3 3 ≤ c₂) (h23 : c₂ ≤ c₃) (h34 : c₃ ≤ c₄)
    (hb₁ : t = ⊥ → c₂ = ⊥) (hb₂ : c₃ = ⊥ → c₄ = ⊥) :
    Witness (gTop 3) (twoStripShifter t c₂ c₃ c₄) where
  anti := (witness_id 3).anti
  vis := (witness_id 3).vis
  bot := ts_bot
  mono := by
    intro a b hab
    by_cases ha : a = ⊥
    · rw [ha, ts_bot]; exact bot_le
    have hb : b ≠ ⊥ := fun hb => ha (le_bot_iff.mp (hb ▸ hab))
    by_cases ha1 : a < ofOrd (ωn 1)
    · rw [ts_of_lt_one ha ha1]; exact bot_le
    have ha1' : ofOrd (ωn 1) ≤ a := not_lt.mp ha1
    have hb1' : ofOrd (ωn 1) ≤ b := ha1'.trans hab
    -- the value at `b` bounds `c₄`, at `a` in a lower region is below every later value
    have hbound : ∀ x, ofOrd (ωn 1) ≤ x → twoStripShifter t c₂ c₃ c₄ x ≤ c₄ := by
      intro x hx1
      by_cases hx2 : x < ofOrd (ωn 2)
      · rw [ts_of_block₁ hx1 hx2]
        split_ifs with hlo
        · exact ((evr_arg_mono_K 3 t hlo).trans h12).trans (h23.trans h34)
        · exact h23.trans h34
      by_cases hx3 : x < ofOrd (ωn 3)
      · rw [ts_of_block₂ (not_lt.mp hx2) hx3]
        split_ifs
        · exact h34
        · exact le_rfl
      · rw [ts_of_ge_three (not_lt.mp hx3)]
    by_cases ha2 : a < ofOrd (ωn 2)
    · obtain ⟨α, rfl, hα1, hα2⟩ := ofOrd_of_block' 1 ha1' ha2
      by_cases hb2 : b < ofOrd (ωn 2)
      · obtain ⟨β, rfl, hβ1, hβ2⟩ := ofOrd_of_block' 1 hb1' hb2
        have hfp := fp_le_of_block' 1 hα1 hα2 hβ1 hβ2 (ofOrd_le_ofOrd.mp hab)
        rw [ts_of_block₁ ha1' ha2, ts_of_block₁ hb1' hb2, fpE_ofOrd, fpE_ofOrd]
        by_cases hlo : finitePart β ≤ 3
        · rw [ite_eq_left hlo, ite_eq_left (hfp.trans hlo)]; exact evr_arg_mono_K 3 t hfp
        · rw [ite_eq_right hlo]
          split_ifs with hlo'
          · exact (evr_arg_mono_K 3 t hlo').trans h12
          · exact le_rfl
      · -- `b` in a later block: `a`'s value is at most `c₂`
        have hac : twoStripShifter t c₂ c₃ c₄ (ofOrd α) ≤ c₂ := by
          rw [ts_of_block₁ ha1' ha2]
          split_ifs with hlo
          · exact (evr_arg_mono_K 3 t hlo).trans h12
          · exact le_rfl
        by_cases hb3 : b < ofOrd (ωn 3)
        · rw [ts_of_block₂ (not_lt.mp hb2) hb3]
          split_ifs
          · exact hac.trans h23
          · exact hac.trans (h23.trans h34)
        · rw [ts_of_ge_three (not_lt.mp hb3)]; exact hac.trans (h23.trans h34)
    · have ha2' : ofOrd (ωn 2) ≤ a := not_lt.mp ha2
      have hb2' : ofOrd (ωn 2) ≤ b := ha2'.trans hab
      by_cases ha3 : a < ofOrd (ωn 3)
      · obtain ⟨α, rfl, hα2, hα3⟩ := ofOrd_of_block' 2 ha2' ha3
        by_cases hb3 : b < ofOrd (ωn 3)
        · obtain ⟨β, rfl, hβ2, hβ3⟩ := ofOrd_of_block' 2 hb2' hb3
          have hfp := fp_le_of_block' 2 hα2 hα3 hβ2 hβ3 (ofOrd_le_ofOrd.mp hab)
          rw [ts_of_block₂ ha2' ha3, ts_of_block₂ hb2' hb3, fpE_ofOrd, fpE_ofOrd]
          by_cases hlo : finitePart β ≤ 3
          · rw [ite_eq_left hlo, ite_eq_left (hfp.trans hlo)]
          · rw [ite_eq_right hlo]
            split_ifs
            · exact h34
            · exact le_rfl
        · rw [ts_of_ge_three (not_lt.mp hb3), ts_of_block₂ ha2' ha3]
          split_ifs
          · exact h34
          · exact le_rfl
      · have ha3' : ofOrd (ωn 3) ≤ a := not_lt.mp ha3
        rw [ts_of_ge_three ha3', ts_of_ge_three (ha3'.trans hab)]
  clause5 := by
    intro α k hk i hi
    by_cases hα : α = ⊥
    · rw [hα, ts_bot, extVisibilityReplace_bot, ts_bot]
    have hα' : extVisibilityReplace α k i ≠ ⊥ := extVisibilityReplace_ne_bot hα k i
    by_cases h1 : α < ofOrd (ωn 1)
    · rw [ts_of_lt_one hα h1, ts_of_lt_one hα' (evr_lt_limit h1 k i), extVisibilityReplace_bot]
    have h1' : ofOrd (ωn 1) ≤ α := not_lt.mp h1
    by_cases hkK : k ≤ 3
    · by_cases h2 : α < ofOrd (ωn 2)
      · obtain ⟨a, rfl, ha1, ha2⟩ := ofOrd_of_block' 1 h1' h2
        rw [ts_of_block₁ h1' h2, fpE_ofOrd,
          ts_of_block₁ (evr_ge_limit h1' k i) (evr_lt_limit h2 k i), extVisibilityReplace_ofOrd,
          fpE_ofOrd, finitePart_visibilityReplace]
        by_cases hlo : finitePart a ≤ 3
        · rw [ite_eq_left hlo, ite_eq_left (by split_ifs <;> omega)]
          have := orbit_eq_K 3 ht (j := finitePart a) hkK hi
          rw [min_eq_left hlo, min_eq_left (by split_ifs <;> omega)] at this
          exact this.symm
        · rw [ite_eq_right hlo, ite_eq_right (by split_ifs <;> omega),
            evr_eq_self_of_selfVis (hc₂.mono hkK)]
      · have h2' : ofOrd (ωn 2) ≤ α := not_lt.mp h2
        by_cases h3 : α < ofOrd (ωn 3)
        · obtain ⟨a, rfl, ha2, ha3⟩ := ofOrd_of_block' 2 h2' h3
          rw [ts_of_block₂ h2' h3, fpE_ofOrd,
            ts_of_block₂ (evr_ge_limit h2' k i) (evr_lt_limit h3 k i), extVisibilityReplace_ofOrd,
            fpE_ofOrd, finitePart_visibilityReplace]
          by_cases hlo : finitePart a ≤ 3
          · rw [ite_eq_left hlo, ite_eq_left (by split_ifs <;> omega),
              evr_eq_self_of_selfVis (hc₃.mono hkK)]
          · rw [ite_eq_right hlo, ite_eq_right (by split_ifs <;> omega),
              evr_eq_self_of_selfVis (hc₄.mono hkK)]
        · have h3' : ofOrd (ωn 3) ≤ α := not_lt.mp h3
          rw [ts_of_ge_three h3', ts_of_ge_three (evr_ge_limit h3' k i),
            evr_eq_self_of_selfVis (hc₄.mono hkK)]
    · rw [gTop_of_gt (by omega)] at hk
      have hσ := le_bot_iff.mp hk
      by_cases h2 : α < ofOrd (ωn 2)
      · -- the block at `ω`: bottom there forces `t = ⊥` and `c₂ = ⊥`
        have hboth : t = ⊥ ∧ c₂ = ⊥ := by
          rw [ts_of_block₁ h1' h2] at hσ
          split_ifs at hσ with hlo
          · have ht0 : t = ⊥ := by
              by_contra hne; exact extVisibilityReplace_ne_bot hne 3 _ hσ
            exact ⟨ht0, hb₁ ht0⟩
          · have ht0 : t = ⊥ := (R₃_eq_bot_iff t).mp (le_bot_iff.mp (h12.trans hσ.le))
            exact ⟨ht0, hσ⟩
        rw [ts_block₁_bot hboth.1 hboth.2 (evr_ge_limit h1' k i) (evr_lt_limit h2 k i),
          ts_block₁_bot hboth.1 hboth.2 h1' h2, extVisibilityReplace_bot]
      · have h2' : ofOrd (ωn 2) ≤ α := not_lt.mp h2
        by_cases h3 : α < ofOrd (ωn 3)
        · have hboth : c₃ = ⊥ ∧ c₄ = ⊥ := by
            rw [ts_of_block₂ h2' h3] at hσ
            split_ifs at hσ
            · exact ⟨hσ, hb₂ hσ⟩
            · exact ⟨le_bot_iff.mp (h34.trans hσ.le), hσ⟩
          rw [ts_block₂_bot hboth.1 hboth.2 (evr_ge_limit h2' k i) (evr_lt_limit h3 k i),
            ts_block₂_bot hboth.1 hboth.2 h2' h3, extVisibilityReplace_bot]
        · have h3' : ofOrd (ωn 3) ≤ α := not_lt.mp h3
          rw [ts_of_ge_three h3'] at hσ
          rw [ts_of_ge_three (evr_ge_limit h3' k i), ts_of_ge_three h3', hσ,
            extVisibilityReplace_bot]

/-! ### The strip at the actual sources -/

theorem ω1j_eq (j : ℕ) : ω1j j = ωn 1 + j := rfl
theorem ω2_eq (j : ℕ) : ω2 j = ωn 2 + j := rfl

theorem ts_v₀ : twoStripShifter t c₂ c₃ c₄ v₀ = extVisibilityReplace t 3 1 := by
  rw [v₀_num, ω1j_eq]; exact ts_ω1 1 (by decide)
theorem ts_η₁ : twoStripShifter t c₂ c₃ c₄ η₁ = extVisibilityReplace t 3 3 := by
  rw [η₁_num, ω1j_eq]; exact ts_ω1 3 le_rfl
theorem ts_γ₀ : twoStripShifter t c₂ c₃ c₄ γ₀ = c₂ := by
  rw [γ₀_num', ω1j_eq]; exact ts_ω1_hi 4 le_rfl
theorem ts_ω2_three : twoStripShifter t c₂ c₃ c₄ (ofOrd (ω2 3)) = c₃ := by
  rw [ω2_eq]; exact ts_ω2 3 le_rfl
theorem ts_ω2_four : twoStripShifter t c₂ c₃ c₄ (ofOrd (ω2 4)) = c₄ := by
  rw [ω2_eq]; exact ts_ω2_hi 4 le_rfl
theorem ts_γ₁ : twoStripShifter t c₂ c₃ c₄ γ₁ = c₃ := by rw [γ₁_num]; exact ts_ω2_three

end TwoStrip

/-! ## The admissible parameters and the sufficiency theorem -/

section Sufficiency

theorem memH₀new₃ : GradedLe (D₂.cell H₀new) (Finset.univ, 3) := memB (by decide)
theorem memU_H₃ : GradedLe (D₂.cell U_H) (Finset.univ, 3) := by
  rw [cell_U_H]; exact ⟨Finset.subset_univ _, by decide⟩
theorem mems₀old₃ : GradedLe (D₂.cell s₀old) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, by change D₂.grade s₀old ≤ 3; rw [grade_s₀old]; decide⟩
theorem mems₀new₃ : GradedLe (D₂.cell s₀new) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, by change D₂.grade s₀new ≤ 3; rw [grade_s₀new]; decide⟩

/-- **The admissible grade-three parameters** over legal grade-two ones: the caps ordered below
the old occurrence and the high label, the high label below the grade-two controller, grade-three
visibility of the caps, the high label and `min x₀ w`, the exact orbit `z₁ = R₃ (min vP w)`, the
fixing law at `(3, 1)`, and the two bottom couplings. -/
structure Legal₃ (vP x₀ x₁ H z₁ z₂ w : ExtOrd) : Prop where
  two : Legal₂ vP x₀ x₁ H
  z12 : z₁ ≤ z₂
  z2x : z₂ ≤ x₀
  z2w : z₂ ≤ w
  wH : w ≤ H
  vis1 : SelfVis 3 z₁
  vis2 : SelfVis 3 z₂
  visw : SelfVis 3 w
  vismin : SelfVis 3 (min x₀ w)
  orbit : z₁ = extVisibilityReplace (min vP w) 3 3
  fix : extVisibilityReplace (min vP w) 3 1 = min vP w
  coup₃ : z₁ = ⊥ → z₂ = ⊥
  coup₄ : min x₀ w = ⊥ → w = ⊥

namespace Legal₃

variable {vP x₀ x₁ H z₁ z₂ w : ExtOrd} (L : Legal₃ vP x₀ x₁ H z₁ z₂ w)
include L

theorem z1w : z₁ ≤ w := L.z12.trans L.z2w
theorem z1x : z₁ ≤ x₀ := L.z12.trans L.z2x
theorem z2m : z₂ ≤ min x₀ w := le_min L.z2x L.z2w
theorem wx₁ : w ≤ x₁ := L.wH.trans L.two.Hle
theorem z1_le_minxH : z₁ ≤ min x₀ H := le_min L.z1x (L.z1w.trans L.wH)
theorem z2_le_minxH : z₂ ≤ min x₀ H := le_min L.z2x (L.z2w.trans L.wH)
theorem min_minxH_w : min (min x₀ H) w = min x₀ w := by
  rw [min_assoc, min_eq_right L.wH]

/-- With `z₁ < vP`, the lowest cap equals the high label. -/
theorem z1_eq_w_of_lt (h : z₁ < vP) : z₁ = w := by
  rcases le_or_gt vP w with hvw | hwv
  · exfalso
    have := L.orbit
    rw [min_eq_left hvw] at this
    exact absurd (this ▸ le_extVisibilityReplace_self vP 3) (not_le.mpr h)
  · have := L.orbit
    rw [min_eq_right hwv.le, evr_eq_self_of_selfVis L.visw] at this
    exact this

/-- **The orbit at any cap between the lowest and the high label** reads the lowest cap. -/
theorem R₃_min_eq {a : ExtOrd} (h1 : z₁ ≤ a) (h2 : a ≤ w) :
    extVisibilityReplace (min vP a) 3 3 = z₁ := by
  rcases le_or_gt vP z₁ with hv | hv
  · rw [min_eq_left (hv.trans h1), L.orbit, min_eq_left (hv.trans L.z1w)]
  · have hw := L.z1_eq_w_of_lt hv
    have ha' : a = z₁ := le_antisymm (hw ▸ h2) h1
    rw [ha', min_eq_right hv.le, evr_eq_self_of_selfVis L.vis1]

theorem fix_min_eq {a : ExtOrd} (h1 : z₁ ≤ a) (h2 : a ≤ w) :
    extVisibilityReplace (min vP a) 3 1 = min vP a := by
  rcases le_or_gt vP z₁ with hv | hv
  · rw [min_eq_left (hv.trans h1)]
    have := L.fix
    rwa [min_eq_left (hv.trans L.z1w)] at this
  · have hw := L.z1_eq_w_of_lt hv
    have ha' : a = z₁ := le_antisymm (hw ▸ h2) h1
    rw [ha', min_eq_right hv.le]
    exact fix₃₁_of_selfVis₃ L.vis1

theorem selfVis₁_min {a : ExtOrd} (ha : SelfVis 3 a) : SelfVis 1 (min vP a) :=
  selfVis_min' L.two.visP (ha.mono (by omega))

theorem R₃_min_eq_bot {a : ExtOrd} (h : min vP a = ⊥) (h1 : z₁ ≤ a) (h2 : a ≤ w) : z₁ = ⊥ := by
  rw [← L.R₃_min_eq h1 h2, h, extVisibilityReplace_bot]

theorem R₃_t_eq : extVisibilityReplace (min vP w) 3 3 = z₁ := L.orbit.symm
theorem selfVis₁_t : SelfVis 1 (min vP w) := L.selfVis₁_min L.visw
theorem z2_eq_bot_of_t (h : min vP w = ⊥) : z₂ = ⊥ :=
  L.coup₃ (by rw [L.orbit, h, extVisibilityReplace_bot])

end Legal₃

/-- **The value shape** of a grade-three labelling. -/
structure Shape₃ (r : D₂.below (Finset.univ, 3) → ExtOrd) (vP x₀ x₁ H z₁ z₂ w : ExtOrd) : Prop where
  at_H₀old : r ⟨H₀old, memH₀old₃⟩ = x₀
  at_H₀new : r ⟨H₀new, memH₀new₃⟩ = x₁
  at_U_H : r ⟨U_H, memU_H₃⟩ = x₁
  at_s₀old : r ⟨s₀old, mems₀old₃⟩ = min x₀ H
  at_s₀new : r ⟨s₀new, mems₀new₃⟩ = H
  at_U_S : r ⟨U_S, memU_S₃⟩ = H
  at_a₁old : r ⟨a₁old, mema₁old₃⟩ = z₁
  at_A₁c : r ⟨A₁c, memA₁c₃⟩ = z₁
  at_a₂old : r ⟨a₂old, mema₂old₃⟩ = z₂
  at_A₂c : r ⟨A₂c, memA₂c₃⟩ = z₂
  at_b₁new : r ⟨b₁new, memb₁new₃⟩ = w
  at_ub₁ : r ⟨ub₁, memub₁₃⟩ = w
  at_proper : ∀ d : D₂.below (Finset.univ, 3), IsProper d.1 →
    r d = if D₂.grade d.1 = 2 then ⊥ else vP

theorem Shape₃.two {r : D₂.below (Finset.univ, 3) → ExtOrd} {vP x₀ x₁ H z₁ z₂ w : ExtOrd}
    (S : Shape₃ r vP x₀ x₁ H z₁ z₂ w) :
    Shape₂ (fun d => r (CellScheme.below.mono h₂₃ d)) vP x₀ x₁ H where
  at_H₀old := S.at_H₀old
  at_H₀new := S.at_H₀new
  at_U_H := S.at_U_H
  at_s₀old := S.at_s₀old
  at_s₀new := S.at_s₀new
  at_U_S := S.at_U_S
  at_proper d hd := S.at_proper (CellScheme.below.mono h₂₃ d) hd

/-- Below an old cap: the old witnesses, the two old caps, or a proper cell. -/
theorem below_Aold_cases {d : Cell D₂} (hd : ¬ mute₂ d)
    (h : GradedLe (D₂.cell d) (({0, 1, 2} : Finset (Fin 4)), 3)) :
    d = H₀old ∨ d = s₀old ∨ d = a₁old ∨ d = a₂old ∨ IsProper d := by
  have hs : D₂.scope d ⊆ ({0, 1, 2} : Finset (Fin 4)) := h.1
  have h3 : (3 : Fin 4) ∉ D₂.scope d := fun h3 => by
    have := hs h3; revert this; decide
  by_cases hg : D₂.grade d = 3
  · rcases three_cases hd hg with e | e | e | e | e | e
    · exact Or.inr (Or.inr (Or.inl e))
    · exact Or.inr (Or.inr (Or.inr (Or.inl e)))
    · exact absurd (e ▸ three_mem_scope_b₁new) h3
    · exact absurd (e ▸ three_mem_scope_A₁c) h3
    · exact absurd (e ▸ three_mem_scope_A₂c) h3
    · exact absurd (e ▸ three_mem_scope_ub₁) h3
  · have hg2 : D₂.grade d ≤ 2 := by have := h.2; change D₂.grade d ≤ 3 at this; omega
    rcases two_cases hd hg2 with e | e | e | e | e | e | ⟨e, -⟩ | ⟨e, -⟩
    · exact Or.inl e
    · exact absurd (e ▸ three_mem_scope_H₀new) h3
    · exact absurd (e ▸ three_mem_scope_U_H) h3
    · exact Or.inr (Or.inl e)
    · exact absurd (e ▸ three_mem_scope_s₀new) h3
    · exact absurd (e ▸ three_mem_scope_U_S) h3
    · exact Or.inr (Or.inr (Or.inr (Or.inr e)))
    · exact Or.inr (Or.inr (Or.inr (Or.inr e)))

theorem aFace_a₁old : AFace a₁old := aFace_castAdd _
theorem aFace_a₂old : AFace a₂old := aFace_castAdd _

/-- The rows of the `a₁` cells and of `A₁c` at a proper cell. -/
theorem rowX_a₁_proper {d : Cell D₂} (hd : ¬ mute₂ d) (hp : IsProper d) :
    pull a₁X d = if D₂.grade d = 2 then ⊥ else v₀ := by
  obtain ⟨c, hc⟩ := hp
  rw [pull_of_not_mute _ hd, hc, rowX_a₁_inl]
  by_cases hg : D₂.grade d = 2
  · rw [ite_eq_left hg, t₀_F_bot (by rw [gradeP_le_of_proper hd hc]; exact hg)]
  · rw [ite_eq_right hg, t₀_F_v₀ (by
      have := c.gradeP_le_two; rw [gradeP_le_of_proper hd hc] at this ⊢; omega)]
theorem rowX_a₂_proper {d : Cell D₂} (hd : ¬ mute₂ d) (hp : IsProper d) :
    pull a₂X d = if D₂.grade d = 2 then ⊥ else v₀ := by
  obtain ⟨c, hc⟩ := hp
  rw [pull_of_not_mute _ hd, hc, rowX_a₂_inl]
  by_cases hg : D₂.grade d = 2
  · rw [ite_eq_left hg, t₀_F_bot (by rw [gradeP_le_of_proper hd hc]; exact hg)]
  · rw [ite_eq_right hg, t₀_F_v₀ (by
      have := c.gradeP_le_two; rw [gradeP_le_of_proper hd hc] at this ⊢; omega)]
theorem qM_proper' {d : Cell D₂} (hd : ¬ mute₂ d) (hp : IsProper d) :
    qM d = if D₂.grade d = 2 then ⊥ else v₀ := by
  obtain ⟨c, hc⟩ := hp
  rw [qM_of_proper hd hc]
  by_cases hg : D₂.grade d = 2
  · rw [ite_eq_left hg, t₀_F_bot (by rw [gradeP_le_of_proper hd hc]; exact hg)]
  · rw [ite_eq_right hg, t₀_F_v₀ (by
      have := c.gradeP_le_two; rw [gradeP_le_of_proper hd hc] at this ⊢; omega)]

/-- The proper source and its two-strip value, against the shaped target. -/
theorem ts_proper_target {t c₂ c₃ c₄ vP a : ExtOrd} (hfix : extVisibilityReplace t 3 1 = t)
    (ht : t = min vP a) (g : ℕ) :
    twoStripShifter t c₂ c₃ c₄ (if g = 2 then ⊥ else v₀) = min (if g = 2 then ⊥ else vP) a := by
  split_ifs
  · rw [ts_bot, min_eq_left bot_le]
  · rw [ts_v₀, hfix, ht]

end Sufficiency

/-! ## The sufficiency theorem -/

section SufficiencyProof

theorem rowsR_E_b₁new' (d : D₂.below (D₂.cell b₁new)) : rowsR.E b₁new d = pull b₁X d.1 := by
  have hB : BFace b₁new := copyB_mem _
  rw [rowsR_E_of_B hB d, rows₂_E_eq_pull not_mute_b₁new, ret₂_b₁new, Equiv.symm_apply_apply]
theorem rowX_b₁_proper {d : Cell D₂} (hd : ¬ mute₂ d) (hp : IsProper d) :
    pull b₁X d = if D₂.grade d = 2 then ⊥ else v₀ := by
  obtain ⟨c, hc⟩ := hp
  rw [pull_of_not_mute _ hd, hc, rowX_b₁_inl]
  by_cases hg : D₂.grade d = 2
  · rw [ite_eq_left hg, t₀_F_bot (by rw [gradeP_le_of_proper hd hc]; exact hg)]
  · rw [ite_eq_right hg, t₀_F_v₀ (by
      have := c.gradeP_le_two; rw [gradeP_le_of_proper hd hc] at this ⊢; omega)]
theorem rowsR_E_A₁c' (d : D₂.below (D₂.cell A₁c)) : rowsR.E A₁c d = pull a₁X d.1 :=
  (rowsR_E_A₁c d).trans (E₃_A₁c d)
theorem rowsR_E_A₂c' (d : D₂.below (D₂.cell A₂c)) : rowsR.E A₂c d = pull a₂X d.1 :=
  (rowsR_E_A₂c d).trans (E₃_A₂c d)
theorem rowsR_E_a₁old' (d : D₂.below (D₂.cell a₁old)) : rowsR.E a₁old d = pull a₁X d.1 :=
  (rowsR_E_a₁old d).trans (rows₃_a₁old_eq d)
theorem rowsR_E_a₂old' (d : D₂.below (D₂.cell a₂old)) : rowsR.E a₂old d = pull a₂X d.1 := by
  have hA : AFace a₂old := aFace_castAdd _
  rw [rowsR_E_of_A hA d, rows₂_a₂old_eq]

theorem below_a₁old_mem (d : D₂.below (D₂.cell a₁old)) :
    GradedLe (D₂.cell d.1) (({0, 1, 2} : Finset (Fin 4)), 3) :=
  d.2.trans (by rw [cell_a₁old]; exact GradedLe.refl _)
theorem below_a₂old_mem (d : D₂.below (D₂.cell a₂old)) :
    GradedLe (D₂.cell d.1) (({0, 1, 2} : Finset (Fin 4)), 3) :=
  d.2.trans (by rw [cell_a₂old]; exact GradedLe.refl _)
theorem below_full₃_mem {X : Cell D₂} (hX : D₂.cell X = (Finset.univ, 3))
    (d : D₂.below (D₂.cell X)) : GradedLe (D₂.cell d.1) (Finset.univ, 3) :=
  d.2.trans (by rw [hX]; exact GradedLe.refl _)

/-- **Sufficiency**: admissible parameters in the value shape give a labelling respecting the
repaired semantics on the full grade-three lower set. -/
theorem respects_of_shape₃ {r : D₂.below (Finset.univ, 3) → ExtOrd} {vP x₀ x₁ H z₁ z₂ w : ExtOrd}
    (L : Legal₃ vP x₀ x₁ H z₁ z₂ w) (S : Shape₃ r vP x₀ x₁ H z₁ z₂ w) :
    RespectsSemanticsBelow rowsR (Finset.univ, 3) r := by
  have hr₂ : RespectsSemanticsBelow rows₃ (Finset.univ, 2)
      (fun d => r (CellScheme.below.mono h₂₃ d)) := respects_of_shape₂ L.two S.two
  have hnm : ∀ d : D₂.below (Finset.univ, 3), ¬ mute₂ d.1 := fun d => not_mute₂_of_low le_rfl d
  -- the witnesses
  have wA₁ : Witness (gTop 3) (twoStripShifter (min vP z₁) z₁ z₁ z₁) :=
    Witness.twoStrip (L.selfVis₁_min L.vis1) L.vis1 L.vis1 L.vis1 (L.R₃_min_eq le_rfl L.z1w).le
      le_rfl le_rfl (fun h => L.R₃_min_eq_bot h le_rfl L.z1w) id
  have wA₂ : Witness (gTop 3) (twoStripShifter (min vP z₂) z₂ z₂ z₂) :=
    Witness.twoStrip (L.selfVis₁_min L.vis2) L.vis2 L.vis2 L.vis2
      ((L.R₃_min_eq L.z12 L.z2w).trans_le L.z12) le_rfl le_rfl
      (fun h => L.coup₃ (L.R₃_min_eq_bot h L.z12 L.z2w)) id
  have wB : Witness (gTop 3) (twoStripShifter (min vP w) z₁ w w) :=
    Witness.twoStrip L.selfVis₁_t L.vis1 L.visw L.visw L.R₃_t_eq.le L.z1w le_rfl
      (fun h => by rw [L.orbit, h, extVisibilityReplace_bot]) id
  have wU : Witness (gTop 3) (twoStripShifter (min vP w) z₂ (min x₀ w) w) :=
    Witness.twoStrip L.selfVis₁_t L.vis2 L.vismin L.visw (L.R₃_t_eq.trans_le L.z12) L.z2m
      (min_le_right _ _) L.z2_eq_bot_of_t L.coup₄
  have hR₁ : extVisibilityReplace (min vP z₁) 3 3 = z₁ := L.R₃_min_eq le_rfl L.z1w
  have hR₂ : extVisibilityReplace (min vP z₂) 3 3 = z₁ := L.R₃_min_eq L.z12 L.z2w
  have hF₁ := L.fix_min_eq le_rfl L.z1w
  have hF₂ := L.fix_min_eq L.z12 L.z2w
  -- every grade-three label is at most the high label
  have hle_w : ∀ d : D₂.below (Finset.univ, 3), D₂.grade d.1 = 3 → r d ≤ w := by
    intro d hg
    rcases three_cases (hnm d) hg with h | h | h | h | h | h
    · rw [show d = ⟨a₁old, mema₁old₃⟩ from Subtype.ext h, S.at_a₁old]; exact L.z1w
    · rw [show d = ⟨a₂old, mema₂old₃⟩ from Subtype.ext h, S.at_a₂old]; exact L.z2w
    · rw [show d = ⟨b₁new, memb₁new₃⟩ from Subtype.ext h, S.at_b₁new]
    · rw [show d = ⟨A₁c, memA₁c₃⟩ from Subtype.ext h, S.at_A₁c]; exact L.z1w
    · rw [show d = ⟨A₂c, memA₂c₃⟩ from Subtype.ext h, S.at_A₂c]; exact L.z2w
    · rw [show d = ⟨ub₁, memub₁₃⟩ from Subtype.ext h, S.at_ub₁]
  refine ⟨?_, ?_, ?_⟩
  · -- orderly
    intro d
    change r d = extVisibilityReplace (r d) (D₂.grade d.1) (D₂.grade d.1)
    by_cases hg3 : D₂.grade d.1 = 3
    · rw [hg3]
      rcases three_cases (hnm d) hg3 with h | h | h | h | h | h
      · rw [show d = ⟨a₁old, mema₁old₃⟩ from Subtype.ext h, S.at_a₁old]; exact L.vis1.symm
      · rw [show d = ⟨a₂old, mema₂old₃⟩ from Subtype.ext h, S.at_a₂old]; exact L.vis2.symm
      · rw [show d = ⟨b₁new, memb₁new₃⟩ from Subtype.ext h, S.at_b₁new]; exact L.visw.symm
      · rw [show d = ⟨A₁c, memA₁c₃⟩ from Subtype.ext h, S.at_A₁c]; exact L.vis1.symm
      · rw [show d = ⟨A₂c, memA₂c₃⟩ from Subtype.ext h, S.at_A₂c]; exact L.vis2.symm
      · rw [show d = ⟨ub₁, memub₁₃⟩ from Subtype.ext h, S.at_ub₁]; exact L.visw.symm
    · have hg2 : D₂.grade d.1 ≤ 2 := by have := d.2.2; change D₂.grade d.1 ≤ 3 at this; omega
      have := hr₂.orderly ⟨d.1, ⟨Finset.subset_univ _, hg2⟩⟩
      rwa [show CellScheme.below.mono h₂₃ ⟨d.1, ⟨Finset.subset_univ _, hg2⟩⟩ = d from
        Subtype.ext rfl] at this
  · -- locality
    intro Sig
    obtain ⟨x, hx⟩ := Sig
    have hnx : ¬ mute₂ x := hnm ⟨x, hx⟩
    by_cases hg3 : D₂.grade x = 3
    · rcases three_cases hnx hg3 with rfl | rfl | rfl | rfl | rfl | rfl
      · -- the old cap `a₁`
        refine wA₁.transformsTo fun d => ?_
        rw [gTop_of_le (K := 3) (k := D₂.grade d.1) (d.2.2.trans grade_a₁old.le),
          min_eq_left le_top]
        change min (r (CellScheme.below.incl ⟨a₁old, hx⟩ d)) (r ⟨a₁old, mema₁old₃⟩) = _
        rw [S.at_a₁old, rowsR_E_a₁old' d]
        have hnd : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_a₁old d.2
        rcases below_Aold_cases hnd (below_a₁old_mem d) with hd | hd | hd | hd | hd
        · rw [show CellScheme.below.incl ⟨a₁old, hx⟩ d = ⟨H₀old, memH₀old₃⟩ from Subtype.ext hd,
            S.at_H₀old, min_eq_right L.z1x, hd, pull_eq_rowX _ not_mute_H₀old ret₂_H₀old, rowX_a₁_H,
            ts_η₁, hR₁]
        · rw [show CellScheme.below.incl ⟨a₁old, hx⟩ d = ⟨s₀old, mems₀old₃⟩ from Subtype.ext hd,
            S.at_s₀old, min_eq_right L.z1_le_minxH, hd, pull_eq_rowX _ not_mute_s₀old ret₂_s₀old,
            rowX_a₁_s, ts_η₁, hR₁]
        · rw [show CellScheme.below.incl ⟨a₁old, hx⟩ d = ⟨a₁old, mema₁old₃⟩ from Subtype.ext hd,
            S.at_a₁old, min_self, hd, pull_eq_rowX _ not_mute_a₁old ret₂_a₁old, rowX_a₁_a₁, ts_η₁,
            hR₁]
        · rw [show CellScheme.below.incl ⟨a₁old, hx⟩ d = ⟨a₂old, mema₂old₃⟩ from Subtype.ext hd,
            S.at_a₂old, min_eq_right L.z12, hd, pull_eq_rowX _ not_mute_a₂old ret₂_a₂old,
            rowX_a₁_a₂, ts_η₁, hR₁]
        · rw [S.at_proper (CellScheme.below.incl ⟨a₁old, hx⟩ d) hd, rowX_a₁_proper hnd hd]
          exact (ts_proper_target hF₁ rfl _).symm
      · -- the old cap `a₂`
        refine wA₂.transformsTo fun d => ?_
        rw [gTop_of_le (K := 3) (k := D₂.grade d.1) (d.2.2.trans grade_a₂old.le),
          min_eq_left le_top]
        change min (r (CellScheme.below.incl ⟨a₂old, hx⟩ d)) (r ⟨a₂old, mema₂old₃⟩) = _
        rw [S.at_a₂old, rowsR_E_a₂old' d]
        have hnd : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_a₂old d.2
        rcases below_Aold_cases hnd (below_a₂old_mem d) with hd | hd | hd | hd | hd
        · rw [show CellScheme.below.incl ⟨a₂old, hx⟩ d = ⟨H₀old, memH₀old₃⟩ from Subtype.ext hd,
            S.at_H₀old, min_eq_right L.z2x, hd, pull_eq_rowX _ not_mute_H₀old ret₂_H₀old, rowX_a₂_H,
            ts_γ₀]
        · rw [show CellScheme.below.incl ⟨a₂old, hx⟩ d = ⟨s₀old, mems₀old₃⟩ from Subtype.ext hd,
            S.at_s₀old, min_eq_right L.z2_le_minxH, hd, pull_eq_rowX _ not_mute_s₀old ret₂_s₀old,
            rowX_a₂_s, ts_γ₀]
        · rw [show CellScheme.below.incl ⟨a₂old, hx⟩ d = ⟨a₁old, mema₁old₃⟩ from Subtype.ext hd,
            S.at_a₁old, min_eq_left L.z12, hd, pull_eq_rowX _ not_mute_a₁old ret₂_a₁old, rowX_a₂_a₁,
            ts_η₁, hR₂]
        · rw [show CellScheme.below.incl ⟨a₂old, hx⟩ d = ⟨a₂old, mema₂old₃⟩ from Subtype.ext hd,
            S.at_a₂old, min_self, hd, pull_eq_rowX _ not_mute_a₂old ret₂_a₂old, rowX_a₂_a₂, ts_γ₀]
        · rw [S.at_proper (CellScheme.below.incl ⟨a₂old, hx⟩ d) hd, rowX_a₂_proper hnd hd]
          exact (ts_proper_target hF₂ rfl _).symm
      · -- the copy of `b₁`
        refine wB.transformsTo fun d => ?_
        rw [gTop_of_le (K := 3) (k := D₂.grade d.1) (d.2.2.trans grade_b₁new.le),
          min_eq_left le_top]
        change min (r (CellScheme.below.incl ⟨b₁new, hx⟩ d)) (r ⟨b₁new, memb₁new₃⟩) = _
        rw [S.at_b₁new, rowsR_E_b₁new' d]
        have hnd : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_b₁new d.2
        rcases below_b₁new_cases d with hd | hd | hd | hd
        · rw [show CellScheme.below.incl ⟨b₁new, hx⟩ d = ⟨b₁new, memb₁new₃⟩ from Subtype.ext hd,
            S.at_b₁new, min_self, hd, pull_eq_rowX _ not_mute_b₁new ret₂_b₁new, rowX_b₁_b₁, ts_γ₁]
        · rw [show CellScheme.below.incl ⟨b₁new, hx⟩ d = ⟨H₀new, memH₀new₃⟩ from Subtype.ext hd,
            S.at_H₀new, min_eq_right L.wx₁, hd, pull_eq_rowX _ not_mute_H₀new ret₂_H₀new, rowX_b₁_H,
            ts_γ₁]
        · rw [show CellScheme.below.incl ⟨b₁new, hx⟩ d = ⟨s₀new, mems₀new₃⟩ from Subtype.ext hd,
            S.at_s₀new, min_eq_right L.wH, hd, pull_eq_rowX _ not_mute_s₀new ret₂_s₀new, rowX_b₁_s,
            ts_γ₁]
        · rw [S.at_proper (CellScheme.below.incl ⟨b₁new, hx⟩ d) hd, rowX_b₁_proper hnd hd]
          exact (ts_proper_target L.fix rfl _).symm
      · -- `a₁`'s controller
        refine wA₁.transformsTo fun d => ?_
        rw [gTop_of_le (K := 3) (k := D₂.grade d.1) (below_full₃_mem cell_A₁c d).2,
          min_eq_left le_top]
        change min (r (CellScheme.below.incl ⟨A₁c, hx⟩ d)) (r ⟨A₁c, memA₁c₃⟩) = _
        rw [S.at_A₁c, rowsR_E_A₁c' d]
        have hnd : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_A₁c d.2
        by_cases hd3 : D₂.grade d.1 = 3
        · rcases three_cases hnd hd3 with hd | hd | hd | hd | hd | hd
          · rw [show CellScheme.below.incl ⟨A₁c, hx⟩ d = ⟨a₁old, mema₁old₃⟩ from Subtype.ext hd,
              S.at_a₁old, min_self, hd, pull_eq_rowX _ not_mute_a₁old ret₂_a₁old, rowX_a₁_a₁, ts_η₁,
              hR₁]
          · rw [show CellScheme.below.incl ⟨A₁c, hx⟩ d = ⟨a₂old, mema₂old₃⟩ from Subtype.ext hd,
              S.at_a₂old, min_eq_right L.z12, hd, pull_eq_rowX _ not_mute_a₂old ret₂_a₂old,
              rowX_a₁_a₂, ts_η₁, hR₁]
          · rw [show CellScheme.below.incl ⟨A₁c, hx⟩ d = ⟨b₁new, memb₁new₃⟩ from Subtype.ext hd,
              S.at_b₁new, min_eq_right L.z1w, hd, pull_eq_rowX _ not_mute_b₁new ret₂_b₁new,
              rowX_a₁_b₁, ts_η₁, hR₁]
          · rw [show CellScheme.below.incl ⟨A₁c, hx⟩ d = ⟨A₁c, memA₁c₃⟩ from Subtype.ext hd,
              S.at_A₁c, min_self, hd, pull_eq_rowX _ not_mute_A₁c ret₂_A₁c, rowX_a₁_a₁, ts_η₁, hR₁]
          · rw [show CellScheme.below.incl ⟨A₁c, hx⟩ d = ⟨A₂c, memA₂c₃⟩ from Subtype.ext hd,
              S.at_A₂c, min_eq_right L.z12, hd, pull_eq_rowX _ not_mute_A₂c ret₂_A₂c, rowX_a₁_a₂,
              ts_η₁, hR₁]
          · rw [show CellScheme.below.incl ⟨A₁c, hx⟩ d = ⟨ub₁, memub₁₃⟩ from Subtype.ext hd,
              S.at_ub₁, min_eq_right L.z1w, hd, pull_eq_rowX _ not_mute_ub₁ ret₂_ub₁, rowX_a₁_b₁,
              ts_η₁, hR₁]
        · have hd2 : D₂.grade d.1 ≤ 2 := by
            have := (below_full₃_mem cell_A₁c d).2; change D₂.grade d.1 ≤ 3 at this; omega
          rcases two_cases hnd hd2 with hd | hd | hd | hd | hd | hd | ⟨hd, -⟩ | ⟨hd, -⟩
          · rw [show CellScheme.below.incl ⟨A₁c, hx⟩ d = ⟨H₀old, memH₀old₃⟩ from Subtype.ext hd,
              S.at_H₀old, min_eq_right L.z1x, hd, pull_eq_rowX _ not_mute_H₀old ret₂_H₀old,
              rowX_a₁_H, ts_η₁, hR₁]
          · rw [show CellScheme.below.incl ⟨A₁c, hx⟩ d = ⟨H₀new, memH₀new₃⟩ from Subtype.ext hd,
              S.at_H₀new, min_eq_right (L.z1x.trans L.two.le01), hd,
              pull_eq_rowX _ not_mute_H₀new ret₂_H₀new, rowX_a₁_H, ts_η₁, hR₁]
          · rw [show CellScheme.below.incl ⟨A₁c, hx⟩ d = ⟨U_H, memU_H₃⟩ from Subtype.ext hd,
              S.at_U_H, min_eq_right (L.z1x.trans L.two.le01), hd,
              pull_eq_rowX _ not_mute_U_H ret₂_U_H, rowX_a₁_H, ts_η₁, hR₁]
          · rw [show CellScheme.below.incl ⟨A₁c, hx⟩ d = ⟨s₀old, mems₀old₃⟩ from Subtype.ext hd,
              S.at_s₀old, min_eq_right L.z1_le_minxH, hd, pull_eq_rowX _ not_mute_s₀old ret₂_s₀old,
              rowX_a₁_s, ts_η₁, hR₁]
          · rw [show CellScheme.below.incl ⟨A₁c, hx⟩ d = ⟨s₀new, mems₀new₃⟩ from Subtype.ext hd,
              S.at_s₀new, min_eq_right (L.z1w.trans L.wH), hd,
              pull_eq_rowX _ not_mute_s₀new ret₂_s₀new, rowX_a₁_s, ts_η₁, hR₁]
          · rw [show CellScheme.below.incl ⟨A₁c, hx⟩ d = ⟨U_S, memU_S₃⟩ from Subtype.ext hd,
              S.at_U_S, min_eq_right (L.z1w.trans L.wH), hd, pull_eq_rowX _ not_mute_U_S ret₂_U_S,
              rowX_a₁_s, ts_η₁, hR₁]
          · rw [S.at_proper (CellScheme.below.incl ⟨A₁c, hx⟩ d) hd, rowX_a₁_proper hnd hd]
            exact (ts_proper_target hF₁ rfl _).symm
          · rw [S.at_proper (CellScheme.below.incl ⟨A₁c, hx⟩ d) hd, rowX_a₁_proper hnd hd]
            exact (ts_proper_target hF₁ rfl _).symm
      · -- `a₂`'s controller
        refine wA₂.transformsTo fun d => ?_
        rw [gTop_of_le (K := 3) (k := D₂.grade d.1) (below_full₃_mem cell_A₂c d).2,
          min_eq_left le_top]
        change min (r (CellScheme.below.incl ⟨A₂c, hx⟩ d)) (r ⟨A₂c, memA₂c₃⟩) = _
        rw [S.at_A₂c, rowsR_E_A₂c' d]
        have hnd : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_A₂c d.2
        by_cases hd3 : D₂.grade d.1 = 3
        · rcases three_cases hnd hd3 with hd | hd | hd | hd | hd | hd
          · rw [show CellScheme.below.incl ⟨A₂c, hx⟩ d = ⟨a₁old, mema₁old₃⟩ from Subtype.ext hd,
              S.at_a₁old, min_eq_left L.z12, hd, pull_eq_rowX _ not_mute_a₁old ret₂_a₁old,
              rowX_a₂_a₁, ts_η₁, hR₂]
          · rw [show CellScheme.below.incl ⟨A₂c, hx⟩ d = ⟨a₂old, mema₂old₃⟩ from Subtype.ext hd,
              S.at_a₂old, min_self, hd, pull_eq_rowX _ not_mute_a₂old ret₂_a₂old, rowX_a₂_a₂, ts_γ₀]
          · rw [show CellScheme.below.incl ⟨A₂c, hx⟩ d = ⟨b₁new, memb₁new₃⟩ from Subtype.ext hd,
              S.at_b₁new, min_eq_right L.z2w, hd, pull_eq_rowX _ not_mute_b₁new ret₂_b₁new,
              rowX_a₂_b₁, ts_γ₀]
          · rw [show CellScheme.below.incl ⟨A₂c, hx⟩ d = ⟨A₁c, memA₁c₃⟩ from Subtype.ext hd,
              S.at_A₁c, min_eq_left L.z12, hd, pull_eq_rowX _ not_mute_A₁c ret₂_A₁c, rowX_a₂_a₁,
              ts_η₁, hR₂]
          · rw [show CellScheme.below.incl ⟨A₂c, hx⟩ d = ⟨A₂c, memA₂c₃⟩ from Subtype.ext hd,
              S.at_A₂c, min_self, hd, pull_eq_rowX _ not_mute_A₂c ret₂_A₂c, rowX_a₂_a₂, ts_γ₀]
          · rw [show CellScheme.below.incl ⟨A₂c, hx⟩ d = ⟨ub₁, memub₁₃⟩ from Subtype.ext hd,
              S.at_ub₁, min_eq_right L.z2w, hd, pull_eq_rowX _ not_mute_ub₁ ret₂_ub₁, rowX_a₂_b₁,
              ts_γ₀]
        · have hd2 : D₂.grade d.1 ≤ 2 := by
            have := (below_full₃_mem cell_A₂c d).2; change D₂.grade d.1 ≤ 3 at this; omega
          rcases two_cases hnd hd2 with hd | hd | hd | hd | hd | hd | ⟨hd, -⟩ | ⟨hd, -⟩
          · rw [show CellScheme.below.incl ⟨A₂c, hx⟩ d = ⟨H₀old, memH₀old₃⟩ from Subtype.ext hd,
              S.at_H₀old, min_eq_right L.z2x, hd, pull_eq_rowX _ not_mute_H₀old ret₂_H₀old,
              rowX_a₂_H, ts_γ₀]
          · rw [show CellScheme.below.incl ⟨A₂c, hx⟩ d = ⟨H₀new, memH₀new₃⟩ from Subtype.ext hd,
              S.at_H₀new, min_eq_right (L.z2x.trans L.two.le01), hd,
              pull_eq_rowX _ not_mute_H₀new ret₂_H₀new, rowX_a₂_H, ts_γ₀]
          · rw [show CellScheme.below.incl ⟨A₂c, hx⟩ d = ⟨U_H, memU_H₃⟩ from Subtype.ext hd,
              S.at_U_H, min_eq_right (L.z2x.trans L.two.le01), hd,
              pull_eq_rowX _ not_mute_U_H ret₂_U_H, rowX_a₂_H, ts_γ₀]
          · rw [show CellScheme.below.incl ⟨A₂c, hx⟩ d = ⟨s₀old, mems₀old₃⟩ from Subtype.ext hd,
              S.at_s₀old, min_eq_right L.z2_le_minxH, hd, pull_eq_rowX _ not_mute_s₀old ret₂_s₀old,
              rowX_a₂_s, ts_γ₀]
          · rw [show CellScheme.below.incl ⟨A₂c, hx⟩ d = ⟨s₀new, mems₀new₃⟩ from Subtype.ext hd,
              S.at_s₀new, min_eq_right (L.z2w.trans L.wH), hd,
              pull_eq_rowX _ not_mute_s₀new ret₂_s₀new, rowX_a₂_s, ts_γ₀]
          · rw [show CellScheme.below.incl ⟨A₂c, hx⟩ d = ⟨U_S, memU_S₃⟩ from Subtype.ext hd,
              S.at_U_S, min_eq_right (L.z2w.trans L.wH), hd, pull_eq_rowX _ not_mute_U_S ret₂_U_S,
              rowX_a₂_s, ts_γ₀]
          · rw [S.at_proper (CellScheme.below.incl ⟨A₂c, hx⟩ d) hd, rowX_a₂_proper hnd hd]
            exact (ts_proper_target hF₂ rfl _).symm
          · rw [S.at_proper (CellScheme.below.incl ⟨A₂c, hx⟩ d) hd, rowX_a₂_proper hnd hd]
            exact (ts_proper_target hF₂ rfl _).symm
      · -- `b₁`'s controller: the repaired row
        refine wU.transformsTo fun d => ?_
        rw [gTop_of_le (K := 3) (k := D₂.grade d.1) (grade_le_below_ub₁ d), min_eq_left le_top]
        change min (r (CellScheme.below.incl ⟨ub₁, hx⟩ d)) (r ⟨ub₁, memub₁₃⟩) = _
        rw [S.at_ub₁, rowsR_E_ub₁ d]
        have hnd : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_ub₁ d.2
        by_cases hd3 : D₂.grade d.1 = 3
        · rcases three_cases hnd hd3 with hd | hd | hd | hd | hd | hd
          · rw [show CellScheme.below.incl ⟨ub₁, hx⟩ d = ⟨a₁old, mema₁old₃⟩ from Subtype.ext hd,
              S.at_a₁old, min_eq_left L.z1w, hd, qM_a₁old, ts_η₁, L.R₃_t_eq]
          · rw [show CellScheme.below.incl ⟨ub₁, hx⟩ d = ⟨a₂old, mema₂old₃⟩ from Subtype.ext hd,
              S.at_a₂old, min_eq_left L.z2w, hd, qM_a₂old, ts_γ₀]
          · rw [show CellScheme.below.incl ⟨ub₁, hx⟩ d = ⟨b₁new, memb₁new₃⟩ from Subtype.ext hd,
              S.at_b₁new, min_self, hd, qM_b₁new, ts_ω2_four]
          · rw [show CellScheme.below.incl ⟨ub₁, hx⟩ d = ⟨A₁c, memA₁c₃⟩ from Subtype.ext hd,
              S.at_A₁c, min_eq_left L.z1w, hd, qM_A₁c, ts_η₁, L.R₃_t_eq]
          · rw [show CellScheme.below.incl ⟨ub₁, hx⟩ d = ⟨A₂c, memA₂c₃⟩ from Subtype.ext hd,
              S.at_A₂c, min_eq_left L.z2w, hd, qM_A₂c, ts_γ₀]
          · rw [show CellScheme.below.incl ⟨ub₁, hx⟩ d = ⟨ub₁, memub₁₃⟩ from Subtype.ext hd,
              S.at_ub₁, min_self, hd, qM_ub₁, ts_ω2_four]
        · have hd2 : D₂.grade d.1 ≤ 2 := by
            have := grade_le_below_ub₁ d; omega
          rcases two_cases hnd hd2 with hd | hd | hd | hd | hd | hd | ⟨hd, -⟩ | ⟨hd, -⟩
          · rw [show CellScheme.below.incl ⟨ub₁, hx⟩ d = ⟨H₀old, memH₀old₃⟩ from Subtype.ext hd,
              S.at_H₀old, hd, qM_H₀old, ts_ω2_three]
          · rw [show CellScheme.below.incl ⟨ub₁, hx⟩ d = ⟨H₀new, memH₀new₃⟩ from Subtype.ext hd,
              S.at_H₀new, min_eq_right L.wx₁, hd, qM_H₀new, ts_ω2_four]
          · rw [show CellScheme.below.incl ⟨ub₁, hx⟩ d = ⟨U_H, memU_H₃⟩ from Subtype.ext hd,
              S.at_U_H, min_eq_right L.wx₁, hd, qM_U_H, ts_ω2_four]
          · rw [show CellScheme.below.incl ⟨ub₁, hx⟩ d = ⟨s₀old, mems₀old₃⟩ from Subtype.ext hd,
              S.at_s₀old, L.min_minxH_w, hd, qM_s₀old, ts_ω2_three]
          · rw [show CellScheme.below.incl ⟨ub₁, hx⟩ d = ⟨s₀new, mems₀new₃⟩ from Subtype.ext hd,
              S.at_s₀new, min_eq_right L.wH, hd, qM_s₀new, ts_ω2_four]
          · rw [show CellScheme.below.incl ⟨ub₁, hx⟩ d = ⟨U_S, memU_S₃⟩ from Subtype.ext hd,
              S.at_U_S, min_eq_right L.wH, hd, qM_U_S, ts_ω2_four]
          · rw [S.at_proper (CellScheme.below.incl ⟨ub₁, hx⟩ d) hd, qM_proper' hnd hd]
            exact (ts_proper_target L.fix rfl _).symm
          · rw [S.at_proper (CellScheme.below.incl ⟨ub₁, hx⟩ d) hd, qM_proper' hnd hd]
            exact (ts_proper_target L.fix rfl _).symm
    · -- grade at most two: the grade-two sufficiency lemma
      have hg2 : D₂.grade x ≤ 2 := by have := hx.2; change D₂.grade x ≤ 3 at this; omega
      have hne : x ≠ ub₁ := fun e => hg3 (by rw [e]; exact grade_ub₁)
      have hx₂ : GradedLe (D₂.cell x) (Finset.univ, 2) := ⟨Finset.subset_univ _, hg2⟩
      refine transformsTo_congr rfl (rowsR_E_of_ne hne).symm ?_ (hr₂.locality ⟨x, hx₂⟩)
      funext d
      rw [show CellScheme.below.mono h₂₃ (CellScheme.below.incl ⟨x, hx₂⟩ d) =
          CellScheme.below.incl ⟨x, hx⟩ d from Subtype.ext rfl,
        show CellScheme.below.mono h₂₃ ⟨x, hx₂⟩ = ⟨x, hx⟩ from Subtype.ext rfl]
  · -- availability
    intro Sig Xi₀ hs hg
    have hnmX : ¬ mute₂ Xi₀.1 := hnm Xi₀
    have hnmS : ¬ mute₂ Sig.1 := hnm Sig
    by_cases hg3 : D₂.grade Xi₀.1 = 3
    · have hgS : D₂.grade Sig.1 = 3 := hg.trans hg3
      rcases three_cases hnmX hg3 with h | h | h | h | h | h
      · refine ⟨⟨a₂old, mema₂old₃⟩, by rw [h, cell_a₂old, cell_a₁old], ?_⟩
        rw [S.at_a₂old]
        rw [h] at hs
        rcases three_cases hnmS hgS with h' | h' | h' | h' | h' | h'
        · rw [show Sig = ⟨a₁old, mema₁old₃⟩ from Subtype.ext h', S.at_a₁old]; exact L.z12
        · rw [show Sig = ⟨a₂old, mema₂old₃⟩ from Subtype.ext h', S.at_a₂old]
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_b₁new)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_A₁c)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_A₂c)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_ub₁)
      · refine ⟨Xi₀, rfl, ?_⟩
        rw [show Xi₀ = ⟨a₂old, mema₂old₃⟩ from Subtype.ext h, S.at_a₂old]
        rw [h] at hs
        rcases three_cases hnmS hgS with h' | h' | h' | h' | h' | h'
        · rw [show Sig = ⟨a₁old, mema₁old₃⟩ from Subtype.ext h', S.at_a₁old]; exact L.z12
        · rw [show Sig = ⟨a₂old, mema₂old₃⟩ from Subtype.ext h', S.at_a₂old]
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_b₁new)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_A₁c)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_A₂c)
        · exfalso; rw [h'] at hs; exact three_not_mem_scope_castAdd _ (hs three_mem_scope_ub₁)
      · refine ⟨Xi₀, rfl, ?_⟩
        rw [show Xi₀ = ⟨b₁new, memb₁new₃⟩ from Subtype.ext h, S.at_b₁new]
        exact hle_w Sig hgS
      · refine ⟨⟨ub₁, memub₁₃⟩, by rw [h, cell_ub₁, cell_A₁c], ?_⟩
        rw [S.at_ub₁]; exact hle_w Sig hgS
      · refine ⟨⟨ub₁, memub₁₃⟩, by rw [h, cell_ub₁, cell_A₂c], ?_⟩
        rw [S.at_ub₁]; exact hle_w Sig hgS
      · refine ⟨Xi₀, rfl, ?_⟩
        rw [show Xi₀ = ⟨ub₁, memub₁₃⟩ from Subtype.ext h, S.at_ub₁]; exact hle_w Sig hgS
    · have hg2 : D₂.grade Xi₀.1 ≤ 2 := by
        have := Xi₀.2.2; change D₂.grade Xi₀.1 ≤ 3 at this; omega
      have hS2 : D₂.grade Sig.1 ≤ 2 := hg ▸ hg2
      obtain ⟨Xi, hc, hle⟩ := hr₂.availability
        ⟨Sig.1, ⟨Finset.subset_univ _, hS2⟩⟩ ⟨Xi₀.1, ⟨Finset.subset_univ _, hg2⟩⟩ hs hg
      refine ⟨CellScheme.below.mono h₂₃ Xi, hc, ?_⟩
      rw [show CellScheme.below.mono h₂₃ ⟨Sig.1, ⟨Finset.subset_univ _, hS2⟩⟩ = Sig from
        Subtype.ext rfl] at hle
      exact hle

end SufficiencyProof

/-! ## Necessity: every respecting labelling is in the value shape with admissible parameters -/

section Necessity

theorem hq₂_of {q : D₂.below (Finset.univ, 3) → ExtOrd}
    (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q) :
    RespectsSemanticsBelow rows₃ (Finset.univ, 2) (fun d => q (CellScheme.below.mono h₂₃ d)) :=
  (respectsR_iff_low (by decide) _).mp (hq.mono h₂₃)

theorem mono₂₃_eq {X : Cell D₂} (h₂ : GradedLe (D₂.cell X) (Finset.univ, 2))
    (h₃ : GradedLe (D₂.cell X) (Finset.univ, 3)) :
    CellScheme.below.mono h₂₃ ⟨X, h₂⟩ = ⟨X, h₃⟩ := Subtype.ext rfl
theorem mono₁₃_eq {X : Cell D₂} (h₁ : GradedLe (D₂.cell X) (Finset.univ, 1))
    (h₃ : GradedLe (D₂.cell X) (Finset.univ, 3)) :
    CellScheme.below.mono h₂₃ (CellScheme.below.mono h₁₂ ⟨X, h₁⟩) = ⟨X, h₃⟩ := Subtype.ext rfl

variable {q : D₂.below (Finset.univ, 3) → ExtOrd}
  (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q)
include hq

/-- Every proper grade-one cell carries one label, and every proper grade-two cell `⊥`. -/
theorem proper_of_respectsR (d : D₂.below (Finset.univ, 3)) (hd : IsProper d.1)
    (sc : D₂.below (Finset.univ, 3)) (hsc : IsProper sc.1) (hg : D₂.grade sc.1 = 1) :
    q d = if D₂.grade d.1 = 2 then ⊥ else q sc := by
  have hnd : ¬ mute₂ d.1 := not_mute₂_of_low le_rfl d
  have hg2 : D₂.grade d.1 ≤ 2 := by
    obtain ⟨c, hc⟩ := hd; rw [← gradeP_le_of_proper hnd hc]; exact c.gradeP_le_two
  by_cases h2 : D₂.grade d.1 = 2
  · rw [ite_eq_left h2]
    exact proper_two_eq_bot (hq₂_of hq) ⟨d.1, ⟨Finset.subset_univ _, hg2⟩⟩ hd h2
  · rw [ite_eq_right h2]
    have hg1 : D₂.grade d.1 ≤ 1 := by omega
    have hq₁ := (hq₂_of hq).mono h₁₂
    exact const_of_respects rfl hq₁ ⟨U_H, memU₁⟩ cell_U_H ⟨d.1, ⟨Finset.subset_univ _, hg1⟩⟩
      ⟨sc.1, ⟨Finset.subset_univ _, hg.le⟩⟩ hd hsc

theorem selfVis_at (d : D₂.below (Finset.univ, 3)) : SelfVis (D₂.grade d.1) (q d) :=
  (hq.orderly d).symm

/-- **Necessity**: a respecting labelling has the value shape, and its parameters are
admissible.  The proper value is read at any proper grade-one cell `sc`. -/
theorem shape_legal_of_respectsR (sc : D₂.below (Finset.univ, 3)) (hsc : IsProper sc.1)
    (hg : D₂.grade sc.1 = 1) (s1 : D₂.below (Finset.univ, 3)) (hs1 : IsProper s1.1)
    (hs1c : D₂.cell s1.1 = ({1}, 1)) :
    Shape₃ q (q sc) (q ⟨H₀old, memH₀old₃⟩) (q ⟨U_H, memU_H₃⟩) (q ⟨U_S, memU_S₃⟩)
        (q ⟨A₁c, memA₁c₃⟩) (q ⟨A₂c, memA₂c₃⟩) (q ⟨ub₁, memub₁₃⟩) ∧
      Legal₃ (q sc) (q ⟨H₀old, memH₀old₃⟩) (q ⟨U_H, memU_H₃⟩) (q ⟨U_S, memU_S₃⟩)
        (q ⟨A₁c, memA₁c₃⟩) (q ⟨A₂c, memA₂c₃⟩) (q ⟨ub₁, memub₁₃⟩) := by
  have hq₂ := hq₂_of hq
  have hq₁ := hq₂.mono h₁₂
  have hH₀new : q ⟨H₀new, memH₀new₃⟩ = q ⟨U_H, memU_H₃⟩ := by
    have := H₀new_eq_U_H_of_respects hq₁
    rwa [mono₁₃_eq, mono₁₃_eq] at this
  have hs₀old : q ⟨s₀old, mems₀old₃⟩ = min (q ⟨H₀old, memH₀old₃⟩) (q ⟨U_S, memU_S₃⟩) := by
    have := s₀old_eq_min_of_respects hq₂
    rwa [mono₂₃_eq, mono₂₃_eq, mono₂₃_eq] at this
  have hs₀new : q ⟨s₀new, mems₀new₃⟩ = q ⟨U_S, memU_S₃⟩ := by
    have := s₀new_eq_U_S_of_respects hq₂
    rwa [mono₂₃_eq, mono₂₃_eq] at this
  have hHle : q ⟨U_S, memU_S₃⟩ ≤ q ⟨U_H, memU_H₃⟩ := by
    have := U_S_le_U_H_of_respects hq₂
    rwa [mono₂₃_eq, mono₂₃_eq] at this
  have h01 : q ⟨H₀old, memH₀old₃⟩ ≤ q ⟨U_H, memU_H₃⟩ := by
    have := le_U_H_of_respects hq₁ ⟨H₀old, memA le_rfl⟩
    rwa [mono₁₃_eq, mono₁₃_eq] at this
  have hcoup : q ⟨H₀old, memH₀old₃⟩ = ⊥ → q ⟨U_H, memU_H₃⟩ = ⊥ := by
    have := U_H_eq_bot_of_H₀old hq₁
    rwa [mono₁₃_eq, mono₁₃_eq] at this
  have hs1v : q s1 = q sc := by
    have := proper_of_respectsR hq s1 hs1 sc hsc hg
    rwa [ite_eq_right (by change (D₂.cell s1.1).2 ≠ 2; rw [hs1c]; decide)] at this
  have hvx : q sc ≤ q ⟨H₀old, memH₀old₃⟩ := by
    rw [← hs1v]
    obtain ⟨Xi, hXi, hle⟩ := hq.availability s1 ⟨H₀old, memH₀old₃⟩ (by
        change (D₂.cell s1.1).1 ⊆ D₂.scope H₀old; rw [hs1c, scope_H₀old']; decide)
      (by change (D₂.cell s1.1).2 = D₂.grade H₀old; rw [hs1c, grade_H₀old])
    have : Xi = ⟨H₀old, memH₀old₃⟩ :=
      Subtype.ext (cell_inj_low hXi (by
        change (D₂.cell Xi.1).2 ≤ 2; rw [hXi]
        exact (show D₂.grade H₀old ≤ 2 by rw [grade_H₀old]; decide)))
    rw [this] at hle; exact hle
  have vis : ∀ (X : Cell D₂) (h : GradedLe (D₂.cell X) (Finset.univ, 3)) (k : ℕ),
      D₂.grade X = k → SelfVis k (q ⟨X, h⟩) := fun X h k hk => by
    have := selfVis_at hq ⟨X, h⟩
    change SelfVis (D₂.grade X) _ at this
    rwa [hk] at this
  refine ⟨⟨rfl, hH₀new, rfl, hs₀old, hs₀new, rfl, a₁old_eq_A₁c_of_respectsR hq, rfl,
    a₂old_eq_A₂c_of_respectsR hq, rfl, b₁new_eq_ub₁_of_respectsR hq, rfl,
    fun d hd => proper_of_respectsR hq d hd sc hsc hg⟩, ?_⟩
  refine ⟨⟨?_, hvx, h01, hcoup, vis _ _ 1 grade_H₀old, vis _ _ 1 grade_U_H, vis _ _ 2 grade_U_S,
    hHle, ?_⟩, A₁c_le_A₂c_of_respectsR hq, A₂c_le_H₀old_of_respectsR hq,
    A₂c_le_ub₁_of_respectsR hq, ub₁_le_U_S_of_respectsR hq, vis _ _ 3 grade_A₁c,
    vis _ _ 3 grade_A₂c, vis _ _ 3 grade_ub₁, selfVis_min_H₀old_ub₁_of_respectsR hq,
    A₁c_eq_R₃_min_of_respectsR hq sc hsc hg, min_proper_ub₁_fixed_of_respectsR hq sc hsc hg,
    A₂c_eq_bot_of_A₁cR hq, ub₁_eq_bot_of_min_botR hq⟩
  · have := selfVis_at hq sc; rwa [hg] at this
  · rw [← hs₀old]; exact vis _ _ 2 grade_s₀old

end Necessity

/-! ## The face constraints (general lower sets) -/

section FaceConstraints

theorem evr_selfVis (K : ℕ) (t : ExtOrd) : SelfVis K (extVisibilityReplace t K K) := by
  rcases ExtOrd.cases t with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot]; exact selfVis_bot K
  · change extVisibilityReplace (extVisibilityReplace ⊤ K K) K K = extVisibilityReplace ⊤ K K
    rw [extVisibilityReplace_top, extVisibilityReplace_top]
  · rw [extVisibilityReplace_ofOrd, selfVis_ofOrd_iff, finitePart_visibilityReplace]
    split_ifs with h <;> omega
theorem R₃_mono {a b : ExtOrd} (h : a ≤ b) :
    extVisibilityReplace a 3 3 ≤ extVisibilityReplace b 3 3 := evr_mono h le_rfl

theorem a₁old_below_a₂old : GradedLe (D₂.cell a₁old) (D₂.cell a₂old) := by
  rw [cell_a₁old, cell_a₂old]; exact GradedLe.refl _
theorem H₀old_below_a₂old : GradedLe (D₂.cell H₀old) (D₂.cell a₂old) := by
  rw [cell_a₂old]; exact aFace_castAdd _
theorem s₀old_below_a₂old : GradedLe (D₂.cell s₀old) (D₂.cell a₂old) := by
  rw [cell_a₂old]; exact aFace_castAdd _
theorem refl_a₂old : GradedLe (D₂.cell a₂old) (D₂.cell a₂old) := GradedLe.refl _
theorem grade_le_grade_a₂old (e : D₂.below (D₂.cell a₂old)) : D₂.grade e.1 ≤ D₂.grade a₂old := by
  rw [grade_a₂old]; exact (below_a₂old_mem e).2
theorem incl_a₂old_self {BJ : Finset (Fin 4) × ℕ} (h1 : GradedLe (D₂.cell a₂old) BJ) :
    CellScheme.below.incl ⟨a₂old, h1⟩ ⟨a₂old, refl_a₂old⟩ = ⟨a₂old, h1⟩ := Subtype.ext rfl
theorem cell_b₁new : D₂.cell b₁new = (({1, 2, 3} : Finset (Fin 4)), 3) :=
  Prod.ext scope_b₁new grade_b₁new
theorem refl_b₁new : GradedLe (D₂.cell b₁new) (D₂.cell b₁new) := GradedLe.refl _
theorem H₀new_below_b₁new : GradedLe (D₂.cell H₀new) (D₂.cell b₁new) := by
  rw [cell_b₁new]; exact copyB_mem _
theorem s₀new_below_b₁new : GradedLe (D₂.cell s₀new) (D₂.cell b₁new) := by
  rw [cell_b₁new]; exact copyB_mem _

variable {BJ : Finset (Fin 4) × ℕ} {r : D₂.below BJ → ExtOrd}
  (hr : RespectsSemanticsBelow rowsR BJ r)
include hr

theorem selfVis_at' (d : D₂.below BJ) : SelfVis (D₂.grade d.1) (r d) := (hr.orderly d).symm

/-- The old cap `a₁` is below the old cap `a₂`. -/
theorem a₁old_le_a₂old' (h1 : GradedLe (D₂.cell a₁old) BJ) (h2 : GradedLe (D₂.cell a₂old) BJ) :
    r ⟨a₁old, h1⟩ ≤ r ⟨a₂old, h2⟩ := by
  have h := hr.probe_eq_of_row_eq ⟨a₁old, h1⟩ ⟨a₂old, a₂old_below_a₁old⟩ ⟨a₁old, refl_a₁old⟩
    ((rowsR_E_a₁old' ⟨a₂old, a₂old_below_a₁old⟩).trans
      (((pull_eq_rowX _ not_mute_a₂old ret₂_a₂old).trans rowX_a₁_a₂).trans
        (((pull_eq_rowX _ not_mute_a₁old ret₂_a₁old).trans rowX_a₁_a₁).symm.trans
          (rowsR_E_a₁old' ⟨a₁old, refl_a₁old⟩).symm)))
    (by rw [grade_a₂old, grade_a₁old])
  have e1 : CellScheme.below.incl ⟨a₁old, h1⟩ ⟨a₂old, a₂old_below_a₁old⟩ = ⟨a₂old, h2⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨a₁old, h1⟩ ⟨a₁old, refl_a₁old⟩ = ⟨a₁old, h1⟩ := Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.symm.le.trans (min_le_left _ _)

/-- The old cap `a₂` is below the old occurrence and the old level-two witness. -/
theorem a₂old_le_H₀old' (h1 : GradedLe (D₂.cell a₂old) BJ) (h2 : GradedLe (D₂.cell H₀old) BJ) :
    r ⟨a₂old, h1⟩ ≤ r ⟨H₀old, h2⟩ := by
  have h := hr.probe_ge_of_row_eq ⟨a₂old, h1⟩ ⟨H₀old, H₀old_below_a₂old⟩ ⟨a₂old, refl_a₂old⟩
    ((rowsR_E_a₂old' ⟨H₀old, H₀old_below_a₂old⟩).trans
      (((pull_eq_rowX _ not_mute_H₀old ret₂_H₀old).trans rowX_a₂_H).trans
        (((pull_eq_rowX _ not_mute_a₂old ret₂_a₂old).trans rowX_a₂_a₂).symm.trans
          (rowsR_E_a₂old' ⟨a₂old, refl_a₂old⟩).symm)))
    (by rw [grade_H₀old, grade_a₂old]; decide)
  have e1 : CellScheme.below.incl ⟨a₂old, h1⟩ ⟨H₀old, H₀old_below_a₂old⟩ = ⟨H₀old, h2⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨a₂old, h1⟩ ⟨a₂old, refl_a₂old⟩ = ⟨a₂old, h1⟩ := Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.trans (min_le_left _ _)
theorem a₂old_le_s₀old' (h1 : GradedLe (D₂.cell a₂old) BJ) (h2 : GradedLe (D₂.cell s₀old) BJ) :
    r ⟨a₂old, h1⟩ ≤ r ⟨s₀old, h2⟩ := by
  have h := hr.probe_ge_of_row_eq ⟨a₂old, h1⟩ ⟨s₀old, s₀old_below_a₂old⟩ ⟨a₂old, refl_a₂old⟩
    ((rowsR_E_a₂old' ⟨s₀old, s₀old_below_a₂old⟩).trans
      (((pull_eq_rowX _ not_mute_s₀old ret₂_s₀old).trans rowX_a₂_s).trans
        (((pull_eq_rowX _ not_mute_a₂old ret₂_a₂old).trans rowX_a₂_a₂).symm.trans
          (rowsR_E_a₂old' ⟨a₂old, refl_a₂old⟩).symm)))
    (by rw [grade_s₀old, grade_a₂old]; decide)
  have e1 : CellScheme.below.incl ⟨a₂old, h1⟩ ⟨s₀old, s₀old_below_a₂old⟩ = ⟨s₀old, h2⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨a₂old, h1⟩ ⟨a₂old, refl_a₂old⟩ = ⟨a₂old, h1⟩ := Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.trans (min_le_left _ _)

/-- **The old caps' orbit on the face**: `a = R₃ (min v b)` at any proper grade-one cell below the
old cap `a₂`. -/
theorem a₁old_eq_R₃_min' (h1 : GradedLe (D₂.cell a₁old) BJ) (h2 : GradedLe (D₂.cell a₂old) BJ)
    (sc : D₂.below BJ) (hsc : IsProper sc.1) (hg : D₂.grade sc.1 = 1)
    (hsub : GradedLe (D₂.cell sc.1) (D₂.cell a₂old)) :
    r ⟨a₁old, h1⟩ = extVisibilityReplace (min (r sc) (r ⟨a₂old, h2⟩)) 3 3 := by
  have hvis : SelfVis (D₂.grade a₂old)
      (r (CellScheme.below.incl ⟨a₂old, h2⟩ ⟨a₂old, refl_a₂old⟩)) := by
    rw [incl_a₂old_self]; exact selfVis_at' hr ⟨a₂old, h2⟩
  have h := label_of_probe_orbit (grade := fun e : D₂.below (D₂.cell a₂old) => D₂.grade e.1)
    (E := rowsR.E a₂old) (p := fun e => r (CellScheme.below.incl ⟨a₂old, h2⟩ e))
    (c := ⟨a₂old, refl_a₂old⟩) grade_le_grade_a₂old hvis (hr.locality ⟨a₂old, h2⟩)
    (d := ⟨sc.1, hsub⟩) (e := ⟨a₁old, a₁old_below_a₂old⟩) (k := 3) (i := 3)
    (by change 3 ≤ D₂.grade a₂old; rw [grade_a₂old]) le_rfl
    (by rw [rowsR_E_a₂old' ⟨a₁old, a₁old_below_a₂old⟩, rowsR_E_a₂old' ⟨sc.1, hsub⟩,
          pull_eq_rowX _ not_mute_a₁old ret₂_a₁old, rowX_a₂_a₁,
          rowX_a₂_proper (not_mute₂_of_low (by decide) ⟨sc.1, hsub.trans mema₂old₃⟩) hsc,
          ite_eq_right (show ¬ D₂.grade sc.1 = 2 by rw [hg]; decide), v₀_orbit_three])
    (by change r (CellScheme.below.incl ⟨a₂old, h2⟩ ⟨a₁old, a₁old_below_a₂old⟩) ≤
          r (CellScheme.below.incl ⟨a₂old, h2⟩ ⟨a₂old, refl_a₂old⟩)
        rw [show CellScheme.below.incl ⟨a₂old, h2⟩ ⟨a₁old, a₁old_below_a₂old⟩ = ⟨a₁old, h1⟩ from
          Subtype.ext rfl, incl_a₂old_self]
        exact a₁old_le_a₂old' hr h1 h2)
  change r (CellScheme.below.incl ⟨a₂old, h2⟩ ⟨a₁old, a₁old_below_a₂old⟩) =
    extVisibilityReplace (min (r (CellScheme.below.incl ⟨a₂old, h2⟩ ⟨sc.1, hsub⟩))
      (r (CellScheme.below.incl ⟨a₂old, h2⟩ ⟨a₂old, refl_a₂old⟩))) 3 3 at h
  rwa [show CellScheme.below.incl ⟨a₂old, h2⟩ ⟨a₁old, a₁old_below_a₂old⟩ = ⟨a₁old, h1⟩ from
    Subtype.ext rfl, show CellScheme.below.incl ⟨a₂old, h2⟩ ⟨sc.1, hsub⟩ = sc from
    Subtype.ext rfl, incl_a₂old_self] at h

/-- The fixing law on the face. -/
theorem fix_min_a₂old' (h2 : GradedLe (D₂.cell a₂old) BJ) (sc : D₂.below BJ) (hsc : IsProper sc.1)
    (hg : D₂.grade sc.1 = 1) (hsub : GradedLe (D₂.cell sc.1) (D₂.cell a₂old)) :
    extVisibilityReplace (min (r sc) (r ⟨a₂old, h2⟩)) 3 1 = min (r sc) (r ⟨a₂old, h2⟩) := by
  have hvis : SelfVis (D₂.grade a₂old)
      (r (CellScheme.below.incl ⟨a₂old, h2⟩ ⟨a₂old, refl_a₂old⟩)) := by
    rw [incl_a₂old_self]; exact selfVis_at' hr ⟨a₂old, h2⟩
  have h := probe_orbit (grade := fun e : D₂.below (D₂.cell a₂old) => D₂.grade e.1)
    (E := rowsR.E a₂old) (p := fun e => r (CellScheme.below.incl ⟨a₂old, h2⟩ e))
    (c := ⟨a₂old, refl_a₂old⟩) grade_le_grade_a₂old hvis (hr.locality ⟨a₂old, h2⟩)
    (d := ⟨sc.1, hsub⟩) (e := ⟨sc.1, hsub⟩) (k := 3) (i := 1)
    (by change 3 ≤ D₂.grade a₂old; rw [grade_a₂old]) (by decide)
    (by rw [rowsR_E_a₂old' ⟨sc.1, hsub⟩,
          rowX_a₂_proper (not_mute₂_of_low (by decide) ⟨sc.1, hsub.trans mema₂old₃⟩) hsc,
          ite_eq_right (show ¬ D₂.grade sc.1 = 2 by rw [hg]; decide), v₀_orbit_three_one])
  change min (r (CellScheme.below.incl ⟨a₂old, h2⟩ ⟨sc.1, hsub⟩))
      (r (CellScheme.below.incl ⟨a₂old, h2⟩ ⟨a₂old, refl_a₂old⟩)) =
    extVisibilityReplace (min (r (CellScheme.below.incl ⟨a₂old, h2⟩ ⟨sc.1, hsub⟩))
      (r (CellScheme.below.incl ⟨a₂old, h2⟩ ⟨a₂old, refl_a₂old⟩))) 3 1 at h
  rw [show CellScheme.below.incl ⟨a₂old, h2⟩ ⟨sc.1, hsub⟩ = sc from Subtype.ext rfl,
    incl_a₂old_self] at h
  exact h.symm

/-- The clause-5 coupling on the face: `a = ⊥ → b = ⊥`. -/
theorem a₂old_eq_bot_of_a₁old' (h1 : GradedLe (D₂.cell a₁old) BJ) (h2 : GradedLe (D₂.cell a₂old) BJ)
    (h : r ⟨a₁old, h1⟩ = ⊥) : r ⟨a₂old, h2⟩ = ⊥ := by
  obtain ⟨g, σ, hw, heq⟩ := TransformsTo.witness (hr.locality ⟨a₂old, h2⟩)
  have hA1 : min (r ⟨a₁old, h1⟩) (r ⟨a₂old, h2⟩) =
      min (σ (rowsR.E a₂old ⟨a₁old, a₁old_below_a₂old⟩)) (g (D₂.grade a₁old)) :=
    heq ⟨a₁old, a₁old_below_a₂old⟩
  have hA : min (r ⟨a₂old, h2⟩) (r ⟨a₂old, h2⟩) =
      min (σ (rowsR.E a₂old ⟨a₂old, refl_a₂old⟩)) (g (D₂.grade a₂old)) := heq ⟨a₂old, refl_a₂old⟩
  rw [h, rowsR_E_a₂old' ⟨a₁old, a₁old_below_a₂old⟩, pull_eq_rowX _ not_mute_a₁old ret₂_a₁old,
    rowX_a₂_a₁, grade_a₁old, min_eq_left bot_le] at hA1
  rw [min_self, rowsR_E_a₂old' ⟨a₂old, refl_a₂old⟩, pull_eq_rowX _ not_mute_a₂old ret₂_a₂old,
    rowX_a₂_a₂, grade_a₂old] at hA
  rcases min_eq_bot.mp hA1.symm with hσ | hg
  · have h5 := hw.clause5 η₁ 4 (by rw [hσ]; exact bot_le) 4 le_rfl
    rw [hσ, extVisibilityReplace_bot, evr_η₁_four] at h5
    rw [hA, h5]; exact min_eq_left bot_le
  · rw [hA, hg]; exact min_eq_right bot_le

/-- The copy of `b₁` is below the copies of `H₀` and `s₀` (its row reads `ω·2+3` at all three). -/
theorem b₁new_le_H₀new' (h1 : GradedLe (D₂.cell b₁new) BJ) (h2 : GradedLe (D₂.cell H₀new) BJ) :
    r ⟨b₁new, h1⟩ ≤ r ⟨H₀new, h2⟩ := by
  have hb : GradedLe (D₂.cell H₀new) (D₂.cell b₁new) := H₀new_below_b₁new
  have h := hr.probe_ge_of_row_eq ⟨b₁new, h1⟩ ⟨H₀new, hb⟩ ⟨b₁new, refl_b₁new⟩
    ((rowsR_E_b₁new' ⟨H₀new, hb⟩).trans
      (((pull_eq_rowX _ not_mute_H₀new ret₂_H₀new).trans rowX_b₁_H).trans
        (((pull_eq_rowX _ not_mute_b₁new ret₂_b₁new).trans rowX_b₁_b₁).symm.trans
          (rowsR_E_b₁new' ⟨b₁new, refl_b₁new⟩).symm)))
    (by rw [grade_H₀new, grade_b₁new]; decide)
  have e1 : CellScheme.below.incl ⟨b₁new, h1⟩ ⟨H₀new, hb⟩ = ⟨H₀new, h2⟩ := Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨b₁new, h1⟩ ⟨b₁new, refl_b₁new⟩ = ⟨b₁new, h1⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.trans (min_le_left _ _)

end FaceConstraints

/-! ## The two face sections -/

section Sections

theorem cell_H₀old : D₂.cell H₀old = (({0, 1, 2} : Finset (Fin 4)), 1) :=
  Prod.ext scope_H₀old' grade_H₀old
theorem cell_H₀new : D₂.cell H₀new = (({1, 2, 3} : Finset (Fin 4)), 1) :=
  Prod.ext scope_H₀new grade_H₀new

theorem hsing₁ : (({1} : Finset (Fin 4)), 1) ∈ Plan.gradedPlan plan₄ :=
  Plan.mem_gradedPlan.mpr ⟨singleton_mem_plan₄ 1, Nat.one_pos, by simp⟩

theorem grade_le_grade_b₁new (e : D₂.below (D₂.cell b₁new)) : D₂.grade e.1 ≤ D₂.grade b₁new := by
  rw [grade_b₁new]; exact (below_b₁new_mem e).2
theorem incl_b₁new_self {BJ : Finset (Fin 4) × ℕ} (h1 : GradedLe (D₂.cell b₁new) BJ) :
    CellScheme.below.incl ⟨b₁new, h1⟩ ⟨b₁new, refl_b₁new⟩ = ⟨b₁new, h1⟩ := Subtype.ext rfl

variable {BJ : Finset (Fin 4) × ℕ} {r : D₂.below BJ → ExtOrd}
  (hr : RespectsSemanticsBelow rowsR BJ r)
include hr

theorem b₁new_le_s₀new' (h1 : GradedLe (D₂.cell b₁new) BJ) (h2 : GradedLe (D₂.cell s₀new) BJ) :
    r ⟨b₁new, h1⟩ ≤ r ⟨s₀new, h2⟩ := by
  have hb : GradedLe (D₂.cell s₀new) (D₂.cell b₁new) := s₀new_below_b₁new
  have h := hr.probe_ge_of_row_eq ⟨b₁new, h1⟩ ⟨s₀new, hb⟩ ⟨b₁new, refl_b₁new⟩
    ((rowsR_E_b₁new' ⟨s₀new, hb⟩).trans
      (((pull_eq_rowX _ not_mute_s₀new ret₂_s₀new).trans rowX_b₁_s).trans
        (((pull_eq_rowX _ not_mute_b₁new ret₂_b₁new).trans rowX_b₁_b₁).symm.trans
          (rowsR_E_b₁new' ⟨b₁new, refl_b₁new⟩).symm)))
    (by rw [grade_s₀new, grade_b₁new]; decide)
  have e1 : CellScheme.below.incl ⟨b₁new, h1⟩ ⟨s₀new, hb⟩ = ⟨s₀new, h2⟩ := Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨b₁new, h1⟩ ⟨b₁new, refl_b₁new⟩ = ⟨b₁new, h1⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.trans (min_le_left _ _)

/-- The fixing law on the B face. -/
theorem fix_min_b₁new' (h1 : GradedLe (D₂.cell b₁new) BJ) (sc : D₂.below BJ) (hsc : IsProper sc.1)
    (hg : D₂.grade sc.1 = 1) (hsub : GradedLe (D₂.cell sc.1) (D₂.cell b₁new)) :
    extVisibilityReplace (min (r sc) (r ⟨b₁new, h1⟩)) 3 1 = min (r sc) (r ⟨b₁new, h1⟩) := by
  have hvis : SelfVis (D₂.grade b₁new)
      (r (CellScheme.below.incl ⟨b₁new, h1⟩ ⟨b₁new, refl_b₁new⟩)) := by
    rw [incl_b₁new_self]; exact selfVis_at' hr ⟨b₁new, h1⟩
  have h := probe_orbit (grade := fun e : D₂.below (D₂.cell b₁new) => D₂.grade e.1)
    (E := rowsR.E b₁new) (p := fun e => r (CellScheme.below.incl ⟨b₁new, h1⟩ e))
    (c := ⟨b₁new, refl_b₁new⟩) grade_le_grade_b₁new hvis (hr.locality ⟨b₁new, h1⟩)
    (d := ⟨sc.1, hsub⟩) (e := ⟨sc.1, hsub⟩) (k := 3) (i := 1)
    (by change 3 ≤ D₂.grade b₁new; rw [grade_b₁new]) (by decide)
    (by rw [rowsR_E_b₁new' ⟨sc.1, hsub⟩,
          rowX_b₁_proper (not_mute₂_of_low (by decide) ⟨sc.1, hsub.trans memb₁new₃⟩) hsc,
          ite_eq_right (show ¬ D₂.grade sc.1 = 2 by rw [hg]; decide), v₀_orbit_three_one])
  change min (r (CellScheme.below.incl ⟨b₁new, h1⟩ ⟨sc.1, hsub⟩))
      (r (CellScheme.below.incl ⟨b₁new, h1⟩ ⟨b₁new, refl_b₁new⟩)) =
    extVisibilityReplace (min (r (CellScheme.below.incl ⟨b₁new, h1⟩ ⟨sc.1, hsub⟩))
      (r (CellScheme.below.incl ⟨b₁new, h1⟩ ⟨b₁new, refl_b₁new⟩))) 3 1 at h
  rw [show CellScheme.below.incl ⟨b₁new, h1⟩ ⟨sc.1, hsub⟩ = sc from Subtype.ext rfl,
    incl_b₁new_self] at h
  exact h.symm

end Sections

/-! ### Cell inequalities by grade and scope -/

/-- The A face. -/
abbrev faceA : Finset (Fin 4) × ℕ := (({0, 1, 2} : Finset (Fin 4)), 3)

section Ne

theorem ne_of_grade_ne {a b : Cell D₂} (h : D₂.grade a ≠ D₂.grade b) : a ≠ b := fun e => h (e ▸ rfl)
theorem A₁c_ne_H₀new : A₁c ≠ H₀new := ne_of_grade_ne (by rw [grade_A₁c, grade_H₀new]; decide)
theorem A₁c_ne_s₀new : A₁c ≠ s₀new := ne_of_grade_ne (by rw [grade_A₁c, grade_s₀new]; decide)
theorem A₂c_ne_H₀new : A₂c ≠ H₀new := ne_of_grade_ne (by rw [grade_A₂c, grade_H₀new]; decide)
theorem A₂c_ne_s₀new : A₂c ≠ s₀new := ne_of_grade_ne (by rw [grade_A₂c, grade_s₀new]; decide)
theorem b₁new_ne_H₀new : b₁new ≠ H₀new := ne_of_grade_ne (by rw [grade_b₁new, grade_H₀new]; decide)
theorem b₁new_ne_U_H : b₁new ≠ U_H := ne_of_grade_ne (by rw [grade_b₁new, grade_U_H]; decide)
theorem b₁new_ne_s₀new : b₁new ≠ s₀new := ne_of_grade_ne (by rw [grade_b₁new, grade_s₀new]; decide)
theorem b₁new_ne_U_S : b₁new ≠ U_S := ne_of_grade_ne (by rw [grade_b₁new, grade_U_S]; decide)
theorem ub₁_ne_H₀new : ub₁ ≠ H₀new := ne_of_grade_ne (by rw [grade_ub₁, grade_H₀new]; decide)
theorem ub₁_ne_s₀new : ub₁ ≠ s₀new := ne_of_grade_ne (by rw [grade_ub₁, grade_s₀new]; decide)
theorem zero_mem_scope_A₁c : (0 : Fin 4) ∈ D₂.scope A₁c := by
  change (0 : Fin 4) ∈ (D₂.cell A₁c).1; rw [cell_A₁c]; exact Finset.mem_univ _
theorem b₁new_ne_A₁c : b₁new ≠ A₁c := fun h => zero_not_mem_scope_copyB _ (h ▸ zero_mem_scope_A₁c)
theorem A₁c_ne_A₂c : A₁c ≠ A₂c := ne_of_ret_ne (by
  rw [ret₂_A₁c, ret₂_A₂c]
  intro h
  exact a₁_ne_a₂ (congrArg Subtype.val (Sum.inr.inj (Sum.inr.inj (Sum.inr.inj
    (family₂.e.injective h))))))
theorem H₀old_ne_A₁c : H₀old ≠ A₁c := ne_of_grade_ne (by rw [grade_H₀old, grade_A₁c]; decide)
theorem H₀old_ne_A₂c : H₀old ≠ A₂c := ne_of_grade_ne (by rw [grade_H₀old, grade_A₂c]; decide)
theorem H₀old_ne_b₁new : H₀old ≠ b₁new := ne_of_grade_ne (by rw [grade_H₀old, grade_b₁new]; decide)
theorem H₀old_ne_ub₁' : H₀old ≠ ub₁ := H₀old_ne_ub₁
theorem s₀old_ne_A₁c : s₀old ≠ A₁c := ne_of_grade_ne (by rw [grade_s₀old, grade_A₁c]; decide)
theorem s₀old_ne_A₂c : s₀old ≠ A₂c := ne_of_grade_ne (by rw [grade_s₀old, grade_A₂c]; decide)
theorem s₀old_ne_b₁new : s₀old ≠ b₁new := ne_of_grade_ne (by rw [grade_s₀old, grade_b₁new]; decide)
theorem a₁old_ne_a₂old : a₁old ≠ a₂old := ne_of_ret_ne (by
  rw [ret₂_a₁old, ret₂_a₂old]
  intro h
  exact a₁_ne_a₂ (congrArg Subtype.val (Sum.inr.inj (Sum.inr.inj (Sum.inr.inj
    (family₂.e.injective h))))))
theorem a₁old_ne_A₁c : a₁old ≠ A₁c := fun h => castAdd_ne_fullCell _ a₁X rfl h
theorem a₁old_ne_A₂c : a₁old ≠ A₂c := fun h => castAdd_ne_fullCell _ a₂X rfl h
theorem a₂old_ne_A₁c : a₂old ≠ A₁c := fun h => castAdd_ne_fullCell _ a₁X rfl h
theorem a₂old_ne_A₂c : a₂old ≠ A₂c := fun h => castAdd_ne_fullCell _ a₂X rfl h
theorem a₁old_ne_b₁new : a₁old ≠ b₁new := fun h =>
  three_not_mem_scope_castAdd _ (h ▸ three_mem_scope_b₁new)
theorem a₂old_ne_b₁new : a₂old ≠ b₁new := fun h =>
  three_not_mem_scope_castAdd _ (h ▸ three_mem_scope_b₁new)
theorem a₂old_ne_ub₁ : a₂old ≠ ub₁ := fun h => castAdd_ne_fullCell _ b₁X rfl (h.trans ub₁_eq)

theorem not_faceA_of_three {d : Cell D₂} (h3 : (3 : Fin 4) ∈ D₂.scope d) :
    ¬ GradedLe (D₂.cell d) faceA := fun h => by
  have := h.1 h3; revert this; decide
theorem not_faceB_of_zero {d : Cell D₂} (h0 : (0 : Fin 4) ∈ D₂.scope d) :
    ¬ GradedLe (D₂.cell d) (({1, 2, 3} : Finset (Fin 4)), 3) := fun h => by
  have := h.1 h0; revert this; decide

end Ne

/-! ### The A-face section -/

section SectionA

theorem faceA_ne_univ : faceA.1 ≠ Finset.univ := by decide
theorem H₀old_memA : GradedLe (D₂.cell H₀old) faceA := aFace_castAdd _
theorem s₀old_memA : GradedLe (D₂.cell s₀old) faceA := aFace_castAdd _
theorem a₁old_memA : GradedLe (D₂.cell a₁old) faceA := aFace_castAdd _
theorem a₂old_memA : GradedLe (D₂.cell a₂old) faceA := aFace_castAdd _
theorem faceA₁ : GradedLe (faceA.1, 1) faceA := ⟨Finset.Subset.refl _, by decide⟩
theorem faceA_le : GradedLe faceA (Finset.univ, 3) := ⟨Finset.subset_univ _, le_rfl⟩

open Classical in
/-- **The A-face section** of a face labelling `p` with proper cell `sc`: the face literally;
`p H₀old` at the copy of `H₀` and the grade-one controller and at proper grade-one cells outside
the face is replaced by `p sc`; `p s₀old` at the copy of `s₀` and the grade-two controller;
`p a₁old` at `a₁`'s controller; `p a₂old` at `a₂`'s and `b₁`'s controllers and the copy of `b₁`;
`⊥` at proper grade-two cells. -/
noncomputable def sectA (p : D₂.below faceA → ExtOrd) (sc : D₂.below faceA)
    (d : D₂.below (Finset.univ, 3)) : ExtOrd :=
  if hd : GradedLe (D₂.cell d.1) faceA then p ⟨d.1, hd⟩
  else if d.1 = H₀new ∨ d.1 = U_H then p ⟨H₀old, H₀old_memA⟩
  else if d.1 = s₀new ∨ d.1 = U_S then p ⟨s₀old, s₀old_memA⟩
  else if d.1 = A₁c then p ⟨a₁old, a₁old_memA⟩
  else if d.1 = A₂c ∨ d.1 = b₁new ∨ d.1 = ub₁ then p ⟨a₂old, a₂old_memA⟩
  else if D₂.grade d.1 = 2 then ⊥ else p sc

variable {p : D₂.below faceA → ExtOrd} {sc : D₂.below faceA}

theorem sectA_in (d : D₂.below (Finset.univ, 3)) (hd : GradedLe (D₂.cell d.1) faceA) :
    sectA p sc d = p ⟨d.1, hd⟩ := by
  classical
  unfold sectA; rw [dite_of_pos hd]
theorem sectA_H₀new : sectA p sc ⟨H₀new, memH₀new₃⟩ = p ⟨H₀old, H₀old_memA⟩ := by
  classical
  unfold sectA
  rw [dite_of_neg (not_faceA_of_three three_mem_scope_H₀new), ite_eq_left (Or.inl rfl)]
theorem sectA_U_H : sectA p sc ⟨U_H, memU_H₃⟩ = p ⟨H₀old, H₀old_memA⟩ := by
  classical
  unfold sectA; rw [dite_of_neg (not_faceA_of_three three_mem_scope_U_H), ite_eq_left (Or.inr rfl)]
theorem sectA_s₀new : sectA p sc ⟨s₀new, mems₀new₃⟩ = p ⟨s₀old, s₀old_memA⟩ := by
  classical
  unfold sectA
  rw [dite_of_neg (not_faceA_of_three three_mem_scope_s₀new),
    ite_eq_right (by rintro (h | h); exacts [s₀new_ne_H₀new h, s₀new_ne_U_H h]),
    ite_eq_left (Or.inl rfl)]
theorem sectA_U_S : sectA p sc ⟨U_S, memU_S₃⟩ = p ⟨s₀old, s₀old_memA⟩ := by
  classical
  unfold sectA
  rw [dite_of_neg (not_faceA_of_three three_mem_scope_U_S),
    ite_eq_right (by rintro (h | h); exacts [U_S_ne_H₀new h, U_S_ne_U_H h]),
    ite_eq_left (Or.inr rfl)]
theorem sectA_A₁c : sectA p sc ⟨A₁c, memA₁c₃⟩ = p ⟨a₁old, a₁old_memA⟩ := by
  classical
  unfold sectA
  rw [dite_of_neg (not_faceA_of_three three_mem_scope_A₁c),
    ite_eq_right (by rintro (h | h); exacts [A₁c_ne_H₀new h, A₁c_ne_U_H h]),
    ite_eq_right (by rintro (h | h); exacts [A₁c_ne_s₀new h, A₁c_ne_U_S h]), ite_eq_left rfl]
theorem sectA_A₂c : sectA p sc ⟨A₂c, memA₂c₃⟩ = p ⟨a₂old, a₂old_memA⟩ := by
  classical
  unfold sectA
  rw [dite_of_neg (not_faceA_of_three three_mem_scope_A₂c),
    ite_eq_right (by rintro (h | h); exacts [A₂c_ne_H₀new h, A₂c_ne_U_H h]),
    ite_eq_right (by rintro (h | h); exacts [A₂c_ne_s₀new h, A₂c_ne_U_S h]),
    ite_eq_right (fun h => A₁c_ne_A₂c h.symm), ite_eq_left (Or.inl rfl)]
theorem sectA_b₁new : sectA p sc ⟨b₁new, memb₁new₃⟩ = p ⟨a₂old, a₂old_memA⟩ := by
  classical
  unfold sectA
  rw [dite_of_neg (not_faceA_of_three three_mem_scope_b₁new),
    ite_eq_right (by rintro (h | h); exacts [b₁new_ne_H₀new h, b₁new_ne_U_H h]),
    ite_eq_right (by rintro (h | h); exacts [b₁new_ne_s₀new h, b₁new_ne_U_S h]),
    ite_eq_right b₁new_ne_A₁c, ite_eq_left (Or.inr (Or.inl rfl))]
theorem sectA_ub₁ : sectA p sc ⟨ub₁, memub₁₃⟩ = p ⟨a₂old, a₂old_memA⟩ := by
  classical
  unfold sectA
  rw [dite_of_neg (not_faceA_of_three three_mem_scope_ub₁),
    ite_eq_right (by rintro (h | h); exacts [ub₁_ne_H₀new h, ub₁_ne_U_H h]),
    ite_eq_right (by rintro (h | h); exacts [ub₁_ne_s₀new h, ub₁_ne_U_S h]),
    ite_eq_right (fun h => A₁c_ne_ub₁ h.symm), ite_eq_left (Or.inr (Or.inr rfl))]
theorem sectA_proper_out (d : D₂.below (Finset.univ, 3)) (hd : IsProper d.1)
    (hdA : ¬ GradedLe (D₂.cell d.1) faceA) :
    sectA p sc d = if D₂.grade d.1 = 2 then ⊥ else p sc := by
  classical
  have h1 : ¬ (d.1 = H₀new ∨ d.1 = U_H) := by
    rintro (e | e)
    · exact not_isProper_of_ret rfl ret₂_H₀new (e ▸ hd)
    · exact not_isProper_of_ret rfl ret₂_U_H (e ▸ hd)
  have h2 : ¬ (d.1 = s₀new ∨ d.1 = U_S) := by
    rintro (e | e)
    · exact not_isProper_of_ret rfl ret₂_s₀new (e ▸ hd)
    · exact not_isProper_of_ret rfl ret₂_U_S (e ▸ hd)
  have h3 : ¬ d.1 = A₁c := fun e => not_isProper_of_ret rfl ret₂_A₁c (e ▸ hd)
  have h4 : ¬ (d.1 = A₂c ∨ d.1 = b₁new ∨ d.1 = ub₁) := by
    rintro (e | e | e)
    · exact not_isProper_of_ret rfl ret₂_A₂c (e ▸ hd)
    · exact not_isProper_of_ret rfl ret₂_b₁new (e ▸ hd)
    · exact not_isProper_of_ret rfl ret₂_ub₁ (e ▸ hd)
  unfold sectA
  rw [dite_of_neg hdA, ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, ite_eq_right h4]

/-- **The A face extends**: every labelling respecting the repaired semantics on the old face
`({0,1,2}, 3)` is the restriction of one respecting it on `(univ, 3)`, by the section
`(v, x, x, y, a, b, b)`. -/
theorem faceA_extendsR (p : D₂.below faceA → ExtOrd) (hp : RespectsSemanticsBelow rowsR faceA p) :
    ∃ q : D₂.below (Finset.univ, 3) → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, 3) q ∧
      ∀ d : D₂.below faceA, q (CellScheme.below.mono faceA_le d) = p d := by
  classical
  obtain ⟨s1, hs1c⟩ := D₂_complete _ hsing₁
  have hs1A : GradedLe (D₂.cell s1) faceA := by rw [hs1c]; exact ⟨by decide, by decide⟩
  have hs1P : IsProper s1 := isProper_of_cell_singleton s1 1 hs1c
  have hg1 : D₂.grade s1 = 1 := by change (D₂.cell s1).2 = 1; rw [hs1c]
  set sc : D₂.below faceA := ⟨s1, hs1A⟩ with hsc
  have hp₃ : RespectsSemanticsBelow rows₃ faceA p :=
    (respects₃_iff_of_proper faceA_ne_univ p).mpr ((respectsR_iff_of_proper faceA_ne_univ p).mp hp)
  have hp₁ : RespectsSemanticsBelow rows₃ (faceA.1, 1)
      (fun d => p (CellScheme.below.mono faceA₁ d)) :=
    (respects₃_iff_of_proper (by decide) _).mpr
      ((respectsR_iff_of_proper (by decide) _).mp (hp.mono faceA₁))
  -- the parameters
  have hvx : p sc ≤ p ⟨H₀old, H₀old_memA⟩ := by
    obtain ⟨Xi, hXi, hle⟩ := hp.availability sc ⟨H₀old, H₀old_memA⟩ (by
        change (D₂.cell s1).1 ⊆ D₂.scope H₀old; rw [hs1c, scope_H₀old']; decide)
      (by change (D₂.cell s1).2 = D₂.grade H₀old; rw [hs1c, grade_H₀old])
    have : Xi = ⟨H₀old, H₀old_memA⟩ :=
      Subtype.ext (cell_inj_low hXi (by
        change (D₂.cell Xi.1).2 ≤ 2; rw [hXi]
        exact (show D₂.grade H₀old ≤ 2 by rw [grade_H₀old]; decide)))
    rw [this] at hle; exact hle
  have hyx := s₀old_le_H₀old_of_respects hp₃ s₀old_memA H₀old_memA
  have hab := a₁old_le_a₂old' hp a₁old_memA a₂old_memA
  have hbx := a₂old_le_H₀old' hp a₂old_memA H₀old_memA
  have hby := a₂old_le_s₀old' hp a₂old_memA s₀old_memA
  have hsub : GradedLe (D₂.cell sc.1) (D₂.cell a₂old) := by rw [cell_a₂old]; exact hs1A
  have horb := a₁old_eq_R₃_min' hp a₁old_memA a₂old_memA sc hs1P hg1 hsub
  have hfix := fix_min_a₂old' hp a₂old_memA sc hs1P hg1 hsub
  have hcoup := a₂old_eq_bot_of_a₁old' hp a₁old_memA a₂old_memA
  have vis : ∀ (X : Cell D₂) (h : GradedLe (D₂.cell X) faceA) (k : ℕ), D₂.grade X = k →
      SelfVis k (p ⟨X, h⟩) := fun X h k hk => by
    have := selfVis_at' hp ⟨X, h⟩
    change SelfVis (D₂.grade X) _ at this
    rwa [hk] at this
  have hvis : SelfVis 1 (p sc) := by
    have := selfVis_at' hp sc; rwa [show D₂.grade sc.1 = 1 from hg1] at this
  -- proper cells of the face
  have hproper : ∀ d : D₂.below faceA, IsProper d.1 →
      p d = if D₂.grade d.1 = 2 then ⊥ else p sc := by
    intro d hd
    have hnd : ¬ mute₂ d.1 := not_mute₂_of_low (by decide) ⟨d.1, d.2.trans faceA_le⟩
    by_cases h2 : D₂.grade d.1 = 2
    · rw [ite_eq_left h2]; exact proper_two_eq_bot' hp₃ d hd h2
    · rw [ite_eq_right h2]
      have hg2 : D₂.grade d.1 ≤ 2 := by
        obtain ⟨c, hc⟩ := hd; rw [← gradeP_le_of_proper hnd hc]; exact c.gradeP_le_two
      have hg1' : D₂.grade d.1 ≤ 1 := by omega
      exact const_of_respects rfl hp₁ ⟨H₀old, by rw [cell_H₀old]; exact GradedLe.refl _⟩ cell_H₀old
        ⟨d.1, ⟨d.2.1, hg1'⟩⟩ ⟨s1, ⟨hs1A.1, hg1.le⟩⟩ hd hs1P
  have L : Legal₃ (p sc) (p ⟨H₀old, H₀old_memA⟩) (p ⟨H₀old, H₀old_memA⟩) (p ⟨s₀old, s₀old_memA⟩)
      (p ⟨a₁old, a₁old_memA⟩) (p ⟨a₂old, a₂old_memA⟩) (p ⟨a₂old, a₂old_memA⟩) :=
    ⟨⟨hvis, hvx, le_rfl, id, vis _ _ 1 grade_H₀old, vis _ _ 1 grade_H₀old, vis _ _ 2 grade_s₀old,
      hyx, by rw [min_eq_right hyx]; exact vis _ _ 2 grade_s₀old⟩, hab, hbx, le_rfl, hby,
      vis _ _ 3 grade_a₁old, vis _ _ 3 grade_a₂old, vis _ _ 3 grade_a₂old,
      by rw [min_eq_right hbx]; exact vis _ _ 3 grade_a₂old, horb, hfix, hcoup,
      by rw [min_eq_right hbx]; exact id⟩
  have S : Shape₃ (sectA p sc) (p sc) (p ⟨H₀old, H₀old_memA⟩) (p ⟨H₀old, H₀old_memA⟩)
      (p ⟨s₀old, s₀old_memA⟩) (p ⟨a₁old, a₁old_memA⟩) (p ⟨a₂old, a₂old_memA⟩)
      (p ⟨a₂old, a₂old_memA⟩) :=
    ⟨sectA_in _ H₀old_memA, sectA_H₀new, sectA_U_H,
      by rw [sectA_in ⟨s₀old, mems₀old₃⟩ s₀old_memA, min_eq_right hyx], sectA_s₀new, sectA_U_S,
      sectA_in _ a₁old_memA, sectA_A₁c, sectA_in _ a₂old_memA, sectA_A₂c, sectA_b₁new, sectA_ub₁,
      fun d hd => by
        by_cases hdA : GradedLe (D₂.cell d.1) faceA
        · rw [sectA_in d hdA]; exact hproper ⟨d.1, hdA⟩ hd
        · exact sectA_proper_out d hd hdA⟩
  exact ⟨sectA p sc, respects_of_shape₃ L S, fun d => sectA_in _ d.2⟩

end SectionA

/-! ### The B-face section -/

section SectionB

/-- The B face. -/
abbrev faceB : Finset (Fin 4) × ℕ := (({1, 2, 3} : Finset (Fin 4)), 3)

theorem faceB_ne_univ : faceB.1 ≠ Finset.univ := by decide
theorem H₀new_memB : GradedLe (D₂.cell H₀new) faceB := copyB_mem _
theorem s₀new_memB : GradedLe (D₂.cell s₀new) faceB := copyB_mem _
theorem b₁new_memB : GradedLe (D₂.cell b₁new) faceB := copyB_mem _
theorem faceB₁ : GradedLe (faceB.1, 1) faceB := ⟨Finset.Subset.refl _, by decide⟩
theorem faceB_le : GradedLe faceB (Finset.univ, 3) := ⟨Finset.subset_univ _, le_rfl⟩

theorem a₁old_ne_H₀old : a₁old ≠ H₀old := ne_of_grade_ne (by rw [grade_a₁old, grade_H₀old]; decide)
theorem a₁old_ne_U_H : a₁old ≠ U_H := ne_of_grade_ne (by rw [grade_a₁old, grade_U_H]; decide)
theorem a₁old_ne_s₀old : a₁old ≠ s₀old := ne_of_grade_ne (by rw [grade_a₁old, grade_s₀old]; decide)
theorem a₁old_ne_U_S : a₁old ≠ U_S := ne_of_grade_ne (by rw [grade_a₁old, grade_U_S]; decide)
theorem a₂old_ne_H₀old : a₂old ≠ H₀old := ne_of_grade_ne (by rw [grade_a₂old, grade_H₀old]; decide)
theorem a₂old_ne_U_H : a₂old ≠ U_H := ne_of_grade_ne (by rw [grade_a₂old, grade_U_H]; decide)
theorem a₂old_ne_s₀old : a₂old ≠ s₀old := ne_of_grade_ne (by rw [grade_a₂old, grade_s₀old]; decide)
theorem a₂old_ne_U_S : a₂old ≠ U_S := ne_of_grade_ne (by rw [grade_a₂old, grade_U_S]; decide)
theorem zero_mem_scope_A₂c : (0 : Fin 4) ∈ D₂.scope A₂c := by
  change (0 : Fin 4) ∈ (D₂.cell A₂c).1; rw [cell_A₂c]; exact Finset.mem_univ _
theorem zero_mem_scope_ub₁ : (0 : Fin 4) ∈ D₂.scope ub₁ := by
  change (0 : Fin 4) ∈ (D₂.cell ub₁).1; rw [cell_ub₁]; exact Finset.mem_univ _
theorem zero_mem_scope_a₁old : (0 : Fin 4) ∈ D₂.scope a₁old := zero_mem_scope_castAdd a₁X₀ rfl
theorem zero_mem_scope_a₂old : (0 : Fin 4) ∈ D₂.scope a₂old := zero_mem_scope_castAdd a₂X₀ rfl

open Classical in
/-- **The B-face section** of a face labelling `p` with proper cell `sc`: the face literally;
`p H₀new` at the old occurrence and the grade-one controller; `min (p H₀new) (p s₀new)` at the old
level-two witness; `p s₀new` at the grade-two controller; `R₃ (min (p sc) (p b₁new))` at the four
`a` cells; `p b₁new` at `b₁`'s controller; proper cells outside the face by grade. -/
noncomputable def sectB (p : D₂.below faceB → ExtOrd) (sc : D₂.below faceB)
    (d : D₂.below (Finset.univ, 3)) : ExtOrd :=
  if hd : GradedLe (D₂.cell d.1) faceB then p ⟨d.1, hd⟩
  else if d.1 = H₀old ∨ d.1 = U_H then p ⟨H₀new, H₀new_memB⟩
  else if d.1 = s₀old then min (p ⟨H₀new, H₀new_memB⟩) (p ⟨s₀new, s₀new_memB⟩)
  else if d.1 = U_S then p ⟨s₀new, s₀new_memB⟩
  else if d.1 = a₁old ∨ d.1 = A₁c ∨ d.1 = a₂old ∨ d.1 = A₂c then
    extVisibilityReplace (min (p sc) (p ⟨b₁new, b₁new_memB⟩)) 3 3
  else if d.1 = ub₁ then p ⟨b₁new, b₁new_memB⟩
  else if D₂.grade d.1 = 2 then ⊥ else p sc

variable {p : D₂.below faceB → ExtOrd} {sc : D₂.below faceB}

theorem sectB_in (d : D₂.below (Finset.univ, 3)) (hd : GradedLe (D₂.cell d.1) faceB) :
    sectB p sc d = p ⟨d.1, hd⟩ := by
  classical
  unfold sectB; rw [dite_of_pos hd]
theorem sectB_H₀old : sectB p sc ⟨H₀old, memH₀old₃⟩ = p ⟨H₀new, H₀new_memB⟩ := by
  classical
  unfold sectB
  rw [dite_of_neg (not_faceB_of_zero zero_mem_scope_H₀old), ite_eq_left (Or.inl rfl)]
theorem sectB_U_H : sectB p sc ⟨U_H, memU_H₃⟩ = p ⟨H₀new, H₀new_memB⟩ := by
  classical
  unfold sectB
  rw [dite_of_neg (not_faceB_of_zero zero_mem_scope_U_H), ite_eq_left (Or.inr rfl)]
theorem sectB_s₀old :
    sectB p sc ⟨s₀old, mems₀old₃⟩ = min (p ⟨H₀new, H₀new_memB⟩) (p ⟨s₀new, s₀new_memB⟩) := by
  classical
  unfold sectB
  rw [dite_of_neg (not_faceB_of_zero zero_mem_scope_s₀old),
    ite_eq_right (by rintro (h | h); exacts [s₀old_ne_H₀old h, s₀old_ne_U_H h]), ite_eq_left rfl]
theorem sectB_U_S : sectB p sc ⟨U_S, memU_S₃⟩ = p ⟨s₀new, s₀new_memB⟩ := by
  classical
  unfold sectB
  rw [dite_of_neg (not_faceB_of_zero zero_mem_scope_U_S),
    ite_eq_right (by rintro (h | h); exacts [U_S_ne_H₀old h, U_S_ne_U_H h]),
    ite_eq_right U_S_ne_s₀old, ite_eq_left rfl]
theorem sectB_a (X : Cell D₂) (h : GradedLe (D₂.cell X) (Finset.univ, 3))
    (h0 : (0 : Fin 4) ∈ D₂.scope X) (h1 : X ≠ H₀old) (h2 : X ≠ U_H) (h3 : X ≠ s₀old)
    (h4 : X ≠ U_S) (ha : X = a₁old ∨ X = A₁c ∨ X = a₂old ∨ X = A₂c) :
    sectB p sc ⟨X, h⟩ = extVisibilityReplace (min (p sc) (p ⟨b₁new, b₁new_memB⟩)) 3 3 := by
  classical
  unfold sectB
  rw [dite_of_neg (not_faceB_of_zero h0), ite_eq_right (by rintro (e | e); exacts [h1 e, h2 e]),
    ite_eq_right h3, ite_eq_right h4, ite_eq_left ha]
theorem sectB_a₁old :
    sectB p sc ⟨a₁old, mema₁old₃⟩ = extVisibilityReplace (min (p sc) (p ⟨b₁new, b₁new_memB⟩)) 3 3 :=
  sectB_a _ _ zero_mem_scope_a₁old a₁old_ne_H₀old a₁old_ne_U_H a₁old_ne_s₀old a₁old_ne_U_S
    (Or.inl rfl)
theorem sectB_A₁c :
    sectB p sc ⟨A₁c, memA₁c₃⟩ = extVisibilityReplace (min (p sc) (p ⟨b₁new, b₁new_memB⟩)) 3 3 :=
  sectB_a _ _ zero_mem_scope_A₁c (fun h => H₀old_ne_A₁c h.symm) A₁c_ne_U_H
    (fun h => s₀old_ne_A₁c h.symm) A₁c_ne_U_S (Or.inr (Or.inl rfl))
theorem sectB_a₂old :
    sectB p sc ⟨a₂old, mema₂old₃⟩ = extVisibilityReplace (min (p sc) (p ⟨b₁new, b₁new_memB⟩)) 3 3 :=
  sectB_a _ _ zero_mem_scope_a₂old a₂old_ne_H₀old a₂old_ne_U_H a₂old_ne_s₀old a₂old_ne_U_S
    (Or.inr (Or.inr (Or.inl rfl)))
theorem sectB_A₂c :
    sectB p sc ⟨A₂c, memA₂c₃⟩ = extVisibilityReplace (min (p sc) (p ⟨b₁new, b₁new_memB⟩)) 3 3 :=
  sectB_a _ _ zero_mem_scope_A₂c (fun h => H₀old_ne_A₂c h.symm) A₂c_ne_U_H
    (fun h => s₀old_ne_A₂c h.symm) A₂c_ne_U_S (Or.inr (Or.inr (Or.inr rfl)))
theorem sectB_ub₁ : sectB p sc ⟨ub₁, memub₁₃⟩ = p ⟨b₁new, b₁new_memB⟩ := by
  classical
  have h4 : ¬ (ub₁ = a₁old ∨ ub₁ = A₁c ∨ ub₁ = a₂old ∨ ub₁ = A₂c) := by
    rintro (h | h | h | h)
    exacts [a₁old_ne_ub₁ h.symm, A₁c_ne_ub₁ h.symm, a₂old_ne_ub₁ h.symm, A₂c_ne_ub₁ h.symm]
  unfold sectB
  rw [dite_of_neg (not_faceB_of_zero zero_mem_scope_ub₁),
    ite_eq_right (by rintro (h | h); exacts [H₀old_ne_ub₁ h.symm, ub₁_ne_U_H h]),
    ite_eq_right (fun h => s₀old_ne_ub₁ h.symm), ite_eq_right ub₁_ne_U_S, ite_eq_right h4,
    ite_eq_left rfl]
theorem sectB_proper_out (d : D₂.below (Finset.univ, 3)) (hd : IsProper d.1)
    (hdB : ¬ GradedLe (D₂.cell d.1) faceB) :
    sectB p sc d = if D₂.grade d.1 = 2 then ⊥ else p sc := by
  classical
  have h1 : ¬ (d.1 = H₀old ∨ d.1 = U_H) := by
    rintro (e | e)
    · exact not_isProper_of_ret rfl ret₂_H₀old (e ▸ hd)
    · exact not_isProper_of_ret rfl ret₂_U_H (e ▸ hd)
  have h2 : ¬ d.1 = s₀old := fun e => not_isProper_of_ret rfl ret₂_s₀old (e ▸ hd)
  have h3 : ¬ d.1 = U_S := fun e => not_isProper_of_ret rfl ret₂_U_S (e ▸ hd)
  have h4 : ¬ (d.1 = a₁old ∨ d.1 = A₁c ∨ d.1 = a₂old ∨ d.1 = A₂c) := by
    rintro (e | e | e | e)
    · exact not_isProper_of_ret rfl ret₂_a₁old (e ▸ hd)
    · exact not_isProper_of_ret rfl ret₂_A₁c (e ▸ hd)
    · exact not_isProper_of_ret rfl ret₂_a₂old (e ▸ hd)
    · exact not_isProper_of_ret rfl ret₂_A₂c (e ▸ hd)
  have h5 : ¬ d.1 = ub₁ := fun e => not_isProper_of_ret rfl ret₂_ub₁ (e ▸ hd)
  unfold sectB
  rw [dite_of_neg hdB, ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, ite_eq_right h4,
    ite_eq_right h5]

/-- **The B face extends**: every labelling respecting the repaired semantics on the copy face
`({1,2,3}, 3)` is the restriction of one respecting it on `(univ, 3)`, by the section
`(v, x, x, y, r, r, b)` with `r = R₃ (min v b)`. -/
theorem faceB_extendsR (p : D₂.below faceB → ExtOrd) (hp : RespectsSemanticsBelow rowsR faceB p) :
    ∃ q : D₂.below (Finset.univ, 3) → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, 3) q ∧
      ∀ d : D₂.below faceB, q (CellScheme.below.mono faceB_le d) = p d := by
  classical
  obtain ⟨s1, hs1c⟩ := D₂_complete _ hsing₁
  have hs1B : GradedLe (D₂.cell s1) faceB := by rw [hs1c]; exact ⟨by decide, by decide⟩
  have hs1P : IsProper s1 := isProper_of_cell_singleton s1 1 hs1c
  have hg1 : D₂.grade s1 = 1 := by change (D₂.cell s1).2 = 1; rw [hs1c]
  set sc : D₂.below faceB := ⟨s1, hs1B⟩ with hsc
  have hp₃ : RespectsSemanticsBelow rows₃ faceB p :=
    (respects₃_iff_of_proper faceB_ne_univ p).mpr ((respectsR_iff_of_proper faceB_ne_univ p).mp hp)
  have hp₁ : RespectsSemanticsBelow rows₃ (faceB.1, 1)
      (fun d => p (CellScheme.below.mono faceB₁ d)) :=
    (respects₃_iff_of_proper (by decide) _).mpr
      ((respectsR_iff_of_proper (by decide) _).mp (hp.mono faceB₁))
  have hvx : p sc ≤ p ⟨H₀new, H₀new_memB⟩ := by
    obtain ⟨Xi, hXi, hle⟩ := hp.availability sc ⟨H₀new, H₀new_memB⟩ (by
        change (D₂.cell s1).1 ⊆ D₂.scope H₀new; rw [hs1c, scope_H₀new]; decide)
      (by change (D₂.cell s1).2 = D₂.grade H₀new; rw [hs1c, grade_H₀new])
    have : Xi = ⟨H₀new, H₀new_memB⟩ :=
      Subtype.ext (cell_inj_low hXi (by
        change (D₂.cell Xi.1).2 ≤ 2; rw [hXi]
        exact (show D₂.grade H₀new ≤ 2 by rw [grade_H₀new]; decide)))
    rw [this] at hle; exact hle
  have hyx := s₀new_le_H₀new_of_respects hp₃ s₀new_memB H₀new_memB
  have hby := b₁new_le_s₀new' hp b₁new_memB s₀new_memB
  have hbx := b₁new_le_H₀new' hp b₁new_memB H₀new_memB
  have hsub : GradedLe (D₂.cell sc.1) (D₂.cell b₁new) := by rw [cell_b₁new]; exact hs1B
  have hfix := fix_min_b₁new' hp b₁new_memB sc hs1P hg1 hsub
  have vis : ∀ (X : Cell D₂) (h : GradedLe (D₂.cell X) faceB) (k : ℕ), D₂.grade X = k →
      SelfVis k (p ⟨X, h⟩) := fun X h k hk => by
    have := selfVis_at' hp ⟨X, h⟩
    change SelfVis (D₂.grade X) _ at this
    rwa [hk] at this
  have hvis : SelfVis 1 (p sc) := by
    have := selfVis_at' hp sc; rwa [show D₂.grade sc.1 = 1 from hg1] at this
  have visb : SelfVis 3 (p ⟨b₁new, b₁new_memB⟩) := vis _ _ 3 grade_b₁new
  have hrb : extVisibilityReplace (min (p sc) (p ⟨b₁new, b₁new_memB⟩)) 3 3 ≤
      p ⟨b₁new, b₁new_memB⟩ :=
    (R₃_mono (min_le_right _ _)).trans (evr_eq_self_of_selfVis visb 3).le
  have hproper : ∀ d : D₂.below faceB, IsProper d.1 →
      p d = if D₂.grade d.1 = 2 then ⊥ else p sc := by
    intro d hd
    have hnd : ¬ mute₂ d.1 := not_mute₂_of_low (by decide) ⟨d.1, d.2.trans faceB_le⟩
    by_cases h2 : D₂.grade d.1 = 2
    · rw [ite_eq_left h2]; exact proper_two_eq_bot' hp₃ d hd h2
    · rw [ite_eq_right h2]
      have hg2 : D₂.grade d.1 ≤ 2 := by
        obtain ⟨c, hc⟩ := hd; rw [← gradeP_le_of_proper hnd hc]; exact c.gradeP_le_two
      have hg1' : D₂.grade d.1 ≤ 1 := by omega
      exact const_of_respects rfl hp₁ ⟨H₀new, by rw [cell_H₀new]; exact GradedLe.refl _⟩ cell_H₀new
        ⟨d.1, ⟨d.2.1, hg1'⟩⟩ ⟨s1, ⟨hs1B.1, hg1.le⟩⟩ hd hs1P
  have L : Legal₃ (p sc) (p ⟨H₀new, H₀new_memB⟩) (p ⟨H₀new, H₀new_memB⟩) (p ⟨s₀new, s₀new_memB⟩)
      (extVisibilityReplace (min (p sc) (p ⟨b₁new, b₁new_memB⟩)) 3 3)
      (extVisibilityReplace (min (p sc) (p ⟨b₁new, b₁new_memB⟩)) 3 3) (p ⟨b₁new, b₁new_memB⟩) :=
    ⟨⟨hvis, hvx, le_rfl, id, vis _ _ 1 grade_H₀new, vis _ _ 1 grade_H₀new, vis _ _ 2 grade_s₀new,
      hyx, by rw [min_eq_right hyx]; exact vis _ _ 2 grade_s₀new⟩, le_rfl, hrb.trans hbx, hrb, hby,
      evr_selfVis 3 _, evr_selfVis 3 _, visb, by rw [min_eq_right hbx]; exact visb, rfl, hfix, id,
      by rw [min_eq_right hbx]; exact id⟩
  have S : Shape₃ (sectB p sc) (p sc) (p ⟨H₀new, H₀new_memB⟩) (p ⟨H₀new, H₀new_memB⟩)
      (p ⟨s₀new, s₀new_memB⟩) (extVisibilityReplace (min (p sc) (p ⟨b₁new, b₁new_memB⟩)) 3 3)
      (extVisibilityReplace (min (p sc) (p ⟨b₁new, b₁new_memB⟩)) 3 3) (p ⟨b₁new, b₁new_memB⟩) :=
    ⟨sectB_H₀old, sectB_in _ H₀new_memB, sectB_U_H, sectB_s₀old, sectB_in _ s₀new_memB, sectB_U_S,
      sectB_a₁old, sectB_A₁c, sectB_a₂old, sectB_A₂c, sectB_in _ b₁new_memB, sectB_ub₁,
      fun d hd => by
        by_cases hdB : GradedLe (D₂.cell d.1) faceB
        · rw [sectB_in d hdB]; exact hproper ⟨d.1, hdB⟩ hd
        · exact sectB_proper_out d hd hdB⟩
  exact ⟨sectB p sc, respects_of_shape₃ L S, fun d => sectB_in _ d.2⟩

end SectionB

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CoupledRepairPaste
section _Consolidated_004

/-! # The relative capped paste: shared-probe pasting, the two grade-three face obligations,
and bountifulness of the repaired semantics

**The capped paste** on a linear order (`paste g q s`: `q` where `q < g`, otherwise `max g s`;
after the reviewer's research scout `SharedProbePaste.lean` and its handoff
`SHARED-PROBE-PASTING.md`, `research/smt` at `b9e221d`, ported here with the same names): it
agrees with the first label below the cap (`paste_cap`), it is literally the second wherever the
two agree below the cap (`paste_eq_of_agree`), it is monotone, **preserves minima exactly**
(`paste_min`), preserves fixed points of any operation fixing the cap (`paste_fixed`), preserves
paired bottom implications (`paste_coupling`), and **commutes with a monotone operation fixing
the cap when the two inputs agree below the cap** (`map_paste_of_agree`; not without the
agreement).  At cap `⊥` it is the second label (`paste_bot_cap`), so the face sections of
`CoupledRepairSufficiency` are the cap-`⊥` case.

**One shared coordinate is enough for legality** (`legal_paste_of_proper_agreement`): the
coordinatewise paste of two admissible parameter sets is admissible given a grade-three-visible
cap and agreement of the two **proper values** below the cap — no face-section formula and no
further compatibility law.  The exact orbit is the one equation that needs the shared
coordinate: `z₁ = R₃ (min v w) = min (R₃ v) w` since `R₃` is monotone and `w` is fixed by it, so
the pasted orbit is `paste_min` and `map_paste_of_agree` applied to `R₃`; the `(3, 1)` fixing law
and both minimum-visibility conditions are `paste_fixed` and `paste_min`, the two bottom
couplings `paste_coupling`.  Pasting the seven parameters and reconstructing the labelling is
exactly **cellwise** pasting (`shape_paste`; the dependent value `min x₀ H` through `paste_min`),
so two respecting labellings whose proper values agree below the cap paste to a respecting one
(`respects_paste_of_proper_agreement`).

**Sections give the relative lift** (`relative_lift_of_section`): for a protected collection of
cells containing a proper grade-one cell, a prescribed labelling on it, any respecting section
extending it literally, and a respecting ambient labelling agreeing with it below a
grade-three-visible cap, the cellwise paste respects `rowsR`, is literally the prescribed
labelling on the collection, and agrees with the ambient one below the cap on **every** cell.
Full agreement on the protected face is still what literal preservation needs; legality needs
only the shared proper probe.

**The two face obligations** (`faceA_liftR`, `faceB_liftR`) are the instances at the two face
sections `faceA_extendsR`, `faceB_extendsR`, anchored at the shared singleton cell `({1}, 1)`.
Bottom and top caps are covered: the cap is any grade-three self-visible value.

**Bountifulness** (`properToFullR_three`, `properToFullR`, `rowsR_isBountiful`): the
scope-changing obligation at target grade three — sources below grade three through the
transferred endpoints and `bountiful_full_scope`; at grade three the proper side is one of the two
protected faces (`proper_side`) and the face lift applies — hence `ProperToFullRLow` in full and
bountifulness of the repaired semantics through the existing reduction `rowsR_isBountiful_of`.

**The unconditional domain** (`semSchemeR : SemScheme 4`, `repaired_realization`): a coded,
consistent, **bountiful** semantics on the glued scheme, agreeing with the fixed glue on both
input faces, with a respecting labelling of `(univ, 3)` realizing the original prescribed pair
`(p₀, p₁)`.  This is claim 2 (a legal common extension of the two inputs realizing the pair);
general request service, comparison inside fixed models, and fragment-tail countability are
separate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd

/-! ## The capped paste on a linear order

After the reviewer's `SharedProbePaste.lean` (`research/smt`, `b9e221d`). -/

section Order

variable {α : Type*} [LinearOrder α]

/-- **The capped paste**: the first label where it is below the cap, otherwise the second raised
to the cap. -/
def paste (g q s : α) : α := if q < g then q else max g s

variable {g q s : α}

theorem paste_of_lt (h : q < g) : paste g q s = q := by unfold paste; rw [ite_eq_left h]
theorem paste_of_ge (h : g ≤ q) : paste g q s = max g s := by
  unfold paste; rw [ite_eq_right (not_lt.mpr h)]

theorem paste_self (g q : α) : paste g q q = q := by
  unfold paste
  split_ifs with h
  · rfl
  · exact max_eq_right (le_of_not_gt h)

/-- **Capped agreement**: the paste agrees with the first label below the cap. -/
theorem paste_cap (g q s : α) : min (paste g q s) g = min q g := by
  unfold paste
  split_ifs with h
  · rfl
  · rw [min_eq_right (le_max_left _ _), min_eq_right (le_of_not_gt h)]

/-- **Literal preservation**: where the two labels agree below the cap, the paste is the second. -/
theorem paste_eq_of_agree (h : min q g = min s g) : paste g q s = s := by
  unfold paste
  split_ifs with hq
  · have hs : s < g := by grind
    simpa only [min_eq_left hq.le, min_eq_left hs.le] using h
  · have hs : g ≤ s := by grind
    exact max_eq_right hs

theorem paste_mono {q' s' : α} (hq : q ≤ q') (hs : s ≤ s') : paste g q s ≤ paste g q' s' := by
  unfold paste
  split_ifs <;> grind

/-- **Exact minima**: the paste of minima is the minimum of the pastes. -/
theorem paste_min (g q₁ s₁ q₂ s₂ : α) :
    paste g (min q₁ q₂) (min s₁ s₂) = min (paste g q₁ s₁) (paste g q₂ s₂) := by
  unfold paste
  split_ifs <;> grind

/-- An operation fixing the cap and both labels fixes their paste (no monotonicity needed). -/
theorem paste_fixed (f : α → α) (hg : f g = g) (hq : f q = q) (hs : f s = s) :
    f (paste g q s) = paste g q s := by
  unfold paste
  split_ifs
  · exact hq
  · rcases le_total g s with h | h
    · simpa only [max_eq_right h] using hs
    · simpa only [max_eq_left h] using hg

/-- **A monotone operation fixing the cap commutes with the paste when the two inputs agree below
the cap.**  Not without the agreement. -/
theorem map_paste_of_agree (f : α → α) (hf : Monotone f) (hg : f g = g)
    (h : min q g = min s g) : f (paste g q s) = paste g (f q) (f s) := by
  by_cases hq : q < g
  · have hs : s < g := by grind
    have hqs : q = s := by
      simpa only [min_eq_left hq.le, min_eq_left hs.le] using h
    subst s
    rw [paste_self, paste_self]
  · have hqg : g ≤ q := le_of_not_gt hq
    have hfg : g ≤ f q := hg ▸ hf hqg
    simp only [paste, ite_eq_right hq, ite_eq_right (not_lt.mpr hfg), hf.map_max, hg]

end Order

section Bottom

variable {α : Type*} [LinearOrder α] [OrderBot α]

/-- At cap `⊥` the paste is the second label: the face sections are the cap-`⊥` case. -/
theorem paste_bot_cap (q s : α) : paste ⊥ q s = s := by
  rw [paste_of_ge bot_le, max_eq_right bot_le]

theorem paste_bot (g : α) : paste g ⊥ ⊥ = ⊥ := paste_self g ⊥

/-- Paired bottom implications are preserved by the paste. -/
theorem paste_coupling {g q s q' s' : α} (hq : q = ⊥ → q' = ⊥) (hs : s = ⊥ → s' = ⊥)
    (h : paste g q s = ⊥) : paste g q' s' = ⊥ := by
  by_cases hg : g = ⊥
  · subst g
    simp only [paste, not_lt_bot, ↓reduceIte, max_eq_right bot_le] at h ⊢
    exact hs h
  · have hbg : (⊥ : α) < g := bot_lt_iff_ne_bot.mpr hg
    unfold paste at h
    split_ifs at h with hqg
    · rw [hq h]
      simp only [paste, hbg, ↓reduceIte]
    · exact False.elim (hg (le_bot_iff.mp (h ▸ le_max_left g s)))

end Bottom

/-! ## Shared-probe pasting: one shared coordinate is enough for legality -/

section SharedProbe

theorem paste_visible {k : ℕ} {g q s : ExtOrd} (hg : SelfVis k g) (hq : SelfVis k q)
    (hs : SelfVis k s) : SelfVis k (paste g q s) :=
  paste_fixed (fun x => extVisibilityReplace x k k) hg hq hs

/-- **Legality of the pasted parameters** from agreement of the proper values below a
grade-three-visible cap alone.  The exact orbit is the one equation needing the shared
coordinate: `z₁ = R₃ (min v w) = min (R₃ v) w`. -/
theorem legal_paste_of_proper_agreement {g v x₀ x₁ H z₁ z₂ w v' x₀' x₁' H' z₁' z₂' w' : ExtOrd}
    (L : Legal₃ v x₀ x₁ H z₁ z₂ w) (S : Legal₃ v' x₀' x₁' H' z₁' z₂' w') (hg : SelfVis 3 g)
    (hv : min v g = min v' g) :
    Legal₃ (paste g v v') (paste g x₀ x₀') (paste g x₁ x₁') (paste g H H') (paste g z₁ z₁')
      (paste g z₂ z₂') (paste g w w') := by
  have hg1 : SelfVis 1 g := hg.mono (by omega)
  have hg2 : SelfVis 2 g := hg.mono (by omega)
  have htwo : Legal₂ (paste g v v') (paste g x₀ x₀') (paste g x₁ x₁') (paste g H H') := by
    refine ⟨paste_visible hg1 L.two.visP S.two.visP,
      paste_mono L.two.vle S.two.vle, paste_mono L.two.le01 S.two.le01,
      paste_coupling L.two.coup S.two.coup,
      paste_visible hg1 L.two.vis0 S.two.vis0, paste_visible hg1 L.two.vis1 S.two.vis1,
      paste_visible hg2 L.two.visH S.two.visH, paste_mono L.two.Hle S.two.Hle, ?_⟩
    rw [← paste_min]
    exact paste_visible hg2 L.two.vismin S.two.vismin
  refine ⟨htwo, paste_mono L.z12 S.z12, paste_mono L.z2x S.z2x,
    paste_mono L.z2w S.z2w, paste_mono L.wH S.wH,
    paste_visible hg L.vis1 S.vis1, paste_visible hg L.vis2 S.vis2,
    paste_visible hg L.visw S.visw, ?_, ?_, ?_,
    paste_coupling L.coup₃ S.coup₃, ?_⟩
  · rw [← paste_min]
    exact paste_visible hg L.vismin S.vismin
  · let R : ExtOrd → ExtOrd := fun x => extVisibilityReplace x 3 3
    have hR : Monotone R := fun _ _ h => evr_mono h le_rfl
    have hw : R w = w := L.visw
    have hw' : R w' = w' := S.visw
    have hpw : R (paste g w w') = paste g w w' := paste_visible hg L.visw S.visw
    change paste g z₁ z₁' = R (min (paste g v v') (paste g w w'))
    calc
      paste g z₁ z₁' = paste g (min (R v) w) (min (R v') w') := by
        rw [L.orbit, S.orbit]
        change paste g (R (min v w)) (R (min v' w')) = _
        rw [hR.map_min, hR.map_min, hw, hw']
      _ = min (paste g (R v) (R v')) (paste g w w') := paste_min _ _ _ _ _
      _ = min (R (paste g v v')) (paste g w w') := by
        rw [← map_paste_of_agree R hR hg hv]
      _ = R (min (paste g v v') (paste g w w')) := by rw [hR.map_min, hpw]
  · rw [← paste_min]
    exact paste_fixed (fun x => extVisibilityReplace x 3 1)
      (fix₃₁_of_selfVis₃ hg) L.fix S.fix
  · rw [← paste_min]
    exact paste_coupling L.coup₄ S.coup₄

/-- **Pasting the parameters is cellwise pasting** (the dependent value `min x₀ H` through
`paste_min`). -/
theorem shape_paste {q s : D₂.below (Finset.univ, 3) → ExtOrd}
    {v x₀ x₁ H z₁ z₂ w v' x₀' x₁' H' z₁' z₂' w' : ExtOrd}
    (Q : Shape₃ q v x₀ x₁ H z₁ z₂ w) (S : Shape₃ s v' x₀' x₁' H' z₁' z₂' w') (g : ExtOrd) :
    Shape₃ (fun d => paste g (q d) (s d))
      (paste g v v') (paste g x₀ x₀') (paste g x₁ x₁') (paste g H H')
      (paste g z₁ z₁') (paste g z₂ z₂') (paste g w w') where
  at_H₀old := by rw [Q.at_H₀old, S.at_H₀old]
  at_H₀new := by rw [Q.at_H₀new, S.at_H₀new]
  at_U_H := by rw [Q.at_U_H, S.at_U_H]
  at_s₀old := by rw [Q.at_s₀old, S.at_s₀old, paste_min]
  at_s₀new := by rw [Q.at_s₀new, S.at_s₀new]
  at_U_S := by rw [Q.at_U_S, S.at_U_S]
  at_a₁old := by rw [Q.at_a₁old, S.at_a₁old]
  at_A₁c := by rw [Q.at_A₁c, S.at_A₁c]
  at_a₂old := by rw [Q.at_a₂old, S.at_a₂old]
  at_A₂c := by rw [Q.at_A₂c, S.at_A₂c]
  at_b₁new := by rw [Q.at_b₁new, S.at_b₁new]
  at_ub₁ := by rw [Q.at_ub₁, S.at_ub₁]
  at_proper d hd := by
    rw [Q.at_proper d hd, S.at_proper d hd]
    split_ifs
    · exact paste_bot g
    · rfl

/-- **Two respecting labellings whose proper values agree below a grade-three-visible cap paste
to a respecting labelling.** -/
theorem respects_paste_of_proper_agreement {q s : D₂.below (Finset.univ, 3) → ExtOrd}
    (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q)
    (hs : RespectsSemanticsBelow rowsR (Finset.univ, 3) s)
    (sc : D₂.below (Finset.univ, 3)) (hsc : IsProper sc.1) (hgrade : D₂.grade sc.1 = 1)
    (s1 : D₂.below (Finset.univ, 3)) (hs1 : IsProper s1.1) (hs1c : D₂.cell s1.1 = ({1}, 1))
    {g : ExtOrd} (hg : SelfVis 3 g) (hagree : min (q sc) g = min (s sc) g) :
    RespectsSemanticsBelow rowsR (Finset.univ, 3) (fun d => paste g (q d) (s d)) := by
  obtain ⟨Q, LQ⟩ := shape_legal_of_respectsR hq sc hsc hgrade s1 hs1 hs1c
  obtain ⟨S, LS⟩ := shape_legal_of_respectsR hs sc hsc hgrade s1 hs1 hs1c
  exact respects_of_shape₃ (legal_paste_of_proper_agreement LQ LS hg hagree) (shape_paste Q S g)

/-- **Sections give the relative lift**: a prescribed labelling `p` on a protected collection of
cells containing a proper grade-one anchor, a respecting section `s` extending it literally, and
a respecting ambient labelling `q` agreeing with `p` below a grade-three-visible cap have a
common refinement — the cellwise paste — respecting `rowsR`, literally `p` on the collection,
and agreeing with `q` below the cap on every cell. -/
theorem relative_lift_of_section {I : Type*} (embed : I → D₂.below (Finset.univ, 3)) (anchor : I)
    (hprotected : IsProper (embed anchor).1) (hgrade : D₂.grade (embed anchor).1 = 1)
    (s1 : D₂.below (Finset.univ, 3)) (hs1 : IsProper s1.1) (hs1c : D₂.cell s1.1 = ({1}, 1))
    (p : I → ExtOrd) (q s : D₂.below (Finset.univ, 3) → ExtOrd)
    (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q)
    (hs : RespectsSemanticsBelow rowsR (Finset.univ, 3) s)
    (hsection : ∀ d, s (embed d) = p d) {g : ExtOrd} (hg : SelfVis 3 g)
    (hagree : ∀ d, min (q (embed d)) g = min (p d) g) :
    ∃ r : D₂.below (Finset.univ, 3) → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, 3) r ∧
      (∀ d, min (r d) g = min (q d) g) ∧ (∀ d, r (embed d) = p d) := by
  refine ⟨fun d => paste g (q d) (s d), ?_, fun d => paste_cap g (q d) (s d), ?_⟩
  · apply respects_paste_of_proper_agreement hq hs (embed anchor) hprotected hgrade s1 hs1 hs1c hg
    rw [hsection anchor]
    exact hagree anchor
  · intro d
    change paste g (q (embed d)) (s (embed d)) = p d
    rw [hsection d]
    exact paste_eq_of_agree (hagree d)

end SharedProbe

/-! ## The two face obligations: the relative lift at the two face sections -/

section FaceLifts

/-- **The A-face obligation**: a labelling respecting the repaired semantics on the old face
`({0,1,2}, 3)` and one respecting it on `(univ, 3)`, agreeing on the face below a
grade-three-visible cap, have a common refinement — the paste with the A-face section. -/
theorem faceA_liftR (p : D₂.below faceA → ExtOrd) (hp : RespectsSemanticsBelow rowsR faceA p)
    (q : D₂.below (Finset.univ, 3) → ExtOrd) (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q)
    (γ : ExtOrd) (hγ : SelfVis 3 γ)
    (hagree : ∀ d : D₂.below faceA, min (q (CellScheme.below.mono faceA_le d)) γ = min (p d) γ) :
    ∃ q' : D₂.below (Finset.univ, 3) → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, 3) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D₂.below faceA, q' (CellScheme.below.mono faceA_le d) = p d) := by
  obtain ⟨s, hs, hsp⟩ := faceA_extendsR p hp
  obtain ⟨s1, hs1c⟩ := D₂_complete _ hsing₁
  have hs1A : GradedLe (D₂.cell s1) faceA := by rw [hs1c]; exact ⟨by decide, by decide⟩
  have hs1P : IsProper s1 := isProper_of_cell_singleton s1 1 hs1c
  have hg1 : D₂.grade s1 = 1 := by change (D₂.cell s1).2 = 1; rw [hs1c]
  exact relative_lift_of_section (CellScheme.below.mono faceA_le) ⟨s1, hs1A⟩ hs1P hg1
    ⟨s1, hs1A.trans faceA_le⟩ hs1P hs1c p q s hq hs hsp hγ hagree

/-- **The B-face obligation**: the same for the copy face `({1,2,3}, 3)`, with the B-face
section. -/
theorem faceB_liftR (p : D₂.below faceB → ExtOrd) (hp : RespectsSemanticsBelow rowsR faceB p)
    (q : D₂.below (Finset.univ, 3) → ExtOrd) (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q)
    (γ : ExtOrd) (hγ : SelfVis 3 γ)
    (hagree : ∀ d : D₂.below faceB, min (q (CellScheme.below.mono faceB_le d)) γ = min (p d) γ) :
    ∃ q' : D₂.below (Finset.univ, 3) → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, 3) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D₂.below faceB, q' (CellScheme.below.mono faceB_le d) = p d) := by
  obtain ⟨s, hs, hsp⟩ := faceB_extendsR p hp
  obtain ⟨s1, hs1c⟩ := D₂_complete _ hsing₁
  have hs1B : GradedLe (D₂.cell s1) faceB := by rw [hs1c]; exact ⟨by decide, by decide⟩
  have hs1P : IsProper s1 := isProper_of_cell_singleton s1 1 hs1c
  have hg1 : D₂.grade s1 = 1 := by change (D₂.cell s1).2 = 1; rw [hs1c]
  exact relative_lift_of_section (CellScheme.below.mono faceB_le) ⟨s1, hs1B⟩ hs1P hg1
    ⟨s1, hs1B.trans faceB_le⟩ hs1P hs1c p q s hq hs hsp hγ hagree

end FaceLifts

/-! ## The scope-changing obligation at grade three, and bountifulness -/

section Bountiful

theorem card_univ_fin4 : (Finset.univ : Finset (Fin 4)).card = 4 := by decide
theorem mem_faceA_of_ne_three : ∀ x : Fin 4, x ≠ 3 → x ∈ ({0, 1, 2} : Finset (Fin 4)) := by
  decide
theorem mem_faceB_of_ne_zero : ∀ x : Fin 4, x ≠ 0 → x ∈ ({1, 2, 3} : Finset (Fin 4)) := by
  decide

/-- **The scope-changing obligation at target grade three**: below grade three through the
transferred endpoints and full-scope bountifulness; at grade three, the proper side is one of the
two protected faces, and the face lift applies. -/
theorem properToFullR_three (CI : Finset (Fin 4) × ℕ) (hCI : CI ∈ Plan.gradedPlan plan₄)
    (hC : CI.1 ≠ Finset.univ) (hU : (Finset.univ, 3) ∈ Plan.gradedPlan plan₄)
    (h : GradedLe CI (Finset.univ, 3))
    (p : D₂.below CI → ExtOrd) (q : D₂.below (Finset.univ, 3) → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow rowsR CI p) (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q)
    (hγ : extVisibilityReplace γ 3 3 = γ)
    (hagree : ∀ d : D₂.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D₂.below (Finset.univ, 3) → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, 3) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D₂.below CI, q' (CellScheme.below.mono h d) = p d) := by
  obtain ⟨C, i⟩ := CI
  obtain ⟨hCp, hi0, hic⟩ := Plan.mem_gradedPlan.mp hCI
  dsimp only at hCp hi0 hic hC
  have hi3 : i ≤ 3 := h.2
  have hUp : (Finset.univ : Finset (Fin 4)) ∈ plan₄ := (Plan.mem_gradedPlan.mp hU).1
  by_cases hi2 : i ≤ 2
  · have hi : GradedLe ((Finset.univ : Finset (Fin 4)), i) (Finset.univ, 3) :=
      ⟨Finset.Subset.refl _, hi3⟩
    have hCi : GradedLe (C, i) (Finset.univ, i) := ⟨Finset.subset_univ _, le_rfl⟩
    have hUi : ((Finset.univ : Finset (Fin 4)), i) ∈ Plan.gradedPlan plan₄ :=
      Plan.mem_gradedPlan.mpr ⟨hUp, hi0, by rw [card_univ_fin4]; omega⟩
    have hγi : extVisibilityReplace γ i i = γ := (show SelfVis 3 γ from hγ).mono hi3
    obtain ⟨qᵢ, hqᵢ, hqᵢγ, hqᵢext⟩ := properToFullR_of_le_two (C, i) i hi2 hCI hC hUi hCi p
      (fun d => q (CellScheme.below.mono hi d)) γ hp (hq.mono hi) hγi (fun d => hagree d)
    obtain ⟨q', hq', hq'γ, hq'ext⟩ :=
      bountiful_full_scope rowsR hi qᵢ q γ hqᵢ hq hγ (fun d => (hqᵢγ d).symm)
    refine ⟨q', hq', hq'γ, fun d => ?_⟩
    have e : CellScheme.below.mono h d =
        CellScheme.below.mono hi (CellScheme.below.mono hCi d) := rfl
    rw [e, hq'ext, hqᵢext]
  · have hi3' : i = 3 := by omega
    subst hi3'
    rcases proper_side C hCp hC with h3 | h0
    · have hCe : C = {0, 1, 2} := Finset.eq_of_subset_of_card_le
        (fun x hx => mem_faceA_of_ne_three x fun e => h3 (e ▸ hx))
        (by rw [show ({0, 1, 2} : Finset (Fin 4)).card = 3 from by decide]; exact hic)
      subst hCe
      exact faceA_liftR p hp q hq γ hγ hagree
    · have hCe : C = {1, 2, 3} := Finset.eq_of_subset_of_card_le
        (fun x hx => mem_faceB_of_ne_zero x fun e => h0 (e ▸ hx))
        (by rw [show ({1, 2, 3} : Finset (Fin 4)).card = 3 from by decide]; exact hic)
      subst hCe
      exact faceB_liftR p hp q hq γ hγ hagree

/-- **The scope-changing obligation of the repaired semantics holds at every grade.** -/
theorem properToFullR : ProperToFullRLow := by
  intro CI j hj hCI hC hU h p q γ hp hq hγ hagree
  by_cases hj2 : j ≤ 2
  · exact properToFullR_of_le_two CI j hj2 hCI hC hU h p q γ hp hq hγ hagree
  · have hj3 : j = 3 := by omega
    subst hj3
    exact properToFullR_three CI hCI hC hU h p q γ hp hq hγ hagree

/-- **The repaired semantics is bountiful.** -/
theorem rowsR_isBountiful : rowsR.IsBountiful := rowsR_isBountiful_of properToFullR

/-- **The repaired coupled domain**: unconditional. -/
noncomputable def semSchemeR : SemScheme 4 where
  scheme := D₂
  rows := rowsR
  rows_coded := rowsR_coded
  consistent := rowsR_consistent
  bountiful := rowsR_isBountiful
  complete := D₂_complete

/-- **The repaired construction realizes the prescribed pair**: a coded, consistent, bountiful
semantics on the glued scheme, agreeing with the fixed glue on both input faces, together with a
respecting labelling of the full grade-three lower set realizing the original prescribed pair. -/
theorem repaired_realization :
    ∃ sem : Semantics D₂, sem.IsCoded ∧ sem.IsConsistent ∧ sem.IsBountiful ∧
      (∀ (i : Cell C₀) (d : D₂.below (D₂.cell (Fin.castAdd (Fintype.card New₂) i))),
        sem.E (Fin.castAdd (Fintype.card New₂) i) d =
          rows₂.E (Fin.castAdd (Fintype.card New₂) i) d) ∧
      (∀ (c : Cell C₁) (d : D₂.below (D₂.cell (copyB c))),
        sem.E (copyB c) d = rows₂.E (copyB c) d) ∧
      ∃ q : D₂.below (Finset.univ, 3) → ExtOrd,
        RespectsSemanticsBelow sem (Finset.univ, 3) q ∧ RealizesPair q :=
  ⟨rowsR, rowsR_coded, rowsR_consistent, rowsR_isBountiful,
    fun i d => rowsR_E_of_A (aFace_castAdd i) d, fun c d => rowsR_E_of_B (copyB_mem c) d,
    fun d => qL d.1, qL_respectsR, qL_realizes⟩

end Bountiful

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.FiniteCutEntailment
section _Consolidated_005

/-!
# A finite-cut entailment test on the unchanged repaired domain

This bounded test uses the existing repaired domain and leaves all source rows unchanged.
The fresh request is the B-face grade-three cell, not a copied singleton.
Its label dominates the old A-face cap in every respecting labelling. Consequently
the cutoff inequality holds universally, with no further retention or pasting.
The inequality direction is old cap <= fresh label (not the reverse).
This is a one-request fixed-geometry theorem, not arbitrary comparison.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.FiniteCutEntailment

open Transform Value ExtOrd

abbrev Lower := D₂.below (Finset.univ, 3)

noncomputable def oldCap : Lower := ⟨a₂old, mema₂old₃⟩
noncomputable def fresh : Lower := ⟨b₁new, memb₁new₃⟩

/-- The decisive universal inequality uses only already compiled probe laws. -/
theorem oldCap_le_fresh {q : Lower → ExtOrd}
    (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q) :
    q oldCap ≤ q fresh := by
  change q ⟨a₂old, mema₂old₃⟩ ≤ q ⟨b₁new, memb₁new₃⟩
  rw [a₂old_eq_A₂c_of_respectsR hq, b₁new_eq_ub₁_of_respectsR hq]
  exact A₂c_le_ub₁_of_respectsR hq

/-- Cap dominance alone implies every requested cutoff inequality. -/
theorem cutoffBound_of_cap_le {D : Type*} {grade : D → ℕ}
    (R : FiniteReferenceData D grade) {q : D → ExtOrd}
    (h : ∀ r ∈ R.requests, q R.cap ≤ q r.cell) : R.CutoffBound q := by
  intro _ r hr
  rw [min_eq_right (h r hr)]
  exact min_le_right _ _

/-- A grade-one reference, the old A cap/trigger, and one fresh offset-zero request. -/
noncomputable def references (α : Ordinal.{0}) (sc : Lower) (hg : D₂.grade sc.1 = 1) :
    FiniteReferenceData Lower (fun d => D₂.grade d.1) where
  N := 3
  cap := oldCap
  cap_grade := grade_a₂old
  trigger := oldCap
  rep _ := sc
  requests := [⟨fresh, α, 0⟩]
  req_grade_le r hr := by
    have e : r = ⟨fresh, α, 0⟩ := List.mem_singleton.mp hr
    subst r
    exact grade_b₁new.le
  rep_grade_le _ _ := by rw [hg]; decide
  offset_lt r hr := by
    have e : r = ⟨fresh, α, 0⟩ := List.mem_singleton.mp hr
    subst r
    change 0 < 3
    decide

/-- Universal correctness in the inequality sense; it needs no reference-label equation. -/
theorem cutoffBound_of_respects (α : Ordinal.{0}) (sc : Lower) (hg : D₂.grade sc.1 = 1)
    {q : Lower → ExtOrd} (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q) :
    (references α sc hg).CutoffBound q := by
  apply cutoffBound_of_cap_le
  intro r hr
  have e : r = ⟨fresh, α, 0⟩ := List.mem_singleton.mp hr
  subst r
  exact oldCap_le_fresh hq

/-- The existing consumer applies uniformly in the displayed cut and offset. -/
theorem readback_via_reference (α : Ordinal.{0}) (hα : limitPart α = α)
    (sc : Lower) (hg : D₂.grade sc.1 = 1) {j : ℕ} (hj : j < 3)
    {q : Lower → ExtOrd} (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q)
    (href : q sc = ofOrd (α + j)) (hcap : ofOrd α ≤ q oldCap)
    (htrigger : q oldCap ≠ ⊥) : truncExt α (q fresh) = ⊤ := by
  exact (cutoffBound_of_respects α sc hg hq).readback_top htrigger
    (List.mem_singleton_self _) rfl hα hj href hcap

/-- Stronger direct readback: no representative, trigger, or limit assumption is needed. -/
theorem readback_of_old_cap (α : Ordinal.{0}) {q : Lower → ExtOrd}
    (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q)
    (hcap : ofOrd α ≤ q oldCap) : truncExt α (q fresh) = ⊤ :=
  truncExt_eq_top_of_ge (hcap.trans (oldCap_le_fresh hq))

/-- The request uses the new point and does not lie in the protected A face. -/
theorem fresh_not_old_face : ¬ GradedLe (D₂.cell fresh.1) faceA :=
  not_faceA_of_three three_mem_scope_b₁new

/-- A consistent row, extended by bottom outside its lower set, respects its own index. -/
theorem rowOf_respects_at_index {n : ℕ} (D : SemScheme (n + 1)) (c : Cell D.scheme)
    (BJ : Finset (Fin (n + 1)) × ℕ) (hc : D.scheme.cell c = BJ) :
    RespectsSemanticsBelow D.rows BJ (fun d => D.rowOf c d.1) := by
  subst BJ
  have he : (fun d : D.scheme.below (D.scheme.cell c) => D.rowOf c d.1) = D.rows.E c :=
    funext fun d => D.rowOf_of_le c d.2
  rw [he]
  exact D.consistent c

/-- Every full-scope grade-three controller passes the actual row cutoff test. -/
theorem controllerRows_cutoffBound (α : Ordinal.{0}) (sc : Lower)
    (hg : D₂.grade sc.1 = 1) (c : Cell D₂) (hc : D₂.cell c = (Finset.univ, 3)) :
    (references α sc hg).CutoffBound (fun d => semSchemeR.rowOf c d.1) :=
  cutoffBound_of_respects α sc hg (rowOf_respects_at_index semSchemeR c _ hc)

/-- For any respecting labelling of the fixed A face with a high enough old cap, an extension
exists, and every respecting extension has the desired reduced value at the fresh cell. -/
theorem faceA_universal_readback (α : Ordinal.{0}) (p : D₂.below faceA → ExtOrd)
    (hp : RespectsSemanticsBelow rowsR faceA p)
    (hcap : ofOrd α ≤ p ⟨a₂old, a₂old_memA⟩) :
    (∃ q : Lower → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, 3) q ∧
      ∀ d, q (CellScheme.below.mono faceA_le d) = p d) ∧
    (∀ q : Lower → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, 3) q →
      (∀ d, q (CellScheme.below.mono faceA_le d) = p d) →
      truncExt α (q fresh) = ⊤) := by
  refine ⟨faceA_extendsR p hp, ?_⟩
  intro q hq hext
  apply readback_of_old_cap α hq
  have he := hext ⟨a₂old, a₂old_memA⟩
  change q oldCap = p ⟨a₂old, a₂old_memA⟩ at he
  rwa [he]

/-- The prescribed display really separates the two cap labels. -/
theorem prescribed_display_strict : qL oldCap.1 < qL fresh.1 := by
  have hA := a₂old_eq_A₂c_of_respectsR qL_respectsR
  have hB := b₁new_eq_ub₁_of_respectsR qL_respectsR
  change qL a₂old = qL A₂c at hA
  change qL b₁new = qL ub₁ at hB
  change qL a₂old < qL b₁new
  rw [hA, hB, qL_A₂c, qL_ub₁]
  exact γ₀_lt_γ₁

/-- A nonvacuous instance: the prescribed display has old cap `ω + 4`, a strictly larger
fresh cap, and top readback at cut `ω`. -/
theorem prescribed_cut_readback :
    truncExt Ordinal.omega0 (qL fresh.1) = ⊤ := by
  apply readback_of_old_cap Ordinal.omega0 qL_respectsR
  have hA := a₂old_eq_A₂c_of_respectsR qL_respectsR
  change qL a₂old = qL A₂c at hA
  change ofOrd Ordinal.omega0 ≤ qL a₂old
  rw [hA, qL_A₂c]
  unfold γ₀
  rw [ofOrd_le_ofOrd, Nat.cast_one, mul_one]
  simp

/-- The successful request is not a universal equality/duplication assertion. -/
theorem not_forced_duplicate :
    ¬ ∀ q : Lower → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, 3) q →
      q fresh = q oldCap := by
  intro h
  exact (ne_of_lt prescribed_display_strict) (h (fun d => qL d.1) qL_respectsR).symm

/-- The apparently harder lower controllers already obey the cutoff inequality: the old cap
lies below `w`, and the exact orbit controls `z₁`. -/
theorem legal_cutoff_bounds {v x₀ x₁ H z₁ z₂ w : ExtOrd}
    (L : Legal₃ v x₀ x₁ H z₁ z₂ w) :
    min (extVisibilityReplace v 3 0) z₂ ≤ z₁ ∧ z₂ ≤ w ∧ z₂ ≤ H := by
  have hv0 : extVisibilityReplace v 3 0 ≤ v := by
    rcases ExtOrd.cases v with rfl | rfl | ⟨α, rfl⟩
    · simp
    · simp
    · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
      unfold visibilityReplace ordinalReplace
      split
      · simpa using limitPart_le α
      · exact le_rfl
  refine ⟨?_, L.z2w, L.z2w.trans L.wH⟩
  calc
    min (extVisibilityReplace v 3 0) z₂ ≤ min v w :=
      min_le_min hv0 L.z2w
    _ ≤ extVisibilityReplace (min v w) 3 3 := le_extVisibilityReplace_self _ _
    _ = z₁ := L.orbit.symm

/-- With both the proper value and old cap above a cut, all seven non-mute parameters and the
dependent old grade-two value are above it. This warns that the one-cut test is an all-high
test, not arbitrary finite-pattern transfer. -/
theorem all_parameters_above_cut {v x₀ x₁ H z₁ z₂ w c : ExtOrd}
    (L : Legal₃ v x₀ x₁ H z₁ z₂ w) (hv : c ≤ v) (hc : c ≤ z₂) :
    c ≤ x₀ ∧ c ≤ x₁ ∧ c ≤ H ∧ c ≤ z₁ ∧ c ≤ w ∧ c ≤ min x₀ H := by
  have hw := hc.trans L.z2w
  have hH := hw.trans L.wH
  have hx := hv.trans L.two.vle
  refine ⟨hx, hx.trans L.two.le01, hH, ?_, hw, le_min hx hH⟩
  rw [L.orbit]
  exact (le_min hv hw).trans (le_extVisibilityReplace_self _ _)

/-! ## Scheme-independent pasting of correctness -/

/-- Trigger agreement makes an active paste activate both inputs at a nonbottom paste cap. -/
theorem active_inputs {g a b : ExtOrd} (hg : g ≠ ⊥)
    (hab : min a g = min b g) (ht : paste g a b ≠ ⊥) : a ≠ ⊥ ∧ b ≠ ⊥ := by
  constructor
  · intro ha
    apply ht
    rw [ha, paste_of_lt (bot_lt_iff_ne_bot.mpr hg)]
  · rwa [paste_eq_of_agree hab] at ht

/-- Cutoff correctness is closed under paste at any comparison grade, provided the two inputs
agree below the paste cap at the representatives and the trigger. No cap-cell agreement. -/
theorem cutoffBound_paste {D : Type*} {grade : D → ℕ}
    (R : FiniteReferenceData D grade) {q s : D → ExtOrd} {g : ExtOrd}
    (hg : SelfVis R.N g) (hq : R.CutoffBound q) (hs : R.CutoffBound s)
    (hrep : ∀ r ∈ R.requests, min (q (R.rep r.block)) g = min (s (R.rep r.block)) g)
    (htrig : min (q R.trigger) g = min (s R.trigger) g) :
    R.CutoffBound (fun d => paste g (q d) (s d)) := by
  by_cases hgb : g = ⊥
  · subst g
    simpa only [paste_bot_cap] using hs
  intro ht r hr
  obtain ⟨hqt, hst⟩ := active_inputs hgb htrig ht
  have hν := map_paste_of_agree (fun x => extVisibilityReplace x R.N r.offset)
    (fun _ _ h => evr_mono h (R.offset_lt r hr).le)
    (evr_eq_self_of_selfVis hg r.offset) (hrep r hr)
  change min (extVisibilityReplace (paste g (q (R.rep r.block)) (s (R.rep r.block)))
    R.N r.offset) (paste g (q R.cap) (s R.cap)) ≤ _
  rw [hν, ← paste_min, ← paste_min]
  exact paste_mono (hq hqt r hr) (hs hst r hr)

/-- The finite equality form is closed under the very same paste hypotheses. -/
theorem correct_paste {D : Type*} {grade : D → ℕ}
    (R : FiniteReferenceData D grade) {q s : D → ExtOrd} {g : ExtOrd}
    (hg : SelfVis R.N g) (hq : R.Correct q) (hs : R.Correct s)
    (hrep : ∀ r ∈ R.requests, min (q (R.rep r.block)) g = min (s (R.rep r.block)) g)
    (htrig : min (q R.trigger) g = min (s R.trigger) g) :
    R.Correct (fun d => paste g (q d) (s d)) := by
  by_cases hgb : g = ⊥
  · subst g
    simpa only [paste_bot_cap] using hs
  intro ht r hr
  obtain ⟨hqt, hst⟩ := active_inputs hgb htrig ht
  have hν := map_paste_of_agree (fun x => extVisibilityReplace x R.N r.offset)
    (fun _ _ h => evr_mono h (R.offset_lt r hr).le)
    (evr_eq_self_of_selfVis hg r.offset) (hrep r hr)
  change min (paste g (q r.cell) (s r.cell)) (paste g (q R.cap) (s R.cap)) = _
  rw [← paste_min, hq hqt r hr, hs hst r hr, paste_min, ← hν]

end VaughtConjecture.Knight.FiniteCutEntailment

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GradeEnvelope
section _Consolidated_006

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

end _Consolidated_006

-- Source: VaughtConjecture.Knight.MixedIndexSection
section _Consolidated_007

/-! # Uniform request-row preservation, and the collision obstruction at a mixed index

**Uniform request-row preservation** (`prescribedRows_req`): one theorem covers every request
cell, fresh or root — the prescribed row of an identified request cell, read at an identified
request cell below it, is the request's row.  On fresh cells this is
`prescribedRows_fresh`; on root cells it is `prescribedRows_root` composed with the **shared-root
semantic equality**: the context's rows restricted to the root face and the request's rows
restricted to its initial face agree (`SharedRootRows`), which is what an equality of the two
restricted domains with their semantics yields (`sharedRootRows_of_eq`, from
`SemScheme.rows_E_castCellEq`) — over the actual context, `ReferenceContext.sharedRootRows`,
from the two face equations of `ReferenceContext.shared_root`.

**One genuinely mixed index, working backwards from a section.**  Fix a remaining-index cell
`M` and a candidate row for it in advance (the diagonal candidate of
`RequestFaceIdentification`, or any row); ask whether every relevant prescribed face labelling
has a respecting extension through `M`.  The first explicit obstruction is to **mixed
locality**, and it is a *collision*: locality at `M` reads every lower cell through one shifter
applied to the row's value, so two lower cells of the same grade at which the row reads the
same value receive the same label below the cap `r M` under every respecting `r`
(`RespectsSemanticsBelow.probe_eq_of_row_eq`, restated as `capped_eq_of_row_eq`).  For the
diagonal candidate this is `diagonal_row_identifies`: cells with equal diagonals and grades
cannot be separated below the cap.  So a prescribed pair of face labellings that separates two
equal-diagonal same-grade cells below `M` — up to the cap — has **no** respecting extension with
that row at `M`; the row must be chosen to separate whatever the permitted labellings separate.

**The concrete instance** (`diagonal_H₀old_eq_H₀new`, `no_realization_of_equal_H₀_rows`): in the
repaired coupled semantics the diagonals of `H₀old` and `H₀new` coincide (both cells retract to
the same cell of the three-cell family), while the prescribed pair labels them `γ₀ < γ₁`; hence
no semantics on the glued scheme whose full-scope controllers read equal values at the two
cells — the diagonal candidate in particular — admits a respecting labelling realizing the pair.
This is the collision at the smallest mixed index, and it is exactly why the coupled
construction needed separating controllers (`separating_controllers_of_realizes`).  No row is
chosen after seeing the universally quantified input; the obstruction is stated against the
fixed candidate family.  Additional controllers at an outside index are the room availability
leaves; their usefulness is not assumed here.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value
open CellScheme.restrictFace (toCell belowMap pushGraded)

/-! ## Rows along an equality of domains with semantics -/

section RowsCast

variable {n : ℕ}

/-- The rows of equal domains agree along cell transport. -/
theorem SemScheme.rows_E_castCellEq {D₁ D₂ : SemScheme n} (h : D₁ = D₂) (Sig : Cell D₁.scheme)
    (d : D₁.scheme.below (D₁.scheme.cell Sig)) :
    D₂.rows.E (castCellEq (congrArg SemScheme.scheme h) Sig)
        ⟨castCellEq (congrArg SemScheme.scheme h) d.1, by
          rw [cell_castCellEq, cell_castCellEq]; exact d.2⟩ =
      D₁.rows.E Sig d := by
  subst h; rfl

end RowsCast

/-! ## Uniform request-row preservation -/

section Uniform

variable {m n : ℕ} {X : CellScheme (ι := Fin m) Finset.univ}
  {Y : CellScheme (ι := Fin (n + 1)) Finset.univ} {e : Fin n ↪ Fin m}
  {Rp : Finset (Finset (Fin (m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    X.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) =
    Y.plan.image (Finset.image (onePointProj e))}
  (hvX : Finset.univ.image e ∈ X.plan) (hvY : Finset.univ.image Fin.castSuccEmb ∈ Y.plan)
  (hroot : X.restrictFace e hvX = Y.restrictFace Fin.castSuccEmb hvY)
  (rowsX : Semantics X) (rowsY : Semantics Y)

/-- A cell below a transported cell of the root, transported. -/
noncomputable def rootBelowCast (j : Cell (Y.restrictFace Fin.castSuccEmb hvY))
    (d : (X.restrictFace e hvX).below
      ((X.restrictFace e hvX).cell (castCellEq hroot.symm j))) :
    (Y.restrictFace Fin.castSuccEmb hvY).below ((Y.restrictFace Fin.castSuccEmb hvY).cell j) :=
  ⟨castCellEq hroot d.1, by
    rw [cell_castCellEq, ← cell_castCellEq hroot.symm j]
    exact d.2⟩

/-- **Shared-root agreement of rows**: the context's rows at the context cells of the root agree
with the request's rows at the request cells of the root, read at corresponding cells. -/
def SharedRootRows : Prop :=
  ∀ (j : Cell (Y.restrictFace Fin.castSuccEmb hvY))
    (d : (X.restrictFace e hvX).below
      ((X.restrictFace e hvX).cell (castCellEq hroot.symm j))),
    rowsX.E (rootCell hvX hvY hroot j) (belowMap X e hvX _ d) =
      rowsY.E (toCell Y Fin.castSuccEmb hvY j)
        (belowMap Y Fin.castSuccEmb hvY j (rootBelowCast hvX hvY hroot j d))

/-- Shared-root agreement of rows follows from an equality of the two restricted domains with
their semantics. -/
theorem sharedRootRows_of_eq {X' Y' : SemScheme _} (hX' : X'.scheme = X) (hY' : Y'.scheme = Y)
    (hvX' : Finset.univ.image e ∈ X'.scheme.plan)
    (hvY' : Finset.univ.image Fin.castSuccEmb ∈ Y'.scheme.plan)
    (hSR : X'.restrictFace e hvX' = Y'.restrictFace Fin.castSuccEmb hvY')
    (hrX : HEq X'.rows rowsX) (hrY : HEq Y'.rows rowsY) :
    SharedRootRows hvX hvY hroot rowsX rowsY := by
  subst hX' hY'
  obtain rfl := eq_of_heq hrX
  obtain rfl := eq_of_heq hrY
  intro j d
  have key := SemScheme.rows_E_castCellEq hSR (castCellEq hroot.symm j) d
  refine (key.symm.trans ?_)
  exact Semantics.E_congr Y'.rows
    (congrArg (toCell Y'.scheme Fin.castSuccEmb hvY') (castCellEq_castCellEq_symm hroot j)) rfl

variable {ctrl : ∀ b : OutsideIndex e Rp, (requestInventory X Y e Rp hR hRA hRB).below
    ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) → ExtOrd}
  (hctrl : ∀ b, Transform.IsOrderly
    (fun d : (requestInventory X Y e Rp hR hRA hRB).below
      ((requestInventory X Y e Rp hR hRA hRB).cell (outsideCell b)) =>
      (requestInventory X Y e Rp hR hRA hRB).grade d.1) (ctrl b))

/-- Request-face preservation on a cell equal to a fresh cell. -/
theorem prescribedRows_fresh_of_eq (c : FreshReq Y)
    {Sig : Cell (requestInventory X Y e Rp hR hRA hRB)} (hS : Sig = freshCell c)
    (d' : Y.below (Y.cell c.1)) (h) :
    (prescribedRows hvX hvY hroot rowsX rowsY ctrl hctrl).E Sig
        ⟨reqCell hvX hvY hroot d'.1, h⟩ = rowsY.E c.1 d' := by
  subst hS
  exact prescribedRows_fresh hvX hvY hroot rowsX rowsY hctrl c d' h

/-- **Uniform request-row preservation**: for every request cell, fresh or root, the prescribed
row of its identified cell, read at an identified request cell below it, is the request's row —
given the shared-root agreement of rows. -/
theorem prescribedRows_req (hrows : SharedRootRows hvX hvY hroot rowsX rowsY) (c : Cell Y)
    (d' : Y.below (Y.cell c)) (h) :
    (prescribedRows hvX hvY hroot rowsX rowsY ctrl hctrl).E (reqCell hvX hvY hroot c)
        ⟨reqCell hvX hvY hroot d'.1, h⟩ = rowsY.E c d' := by
  by_cases hc : Fin.last n ∈ Y.scope c
  · exact prescribedRows_fresh_of_eq hvX hvY hroot rowsX rowsY hctrl ⟨c, hc⟩
      (reqCell_of_last hvX hvY hroot hc) d' h
  · have hd : Fin.last n ∉ Y.scope d'.1 := not_last_of_gradedLe hc d'.2
    have h' : GradedLe (X.cell (rootOf hvX hvY hroot d'.1 hd))
        (X.cell (rootOf hvX hvY hroot c hc)) :=
      (gradedLe_rootOf_iff hvX hvY hroot hc hd).mpr d'.2
    rw [prescribedRows_root hvX hvY hroot rowsX rowsY hctrl c hc d' h h']
    -- the two chosen root cells
    set j := Classical.choose (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
      (scope_subset_castSucc_of_not_last hc)) with hjdef
    have hj : toCell Y Fin.castSuccEmb hvY j = c := Classical.choose_spec
      (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY (scope_subset_castSucc_of_not_last hc))
    set j₂ := Classical.choose (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY
      (scope_subset_castSucc_of_not_last hd)) with hj₂def
    have hj₂ : toCell Y Fin.castSuccEmb hvY j₂ = d'.1 := Classical.choose_spec
      (restrictFace.exists_toCell_eq Y Fin.castSuccEmb hvY (scope_subset_castSucc_of_not_last hd))
    have mem : GradedLe ((X.restrictFace e hvX).cell (castCellEq hroot.symm j₂))
        ((X.restrictFace e hvX).cell (castCellEq hroot.symm j)) := by
      rw [cell_castCellEq, cell_castCellEq]
      exact (restrictFace.gradedLe_restrictFace_iff Y Fin.castSuccEmb hvY).mpr
        (by rw [hj, hj₂]; exact d'.2)
    have key := hrows j ⟨castCellEq hroot.symm j₂, mem⟩
    refine key.trans ?_
    exact Semantics.E_congr rowsY hj (by
      change toCell Y Fin.castSuccEmb hvY (castCellEq hroot (castCellEq hroot.symm j₂)) = d'.1
      rw [castCellEq_castCellEq_symm, hj₂])

end Uniform

/-! ## Over the actual context -/

section Actual

open TypeTower StageType KnightRealization

universe w

variable {M : Type w} {α β : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} (C : ReferenceContext R t reqs) (hβ : β ≤ α)

/-- **Shared-root agreement of rows over the actual context**: from the two face equations of
`ReferenceContext.shared_root`, the context's rows and the request's rows agree on the shared
root — the hypothesis of the uniform request-row preservation. -/
theorem ReferenceContext.sharedRootRows (hM : R.IsModel) {p : S α.1 n} (hp : R.eval t = some p)
    {P : S β.1 (n + 1)} (hroot : typeMap Fin.castSuccEmb P = some (reduceType β.2 hβ p))
    (hvX : Finset.univ.image C.proj ∈ C.p₀.scheme.scheme.plan)
    (hvY : Finset.univ.image Fin.castSuccEmb ∈ P.scheme.scheme.plan)
    (hroot' : C.p₀.scheme.scheme.restrictFace C.proj hvX =
      P.scheme.scheme.restrictFace Fin.castSuccEmb hvY) :
    SharedRootRows hvX hvY hroot' C.p₀.scheme.rows P.scheme.rows := by
  obtain ⟨hv1, h1⟩ := face_of_typeMap_eq_some C.proj (C.typeMap_proj hM hp)
  obtain ⟨hv2, h2⟩ := face_of_typeMap_eq_some Fin.castSuccEmb hroot
  have hSR : C.p₀.scheme.restrictFace C.proj hvX = P.scheme.restrictFace Fin.castSuccEmb hvY :=
    h1.trans h2.symm
  exact sharedRootRows_of_eq hvX hvY hroot' _ _ rfl rfl hvX hvY hSR HEq.rfl HEq.rfl

end Actual

/-! ## The collision obstruction at a mixed index -/

section Collision

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- **Locality identifies what the row identifies**: under any respecting labelling, two lower
cells of the same grade at which the row of `Sig` reads the same value carry the same label
below the cap `r Sig`. -/
theorem RespectsSemanticsBelow.capped_eq_of_row_eq {sem : Semantics D} {BJ : Finset ι × ℕ}
    {r : D.below BJ → ExtOrd} (h : RespectsSemanticsBelow sem BJ r) (Sig : D.below BJ)
    (d₁ d₂ : D.below (D.cell Sig.1)) (hrow : sem.E Sig.1 d₁ = sem.E Sig.1 d₂)
    (hgr : D.grade d₁.1 = D.grade d₂.1) :
    min (r (CellScheme.below.incl Sig d₁)) (r Sig) =
      min (r (CellScheme.below.incl Sig d₂)) (r Sig) :=
  h.probe_eq_of_row_eq Sig d₁ d₂ hrow hgr

/-- **The diagonal candidate identifies equal diagonals**: with the diagonal row at `M`, every
respecting labelling of the lower set of `M` agrees below the cap `r M` at two lower cells of
the same grade whose diagonals coincide.  A prescribed pair of face labellings separating such
cells (up to the cap) has no respecting extension with that row at `M`. -/
theorem diagonal_row_identifies {sem : Semantics D} (M : Cell D)
    (hM : ∀ d : D.below (D.cell M), sem.E M d = sem.diagonal d.1)
    {r : D.below (D.cell M) → ExtOrd} (hr : RespectsSemanticsBelow sem (D.cell M) r)
    (d₁ d₂ : D.below (D.cell M)) (hdiag : sem.diagonal d₁.1 = sem.diagonal d₂.1)
    (hgr : D.grade d₁.1 = D.grade d₂.1) :
    min (r d₁) (r ⟨M, GradedLe.refl _⟩) = min (r d₂) (r ⟨M, GradedLe.refl _⟩) := by
  have := hr.capped_eq_of_row_eq ⟨M, GradedLe.refl _⟩ d₁ d₂ (by rw [hM, hM, hdiag]) hgr
  exact this

end Collision

/-! ## The instance on the coupled construction -/

section Instance

/-- The diagonals of `H₀old` and `H₀new` coincide in the repaired semantics: both cells retract
to the same cell of the three-cell family. -/
theorem diagonal_H₀old_eq_H₀new : rowsR.diagonal H₀old = rowsR.diagonal H₀new := by
  have hA : AFace H₀old := aFace_castAdd _
  have hB : BFace H₀new := copyB_mem _
  have h1 : rowsR.diagonal H₀old = family₂.rowX H₀X H₀X := by
    unfold Semantics.diagonal
    rw [rowsR_E_of_A hA ⟨H₀old, GradedLe.refl _⟩,
      rows₂_E_eq_pull not_mute_H₀old ⟨H₀old, GradedLe.refl _⟩,
      pull_of_not_mute _ not_mute_H₀old, ret₂_H₀old, Equiv.symm_apply_apply]
  have h2 : rowsR.diagonal H₀new = family₂.rowX H₀X H₀X := by
    unfold Semantics.diagonal
    rw [rowsR_E_of_B hB ⟨H₀new, GradedLe.refl _⟩,
      rows₂_E_eq_pull not_mute_H₀new ⟨H₀new, GradedLe.refl _⟩,
      pull_of_not_mute _ not_mute_H₀new, ret₂_H₀new, Equiv.symm_apply_apply]
  exact h1.trans h2.symm

/-- **No realization of the prescribed pair from equal `H₀` readings**: a semantics on the glued
scheme whose full-scope controllers read the same value at `H₀old` and at `H₀new` — the
diagonal candidate in particular — admits no respecting labelling of `(univ, 3)` realizing the
prescribed pair.  The collision at the smallest mixed index. -/
theorem no_realization_of_equal_H₀_rows (sem : Semantics D₂)
    (hrows : ∀ (U : Cell D₂) (hA : GradedLe (D₂.cell H₀old) (D₂.cell U))
      (hB : GradedLe (D₂.cell H₀new) (D₂.cell U)), sem.E U ⟨H₀old, hA⟩ = sem.E U ⟨H₀new, hB⟩)
    {q : D₂.below (Finset.univ, 3) → ExtOrd}
    (hq : RespectsSemanticsBelow sem (Finset.univ, 3) q) : ¬ RealizesPair q := by
  intro hpair
  obtain ⟨U, hA, hB, -, -, hlt⟩ := separating_controllers_of_realizes hq hpair 1 (by decide)
  exact absurd (hrows U.1 hA hB) (ne_of_lt hlt)

/-- The diagonal candidate on the glued scheme reads equal values at the two `H₀` cells. -/
theorem diagonal_candidate_equal_H₀ (sem : Semantics D₂)
    (hdiag : ∀ (U : Cell D₂) (d : D₂.below (D₂.cell U)), sem.E U d = rowsR.diagonal d.1)
    (U : Cell D₂) (hA : GradedLe (D₂.cell H₀old) (D₂.cell U))
    (hB : GradedLe (D₂.cell H₀new) (D₂.cell U)) :
    sem.E U ⟨H₀old, hA⟩ = sem.E U ⟨H₀new, hB⟩ := by
  rw [hdiag U ⟨H₀old, hA⟩, hdiag U ⟨H₀new, hB⟩]
  exact diagonal_H₀old_eq_H₀new

end Instance

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.MixedIndexConstraints
section _Consolidated_008

/-! # Necessary source constraints at a mixed index, and the joint controller-family test

A candidate controller family at the first mixed index is fixed from the context and request
data **before** the universally quantified labelling.  This module extracts what every
respecting labelling then forces, in two layers.

**At one cell** (`capped_le_of_row_le`, `capped_eq_of_row_eq'`, `capped_bot_of_row_bot`,
`capped_orbit`, `capped_bottom_orbit`; from the locality witness alone): the capped labels
below a cell are read through one monotone shifter of the row's sources and an antitone grade
suppressor, so **source order forces capped order** when the grades are compatible, **equal
sources force equal capped labels** at equal grades, **bottom sources force bottom capped
labels**, and **a source orbit within an `ω`-block is exact** on the capped labels up to the
cell's grade (the capped-probe laws of `CoupledRepairSufficiency`, instantiated at an arbitrary
cell with its own label as the cap).  These are the necessary constraints: equal-source
collisions, order conflicts between required capped targets, and bottom/nonbottom distinctions
within a block.

**For a family** (`le_of_family_row_le`, `eq_of_family_row_eq`, `bot_of_family_row_bot`): at a
graded index reached by availability from a lower cell of the same grade, **every** controller
at that index reads the lower cells; a source order shared by the whole family forces the same
order on the labels themselves (not merely below a cap), a shared equal-source collision forces
equal labels, and a shared bottom source forces a bottom label.  Hence
`no_extension_of_family_order_conflict` / `no_extension_of_family_collision`: a prescribed face
labelling that orders two same-grade cells against the family's shared source order, or
separates two cells the family fails to separate, has **no** respecting extension through any
index the family fills — additional controllers are alternatives for availability, not for
locality, and the family is judged jointly.

**The coupled instance** (`no_realization_of_diagonal_family`): the diagonal family at the
grade-one full index reads `H₀old` and `H₀new` equally (`diagonal_H₀old_eq_H₀new`), the
prescribed pair separates them, so the family admits no respecting labelling realizing the pair
— by the family collision theorem, a second route to `no_realization_of_equal_H₀_rows`.  The
separating family of the repaired semantics passes the order test (`ω·2+3 < ω·2+4` at the two
cells, and `x₀ ≤ x₁` in every admissible labelling), and its sections over the protected faces
are the compiled `faceA_extendsR` and `faceB_extendsR`.

**Sections over the protected faces, attempted.**  A section of the old face through a fixed
family exists only if the family's source order, collisions and bottom pattern are compatible
with every permitted face labelling in the sense above; the theorems here are that test.  They
do not construct a family for the model-produced context: choosing sources so that each
controller separates what its own capped targets separate, and orders them as its own capped
targets order them, is the semantic construction that remains — the joint controller-family
search (fixed rows, actual permitted face inputs, all locality constraints simultaneously, a
dominating controller for availability).  No single source order compatible with every uncapped
labelling is asked for: different controllers may expose different orders, a controller with a
lower cap hiding a distinction another controller exposes (#351), and each must respect its own
capped targets.
Realization of the prescribed pair is kept as a separate acceptance test; no relative lift and
no reduced-projection theorem is attempted here.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value

/-! ## Necessary constraints at one cell -/

section OneCell

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}
  {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd} (h : RespectsSemanticsBelow sem BJ r)
  (Sig : D.below BJ)

include h

/-- **Source order forces capped order** when the second cell's grade is at most the first's. -/
theorem RespectsSemanticsBelow.capped_le_of_row_le (d₁ d₂ : D.below (D.cell Sig.1))
    (hrow : sem.E Sig.1 d₁ ≤ sem.E Sig.1 d₂) (hgr : D.grade d₂.1 ≤ D.grade d₁.1) :
    min (r (CellScheme.below.incl Sig d₁)) (r Sig) ≤
      min (r (CellScheme.below.incl Sig d₂)) (r Sig) := by
  obtain ⟨g, σ, hanti, -, -, hmono, -, heq⟩ := h.locality Sig
  have h1 := heq d₁
  have h2 := heq d₂
  dsimp only at h1 h2
  rw [h1, h2]
  refine min_le_min (hmono hrow) ?_
  rcases lt_or_eq_of_le hgr with hlt | heq'
  · exact hanti _ _ hlt
  · rw [heq']

/-- **Equal sources force equal capped labels** at equal grades. -/
theorem RespectsSemanticsBelow.capped_eq_of_row_eq' (d₁ d₂ : D.below (D.cell Sig.1))
    (hrow : sem.E Sig.1 d₁ = sem.E Sig.1 d₂) (hgr : D.grade d₁.1 = D.grade d₂.1) :
    min (r (CellScheme.below.incl Sig d₁)) (r Sig) =
      min (r (CellScheme.below.incl Sig d₂)) (r Sig) :=
  le_antisymm (h.capped_le_of_row_le Sig d₁ d₂ hrow.le hgr.ge)
    (h.capped_le_of_row_le Sig d₂ d₁ hrow.ge hgr.le)

/-- **A bottom source forces a bottom capped label.** -/
theorem RespectsSemanticsBelow.capped_bot_of_row_bot (d : D.below (D.cell Sig.1))
    (hrow : sem.E Sig.1 d = ⊥) : min (r (CellScheme.below.incl Sig d)) (r Sig) = ⊥ := by
  obtain ⟨g, σ, -, -, hσ, -, -, heq⟩ := h.locality Sig
  have h1 := heq d
  dsimp only at h1
  rw [h1, hrow, hσ]
  exact min_eq_left bot_le

/-- The locality witness at `Sig`, in the form of the capped-probe laws: the cap is the cell's
own label. -/
theorem RespectsSemanticsBelow.locality_self :
    TransformsTo (fun d : D.below (D.cell Sig.1) => D.grade d.1) (sem.E Sig.1)
      (fun d => min (r (CellScheme.below.incl Sig d))
        (r (CellScheme.below.incl Sig ⟨Sig.1, GradedLe.refl _⟩))) := by
  have hincl : CellScheme.below.incl Sig ⟨Sig.1, GradedLe.refl _⟩ = Sig := Subtype.ext rfl
  rw [hincl]
  exact h.locality Sig

/-- **A source orbit within an `ω`-block is exact on the capped labels**, up to the cell's
grade. -/
theorem RespectsSemanticsBelow.capped_orbit {d e : D.below (D.cell Sig.1)} {k i : ℕ}
    (hk : k ≤ D.grade Sig.1) (hi : i ≤ k)
    (he : sem.E Sig.1 e = extVisibilityReplace (sem.E Sig.1 d) k i) :
    min (r (CellScheme.below.incl Sig e)) (r Sig) =
      extVisibilityReplace (min (r (CellScheme.below.incl Sig d)) (r Sig)) k i := by
  have hincl : CellScheme.below.incl Sig ⟨Sig.1, GradedLe.refl _⟩ = Sig := Subtype.ext rfl
  have key := probe_orbit (grade := fun d : D.below (D.cell Sig.1) => D.grade d.1)
    (E := sem.E Sig.1) (p := fun d => r (CellScheme.below.incl Sig d))
    (c := ⟨Sig.1, GradedLe.refl _⟩) (fun d => d.2.2)
    (by rw [hincl]; exact (h.orderly Sig).symm) (h.locality_self Sig) hk hi he
  rwa [hincl] at key

/-- **Bottom propagates along a source orbit** at every threshold. -/
theorem RespectsSemanticsBelow.capped_bottom_orbit {d e : D.below (D.cell Sig.1)} {k i : ℕ}
    (hi : i ≤ k) (he : sem.E Sig.1 e = extVisibilityReplace (sem.E Sig.1 d) k i)
    (hd : min (r (CellScheme.below.incl Sig d)) (r Sig) = ⊥) :
    min (r (CellScheme.below.incl Sig e)) (r Sig) = ⊥ := by
  have hincl : CellScheme.below.incl Sig ⟨Sig.1, GradedLe.refl _⟩ = Sig := Subtype.ext rfl
  have key := probe_bottom_orbit (grade := fun d : D.below (D.cell Sig.1) => D.grade d.1)
    (E := sem.E Sig.1) (p := fun d => r (CellScheme.below.incl Sig d))
    (c := ⟨Sig.1, GradedLe.refl _⟩) (fun d => d.2.2)
    (by rw [hincl]; exact (h.orderly Sig).symm) (h.locality_self Sig) hi he
    (by rw [hincl]; exact hd)
  rwa [hincl] at key

end OneCell

/-! ## The joint controller-family test -/

section Family

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}
  {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd} (h : RespectsSemanticsBelow sem BJ r)
  (d₁ d₂ Xi₀ : D.below BJ) (hs₁ : D.scope d₁.1 ⊆ D.scope Xi₀.1)
  (hs₂ : D.scope d₂.1 ⊆ D.scope Xi₀.1) (hg₁ : D.grade d₁.1 = D.grade Xi₀.1)

include h hs₁ hs₂ hg₁

/-- **A shared source order forces the label order**: if every controller at the index of
`Xi₀` reads `d₁` at most `d₂`, and `d₁` reaches that index by availability, then
`r d₁ ≤ r d₂`. -/
theorem RespectsSemanticsBelow.le_of_family_row_le (hg₂ : D.grade d₂.1 ≤ D.grade d₁.1)
    (hfam : ∀ (Xi : D.below BJ), D.cell Xi.1 = D.cell Xi₀.1 →
      ∀ (h₁ : GradedLe (D.cell d₁.1) (D.cell Xi.1)) (h₂ : GradedLe (D.cell d₂.1) (D.cell Xi.1)),
        sem.E Xi.1 ⟨d₁.1, h₁⟩ ≤ sem.E Xi.1 ⟨d₂.1, h₂⟩) :
    r d₁ ≤ r d₂ := by
  obtain ⟨Xi, hXi, hle⟩ := h.availability d₁ Xi₀ hs₁ hg₁
  have h₁ : GradedLe (D.cell d₁.1) (D.cell Xi.1) := by
    rw [hXi]; exact ⟨hs₁, hg₁.le⟩
  have h₂ : GradedLe (D.cell d₂.1) (D.cell Xi.1) := by
    rw [hXi]; exact ⟨hs₂, hg₂.trans hg₁.le⟩
  have key := h.capped_le_of_row_le Xi ⟨d₁.1, h₁⟩ ⟨d₂.1, h₂⟩ (hfam Xi hXi h₁ h₂) hg₂
  have e₁ : CellScheme.below.incl Xi ⟨d₁.1, h₁⟩ = d₁ := Subtype.ext rfl
  have e₂ : CellScheme.below.incl Xi ⟨d₂.1, h₂⟩ = d₂ := Subtype.ext rfl
  rw [e₁, e₂, min_eq_left hle] at key
  exact key.trans (min_le_left _ _)

/-- **A shared equal-source collision forces equal labels.** -/
theorem RespectsSemanticsBelow.eq_of_family_row_eq (hg₂ : D.grade d₂.1 = D.grade Xi₀.1)
    (hfam : ∀ (Xi : D.below BJ), D.cell Xi.1 = D.cell Xi₀.1 →
      ∀ (h₁ : GradedLe (D.cell d₁.1) (D.cell Xi.1)) (h₂ : GradedLe (D.cell d₂.1) (D.cell Xi.1)),
        sem.E Xi.1 ⟨d₁.1, h₁⟩ = sem.E Xi.1 ⟨d₂.1, h₂⟩) :
    r d₁ = r d₂ :=
  le_antisymm
    (h.le_of_family_row_le d₁ d₂ Xi₀ hs₁ hs₂ hg₁ (hg₂.trans hg₁.symm).le
      fun Xi hXi h₁ h₂ => (hfam Xi hXi h₁ h₂).le)
    (h.le_of_family_row_le d₂ d₁ Xi₀ hs₂ hs₁ hg₂ (hg₁.trans hg₂.symm).le
      fun Xi hXi h₂ h₁ => (hfam Xi hXi h₁ h₂).ge)

end Family

section FamilyBot

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}
  {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd} (h : RespectsSemanticsBelow sem BJ r)

include h

/-- **A shared bottom source forces a bottom label.** -/
theorem RespectsSemanticsBelow.bot_of_family_row_bot (d₁ Xi₀ : D.below BJ)
    (hs₁ : D.scope d₁.1 ⊆ D.scope Xi₀.1) (hg₁ : D.grade d₁.1 = D.grade Xi₀.1)
    (hfam : ∀ (Xi : D.below BJ), D.cell Xi.1 = D.cell Xi₀.1 →
      ∀ (h₁ : GradedLe (D.cell d₁.1) (D.cell Xi.1)), sem.E Xi.1 ⟨d₁.1, h₁⟩ = ⊥) :
    r d₁ = ⊥ := by
  obtain ⟨Xi, hXi, hle⟩ := h.availability d₁ Xi₀ hs₁ hg₁
  have h₁ : GradedLe (D.cell d₁.1) (D.cell Xi.1) := by
    rw [hXi]; exact ⟨hs₁, hg₁.le⟩
  have key := h.capped_bot_of_row_bot Xi ⟨d₁.1, h₁⟩ (hfam Xi hXi h₁)
  have e₁ : CellScheme.below.incl Xi ⟨d₁.1, h₁⟩ = d₁ := Subtype.ext rfl
  rwa [e₁, min_eq_left hle] at key

/-- **No extension across a family order conflict**: a labelling `p` of a lower index ordering
two same-grade cells against the family's shared source order has no respecting extension. -/
theorem RespectsSemanticsBelow.no_extension_of_family_order_conflict {CI : Finset ι × ℕ}
    (hCI : GradedLe CI BJ) (p : D.below CI → ExtOrd)
    (hext : ∀ d, r (CellScheme.below.mono hCI d) = p d)
    (c₁ c₂ : D.below CI) (Xi₀ : D.below BJ)
    (hs₁ : D.scope c₁.1 ⊆ D.scope Xi₀.1) (hs₂ : D.scope c₂.1 ⊆ D.scope Xi₀.1)
    (hg₁ : D.grade c₁.1 = D.grade Xi₀.1) (hg₂ : D.grade c₂.1 ≤ D.grade c₁.1)
    (hfam : ∀ (Xi : D.below BJ), D.cell Xi.1 = D.cell Xi₀.1 →
      ∀ (h₁ : GradedLe (D.cell c₁.1) (D.cell Xi.1)) (h₂ : GradedLe (D.cell c₂.1) (D.cell Xi.1)),
        sem.E Xi.1 ⟨c₁.1, h₁⟩ ≤ sem.E Xi.1 ⟨c₂.1, h₂⟩)
    (hp : p c₂ < p c₁) : False := by
  have := h.le_of_family_row_le (CellScheme.below.mono hCI c₁) (CellScheme.below.mono hCI c₂) Xi₀
    hs₁ hs₂ hg₁ hg₂ hfam
  rw [hext, hext] at this
  exact absurd this (not_le.mpr hp)

/-- **No extension across a family collision**: a labelling separating two same-grade cells the
family fails to separate has no respecting extension. -/
theorem RespectsSemanticsBelow.no_extension_of_family_collision {CI : Finset ι × ℕ}
    (hCI : GradedLe CI BJ) (p : D.below CI → ExtOrd)
    (hext : ∀ d, r (CellScheme.below.mono hCI d) = p d)
    (c₁ c₂ : D.below CI) (Xi₀ : D.below BJ)
    (hs₁ : D.scope c₁.1 ⊆ D.scope Xi₀.1) (hs₂ : D.scope c₂.1 ⊆ D.scope Xi₀.1)
    (hg₁ : D.grade c₁.1 = D.grade Xi₀.1) (hg₂ : D.grade c₂.1 = D.grade Xi₀.1)
    (hfam : ∀ (Xi : D.below BJ), D.cell Xi.1 = D.cell Xi₀.1 →
      ∀ (h₁ : GradedLe (D.cell c₁.1) (D.cell Xi.1)) (h₂ : GradedLe (D.cell c₂.1) (D.cell Xi.1)),
        sem.E Xi.1 ⟨c₁.1, h₁⟩ = sem.E Xi.1 ⟨c₂.1, h₂⟩)
    (hp : p c₁ ≠ p c₂) : False := by
  have := h.eq_of_family_row_eq (CellScheme.below.mono hCI c₁) (CellScheme.below.mono hCI c₂) Xi₀
    hs₁ hs₂ hg₁ hg₂ hfam
  rw [hext, hext] at this
  exact hp this

end FamilyBot

/-! ## The coupled instance: the diagonal family fails the joint test -/

section Instance

/-- **The diagonal family cannot realize the prescribed pair**, by the family collision test:
its controllers at the grade-one full index read `H₀old` and `H₀new` equally, and the pair
separates them. -/
theorem no_realization_of_diagonal_family (sem : Semantics D₂)
    (hdiag : ∀ (U : Cell D₂) (d : D₂.below (D₂.cell U)), sem.E U d = rowsR.diagonal d.1)
    {q : D₂.below (Finset.univ, 3) → ExtOrd}
    (hq : RespectsSemanticsBelow sem (Finset.univ, 3) q) : ¬ RealizesPair q := by
  intro hpair
  obtain ⟨c, hc⟩ := D₂_complete (Finset.univ, 1) (Plan.mem_gradedPlan.mpr
    ⟨D₂.isPlan.domain_mem, by decide, by rw [Finset.card_univ, Fintype.card_fin]; decide⟩)
  have hcU : GradedLe (D₂.cell c) (Finset.univ, 3) := by
    rw [hc]; exact ⟨Finset.Subset.refl _, by decide⟩
  have hgc : D₂.grade c = 1 := by change (D₂.cell c).2 = 1; rw [hc]
  have key := hq.eq_of_family_row_eq ⟨H₀old, memH₀old₃⟩ ⟨H₀new, memH₀new₃⟩ ⟨c, hcU⟩
    (by change D₂.scope H₀old ⊆ (D₂.cell c).1; rw [hc]; exact Finset.subset_univ _)
    (by change D₂.scope H₀new ⊆ (D₂.cell c).1; rw [hc]; exact Finset.subset_univ _)
    (by rw [hgc, grade_H₀old]) (by rw [hgc, grade_H₀new])
    (fun Xi _ h₁ h₂ => diagonal_candidate_equal_H₀ sem hdiag Xi.1 h₁ h₂)
  rw [hpair.at_H₀old, hpair.at_H₀new] at key
  exact absurd key (ne_of_lt γ₀_lt_γ₁)

end Instance

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.MixedReferenceEntailment
section _Consolidated_009

/-!
# Mixed low values and a protected high reference

On the unchanged repaired domain, retain the proper values and the old lowest cap literally,
while allowing the protected high reference and the fresh high value to vary. The parameters
are `(v₀, κ, κ', κ', η₁, κ, κ')`, where `γ₀ ≤ κ ≤ κ'` and both highs are self-visible at
grade three. The existing sufficiency theorem supplies all transformation witnesses.

The A face is independent of `κ'`. Thus a single mixed context has universal fresh top
readback at any cut below `κ`, but admits different fresh labels. This is a fixed-geometry
theorem about raw respecting labellings, not arbitrary finite-pattern transfer or realization
inside a fixed model. Universal entailment protects the high reference; it is not a consequence
of fixing the low root alone.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.MixedReferenceEntailment

open Transform Value ExtOrd FiniteCutEntailment

private theorem proper_lt_cap : v₀ < γ₀ := by
  unfold v₀ γ₀
  rw [ofOrd_lt_ofOrd]
  exact add_lt_add_right (Nat.cast_lt.mpr (by decide : 1 < 4)) _

private theorem lowCap_lt_cap : η₁ < γ₀ := lt_of_le_of_ne η₁_le_γ₀ η₁_ne_γ₀

/-- Keep the low part of the original display, replacing its two high values separately. -/
noncomputable def retarget (κ κ' a : ExtOrd) : ExtOrd :=
  if a < γ₀ then a else if a = γ₀ then κ else κ'

theorem retarget_low (κ κ' : ExtOrd) {a : ExtOrd} (ha : a < γ₀) :
    retarget κ κ' a = a := by simp only [retarget, ite_eq_left ha]

theorem retarget_cap (κ κ' : ExtOrd) : retarget κ κ' γ₀ = κ := by
  simp [retarget]

theorem retarget_high (κ κ' : ExtOrd) : retarget κ κ' γ₁ = κ' := by
  simp [retarget, not_lt_of_ge γ₀_le_γ₁, ne_of_gt γ₀_lt_γ₁]

/-- Below the old cap the choice of fresh high value has no effect. -/
theorem retarget_independent (κ κ' κ'' : ExtOrd) {a : ExtOrd} (ha : a ≤ γ₀) :
    retarget κ κ' a = retarget κ κ'' a := by
  rcases lt_or_eq_of_le ha with h | rfl
  · rw [retarget_low _ _ h, retarget_low _ _ h]
  · rw [retarget_cap, retarget_cap]

/-- The fixed source table is unchanged: only the respecting display is relabelled. -/
noncomputable def display (κ κ' : ExtOrd) (d : Lower) : ExtOrd :=
  retarget κ κ' (qL d.1)

/-- The family meets the exact seven-parameter legality conditions. -/
theorem legal {κ κ' : ExtOrd} (hκ : γ₀ ≤ κ) (hle : κ ≤ κ')
    (hvκ : SelfVis 3 κ) (hvκ' : SelfVis 3 κ') : Legal₃ v₀ κ κ' κ' η₁ κ κ' := by
  have hnκ : κ ≠ ⊥ := ne_bot_of_gt ((bot_lt_ofOrd _).trans_le hκ)
  refine ⟨?_, η₁_le_γ₀.trans hκ, le_rfl, hle, le_rfl, η₁_vis, hvκ, hvκ',
    ?_, ?_, ?_, ?_, ?_⟩
  · exact ⟨v₀_vis, v₀_le_γ₀.trans hκ, hle, fun h => (hnκ h).elim,
      hvκ.mono (by decide), hvκ'.mono (by decide), hvκ'.mono (by decide), le_rfl,
      by rw [min_eq_left hle]; exact hvκ.mono (by decide)⟩
  · rwa [min_eq_left hle]
  · rw [min_eq_left (v₀_le_γ₀.trans (hκ.trans hle))]
    exact v₀_orbit_three.symm
  · rw [min_eq_left (v₀_le_γ₀.trans (hκ.trans hle))]
    exact v₀_orbit_three_one
  · exact fun h => (ofOrd_ne_bot _ h).elim
  · rw [min_eq_left hle]
    exact fun h => (hnκ h).elim

private theorem original_shape : Shape₃ (fun d : Lower => qL d.1)
    v₀ γ₀ γ₁ γ₁ η₁ γ₀ γ₁ := by
  have hnew := H₀new_eq_U_H_of_respects ((hq₂_of qL_respectsR).mono h₁₂)
  have hsnew := s₀new_eq_U_S_of_respects (hq₂_of qL_respectsR)
  change qL H₀new = qL U_H at hnew
  change qL s₀new = qL U_S at hsnew
  refine ⟨qL_H₀old, hnew.trans qL_U_H, qL_U_H, ?_, hsnew.trans qL_U_S,
    qL_U_S, (a₁old_eq_A₁c_of_respectsR qL_respectsR).trans qL_A₁c, qL_A₁c,
    qL_a₂old, qL_A₂c, qL_b₁new, qL_ub₁, ?_⟩
  · rw [qL_s₀old, min_eq_left γ₀_le_γ₁]
  · intro d hd
    obtain ⟨c, hc⟩ := hd
    have hnd := not_mute₂_of_low le_rfl d
    rw [qL_of_proper hnd hc]
    by_cases hg : D₂.grade d.1 = 2
    · rw [ite_eq_left hg, t₀_F_bot (by rwa [gradeP_le_of_proper hnd hc])]
    · rw [ite_eq_right hg, t₀_F_v₀ (by
        have := c.gradeP_le_two
        rw [gradeP_le_of_proper hnd hc] at this ⊢
        omega)]

/-- Every named and dependent cell has the intended value. -/
theorem shape (κ κ' : ExtOrd) (hle : κ ≤ κ') :
    Shape₃ (display κ κ') v₀ κ κ' κ' η₁ κ κ' := by
  have S := original_shape
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · change retarget κ κ' (qL H₀old) = κ
    rw [S.at_H₀old, retarget_cap]
  · change retarget κ κ' (qL H₀new) = κ'
    rw [S.at_H₀new, retarget_high]
  · change retarget κ κ' (qL U_H) = κ'
    rw [S.at_U_H, retarget_high]
  · change retarget κ κ' (qL s₀old) = min κ κ'
    rw [S.at_s₀old, min_eq_left γ₀_le_γ₁, retarget_cap, min_eq_left hle]
  · change retarget κ κ' (qL s₀new) = κ'
    rw [S.at_s₀new, retarget_high]
  · change retarget κ κ' (qL U_S) = κ'
    rw [S.at_U_S, retarget_high]
  · change retarget κ κ' (qL a₁old) = η₁
    rw [S.at_a₁old, retarget_low _ _ lowCap_lt_cap]
  · change retarget κ κ' (qL A₁c) = η₁
    rw [S.at_A₁c, retarget_low _ _ lowCap_lt_cap]
  · change retarget κ κ' (qL a₂old) = κ
    rw [S.at_a₂old, retarget_cap]
  · change retarget κ κ' (qL A₂c) = κ
    rw [S.at_A₂c, retarget_cap]
  · change retarget κ κ' (qL b₁new) = κ'
    rw [S.at_b₁new, retarget_high]
  · change retarget κ κ' (qL ub₁) = κ'
    rw [S.at_ub₁, retarget_high]
  · intro d hd
    change retarget κ κ' (qL d.1) = _
    rw [S.at_proper d hd]
    split
    · exact retarget_low _ _ (bot_lt_ofOrd _)
    · exact retarget_low _ _ proper_lt_cap

/-- All semantic laws for the display follow from the existing sufficiency theorem. -/
theorem display_respects {κ κ' : ExtOrd} (hκ : γ₀ ≤ κ) (hle : κ ≤ κ')
    (hvκ : SelfVis 3 κ) (hvκ' : SelfVis 3 κ') :
    RespectsSemanticsBelow rowsR (Finset.univ, 3) (display κ κ') :=
  respects_of_shape₃ (legal hκ hle hvκ hvκ') (shape κ κ' hle)

/-- The protected context is the whole A face, including both exact low values and a high cap. -/
noncomputable def context (κ : ExtOrd) (d : D₂.below faceA) : ExtOrd :=
  display κ κ (CellScheme.below.mono faceA_le d)

/-- Raising the fresh high value leaves the entire protected context literally unchanged. -/
theorem display_extends (κ κ' : ExtOrd) (d : D₂.below faceA) :
    display κ κ' (CellScheme.below.mono faceA_le d) = context κ d := by
  apply retarget_independent
  have h := (min_qL_γ₀ (not_mute₂_of_low le_rfl (CellScheme.below.mono faceA_le d))).trans
    (qL_of_A d.2).symm
  exact min_eq_left_iff.mp h

theorem context_respects {κ : ExtOrd} (hκ : γ₀ ≤ κ) (hvκ : SelfVis 3 κ) :
    RespectsSemanticsBelow rowsR faceA (context κ) :=
  (display_respects hκ le_rfl hvκ hvκ).mono faceA_le

theorem context_high (κ : ExtOrd) : context κ ⟨a₂old, a₂old_memA⟩ = κ :=
  (shape κ κ le_rfl).at_a₂old

theorem context_low (κ : ExtOrd) : context κ ⟨a₁old, a₁old_memA⟩ = η₁ :=
  (shape κ κ le_rfl).at_a₁old

/-- Exact low proper values are independent of both high parameters. -/
theorem display_proper (κ κ' : ExtOrd) (hle : κ ≤ κ') (d : Lower) (hd : IsProper d.1) :
    display κ κ' d = if D₂.grade d.1 = 2 then ⊥ else v₀ :=
  (shape κ κ' hle).at_proper d hd

/-- The mixed context is inhabited, and all its respecting extensions have fresh top readback. -/
theorem universal_readback (β : Ordinal.{0}) {κ : ExtOrd} (hκ : γ₀ ≤ κ)
    (hvκ : SelfVis 3 κ) (hβ : ofOrd β ≤ κ) :
    (∃ q : Lower → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, 3) q ∧
      ∀ d, q (CellScheme.below.mono faceA_le d) = context κ d) ∧
    (∀ q : Lower → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, 3) q →
      (∀ d, q (CellScheme.below.mono faceA_le d) = context κ d) →
      truncExt β (q fresh) = ⊤) :=
  faceA_universal_readback β (context κ) (context_respects hκ hvκ)
    (by rwa [context_high])

/-- Over the same mixed context one can prescribe any larger grade-three self-visible high. -/
theorem prescribed_fresh {κ κ' : ExtOrd} (hκ : γ₀ ≤ κ) (hle : κ ≤ κ')
    (hvκ : SelfVis 3 κ) (hvκ' : SelfVis 3 κ') :
    RespectsSemanticsBelow rowsR (Finset.univ, 3) (display κ κ') ∧
      (∀ d, display κ κ' (CellScheme.below.mono faceA_le d) = context κ d) ∧
      display κ κ' fresh = κ' :=
  ⟨display_respects hκ hle hvκ hvκ', display_extends κ κ', (shape κ κ' hle).at_b₁new⟩

/-- The protected shared pair, before either three-point face is added. -/
abbrev root : Finset (Fin 4) × ℕ := ({1, 2}, 2)

theorem root_le_faceA : GradedLe root faceA := ⟨by decide, by decide⟩

theorem root_isProper (d : D₂.below root) : IsProper d.1 := by
  have hA := d.2.trans root_le_faceA
  have hn := not_mute₂_of_low le_rfl (CellScheme.below.mono faceA_le ⟨d.1, hA⟩)
  have hz : (0 : Fin 4) ∉ D₂.scope d.1 := fun h => by
    have := d.2.1 h
    revert this
    decide
  rcases below_Aold_cases hn hA with h | h | h | h | h
  · exact False.elim (hz (h ▸ zero_mem_scope_H₀old))
  · exact False.elim (hz (h ▸ zero_mem_scope_s₀old))
  · exact False.elim (hz (h ▸ zero_mem_scope_a₁old))
  · exact False.elim (hz (h ▸ zero_mem_scope_a₂old))
  · exact h

/-- The whole shared root is retained literally, independently of the high reference. -/
theorem context_root (κ : ExtOrd) (d : D₂.below root) :
    context κ (CellScheme.below.mono root_le_faceA d) =
      if D₂.grade d.1 = 2 then ⊥ else v₀ :=
  display_proper κ κ le_rfl _ (root_isProper d)

/-- Different fresh labels really occur over one and the same protected mixed context. -/
theorem fresh_varies_over_context {κ κ' : ExtOrd} (hκ : γ₀ ≤ κ) (hlt : κ < κ')
    (hvκ : SelfVis 3 κ) (hvκ' : SelfVis 3 κ') :
    ∃ q r : Lower → ExtOrd,
      RespectsSemanticsBelow rowsR (Finset.univ, 3) q ∧
      RespectsSemanticsBelow rowsR (Finset.univ, 3) r ∧
      (∀ d, q (CellScheme.below.mono faceA_le d) = context κ d) ∧
      (∀ d, r (CellScheme.below.mono faceA_le d) = context κ d) ∧ q fresh < r fresh := by
  refine ⟨display κ κ, display κ κ', display_respects hκ le_rfl hvκ hvκ,
    display_respects hκ hlt.le hvκ hvκ', display_extends κ κ,
    display_extends κ κ', ?_⟩
  change display κ κ ⟨b₁new, memb₁new₃⟩ < display κ κ' ⟨b₁new, memb₁new₃⟩
  rw [(shape κ κ le_rfl).at_b₁new, (shape κ κ' hlt.le).at_b₁new]
  exact hlt

/-! ## A concrete mixed cut, not an all-high display -/

/-- At cut `ω·2`, the root values and the old lowest cap stay strictly below the cut. -/
theorem mixed_low_values :
    (∀ d : D₂.below root,
      context γ₁ (CellScheme.below.mono root_le_faceA d) < ofOrd (ω2 0)) ∧
    context γ₁ ⟨a₁old, a₁old_memA⟩ = η₁ ∧ η₁ < ofOrd (ω2 0) := by
  refine ⟨?_, context_low _, η₁_lt_ω2 0⟩
  intro d
  rw [context_root]
  split
  · exact bot_lt_ofOrd _
  · exact v₀_lt_ω2 0

/-- An inhabited mixed context forces top fresh readback in every respecting extension. -/
theorem mixed_cut_readback :
    (∃ q : Lower → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, 3) q ∧
      ∀ d, q (CellScheme.below.mono faceA_le d) = context γ₁ d) ∧
    (∀ q : Lower → ExtOrd, RespectsSemanticsBelow rowsR (Finset.univ, 3) q →
      (∀ d, q (CellScheme.below.mono faceA_le d) = context γ₁ d) →
      truncExt (ω2 0) (q fresh) = ⊤) :=
  universal_readback (ω2 0) γ₀_le_γ₁ (selfVis_ω2 3 3 le_rfl)
    (ofOrd_le_ofOrd.mpr (ω2_lt_ω2 (by decide : 0 < 3)).le)

/-- The same concrete context admits fresh values `ω·2+3` and `ω·2+4`. -/
theorem mixed_fresh_not_determined :
    ∃ q r : Lower → ExtOrd,
      RespectsSemanticsBelow rowsR (Finset.univ, 3) q ∧
      RespectsSemanticsBelow rowsR (Finset.univ, 3) r ∧
      (∀ d, q (CellScheme.below.mono faceA_le d) = context γ₁ d) ∧
      (∀ d, r (CellScheme.below.mono faceA_le d) = context γ₁ d) ∧ q fresh < r fresh :=
  fresh_varies_over_context γ₀_le_γ₁ ω2_three_lt_four
    (selfVis_ω2 3 3 le_rfl) (selfVis_ω2 3 4 (by decide))

end VaughtConjecture.Knight.MixedReferenceEntailment

end

end _Consolidated_009
