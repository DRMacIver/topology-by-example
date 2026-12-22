/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer011
public import VaughtConjecture.Layer055
public import VaughtConjecture.Layer074

/-!
# `VaughtConjecture.Layer077`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CoupledRepairPaste
section _Consolidated_001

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

end _Consolidated_001

-- Source: VaughtConjecture.Knight.FiniteCutEntailment
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.Knight.SlackCutPasting
section _Consolidated_003

/-! # Pasting with one grade of slack

A monotone operation fixing a cut commutes with capped pasting without input agreement
if it preserves the strict lower half of the cut. Visibility replacement has this property
when the cut is self-visible one grade higher than the thresholds in use.

This is a locality tool, not a general bountifulness theorem: sections must still be
constructed, and availability involves a choice of dominating controller. Separate
existential domination is not, by itself, preserved by coordinatewise pasting.

For actual respecting inputs, `paste_iff_high_controller_overlap` isolates the exact
availability condition. Unique graded indices suffice, but are not imposed on the
existing constructions, which genuinely have multiple cells at some indices. The
fixed repaired three-level scheme also pastes at slack cuts by its exact classification.

The extra visibility is essential for unrestricted operation commutation. It cannot
be substituted for the externally supplied cap in unrestricted bountifulness, nor
confused with the limit stage used for reduction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-- Strict preservation below a fixed cut replaces the agreement hypothesis of
`map_paste_of_agree`. The two inputs here are arbitrary. -/
theorem map_paste_of_strict_cut {α : Type*} [LinearOrder α] {g q s : α}
    (f : α → α) (hf : Monotone f) (hg : f g = g)
    (hstrict : ∀ x, x < g → f x < g) :
    f (paste g q s) = paste g (f q) (f s) := by
  by_cases hq : q < g
  · rw [paste_of_lt hq, paste_of_lt (hstrict q hq)]
  · have hqg : g ≤ q := le_of_not_gt hq
    have hfg : g ≤ f q := hg ▸ hf hqg
    rw [paste_of_ge hqg, paste_of_ge hfg, hf.map_max, hg]

/-- Above the cut in both inputs, domination by a pasted controller is exactly an
overlap condition: its first value reaches the cut and its second dominates the source. -/
theorem paste_le_iff_high_overlap {α : Type*} [LinearOrder α] {g q s q' s' : α}
    (hq : g ≤ q) (hs : g < s) :
    paste g q s ≤ paste g q' s' ↔ g ≤ q' ∧ s ≤ s' := by
  rw [paste_of_ge hq, max_eq_right hs.le]
  unfold paste
  split_ifs <;> grind

/-- Replacement below a strictly higher visibility threshold cannot land on the cut. -/
theorem evr_lt_of_slack_cut {g x : ExtOrd} {K k i : ℕ}
    (hg : SelfVis (K + 1) g) (hk : k ≤ K) (hi : i ≤ k) (hx : x < g) :
    extVisibilityReplace x k i < g := by
  have hle : extVisibilityReplace x k i ≤ g :=
    extVisibilityReplace_le_of_le_selfVis hi (hg.mono (by omega)) hx.le
  refine lt_of_le_of_ne hle ?_
  intro heq
  by_cases hsame : extVisibilityReplace x k i = x
  · exact hx.ne (hsame.symm.trans heq)
  obtain ⟨a, rfl, ha⟩ := exists_of_extVisibilityReplace_ne hsame
  rw [extVisibilityReplace_of_finitePart_lt ha] at heq
  have hfp := (selfVis_ofOrd_iff.mp (heq.symm ▸ hg))
  rw [finitePart_limitPart_add_nat] at hfp
  omega

