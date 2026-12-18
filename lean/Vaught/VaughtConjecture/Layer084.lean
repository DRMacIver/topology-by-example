/-
Copyright (c) 2026 Deklan Webster, Cameron Freer. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Cameron Freer
-/
module

public import VaughtConjecture.Layer029
public import VaughtConjecture.Layer032
public import VaughtConjecture.Layer047
public import VaughtConjecture.Layer058
public import VaughtConjecture.Layer069
public import VaughtConjecture.Layer077

/-!
# `VaughtConjecture.Layer084`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.MixedReferenceEntailment
section _Consolidated_001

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

end _Consolidated_001

-- Source: VaughtConjecture.Knight.StableAnchor
section _Consolidated_002

/-! # A finite stable top value is an anchor at infinity; hollow models have stable identity

The reviewer's notes4 (`same_stage_top.md` §7, 2026-09-18), formalized against the **literal**
definitions `IsInfinityAnchor` / `IsHollow` of `Knight/Terminal.lean`.

**Theorem** (`isInfinityAnchor_of_stable`).  An actual ordinary-`⊤` occurrence `Xi` of a
realized type with stable value `α + j` is an anchor at infinity at threshold `j + 1`; the
defining source inequality is **strict already at owner grade `j + 1`** (the definition asks
for strictness only above the threshold).  Proof: in any actual extension, at any `⊤`-labelled
owner `Θ` of grade `N ≥ j + 1` above `Xi`, the stable labelling is lawful on the unchanged
rows (`stableLiftRespects`), retains the value `α + j` at `Xi` (`stableValue_mapCell`), and
reads every `⊤`-labelled cell at least `α + grade`, so the stable owner cap `s(Θ) ≥ α + N` lies
**strictly above** `α + j` and the exact capped shifter of the stable locality at `Θ`
(`exists_exact_capped_shifter`) reads the source of `Xi` exactly as `α + j`; commutation with
replacement through `N` then pins that source to `ξ + j` for a block start `ξ` decoding to `α`
(`source_pinned`).  Every `⊤`-labelled `Σ` below `Θ` has stable capped reading above `α`, hence
source above `ξ`, hence replacement at `(j+1, j+1)` above `ξ + j` (`evr_succ_gt_of_gt_limit`).
Two independent stable localities on the original rows; no transformation from ordinary to
stable labels, and no assertion that the stable lift is a model.

**Corollary** (`stableValue_eq_label_of_hollow`).  In a hollow model every actual stable label
equals its ordinary label: non-`⊤` labels are already stable, and a `⊤` label with a finite
stable value `α + j` would supply an anchor.

**Caveats, kept literal.**  This is the repository's `IsHollow` — no anchor at *any* threshold
— not a repaired reading of the paper; the documented finite-characteristic vacuity of anchors
above a bounded characteristic arity is untouched.  Nothing here needs full-arity top covers.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd Transform

/-! ## Scalar lemmas -/

