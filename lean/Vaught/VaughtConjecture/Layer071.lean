/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer070

/-!
# `VaughtConjecture.Layer071`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CoupledGradeTwoRetune
section _Consolidated_001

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

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CoupledGradeTwoEndpoint
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CoupledGradeThreeConstraints
section _Consolidated_003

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

end _Consolidated_003