/-- One grade of slack makes every bounded replacement commute with the paste, with
no agreement of its two inputs. Bottom and top cuts are included. -/
theorem evr_paste_of_slack {g q s : ExtOrd} {K k i : ℕ}
    (hg : SelfVis (K + 1) g) (hk : k ≤ K) (hi : i ≤ k) :
    extVisibilityReplace (paste g q s) k i =
      paste g (extVisibilityReplace q k i) (extVisibilityReplace s k i) := by
  apply map_paste_of_strict_cut _ (fun _ _ h => evr_mono h hi)
  · exact evr_eq_self_of_selfVis (hg.mono (by omega)) i
  · intro x hx
    exact evr_lt_of_slack_cut hg hk hi hx

/-- The useful part of controller capping, with the bottom-controller case included:
an exact shifter with bounded-threshold commutation and all-threshold bottom propagation. -/
theorem exists_exact_capped_shifter {D : Type*} {grade : D → ℕ} {E p : D → ExtOrd} {c : D}
    (hmax : ∀ d, grade d ≤ grade c) (hvis : SelfVis (grade c) (p c))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c))) :
    ∃ τ : ExtOrd → ExtOrd, τ ⊥ = ⊥ ∧ Monotone τ ∧
      (∀ d, τ (E d) = min (p d) (p c)) ∧
      (∀ x k i, k ≤ grade c → i ≤ k →
        τ (extVisibilityReplace x k i) = extVisibilityReplace (τ x) k i) ∧
      (∀ x, τ x = ⊥ → ∀ k i, i ≤ k → τ (extVisibilityReplace x k i) = ⊥) := by
  by_cases hb : p c = ⊥
  · refine ⟨fun _ => ⊥, rfl, monotone_const, ?_, ?_, ?_⟩
    · intro d
      simp only [hb, min_bot_right]
    · intro x k i _ _
      exact (extVisibilityReplace_bot k i).symm
    · intros
      rfl
  · obtain ⟨_, τ, _, _, hbot, hmono, _, _, _, hsrc, hcomm, hprop⟩ :=
      exists_cappedWitness grade E p c hmax hvis hb hloc
    exact ⟨τ, hbot, hmono, hsrc, hcomm, hprop⟩

/-- Two actual controller localities paste to a full faithful locality at a slack cut.
This includes clause 5 at every threshold, not just a bounded check or a row equation.
No agreement between the two labellings is assumed. -/
theorem TransformsTo.paste_capped_of_slack {D : Type*} {grade : D → ℕ}
    {E q s : D → ExtOrd} {c : D} {g : ExtOrd}
    (hmax : ∀ d, grade d ≤ grade c)
    (hqvis : SelfVis (grade c) (q c)) (hsvis : SelfVis (grade c) (s c))
    (hg : SelfVis (grade c + 1) g)
    (hq : TransformsTo grade E (fun d => min (q d) (q c)))
    (hs : TransformsTo grade E (fun d => min (s d) (s c))) :
    TransformsTo grade E (fun d => min (paste g (q d) (s d)) (paste g (q c) (s c))) := by
  obtain ⟨τq, hqb, hqm, hqs, hqc, hqp⟩ := exists_exact_capped_shifter hmax hqvis hq
  obtain ⟨τs, hsb, hsm, hss, hsc, hsp⟩ := exists_exact_capped_shifter hmax hsvis hs
  refine ⟨Transform.stepSuppressor (grade c), fun x => paste g (τq x) (τs x),
    Transform.stepSuppressor_antitone _, Transform.stepSuppressor_selfVis _, ?_, ?_, ?_, ?_⟩
  · dsimp only
    rw [hqb, hsb, paste_bot]
  · exact fun _ _ h => paste_mono (hqm h) (hsm h)
  · intro x k hact i hi
    dsimp only at hact ⊢
    by_cases hk : k ≤ grade c
    · rw [hqc x k i hk hi, hsc x k i hk hi, evr_paste_of_slack hg hk hi]
    · rw [Transform.stepSuppressor_of_gt (not_le.mp hk)] at hact
      have hb := le_bot_iff.mp hact
      rw [hb, extVisibilityReplace_bot]
      exact paste_coupling (fun h => hqp x h k i hi) (fun h => hsp x h k i hi) hb
  · intro d
    dsimp only
    rw [Transform.stepSuppressor_of_le (hmax d), min_top_right, hqs, hss, paste_min]