/-- **Source pinning.**  A bottom-preserving map commuting with replacement through `N` that
sends `x` to `α + j` (`α` a limit, `j < N`) sees `x = ξ + j` for a block start `ξ` that it sends
to `α`. -/
theorem source_pinned {τ : ExtOrd → ExtOrd} (hbot : τ ⊥ = ⊥) {N j : ℕ} (hjN : j < N)
    (hcomm : ∀ x k i, k ≤ N → i ≤ k →
      τ (extVisibilityReplace x k i) = extVisibilityReplace (τ x) k i)
    {α : Ordinal.{0}} (hα : limitPart α = α) {x : ExtOrd} (hτx : τ x = ofOrd (α + j)) :
    ∃ ξ : Ordinal.{0}, limitPart ξ = ξ ∧ x = ofOrd (ξ + j) ∧ τ (ofOrd ξ) = ofOrd α := by
  have hevr : ∀ k, k ≤ N → extVisibilityReplace (ofOrd (α + j)) N k = ofOrd (α + k) := by
    intro k _
    rw [extVisibilityReplace_of_finitePart_lt (by
      rw [finitePart_limitPart_add_nat' hα]; exact hjN), limitPart_add_nat_of_limitPart_eq hα]
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ', rfl⟩
  · rw [hbot] at hτx; exact absurd hτx.symm (ofOrd_ne_bot _)
  · exfalso
    have h := hcomm ⊤ N N le_rfl le_rfl
    rw [extVisibilityReplace_top, hτx, hevr N le_rfl, ofOrd_inj] at h
    exact hjN.ne (Nat.cast_injective (add_left_cancel h))
  · by_cases hfp : N ≤ finitePart ξ'
    · exfalso
      have h := hcomm (ofOrd ξ') N N le_rfl le_rfl
      rw [extVisibilityReplace_of_le_finitePart hfp, hτx, hevr N le_rfl, ofOrd_inj] at h
      exact hjN.ne (Nat.cast_injective (add_left_cancel h))
    · have hfp' := not_le.mp hfp
      have hk : ∀ k, k ≤ N → τ (ofOrd (limitPart ξ' + k)) = ofOrd (α + k) := by
        intro k hk
        have h := hcomm (ofOrd ξ') N k le_rfl hk
        rwa [extVisibilityReplace_of_finitePart_lt hfp', hτx, hevr k hk] at h
      have hj : finitePart ξ' = j := by
        have h := hk (finitePart ξ') hfp'.le
        rw [limitPart_add_finitePart, hτx, ofOrd_inj] at h
        exact (Nat.cast_injective (add_left_cancel h)).symm
      refine ⟨limitPart ξ', limitPart_idem ξ', ?_, ?_⟩
      · rw [← hj, limitPart_add_finitePart]
      · have h := hk 0 (Nat.zero_le _)
        rwa [Nat.cast_zero, add_zero, add_zero] at h

/-- **Replacement above a block start**: for `y` strictly above the limit `ξ`, its replacement
at `(j+1, j+1)` is strictly above `ξ + j`. -/
theorem evr_succ_gt_of_gt_limit {ξ : Ordinal.{0}} (hξ : limitPart ξ = ξ) {y : ExtOrd}
    (hy : ofOrd ξ < y) (j : ℕ) :
    ofOrd (ξ + j) < extVisibilityReplace y (j + 1) (j + 1) := by
  have hstep : ξ + (j : Ordinal.{0}) < ξ + ((j + 1 : ℕ) : Ordinal.{0}) :=
    add_lt_add_right (Nat.cast_lt.mpr (Nat.lt_succ_self j)) _
  rcases ExtOrd.cases y with rfl | rfl | ⟨η, rfl⟩
  · exact absurd hy not_lt_bot
  · rw [extVisibilityReplace_top]; exact ofOrd_lt_top _
  · rw [ofOrd_lt_ofOrd] at hy
    have hl : ξ ≤ limitPart η := by
      have := limitPart_mono hy.le
      rwa [hξ] at this
    by_cases hfp : j + 1 ≤ finitePart η
    · rw [extVisibilityReplace_of_le_finitePart hfp]
      apply ofOrd_lt_ofOrd.mpr
      calc ξ + (j : Ordinal.{0}) < ξ + ((j + 1 : ℕ) : Ordinal.{0}) := hstep
        _ ≤ limitPart η + ((j + 1 : ℕ) : Ordinal.{0}) := add_le_add_left hl _
        _ ≤ limitPart η + (finitePart η : Ordinal.{0}) := add_le_add_right (Nat.cast_le.mpr hfp) _
        _ = η := limitPart_add_finitePart η
    · rw [extVisibilityReplace_of_finitePart_lt (not_le.mp hfp)]
      apply ofOrd_lt_ofOrd.mpr
      calc ξ + (j : Ordinal.{0}) < ξ + ((j + 1 : ℕ) : Ordinal.{0}) := hstep
        _ ≤ limitPart η + ((j + 1 : ℕ) : Ordinal.{0}) := add_le_add_left hl _

/-! ## The anchor -/

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}

/-- **A finite stable top value is an anchor at infinity** at threshold `j + 1`, with the
source inequality strict already at owner grade `j + 1`. -/
theorem isInfinityAnchor_of_stable (hM : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} (hXi : p.label Xi = ⊤) {j : ℕ}
    (hs : R.stableValue t p Xi = ofOrd (α.1 + j)) : R.IsInfinityAnchor t p Xi (j + 1) := by
  refine ⟨hXi, ?_⟩
  intro m s f q hfs hq hpq Θ hΘgr hΘtop Sig hSig hXi'
  suffices hlt : q.scheme.rows.E Θ ⟨mapCell hpq Xi, hXi'⟩ <
      extVisibilityReplace (q.scheme.rows.E Θ Sig) (j + 1) (j + 1) from ⟨hlt.le, fun _ => hlt⟩
  -- the stable labelling of the extension
  have hσr : RespectsSemantics q.scheme.rows (fun d => R.stableValue s q d) :=
    stableLiftRespects hM hq
  have hσa : R.stableValue s q (mapCell hpq Xi) = ofOrd (α.1 + j) := by
    rw [stableValue_mapCell hM.consistent hM.covering hpt hq hfs hpq Xi, hs]
  have hjN : j < q.scheme.scheme.grade Θ := hΘgr
  have hσΘ : ofOrd (α.1 + q.scheme.scheme.grade Θ) ≤ R.stableValue s q Θ :=
    stable_ge_of_top hM hq hΘtop
  have hσS : ofOrd (α.1 + q.scheme.scheme.grade Sig.1) ≤ R.stableValue s q Sig.1 :=
    stable_ge_of_top hM hq hSig
  have hαjΘ : ofOrd (α.1 + j) ≤ R.stableValue s q Θ := (stage_add_lt hjN).le.trans hσΘ
  -- the exact capped shifter of the stable locality at `Θ`
  have hvis : SelfVis (q.scheme.scheme.grade Θ) (R.stableValue s q Θ) := (hσr.orderly Θ).symm
  obtain ⟨τ, hbot, hmono, hread, hcomm, -⟩ := exists_exact_capped_shifter
    (D := q.scheme.scheme.below (q.scheme.scheme.cell Θ))
    (grade := fun d => q.scheme.scheme.grade d.1) (p := fun d => R.stableValue s q d.1)
    (c := ⟨Θ, GradedLe.refl _⟩) (fun d => d.2.2) hvis (hσr.locality Θ)
  have hτa : τ (q.scheme.rows.E Θ ⟨mapCell hpq Xi, hXi'⟩) = ofOrd (α.1 + j) := by
    have h := hread ⟨mapCell hpq Xi, hXi'⟩
    change τ _ = min (R.stableValue s q (mapCell hpq Xi)) (R.stableValue s q Θ) at h
    rwa [hσa, min_eq_left hαjΘ] at h
  have hτS : ofOrd (α.1 + ((1 : ℕ) : Ordinal.{0})) ≤ τ (q.scheme.rows.E Θ Sig) := by
    have h := hread Sig
    change τ _ = min (R.stableValue s q Sig.1) (R.stableValue s q Θ) at h
    rw [h]
    refine le_min ?_ ?_
    · exact (ofOrd_le_ofOrd.mpr (add_le_add_right
        (Nat.cast_le.mpr (q.scheme.scheme.grade_pos Sig.1)) _)).trans hσS
    · exact (ofOrd_le_ofOrd.mpr (add_le_add_right
        (Nat.cast_le.mpr (q.scheme.scheme.grade_pos Θ)) _)).trans hσΘ
  -- pin the source of `Xi`
  obtain ⟨ξ, hξ, hEa, hτξ⟩ := source_pinned hbot hjN hcomm limitPart_stage hτa
  -- the source of `Σ` lies strictly above `ξ`
  have hSξ : ofOrd ξ < q.scheme.rows.E Θ Sig := by
    by_contra hle
    have h := hmono (not_lt.mp hle)
    rw [hτξ] at h
    have h1 : ofOrd (α.1 + ((1 : ℕ) : Ordinal.{0})) ≤ ofOrd α.1 := hτS.trans h
    rw [ofOrd_le_ofOrd] at h1
    exact absurd h1 (not_le.mpr (lt_add_of_pos_right _ (by norm_num)))
  rw [hEa]
  exact evr_succ_gt_of_gt_limit hξ hSξ j

/-! ## Hollow models -/

/-- **Stable identity in hollow models**: every actual stable label equals its ordinary label.
The literal `IsHollow` (no anchor at any threshold) is used; the finite-characteristic vacuity
of anchors above a bounded characteristic arity is not repaired here. -/
theorem stableValue_eq_label_of_hollow (hM : R.IsModel) (hh : R.IsHollow) {n : ℕ}
    {t : Fin n ↪ M} {p : S α.1 n} (hpt : R.eval t = some p) (Xi : Cell p.scheme.scheme) :
    R.stableValue t p Xi = p.label Xi := by
  by_cases htop : p.label Xi = ⊤
  · rcases R.hasStableValue_stableValue t p Xi with ⟨hlt, -⟩ | ⟨heq, -⟩
    · exfalso
      have hge := le_stableValue_of_top (R := R) hpt htop
      obtain ⟨j, hj⟩ := exists_nat_of_band hge hlt
      exact hh ⟨n, t, p, hpt, Xi, j + 1, isInfinityAnchor_of_stable hM hpt htop hj⟩
    · rw [heq, htop]
  · exact stableValue_of_ne_top hM.consistent hM.covering hpt htop

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.AnchorStable
section _Consolidated_003

/-! # Anchors at infinity are exactly the finite stable top values

The reviewer's notes16 §2 (2026-09-19), completing `Knight/StableAnchor.lean`
(`isInfinityAnchor_of_stable`: a finite stable top value is an anchor at threshold `j + 1`)
with the converse and the resulting equivalences.

* **The band forced by an anchor** (`someProvisionalValue_lt_of_anchor`): in a cover whose top
  grade exceeds the threshold `K'`, the strict anchor clause at the cover's full-scope top owner,
  taken against the anchor itself as the top source, gives `E(Θ)(∞̃) < R_{K',K'}(E(Θ)(∞̃))`, so
  the source has finite part `j < K'`; the cap clause fails (the cap inequality at the top grade
  would contradict the strict clause, replacement at a larger grade being larger), and the band
  is at most `j`.  Hence the provisional value is `α + j` with `j < K'`
  (`someProvisionalValue_le_of_anchor` in every cover).
* **Stabilization from a uniform bound** (`exists_stabilizesTo_of_bounded`): if the provisional
  values of a top cell are bounded by `α + K` on every cover, the greatest attained offset
  stabilizes — the ratchet only allows a value to stay or to jump above `α + K^y`, and the
  greatest offset is attained at a cover `y` whose `α + K^y` dominates it.
* **Anchor ⇒ finite stable value** (`exists_stableValue_of_anchor`,
  `stableValue_le_of_anchor`), and the equivalences `hasInfinityAnchor_iff_exists_finite_stable`
  and `isHollow_iff_stable_identity` (hollowness is exactly stable-label fixedness; the forward
  direction is `stableValue_eq_label_of_hollow`).
* **The sharp threshold, under top-grade growth only** (`lt_of_anchor_of_growth`,
  `isLeast_anchor_threshold`): with `HasTopGradeGrowth`, an anchor at `K'` with stable value
  `α + j` has `j < K'`, so `j + 1` is the least threshold.  This is stated separately from the
  equivalence: at finite characteristic arity, thresholds above the characteristic are vacuous
  (`isInfinityAnchor_succ_of_label_top`), and the sharp calculation does not hold there.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd Transform

/-! ## Replacement at a larger grade is larger -/

theorem evr_self_le_evr_self (x : ExtOrd) {k k' : ℕ} (h : k ≤ k') :
    extVisibilityReplace x k k ≤ extVisibilityReplace x k' k' := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot, extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top, extVisibilityReplace_top]
  · by_cases h' : k' ≤ finitePart a
    · rw [extVisibilityReplace_of_le_finitePart h',
        extVisibilityReplace_of_le_finitePart (h.trans h')]
    · have h'' := not_le.mp h'
      rw [extVisibilityReplace_of_finitePart_lt h'']
      by_cases hk : k ≤ finitePart a
      · rw [extVisibilityReplace_of_le_finitePart hk, ofOrd_le_ofOrd]
        conv_lhs => rw [← limitPart_add_finitePart a]
        exact add_le_add_right (Nat.cast_le.mpr h''.le) _
      · rw [extVisibilityReplace_of_finitePart_lt (not_le.mp hk), ofOrd_le_ofOrd]
        exact add_le_add_right (Nat.cast_le.mpr h) _

/-- A value strictly below its own replacement is a proper value with finite part below the
grade. -/
theorem exists_finitePart_lt_of_lt_evr {x : ExtOrd} {k : ℕ}
    (h : x < extVisibilityReplace x k k) : ∃ a : Ordinal.{0}, x = ofOrd a ∧ finitePart a < k := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot] at h; exact absurd h (lt_irrefl _)
  · rw [extVisibilityReplace_top] at h; exact absurd h (lt_irrefl _)
  · refine ⟨a, rfl, ?_⟩
    by_contra hk
    rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hk)] at h
    exact lt_irrefl _ h

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}

/-! ## The band forced by an anchor -/

/-- **In a cover whose top grade exceeds the threshold, an anchor reads a band below the
threshold.** -/
theorem someProvisionalValue_lt_of_anchor {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    {Xi : Cell p.scheme.scheme} {K' : ℕ} (h : R.IsInfinityAnchor t p Xi K') {m : ℕ}
    {s : Fin m ↪ M} {f : Fin n ↪ Fin m} {q : S α.1 m} (hfs : f.trans s = t)
    (hq : R.eval s = some q) (hpq : typeMap f q = some p) (hN : K' < q.topGrade) :
    ∃ j < K', q.someProvisionalValue (mapCell hpq Xi) = ofOrd (α.1 + j) := by
  classical
  set Xi' := mapCell hpq Xi with hXi'def
  have htop' : q.label Xi' = ⊤ := by rw [hXi'def, label_mapCell]; exact h.1
  obtain ⟨Θ, hsc, hgr, hΘ⟩ := exists_topCell_of_topGrade_pos q (lt_of_le_of_lt (Nat.zero_le _) hN)
  have hXiΘ : GradedLe (q.scheme.scheme.cell Xi') (q.scheme.scheme.cell Θ) := by
    refine ⟨?_, ?_⟩
    · change q.scheme.scheme.scope Xi' ⊆ q.scheme.scheme.scope Θ
      rw [hsc]; exact Finset.subset_univ _
    · change q.scheme.scheme.grade Xi' ≤ q.scheme.scheme.grade Θ
      rw [hgr]
      exact le_csSup (topGrades_bddAbove q) (grade_mem_topGrades htop')
  -- the strict anchor clause against the anchor itself
  have hstrict := (h.2 s f q hfs hq hpq Θ (by rw [hgr]; exact hN.le) hΘ ⟨Xi', hXiΘ⟩ htop' hXiΘ).2
    (by rw [hgr]; exact hN)
  obtain ⟨a, ha, hfp⟩ := exists_finitePart_lt_of_lt_evr hstrict
  -- the cap clause fails
  have hcap : ¬ q.ProvisionalCap Xi' := by
    rintro ⟨Θ', hXi'', Sig', hsc', hgr', hΘ', hSig', hle⟩
    have hst := (h.2 s f q hfs hq hpq Θ' (by rw [hgr']; exact hN.le) hΘ' Sig' hSig' hXi'').2
      (by rw [hgr']; exact hN)
    have h1 := hst.trans_le (evr_self_le_evr_self _ hN.le)
    exact lt_irrefl _ (h1.trans_le hle)
  -- the band at the finite part
  have hband : q.ProvisionalBand Xi' (finitePart a) := by
    refine ⟨Θ, hXiΘ, hsc, hgr, hΘ, ?_⟩
    rw [ha, extVisibilityReplace_of_finitePart_lt (hfp.trans hN), limitPart_add_finitePart]
  have hex : ∃ i, q.ProvisionalBand Xi' i := ⟨_, hband⟩
  refine ⟨Nat.find hex, lt_of_le_of_lt (Nat.find_le hband) hfp, ?_⟩
  unfold someProvisionalValue
  rw [ite_eq_left htop', ite_eq_right hcap, dite_eq_left hex]

/-- **The provisional value of an anchor is at most `α + K'` in every cover.** -/
theorem someProvisionalValue_le_of_anchor {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    {Xi : Cell p.scheme.scheme} {K' : ℕ} (h : R.IsInfinityAnchor t p Xi K') {m : ℕ}
    {s : Fin m ↪ M} {f : Fin n ↪ Fin m} {q : S α.1 m} (hfs : f.trans s = t)
    (hq : R.eval s = some q) (hpq : typeMap f q = some p) :
    q.someProvisionalValue (mapCell hpq Xi) ≤ ofOrd (α.1 + K') := by
  by_cases hN : K' < q.topGrade
  · obtain ⟨j, hj, hval⟩ := someProvisionalValue_lt_of_anchor h hfs hq hpq hN
    rw [hval, ofOrd_le_ofOrd]
    exact add_le_add_right (Nat.cast_le.mpr hj.le) _
  · refine (someProvisionalValue_le q _).trans ?_
    rw [ofOrd_le_ofOrd]
    exact add_le_add_right (Nat.cast_le.mpr (not_lt.mp hN)) _

/-! ## Stabilization from a uniform bound -/

/-- **Bounded provisional values stabilize**: if the provisional values of a top cell are at
most `α + K` on every cover, the greatest attained offset stabilizes.  The offsets along the
rooted covers of `x` are a bounded monotone natural-valued observation
(`RootedCover.offset_mono`), so `RootedCover.exists_stabilizesTo_of_bddAbove` supplies the
stabilization; the bound `K` is inherited by the attained offset. -/
theorem exists_stabilizesTo_of_bounded (hcons : R.IsExactParentConsistent)
    (hcov : R.IsInitialSegmentCovering) (x : R.LabelledExt) {Xi : Cell x.type.scheme.scheme}
    (htop : x.type.label Xi = ⊤) (K : ℕ)
    (hB : ∀ (y : R.LabelledExt) (f : Fin x.arity ↪ Fin y.arity), f.trans y.tuple = x.tuple →
      ∀ hpq : typeMap f y.type = some x.type,
        y.type.someProvisionalValue (mapCell hpq Xi) ≤ ofOrd (α.1 + K)) :
    ∃ j ≤ K, R.StabilizesTo x.tuple x.type Xi (ofOrd (α.1 + j)) := by
  have hle (y : RootedCover x) : RootedCover.offset Xi htop y ≤ K :=
    RootedCover.offset_le_of_value_le Xi htop
      (hB y.1 (RootedCover.emb y) (RootedCover.emb_trans y) (RootedCover.emb_typeMap y))
  obtain ⟨i, hi⟩ := RootedCover.exists_stabilizesTo_of_bddAbove Xi htop hcons hcov
    ⟨K, by rintro _ ⟨y, rfl⟩; exact hle y⟩
  exact ⟨_, hle i, hi⟩

/-! ## Anchor ⇒ finite stable value -/

/-- **An anchor at threshold `K'` has stable value `α + j` for some `j ≤ K'`.** -/
theorem exists_stableValue_of_anchor (hM : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} {K' : ℕ}
    (h : R.IsInfinityAnchor t p Xi K') :
    ∃ j ≤ K', R.stableValue t p Xi = ofOrd (α.1 + j) := by
  obtain ⟨j, hj, hs⟩ := exists_stabilizesTo_of_bounded hM.consistent hM.covering
    ⟨n, t, p, hpt⟩ h.1 K'
    (fun y f hf hpq => someProvisionalValue_le_of_anchor h hf y.eval_eq hpq)
  refine ⟨j, hj, stableValue_of_stabilizesTo hM.consistent hM.covering hpt ?_ hs⟩
  rw [ofOrd_lt_ofOrd]
  exact (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 j)

theorem stableValue_le_of_anchor (hM : R.IsModel) {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
    (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme} {K' : ℕ}
    (h : R.IsInfinityAnchor t p Xi K') : R.stableValue t p Xi ≤ ofOrd (α.1 + K') := by
  obtain ⟨j, hj, hs⟩ := exists_stableValue_of_anchor hM hpt h
  rw [hs, ofOrd_le_ofOrd]
  exact add_le_add_right (Nat.cast_le.mpr hj) _

/-! ## The equivalences -/

/-- **Anchors are exactly the finite stable top values.** -/
theorem hasInfinityAnchor_iff_exists_finite_stable (hM : R.IsModel) :
    R.HasInfinityAnchor ↔ ∃ (n : ℕ) (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p ∧
      ∃ (Xi : Cell p.scheme.scheme) (j : ℕ), p.label Xi = ⊤ ∧
        R.stableValue t p Xi = ofOrd (α.1 + j) := by
  constructor
  · rintro ⟨n, t, p, hpt, Xi, K', h⟩
    obtain ⟨j, -, hs⟩ := exists_stableValue_of_anchor hM hpt h
    exact ⟨n, t, p, hpt, Xi, j, h.1, hs⟩
  · rintro ⟨n, t, p, hpt, Xi, j, hXi, hs⟩
    exact ⟨n, t, p, hpt, Xi, j + 1, isInfinityAnchor_of_stable hM hpt hXi hs⟩

/-- **Hollowness is exactly stable-label fixedness.** -/
theorem isHollow_iff_stable_identity (hM : R.IsModel) :
    R.IsHollow ↔ ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ Xi : Cell p.scheme.scheme, R.stableValue t p Xi = p.label Xi := by
  constructor
  · intro hh n t p hpt Xi
    exact stableValue_eq_label_of_hollow hM hh hpt Xi
  · rintro hid ⟨n, t, p, hpt, Xi, K', h⟩
    obtain ⟨j, -, hs⟩ := exists_stableValue_of_anchor hM hpt h
    rw [hid t p hpt Xi, h.1] at hs
    exact ofOrd_ne_top _ hs.symm

/-! ## The sharp threshold under top-grade growth -/

/-- **Under top-grade growth, an anchor at `K'` with stable value `α + j` has `j < K'`.** -/
theorem lt_of_anchor_of_growth (hM : R.IsModel) (hg : R.HasTopGradeGrowth) {n : ℕ}
    {t : Fin n ↪ M} {p : S α.1 n} (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme}
    {K' : ℕ} (h : R.IsInfinityAnchor t p Xi K') {j : ℕ}
    (hs : R.stableValue t p Xi = ofOrd (α.1 + j)) : j < K' := by
  set x : R.LabelledExt := ⟨n, t, p, hpt⟩ with hxdef
  obtain ⟨y, hy, hxy⟩ := hg K' x
  have hyK : K' < y.type.topGrade := hy
  -- the stable value stabilizes: a cover above `y` reads it
  have hst : R.StabilizesTo t p Xi (ofOrd (α.1 + j)) := by
    rcases R.hasStableValue_stableValue t p Xi with ⟨-, hs'⟩ | ⟨heq, -⟩
    · rwa [hs] at hs'
    · rw [heq] at hs; exact absurd hs (ofOrd_ne_top _).symm
  have hD := (stabilizesTo_iff_isDominating hM.consistent hM.covering x Xi _).mp hst
  obtain ⟨w, ⟨fw, hfw, hpw, hval⟩, hyw⟩ := hD y
  have hwK : K' < w.type.topGrade := hyK.trans_le (LabelledExt.topGrade_mono hyw)
  obtain ⟨j', hj', hval'⟩ := someProvisionalValue_lt_of_anchor h hfw w.eval_eq hpw hwK
  rw [isProvisionalValue_iff, hval', ofOrd_inj] at hval
  have := Nat.cast_injective (add_left_cancel hval)
  omega

/-- **The least anchor threshold is `j + 1`**, under top-grade growth. -/
theorem isLeast_anchor_threshold (hM : R.IsModel) (hg : R.HasTopGradeGrowth) {n : ℕ}
    {t : Fin n ↪ M} {p : S α.1 n} (hpt : R.eval t = some p) {Xi : Cell p.scheme.scheme}
    (hXi : p.label Xi = ⊤) {j : ℕ} (hs : R.stableValue t p Xi = ofOrd (α.1 + j)) :
    IsLeast {K' : ℕ | R.IsInfinityAnchor t p Xi K'} (j + 1) :=
  ⟨isInfinityAnchor_of_stable hM hpt hXi hs, fun _ hK' => lt_of_anchor_of_growth hM hg hpt hK' hs⟩

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GrowthContextSynchronization
section _Consolidated_004

/-! # Synchronization after growth, on actual finite contexts

First acquire a cover of sufficiently high top grade, then synchronize its
finite stable labelling. The second operation cannot lose the high top grade.
All receipts concern actual contexts of the original model; no stable model
or physical receiving scheme is assumed.

For hollow models every root top is stable top. The resulting context has a
full-scope top owner above the requested grade and every root top has provisional
value above the requested new-band cutoff. This is the context-selection part
of the proposed hollow-growth receiver, not the receiver itself.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthContextSynchronization
open TypeTower StageType KnightRealization Value ExtOrd
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

/-- Finitely many proper stable values admit a common natural new-band bound,
which can be chosen above any prescribed floor. -/
theorem exists_stable_bound {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (L : ℕ) :
    ∃ K : ℕ, L ≤ K ∧ ∀ d : Cell p.scheme.scheme,
      W.stableValue t p d ≠ ⊤ → W.stableValue t p d ≤ ofOrd (α.1 + K) := by
  classical
  have hex : ∀ d : Cell p.scheme.scheme, ∃ k : ℕ,
      W.stableValue t p d ≠ ⊤ → W.stableValue t p d ≤ ofOrd (α.1 + k) := by
    intro d
    by_cases ht : W.stableValue t p d = ⊤
    · exact ⟨0, fun h => (h ht).elim⟩
    have hlt : W.stableValue t p d < ofOrd (α.1 + Ordinal.omega0) :=
      ((W.hasStableValue_stableValue t p d).resolve_right (fun h => ht h.1)).1
    by_cases hlo : ofOrd α.1 ≤ W.stableValue t p d
    · obtain ⟨k, hk⟩ := exists_nat_of_band hlo hlt
      exact ⟨k, fun _ => hk.le⟩
    · exact ⟨0, fun _ => by simpa using (not_le.mp hlo).le⟩
  choose b hb using hex
  refine ⟨max L (Finset.univ.sup b), le_max_left _ _, fun d hd => ?_⟩
  exact (hb d hd).trans (ofOrd_le_ofOrd.mpr (add_le_add_right
    (Nat.cast_le.mpr ((Finset.le_sup (f := b) (Finset.mem_univ d)).trans
      (le_max_right _ _))) _))

/-- Growth first, synchronization second: the final cover retains both the
high top grade and the synchronization receipts for the original exact root. -/
theorem exists_sync_growth (hM : W.IsModel) (hg : W.HasTopGradeGrowth)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : W.eval t = some p) (K L : ℕ) :
    ∃ (y : W.LabelledExt) (f : Fin n ↪ Fin y.arity) (_hf : f.trans y.tuple = t)
      (hpy : typeMap f y.type = some p), K < y.type.topGrade ∧
        ∀ d : Cell p.scheme.scheme,
          (W.stableValue t p d ≠ ⊤ →
            y.type.someProvisionalValue (mapCell hpy d) = W.stableValue t p d) ∧
          (p.label d = ⊤ → W.stableValue t p d = ⊤ →
            ofOrd (α.1 + L) < y.type.someProvisionalValue (mapCell hpy d)) := by
  obtain ⟨x, hxK, e, he, hpx⟩ := hg K ⟨n, t, p, hp⟩
  obtain ⟨y, f, hf, hxy, hsync⟩ :=
    exists_syncCover' hM.consistent hM.covering x.eval_eq L
  have hpy : typeMap (e.trans f) y.type = some p := by
    rw [← typeMap_trans e f y.type x.type hxy]
    exact hpx
  refine ⟨y, e.trans f, ?_, hpy,
    hxK.trans_le (topGrade_le_of_typeMap_eq_some hxy), fun d => ?_⟩
  · rw [Function.Embedding.trans_assoc, hf, he]
  · have hsv := stableValue_mapCell' hM.consistent x.eval_eq he hpx d
    obtain ⟨hproper, htop⟩ := hsync (mapCell hpx d)
    rw [mapCell_trans hxy hpx hpy d]
    constructor
    · intro hd
      rw [hproper (by rwa [hsv]), hsv]
    · intro hd hs
      exact htop (by rw [label_mapCell hpx, hd]) (hsv.trans hs)

/-- In a hollow-growth model the synchronized context has a full-scope
maximal-grade top owner, and every root top lies provisionally above the
requested cutoff. Proper root labels are retained literally. -/
theorem exists_hollow_context (hM : W.IsModel) (hg : W.HasTopGradeGrowth)
    (hh : W.IsHollow) {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n)
    (hp : W.eval t = some p) (K L : ℕ) :
    ∃ (y : W.LabelledExt) (f : Fin n ↪ Fin y.arity) (_hf : f.trans y.tuple = t)
      (hpy : typeMap f y.type = some p) (c : Cell y.type.scheme.scheme),
      K < y.type.topGrade ∧ y.type.scheme.scheme.scope c = Finset.univ ∧
      y.type.scheme.scheme.grade c = y.type.topGrade ∧ y.type.label c = ⊤ ∧
      (∀ d, p.label d ≠ ⊤ → y.type.someProvisionalValue (mapCell hpy d) = p.label d) ∧
      (∀ d, p.label d = ⊤ →
        ofOrd (α.1 + L) < y.type.someProvisionalValue (mapCell hpy d)) := by
  obtain ⟨y, f, hf, hpy, hK, hs⟩ := exists_sync_growth hM hg t p hp K L
  obtain ⟨c, hcsc, hcgr, hctop⟩ := exists_topCell_of_topGrade_pos y.type
    (lt_of_le_of_lt (Nat.zero_le K) hK)
  refine ⟨y, f, hf, hpy, c, hK, hcsc, hcgr, hctop, ?_, ?_⟩
  · intro d hd
    have hid := stableValue_eq_label_of_hollow hM hh hp d
    exact ((hs d).1 (by rwa [hid])).trans hid
  · intro d hd
    exact (hs d).2 hd ((stableValue_eq_label_of_hollow hM hh hp d).trans hd)

end
end VaughtConjecture.Knight.GrowthContextSynchronization

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GrowthMarkerCalibration
section _Consolidated_005

/-! # A least top source supplies the hollow-growth marker inequality

At a full-scope maximal-grade top owner, choose a top argument with least
source value. Any top argument whose provisional value is at least `α + L`
lies above the marker's replacement at offset `L`. This is a weak source
inequality, not strict separation. The proof handles provisionally capped
and band-valued arguments separately on their actual rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthMarkerCalibration
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan
noncomputable section

private theorem evr_offset_mono (x : ExtOrd) (N : ℕ) {i j : ℕ} (h : i ≤ j) :
    extVisibilityReplace x N i ≤ extVisibilityReplace x N j := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · simp
  · simp
  · by_cases ha : finitePart a < N
    · rw [extVisibilityReplace_of_finitePart_lt ha,
        extVisibilityReplace_of_finitePart_lt ha, ofOrd_le_ofOrd]
      exact add_le_add_right (Nat.cast_le.mpr h) _
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp ha),
        extVisibilityReplace_of_le_finitePart (not_lt.mp ha)]

variable {α : Ordinal.{0}} {n : ℕ} {p : S α n} {c : Cell p.scheme.scheme}

/-- The row inequality needed for a marker, from a least top source and a
provisional lower bound. No physical receiver is used. -/
theorem marker_le_of_provisional (hsc : p.scheme.scheme.scope c = Finset.univ)
    (hgr : p.scheme.scheme.grade c = p.topGrade) (hc : p.label c = ⊤)
    (r : p.scheme.scheme.below (p.scheme.scheme.cell c))
    (hmin : ∀ d : p.scheme.scheme.below (p.scheme.scheme.cell c), p.label d.1 = ⊤ →
      p.scheme.rows.E c r ≤ p.scheme.rows.E c d)
    (d : p.scheme.scheme.below (p.scheme.scheme.cell c)) (hd : p.label d.1 = ⊤)
    {L : ℕ} (hL : L ≤ p.topGrade) (hv : ofOrd (α + L) ≤ p.someProvisionalValue d.1) :
    extVisibilityReplace (p.scheme.rows.E c r) p.topGrade L ≤ p.scheme.rows.E c d := by
  by_cases hcap : p.ProvisionalCap d.1
  · obtain ⟨s, hs, hsd⟩ := hcap.transport d.2 hsc hgr hc
    exact ((evr_mono (hmin s hs) hL).trans
      (evr_offset_mono (p.scheme.rows.E c s) p.topGrade hL)).trans hsd
  · have hnotself : extVisibilityReplace (p.scheme.rows.E c d) p.topGrade p.topGrade ≠
        p.scheme.rows.E c d := fun h =>
      hcap ⟨c, d.2, d, hsc, hgr, hc, hd, h.le⟩
    obtain ⟨a, ha, hfp⟩ : ∃ a : Ordinal.{0}, p.scheme.rows.E c d = ofOrd a ∧
        finitePart a < p.topGrade := by
      rcases ExtOrd.cases (p.scheme.rows.E c d) with hb | ht | ⟨a, ha⟩
      · simp [hb] at hnotself
      · simp [ht] at hnotself
      · refine ⟨a, ha, ?_⟩
        by_contra hn
        exact hnotself (by rw [ha, extVisibilityReplace_of_le_finitePart (not_lt.mp hn)])
    have hband : p.ProvisionalBand d.1 (finitePart a) := by
      refine ⟨c, d.2, hsc, hgr, hc, ?_⟩
      change p.scheme.rows.E c d =
        extVisibilityReplace (p.scheme.rows.E c d) p.topGrade (finitePart a)
      rw [ha, extVisibilityReplace_of_finitePart_lt hfp, limitPart_add_finitePart]
    have hval : p.someProvisionalValue d.1 = ofOrd (α + finitePart a) :=
      (isProvisionalValue_iff.mp (Or.inr (Or.inr ⟨hd, hcap, finitePart a, hband, rfl⟩))).symm
    have hLf : L ≤ finitePart a := by
      rw [hval, ofOrd_le_ofOrd] at hv
      exact Nat.cast_le.mp (le_of_add_le_add_left hv)
    apply (evr_mono (hmin d hd) hL).trans
    rw [ha, extVisibilityReplace_of_finitePart_lt hfp, ofOrd_le_ofOrd]
    exact (add_le_add_right (Nat.cast_le.mpr hLf) _).trans_eq (limitPart_add_finitePart a)

/-- The marker is an actual top occurrence, chosen from a finite nonempty
set of arguments of the maximal top owner. -/
theorem exists_marker (hsc : p.scheme.scheme.scope c = Finset.univ)
    (hgr : p.scheme.scheme.grade c = p.topGrade) (hc : p.label c = ⊤) :
    ∃ r : p.scheme.scheme.below (p.scheme.scheme.cell c), p.label r.1 = ⊤ ∧
      ∀ (L : ℕ), L ≤ p.topGrade →
        ∀ d : p.scheme.scheme.below (p.scheme.scheme.cell c), p.label d.1 = ⊤ →
          ofOrd (α + L) ≤ p.someProvisionalValue d.1 →
            extVisibilityReplace (p.scheme.rows.E c r) p.topGrade L ≤ p.scheme.rows.E c d := by
  classical
  let : Fintype (p.scheme.scheme.below (p.scheme.scheme.cell c)) := Fintype.ofFinite _
  let T := Finset.univ.filter fun d : p.scheme.scheme.below (p.scheme.scheme.cell c) =>
    p.label d.1 = ⊤
  have hT : T.Nonempty := ⟨⟨c, GradedLe.refl _⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hc⟩⟩
  obtain ⟨r, hr, hmin⟩ := T.exists_min_image (p.scheme.rows.E c) hT
  refine ⟨r, (Finset.mem_filter.mp hr).2, fun L hL d hd hv => ?_⟩
  exact marker_le_of_provisional hsc hgr hc r
    (fun s hs => hmin s (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hs⟩)) d hd hL hv

/-- An actual hollow-growth context with its marker and root source inequalities.
The top grade exceeds both requested floors. This constructs calibration data,
not the physical receiving scheme which would consume it. -/
theorem exists_hollow_marker_context {M : Type*} {α : LimitStage}
    {W : KnightRealization α M} (hM : W.IsModel) (hg : W.HasTopGradeGrowth)
    (hh : W.IsHollow) {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n)
    (hp : W.eval t = some p) (K L : ℕ) :
    ∃ (y : W.LabelledExt) (f : Fin n ↪ Fin y.arity) (_hf : f.trans y.tuple = t)
      (hpy : typeMap f y.type = some p) (c : Cell y.type.scheme.scheme)
      (r : y.type.scheme.scheme.below (y.type.scheme.scheme.cell c)),
      max K L < y.type.topGrade ∧ y.type.scheme.scheme.scope c = Finset.univ ∧
      y.type.scheme.scheme.grade c = y.type.topGrade ∧ y.type.label c = ⊤ ∧
      y.type.label r.1 = ⊤ ∧
      (∀ d, p.label d ≠ ⊤ → y.type.someProvisionalValue (mapCell hpy d) = p.label d) ∧
      (∀ d, p.label d = ⊤ →
        ∃ hd : GradedLe (y.type.scheme.scheme.cell (mapCell hpy d))
            (y.type.scheme.scheme.cell c),
          extVisibilityReplace (y.type.scheme.rows.E c r) y.type.topGrade L ≤
            y.type.scheme.rows.E c ⟨mapCell hpy d, hd⟩) := by
  obtain ⟨y, f, hf, hpy, c, hN, hsc, hgr, hc, hproper, htop⟩ :=
    GrowthContextSynchronization.exists_hollow_context hM hg hh t p hp (max K L) L
  obtain ⟨r, hr, hm⟩ := exists_marker hsc hgr hc
  refine ⟨y, f, hf, hpy, c, r, hN, hsc, hgr, hc, hr, hproper, fun d hd => ?_⟩
  have hdtop : y.type.label (mapCell hpy d) = ⊤ := by rw [label_mapCell hpy, hd]
  have hbelow : GradedLe (y.type.scheme.scheme.cell (mapCell hpy d))
      (y.type.scheme.scheme.cell c) := by
    constructor
    · change y.type.scheme.scheme.scope (mapCell hpy d) ⊆ y.type.scheme.scheme.scope c
      rw [hsc]
      exact Finset.subset_univ _
    · change y.type.scheme.scheme.grade (mapCell hpy d) ≤ y.type.scheme.scheme.grade c
      rw [hgr]
      exact le_csSup y.type.topGrades_bddAbove (grade_mem_topGrades hdtop)
  exact ⟨hbelow, hm L ((le_max_right K L).trans hN.le)
    ⟨mapCell hpy d, hbelow⟩ hdtop (htop d hd).le⟩

end
end VaughtConjecture.Knight.GrowthMarkerCalibration

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.HollowGrowthReference
section _Consolidated_006

/-! # Actual references and a top marker in one hollow-growth context

Acquire proper block representatives first, then grow and synchronize above
their arity and offsets. The final top owner reads every reference and every
original root cell. Its least-top marker supplies the weak root inequality.
No receiving scheme or stable model is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HollowGrowthReference
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}

/-- All entries are occurrences of one actual labelled context. The threshold
is its maximal top grade, not its arity. -/
structure Data {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n)
    (reqs : List BlockRequest) (R Nmin : ℕ) where
  context : W.LabelledExt
  face : Fin n ↪ Fin context.arity
  face_tuple : face.trans context.tuple = t
  face_type : typeMap face context.type = some p
  cap : Cell context.type.scheme.scheme
  cap_scope : context.type.scheme.scheme.scope cap = Finset.univ
  cap_grade : context.type.scheme.scheme.grade cap = context.type.topGrade
  cap_top : context.type.label cap = ⊤
  large : max (max n R) Nmin < context.type.topGrade
  marker : context.type.scheme.scheme.below (context.type.scheme.scheme.cell cap)
  marker_top : context.type.label marker.1 = ⊤
  root_below : ∀ d : Cell p.scheme.scheme,
    GradedLe (context.type.scheme.scheme.cell (mapCell face_type d))
      (context.type.scheme.scheme.cell cap)
  ref : Ordinal.{0} → context.type.scheme.scheme.below (context.type.scheme.scheme.cell cap)
  off : Ordinal.{0} → ℕ
  ref_label : ∀ r ∈ reqs, context.type.label (ref r.block).1 = ofOrd (r.block + off r.block)
  ref_off_lt : ∀ r ∈ reqs, off r.block < context.type.topGrade
  request_off_lt : ∀ r ∈ reqs, r.offset < context.type.topGrade
  top_root : ∀ d : Cell p.scheme.scheme, p.label d = ⊤ →
    extVisibilityReplace (context.type.scheme.rows.E cap marker) context.type.topGrade R ≤
      context.type.scheme.rows.E cap ⟨mapCell face_type d, root_below d⟩

/-- The joint context is constructed, including empty roots and empty request
lists. The requested offset and threshold floor precede the final growth step. -/
theorem exists_data (hM : W.IsModel) (hg : W.HasTopGradeGrowth) (hh : W.IsHollow)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : W.eval t = some p)
    (reqs : List BlockRequest)
    (hreqs : ∀ r ∈ reqs, IsNonSuccessor r.block ∧ r.block < α.1) (R Nmin : ℕ) :
    Nonempty (Data (W := W) t p reqs R Nmin) := by
  obtain ⟨C, hCN, -, -⟩ := exists_referenceContext_margin hM p hp reqs hreqs
    (max (max n R) Nmin)
  have hpc : typeMap C.proj C.p₀ = some p := by
    have h := hM.consistent C.ctx C.p₀ C.proj C.eval_ctx
    rw [C.proj_ctx, hp, knightTower_pull] at h
    exact h.symm
  obtain ⟨y, f, hf, hcy, c, r, hN, hsc, hgr, hc, hr, -, hroot⟩ :=
    GrowthMarkerCalibration.exists_hollow_marker_context hM hg hh C.ctx C.p₀ C.eval_ctx
      (max C.m C.N) R
  have hNm : C.m < y.type.topGrade :=
    (le_max_left C.m C.N).trans_lt ((le_max_left _ R).trans_lt hN)
  have hNC : C.N < y.type.topGrade :=
    (le_max_right C.m C.N).trans_lt ((le_max_left _ R).trans_lt hN)
  have hpy : typeMap (C.proj.trans f) y.type = some p := by
    rw [← typeMap_trans C.proj f y.type C.p₀ hcy]
    exact hpc
  have below (d : Cell C.p₀.scheme.scheme) :
      GradedLe (y.type.scheme.scheme.cell (mapCell hcy d)) (y.type.scheme.scheme.cell c) := by
    constructor
    · change y.type.scheme.scheme.scope (mapCell hcy d) ⊆ y.type.scheme.scheme.scope c
      rw [hsc]
      exact Finset.subset_univ _
    · change y.type.scheme.scheme.grade (mapCell hcy d) ≤ y.type.scheme.scheme.grade c
      rw [hgr, grade_mapCell hcy]
      have h := C.p₀.scheme.scheme.grade_le_card_scope d
      have hcard := Finset.card_le_univ (C.p₀.scheme.scheme.scope d)
      simp only [Fintype.card_fin] at hcard
      exact h.trans (hcard.trans hNm.le)
  have rootBelow (d : Cell p.scheme.scheme) :
      GradedLe (y.type.scheme.scheme.cell (mapCell hpy d)) (y.type.scheme.scheme.cell c) := by
    rw [mapCell_trans hcy hpc hpy d]
    exact below (mapCell hpc d)
  refine ⟨{
    context := y
    face := C.proj.trans f
    face_tuple := by rw [Function.Embedding.trans_assoc, hf, C.proj_ctx]
    face_type := hpy
    cap := c
    cap_scope := hsc
    cap_grade := hgr
    cap_top := hc
    large := hCN.trans hNC
    marker := r
    marker_top := hr
    root_below := rootBelow
    ref := fun μ => ⟨mapCell hcy (C.repBase μ), below (C.repBase μ)⟩
    off := C.repOff
    ref_label := fun b hb => (label_mapCell hcy _).trans (C.rep_label b hb)
    ref_off_lt := fun b hb => (C.rep_off_lt b hb).trans hNC
    request_off_lt := fun b hb => (C.offset_lt b hb).trans hNC
    top_root := ?_
  }⟩
  intro d hd
  obtain ⟨hbelow, hle⟩ := hroot (mapCell hpc d) (by rw [label_mapCell hpc, hd])
  have heq : (⟨mapCell hpy d, rootBelow d⟩ :
      y.type.scheme.scheme.below (y.type.scheme.scheme.cell c)) =
      ⟨mapCell hcy (mapCell hpc d), hbelow⟩ :=
    Subtype.ext (mapCell_trans hcy hpc hpy d)
  rw [heq]
  exact hle

end
end VaughtConjecture.Knight.HollowGrowthReference

end

end _Consolidated_006
