/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part08
public import VaughtConjecture.Knight.Part12

/-!
# `VaughtConjecture.Knight.Part13`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.TwoContextCoupled
section _Consolidated_001

/-! # The coupled construction: separating mixed rows at grades one to three, jointly with a
respecting labelling realizing the original prescribed pair

**The milestone**: one attachment of the two contexts realizing the prescribed data — the
specified labellings `p₀` (input A, the row of its cap `ω+4`) and `p₁` (input B, the row of its
cap `ω·2+3`) — with both input faces (cells, rows, labels) untouched (`coupled_realization`).
Legality is established except bountifulness: the modified semantics `rows₃` is **coded**
(`rows₃_coded`) and **consistent** (`rows₃_consistent`), agrees with the fixed glue `rows₂` on
both faces (`rows₃_faceA`, `rows₃_faceB`), and the labelling `qL` **respects** it on the full
grade-three lower set (`qL_respects`) and **realizes the pair** (`qL_realizes`).

**The rows.** Exactly three rows change, at the three fresh full-scope controllers that the
labels force to separate (`separating_controllers_of_realizes`):
* grade one (`U_H`, the full copy of the level-one witness): the tested row — the pulled-back
  row with the separating value `ω·2+2` at the copy `H₀new` and at the diagonal (`vU`);
* grade two (`U_S`, the full copy of the level-two witness): the pulled-back row with `ω·2+3` at
  the copies of `H₀` and `s₀`, at `U_H` and at the diagonal (`vS`) — the raised grade-one value
  propagates through the grade-two row's value at `U_H` (`locality_U_S_U_H`: a double
  `Witness.raise`), not by raising the diagonal alone;