section Locality

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} {q s : D.below BJ → ExtOrd}

/-- On an arbitrary scheme, all localities of two respecting labellings paste at a
slack cut. Availability of the pasted labelling is deliberately not asserted here. -/
theorem RespectsSemanticsBelow.locality_paste_of_slack
    (hq : RespectsSemanticsBelow sem BJ q) (hs : RespectsSemanticsBelow sem BJ s)
    {g : ExtOrd} (hg : SelfVis (BJ.2 + 1) g) (c : D.below BJ) :
    TransformsTo (fun d : D.below (D.cell c.1) => D.grade d.1) (sem.E c.1)
      (fun d => min (paste g (q (CellScheme.below.incl c d)) (s (CellScheme.below.incl c d)))
        (paste g (q c) (s c))) := by
  let c₀ : D.below (D.cell c.1) := ⟨c.1, GradedLe.refl _⟩
  have hqvis : SelfVis (D.grade c.1) (q (CellScheme.below.incl c c₀)) :=
    (hq.orderly c).symm
  have hsvis : SelfVis (D.grade c.1) (s (CellScheme.below.incl c c₀)) :=
    (hs.orderly c).symm
  exact TransformsTo.paste_capped_of_slack (c := c₀) (fun d => d.2.2) hqvis hsvis
    (hg.mono (Nat.add_le_add_right c.2.2 1)) (hq.locality c) (hs.locality c)

/-- At a slack cut, the precise remaining law is overlap of high-controller sets.
The first labelling's availability handles sources below the cut and sources whose
second value is at most the cut. Only the high/high case needs a joint witness.
This is an equivalence on actual respecting inputs, not a scalar sufficiency assumption. -/
theorem RespectsSemanticsBelow.paste_iff_high_controller_overlap
    (hq : RespectsSemanticsBelow sem BJ q) (hs : RespectsSemanticsBelow sem BJ s)
    {g : ExtOrd} (hg : SelfVis (BJ.2 + 1) g) :
    RespectsSemanticsBelow sem BJ (fun d => paste g (q d) (s d)) ↔
      ∀ a b : D.below BJ, D.scope a.1 ⊆ D.scope b.1 → D.grade a.1 = D.grade b.1 →
        g ≤ q a → g < s a →
        ∃ c : D.below BJ, D.cell c.1 = D.cell b.1 ∧ g ≤ q c ∧ s a ≤ s c := by
  constructor
  · intro hp a b hab hgrade hqa hsa
    obtain ⟨c, hc, hle⟩ := hp.availability a b hab hgrade
    exact ⟨c, hc, (paste_le_iff_high_overlap hqa hsa).mp hle⟩
  · intro hoverlap
    refine ⟨?_, fun c => hq.locality_paste_of_slack hs hg c, ?_⟩
    · intro d
      exact (paste_visible (hg.mono (d.2.2.trans (Nat.le_succ _)))
        (hq.orderly d).symm (hs.orderly d).symm).symm
    · intro a b hab hgrade
      obtain ⟨c, hc, hqle⟩ := hq.availability a b hab hgrade
      by_cases hqa : q a < g
      · refine ⟨c, hc, ?_⟩
        calc
          paste g (q a) (s a) = paste g (q a) ⊥ := by rw [paste_of_lt hqa, paste_of_lt hqa]
          _ ≤ paste g (q c) (s c) := paste_mono hqle bot_le
      · have hga : g ≤ q a := le_of_not_gt hqa
        by_cases hsa : s a ≤ g
        · refine ⟨c, hc, ?_⟩
          rw [paste_of_ge hga, max_eq_left hsa, paste_of_ge (hga.trans hqle)]
          exact le_max_left _ _
        · obtain ⟨d, hd, hqd, hsd⟩ := hoverlap a b hab hgrade hga (lt_of_not_ge hsa)
          exact ⟨d, hd, (paste_le_iff_high_overlap hga (lt_of_not_ge hsa)).mpr ⟨hqd, hsd⟩⟩

/-- A common dominating controller for the two inputs supplies the remaining availability
law. This is an explicit sufficient condition, not inferred from separate availability. -/
theorem RespectsSemanticsBelow.paste_of_joint_domination
    (hq : RespectsSemanticsBelow sem BJ q) (hs : RespectsSemanticsBelow sem BJ s)
    {g : ExtOrd} (hg : SelfVis (BJ.2 + 1) g)
    (hjoint : ∀ a b : D.below BJ, D.scope a.1 ⊆ D.scope b.1 → D.grade a.1 = D.grade b.1 →
      ∃ c : D.below BJ, D.cell c.1 = D.cell b.1 ∧ q a ≤ q c ∧ s a ≤ s c) :
    RespectsSemanticsBelow sem BJ (fun d => paste g (q d) (s d)) := by
  apply (hq.paste_iff_high_controller_overlap hs hg).mpr
  intro a b hab hgrade hqa _
  obtain ⟨c, hc, hqle, hsle⟩ := hjoint a b hab hgrade
  exact ⟨c, hc, hqa.trans hqle, hsle⟩

/-- If a graded index has at most one cell in the lower set, the two availability
witnesses must be the same cell. No uniqueness assumption is made elsewhere. -/
theorem RespectsSemanticsBelow.paste_of_index_injective
    (hq : RespectsSemanticsBelow sem BJ q) (hs : RespectsSemanticsBelow sem BJ s)
    {g : ExtOrd} (hg : SelfVis (BJ.2 + 1) g)
    (hinj : Function.Injective (fun d : D.below BJ => D.cell d.1)) :
    RespectsSemanticsBelow sem BJ (fun d => paste g (q d) (s d)) := by
  apply hq.paste_of_joint_domination hs hg
  intro a b hab hgrade
  obtain ⟨c, hc, hqle⟩ := hq.availability a b hab hgrade
  obtain ⟨d, hd, hsle⟩ := hs.availability a b hab hgrade
  have hcd : c = d := hinj (hc.trans hd.symm)
  exact ⟨c, hc, hqle, hcd ▸ hsle⟩

end Locality