* grade three (`ub₁`, the full copy of input B's cap): the row *is* the labelling.
The other two level-three copies (`A₁c`, `A₂c`) and the mute cell keep their pulled-back rows.

**The labelling** `qL` is input B's row pulled back (`labelQ`), lowered to `ω+4` at input A's
two witnesses `H₀old`, `s₀old`.  On the A face it is the row of input A's cap `a₂`
(`qL_castAdd`), on the B face input B's row (`qL_of_B`).

**The witnesses.** The labelling's locality at `U_H` and `U_S` is a **clamp** witness
(`Witness.clamp`, new here: `min a c` below a cutoff of finite part `> K`, the constant `c'`
from the cutoff on): the grade-one decoder must send the cap codes `ω·2+1`, `ω·2+2` *down* to
`ω+4` and the separating values *up* to `ω·2+3`, which neither `Witness.raise` nor
`Witness.lower` alone can do.  Consistency at the higher controllers uses the two generic
modifications `transformsTo_of_raise` (raised sources under a cap) and `transformsTo_of_between`
(a source replaced by the source of a cell with equal target, between the two), and the explicit
raises `witness_raise2`, `witness_raise_H`, `witness_raise_s`.  The numeric code values are
computed (`H₀c.δ = ω·2+1`, `s₀c.γ = ω·2+2`, `v₀` the only proper value).

**Not claimed**: bountifulness of `rows₃` (Def. 2.5.14; `rows₂`'s was proved from the two face
obligations, stated against the glue's rows), the `SemScheme` packaging, any logical
extension-spectrum distinction, realization inside fixed models.  Construction-private
(not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-! ## The numeric codes of the three-cell family -/

section Values

/-- The ordinal of `v₀`. -/
abbrev ω1 : Ordinal.{0} := Ordinal.omega0 * ((1 : ℕ) : Ordinal) + ((1 : ℕ) : Ordinal)

theorem v₀_eq_ω1 : v₀ = ofOrd ω1 := rfl

theorem valuesAt_t₀ {l : ℕ} (hl : 1 ≤ l) : valuesAt Prop3.gradeP t₀.F l = {ω1} := by
  ext v
  rw [mem_valuesAt Prop3.gradeP, Finset.mem_singleton]
  constructor
  · rintro ⟨c, -, hF⟩
    rcases t₀_F_cases c with h | h
    · rw [h, v₀_eq_ω1] at hF; exact (ofOrd_inj.mp hF).symm
    · rw [h] at hF; exact absurd hF.symm (ofOrd_ne_bot _)
  · rintro rfl
    exact ⟨Prop3.s0, (by decide : Prop3.s0.gradeP ≤ 1).trans hl, t₀_F_eq (by decide)⟩

theorem keys_t₀ {l : ℕ} (hl : 1 ≤ l) :
    keys l (valuesAt Prop3.gradeP t₀.F l) = {keyOrd l ω1} := by
  rw [valuesAt_t₀ hl]; exact Finset.image_singleton _ _

theorem card_keys_t₀ {l : ℕ} (hl : 1 ≤ l) : (keys l (valuesAt Prop3.gradeP t₀.F l)).card = 1 := by
  rw [keys_t₀ hl]; exact Finset.card_singleton _

theorem blockOf_t₀ {l : ℕ} (hl : 1 ≤ l) : blockOf l (valuesAt Prop3.gradeP t₀.F l) ω1 = 1 := by
  unfold blockOf blockOfKey
  rw [keys_t₀ hl, Finset.filter_singleton, ite_eq_left le_rfl]
  exact Finset.card_singleton _

theorem code_t₀ {l : ℕ} (hl : 1 ≤ l) : code l (valuesAt Prop3.gradeP t₀.F l) ω1 = ω1 := by
  unfold code
  rw [blockOf_t₀ hl, finitePart_mul_add, min_eq_left hl]

theorem capCode_t₀ {l : ℕ} (hl : 1 ≤ l) :
    capCode l (valuesAt Prop3.gradeP t₀.F l) =
      Ordinal.omega0 * ((2 : ℕ) : Ordinal) + ((l : ℕ) : Ordinal) := by
  unfold capCode
  rw [card_keys_t₀ hl]

/-- The ordinals `ω·2 + j`. -/
abbrev ω2 (j : ℕ) : Ordinal.{0} := Ordinal.omega0 * ((2 : ℕ) : Ordinal) + ((j : ℕ) : Ordinal)

theorem t₀_F_v₀ {c : Prop3} (hc : c.gradeP ≤ 1) : t₀.F c = v₀ := t₀_F_eq hc

theorem H₀c_G_v₀ {c : Prop3} (hc : c.gradeP ≤ 1) : H₀c.G c = v₀ := by
  rw [H₀c_G_eq hc]
  change ofOrd (code 1 _ ω1) = _
  rw [code_t₀ le_rfl]; rfl

theorem H₀c_δ_num : H₀c.δ = ofOrd (ω2 1) := by
  change ofOrd (capCode 1 (valuesAt Prop3.gradeP t₀.F 1)) = _
  rw [capCode_t₀ le_rfl]

theorem s₀c_F_v₀ {c : Prop3} (hc : c.gradeP ≤ 1) : s₀c.F c = v₀ := by
  change witnessRow Prop3.gradeP t₀.F 2 (valuesAt Prop3.gradeP t₀.F 2) c = v₀
  rw [witnessRow_ofOrd Prop3.gradeP (hc.trans (by decide)) (t₀_F_eq hc)]
  change ofOrd (code 2 _ ω1) = _
  rw [code_t₀ (by decide)]; rfl

theorem s₀c_γ_num : s₀c.γ = ofOrd (ω2 2) := by
  change ofOrd (capCode 2 (valuesAt Prop3.gradeP t₀.F 2)) = _
  rw [capCode_t₀ (by decide)]

theorem rho_s₀c_H₀c : s₀c.rho st₀ H₀c = s₀c.γ := by
  rw [← H₁c_eq]
  exact dirVal1_witness st₀.hT s₀c.F (s₀c.orderly st₀) s₀c.γ

theorem wSep_num : wSep = ofOrd (ω2 2) := by
  unfold wSep limSep kSep
  rw [card_keys_t₀ le_rfl]

theorem cutSep_num : cutSep = Ordinal.omega0 * ((1 : ℕ) : Ordinal) + ((2 : ℕ) : Ordinal) := by
  unfold cutSep kSep
  rw [card_keys_t₀ le_rfl]

theorem γ₁_num : γ₁ = ofOrd (ω2 3) := rfl
theorem γ₀_num : γ₀ = ofOrd (Ordinal.omega0 * ((1 : ℕ) : Ordinal) + ((4 : ℕ) : Ordinal)) := rfl

/-! ### The rows of the three-cell family at `s₀` -/

theorem rowX_s₀_inl (c : Prop3) : family₂.rowX s₀X (.inl c) = s₀c.F c := rfl
theorem rowX_s₀_H : family₂.rowX s₀X H₀X = s₀c.γ := rho_s₀c_H₀c
theorem rowX_s₀_s : family₂.rowX s₀X s₀X = s₀c.γ := meet₂_self st₀ s₀c

end Values

/-! ## A general witness: clamp below a cutoff, constant above -/

section Clamp

open Classical in
/-- **The clamp shifter**: `min a c` below the cutoff `ξ`, the constant `c'` from `ξ` on. -/
noncomputable def clampShifter (c : ExtOrd) (ξ : Ordinal.{0}) (c' : ExtOrd) : ExtOrd → ExtOrd :=
  fun a => if a < ofOrd ξ then min a c else c'

theorem clampShifter_of_lt {c : ExtOrd} {ξ : Ordinal.{0}} {c' a : ExtOrd} (h : a < ofOrd ξ) :
    clampShifter c ξ c' a = min a c := by
  classical
  unfold clampShifter; rw [ite_eq_left h]

theorem clampShifter_of_ge {c : ExtOrd} {ξ : Ordinal.{0}} {c' a : ExtOrd} (h : ofOrd ξ ≤ a) :
    clampShifter c ξ c' a = c' := by
  classical
  unfold clampShifter; rw [ite_eq_right (not_lt.mpr h)]

/-- **The clamp witness**: for a cutoff of finite part above `K`, a clamp value `c ≤ c'` and a
constant `c'`, both self-visible at `K` and nonbottom. -/
theorem Witness.clamp (K : ℕ) {ξ : Ordinal.{0}} (hξ : K < finitePart ξ) {c c' : ExtOrd}
    (hc : SelfVis K c) (hc' : SelfVis K c') (hcc' : c ≤ c') (hc0 : c ≠ ⊥) (hc'0 : c' ≠ ⊥) :
    Witness (gTop K) (clampShifter c ξ c') where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := by rw [clampShifter_of_lt (bot_lt_ofOrd ξ)]; exact min_eq_left bot_le
  mono := by
    intro a b hab
    by_cases ha : a < ofOrd ξ
    · rw [clampShifter_of_lt ha]
      by_cases hb : b < ofOrd ξ
      · rw [clampShifter_of_lt hb]; exact min_le_min hab le_rfl
      · rw [clampShifter_of_ge (not_lt.mp hb)]; exact (min_le_right _ _).trans hcc'
    · have hb : ¬ b < ofOrd ξ := fun hb => ha (lt_of_le_of_lt hab hb)
      rw [clampShifter_of_ge (not_lt.mp ha), clampShifter_of_ge (not_lt.mp hb)]
  clause5 := by
    intro α k hk i hi
    by_cases hkK : k ≤ K
    · by_cases hα : α < ofOrd ξ
      · have h1 : extVisibilityReplace α k i < ofOrd ξ := extVisReplace_lt_cutoff hξ hkK hi hα
        rw [clampShifter_of_lt hα, clampShifter_of_lt h1]
        have hm : Monotone (fun z : ExtOrd => extVisibilityReplace z k i) :=
          fun a b h => evr_mono h hi
        rw [hm.map_min, evr_eq_self_of_selfVis (hc.mono hkK)]
      · have hα' : ofOrd ξ ≤ α := not_lt.mp hα
        have h1 : ofOrd ξ ≤ extVisibilityReplace α k i :=
          extVisReplace_ge_cutoff (hkK.trans hξ.le) hα'
        rw [clampShifter_of_ge hα', clampShifter_of_ge h1, evr_eq_self_of_selfVis (hc'.mono hkK)]
    · rw [gTop_of_gt (by omega)] at hk
      have hσ : clampShifter c ξ c' α = ⊥ := le_bot_iff.mp hk
      have hα : α = ⊥ := by
        by_cases hlt : α < ofOrd ξ
        · rw [clampShifter_of_lt hlt] at hσ
          rcases min_eq_bot.mp hσ with h | h
          · exact h
          · exact absurd h hc0
        · rw [clampShifter_of_ge (not_lt.mp hlt)] at hσ; exact absurd hσ hc'0
      subst hα
      rw [extVisibilityReplace_bot, hσ, extVisibilityReplace_bot]

end Clamp

/-! ## The cell inventory of the glued domain -/

section Inventory

/-- The fresh full copy of a full-scope cell of the three-cell family. -/
noncomputable def fullCell (x : family₂.X) (hx : (family₂.cellX x).1 = Finset.univ) : Cell D₂ :=
  Fin.natAdd C₀.card ((Fintype.equivFin New₂) (.inr (.inl ⟨family₂.e x, by
    change (C₂.cell (family₂.e x)).1 = _; rw [Family.cell_e]; exact hx⟩)))

theorem cell_fullCell (x : family₂.X) (hx : (family₂.cellX x).1 = Finset.univ) :
    D₂.cell (fullCell x hx) = (Finset.univ, (family₂.cellX x).2) := by
  unfold fullCell
  rw [D₂_cell_natAdd, Equiv.symm_apply_apply]
  change (Finset.univ, (C₂.cell (family₂.e x)).2) = _
  rw [Family.cell_e]

theorem ret₂_fullCell (x : family₂.X) (hx : (family₂.cellX x).1 = Finset.univ) :
    ret₂ (fullCell x hx) = family₂.e x := by
  unfold fullCell; rw [ret₂_natAdd, Equiv.symm_apply_apply]; rfl

theorem not_mute_fullCell (x : family₂.X) (hx : (family₂.cellX x).1 = Finset.univ)
    (h : (family₂.cellX x).2 ≠ 4) : ¬ mute₂ (fullCell x hx) := by
  intro hm
  change D₂.cell _ = _ at hm
  rw [cell_fullCell] at hm
  exact h (congrArg Prod.snd hm)

/-- The grade-two full controller (the fresh full copy of `s₀`) and the two level-three copies. -/
noncomputable def U_S : Cell D₂ := fullCell s₀X rfl
noncomputable def A₁c : Cell D₂ := fullCell a₁X rfl
noncomputable def A₂c : Cell D₂ := fullCell a₂X rfl

theorem U_H_eq : U_H = fullCell H₀X rfl := rfl
theorem ub₁_eq : ub₁ = fullCell b₁X rfl := rfl

theorem cell_U_S : D₂.cell U_S = (Finset.univ, 2) := cell_fullCell _ _
theorem cell_A₁c : D₂.cell A₁c = (Finset.univ, 3) := cell_fullCell _ _
theorem cell_A₂c : D₂.cell A₂c = (Finset.univ, 3) := cell_fullCell _ _
theorem grade_U_S : D₂.grade U_S = 2 := by change (D₂.cell U_S).2 = 2; rw [cell_U_S]
theorem grade_ub₁ : D₂.grade ub₁ = 3 := by change (D₂.cell ub₁).2 = 3; rw [cell_ub₁]
theorem ret₂_U_S : ret₂ U_S = family₂.e s₀X := ret₂_fullCell _ _
theorem ret₂_A₁c : ret₂ A₁c = family₂.e a₁X := ret₂_fullCell _ _
theorem ret₂_A₂c : ret₂ A₂c = family₂.e a₂X := ret₂_fullCell _ _
theorem not_mute_U_S : ¬ mute₂ U_S := not_mute_fullCell _ _ (by decide)
theorem not_mute_A₁c : ¬ mute₂ A₁c := not_mute_fullCell _ _ (by decide)
theorem not_mute_A₂c : ¬ mute₂ A₂c := not_mute_fullCell _ _ (by decide)

/-- Input A's level-two and level-three cells on the A face. -/
noncomputable def s₀old : Cell D₂ := Fin.castAdd (Fintype.card New₂) (family₀.e s₀X₀)
noncomputable def a₁old : Cell D₂ := Fin.castAdd (Fintype.card New₂) (family₀.e a₁X₀)
noncomputable def a₂old : Cell D₂ := Fin.castAdd (Fintype.card New₂) (family₀.e a₂X₀)

theorem ret₂_castAdd_X (x : family₀.X) :
    ret₂ (Fin.castAdd (Fintype.card New₂) (family₀.e x)) = family₂.e (embX₀ x) := by
  rw [ret₂_castAdd]
  change family₂.e (embX₀ (family₀.e.symm (family₀.e x))) = _
  rw [Equiv.symm_apply_apply]

theorem ret₂_copyB_X (x : family₁.X) : ret₂ (copyB (family₁.e x)) = family₂.e (embX₁ x) := by
  rw [ret₂_copyB]
  change family₂.e (embX₁ (family₁.e.symm (family₁.e x))) = _
  rw [Equiv.symm_apply_apply]

theorem ret₂_s₀old : ret₂ s₀old = family₂.e s₀X := ret₂_castAdd_X s₀X₀
theorem ret₂_a₁old : ret₂ a₁old = family₂.e a₁X := ret₂_castAdd_X a₁X₀
theorem ret₂_a₂old : ret₂ a₂old = family₂.e a₂X := ret₂_castAdd_X a₂X₀
theorem ret₂_s₀new : ret₂ s₀new = family₂.e s₀X := ret₂_copyB_X s₀X₁
theorem ret₂_b₁new : ret₂ b₁new = family₂.e b₁X := ret₂_copyB_X b₁X₁

theorem cell_castAdd_X (x : family₀.X) :
    D₂.cell (Fin.castAdd (Fintype.card New₂) (family₀.e x)) =
      pushGraded Fin.castSuccEmb (family₀.cellX x) := by
  rw [D₂_cell_castAdd, Family.cell_e]

theorem grade_s₀old : D₂.grade s₀old = 2 := by
  change (D₂.cell s₀old).2 = 2; unfold s₀old; rw [cell_castAdd_X]; rfl

theorem zero_mem_scope_castAdd (x : family₀.X) (hx : (family₀.cellX x).1 = Finset.univ) :
    (0 : Fin 4) ∈ D₂.scope (Fin.castAdd (Fintype.card New₂) (family₀.e x)) := by
  rw [D₂_scope_castAdd, Family.scope_eq, Equiv.symm_apply_apply, hx]
  exact Finset.mem_image.mpr ⟨0, Finset.mem_univ _, rfl⟩

theorem three_not_mem_scope_castAdd (i : Cell C₀) :
    (3 : Fin 4) ∉ D₂.scope (Fin.castAdd (Fintype.card New₂) i) := by
  rw [D₂_scope_castAdd]
  intro h
  obtain ⟨x, -, hx⟩ := Finset.mem_image.mp h
  exact absurd hx (Fin.ne_of_lt (Fin.castSucc_lt_last x))

theorem zero_not_mem_scope_copyB (c : Cell C₁) : (0 : Fin 4) ∉ D₂.scope (copyB c) := fun h =>
  absurd ((copyB_mem c).1 h) (by decide)

theorem castAdd_ne_copyB (x : family₀.X) (hx : (family₀.cellX x).1 = Finset.univ) (c : Cell C₁) :
    Fin.castAdd (Fintype.card New₂) (family₀.e x) ≠ copyB c := fun h =>
  zero_not_mem_scope_copyB c (h ▸ zero_mem_scope_castAdd x hx)

theorem castAdd_ne_fullCell (i : Cell C₀) (x : family₂.X) (hx : (family₂.cellX x).1 = Finset.univ) :
    Fin.castAdd (Fintype.card New₂) i ≠ fullCell x hx := fun h => by
  apply three_not_mem_scope_castAdd i
  rw [h]
  change (3 : Fin 4) ∈ (D₂.cell (fullCell x hx)).1
  rw [cell_fullCell]; exact Finset.mem_univ _

theorem s₀old_ne_s₀new : s₀old ≠ s₀new := castAdd_ne_copyB s₀X₀ rfl _
theorem s₀old_ne_U_S : s₀old ≠ U_S := castAdd_ne_fullCell _ s₀X rfl
theorem H₀old_ne_U_S : H₀old ≠ U_S := castAdd_ne_fullCell _ s₀X rfl
theorem H₀old_ne_s₀new : H₀old ≠ s₀new := castAdd_ne_copyB H₀X₀ rfl _

/-- **The pulled-back row of a full cell of the three-cell family, as a total function.** -/
noncomputable def pull (x : family₂.X) (d : Cell D₂) : ExtOrd :=
  if mute₂ d then ⊥ else family₂.rowX x (family₂.e.symm (ret₂ d))

theorem pull_of_not_mute (x : family₂.X) {d : Cell D₂} (hd : ¬ mute₂ d) :
    pull x d = family₂.rowX x (family₂.e.symm (ret₂ d)) := by
  unfold pull; rw [ite_eq_right hd]

theorem rows₂_E_eq_pull {y : Cell D₂} (hy : ¬ mute₂ y) (d : D₂.below (D₂.cell y)) :
    rows₂.E y d = pull (family₂.e.symm (ret₂ y)) d.1 := by
  rw [pull_of_not_mute _ (hmute_below₂ y d.1 hy d.2)]
  exact rows₂_E_of_not_mute hy d

theorem labelQ_eq_pull (d : Cell D₂) : labelQ d = pull b₁X d := by
  by_cases hd : mute₂ d
  · rw [labelQ_of_mute hd]; unfold pull; rw [ite_eq_left hd]
  · rw [labelQ_eq_rowX hd, pull_of_not_mute _ hd]

end Inventory

/-! ## The labelling and the three modified rows -/

section Rows

/-- **The labelling**: input B's row pulled back, lowered to `ω+4` at input A's two witnesses. -/
noncomputable def qL (d : Cell D₂) : ExtOrd := if d = H₀old ∨ d = s₀old then γ₀ else labelQ d

/-- **The grade-one row**: the separating value at the copy and the diagonal. -/
noncomputable def vU (d : Cell D₂) : ExtOrd :=
  if ret₂ d = family₂.e H₀X ∧ d ≠ H₀old then wSep else pull H₀X d

/-- **The grade-two row**: `ω·2+3` at the copies of `H₀`, `s₀`, at `U_H` and at the diagonal. -/
noncomputable def vS (d : Cell D₂) : ExtOrd :=
  if (ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X) ∧ ¬ (d = H₀old ∨ d = s₀old) then γ₁
  else pull s₀X d

/-- **The modified rows.** -/
noncomputable def E₃ (Sig : Cell D₂) (d : D₂.below (D₂.cell Sig)) : ExtOrd :=
  if Sig = U_H then vU d.1 else if Sig = U_S then vS d.1 else if Sig = ub₁ then qL d.1
  else rows₂.E Sig d

theorem E₃_U_H (d : D₂.below (D₂.cell U_H)) : E₃ U_H d = vU d.1 := by
  unfold E₃; rw [ite_eq_left rfl]
theorem ne_of_cell_ne {a b : Cell D₂} (h : D₂.cell a ≠ D₂.cell b) : a ≠ b :=
  fun e => h (congrArg _ e)
theorem U_S_ne_U_H : U_S ≠ U_H := ne_of_cell_ne fun h => by
  rw [cell_U_S, cell_U_H] at h; exact absurd (congrArg Prod.snd h) (by decide)
theorem ub₁_ne_U_H : ub₁ ≠ U_H := ne_of_cell_ne fun h => by
  rw [cell_ub₁, cell_U_H] at h; exact absurd (congrArg Prod.snd h) (by decide)
theorem ub₁_ne_U_S : ub₁ ≠ U_S := ne_of_cell_ne fun h => by
  rw [cell_ub₁, cell_U_S] at h; exact absurd (congrArg Prod.snd h) (by decide)

theorem E₃_U_S (d : D₂.below (D₂.cell U_S)) : E₃ U_S d = vS d.1 := by
  unfold E₃; rw [ite_eq_right U_S_ne_U_H, ite_eq_left rfl]
theorem E₃_ub₁ (d : D₂.below (D₂.cell ub₁)) : E₃ ub₁ d = qL d.1 := by
  unfold E₃; rw [ite_eq_right ub₁_ne_U_H, ite_eq_right ub₁_ne_U_S, ite_eq_left rfl]
theorem E₃_of_ne {Sig : Cell D₂} (h1 : Sig ≠ U_H) (h2 : Sig ≠ U_S) (h3 : Sig ≠ ub₁)
    (d : D₂.below (D₂.cell Sig)) : E₃ Sig d = rows₂.E Sig d := by
  unfold E₃; rw [ite_eq_right h1, ite_eq_right h2, ite_eq_right h3]

/-! ### Orderliness and coding of the modified rows -/

theorem grade_ret_eq {d : Cell D₂} (hd : ¬ mute₂ d) :
    D₂.grade d = (family₂.cellX (family₂.e.symm (ret₂ d))).2 := by
  rw [grade_ret₂ d hd]; rfl

theorem gradedLe_of_below {x : family₂.X} (hx : (family₂.cellX x).1 = Finset.univ) {d : Cell D₂}
    (hd : ¬ mute₂ d) (h : GradedLe (D₂.cell d) (Finset.univ, (family₂.cellX x).2)) :
    GradedLe (family₂.cellX (family₂.e.symm (ret₂ d))) (family₂.cellX x) :=
  ⟨by rw [hx]; exact Finset.subset_univ _, by rw [← grade_ret_eq hd]; exact h.2⟩

theorem pull_selfVis (x : family₂.X) (hx : (family₂.cellX x).1 = Finset.univ) {d : Cell D₂}
    (hd : ¬ mute₂ d) (h : GradedLe (D₂.cell d) (Finset.univ, (family₂.cellX x).2)) :
    SelfVis (D₂.grade d) (pull x d) := by
  rw [pull_of_not_mute x hd, grade_ret_eq hd]
  exact family₂.rowX_selfVis x _ (gradedLe_of_below hx hd h)

theorem pull_coded (x : family₂.X) (hx : (family₂.cellX x).1 = Finset.univ) {d : Cell D₂}
    (hd : ¬ mute₂ d) (h : GradedLe (D₂.cell d) (Finset.univ, (family₂.cellX x).2)) :
    IsCodedLabel (family₂.cellX x).2 (pull x d) := by
  rw [pull_of_not_mute x hd]
  exact family₂.rowX_coded x _ (gradedLe_of_below hx hd h)

theorem below_U_H_mem (d : D₂.below (D₂.cell U_H)) :
    GradedLe (D₂.cell d.1) (Finset.univ, (family₂.cellX H₀X).2) :=
  d.2.trans (by rw [cell_U_H]; exact GradedLe.refl _)
theorem below_U_S_mem (d : D₂.below (D₂.cell U_S)) :
    GradedLe (D₂.cell d.1) (Finset.univ, (family₂.cellX s₀X).2) :=
  d.2.trans (by rw [cell_U_S]; exact GradedLe.refl _)
theorem not_mute_below_U_H (d : D₂.below (D₂.cell U_H)) : ¬ mute₂ d.1 :=
  hmute_below₂ U_H d.1 not_mute_U_H d.2
theorem not_mute_below_U_S (d : D₂.below (D₂.cell U_S)) : ¬ mute₂ d.1 :=
  hmute_below₂ U_S d.1 not_mute_U_S d.2
theorem not_mute_below_ub₁ (d : D₂.below (D₂.cell ub₁)) : ¬ mute₂ d.1 :=
  hmute_below₂ ub₁ d.1 not_mute_ub₁ d.2
theorem grade_le_below_U_S (d : D₂.below (D₂.cell U_S)) : D₂.grade d.1 ≤ 2 := (below_U_S_mem d).2
theorem grade_le_below_ub₁ (d : D₂.below (D₂.cell ub₁)) : D₂.grade d.1 ≤ 3 :=
  (d.2.trans (show GradedLe (D₂.cell ub₁) (Finset.univ, 3) by
    rw [cell_ub₁]; exact GradedLe.refl _)).2

/-- A cell retracting to the level-one witness has grade one. -/
theorem grade_of_ret_H₀ {d : Cell D₂} (hd : ¬ mute₂ d) (h : ret₂ d = family₂.e H₀X) :
    D₂.grade d = 1 := by
  rw [grade_ret_eq hd, h, Equiv.symm_apply_apply]; rfl

theorem vU_selfVis (d : D₂.below (D₂.cell U_H)) : SelfVis (D₂.grade d.1) (vU d.1) := by
  unfold vU
  split_ifs with h
  · rw [grade_of_ret_H₀ (not_mute_below_U_H d) h.1]; exact wSep_selfVis
  · exact pull_selfVis H₀X rfl (not_mute_below_U_H d) (below_U_H_mem d)

theorem vS_selfVis (d : D₂.below (D₂.cell U_S)) : SelfVis (D₂.grade d.1) (vS d.1) := by
  unfold vS
  split_ifs with h
  · exact γ₁_vis.mono ((grade_le_below_U_S d).trans (by decide))
  · exact pull_selfVis s₀X rfl (not_mute_below_U_S d) (below_U_S_mem d)

theorem qL_selfVis (d : D₂.below (D₂.cell ub₁)) : SelfVis (D₂.grade d.1) (qL d.1) := by
  unfold qL
  split_ifs with h
  · exact γ₀_vis.mono (grade_le_below_ub₁ d)
  · exact (Q.respects.orderly d.1).symm

/-- **The modified semantics.** -/
noncomputable def rows₃ : Semantics D₂ where
  E := E₃
  orderly Sig d := by
    change E₃ Sig d = extVisibilityReplace (E₃ Sig d) (D₂.grade d.1) (D₂.grade d.1)
    by_cases h1 : Sig = U_H
    · subst h1; rw [E₃_U_H]; exact (vU_selfVis d).symm
    by_cases h2 : Sig = U_S
    · subst h2; rw [E₃_U_S]; exact (vS_selfVis d).symm
    by_cases h3 : Sig = ub₁
    · subst h3; rw [E₃_ub₁]; exact (qL_selfVis d).symm
    rw [E₃_of_ne h1 h2 h3]; exact rows₂.orderly Sig d

theorem rows₃_E (Sig : Cell D₂) (d : D₂.below (D₂.cell Sig)) : rows₃.E Sig d = E₃ Sig d := rfl

/-- **Coded.** -/
theorem rows₃_coded : rows₃.IsCoded := by
  intro Sig d
  change IsCodedLabel (D₂.grade Sig) (E₃ Sig d)
  by_cases h1 : Sig = U_H
  · subst h1; rw [E₃_U_H, grade_U_H]; unfold vU; split_ifs
    · rw [wSep_num]; exact Or.inr ⟨2, 2, by omega, rfl⟩
    · exact pull_coded H₀X rfl (not_mute_below_U_H d) (below_U_H_mem d)
  by_cases h2 : Sig = U_S
  · subst h2; rw [E₃_U_S, grade_U_S]; unfold vS; split_ifs
    · exact Or.inr ⟨2, 3, by omega, rfl⟩
    · exact pull_coded s₀X rfl (not_mute_below_U_S d) (below_U_S_mem d)
  by_cases h3 : Sig = ub₁
  · subst h3; rw [E₃_ub₁, grade_ub₁]; unfold qL; split_ifs
    · exact Or.inr ⟨1, 4, by omega, rfl⟩
    · have := rows₂_isCoded ub₁ d
      rw [grade_ub₁] at this
      erw [rows₂_ub₁] at this
      exact this
  rw [E₃_of_ne h1 h2 h3]; exact rows₂_isCoded Sig d

end Rows

/-! ## Generic transport lemmas -/

section Generic
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- Respect only reads the rows at the cells of the lower set. -/
theorem RespectsSemanticsBelow.congr_sem {sem sem' : Semantics D} {BJ : Finset ι × ℕ}
    {r : D.below BJ → ExtOrd} (h : RespectsSemanticsBelow sem BJ r)
    (he : ∀ Sig : D.below BJ, sem'.E Sig.1 = sem.E Sig.1) :
    RespectsSemanticsBelow sem' BJ r where
  orderly := h.orderly
  locality Sig := by rw [he Sig]; exact h.locality Sig
  availability := h.availability

theorem respects_of_cell_eq {sem : Semantics D} {BJ BJ' : Finset ι × ℕ} (h : BJ = BJ')
    {p : Cell D → ExtOrd} (hr : RespectsSemanticsBelow sem BJ (fun d => p d.1)) :
    RespectsSemanticsBelow sem BJ' (fun d => p d.1) := by
  subst h; exact hr

theorem Witness.anti_le {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hw : Witness g σ) {n m : ℕ}
    (h : n ≤ m) : g m ≤ g n := by
  rcases lt_or_eq_of_le h with h | rfl
  · exact hw.anti n m h
  · exact le_rfl

/-- **Raising sources under a cap**: a transformation with targets at most `c` survives raising
some sources, provided each raised cell already has target `c` and its new source dominates the
source of a cell with target `c`. -/
theorem transformsTo_of_raise {X : Type*} {grade : X → ℕ} {f f' t : X → ExtOrd} (K : ℕ)
    {c : ExtOrd} (h : TransformsTo grade f t) (hK : ∀ d, grade d ≤ K) (hc : SelfVis K c)
    (ht : ∀ d, t d ≤ c)
    (hf' : ∀ d, f' d = f d ∨ (t d = c ∧ ∃ d₀, f d₀ ≤ f' d ∧ t d₀ = c)) :
    TransformsTo grade f' t := by
  obtain ⟨g, σ, hw, heq⟩ := TransformsTo.witness h
  refine (hw.cap K hc).transformsTo fun d => ?_
  rw [capG_of_le (hK d)]
  rcases hf' d with hd | ⟨htd, d₀, hle, htd₀⟩
  · rw [hd, ← min_assoc, ← heq d]; exact (min_eq_left (ht d)).symm
  · have h1 : c ≤ σ (f' d) := by
      have := heq d₀
      rw [htd₀] at this
      exact (this.le.trans (min_le_left _ _)).trans (hw.mono hle)
    have h2 : c ≤ g (grade d) := by
      have := heq d
      rw [htd] at this
      exact this.le.trans (min_le_right _ _)
    rw [htd, min_eq_right h2, min_eq_right h1]

/-- **Replacing a source between two sources with equal targets** keeps the transformation. -/
theorem transformsTo_of_between {X : Type*} {grade : X → ℕ} {f f' t : X → ExtOrd}
    (h : TransformsTo grade f t)
    (hf' : ∀ d, f' d = f d ∨
      ∃ d₀, f' d = f d₀ ∧ f d₀ ≤ f d ∧ t d₀ = t d ∧ grade d ≤ grade d₀) :
    TransformsTo grade f' t := by
  obtain ⟨g, σ, hw, heq⟩ := TransformsTo.witness h
  refine hw.transformsTo fun d => ?_
  rcases hf' d with hd | ⟨d₀, hd, hle, ht, hg⟩
  · rw [hd]; exact heq d
  · rw [hd]
    apply le_antisymm
    · rw [← ht, heq d₀]; exact min_le_min le_rfl (hw.anti_le hg)
    · rw [heq d]; exact min_le_min (hw.mono hle) le_rfl

end Generic

/-! ## Classification of the cells -/

section Classification

theorem newFacesB_sub : ∀ B ∈ newFacesB, B ⊆ ({1, 2, 3} : Finset (Fin 4)) := by decide

theorem a_cases (a : ↥family₂.S₃) :
    (.inr (.inr (.inr a)) : family₂.X) = a₁X ∨ (.inr (.inr (.inr a)) : family₂.X) = a₂X ∨
    (.inr (.inr (.inr a)) : family₂.X) = b₁X := by
  have h : a.1 ∈ ({a₁, a₂, b₁} : Finset (CappedCore3 Prop3.gradeP T₀)) := a.2
  rcases Finset.mem_insert.mp h with h | h
  · exact Or.inl (congrArg (fun z : ↥family₂.S₃ => (.inr (.inr (.inr z)) : family₂.X))
      (Subtype.ext h))
  rcases Finset.mem_insert.mp h with h | h
  · exact Or.inr (Or.inl (congrArg (fun z : ↥family₂.S₃ => (.inr (.inr (.inr z)) : family₂.X))
      (Subtype.ext h)))
  · exact Or.inr (Or.inr (congrArg (fun z : ↥family₂.S₃ => (.inr (.inr (.inr z)) : family₂.X))
      (Subtype.ext (Finset.mem_singleton.mp h))))

theorem a₀_cases (a : ↥family₀.S₃) :
    embX₀ (.inr (.inr (.inr a))) = a₁X ∨ embX₀ (.inr (.inr (.inr a))) = a₂X := by
  have h : a.1 ∈ ({a₁, a₂} : Finset (CappedCore3 Prop3.gradeP T₀)) := a.2
  rcases Finset.mem_insert.mp h with h | h
  · exact Or.inl (congrArg (fun z : ↥family₂.S₃ => (.inr (.inr (.inr z)) : family₂.X))
      (Subtype.ext h))
  · exact Or.inr (congrArg (fun z : ↥family₂.S₃ => (.inr (.inr (.inr z)) : family₂.X))
      (Subtype.ext (Finset.mem_singleton.mp h)))

theorem eq_H₀X₀ (H : ↥family₀.S₁) : (.inr (.inl H) : family₀.X) = H₀X₀ :=
  congrArg (fun z : ↥family₀.S₁ => (.inr (.inl z) : family₀.X)) (Subtype.ext (mem_S₁_eq H.2))
theorem eq_s₀X₀ (s : ↥family₀.S₂) : (.inr (.inr (.inl s)) : family₀.X) = s₀X₀ :=
  congrArg (fun z : ↥family₀.S₂ => (.inr (.inr (.inl z)) : family₀.X))
    (Subtype.ext (Finset.mem_singleton.mp s.2))

/-- Every non-mute cell is on the A face, on the B face, or one of the five fresh full cells. -/
theorem cell_cases (d : Cell D₂) (hd : ¬ mute₂ d) :
    (∃ i, d = Fin.castAdd (Fintype.card New₂) i) ∨
    GradedLe (D₂.cell d) (({1, 2, 3} : Finset (Fin 4)), 3) ∨
    d = U_H ∨ d = U_S ∨ d = A₁c ∨ d = A₂c ∨ d = ub₁ := by
  induction d using Fin.addCases with
  | left i => exact Or.inl ⟨i, rfl⟩
  | right j =>
    right
    rcases hy : (Fintype.equivFin New₂).symm j with p | f | u
    · left
      rw [D₂_cell_natAdd, hy]
      refine ⟨newFacesB_sub _ p.1.1.2, ?_⟩
      change C₁.grade p.1.2 ≤ 3
      exact (C₁.grade_le_card_scope _).trans ((Finset.card_le_univ _).trans (by simp))
    · right
      have hj : j = (Fintype.equivFin New₂) (.inr (.inl f)) := by
        rw [← hy, Equiv.apply_symm_apply]
      have hf : (family₂.cellX (family₂.e.symm f.1)).1 = Finset.univ := by
        rw [← Family.scope_eq]; exact f.2
      have hf1 : f.1 = family₂.e (family₂.e.symm f.1) := (Equiv.apply_symm_apply _ _).symm
      rcases hw : family₂.e.symm f.1 with c | H | s | a
      · exfalso; rw [hw] at hf; exact Prop3.scope_ne_univ c hf
      · left
        rw [hw, eq_H₀X H] at hf1
        rw [hj, U_H_eq]; unfold fullCell; congr 4; exact Subtype.ext hf1
      · right; left
        rw [hw, eq_s₀X s] at hf1
        rw [hj]; unfold U_S fullCell; congr 4; exact Subtype.ext hf1
      · rw [hw] at hf1
        rcases a_cases a with ha | ha | ha <;> rw [ha] at hf1
        · right; right; left
          rw [hj]; unfold A₁c fullCell; congr 4; exact Subtype.ext hf1
        · right; right; right; left
          rw [hj]; unfold A₂c fullCell; congr 4; exact Subtype.ext hf1
        · right; right; right; right
          rw [hj, ub₁_eq]; unfold fullCell; congr 4; exact Subtype.ext hf1
    · exfalso; exact hd (mute₂_natAdd_unit hy)

theorem B_face_ne_fullCell {d : Cell D₂}
    (hd : GradedLe (D₂.cell d) (({1, 2, 3} : Finset (Fin 4)), 3))
    (x : family₂.X) (hx : (family₂.cellX x).1 = Finset.univ) : d ≠ fullCell x hx := fun h => by
  have h0 : (0 : Fin 4) ∈ D₂.scope d := by
    rw [h]; change (0 : Fin 4) ∈ (D₂.cell _).1; rw [cell_fullCell]; exact Finset.mem_univ _
  exact absurd (hd.1 h0) (by decide)

theorem B_face_ne_old {d : Cell D₂} (hd : GradedLe (D₂.cell d) (({1, 2, 3} : Finset (Fin 4)), 3))
    (x : family₀.X) (hx : (family₀.cellX x).1 = Finset.univ) :
    d ≠ Fin.castAdd (Fintype.card New₂) (family₀.e x) := fun h =>
  absurd (hd.1 (h ▸ zero_mem_scope_castAdd x hx)) (by decide)

/-- A B-face cell is the copy of its retraction. -/
theorem eq_copyB_of_B {d : Cell D₂} (hd : GradedLe (D₂.cell d) (({1, 2, 3} : Finset (Fin 4)), 3)) :
    d = copyB (retB d) := by
  have := retB_inj zero_not_mem_B ⟨copyB (retB d), copyB_mem _⟩ ⟨d, hd⟩ (retB_copyB _)
  exact (congrArg Subtype.val this).symm

theorem embX₀_eq_H₀X {x : family₀.X} (h : embX₀ x = H₀X) : x = H₀X₀ := by
  rcases x with c | H | s | a
  · cases h
  · exact eq_H₀X₀ H
  · cases h
  · rcases a₀_cases a with ha | ha
    · rw [ha] at h; cases h
    · rw [ha] at h; cases h
theorem embX₀_eq_s₀X {x : family₀.X} (h : embX₀ x = s₀X) : x = s₀X₀ := by
  rcases x with c | H | s | a
  · cases h
  · cases h
  · exact eq_s₀X₀ s
  · rcases a₀_cases a with ha | ha
    · rw [ha] at h; cases h
    · rw [ha] at h; cases h
theorem embX₁_eq_H₀X {x : family₁.X} (h : embX₁ x = H₀X) : x = H₀X₁ := by
  rcases img_cases x with ⟨c, rfl⟩ | rfl | rfl | rfl
  · cases h
  · rfl
  · cases h
  · cases h
theorem embX₁_eq_s₀X {x : family₁.X} (h : embX₁ x = s₀X) : x = s₀X₁ := by
  rcases img_cases x with ⟨c, rfl⟩ | rfl | rfl | rfl
  · cases h
  · cases h
  · rfl
  · cases h

/-- **The cells retracting to the level-one witness.** -/
theorem ret_H₀_cases {d : Cell D₂} (hd : ¬ mute₂ d) (h : ret₂ d = family₂.e H₀X) :
    d = H₀old ∨ d = H₀new ∨ d = U_H := by
  rcases cell_cases d hd with ⟨i, rfl⟩ | hB | rfl | rfl | rfl | rfl | rfl
  · left
    rw [ret₂_castAdd] at h
    have h1 : family₀.e.symm i = H₀X₀ := embX₀_eq_H₀X (family₂.e.injective h)
    unfold H₀old; rw [← h1, Equiv.apply_symm_apply]
  · right; left
    rw [ret₂_eq_emb₁_retB zero_not_mem_B ⟨d, hB⟩] at h
    have h1 : family₁.e.symm (retB d) = H₀X₁ := embX₁_eq_H₀X (family₂.e.injective h)
    rw [eq_copyB_of_B hB]; unfold H₀new; rw [← h1, Equiv.apply_symm_apply]
  · right; right; rfl
  · exfalso; rw [ret₂_U_S] at h; cases family₂.e.injective h
  · exfalso; rw [ret₂_A₁c] at h; cases family₂.e.injective h
  · exfalso; rw [ret₂_A₂c] at h; cases family₂.e.injective h
  · exfalso; rw [ret₂_ub₁] at h; cases family₂.e.injective h

/-- **The cells retracting to the level-two witness.** -/
theorem ret_s₀_cases {d : Cell D₂} (hd : ¬ mute₂ d) (h : ret₂ d = family₂.e s₀X) :
    d = s₀old ∨ d = s₀new ∨ d = U_S := by
  rcases cell_cases d hd with ⟨i, rfl⟩ | hB | rfl | rfl | rfl | rfl | rfl
  · left
    rw [ret₂_castAdd] at h
    have h1 : family₀.e.symm i = s₀X₀ := embX₀_eq_s₀X (family₂.e.injective h)
    unfold s₀old; rw [← h1, Equiv.apply_symm_apply]
  · right; left
    rw [ret₂_eq_emb₁_retB zero_not_mem_B ⟨d, hB⟩] at h
    have h1 : family₁.e.symm (retB d) = s₀X₁ := embX₁_eq_s₀X (family₂.e.injective h)
    rw [eq_copyB_of_B hB]; unfold s₀new; rw [← h1, Equiv.apply_symm_apply]
  · exfalso; rw [ret₂_U_H] at h; cases family₂.e.injective h
  · right; right; rfl
  · exfalso; rw [ret₂_A₁c] at h; cases family₂.e.injective h
  · exfalso; rw [ret₂_A₂c] at h; cases family₂.e.injective h
  · exfalso; rw [ret₂_ub₁] at h; cases family₂.e.injective h

/-- A cell below a cell whose retraction is proper does not retract to a full cell. -/
theorem ret_ne_full_of_below {Sig d : Cell D₂} (hSig : ¬ mute₂ Sig) (hd : ¬ mute₂ d)
    (hle : GradedLe (D₂.cell d) (D₂.cell Sig)) {c : Prop3}
    (hc : family₂.e.symm (ret₂ Sig) = .inl c) {x : family₂.X}
    (hx : (family₂.cellX x).1 = Finset.univ) : ret₂ d ≠ family₂.e x := by
  intro h
  have h1 := hscope₂ d Sig hd hSig hle.1
  rw [h, Family.scope_eq, Family.scope_eq, Equiv.symm_apply_apply, hx, hc] at h1
  exact Prop3.scope_ne_univ c (Finset.univ_subset_iff.mp h1)

end Classification

/-! ## Values of the labelling and of the rows -/

section LabelValues

theorem η₁_le_γ₁ : η₁ ≤ γ₁ := η₁_le_γ₀.trans γ₀_le_γ₁

theorem min_b₁_η₁ (y : family₂.X) : min (family₂.rowX b₁X y) η₁ = family₂.rowX a₁X y := by
  rcases y with c | H | s | a
  · rw [rowX_b₁_inl, rowX_a₁_inl]
    rcases t₀_F_cases c with h | h <;> rw [h]
    · exact min_eq_left v₀_le_η₁
    · exact min_eq_left bot_le
  · rw [eq_H₀X H, rowX_b₁_H, rowX_a₁_H]; exact min_eq_right η₁_le_γ₁
  · rw [eq_s₀X s, rowX_b₁_s, rowX_a₁_s]; exact min_eq_right η₁_le_γ₁
  · rcases a_cases a with h | h | h <;> rw [h]
    · rw [rowX_b₁_a₁, rowX_a₁_a₁]; exact min_self _
    · rw [rowX_b₁_a₂, rowX_a₁_a₂]; exact min_eq_right η₁_le_γ₀
    · rw [rowX_b₁_b₁, rowX_a₁_b₁]; exact min_eq_right η₁_le_γ₁

theorem min_b₁_γ₀ (y : family₂.X) : min (family₂.rowX b₁X y) γ₀ = family₂.rowX a₂X y := by
  rcases y with c | H | s | a
  · rw [rowX_b₁_inl, rowX_a₂_inl]; exact min_eq_left (t₀.F_le c)
  · rw [eq_H₀X H, rowX_b₁_H, rowX_a₂_H]; exact min_eq_right γ₀_le_γ₁
  · rw [eq_s₀X s, rowX_b₁_s, rowX_a₂_s]; exact min_eq_right γ₀_le_γ₁
  · rcases a_cases a with h | h | h <;> rw [h]
    · rw [rowX_b₁_a₁, rowX_a₂_a₁]; exact min_eq_left η₁_le_γ₀
    · rw [rowX_b₁_a₂, rowX_a₂_a₂]; exact min_self _
    · rw [rowX_b₁_b₁, rowX_a₂_b₁]; exact min_eq_right γ₀_le_γ₁

theorem rowX_s₀_le (y : family₂.X) : family₂.rowX s₀X y ≤ s₀c.γ := by
  rcases y with c | H | s | a
  · exact s₀c.F_le c
  · rw [eq_H₀X H, rowX_s₀_H]
  · rw [eq_s₀X s, rowX_s₀_s]
  · exact (meet₂_le st₀ _ _).trans (min_le_left _ _)

theorem s₀c_γ_le_γ₁ : s₀c.γ ≤ γ₁ := by
  rw [s₀c_γ_num]; exact ofOrd_le_ofOrd.mpr (add_le_add_right (Nat.cast_le.mpr (by decide)) _)
theorem γ₀_le_s₀c_γ : γ₀ ≤ s₀c.γ := by
  rw [s₀c_γ_num, γ₀_num]
  exact ofOrd_le_ofOrd.mpr ((add_le_add_right (Ordinal.natCast_lt_omega0 4).le _).trans
    (by rw [← mul_add_one]; exact le_self_add))
theorem γ₀_le_H₀c_δ : γ₀ ≤ H₀c.δ := by
  rw [H₀c_δ_num, γ₀_num]
  exact ofOrd_le_ofOrd.mpr ((add_le_add_right (Ordinal.natCast_lt_omega0 4).le _).trans
    (by rw [← mul_add_one]; exact le_self_add))

theorem labelQ_le_γ₁ (d : Cell D₂) : labelQ d ≤ γ₁ := by
  by_cases hd : mute₂ d
  · rw [labelQ_of_mute hd]; exact bot_le
  · rw [labelQ_eq_rowX hd]; exact rowX_b₁_le _

theorem not_mute_H₀old : ¬ mute₂ H₀old := not_mute₂_castAdd _
theorem not_mute_s₀old : ¬ mute₂ s₀old := not_mute₂_castAdd _

theorem labelQ_H₀old : labelQ H₀old = γ₁ := by
  rw [labelQ_eq_pull, pull_of_not_mute _ not_mute_H₀old, ret₂_H₀old, Equiv.symm_apply_apply]
  exact rowX_b₁_H
theorem labelQ_s₀old : labelQ s₀old = γ₁ := by
  rw [labelQ_eq_pull, pull_of_not_mute _ not_mute_s₀old, ret₂_s₀old, Equiv.symm_apply_apply]
  exact rowX_b₁_s
theorem labelQ_fullCell (x : family₂.X) (hx : (family₂.cellX x).1 = Finset.univ)
    (h4 : (family₂.cellX x).2 ≠ 4) : labelQ (fullCell x hx) = family₂.rowX b₁X x := by
  rw [labelQ_eq_pull, pull_of_not_mute _ (not_mute_fullCell x hx h4), ret₂_fullCell,
    Equiv.symm_apply_apply]

theorem qL_of_ne {d : Cell D₂} (h : ¬ (d = H₀old ∨ d = s₀old)) : qL d = labelQ d := by
  unfold qL; rw [ite_eq_right h]
theorem qL_H₀old : qL H₀old = γ₀ := by unfold qL; rw [ite_eq_left (Or.inl rfl)]
theorem qL_s₀old : qL s₀old = γ₀ := by unfold qL; rw [ite_eq_left (Or.inr rfl)]
theorem qL_le_γ₁ (d : Cell D₂) : qL d ≤ γ₁ := by
  unfold qL; split_ifs
  · exact γ₀_le_γ₁
  · exact labelQ_le_γ₁ d
theorem qL_le_labelQ (d : Cell D₂) : qL d ≤ labelQ d := by
  unfold qL; split_ifs with h
  · rcases h with rfl | rfl
    · rw [labelQ_H₀old]; exact γ₀_le_γ₁
    · rw [labelQ_s₀old]; exact γ₀_le_γ₁
  · exact le_rfl

theorem fullCell_ne_old (x : family₂.X) (hx : (family₂.cellX x).1 = Finset.univ) :
    ¬ (fullCell x hx = H₀old ∨ fullCell x hx = s₀old) := by
  rintro (h | h)
  · exact castAdd_ne_fullCell _ x hx h.symm
  · exact castAdd_ne_fullCell _ x hx h.symm

theorem qL_fullCell (x : family₂.X) (hx : (family₂.cellX x).1 = Finset.univ)
    (h4 : (family₂.cellX x).2 ≠ 4) : qL (fullCell x hx) = family₂.rowX b₁X x := by
  rw [qL_of_ne (fullCell_ne_old x hx), labelQ_fullCell x hx h4]
theorem qL_U_H : qL U_H = γ₁ := (qL_fullCell H₀X rfl (by decide)).trans rowX_b₁_H
theorem qL_U_S : qL U_S = γ₁ := (qL_fullCell s₀X rfl (by decide)).trans rowX_b₁_s
theorem qL_A₁c : qL A₁c = η₁ := (qL_fullCell a₁X rfl (by decide)).trans rowX_b₁_a₁
theorem qL_A₂c : qL A₂c = γ₀ := (qL_fullCell a₂X rfl (by decide)).trans rowX_b₁_a₂
theorem qL_ub₁ : qL ub₁ = γ₁ := (qL_fullCell b₁X rfl (by decide)).trans rowX_b₁_b₁

/-- On the B face the labelling is input B's row. -/
theorem qL_of_B {d : Cell D₂} (hd : GradedLe (D₂.cell d) (({1, 2, 3} : Finset (Fin 4)), 3)) :
    qL d = labelQ d := by
  apply qL_of_ne
  rintro (h | h)
  · exact B_face_ne_old hd H₀X₀ rfl h
  · exact B_face_ne_old hd s₀X₀ rfl h

/-- **On the A face the labelling is the row of input A's cap `a₂`** (input A's specified
labelling). -/
theorem qL_castAdd (i : Cell C₀) :
    qL (Fin.castAdd (Fintype.card New₂) i) = pull a₂X (Fin.castAdd (Fintype.card New₂) i) := by
  rw [pull_of_not_mute _ (not_mute₂_castAdd i), ret₂_castAdd]
  change _ = family₂.rowX a₂X (family₂.e.symm (family₂.e (embX₀ (family₀.e.symm i))))
  rw [Equiv.symm_apply_apply]
  unfold qL
  split_ifs with h
  · rcases h with h | h
    · have h1 := congrArg ret₂ h
      rw [ret₂_castAdd, ret₂_H₀old] at h1
      have h2 : embX₀ (family₀.e.symm i) = H₀X := family₂.e.injective h1
      rw [h2]; exact rowX_a₂_H.symm
    · have h1 := congrArg ret₂ h
      rw [ret₂_castAdd, ret₂_s₀old] at h1
      have h2 : embX₀ (family₀.e.symm i) = s₀X := family₂.e.injective h1
      rw [h2]; exact rowX_a₂_s.symm
  · refine (labelQ_castAdd i).trans ?_
    change family₂.rowX b₁X (embX₀ (family₀.e.symm i)) = _
    rcases hw : family₀.e.symm i with c | H | s | a
    · rw [show embX₀ (.inl c) = .inl c from rfl, rowX_b₁_inl, rowX_a₂_inl]
    · exfalso; apply h; left
      unfold H₀old; rw [← Equiv.apply_symm_apply family₀.e i, hw, eq_H₀X₀]
    · exfalso; apply h; right
      unfold s₀old; rw [← Equiv.apply_symm_apply family₀.e i, hw, eq_s₀X₀]
    · rcases a₀_cases a with ha | ha <;> rw [ha]
      · rw [rowX_b₁_a₁, rowX_a₂_a₁]
      · rw [rowX_b₁_a₂, rowX_a₂_a₂]

end LabelValues

/-! ## Row values at the modified controllers -/

section RowValues

abbrev ω1j (j : ℕ) : Ordinal.{0} := Ordinal.omega0 * ((1 : ℕ) : Ordinal) + ((j : ℕ) : Ordinal)

theorem ω1j_lt_ω2 (a b : ℕ) : ω1j a < ω2 b :=
  calc ω1j a < Ordinal.omega0 * ((1 : ℕ) : Ordinal) + Ordinal.omega0 :=
        add_lt_add_right (Ordinal.natCast_lt_omega0 a) _
    _ = Ordinal.omega0 * ((2 : ℕ) : Ordinal) := by rw [← mul_add_one]; rfl
    _ ≤ ω2 b := le_self_add
theorem ω2_lt_ω2 {a b : ℕ} (h : a < b) : ω2 a < ω2 b := add_lt_add_right (Nat.cast_lt.mpr h) _
theorem ω2_le_ω2 {a b : ℕ} (h : a ≤ b) : ω2 a ≤ ω2 b := add_le_add_right (Nat.cast_le.mpr h) _
theorem fp_ω1j (j : ℕ) : finitePart (ω1j j) = j := finitePart_mul_add _ _
theorem fp_ω2 (j : ℕ) : finitePart (ω2 j) = j := finitePart_mul_add _ _
theorem v₀_num : v₀ = ofOrd (ω1j 1) := rfl
theorem η₁_num : η₁ = ofOrd (ω1j 3) := rfl
theorem γ₀_num' : γ₀ = ofOrd (ω1j 4) := rfl

theorem gTop_bot {K k : ℕ} (h : K < k) : gTop K k = ⊥ := gTop_of_gt h

/-! ### Cases below the controllers -/

theorem ne_of_ret_ne {d d' : Cell D₂} (h : ret₂ d ≠ ret₂ d') : d ≠ d' := fun e => h (congrArg _ e)

theorem ret_H₀_ne_s₀ : family₂.e H₀X ≠ family₂.e s₀X := fun h =>
  Sum.inl_ne_inr (Sum.inr.inj (family₂.e.injective h))
theorem ret_s₀_ne_H₀ : family₂.e s₀X ≠ family₂.e H₀X := fun h =>
  Sum.inr_ne_inl (Sum.inr.inj (family₂.e.injective h))

theorem s₀old_ne_H₀old : s₀old ≠ H₀old :=
  ne_of_ret_ne (by rw [ret₂_s₀old, ret₂_H₀old]; exact ret_s₀_ne_H₀)

/-- The cells below `U_H`: the old witness, the two new occurrences, or a proper cell of grade
one. -/
theorem vU_cases (d : Cell D₂) (hd : ¬ mute₂ d) (hg : D₂.grade d ≤ 1) :
    d = H₀old ∨ (ret₂ d = family₂.e H₀X ∧ d ≠ H₀old) ∨
    ∃ c : Prop3, c.gradeP ≤ 1 ∧ family₂.e.symm (ret₂ d) = .inl c := by
  by_cases h : ret₂ d = family₂.e H₀X
  · by_cases h' : d = H₀old
    · exact Or.inl h'
    · exact Or.inr (Or.inl ⟨h, h'⟩)
  · right; right
    rcases hw : family₂.e.symm (ret₂ d) with c | H | s | a
    · refine ⟨c, ?_, rfl⟩
      rw [grade_ret_eq hd, hw] at hg; exact hg
    · exfalso; apply h
      rw [← Equiv.apply_symm_apply family₂.e (ret₂ d), hw, eq_H₀X]
    · exfalso; rw [grade_ret_eq hd, hw] at hg; change (2 : ℕ) ≤ 1 at hg; omega
    · exfalso; rw [grade_ret_eq hd, hw] at hg; change (3 : ℕ) ≤ 1 at hg; omega

/-- The cells below `U_S`. -/
theorem vS_cases (d : Cell D₂) (hd : ¬ mute₂ d) (hg : D₂.grade d ≤ 2) :
    d = H₀old ∨ d = s₀old ∨
    ((ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X) ∧ ¬ (d = H₀old ∨ d = s₀old)) ∨
    ∃ c : Prop3, family₂.e.symm (ret₂ d) = .inl c := by
  by_cases h : ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X
  · by_cases h' : d = H₀old ∨ d = s₀old
    · rcases h' with h' | h'
      · exact Or.inl h'
      · exact Or.inr (Or.inl h')
    · exact Or.inr (Or.inr (Or.inl ⟨h, h'⟩))
  · right; right; right
    rcases hw : family₂.e.symm (ret₂ d) with c | H | s | a
    · exact ⟨c, rfl⟩
    · exfalso; apply h; left
      rw [← Equiv.apply_symm_apply family₂.e (ret₂ d), hw, eq_H₀X]
    · exfalso; apply h; right
      rw [← Equiv.apply_symm_apply family₂.e (ret₂ d), hw, eq_s₀X]
    · exfalso; rw [grade_ret_eq hd, hw] at hg; change (3 : ℕ) ≤ 2 at hg; omega

theorem ret_ne_of_inl' {d : Cell D₂} {c : Prop3} (hc : family₂.e.symm (ret₂ d) = .inl c)
    {x : family₂.X} (hx : (family₂.cellX x).1 = Finset.univ) : ret₂ d ≠ family₂.e x := by
  intro h
  rw [h, Equiv.symm_apply_apply] at hc
  rw [hc] at hx
  exact Prop3.scope_ne_univ c hx

/-! ### Values of the labelling -/

theorem qL_of_ret_H₀ {d : Cell D₂} (hd : ¬ mute₂ d) (h : ret₂ d = family₂.e H₀X)
    (hne : d ≠ H₀old) : qL d = γ₁ := by
  have hnot : ¬ (d = H₀old ∨ d = s₀old) := by
    rintro (h' | h')
    · exact hne h'
    · rw [h', ret₂_s₀old] at h; exact ret_s₀_ne_H₀ h
  rw [qL_of_ne hnot, labelQ_eq_pull, pull_of_not_mute _ hd, h, Equiv.symm_apply_apply]
  exact rowX_b₁_H
theorem qL_of_ret_s₀ {d : Cell D₂} (hd : ¬ mute₂ d) (h : ret₂ d = family₂.e s₀X)
    (hne : d ≠ s₀old) : qL d = γ₁ := by
  have hnot : ¬ (d = H₀old ∨ d = s₀old) := by
    rintro (h' | h')
    · rw [h', ret₂_H₀old] at h; exact ret_H₀_ne_s₀ h
    · exact hne h'
  rw [qL_of_ne hnot, labelQ_eq_pull, pull_of_not_mute _ hd, h, Equiv.symm_apply_apply]
  exact rowX_b₁_s
theorem qL_of_proper {d : Cell D₂} (hd : ¬ mute₂ d) {c : Prop3}
    (hc : family₂.e.symm (ret₂ d) = .inl c) : qL d = t₀.F c := by
  rw [qL_of_ne (by
      rintro (h' | h')
      · rw [h', ret₂_H₀old, Equiv.symm_apply_apply] at hc; cases hc
      · rw [h', ret₂_s₀old, Equiv.symm_apply_apply] at hc; cases hc),
    labelQ_eq_pull, pull_of_not_mute _ hd, hc]
  exact rowX_b₁_inl c

/-! ### Values of the grade-one row -/

theorem vU_of_new {d : Cell D₂} (h : ret₂ d = family₂.e H₀X ∧ d ≠ H₀old) : vU d = wSep := by
  unfold vU; rw [ite_eq_left h]
theorem vU_of_not_new {d : Cell D₂} (h : ¬ (ret₂ d = family₂.e H₀X ∧ d ≠ H₀old)) :
    vU d = pull H₀X d := by
  unfold vU; rw [ite_eq_right h]
theorem vU_H₀old : vU H₀old = H₀c.δ := by
  rw [vU_of_not_new (by rintro ⟨-, h⟩; exact h rfl), pull_of_not_mute _ not_mute_H₀old, ret₂_H₀old,
    Equiv.symm_apply_apply]
  exact rowX_H₀X_H₀X
theorem vU_of_proper {d : Cell D₂} (hd : ¬ mute₂ d) {c : Prop3} (hc1 : c.gradeP ≤ 1)
    (hc : family₂.e.symm (ret₂ d) = .inl c) : vU d = v₀ := by
  rw [vU_of_not_new (fun h => ret_ne_of_inl' hc rfl h.1), pull_of_not_mute _ hd, hc,
    family₂.rowX_H_inl _ c hc1]
  exact H₀c_G_v₀ hc1
theorem rows₂_U_H_eq' (d : D₂.below (D₂.cell U_H)) : rows₂.E U_H d = pull H₀X d.1 := by
  rw [rows₂_E_eq_pull not_mute_U_H, ret₂_U_H, Equiv.symm_apply_apply]
theorem vU_eq_rows₂ (d : D₂.below (D₂.cell U_H)) (h : ¬ (ret₂ d.1 = family₂.e H₀X ∧ d.1 ≠ H₀old)) :
    vU d.1 = rows₂.E U_H d := by
  rw [vU_of_not_new h, rows₂_U_H_eq']
theorem rows₂_le_vU (d : D₂.below (D₂.cell U_H)) : rows₂.E U_H d ≤ vU d.1 := by
  by_cases h : ret₂ d.1 = family₂.e H₀X ∧ d.1 ≠ H₀old
  · rw [vU_of_new h, rows₂_U_H_eq', pull_of_not_mute _ (not_mute_below_U_H d)]
    exact (rowX_H₀X_le _).trans δ_le_wSep
  · rw [vU_eq_rows₂ d h]
theorem vU_le_wSep (d : D₂.below (D₂.cell U_H)) : vU d.1 ≤ wSep := by
  by_cases h : ret₂ d.1 = family₂.e H₀X ∧ d.1 ≠ H₀old
  · rw [vU_of_new h]
  · rw [vU_of_not_new h, pull_of_not_mute _ (not_mute_below_U_H d)]
    exact (rowX_H₀X_le _).trans δ_le_wSep
theorem vU_eq_row₃ (d : D₂.below (D₂.cell U_H)) : vU d.1 = row₃ d := by
  by_cases h : d.1 = H₀new ∨ d.1 = U_H
  · rw [row₃_of_eq d h]
    apply vU_of_new
    rcases h with h | h
    · exact ⟨by rw [h]; exact ret₂_H₀new, by rw [h]; exact H₀old_ne_H₀new.symm⟩
    · exact ⟨by rw [h]; exact ret₂_U_H, by rw [h]; exact H₀old_ne_U_H.symm⟩
  · rw [row₃_of_ne d (fun h1 => h (Or.inl h1)) (fun h2 => h (Or.inr h2))]
    apply vU_eq_rows₂
    rintro ⟨h1, h2⟩
    rcases ret_H₀_cases (not_mute_below_U_H d) h1 with h3 | h3 | h3
    · exact h2 h3
    · exact h (Or.inl h3)
    · exact h (Or.inr h3)

/-! ### Values of the grade-two row -/

theorem vS_of_new {d : Cell D₂}
    (h : (ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X) ∧ ¬ (d = H₀old ∨ d = s₀old)) :
    vS d = γ₁ := by
  unfold vS; rw [ite_eq_left h]
theorem vS_of_not_new {d : Cell D₂}
    (h : ¬ ((ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X) ∧ ¬ (d = H₀old ∨ d = s₀old))) :
    vS d = pull s₀X d := by
  unfold vS; rw [ite_eq_right h]
theorem vS_H₀old : vS H₀old = s₀c.γ := by
  rw [vS_of_not_new (by rintro ⟨-, h⟩; exact h (Or.inl rfl)), pull_of_not_mute _ not_mute_H₀old,
    ret₂_H₀old, Equiv.symm_apply_apply]
  exact rowX_s₀_H
theorem vS_s₀old : vS s₀old = s₀c.γ := by
  rw [vS_of_not_new (by rintro ⟨-, h⟩; exact h (Or.inr rfl)), pull_of_not_mute _ not_mute_s₀old,
    ret₂_s₀old, Equiv.symm_apply_apply]
  exact rowX_s₀_s
theorem vS_of_proper {d : Cell D₂} (hd : ¬ mute₂ d) {c : Prop3}
    (hc : family₂.e.symm (ret₂ d) = .inl c) : vS d = s₀c.F c := by
  have hnot : ¬ ((ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X) ∧
      ¬ (d = H₀old ∨ d = s₀old)) := by
    rintro ⟨h, -⟩
    rcases h with h | h
    · exact ret_ne_of_inl' hc rfl h
    · exact ret_ne_of_inl' hc rfl h
  rw [vS_of_not_new hnot, pull_of_not_mute _ hd, hc]
  rfl
theorem rows₂_U_S_eq' (d : D₂.below (D₂.cell U_S)) : rows₂.E U_S d = pull s₀X d.1 := by
  rw [rows₂_E_eq_pull not_mute_U_S, ret₂_U_S, Equiv.symm_apply_apply]
theorem vS_eq_rows₂ (d : D₂.below (D₂.cell U_S))
    (h : ¬ ((ret₂ d.1 = family₂.e H₀X ∨ ret₂ d.1 = family₂.e s₀X) ∧
      ¬ (d.1 = H₀old ∨ d.1 = s₀old))) :
    vS d.1 = rows₂.E U_S d := by
  rw [vS_of_not_new h, rows₂_U_S_eq']
theorem pull_s₀_le (d : Cell D₂) : pull s₀X d ≤ s₀c.γ := by
  unfold pull; split_ifs
  · exact bot_le
  · exact rowX_s₀_le _
theorem rows₂_le_vS (d : D₂.below (D₂.cell U_S)) : rows₂.E U_S d ≤ vS d.1 := by
  by_cases h : (ret₂ d.1 = family₂.e H₀X ∨ ret₂ d.1 = family₂.e s₀X) ∧ ¬ (d.1 = H₀old ∨ d.1 = s₀old)
  · rw [vS_of_new h, rows₂_U_S_eq']; exact (pull_s₀_le _).trans s₀c_γ_le_γ₁
  · rw [vS_eq_rows₂ d h]
theorem vS_le_γ₁ (d : D₂.below (D₂.cell U_S)) : vS d.1 ≤ γ₁ := by
  by_cases h : (ret₂ d.1 = family₂.e H₀X ∨ ret₂ d.1 = family₂.e s₀X) ∧ ¬ (d.1 = H₀old ∨ d.1 = s₀old)
  · rw [vS_of_new h]
  · rw [vS_of_not_new h]; exact (pull_s₀_le _).trans s₀c_γ_le_γ₁

end RowValues

/-! ## The labelling respects the modified semantics -/

section Respect

/-- The A face: cells of scope inside `{0, 1, 2}`. -/
abbrev AFace (d : Cell D₂) : Prop := GradedLe (D₂.cell d) (({0, 1, 2} : Finset (Fin 4)), 3)
abbrev BFace (d : Cell D₂) : Prop := GradedLe (D₂.cell d) (({1, 2, 3} : Finset (Fin 4)), 3)

theorem scope_castAdd_sub (i : Cell C₀) :
    D₂.scope (Fin.castAdd (Fintype.card New₂) i) ⊆ ({0, 1, 2} : Finset (Fin 4)) := by
  rw [D₂_scope_castAdd]
  exact (Finset.image_subset_image (Finset.subset_univ _)).trans (by decide)
theorem aFace_castAdd (i : Cell C₀) : AFace (Fin.castAdd (Fintype.card New₂) i) :=
  ⟨scope_castAdd_sub i, by
    change D₂.grade _ ≤ 3; rw [D₂_grade_castAdd]
    exact (C₀.grade_le_card_scope i).trans ((Finset.card_le_univ _).trans (by simp))⟩
theorem aFace_of_below {Sig : Cell D₂} (h : AFace Sig) {d : Cell D₂}
    (hd : GradedLe (D₂.cell d) (D₂.cell Sig)) : AFace d := hd.trans h
theorem bFace_of_below {Sig : Cell D₂} (h : BFace Sig) {d : Cell D₂}
    (hd : GradedLe (D₂.cell d) (D₂.cell Sig)) : BFace d := hd.trans h
theorem exists_castAdd_of_A {d : Cell D₂} (h : AFace d) :
    ∃ i, Fin.castAdd (Fintype.card New₂) i = d :=
  old_of_A (sub_castSucc_of_not_last _ A_face_mem three_not_mem_A) ⟨d, h⟩
theorem aFace_ne_fullCell {d : Cell D₂} (h : AFace d) (x : family₂.X)
    (hx : (family₂.cellX x).1 = Finset.univ) : d ≠ fullCell x hx := by
  obtain ⟨i, rfl⟩ := exists_castAdd_of_A h
  exact castAdd_ne_fullCell i x hx
theorem qL_of_A {d : Cell D₂} (h : AFace d) : qL d = pull a₂X d := by
  obtain ⟨i, rfl⟩ := exists_castAdd_of_A h
  exact qL_castAdd i
theorem cell_a₂old : D₂.cell a₂old = (({0, 1, 2} : Finset (Fin 4)), 3) := by
  unfold a₂old; rw [cell_castAdd_X]
  exact Prod.ext (by decide) rfl
theorem not_mute_a₂old : ¬ mute₂ a₂old := not_mute₂_castAdd _
theorem rows₂_a₂old_eq (d : D₂.below (D₂.cell a₂old)) : rows₂.E a₂old d = pull a₂X d.1 := by
  rw [rows₂_E_eq_pull not_mute_a₂old, ret₂_a₂old, Equiv.symm_apply_apply]
theorem rows₂_ub₁_eq (d : D₂.below (D₂.cell ub₁)) : rows₂.E ub₁ d = labelQ d.1 := rows₂_ub₁ d

/-- Rows at face cells are unchanged. -/
theorem E₃_of_A {Sig : Cell D₂} (h : AFace Sig) (d : D₂.below (D₂.cell Sig)) :
    rows₃.E Sig d = rows₂.E Sig d :=
  E₃_of_ne (aFace_ne_fullCell h H₀X rfl) (aFace_ne_fullCell h s₀X rfl)
    (aFace_ne_fullCell h b₁X rfl) d
theorem E₃_of_B {Sig : Cell D₂} (h : BFace Sig) (d : D₂.below (D₂.cell Sig)) :
    rows₃.E Sig d = rows₂.E Sig d :=
  E₃_of_ne (B_face_ne_fullCell h H₀X rfl) (B_face_ne_fullCell h s₀X rfl)
    (B_face_ne_fullCell h b₁X rfl) d
theorem A₁c_ne_ub₁ : A₁c ≠ ub₁ :=
  ne_of_ret_ne (by
    rw [ret₂_A₁c, ret₂_ub₁]; intro h
    exact a₁_ne_b₁ (congrArg Subtype.val
      (Sum.inr.inj (Sum.inr.inj (Sum.inr.inj (family₂.e.injective h))))))
theorem A₂c_ne_ub₁ : A₂c ≠ ub₁ :=
  ne_of_ret_ne (by
    rw [ret₂_A₂c, ret₂_ub₁]; intro h
    exact a₂_ne_b₁ (congrArg Subtype.val
      (Sum.inr.inj (Sum.inr.inj (Sum.inr.inj (family₂.e.injective h))))))
theorem A₁c_ne_U_H : A₁c ≠ U_H := ne_of_cell_ne fun h => by
  rw [cell_A₁c, cell_U_H] at h; exact absurd (congrArg Prod.snd h) (by decide)
theorem A₁c_ne_U_S : A₁c ≠ U_S := ne_of_cell_ne fun h => by
  rw [cell_A₁c, cell_U_S] at h; exact absurd (congrArg Prod.snd h) (by decide)
theorem A₂c_ne_U_H : A₂c ≠ U_H := ne_of_cell_ne fun h => by
  rw [cell_A₂c, cell_U_H] at h; exact absurd (congrArg Prod.snd h) (by decide)
theorem A₂c_ne_U_S : A₂c ≠ U_S := ne_of_cell_ne fun h => by
  rw [cell_A₂c, cell_U_S] at h; exact absurd (congrArg Prod.snd h) (by decide)
theorem E₃_A₁c (d : D₂.below (D₂.cell A₁c)) : rows₃.E A₁c d = pull a₁X d.1 := by
  rw [rows₃_E, E₃_of_ne A₁c_ne_U_H A₁c_ne_U_S A₁c_ne_ub₁, rows₂_E_eq_pull not_mute_A₁c, ret₂_A₁c,
    Equiv.symm_apply_apply]
theorem E₃_A₂c (d : D₂.below (D₂.cell A₂c)) : rows₃.E A₂c d = pull a₂X d.1 := by
  rw [rows₃_E, E₃_of_ne A₂c_ne_U_H A₂c_ne_U_S A₂c_ne_ub₁, rows₂_E_eq_pull not_mute_A₂c, ret₂_A₂c,
    Equiv.symm_apply_apply]

theorem min_qL_η₁ {d : Cell D₂} (hd : ¬ mute₂ d) : min (qL d) η₁ = pull a₁X d := by
  rw [pull_of_not_mute _ hd]
  by_cases h : d = H₀old ∨ d = s₀old
  · unfold qL; rw [ite_eq_left h]
    rcases h with rfl | rfl
    · rw [ret₂_H₀old, Equiv.symm_apply_apply, rowX_a₁_H]; exact min_eq_right η₁_le_γ₀
    · rw [ret₂_s₀old, Equiv.symm_apply_apply, rowX_a₁_s]; exact min_eq_right η₁_le_γ₀
  · rw [qL_of_ne h, labelQ_eq_pull, pull_of_not_mute _ hd]; exact min_b₁_η₁ _
theorem min_qL_γ₀ {d : Cell D₂} (hd : ¬ mute₂ d) : min (qL d) γ₀ = pull a₂X d := by
  rw [pull_of_not_mute _ hd]
  by_cases h : d = H₀old ∨ d = s₀old
  · unfold qL; rw [ite_eq_left h]
    rcases h with rfl | rfl
    · rw [ret₂_H₀old, Equiv.symm_apply_apply, rowX_a₂_H]; exact min_self _
    · rw [ret₂_s₀old, Equiv.symm_apply_apply, rowX_a₂_s]; exact min_self _
  · rw [qL_of_ne h, labelQ_eq_pull, pull_of_not_mute _ hd]; exact min_b₁_γ₀ _

/-- **The clamp witness at the grade-one controller.** -/
theorem witness_qU : Witness (gTop 1) (clampShifter γ₀ (ω2 2) γ₁) :=
  Witness.clamp 1 (by rw [fp_ω2]; omega) (γ₀_vis.mono (by omega)) (γ₁_vis.mono (by omega))
    γ₀_le_γ₁ (ofOrd_ne_bot _) (ofOrd_ne_bot _)
/-- **The clamp witness at the grade-two controller.** -/
theorem witness_qS : Witness (gTop 2) (clampShifter γ₀ (ω2 3) γ₁) :=
  Witness.clamp 2 (by rw [fp_ω2]; omega) (γ₀_vis.mono (by omega)) (γ₁_vis.mono (by omega))
    γ₀_le_γ₁ (ofOrd_ne_bot _) (ofOrd_ne_bot _)

theorem clamp_γ₀_of_between {a : ExtOrd} {ξ : ℕ} (h1 : γ₀ ≤ a) (h2 : a < ofOrd (ω2 ξ)) :
    clampShifter γ₀ (ω2 ξ) γ₁ a = γ₀ := by
  rw [clampShifter_of_lt h2]; exact min_eq_right h1
theorem clamp_of_le_γ₀ {a : ExtOrd} {ξ : ℕ} (h1 : a ≤ γ₀) (h2 : a < ofOrd (ω2 ξ)) :
    clampShifter γ₀ (ω2 ξ) γ₁ a = a := by
  rw [clampShifter_of_lt h2]; exact min_eq_left h1
theorem v₀_lt_ω2 (j : ℕ) : v₀ < ofOrd (ω2 j) := ofOrd_lt_ofOrd.mpr (ω1j_lt_ω2 _ _)

/-- **The locality of the labelling at the grade-one controller.** -/
theorem qL_locality_U_H (hx : GradedLe (D₂.cell U_H) (Finset.univ, 3)) :
    TransformsTo (fun d : D₂.below (D₂.cell U_H) => D₂.grade d.1) (rows₃.E U_H)
      (fun d => min (qL (CellScheme.below.incl ⟨U_H, hx⟩ d).1) (qL U_H)) := by
  refine witness_qU.transformsTo fun d => ?_
  change min (qL d.1) (qL U_H) = _
  rw [rows₃_E, E₃_U_H, qL_U_H, gTop_of_le (K := 1) (k := D₂.grade d.1) (below_U_H_mem d).2,
    min_eq_left le_top]
  have hd := not_mute_below_U_H d
  rcases vU_cases d.1 hd (below_U_H_mem d).2 with h | h | ⟨c, hc1, hc⟩
  · rw [h, vU_H₀old, qL_H₀old, min_eq_left γ₀_le_γ₁, H₀c_δ_num,
      clamp_γ₀_of_between (H₀c_δ_num ▸ γ₀_le_H₀c_δ) (ofOrd_lt_ofOrd.mpr (ω2_lt_ω2 (by decide)))]
  · rw [vU_of_new h, qL_of_ret_H₀ hd h.1 h.2, min_self, wSep_num, clampShifter_of_ge le_rfl]
  · rw [vU_of_proper hd hc1 hc, qL_of_proper hd hc, t₀_F_v₀ hc1,
      min_eq_left (v₀_le_γ₀.trans γ₀_le_γ₁),
      clamp_of_le_γ₀ v₀_le_γ₀ (v₀_lt_ω2 2)]

/-- **The locality of the labelling at the grade-two controller.** -/
theorem qL_locality_U_S (hx : GradedLe (D₂.cell U_S) (Finset.univ, 3)) :
    TransformsTo (fun d : D₂.below (D₂.cell U_S) => D₂.grade d.1) (rows₃.E U_S)
      (fun d => min (qL (CellScheme.below.incl ⟨U_S, hx⟩ d).1) (qL U_S)) := by
  refine witness_qS.transformsTo fun d => ?_
  change min (qL d.1) (qL U_S) = _
  rw [rows₃_E, E₃_U_S, qL_U_S, gTop_of_le (K := 2) (k := D₂.grade d.1) (below_U_S_mem d).2,
    min_eq_left le_top]
  have hd := not_mute_below_U_S d
  have hγ : s₀c.γ < ofOrd (ω2 3) := by
    rw [s₀c_γ_num]; exact ofOrd_lt_ofOrd.mpr (ω2_lt_ω2 (by decide))
  rcases vS_cases d.1 hd (below_U_S_mem d).2 with h | h | h | ⟨c, hc⟩
  · rw [h, vS_H₀old, qL_H₀old, min_eq_left γ₀_le_γ₁, clamp_γ₀_of_between γ₀_le_s₀c_γ hγ]
  · rw [h, vS_s₀old, qL_s₀old, min_eq_left γ₀_le_γ₁, clamp_γ₀_of_between γ₀_le_s₀c_γ hγ]
  · rw [vS_of_new h, clampShifter_of_ge (a := γ₁) (le_of_eq γ₁_num.symm)]
    rcases h.1 with h1 | h1
    · rw [qL_of_ret_H₀ hd h1 (fun e => h.2 (Or.inl e)), min_self]
    · rw [qL_of_ret_s₀ hd h1 (fun e => h.2 (Or.inr e)), min_self]
  · rw [vS_of_proper hd hc, qL_of_proper hd hc]
    by_cases hc1 : c.gradeP ≤ 1
    · rw [s₀c_F_v₀ hc1, t₀_F_v₀ hc1, min_eq_left (v₀_le_γ₀.trans γ₀_le_γ₁),
        clamp_of_le_γ₀ v₀_le_γ₀ (v₀_lt_ω2 3)]
    · have hc2 : c.gradeP = 2 := by have := c.gradeP_le_two; omega
      rw [s₀c_F_bot hc2, t₀_F_bot hc2, min_eq_left bot_le, clampShifter_of_lt (bot_lt_ofOrd _),
        min_eq_left bot_le]

theorem qL_of_eq {d : Cell D₂} (h : d = H₀old ∨ d = s₀old) : qL d = γ₀ := by
  unfold qL; rw [ite_eq_left h]

/-- **The labelling respects the modified semantics on the full grade-three lower set.** -/
theorem qL_respects : RespectsSemanticsBelow rows₃ (Finset.univ, 3) (fun d => qL d.1) where
  orderly d := by
    change qL d.1 = extVisibilityReplace (qL d.1) (D₂.grade d.1) (D₂.grade d.1)
    by_cases h : d.1 = H₀old ∨ d.1 = s₀old
    · rw [qL_of_eq h]; exact (γ₀_vis.mono d.2.2).symm
    · rw [qL_of_ne h]; exact Q.respects.orderly d.1
  locality := by
    intro Sig
    obtain ⟨x, hx⟩ := Sig
    have hnm : ¬ mute₂ x := not_mute₂_of_low le_rfl ⟨x, hx⟩
    rcases cell_cases x hnm with ⟨i, rfl⟩ | hB | rfl | rfl | rfl | rfl | rfl
    · -- the A face: input A's own locality (the row of its cap)
      have hA : AFace (Fin.castAdd (Fintype.card New₂) i) := aFace_castAdd i
      have hmem : GradedLe (D₂.cell (Fin.castAdd (Fintype.card New₂) i)) (D₂.cell a₂old) := by
        rw [cell_a₂old]; exact hA
      have key := (rows₂_isConsistent a₂old).locality ⟨_, hmem⟩
      refine transformsTo_congr rfl ?_ ?_ key
      · funext d; exact (E₃_of_A hA d).symm
      · funext d
        change min (rows₂.E a₂old ⟨d.1, _⟩) (rows₂.E a₂old ⟨_, hmem⟩) = min (qL d.1) (qL _)
        erw [rows₂_a₂old_eq, rows₂_a₂old_eq]
        rw [qL_of_A hA, qL_of_A (aFace_of_below hA d.2)]
    · -- the B face: input B's own locality (the row of its cap)
      have key := (rows₂_isConsistent ub₁).locality ⟨x, below_ub₁ hnm⟩
      refine transformsTo_congr rfl ?_ ?_ key
      · funext d; exact (E₃_of_B hB d).symm
      · funext d
        change min (rows₂.E ub₁ ⟨d.1, _⟩) (rows₂.E ub₁ ⟨x, _⟩) = min (qL d.1) (qL x)
        erw [rows₂_ub₁_eq, rows₂_ub₁_eq]
        rw [qL_of_B hB, qL_of_B (bFace_of_below hB d.2)]
    · exact qL_locality_U_H hx
    · exact qL_locality_U_S hx
    · -- the copy of `a₁`: the target is the source
      refine transformsTo_congr rfl rfl ?_ (TransformsTo.refl _)
      funext d
      change rows₃.E A₁c d = min (qL d.1) (qL A₁c)
      rw [E₃_A₁c d, qL_A₁c, min_qL_η₁ (hmute_below₂ A₁c d.1 not_mute_A₁c d.2)]
    · -- the copy of `a₂`: the target is the source
      refine transformsTo_congr rfl rfl ?_ (TransformsTo.refl _)
      funext d
      change rows₃.E A₂c d = min (qL d.1) (qL A₂c)
      rw [E₃_A₂c d, qL_A₂c, min_qL_γ₀ (hmute_below₂ A₂c d.1 not_mute_A₂c d.2)]
    · -- the copy of `b₁`: its row is the labelling
      refine transformsTo_congr rfl rfl ?_ (TransformsTo.refl _)
      funext d
      change rows₃.E ub₁ d = min (qL d.1) (qL ub₁)
      rw [rows₃_E, E₃_ub₁, qL_ub₁, min_eq_left (qL_le_γ₁ _)]
  availability := by
    intro Sig Xi₀ hs hg
    obtain ⟨Xi, hcell, hle⟩ := Q.respects.availability Sig.1 Xi₀.1 hs hg
    change D₂.cell Xi = D₂.cell Xi₀.1 at hcell
    refine ⟨⟨Xi, by rw [hcell]; exact Xi₀.2⟩, hcell, ?_⟩
    change qL Sig.1 ≤ qL Xi
    by_cases hXi : Xi = H₀old ∨ Xi = s₀old
    · rw [qL_of_eq hXi]
      have hA : AFace Sig.1 := by
        refine ⟨?_, Sig.2.2⟩
        refine hs.trans ?_
        change (D₂.cell Xi₀.1).1 ⊆ _
        rw [← hcell]
        rcases hXi with rfl | rfl
        · exact scope_castAdd_sub _
        · exact scope_castAdd_sub _
      rw [qL_of_A hA, pull_of_not_mute _ (not_mute₂_of_low le_rfl Sig)]
      exact rowX_a₂_le _
    · rw [qL_of_ne hXi]
      exact (qL_le_labelQ _).trans hle

end Respect

/-! ## Consistency of the modified semantics -/

section Consistency

theorem rows₃_E_mute {Sig : Cell D₂} (h : mute₂ Sig) (d : D₂.below (D₂.cell Sig)) :
    rows₃.E Sig d = ⊥ := by
  rw [rows₃_E, E₃_of_ne (fun e => not_mute_U_H (e ▸ h)) (fun e => not_mute_U_S (e ▸ h))
    (fun e => not_mute_ub₁ (e ▸ h))]
  exact Semantics.pullback_E_of_mute h d

theorem consistent_mute {Sig : Cell D₂} (h : mute₂ Sig) :
    RespectsSemanticsBelow rows₃ (D₂.cell Sig) (rows₃.E Sig) where
  orderly := rows₃.orderly Sig
  locality Sig' := by
    refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
    funext d; rw [rows₃_E_mute h, rows₃_E_mute h, min_self]
  availability Sig' Xi₀ _ _ := ⟨Xi₀, rfl, by rw [rows₃_E_mute h, rows₃_E_mute h]⟩

theorem consistent_unchanged {Sig : Cell D₂}
    (h : ∀ Sig' : D₂.below (D₂.cell Sig), rows₃.E Sig'.1 = rows₂.E Sig'.1) :
    RespectsSemanticsBelow rows₃ (D₂.cell Sig) (rows₃.E Sig) := by
  have h0 : rows₃.E Sig = rows₂.E Sig := h ⟨Sig, GradedLe.refl _⟩
  rw [h0]
  exact (rows₂_isConsistent Sig).congr_sem h

theorem consistent_A {Sig : Cell D₂} (hA : AFace Sig) :
    RespectsSemanticsBelow rows₃ (D₂.cell Sig) (rows₃.E Sig) :=
  consistent_unchanged fun Sig' => funext (E₃_of_A (aFace_of_below hA Sig'.2))
theorem consistent_B {Sig : Cell D₂} (hB : BFace Sig) :
    RespectsSemanticsBelow rows₃ (D₂.cell Sig) (rows₃.E Sig) :=
  consistent_unchanged fun Sig' => funext (E₃_of_B (bFace_of_below hB Sig'.2))

theorem consistent_ub₁ : RespectsSemanticsBelow rows₃ (D₂.cell ub₁) (rows₃.E ub₁) := by
  rw [show rows₃.E ub₁ = fun d => qL d.1 from funext E₃_ub₁]
  exact respects_of_cell_eq cell_ub₁.symm qL_respects

/-! ### Scopes of the new occurrences -/

theorem scope_H₀new : D₂.scope H₀new = {1, 2, 3} := by
  apply fold_univ_of_B _ (D₂.scope_mem_plan _) (zero_not_mem_scope_copyB _)
  have h := cell_copyB (family₁.e H₀X₁)
  rw [Family.cell_e] at h
  exact (congrArg Prod.fst h).symm
theorem scope_s₀new : D₂.scope s₀new = {1, 2, 3} := by
  apply fold_univ_of_B _ (D₂.scope_mem_plan _) (zero_not_mem_scope_copyB _)
  have h := cell_copyB (family₁.e s₀X₁)
  rw [Family.cell_e] at h
  exact (congrArg Prod.fst h).symm
theorem scope_fullCell (x : family₂.X) (hx : (family₂.cellX x).1 = Finset.univ) :
    D₂.scope (fullCell x hx) = Finset.univ := congrArg Prod.fst (cell_fullCell x hx)
theorem bFace_H₀new : BFace H₀new := copyB_mem _
theorem bFace_s₀new : BFace s₀new := copyB_mem _

theorem eq_H₀old_of_A {d : Cell D₂} (hA : AFace d) (h : ret₂ d = family₂.e H₀X) : d = H₀old := by
  obtain ⟨i, rfl⟩ := exists_castAdd_of_A hA
  rw [ret₂_castAdd] at h
  have h1 : family₀.e.symm i = H₀X₀ := embX₀_eq_H₀X (family₂.e.injective h)
  unfold H₀old; rw [← h1, Equiv.apply_symm_apply]
theorem eq_s₀old_of_A {d : Cell D₂} (hA : AFace d) (h : ret₂ d = family₂.e s₀X) : d = s₀old := by
  obtain ⟨i, rfl⟩ := exists_castAdd_of_A hA
  rw [ret₂_castAdd] at h
  have h1 : family₀.e.symm i = s₀X₀ := embX₀_eq_s₀X (family₂.e.injective h)
  unfold s₀old; rw [← h1, Equiv.apply_symm_apply]

theorem not_new_of_A {d : Cell D₂} (hA : AFace d) : ¬ (ret₂ d = family₂.e H₀X ∧ d ≠ H₀old) :=
  fun h => h.2 (eq_H₀old_of_A hA h.1)
theorem not_newS_of_A {d : Cell D₂} (hA : AFace d) :
    ¬ ((ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X) ∧ ¬ (d = H₀old ∨ d = s₀old)) := by
  rintro ⟨h, h'⟩
  rcases h with h | h
  · exact h' (Or.inl (eq_H₀old_of_A hA h))
  · exact h' (Or.inr (eq_s₀old_of_A hA h))

/-- A cell of grade one whose scope contains the fresh face retracts to the level-one witness. -/
theorem ret_eq_H₀X_of_full {d : Cell D₂} (hd : ¬ mute₂ d)
    (h3 : ({1, 2, 3} : Finset (Fin 4)) ⊆ D₂.scope d) (hg : D₂.grade d = 1) :
    ret₂ d = family₂.e H₀X := by
  have hsc : (family₂.cellX (family₂.e.symm (ret₂ d))).1 = Finset.univ := by
    rw [← Family.scope_eq, scope_ret₂ d hd]
    apply Finset.univ_subset_iff.mp
    rw [← image_fold_one_two_three]; exact Finset.image_subset_image h3
  rw [grade_ret_eq hd] at hg
  rw [← Equiv.apply_symm_apply family₂.e (ret₂ d)]
  rcases hw : family₂.e.symm (ret₂ d) with c | H | s | a
  · exfalso; rw [hw] at hsc; exact Prop3.scope_ne_univ c hsc
  · rw [eq_H₀X H]
  · exfalso; rw [hw] at hg; change (2 : ℕ) = 1 at hg; omega
  · exfalso; rw [hw] at hg; change (3 : ℕ) = 1 at hg; omega
theorem ret_eq_s₀X_of_full {d : Cell D₂} (hd : ¬ mute₂ d)
    (h3 : ({1, 2, 3} : Finset (Fin 4)) ⊆ D₂.scope d) (hg : D₂.grade d = 2) :
    ret₂ d = family₂.e s₀X := by
  have hsc : (family₂.cellX (family₂.e.symm (ret₂ d))).1 = Finset.univ := by
    rw [← Family.scope_eq, scope_ret₂ d hd]
    apply Finset.univ_subset_iff.mp
    rw [← image_fold_one_two_three]; exact Finset.image_subset_image h3
  rw [grade_ret_eq hd] at hg
  rw [← Equiv.apply_symm_apply family₂.e (ret₂ d)]
  rcases hw : family₂.e.symm (ret₂ d) with c | H | s | a
  · exfalso; rw [hw] at hsc; exact Prop3.scope_ne_univ c hsc
  · exfalso; rw [hw] at hg; change (1 : ℕ) = 2 at hg; omega
  · rw [eq_s₀X s]
  · exfalso; rw [hw] at hg; change (3 : ℕ) = 2 at hg; omega

theorem three_mem_of_new {d : Cell D₂} (hd : ¬ mute₂ d) (h : ret₂ d = family₂.e H₀X ∧ d ≠ H₀old) :
    ({1, 2, 3} : Finset (Fin 4)) ⊆ D₂.scope d := by
  rcases ret_H₀_cases hd h.1 with h' | h' | h'
  · exact absurd h' h.2
  · rw [h', scope_H₀new]
  · rw [h']; intro i _; change i ∈ (D₂.cell U_H).1; rw [cell_U_H]; exact Finset.mem_univ i
theorem three_mem_of_newS {d : Cell D₂} (hd : ¬ mute₂ d)
    (h : (ret₂ d = family₂.e H₀X ∨ ret₂ d = family₂.e s₀X) ∧ ¬ (d = H₀old ∨ d = s₀old)) :
    ({1, 2, 3} : Finset (Fin 4)) ⊆ D₂.scope d := by
  rcases h.1 with h1 | h1
  · exact three_mem_of_new hd ⟨h1, fun e => h.2 (Or.inl e)⟩
  · rcases ret_s₀_cases hd h1 with h' | h' | h'
    · exact absurd (Or.inr h') h.2
    · rw [h', scope_s₀new]
    · rw [h']; intro i _; change i ∈ (D₂.cell U_S).1; rw [cell_U_S]; exact Finset.mem_univ i
theorem not_old_of_three {d : Cell D₂} (h : ({1, 2, 3} : Finset (Fin 4)) ⊆ D₂.scope d) :
    ¬ (d = H₀old ∨ d = s₀old) := by
  rintro (rfl | rfl)
  · exact three_not_mem_scope_castAdd _ (h (by decide))
  · exact three_not_mem_scope_castAdd _ (h (by decide))

/-! ### The grade-one controller -/

theorem ne_full_of_proper {x : Cell D₂} {c : Prop3} (hc : family₂.e.symm (ret₂ x) = .inl c)
    (y : family₂.X) (hy : (family₂.cellX y).1 = Finset.univ) : x ≠ fullCell y hy :=
  ne_of_ret_ne (by rw [ret₂_fullCell]; exact ret_ne_of_inl' hc hy)
theorem E₃_of_proper {x : Cell D₂} {c : Prop3} (hc : family₂.e.symm (ret₂ x) = .inl c)
    (d : D₂.below (D₂.cell x)) : rows₃.E x d = rows₂.E x d :=
  E₃_of_ne (ne_full_of_proper hc H₀X rfl) (ne_full_of_proper hc s₀X rfl)
    (ne_full_of_proper hc b₁X rfl) d

theorem consistent_U_H : RespectsSemanticsBelow rows₃ (D₂.cell U_H) (rows₃.E U_H) := by
  rw [show rows₃.E U_H = fun d => vU d.1 from funext E₃_U_H]
  refine ⟨fun d => (vU_selfVis d).symm, ?_, ?_⟩
  · intro Sig'
    obtain ⟨x, hx⟩ := Sig'
    have hnm := not_mute_below_U_H ⟨x, hx⟩
    rcases vU_cases x hnm (below_U_H_mem ⟨x, hx⟩).2 with rfl | ⟨h1, h2⟩ | ⟨c, -, hc⟩
    · have key := (rows₂_isConsistent U_H).locality ⟨H₀old, hx⟩
      refine transformsTo_congr rfl ?_ ?_ key
      · funext d; exact (E₃_of_A (aFace_castAdd _) d).symm
      · funext d
        rw [vU_eq_rows₂ (CellScheme.below.incl ⟨H₀old, hx⟩ d)
            (not_new_of_A (aFace_of_below (aFace_castAdd _) d.2)),
          vU_eq_rows₂ ⟨H₀old, hx⟩ (not_new_of_A (aFace_castAdd _))]
    · rcases ret_H₀_cases hnm h1 with rfl | rfl | rfl
      · exact absurd rfl h2
      · have key := locality_H₀new
        refine transformsTo_congr rfl ?_ ?_ key
        · funext d; exact (E₃_of_B bFace_H₀new d).symm
        · funext d
          rw [vU_eq_row₃ (CellScheme.below.incl ⟨H₀new, hx⟩ d), vU_eq_row₃ ⟨H₀new, hx⟩]
      · refine transformsTo_congr rfl (funext fun d => (E₃_U_H d).symm) ?_
          (TransformsTo.refl fun d : D₂.below (D₂.cell U_H) => vU d.1)
        funext d
        change vU d.1 = min (vU d.1) (vU U_H)
        rw [vU_of_new ⟨ret₂_U_H, H₀old_ne_U_H.symm⟩, min_eq_left (vU_le_wSep d)]
    · have key := (rows₂_isConsistent U_H).locality ⟨x, hx⟩
      refine transformsTo_congr rfl ?_ ?_ key
      · funext d; exact (E₃_of_proper hc d).symm
      · funext d
        rw [vU_eq_rows₂ (CellScheme.below.incl ⟨x, hx⟩ d)
            (fun h => ret_ne_full_of_below hnm (not_mute_below_U_H _) d.2 hc rfl h.1),
          vU_eq_rows₂ ⟨x, hx⟩ (fun h => ret_ne_of_inl' hc rfl h.1)]
  · intro Sig' Xi₀ hs hg
    by_cases hnew : ret₂ Sig'.1 = family₂.e H₀X ∧ Sig'.1 ≠ H₀old
    · refine ⟨Xi₀, rfl, ?_⟩
      have h3 : ({1, 2, 3} : Finset (Fin 4)) ⊆ D₂.scope Xi₀.1 :=
        (three_mem_of_new (not_mute_below_U_H Sig') hnew).trans hs
      have hg1 : D₂.grade Xi₀.1 = 1 := by
        rw [← hg]; exact grade_of_ret_H₀ (not_mute_below_U_H Sig') hnew.1
      rw [vU_of_new hnew, vU_of_new ⟨ret_eq_H₀X_of_full (not_mute_below_U_H Xi₀) h3 hg1,
        fun e => not_old_of_three h3 (Or.inl e)⟩]
    · obtain ⟨Xi, hc, hle⟩ := (rows₂_isConsistent U_H).availability Sig' Xi₀ hs hg
      refine ⟨Xi, hc, ?_⟩
      rw [vU_eq_rows₂ Sig' hnew]
      exact hle.trans (rows₂_le_vU Xi)

/-! ### The grade-two controller -/

theorem witness_raise2 :
    Witness (gTop 1) (raiseShifter (raiseShifter id (ω1j 2) (ofOrd (ω2 2))) (ω2 2) γ₁) :=
  ((witness_id 1).raise 1 (fun _ hk => gTop_bot hk) (by rw [fp_ω1j]; omega)
    (selfVis_ofOrd_iff.mpr (by rw [fp_ω2]; omega))).raise 1 (fun _ hk => gTop_bot hk)
    (by rw [fp_ω2]; omega) (γ₁_vis.mono (by omega))
theorem witness_raise_H : Witness (gTop 1) (raiseShifter id (ω1j 2) γ₁) :=
  (witness_id 1).raise 1 (fun _ hk => gTop_bot hk) (by rw [fp_ω1j]; omega) (γ₁_vis.mono (by omega))
theorem witness_raise_s : Witness (gTop 2) (raiseShifter id (ω1j 3) γ₁) :=
  (witness_id 2).raise 2 (fun _ hk => gTop_bot hk) (by rw [fp_ω1j]; omega) (γ₁_vis.mono (by omega))

theorem below_U_H_of_U_S (d : D₂.below (D₂.cell U_H)) : GradedLe (D₂.cell d.1) (D₂.cell U_S) := by
  rw [cell_U_S]; exact ⟨Finset.subset_univ _, (below_U_H_mem d).2.trans (by decide)⟩
theorem vS_U_H : vS U_H = γ₁ := vS_of_new ⟨Or.inl ret₂_U_H, fullCell_ne_old H₀X rfl⟩
theorem vS_H₀new : vS H₀new = γ₁ := by
  apply vS_of_new
  refine ⟨Or.inl ret₂_H₀new, ?_⟩
  rintro (h | h)
  · exact H₀old_ne_H₀new h.symm
  · exact castAdd_ne_copyB s₀X₀ rfl _ h.symm
theorem vS_s₀new : vS s₀new = γ₁ := by
  apply vS_of_new
  refine ⟨Or.inr ret₂_s₀new, ?_⟩
  rintro (h | h)
  · exact castAdd_ne_copyB H₀X₀ rfl _ h.symm
  · exact s₀old_ne_s₀new h.symm
theorem ω2_two_le_γ₁ : ofOrd (ω2 2) ≤ γ₁ := by
  rw [γ₁_num]; exact ofOrd_le_ofOrd.mpr (ω2_le_ω2 (by decide))
theorem ω2_one_le_γ₁ : ofOrd (ω2 1) ≤ γ₁ := by
  rw [γ₁_num]; exact ofOrd_le_ofOrd.mpr (ω2_le_ω2 (by decide))
theorem vS_of_newH {d : Cell D₂} (h : ret₂ d = family₂.e H₀X ∧ d ≠ H₀old) : vS d = γ₁ :=
  vS_of_new ⟨Or.inl h.1, by
    rintro (e | e)
    · exact h.2 e
    · rw [e, ret₂_s₀old] at h; exact ret_s₀_ne_H₀ h.1⟩

/-- The row of `U_H` transforms to the row of `U_S` (the raised value propagates). -/
theorem locality_U_S_U_H (hx : GradedLe (D₂.cell U_H) (D₂.cell U_S)) :
    TransformsTo (fun d : D₂.below (D₂.cell U_H) => D₂.grade d.1) (rows₃.E U_H)
      (fun d => min (vS (CellScheme.below.incl ⟨U_H, hx⟩ d).1) (vS U_H)) := by
  refine witness_raise2.transformsTo fun d => ?_
  change min (vS d.1) (vS U_H) = _
  have hd := not_mute_below_U_H d
  rw [rows₃_E, E₃_U_H, vS_U_H, gTop_of_le (K := 1) (k := D₂.grade d.1) (below_U_H_mem d).2,
    min_eq_left le_top]
  rcases vU_cases d.1 hd (below_U_H_mem d).2 with h | h | ⟨c, hc1, hc⟩
  · rw [h, vU_H₀old, vS_H₀old, min_eq_left s₀c_γ_le_γ₁, H₀c_δ_num, s₀c_γ_num,
      raiseShifter_of_lt (ofOrd_lt_ofOrd.mpr (ω2_lt_ω2 (by decide))),
      raiseShifter_of_ge (ofOrd_le_ofOrd.mpr (ω1j_lt_ω2 2 1).le) (ofOrd_ne_bot _)]
    change ofOrd (ω2 2) = max (ofOrd (ω2 1)) (ofOrd (ω2 2))
    rw [max_eq_right (ofOrd_le_ofOrd.mpr (ω2_le_ω2 (by decide)))]
  · rw [vU_of_new h, vS_of_newH h, min_self, wSep_num]
    have hne : raiseShifter id (ω1j 2) (ofOrd (ω2 2)) (ofOrd (ω2 2)) ≠ ⊥ := fun hb =>
      not_ofOrd_le_bot _ (hb ▸ le_raiseShifter id (ω1j 2) (ofOrd (ω2 2)) (ofOrd (ω2 2)))
    rw [raiseShifter_of_ge le_rfl hne,
      raiseShifter_of_ge (ofOrd_le_ofOrd.mpr (ω1j_lt_ω2 2 2).le) (ofOrd_ne_bot _)]
    change γ₁ = max (max (ofOrd (ω2 2)) (ofOrd (ω2 2))) γ₁
    rw [max_self, max_eq_right ω2_two_le_γ₁]
  · rw [vU_of_proper hd hc1 hc, vS_of_proper hd hc, s₀c_F_v₀ hc1,
      min_eq_left (v₀_le_γ₀.trans γ₀_le_γ₁), v₀_num,
      raiseShifter_of_lt (ofOrd_lt_ofOrd.mpr (ω1j_lt_ω2 1 2)),
      raiseShifter_of_lt (ofOrd_lt_ofOrd.mpr (add_lt_add_right (Nat.cast_lt.mpr (by decide)) _))]
    rfl

theorem rows₂_H₀new_eq' (d : D₂.below (D₂.cell H₀new)) :
    rows₂.E H₀new d = family₂.rowX H₀X (family₂.e.symm (ret₂ d.1)) := rows₂_H₀new_eq d

/-- The copy's row transforms to the row of `U_S`. -/
theorem locality_U_S_H₀new (hx : GradedLe (D₂.cell H₀new) (D₂.cell U_S)) :
    TransformsTo (fun d : D₂.below (D₂.cell H₀new) => D₂.grade d.1) (rows₃.E H₀new)
      (fun d => min (vS (CellScheme.below.incl ⟨H₀new, hx⟩ d).1) (vS H₀new)) := by
  refine witness_raise_H.transformsTo fun d => ?_
  change min (vS d.1) (vS H₀new) = _
  have hd : ¬ mute₂ d.1 := hmute_below₂ H₀new d.1 not_mute_H₀new d.2
  rw [E₃_of_B bFace_H₀new, rows₂_H₀new_eq', vS_H₀new,
    gTop_of_le (K := 1) (k := D₂.grade d.1) (below_H₀new_mem d).2, min_eq_left le_top]
  rcases below_H₀new_cases d with h | ⟨c, hc1, hc⟩
  · rw [h, ret₂_H₀new, Equiv.symm_apply_apply, rowX_H₀X_H₀X, vS_H₀new, min_self, H₀c_δ_num,
      raiseShifter_of_ge (ofOrd_le_ofOrd.mpr (ω1j_lt_ω2 2 1).le) (ofOrd_ne_bot _)]
    change γ₁ = max (ofOrd (ω2 1)) γ₁
    rw [max_eq_right ω2_one_le_γ₁]
  · rw [hc, family₂.rowX_H_inl _ c hc1, H₀c_G_v₀ hc1, vS_of_proper hd hc, s₀c_F_v₀ hc1,
      min_eq_left (v₀_le_γ₀.trans γ₀_le_γ₁), v₀_num,
      raiseShifter_of_lt (ofOrd_lt_ofOrd.mpr (add_lt_add_right (Nat.cast_lt.mpr (by decide)) _))]
    rfl

theorem below_s₀new_mem (d : D₂.below (D₂.cell s₀new)) :
    GradedLe (D₂.cell d.1) (({1, 2, 3} : Finset (Fin 4)), 2) :=
  ⟨d.2.1.trans (copyB_mem _).1, d.2.2.trans grade_s₀new.le⟩

/-- A cell below the copy of `s₀` is that copy, the copy of `H₀`, or a proper cell. -/
theorem below_s₀new_cases (d : D₂.below (D₂.cell s₀new)) :
    d.1 = s₀new ∨ d.1 = H₀new ∨ ∃ c : Prop3, family₂.e.symm (ret₂ d.1) = .inl c := by
  have hr := ret₂_eq_emb₁_retB zero_not_mem_B ⟨d.1, below_s₀new_mem d⟩
  have hcell := cell_retB zero_not_mem_B ⟨d.1, below_s₀new_mem d⟩
  have h2 : C₁.grade (retB d.1) = D₂.grade d.1 := congrArg Prod.snd hcell
  have h3 : D₂.grade d.1 ≤ 2 := (below_s₀new_mem d).2
  rcases img_cases (family₁.e.symm (retB d.1)) with ⟨c, hc⟩ | hc | hc | hc
  · right; right
    refine ⟨c, ?_⟩
    rw [hr]
    change family₂.e.symm (family₂.e (embX₁ (family₁.e.symm (retB d.1)))) = _
    rw [Equiv.symm_apply_apply, hc]; rfl
  · right; left
    have h1 : retB d.1 = family₁.e H₀X₁ := by rw [← hc, Equiv.apply_symm_apply]
    have := retB_inj zero_not_mem_B
      ⟨d.1, (below_s₀new_mem d).trans ⟨Finset.Subset.refl _, by decide⟩⟩
      ⟨H₀new, ⟨(copyB_mem _).1, grade_H₀new.le.trans (by decide)⟩⟩ (h1.trans (retB_copyB _).symm)
    exact congrArg Subtype.val this
  · left
    have h1 : retB d.1 = family₁.e s₀X₁ := by rw [← hc, Equiv.apply_symm_apply]
    have := retB_inj zero_not_mem_B
      ⟨d.1, (below_s₀new_mem d).trans ⟨Finset.Subset.refl _, by decide⟩⟩
      ⟨s₀new, ⟨(copyB_mem _).1, grade_s₀new.le.trans (by decide)⟩⟩ (h1.trans (retB_copyB _).symm)
    exact congrArg Subtype.val this
  · exfalso
    have h1 : C₁.grade (retB d.1) = 3 := by rw [Family.grade_eq, hc]; rfl
    omega

theorem rows₂_s₀new_eq (d : D₂.below (D₂.cell s₀new)) :
    rows₂.E s₀new d = family₂.rowX s₀X (family₂.e.symm (ret₂ d.1)) := by
  refine (rows₂_E_of_not_mute (not_mute_copyB _) d).trans ?_
  change family₂.rowX (family₂.e.symm (ret₂ s₀new)) (family₂.e.symm (ret₂ d.1)) = _
  rw [ret₂_s₀new, Equiv.symm_apply_apply]

/-- The copy of `s₀`'s row transforms to the row of `U_S`. -/
theorem locality_U_S_s₀new (hx : GradedLe (D₂.cell s₀new) (D₂.cell U_S)) :
    TransformsTo (fun d : D₂.below (D₂.cell s₀new) => D₂.grade d.1) (rows₃.E s₀new)
      (fun d => min (vS (CellScheme.below.incl ⟨s₀new, hx⟩ d).1) (vS s₀new)) := by
  refine witness_raise_s.transformsTo fun d => ?_
  change min (vS d.1) (vS s₀new) = _
  have hd : ¬ mute₂ d.1 := hmute_below₂ s₀new d.1 (not_mute_copyB _) d.2
  rw [E₃_of_B bFace_s₀new, rows₂_s₀new_eq, vS_s₀new,
    gTop_of_le (K := 2) (k := D₂.grade d.1) (below_s₀new_mem d).2, min_eq_left le_top]
  have hγ : ofOrd (ω1j 3) ≤ s₀c.γ := by
    rw [s₀c_γ_num]; exact (ofOrd_lt_ofOrd.mpr (ω1j_lt_ω2 3 2)).le
  rcases below_s₀new_cases d with h | h | ⟨c, hc⟩
  · rw [h, ret₂_s₀new, Equiv.symm_apply_apply, rowX_s₀_s, vS_s₀new, min_self,
      raiseShifter_of_ge hγ (s₀c_γ_num ▸ ofOrd_ne_bot _)]
    change γ₁ = max s₀c.γ γ₁
    rw [max_eq_right s₀c_γ_le_γ₁]
  · rw [h, ret₂_H₀new, Equiv.symm_apply_apply, rowX_s₀_H, vS_H₀new, min_self,
      raiseShifter_of_ge hγ (s₀c_γ_num ▸ ofOrd_ne_bot _)]
    change γ₁ = max s₀c.γ γ₁
    rw [max_eq_right s₀c_γ_le_γ₁]
  · rw [hc, rowX_s₀_inl, vS_of_proper hd hc]
    by_cases hc1 : c.gradeP ≤ 1
    · rw [s₀c_F_v₀ hc1, min_eq_left (v₀_le_γ₀.trans γ₀_le_γ₁), v₀_num,
        raiseShifter_of_lt (ofOrd_lt_ofOrd.mpr (add_lt_add_right (Nat.cast_lt.mpr (by decide)) _))]
      rfl
    · have hc2 : c.gradeP = 2 := by have := c.gradeP_le_two; omega
      rw [s₀c_F_bot hc2, min_eq_left bot_le, raiseShifter_of_bot rfl]

theorem consistent_U_S : RespectsSemanticsBelow rows₃ (D₂.cell U_S) (rows₃.E U_S) := by
  rw [show rows₃.E U_S = fun d => vS d.1 from funext E₃_U_S]
  refine ⟨fun d => (vS_selfVis d).symm, ?_, ?_⟩
  · intro Sig'
    obtain ⟨x, hx⟩ := Sig'
    have hnm := not_mute_below_U_S ⟨x, hx⟩
    rcases vS_cases x hnm (below_U_S_mem ⟨x, hx⟩).2 with rfl | rfl | ⟨h1, h2⟩ | ⟨c, hc⟩
    · have key := (rows₂_isConsistent U_S).locality ⟨H₀old, hx⟩
      refine transformsTo_congr rfl ?_ ?_ key
      · funext d; exact (E₃_of_A (aFace_castAdd _) d).symm
      · funext d
        rw [vS_eq_rows₂ (CellScheme.below.incl ⟨H₀old, hx⟩ d)
            (not_newS_of_A (aFace_of_below (aFace_castAdd _) d.2)),
          vS_eq_rows₂ ⟨H₀old, hx⟩ (not_newS_of_A (aFace_castAdd _))]
    · have key := (rows₂_isConsistent U_S).locality ⟨s₀old, hx⟩
      refine transformsTo_congr rfl ?_ ?_ key
      · funext d; exact (E₃_of_A (aFace_castAdd _) d).symm
      · funext d
        rw [vS_eq_rows₂ (CellScheme.below.incl ⟨s₀old, hx⟩ d)
            (not_newS_of_A (aFace_of_below (aFace_castAdd _) d.2)),
          vS_eq_rows₂ ⟨s₀old, hx⟩ (not_newS_of_A (aFace_castAdd _))]
    · rcases h1 with h1 | h1
      · rcases ret_H₀_cases hnm h1 with rfl | rfl | rfl
        · exact absurd (Or.inl rfl) h2
        · exact locality_U_S_H₀new hx
        · exact locality_U_S_U_H hx
      · rcases ret_s₀_cases hnm h1 with rfl | rfl | rfl
        · exact absurd (Or.inr rfl) h2
        · exact locality_U_S_s₀new hx
        · refine transformsTo_congr rfl (funext fun d => (E₃_U_S d).symm) ?_
            (TransformsTo.refl fun d : D₂.below (D₂.cell U_S) => vS d.1)
          funext d
          change vS d.1 = min (vS d.1) (vS U_S)
          rw [vS_of_new ⟨Or.inr ret₂_U_S, fullCell_ne_old s₀X rfl⟩, min_eq_left (vS_le_γ₁ d)]
    · have key := (rows₂_isConsistent U_S).locality ⟨x, hx⟩
      refine transformsTo_congr rfl ?_ ?_ key
      · funext d; exact (E₃_of_proper hc d).symm
      · funext d
        have hd := not_mute_below_U_S (CellScheme.below.incl ⟨x, hx⟩ d)
        rw [vS_eq_rows₂ (CellScheme.below.incl ⟨x, hx⟩ d) (by
            rintro ⟨h, -⟩
            rcases h with h | h
            · exact ret_ne_full_of_below hnm hd d.2 hc rfl h
            · exact ret_ne_full_of_below hnm hd d.2 hc rfl h),
          vS_eq_rows₂ ⟨x, hx⟩ (by
            rintro ⟨h, -⟩
            rcases h with h | h
            · exact ret_ne_of_inl' hc rfl h
            · exact ret_ne_of_inl' hc rfl h)]
  · intro Sig' Xi₀ hs hg
    by_cases hnew : (ret₂ Sig'.1 = family₂.e H₀X ∨ ret₂ Sig'.1 = family₂.e s₀X) ∧
        ¬ (Sig'.1 = H₀old ∨ Sig'.1 = s₀old)
    · refine ⟨Xi₀, rfl, ?_⟩
      have h3 : ({1, 2, 3} : Finset (Fin 4)) ⊆ D₂.scope Xi₀.1 :=
        (three_mem_of_newS (not_mute_below_U_S Sig') hnew).trans hs
      rw [vS_of_new hnew, vS_of_new ⟨?_, not_old_of_three h3⟩]
      rcases hnew.1 with h1 | h1
      · left
        refine ret_eq_H₀X_of_full (not_mute_below_U_S Xi₀) h3 ?_
        rw [← hg]; exact grade_of_ret_H₀ (not_mute_below_U_S Sig') h1
      · right
        refine ret_eq_s₀X_of_full (not_mute_below_U_S Xi₀) h3 ?_
        rw [← hg, grade_ret_eq (not_mute_below_U_S Sig'), h1, Equiv.symm_apply_apply]; rfl
    · obtain ⟨Xi, hc, hle⟩ := (rows₂_isConsistent U_S).availability Sig' Xi₀ hs hg
      refine ⟨Xi, hc, ?_⟩
      rw [vS_eq_rows₂ Sig' hnew]
      exact hle.trans (rows₂_le_vS Xi)

/-! ### The two level-three copies: raised sources under a cap, lowered sources between -/

theorem rows₂_fullCell_eq (x : family₂.X) (hx : (family₂.cellX x).1 = Finset.univ)
    (h4 : (family₂.cellX x).2 ≠ 4) (d : D₂.below (D₂.cell (fullCell x hx))) :
    rows₂.E (fullCell x hx) d = pull x d.1 := by
  rw [rows₂_E_eq_pull (not_mute_fullCell x hx h4), ret₂_fullCell, Equiv.symm_apply_apply]

theorem pull_of_ret {x y : family₂.X} {d : Cell D₂} (hd : ¬ mute₂ d) (h : ret₂ d = family₂.e y) :
    pull x d = family₂.rowX x y := by
  rw [pull_of_not_mute _ hd, h, Equiv.symm_apply_apply]

theorem grade_a₂old : D₂.grade a₂old = 3 := by change (D₂.cell a₂old).2 = 3; rw [cell_a₂old]
theorem a₂old_below_ub₁ : GradedLe (D₂.cell a₂old) (D₂.cell ub₁) := by
  rw [cell_a₂old, cell_ub₁]; exact ⟨Finset.subset_univ _, le_rfl⟩
theorem H₀old_below_U_S : GradedLe (D₂.cell H₀old) (D₂.cell U_S) := by
  rw [cell_U_S]; exact memA (by decide)
theorem labelQ_a₂old : labelQ a₂old = γ₀ := by
  rw [labelQ_eq_pull, pull_of_ret not_mute_a₂old ret₂_a₂old]; exact rowX_b₁_a₂

/-- **Consistency at a level-three copy** whose row reads a constant `cval` at the level-one and
level-two witnesses, at `a₂` and at `b₁`. -/
theorem consistent_Ac (x : family₂.X) (hx : (family₂.cellX x).1 = Finset.univ)
    (hx3 : (family₂.cellX x).2 = 3) {cval : ExtOrd} (hH : family₂.rowX x H₀X = cval)
    (hs : family₂.rowX x s₀X = cval) (ha₂ : family₂.rowX x a₂X = cval)
    (hb : family₂.rowX x b₁X = cval) (hvis : SelfVis 2 cval)
    (hne : fullCell x hx ≠ ub₁) :
    RespectsSemanticsBelow rows₃ (D₂.cell (fullCell x hx)) (rows₃.E (fullCell x hx)) := by
  have h4 : (family₂.cellX x).2 ≠ 4 := by rw [hx3]; decide
  have hnm := not_mute_fullCell x hx h4
  have hneH : fullCell x hx ≠ U_H := ne_of_cell_ne fun h => by
    rw [cell_fullCell, cell_U_H, hx3] at h; exact absurd (congrArg Prod.snd h) (by decide)
  have hneS : fullCell x hx ≠ U_S := ne_of_cell_ne fun h => by
    rw [cell_fullCell, cell_U_S, hx3] at h; exact absurd (congrArg Prod.snd h) (by decide)
  have h0 := rows₂_isConsistent (fullCell x hx)
  have hE : rows₃.E (fullCell x hx) = rows₂.E (fullCell x hx) := funext (E₃_of_ne hneH hneS hne)
  have hval : ∀ d : D₂.below (D₂.cell (fullCell x hx)),
      (ret₂ d.1 = family₂.e H₀X ∨ ret₂ d.1 = family₂.e s₀X) → rows₂.E (fullCell x hx) d = cval := by
    intro d hd
    rw [rows₂_fullCell_eq x hx h4]
    rcases hd with hd | hd
    · rw [pull_of_ret (hmute_below₂ _ d.1 hnm d.2) hd, hH]
    · rw [pull_of_ret (hmute_below₂ _ d.1 hnm d.2) hd, hs]
  rw [hE]
  refine ⟨h0.orderly, ?_, h0.availability⟩
  intro Sig'
  obtain ⟨y, hy⟩ := Sig'
  have hnmy : ¬ mute₂ y := hmute_below₂ _ y hnm hy
  rcases cell_cases y hnmy with ⟨i, rfl⟩ | hB | rfl | rfl | rfl | rfl | rfl
  · exact transformsTo_congr rfl (funext fun d => (E₃_of_A (aFace_castAdd i) d).symm) rfl
      (h0.locality ⟨_, hy⟩)
  · exact transformsTo_congr rfl (funext fun d => (E₃_of_B hB d).symm) rfl (h0.locality ⟨y, hy⟩)
  · -- the grade-one controller: raised sources under the cap `cval`
    have hcU : rows₂.E (fullCell x hx) ⟨U_H, hy⟩ = cval := hval ⟨U_H, hy⟩ (Or.inl ret₂_U_H)
    refine transformsTo_of_raise 1 (h0.locality ⟨U_H, hy⟩) (fun d => (below_U_H_mem d).2)
      (hvis.mono (by omega)) (fun d => (min_le_right _ _).trans hcU.le) fun d => ?_
    by_cases hnew : ret₂ d.1 = family₂.e H₀X ∧ d.1 ≠ H₀old
    · right
      refine ⟨?_, ⟨H₀old, memA_U⟩, ?_, ?_⟩
      · rw [hval (CellScheme.below.incl ⟨U_H, hy⟩ d) (Or.inl hnew.1), hcU, min_self]
      · change rows₂.E U_H ⟨H₀old, memA_U⟩ ≤ rows₃.E U_H d
        rw [rows₃_E, E₃_U_H, vU_of_new hnew, rows₂_U_H_H₀old]; exact δ_le_wSep
      · rw [hval (CellScheme.below.incl ⟨U_H, hy⟩ ⟨H₀old, memA_U⟩) (Or.inl ret₂_H₀old), hcU,
          min_self]
    · left; rw [rows₃_E, E₃_U_H]; exact vU_eq_rows₂ d hnew
  · -- the grade-two controller
    have hcS : rows₂.E (fullCell x hx) ⟨U_S, hy⟩ = cval := hval ⟨U_S, hy⟩ (Or.inr ret₂_U_S)
    refine transformsTo_of_raise 2 (h0.locality ⟨U_S, hy⟩) (fun d => (below_U_S_mem d).2)
      hvis (fun d => (min_le_right _ _).trans hcS.le) fun d => ?_
    by_cases hnew : (ret₂ d.1 = family₂.e H₀X ∨ ret₂ d.1 = family₂.e s₀X) ∧
        ¬ (d.1 = H₀old ∨ d.1 = s₀old)
    · right
      refine ⟨?_, ⟨H₀old, H₀old_below_U_S⟩, ?_, ?_⟩
      · rw [hval (CellScheme.below.incl ⟨U_S, hy⟩ d) hnew.1, hcS, min_self]
      · change rows₂.E U_S ⟨H₀old, H₀old_below_U_S⟩ ≤ rows₃.E U_S d
        rw [rows₃_E, E₃_U_S, vS_of_new hnew]
        exact (rows₂_U_S_eq' ⟨H₀old, H₀old_below_U_S⟩).le.trans
          ((pull_s₀_le _).trans s₀c_γ_le_γ₁)
      · rw [hval (CellScheme.below.incl ⟨U_S, hy⟩ ⟨H₀old, H₀old_below_U_S⟩) (Or.inl ret₂_H₀old),
          hcS, min_self]
    · left; rw [rows₃_E, E₃_U_S]; exact vS_eq_rows₂ d hnew
  · exact transformsTo_congr rfl
      (funext fun d => (E₃_of_ne A₁c_ne_U_H A₁c_ne_U_S A₁c_ne_ub₁ d).symm)
      rfl (h0.locality ⟨_, hy⟩)
  · exact transformsTo_congr rfl
      (funext fun d => (E₃_of_ne A₂c_ne_U_H A₂c_ne_U_S A₂c_ne_ub₁ d).symm)
      rfl (h0.locality ⟨_, hy⟩)
  · -- the copy of `b₁`: the lowered labels sit between the old label and `a₂`'s
    have hcb : rows₂.E (fullCell x hx) ⟨ub₁, hy⟩ = cval := by
      rw [rows₂_fullCell_eq x hx h4 ⟨ub₁, hy⟩, pull_of_ret not_mute_ub₁ ret₂_ub₁, hb]
    have hca : rows₂.E (fullCell x hx)
        (CellScheme.below.incl ⟨ub₁, hy⟩ ⟨a₂old, a₂old_below_ub₁⟩) = cval := by
      rw [rows₂_fullCell_eq x hx h4 (CellScheme.below.incl ⟨ub₁, hy⟩ ⟨a₂old, a₂old_below_ub₁⟩)]
      change pull x a₂old = cval
      rw [pull_of_ret not_mute_a₂old ret₂_a₂old, ha₂]
    refine transformsTo_of_between (h0.locality ⟨ub₁, hy⟩) fun d => ?_
    by_cases hold : d.1 = H₀old ∨ d.1 = s₀old
    · right
      refine ⟨⟨a₂old, a₂old_below_ub₁⟩, ?_, ?_, ?_, ?_⟩
      · rw [rows₃_E, E₃_ub₁, qL_of_eq hold]; erw [rows₂_ub₁_eq]; exact labelQ_a₂old.symm
      · erw [rows₂_ub₁_eq, rows₂_ub₁_eq]
        rw [labelQ_a₂old]
        rcases hold with h | h
        · rw [h, labelQ_H₀old]; exact γ₀_le_γ₁
        · rw [h, labelQ_s₀old]; exact γ₀_le_γ₁
      · rw [hca, hcb, hval (CellScheme.below.incl ⟨ub₁, hy⟩ d) (by
          rcases hold with h | h
          · exact Or.inl (by
              change ret₂ d.1 = _
              rw [h]; exact ret₂_H₀old)
          · exact Or.inr (by
              change ret₂ d.1 = _
              rw [h]; exact ret₂_s₀old))]
      · change D₂.grade d.1 ≤ D₂.grade a₂old
        rw [grade_a₂old]; exact grade_le_below_ub₁ d
    · left; rw [rows₃_E, E₃_ub₁, qL_of_ne hold]; erw [rows₂_ub₁_eq]

theorem consistent_A₁c : RespectsSemanticsBelow rows₃ (D₂.cell A₁c) (rows₃.E A₁c) :=
  consistent_Ac a₁X rfl rfl rowX_a₁_H rowX_a₁_s rowX_a₁_a₂ rowX_a₁_b₁ (η₁_vis.mono (by omega))
    A₁c_ne_ub₁
theorem consistent_A₂c : RespectsSemanticsBelow rows₃ (D₂.cell A₂c) (rows₃.E A₂c) :=
  consistent_Ac a₂X rfl rfl rowX_a₂_H rowX_a₂_s rowX_a₂_a₂ rowX_a₂_b₁ (γ₀_vis.mono (by omega))
    A₂c_ne_ub₁

/-- **The modified semantics is consistent.** -/
theorem rows₃_consistent : rows₃.IsConsistent := by
  intro Sig
  by_cases hm : mute₂ Sig
  · exact consistent_mute hm
  rcases cell_cases Sig hm with ⟨i, rfl⟩ | hB | rfl | rfl | rfl | rfl | rfl
  · exact consistent_A (aFace_castAdd i)
  · exact consistent_B hB
  · exact consistent_U_H
  · exact consistent_U_S
  · exact consistent_A₁c
  · exact consistent_A₂c
  · exact consistent_ub₁

end Consistency

/-! ## The realization -/

section Realization

theorem p₀_label' (i : Cell C₀) : p₀.label i = family₂.rowX a₂X (embX₀ (family₀.e.symm i)) := by
  change family₀.rows.E top ⟨i, hall₀ i⟩ = _
  change family₀.rowX (family₀.e.symm (family₀.e _)) (family₀.e.symm i) = _
  rw [Equiv.symm_apply_apply, rowX₀_eq]; rfl

/-- **The labelling realizes the original prescribed pair.** -/
theorem qL_realizes : RealizesPair (fun d => qL d.1) where
  faceA i := by
    change qL (Fin.castAdd (Fintype.card New₂) i) = p₀.label i
    rw [qL_castAdd i, pull_of_not_mute _ (not_mute₂_castAdd i), ret₂_castAdd, p₀_label']
    change family₂.rowX a₂X (family₂.e.symm (family₂.e (embX₀ (family₀.e.symm i)))) = _
    rw [Equiv.symm_apply_apply]
  faceB c := by
    change qL (copyB c) = p₁.label c
    rw [qL_of_B (copyB_mem c), ← Q_label, label_copyB]

/-- **Both input faces are untouched.** -/
theorem rows₃_faceA (i : Cell C₀) (d : D₂.below (D₂.cell (Fin.castAdd (Fintype.card New₂) i))) :
    rows₃.E (Fin.castAdd (Fintype.card New₂) i) d = rows₂.E (Fin.castAdd (Fintype.card New₂) i) d :=
  E₃_of_A (aFace_castAdd i) d
theorem rows₃_faceB (c : Cell C₁) (d : D₂.below (D₂.cell (copyB c))) :
    rows₃.E (copyB c) d = rows₂.E (copyB c) d :=
  E₃_of_B (copyB_mem c) d

/-- **The coupled construction**: a coded, consistent semantics on the glued scheme, agreeing
with the fixed glue on both input faces, together with a respecting labelling of the full
grade-three lower set realizing the original prescribed pair `(p₀, p₁)`. -/
theorem coupled_realization :
    ∃ sem : Semantics D₂, sem.IsCoded ∧ sem.IsConsistent ∧
      (∀ (i : Cell C₀) (d : D₂.below (D₂.cell (Fin.castAdd (Fintype.card New₂) i))),
        sem.E (Fin.castAdd (Fintype.card New₂) i) d =
          rows₂.E (Fin.castAdd (Fintype.card New₂) i) d) ∧
      (∀ (c : Cell C₁) (d : D₂.below (D₂.cell (copyB c))),
        sem.E (copyB c) d = rows₂.E (copyB c) d) ∧
      ∃ q : D₂.below (Finset.univ, 3) → ExtOrd,
        RespectsSemanticsBelow sem (Finset.univ, 3) q ∧ RealizesPair q :=
  ⟨rows₃, rows₃_coded, rows₃_consistent, rows₃_faceA, rows₃_faceB, fun d => qL d.1, qL_respects,
    qL_realizes⟩

end Realization

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CoupledBountifulReduction
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CoupledGradeOne
section _Consolidated_003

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

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CoupledGradeTwoConstraints
section _Consolidated_004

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

end _Consolidated_004

-- Source: VaughtConjecture.Knight.CoupledGradeTwoRetune
section _Consolidated_005

/-! # The grade-two retuning: the visibility closure, the strip witness, and the three rules

**The visibility closure** `closeH H t = max t (min H (R₂ t))`, where `R₂` is grade-two
visibility replacement: the least upward repair of `t` whose minimum with `H` is grade-two
self-visible.  Its algebra: inflationary (`le_closeH`), bounded by `max t H` (`closeH_le`),
`min (closeH H t) H = R₂ (min t H)` (`min_closeH`), hence grade-two self-visible
(`selfVis_min_closeH`); bottom-reflecting (`closeH_eq_bot_iff`); grade-one self-visibility is
preserved (`closeH_selfVis₁`); **capped agreement** `min (closeH H t) γ = closeH (min H γ)
(min t γ)` (`min_closeH_cap`) and **legal values are fixed** (`closeH_min_eq_of_visible`).
The closure is what repairs the grade-one clamp: a grade-one label chosen by the grade-one rule
may fail to be grade-two self-visible below `H`.

**The strip witness** (`Witness.strip`): the single-block orbit shifter — `⊥` below `ω`, the
`ω`-block orbit `extVisibilityReplace m 2 (min (fp a) 2)` of a grade-one self-visible `m` on
`[ω, ω·2)`, and the constant grade-two self-visible `c` from `ω·2` on — is a faithful witness at
**every** threshold, with suppressor `gTop 2`.  The orbit strip is essential: a grade-one output
(finite part one) is not grade-two self-visible, so a constant step at threshold two would fail
clause 5; the orbit calculus `orbit_eq` is the commutation that makes clause 5 hold for all
thresholds `≤ 2`, and above grade two only bottom outputs activate the clause (the bottom fibre
is constant on each ordinal block, and replacement never crosses a limit).

**The cells of `(univ, 2)`** (`two_cases`): the six named cells and the proper cells of grades one
and two, with the rows read at each (`rows₃_E_proper_two`, `rows₃_E_s₀old`, `rows₃_E_s₀new`,
`rowX_s₀_of_proper`, `vS_of_proper'`), the face facts (`s₀old_le_H₀old_of_respects`,
`s₀new_le_H₀new_of_respects`, `proper_two_eq_bot'`), and the lower-set cases
(`below_s₀old_cases`, `below_s₀new_cases₂`).

**The three retuning rules** (`Retuned` bundles the eleven required properties: order, bottom
coupling, visibility at grades one and two, `H ≤ x₁`, grade-two visibility of `min x₀ H`, and
capped agreement in all three parameters):
* only the proper value protected (`rule_two_v`): `H' = Hq`, `x₀' = closeH Hq (max x₀q vP)`,
  `x₁' = max x₁q x₀'`;
* the old face protected (`rule_two_old`): `x₀' = x_p`, and `H' = h_p` when `h_p < x_p` (forced),
  `H' = max h_p Hq` when `h_p = x_p`, with the bottom branch when `x_p = ⊥`; the old high label
  `min x₀' H' = h_p` is preserved literally;
* the copy face protected (`rule_two_copy`): `x₁' = x_p`, `H' = h_p`,
  `x₀' = closeH h_p (max vP (min x₀q x_p))`, with the bottom fallback `x₀' = x_p`.

**The retuned labelling** `retune₂` and its values at the six cells (`retune₂_in`,
`retune₂_H₀old`, …, `retune₂_proper`).

Not done: the cash-out — `ProperToFull₃Low` at `j = 2` (the respect proof for `retune₂` over all
cells, with the strip witnesses at the three grade-two rows).  Grade three is out of scope: its
duplicate graded indices break the uniqueness argument.  Construction-private.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-! ## The visibility closure below a grade-two label -/

section Closure

/-- Grade-two visibility replacement. -/
noncomputable abbrev R₂ (t : ExtOrd) : ExtOrd := extVisibilityReplace t 2 2

theorem R₂_mono : Monotone R₂ := fun _ _ h => evr_mono h le_rfl
theorem R₂_min (a b : ExtOrd) : R₂ (min a b) = min (R₂ a) (R₂ b) := R₂_mono.map_min
theorem le_R₂ (t : ExtOrd) : t ≤ R₂ t := le_extVisibilityReplace_self t 2
theorem R₂_of_selfVis {t : ExtOrd} (h : SelfVis 2 t) : R₂ t = t := h

theorem R₂_selfVis (t : ExtOrd) : SelfVis 2 (R₂ t) := by
  rcases ExtOrd.cases t with rfl | rfl | ⟨α, rfl⟩
  · exact selfVis_bot 2
  · change extVisibilityReplace (extVisibilityReplace ⊤ 2 2) 2 2 = extVisibilityReplace ⊤ 2 2
    rw [extVisibilityReplace_top, extVisibilityReplace_top]
  · change SelfVis 2 (extVisibilityReplace (ofOrd α) 2 2)
    rw [extVisibilityReplace_ofOrd, selfVis_ofOrd_iff, finitePart_visibilityReplace]
    split_ifs with h <;> omega

theorem R₂_bot : R₂ ⊥ = ⊥ := extVisibilityReplace_bot _ _

/-- **The closure**: the least upward repair of `t` whose minimum with `H` is grade-two
self-visible. -/
noncomputable def closeH (H t : ExtOrd) : ExtOrd := max t (min H (R₂ t))

theorem le_closeH (H t : ExtOrd) : t ≤ closeH H t := le_max_left _ _
theorem closeH_le (H t : ExtOrd) : closeH H t ≤ max t H :=
  max_le (le_max_left _ _) ((min_le_left _ _).trans (le_max_right _ _))

theorem min_closeH {H : ExtOrd} (hH : SelfVis 2 H) (t : ExtOrd) :
    min (closeH H t) H = R₂ (min t H) := by
  unfold closeH
  rw [min_max_distrib_right, R₂_min, R₂_of_selfVis hH, min_eq_left (min_le_left H (R₂ t)),
    min_comm H (R₂ t)]
  exact max_eq_right (min_le_min (le_R₂ t) le_rfl)

theorem selfVis_min_closeH {H : ExtOrd} (hH : SelfVis 2 H) (t : ExtOrd) :
    SelfVis 2 (min (closeH H t) H) := by
  rw [min_closeH hH]; exact R₂_selfVis _

theorem closeH_eq_bot_iff (H t : ExtOrd) : closeH H t = ⊥ ↔ t = ⊥ := by
  constructor
  · intro h; exact le_bot_iff.mp (h ▸ le_closeH H t)
  · rintro rfl; unfold closeH; rw [R₂_bot, min_eq_right bot_le, max_self]

theorem closeH_selfVis₁ {H t : ExtOrd} (ht : SelfVis 1 t) (hH : SelfVis 1 H) :
    SelfVis 1 (closeH H t) :=
  selfVis_max ht (selfVis_min' hH ((R₂_selfVis t).mono (by omega)))

/-- **Capped agreement**: the closure commutes with a grade-two self-visible cap. -/
theorem min_closeH_cap {H γ : ExtOrd} (hγ : SelfVis 2 γ) (t : ExtOrd) :
    min (closeH H t) γ = closeH (min H γ) (min t γ) := by
  unfold closeH
  rw [min_max_distrib_right, R₂_min, R₂_of_selfVis hγ]
  congr 1
  rw [min_min_min_comm, min_self]

/-- **Legal values are fixed**: when `min a H` is grade-two self-visible, the closure below the
capped `H` fixes the capped `a`. -/
theorem closeH_min_eq_of_visible {a H γ : ExtOrd} (hvis : SelfVis 2 (min a H))
    (hγ : SelfVis 2 γ) : closeH (min H γ) (min a γ) = min a γ := by
  unfold closeH
  apply max_eq_left
  rcases le_total a H with hle | hle
  · rw [min_eq_left hle] at hvis
    rw [R₂_min, R₂_of_selfVis hvis, R₂_of_selfVis hγ]; exact min_le_right _ _
  · exact (min_le_left _ _).trans (min_le_min hle le_rfl)

end Closure

/-! ## The single-block orbit shifter at threshold two -/

section Strip

/-- The finite part of a label (`0` at `⊥` and `⊤`). -/
noncomputable def fpE : ExtOrd → ℕ
  | some (some α) => finitePart α
  | _ => 0

theorem fpE_ofOrd (α : Ordinal.{0}) : fpE (ofOrd α) = finitePart α := rfl

abbrev ωn (n : ℕ) : Ordinal.{0} := Ordinal.omega0 * ((n : ℕ) : Ordinal)

/-- **The orbit calculus**: replacing the finite part of the block-`ω` value commutes with the
threshold-`k` replacement, for `k ≤ 2`. -/
theorem orbit_eq {m : ExtOrd} (hm : SelfVis 1 m) {j k i : ℕ} (hk : k ≤ 2) (hi : i ≤ k) :
    extVisibilityReplace (extVisibilityReplace m 2 (min j 2)) k i =
      extVisibilityReplace m 2 (min (if j < k then i else j) 2) := by
  rcases ExtOrd.cases m with rfl | rfl | ⟨μ, rfl⟩
  · rw [extVisibilityReplace_bot, extVisibilityReplace_bot, extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top, extVisibilityReplace_top, extVisibilityReplace_top]
  · have h1 : 1 ≤ finitePart μ := selfVis_ofOrd_iff.mp hm
    rw [extVisibilityReplace_ofOrd, extVisibilityReplace_ofOrd, extVisibilityReplace_ofOrd,
      ofOrd_inj, visReplace_eq (visibilityReplace μ 2 (min j 2)), limitPart_visibilityReplace,
      finitePart_visibilityReplace, visReplace_eq μ 2]
    congr 1
    norm_cast
    split_ifs <;> omega

theorem evr_two_one_of_selfVis₁ {m : ExtOrd} (hm : SelfVis 1 m) :
    extVisibilityReplace m 2 1 = m := by
  rcases ExtOrd.cases m with rfl | rfl | ⟨μ, rfl⟩
  · exact extVisibilityReplace_bot _ _
  · exact extVisibilityReplace_top _ _
  · have h1 : 1 ≤ finitePart μ := selfVis_ofOrd_iff.mp hm
    rw [extVisibilityReplace_ofOrd, ofOrd_inj, visReplace_eq]
    split_ifs with h
    · have : finitePart μ = 1 := by omega
      rw [← this]; exact decomposition μ
    · exact decomposition μ

theorem evr_arg_mono (m : ExtOrd) {s s' : ℕ} (h : s ≤ s') :
    extVisibilityReplace m 2 s ≤ extVisibilityReplace m 2 s' := by
  rcases ExtOrd.cases m with rfl | rfl | ⟨μ, rfl⟩
  · rw [extVisibilityReplace_bot, extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top, extVisibilityReplace_top]
  · rw [extVisibilityReplace_ofOrd, extVisibilityReplace_ofOrd, ofOrd_le_ofOrd, visReplace_eq,
      visReplace_eq]
    split_ifs
    · exact add_le_add_right (Nat.cast_le.mpr h) _
    · exact le_rfl

open Classical in
/-- **The strip shifter**: `⊥` below `ω`, the block-`ω` orbit of `m` on `[ω, ω·2)`, the
constant `c` from `ω·2` on. -/
noncomputable def stripShifter (m c : ExtOrd) : ExtOrd → ExtOrd := fun a =>
  if a = ⊥ then ⊥ else if a < ofOrd (ωn 1) then ⊥
  else if a < ofOrd (ωn 2) then extVisibilityReplace m 2 (min (fpE a) 2) else c

theorem strip_bot (m c : ExtOrd) : stripShifter m c ⊥ = ⊥ := by
  classical
  unfold stripShifter; rw [ite_eq_left rfl]
theorem strip_of_lt_one {m c a : ExtOrd} (ha : a ≠ ⊥) (h : a < ofOrd (ωn 1)) :
    stripShifter m c a = ⊥ := by
  classical
  unfold stripShifter; rw [ite_eq_right ha, ite_eq_left h]
theorem strip_of_block {m c a : ExtOrd} (h1 : ofOrd (ωn 1) ≤ a) (h2 : a < ofOrd (ωn 2)) :
    stripShifter m c a = extVisibilityReplace m 2 (min (fpE a) 2) := by
  classical
  unfold stripShifter
  rw [ite_eq_right (fun hb => not_ofOrd_le_bot _ (hb ▸ h1)), ite_eq_right (not_lt.mpr h1),
    ite_eq_left h2]
theorem strip_of_ge {m c a : ExtOrd} (h : ofOrd (ωn 2) ≤ a) : stripShifter m c a = c := by
  classical
  unfold stripShifter
  have h1 : ofOrd (ωn 1) ≤ a := (ofOrd_le_ofOrd.mpr (by
    change Ordinal.omega0 * ((1 : ℕ) : Ordinal) ≤ Ordinal.omega0 * ((2 : ℕ) : Ordinal)
    exact mul_le_mul_right (Nat.cast_le.mpr (by decide)) _)).trans h
  rw [ite_eq_right (fun hb => not_ofOrd_le_bot _ (hb ▸ h1)), ite_eq_right (not_lt.mpr h1),
    ite_eq_right (not_lt.mpr h)]

theorem ωn_one_le_two : ofOrd (ωn 1) ≤ ofOrd (ωn 2) := ofOrd_le_ofOrd.mpr
  (mul_le_mul_right (Nat.cast_le.mpr (by decide)) _)

theorem blockIdx_eq_one {α : Ordinal.{0}} (h1 : ωn 1 ≤ α) (h2 : α < ωn 2) :
    blockIdx α = ((1 : ℕ) : Ordinal) := by
  have hb1 : ((1 : ℕ) : Ordinal) ≤ blockIdx α := by
    have := blockIdx_mono h1
    rwa [show ωn 1 = Ordinal.omega0 * ((1 : ℕ) : Ordinal) + ((0 : ℕ) : Ordinal) by
      rw [Nat.cast_zero, add_zero], blockIdx_mul_add] at this
  have hb2 : blockIdx α < ((2 : ℕ) : Ordinal) := by
    by_contra h
    rw [not_lt] at h
    have : ωn 2 ≤ limitPart α := by
      rw [limitPart_eq_mul_blockIdx]; exact mul_le_mul_right h _
    exact absurd h2 (not_lt.mpr (this.trans (limitPart_le α)))
  have hb2' : blockIdx α < ((1 : ℕ) : Ordinal) + 1 := by rw [← Nat.cast_add_one]; exact hb2
  exact le_antisymm (Order.lt_add_one_iff.mp hb2') hb1

theorem limitPart_of_block {α : Ordinal.{0}} (h1 : ωn 1 ≤ α) (h2 : α < ωn 2) :
    limitPart α = ωn 1 := by
  rw [limitPart_eq_mul_blockIdx, blockIdx_eq_one h1 h2]

theorem fp_le_of_block {α β : Ordinal.{0}} (hα1 : ωn 1 ≤ α) (hα2 : α < ωn 2) (hβ1 : ωn 1 ≤ β)
    (hβ2 : β < ωn 2) (h : α ≤ β) : finitePart α ≤ finitePart β := by
  have eα := decomposition α
  have eβ := decomposition β
  rw [limitPart_of_block hα1 hα2] at eα
  rw [limitPart_of_block hβ1 hβ2] at eβ
  rw [← eα, ← eβ] at h
  exact Nat.cast_le.mp ((add_le_add_iff_left _).mp h)

theorem strip_val_le {m c : ExtOrd} (hc : SelfVis 2 c) (hmc : m ≤ c) (j : ℕ) :
    extVisibilityReplace m 2 (min j 2) ≤ c :=
  (evr_arg_mono m (min_le_right j 2)).trans ((R₂_mono hmc).trans (R₂_of_selfVis hc).le)

theorem ofOrd_of_block {a : ExtOrd} (h1 : ofOrd (ωn 1) ≤ a) (h2 : a < ofOrd (ωn 2)) :
    ∃ α : Ordinal.{0}, a = ofOrd α ∧ ωn 1 ≤ α ∧ α < ωn 2 := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · exact absurd h1 (not_ofOrd_le_bot _)
  · exact absurd h2 (not_lt.mpr le_top)
  · exact ⟨α, rfl, ofOrd_le_ofOrd.mp h1, ofOrd_lt_ofOrd.mp h2⟩

/-- **The strip witness at threshold two**, for every threshold: `m` self-visible at one,
`c` self-visible at two, `m ≤ c`. -/
theorem Witness.strip {m c : ExtOrd} (hm : SelfVis 1 m) (hc : SelfVis 2 c) (hmc : m ≤ c) :
    Witness (gTop 2) (stripShifter m c) where
  anti := (witness_id 2).anti
  vis := (witness_id 2).vis
  bot := strip_bot m c
  mono := by
    intro a b hab
    by_cases ha : a = ⊥
    · rw [ha, strip_bot]; exact bot_le
    have hb : b ≠ ⊥ := fun hb => ha (le_bot_iff.mp (hb ▸ hab))
    by_cases ha1 : a < ofOrd (ωn 1)
    · rw [strip_of_lt_one ha ha1]; exact bot_le
    have ha1' : ofOrd (ωn 1) ≤ a := not_lt.mp ha1
    have hb1' : ofOrd (ωn 1) ≤ b := ha1'.trans hab
    by_cases ha2 : a < ofOrd (ωn 2)
    · rw [strip_of_block ha1' ha2]
      by_cases hb2 : b < ofOrd (ωn 2)
      · rw [strip_of_block hb1' hb2]
        obtain ⟨α, rfl, hα1, hα2⟩ := ofOrd_of_block ha1' ha2
        obtain ⟨β, rfl, hβ1, hβ2⟩ := ofOrd_of_block hb1' hb2
        rw [fpE_ofOrd, fpE_ofOrd]
        exact evr_arg_mono m (min_le_min (fp_le_of_block hα1 hα2 hβ1 hβ2 (ofOrd_le_ofOrd.mp hab))
          le_rfl)
      · rw [strip_of_ge (not_lt.mp hb2)]; exact strip_val_le hc hmc _
    · have ha2' : ofOrd (ωn 2) ≤ a := not_lt.mp ha2
      rw [strip_of_ge ha2', strip_of_ge (ha2'.trans hab)]
  clause5 := by
    intro α k hk i hi
    by_cases hα : α = ⊥
    · rw [hα, strip_bot, extVisibilityReplace_bot, strip_bot]
    have hα' : extVisibilityReplace α k i ≠ ⊥ := extVisibilityReplace_ne_bot hα k i
    by_cases hkK : k ≤ 2
    · by_cases h1 : α < ofOrd (ωn 1)
      · rw [strip_of_lt_one hα h1, strip_of_lt_one hα' (evr_lt_limit h1 k i),
          extVisibilityReplace_bot]
      have h1' : ofOrd (ωn 1) ≤ α := not_lt.mp h1
      by_cases h2 : α < ofOrd (ωn 2)
      · obtain ⟨a, rfl, ha1, ha2⟩ := ofOrd_of_block h1' h2
        rw [strip_of_block h1' h2, strip_of_block (evr_ge_limit h1' k i) (evr_lt_limit h2 k i),
          fpE_ofOrd, extVisibilityReplace_ofOrd, fpE_ofOrd, finitePart_visibilityReplace]
        exact (orbit_eq hm hkK hi).symm
      · have h2' : ofOrd (ωn 2) ≤ α := not_lt.mp h2
        rw [strip_of_ge h2', strip_of_ge (evr_ge_limit h2' k i),
          evr_eq_self_of_selfVis (hc.mono hkK)]
    · rw [gTop_of_gt (by omega)] at hk
      have hσ := le_bot_iff.mp hk
      by_cases h1 : α < ofOrd (ωn 1)
      · have e1 : stripShifter m c (extVisibilityReplace α k i) = ⊥ :=
          strip_of_lt_one hα' (evr_lt_limit h1 k i)
        rw [e1, strip_of_lt_one hα h1, extVisibilityReplace_bot]
      have h1' : ofOrd (ωn 1) ≤ α := not_lt.mp h1
      by_cases h2 : α < ofOrd (ωn 2)
      · rw [strip_of_block h1' h2] at hσ
        have hm0 : m = ⊥ := by
          by_contra hne
          exact extVisibilityReplace_ne_bot hne 2 _ hσ
        have e1 : stripShifter m c (extVisibilityReplace α k i) =
            extVisibilityReplace m 2 (min (fpE (extVisibilityReplace α k i)) 2) :=
          strip_of_block (evr_ge_limit h1' k i) (evr_lt_limit h2 k i)
        rw [e1, strip_of_block h1' h2, hm0]
        simp only [extVisibilityReplace_bot]
      · have h2' : ofOrd (ωn 2) ≤ α := not_lt.mp h2
        rw [strip_of_ge h2'] at hσ
        have e1 : stripShifter m c (extVisibilityReplace α k i) = c :=
          strip_of_ge (evr_ge_limit h2' k i)
        rw [e1, strip_of_ge h2', hσ, extVisibilityReplace_bot]

/-! ### The strip at the sources -/

theorem strip_v₀ {m c : ExtOrd} (hm : SelfVis 1 m) : stripShifter m c v₀ = m := by
  rw [v₀_num, strip_of_block (ofOrd_le_ofOrd.mpr le_self_add)
    (ofOrd_lt_ofOrd.mpr (lt_of_lt_of_eq (ω1j_lt_ω2 1 0) ω2_zero)), fpE_ofOrd, fp_ω1j]
  exact evr_two_one_of_selfVis₁ hm
theorem strip_ω2 {m c : ExtOrd} (j : ℕ) : stripShifter m c (ofOrd (ω2 j)) = c :=
  strip_of_ge (ofOrd_le_ofOrd.mpr le_self_add)

end Strip

/-! ## Stage B: the cells of `(univ, 2)`, the rows, the inputs -/

section Cells

theorem two_cases {d : Cell D₂} (hd : ¬ mute₂ d) (hg : D₂.grade d ≤ 2) :
    d = H₀old ∨ d = H₀new ∨ d = U_H ∨ d = s₀old ∨ d = s₀new ∨ d = U_S ∨
    (IsProper d ∧ D₂.grade d = 1) ∨ (IsProper d ∧ D₂.grade d = 2) := by
  rcases vS_cases d hd hg with h | h | ⟨h1, h2⟩ | ⟨c, hc⟩
  · exact Or.inl h
  · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  · rcases h1 with h1 | h1
    · rcases ret_H₀_cases hd h1 with h | h | h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
    · rcases ret_s₀_cases hd h1 with h | h | h
      · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))
  · have hg1 := D₂.grade_pos d
    have hg2 : D₂.grade d = c.gradeP := (gradeP_le_of_proper hd hc).symm
    have := c.gradeP_le_two
    by_cases h1 : D₂.grade d = 1
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨⟨c, hc⟩, h1⟩))))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨⟨c, hc⟩, by omega⟩))))))

theorem scope_s₀old : D₂.scope s₀old = {0, 1, 2} := by
  change (D₂.cell s₀old).1 = _; unfold s₀old; rw [cell_castAdd_X]; decide
theorem zero_mem_scope_s₀old : (0 : Fin 4) ∈ D₂.scope s₀old := by rw [scope_s₀old]; decide
theorem three_not_mem_scope_s₀old : (3 : Fin 4) ∉ D₂.scope s₀old := by rw [scope_s₀old]; decide
theorem three_not_mem_scope_H₀old' : (3 : Fin 4) ∉ D₂.scope H₀old := three_not_mem_scope_castAdd _
theorem three_mem_scope_H₀new : (3 : Fin 4) ∈ D₂.scope H₀new := by rw [scope_H₀new]; decide
theorem three_mem_scope_s₀new : (3 : Fin 4) ∈ D₂.scope s₀new := by rw [scope_s₀new]; decide
theorem three_mem_scope_U_H : (3 : Fin 4) ∈ D₂.scope U_H := by
  change (3 : Fin 4) ∈ (D₂.cell U_H).1; rw [cell_U_H]; exact Finset.mem_univ _
theorem three_mem_scope_U_S : (3 : Fin 4) ∈ D₂.scope U_S := by
  change (3 : Fin 4) ∈ (D₂.cell U_S).1; rw [cell_U_S]; exact Finset.mem_univ _
theorem zero_mem_scope_U_H : (0 : Fin 4) ∈ D₂.scope U_H := by
  change (0 : Fin 4) ∈ (D₂.cell U_H).1; rw [cell_U_H]; exact Finset.mem_univ _
theorem zero_mem_scope_U_S : (0 : Fin 4) ∈ D₂.scope U_S := by
  change (0 : Fin 4) ∈ (D₂.cell U_S).1; rw [cell_U_S]; exact Finset.mem_univ _
theorem zero_not_mem_scope_s₀new : (0 : Fin 4) ∉ D₂.scope s₀new := by rw [scope_s₀new]; decide

/-- Below the old level-two witness: the two old witnesses or a proper cell. -/
theorem below_s₀old_cases (d : D₂.below (D₂.cell s₀old)) :
    d.1 = H₀old ∨ d.1 = s₀old ∨ IsProper d.1 := by
  have hd : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_s₀old d.2
  have hsub : D₂.scope d.1 ⊆ D₂.scope s₀old := d.2.1
  rcases two_cases hd (d.2.2.trans grade_s₀old.le) with h | h | h | h | h | h | h | h
  · exact Or.inl h
  · exact absurd (hsub (h ▸ three_mem_scope_H₀new)) three_not_mem_scope_s₀old
  · exact absurd (hsub (h ▸ three_mem_scope_U_H)) three_not_mem_scope_s₀old
  · exact Or.inr (Or.inl h)
  · exact absurd (hsub (h ▸ three_mem_scope_s₀new)) three_not_mem_scope_s₀old
  · exact absurd (hsub (h ▸ three_mem_scope_U_S)) three_not_mem_scope_s₀old
  · exact Or.inr (Or.inr h.1)
  · exact Or.inr (Or.inr h.1)

/-- Below the copy of the level-two witness: the two copies or a proper cell. -/
theorem below_s₀new_cases₂ (d : D₂.below (D₂.cell s₀new)) :
    d.1 = H₀new ∨ d.1 = s₀new ∨ IsProper d.1 := by
  rcases below_s₀new_cases d with h | h | ⟨c, hc⟩
  · exact Or.inr (Or.inl h)
  · exact Or.inl h
  · exact Or.inr (Or.inr ⟨c, hc⟩)

theorem not_mute_of_two (d : D₂.below (Finset.univ, 2)) : ¬ mute₂ d.1 :=
  not_mute₂_of_low (by decide) d

/-! ### The rows at the grade-two cells -/

theorem rows₃_E_proper_two {Sig : Cell D₂} (hSig : IsProper Sig) (hg : D₂.grade Sig = 2)
    (d : D₂.below (D₂.cell Sig)) : rows₃.E Sig d = ⊥ := by
  obtain ⟨c, hc⟩ := hSig
  have hnm : ¬ mute₂ Sig := fun hm => by
    change D₂.cell Sig = _ at hm; have := congrArg Prod.snd hm; change D₂.grade Sig = 4 at this
    omega
  refine (E₃_of_proper hc _).trans ((rows₂_E_eq_pull hnm _).trans ?_)
  rw [hc]
  rw [pull_of_not_mute _ (hmute_below₂ Sig d.1 hnm d.2)]
  change (if c.gradeP ≤ 1 then family₂.v else ⊥) = ⊥
  rw [ite_eq_right (by rw [gradeP_le_of_proper hnm hc, hg]; decide)]

/-- The pulled-back level-two row at a proper cell. -/
theorem rowX_s₀_proper {c : Prop3} :
    family₂.rowX s₀X (.inl c) = if c.gradeP ≤ 1 then v₀ else ⊥ := by
  rw [rowX_s₀_inl]
  by_cases hc : c.gradeP ≤ 1
  · rw [ite_eq_left hc]; exact s₀c_F_v₀ hc
  · rw [ite_eq_right hc]; exact s₀c_F_bot (by have := c.gradeP_le_two; omega)

theorem rows₃_E_s₀old (d : D₂.below (D₂.cell s₀old)) :
    rows₃.E s₀old d = family₂.rowX s₀X (family₂.e.symm (ret₂ d.1)) := by
  have hA : AFace s₀old := aFace_castAdd _
  rw [E₃_of_A hA, rows₂_E_eq_pull not_mute_s₀old, ret₂_s₀old, Equiv.symm_apply_apply,
    pull_of_not_mute _ (hmute_below₂ _ d.1 not_mute_s₀old d.2)]
theorem not_mute_s₀new : ¬ mute₂ s₀new := not_mute_copyB _
theorem rows₃_E_s₀new (d : D₂.below (D₂.cell s₀new)) :
    rows₃.E s₀new d = family₂.rowX s₀X (family₂.e.symm (ret₂ d.1)) := by
  rw [E₃_of_B bFace_s₀new, rows₂_E_eq_pull not_mute_s₀new, ret₂_s₀new, Equiv.symm_apply_apply,
    pull_of_not_mute _ (hmute_below₂ _ d.1 not_mute_s₀new d.2)]

/-- A proper cell's row value in a pulled-back level-two row, by its grade. -/
theorem rowX_s₀_of_proper {d : Cell D₂} (hd : ¬ mute₂ d) (hp : IsProper d) :
    family₂.rowX s₀X (family₂.e.symm (ret₂ d)) = if D₂.grade d ≤ 1 then v₀ else ⊥ := by
  obtain ⟨c, hc⟩ := hp
  rw [hc, rowX_s₀_proper, gradeP_le_of_proper hd hc]

theorem rowX_H₀_of_proper {d : Cell D₂} (hd : ¬ mute₂ d) (hp : IsProper d)
    (hg : D₂.grade d ≤ 1) : family₂.rowX H₀X (family₂.e.symm (ret₂ d)) = v₀ := by
  obtain ⟨c, hc⟩ := hp
  have hc1 : c.gradeP ≤ 1 := by rw [gradeP_le_of_proper hd hc]; exact hg
  rw [hc, family₂.rowX_H_inl _ c hc1]; exact H₀c_G_v₀ hc1

theorem vS_of_proper' {d : Cell D₂} (hd : ¬ mute₂ d) (hp : IsProper d) :
    vS d = if D₂.grade d ≤ 1 then v₀ else ⊥ := by
  obtain ⟨c, hc⟩ := hp
  rw [vS_of_proper hd hc]
  by_cases h1 : c.gradeP ≤ 1
  · rw [s₀c_F_v₀ h1, ite_eq_left (by rw [← gradeP_le_of_proper hd hc]; exact h1)]
  · rw [s₀c_F_bot (by have := c.gradeP_le_two; omega),
      ite_eq_right (by rw [← gradeP_le_of_proper hd hc]; exact h1)]

end Cells

/-! ### Facts about respecting labellings at grade two -/

section Inputs

theorem h₁₂ : GradedLe ((Finset.univ : Finset (Fin 4)), 1) (Finset.univ, 2) :=
  ⟨Finset.Subset.refl _, by decide⟩

/-- Grade-two proper cells are labelled `⊥` under any respecting labelling. -/
theorem proper_two_eq_bot' {BJ : Finset (Fin 4) × ℕ} {r : D₂.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow rows₃ BJ r) (d : D₂.below BJ) (hd : IsProper d.1)
    (hg : D₂.grade d.1 = 2) : r d = ⊥ := by
  obtain ⟨g, σ, hw, heq⟩ := TransformsTo.witness (hr.locality d)
  have h := heq ⟨d.1, GradedLe.refl _⟩
  have e : CellScheme.below.incl d ⟨d.1, GradedLe.refl _⟩ = d := Subtype.ext rfl
  rw [e, min_self, rows₃_E_proper_two hd hg ⟨d.1, GradedLe.refl _⟩, hw.bot] at h
  rw [h]; exact min_eq_left bot_le

/-- The old level-two witness of a protected old face is at most its level-one witness. -/
theorem s₀old_le_H₀old_of_respects {BJ : Finset (Fin 4) × ℕ} {r : D₂.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow rows₃ BJ r) (hs : GradedLe (D₂.cell s₀old) BJ)
    (hH : GradedLe (D₂.cell H₀old) BJ) : r ⟨s₀old, hs⟩ ≤ r ⟨H₀old, hH⟩ := by
  have hHs : GradedLe (D₂.cell H₀old) (D₂.cell s₀old) :=
    ⟨by change D₂.scope H₀old ⊆ D₂.scope s₀old; rw [scope_s₀old]; exact scope_castAdd_sub _,
     by change D₂.grade H₀old ≤ D₂.grade s₀old; rw [grade_H₀old, grade_s₀old]; decide⟩
  have h := hr.probe_ge_of_row_eq ⟨s₀old, hs⟩ ⟨H₀old, hHs⟩ ⟨s₀old, GradedLe.refl _⟩ (by
      change rows₃.E s₀old ⟨H₀old, hHs⟩ = rows₃.E s₀old ⟨s₀old, GradedLe.refl _⟩
      rw [rows₃_E_s₀old ⟨H₀old, hHs⟩, rows₃_E_s₀old ⟨s₀old, GradedLe.refl _⟩]
      change family₂.rowX s₀X (family₂.e.symm (ret₂ H₀old)) =
        family₂.rowX s₀X (family₂.e.symm (ret₂ s₀old))
      rw [ret₂_H₀old, ret₂_s₀old, Equiv.symm_apply_apply, Equiv.symm_apply_apply, rowX_s₀_H,
        rowX_s₀_s])
    (by rw [grade_H₀old, grade_s₀old]; decide)
  have e1 : CellScheme.below.incl ⟨s₀old, hs⟩ ⟨H₀old, hHs⟩ = ⟨H₀old, hH⟩ := Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨s₀old, hs⟩ ⟨s₀old, GradedLe.refl _⟩ = ⟨s₀old, hs⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.trans (min_le_left _ _)

theorem s₀new_le_H₀new_of_respects {BJ : Finset (Fin 4) × ℕ} {r : D₂.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow rows₃ BJ r) (hs : GradedLe (D₂.cell s₀new) BJ)
    (hH : GradedLe (D₂.cell H₀new) BJ) : r ⟨s₀new, hs⟩ ≤ r ⟨H₀new, hH⟩ := by
  have hHs : GradedLe (D₂.cell H₀new) (D₂.cell s₀new) :=
    ⟨by change D₂.scope H₀new ⊆ D₂.scope s₀new; rw [scope_H₀new, scope_s₀new],
     by change D₂.grade H₀new ≤ D₂.grade s₀new; rw [grade_H₀new, grade_s₀new]; decide⟩
  have h := hr.probe_ge_of_row_eq ⟨s₀new, hs⟩ ⟨H₀new, hHs⟩ ⟨s₀new, GradedLe.refl _⟩ (by
      change rows₃.E s₀new ⟨H₀new, hHs⟩ = rows₃.E s₀new ⟨s₀new, GradedLe.refl _⟩
      rw [rows₃_E_s₀new ⟨H₀new, hHs⟩, rows₃_E_s₀new ⟨s₀new, GradedLe.refl _⟩]
      change family₂.rowX s₀X (family₂.e.symm (ret₂ H₀new)) =
        family₂.rowX s₀X (family₂.e.symm (ret₂ s₀new))
      rw [ret₂_H₀new, ret₂_s₀new, Equiv.symm_apply_apply, Equiv.symm_apply_apply, rowX_s₀_H,
        rowX_s₀_s])
    (by rw [grade_H₀new, grade_s₀new]; decide)
  have e1 : CellScheme.below.incl ⟨s₀new, hs⟩ ⟨H₀new, hHs⟩ = ⟨H₀new, hH⟩ := Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨s₀new, hs⟩ ⟨s₀new, GradedLe.refl _⟩ = ⟨s₀new, hs⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.trans (min_le_left _ _)

end Inputs

/-! ## Stage C1: the three retuning rules -/

section Rules

/-- The properties a retuned grade-two parameter set must have. -/
structure Retuned (vP x₀q x₁q Hq γ : ExtOrd) (x₀' x₁' H' : ExtOrd) : Prop where
  vle : vP ≤ x₀'
  le01 : x₀' ≤ x₁'
  coup : x₀' = ⊥ → x₁' = ⊥
  vis0 : SelfVis 1 x₀'
  vis1 : SelfVis 1 x₁'
  visH : SelfVis 2 H'
  Hle : H' ≤ x₁'
  vismin : SelfVis 2 (min x₀' H')
  ag0 : min x₀' γ = min x₀q γ
  ag1 : min x₁' γ = min x₁q γ
  agH : min H' γ = min Hq γ

theorem Retuned.min_bot {vP x₀q x₁q Hq γ x₀' x₁' H' : ExtOrd}
    (R : Retuned vP x₀q x₁q Hq γ x₀' x₁' H') (h : min x₀' H' = ⊥) : H' = ⊥ := by
  rcases min_eq_bot.mp h with h0 | h0
  · exact le_bot_iff.mp (R.Hle.trans (R.coup h0).le)
  · exact h0

theorem min_min_cap (a b γ : ExtOrd) : min (min a b) γ = min (min a γ) (min b γ) := by
  rw [← min_min_min_comm, min_self]

theorem Retuned.agmin {vP x₀q x₁q Hq γ x₀' x₁' H' : ExtOrd}
    (R : Retuned vP x₀q x₁q Hq γ x₀' x₁' H') :
    min (min x₀' H') γ = min (min x₀q Hq) γ := by
  rw [min_min_cap, R.ag0, R.agH, ← min_min_cap]

/-- **Only the proper value protected.** -/
theorem rule_two_v {vP vq x₀q x₁q Hq γ : ExtOrd} (hvP : SelfVis 1 vP) (hx₀ : SelfVis 1 x₀q)
    (hx₁ : SelfVis 1 x₁q) (hH : SelfVis 2 Hq) (hvq0 : vq ≤ x₀q) (h01 : x₀q ≤ x₁q)
    (hcoup : x₀q = ⊥ → x₁q = ⊥) (hHle : Hq ≤ x₁q) (hmin : SelfVis 2 (min x₀q Hq))
    (hγ : SelfVis 2 γ) (hag : min vq γ = min vP γ) :
    ∃ x₀' x₁' H' : ExtOrd, Retuned vP x₀q x₁q Hq γ x₀' x₁' H' := by
  refine ⟨closeH Hq (max x₀q vP), max x₁q (closeH Hq (max x₀q vP)), Hq, ?_⟩
  have hu : SelfVis 1 (max x₀q vP) := selfVis_max hx₀ hvP
  have hagu : min (max x₀q vP) γ = min x₀q γ := by
    rw [min_max_distrib_right, ← hag, max_eq_left (min_le_min hvq0 le_rfl)]
  refine ⟨(le_max_right _ _).trans (le_closeH _ _), le_max_right _ _, ?_,
    closeH_selfVis₁ hu (hH.mono (by omega)),
    selfVis_max hx₁ (closeH_selfVis₁ hu (hH.mono (by omega))), hH,
    hHle.trans (le_max_left _ _), selfVis_min_closeH hH _, ?_, ?_, rfl⟩
  · intro h0
    have h1 := (closeH_eq_bot_iff _ _).mp h0
    have h2 : x₀q = ⊥ := le_bot_iff.mp (h1 ▸ le_max_left x₀q vP)
    rw [hcoup h2, h0, max_self]
  · rw [min_closeH_cap hγ, hagu, closeH_min_eq_of_visible hmin hγ]
  · rw [min_max_distrib_right, min_closeH_cap hγ, hagu, closeH_min_eq_of_visible hmin hγ,
      max_eq_left (min_le_min h01 le_rfl)]

/-- **The old face protected.** -/
theorem rule_two_old {vP x₀q x₁q Hq γ x_p h_p : ExtOrd} (hx₁ : SelfVis 1 x₁q)
    (hH : SelfVis 2 Hq) (h01 : x₀q ≤ x₁q) (hcoup : x₀q = ⊥ → x₁q = ⊥) (hHle : Hq ≤ x₁q)
    (hHbot : min x₀q Hq = ⊥ → Hq = ⊥) (hxp : SelfVis 1 x_p) (hhp : SelfVis 2 h_p)
    (hvxp : vP ≤ x_p) (hhx : h_p ≤ x_p) (hagx : min x₀q γ = min x_p γ)
    (hagh : min (min x₀q Hq) γ = min h_p γ) :
    ∃ x₀' x₁' H' : ExtOrd, Retuned vP x₀q x₁q Hq γ x₀' x₁' H' ∧ x₀' = x_p ∧ min x₀' H' = h_p := by
  by_cases hb : x_p = ⊥
  · have hhb : h_p = ⊥ := le_bot_iff.mp (hb ▸ hhx)
    have hx0 : min x₀q γ = ⊥ := by rw [hagx, hb, min_eq_left bot_le]
    refine ⟨⊥, ⊥, ⊥, ⟨hb ▸ hvxp, le_rfl, fun _ => rfl, selfVis_bot 1, selfVis_bot 1,
      selfVis_bot 2, le_rfl, by rw [min_self]; exact selfVis_bot 2, ?_, ?_, ?_⟩, hb.symm,
      by rw [min_self, hhb]⟩
    · rw [min_eq_left bot_le, hx0]
    · rw [min_eq_left bot_le]
      rcases min_eq_bot.mp hx0 with h0 | h0
      · rw [hcoup h0, min_eq_left bot_le]
      · rw [h0, min_eq_right bot_le]
    · rw [min_eq_left bot_le]
      rcases min_eq_bot.mp hx0 with h0 | h0
      · rw [hHbot (by rw [h0, min_eq_left bot_le]), min_eq_left bot_le]
      · rw [h0, min_eq_right bot_le]
  · have hag1 : min (max x₁q x_p) γ = min x₁q γ := by
      rw [min_max_distrib_right, ← hagx, max_eq_left (min_le_min h01 le_rfl)]
    by_cases hlt : h_p < x_p
    · -- the strict branch: `H' = h_p` is forced
      refine ⟨x_p, max x₁q x_p, h_p, ⟨hvxp, le_max_right _ _, fun h => absurd h hb, hxp,
        selfVis_max hx₁ hxp, hhp, hhx.trans (le_max_right _ _), by rw [min_eq_right hhx]; exact hhp,
        hagx.symm, hag1, ?_⟩, rfl, min_eq_right hhx⟩
      -- min h_p γ = min Hq γ
      have hagh' : min (min x₀q γ) (min Hq γ) = min h_p γ := by rw [← min_min_cap]; exact hagh
      rcases le_total (min Hq γ) (min x₀q γ) with hBA | hAB
      · rw [min_eq_right hBA] at hagh'
        exact hagh'.symm
      · rw [min_eq_left hAB] at hagh'
        -- `min x₀q γ = min h_p γ` with `h_p < x_p` forces `γ ≤ h_p`
        rcases lt_or_ge h_p γ with hhγ | hγh
        · exfalso
          rw [min_eq_left hhγ.le, hagx] at hagh'
          exact absurd hagh' (ne_of_gt (lt_min hlt hhγ))
        · rw [min_eq_right hγh]
          apply le_antisymm
          · calc γ = min h_p γ := (min_eq_right hγh).symm
              _ = min x₀q γ := hagh'.symm
              _ ≤ min Hq γ := hAB
          · exact min_le_right _ _
    · have hxe : h_p = x_p := le_antisymm hhx (not_lt.mp hlt)
      have hagh' : min (min x₀q γ) (min Hq γ) = min h_p γ := by rw [← min_min_cap]; exact hagh
      have hAB : min x₀q γ ≤ min Hq γ := by
        rw [← min_eq_left_iff, hagh', hxe, ← hagx]
      refine ⟨x_p, max x₁q x_p, max h_p Hq, ⟨hvxp, le_max_right _ _, fun h => absurd h hb, hxp,
        selfVis_max hx₁ hxp, selfVis_max hhp hH, max_le (hhx.trans (le_max_right _ _))
          (hHle.trans (le_max_left _ _)), ?_, hagx.symm, hag1, ?_⟩, rfl, ?_⟩
      · rw [min_eq_left (hxe ▸ le_max_left h_p Hq)]; exact hxe ▸ hhp
      · rw [min_max_distrib_right, hxe, ← hagx, max_eq_right hAB]
      · rw [min_eq_left (hxe ▸ le_max_left h_p Hq)]; exact hxe.symm

/-- **The copy face protected.** -/
theorem rule_two_copy {vP vq x₀q x₁q Hq γ x_p h_p : ExtOrd} (hvP : SelfVis 1 vP)
    (hx₀ : SelfVis 1 x₀q) (hvq0 : vq ≤ x₀q) (h01 : x₀q ≤ x₁q)
    (hcoup : x₀q = ⊥ → x₁q = ⊥) (hmin : SelfVis 2 (min x₀q Hq)) (hγ : SelfVis 2 γ)
    (hag : min vq γ = min vP γ) (hxp : SelfVis 1 x_p) (hhp : SelfVis 2 h_p)
    (hvxp : vP ≤ x_p) (hhx : h_p ≤ x_p) (hagx : min x₁q γ = min x_p γ)
    (hagh : min Hq γ = min h_p γ) :
    ∃ x₀' x₁' H' : ExtOrd, Retuned vP x₀q x₁q Hq γ x₀' x₁' H' ∧ x₁' = x_p ∧ H' = h_p := by
  set t := max vP (min x₀q x_p) with ht
  have htle : t ≤ x_p := max_le hvxp (min_le_right _ _)
  have htvis : SelfVis 1 t := selfVis_max hvP (selfVis_min' hx₀ hxp)
  have hagt : min t γ = min x₀q γ := by
    rw [ht, min_max_distrib_right, ← hag, min_assoc, ← hagx, ← min_assoc, min_eq_left h01,
      max_eq_right (min_le_min hvq0 le_rfl)]
  by_cases hb : t = ⊥
  · -- the bottom fallback
    have hvb : vP = ⊥ := le_bot_iff.mp (hb ▸ le_max_left vP (min x₀q x_p))
    have hagx0 : min x_p γ = min x₀q γ := by
      have h1 : min x₀q x_p = ⊥ := le_bot_iff.mp (hb ▸ le_max_right vP (min x₀q x_p))
      rcases min_eq_bot.mp h1 with h0 | h0
      · have h2 : min x₁q γ = ⊥ := by rw [hcoup h0, min_eq_left bot_le]
        rw [hagx] at h2
        rw [h2, h0, min_eq_left bot_le]
      · rw [h0, min_eq_left bot_le]
        exact ((min_le_min h01 le_rfl).trans (by rw [hagx, h0, min_eq_left bot_le])
          |> le_bot_iff.mp).symm
    refine ⟨x_p, x_p, h_p, ⟨hvxp, le_rfl, fun h => h, hxp, hxp, hhp, hhx,
      by rw [min_eq_right hhx]; exact hhp, hagx0, hagx.symm, hagh.symm⟩, rfl, rfl⟩
  · refine ⟨closeH h_p t, x_p, h_p, ⟨(le_max_left _ _).trans (le_closeH _ _),
      (closeH_le _ _).trans (max_le htle hhx), fun h => absurd ((closeH_eq_bot_iff _ _).mp h) hb,
      closeH_selfVis₁ htvis (hhp.mono (by omega)), hxp, hhp, hhx, selfVis_min_closeH hhp _, ?_,
      hagx.symm, hagh.symm⟩, rfl, rfl⟩
    rw [min_closeH_cap hγ, hagt, ← hagh, closeH_min_eq_of_visible hmin hγ]

end Rules

/-! ## Stage C2: the retuned labelling and the grade-two obligation -/

section RetuneTwo

open Classical in
/-- **The retuned labelling at grade two.** -/
noncomputable def retune₂ (C : Finset (Fin 4)) (p : D₂.below (C, 2) → ExtOrd)
    (x₀' x₁' H' vP : ExtOrd) (d : D₂.below (Finset.univ, 2)) : ExtOrd :=
  if hd : GradedLe (D₂.cell d.1) (C, 2) then p ⟨d.1, hd⟩
  else if d.1 = H₀old then x₀' else if d.1 = H₀new ∨ d.1 = U_H then x₁'
  else if d.1 = s₀old then min x₀' H' else if d.1 = s₀new ∨ d.1 = U_S then H'
  else if D₂.grade d.1 = 2 then ⊥ else vP

variable {C : Finset (Fin 4)} {p : D₂.below (C, 2) → ExtOrd} {x₀' x₁' H' vP : ExtOrd}

theorem retune₂_in (d : D₂.below (Finset.univ, 2)) (hd : GradedLe (D₂.cell d.1) (C, 2)) :
    retune₂ C p x₀' x₁' H' vP d = p ⟨d.1, hd⟩ := by
  classical
  unfold retune₂; rw [dite_of_pos hd]
theorem retune₂_H₀old (hA : ¬ GradedLe (D₂.cell H₀old) (C, 2)) :
    retune₂ C p x₀' x₁' H' vP ⟨H₀old, memH₀old₂⟩ = x₀' := by
  classical
  unfold retune₂; rw [dite_of_neg hA, ite_eq_left rfl]
theorem retune₂_H₀new (hB : ¬ GradedLe (D₂.cell H₀new) (C, 2)) :
    retune₂ C p x₀' x₁' H' vP ⟨H₀new, memH₀new₂⟩ = x₁' := by
  classical
  unfold retune₂; rw [dite_of_neg hB, ite_eq_right H₀old_ne_H₀new.symm, ite_eq_left (Or.inl rfl)]
theorem retune₂_U_H (hU : ¬ GradedLe (D₂.cell U_H) (C, 2)) :
    retune₂ C p x₀' x₁' H' vP ⟨U_H, memU_H₂⟩ = x₁' := by
  classical
  unfold retune₂; rw [dite_of_neg hU, ite_eq_right H₀old_ne_U_H.symm, ite_eq_left (Or.inr rfl)]
theorem s₀old_ne_U_H : s₀old ≠ U_H := castAdd_ne_fullCell _ H₀X rfl
theorem s₀new_ne_H₀old : s₀new ≠ H₀old := fun h => H₀old_ne_s₀new h.symm
theorem s₀new_ne_H₀new : s₀new ≠ H₀new :=
  ne_of_ret_ne (by rw [ret₂_s₀new, ret₂_H₀new]; exact ret_s₀_ne_H₀)
theorem s₀new_ne_U_H : s₀new ≠ U_H :=
  ne_of_ret_ne (by rw [ret₂_s₀new, ret₂_U_H]; exact ret_s₀_ne_H₀)
theorem s₀new_ne_s₀old : s₀new ≠ s₀old := fun h => s₀old_ne_s₀new h.symm
theorem U_S_ne_H₀old : U_S ≠ H₀old := fun h => H₀old_ne_U_S h.symm
theorem U_S_ne_H₀new : U_S ≠ H₀new :=
  ne_of_ret_ne (by rw [ret₂_U_S, ret₂_H₀new]; exact ret_s₀_ne_H₀)
theorem U_S_ne_s₀old : U_S ≠ s₀old := fun h => s₀old_ne_U_S h.symm
theorem s₀old_ne_H₀new : s₀old ≠ H₀new := fun h =>
  three_not_mem_scope_s₀old (h ▸ three_mem_scope_H₀new)

theorem retune₂_s₀old (hs : ¬ GradedLe (D₂.cell s₀old) (C, 2)) :
    retune₂ C p x₀' x₁' H' vP ⟨s₀old, mems₀old₂⟩ = min x₀' H' := by
  classical
  have h2 : ¬ (s₀old = H₀new ∨ s₀old = U_H) := by
    rintro (h | h)
    · exact s₀old_ne_H₀new h
    · exact s₀old_ne_U_H h
  unfold retune₂
  rw [dite_of_neg hs, ite_eq_right s₀old_ne_H₀old, ite_eq_right h2, ite_eq_left rfl]
theorem retune₂_s₀new (hs : ¬ GradedLe (D₂.cell s₀new) (C, 2)) :
    retune₂ C p x₀' x₁' H' vP ⟨s₀new, mems₀new₂⟩ = H' := by
  classical
  have h2 : ¬ (s₀new = H₀new ∨ s₀new = U_H) := by
    rintro (h | h)
    · exact s₀new_ne_H₀new h
    · exact s₀new_ne_U_H h
  unfold retune₂
  rw [dite_of_neg hs, ite_eq_right s₀new_ne_H₀old, ite_eq_right h2,
    ite_eq_right s₀new_ne_s₀old, ite_eq_left (Or.inl rfl)]
theorem retune₂_U_S (hU : ¬ GradedLe (D₂.cell U_S) (C, 2)) :
    retune₂ C p x₀' x₁' H' vP ⟨U_S, memU₂⟩ = H' := by
  classical
  have h2 : ¬ (U_S = H₀new ∨ U_S = U_H) := by
    rintro (h | h)
    · exact U_S_ne_H₀new h
    · exact U_S_ne_U_H h
  unfold retune₂
  rw [dite_of_neg hU, ite_eq_right U_S_ne_H₀old, ite_eq_right h2, ite_eq_right U_S_ne_s₀old,
    ite_eq_left (Or.inr rfl)]
theorem retune₂_proper (d : D₂.below (Finset.univ, 2)) (hd : IsProper d.1)
    (hdC : ¬ GradedLe (D₂.cell d.1) (C, 2)) :
    retune₂ C p x₀' x₁' H' vP d = if D₂.grade d.1 = 2 then ⊥ else vP := by
  classical
  have h1 : ¬ d.1 = H₀old := fun e => not_isProper_of_ret rfl ret₂_H₀old (e ▸ hd)
  have h2 : ¬ (d.1 = H₀new ∨ d.1 = U_H) := by
    rintro (e | e)
    · exact not_isProper_of_ret rfl ret₂_H₀new (e ▸ hd)
    · exact not_isProper_of_ret rfl ret₂_U_H (e ▸ hd)
  have h3 : ¬ d.1 = s₀old := fun e => not_isProper_of_ret rfl ret₂_s₀old (e ▸ hd)
  have h4 : ¬ (d.1 = s₀new ∨ d.1 = U_S) := by
    rintro (e | e)
    · exact not_isProper_of_ret rfl ret₂_s₀new (e ▸ hd)
    · exact not_isProper_of_ret rfl ret₂_U_S (e ▸ hd)
  unfold retune₂
  rw [dite_of_neg hdC, ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, ite_eq_right h4]

end RetuneTwo

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.CoupledGradeTwoEndpoint
section _Consolidated_006

/-! # The grade-two endpoint: one sufficiency lemma, the three rules cashed out

**The sufficiency lemma** (`respects_of_shape₂`): a labelling of the full grade-two lower set
`(univ, 2)` in the **value shape** `Shape₂` — the four parameters `(vP, x₀', x₁', H')` at the six
named cells (`x₀'` at the old occurrence, `x₁'` at the copy and the grade-one controller,
`min x₀' H'` at the old level-two witness, `H'` at its copy and the grade-two controller), the
proper value `vP` at the proper grade-one cells, `⊥` at the proper grade-two cells — respects the
frozen rows `rows₃` whenever the parameters are **legal** (`Legal₂`: `vP` grade-one self-visible
and below `x₀'`; `x₀' ≤ x₁'` grade-one self-visible and bottom-coupled; `H' ≤ x₁'` and
`min x₀' H'` grade-two self-visible).  Orderliness is the visibility fields; locality uses the
limit-step witnesses at the three grade-one rows (with `Witness.raise` at `ω·2+2` at the grade-one
controller), the strip witness `Witness.strip` at the two level-two witnesses, and the strip raised
at `ω·2+3` at the grade-two controller — where the bottom case is exactly the coupling
`min x₀' H' = ⊥ → H' = ⊥` (`Legal₂.min_bot`); availability is the case analysis of `two_cases`,
with the new scope facts `not_isProper_of_A_sub`/`not_isProper_of_B_sub` (no proper cell's scope
contains a face) closing the proper grade-two controller cases.  The lemma is proved once and
serves all three retuning rules.

**The endpoint** (`properToFull₃_two`): the grade-two scope-changing case of the coupled
semantics' bountifulness — a respecting labelling of a proper pair `(C, 2)` and one of `(univ, 2)`
agreeing below a grade-two self-visible `γ` on the pair have a common respecting labelling of
`(univ, 2)`, literal on the pair and agreeing with the second below `γ`.  The inputs' constraints
are read off the actual cells (the grade-one triple through the restriction to `(univ, 1)`, the
high label through `CoupledGradeTwoConstraints`); the protected face — old, copy, or neither —
selects the rule (`rule_two_old`, `rule_two_copy`, `rule_two_v`), whose `Retuned` output is legal
(`Retuned.legal`) and whose literal-preservation clauses put `retune₂` in the value shape; capped
agreement is the rule's agreement fields.  `properToFull₃_of_le_two` is the obligation
`ProperToFull₃Low` for every target grade `j ≤ 2`, by the same-grade case at `(univ, i)` followed
by `bountiful_full_scope` up to `(univ, j)`.

Not done: grade three (`ProperToFull₃Low` at `j = 3`), whose duplicate graded indices break the
uniqueness argument used here.  Construction-private.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-! ## Scope facts about proper cells -/

section Scopes

/-- No proper cell's scope contains the old face `{0, 1, 2}`. -/
theorem not_isProper_of_A_sub {d : Cell D₂} (hd : ¬ mute₂ d)
    (h : ({0, 1, 2} : Finset (Fin 4)) ⊆ D₂.scope d) : ¬ IsProper d := by
  rintro ⟨c, hc⟩
  have h1 : (Finset.univ : Finset (Fin 3)) ⊆ C₂.scope (ret₂ d) := by
    rw [scope_ret₂ d hd]; exact univ_sub_fold_A.trans (Finset.image_subset_image h)
  rw [Family.scope_eq, hc] at h1
  exact Prop3.scope_ne_univ c (Finset.univ_subset_iff.mp h1)

/-- No proper cell's scope contains the copy face `{1, 2, 3}`. -/
theorem not_isProper_of_B_sub {d : Cell D₂} (hd : ¬ mute₂ d)
    (h : ({1, 2, 3} : Finset (Fin 4)) ⊆ D₂.scope d) : ¬ IsProper d := by
  rintro ⟨c, hc⟩
  have h1 : (Finset.univ : Finset (Fin 3)) ⊆ C₂.scope (ret₂ d) := by
    rw [scope_ret₂ d hd]; exact univ_sub_fold_B.trans (Finset.image_subset_image h)
  rw [Family.scope_eq, hc] at h1
  exact Prop3.scope_ne_univ c (Finset.univ_subset_iff.mp h1)

theorem scope_H₀old' : D₂.scope H₀old = {0, 1, 2} := by
  change (D₂.cell H₀old).1 = _; unfold H₀old; rw [cell_castAdd_X]; decide

/-- A cell of graded index `({c}, 1)` is proper. -/
theorem isProper_of_cell_singleton (x : Cell D₂) (c : Fin 4) (hx : D₂.cell x = ({c}, 1)) :
    IsProper x := by
  have hnm : ¬ mute₂ x := fun hm => by
    change D₂.cell x = _ at hm; rw [hx] at hm
    have := congrArg Prod.snd hm; change (1 : ℕ) = 4 at this; omega
  have hg : D₂.grade x ≤ 1 := by change (D₂.cell x).2 ≤ 1; rw [hx]
  have hcard : (D₂.scope x).card = 1 := by change (D₂.cell x).1.card = 1; rw [hx]; simp
  rcases one_cases hnm hg with rfl | rfl | rfl | hp
  · exfalso; rw [scope_H₀old'] at hcard; exact absurd hcard (by decide)
  · exfalso; rw [scope_H₀new] at hcard; exact absurd hcard (by decide)
  · exfalso
    change (D₂.cell U_H).1.card = 1 at hcard
    rw [cell_U_H, Finset.card_univ, Fintype.card_fin] at hcard; omega
  · exact hp

theorem selfVis_of_respects {BJ : Finset (Fin 4) × ℕ} {r : D₂.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow rows₃ BJ r) (d : D₂.below BJ) :
    SelfVis (D₂.grade d.1) (r d) := (hr.orderly d).symm

end Scopes

/-! ## The sufficiency lemma -/

section Sufficiency

/-- **Legal grade-two parameters**: the proper value grade-one self-visible and below the old
label; the grade-one labels ordered, bottom-coupled and grade-one self-visible; the high label
grade-two self-visible and below the copy label; the old high label grade-two self-visible. -/
structure Legal₂ (vP x₀' x₁' H' : ExtOrd) : Prop where
  visP : SelfVis 1 vP
  vle : vP ≤ x₀'
  le01 : x₀' ≤ x₁'
  coup : x₀' = ⊥ → x₁' = ⊥
  vis0 : SelfVis 1 x₀'
  vis1 : SelfVis 1 x₁'
  visH : SelfVis 2 H'
  Hle : H' ≤ x₁'
  vismin : SelfVis 2 (min x₀' H')

theorem Retuned.legal {vP x₀q x₁q Hq γ x₀' x₁' H' : ExtOrd}
    (R : Retuned vP x₀q x₁q Hq γ x₀' x₁' H') (hvP : SelfVis 1 vP) : Legal₂ vP x₀' x₁' H' :=
  ⟨hvP, R.vle, R.le01, R.coup, R.vis0, R.vis1, R.visH, R.Hle, R.vismin⟩

theorem Legal₂.min_bot {vP x₀' x₁' H' : ExtOrd} (L : Legal₂ vP x₀' x₁' H')
    (h : min x₀' H' = ⊥) : H' = ⊥ := by
  rcases min_eq_bot.mp h with h0 | h0
  · exact le_bot_iff.mp (L.Hle.trans (L.coup h0).le)
  · exact h0

/-- **The value shape** of a grade-two labelling: the parameters at the six named cells, the
proper value at the proper grade-one cells, `⊥` at the proper grade-two cells. -/
structure Shape₂ (r : D₂.below (Finset.univ, 2) → ExtOrd) (vP x₀' x₁' H' : ExtOrd) : Prop where
  at_H₀old : r ⟨H₀old, memH₀old₂⟩ = x₀'
  at_H₀new : r ⟨H₀new, memH₀new₂⟩ = x₁'
  at_U_H : r ⟨U_H, memU_H₂⟩ = x₁'
  at_s₀old : r ⟨s₀old, mems₀old₂⟩ = min x₀' H'
  at_s₀new : r ⟨s₀new, mems₀new₂⟩ = H'
  at_U_S : r ⟨U_S, memU₂⟩ = H'
  at_proper : ∀ d : D₂.below (Finset.univ, 2), IsProper d.1 →
    r d = if D₂.grade d.1 = 2 then ⊥ else vP

theorem ω2_two_lt_three : ofOrd (ω2 2) < ofOrd (ω2 3) :=
  ofOrd_lt_ofOrd.mpr (ω2_lt_ω2 (by decide))

/-- **Sufficiency**: legal parameters in the value shape give a respecting labelling of the
full grade-two lower set. -/
theorem respects_of_shape₂ {r : D₂.below (Finset.univ, 2) → ExtOrd} {vP x₀' x₁' H' : ExtOrd}
    (L : Legal₂ vP x₀' x₁' H') (S : Shape₂ r vP x₀' x₁' H') :
    RespectsSemanticsBelow rows₃ (Finset.univ, 2) r := by
  have hnm : ∀ d : D₂.below (Finset.univ, 2), ¬ mute₂ d.1 := not_mute_of_two
  have hv_low : ∀ d : D₂.below (Finset.univ, 2), IsProper d.1 → D₂.grade d.1 ≤ 1 → r d = vP :=
    fun d hd hg => by rw [S.at_proper d hd, ite_eq_right (by omega)]
  have hv_two : ∀ d : D₂.below (Finset.univ, 2), IsProper d.1 → D₂.grade d.1 = 2 → r d = ⊥ :=
    fun d hd hg => by rw [S.at_proper d hd, ite_eq_left hg]
  have hvle1 : vP ≤ x₁' := L.vle.trans L.le01
  have hmS : SelfVis 1 (min vP H') := selfVis_min' L.visP (L.visH.mono (by omega))
  have hmY : SelfVis 1 (min vP (min x₀' H')) := selfVis_min' L.visP (L.vismin.mono (by omega))
  -- every grade-one label is at most the grade-one controller's
  have hle₁ : ∀ d : D₂.below (Finset.univ, 2), D₂.grade d.1 = 1 → r d ≤ x₁' := by
    intro d hg
    rcases two_cases (hnm d) d.2.2 with h | h | h | h | h | h | ⟨h, -⟩ | ⟨-, h⟩
    · rw [show d = ⟨H₀old, memH₀old₂⟩ from Subtype.ext h, S.at_H₀old]; exact L.le01
    · rw [show d = ⟨H₀new, memH₀new₂⟩ from Subtype.ext h, S.at_H₀new]
    · rw [show d = ⟨U_H, memU_H₂⟩ from Subtype.ext h, S.at_U_H]
    · rw [h, grade_s₀old] at hg; omega
    · rw [h, grade_s₀new] at hg; omega
    · rw [h, grade_U_S] at hg; omega
    · rw [hv_low d h hg.le]; exact hvle1
    · omega
  -- every grade-two label is at most the grade-two controller's
  have hle₂ : ∀ d : D₂.below (Finset.univ, 2), D₂.grade d.1 = 2 → r d ≤ H' := by
    intro d hg
    rcases two_cases (hnm d) d.2.2 with h | h | h | h | h | h | ⟨-, h⟩ | ⟨h, -⟩
    · rw [h, grade_H₀old] at hg; omega
    · rw [h, grade_H₀new] at hg; omega
    · rw [h, grade_U_H] at hg; omega
    · rw [show d = ⟨s₀old, mems₀old₂⟩ from Subtype.ext h, S.at_s₀old]; exact min_le_right _ _
    · rw [show d = ⟨s₀new, mems₀new₂⟩ from Subtype.ext h, S.at_s₀new]
    · rw [show d = ⟨U_S, memU₂⟩ from Subtype.ext h, S.at_U_S]
    · omega
    · rw [hv_two d h hg]; exact bot_le
  refine ⟨?_, ?_, ?_⟩
  · -- orderly
    intro d
    change r d = extVisibilityReplace (r d) (D₂.grade d.1) (D₂.grade d.1)
    rcases two_cases (hnm d) d.2.2 with h | h | h | h | h | h | ⟨h, hg⟩ | ⟨h, hg⟩
    · have hg : D₂.grade d.1 = 1 := by rw [h, grade_H₀old]
      rw [hg, show d = ⟨H₀old, memH₀old₂⟩ from Subtype.ext h, S.at_H₀old]; exact L.vis0.symm
    · have hg : D₂.grade d.1 = 1 := by rw [h, grade_H₀new]
      rw [hg, show d = ⟨H₀new, memH₀new₂⟩ from Subtype.ext h, S.at_H₀new]; exact L.vis1.symm
    · have hg : D₂.grade d.1 = 1 := by rw [h, grade_U_H]
      rw [hg, show d = ⟨U_H, memU_H₂⟩ from Subtype.ext h, S.at_U_H]; exact L.vis1.symm
    · have hg : D₂.grade d.1 = 2 := by rw [h, grade_s₀old]
      rw [hg, show d = ⟨s₀old, mems₀old₂⟩ from Subtype.ext h, S.at_s₀old]; exact L.vismin.symm
    · have hg : D₂.grade d.1 = 2 := by rw [h, grade_s₀new]
      rw [hg, show d = ⟨s₀new, mems₀new₂⟩ from Subtype.ext h, S.at_s₀new]; exact L.visH.symm
    · have hg : D₂.grade d.1 = 2 := by rw [h, grade_U_S]
      rw [hg, show d = ⟨U_S, memU₂⟩ from Subtype.ext h, S.at_U_S]; exact L.visH.symm
    · rw [hv_low d h hg.le, hg]; exact L.visP.symm
    · rw [hv_two d h hg, hg]; exact (selfVis_bot 2).symm
  · -- locality
    intro Sig
    obtain ⟨x, hx⟩ := Sig
    rcases two_cases (hnm ⟨x, hx⟩) hx.2 with rfl | rfl | rfl | rfl | rfl | rfl | ⟨hP, hg⟩ | ⟨hP, hg⟩
    · -- the old occurrence: the limit step
      refine (Witness.stepLimit 1 2 L.vle L.visP L.vis0).transformsTo fun d => ?_
      rw [gTop_of_le (K := 1) (k := D₂.grade d.1) (d.2.2.trans grade_H₀old.le), min_eq_left le_top]
      change min (r (CellScheme.below.incl ⟨H₀old, hx⟩ d)) (r ⟨H₀old, memH₀old₂⟩) = _
      rw [S.at_H₀old]
      rcases below_H₀old_cases d with hd | hd
      · rw [show CellScheme.below.incl ⟨H₀old, hx⟩ d = ⟨H₀old, memH₀old₂⟩ from Subtype.ext hd,
          S.at_H₀old, min_self, rows₃_E_H₀old_self d hd, stepShifter_of_ge (ω2_ge 1)]
      · rw [hv_low (CellScheme.below.incl ⟨H₀old, hx⟩ d) hd (d.2.2.trans grade_H₀old.le),
          min_eq_left L.vle,
          rows₃_E_one_proper grade_H₀old d hd, stepShifter_of_lt (a := v₀) v₀_ne_bot v₀_lt_ω2']
    · -- the copy: the limit step
      refine (Witness.stepLimit 1 2 hvle1 L.visP L.vis1).transformsTo fun d => ?_
      rw [gTop_of_le (K := 1) (k := D₂.grade d.1) (d.2.2.trans grade_H₀new.le), min_eq_left le_top]
      change min (r (CellScheme.below.incl ⟨H₀new, hx⟩ d)) (r ⟨H₀new, memH₀new₂⟩) = _
      rw [S.at_H₀new]
      rcases below_H₀new_cases' d with hd | hd
      · rw [show CellScheme.below.incl ⟨H₀new, hx⟩ d = ⟨H₀new, memH₀new₂⟩ from Subtype.ext hd,
          S.at_H₀new, min_self, rows₃_E_H₀new_self d hd, stepShifter_of_ge (ω2_ge 1)]
      · rw [hv_low (CellScheme.below.incl ⟨H₀new, hx⟩ d) hd (d.2.2.trans grade_H₀new.le),
          min_eq_left hvle1,
          rows₃_E_one_proper grade_H₀new d hd, stepShifter_of_lt (a := v₀) v₀_ne_bot v₀_lt_ω2']
    · -- the grade-one controller: the limit step raised at the separating value
      refine ((Witness.stepLimit 1 2 L.vle L.visP L.vis0).raise 1 (fun _ hk => gTop_bot hk)
        (ξ := ω2 2) (by rw [fp_ω2]; omega) L.vis1).transformsTo fun d => ?_
      rw [gTop_of_le (K := 1) (k := D₂.grade d.1) (below_U_H_mem d).2, min_eq_left le_top]
      change min (r (CellScheme.below.incl ⟨U_H, hx⟩ d)) (r ⟨U_H, memU_H₂⟩) = _
      rw [S.at_U_H]
      rcases one_cases (not_mute_below_U_H d) (below_U_H_mem d).2 with hd | hd | hd | hd
      · rw [show CellScheme.below.incl ⟨U_H, hx⟩ d = ⟨H₀old, memH₀old₂⟩ from Subtype.ext hd,
          S.at_H₀old, min_eq_left L.le01, rows₃_E_U_H_H₀old d hd,
          raiseShifter_of_lt (ofOrd_lt_ofOrd.mpr (ω2_lt_ω2 (a := 1) (b := 2) (by decide))),
          stepShifter_of_ge (ω2_ge 1)]
      · rw [show CellScheme.below.incl ⟨U_H, hx⟩ d = ⟨H₀new, memH₀new₂⟩ from Subtype.ext hd,
          S.at_H₀new, min_self, rows₃_E_U_H_new d (Or.inl hd)]
        by_cases hb : x₀' = ⊥
        · rw [raiseShifter_of_bot (σ := stepShifter 2 vP x₀') (ξ := ω2 2) (c := x₁')
            (a := ofOrd (ω2 2)) (by rw [stepShifter_of_ge (ω2_ge 2)]; exact hb)]
          exact L.coup hb
        · rw [raiseShifter_of_ge (σ := stepShifter 2 vP x₀') (c := x₁') le_rfl
            (by rw [stepShifter_of_ge (ω2_ge 2)]; exact hb),
            stepShifter_of_ge (ω2_ge 2), max_eq_right L.le01]
      · rw [show CellScheme.below.incl ⟨U_H, hx⟩ d = ⟨U_H, memU_H₂⟩ from Subtype.ext hd,
          S.at_U_H, min_self, rows₃_E_U_H_new d (Or.inr hd)]
        by_cases hb : x₀' = ⊥
        · rw [raiseShifter_of_bot (σ := stepShifter 2 vP x₀') (ξ := ω2 2) (c := x₁')
            (a := ofOrd (ω2 2)) (by rw [stepShifter_of_ge (ω2_ge 2)]; exact hb)]
          exact L.coup hb
        · rw [raiseShifter_of_ge (σ := stepShifter 2 vP x₀') (c := x₁') le_rfl
            (by rw [stepShifter_of_ge (ω2_ge 2)]; exact hb),
            stepShifter_of_ge (ω2_ge 2), max_eq_right L.le01]
      · rw [hv_low (CellScheme.below.incl ⟨U_H, hx⟩ d) hd (below_U_H_mem d).2, min_eq_left hvle1,
          rows₃_E_one_proper grade_U_H d hd,
          raiseShifter_of_lt (v₀_lt_ω2 2), stepShifter_of_lt (a := v₀) v₀_ne_bot v₀_lt_ω2']
    · -- the old level-two witness: the strip
      refine (Witness.strip hmY L.vismin (min_le_right _ _)).transformsTo fun d => ?_
      rw [gTop_of_le (K := 2) (k := D₂.grade d.1) (d.2.2.trans grade_s₀old.le), min_eq_left le_top]
      change min (r (CellScheme.below.incl ⟨s₀old, hx⟩ d)) (r ⟨s₀old, mems₀old₂⟩) = _
      rw [S.at_s₀old, rows₃_E_s₀old d]
      rcases below_s₀old_cases d with hd | hd | hd
      · rw [show CellScheme.below.incl ⟨s₀old, hx⟩ d = ⟨H₀old, memH₀old₂⟩ from Subtype.ext hd,
          S.at_H₀old, min_eq_right (min_le_left _ _), hd, ret₂_H₀old, Equiv.symm_apply_apply,
          rowX_s₀_H, s₀c_γ_num, strip_ω2]
      · rw [show CellScheme.below.incl ⟨s₀old, hx⟩ d = ⟨s₀old, mems₀old₂⟩ from Subtype.ext hd,
          S.at_s₀old, min_self, hd, ret₂_s₀old, Equiv.symm_apply_apply, rowX_s₀_s, s₀c_γ_num,
          strip_ω2]
      · rw [rowX_s₀_of_proper (hmute_below₂ _ d.1 not_mute_s₀old d.2) hd]
        have h2 : D₂.grade d.1 ≤ 2 := d.2.2.trans grade_s₀old.le
        by_cases hg : D₂.grade d.1 ≤ 1
        · rw [ite_eq_left hg, hv_low (CellScheme.below.incl ⟨s₀old, hx⟩ d) hd hg, strip_v₀ hmY]
        · rw [ite_eq_right hg, hv_two (CellScheme.below.incl ⟨s₀old, hx⟩ d) hd
            (show D₂.grade d.1 = 2 by omega), strip_bot, min_eq_left bot_le]
    · -- the copy of the level-two witness: the strip
      refine (Witness.strip hmS L.visH (min_le_right _ _)).transformsTo fun d => ?_
      rw [gTop_of_le (K := 2) (k := D₂.grade d.1) (d.2.2.trans grade_s₀new.le), min_eq_left le_top]
      change min (r (CellScheme.below.incl ⟨s₀new, hx⟩ d)) (r ⟨s₀new, mems₀new₂⟩) = _
      rw [S.at_s₀new, rows₃_E_s₀new d]
      rcases below_s₀new_cases₂ d with hd | hd | hd
      · rw [show CellScheme.below.incl ⟨s₀new, hx⟩ d = ⟨H₀new, memH₀new₂⟩ from Subtype.ext hd,
          S.at_H₀new, min_eq_right L.Hle, hd, ret₂_H₀new, Equiv.symm_apply_apply,
          rowX_s₀_H, s₀c_γ_num, strip_ω2]
      · rw [show CellScheme.below.incl ⟨s₀new, hx⟩ d = ⟨s₀new, mems₀new₂⟩ from Subtype.ext hd,
          S.at_s₀new, min_self, hd, ret₂_s₀new, Equiv.symm_apply_apply, rowX_s₀_s, s₀c_γ_num,
          strip_ω2]
      · rw [rowX_s₀_of_proper (hmute_below₂ _ d.1 not_mute_s₀new d.2) hd]
        have h2 : D₂.grade d.1 ≤ 2 := d.2.2.trans grade_s₀new.le
        by_cases hg : D₂.grade d.1 ≤ 1
        · rw [ite_eq_left hg, hv_low (CellScheme.below.incl ⟨s₀new, hx⟩ d) hd hg, strip_v₀ hmS]
        · rw [ite_eq_right hg, hv_two (CellScheme.below.incl ⟨s₀new, hx⟩ d) hd
            (show D₂.grade d.1 = 2 by omega), strip_bot, min_eq_left bot_le]
    · -- the grade-two controller: the strip raised at the separating value
      have hmc : min vP H' ≤ min x₀' H' := min_le_min L.vle le_rfl
      refine ((Witness.strip hmS L.vismin hmc).raise 2 (fun _ hk => gTop_bot hk)
        (ξ := ω2 3) (by rw [fp_ω2]; omega) L.visH).transformsTo fun d => ?_
      rw [gTop_of_le (K := 2) (k := D₂.grade d.1) (below_U_S_mem d).2, min_eq_left le_top]
      change min (r (CellScheme.below.incl ⟨U_S, hx⟩ d)) (r ⟨U_S, memU₂⟩) = _
      rw [S.at_U_S, rows₃_E, E₃_U_S]
      have hraise_sep : raiseShifter (stripShifter (min vP H') (min x₀' H')) (ω2 3) H'
          (ofOrd (ω2 3)) = H' := by
        by_cases hb : min x₀' H' = ⊥
        · rw [raiseShifter_of_bot (by rw [strip_ω2]; exact hb)]; exact (L.min_bot hb).symm
        · rw [raiseShifter_of_ge le_rfl (by rw [strip_ω2]; exact hb), strip_ω2,
            max_eq_right (min_le_right _ _)]
      rcases two_cases (not_mute_below_U_S d) (below_U_S_mem d).2 with
        hd | hd | hd | hd | hd | hd | ⟨hd, hg⟩ | ⟨hd, hg⟩
      · rw [show CellScheme.below.incl ⟨U_S, hx⟩ d = ⟨H₀old, memH₀old₂⟩ from Subtype.ext hd,
          S.at_H₀old, hd, vS_H₀old, s₀c_γ_num, raiseShifter_of_lt ω2_two_lt_three, strip_ω2]
      · rw [show CellScheme.below.incl ⟨U_S, hx⟩ d = ⟨H₀new, memH₀new₂⟩ from Subtype.ext hd,
          S.at_H₀new, min_eq_right L.Hle, hd, vS_H₀new, γ₁_num, hraise_sep]
      · rw [show CellScheme.below.incl ⟨U_S, hx⟩ d = ⟨U_H, memU_H₂⟩ from Subtype.ext hd,
          S.at_U_H, min_eq_right L.Hle, hd, vS_U_H, γ₁_num, hraise_sep]
      · rw [show CellScheme.below.incl ⟨U_S, hx⟩ d = ⟨s₀old, mems₀old₂⟩ from Subtype.ext hd,
          S.at_s₀old, min_eq_left (min_le_right _ _), hd, vS_s₀old, s₀c_γ_num,
          raiseShifter_of_lt ω2_two_lt_three, strip_ω2]
      · rw [show CellScheme.below.incl ⟨U_S, hx⟩ d = ⟨s₀new, mems₀new₂⟩ from Subtype.ext hd,
          S.at_s₀new, min_self, hd, vS_s₀new, γ₁_num, hraise_sep]
      · rw [show CellScheme.below.incl ⟨U_S, hx⟩ d = ⟨U_S, memU₂⟩ from Subtype.ext hd,
          S.at_U_S, min_self, hd, vS_of_new ⟨Or.inr ret₂_U_S, fullCell_ne_old s₀X rfl⟩, γ₁_num,
          hraise_sep]
      · rw [hv_low (CellScheme.below.incl ⟨U_S, hx⟩ d) hd hg.le,
          vS_of_proper' (not_mute_below_U_S d) hd, ite_eq_left hg.le,
          raiseShifter_of_lt (v₀_lt_ω2 3), strip_v₀ hmS]
      · rw [hv_two (CellScheme.below.incl ⟨U_S, hx⟩ d) hd hg,
          vS_of_proper' (not_mute_below_U_S d) hd, ite_eq_right (by omega),
          raiseShifter_of_lt (bot_lt_ofOrd _), strip_bot, min_eq_left bot_le]
    · -- a proper grade-one cell: the constant row
      have hnx : ¬ mute₂ x := hnm ⟨x, hx⟩
      have hbelow : ∀ d : D₂.below (D₂.cell x), IsProper d.1 := fun d =>
        isProper_of_below hnx (hmute_below₂ x d.1 hnx d.2) d.2 (d.2.2.trans hg.le) hP
      refine transformsTo_congr rfl rfl ?_ (transformsTo_const_of_ne_bot (w := vP)
        (fun d => d.2.2.trans hg.le) (p := rows₃.E x)
        (fun d => by rw [rows₃_E_one_proper hg d (hbelow d)]; exact ofOrd_ne_bot _) L.visP)
      funext d
      rw [hv_low (CellScheme.below.incl ⟨x, hx⟩ d) (hbelow d) (d.2.2.trans hg.le),
        hv_low ⟨x, hx⟩ hP hg.le, min_self]
    · -- a proper grade-two cell: the bottom row
      refine (witness_id 2).transformsTo fun d => ?_
      change min (r (CellScheme.below.incl ⟨x, hx⟩ d)) (r ⟨x, hx⟩) =
        min (id (rows₃.E x d)) (gTop 2 (D₂.grade d.1))
      rw [hv_two ⟨x, hx⟩ hP hg, rows₃_E_proper_two hP hg d, min_eq_right bot_le]
      exact (min_eq_left bot_le).symm
  · -- availability
    intro Sig Xi₀ hs hg
    refine ⟨Xi₀, rfl, ?_⟩
    rcases two_cases (hnm Xi₀) Xi₀.2.2 with h | h | h | h | h | h | ⟨h, hgX⟩ | ⟨h, hgX⟩
    · rw [show Xi₀ = ⟨H₀old, memH₀old₂⟩ from Subtype.ext h, S.at_H₀old]
      rw [h] at hs; rw [h, grade_H₀old] at hg
      rcases two_cases (hnm Sig) Sig.2.2 with h' | h' | h' | h' | h' | h' | ⟨h', -⟩ | ⟨-, h'⟩
      · rw [show Sig = ⟨H₀old, memH₀old₂⟩ from Subtype.ext h', S.at_H₀old]
      · exact absurd (hs (h' ▸ three_mem_scope_H₀new)) three_not_mem_scope_H₀old'
      · exact absurd (hs (h' ▸ three_mem_scope_U_H)) three_not_mem_scope_H₀old'
      · rw [h', grade_s₀old] at hg; omega
      · rw [h', grade_s₀new] at hg; omega
      · rw [h', grade_U_S] at hg; omega
      · rw [hv_low Sig h' hg.le]; exact L.vle
      · omega
    · rw [show Xi₀ = ⟨H₀new, memH₀new₂⟩ from Subtype.ext h, S.at_H₀new]
      rw [h] at hs; rw [h, grade_H₀new] at hg
      rcases two_cases (hnm Sig) Sig.2.2 with h' | h' | h' | h' | h' | h' | ⟨h', -⟩ | ⟨-, h'⟩
      · exact absurd (hs (h' ▸ zero_mem_scope_H₀old)) zero_not_mem_scope_H₀new
      · rw [show Sig = ⟨H₀new, memH₀new₂⟩ from Subtype.ext h', S.at_H₀new]
      · exact absurd (hs (h' ▸ zero_mem_scope_U_H)) zero_not_mem_scope_H₀new
      · rw [h', grade_s₀old] at hg; omega
      · rw [h', grade_s₀new] at hg; omega
      · rw [h', grade_U_S] at hg; omega
      · rw [hv_low Sig h' hg.le]; exact hvle1
      · omega
    · rw [show Xi₀ = ⟨U_H, memU_H₂⟩ from Subtype.ext h, S.at_U_H]
      rw [h, grade_U_H] at hg
      exact hle₁ Sig hg
    · rw [show Xi₀ = ⟨s₀old, mems₀old₂⟩ from Subtype.ext h, S.at_s₀old]
      rw [h] at hs; rw [h, grade_s₀old] at hg
      rcases two_cases (hnm Sig) Sig.2.2 with h' | h' | h' | h' | h' | h' | ⟨-, h'⟩ | ⟨h', -⟩
      · rw [h', grade_H₀old] at hg; omega
      · rw [h', grade_H₀new] at hg; omega
      · rw [h', grade_U_H] at hg; omega
      · rw [show Sig = ⟨s₀old, mems₀old₂⟩ from Subtype.ext h', S.at_s₀old]
      · exact absurd (hs (h' ▸ three_mem_scope_s₀new)) three_not_mem_scope_s₀old
      · exact absurd (hs (h' ▸ three_mem_scope_U_S)) three_not_mem_scope_s₀old
      · omega
      · rw [hv_two Sig h' hg]; exact bot_le
    · rw [show Xi₀ = ⟨s₀new, mems₀new₂⟩ from Subtype.ext h, S.at_s₀new]
      rw [h] at hs; rw [h, grade_s₀new] at hg
      rcases two_cases (hnm Sig) Sig.2.2 with h' | h' | h' | h' | h' | h' | ⟨-, h'⟩ | ⟨h', -⟩
      · rw [h', grade_H₀old] at hg; omega
      · rw [h', grade_H₀new] at hg; omega
      · rw [h', grade_U_H] at hg; omega
      · exact absurd (hs (h' ▸ zero_mem_scope_s₀old)) zero_not_mem_scope_s₀new
      · rw [show Sig = ⟨s₀new, mems₀new₂⟩ from Subtype.ext h', S.at_s₀new]
      · exact absurd (hs (h' ▸ zero_mem_scope_U_S)) zero_not_mem_scope_s₀new
      · omega
      · rw [hv_two Sig h' hg]; exact bot_le
    · rw [show Xi₀ = ⟨U_S, memU₂⟩ from Subtype.ext h, S.at_U_S]
      rw [h, grade_U_S] at hg
      exact hle₂ Sig hg
    · -- a proper grade-one cell dominates only proper cells
      rw [hgX] at hg
      have hS : IsProper Sig.1 :=
        isProper_of_below (hnm Xi₀) (hnm Sig)
          ⟨hs, by change D₂.grade Sig.1 ≤ D₂.grade Xi₀.1; rw [hg, hgX]⟩ hg.le h
      rw [hv_low Sig hS hg.le, hv_low Xi₀ h hgX.le]
    · -- a proper grade-two cell dominates only proper cells
      rw [hgX] at hg
      rw [hv_two Xi₀ h hgX]
      rcases two_cases (hnm Sig) Sig.2.2 with h' | h' | h' | h' | h' | h' | ⟨-, h'⟩ | ⟨h', -⟩
      · rw [h', grade_H₀old] at hg; omega
      · rw [h', grade_H₀new] at hg; omega
      · rw [h', grade_U_H] at hg; omega
      · exfalso
        rw [h', scope_s₀old] at hs
        exact not_isProper_of_A_sub (hnm Xi₀) hs h
      · exfalso
        rw [h', scope_s₀new] at hs
        exact not_isProper_of_B_sub (hnm Xi₀) hs h
      · exfalso
        have : ({0, 1, 2} : Finset (Fin 4)) ⊆ D₂.scope Xi₀.1 := fun i _ => hs (by
          rw [h']; change i ∈ (D₂.cell U_S).1; rw [cell_U_S]; exact Finset.mem_univ _)
        exact not_isProper_of_A_sub (hnm Xi₀) this h
      · omega
      · rw [hv_two Sig h' hg]

end Sufficiency

/-! ## The grade-two endpoint -/

section Endpoint

theorem h₁₂C (C : Finset (Fin 4)) : GradedLe (C, 1) (C, 2) :=
  ⟨Finset.Subset.refl _, by change (1 : ℕ) ≤ 2; decide⟩

/-- **The grade-two scope-changing case**: a respecting labelling of a proper pair `(C, 2)` and a
respecting labelling of `(univ, 2)` agreeing below a grade-two self-visible `γ` on the pair have
a common respecting labelling of `(univ, 2)` — literal on the pair, agreeing with the second
below `γ`. -/
theorem properToFull₃_two (C : Finset (Fin 4)) (hCI : (C, 2) ∈ Plan.gradedPlan plan₄)
    (hC : C ≠ Finset.univ) (h : GradedLe (C, 2) (Finset.univ, 2))
    (p : D₂.below (C, 2) → ExtOrd) (q : D₂.below (Finset.univ, 2) → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow rows₃ (C, 2) p)
    (hq : RespectsSemanticsBelow rows₃ (Finset.univ, 2) q)
    (hγ : extVisibilityReplace γ 2 2 = γ)
    (hagree : ∀ d : D₂.below (C, 2), min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D₂.below (Finset.univ, 2) → ExtOrd, RespectsSemanticsBelow rows₃ (Finset.univ, 2) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D₂.below (C, 2), q' (CellScheme.below.mono h d) = p d) := by
  classical
  have hγ' : SelfVis 2 γ := hγ
  -- the singleton cells: one inside `C`, and the cell `{1}`
  obtain ⟨hCp, -, hcard⟩ := Plan.mem_gradedPlan.mp hCI
  dsimp only at hCp hcard
  obtain ⟨c, hc⟩ : C.Nonempty := Finset.card_pos.mp (by omega)
  have hsing : ∀ c : Fin 4, (({c} : Finset (Fin 4)), 1) ∈ Plan.gradedPlan plan₄ := fun c =>
    Plan.mem_gradedPlan.mpr ⟨singleton_mem_plan₄ c, Nat.one_pos, by simp⟩
  have hC1 : (C, 1) ∈ Plan.gradedPlan plan₄ :=
    Plan.mem_gradedPlan.mpr ⟨hCp, Nat.one_pos, by change (1 : ℕ) ≤ C.card; omega⟩
  obtain ⟨sc, hsc⟩ := D₂_complete _ (hsing c)
  obtain ⟨s1, hs1⟩ := D₂_complete _ (hsing 1)
  obtain ⟨T, hT⟩ := D₂_complete _ hC1
  have hscC : GradedLe (D₂.cell sc) (C, 2) := by
    rw [hsc]; exact ⟨Finset.singleton_subset_iff.mpr hc, by change (1 : ℕ) ≤ 2; decide⟩
  have hscC₁ : GradedLe (D₂.cell sc) (C, 1) := by
    rw [hsc]; exact ⟨Finset.singleton_subset_iff.mpr hc, le_rfl⟩
  have hscU : GradedLe (D₂.cell sc) (Finset.univ, 2) := by
    rw [hsc]; exact ⟨Finset.subset_univ _, by change (1 : ℕ) ≤ 2; decide⟩
  have hscU₁ : GradedLe (D₂.cell sc) (Finset.univ, 1) := by
    rw [hsc]; exact ⟨Finset.subset_univ _, le_rfl⟩
  have hs1U : GradedLe (D₂.cell s1) (Finset.univ, 2) := by
    rw [hs1]; exact ⟨Finset.subset_univ _, by change (1 : ℕ) ≤ 2; decide⟩
  have hscP : IsProper sc := isProper_of_cell_singleton sc c hsc
  have hs1P : IsProper s1 := isProper_of_cell_singleton s1 1 hs1
  -- the restrictions to grade one
  have hq₁ := hq.mono h₁₂
  have hp₁ := hp.mono (h₁₂C C)
  -- the constants
  set vP := p ⟨sc, hscC⟩ with hvP
  set vq := q ⟨sc, hscU⟩ with hvq
  set x₀q := q ⟨H₀old, memH₀old₂⟩ with hx₀q
  set x₁q := q ⟨U_H, memU_H₂⟩ with hx₁q
  set Hq := q ⟨U_S, memU₂⟩ with hHq
  -- proper grade-one constancy
  have hpc : ∀ d : D₂.below (C, 2), IsProper d.1 → D₂.grade d.1 ≤ 1 → p d = vP := by
    intro d hd hg
    have := const_of_respects rfl hp₁ ⟨T, by rw [hT]; exact GradedLe.refl _⟩ hT
      ⟨d.1, ⟨d.2.1, hg⟩⟩ ⟨sc, hscC₁⟩ hd hscP
    rwa [show CellScheme.below.mono (h₁₂C C) ⟨d.1, ⟨d.2.1, hg⟩⟩ = d from Subtype.ext rfl,
      show CellScheme.below.mono (h₁₂C C) ⟨sc, hscC₁⟩ = ⟨sc, hscC⟩ from Subtype.ext rfl] at this
  have hqc : ∀ d : D₂.below (Finset.univ, 2), IsProper d.1 → D₂.grade d.1 ≤ 1 → q d = vq := by
    intro d hd hg
    have := const_of_respects rfl hq₁ ⟨U_H, memU₁⟩ cell_U_H ⟨d.1, ⟨d.2.1, hg⟩⟩ ⟨sc, hscU₁⟩ hd hscP
    rwa [show CellScheme.below.mono h₁₂ ⟨d.1, ⟨d.2.1, hg⟩⟩ = d from Subtype.ext rfl,
      show CellScheme.below.mono h₁₂ ⟨sc, hscU₁⟩ = ⟨sc, hscU⟩ from Subtype.ext rfl] at this
  -- the grade-one facts, through the restriction
  have hq1 : q ⟨H₀new, memH₀new₂⟩ = x₁q := by
    have := H₀new_eq_U_H_of_respects hq₁
    rwa [show CellScheme.below.mono h₁₂ ⟨H₀new, memB le_rfl⟩ = ⟨H₀new, memH₀new₂⟩ from
      Subtype.ext rfl, show CellScheme.below.mono h₁₂ ⟨U_H, memU₁⟩ = ⟨U_H, memU_H₂⟩ from
      Subtype.ext rfl] at this
  have hq01 : x₀q ≤ x₁q := by
    have := le_U_H_of_respects hq₁ ⟨H₀old, memA le_rfl⟩
    rwa [show CellScheme.below.mono h₁₂ ⟨H₀old, memA le_rfl⟩ = ⟨H₀old, memH₀old₂⟩ from
      Subtype.ext rfl, show CellScheme.below.mono h₁₂ ⟨U_H, memU₁⟩ = ⟨U_H, memU_H₂⟩ from
      Subtype.ext rfl] at this
  have hcoup : x₀q = ⊥ → x₁q = ⊥ := by
    have := U_H_eq_bot_of_H₀old hq₁
    rwa [show CellScheme.below.mono h₁₂ ⟨H₀old, memA le_rfl⟩ = ⟨H₀old, memH₀old₂⟩ from
      Subtype.ext rfl, show CellScheme.below.mono h₁₂ ⟨U_H, memU₁⟩ = ⟨U_H, memU_H₂⟩ from
      Subtype.ext rfl] at this
  have hvq0 : vq ≤ x₀q := by
    rw [← hqc ⟨s1, hs1U⟩ hs1P (by change (D₂.cell s1).2 ≤ 1; rw [hs1])]
    obtain ⟨Xi, hXi, hle⟩ := hq.availability ⟨s1, hs1U⟩ ⟨H₀old, memH₀old₂⟩ (by
        change (D₂.cell s1).1 ⊆ D₂.scope H₀old; rw [hs1, scope_H₀old']; decide)
      (by change (D₂.cell s1).2 = D₂.grade H₀old; rw [hs1, grade_H₀old])
    have : Xi = ⟨H₀old, memH₀old₂⟩ :=
      Subtype.ext (cell_inj_low hXi (by
        change (D₂.cell Xi.1).2 ≤ 2; rw [hXi]
        exact (show D₂.grade H₀old ≤ 2 by rw [grade_H₀old]; decide)))
    rw [this] at hle; exact hle
  have hagree_sc : min vq γ = min vP γ := by
    have := hagree ⟨sc, hscC⟩
    rwa [show CellScheme.below.mono h ⟨sc, hscC⟩ = ⟨sc, hscU⟩ from Subtype.ext rfl] at this
  -- the grade-two facts
  have hHle : Hq ≤ x₁q := U_S_le_U_H_of_respects hq
  have hy : q ⟨s₀old, mems₀old₂⟩ = min x₀q Hq := s₀old_eq_min_of_respects hq
  have hs₀new : q ⟨s₀new, mems₀new₂⟩ = Hq := s₀new_eq_U_S_of_respects hq
  have hHbot : min x₀q Hq = ⊥ → Hq = ⊥ := fun h0 => U_S_eq_bot_of_s₀old hq (hy.trans h0)
  -- self-visibility of the constants
  have hvP_vis : SelfVis 1 vP := by
    have := selfVis_of_respects hp ⟨sc, hscC⟩
    change SelfVis (D₂.grade sc) vP at this
    rwa [show D₂.grade sc = 1 by change (D₂.cell sc).2 = 1; rw [hsc]] at this
  have hx₀q_vis : SelfVis 1 x₀q := by
    have := selfVis_of_respects hq ⟨H₀old, memH₀old₂⟩
    change SelfVis (D₂.grade H₀old) x₀q at this
    rwa [grade_H₀old] at this
  have hx₁q_vis : SelfVis 1 x₁q := by
    have := selfVis_of_respects hq ⟨U_H, memU_H₂⟩
    change SelfVis (D₂.grade U_H) x₁q at this
    rwa [grade_U_H] at this
  have hH_vis : SelfVis 2 Hq := by
    have := selfVis_of_respects hq ⟨U_S, memU₂⟩
    change SelfVis (D₂.grade U_S) Hq at this
    rwa [grade_U_S] at this
  have hmin_vis : SelfVis 2 (min x₀q Hq) := by
    have := selfVis_of_respects hq ⟨s₀old, mems₀old₂⟩
    change SelfVis (D₂.grade s₀old) (q ⟨s₀old, mems₀old₂⟩) at this
    rwa [grade_s₀old, hy] at this
  -- membership of the faces in the pair
  have hAB : ¬ (GradedLe (D₂.cell H₀old) (C, 2) ∧ GradedLe (D₂.cell H₀new) (C, 2)) := by
    rintro ⟨hA, hB⟩
    apply hC
    apply Finset.eq_univ_of_forall
    intro i
    have h0 : ({0, 1, 2} : Finset (Fin 4)) ⊆ C := by
      have := hA.1; change D₂.scope H₀old ⊆ C at this; rwa [scope_H₀old'] at this
    have h3 : ({1, 2, 3} : Finset (Fin 4)) ⊆ C := by
      have := hB.1; change D₂.scope H₀new ⊆ C at this; rwa [scope_H₀new] at this
    fin_cases i
    · exact h0 (by decide)
    · exact h0 (by decide)
    · exact h0 (by decide)
    · exact h3 (by decide)
  have hUC : ¬ GradedLe (D₂.cell U_H) (C, 2) := fun hU => hC (Finset.univ_subset_iff.mp (by
    have := hU.1; rw [cell_U_H] at this; exact this))
  have hUSC : ¬ GradedLe (D₂.cell U_S) (C, 2) := fun hU => hC (Finset.univ_subset_iff.mp (by
    have := hU.1; rw [cell_U_S] at this; exact this))
  have hAs : GradedLe (D₂.cell H₀old) (C, 2) → GradedLe (D₂.cell s₀old) (C, 2) := fun hA =>
    ⟨by change D₂.scope s₀old ⊆ C; rw [scope_s₀old]; have := hA.1
        change D₂.scope H₀old ⊆ C at this; rwa [scope_H₀old'] at this,
     by change D₂.grade s₀old ≤ 2; rw [grade_s₀old]⟩
  have hsA : GradedLe (D₂.cell s₀old) (C, 2) → GradedLe (D₂.cell H₀old) (C, 2) := fun hs =>
    ⟨by change D₂.scope H₀old ⊆ C; rw [scope_H₀old']; have := hs.1
        change D₂.scope s₀old ⊆ C at this; rwa [scope_s₀old] at this,
     by change D₂.grade H₀old ≤ 2; rw [grade_H₀old]; decide⟩
  have hBs : GradedLe (D₂.cell H₀new) (C, 2) → GradedLe (D₂.cell s₀new) (C, 2) := fun hB =>
    ⟨by change D₂.scope s₀new ⊆ C; rw [scope_s₀new]; have := hB.1
        change D₂.scope H₀new ⊆ C at this; rwa [scope_H₀new] at this,
     by change D₂.grade s₀new ≤ 2; rw [grade_s₀new]⟩
  have hsB : GradedLe (D₂.cell s₀new) (C, 2) → GradedLe (D₂.cell H₀new) (C, 2) := fun hs =>
    ⟨by change D₂.scope H₀new ⊆ C; rw [scope_H₀new]; have := hs.1
        change D₂.scope s₀new ⊆ C at this; rwa [scope_s₀new] at this,
     by change D₂.grade H₀new ≤ 2; rw [grade_H₀new]; decide⟩
  -- the proper value is below a protected face's grade-one label
  have hpA : ∀ hA : GradedLe (D₂.cell H₀old) (C, 2), vP ≤ p ⟨H₀old, hA⟩ := by
    intro hA
    have hs1C : GradedLe (D₂.cell s1) (C, 2) := by
      rw [hs1]; refine ⟨Finset.singleton_subset_iff.mpr (hA.1 ?_), by change (1 : ℕ) ≤ 2; decide⟩
      change (1 : Fin 4) ∈ D₂.scope H₀old; rw [scope_H₀old']; decide
    rw [← hpc ⟨s1, hs1C⟩ hs1P (by change (D₂.cell s1).2 ≤ 1; rw [hs1])]
    obtain ⟨Xi, hXi, hle⟩ := hp.availability ⟨s1, hs1C⟩ ⟨H₀old, hA⟩ (by
        change (D₂.cell s1).1 ⊆ D₂.scope H₀old; rw [hs1, scope_H₀old']; decide)
      (by change (D₂.cell s1).2 = D₂.grade H₀old; rw [hs1, grade_H₀old])
    have : Xi = ⟨H₀old, hA⟩ :=
      Subtype.ext (cell_inj_low hXi (by
        change (D₂.cell Xi.1).2 ≤ 2; rw [hXi]
        exact (show D₂.grade H₀old ≤ 2 by rw [grade_H₀old]; decide)))
    rw [this] at hle; exact hle
  have hpB : ∀ hB : GradedLe (D₂.cell H₀new) (C, 2), vP ≤ p ⟨H₀new, hB⟩ := by
    intro hB
    have hs1C : GradedLe (D₂.cell s1) (C, 2) := by
      rw [hs1]; refine ⟨Finset.singleton_subset_iff.mpr (hB.1 ?_), by change (1 : ℕ) ≤ 2; decide⟩
      change (1 : Fin 4) ∈ D₂.scope H₀new; rw [scope_H₀new]; decide
    rw [← hpc ⟨s1, hs1C⟩ hs1P (by change (D₂.cell s1).2 ≤ 1; rw [hs1])]
    obtain ⟨Xi, hXi, hle⟩ := hp.availability ⟨s1, hs1C⟩ ⟨H₀new, hB⟩ (by
        change (D₂.cell s1).1 ⊆ D₂.scope H₀new; rw [hs1, scope_H₀new]; decide)
      (by change (D₂.cell s1).2 = D₂.grade H₀new; rw [hs1, grade_H₀new])
    have : Xi = ⟨H₀new, hB⟩ :=
      Subtype.ext (cell_inj_low hXi (by
        change (D₂.cell Xi.1).2 ≤ 2; rw [hXi]
        exact (show D₂.grade H₀new ≤ 2 by rw [grade_H₀new]; decide)))
    rw [this] at hle; exact hle
  -- the agreements at the faces
  have hagA : ∀ hA : GradedLe (D₂.cell H₀old) (C, 2), min x₀q γ = min (p ⟨H₀old, hA⟩) γ :=
    fun hA => hagree ⟨H₀old, hA⟩
  have hagB : ∀ hB : GradedLe (D₂.cell H₀new) (C, 2), min x₁q γ = min (p ⟨H₀new, hB⟩) γ :=
    fun hB => by rw [← hq1]; exact hagree ⟨H₀new, hB⟩
  have hagAs : ∀ hs : GradedLe (D₂.cell s₀old) (C, 2),
      min (min x₀q Hq) γ = min (p ⟨s₀old, hs⟩) γ := fun hs => by rw [← hy]; exact hagree ⟨s₀old, hs⟩
  have hagBs : ∀ hs : GradedLe (D₂.cell s₀new) (C, 2), min Hq γ = min (p ⟨s₀new, hs⟩) γ :=
    fun hs => by rw [← hs₀new]; exact hagree ⟨s₀new, hs⟩
  -- **the rules**
  obtain ⟨x₀', x₁', H', R, hxA, hxB, hxAs, hxBs⟩ :
      ∃ x₀' x₁' H' : ExtOrd, Retuned vP x₀q x₁q Hq γ x₀' x₁' H' ∧
        (∀ hA : GradedLe (D₂.cell H₀old) (C, 2), x₀' = p ⟨H₀old, hA⟩) ∧
        (∀ hB : GradedLe (D₂.cell H₀new) (C, 2), x₁' = p ⟨H₀new, hB⟩) ∧
        (∀ hs : GradedLe (D₂.cell s₀old) (C, 2), min x₀' H' = p ⟨s₀old, hs⟩) ∧
        (∀ hs : GradedLe (D₂.cell s₀new) (C, 2), H' = p ⟨s₀new, hs⟩) := by
    by_cases hA : GradedLe (D₂.cell H₀old) (C, 2)
    · -- the old face is protected
      have hB : ¬ GradedLe (D₂.cell H₀new) (C, 2) := fun hB => hAB ⟨hA, hB⟩
      have hxp_vis : SelfVis 1 (p ⟨H₀old, hA⟩) := by
        have := selfVis_of_respects hp ⟨H₀old, hA⟩
        change SelfVis (D₂.grade H₀old) _ at this
        rwa [grade_H₀old] at this
      have hhp_vis : SelfVis 2 (p ⟨s₀old, hAs hA⟩) := by
        have := selfVis_of_respects hp ⟨s₀old, hAs hA⟩
        change SelfVis (D₂.grade s₀old) _ at this
        rwa [grade_s₀old] at this
      obtain ⟨x₀', x₁', H', R, hx, hH⟩ := rule_two_old hx₁q_vis hH_vis hq01 hcoup hHle hHbot
        hxp_vis hhp_vis (hpA hA) (s₀old_le_H₀old_of_respects hp (hAs hA) hA) (hagA hA)
        (hagAs (hAs hA))
      exact ⟨x₀', x₁', H', R, fun _ => hx, fun hB' => absurd hB' hB, fun _ => hH,
        fun hs => absurd (hsB hs) hB⟩
    · by_cases hB : GradedLe (D₂.cell H₀new) (C, 2)
      · -- the copy face is protected
        have hxp_vis : SelfVis 1 (p ⟨H₀new, hB⟩) := by
          have := selfVis_of_respects hp ⟨H₀new, hB⟩
          change SelfVis (D₂.grade H₀new) _ at this
          rwa [grade_H₀new] at this
        have hhp_vis : SelfVis 2 (p ⟨s₀new, hBs hB⟩) := by
          have := selfVis_of_respects hp ⟨s₀new, hBs hB⟩
          change SelfVis (D₂.grade s₀new) _ at this
          rwa [grade_s₀new] at this
        obtain ⟨x₀', x₁', H', R, hx, hH⟩ := rule_two_copy hvP_vis hx₀q_vis hvq0 hq01 hcoup
          hmin_vis hγ' hagree_sc hxp_vis hhp_vis (hpB hB)
          (s₀new_le_H₀new_of_respects hp (hBs hB) hB) (hagB hB) (hagBs (hBs hB))
        exact ⟨x₀', x₁', H', R, fun hA' => absurd hA' hA, fun _ => hx,
          fun hs => absurd (hsA hs) hA, fun _ => hH⟩
      · -- only the proper value is protected
        obtain ⟨x₀', x₁', H', R⟩ := rule_two_v hvP_vis hx₀q_vis hx₁q_vis hH_vis hvq0 hq01 hcoup
          hHle hmin_vis hγ' hagree_sc
        exact ⟨x₀', x₁', H', R, fun hA' => absurd hA' hA, fun hB' => absurd hB' hB,
          fun hs => absurd (hsA hs) hA, fun hs => absurd (hsB hs) hB⟩
  -- **the retuned labelling**
  set q' := retune₂ C p x₀' x₁' H' vP with hq'def
  have S : Shape₂ q' vP x₀' x₁' H' := by
    refine ⟨?_, ?_, retune₂_U_H hUC, ?_, ?_, retune₂_U_S hUSC, ?_⟩
    · by_cases hA : GradedLe (D₂.cell H₀old) (C, 2)
      · rw [hq'def, retune₂_in ⟨H₀old, memH₀old₂⟩ hA, hxA hA]
      · exact retune₂_H₀old hA
    · by_cases hB : GradedLe (D₂.cell H₀new) (C, 2)
      · rw [hq'def, retune₂_in ⟨H₀new, memH₀new₂⟩ hB, hxB hB]
      · exact retune₂_H₀new hB
    · by_cases hs : GradedLe (D₂.cell s₀old) (C, 2)
      · rw [hq'def, retune₂_in ⟨s₀old, mems₀old₂⟩ hs, hxAs hs]
      · exact retune₂_s₀old hs
    · by_cases hs : GradedLe (D₂.cell s₀new) (C, 2)
      · rw [hq'def, retune₂_in ⟨s₀new, mems₀new₂⟩ hs, hxBs hs]
      · exact retune₂_s₀new hs
    · intro d hd
      by_cases hdC : GradedLe (D₂.cell d.1) (C, 2)
      · rw [hq'def, retune₂_in d hdC]
        by_cases hg : D₂.grade d.1 = 2
        · rw [ite_eq_left hg]; exact proper_two_eq_bot' hp ⟨d.1, hdC⟩ hd hg
        · rw [ite_eq_right hg]
          exact hpc ⟨d.1, hdC⟩ hd (show D₂.grade d.1 ≤ 1 by
            have := d.2.2; change D₂.grade d.1 ≤ 2 at this; omega)
      · exact retune₂_proper d hd hdC
  have L : Legal₂ vP x₀' x₁' H' := R.legal hvP_vis
  refine ⟨q', respects_of_shape₂ L S, ?_, ?_⟩
  · -- capped agreement
    intro d
    by_cases hdC : GradedLe (D₂.cell d.1) (C, 2)
    · rw [hq'def, retune₂_in d hdC]
      have := hagree ⟨d.1, hdC⟩
      rw [show CellScheme.below.mono h ⟨d.1, hdC⟩ = d from Subtype.ext rfl] at this
      exact this.symm
    · rcases two_cases (not_mute_of_two d) d.2.2 with h' | h' | h' | h' | h' | h' | ⟨h', hg⟩ |
        ⟨h', hg⟩
      · rw [show d = ⟨H₀old, memH₀old₂⟩ from Subtype.ext h', S.at_H₀old]; exact R.ag0
      · rw [show d = ⟨H₀new, memH₀new₂⟩ from Subtype.ext h', S.at_H₀new, hq1]; exact R.ag1
      · rw [show d = ⟨U_H, memU_H₂⟩ from Subtype.ext h', S.at_U_H]; exact R.ag1
      · rw [show d = ⟨s₀old, mems₀old₂⟩ from Subtype.ext h', S.at_s₀old, hy]; exact R.agmin
      · rw [show d = ⟨s₀new, mems₀new₂⟩ from Subtype.ext h', S.at_s₀new, hs₀new]; exact R.agH
      · rw [show d = ⟨U_S, memU₂⟩ from Subtype.ext h', S.at_U_S]; exact R.agH
      · rw [S.at_proper d h', ite_eq_right (by omega), hqc d h' hg.le]; exact hagree_sc.symm
      · rw [S.at_proper d h', ite_eq_left hg, proper_two_eq_bot hq d h' hg]
  · -- literal preservation
    intro d
    exact retune₂_in _ d.2

/-- **The scope-changing obligation at grades one and two.** -/
theorem properToFull₃_of_le_two (CI : Finset (Fin 4) × ℕ) (j : ℕ) (hj : j ≤ 2)
    (hCI : CI ∈ Plan.gradedPlan plan₄) (hC : CI.1 ≠ Finset.univ)
    (hU : (Finset.univ, j) ∈ Plan.gradedPlan plan₄) (h : GradedLe CI (Finset.univ, j))
    (p : D₂.below CI → ExtOrd) (q : D₂.below (Finset.univ, j) → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow rows₃ CI p) (hq : RespectsSemanticsBelow rows₃ (Finset.univ, j) q)
    (hγ : extVisibilityReplace γ j j = γ)
    (hagree : ∀ d : D₂.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D₂.below (Finset.univ, j) → ExtOrd, RespectsSemanticsBelow rows₃ (Finset.univ, j) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D₂.below CI, q' (CellScheme.below.mono h d) = p d) := by
  obtain ⟨C, i⟩ := CI
  obtain ⟨hCp, hi0, -⟩ := Plan.mem_gradedPlan.mp hCI
  dsimp only at hCp hi0
  have hij : i ≤ j := h.2
  have hUp : (Finset.univ : Finset (Fin 4)) ∈ plan₄ := (Plan.mem_gradedPlan.mp hU).1
  have hi : GradedLe ((Finset.univ : Finset (Fin 4)), i) (Finset.univ, j) :=
    ⟨Finset.Subset.refl _, hij⟩
  have hCi : GradedLe (C, i) (Finset.univ, i) := ⟨Finset.subset_univ _, le_rfl⟩
  have hγi : extVisibilityReplace γ i i = γ := (show SelfVis j γ from hγ).mono hij
  have hagree' : ∀ d : D₂.below (C, i),
      min (q (CellScheme.below.mono hi (CellScheme.below.mono hCi d))) γ = min (p d) γ :=
    fun d => hagree d
  -- the same-grade case at `(univ, i)`, then full-scope bountifulness up to `(univ, j)`
  have key : ∃ qᵢ : D₂.below (Finset.univ, i) → ExtOrd,
      RespectsSemanticsBelow rows₃ (Finset.univ, i) qᵢ ∧
      (∀ d, min (qᵢ d) γ = min (q (CellScheme.below.mono hi d)) γ) ∧
      (∀ d : D₂.below (C, i), qᵢ (CellScheme.below.mono hCi d) = p d) := by
    rcases (show i = 1 ∨ i = 2 by omega) with rfl | rfl
    · exact properToFull₃_one C hCI hC hCi p _ γ hp (hq.mono hi) hγi hagree'
    · exact properToFull₃_two C hCI hC hCi p _ γ hp (hq.mono hi) hγi hagree'
  obtain ⟨qᵢ, hqᵢ, hqᵢγ, hqᵢext⟩ := key
  obtain ⟨q', hq', hq'γ, hq'ext⟩ :=
    bountiful_full_scope rows₃ hi qᵢ q γ hqᵢ hq hγ (fun d => (hqᵢγ d).symm)
  refine ⟨q', hq', hq'γ, fun d => ?_⟩
  have e : CellScheme.below.mono h d =
      CellScheme.below.mono hi (CellScheme.below.mono hCi d) := rfl
  rw [e, hq'ext, hqᵢext]

end Endpoint

end VaughtConjecture.Knight

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.CoupledGradeThreeConstraints
section _Consolidated_007

/-! # Grade three of the coupled semantics' bountifulness: the constraints on the cells

The grade-three cells of `D₂` are the two old caps `a₁old`, `a₂old` (both of graded index
`({0,1,2}, 3)`), the copy `b₁new` (index `({1,2,3}, 3)`), and the three fresh full cells `A₁c`,
`A₂c`, `ub₁` (all of index `(univ, 3)`) — `three_cases`, `eq_three_of_cell`.  Availability at
grade three therefore says only that a grade-three label is below *one* of the three controllers'
(`le_controller_of_respects`); graded-index equality identifies nothing.  What identifies the
labels is the actual controllers' rows, which are frozen: `a₁`'s row reads `ω+3` at every
non-proper cell, `a₂`'s reads `ω+4` except `ω+3` at the `a₁` cells, and `b₁`'s (the labelling
`qL`) reads `ω·2+3` at the separated cells, `ω+4` at the old occurrences and the `a₂` cells,
`ω+3` at the `a₁` cells.

For a labelling `q` respecting `rows₃` on `(univ, 3)`, write `z₁ = q A₁c`, `z₂ = q A₂c`,
`w = q ub₁`.  On the actual cells:
* the controllers are ordered, `z₁ ≤ z₂ ≤ w` (`A₁c_le_A₂c_of_respects`, `A₂c_le_ub₁_of_respects`),
  hence every grade-three label is at most `w` (`le_ub₁_of_respects`);
* **the duplicates collapse onto the controllers**: `q b₁new = w` (`b₁new_eq_ub₁_of_respects`),
  `q a₂old = z₂` (`a₂old_eq_A₂c_of_respects`: `b₁`'s row reads `ω+4` at both, so their probes
  against `w` agree, and `z₂ ≤ q a₂old ≤ w`), `q a₁old = z₁` (`a₁old_eq_A₁c_of_respects`: `a₂`'s
  row reads `ω+3` at both, and `q a₁old ≤ q a₂old = z₂`);
* `w ≤ q U_S` (`ub₁_le_U_S_of_respects`: the antitone suppressor at `ω·2+3`);
* **`z₂ = min (q H₀old) w`** (`A₂c_eq_min_of_respects`: `b₁`'s row reads `ω+4` at the old
  occurrence and at `a₂`'s controller, and the grade-one probe is at most the grade-three
  suppressor because `w` is);
* `z₁ = ⊥ → z₂ = ⊥` (`A₂c_eq_bot_of_A₁c`: the sources `ω+3`, `ω+4` one step apart in one block,
  clause 5 at threshold four).
So a respecting labelling of `(univ, 3)` is a respecting labelling of `(univ, 2)` plus **two
labels** `z₁ ≤ w`, with `w ≤ q U_S`, `z₂ = min (q H₀old) w`, `z₁ ≤ z₂`, self-visibility at
three, and the bottom coupling; the six grade-three cells carry `z₁, z₂, w, z₁, z₂, w`.

Not done: the grade-three retuning (`ProperToFull₃Low` at `j = 3`).  Construction-private.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-! ## The cells of grade three -/

section Cells

theorem cell_a₁old : D₂.cell a₁old = (({0, 1, 2} : Finset (Fin 4)), 3) := by
  unfold a₁old; rw [cell_castAdd_X]
  exact Prod.ext (by decide) rfl
theorem grade_a₁old : D₂.grade a₁old = 3 := by change (D₂.cell a₁old).2 = 3; rw [cell_a₁old]
theorem grade_A₁c : D₂.grade A₁c = 3 := by change (D₂.cell A₁c).2 = 3; rw [cell_A₁c]
theorem grade_A₂c : D₂.grade A₂c = 3 := by change (D₂.cell A₂c).2 = 3; rw [cell_A₂c]
theorem not_mute_a₁old : ¬ mute₂ a₁old := not_mute₂_castAdd _
theorem not_mute_b₁new : ¬ mute₂ b₁new := not_mute_copyB _

/-- **The cells of grade three**: the two old caps, the copy of `b₁`, and the three fresh full
cells. -/
theorem three_cases {d : Cell D₂} (hd : ¬ mute₂ d) (hg : D₂.grade d = 3) :
    d = a₁old ∨ d = a₂old ∨ d = b₁new ∨ d = A₁c ∨ d = A₂c ∨ d = ub₁ := by
  rcases cell_cases d hd with ⟨i, rfl⟩ | hB | rfl | rfl | rfl | rfl | rfl
  · -- the A face
    rw [D₂_grade_castAdd, Family.grade_eq] at hg
    rcases hx : family₀.e.symm i with c | H | s | a
    · exfalso; rw [hx] at hg; change c.gradeP = 3 at hg; have := c.gradeP_le_two; omega
    · exfalso; rw [hx] at hg; change (1 : ℕ) = 3 at hg; omega
    · exfalso; rw [hx] at hg; change (2 : ℕ) = 3 at hg; omega
    · have h : a.1 ∈ ({a₁, a₂} : Finset (CappedCore3 Prop3.gradeP T₀)) := a.2
      rcases Finset.mem_insert.mp h with h | h
      · left
        have h1 : family₀.e.symm i = a₁X₀ := by
          rw [hx]
          exact congrArg (fun z : ↥family₀.S₃ => (.inr (.inr (.inr z)) : family₀.X))
            (Subtype.ext h)
        unfold a₁old; rw [← h1, Equiv.apply_symm_apply]
      · right; left
        have h1 : family₀.e.symm i = a₂X₀ := by
          rw [hx]
          exact congrArg (fun z : ↥family₀.S₃ => (.inr (.inr (.inr z)) : family₀.X))
            (Subtype.ext (Finset.mem_singleton.mp h))
        unfold a₂old; rw [← h1, Equiv.apply_symm_apply]
  · -- the B face
    right; right
    have h2 : C₁.grade (retB d) = D₂.grade d :=
      congrArg Prod.snd (cell_retB zero_not_mem_B ⟨d, hB⟩)
    rw [Family.grade_eq, hg] at h2
    rcases img_cases (family₁.e.symm (retB d)) with ⟨c, hc⟩ | h1 | h1 | h1
    · exfalso; rw [hc] at h2; change c.gradeP = 3 at h2; have := c.gradeP_le_two; omega
    · exfalso; rw [h1] at h2; change (1 : ℕ) = 3 at h2; omega
    · exfalso; rw [h1] at h2; change (2 : ℕ) = 3 at h2; omega
    · left
      rw [eq_copyB_of_B hB]; unfold b₁new; rw [← h1, Equiv.apply_symm_apply]
  · exfalso; rw [grade_U_H] at hg; omega
  · exfalso; rw [grade_U_S] at hg; omega
  · exact Or.inr (Or.inr (Or.inr (Or.inl rfl)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl))))

/-- **The three controllers**: the cells of graded index `(univ, 3)`. -/
theorem eq_three_of_cell {d : Cell D₂} (h : D₂.cell d = (Finset.univ, 3)) :
    d = A₁c ∨ d = A₂c ∨ d = ub₁ := by
  have hnm : ¬ mute₂ d := fun hm => by
    change D₂.cell d = _ at hm; rw [h] at hm
    have := congrArg Prod.snd hm; change (3 : ℕ) = 4 at this; omega
  have hg : D₂.grade d = 3 := by change (D₂.cell d).2 = 3; rw [h]
  have h3 : (3 : Fin 4) ∈ D₂.scope d := by change (3 : Fin 4) ∈ (D₂.cell d).1; rw [h]; simp
  have h0 : (0 : Fin 4) ∈ D₂.scope d := by change (0 : Fin 4) ∈ (D₂.cell d).1; rw [h]; simp
  rcases three_cases hnm hg with rfl | rfl | rfl | rfl | rfl | rfl
  · exact absurd h3 (three_not_mem_scope_castAdd _)
  · exact absurd h3 (three_not_mem_scope_castAdd _)
  · exact absurd h0 (zero_not_mem_scope_copyB _)
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)

/-! ### Memberships -/

theorem memA₁c₃ : GradedLe (D₂.cell A₁c) (Finset.univ, 3) := by
  rw [cell_A₁c]; exact GradedLe.refl _
theorem memA₂c₃ : GradedLe (D₂.cell A₂c) (Finset.univ, 3) := by
  rw [cell_A₂c]; exact GradedLe.refl _
theorem memub₁₃ : GradedLe (D₂.cell ub₁) (Finset.univ, 3) := by
  rw [cell_ub₁]; exact GradedLe.refl _
theorem mema₁old₃ : GradedLe (D₂.cell a₁old) (Finset.univ, 3) := memA' _
theorem mema₂old₃ : GradedLe (D₂.cell a₂old) (Finset.univ, 3) := memA' _
theorem memb₁new₃ : GradedLe (D₂.cell b₁new) (Finset.univ, 3) := memB' _
theorem memH₀old₃ : GradedLe (D₂.cell H₀old) (Finset.univ, 3) := memA (by decide)
theorem memU_S₃ : GradedLe (D₂.cell U_S) (Finset.univ, 3) := by
  rw [cell_U_S]; exact ⟨Finset.subset_univ _, by decide⟩

theorem H₀old_below_A₁c : GradedLe (D₂.cell H₀old) (D₂.cell A₁c) := by
  rw [cell_A₁c]; exact memH₀old₃
theorem a₁old_below_A₁c : GradedLe (D₂.cell a₁old) (D₂.cell A₁c) := by
  rw [cell_A₁c]; exact mema₁old₃
theorem A₂c_below_A₁c : GradedLe (D₂.cell A₂c) (D₂.cell A₁c) := by
  rw [cell_A₁c]; exact memA₂c₃
theorem refl_A₁c : GradedLe (D₂.cell A₁c) (D₂.cell A₁c) := GradedLe.refl _
theorem a₁old_below_A₂c : GradedLe (D₂.cell a₁old) (D₂.cell A₂c) := by
  rw [cell_A₂c]; exact mema₁old₃
theorem a₂old_below_A₂c : GradedLe (D₂.cell a₂old) (D₂.cell A₂c) := by
  rw [cell_A₂c]; exact mema₂old₃
theorem A₁c_below_A₂c : GradedLe (D₂.cell A₁c) (D₂.cell A₂c) := by
  rw [cell_A₂c]; exact memA₁c₃
theorem ub₁_below_A₂c : GradedLe (D₂.cell ub₁) (D₂.cell A₂c) := by
  rw [cell_A₂c]; exact memub₁₃
theorem refl_A₂c : GradedLe (D₂.cell A₂c) (D₂.cell A₂c) := GradedLe.refl _
theorem H₀old_below_ub₁ : GradedLe (D₂.cell H₀old) (D₂.cell ub₁) := by
  rw [cell_ub₁]; exact memH₀old₃
theorem U_S_below_ub₁ : GradedLe (D₂.cell U_S) (D₂.cell ub₁) := by
  rw [cell_ub₁]; exact memU_S₃
theorem b₁new_below_ub₁ : GradedLe (D₂.cell b₁new) (D₂.cell ub₁) := by
  rw [cell_ub₁]; exact memb₁new₃
theorem A₂c_below_ub₁ : GradedLe (D₂.cell A₂c) (D₂.cell ub₁) := by
  rw [cell_ub₁]; exact memA₂c₃
theorem refl_ub₁ : GradedLe (D₂.cell ub₁) (D₂.cell ub₁) := GradedLe.refl _
theorem a₂old_below_a₁old : GradedLe (D₂.cell a₂old) (D₂.cell a₁old) := by
  rw [cell_a₂old, cell_a₁old]; exact GradedLe.refl _
theorem refl_a₁old : GradedLe (D₂.cell a₁old) (D₂.cell a₁old) := GradedLe.refl _

/-! ### The rows at the grade-three cells -/

theorem pull_eq_rowX (x : family₂.X) {d : Cell D₂} (hd : ¬ mute₂ d) {y : family₂.X}
    (h : ret₂ d = family₂.e y) : pull x d = family₂.rowX x y := by
  rw [pull_of_not_mute _ hd, h, Equiv.symm_apply_apply]

theorem rows₃_A₁c_H₀old : rows₃.E A₁c ⟨H₀old, H₀old_below_A₁c⟩ = η₁ :=
  (E₃_A₁c _).trans ((pull_eq_rowX _ not_mute_H₀old ret₂_H₀old).trans rowX_a₁_H)
theorem rows₃_A₁c_a₁old : rows₃.E A₁c ⟨a₁old, a₁old_below_A₁c⟩ = η₁ :=
  (E₃_A₁c _).trans ((pull_eq_rowX _ not_mute_a₁old ret₂_a₁old).trans rowX_a₁_a₁)
theorem rows₃_A₁c_A₂c : rows₃.E A₁c ⟨A₂c, A₂c_below_A₁c⟩ = η₁ :=
  (E₃_A₁c _).trans ((pull_eq_rowX _ not_mute_A₂c ret₂_A₂c).trans rowX_a₁_a₂)
theorem rows₃_A₁c_self : rows₃.E A₁c ⟨A₁c, refl_A₁c⟩ = η₁ :=
  (E₃_A₁c _).trans ((pull_eq_rowX _ not_mute_A₁c ret₂_A₁c).trans rowX_a₁_a₁)

theorem rows₃_A₂c_a₁old : rows₃.E A₂c ⟨a₁old, a₁old_below_A₂c⟩ = η₁ :=
  (E₃_A₂c _).trans ((pull_eq_rowX _ not_mute_a₁old ret₂_a₁old).trans rowX_a₂_a₁)
theorem rows₃_A₂c_A₁c : rows₃.E A₂c ⟨A₁c, A₁c_below_A₂c⟩ = η₁ :=
  (E₃_A₂c _).trans ((pull_eq_rowX _ not_mute_A₁c ret₂_A₁c).trans rowX_a₂_a₁)
theorem rows₃_A₂c_a₂old : rows₃.E A₂c ⟨a₂old, a₂old_below_A₂c⟩ = γ₀ :=
  (E₃_A₂c _).trans ((pull_eq_rowX _ not_mute_a₂old ret₂_a₂old).trans rowX_a₂_a₂)
theorem rows₃_A₂c_ub₁ : rows₃.E A₂c ⟨ub₁, ub₁_below_A₂c⟩ = γ₀ :=
  (E₃_A₂c _).trans ((pull_eq_rowX _ not_mute_ub₁ ret₂_ub₁).trans rowX_a₂_b₁)
theorem rows₃_A₂c_self : rows₃.E A₂c ⟨A₂c, refl_A₂c⟩ = γ₀ :=
  (E₃_A₂c _).trans ((pull_eq_rowX _ not_mute_A₂c ret₂_A₂c).trans rowX_a₂_a₂)

theorem qL_a₂old : qL a₂old = γ₀ :=
  (qL_castAdd _).trans ((pull_eq_rowX _ not_mute_a₂old ret₂_a₂old).trans rowX_a₂_a₂)
theorem qL_b₁new : qL b₁new = γ₁ :=
  (qL_of_B (copyB_mem _)).trans ((labelQ_eq_pull _).trans
    ((pull_eq_rowX _ not_mute_b₁new ret₂_b₁new).trans rowX_b₁_b₁))

theorem rows₃_ub₁_H₀old : rows₃.E ub₁ ⟨H₀old, H₀old_below_ub₁⟩ = γ₀ :=
  (rows₃_E _ _).trans ((E₃_ub₁ _).trans qL_H₀old)
theorem rows₃_ub₁_U_S : rows₃.E ub₁ ⟨U_S, U_S_below_ub₁⟩ = γ₁ :=
  (rows₃_E _ _).trans ((E₃_ub₁ _).trans qL_U_S)
theorem rows₃_ub₁_a₂old : rows₃.E ub₁ ⟨a₂old, a₂old_below_ub₁⟩ = γ₀ :=
  (rows₃_E _ _).trans ((E₃_ub₁ _).trans qL_a₂old)
theorem rows₃_ub₁_b₁new : rows₃.E ub₁ ⟨b₁new, b₁new_below_ub₁⟩ = γ₁ :=
  (rows₃_E _ _).trans ((E₃_ub₁ _).trans qL_b₁new)
theorem rows₃_ub₁_A₂c : rows₃.E ub₁ ⟨A₂c, A₂c_below_ub₁⟩ = γ₀ :=
  (rows₃_E _ _).trans ((E₃_ub₁ _).trans qL_A₂c)
theorem rows₃_ub₁_self : rows₃.E ub₁ ⟨ub₁, refl_ub₁⟩ = γ₁ :=
  (rows₃_E _ _).trans ((E₃_ub₁ _).trans qL_ub₁)

theorem rows₃_a₁old_eq (d : D₂.below (D₂.cell a₁old)) : rows₃.E a₁old d = pull a₁X d.1 := by
  have hA : AFace a₁old := aFace_castAdd _
  rw [E₃_of_A hA, rows₂_E_eq_pull not_mute_a₁old, ret₂_a₁old, Equiv.symm_apply_apply]
theorem rows₃_a₁old_a₂old : rows₃.E a₁old ⟨a₂old, a₂old_below_a₁old⟩ = η₁ :=
  (rows₃_a₁old_eq _).trans ((pull_eq_rowX _ not_mute_a₂old ret₂_a₂old).trans rowX_a₁_a₂)
theorem rows₃_a₁old_self : rows₃.E a₁old ⟨a₁old, refl_a₁old⟩ = η₁ :=
  (rows₃_a₁old_eq _).trans ((pull_eq_rowX _ not_mute_a₁old ret₂_a₁old).trans rowX_a₁_a₁)

/-- The clause-5 step from `ω+3` to `ω+4` at threshold four. -/
theorem evr_η₁_four : extVisibilityReplace η₁ 4 4 = γ₀ := by
  rw [η₁_num, γ₀_num', extVisibilityReplace_ofOrd]
  unfold visibilityReplace
  rw [ite_eq_left (by rw [fp_ω1j]; omega)]
  unfold ordinalReplace
  rw [limitPart_mul_add]

end Cells

/-! ## The constraints on a respecting labelling of `(univ, 3)` -/

section Constraints

variable {q : D₂.below (Finset.univ, 3) → ExtOrd}
  (hq : RespectsSemanticsBelow rows₃ (Finset.univ, 3) q)
include hq

/-- **Availability at grade three**: every grade-three label is at most one of the three
controllers' labels — availability alone does not say which. -/
theorem le_controller_of_respects (d : D₂.below (Finset.univ, 3)) (hd : D₂.grade d.1 = 3) :
    q d ≤ q ⟨A₁c, memA₁c₃⟩ ∨ q d ≤ q ⟨A₂c, memA₂c₃⟩ ∨ q d ≤ q ⟨ub₁, memub₁₃⟩ := by
  obtain ⟨Xi, hXi, hle⟩ := hq.availability d ⟨ub₁, memub₁₃⟩ (by
      change D₂.scope d.1 ⊆ (D₂.cell ub₁).1; rw [cell_ub₁]; exact Finset.subset_univ _)
    (by change D₂.grade d.1 = (D₂.cell ub₁).2; rw [cell_ub₁, hd])
  rw [cell_ub₁] at hXi
  rcases eq_three_of_cell hXi with h | h | h
  · left; rw [show Xi = ⟨A₁c, memA₁c₃⟩ from Subtype.ext h] at hle; exact hle
  · right; left; rw [show Xi = ⟨A₂c, memA₂c₃⟩ from Subtype.ext h] at hle; exact hle
  · right; right; rw [show Xi = ⟨ub₁, memub₁₃⟩ from Subtype.ext h] at hle; exact hle

/-- **`a₁`'s controller is below `a₂`'s**: `a₁`'s row reads `ω+3` at both. -/
theorem A₁c_le_A₂c_of_respects : q ⟨A₁c, memA₁c₃⟩ ≤ q ⟨A₂c, memA₂c₃⟩ := by
  have h := hq.probe_eq_of_row_eq ⟨A₁c, memA₁c₃⟩ ⟨A₂c, A₂c_below_A₁c⟩ ⟨A₁c, refl_A₁c⟩
    (rows₃_A₁c_A₂c.trans rows₃_A₁c_self.symm) (by rw [grade_A₂c, grade_A₁c])
  have e1 : CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₂c, A₂c_below_A₁c⟩ = ⟨A₂c, memA₂c₃⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₁c, refl_A₁c⟩ = ⟨A₁c, memA₁c₃⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.symm.le.trans (min_le_left _ _)

/-- **`a₁`'s controller is below the old cap `a₁`.** -/
theorem A₁c_le_a₁old_of_respects : q ⟨A₁c, memA₁c₃⟩ ≤ q ⟨a₁old, mema₁old₃⟩ := by
  have h := hq.probe_eq_of_row_eq ⟨A₁c, memA₁c₃⟩ ⟨a₁old, a₁old_below_A₁c⟩ ⟨A₁c, refl_A₁c⟩
    (rows₃_A₁c_a₁old.trans rows₃_A₁c_self.symm) (by rw [grade_a₁old, grade_A₁c])
  have e1 : CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨a₁old, a₁old_below_A₁c⟩ =
      ⟨a₁old, mema₁old₃⟩ := Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₁c, refl_A₁c⟩ = ⟨A₁c, memA₁c₃⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.symm.le.trans (min_le_left _ _)

/-- **`a₂`'s controller is below `b₁`'s**: `a₂`'s row reads `ω+4` at both. -/
theorem A₂c_le_ub₁_of_respects : q ⟨A₂c, memA₂c₃⟩ ≤ q ⟨ub₁, memub₁₃⟩ := by
  have h := hq.probe_eq_of_row_eq ⟨A₂c, memA₂c₃⟩ ⟨ub₁, ub₁_below_A₂c⟩ ⟨A₂c, refl_A₂c⟩
    (rows₃_A₂c_ub₁.trans rows₃_A₂c_self.symm) (by rw [grade_ub₁, grade_A₂c])
  have e1 : CellScheme.below.incl ⟨A₂c, memA₂c₃⟩ ⟨ub₁, ub₁_below_A₂c⟩ = ⟨ub₁, memub₁₃⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨A₂c, memA₂c₃⟩ ⟨A₂c, refl_A₂c⟩ = ⟨A₂c, memA₂c₃⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.symm.le.trans (min_le_left _ _)

/-- **`a₂`'s controller is below the old cap `a₂`.** -/
theorem A₂c_le_a₂old_of_respects : q ⟨A₂c, memA₂c₃⟩ ≤ q ⟨a₂old, mema₂old₃⟩ := by
  have h := hq.probe_eq_of_row_eq ⟨A₂c, memA₂c₃⟩ ⟨a₂old, a₂old_below_A₂c⟩ ⟨A₂c, refl_A₂c⟩
    (rows₃_A₂c_a₂old.trans rows₃_A₂c_self.symm) (by rw [grade_a₂old, grade_A₂c])
  have e1 : CellScheme.below.incl ⟨A₂c, memA₂c₃⟩ ⟨a₂old, a₂old_below_A₂c⟩ =
      ⟨a₂old, mema₂old₃⟩ := Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨A₂c, memA₂c₃⟩ ⟨A₂c, refl_A₂c⟩ = ⟨A₂c, memA₂c₃⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.symm.le.trans (min_le_left _ _)

/-- **Every grade-three label is at most `b₁`'s controller's** (availability, with the
controllers ordered). -/
theorem le_ub₁_of_respects (d : D₂.below (Finset.univ, 3)) (hd : D₂.grade d.1 = 3) :
    q d ≤ q ⟨ub₁, memub₁₃⟩ := by
  rcases le_controller_of_respects hq d hd with h | h | h
  · exact h.trans ((A₁c_le_A₂c_of_respects hq).trans (A₂c_le_ub₁_of_respects hq))
  · exact h.trans (A₂c_le_ub₁_of_respects hq)
  · exact h

/-- **`b₁`'s controller is below the copy of `b₁`**: `b₁`'s row reads `ω·2+3` at both. -/
theorem ub₁_le_b₁new_of_respects : q ⟨ub₁, memub₁₃⟩ ≤ q ⟨b₁new, memb₁new₃⟩ := by
  have h := hq.probe_eq_of_row_eq ⟨ub₁, memub₁₃⟩ ⟨b₁new, b₁new_below_ub₁⟩ ⟨ub₁, refl_ub₁⟩
    (rows₃_ub₁_b₁new.trans rows₃_ub₁_self.symm) (by rw [grade_b₁new, grade_ub₁])
  have e1 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨b₁new, b₁new_below_ub₁⟩ =
      ⟨b₁new, memb₁new₃⟩ := Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨ub₁, refl_ub₁⟩ = ⟨ub₁, memub₁₃⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.symm.le.trans (min_le_left _ _)

/-- **The copy of `b₁` is labelled like its controller.** -/
theorem b₁new_eq_ub₁_of_respects : q ⟨b₁new, memb₁new₃⟩ = q ⟨ub₁, memub₁₃⟩ :=
  le_antisymm (le_ub₁_of_respects hq _ grade_b₁new) (ub₁_le_b₁new_of_respects hq)

/-- **The old cap `a₂` is labelled like its controller**: `b₁`'s row reads `ω+4` at both, so
their probes against `b₁`'s controller agree; the controller is below the cap and the cap below
`b₁`'s controller. -/
theorem a₂old_eq_A₂c_of_respects : q ⟨a₂old, mema₂old₃⟩ = q ⟨A₂c, memA₂c₃⟩ := by
  have h := hq.probe_eq_of_row_eq ⟨ub₁, memub₁₃⟩ ⟨a₂old, a₂old_below_ub₁⟩ ⟨A₂c, A₂c_below_ub₁⟩
    (rows₃_ub₁_a₂old.trans rows₃_ub₁_A₂c.symm) (by rw [grade_a₂old, grade_A₂c])
  have e1 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨a₂old, a₂old_below_ub₁⟩ =
      ⟨a₂old, mema₂old₃⟩ := Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨A₂c, A₂c_below_ub₁⟩ = ⟨A₂c, memA₂c₃⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_eq_left (le_ub₁_of_respects hq ⟨a₂old, mema₂old₃⟩ grade_a₂old),
    min_eq_left (A₂c_le_ub₁_of_respects hq)] at h
  exact h

/-- **The old cap `a₁` is below the old cap `a₂`**: `a₁`'s row reads `ω+3` at both. -/
theorem a₁old_le_a₂old_of_respects : q ⟨a₁old, mema₁old₃⟩ ≤ q ⟨a₂old, mema₂old₃⟩ := by
  have h := hq.probe_eq_of_row_eq ⟨a₁old, mema₁old₃⟩ ⟨a₂old, a₂old_below_a₁old⟩
    ⟨a₁old, refl_a₁old⟩ (rows₃_a₁old_a₂old.trans rows₃_a₁old_self.symm)
    (by rw [grade_a₂old, grade_a₁old])
  have e1 : CellScheme.below.incl ⟨a₁old, mema₁old₃⟩ ⟨a₂old, a₂old_below_a₁old⟩ =
      ⟨a₂old, mema₂old₃⟩ := Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨a₁old, mema₁old₃⟩ ⟨a₁old, refl_a₁old⟩ =
      ⟨a₁old, mema₁old₃⟩ := Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.symm.le.trans (min_le_left _ _)

/-- **The old cap `a₁` is labelled like its controller**: `a₂`'s row reads `ω+3` at both, so
their probes against `a₂`'s controller agree; the old cap `a₁` is below the old cap `a₂`, which
is `a₂`'s controller's label. -/
theorem a₁old_eq_A₁c_of_respects : q ⟨a₁old, mema₁old₃⟩ = q ⟨A₁c, memA₁c₃⟩ := by
  have h := hq.probe_eq_of_row_eq ⟨A₂c, memA₂c₃⟩ ⟨a₁old, a₁old_below_A₂c⟩ ⟨A₁c, A₁c_below_A₂c⟩
    (rows₃_A₂c_a₁old.trans rows₃_A₂c_A₁c.symm) (by rw [grade_a₁old, grade_A₁c])
  have e1 : CellScheme.below.incl ⟨A₂c, memA₂c₃⟩ ⟨a₁old, a₁old_below_A₂c⟩ =
      ⟨a₁old, mema₁old₃⟩ := Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨A₂c, memA₂c₃⟩ ⟨A₁c, A₁c_below_A₂c⟩ = ⟨A₁c, memA₁c₃⟩ :=
    Subtype.ext rfl
  have hle : q ⟨a₁old, mema₁old₃⟩ ≤ q ⟨A₂c, memA₂c₃⟩ :=
    (a₁old_le_a₂old_of_respects hq).trans (a₂old_eq_A₂c_of_respects hq).le
  rw [e1, e2, min_eq_left hle, min_eq_left (A₁c_le_A₂c_of_respects hq)] at h
  exact h

/-- **`b₁`'s controller is below the grade-two controller** (antitone suppressor at the
separating source `ω·2+3`, read at grades two and three). -/
theorem ub₁_le_U_S_of_respects : q ⟨ub₁, memub₁₃⟩ ≤ q ⟨U_S, memU_S₃⟩ := by
  have h := hq.probe_ge_of_row_eq ⟨ub₁, memub₁₃⟩ ⟨U_S, U_S_below_ub₁⟩ ⟨ub₁, refl_ub₁⟩
    (rows₃_ub₁_U_S.trans rows₃_ub₁_self.symm) (by rw [grade_U_S, grade_ub₁]; decide)
  have e1 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨U_S, U_S_below_ub₁⟩ = ⟨U_S, memU_S₃⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨ub₁, refl_ub₁⟩ = ⟨ub₁, memub₁₃⟩ :=
    Subtype.ext rfl
  rw [e1, e2, min_self] at h
  exact h.trans (min_le_left _ _)

/-- **`a₂`'s controller reads the minimum**: `q A₂c = min (q H₀old) (q ub₁)` — `b₁`'s row reads
the same source `ω+4` at the old occurrence and at `a₂`'s controller; the grade-one probe is at
most the grade-three suppressor because `b₁`'s controller's own value is. -/
theorem A₂c_eq_min_of_respects :
    q ⟨A₂c, memA₂c₃⟩ = min (q ⟨H₀old, memH₀old₃⟩) (q ⟨ub₁, memub₁₃⟩) := by
  obtain ⟨g, σ, hw, heq⟩ := TransformsTo.witness (hq.locality ⟨ub₁, memub₁₃⟩)
  have h0 : min (q ⟨H₀old, memH₀old₃⟩) (q ⟨ub₁, memub₁₃⟩) =
      min (σ (rows₃.E ub₁ ⟨H₀old, H₀old_below_ub₁⟩)) (g (D₂.grade H₀old)) :=
    heq ⟨H₀old, H₀old_below_ub₁⟩
  have hA : min (q ⟨A₂c, memA₂c₃⟩) (q ⟨ub₁, memub₁₃⟩) =
      min (σ (rows₃.E ub₁ ⟨A₂c, A₂c_below_ub₁⟩)) (g (D₂.grade A₂c)) :=
    heq ⟨A₂c, A₂c_below_ub₁⟩
  have hU : min (q ⟨ub₁, memub₁₃⟩) (q ⟨ub₁, memub₁₃⟩) =
      min (σ (rows₃.E ub₁ ⟨ub₁, refl_ub₁⟩)) (g (D₂.grade ub₁)) := heq ⟨ub₁, refl_ub₁⟩
  rw [rows₃_ub₁_H₀old, grade_H₀old] at h0
  rw [rows₃_ub₁_A₂c, grade_A₂c, min_eq_left (A₂c_le_ub₁_of_respects hq)] at hA
  rw [min_self, rows₃_ub₁_self, grade_ub₁] at hU
  have hw3 : q ⟨ub₁, memub₁₃⟩ ≤ g 3 := hU.le.trans (min_le_right _ _)
  have hg31 : g 3 ≤ g 1 := hw.anti 1 3 (by decide)
  have h1 : min (q ⟨H₀old, memH₀old₃⟩) (q ⟨ub₁, memub₁₃⟩) ≤ g 3 :=
    (min_le_right _ _).trans hw3
  calc q ⟨A₂c, memA₂c₃⟩ = min (σ γ₀) (g 3) := hA
    _ = min (min (σ γ₀) (g 1)) (g 3) := by rw [min_assoc, min_eq_right hg31]
    _ = min (min (q ⟨H₀old, memH₀old₃⟩) (q ⟨ub₁, memub₁₃⟩)) (g 3) := by rw [h0]
    _ = min (q ⟨H₀old, memH₀old₃⟩) (q ⟨ub₁, memub₁₃⟩) := min_eq_left h1

/-- **The clause-5 coupling at grade three**: the sources `ω+3` (at `a₁`) and `ω+4` (at `a₂`)
sit one step apart in one block, so `q A₁c = ⊥ → q A₂c = ⊥` (clause 5 at threshold four in
`a₂`'s controller's witness). -/
theorem A₂c_eq_bot_of_A₁c (h : q ⟨A₁c, memA₁c₃⟩ = ⊥) : q ⟨A₂c, memA₂c₃⟩ = ⊥ := by
  obtain ⟨g, σ, hw, heq⟩ := TransformsTo.witness (hq.locality ⟨A₂c, memA₂c₃⟩)
  have h1 : min (q ⟨A₁c, memA₁c₃⟩) (q ⟨A₂c, memA₂c₃⟩) =
      min (σ (rows₃.E A₂c ⟨A₁c, A₁c_below_A₂c⟩)) (g (D₂.grade A₁c)) :=
    heq ⟨A₁c, A₁c_below_A₂c⟩
  have hA : min (q ⟨A₂c, memA₂c₃⟩) (q ⟨A₂c, memA₂c₃⟩) =
      min (σ (rows₃.E A₂c ⟨A₂c, refl_A₂c⟩)) (g (D₂.grade A₂c)) := heq ⟨A₂c, refl_A₂c⟩
  rw [h, rows₃_A₂c_A₁c, grade_A₁c, min_eq_left bot_le] at h1
  rw [min_self, rows₃_A₂c_self, grade_A₂c] at hA
  rcases min_eq_bot.mp h1.symm with hσ | hg
  · have h5 := hw.clause5 η₁ 4 (by rw [hσ]; exact bot_le) 4 le_rfl
    rw [hσ, extVisibilityReplace_bot, evr_η₁_four] at h5
    rw [hA, h5]; exact min_eq_left bot_le
  · rw [hA, hg]; exact min_eq_right bot_le

/-- The grade-three labels are self-visible at three. -/
theorem selfVis_ub₁_of_respects : SelfVis 3 (q ⟨ub₁, memub₁₃⟩) := by
  have := selfVis_of_respects hq ⟨ub₁, memub₁₃⟩
  change SelfVis (D₂.grade ub₁) _ at this
  rwa [grade_ub₁] at this
theorem selfVis_A₁c_of_respects : SelfVis 3 (q ⟨A₁c, memA₁c₃⟩) := by
  have := selfVis_of_respects hq ⟨A₁c, memA₁c₃⟩
  change SelfVis (D₂.grade A₁c) _ at this
  rwa [grade_A₁c] at this

end Constraints

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.CoupledGradeThreeOrbit
section _Consolidated_008

/-! # Grade three: the moving source orbit, and the audit of the source orbits

**The generic law** (`orbit_bounds_probe`, after the research scout `orbit_bounds_controller`):
in a row transformed onto the probes `min (value e) (value c)` of a controller `c`, if the
source at `e` is the replacement `(grade c, grade c)` of the source at `d` (`grade d ≤ grade c`),
then `min (value e) (value c) ≤ R (value d)` with `R` that replacement.  When `value d < value c`
the row equation at `d` is uncapped, `σ (source d) = value d ≤ g (grade c)` (`shifter_eq_of_lt`),
so clause 5 is active at the controller's grade; otherwise inflationarity of replacement gives
the bound outright.  The same activation fixes the label at `d` under every index-`i` replacement
that fixes its source (`orbit_fixes_label`).

**The actual orbit** (`A₁c_le_R₃_of_respects`, the research scout's `actual_A₁c_bound`): the
proper source `ω+1` is replaced by `a₁`'s controller's diagonal `ω+3` at threshold three
(`v₀_orbit_three`), so `z₁ = q A₁c ≤ R₃ v` for every proper grade-one label `v` — a constraint
coupling `z₁` to the proper label that order and visibility do not give (`v = 2`, all upper labels
`ω+3` passes every constraint of `CoupledGradeThreeConstraints` and fails this one, `R₃ 2 = 3`).
The same orbit in `b₁`'s controller's row bounds the same label (`A₁c_le_R₃_of_respects'`), and
in `a₂`'s controller's row likewise.  **The sharp form** (`A₁c_eq_R₃_of_lt`, through the index-one
replacement `v₀_orbit_three_one` and the ordinal law `eq_R₃_of_orbit`): if `v < z₁` then
`z₁ = R₃ v` exactly, and `v` has finite part one.  So either `z₁ ≤ v`, or `v = ω·b+1` and
`z₁ = ω·b+3`.

**The audit of the source orbits** (the clause-5 pairs `(α, k, i)`, `α` a row value, `k` the
controller's grade, `i ≤ k`, with the row values of the frozen rows).  Grade-three rows read
`⊥`, `ω+1`, `ω+3`, `ω+4`, `ω·2+3`; at threshold three, `ω+3`, `ω+4`, `ω·2+3` and `⊥` are fixed,
`ω+1 ↦ ω+3` at index three is the orbit above, `ω+1 ↦ ω+1` at index one is the fixing law, and
`ω+1 ↦ ω, ω+2` at indices zero and two land on non-sources (they constrain the shifter off the
row only).  At thresholds one and two every row value is fixed or lands on a non-source
(`ω+1 ↦ ω+2`).  At threshold four (above the controller's grade) the clause is active only where
`σ α ≤ g 4`, and `g 4` is bounded below by no label of `(univ, 3)`; what it forces
unconditionally is the bottom coupling `A₂c_eq_bot_of_A₁c` (`ω+3 ↦ ω+4`).  The copy `b₁new`'s
row reads only `⊥`, `ω+1`, `ω·2+3`: no orbit lands on a source.  At grades one and two the only
moving orbits landing on sources are `ω·2+1 ↦ ω·2+2` (threshold two, above the grade-one
controller) and `ω·2+2 ↦ ω·2+3` (threshold three, above the grade-two controller), whose
unconditional content is the bottom couplings already extracted (`U_H_eq_bot_of_H₀old`,
`U_S_eq_bot_of_s₀old`); `ω+1 ↦ ω+2` at threshold two lands on a non-source.  So the moving
orbit `ω+1 ↦ ω+3` is the one source orbit at the controllers' own grades, and it is compiled
here.

Necessary constraints only; the augmented list is not claimed sufficient.  Not done: the
grade-three retuning.  Construction-private.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-! ## Generic: a moving source orbit bounds the probes -/

section Generic

variable {D : Type*} (grade : D → ℕ) (source value : D → ExtOrd) {c d : D}
  (hd : grade d ≤ grade c)
  (h : TransformsTo grade source (fun e => min (value e) (value c)))

include hd in
/-- **The shifter is uncapped at a cell labelled strictly below the controller**: with
`value d < value c`, the row equation at `d` reads `value d = σ (source d)`, and that value is
below the suppressor at the controller's grade. -/
theorem shifter_eq_of_lt {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd}
    (hg : ∀ n m, n < m → g m ≤ g n)
    (he : ∀ e, min (value e) (value c) = min (σ (source e)) (g (grade e)))
    (hlt : value d < value c) : σ (source d) = value d ∧ σ (source d) ≤ g (grade c) := by
  have hc := he c
  rw [min_self] at hc
  have hcg : value c ≤ g (grade c) := hc.le.trans (min_le_right _ _)
  have hgd : g (grade c) ≤ g (grade d) := by
    rcases eq_or_lt_of_le hd with hh | hh
    · rw [hh]
    · exact hg _ _ hh
  have he' := he d
  rw [min_eq_left hlt.le] at he'
  have hσ : σ (source d) = value d := by
    rcases le_total (σ (source d)) (g (grade d)) with hh | hh
    · rw [min_eq_left hh] at he'; exact he'.symm
    · rw [min_eq_right hh] at he'
      exact absurd he' (ne_of_lt (hlt.trans_le (hcg.trans hgd)))
  exact ⟨hσ, hσ ▸ hlt.le.trans hcg⟩

include hd h in
/-- **A moving orbit bounds the probe** (after the research scout `orbit_bounds_controller`):
if the source at `e` is the replacement of the source at `d` at the controller's grade, the probe
at `e` is at most the replacement of the label at `d`. -/
theorem orbit_bounds_probe {e : D}
    (horbit : source e = extVisibilityReplace (source d) (grade c) (grade c)) :
    min (value e) (value c) ≤ extVisibilityReplace (value d) (grade c) (grade c) := by
  obtain ⟨g, σ, hg, -, -, -, h5, he⟩ := h
  by_cases hlt : value d < value c
  · obtain ⟨hσ, hactive⟩ := shifter_eq_of_lt grade source value hd hg he hlt
    have hcomm := h5 (source d) (grade c) hactive (grade c) le_rfl
    have hee : min (value e) (value c) = min (σ (source e)) (g (grade e)) := he e
    rw [hee, horbit, hcomm, hσ]
    exact min_le_left _ _
  · exact (min_le_right _ _).trans ((not_lt.mp hlt).trans (le_extVisibilityReplace_self _ _))

include hd h in
/-- **A source fixed by a replacement fixes its label**: with `value d < value c` and the source
at `d` fixed by the replacement `(grade c, i)`, the label at `d` is fixed by it too (clause 5 at
index `i`). -/
theorem orbit_fixes_label (hlt : value d < value c) {i : ℕ} (hi : i ≤ grade c)
    (hfix : extVisibilityReplace (source d) (grade c) i = source d) :
    extVisibilityReplace (value d) (grade c) i = value d := by
  obtain ⟨g, σ, hg, -, -, -, h5, he⟩ := h
  obtain ⟨hσ, hactive⟩ := shifter_eq_of_lt grade source value hd hg he hlt
  have hcomm := h5 (source d) (grade c) hactive i hi
  rw [hfix, hσ] at hcomm
  exact hcomm.symm

end Generic

/-! ## The sharp ordinal consequence -/

section Sharp

/-- **The sharp orbit law**: `a < b`, `b` self-visible at three, `b ≤ R₃ a`, and `a` fixed by
the index-one replacement force `b = R₃ a` (and `a` has finite part one). -/
theorem eq_R₃_of_orbit {a b : ExtOrd} (hlt : a < b) (hb : SelfVis 3 b)
    (hle : b ≤ extVisibilityReplace a 3 3) (hfix : extVisibilityReplace a 3 1 = a) :
    b = extVisibilityReplace a 3 3 := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨μ, rfl⟩
  · rw [extVisibilityReplace_bot] at hle
    exact absurd hlt (not_lt.mpr hle)
  · exact absurd hlt (not_lt.mpr le_top)
  rcases ExtOrd.cases b with rfl | rfl | ⟨ζ, rfl⟩
  · exact absurd hlt (not_lt.mpr bot_le)
  · rw [extVisibilityReplace_ofOrd] at hle; exact absurd hle (not_top_le_ofOrd _)
  rw [extVisibilityReplace_ofOrd, ofOrd_inj, visReplace_eq] at hfix ⊢
  rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd, visReplace_eq] at hle
  rw [selfVis_ofOrd_iff] at hb
  rw [ofOrd_lt_ofOrd] at hlt
  by_cases h3 : finitePart μ < 3
  · rw [ite_eq_left h3] at hfix hle ⊢
    -- the finite part of `μ` is one
    have hfp : finitePart μ = 1 := by
      have := hfix.trans (decomposition μ).symm
      have h' := (add_le_add_iff_left (limitPart μ)).mp this.ge
      have h'' := (add_le_add_iff_left (limitPart μ)).mp this.le
      exact le_antisymm (Nat.cast_le.mp h') (Nat.cast_le.mp h'')
    -- the limit parts agree
    have hlim : limitPart ζ = limitPart μ := by
      apply le_antisymm
      · have := limitPart_mono hle
        rwa [limitPart_limitPart_add_nat] at this
      · exact limitPart_mono hlt.le
    -- the finite part of `ζ` is three
    have hfζ : finitePart ζ = 3 := by
      have e := decomposition ζ
      rw [hlim] at e
      rw [← e] at hle
      have := Nat.cast_le.mp ((add_le_add_iff_left (limitPart μ)).mp hle)
      omega
    calc ζ = limitPart ζ + (finitePart ζ : Ordinal) := (decomposition ζ).symm
      _ = limitPart μ + ((3 : ℕ) : Ordinal) := by rw [hlim, hfζ]
  · rw [ite_eq_right h3] at hle
    rw [decomposition μ] at hle
    exact absurd hlt (not_lt.mpr hle)

theorem limitPart_add_nat_self (α : Ordinal.{0}) (m : ℕ) :
    limitPart (limitPart α + (m : Ordinal)) = limitPart α := limitPart_limitPart_add_nat α m

end Sharp

/-! ## The actual orbit at grade three -/

section Actual

theorem v₀_orbit_three : extVisibilityReplace v₀ 3 3 = η₁ := by
  rw [v₀_num, η₁_num, extVisibilityReplace_ofOrd]
  unfold visibilityReplace
  rw [ite_eq_left (by rw [fp_ω1j]; omega)]
  unfold ordinalReplace
  rw [limitPart_mul_add]

theorem v₀_orbit_three_one : extVisibilityReplace v₀ 3 1 = v₀ := by
  rw [v₀_num, extVisibilityReplace_ofOrd]
  unfold visibilityReplace
  rw [ite_eq_left (by rw [fp_ω1j]; omega)]
  unfold ordinalReplace
  rw [limitPart_mul_add]

/-- The rows of the three controllers read `ω+1` at every proper grade-one cell. -/
theorem rows₃_A₁c_proper (d : D₂.below (D₂.cell A₁c)) (hp : IsProper d.1)
    (hg : D₂.grade d.1 = 1) : rows₃.E A₁c d = v₀ := by
  have hnm : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_A₁c d.2
  obtain ⟨c, hc⟩ := hp
  have hgp : c.gradeP ≤ 1 := by rw [gradeP_le_of_proper hnm hc, hg]
  rw [E₃_A₁c d, pull_of_not_mute _ hnm, hc, rowX_a₁_inl, t₀_F_v₀ hgp]
theorem rows₃_A₂c_proper (d : D₂.below (D₂.cell A₂c)) (hp : IsProper d.1)
    (hg : D₂.grade d.1 = 1) : rows₃.E A₂c d = v₀ := by
  have hnm : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_A₂c d.2
  obtain ⟨c, hc⟩ := hp
  have hgp : c.gradeP ≤ 1 := by rw [gradeP_le_of_proper hnm hc, hg]
  rw [E₃_A₂c d, pull_of_not_mute _ hnm, hc, rowX_a₂_inl, t₀_F_v₀ hgp]
theorem rows₃_ub₁_proper (d : D₂.below (D₂.cell ub₁)) (hp : IsProper d.1)
    (hg : D₂.grade d.1 = 1) : rows₃.E ub₁ d = v₀ := by
  have hnm : ¬ mute₂ d.1 := hmute_below₂ _ d.1 not_mute_ub₁ d.2
  obtain ⟨c, hc⟩ := hp
  have hgp : c.gradeP ≤ 1 := by rw [gradeP_le_of_proper hnm hc, hg]
  rw [rows₃_E, E₃_ub₁ d, qL_of_proper hnm hc, t₀_F_v₀ hgp]

theorem proper_below_A₁c (d : D₂.below (Finset.univ, 3)) :
    GradedLe (D₂.cell d.1) (D₂.cell A₁c) := by
  rw [cell_A₁c]; exact d.2
theorem proper_below_ub₁ (d : D₂.below (Finset.univ, 3)) :
    GradedLe (D₂.cell d.1) (D₂.cell ub₁) := by
  rw [cell_ub₁]; exact d.2

variable {q : D₂.below (Finset.univ, 3) → ExtOrd}
  (hq : RespectsSemanticsBelow rows₃ (Finset.univ, 3) q)
include hq

/-- **The moving-orbit bound** (the research scout's `actual_A₁c_bound`): `a₁`'s controller is
at most `R₃` of every proper grade-one label — the proper source `ω+1` is replaced by the
controller's diagonal `ω+3` at threshold three. -/
theorem A₁c_le_R₃_of_respects (d : D₂.below (Finset.univ, 3)) (hp : IsProper d.1)
    (hg : D₂.grade d.1 = 1) :
    q ⟨A₁c, memA₁c₃⟩ ≤ extVisibilityReplace (q d) 3 3 := by
  have h := orbit_bounds_probe (fun e : D₂.below (D₂.cell A₁c) => D₂.grade e.1) (rows₃.E A₁c)
    (fun e => q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ e)) (c := ⟨A₁c, refl_A₁c⟩)
    (d := ⟨d.1, proper_below_A₁c d⟩)
    (by change D₂.grade d.1 ≤ D₂.grade A₁c; rw [hg, grade_A₁c]; decide)
    (hq.locality ⟨A₁c, memA₁c₃⟩) (e := ⟨A₁c, refl_A₁c⟩) (by
      change rows₃.E A₁c ⟨A₁c, refl_A₁c⟩ =
        extVisibilityReplace (rows₃.E A₁c ⟨d.1, proper_below_A₁c d⟩) (D₂.grade A₁c) (D₂.grade A₁c)
      rw [rows₃_A₁c_self, rows₃_A₁c_proper ⟨d.1, proper_below_A₁c d⟩ hp hg, grade_A₁c,
        v₀_orbit_three])
  have e1 : CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₁c, refl_A₁c⟩ = ⟨A₁c, memA₁c₃⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨d.1, proper_below_A₁c d⟩ = d :=
    Subtype.ext rfl
  change min (q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₁c, refl_A₁c⟩))
    (q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₁c, refl_A₁c⟩)) ≤
    extVisibilityReplace (q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨d.1, proper_below_A₁c d⟩))
      (D₂.grade A₁c) (D₂.grade A₁c) at h
  rwa [e1, e2, min_self, grade_A₁c] at h

/-- **The same orbit in `b₁`'s controller's row** bounds the same label: `b₁`'s row reads `ω+1`
at the proper grade-one cells and `ω+3` at `a₁`'s controller, whose probe against `w` is `z₁`. -/
theorem A₁c_le_R₃_of_respects' (d : D₂.below (Finset.univ, 3)) (hp : IsProper d.1)
    (hg : D₂.grade d.1 = 1) :
    q ⟨A₁c, memA₁c₃⟩ ≤ extVisibilityReplace (q d) 3 3 := by
  have hA₁ : GradedLe (D₂.cell A₁c) (D₂.cell ub₁) := by rw [cell_ub₁]; exact memA₁c₃
  have h := orbit_bounds_probe (fun e : D₂.below (D₂.cell ub₁) => D₂.grade e.1) (rows₃.E ub₁)
    (fun e => q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ e)) (c := ⟨ub₁, refl_ub₁⟩)
    (d := ⟨d.1, proper_below_ub₁ d⟩)
    (by change D₂.grade d.1 ≤ D₂.grade ub₁; rw [hg, grade_ub₁]; decide)
    (hq.locality ⟨ub₁, memub₁₃⟩) (e := ⟨A₁c, hA₁⟩) (by
      change rows₃.E ub₁ ⟨A₁c, hA₁⟩ =
        extVisibilityReplace (rows₃.E ub₁ ⟨d.1, proper_below_ub₁ d⟩) (D₂.grade ub₁) (D₂.grade ub₁)
      rw [rows₃_ub₁_proper ⟨d.1, proper_below_ub₁ d⟩ hp hg, grade_ub₁, v₀_orbit_three]
      exact (rows₃_E _ _).trans ((E₃_ub₁ _).trans qL_A₁c))
  have e1 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨A₁c, hA₁⟩ = ⟨A₁c, memA₁c₃⟩ := Subtype.ext rfl
  have e0 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨ub₁, refl_ub₁⟩ = ⟨ub₁, memub₁₃⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨d.1, proper_below_ub₁ d⟩ = d :=
    Subtype.ext rfl
  change min (q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨A₁c, hA₁⟩))
    (q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨ub₁, refl_ub₁⟩)) ≤
    extVisibilityReplace (q (CellScheme.below.incl ⟨ub₁, memub₁₃⟩ ⟨d.1, proper_below_ub₁ d⟩))
      (D₂.grade ub₁) (D₂.grade ub₁) at h
  rw [e1, e0, e2, grade_ub₁,
    min_eq_left ((A₁c_le_A₂c_of_respects hq).trans (A₂c_le_ub₁_of_respects hq))] at h
  exact h

/-- **The index-one orbit**: a proper grade-one label strictly below `a₁`'s controller is fixed by
the replacement `(3, 1)` — its finite part is one, or at least three. -/
theorem proper_fix_of_lt_A₁c (d : D₂.below (Finset.univ, 3)) (hp : IsProper d.1)
    (hg : D₂.grade d.1 = 1) (hlt : q d < q ⟨A₁c, memA₁c₃⟩) :
    extVisibilityReplace (q d) 3 1 = q d := by
  have e1 : CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₁c, refl_A₁c⟩ = ⟨A₁c, memA₁c₃⟩ :=
    Subtype.ext rfl
  have e2 : CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨d.1, proper_below_A₁c d⟩ = d :=
    Subtype.ext rfl
  have h := orbit_fixes_label (fun e : D₂.below (D₂.cell A₁c) => D₂.grade e.1) (rows₃.E A₁c)
    (fun e => q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ e)) (c := ⟨A₁c, refl_A₁c⟩)
    (d := ⟨d.1, proper_below_A₁c d⟩)
    (by change D₂.grade d.1 ≤ D₂.grade A₁c; rw [hg, grade_A₁c]; decide)
    (hq.locality ⟨A₁c, memA₁c₃⟩) (by
      change q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨d.1, proper_below_A₁c d⟩) <
        q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨A₁c, refl_A₁c⟩)
      rw [e1, e2]; exact hlt)
    (i := 1) (by change 1 ≤ D₂.grade A₁c; rw [grade_A₁c]; decide) (by
      change extVisibilityReplace (rows₃.E A₁c ⟨d.1, proper_below_A₁c d⟩) (D₂.grade A₁c) 1 =
        rows₃.E A₁c ⟨d.1, proper_below_A₁c d⟩
      rw [rows₃_A₁c_proper ⟨d.1, proper_below_A₁c d⟩ hp hg, grade_A₁c, v₀_orbit_three_one])
  change extVisibilityReplace (q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨d.1, proper_below_A₁c d⟩))
    (D₂.grade A₁c) 1 = q (CellScheme.below.incl ⟨A₁c, memA₁c₃⟩ ⟨d.1, proper_below_A₁c d⟩) at h
  rwa [e2, grade_A₁c] at h

/-- **The sharp orbit constraint at grade three**: a proper grade-one label `v` strictly below
`a₁`'s controller forces the controller's label to be exactly `R₃ v` (and `v` to have finite
part one).  Order and visibility alone do not give this. -/
theorem A₁c_eq_R₃_of_lt (d : D₂.below (Finset.univ, 3)) (hp : IsProper d.1)
    (hg : D₂.grade d.1 = 1) (hlt : q d < q ⟨A₁c, memA₁c₃⟩) :
    q ⟨A₁c, memA₁c₃⟩ = extVisibilityReplace (q d) 3 3 :=
  eq_R₃_of_orbit hlt (selfVis_A₁c_of_respects hq) (A₁c_le_R₃_of_respects hq d hp hg)
    (proper_fix_of_lt_A₁c hq d hp hg hlt)

end Actual

end VaughtConjecture.Knight

end

end _Consolidated_008