/-- On the fixed repaired three-level semantics, all seven-parameter legality laws
survive arbitrary pasting at a grade-four-visible cap. At a merely grade-three-visible
cap, use the shared-proper-probe theorem instead. -/
theorem legal_paste_of_slack {g v x₀ x₁ H z₁ z₂ w v' x₀' x₁' H' z₁' z₂' w' : ExtOrd}
    (L : Legal₃ v x₀ x₁ H z₁ z₂ w) (S : Legal₃ v' x₀' x₁' H' z₁' z₂' w')
    (hg : SelfVis 4 g) :
    Legal₃ (paste g v v') (paste g x₀ x₀') (paste g x₁ x₁') (paste g H H') (paste g z₁ z₁')
      (paste g z₂ z₂') (paste g w w') := by
  have hg1 : SelfVis 1 g := hg.mono (by decide)
  have hg2 : SelfVis 2 g := hg.mono (by decide)
  have hg3 : SelfVis 3 g := hg.mono (by decide)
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
    paste_visible hg3 L.vis1 S.vis1, paste_visible hg3 L.vis2 S.vis2,
    paste_visible hg3 L.visw S.visw, ?_, ?_, ?_,
    paste_coupling L.coup₃ S.coup₃, ?_⟩
  · rw [← paste_min]
    exact paste_visible hg3 L.vismin S.vismin
  · rw [L.orbit, S.orbit, ← evr_paste_of_slack hg (by decide) le_rfl, paste_min]
  · rw [← paste_min, evr_paste_of_slack hg (by decide) (by decide), L.fix, S.fix]
  · rw [← paste_min]
    exact paste_coupling L.coup₄ S.coup₄

/-- The fixed repaired scheme needs no shared-probe hypothesis at a slack cut;
its existing necessity and sufficiency theorems discharge availability as well. -/
theorem respectsR_paste_of_slack {q s : D₂.below (Finset.univ, 3) → ExtOrd}
    (hq : RespectsSemanticsBelow rowsR (Finset.univ, 3) q)
    (hs : RespectsSemanticsBelow rowsR (Finset.univ, 3) s)
    (sc : D₂.below (Finset.univ, 3)) (hsc : IsProper sc.1) (hgrade : D₂.grade sc.1 = 1)
    (s1 : D₂.below (Finset.univ, 3)) (hs1 : IsProper s1.1) (hs1c : D₂.cell s1.1 = ({1}, 1))
    {g : ExtOrd} (hg : SelfVis 4 g) :
    RespectsSemanticsBelow rowsR (Finset.univ, 3) (fun d => paste g (q d) (s d)) := by
  obtain ⟨Q, LQ⟩ := shape_legal_of_respectsR hq sc hsc hgrade s1 hs1 hs1c
  obtain ⟨S, LS⟩ := shape_legal_of_respectsR hs sc hsc hgrade s1 hs1 hs1c
  exact respects_of_shape₃ (legal_paste_of_slack LQ LS hg) (shape_paste Q S g)

/-- The slack assumption cannot be dropped from the operation-commutation theorem.
Here the cut is grade-three visible, but replacement reaches it from strictly below. -/
theorem evr_paste_boundary_counterexample :
    SelfVis 3 (ofOrd 3) ∧
      extVisibilityReplace (paste (ofOrd 3) (ofOrd 1) ⊤) 3 3 ≠
        paste (ofOrd 3) (extVisibilityReplace (ofOrd 1) 3 3) (extVisibilityReplace ⊤ 3 3) := by
  have h13 : ofOrd 1 < ofOrd 3 := by norm_num
  have hfp : finitePart (1 : Ordinal.{0}) < 3 := by
    simpa using (show finitePart ((1 : ℕ) : Ordinal.{0}) < 3 by
      rw [Value.finitePart_natCast]
      decide)
  have hr : extVisibilityReplace (ofOrd 1) 3 3 = ofOrd 3 := by
    have hl : limitPart (1 : Ordinal.{0}) = 0 := by simpa using Value.limitPart_natCast 1
    rw [extVisibilityReplace_of_finitePart_lt hfp]
    simp only [hl, zero_add, Nat.cast_ofNat]
  refine ⟨selfVis_ofOrd_iff.mpr ?_, ?_⟩
  · have hf3 : finitePart (3 : Ordinal.{0}) = 3 := by simpa using Value.finitePart_natCast 3
    exact hf3.ge
  · rw [paste_of_lt h13, hr, extVisibilityReplace_top, paste_of_ge le_rfl, max_eq_right le_top]
    exact ofOrd_ne_top 3

/-- Separate witnesses for existential domination need not survive a paste. This is
an order-theoretic regression, not a claim that these tuples respect some semantics. -/
theorem separate_domination_does_not_paste :
    let q : Fin 3 → ℕ := ![5, 5, 0]
    let s : Fin 3 → ℕ := ![6, 0, 6]
    (q 0 ≤ q 1 ∨ q 0 ≤ q 2) ∧ (s 0 ≤ s 1 ∨ s 0 ≤ s 2) ∧
      ¬ (paste 4 (q 0) (s 0) ≤ paste 4 (q 1) (s 1) ∨
        paste 4 (q 0) (s 0) ≤ paste 4 (q 2) (s 2)) := by
  decide

end VaughtConjecture.Knight

end

end _Consolidated_003
