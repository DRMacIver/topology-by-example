/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part04
public import VaughtConjecture.Knight.Part07
public import VaughtConjecture.Knight.Part09
public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part11
public import VaughtConjecture.Knight.Part12
public import VaughtConjecture.Knight.Part15
public import VaughtConjecture.Knight.Part16
public import VaughtConjecture.Knight.Part17
public import VaughtConjecture.Knight.Part19
public import VaughtConjecture.Knight.Part20

/-!
# `VaughtConjecture.Knight.Part21`

Consolidated from 27 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.LowOnlyRelease
section _Consolidated_001

/-! # Exact LOW-only frontier release with literal whole-root retention

The actual private source gap and the designated root-top predicate suffice. The proof
reuses the scalar release witness from `CappedDonorRelease`, but constructs the section
and both original-scheme bountifulness calls without a `Ref` or `LowRef`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly.SourceGap

open Transform Value ExtOrd SharpWitnessComposition AmalgamationPlan CappedDonor
open CappedDonor.Ref.LowRef

variable {n K : ℕ} {C : SemScheme n} (L : SourceGap C K)

/-- A positive-cap frontier release on the unchanged private scheme. The root may have
arbitrarily high grades; only its low part passes through the owner's cap. -/
theorem exists_release {j : ℕ} (hj : K ≤ j)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ) (hγpos : γ ≠ ⊥) (he : γ < L.eC hj v)
    {A : Finset (Fin n)} (hA : A ∈ C.scheme.plan) (hAc : A ⊆ C.scheme.scope L.c)
    (T : Cell C.scheme → Prop)
    (htop : ∀ a : C.scheme.below (faceIndex A j), T a.1 → C.scheme.grade a.1 ≤ K)
    (hgap : ∀ (a : C.scheme.below (faceIndex A K))
      (ha : GradedLe (C.scheme.cell a.1) (C.scheme.cell L.c)),
      T a.1 → L.h < C.rows.E L.c ⟨a.1, ha⟩)
    (hshield : ∀ a : C.scheme.below (faceIndex A j), ¬ T a.1 →
      v (CellScheme.below.mono (faceIndex_le A j) a) < γ) :
    ∃ v' : C.scheme.below (effC n j) → ExtOrd,
      RespectsSemanticsBelow C.rows (effC n j) v' ∧
      (∀ a : C.scheme.below (faceIndex A j),
        v' (CellScheme.below.mono (faceIndex_le A j) a) =
          v (CellScheme.below.mono (faceIndex_le A j) a)) ∧
      (∀ d, min (v' d) γ = min (v d) γ) ∧
      v' (L.rC hj) = γ ∧ v (L.cC hj) ≤ v' (L.cC hj) ∧ L.eC hj v' = γ := by
  have hγK : SelfVis K γ := hγ.mono (le_min hj L.K_le)
  set w₀ := L.lowD hj v
  have hw₀ := L.lowD_respects hj hv
  have hLvis := L.c_selfVis hw₀
  have hγL : γ < w₀ L.cL := he.trans_le (L.e_le_c _)
  have hγr : γ ≤ w₀ L.r := L.le_r_of_lt_e hγK he
  obtain ⟨τ, hτ, -, hread⟩ := L.exists_witness hw₀
  have hν : Witness (gTop K) (releaseShifter τ L.h γ) :=
    releaseShifter_witness hτ L.h_selfVis hγK hγpos
  set w : L.Dom → ExtOrd := fun d => releaseShifter τ L.h γ (C.rows.E L.c d)
  have hE := C.consistent L.c
  have hcapL : SelfVis (C.scheme.cell L.c).2 (w₀ L.cL) := by
    change SelfVis (C.scheme.grade L.c) (w₀ L.cL)
    rw [L.c_grade]; exact hLvis
  have ht : RespectsSemanticsBelow C.rows (C.scheme.cell L.c)
      (fun d => τ (C.rows.E L.c d)) := by
    have heq : (fun d : L.Dom => τ (C.rows.E L.c d)) =
        fun d => min (w₀ d) (w₀ L.cL) := funext hread
    rw [heq]; exact hw₀.cap hcapL
  have hw : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) w := by
    refine (map_respects_iff_rowBlockBottom hE L.grade_dom (boundedMap_of_witness hν)).mpr ?_
    refine rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects ht) fun d => ?_
    exact releaseShifter_eq_bot_iff hγpos _
  have hwc : w L.cL = w₀ L.cL := by
    change releaseShifter τ L.h γ (C.rows.E L.c L.cL) = _
    rw [releaseShifter_of_lt L.h_lt_c, hread, min_self]
  have hwr : w L.r = γ := by
    change releaseShifter τ L.h γ (C.rows.E L.c L.r) = _
    rw [releaseShifter_of_le L.srcE_r_le_h, hread]
    exact min_eq_right (le_min hγr hγL.le)
  have hwcap : ∀ d, min (w d) γ = min (w₀ d) γ := by
    intro d
    change min (releaseShifter τ L.h γ (C.rows.E L.c d)) γ = _
    unfold releaseShifter
    split_ifs
    · rw [hread, min_assoc, min_self, min_assoc, min_eq_right hγL.le]
    · rw [hread, min_assoc, min_eq_right hγL.le]
  have hfaceLe : GradedLe (faceIndex A K) (C.scheme.cell L.c) :=
    ⟨hAc, (min_le_right _ _).trans_eq L.c_grade.symm⟩
  have hwface : ∀ a : C.scheme.below (faceIndex A K),
      w (CellScheme.below.mono hfaceLe a) =
        min (w₀ (CellScheme.below.mono hfaceLe a)) (w₀ L.cL) := by
    intro a
    change releaseShifter τ L.h γ (C.rows.E L.c (CellScheme.below.mono hfaceLe a)) = _
    by_cases hat : T a.1
    · have hlt : L.h < C.rows.E L.c (CellScheme.below.mono hfaceLe a) :=
        hgap a (a.2.trans hfaceLe) hat
      rw [releaseShifter_of_lt hlt, hread]
    · have hlt : w₀ (CellScheme.below.mono hfaceLe a) < γ :=
        hshield (CellScheme.below.mono (faceIndex_mono A hj) a) hat
      unfold releaseShifter
      split_ifs
      · rw [hread, min_eq_left ((min_le_left _ _).trans hlt.le)]
      · rw [hread]
  have hrest : ∃ w' : L.Dom → ExtOrd,
      RespectsSemanticsBelow C.rows (C.scheme.cell L.c) w' ∧
      (∀ d, min (w' d) (w₀ L.cL) = min (w d) (w₀ L.cL)) ∧
      ∀ a : C.scheme.below (faceIndex A K),
        w' (CellScheme.below.mono hfaceLe a) = w₀ (CellScheme.below.mono hfaceLe a) := by
    by_cases hk : 0 < min A.card K
    · apply C.bountiful.extend (faceIndex_mem hA hk) (C.scheme.cell_mem L.c)
        hfaceLe (hw₀.mono hfaceLe) hw hcapL
      intro a
      rw [hwface, min_assoc, min_self]
    · exact ⟨w, hw, fun _ => rfl, fun a => (faceIndex_absent hk a).elim⟩
  obtain ⟨w', hw', hcap', hface'⟩ := hrest
  have hw'r : w' L.r = γ := by
    have h := hcap' L.r
    rw [hwr, min_eq_left hγL.le] at h
    exact eq_of_capAgree_of_lt (x := γ) (by rw [min_eq_left hγL.le]; exact h.symm) hγL
  have hw'c : w₀ L.cL ≤ w' L.cL := by
    have h := hcap' L.cL
    rw [hwc, min_self] at h
    exact h.symm ▸ min_le_left _ _
  have hw'cap : ∀ d, min (w' d) γ = min (w₀ d) γ := by
    intro d
    calc min (w' d) γ = min (min (w' d) (w₀ L.cL)) γ := by
            rw [min_assoc, min_eq_right hγL.le]
      _ = min (min (w d) (w₀ L.cL)) γ := by rw [hcap' d]
      _ = min (w d) γ := by rw [min_assoc, min_eq_right hγL.le]
      _ = min (w₀ d) γ := hwcap d
  obtain ⟨v', hv', hcap, hlow⟩ := C.bountiful.extend (C.scheme.cell_mem L.c)
    (effC_mem (L.K_pos.trans_le hj) (L.K_pos.trans_le L.K_le))
    (L.domLe hj) hw' hv hγ (fun d => (hw'cap d).symm)
  have hlowD : L.lowD hj v' = w' := funext hlow
  refine ⟨v', hv', ?_, hcap, ?_, ?_, ?_⟩
  · intro a
    by_cases hK : C.scheme.grade a.1 ≤ K
    · let aK : C.scheme.below (faceIndex A K) :=
        ⟨a.1, a.2.1, le_min (a.2.2.trans (min_le_left _ _)) hK⟩
      change L.lowD hj v' (CellScheme.below.mono hfaceLe aK) =
        L.lowD hj v (CellScheme.below.mono hfaceLe aK)
      rw [hlowD]
      exact hface' aK
    · exact eq_of_capAgree_of_lt (hcap _).symm (hshield a fun ht => hK (htop a ht))
  · change L.lowD hj v' L.r = γ
    rw [hlowD, hw'r]
  · change L.lowD hj v L.cL ≤ L.lowD hj v' L.cL
    rw [hlowD]; exact hw'c
  · unfold eC
    rw [hlowD]
    unfold e
    rw [hw'r, evr_eq_self_of_selfVis hγK, min_eq_right (hγL.le.trans hw'c)]

end VaughtConjecture.Knight.LowOnly.SourceGap

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.LowOnlyCompleteFields
section _Consolidated_002

/-! # Complete-field receipts for LOW-only repairs

Local repair changes present coordinates only. Future coordinates are retained literally,
and must still participate in LOW's non-top maximum. The activation barrier below quantifies
over the complete finite field vector, with no grade restriction on its non-top set.
These are receipt lemmas, not the two coface repair fibres themselves.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd AmalgamationPlan CappedDonor

noncomputable section

variable {n : ℕ} {P : SemScheme n} {j : ℕ}

open Classical in
/-- Install the constructed present section, preserving all still-future fields. -/
def completeAt (a : Cell P.scheme → ExtOrd)
    (u : P.scheme.below (effC n j) → ExtOrd) (d : Cell P.scheme) : ExtOrd :=
  if hd : GradedLe (P.scheme.cell d) (effC n j) then u ⟨d, hd⟩ else a d

theorem completeAt_present (a : Cell P.scheme → ExtOrd)
    (u : P.scheme.below (effC n j) → ExtOrd) (d : P.scheme.below (effC n j)) :
    completeAt a u d.1 = u d := by
  unfold completeAt
  rw [dite_eq_left d.2]
  rfl

theorem completeAt_future (a : Cell P.scheme → ExtOrd)
    (u : P.scheme.below (effC n j) → ExtOrd) (d : Cell P.scheme)
    (hd : j < P.scheme.grade d) : completeAt a u d = a d := by
  unfold completeAt
  rw [dite_eq_right (fun h => (not_le.mpr hd) (h.2.trans (min_le_left _ _)))]

theorem completeAt_respects (a : Cell P.scheme → ExtOrd)
    {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u) :
    RespectsSemanticsBelow P.rows (effC n j) (fun d => completeAt a u d.1) := by
  have h : (fun d : P.scheme.below (effC n j) => completeAt a u d.1) = u :=
    funext (completeAt_present a u)
  rw [h]; exact hu

/-- Every field, not just present fields, retains its original comparison-cap reading. -/
theorem completeAt_cap (a : Cell P.scheme → ExtOrd)
    {u : P.scheme.below (effC n j) → ExtOrd} {γ : ExtOrd}
    (hcap : ∀ d, min (u d) γ = min (a d.1) γ) (d : Cell P.scheme) :
    min (completeAt a u d) γ = min (a d) γ := by
  unfold completeAt
  split_ifs with hd
  · exact hcap ⟨d, hd⟩
  · rfl

section Barrier

variable {F : Type*} [Fintype F]

open Classical in
/-- The maximum includes every designated non-top field, irrespective of birth grade. -/
def nonTopMax (T : F → Prop) (a : F → ExtOrd) : ExtOrd :=
  (Finset.univ.filter fun d => ¬ T d).sup a

theorem le_nonTopMax {T : F → Prop} (a : F → ExtOrd) {d : F} (hd : ¬ T d) :
    a d ≤ nonTopMax T a := by
  classical
  exact Finset.le_sup (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩)

/-- Activation after clipping the cutoff pins all old non-top fields literally.
There is no exception for future fields or fields above the LOW threshold. -/
theorem clipped_activation {T : F → Prop} {a a' : F → ExtOrd} {b γ : ExtOrd}
    (hcap : ∀ d, min (a' d) γ = min (a d) γ)
    (hactive : nonTopMax T a' < min b γ) :
    (∀ d, ¬ T d → a' d = a d) ∧ nonTopMax T a' = nonTopMax T a ∧
      nonTopMax T a < b := by
  classical
  have hfix : ∀ d, ¬ T d → a' d = a d := by
    intro d hd
    exact (eq_of_capAgree_of_lt (hcap d)
      (((le_nonTopMax a' hd).trans_lt hactive).trans_le (min_le_right _ _))).symm
  have hM : nonTopMax T a' = nonTopMax T a := by
    apply Finset.sup_congr rfl
    intro d hd
    exact hfix d (Finset.mem_filter.mp hd).2
  exact ⟨hfix, hM, hM ▸ hactive.trans_le (min_le_left _ _)⟩

theorem clipped_cutoff_cap (b γ : ExtOrd) : min (min b γ) γ = min b γ := by
  rw [min_assoc, min_self]

/-- Turning gate and cutoff off is always compatible with the bottom cap. It does
not assert section supply, which still requires the original scheme's extension. -/
theorem off_bottom_cap (g b : ExtOrd) :
    min (⊥ : ExtOrd) ⊥ = min g ⊥ ∧ min (⊥ : ExtOrd) ⊥ = min b ⊥ := by
  simp

omit [Fintype F] in
/-- At top comparison cap, cap agreement is already literal agreement. -/
theorem top_cap_literal {a a' : F → ExtOrd}
    (hcap : ∀ d, min (a' d) ⊤ = min (a d) ⊤) : a' = a := by
  funext d
  simpa only [min_top_right] using hcap d

end Barrier
end

end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LowOnlyCommonRoot
section _Consolidated_003

/-! # Literal common-root transport for the gate-free LOW family

The input records occurrence and row identities, not a supplied repair or a
lawfulness-transport conclusion. The latter and opposite-face installation are
derived from those identities and the two original schemes' bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd AmalgamationPlan CappedDonor

variable {n : ℕ} {P C : SemScheme n}

/-- The complete common root, with exact original source rows. -/
structure CommonRoot (P C : SemScheme n) where
  A : Finset (Fin n)
  B : Finset (Fin n)
  A_mem : A ∈ P.scheme.plan
  B_mem : B ∈ C.scheme.plan
  card : A.card = B.card
  face : P.scheme.below (A, A.card) ≃ C.scheme.below (B, B.card)
  grade : ∀ a, P.scheme.grade a.1 = C.scheme.grade (face a).1
  scope : ∀ a b, P.scheme.scope a.1 ⊆ P.scheme.scope b.1 ↔
    C.scheme.scope (face a).1 ⊆ C.scheme.scope (face b).1
  row : ∀ (a : P.scheme.below (A, A.card))
    (d : P.scheme.below (P.scheme.cell a.1))
    (hd : GradedLe (C.scheme.cell (face ⟨d.1, d.2.trans a.2⟩).1)
      (C.scheme.cell (face a).1)),
    P.rows.E a.1 d = C.rows.E (face a).1 ⟨(face ⟨d.1, d.2.trans a.2⟩).1, hd⟩

namespace CommonRoot

variable (R : CommonRoot P C)

def fullP {j : ℕ} (a : P.scheme.below (faceIndex R.A j)) :
    P.scheme.below (R.A, R.A.card) :=
  ⟨a.1, a.2.1, a.2.2.trans (min_le_left _ _)⟩

def fullC {j : ℕ} (a : C.scheme.below (faceIndex R.B j)) :
    C.scheme.below (R.B, R.B.card) :=
  ⟨a.1, a.2.1, a.2.2.trans (min_le_left _ _)⟩

def faceAt (j : ℕ) : P.scheme.below (faceIndex R.A j) ≃
    C.scheme.below (faceIndex R.B j) where
  toFun a := ⟨(R.face (R.fullP a)).1, (R.face (R.fullP a)).2.1,
    le_min (R.face (R.fullP a)).2.2
      ((R.grade (R.fullP a)).symm.trans_le (a.2.2.trans (min_le_right _ _)))⟩
  invFun a := ⟨(R.face.symm (R.fullC a)).1, (R.face.symm (R.fullC a)).2.1,
    le_min (R.face.symm (R.fullC a)).2.2 (by
      have hg := R.grade (R.face.symm (R.fullC a))
      rw [Equiv.apply_symm_apply] at hg
      exact hg.trans_le (a.2.2.trans (min_le_right _ _)))⟩
  left_inv a := by
    apply Subtype.ext
    change (R.face.symm (R.face (R.fullP a))).1 = a.1
    exact congrArg Subtype.val (R.face.symm_apply_apply (R.fullP a))
  right_inv a := by
    apply Subtype.ext
    change (R.face (R.face.symm (R.fullC a))).1 = a.1
    exact congrArg Subtype.val (R.face.apply_symm_apply (R.fullC a))

theorem at_grade {j : ℕ} (a : P.scheme.below (faceIndex R.A j)) :
    P.scheme.grade a.1 = C.scheme.grade (R.faceAt j a).1 := R.grade (R.fullP a)

/-- Lawfulness transport is proved from every actual row identity. -/
theorem respects_iff {j : ℕ} (v : C.scheme.below (faceIndex R.B j) → ExtOrd) :
    RespectsSemanticsBelow C.rows (faceIndex R.B j) v ↔
      RespectsSemanticsBelow P.rows (faceIndex R.A j) (fun a => v (R.faceAt j a)) := by
  have h := respects_iff_of_equiv (sem' := P.rows) (sem := C.rows) (R.faceAt j)
    R.at_grade (fun a b => R.scope (R.fullP a) (R.fullP b))
    (fun a d hd => R.row (R.fullP a) d hd) (fun a => v (R.faceAt j a))
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using h.symm

def Shared (u : Cell P.scheme → ExtOrd) (v : Cell C.scheme → ExtOrd) : Prop :=
  ∀ a, u a.1 = v (R.face a).1

theorem shared_at {u : Cell P.scheme → ExtOrd} {v : Cell C.scheme → ExtOrd}
    (h : R.Shared u v) {j : ℕ} (a : P.scheme.below (faceIndex R.A j)) :
    u a.1 = v (R.faceAt j a).1 := h (R.fullP a)

/-- Installing the present vector keeps the entire common root, including its future part. -/
theorem shared_complete {j : ℕ} {u : Cell P.scheme → ExtOrd} {v : Cell C.scheme → ExtOrd}
    (h : R.Shared u v) (u' : P.scheme.below (effC n j) → ExtOrd)
    (v' : C.scheme.below (effC n j) → ExtOrd)
    (hface : ∀ a : P.scheme.below (faceIndex R.A j),
      u' (CellScheme.below.mono (faceIndex_le R.A j) a) =
        v' (CellScheme.below.mono (faceIndex_le R.B j) (R.faceAt j a))) :
    R.Shared (completeAt u u') (completeAt v v') := by
  intro a
  by_cases hj : P.scheme.grade a.1 ≤ j
  · let a' : P.scheme.below (faceIndex R.A j) := ⟨a.1, a.2.1, le_min a.2.2 hj⟩
    exact (completeAt_present u u' (CellScheme.below.mono (faceIndex_le R.A j) a')).trans
      ((hface a').trans
        (completeAt_present v v' (CellScheme.below.mono (faceIndex_le R.B j)
          (R.faceAt j a'))).symm)
  · rw [completeAt_future u u' a.1 (not_le.mp hj),
      completeAt_future v v' (R.face a).1 (by rw [← R.grade]; exact not_le.mp hj)]
    exact h a

/-- Prescribe the private root in the original donor, preserving all donor caps.
Empty roots and nominal grade zero need no bountifulness call. -/
theorem installP {j : ℕ} {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v)
    {γ : ExtOrd} (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ a : P.scheme.below (faceIndex R.A j),
      min (u (CellScheme.below.mono (faceIndex_le R.A j) a)) γ =
        min (v (CellScheme.below.mono (faceIndex_le R.B j) (R.faceAt j a))) γ) :
    ∃ u', RespectsSemanticsBelow P.rows (effC n j) u' ∧
      (∀ d, min (u' d) γ = min (u d) γ) ∧
      ∀ a : P.scheme.below (faceIndex R.A j),
        u' (CellScheme.below.mono (faceIndex_le R.A j) a) =
          v (CellScheme.below.mono (faceIndex_le R.B j) (R.faceAt j a)) := by
  by_cases hk : 0 < min R.A.card j
  · exact P.bountiful.extend (faceIndex_mem R.A_mem hk)
      (effC_mem (hk.trans_le (min_le_right _ _))
        ((hk.trans_le (min_le_left _ _)).trans_le (by simpa using Finset.card_le_univ R.A)))
      (faceIndex_le R.A j) ((R.respects_iff _).mp (hv.mono (faceIndex_le R.B j)))
      hu hγ hag
  · exact ⟨u, hu, fun _ => rfl, fun a => (faceIndex_absent hk a).elim⟩

/-- The reverse original-face installation uses the inverse actual root map. -/
theorem installC {j : ℕ} {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v)
    {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u)
    {γ : ExtOrd} (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ a : P.scheme.below (faceIndex R.A j),
      min (v (CellScheme.below.mono (faceIndex_le R.B j) (R.faceAt j a))) γ =
        min (u (CellScheme.below.mono (faceIndex_le R.A j) a)) γ) :
    ∃ v', RespectsSemanticsBelow C.rows (effC n j) v' ∧
      (∀ d, min (v' d) γ = min (v d) γ) ∧
      ∀ a : P.scheme.below (faceIndex R.A j),
        v' (CellScheme.below.mono (faceIndex_le R.B j) (R.faceAt j a)) =
          u (CellScheme.below.mono (faceIndex_le R.A j) a) := by
  by_cases hk : 0 < min R.B.card j
  · have hlaw : RespectsSemanticsBelow C.rows (faceIndex R.B j)
        (fun a => u (CellScheme.below.mono (faceIndex_le R.A j) ((R.faceAt j).symm a))) := by
      apply (R.respects_iff _).mpr
      simpa only [Equiv.symm_apply_apply] using hu.mono (faceIndex_le R.A j)
    obtain ⟨v', hv', hcap, hface⟩ := C.bountiful.extend (faceIndex_mem R.B_mem hk)
      (effC_mem (hk.trans_le (min_le_right _ _))
        ((hk.trans_le (min_le_left _ _)).trans_le (by simpa using Finset.card_le_univ R.B)))
      (faceIndex_le R.B j) hlaw hv hγ (fun a => by
        simpa only [Equiv.apply_symm_apply] using hag ((R.faceAt j).symm a))
    exact ⟨v', hv', hcap, fun a => by simpa using hface (R.faceAt j a)⟩
  · exact ⟨v, hv, fun _ => rfl, fun a => (faceIndex_absent hk (R.faceAt j a)).elim⟩

end CommonRoot
end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.LowOnlyFamily
section _Consolidated_004

/-! # The gate-free LOW family on two original legal cofaces

Complete vectors retain all future occurrences. The only extra scalar field is
the cutoff. No receiving `Ref`, gate, shadow synchronization, or output scheme is
used. The common root is transported by its literal occurrence and row identities.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd AmalgamationPlan CappedDonor

noncomputable section

variable {n K : ℕ} {P C : SemScheme n}

/-- The actual original-row and donor-display data of the LOW-only family. -/
structure Family (P C : SemScheme n) (K : ℕ) where
  root : CommonRoot P C
  gap : SourceGap C K
  p : Cell P.scheme → ExtOrd
  p_lawful : RespectsSemantics P.rows p
  top_grade : ∀ d, p d = ⊤ → P.scheme.grade d ≤ K
  root_sub : root.B ⊆ C.scheme.scope gap.c
  root_gap : ∀ (a : P.scheme.below (root.A, root.A.card)) (ht : p a.1 = ⊤),
    gap.h < C.rows.E gap.c ⟨(root.face a).1,
      ⟨(root.face a).2.1.trans root_sub,
        (root.grade a).symm.trans_le ((top_grade a.1 ht).trans_eq gap.c_grade.symm)⟩⟩

/-- Complete original vectors and the free cutoff; there is no gate field. -/
structure State (P C : SemScheme n) where
  u : Cell P.scheme → ExtOrd
  v : Cell C.scheme → ExtOrd
  b : ExtOrd

namespace State

def lowerP (S : State P C) (j : ℕ) (d : P.scheme.below (effC n j)) : ExtOrd := S.u d.1
def lowerC (S : State P C) (j : ℕ) (d : C.scheme.below (effC n j)) : ExtOrd := S.v d.1

def replace (S : State P C) {j : ℕ} (u : P.scheme.below (effC n j) → ExtOrd)
    (v : C.scheme.below (effC n j) → ExtOrd) (b : ExtOrd) : State P C :=
  ⟨completeAt S.u u, completeAt S.v v, b⟩

theorem replace_lowerP (S : State P C) {j : ℕ}
    (u : P.scheme.below (effC n j) → ExtOrd) (v : C.scheme.below (effC n j) → ExtOrd)
    (b : ExtOrd) : (S.replace u v b).lowerP j = u := funext (completeAt_present S.u u)

theorem replace_lowerC (S : State P C) {j : ℕ}
    (u : P.scheme.below (effC n j) → ExtOrd) (v : C.scheme.below (effC n j) → ExtOrd)
    (b : ExtOrd) : (S.replace u v b).lowerC j = v := funext (completeAt_present S.v v)

def CapEq (γ : ExtOrd) (S S' : State P C) : Prop :=
  (∀ d, min (S'.u d) γ = min (S.u d) γ) ∧
  (∀ d, min (S'.v d) γ = min (S.v d) γ) ∧ min S'.b γ = min S.b γ

def FutureEq (j : ℕ) (S S' : State P C) : Prop :=
  (∀ d, j < P.scheme.grade d → S'.u d = S.u d) ∧
  (∀ d, j < C.scheme.grade d → S'.v d = S.v d)

theorem replace_future (S : State P C) {j : ℕ}
    (u : P.scheme.below (effC n j) → ExtOrd) (v : C.scheme.below (effC n j) → ExtOrd)
    (b : ExtOrd) : S.FutureEq j (S.replace u v b) :=
  ⟨completeAt_future S.u u, completeAt_future S.v v⟩

theorem replace_caps (S : State P C) {j : ℕ}
    {u : P.scheme.below (effC n j) → ExtOrd} {v : C.scheme.below (effC n j) → ExtOrd}
    {b γ : ExtOrd} (hu : ∀ d, min (u d) γ = min (S.lowerP j d) γ)
    (hv : ∀ d, min (v d) γ = min (S.lowerC j d) γ) (hb : min b γ = min S.b γ) :
    S.CapEq γ (S.replace u v b) :=
  ⟨completeAt_cap S.u hu, completeAt_cap S.v hv, hb⟩

end State

namespace Family

variable (F : Family P C K)

def maximum (S : State P C) : ExtOrd := nonTopMax (fun d => F.p d = ⊤) S.u

/-- Lawfulness through the current grade, with future fields retained at grade one. -/
structure Source (j : ℕ) (S : State P C) : Prop where
  lawfulP : RespectsSemanticsBelow P.rows (effC n j) (S.lowerP j)
  lawfulC : RespectsSemanticsBelow C.rows (effC n j) (S.lowerC j)
  shared : F.root.Shared S.u S.v
  futureP : ∀ d, j < P.scheme.grade d → SelfVis 1 (S.u d)
  futureC : ∀ d, j < C.scheme.grade d → SelfVis 1 (S.v d)

structure Admissible (j : ℕ) (S : State P C) : Prop extends F.Source j S where
  cutoff : SelfVis (min j K) S.b
  low : ∀ hj : K ≤ j, F.maximum S < S.b → ∀ d, F.p d = ⊤ →
    max S.b (F.gap.eC hj (S.lowerC j)) ≤ S.u d

theorem Source.replace {j : ℕ} {S : State P C} (hS : F.Source j S)
    {u : P.scheme.below (effC n j) → ExtOrd} {v : C.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u)
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) (b : ExtOrd)
    (hface : ∀ a : P.scheme.below (faceIndex F.root.A j),
      u (CellScheme.below.mono (faceIndex_le F.root.A j) a) =
        v (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a))) :
    F.Source j (S.replace u v b) where
  lawfulP := completeAt_respects S.u hu
  lawfulC := completeAt_respects S.v hv
  shared := F.root.shared_complete hS.shared u v hface
  futureP d hd := by
    rw [show (S.replace u v b).u d = S.u d from completeAt_future _ _ _ hd]
    exact hS.futureP d hd
  futureC d hd := by
    rw [show (S.replace u v b).v d = S.v d from completeAt_future _ _ _ hd]
    exact hS.futureC d hd

/-- First install only the prescribed root in the opposite original scheme. -/
theorem Source.install_private {j : ℕ} {S : State P C} (hS : F.Source j S)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (v d) γ = min (S.lowerC j d) γ) :
    ∃ u, F.Source j (S.replace u v (min S.b γ)) ∧
      (∀ d, min (u d) γ = min (S.lowerP j d) γ) := by
  obtain ⟨u, hu, hcap, hface⟩ := F.root.installP hS.lawfulP hv hγ (fun a => by
    rw [hag]
    exact congrArg (fun x => min x γ) (F.root.shared_at hS.shared a))
  exact ⟨u, hS.replace F hu hv _ hface, hcap⟩

theorem Source.install_donor {j : ℕ} {S : State P C} (hS : F.Source j S)
    {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (u d) γ = min (S.lowerP j d) γ) :
    ∃ v, F.Source j (S.replace u v (min S.b γ)) ∧
      (∀ d, min (v d) γ = min (S.lowerC j d) γ) := by
  obtain ⟨v, hv, hcap, hface⟩ := F.root.installC hS.lawfulC hu hγ (fun a => by
    rw [hag]
    exact congrArg (fun x => min x γ) (F.root.shared_at hS.shared a).symm)
  exact ⟨v, hS.replace F hu hv _ (fun a => (hface a).symm), hcap⟩

theorem frontier_cap {j : ℕ} (hj : K ≤ j) {v v' : C.scheme.below (effC n j) → ExtOrd}
    {γ : ExtOrd} (hγ : SelfVis K γ) (hag : ∀ d, min (v' d) γ = min (v d) γ) :
    min (F.gap.eC hj v') γ = min (F.gap.eC hj v) γ := by
  unfold SourceGap.eC
  rw [← F.gap.e_min hγ, ← F.gap.e_min hγ]
  congr 1
  exact funext (fun d => hag (CellScheme.below.mono (F.gap.domLe hj) d))

theorem frontier_le_root {j : ℕ} (hj : K ≤ j)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v)
    (a : P.scheme.below (faceIndex F.root.A j)) (ht : F.p a.1 = ⊤) :
    F.gap.eC hj v ≤ v (CellScheme.below.mono (faceIndex_le F.root.B j)
      (F.root.faceAt j a)) :=
  F.gap.e_le_of_gap (F.gap.lowD_respects hj hv) _ (F.root_gap (F.root.fullP a) ht)

end Family
end
end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.LowOnlyPrivateFibre
section _Consolidated_005

/-! # The gate-free private-prescribed LOW fibre

Root installation and retargeting are constructed on the original legal donor.
The complete non-top maximum includes future fields. No repaired state,
alignment, or output bountifulness is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly.Family

open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open CappedDonor.Ref.LowRef

noncomputable section

variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)

include F in
theorem cap_visible {j : ℕ} (hj : K ≤ j) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ) : SelfVis K γ := hγ.mono (le_min hj F.gap.K_le)

theorem top_present {j : ℕ} (hj : K ≤ j) {d : Cell P.scheme} (hd : F.p d = ⊤) :
    GradedLe (P.scheme.cell d) (effC n j) :=
  ⟨Finset.subset_univ _, le_min ((F.top_grade d hd).trans hj) (gradeC_le d)⟩

/-- The active-grade private fibre, including top comparison cap. -/
theorem private_active {j : ℕ} (hj : K ≤ j) {S : State P C}
    (hS : F.Admissible j S) {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (v d) γ = min (S.lowerC j d) γ) :
    ∃ S', F.Admissible j S' ∧ S'.lowerC j = v ∧ S.CapEq γ S' ∧ S.FutureEq j S' := by
  obtain ⟨u, hQ, hucap⟩ := hS.toSource.install_private F hv hγ hag
  have hface0 : ∀ a : P.scheme.below (faceIndex F.root.A j),
      u (CellScheme.below.mono (faceIndex_le F.root.A j) a) =
        v (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a)) := by
    intro a
    have h := F.root.shared_at hQ.shared a
    change (S.replace u v _).lowerP j (CellScheme.below.mono (faceIndex_le F.root.A j) a) =
      (S.replace u v _).lowerC j
        (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a)) at h
    simpa only [State.replace_lowerP, State.replace_lowerC] using h
  let Q := S.replace u v (min S.b γ)
  have hcap : S.CapEq γ Q := S.replace_caps hucap hag (clipped_cutoff_cap _ _)
  have hbvis : SelfVis K (min S.b γ) :=
    selfVis_min (by simpa only [min_eq_right hj] using hS.cutoff) (F.cap_visible hj hγ)
  have hfloor : min (max (min S.b γ) (F.gap.eC hj v)) γ =
      min (max S.b (F.gap.eC hj (S.lowerC j))) γ :=
    floor_min (clipped_cutoff_cap _ _) (F.frontier_cap hj (F.cap_visible hj hγ) hag)
  by_cases hact : F.maximum Q < min S.b γ ∧ γ < max (min S.b γ) (F.gap.eC hj v)
  · obtain ⟨hm, hη⟩ := hact
    obtain ⟨-, -, hmold⟩ := clipped_activation hcap.1 hm
    have hlow := hS.low hj hmold
    have hγfloor : γ ≤ max S.b (F.gap.eC hj (S.lowerC j)) := by
      rw [min_eq_right hη.le] at hfloor
      exact min_eq_right_iff.mp hfloor.symm
    have htopγ : ∀ d : P.scheme.below (effC n j), F.p d.1 = ⊤ → γ ≤ u d := by
      intro d hd
      exact le_of_capAgree_of_le (hucap d).symm (hγfloor.trans (hlow d.1 hd))
    have hRD : RetargetData (p := F.p) (K := K) u (min S.b γ)
        (max (min S.b γ) (F.gap.eC hj v)) :=
      ⟨by simpa only [State.replace_lowerP] using hQ.lawfulP,
        hbvis, bot_lt_iff_ne_bot.mpr (fun h => not_lt_bot (h ▸ hm)),
        (fun d hd => by
          have h := (le_nonTopMax Q.u hd).trans_lt hm
          simpa only [Q, State.replace, completeAt_present] using h),
        (fun d hd => (min_le_right _ _).trans (htopγ d hd)),
        TopSupport.selfVis_max_of hbvis (F.gap.e_selfVis (F.gap.lowD_respects hj hv)),
        le_max_left _ _⟩
    obtain ⟨u', hu', hnon, htop, hface⟩ := hRD.exists_retarget_restore
      F.p_lawful F.gap.K_pos (F.gap.K_pos.trans_le F.gap.K_le) hj F.top_grade
      F.root.A_mem ((F.root.respects_iff _).mp (hv.mono (faceIndex_le F.root.B j)))
      (fun a _ => (hface0 a).symm)
      (fun a ha => max_le
        ((min_le_right _ _).trans
          ((htopγ (CellScheme.below.mono (faceIndex_le F.root.A j) a) ha).trans_eq (hface0 a)))
        (F.frontier_le_root hj hv a ha))
    have hcap' : ∀ d, min (u' d) γ = min (S.lowerP j d) γ := by
      intro d
      by_cases hd : F.p d.1 = ⊤
      · change min (u' d) γ = min (S.u d.1) γ
        rw [min_eq_right (hη.le.trans (htop d hd)),
          min_eq_right (hγfloor.trans (hlow d.1 hd))]
      · rw [hnon d hd, hucap d]
    refine ⟨S.replace u' v (min S.b γ),
      ⟨hS.toSource.replace F hu' hv _ hface, ?_, ?_⟩,
      S.replace_lowerC _ _ _, S.replace_caps hcap' hag (clipped_cutoff_cap _ _),
      S.replace_future _ _ _⟩
    · change SelfVis (min j K) (min S.b γ)
      simpa only [min_eq_right hj] using hbvis
    · intro _ _ d hd
      change max (min S.b γ) (F.gap.eC _ ((S.replace u' v _).lowerC j)) ≤
        completeAt S.u u' d
      rw [State.replace_lowerC, completeAt_present S.u u' ⟨d, F.top_present hj hd⟩]
      exact htop _ hd
  · refine ⟨Q, ⟨hQ, ?_, ?_⟩, S.replace_lowerC _ _ _, hcap, S.replace_future _ _ _⟩
    · change SelfVis (min j K) (min S.b γ)
      simpa only [min_eq_right hj] using hbvis
    · intro _ hm d hd
      have hm' : F.maximum Q < min S.b γ := hm
      obtain ⟨-, -, hmold⟩ := clipped_activation hcap.1 hm'
      have hη : max (min S.b γ) (F.gap.eC hj v) ≤ γ :=
        not_lt.mp (fun h => hact ⟨hm', h⟩)
      change max (min S.b γ) (F.gap.eC _ (Q.lowerC j)) ≤ Q.u d
      rw [show Q.lowerC j = v from S.replace_lowerC _ _ _]
      calc
        max (min S.b γ) (F.gap.eC hj v)
            = min (max (min S.b γ) (F.gap.eC hj v)) γ := (min_eq_left hη).symm
        _ = min (max S.b (F.gap.eC hj (S.lowerC j))) γ := hfloor
        _ ≤ min (S.u d) γ := min_le_min_right _ (hS.low hj hmold d hd)
        _ = min (Q.u d) γ := (hcap.1 d).symm
        _ ≤ Q.u d := min_le_left _ _

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.LowOnlyDonorFibre
section _Consolidated_006

/-! # The gate-free donor-prescribed LOW fibre

After original-root installation, an excessive private frontier is released at
the comparison cap. The shielding inequality is derived from the complete
donor maximum, not assumed as a repair input.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly.Family

open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open CappedDonor.Ref.LowRef

noncomputable section

variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)

/-- Release specialized to the actual common-root occurrences. -/
theorem release_root {j : ℕ} (hj : K ≤ j)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ) (hbot : γ ≠ ⊥) (he : γ < F.gap.eC hj v)
    (hshield : ∀ a : P.scheme.below (faceIndex F.root.A j), F.p a.1 ≠ ⊤ →
      v (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a)) < γ) :
    ∃ v', RespectsSemanticsBelow C.rows (effC n j) v' ∧
      (∀ d, min (v' d) γ = min (v d) γ) ∧
      (∀ a : P.scheme.below (faceIndex F.root.A j),
        v' (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a)) =
          v (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a))) ∧
      F.gap.eC hj v' = γ := by
  let T (d : Cell C.scheme) : Prop :=
    ∃ a : P.scheme.below (F.root.A, F.root.A.card), (F.root.face a).1 = d ∧ F.p a.1 = ⊤
  have ht : ∀ a : C.scheme.below (faceIndex F.root.B j), T a.1 → C.scheme.grade a.1 ≤ K := by
    rintro a ⟨b, hb, ht⟩
    rw [← hb, ← F.root.grade]
    exact F.top_grade b.1 ht
  have hgap : ∀ (a : C.scheme.below (faceIndex F.root.B K))
      (ha : GradedLe (C.scheme.cell a.1) (C.scheme.cell F.gap.c)),
      T a.1 → F.gap.h < C.rows.E F.gap.c ⟨a.1, ha⟩ := by
    rintro a ha ⟨b, hb, ht⟩
    have heq : (⟨a.1, ha⟩ : F.gap.Dom) = ⟨(F.root.face b).1,
        ⟨(F.root.face b).2.1.trans F.root_sub,
          (F.root.grade b).symm.trans_le
            ((F.top_grade b.1 ht).trans_eq F.gap.c_grade.symm)⟩⟩ := Subtype.ext hb.symm
    rw [heq]
    exact F.root_gap b ht
  have hs : ∀ a : C.scheme.below (faceIndex F.root.B j), ¬ T a.1 →
      v (CellScheme.below.mono (faceIndex_le F.root.B j) a) < γ := by
    intro a ha
    have hn : F.p ((F.root.faceAt j).symm a).1 ≠ ⊤ := by
      intro ht
      apply ha
      refine ⟨F.root.fullP ((F.root.faceAt j).symm a), ?_, ht⟩
      exact congrArg Subtype.val ((F.root.faceAt j).apply_symm_apply a)
    simpa only [Equiv.apply_symm_apply] using hshield ((F.root.faceAt j).symm a) hn
  obtain ⟨v', hv', hface, hcap, -, -, he'⟩ := F.gap.exists_release hj hv hγ hbot he
    F.root.B_mem F.root_sub T ht hgap hs
  exact ⟨v', hv', hcap, fun a => hface (F.root.faceAt j a), he'⟩

/-- The active-grade donor fibre constructs the released private vector. -/
theorem donor_active {j : ℕ} (hj : K ≤ j) {S : State P C}
    (hS : F.Admissible j S) {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (u d) γ = min (S.lowerP j d) γ) :
    ∃ S', F.Admissible j S' ∧ S'.lowerP j = u ∧ S.CapEq γ S' ∧ S.FutureEq j S' := by
  obtain ⟨v, hQ, hvcap⟩ := hS.toSource.install_donor F hu hγ hag
  have hface0 : ∀ a : P.scheme.below (faceIndex F.root.A j),
      u (CellScheme.below.mono (faceIndex_le F.root.A j) a) =
        v (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a)) := by
    intro a
    have h := F.root.shared_at hQ.shared a
    change (S.replace u v _).lowerP j (CellScheme.below.mono (faceIndex_le F.root.A j) a) =
      (S.replace u v _).lowerC j
        (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a)) at h
    simpa only [State.replace_lowerP, State.replace_lowerC] using h
  let Q := S.replace u v (min S.b γ)
  have hcap : S.CapEq γ Q := S.replace_caps hag hvcap (clipped_cutoff_cap _ _)
  have hbvis : SelfVis K (min S.b γ) :=
    selfVis_min (by simpa only [min_eq_right hj] using hS.cutoff) (F.cap_visible hj hγ)
  have hfloor : min (max (min S.b γ) (F.gap.eC hj v)) γ =
      min (max S.b (F.gap.eC hj (S.lowerC j))) γ :=
    floor_min (clipped_cutoff_cap _ _) (F.frontier_cap hj (F.cap_visible hj hγ) hvcap)
  by_cases hact : F.maximum Q < min S.b γ ∧ γ < F.gap.eC hj v
  · obtain ⟨hm, he⟩ := hact
    obtain ⟨-, -, hmold⟩ := clipped_activation hcap.1 hm
    have hγfloor : γ ≤ max S.b (F.gap.eC hj (S.lowerC j)) := by
      rw [min_eq_right (he.le.trans (le_max_right _ _))] at hfloor
      exact min_eq_right_iff.mp hfloor.symm
    have hbot : γ ≠ ⊥ := ne_bot_of_gt ((bot_le.trans_lt hm).trans_le (min_le_right _ _))
    obtain ⟨v', hv', hv'cap, hface', he'⟩ := F.release_root hj
      (by simpa only [State.replace_lowerC] using hQ.lawfulC) hγ hbot he (fun a ha => by
        rw [← hface0]
        have h := ((le_nonTopMax Q.u ha).trans_lt hm).trans_le (min_le_right _ _)
        change Q.lowerP j (CellScheme.below.mono (faceIndex_le F.root.A j) a) < γ at h
        simpa only [Q, State.replace_lowerP] using h)
    have hcap' : ∀ d, min (v' d) γ = min (S.lowerC j d) γ :=
      fun d => (hv'cap d).trans (hvcap d)
    refine ⟨S.replace u v' (min S.b γ),
      ⟨hS.toSource.replace F hu hv' _ (fun a => (hface0 a).trans (hface' a).symm), ?_, ?_⟩,
      S.replace_lowerP _ _ _, S.replace_caps hag hcap' (clipped_cutoff_cap _ _),
      S.replace_future _ _ _⟩
    · change SelfVis (min j K) (min S.b γ)
      simpa only [min_eq_right hj] using hbvis
    · intro _ _ d hd
      change max (min S.b γ) (F.gap.eC _ ((S.replace u v' _).lowerC j)) ≤
        completeAt S.u u d
      rw [State.replace_lowerC, he', max_eq_right (min_le_right _ _),
        completeAt_present S.u u ⟨d, F.top_present hj hd⟩]
      exact le_of_capAgree_of_le (hag _).symm (hγfloor.trans (hS.low hj hmold d hd))
  · refine ⟨Q, ⟨hQ, ?_, ?_⟩, S.replace_lowerP _ _ _, hcap, S.replace_future _ _ _⟩
    · change SelfVis (min j K) (min S.b γ)
      simpa only [min_eq_right hj] using hbvis
    · intro _ hm d hd
      have hm' : F.maximum Q < min S.b γ := hm
      obtain ⟨-, -, hmold⟩ := clipped_activation hcap.1 hm'
      have hη : max (min S.b γ) (F.gap.eC hj v) ≤ γ :=
        max_le (min_le_right _ _) (not_lt.mp (fun h => hact ⟨hm', h⟩))
      change max (min S.b γ) (F.gap.eC _ (Q.lowerC j)) ≤ Q.u d
      rw [show Q.lowerC j = v from S.replace_lowerC _ _ _]
      calc
        max (min S.b γ) (F.gap.eC hj v)
            = min (max (min S.b γ) (F.gap.eC hj v)) γ := (min_eq_left hη).symm
        _ = min (max S.b (F.gap.eC hj (S.lowerC j))) γ := hfloor
        _ ≤ min (S.u d) γ := min_le_min_right _ (hS.low hj hmold d hd)
        _ = min (Q.u d) γ := (hcap.1 d).symm
        _ ≤ Q.u d := min_le_left _ _

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.LowOnlyFibres
section _Consolidated_007

/-! # Both all-cap gate-free fibres and independent bottom supply

All current grades, empty roots, bottom and literal top are allowed. Bottom
supply starts from a constructed zero source, not positive-cap transport.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly.Family

open Transform Value ExtOrd AmalgamationPlan CappedDonor

noncomputable section

variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)

/-- Private-prescribed repair on the complete inventory at every permitted cap. -/
theorem private_lift {j : ℕ} {S : State P C} (hS : F.Admissible j S)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (v d) γ = min (S.lowerC j d) γ) :
    ∃ S', F.Admissible j S' ∧ S'.lowerC j = v ∧ S.CapEq γ S' ∧ S.FutureEq j S' := by
  by_cases hj : K ≤ j
  · exact F.private_active hj hS hv hγ hag
  obtain ⟨u, hQ, hucap⟩ := hS.toSource.install_private F hv hγ hag
  refine ⟨S.replace u v (min S.b γ), ⟨hQ, ?_, fun h => (hj h).elim⟩,
    S.replace_lowerC _ _ _, S.replace_caps hucap hag (clipped_cutoff_cap _ _),
    S.replace_future _ _ _⟩
  exact selfVis_min hS.cutoff (hγ.mono
    (le_min (min_le_left _ _) ((min_le_right _ _).trans F.gap.K_le)))

/-- Donor-prescribed repair; no exchange-symmetry of LOW is used. -/
theorem donor_lift {j : ℕ} {S : State P C} (hS : F.Admissible j S)
    {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (u d) γ = min (S.lowerP j d) γ) :
    ∃ S', F.Admissible j S' ∧ S'.lowerP j = u ∧ S.CapEq γ S' ∧ S.FutureEq j S' := by
  by_cases hj : K ≤ j
  · exact F.donor_active hj hS hu hγ hag
  obtain ⟨v, hQ, hvcap⟩ := hS.toSource.install_donor F hu hγ hag
  refine ⟨S.replace u v (min S.b γ), ⟨hQ, ?_, fun h => (hj h).elim⟩,
    S.replace_lowerP _ _ _, S.replace_caps hag hvcap (clipped_cutoff_cap _ _),
    S.replace_future _ _ _⟩
  exact selfVis_min hS.cutoff (hγ.mono
    (le_min (min_le_left _ _) ((min_le_right _ _).trans F.gap.K_le)))

def zero : State P C := ⟨fun _ => ⊥, fun _ => ⊥, ⊥⟩

theorem zero_admissible (j : ℕ) : F.Admissible j (zero : State P C) where
  lawfulP := RespectsSemanticsBelow.bot _ _
  lawfulC := RespectsSemanticsBelow.bot _ _
  shared _ := rfl
  futureP _ _ := selfVis_bot _
  futureC _ _ := selfVis_bot _
  cutoff := selfVis_bot _
  low _ h := (not_lt_bot h).elim

/-- Independent private section supply, including literal-top prescriptions.
The opposite old face is extended at bottom using its own bountifulness. -/
theorem private_bottom_supply {j : ℕ} {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) :
    ∃ S : State P C, F.Admissible j S ∧ S.lowerC j = v ∧ S.b = ⊥ ∧
      (zero : State P C).FutureEq j S := by
  obtain ⟨u, hQ, -⟩ := (F.zero_admissible j).toSource.install_private F hv
    (selfVis_bot _) (fun _ => by simp only [min_bot_right])
  refine ⟨(zero : State P C).replace u v ⊥, ⟨?_, selfVis_bot _, ?_⟩,
    State.replace_lowerC _ _ _ _, rfl, State.replace_future _ _ _ _⟩
  · exact hQ
  · intro _ hm
    exact (not_lt_bot hm).elim

/-- Independent donor section supply with the free cutoff switched off. -/
theorem donor_bottom_supply {j : ℕ} {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u) :
    ∃ S : State P C, F.Admissible j S ∧ S.lowerP j = u ∧ S.b = ⊥ ∧
      (zero : State P C).FutureEq j S := by
  obtain ⟨v, hQ, -⟩ := (F.zero_admissible j).toSource.install_donor F hu
    (selfVis_bot _) (fun _ => by simp only [min_bot_right])
  refine ⟨(zero : State P C).replace u v ⊥, ⟨?_, selfVis_bot _, ?_⟩,
    State.replace_lowerP _ _ _ _, rfl, State.replace_future _ _ _ _⟩
  · exact hQ
  · intro _ hm
    exact (not_lt_bot hm).elim

/-- At top cap the complete-field receipt is literal state equality. -/
theorem state_eq_of_top_caps {S S' : State P C} (h : S.CapEq ⊤ S') : S' = S := by
  obtain ⟨u, v, b⟩ := S
  obtain ⟨u', v', b'⟩ := S'
  obtain ⟨hu, hv, hb⟩ := h
  have hu' : u' = u := funext (fun d => by simpa only [min_top_right] using hu d)
  have hv' : v' = v := funext (fun d => by simpa only [min_top_right] using hv d)
  have hb' : b' = b := by simpa only [min_top_right] using hb
  cases hu'; cases hv'; cases hb'; rfl

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.LowOnlyNormalization
section _Consolidated_008

/-! # Current-grade normalization of the complete gate-free LOW inventory

The inventory contains both complete original vectors and the cutoff, including
future occurrences. Common-root copies are equal but need not be quotiented.
Closure uses bottom-reflecting transport on long original rows. This is not
upward admission, and no physical auxiliary receipts are asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open SharpWitnessComposition

noncomputable section

variable {n K : ℕ} {P C : SemScheme n}

abbrev Field (P C : SemScheme n) := Cell P.scheme ⊕ (Cell C.scheme ⊕ Unit)

namespace State

def profile (S : State P C) : Field P C → ExtOrd
  | .inl d => S.u d
  | .inr (.inl d) => S.v d
  | .inr (.inr _) => S.b

/-- Recover both complete vectors and the stored cutoff from their coordinates. -/
def ofProfile (a : Field P C → ExtOrd) : State P C :=
  ⟨fun d => a (.inl d), fun d => a (.inr (.inl d)), a (.inr (.inr ()))⟩

@[simp] theorem ofProfile_profile (S : State P C) : ofProfile S.profile = S := rfl

@[simp] theorem profile_ofProfile (a : Field P C → ExtOrd) :
    (ofProfile a).profile = a := by
  funext f
  rcases f with d | d | ⟨⟩ <;> rfl

theorem profile_injective : Function.Injective (profile (P := P) (C := C)) := by
  intro S T h
  simpa only [ofProfile_profile] using congrArg ofProfile h

def map (σ : ExtOrd → ExtOrd) (S : State P C) : State P C :=
  ⟨fun d => σ (S.u d), fun d => σ (S.v d), σ S.b⟩

theorem profile_map (σ : ExtOrd → ExtOrd) (S : State P C) (d : Field P C) :
    (S.map σ).profile d = σ (S.profile d) := by
  rcases d with d | d | d <;> rfl

theorem capEq_iff_profile {S S' : State P C} {γ : ExtOrd} :
    S.CapEq γ S' ↔ ∀ d, min (S'.profile d) γ = min (S.profile d) γ := by
  constructor
  · rintro ⟨hu, hv, hb⟩ (d | d | d)
    · exact hu d
    · exact hv d
    · exact hb
  · intro h
    exact ⟨fun d => h (.inl d), fun d => h (.inr (.inl d)), h (.inr (.inr ()))⟩

def encoder (j : ℕ) (S : State P C) : ExtOrd → ExtOrd :=
  PairedSlotIncoming.encoder j (PairedSlotEncoding.values S.profile)

def normalize (j : ℕ) (S : State P C) : State P C := S.map (S.encoder j)

theorem profile_normalize (j : ℕ) (S : State P C) (d : Field P C) :
    (S.normalize j).profile d = PairedSlotEncoding.normalize j S.profile d := by
  rw [normalize, profile_map]
  exact PairedSlotIncoming.encoder_profile j S.profile d

theorem profile_count : Fintype.card (Field P C) =
    Fintype.card (Cell P.scheme) + Fintype.card (Cell C.scheme) + 1 := by
  simp only [Field, Fintype.card_sum, Fintype.card_unit, Nat.add_assoc]

end State

namespace Family

variable (F : Family P C K)

theorem maximum_map {j : ℕ} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop j) σ)
    (S : State P C) : F.maximum (S.map σ) = σ (F.maximum S) := by
  classical
  unfold maximum nonTopMax
  rw [Finset.apply_sup_eq_sup_comp σ (fun _ _ => hσ.mono.map_max) hσ.bot]
  rfl

/-- Current-grade, bottom-reflecting maps preserve the gate-free relation. -/
theorem Admissible.map {j : ℕ} {S : State P C} (hS : F.Admissible j S)
    {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop j) σ) (hj : 1 ≤ j)
    (hbot : ∀ x, σ x = ⊥ → x = ⊥) : F.Admissible j (S.map σ) where
  lawfulP := map_respects_of_bottom_reflecting hS.lawfulP
    (fun d => d.2.2.trans (min_le_left _ _)) (boundedMap_of_witness hσ) hbot
  lawfulC := map_respects_of_bottom_reflecting hS.lawfulC
    (fun d => d.2.2.trans (min_le_left _ _)) (boundedMap_of_witness hσ) hbot
  shared a := congrArg σ (hS.shared a)
  futureP d hd := selfVis_map hσ hj (hS.futureP d hd)
  futureC d hd := selfVis_map hσ hj (hS.futureC d hd)
  cutoff := selfVis_map hσ (min_le_left _ _) hS.cutoff
  low hK hm d hd := by
    rw [F.maximum_map hσ] at hm
    have hm' : F.maximum S < S.b := lt_of_not_ge (fun h => not_le.mpr hm (hσ.mono h))
    change max (σ S.b)
      (min (σ (S.v F.gap.c)) (extVisibilityReplace (σ (S.v F.gap.r.1)) K K)) ≤ σ (S.u d)
    rw [← map_comm hσ hK _ le_rfl, ← hσ.mono.map_min, ← hσ.mono.map_max]
    exact hσ.mono (hS.low hK hm' d hd)

theorem normalize_admissible {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) : F.Admissible j (S.normalize j) :=
  hS.map F (PairedSlotIncoming.encoder_witness j _) hj
    (PairedSlotIncoming.encoder_reflects_bottom j _)

/-- Proper normalized sources belong to the unchanged canonical complete-field inventory. -/
theorem normalize_inventory (j : ℕ) {S : State P C} (hp : ∀ d, S.profile d ≠ ⊤) :
    (S.normalize j).profile ∈ CanonicalPairedProfiles.inventory (Field P C) j := by
  have he : (S.normalize j).profile = PairedSlotEncoding.normalize j S.profile :=
    funext (State.profile_normalize j S)
  rw [he]
  exact CanonicalPairedProfiles.normalize_mem_inventory _ _ hp

theorem normalize_short (j : ℕ) (S : State P C) (d : Field P C) :
    Short j ((S.normalize j).profile d) := by
  rw [State.profile_normalize]
  exact PairedSlotProfiles.normalize_short j S.profile d

theorem normalize_bottom (j : ℕ) (S : State P C) (d : Field P C) :
    (S.normalize j).profile d = ⊥ ↔ S.profile d = ⊥ := by
  rw [State.profile_normalize]
  exact PairedSlotEncoding.normalize_bot_iff j S.profile d

/-- Relative normalization fixes the complete prefix against a canonical input. -/
theorem normalize_caps {j B : ℕ} {S S' : State P C}
    (hS : S.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j)
    (hcap : S.CapEq (ofOrd (Ordinal.omega0 * B + j)) S') :
    S.CapEq (ofOrd (Ordinal.omega0 * B + j)) (S'.normalize j) := by
  apply State.capEq_iff_profile.mpr
  intro d
  rw [State.profile_normalize]
  exact CanonicalPairedProfiles.normalize_cap _ _ hS
    (fun d => (State.capEq_iff_profile.mp hcap d).symm) d

/-- Normalizing a constructed private repair preserves admission; literal readback
and complete caps refer to the raw repair, before normalization. -/
theorem private_lift_normalized {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (v d) γ = min (S.lowerC j d) γ) :
    ∃ S', F.Admissible j S' ∧ S'.lowerC j = v ∧ S.CapEq γ S' ∧ S.FutureEq j S' ∧
      F.Admissible j (S'.normalize j) := by
  obtain ⟨S', hS', hv', hcap, hfuture⟩ := F.private_lift hS hv hγ hag
  exact ⟨S', hS', hv', hcap, hfuture, F.normalize_admissible hj hS'⟩

theorem donor_lift_normalized {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (u d) γ = min (S.lowerP j d) γ) :
    ∃ S', F.Admissible j S' ∧ S'.lowerP j = u ∧ S.CapEq γ S' ∧ S.FutureEq j S' ∧
      F.Admissible j (S'.normalize j) := by
  obtain ⟨S', hS', hu', hcap, hfuture⟩ := F.donor_lift hS hu hγ hag
  exact ⟨S', hS', hu', hcap, hfuture, F.normalize_admissible hj hS'⟩

end Family
end
end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.LowOnlyTerminal
section _Consolidated_009

/-! # Literal-top insertion in the gate-free canonical catalogue

Attribution: the fresh terminal block and scalar whole-block collapse are the
construction in `CappedDonorLowHighNormalization`. Only those scalar tools are
reused here; no `Ref`, LOW/HIGH state, or gate is constructed. Exact decoding is
on the complete original-field inventory, not on uninstalled physical rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref

noncomputable section

variable {n K : ℕ} {P C : SemScheme n}

namespace State

def freshFloor (S : State P C) (h : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 * ((insert h (PairedSlotEncoding.values S.profile)).sup id + 1)

theorem freshFloor_limit (S : State P C) (h : Ordinal.{0}) :
    limitPart (S.freshFloor h) = S.freshFloor h := limitPart_omega0_mul _

theorem lt_freshFloor (S : State P C) (h : Ordinal.{0}) {a : Ordinal.{0}}
    (ha : a ∈ insert h (PairedSlotEncoding.values S.profile)) : a < S.freshFloor h := by
  unfold freshFloor
  set m := (insert h (PairedSlotEncoding.values S.profile)).sup id
  exact (Order.lt_add_one_iff.mpr (Finset.le_sup (f := id) ha)).trans_le
    (Ordinal.le_mul_right (m + 1) Ordinal.omega0_pos)

theorem profile_lt_freshFloor (S : State P C) (h : Ordinal.{0}) (d : Field P C) :
    S.profile d < ofOrd (S.freshFloor h) ∨ S.profile d = ⊤ := by
  rcases ExtOrd.cases (S.profile d) with hb | ht | ⟨a, ha⟩
  · exact Or.inl (hb ▸ bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _))
  · exact Or.inr ht
  · refine Or.inl ?_
    rw [ha, ofOrd_lt_ofOrd]
    exact S.lt_freshFloor h (Finset.mem_insert_of_mem
      (PairedSlotEncoding.mem_values.mpr ⟨d, ha⟩))

end State

namespace Family

variable (F : Family P C K)

/-- Every admitted complete vector, including literal top, has an admitted proper
canonical representative and an exact outgoing decoder. Properization preserves
the prescribed raw prefix; no unused physical-grid fixation is claimed. -/
theorem terminal_insertion {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) (h : Ordinal.{0}) :
    ∃ S₀ Q : State P C, F.Admissible j S₀ ∧ (∀ d, S₀.profile d ≠ ⊤) ∧
      S.CapEq (ofOrd h) S₀ ∧ Q = S₀.normalize j ∧ F.Admissible j Q ∧
      Q.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧ ∀ d, δ (Q.profile d) = S.profile d := by
  let l := S.freshFloor h
  have hlim : limitPart l = l := S.freshFloor_limit h
  let β : ExtOrd := ofOrd (l + j)
  have hβvis : SelfVis j β := by
    change SelfVis j (ofOrd (l + j))
    rw [selfVis_ofOrd_iff]
    have h := finitePart_limitPart_add_nat l j
    rw [hlim] at h
    exact h.ge
  have hβbot : β ≠ ⊥ := ofOrd_ne_bot _
  have hlβ : ofOrd l ≤ β := ofOrd_le_ofOrd.mpr le_self_add
  let S₀ := S.map (fun x => min x β)
  have hS₀ : F.Admissible j S₀ :=
    hS.map F (capWitness hβvis hβbot) hj (capWitness_reflects_bottom hβbot)
  have hproper : ∀ d, S₀.profile d ≠ ⊤ := by
    intro d
    rw [State.profile_map]
    exact fun ht => ofOrd_ne_top _ ((min_eq_top.mp ht).2)
  have hprefix : S.CapEq (ofOrd h) S₀ := by
    apply State.capEq_iff_profile.mpr
    intro d
    rw [State.profile_map, min_assoc, min_eq_right
      ((ofOrd_le_ofOrd.mpr (S.lt_freshFloor h (Finset.mem_insert_self _ _)).le).trans hlβ)]
  refine ⟨S₀, S₀.normalize j, hS₀, hproper, hprefix, rfl,
    F.normalize_admissible hj hS₀, normalize_inventory j hproper, ?_⟩
  have hG : ∀ z ∈ (∅ : Finset ExtOrd), SelfVis j z :=
    fun z hz => absurd hz (Finset.notMem_empty z)
  refine ⟨collapseBlock l ∘ PairedSlotDecoder.decode j
    (PairedSlotEncoding.values S₀.profile) ∅ β,
    Witness.comp_of_bottom_reflecting (PairedSlotDecoder.decode_witness hG hβvis)
      (collapseBlock_witness j hlim) le_rfl (collapseBlock_reflects_bottom l), ?_⟩
  intro d
  rw [Function.comp_apply, State.profile_normalize,
    PairedSlotDecoder.decode_normalize hG hβvis hproper d, State.profile_map]
  exact collapseBlock_min hlβ (S.profile_lt_freshFloor h d)

/-- Both stages of the private repair, with no supplied admitted replacement.
The raw repair retains the prescription and all caps; the canonical member
decodes to that entire raw vector, cutoff and future coordinates included. -/
theorem private_catalogue_repair {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (v d) γ = min (S.lowerC j d) γ) :
    ∃ S' Q : State P C, F.Admissible j S' ∧ S'.lowerC j = v ∧
      S.CapEq γ S' ∧ S.FutureEq j S' ∧ F.Admissible j Q ∧
      Q.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧ ∀ d, δ (Q.profile d) = S'.profile d := by
  obtain ⟨S', hS', hv', hcap, hfuture⟩ := F.private_lift hS hv hγ hag
  obtain ⟨_, Q, _, _, _, _, hQ, hcanon, hdecode⟩ := F.terminal_insertion hj hS' 0
  exact ⟨S', Q, hS', hv', hcap, hfuture, hQ, hcanon, hdecode⟩

/-- The donor-prescribed catalogue fibre uses private release, not an exchange
of the asymmetric LOW relation. -/
theorem donor_catalogue_repair {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u) {γ : ExtOrd}
    (hγ : SelfVis (effC n j).2 γ)
    (hag : ∀ d, min (u d) γ = min (S.lowerP j d) γ) :
    ∃ S' Q : State P C, F.Admissible j S' ∧ S'.lowerP j = u ∧
      S.CapEq γ S' ∧ S.FutureEq j S' ∧ F.Admissible j Q ∧
      Q.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧ ∀ d, δ (Q.profile d) = S'.profile d := by
  obtain ⟨S', hS', hu', hcap, hfuture⟩ := F.donor_lift hS hu hγ hag
  obtain ⟨_, Q, _, _, _, _, hQ, hcanon, hdecode⟩ := F.terminal_insertion hj hS' 0
  exact ⟨S', Q, hS', hu', hcap, hfuture, hQ, hcanon, hdecode⟩

end Family
end
end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.LowOnlySupportedRepair
section _Consolidated_010

/-! # Protected terminal decoding for the gate-free LOW family

This specializes the supported-terminal construction of `ReceivingSupportedRepair`
to the already-proved gate-free fibres. The complete vector includes future fields
and the cutoff. Whole-block collapse is above the protected cut, so even unused
grid endpoints below that cut survive. No physical prefix hypothesis is hidden in
this source-level result; its ladder application is in `LowOnlyLadderRepair`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly
open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open CanonicalPairedInverse
noncomputable section
variable {n K j B : ℕ} {P C : SemScheme n}

namespace Family
variable (F : Family P C K)

/-- Constructed source repair, including protected unused grid endpoints. -/
structure ProtectedRepair (a : Field P C → ExtOrd) (S : State P C) (j B : ℕ) where
  encoded : State P C
  admitted : F.Admissible j encoded
  canonical : encoded.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j
  prefix_eq : ∀ d, min (encoded.profile d) (grid j B) = min (a d) (grid j B)
  decoder : ExtOrd → ExtOrd
  witness : Witness (gTop j) decoder
  readback : ∀ d, decoder (encoded.profile d) = S.profile d
  grid_fixed : ∀ b < B, decoder (grid j b) = grid j b
  reaches : grid j B ≤ decoder (grid j B)
  boundary_fixed : ∀ d, a d < grid j B → decoder (a d) = a d

/-- Properize above the cut, use the supported inverse, then collapse the whole
terminal block. Literal top does not sacrifice any protected grid point. -/
theorem exists_protected_repair (hj : 1 ≤ j) {a : Field P C → ExtOrd}
    (ha : a ∈ CanonicalPairedProfiles.inventory (Field P C) j)
    {S : State P C} (hS : F.Admissible j S)
    (hag : ∀ d, min (a d) (grid j B) = min (S.profile d) (grid j B)) :
    Nonempty (F.ProtectedRepair a S j B) := by
  let h : Ordinal.{0} := Ordinal.omega0 * B + j
  let l := S.freshFloor h
  let β : ExtOrd := ofOrd (l + j)
  have hlim : limitPart l = l := S.freshFloor_limit h
  have hh : grid j B < ofOrd l :=
    ofOrd_lt_ofOrd.mpr (S.lt_freshFloor h (Finset.mem_insert_self _ _))
  have hβ : SelfVis j β := by
    apply selfVis_ofOrd_iff.mpr
    have he := finitePart_limitPart_add_nat l j
    rw [hlim] at he
    exact he.ge
  have hlβ : ofOrd l ≤ β := ofOrd_le_ofOrd.mpr le_self_add
  have hcutβ : grid j B ≤ β := hh.le.trans hlβ
  let V := S.map (fun x => min x β)
  have hV : F.Admissible j V :=
    hS.map F (capWitness hβ (ofOrd_ne_bot _)) hj
      (capWitness_reflects_bottom (ofOrd_ne_bot _))
  have hproper : ∀ d, V.profile d ≠ ⊤ := by
    intro d
    rw [State.profile_map]
    exact fun ht => ofOrd_ne_top _ (min_eq_top.mp ht).2
  have hagV : ∀ d, min (a d) (grid j B) = min (V.profile d) (grid j B) := by
    intro d
    rw [State.profile_map, min_assoc, min_eq_right hcutβ]
    exact hag d
  obtain ⟨κ, hw, hread, hfix, hreach, _⟩ := exists_supported_inverse ha hproper hagV
  let Q := V.normalize j
  have hprefix : ∀ d, min (Q.profile d) (grid j B) = min (a d) (grid j B) := by
    intro d
    rw [State.profile_normalize]
    exact CanonicalPairedProfiles.normalize_cap (Field P C) j ha hagV d
  let δ := collapseBlock l ∘ κ
  have hδ : Witness (gTop j) δ :=
    Witness.comp_of_bottom_reflecting hw (collapseBlock_witness j hlim) le_rfl
      (collapseBlock_reflects_bottom l)
  have hδread (d) : δ (Q.profile d) = S.profile d := by
    dsimp only [δ, Function.comp_apply]
    rw [State.profile_normalize, hread, State.profile_map]
    exact collapseBlock_min hlβ (S.profile_lt_freshFloor h d)
  refine ⟨{
    encoded := Q
    admitted := F.normalize_admissible hj hV
    canonical := normalize_inventory j hproper
    prefix_eq := hprefix
    decoder := δ
    witness := hδ
    readback := hδread
    grid_fixed := ?_
    reaches := ?_
    boundary_fixed := ?_
  }⟩
  · intro b hb
    dsimp only [δ, Function.comp_apply]
    rw [hfix b hb]
    apply collapseBlock_of_lt
    apply lt_of_le_of_lt _ hh
    exact ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl)
  · calc
      grid j B = collapseBlock l (grid j B) := (collapseBlock_of_lt hh).symm
      _ ≤ collapseBlock l (κ (grid j B)) := (collapseBlock_witness j hlim).mono hreach
  · intro d hd
    have hqa := PairedSlotEncoding.eq_of_cap_eq_lt (hprefix d).symm hd
    have hpa := PairedSlotEncoding.eq_of_cap_eq_lt (hag d) hd
    exact (congrArg δ hqa).trans ((hδread d).trans hpa.symm)

/-- Fixation extends to every represented replacement orbit, not to arbitrary
unhosted invisible values. -/
theorem ProtectedRepair.orbit_fixed {a : Field P C → ExtOrd} {S : State P C}
    (r : F.ProtectedRepair a S j B) (d : Field P C) (hd : a d < grid j B)
    {k i : ℕ} (hk : k ≤ j) (hi : i ≤ k) :
    r.decoder (extVisibilityReplace (a d) k i) = extVisibilityReplace (a d) k i := by
  rw [r.witness.clause5 _ k (by rw [gTop_of_le hk]; exact le_top) i hi,
    r.boundary_fixed d hd]

/-- The private fibre constructs admission and agreement before normalization. -/
theorem private_protected_repair (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S)
    (hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j)
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC n j) v)
    (hag : ∀ d, min (v d) (grid j B) = min (S.lowerC j d) (grid j B)) :
    ∃ S', F.Admissible j S' ∧ S'.lowerC j = v ∧
      S.CapEq (grid j B) S' ∧ S.FutureEq j S' ∧
      Nonempty (F.ProtectedRepair S.profile S' j B) := by
  obtain ⟨S', hS', hv', hcap, hfuture⟩ :=
    F.private_lift hS hv ((grid_visible j B).mono (min_le_left _ _)) hag
  exact ⟨S', hS', hv', hcap, hfuture, F.exists_protected_repair hj hcanon hS'
    (fun d => (State.capEq_iff_profile.mp hcap d).symm)⟩

/-- Donor prescription uses the checked release fibre, not a face exchange. -/
theorem donor_protected_repair (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S)
    (hcanon : S.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j)
    {u : P.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u)
    (hag : ∀ d, min (u d) (grid j B) = min (S.lowerP j d) (grid j B)) :
    ∃ S', F.Admissible j S' ∧ S'.lowerP j = u ∧
      S.CapEq (grid j B) S' ∧ S.FutureEq j S' ∧
      Nonempty (F.ProtectedRepair S.profile S' j B) := by
  obtain ⟨S', hS', hu', hcap, hfuture⟩ :=
    F.donor_lift hS hu ((grid_visible j B).mono (min_le_left _ _)) hag
  exact ⟨S', hS', hu', hcap, hfuture, F.exists_protected_repair hj hcanon hS'
    (fun d => (State.capEq_iff_profile.mp hcap d).symm)⟩

end Family
end
end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.LowOnlyTerminalSupport
section _Consolidated_011

/-! # Supported literal-top insertion for the LOW catalogue

The terminal cap is included in the decoder grid. Consequently every decoded
value, not just represented fields, is supported by the original complete
vector with bottom and top allowed. This adapts the ordinary receiver's
supported terminal insertion without changing LOW or the existing API.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnly.Family
open Transform Value ExtOrd CappedDonor CappedDonor.Ref
noncomputable section
variable {n K : ℕ} {P C : SemScheme n} (F : Family P C K)

/-- Literal-top insertion with all-output support, including unused decoder
arguments. The fresh terminal block need not lie below the final model stage. -/
theorem terminal_insertion_supported {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) (h : Ordinal.{0}) :
    ∃ S₀ Q : State P C, F.Admissible j S₀ ∧ (∀ d, S₀.profile d ≠ ⊤) ∧
      S.CapEq (ofOrd h) S₀ ∧ Q = S₀.normalize j ∧ F.Admissible j Q ∧
      Q.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        (∀ d, δ (Q.profile d) = S.profile d) ∧
        ∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) S.profile (δ x) := by
  let l := S.freshFloor h
  have hlim : limitPart l = l := S.freshFloor_limit h
  let β : ExtOrd := ofOrd (l + j)
  have hβvis : SelfVis j β := by
    change SelfVis j (ofOrd (l + j))
    rw [selfVis_ofOrd_iff]
    have he := finitePart_limitPart_add_nat l j
    rw [hlim] at he
    exact he.ge
  have hβbot : β ≠ ⊥ := ofOrd_ne_bot _
  have hlβ : ofOrd l ≤ β := ofOrd_le_ofOrd.mpr le_self_add
  let S₀ := S.map (fun x => min x β)
  have hS₀ : F.Admissible j S₀ :=
    hS.map F (capWitness hβvis hβbot) hj (capWitness_reflects_bottom hβbot)
  have hproper : ∀ d, S₀.profile d ≠ ⊤ := by
    intro d
    rw [State.profile_map]
    exact fun ht => ofOrd_ne_top _ ((min_eq_top.mp ht).2)
  have hprefix : S.CapEq (ofOrd h) S₀ := by
    apply State.capEq_iff_profile.mpr
    intro d
    rw [State.profile_map, min_assoc, min_eq_right
      ((ofOrd_le_ofOrd.mpr (S.lt_freshFloor h (Finset.mem_insert_self _ _)).le).trans hlβ)]
  refine ⟨S₀, S₀.normalize j, hS₀, hproper, hprefix, rfl,
    F.normalize_admissible hj hS₀, normalize_inventory j hproper, ?_⟩
  have hG : ∀ z ∈ ({β} : Finset ExtOrd), SelfVis j z := fun z hz => by
    rw [Finset.mem_singleton.mp hz]
    exact hβvis
  refine ⟨collapseBlock l ∘ PairedSlotDecoder.decode j
    (PairedSlotEncoding.values S₀.profile) {β} β,
    Witness.comp_of_bottom_reflecting (PairedSlotDecoder.decode_witness hG hβvis)
      (collapseBlock_witness j hlim) le_rfl (collapseBlock_reflects_bottom l), ?_, ?_⟩
  · intro d
    rw [Function.comp_apply, State.profile_normalize,
      PairedSlotDecoder.decode_normalize hG hβvis hproper d, State.profile_map]
    exact collapseBlock_min hlβ (S.profile_lt_freshFloor h d)
  · intro x
    rw [Function.comp_apply]
    rcases PairedSlotDecoder.decode_supported (j := j) (K := j) (p := S₀.profile)
        le_rfl (Finset.mem_singleton_self β) x with hz | hβ | ⟨d, i, hi, he⟩
    · rw [hz]
      exact Or.inl (collapseBlock_witness j hlim).bot
    · rw [Finset.mem_singleton.mp (Finset.mem_coe.mp hβ), collapseBlock_of_le hlβ]
      exact Or.inr (Or.inl (Set.mem_singleton _))
    · rw [he, State.profile_map]
      rcases S.profile_lt_freshFloor h d with hlt | ht
      · rw [min_eq_left (hlt.le.trans hlβ),
          collapseBlock_of_lt (evr_lt_of_lt_limit hlim hlt j i)]
        exact Or.inr (Or.inr ⟨d, i, hi, rfl⟩)
      · rw [ht, min_top_left, evr_eq_self_of_selfVis hβvis i, collapseBlock_of_le hlβ]
        exact Or.inr (Or.inl (Set.mem_singleton _))

/-- A catalogue member and exact decoder with the finite bottom reflection
needed by the long padded rows, and support on every decoder argument. -/
theorem exists_supported_decoder {j : ℕ} (hj : 1 ≤ j) {S : State P C}
    (hS : F.Admissible j S) :
    ∃ Q : State P C, F.Admissible j Q ∧
      Q.profile ∈ CanonicalPairedProfiles.inventory (Field P C) j ∧
      ∃ δ : ExtOrd → ExtOrd, Witness (gTop j) δ ∧
        (∀ d, δ (Q.profile d) = S.profile d) ∧
        (∀ d, δ (Q.profile d) = ⊥ → Q.profile d = ⊥) ∧
        ∀ x, OrbitPrefixSupport.Supported j ({⊤} : Set ExtOrd) S.profile (δ x) := by
  obtain ⟨S₀, Q, _, _, hcap, hQeq, hQ, hcanon, δ, hδ, hread, hsupp⟩ :=
    F.terminal_insertion_supported hj hS 0
  refine ⟨Q, hQ, hcanon, δ, hδ, hread, ?_, hsupp⟩
  intro d hd
  have hSd : S.profile d = ⊥ := (hread d).symm.trans hd
  have he := State.capEq_iff_profile.mp hcap d
  rw [hSd, min_bot_left] at he
  have hS₀ : S₀.profile d = ⊥ := (min_eq_bot.mp he).resolve_right (ofOrd_ne_bot 0)
  rw [hQeq, State.profile_normalize]
  exact (PairedSlotEncoding.normalize_bot_iff j S₀.profile d).mpr hS₀

end
end VaughtConjecture.Knight.LowOnly.Family

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.LowSeparatorPaired
section _Consolidated_012

/-! # The LOW separator on the paired-slot catalogue (grades `K ≥ 2`)

The scalar separator argument of newapproach18 new41 §2 on the existing canonical paired-slot
catalogue (`CanonicalPairedProfiles.inventory`), for a complete field type `X` with a designated
cutoff field `b` and a designated set `N` of non-top donor fields:

* **The partner profile** (`partner`): from a canonical complete profile `s` with
  `h := R_K(M(s)) < s b`, lower only the cutoff field to `h` and normalize.  The partner is
  canonical (`partner_mem`), **its cutoff is exactly `h`** (`partner_cutoff`): `h` is the
  `K`-endpoint `ω·bl + K` of the block `bl` hosting the non-top maximum in `s`'s own canonical
  code (`cutoffCut_eq_endpoint`), and inserting that endpoint into the inventory changes neither
  the orbit flags (its offset is `K`, so it witnesses no orbit) nor the keys below its own key,
  while removing the old cutoff value — which lies at or above the next block — changes nothing
  below `ω·bl + K + 1` (`rank_congr_below`); so its paired code has block `bl` and offset `K`.
  This is represented-endpoint fixation on the actual inventory, not an assumption that
  normalization fixes arbitrary unused endpoints.  All future fields are retained in every
  comparison, since `X` is the complete field type.
* **Prefix agreement** `t ∧ h = s ∧ h` (`partner_cap`, by `normalize_cap` at the grid cut `h`),
  and **the common cut** `κ_K(s, t) = h` (`cut_partner`), `κ` being `SourcePrefixRows.cut` on the
  paired source grid, which coincides with `PairedSlotComparison.largestCommonCut` on canonical
  profiles (`largestCommonCut_eq_cut`).
* **Strict comparison activates LOW** (`activation_of_cut_lt`, `activation_of_chart_lt`): for
  any profile `a`, `κ(a, t) < κ(a, s)` forces `κ(a, t) = h < κ(a, s)` (the ultrametric
  identity), hence every non-top donor field of `a` equals that of `s` (all lie below `h`),
  `M(a) = M(s)`, and `a b > h`: `M(a) < a b`.  A monotone chart reading `κ(a, t)` strictly below
  `κ(a, s)` gives the same.

The family section instantiates this on KVC's `LowOnly.Family`: the partner state is admissible
and canonical, and the strict comparison at an admitted serving state activates its LOW
relation; a chart through `K` reading the private owner and low source as `⊤` then reads every
designated donor top as `⊤` (`donor_top_readback`).  No physical receiver is used: the actual
chart equations `σ (κ(a, t)) < σ (κ(a, s))`, `σ (a c) = ⊤`, `σ (a r) = ⊤` are hypotheses.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowSeparator

open Transform Value ExtOrd PairedSlotEncoding PairedSlotComparison SharpWitnessComposition
  SourcePrefixRows

noncomputable section

/-! ## The non-top donor maximum and the rounded frontier -/

section Scalar

variable {X : Type*} [Fintype X] (K : ℕ) (N : X → Prop) [DecidablePred N] (b : X)

/-- The non-top donor maximum of a complete profile. -/
def donorMax (s : X → ExtOrd) : ExtOrd := (Finset.univ.filter N).sup s

theorem le_donorMax (s : X → ExtOrd) {d : X} (hd : N d) : s d ≤ donorMax N s :=
  Finset.le_sup (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩)

theorem donorMax_le {s : X → ExtOrd} {c : ExtOrd} (h : ∀ d, N d → s d ≤ c) : donorMax N s ≤ c :=
  Finset.sup_le fun d hd => h d (Finset.mem_filter.mp hd).2

theorem donorMax_congr {s a : X → ExtOrd} (h : ∀ d, N d → a d = s d) :
    donorMax N a = donorMax N s :=
  Finset.sup_congr rfl fun d hd => h d (Finset.mem_filter.mp hd).2

theorem donorMax_ne_top {s : X → ExtOrd} (hs : ∀ d, s d ≠ ⊤) : donorMax N s ≠ ⊤ :=
  ne_of_lt ((Finset.sup_lt_iff bot_lt_top).mpr fun d _ => lt_top_iff_ne_top.mpr (hs d))

/-- The non-top maximum is bottom or attained. -/
theorem donorMax_cases (s : X → ExtOrd) :
    donorMax N s = ⊥ ∨ ∃ d, N d ∧ s d = donorMax N s := by
  by_cases hne : (Finset.univ.filter N).Nonempty
  · obtain ⟨d, hd, he⟩ := Finset.exists_mem_eq_sup _ hne s
    exact Or.inr ⟨d, (Finset.mem_filter.mp hd).2, he.symm⟩
  · left
    unfold donorMax
    rw [Finset.not_nonempty_iff_eq_empty.mp hne, Finset.sup_empty]

/-- The rounded frontier `R_K(M(s))`. -/
def cutoffCut (s : X → ExtOrd) : ExtOrd := extVisibilityReplace (donorMax N s) K K

theorem donorMax_le_cutoffCut (s : X → ExtOrd) : donorMax N s ≤ cutoffCut K N s :=
  TopSupport.le_evr_self _ _

theorem cutoffCut_selfVis (s : X → ExtOrd) : SelfVis K (cutoffCut K N s) :=
  TopSupport.selfVis_evr_self K _

theorem cutoffCut_ne_top {s : X → ExtOrd} (hs : ∀ d, s d ≠ ⊤) : cutoffCut K N s ≠ ⊤ :=
  TopSupport.evr_ne_top (donorMax_ne_top N hs) K K

/-- The partner: lower only the cutoff field to the rounded frontier, then normalize. -/
def partner [DecidableEq X] (s : X → ExtOrd) : X → ExtOrd :=
  PairedSlotEncoding.normalize K (Function.update s b (cutoffCut K N s))

/-! ## The frontier is a grid endpoint of the canonical code -/

/-- In a canonical profile the non-top maximum is bottom or a canonical code `ω·bl + off` with
`off ≤ K`, and its rounding is the block endpoint `ω·bl + K`. -/
theorem cutoffCut_eq_endpoint {s : X → ExtOrd}
    (hs : s ∈ CanonicalPairedProfiles.inventory X K) :
    cutoffCut K N s = ⊥ ∨
      ∃ (m₀ : Ordinal.{0}) (d₀ : X), N d₀ ∧ s d₀ = ofOrd m₀ ∧ donorMax N s = ofOrd m₀ ∧
        m₀ = Ordinal.omega0 * block K (values s) m₀ + offset K (values s) m₀ ∧
        cutoffCut K N s = ofOrd (Ordinal.omega0 * block K (values s) m₀ + K) := by
  rcases ExtOrd.cases (donorMax N s) with hM | hM | ⟨m₀, hM⟩
  · left
    unfold cutoffCut
    rw [hM]
    rfl
  · exact absurd hM (donorMax_ne_top N hs.2)
  · right
    obtain ⟨d₀, hd₀, hd₀M⟩ : ∃ d, N d ∧ s d = donorMax N s := by
      rcases donorMax_cases N s with h | h
      · exact absurd (h.symm.trans hM) (ofOrd_ne_bot m₀).symm
      · exact h
    have hm₀ : s d₀ = ofOrd m₀ := hd₀M.trans hM
    have hcode : encode K (values s) m₀ = ofOrd m₀ := by
      have h := congrFun hs.1 d₀
      rw [PairedSlotEncoding.normalize_ofOrd hm₀, hm₀] at h
      exact h
    set bl := block K (values s) m₀ with hbl
    set off := offset K (values s) m₀ with hoffdef
    have hdec : m₀ = Ordinal.omega0 * bl + off := (ofOrd_inj.mp hcode).symm
    have hlim : limitPart m₀ = Ordinal.omega0 * bl := by rw [hdec]; exact limitPart_mul_add _ _
    have hfin : finitePart m₀ = off := by rw [hdec]; exact finitePart_mul_add _ _
    have hoff : off ≤ K := offset_le K (values s) m₀
    refine ⟨m₀, d₀, hd₀, hm₀, hM, hdec, ?_⟩
    unfold cutoffCut
    rw [hM]
    change extVisibilityReplace (ofOrd m₀) K K = ofOrd (Ordinal.omega0 * bl + K)
    rcases lt_or_eq_of_le hoff with hlt | heq
    · rw [extVisibilityReplace_of_finitePart_lt (by rw [hfin]; exact hlt) K, hlim]
    · rw [extVisibilityReplace_of_le_finitePart (by rw [hfin, heq]) K, hdec, heq]

/-! ## The partner's cutoff is the frontier: represented-endpoint fixation -/

section Partner

variable [DecidableEq X]

theorem mem_values_update {s : X → ExtOrd} {x : ExtOrd} {c : Ordinal.{0}} :
    c ∈ values (Function.update s b x) ↔ x = ofOrd c ∨ ∃ d, d ≠ b ∧ s d = ofOrd c := by
  rw [mem_values]
  constructor
  · rintro ⟨d, hd⟩
    by_cases hdb : d = b
    · subst hdb
      rw [Function.update_self] at hd
      exact Or.inl hd
    · rw [Function.update_of_ne hdb] at hd
      exact Or.inr ⟨d, hdb, hd⟩
  · rintro (h | ⟨d, hdb, hd⟩)
    · exact ⟨b, by rw [Function.update_self]; exact h⟩
    · exact ⟨d, by rw [Function.update_of_ne hdb]; exact hd⟩

/-- **Represented-endpoint fixation.**  Inserting the `K`-endpoint `ω·bl + K` of the block of a
canonical code `m₀ = ω·bl + off` (`off ≤ K`) into the inventory and removing a value above that
endpoint leaves its paired code at block `bl`, offset `K`: the endpoint witnesses no orbit, the
keys below its key are those below `m₀`'s key, and the removed value lies at or above
`ω·bl + K + 1`. -/
theorem encode_endpoint {s : X → ExtOrd} {m₀ : Ordinal.{0}} {d₀ : X} (hm₀ : s d₀ = ofOrd m₀)
    (hdec : m₀ = Ordinal.omega0 * block K (values s) m₀ + offset K (values s) m₀)
    (hsb : ofOrd (Ordinal.omega0 * block K (values s) m₀ + K) < s b) :
    encode K (values (Function.update s b (ofOrd (Ordinal.omega0 * block K (values s) m₀ + K))))
      (Ordinal.omega0 * block K (values s) m₀ + K) =
      ofOrd (Ordinal.omega0 * block K (values s) m₀ + K) := by
  classical
  set S := values s with hSdef
  set bl := block K S m₀ with hbl
  set off := offset K S m₀ with hoffdef
  set h₀ : Ordinal.{0} := Ordinal.omega0 * bl + K with hh₀
  set T := values (Function.update s b (ofOrd h₀)) with hTdef
  set S' : Finset Ordinal.{0} := insert h₀ S with hS'def
  have hoff : off ≤ K := offset_le K S m₀
  have hm₀S : m₀ ∈ S := mem_values.mpr ⟨d₀, hm₀⟩
  have hh₀lim : limitPart h₀ = Ordinal.omega0 * bl := limitPart_mul_add _ _
  have hh₀fin : finitePart h₀ = K := finitePart_mul_add _ _
  have hm₀lim : limitPart m₀ = Ordinal.omega0 * bl := by rw [hdec]; exact limitPart_mul_add _ _
  have hm₀fin : finitePart m₀ = off := by rw [hdec]; exact finitePart_mul_add _ _
  -- (a) the endpoint witnesses no orbit
  have horb : ∀ c, Orbit K S' c ↔ Orbit K S c := by
    intro c
    constructor
    · rintro ⟨hf, e, he, hej, hec⟩
      rcases Finset.mem_insert.mp he with rfl | he
      · rw [hh₀fin] at hej
        exact absurd hej (lt_irrefl K)
      · exact ⟨hf, e, he, hej, hec⟩
    · rintro ⟨hf, e, he, hej, hec⟩
      exact ⟨hf, e, Finset.mem_insert_of_mem he, hej, hec⟩
  have hkey : ∀ c, key K S' c = key K S c := by
    intro c
    by_cases ho : Orbit K S c
    · simp only [key, ite_eq_left ho, ite_eq_left ((horb c).mpr ho)]
    · simp only [key, ite_eq_right ho, ite_eq_right (fun h => ho ((horb c).mp h))]
  -- (b) the endpoint and the maximum share their orbit status and key in `S`
  have horb₀ : Orbit K S h₀ ↔ Orbit K S m₀ := by
    constructor
    · rintro ⟨-, e, he, hej, hec⟩
      exact ⟨hm₀fin ▸ hoff, e, he, hej, hec.trans (hh₀lim.trans hm₀lim.symm)⟩
    · rintro ⟨-, e, he, hej, hec⟩
      exact ⟨hh₀fin ▸ le_rfl, e, he, hej, hec.trans (hm₀lim.trans hh₀lim.symm)⟩
  have hkey₀ : key K S h₀ = key K S m₀ := by
    by_cases ho : Orbit K S m₀
    · simp only [key, ite_eq_left ho, ite_eq_left (horb₀.mpr ho), hh₀lim, hm₀lim]
    · have hoffK : off = K := by
        by_contra hne
        exact ho (orbit_of_invisible hm₀S (by rw [hm₀fin]; exact lt_of_le_of_ne hoff hne))
      have hm₀h₀ : m₀ = h₀ := by rw [hdec, hoffK]
      rw [hm₀h₀]
  -- (c) the keys below the common key are unchanged by the insertion
  have hkeys : (PairedSlotEncoding.keys K S').filter (· < key K S m₀) =
      (PairedSlotEncoding.keys K S).filter (· < key K S m₀) := by
    have himg : PairedSlotEncoding.keys K S' =
        insert (key K S h₀) (PairedSlotEncoding.keys K S) := by
      change S'.image (key K S') = insert (key K S h₀) (S.image (key K S))
      rw [hS'def, Finset.image_insert, hkey h₀]
      exact congrArg _ (Finset.image_congr (fun c _ => hkey c))
    rw [himg, Finset.filter_insert, ite_eq_right (by rw [hkey₀]; exact lt_irrefl _)]
  have hrank' : PairedSlotEncoding.rank K S' h₀ = PairedSlotEncoding.rank K S m₀ := by
    unfold PairedSlotEncoding.rank
    rw [hkey h₀, hkey₀, hkeys]
  -- (d) below `ω·bl + K + 1` the actual inventory of the partner is the enlarged inventory
  set h' : Ordinal.{0} := Ordinal.omega0 * bl + ((K + 1 : ℕ) : Ordinal.{0}) with hh'
  have hh'fin : K ≤ finitePart h' := by rw [finitePart_mul_add]; exact Nat.le_succ K
  have hh₀h' : h₀ < h' := by
    rw [hh₀, hh']
    exact (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr (Nat.lt_succ_self K))
  have heq : ∀ c, c < h' → (c ∈ T ↔ c ∈ S') := by
    intro c hc
    rw [hTdef, mem_values_update, hS'def, Finset.mem_insert, hSdef, mem_values]
    constructor
    · rintro (h | ⟨d, -, hd⟩)
      · exact Or.inl (ofOrd_inj.mp h).symm
      · exact Or.inr ⟨d, hd⟩
    · rintro (h | ⟨d, hd⟩)
      · exact Or.inl (by rw [h])
      · by_cases hdb : d = b
        · subst hdb
          exfalso
          have h1 : h₀ < c := ofOrd_lt_ofOrd.mp (hd ▸ hsb)
          have h2 : c ≤ h₀ := by
            have hc' : c < h₀ + 1 := by
              rw [hh'] at hc
              rw [hh₀]
              rw [Nat.cast_succ, ← add_assoc] at hc
              exact hc
            exact Order.lt_add_one_iff.mp hc'
          exact absurd h1 (not_lt.mpr h2)
        · exact Or.inr ⟨d, hdb, hd⟩
  have hrankT : PairedSlotEncoding.rank K T h₀ = PairedSlotEncoding.rank K S' h₀ :=
    rank_congr_below hh'fin heq hh₀h'
  have horbT : Orbit K T h₀ ↔ Orbit K S' h₀ :=
    orbit_congr_below hh'fin heq (by rw [hh₀lim]; exact hh₀h'.trans_le' (by
      rw [hh₀]; exact le_self_add))
  -- (e) the code of the endpoint in the partner inventory
  have hblock : block K T h₀ = bl := by
    change block K T h₀ = block K S m₀
    unfold block
    rw [hrankT, hrank']
    by_cases ho : Orbit K S m₀
    · rw [ite_eq_left (((horbT.trans (horb h₀)).trans horb₀).mpr ho), ite_eq_left ho]
    · rw [ite_eq_right (fun h => ho (((horbT.trans (horb h₀)).trans horb₀).mp h)),
        ite_eq_right ho]
  have hoffT : offset K T h₀ = K := by
    unfold offset
    split_ifs
    · exact hh₀fin
    · rfl
  unfold encode
  rw [hblock, hoffT]

end Partner

/-- The paired source grid of the complete field type. -/
abbrev grid : Finset ExtOrd := sourceGrid K (Fintype.card X)

theorem grid_bot : (⊥ : ExtOrd) ∈ grid (X := X) K := sourceGrid_bot _ _

/-- The reserved ceiling of the source grid. -/
def ceiling : ExtOrd := ofOrd (Ordinal.omega0 * (2 * Fintype.card X + 1 : ℕ) + K)

theorem ceiling_mem : ceiling (X := X) K ∈ grid (X := X) K := sourceGrid_endpoint le_rfl

theorem grid_le_ceiling {e : ExtOrd} (he : e ∈ grid (X := X) K) : e ≤ ceiling (X := X) K := by
  classical
  rcases Finset.mem_insert.mp he with rfl | he
  · exact bot_le
  · obtain ⟨c, hc, rfl⟩ := Finset.mem_image.mp he
    have hc' : (c : Ordinal.{0}) ≤ ((2 * Fintype.card X + 1 : ℕ) : Ordinal.{0}) := by
      apply Nat.cast_le.mpr
      have := Finset.mem_range.mp hc
      omega
    unfold ceiling
    apply ofOrd_le_ofOrd.mpr
    have hm : Ordinal.omega0 * (c : Ordinal.{0}) ≤
        Ordinal.omega0 * ((2 * Fintype.card X + 1 : ℕ) : Ordinal.{0}) := by gcongr
    exact add_le_add_left hm _

/-! ## The partner: canonical, cutoff `h`, prefix agreement, common cut `h` -/

section PartnerProfile

variable [DecidableEq X] {s : X → ExtOrd} (hs : s ∈ CanonicalPairedProfiles.inventory X K)
  (hb : ¬ N b) (hlt : cutoffCut K N s < s b)

include hs in
theorem partner_mem : partner K N b s ∈ CanonicalPairedProfiles.inventory X K := by
  apply CanonicalPairedProfiles.normalize_mem_inventory
  intro d
  by_cases hdb : d = b
  · subst hdb
    rw [Function.update_self]
    exact cutoffCut_ne_top K N hs.2
  · rw [Function.update_of_ne hdb]
    exact hs.2 d

include hs hlt in
/-- **The partner's cutoff is exactly the frontier.** -/
theorem partner_cutoff : partner K N b s b = cutoffCut K N s := by
  unfold partner
  rcases cutoffCut_eq_endpoint K N hs with h0 | ⟨m₀, d₀, -, hm₀, -, hdec, hend⟩
  · rw [h0]
    exact (PairedSlotEncoding.normalize_bot_iff K _ b).mpr (by rw [Function.update_self])
  · rw [PairedSlotEncoding.normalize_ofOrd (by rw [Function.update_self, hend]), hend]
    rw [hend] at hlt
    exact encode_endpoint K b hm₀ hdec hlt

include hs hlt in
/-- **Prefix agreement** `t ∧ h = s ∧ h`, on every complete field. -/
theorem partner_cap (d : X) :
    min (partner K N b s d) (cutoffCut K N s) = min (s d) (cutoffCut K N s) := by
  rcases cutoffCut_eq_endpoint K N hs with h0 | ⟨m₀, d₀, -, hm₀, -, hdec, hend⟩
  · rw [h0, min_eq_right bot_le, min_eq_right bot_le]
  · rw [hend]
    unfold partner
    rw [hend]
    refine CanonicalPairedProfiles.normalize_cap X K hs (fun e => ?_) d
    by_cases heb : e = b
    · subst heb
      rw [Function.update_self, min_self, min_eq_right]
      rw [hend] at hlt
      exact hlt.le
    · rw [Function.update_of_ne heb]

omit [DecidableEq X] in
include hs in
theorem cutoffCut_mem_grid : cutoffCut K N s ∈ grid (X := X) K := by
  rcases cutoffCut_eq_endpoint K N hs with h0 | ⟨m₀, d₀, -, hm₀, -, -, hend⟩
  · rw [h0]; exact grid_bot K
  · rw [hend]
    apply sourceGrid_endpoint
    have h1 := block_le_twice_card (j := K) (mem_values.mpr ⟨d₀, hm₀⟩)
    have h2 := values_card_le s
    omega

omit [DecidableEq X] in
include hs in
theorem cutoffCut_lt_ceiling : cutoffCut K N s < ceiling (X := X) K := by
  rcases cutoffCut_eq_endpoint K N hs with h0 | ⟨m₀, d₀, -, hm₀, -, -, hend⟩
  · rw [h0]; exact bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
  · rw [hend]
    unfold ceiling
    apply ofOrd_lt_ofOrd.mpr
    have h1 := block_le_twice_card (j := K) (mem_values.mpr ⟨d₀, hm₀⟩)
    have h2 := values_card_le s
    have h3 : block K (values s) m₀ < 2 * Fintype.card X + 1 := by omega
    exact (code_add_lt_mul (Nat.cast_lt.mpr h3) K).trans_le le_self_add

include hs hlt in
/-- **The common cut of `s` and its partner is the frontier**: `κ_K(s, t) = h`. -/
theorem cut_partner : cut (grid (X := X) K) s (partner K N b s) = cutoffCut K N s := by
  apply le_antisymm
  · apply le_of_not_gt
    intro hgt
    have hag := agree_cut (grid_bot (X := X) K) s (partner K N b s) b
    rw [partner_cutoff K N b hs hlt, min_eq_left hgt.le] at hag
    have : cutoffCut K N s < min (s b) (cut (grid (X := X) K) s (partner K N b s)) := lt_min hlt hgt
    rw [hag] at this
    exact lt_irrefl _ this
  · exact le_cut (cutoffCut_mem_grid K N hs) (fun x => (partner_cap K N b hs hlt x).symm)

omit [DecidableEq X] in
/-- The raw selected pair: the diagonal cut is the reserved ceiling, strictly above the
frontier. -/
theorem cut_self : cut (grid (X := X) K) s s = ceiling (X := X) K :=
  cut_refl (ceiling_mem K) (fun _ he => grid_le_ceiling K he) s

include hs in
theorem largestCommonCut_eq_cut :
    largestCommonCut K s (partner K N b s) = cut (grid (X := X) K) s (partner K N b s) := by
  have ht := partner_mem K N b hs
  unfold largestCommonCut cut
  apply Finset.sup_congr
  · ext e
    simp only [Finset.mem_filter, Agree, hs.1, ht.1]
  · intros
    rfl

end PartnerProfile

/-! ## Strict comparison activates LOW -/

section Activation

variable [DecidableEq X] {s : X → ExtOrd} (hs : s ∈ CanonicalPairedProfiles.inventory X K)
  (hlt : cutoffCut K N s < s b)

include hs hlt in
/-- The ultrametric identity: a strict comparison of the two common cuts pins the partner cut at
the frontier and puts the other cut strictly above it. -/
theorem cut_partner_eq_of_lt {a : X → ExtOrd}
    (h : cut (grid (X := X) K) a (partner K N b s) < cut (grid (X := X) K) a s) :
    cut (grid (X := X) K) a (partner K N b s) = cutoffCut K N s ∧
      cutoffCut K N s < cut (grid (X := X) K) a s := by
  have hst := cut_partner K N b hs hlt
  have h1 := cut_triangle (grid_bot (X := X) K) a s (partner K N b s)
  have h2 := cut_triangle (grid_bot (X := X) K) s a (partner K N b s)
  rw [hst] at h1 h2
  rw [cut_symm (grid_bot (X := X) K) s a] at h2
  have hcu : cutoffCut K N s < cut (grid (X := X) K) a s := by
    by_contra hn
    rw [min_eq_left (not_lt.mp hn)] at h1
    exact absurd (h1.trans_lt h) (lt_irrefl _)
  refine ⟨le_antisymm ?_ ?_, hcu⟩
  · rw [min_eq_right h.le] at h2
    exact h2
  · rw [min_eq_right hcu.le] at h1
    exact h1

include hs hlt in
/-- **Strict comparison activates LOW**: the non-top donor maximum is unchanged and the cutoff
of the serving profile exceeds the frontier. -/
theorem activation_of_cut_lt {a : X → ExtOrd}
    (h : cut (grid (X := X) K) a (partner K N b s) < cut (grid (X := X) K) a s) :
    donorMax N a = donorMax N s ∧ cutoffCut K N s < a b := by
  obtain ⟨-, hu⟩ := cut_partner_eq_of_lt K N b hs hlt h
  have hag := agree_cut (grid_bot (X := X) K) a s
  refine ⟨donorMax_congr N (fun d hd => ?_), ?_⟩
  · have hsd : s d < cut (grid (X := X) K) a s :=
      ((le_donorMax N s hd).trans (donorMax_le_cutoffCut K N s)).trans_lt hu
    exact (eq_of_cap_eq_lt (hag d).symm hsd).symm
  · have hb' := hag b
    have hgt : cutoffCut K N s < min (s b) (cut (grid (X := X) K) a s) := lt_min hlt hu
    rw [← hb'] at hgt
    exact hgt.trans_le (min_le_left _ _)

include hs hlt in
/-- A monotone chart reading the partner cut strictly below the diagonal cut activates LOW. -/
theorem activation_of_chart_lt {a : X → ExtOrd} {σ : ExtOrd → ExtOrd} (hσ : Monotone σ)
    (h : σ (cut (grid (X := X) K) a (partner K N b s)) < σ (cut (grid (X := X) K) a s)) :
    donorMax N a = donorMax N s ∧ cutoffCut K N s < a b :=
  activation_of_cut_lt K N b hs hlt (lt_of_not_ge fun hle => not_lt.mpr (hσ hle) h)

end Activation

end Scalar

/-! ## The family instance: KVC's gate-free LOW family -/

section Family

open LowOnly

variable {n K : ℕ} {P C : SemScheme n} (F : LowOnly.Family P C K)

/-- The non-top donor fields among the complete fields. -/
def donorField : LowOnly.Field P C → Prop
  | .inl d => F.p d ≠ ⊤
  | .inr _ => False

noncomputable instance : DecidablePred (donorField F) := Classical.decPred _

/-- The cutoff field. -/
abbrev cutoffField : LowOnly.Field P C := Sum.inr (Sum.inr ())

theorem cutoffField_not_donor : ¬ donorField F (cutoffField (P := P) (C := C)) := fun h => h

/-- The family's non-top maximum is the donor maximum of the complete profile. -/
theorem maximum_eq_donorMax (S : State P C) :
    F.maximum S = donorMax (donorField F) S.profile := by
  apply le_antisymm
  · unfold LowOnly.Family.maximum LowOnly.nonTopMax
    apply Finset.sup_le
    intro d hd
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hd
    exact le_donorMax (donorField F) S.profile (d := Sum.inl d) hd
  · unfold donorMax
    apply Finset.sup_le
    intro x hx
    have hx' : donorField F x := (Finset.mem_filter.mp hx).2
    rcases x with d | d | d
    · exact LowOnly.le_nonTopMax S.u hx'
    · exact hx'.elim
    · exact hx'.elim

/-- The partner state: only the cutoff is lowered to the frontier, then normalized. -/
def partnerState (S : State P C) : State P C :=
  (⟨S.u, S.v, cutoffCut K (donorField F) S.profile⟩ : State P C).normalize K

theorem partnerState_profile (S : State P C) :
    (partnerState F S).profile =
      partner K (donorField F) (cutoffField (P := P) (C := C)) S.profile := by
  funext d
  unfold partnerState partner
  rw [State.profile_normalize]
  congr 1
  funext e
  rcases e with e | e | e
  · rfl
  · rfl
  · rfl

theorem partnerState_cutoff {S : State P C} (hcan : S.profile ∈
      CanonicalPairedProfiles.inventory (LowOnly.Field P C) K)
    (hlt : cutoffCut K (donorField F) S.profile < S.b) :
    (partnerState F S).b = cutoffCut K (donorField F) S.profile := by
  have h := congrFun (partnerState_profile F S) cutoffField
  change (partnerState F S).b = _ at h
  rw [h]
  exact partner_cutoff K (donorField F) cutoffField hcan hlt

theorem partnerState_mem {S : State P C} (hcan : S.profile ∈
      CanonicalPairedProfiles.inventory (LowOnly.Field P C) K) :
    (partnerState F S).profile ∈ CanonicalPairedProfiles.inventory (LowOnly.Field P C) K := by
  rw [partnerState_profile]
  exact partner_mem K (donorField F) cutoffField hcan

/-- **The partner state is admitted**: lowering the cutoff keeps both original sections and the
root; if the new LOW premise is active the old one was (the frontier bounds the maximum and lies
below the old cutoff), and the old bound dominates the new one; normalization preserves
admission. -/
theorem partnerState_admissible {S : State P C} (hS : F.Admissible K S)
    (hlt : cutoffCut K (donorField F) S.profile < S.b) (hK : 1 ≤ K) :
    F.Admissible K (partnerState F S) := by
  have hm : F.maximum S < S.b := by
    rw [maximum_eq_donorMax]
    exact (donorMax_le_cutoffCut K (donorField F) S.profile).trans_lt hlt
  have hS' : F.Admissible K (⟨S.u, S.v, cutoffCut K (donorField F) S.profile⟩ : State P C) :=
    { lawfulP := hS.lawfulP
      lawfulC := hS.lawfulC
      shared := hS.shared
      futureP := hS.futureP
      futureC := hS.futureC
      cutoff := by
        rw [min_self]
        exact cutoffCut_selfVis K (donorField F) S.profile
      low := fun hj _ d hd => (max_le_max hlt.le le_rfl).trans (hS.low hj hm d hd) }
  exact F.normalize_admissible hK hS'

/-- **Donor-top readback at an active state**: a chart through `K` reading the private owner
and the low source as `⊤` reads every designated donor top as `⊤`, by LOW. -/
theorem donor_top_readback {S : State P C} (hS : F.Admissible K S) (hm : F.maximum S < S.b)
    {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop K) σ) (hc : σ (S.v F.gap.c) = ⊤)
    (hr : σ (S.v F.gap.r.1) = ⊤) (d : Cell P.scheme) (hd : F.p d = ⊤) : σ (S.u d) = ⊤ := by
  have hlow := hS.low le_rfl hm d hd
  change max S.b (min (S.v F.gap.c) (extVisibilityReplace (S.v F.gap.r.1) K K)) ≤ S.u d at hlow
  have h1 := hσ.mono ((le_max_right _ _).trans hlow)
  rw [hσ.mono.map_min, hσ.comm_gTop _ le_rfl, hc, hr, extVisibilityReplace_top, min_self] at h1
  exact top_le_iff.mp h1

/-- **Strict comparison at a serving state activates LOW there**: a monotone chart reading the
partner cut strictly below the diagonal cut at an admitted serving profile forces the serving
state's non-top maximum below its cutoff. -/
theorem activation_of_serving {S A : State P C}
    (hcan : S.profile ∈ CanonicalPairedProfiles.inventory (LowOnly.Field P C) K)
    (hlt : cutoffCut K (donorField F) S.profile < S.b) {σ : ExtOrd → ExtOrd} (hσ : Monotone σ)
    (h : σ (cut (grid (X := LowOnly.Field P C) K) A.profile (partnerState F S).profile) <
      σ (cut (grid (X := LowOnly.Field P C) K) A.profile S.profile)) :
    F.maximum A < A.b := by
  rw [partnerState_profile] at h
  obtain ⟨heq, hab⟩ := activation_of_chart_lt K (donorField F) cutoffField hcan hlt hσ h
  rw [maximum_eq_donorMax, heq]
  exact (donorMax_le_cutoffCut K (donorField F) S.profile).trans_lt hab

/-- **The separator readback**: at an admitted serving state whose chart reads the partner cut
strictly below the diagonal cut and reads the private owner and low source as `⊤`, every
designated donor top reads `⊤`. -/
theorem serving_readback {S A : State P C} (hA : F.Admissible K A)
    (hcan : S.profile ∈ CanonicalPairedProfiles.inventory (LowOnly.Field P C) K)
    (hlt : cutoffCut K (donorField F) S.profile < S.b) {σ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop K) σ)
    (h : σ (cut (grid (X := LowOnly.Field P C) K) A.profile (partnerState F S).profile) <
      σ (cut (grid (X := LowOnly.Field P C) K) A.profile S.profile))
    (hc : σ (A.v F.gap.c) = ⊤) (hr : σ (A.v F.gap.r.1) = ⊤) (d : Cell P.scheme)
    (hd : F.p d = ⊤) : σ (A.u d) = ⊤ :=
  donor_top_readback F hA (activation_of_serving F hcan hlt hσ.mono h) hσ hc hr d hd

end Family

end

end VaughtConjecture.Knight.LowSeparator

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.LowOnlyActualState
section _Consolidated_013

/-! # An active LOW state below a limit stage

Two lawful, literally shared original sections, with the donor equal to the
family's designated labelling, have a stage-bounded active state. The cutoff
is constructed above the rounded non-top donor maximum and below the stage.
Admission is proved at every grade, not transported upward from a catalogue.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyActualState
open Transform Value ExtOrd CappedDonor LowOnly LowSeparator
noncomputable section

/-- A proper visible value strictly above any value below a limit stage. -/
theorem exists_visible_above {α : LimitStage} (K : ℕ) {x : ExtOrd}
    (hx : x < ofOrd α.1) :
    ∃ b : ExtOrd, SelfVis K b ∧ x < b ∧ b < ofOrd α.1 := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨ν, rfl⟩
  · refine ⟨ofOrd ((K + 1 : ℕ) : Ordinal.{0}), ?_, bot_lt_ofOrd _, ?_⟩
    · simpa only [zero_add] using
        (FiniteCoverReceiving.selfVis_ofOrd_add_nat 0 (K + 1)).mono (Nat.le_succ K)
    · exact ofOrd_lt_ofOrd.mpr (by
        simpa only [zero_add] using FiniteCoverReceiving.add_nat_lt_limitStage (α := α) α.2.pos (K
          + 1))
  · exact (not_top_lt hx).elim
  · refine ⟨ofOrd (ν + ((K + 1 : ℕ) : Ordinal.{0})),
      (FiniteCoverReceiving.selfVis_ofOrd_add_nat ν (K + 1)).mono (Nat.le_succ K), ?_, ?_⟩
    · exact ofOrd_lt_ofOrd.mpr (lt_add_of_pos_right ν (by positivity))
    · exact ofOrd_lt_ofOrd.mpr (FiniteCoverReceiving.add_nat_lt_limitStage (ofOrd_lt_ofOrd.mp hx) _)

variable {n K : ℕ} {P C : SemScheme n} (F : LowOnly.Family P C K)

/-- The cutoff does not contribute to the designated non-top donor maximum. -/
theorem cutoffCut_actual (v : Cell C.scheme → ExtOrd) (b : ExtOrd) :
    cutoffCut K (donorField F) (State.profile (⟨F.p, v, b⟩ : State P C)) =
      cutoffCut K (donorField F) (State.profile (⟨F.p, v, ⊥⟩ : State P C)) := by
  unfold cutoffCut
  congr 1
  apply donorMax_congr
  intro d hd
  rcases d with d | d | d
  · rfl
  · exact hd.elim
  · exact hd.elim

/-- Construct the active state, with all original proper fields and the cutoff
below the stage. This uses only the two original lawful labellings. -/
theorem exists_active {α : LimitStage} (v : Cell C.scheme → ExtOrd)
    (hv : RespectsSemantics C.rows v) (hshared : F.root.Shared F.p v)
    (hpbound : ∀ d, F.p d ≠ ⊤ → F.p d < ofOrd α.1)
    (hvbound : ∀ d, v d ≠ ⊤ → v d < ofOrd α.1) :
    ∃ b : ExtOrd,
      b < ofOrd α.1 ∧
      (∀ j, F.Admissible j (⟨F.p, v, b⟩ : State P C)) ∧
      cutoffCut K (donorField F) (State.profile (⟨F.p, v, b⟩ : State P C)) < b ∧
      ∀ f, (State.profile (⟨F.p, v, b⟩ : State P C)) f ≠ ⊤ →
        (State.profile (⟨F.p, v, b⟩ : State P C)) f < ofOrd α.1 := by
  classical
  let S₀ : State P C := ⟨F.p, v, ⊥⟩
  have hm : donorMax (donorField F) S₀.profile < ofOrd α.1 := by
    apply (Finset.sup_lt_iff (bot_lt_ofOrd _)).mpr
    intro f hf
    have hd := (Finset.mem_filter.mp hf).2
    rcases f with d | d | d
    · exact hpbound d hd
    · exact hd.elim
    · exact hd.elim
  have hcut : cutoffCut K (donorField F) S₀.profile < ofOrd α.1 :=
    evr_lt_of_lt_limit (limitPart_eq_self_of_isNonSuccessor (Or.inr α.2)) hm K K
  obtain ⟨b, hbvis, hactive, hb⟩ := exists_visible_above K hcut
  refine ⟨b, hb, ?_, (cutoffCut_actual F v b).trans_lt hactive, ?_⟩
  · intro j
    exact
      { lawfulP := F.p_lawful.toBelow _
        lawfulC := hv.toBelow _
        shared := hshared
        futureP := fun d _ => SelfVis.mono (show SelfVis (P.scheme.grade d) (F.p d)
          from (F.p_lawful.orderly d).symm) (P.scheme.grade_pos d)
        futureC := fun d _ => SelfVis.mono (show SelfVis (C.scheme.grade d) (v d)
          from (hv.orderly d).symm) (C.scheme.grade_pos d)
        cutoff := hbvis.mono (min_le_right _ _)
        low := fun _ _ d hd => le_top.trans_eq hd.symm }
  · intro f hf
    rcases f with d | d | d
    · exact hpbound d hf
    · exact hvbound d hf
    · exact hb

end
end VaughtConjecture.Knight.LowOnlyActualState

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.LowOnlySupplement
section _Consolidated_014

/-! # Two supplementary lemmas on the LOW-only family

Both are consequences of the existing family; neither discharges the admissibility of a serving
profile, and nothing about the cutoff, the non-top maximum, the source gap, or the future fields
is weakened or removed.

* **Projection** (`project`): every compatible pair of lawful current sections of the two original
  schemes, literally equal on the current common root, is the current projection of an admitted
  state with cutoff bottom and every future field bottom.  The LOW clause is vacuous because the
  cutoff is bottom, so this records only that LOW imposes no restriction on the current
  projection; it says nothing about the admissibility of any serving profile with a positive
  cutoff.
* **Conditional selected-controller readback** (`Certified`, `certified_of_admissible`,
  `certified_readback`): the readback calculation of `donor_top_readback` uses only the inequality
  `e ≤ evr (u d) K K` at each donor top, where `e` is the private frontier.  That inequality is
  isolated as an explicit certificate on a state; an admitted state whose LOW clause is active
  carries it (`certified_of_admissible`), and a chart reading the owner and low source as top
  reads every donor top as top from the certificate alone (`certified_readback`).  The
  certificate is a hypothesis of the readback, not a conclusion about serving profiles.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.LowSeparator

open Transform Value ExtOrd AmalgamationPlan CappedDonor SharpWitnessComposition LowOnly

variable {n K : ℕ} {P C : SemScheme n} (F : LowOnly.Family P C K)

section Projection

/-- **Current-boundary projection.**  Lawful current sections `u`, `v` of the two original
schemes, literally equal on the current common root, are the current projection of an admitted
state with cutoff `⊥` and every future field `⊥` (`FutureEq` with the zero state). -/
theorem project {j : ℕ} {u : P.scheme.below (effC n j) → ExtOrd}
    {v : C.scheme.below (effC n j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effC n j) u)
    (hv : RespectsSemanticsBelow C.rows (effC n j) v)
    (hface : ∀ a : P.scheme.below (faceIndex F.root.A j),
      u (CellScheme.below.mono (faceIndex_le F.root.A j) a) =
        v (CellScheme.below.mono (faceIndex_le F.root.B j) (F.root.faceAt j a))) :
    ∃ S : State P C, F.Admissible j S ∧ S.lowerP j = u ∧ S.lowerC j = v ∧ S.b = ⊥ ∧
      (Family.zero : State P C).FutureEq j S :=
  ⟨(Family.zero : State P C).replace u v ⊥,
    ⟨(F.zero_admissible j).toSource.replace F hu hv ⊥ hface, selfVis_bot _,
      fun _ hm => (not_lt_bot hm).elim⟩,
    State.replace_lowerP _ _ _ _, State.replace_lowerC _ _ _ _, rfl,
    State.replace_future _ _ _ _⟩

end Projection

section Certificate

/-- **The readback certificate of a state**: at every donor top the private frontier
`min (v c) (evr (v r) K K)` lies below the `K`-replacement of the donor-top source.  This is
exactly what the readback calculation consumes; the LOW clause of an admitted state supplies the
stronger `max b e ≤ u d`. -/
def Certified (S : State P C) : Prop :=
  ∀ d, F.p d = ⊤ →
    min (S.v F.gap.c) (extVisibilityReplace (S.v F.gap.r.1) K K) ≤
      extVisibilityReplace (S.u d) K K

/-- An admitted state whose LOW clause is active is certified. -/
theorem certified_of_admissible {S : State P C} (hS : F.Admissible K S)
    (hm : F.maximum S < S.b) : Certified F S := by
  intro d hd
  have hlow := hS.low le_rfl hm d hd
  change max S.b (min (S.v F.gap.c) (extVisibilityReplace (S.v F.gap.r.1) K K)) ≤ S.u d at hlow
  exact ((le_max_right _ _).trans hlow).trans (TopSupport.le_evr_self _ _)

/-- **Conditional selected-controller readback**: a chart reading the owner and the low source of
a certified state as top reads every donor top as top.  The certificate is a hypothesis; nothing
here shows that a serving profile is admitted. -/
theorem certified_readback {S : State P C} (hS : Certified F S) {σ : ExtOrd → ExtOrd}
    (hσ : Witness (gTop K) σ) (hc : σ (S.v F.gap.c) = ⊤) (hr : σ (S.v F.gap.r.1) = ⊤)
    (d : Cell P.scheme) (hd : F.p d = ⊤) : σ (S.u d) = ⊤ := by
  have h1 := hσ.mono (hS d hd)
  rw [hσ.mono.map_min, hσ.comm_gTop _ le_rfl, hσ.comm_gTop _ le_rfl, hc, hr,
    extVisibilityReplace_top, min_self] at h1
  by_contra hne
  exact TopSupport.evr_ne_top hne K K (top_le_iff.mp h1)

/-- `donor_top_readback` is the composite of the two lemmas above. -/
theorem donor_top_readback' {S : State P C} (hS : F.Admissible K S) (hm : F.maximum S < S.b)
    {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop K) σ) (hc : σ (S.v F.gap.c) = ⊤)
    (hr : σ (S.v F.gap.r.1) = ⊤) (d : Cell P.scheme) (hd : F.p d = ⊤) : σ (S.u d) = ⊤ :=
  certified_readback F (certified_of_admissible F hS hm) hσ hc hr d hd

end Certificate

end VaughtConjecture.Knight.LowSeparator

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.LowSeparatorRank
section _Consolidated_015

/-! # The LOW separator on the rank ladder (grade `K = 1`)

The grade-one regime of newapproach19 new45 §5, kept distinct from the paired-slot regime: the
grade-one base is the actual long rank ladder (`SupportLadderRows`), whose anchors are rank
profiles (`LadderScalarRendering.fieldRank`) and whose spare tips are `SupportLadderRows.leaf`.
No paired-profile leaf is identified with a ladder tip.

* **The rank partner** (`rankPartner`): lower only the cutoff to the non-top maximum `M(s)` and
  re-rank.  Its cutoff rank is `k := rank_s(M(s))` (`rankPartner_cutoff`; `k = 0` for a bottom
  maximum), it agrees with `s`'s rank profile through `k` (`rankPartner_agree`, ties and future
  fields included since ranks are over the complete field type), and the **common rank cut** is
  exactly `k` (`cut_rankPartner`).
* **Strict comparison activates LOW** (`activation_of_cut_lt`, `activation_of_source`): a rank
  profile `a` with `Δ(a, t) < Δ(a, ŝ)` has `Δ(a, t) = k < Δ(a, ŝ)`, so every non-top donor rank
  is at most `k` and the cutoff rank exceeds `k`; for the actual source `a'` with ranks `a`,
  every non-top donor field lies strictly below the cutoff: `M(a') < a' b`.
* **The two-spare-tip separator on the actual ladder** (`ladder_separator`,
  `ladder_readback`): a lawful ladder section reading the partner's tip strictly below `s`'s tip
  is served by one anchor with a positive monotone table (`Lawful.exists_shape`); the tip
  readings are the table at the two common rank cuts, so LOW is active at the serving source,
  and a monotone rank table reading the private owner and low source as `⊤` reads every
  designated donor top as `⊤` (`readout_image`).
* **The selected readings** (`render_tip_partner`, `render_tip_self`): the ceiling-filled
  rendering of `s` reads the partner's tip at `M(s)` and its own tip at the ceiling, a strict
  comparison whenever the ceiling exceeds the cutoff.

The family section instantiates the activation and readback on KVC's `LowOnly.Family` at
`K = 1`.  No physical installation, bountifulness or model application is asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowSeparatorRank

open Transform Value ExtOrd LadderScalarRendering FiniteProfileControllers SupportLadderRows
  LowSeparator

noncomputable section

section Scalar

variable {X : Type*} [Fintype X] (N : X → Prop) [DecidablePred N] (b : X)

/-- The rank partner: only the cutoff is lowered, to the non-top maximum. -/
def rankPartner [DecidableEq X] (s : X → ExtOrd) : X → ExtOrd :=
  Function.update s b (donorMax N s)

theorem rankPartner_apply_self [DecidableEq X] (s : X → ExtOrd) :
    rankPartner N b s b = donorMax N s := Function.update_self b _ s

theorem rankPartner_apply_of_ne [DecidableEq X] (s : X → ExtOrd) {d : X} (hdb : d ≠ b) :
    rankPartner N b s d = s d := Function.update_of_ne hdb _ s

/-- The cutoff rank of the partner: the rank of the non-top maximum in `s`. -/
def rankCut (s : X → ExtOrd) : ℕ := LadderScalarRendering.rank (values s) (donorMax N s)

theorem donorMax_mem_values {s : X → ExtOrd} (hne : donorMax N s ≠ ⊥) :
    donorMax N s ∈ values s := by
  rcases donorMax_cases N s with h | ⟨d, -, hd⟩
  · exact absurd h hne
  · exact mem_values.mpr ⟨hne, d, hd⟩

theorem rankCut_le (s : X → ExtOrd) : rankCut N s ≤ Fintype.card X :=
  (rank_le_card _ _).trans (values_card_le s)

variable {s : X → ExtOrd} (hlt : donorMax N s < s b)

include hlt in
theorem sb_mem_values : s b ∈ values s :=
  mem_values.mpr ⟨ne_of_gt (bot_le.trans_lt hlt), b, rfl⟩

include hlt in
theorem rankCut_lt_cutoff : rankCut N s < fieldRank s b :=
  rank_strict (sb_mem_values N b hlt) hlt

section Partner

variable [DecidableEq X]

include hlt in
/-- Below the old cutoff, the partner's inventory is `s`'s. -/
theorem values_rankPartner_below :
    ∀ y, y < s b → (y ∈ values (rankPartner N b s) ↔ y ∈ values s) := by
  intro y hy
  rw [mem_values, mem_values]
  constructor
  · rintro ⟨hz, d, hd⟩
    refine ⟨hz, ?_⟩
    by_cases hdb : d = b
    · rw [hdb, rankPartner_apply_self N b] at hd
      obtain ⟨_, e, he⟩ := mem_values.mp (donorMax_mem_values N (hd ▸ hz))
      exact ⟨e, he.trans hd⟩
    · rw [rankPartner_apply_of_ne N b s hdb] at hd
      exact ⟨d, hd⟩
  · rintro ⟨hz, d, hd⟩
    refine ⟨hz, ?_⟩
    by_cases hdb : d = b
    · subst hdb
      exact absurd (hd ▸ hy) (lt_irrefl _)
    · exact ⟨d, by rw [rankPartner_apply_of_ne N b s hdb]; exact hd⟩

include hlt in
/-- **The partner's cutoff rank is `k`.** -/
theorem rankPartner_cutoff : fieldRank (rankPartner N b s) b = rankCut N s := by
  unfold fieldRank rankCut
  rw [rankPartner_apply_self N b]
  exact rank_congr_below (values_rankPartner_below N b hlt) hlt

include hlt in
/-- **Rank-prefix agreement through `k`**, on every complete field. -/
theorem rankPartner_agree :
    Agree (fieldRank s) (fieldRank (rankPartner N b s)) (rankCut N s) := by
  intro d
  by_cases hdb : d = b
  · rw [hdb, rankPartner_cutoff N b hlt, min_self,
      min_eq_right (rankCut_lt_cutoff N b hlt).le]
  · unfold fieldRank
    rw [rankPartner_apply_of_ne N b s hdb]
    by_cases hsd : s d < s b
    · rw [rank_congr_below (values_rankPartner_below N b hlt) hsd]
    · have h1 : rankCut N s ≤ LadderScalarRendering.rank (values s) (s d) :=
        (rankCut_lt_cutoff N b hlt).le.trans (rank_mono _ (not_lt.mp hsd))
      have h2 : rankCut N s ≤ LadderScalarRendering.rank (values (rankPartner N b s)) (s d) := by
        have h := rank_mono (values (rankPartner N b s)) (hlt.le.trans (not_lt.mp hsd))
        have hk : LadderScalarRendering.rank (values (rankPartner N b s)) (donorMax N s) =
            rankCut N s := by
          have := rankPartner_cutoff N b hlt
          unfold fieldRank at this
          rw [rankPartner_apply_self N b] at this
          exact this
        rw [← hk]
        exact h
      rw [min_eq_right h1, min_eq_right h2]

include hlt in
/-- **The common rank cut is `k`.** -/
theorem cut_rankPartner {H : ℕ} (hH : Fintype.card X ≤ H) :
    cut H (fieldRank s) (fieldRank (rankPartner N b s)) = rankCut N s := by
  apply le_antisymm
  · apply le_of_not_gt
    intro hgt
    have hag := agree_cut H (fieldRank s) (fieldRank (rankPartner N b s)) b
    rw [rankPartner_cutoff N b hlt, min_eq_left hgt.le] at hag
    have h1 := rankCut_lt_cutoff N b hlt
    have : rankCut N s <
        min (fieldRank s b) (cut H (fieldRank s) (fieldRank (rankPartner N b s))) :=
      lt_min h1 hgt
    omega
  · exact le_cut ((rankCut_le N s).trans hH) (rankPartner_agree N b hlt)

include hlt in
/-- The ultrametric identity on rank cuts: a strict comparison pins the partner cut at `k`. -/
theorem cut_rankPartner_eq_of_lt {H : ℕ} (hH : Fintype.card X ≤ H) {a : X → ℕ}
    (h : cut H a (fieldRank (rankPartner N b s)) < cut H a (fieldRank s)) :
    cut H a (fieldRank (rankPartner N b s)) = rankCut N s ∧
      rankCut N s < cut H a (fieldRank s) := by
  have hst := cut_rankPartner N b hlt hH
  have h1 := cut_triangle H a (fieldRank s) (fieldRank (rankPartner N b s))
  have h2 := cut_triangle H (fieldRank s) a (fieldRank (rankPartner N b s))
  rw [hst] at h1 h2
  rw [cut_symm H (fieldRank s) a] at h2
  omega

include hlt in
/-- **Strict comparison activates LOW at the rank level**: every non-top donor rank of the
serving profile is at most `k`, and its cutoff rank exceeds `k`. -/
theorem activation_of_cut_lt {H : ℕ} (hH : Fintype.card X ≤ H) {a : X → ℕ}
    (h : cut H a (fieldRank (rankPartner N b s)) < cut H a (fieldRank s)) :
    (∀ d, N d → a d ≤ rankCut N s) ∧ rankCut N s < a b := by
  obtain ⟨-, hu⟩ := cut_rankPartner_eq_of_lt N b hlt hH h
  have hag := agree_cut H a (fieldRank s)
  refine ⟨fun d hd => ?_, ?_⟩
  · have hsd : fieldRank s d ≤ rankCut N s := rank_mono _ (le_donorMax N s hd)
    have := hag d
    omega
  · have := hag b
    have hb := rankCut_lt_cutoff N b hlt
    omega

end Partner

/-- **Activation at the actual source**: a source whose rank profile has every non-top donor
rank at most `k` and cutoff rank above `k` has its non-top maximum strictly below its cutoff. -/
theorem activation_of_source {k : ℕ} (a : X → ExtOrd)
    (hlow : ∀ d, N d → fieldRank a d ≤ k) (hb : k < fieldRank a b) :
    donorMax N a < a b := by
  have hab : ⊥ < a b := by
    apply bot_lt_iff_ne_bot.mpr
    intro hz
    have : fieldRank a b = 0 := by
      unfold fieldRank
      rw [hz]
      exact rank_bot (bot_not_values a)
    omega
  apply (Finset.sup_lt_iff hab).mpr
  intro d hd
  have hd' : N d := (Finset.mem_filter.mp hd).2
  by_contra hn
  have := rank_mono (values a) (not_lt.mp hn)
  have := hlow d hd'
  unfold fieldRank at *
  omega

end Scalar

/-! ## The two-spare-tip separator on the actual ladder -/

section Ladder

variable {X : Type*} [Fintype X] (N : X → Prop) [DecidablePred N] (b : X)
  {Q : Type*} [Finite Q] {H : ℕ} (profile : Q → X → ℕ)
  (hbound : ∀ a d, profile a d ≤ H) (hH : 0 < H)
  (src : Q → X → ExtOrd) (hsrc : ∀ a, profile a = fieldRank (src a))

include hbound hH hsrc in
/-- **The separator**: a lawful ladder section reading the partner's tip strictly below the
selected anchor's tip is served by an anchor whose source satisfies `M(a') < a' b`. -/
theorem ladder_separator [DecidableEq X] [Nonempty Q] {s : X → ExtOrd} (hlt : donorMax N s < s b)
    (hHX : Fintype.card X ≤ H) {qs qt : Q} (hqs : src qs = s) (hqt : src qt = rankPartner N b s)
    {q : Point H X Q → ExtOrd} (hq : Lawful profile q)
    (hcmp : q (leaf hH qt) < q (leaf hH qs)) :
    ∃ (a : Q) (g : ℕ → ExtOrd), Monotone g ∧ (∀ v, q v = image profile a g v) ∧
      donorMax N (src a) < src a b := by
  obtain ⟨a, g, hg, -, -, he⟩ := hq.exists_shape hbound hH
  refine ⟨a, g, hg, he, ?_⟩
  have hcut : cut H (profile a) (profile qt) < cut H (profile a) (profile qs) := by
    apply lt_of_not_ge
    intro hle
    have := hg hle
    rw [he, he, image, image, index_leaf, index_leaf] at hcmp
    exact absurd hcmp (not_lt.mpr this)
  rw [hsrc qt, hsrc qs, hqt, hqs, hsrc a] at hcut
  obtain ⟨hlow, hb⟩ := activation_of_cut_lt N b hlt hHX hcut
  exact activation_of_source N b (src a) hlow hb

omit [DecidablePred N] in
include hbound hsrc in
/-- **Donor-top readback on the ladder**: for a section rendered by a monotone table on an
anchor whose source satisfies the LOW bound, top readouts at the private owner and low source
force top readouts at every designated donor top. -/
theorem ladder_readback {a : Q} {g : ℕ → ExtOrd} (hg : Monotone g)
    {q : Point H X Q → ExtOrd} (he : ∀ v, q v = image profile a g v)
    {T : X → Prop} {c r : X}
    (hlow : ∀ d, T d → min (src a c) (src a r) ≤ src a d)
    (hc : readout q c = ⊤) (hr : readout q r = ⊤) (d : X) (hd : T d) : readout q d = ⊤ := by
  have hq : q = image profile a g := funext he
  subst hq
  rw [readout_image hbound a hg, hsrc] at hc hr ⊢
  have key : min (src a c) (src a r) ≤ src a d := hlow d hd
  rcases min_choice (src a c) (src a r) with h | h
  · rw [h] at key
    have h1 : g (fieldRank (src a) c) ≤ g (fieldRank (src a) d) := hg (rank_mono _ key)
    rw [hc] at h1
    exact top_le_iff.mp h1
  · rw [h] at key
    have h1 : g (fieldRank (src a) r) ≤ g (fieldRank (src a) d) := hg (rank_mono _ key)
    rw [hr] at h1
    exact top_le_iff.mp h1

end Ladder

/-! ## The selected rendered readings -/

section Selected

variable {X : Type*} [Fintype X] (N : X → Prop) [DecidablePred N] (b : X)
  {Q : Type*} [Finite Q] {H : ℕ} (profile : Q → X → ℕ) (hH : 0 < H)

omit [Finite Q] in
include hH in
/-- The rendering of `s` reads the partner's tip at the non-top maximum. -/
theorem render_tip_partner [DecidableEq X] {s : X → ExtOrd} (hlt : donorMax N s < s b)
    (hHX : Fintype.card X ≤ H) {qs qt : Q} (hqs : profile qs = fieldRank s)
    (hqt : profile qt = fieldRank (rankPartner N b s)) (C : ExtOrd) :
    render profile qs s C (leaf hH qt) = donorMax N s := by
  unfold render
  rw [image, index_leaf, hqs, hqt, cut_rankPartner N b hlt hHX]
  by_cases hM : donorMax N s = ⊥
  · unfold rankCut
    rw [hM, rank_bot (bot_not_values s), level_zero]
  · exact level_rank (donorMax_mem_values N hM) C

omit [DecidablePred N] [Finite Q] in
include hH in
/-- The rendering of `s` reads its own tip at the ceiling. -/
theorem render_tip_self (s : X → ExtOrd) (hHX : Fintype.card X < H) (qs : Q) (C : ExtOrd) :
    render profile qs s C (leaf hH qs) = C := by
  classical
  unfold render
  rw [image, index_leaf, cut_refl, LadderScalarRendering.level,
    ite_eq_left ((values_card_le s).trans_lt hHX)]

end Selected

/-! ## The family instance at `K = 1` -/

section Family

open LowOnly

variable {n : ℕ} {P C : SemScheme n} (F : LowOnly.Family P C 1)

/-- At grade one, the LOW bound of an active admitted state is the plain minimum of the private
owner and low source. -/
theorem low_min_le {A : State P C} (hA : F.Admissible 1 A) (hm : F.maximum A < A.b)
    (d : Cell P.scheme) (hd : F.p d = ⊤) : min (A.v F.gap.c) (A.v F.gap.r.1) ≤ A.u d := by
  have hlow := hA.low le_rfl hm d hd
  change max A.b (min (A.v F.gap.c) (extVisibilityReplace (A.v F.gap.r.1) 1 1)) ≤ A.u d at hlow
  have hvis : SelfVis 1 (A.v F.gap.r.1) := by
    have h := (hA.lawfulC.orderly (CellScheme.below.mono (F.gap.domLe le_rfl) F.gap.r)).symm
    change SelfVis (C.scheme.grade F.gap.r.1) (A.v F.gap.r.1) at h
    exact h.mono (C.scheme.grade_pos _)
  rw [evr_eq_self_of_selfVis hvis] at hlow
  exact (le_max_right _ _).trans hlow

/-- **The rank-ladder separator on the family**: anchors are the rank profiles of admitted
sources; a lawful section reading the partner's tip strictly below the selected tip is served by
an active source, and top readouts at the private owner and low source force top readouts at
every designated donor top. -/
theorem family_ladder_readback {Q : Type*} [Finite Q] [Nonempty Q] {H : ℕ}
    (profile : Q → LowOnly.Field P C → ℕ) (hbound : ∀ a d, profile a d ≤ H) (hH : 0 < H)
    (hHX : Fintype.card (LowOnly.Field P C) ≤ H) (src : Q → State P C)
    (hadm : ∀ a, F.Admissible 1 (src a)) (hsrc : ∀ a, profile a = fieldRank (src a).profile)
    {S : State P C} (hlt : donorMax (donorField F) S.profile < S.b) {qs qt : Q}
    (hqs : (src qs).profile = S.profile)
    (hqt : (src qt).profile = rankPartner (donorField F) cutoffField S.profile)
    {q : Point H (LowOnly.Field P C) Q → ExtOrd} (hq : Lawful profile q)
    (hcmp : q (leaf hH qt) < q (leaf hH qs))
    (hc : readout q (Sum.inr (Sum.inl F.gap.c)) = ⊤)
    (hr : readout q (Sum.inr (Sum.inl F.gap.r.1)) = ⊤) (d : Cell P.scheme) (hd : F.p d = ⊤) :
    readout q (Sum.inl d) = ⊤ := by
  obtain ⟨a, g, hg, he, hact⟩ := ladder_separator (donorField F) cutoffField profile hbound hH
    (fun a => (src a).profile) hsrc hlt hHX hqs hqt hq hcmp
  have hm : F.maximum (src a) < (src a).b := by
    rw [maximum_eq_donorMax]
    exact hact
  exact ladder_readback profile hbound (fun a => (src a).profile) hsrc hg he
    (T := fun x => ∃ e, x = Sum.inl e ∧ F.p e = ⊤) (c := Sum.inr (Sum.inl F.gap.c))
    (r := Sum.inr (Sum.inl F.gap.r.1))
    (fun x hx => by
      obtain ⟨e, rfl, he'⟩ := hx
      exact low_min_le F (hadm a) hm e he')
    hc hr (Sum.inl d) ⟨d, rfl, hd⟩

end Family

end

end VaughtConjecture.Knight.LowSeparatorRank

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.ReceivingSupportedRepair
section _Consolidated_016

/-! # LOW/HIGH catalogue insertion with a protected-grid terminal inverse

The repaired receiving state may contain literal top. Retarget its terminal
block above the protected source cut, normalize the complete field inventory,
then compose the supported inverse with whole-block collapse. The resulting
catalogue member is admissible, and the decoder fixes retained grid endpoints
and supported low orbits. No identity on unhosted invisible points is asserted.
This is a source-family producer, not a physical guarded-carrier construction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingSupportedRepair
open Transform Value ExtOrd CappedDonor CappedDonor.Ref
open CanonicalPairedInverse
noncomputable section

variable {I : Type*} [Fintype I] {nP N J K j B : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  (L : R.LowRef K)

/-- The receiving catalogue uses the entire field vector, cutoff included. -/
def Catalogue : Set (TField P C → ExtOrd) :=
  {a | a ∈ CanonicalPairedProfiles.inventory (TField P C) j ∧
    ∃ S : R.TState j, L.TAdmissible S ∧ Synchronized S.st ∧ S.profile = a}

theorem catalogue_finite : (Catalogue (j := j) L).Finite :=
  (CanonicalPairedProfiles.inventory_finite (TField P C) j).subset (fun _ h => h.1)

/-- Future fields are counted even before their numerical owners appear. -/
theorem field_count : Fintype.card (TField P C) =
    Fintype.card (Cell P.scheme) + Fintype.card (Cell C.scheme) + 2 := by
  rw [Fintype.card_congr TField.equivSum, Fintype.card_sum,
    Fintype.card_congr Field.equivSum, Fintype.card_sum, Fintype.card_sum]
  simp only [Fintype.card_unit]
  omega

/-- Constructed insertion data; this record is an output, not a completion premise. -/
structure Repair (a : TField P C → ExtOrd) (S : R.TState j) (B : ℕ) where
  encoded : R.TState j
  admissible : L.TAdmissible encoded
  synchronized : Synchronized encoded.st
  canonical : encoded.profile ∈ CanonicalPairedProfiles.inventory (TField P C) j
  prefix_eq : ∀ d, min (encoded.profile d) (grid j B) = min (a d) (grid j B)
  decoder : ExtOrd → ExtOrd
  witness : Witness (gTop j) decoder
  readback : ∀ d, decoder (encoded.profile d) = S.profile d
  grid_fixed : ∀ b < B, decoder (grid j b) = grid j b
  reaches : grid j B ≤ decoder (grid j B)
  boundary_fixed : ∀ d, a d < grid j B → decoder (a d) = a d

variable {L}

/-- Construct the missing terminal inverse at the original source-grid cut.
The protected points include unused endpoints, not just represented fields. -/
theorem exists_repair (hj : 1 ≤ j) {a : TField P C → ExtOrd}
    (ha : a ∈ CanonicalPairedProfiles.inventory (TField P C) j)
    {S : R.TState j} (hS : L.TAdmissible S) (hs : Synchronized S.st)
    (hag : ∀ d, min (a d) (grid j B) = min (S.profile d) (grid j B)) :
    Nonempty (Repair L a S B) := by
  let h : Ordinal.{0} := Ordinal.omega0 * B + j
  let l := S.freshFloor h
  let β : ExtOrd := ofOrd (l + j)
  have hlim : limitPart l = l := S.freshFloor_limit h
  have hh : grid j B < ofOrd l := ofOrd_lt_ofOrd.mpr (S.h_lt_freshFloor h)
  have hβ : SelfVis j β := by
    apply selfVis_ofOrd_iff.mpr
    have he := finitePart_limitPart_add_nat l j
    rw [hlim] at he
    exact he.ge
  have hlβ : ofOrd l ≤ β := ofOrd_le_ofOrd.mpr le_self_add
  have hcutβ : grid j B ≤ β := hh.le.trans hlβ
  let V := mapT (fun x => min x β) S
  have hV : L.TAdmissible V :=
    hS.map (capWitness hβ (ofOrd_ne_bot _)) L (min_le_left j J) hj
      (capWitness_reflects_bottom (ofOrd_ne_bot _))
  have hsV : Synchronized V.st := hs.map (capWitness hβ (ofOrd_ne_bot _)) hj
  have hproper : ∀ d, V.profile d ≠ ⊤ := by
    intro d
    rw [profile_mapT]
    exact fun ht => ofOrd_ne_top _ (min_eq_top.mp ht).2
  have hagV : ∀ d, min (a d) (grid j B) = min (V.profile d) (grid j B) := by
    intro d
    rw [profile_mapT, min_assoc, min_eq_right hcutβ]
    exact hag d
  obtain ⟨κ, hw, hread, hfix, hreach, _⟩ :=
    exists_supported_inverse ha hproper hagV
  let Q := normalizeT V
  have hQ : Q.profile ∈ CanonicalPairedProfiles.inventory (TField P C) j := by
    have he : Q.profile = PairedSlotEncoding.normalize j V.profile :=
      funext (profile_normalizeT V)
    rw [he]
    exact CanonicalPairedProfiles.normalize_mem_inventory (TField P C) j hproper
  have hprefix : ∀ d, min (Q.profile d) (grid j B) = min (a d) (grid j B) := by
    intro d
    rw [profile_normalizeT]
    exact CanonicalPairedProfiles.normalize_cap (TField P C) j ha hagV d
  let δ := collapseBlock l ∘ κ
  have hδ : Witness (gTop j) δ :=
    Witness.comp_of_bottom_reflecting hw (collapseBlock_witness j hlim) le_rfl
      (collapseBlock_reflects_bottom l)
  have hδread (d) : δ (Q.profile d) = S.profile d := by
    dsimp only [δ, Function.comp_apply]
    rw [profile_normalizeT, hread, profile_mapT]
    exact collapseBlock_min hlβ (S.profile_lt_freshFloor h d)
  have hδfix (b : ℕ) (hb : b < B) : δ (grid j b) = grid j b := by
    dsimp only [δ, Function.comp_apply]
    rw [hfix b hb]
    apply collapseBlock_of_lt
    apply lt_of_le_of_lt _ hh
    exact ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl)
  have hδreach : grid j B ≤ δ (grid j B) := by
    calc
      grid j B = collapseBlock l (grid j B) := (collapseBlock_of_lt hh).symm
      _ ≤ collapseBlock l (κ (grid j B)) := (collapseBlock_witness j hlim).mono hreach
  refine ⟨{
    encoded := Q
    admissible := L.normalizeT_tadmissible hj hV
    synchronized := normalizeT_synchronized hj hsV
    canonical := hQ
    prefix_eq := hprefix
    decoder := δ
    witness := hδ
    readback := hδread
    grid_fixed := hδfix
    reaches := hδreach
    boundary_fixed := ?_
  }⟩
  intro d hd
  have hqa : a d = Q.profile d := PairedSlotEncoding.eq_of_cap_eq_lt (hprefix d).symm hd
  have hpa : a d = S.profile d := PairedSlotEncoding.eq_of_cap_eq_lt (hag d) hd
  calc
    δ (a d) = δ (Q.profile d) := congrArg δ hqa
    _ = S.profile d := hδread d
    _ = a d := hpa.symm

namespace Repair
variable {a : TField P C → ExtOrd} {S : R.TState j} (r : Repair L a S B)

theorem catalogue : r.encoded.profile ∈ Catalogue (j := j) L :=
  ⟨r.canonical, r.encoded, r.admissible, r.synchronized, rfl⟩

/-- Numerical decoding also recovers the persistent shadows literally, via
clause 5 and the source-state synchronization, not by identifying shadows with
arbitrary physical numerical labels. -/
theorem persistent_readback (hj : 1 ≤ j) (hs : Synchronized S.st) (f : Field P C) :
    r.decoder (r.encoded.st.persistent f) = S.st.persistent f := by
  rw [r.synchronized f, hs f]
  rw [r.witness.clause5 _ 1 (by rw [gTop_of_le hj]; exact le_top) 1 le_rfl]
  exact congrArg (fun x => extVisibilityReplace x 1 1) (r.readback (.field f))

/-- Every supported invisible orbit below the cut is fixed, at each lower
grade. Unhosted invisible values are deliberately absent from this statement. -/
theorem orbit_fixed (d : TField P C) (hd : a d < grid j B)
    {k i : ℕ} (hk : k ≤ j) (hi : i ≤ k) :
    r.decoder (extVisibilityReplace (a d) k i) = extVisibilityReplace (a d) k i := by
  rw [r.witness.clause5 _ k (by rw [gTop_of_le hk]; exact le_top) i hi,
    r.boundary_fixed d hd]

/-- Whole-coordinate prefix transport, on any coordinate type. The physical
constructor still has to produce the source agreement and orbit support. -/
theorem auxiliary_caps {Y : Type*} {u v : Y → ExtOrd}
    (hs : ∀ y, OrbitPrefixSupport.Supported j
      (PairedSlotComparison.sourceGrid j (Fintype.card (TField P C)) : Set ExtOrd) a (u y))
    (hag : ∀ y, min (v y) (grid j B) = min (u y) (grid j B)) :
    ∀ y, min (r.decoder (v y)) (grid j B) = min (u y) (grid j B) := by
  apply OrbitPrefixSupport.decode_agree r.witness (grid_visible j B)
    (by rw [gTop_of_le le_rfl]; exact le_top) r.reaches _ r.boundary_fixed hs hag
  intro z hz hzh
  rcases Finset.mem_insert.mp hz with rfl | hz
  · exact r.witness.bot
  · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hz
    apply r.grid_fixed
    by_contra hn
    have hb : B ≤ b := Nat.le_of_not_gt hn
    exact (not_le_of_gt hzh) (ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl))

end Repair
end
end VaughtConjecture.Knight.ReceivingSupportedRepair

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.ReceivingCatalogueFibres
section _Consolidated_017

/-! # Constructed LOW/HIGH fibre repairs with supported inverse receipts

Consume the existing normalized same-grade fibres. Their numerical and
persistent receipts imply agreement on the complete canonical field inventory,
including future fields, gate and stored cutoff. The terminal repair producer
then constructs a proper catalogue member and a protected-grid inverse reading
the repaired prescription literally, even when it contains top.

These are the field-level repairs at a source-grid cut. They do not identify
an arbitrary physical ambient with a synchronized source state, or construct
the physical node and guard rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCatalogueFibres
open Transform Value ExtOrd CappedDonor CappedDonor.Ref CanonicalPairedInverse
open ReceivingSupportedRepair
noncomputable section
variable {I : Type*} [Fintype I] {nP N J K j B : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  {L : R.LowRef K}

/-- Present numerical fields and future persistent fields use different
receipts. Neither support flags nor capped maxima substitute for this vector. -/
theorem profile_cap {S T : R.TState j} {γ : ExtOrd}
    (hu : ∀ d, min (T.st.u d) γ = min (S.st.u d) γ)
    (hv : ∀ d, min (T.st.v d) γ = min (S.st.v d) γ)
    (hrec : R.CapReceipts γ S.st T.st) (hb : min T.b γ = min S.b γ) :
    ∀ f, min (T.profile f) γ = min (S.profile f) γ := by
  intro f
  cases f with
  | cutoff => exact hb
  | field f =>
    change min (T.st.sourceProfile f) γ = min (S.st.sourceProfile f) γ
    by_cases hf : f.grade ≤ j
    · rw [State.sourceProfile_of_present _ hf, State.sourceProfile_of_present _ hf]
      cases f with
      | req d => exact hu _
      | priv d => exact hv _
      | gate => exact hrec.1
    · rw [State.sourceProfile_of_future _ hf, State.sourceProfile_of_future _ hf]
      exact (capReceipts_iff γ S.st T.st).mp hrec f

/-- The private fibre's repair, canonical insertion and prefix-fixing decoder
are all constructed from the actual lawful private prescription. -/
theorem exists_private_repair (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) (hs : Synchronized S.st)
    (hcanonical : S.profile ∈ CanonicalPairedProfiles.inventory (TField P C) j)
    {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v)
    (hag : ∀ d, min (v d) (grid j B) = min (S.st.v d) (grid j B)) :
    ∃ T : R.TState j, L.TAdmissible T ∧ Synchronized T.st ∧ T.st.v = v ∧
      (∀ f, min (T.profile f) (grid j B) = min (S.profile f) (grid j B)) ∧
      Nonempty (Repair L S.profile T B) := by
  have hγ : SelfVis (effC J j).2 (grid j B) :=
    selfVis_mono (grid_visible j B) (min_le_left j J)
  obtain ⟨T, hT, hsT, hvT, huT, hrec, hb, _⟩ :=
    L.exists_private_lift_normalized hj hS hs hv hγ hag
  have hcap := profile_cap huT (fun d => by rw [hvT]; exact hag d) hrec hb
  exact ⟨T, hT, hsT, hvT, hcap,
    exists_repair hj hcanonical hT hsT (fun d => (hcap d).symm)⟩

/-- The request fibre has the same complete-inventory and supported-prefix
receipt, without imposing owner domination or excluding literal top. -/
theorem exists_request_repair (hj : 1 ≤ j) {S : R.TState j}
    (hS : L.TAdmissible S) (hs : Synchronized S.st)
    (hcanonical : S.profile ∈ CanonicalPairedProfiles.inventory (TField P C) j)
    {u : P.scheme.below (effP nP j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effP nP j) u)
    (hag : ∀ d, min (u d) (grid j B) = min (S.st.u d) (grid j B)) :
    ∃ T : R.TState j, L.TAdmissible T ∧ Synchronized T.st ∧ T.st.u = u ∧
      (∀ f, min (T.profile f) (grid j B) = min (S.profile f) (grid j B)) ∧
      Nonempty (Repair L S.profile T B) := by
  have hγ : SelfVis (effC J j).2 (grid j B) :=
    selfVis_mono (grid_visible j B) (min_le_left j J)
  obtain ⟨T, hT, hsT, huT, hvT, hrec, hb, _⟩ :=
    L.exists_request_lift_normalized hj hS hs hu hγ hag
  have hcap := profile_cap (fun d => by rw [huT]; exact hag d) hvT hrec hb
  exact ⟨T, hT, hsT, huT, hcap,
    exists_repair hj hcanonical hT hsT (fun d => (hcap d).symm)⟩

end
end VaughtConjecture.Knight.ReceivingCatalogueFibres

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.TopSupportReceiving
section _Consolidated_018

/-! # Receiving corollaries of the top-support criterion, conditional on finite-cut receiving

The reviewer's notes20 §3 / plan34 §3 (2026-09-19).  **Finite-cut receiving** (`FiniteCutReceiving`,
FC) is the hypothesis, stated small and consumer-facing: over every realized root, every legal
one-point candidate over it, and every proper cutoff below the stage, some actual coface on the
candidate's exact scheme agrees with the candidate below the cutoff.  Nothing here produces FC,
and no supply record or reference-context construction is presumed.

Two corollaries, both needing FC and exact parent consistency of the realization (so that the
returned coface retains the root's tops):

* **Unique admissible support ⇒ exact readback** (`exact_of_unique_topSupport`): if the whole
  top set is the only admissible support containing the root's tops, the candidate itself is
  realized.  The Notes19 candidate passes this test (`TopSupportRegression`).
* **Minimal admissible support ⇒ exact occurrence of its lowering**
  (`exact_of_minimal_topSupport`): for an inclusion-minimal admissible support `H` containing the
  root's tops, the uniform lowering `lowerType P H β` is realized exactly.

Neither realizes a desired nonminimal top pattern; that is the remaining difficulty
(plan34 §4), not addressed here.

**Quantifiers.**  FC is a single-stage, one-model statement with an arbitrary proper cutoff.
`OneBlockReadback` (the consumer banked in `OneBlockReadback`) is a two-model statement at block
stages with an exact upper-stage root and the fixed cutoff of the lower block.  FC for every model
at the upper block stage would give OBR, by taking the lower block stage as the cutoff and the
donor's actual coface as the candidate over the identical root; the converse is not established.
The two are documented as different quantifiers, not as logically independent.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd Transform TopSupport

universe w

variable {α : LimitStage} {M : Type w} {m n : ℕ}

/-! ## The hypothesis -/

/-! ## Transport along equal domains -/

theorem SemScheme.castCell_castCell_symm {X Y : SemScheme n} (h : X = Y) (d : Cell Y.scheme) :
    SemScheme.castCell h (SemScheme.castCell h.symm d) = d := by
  subst h; rfl

/-- Respect transports along an equality of domains. -/
theorem respects_castCell {X Y : SemScheme n} (h : X = Y) {l : Cell X.scheme → ExtOrd}
    (hl : RespectsSemantics X.rows l) :
    RespectsSemantics Y.rows (fun d => l (SemScheme.castCell h.symm d)) := by
  subst h; exact hl

/-- Stage types with equal domains and labels are equal. -/
theorem StageType.eq_of_label {q P : S α.1 m} (h : q.scheme = P.scheme)
    (hl : ∀ d, q.label (SemScheme.castCell h.symm d) = P.label d) : q = P := by
  obtain ⟨sq, lq, bq, rq⟩ := q
  obtain ⟨sP, lP, bP, rP⟩ := P
  cases h
  have : lq = lP := funext hl
  subst this
  rfl

/-- Two cofaces of `p` on the same domain agree on the root cells. -/
theorem label_root_eq_of_cofaces {p : S α.1 n} {q P : S α.1 (n + 1)} (hq : IsCoface p q)
    (hP : IsCoface p P) (h : q.scheme = P.scheme) (d : Cell p.scheme.scheme) :
    q.label (SemScheme.castCell h.symm (hP.extendsDomain.cellOf d)) =
      P.label (hP.extendsDomain.cellOf d) := by
  obtain ⟨sq, lq, bq, rq⟩ := q
  obtain ⟨sP, lP, bP, rP⟩ := P
  cases h
  exact (hq.label_cellOf d).trans (hP.label_cellOf d).symm

/-- A realized coface over `snoc t y` is a coface of the root type, by exact parent
consistency. -/
theorem isCoface_of_eval {R : KnightRealization α M} (hcons : R.IsExactParentConsistent)
    {t : Fin n ↪ M} {p : S α.1 n} (ht : R.eval t = some p) {y : M} {hy : y ∉ Set.range t}
    {q : S α.1 (n + 1)} (hq : R.eval (snoc t y hy) = some q) : IsCoface p q := by
  have h := hcons (snoc t y hy) q Fin.castSuccEmb hq
  rw [castSuccEmb_trans_snoc, ht] at h
  exact h.symm

/-! ## Reading the FC output -/

theorem read_of_min_eq_of_lt {x y δ : ExtOrd} (h : min x δ = y) (hy : y < δ) : x = y := by
  by_cases hx : x ≤ δ
  · rwa [min_eq_left hx] at h
  · rw [min_eq_right (not_le.mp hx).le] at h
    exact absurd (h ▸ hy) (lt_irrefl _)

/-- A label below the cutoff is read back literally from agreement below the cutoff. -/
theorem label_eq_of_agree {q P : S α.1 m} (h : q.scheme = P.scheme) {δ : ExtOrd}
    (hagree : ∀ d, min (q.label d) δ = min (P.label (SemScheme.castCell h d)) δ)
    (d : Cell P.scheme.scheme) (hd : P.label d < δ) :
    q.label (SemScheme.castCell h.symm d) = P.label d := by
  obtain ⟨sq, lq, bq, rq⟩ := q
  obtain ⟨sP, lP, bP, rP⟩ := P
  cases h
  have := hagree d
  change min (lq d) δ = min (lP d) δ at this
  rw [min_eq_left hd.le] at this
  exact read_of_min_eq_of_lt this hd

/-- Every cell of a stage type on `n + 1` points has grade at most `n + 1`. -/
theorem grade_le_succ (P : S α.1 (n + 1)) (d : Cell P.scheme.scheme) :
    P.scheme.scheme.grade d ≤ n + 1 :=
  (CellScheme.grade_le_card_scope _ d).trans
    ((Finset.card_le_univ _).trans_eq (Fintype.card_fin _))

/-- The retained root tops of a coface: the root cells whose label is `⊤`. -/
def rootTops {p : S α.1 n} {P : S α.1 (n + 1)} (hP : IsCoface p P) : Set (Cell P.scheme.scheme) :=
  {c | ∃ d, c = hP.extendsDomain.cellOf d ∧ P.label c = ⊤}

/-! ## A proper cutoff above the proper labels always exists -/

theorem ordOf_bot : ordOf (⊥ : ExtOrd) = 0 := by
  unfold ordOf
  rw [dite_eq_right]
  rintro ⟨s, hs⟩
  exact ofOrd_ne_bot s hs.symm

theorem ordOf_top : ordOf (⊤ : ExtOrd) = 0 := by
  unfold ordOf
  rw [dite_eq_right]
  rintro ⟨s, hs⟩
  exact ofOrd_ne_top s hs.symm

/-- A proper cutoff below the stage and strictly above every proper label of a stage type. -/
theorem exists_proper_cutoff (P : S α.1 m) :
    ∃ δ : ExtOrd, ⊥ < δ ∧ δ < ofOrd α.1 ∧ ∀ d, P.label d ≠ ⊤ → P.label d < δ := by
  classical
  have h0 : (0 : Ordinal.{0}) < α.1 := by
    rw [← Ordinal.bot_eq_zero]; exact bot_lt_iff_ne_bot.mpr α.2.ne_bot
  let a : Ordinal.{0} := Finset.univ.sup fun d : Cell P.scheme.scheme => ordOf (P.label d)
  have ha : a < α.1 := by
    rw [Finset.sup_lt_iff h0]
    intro d _
    rcases ExtOrd.cases (P.label d) with h | h | ⟨s, h⟩
    · rw [h, ordOf_bot]; exact h0
    · rcases P.label_bound d with hd | hd
      · rw [h] at hd; exact absurd hd not_top_lt
      · rw [h, ordOf_top]; exact h0
    · rw [h, ordOf_ofOrd]
      rcases P.label_bound d with hd | hd
      · rwa [h, ofOrd_lt_ofOrd] at hd
      · rw [h] at hd; exact absurd hd (ofOrd_ne_top s)
  refine ⟨ofOrd (a + 1), bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _), ?_, ?_⟩
  · rw [ofOrd_lt_ofOrd, ← Order.succ_eq_add_one]; exact α.2.succ_lt ha
  · intro d hd
    rcases ExtOrd.cases (P.label d) with h | h | ⟨s, h⟩
    · rw [h]; exact bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
    · exact absurd h hd
    · rw [h, ofOrd_lt_ofOrd, ← Order.succ_eq_add_one, Order.lt_succ_iff]
      have := Finset.le_sup (f := fun d => ordOf (P.label d)) (Finset.mem_univ d)
      rwa [h, ordOf_ofOrd] at this

/-! ## The uniform lowering as a stage type -/

/-- The uniform lowering of a stage type, for `b < α` with `ofOrd b` visible at the point count
and above every proper label, and an admissible support. -/
noncomputable def lowerType (P : S α.1 (n + 1)) (H : Set (Cell P.scheme.scheme))
    {b : Ordinal.{0}} (hb : b < α.1) (hβ : SelfVis (n + 1) (ofOrd b))
    (hβgt : ∀ d, P.label d ≠ ⊤ → P.label d < ofOrd b)
    (hH : Admissible P.scheme.rows P.label H) : S α.1 (n + 1) where
  scheme := P.scheme
  label := lower P.label H (ofOrd b)
  label_bound d := by
    by_cases hd : P.label d = ⊤
    · by_cases hdH : d ∈ H
      · right; exact lower_of_mem hd hdH
      · left; rw [lower_of_not_mem hd hdH, ofOrd_lt_ofOrd]; exact hb
    · rw [lower_of_ne_top hd]; exact P.label_bound d
  respects := respects_lower P.respects (grade_le_succ P) hβ (ofOrd_ne_bot b) hβgt hH

/-- The lowering is a coface of the root when the root's tops are retained. -/
theorem isCoface_lowerType {p : S α.1 n} {P : S α.1 (n + 1)} (hP : IsCoface p P)
    {H : Set (Cell P.scheme.scheme)} {b : Ordinal.{0}} (hb : b < α.1)
    (hβ : SelfVis (n + 1) (ofOrd b)) (hβgt : ∀ d, P.label d ≠ ⊤ → P.label d < ofOrd b)
    (hH : Admissible P.scheme.rows P.label H) (hroot : rootTops hP ⊆ H) :
    IsCoface p (lowerType P H hb hβ hβgt hH) := by
  have hvis := hP.extendsDomain.visible
  have hp : P.restrictFace Fin.castSuccEmb hvis = p :=
    Option.some.inj ((typeMap_eq_some _ P hvis).symm.trans hP)
  unfold IsCoface
  rw [typeMap_eq_some Fin.castSuccEmb (lowerType P H hb hβ hβgt hH) hvis, ← hp]
  congr 1
  refine StageType.ext rfl (heq_of_eq (funext fun i => ?_))
  set c := CellScheme.restrictFace.toCell P.scheme.scheme Fin.castSuccEmb hvis i with hc
  change lower P.label H (ofOrd b) c = P.label c
  by_cases hi : P.label c = ⊤
  · rw [hi]
    apply lower_of_mem hi
    apply hroot
    exact ⟨SemScheme.castCell hP.extendsDomain.restrict i, rfl, hi⟩
  · exact lower_of_ne_top hi

/-! ## The two receiving corollaries -/

/-- **Unique admissible support ⇒ exact readback** (conditional on FC): if the whole top set is
the only admissible support containing the root's tops, the candidate is realized exactly. -/
theorem exact_of_unique_topSupport {R : KnightRealization α M} (hR : FiniteCutReceiving R)
    (hcons : R.IsExactParentConsistent) {t : Fin n ↪ M} {p : S α.1 n} (ht : R.eval t = some p)
    {P : S α.1 (n + 1)} (hP : IsCoface p P)
    (huniq : ∀ H, rootTops hP ⊆ H → Admissible P.scheme.rows P.label H → H = topSet P.label) :
    ∃ (y : M) (hy : y ∉ Set.range t), R.eval (snoc t y hy) = some P := by
  obtain ⟨δ, hδbot, hδα, hδP⟩ := exists_proper_cutoff P
  obtain ⟨y, hy, q, hq, h, hagree⟩ := hR t p ht P hP δ hδbot hδα
  refine ⟨y, hy, ?_⟩
  rw [hq]
  congr 1
  have hqcof : IsCoface p q := isCoface_of_eval hcons ht hq
  apply StageType.eq_of_label h
  have key := eq_of_unique_admissible (P := P.label) (respects_castCell h q.respects)
    huniq (fun d hd => ?_) (fun c hc => ?_)
  · exact fun d => congrFun key d
  · exact label_eq_of_agree h hagree d (hδP d hd)
  · obtain ⟨d, rfl, hd⟩ := hc
    change q.label (SemScheme.castCell h.symm (hP.extendsDomain.cellOf d)) = ⊤
    rw [label_root_eq_of_cofaces hqcof hP h d]
    exact hd

/-- **Minimal admissible support ⇒ exact occurrence of its lowering** (conditional on FC): for `H`
inclusion-minimal among the admissible supports containing the root's tops, the uniform lowering
of the candidate to `ofOrd b` is realized exactly. -/
theorem exact_of_minimal_topSupport {R : KnightRealization α M} (hR : FiniteCutReceiving R)
    (hcons : R.IsExactParentConsistent) {t : Fin n ↪ M} {p : S α.1 n} (ht : R.eval t = some p)
    {P : S α.1 (n + 1)} (hP : IsCoface p P) {H : Set (Cell P.scheme.scheme)} {b : Ordinal.{0}}
    (hb : b < α.1) (hβ : SelfVis (n + 1) (ofOrd b))
    (hβgt : ∀ d, P.label d ≠ ⊤ → P.label d < ofOrd b) (hH : Admissible P.scheme.rows P.label H)
    (hroot : rootTops hP ⊆ H)
    (hmin : ∀ H', rootTops hP ⊆ H' → Admissible P.scheme.rows P.label H' → H' ⊆ H → H' = H) :
    ∃ (y : M) (hy : y ∉ Set.range t),
      R.eval (snoc t y hy) = some (lowerType P H hb hβ hβgt hH) := by
  have hP'cof : IsCoface p (lowerType P H hb hβ hβgt hH) :=
    isCoface_lowerType hP hb hβ hβgt hH hroot
  obtain ⟨δ, hδbot, hδα, hδP'⟩ := exists_proper_cutoff (lowerType P H hb hβ hβgt hH)
  obtain ⟨y, hy, q, hq, h, hagree⟩ := hR t p ht _ hP'cof δ hδbot hδα
  refine ⟨y, hy, ?_⟩
  rw [hq]
  congr 1
  have hqcof : IsCoface p q := isCoface_of_eval hcons ht hq
  apply StageType.eq_of_label h
  have key := eq_lower_of_minimal (P := P.label) (β := ofOrd b) (H := H) (TB := rootTops hP)
    (respects_castCell h q.respects) (ofOrd_ne_top b) hmin (fun d hd => ?_) (fun c hc => ?_)
  · exact fun d => congrFun key d
  · exact label_eq_of_agree h hagree d (hδP' d hd)
  · obtain ⟨d, rfl, hd⟩ := hc
    change q.label (SemScheme.castCell h.symm (hP'cof.extendsDomain.cellOf d)) = ⊤
    rw [label_root_eq_of_cofaces hqcof hP'cof h d]
    change lower P.label H (ofOrd b) (hP.extendsDomain.cellOf d) = ⊤
    exact lower_of_mem hd (hroot ⟨d, rfl, hd⟩)

end VaughtConjecture.Knight

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.TopSupportRigidCoreCap
section _Consolidated_019

/-! # Globally top-rigid cores: classification and the residual acquisition

The rigid-core reduction of newapproach17 new33 §§1–2, on the finite top-support criterion
(`TopSupport`) and finite-cover receiving (`FiniteCoverReceiving`):

* **Support extension through a literal coface** (`exists_admissible_extension`): an admissible
  top support of the root type extends to an admissible top support of any coface, with the old
  restriction unchanged — lower the root's other tops to a cap visible at the coface's point
  count (`respects_lower`), extend by bountifulness at that cap
  (`exists_respects_extends_capped`), and take the top set of the result.
* **A finite globally top-rigid core** (`RigidCore`): a tuple `B` such that on **every** actual
  finite cover of `B` (a realized tuple containing `B` as a coordinate face), every admissible
  top support of the cover's type containing all of `B`'s tops is the whole top set.  "Globally"
  is the quantification over all actual covers; the core is finite.  This is distinct from
  rigidity of one supplied finite context.
* **Classification** (`nonempty_iso_of_rigidCores_of_receiving`): two countable nonempty
  realizations at the same stage, with consistency, covering, finite-cut receiving and globally
  rigid cores of the same finite type, are isomorphic.  The common-chart chain is built
  by `nonempty_iso_of_restrictedCommonChartStepSupply` with the invariant that both cores are
  coordinate faces of the chart (`CoreChart`); one step covers the scheduled point by an actual
  finite labelled cover (initial-segment covering), receives that cover's type over the other
  side's chart by finite-cover receiving above every proper label, so the received type agrees
  with the cover's type off the tops; its top set is then an admissible support containing the
  core's tops (retained since the chart is received literally), and rigidity of the **source**
  model's core makes it the whole top set: the received type is the cover's type literally.
* **The residual acquisition** (`exists_flexible_cover_of_not_rigidCore`): without such a core,
  every actual root has an actual finite cover with a proper admissible support retaining the
  root's tops.

Nothing here constructs the three-shadow coupling of new34; that physical construction is out of
scope.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.TopSupportRigidCore

open TypeTower StageType KnightRealization Value ExtOrd TopSupport CellScheme.restrictFace

universe w

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-! ## Support extension through a literal coface -/

/-- **An admissible top support of the root extends through a coface**, with its old restriction
unchanged. -/
theorem exists_admissible_extension {n : ℕ} {p : S α.1 n} {P : S α.1 (n + 1)}
    (hP : IsCoface p P) {H : Set (Cell p.scheme.scheme)}
    (hH : Admissible p.scheme.rows p.label H) :
    ∃ H' : Set (Cell P.scheme.scheme), Admissible P.scheme.rows P.label H' ∧
      ∀ d, hP.extendsDomain.cellOf d ∈ H' ↔ d ∈ H := by
  obtain ⟨b, hb, _, hγvis, hγgt⟩ := P.exists_lawful_cutoff α.2.pos (n + 1)
  set γ : ExtOrd := ofOrd b with hγdef
  have hpgt : ∀ d, p.label d ≠ ⊤ → p.label d < γ := fun d hd => by
    rw [← hP.label_cellOf d] at hd ⊢
    exact hγgt _ hd
  have hK : ∀ d, p.scheme.scheme.grade d ≤ n + 1 := fun d =>
    (FiniteCoverReceiving.grade_le_points p.scheme d).trans (Nat.le_succ n)
  -- the lowered root as a stage type, and its capped agreement with the coface
  have hlow : RespectsSemantics p.scheme.rows (lower p.label H γ) :=
    respects_lower p.respects hK hγvis (ofOrd_ne_bot _) hpgt hH
  let p' : S α.1 n := ⟨p.scheme, lower p.label H γ, fun d => by
    by_cases hd : p.label d = ⊤
    · by_cases hdH : d ∈ H
      · right; exact lower_of_mem hd hdH
      · left; rw [lower_of_not_mem hd hdH, hγdef, ofOrd_lt_ofOrd]
        exact hb
    · rw [lower_of_ne_top hd]; exact p.label_bound d, hlow⟩
  have hD' : ExtendsDomain p' P.scheme := ⟨hP.extendsDomain.visible, hP.extendsDomain.restrict⟩
  have hcap : ∀ d, min (P.label (hD'.cellOf d)) γ = min (p'.label d) γ := by
    intro d
    change min (P.label (hP.extendsDomain.cellOf d)) γ = min (lower p.label H γ d) γ
    rw [hP.label_cellOf d]
    by_cases hd : p.label d = ⊤
    · rw [hd, min_eq_right le_top]
      by_cases hdH : d ∈ H
      · rw [lower_of_mem hd hdH, min_eq_right le_top]
      · rw [lower_of_not_mem hd hdH, min_self]
    · rw [lower_of_ne_top hd]
  obtain ⟨q'', hq'', hq''γ, hq''p⟩ := exists_respects_extends_capped hD' P.respects hγvis hcap
  have hoff : ∀ d, P.label d ≠ ⊤ → q'' d = P.label d := fun d hd =>
    read_of_min_eq_of_lt ((hq''γ d).trans (min_eq_left (hγgt d hd).le)) (hγgt d hd)
  refine ⟨topSet q'', admissible_of_respects hq'' hoff, fun d => ?_⟩
  rw [← topSet_lower (P := p.label) (H := H) hH.subset (ofOrd_ne_top _)]
  change q'' (hD'.cellOf d) = ⊤ ↔ lower p.label H γ d = ⊤
  rw [hq''p d]

/-! ## Globally top-rigid cores -/

/-- **A finite globally top-rigid core**: on every actual finite cover of `B` (a realized tuple
`C` with `B` as the coordinate face `e`), every admissible top support of the cover's type that
contains every top cell of the face `e` is the whole top set. -/
def RigidCore (R : KnightRealization α M) {k : ℕ} (B : Fin k ↪ M) : Prop :=
  ∀ {m : ℕ} (C : Fin m ↪ M) (c : S α.1 m), R.eval C = some c →
    ∀ (e : Fin k ↪ Fin m), e.trans C = B →
      ∀ H : Set (Cell c.scheme.scheme), Admissible c.scheme.rows c.label H →
        (∀ x : Cell c.scheme.scheme, c.scheme.scheme.scope x ⊆ Finset.univ.image e →
          c.label x = ⊤ → x ∈ H) →
        H = topSet c.label

/-- **The residual acquisition**: a root that is not a globally rigid core has an actual finite
cover with a proper admissible top support containing the root's tops. -/
theorem exists_flexible_cover_of_not_rigidCore {k : ℕ} {B : Fin k ↪ M} (h : ¬ RigidCore R B) :
    ∃ (m : ℕ) (C : Fin m ↪ M) (c : S α.1 m), R.eval C = some c ∧
      ∃ (e : Fin k ↪ Fin m), e.trans C = B ∧
        ∃ H : Set (Cell c.scheme.scheme), Admissible c.scheme.rows c.label H ∧
          (∀ x : Cell c.scheme.scheme, c.scheme.scheme.scope x ⊆ Finset.univ.image e →
            c.label x = ⊤ → x ∈ H) ∧ H ≠ topSet c.label := by
  by_contra hcon
  apply h
  intro m C c hc e he H hH htops
  by_contra hne
  exact hcon ⟨m, C, c, hc, e, he, H, hH, htops, hne⟩

/-! ## Classification of models with globally rigid cores -/

section Classification

variable {M₁ M₂ : Type w} {R₁ : KnightRealization α M₁} {R₂ : KnightRealization α M₂}

/-- The chart invariant: both cores are coordinate faces of the common chart, at the same
coordinates. -/
def CoreChart {k : ℕ} (B₁ : Fin k ↪ M₁) (B₂ : Fin k ↪ M₂)
    (nd : CommonChartNode (A₁ := R₁) (A₂ := R₂)) : Prop :=
  ∃ e : Fin k ↪ Fin nd.arity, e.trans nd.tuple₁ = B₁ ∧ e.trans nd.tuple₂ = B₂

/-- A common chart with the sides exchanged. -/
def swapNode (nd : CommonChartNode (A₁ := R₁) (A₂ := R₂)) :
    CommonChartNode (A₁ := R₂) (A₂ := R₁) :=
  ⟨nd.arity, nd.tuple₂, nd.tuple₁, nd.type, nd.eval₂, nd.eval₁⟩

theorem coreChart_swapNode {k : ℕ} {B₁ : Fin k ↪ M₁} {B₂ : Fin k ↪ M₂}
    {nd : CommonChartNode (A₁ := R₁) (A₂ := R₂)} (h : CoreChart B₁ B₂ nd) :
    CoreChart B₂ B₁ (swapNode nd) := by
  obtain ⟨e, h₁, h₂⟩ := h
  exact ⟨e, h₂, h₁⟩

/-- **One forth step**: a common chart containing both cores extends to one containing a
scheduled point of the first model, by covering it in the first model, receiving the cover's
type over the second side above every proper label, and reading the tops back from rigidity of
the first model's core. -/
theorem exists_step_left_of_receiving (hcons₁ : R₁.IsExactParentConsistent) (hcov₁ :
    R₁.IsInitialSegmentCovering)
    (hcons₂ : R₂.IsExactParentConsistent) (hFC₂ : FiniteCutReceiving R₂) {k : ℕ} {B₁ : Fin k ↪ M₁}
    {B₂ : Fin k ↪ M₂} (r₁ : RigidCore R₁ B₁) (nd : CommonChartNode (A₁ := R₁) (A₂ := R₂))
    (hnd : CoreChart B₁ B₂ nd) (x : M₁) :
    ∃ (next : CommonChartNode (A₁ := R₁) (A₂ := R₂)) (emb : Fin nd.arity ↪ Fin next.arity),
      emb.trans next.tuple₁ = nd.tuple₁ ∧ emb.trans next.tuple₂ = nd.tuple₂ ∧
      (∃ i, next.tuple₁ i = x) ∧ CoreChart B₁ B₂ next := by
  obtain ⟨e, he₁, he₂⟩ := hnd
  by_cases hx : x ∈ Set.range nd.tuple₁
  · obtain ⟨i, hi⟩ := hx
    exact ⟨nd, Function.Embedding.refl _, Function.Embedding.refl_trans _,
      Function.Embedding.refl_trans _, ⟨i, hi⟩, e, he₁, he₂⟩
  -- cover `nd.tuple₁ ⌢ x` in the first model
  obtain ⟨j, s, hs, hsome⟩ := hcov₁ (snoc nd.tuple₁ x hx)
  obtain ⟨P, hP⟩ := Option.isSome_iff_exists.mp hsome
  set f : Fin nd.arity ↪ Fin (nd.arity + 1 + j) := Fin.castSuccEmb.trans (Fin.castAddEmb j)
    with hfdef
  have hfs : f.trans s = nd.tuple₁ := by
    rw [hfdef, Function.Embedding.trans_assoc, hs, castSuccEmb_trans_snoc]
  have hfP : typeMap f P = some nd.type := by
    have h := hcons₁ s P f hP
    rw [hfs, nd.eval₁] at h
    exact h.symm
  -- receive the cover's type over the second side, above every proper label
  obtain ⟨δ, hδbot, hδα, hδgt⟩ := exists_proper_cutoff P
  obtain ⟨u, Q', hfu, hu, h, hagree⟩ := FiniteCoverReceiving.finiteCoverReceiving_of_receiving
    hcons₂ hFC₂ P f
    nd.tuple₂ nd.type hfP nd.eval₂ δ hδbot hδα
  let Q'' : Cell P.scheme.scheme → ExtOrd := fun d => Q'.label (SemScheme.castCell h.symm d)
  have hQ'' : RespectsSemantics P.scheme.rows Q'' := respects_castCell h Q'.respects
  let T' : S α.1 (nd.arity + 1 + j) := ⟨P.scheme, Q'', fun d => Q'.label_bound _, hQ''⟩
  have hT' : Q' = T' := StageType.eq_of_label h (fun _ => rfl)
  have hoff : ∀ d, P.label d ≠ ⊤ → Q'' d = P.label d := fun d hd =>
    label_eq_of_agree h hagree d (hδgt d hd)
  -- the chart is received literally: both types restrict to `nd.type` along `f`
  have hvf : Finset.univ.image f ∈ P.scheme.scheme.plan :=
    (typeMap_isSome_iff f P).mp (by rw [hfP]; rfl)
  have hsP : P.scheme.restrictFace f hvf = nd.type.scheme :=
    congrArg StageType.scheme (Option.some.inj ((typeMap_eq_some f P hvf).symm.trans hfP))
  have hPr := (typeMap_eq_some_iff_labels f P nd.type hvf hsP).mp hfP
  have hT'f : typeMap f T' = some nd.type := by
    have h := hcons₂ u Q' f hu
    rw [hfu, nd.eval₂, hT'] at h
    exact h.symm
  have hQr := (typeMap_eq_some_iff_labels f T' nd.type hvf hsP).mp hT'f
  have hroot : ∀ i, Q'' (toCell P.scheme.scheme f hvf i) =
      P.label (toCell P.scheme.scheme f hvf i) := fun i => (hQr i).trans (hPr i).symm
  -- rigidity of the first model's core on the cover `s`
  set e' : Fin k ↪ Fin (nd.arity + 1 + j) := e.trans f with he'def
  have he's : e'.trans s = B₁ := by rw [he'def, Function.Embedding.trans_assoc, hfs, he₁]
  have hQP : Q'' = P.label := by
    refine eq_of_unique_admissible hQ''
      (TB := {y | P.scheme.scheme.scope y ⊆ Finset.univ.image e' ∧ P.label y = ⊤}) ?_ hoff ?_
    · intro H hTB hH
      exact r₁ s P hP e' he's H hH (fun y hy hytop => hTB ⟨hy, hytop⟩)
    · rintro y ⟨hy, hytop⟩
      have hyf : P.scheme.scheme.scope y ⊆ Finset.univ.image f := hy.trans fun z hz => by
        obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hz
        exact Finset.mem_image_of_mem f (Finset.mem_univ _)
      obtain ⟨i, rfl⟩ := exists_toCell_eq (D := P.scheme.scheme) (f := f) (hr := hvf) hyf
      rw [hroot i]
      exact hytop
  have hQ'P : Q' = P := by
    rw [hT']
    exact StageType.eq_of_label rfl (fun d => congrFun hQP d)
  refine ⟨⟨nd.arity + 1 + j, s, u, P, hP, by rw [← hQ'P]; exact hu⟩, f, hfs, hfu,
    ⟨Fin.castAddEmb j (Fin.last nd.arity), ?_⟩, e', he's, ?_⟩
  · have hlast := congrArg (fun g : Fin (nd.arity + 1) ↪ M₁ => g (Fin.last nd.arity)) hs
    simpa only [Function.Embedding.trans_apply, snoc_apply_last] using hlast
  · rw [he'def, Function.Embedding.trans_assoc, hfu, he₂]

/-- The chart invariant is preserved by density on both sides. -/
theorem restrictedStepSupply_of_receiving (hcons₁ : R₁.IsExactParentConsistent) (hcov₁ :
    R₁.IsInitialSegmentCovering)
    (hFC₁ : FiniteCutReceiving R₁) (hcons₂ : R₂.IsExactParentConsistent)
    (hcov₂ : R₂.IsInitialSegmentCovering) (hFC₂ : FiniteCutReceiving R₂) {k : ℕ} {B₁ : Fin k ↪ M₁}
    {B₂ : Fin k ↪ M₂} (r₁ : RigidCore R₁ B₁) (r₂ : RigidCore R₂ B₂) :
    RestrictedCommonChartStepSupply (A₁ := R₁) (A₂ := R₂) (CoreChart B₁ B₂) := by
  intro nd hnd z
  rcases z with x | y
  · obtain ⟨next, emb, h₁, h₂, hx, hgood⟩ := exists_step_left_of_receiving hcons₁ hcov₁ hcons₂
      hFC₂ r₁ nd hnd x
    exact ⟨⟨⟨next, emb, h₁, h₂, fun _ hx' => (Sum.inl.inj hx') ▸ hx,
      fun _ hy => absurd hy Sum.inl_ne_inr⟩, hgood⟩⟩
  · obtain ⟨next, emb, h₁, h₂, hy, hgood⟩ :=
      exists_step_left_of_receiving hcons₂ hcov₂ hcons₁ hFC₁ r₂ (swapNode nd) (coreChart_swapNode
        hnd) y
    exact ⟨⟨⟨swapNode next, emb, h₂, h₁, fun _ hx => absurd hx Sum.inr_ne_inl,
      fun _ hy' => (Sum.inr.inj hy') ▸ hy⟩, coreChart_swapNode hgood⟩⟩

/-- **Root-preserving classification**: two countable models at the same stage with globally
rigid cores of the same finite type are isomorphic by an isomorphism carrying one core onto the
other coordinatewise. -/
theorem exists_iso_of_rigidCores_of_receiving [Countable M₁] [Countable M₂] [Nonempty M₁]
    [Nonempty M₂] (hcons₁ : R₁.IsExactParentConsistent) (hcov₁ : R₁.IsInitialSegmentCovering)
    (hFC₁ : FiniteCutReceiving R₁) (hcons₂ : R₂.IsExactParentConsistent)
    (hcov₂ : R₂.IsInitialSegmentCovering) (hFC₂ : FiniteCutReceiving R₂) {k : ℕ} {B₁ : Fin k ↪ M₁}
      {B₂ : Fin k ↪ M₂} {b : S α.1 k}
    (h₁ : R₁.eval B₁ = some b) (h₂ : R₂.eval B₂ = some b) (r₁ : RigidCore R₁ B₁)
    (r₂ : RigidCore R₂ B₂) : ∃ e : R₁.Iso R₂, ∀ i, e.1 (B₁ i) = B₂ i :=
  exists_iso_of_restrictedCommonChartStepSupply hcons₁ hcons₂ (CoreChart B₁ B₂)
    ⟨k, B₁, B₂, b, h₁, h₂⟩
    ⟨Function.Embedding.refl _, Function.Embedding.refl_trans _, Function.Embedding.refl_trans _⟩
    (restrictedStepSupply_of_receiving hcons₁ hcov₁ hFC₁ hcons₂ hcov₂ hFC₂ r₁ r₂)

/-- **Classification**: two countable models at the same stage with globally rigid cores of the
same finite type are isomorphic. -/
theorem nonempty_iso_of_rigidCores_of_receiving [Countable M₁] [Countable M₂] [Nonempty M₁]
    [Nonempty M₂] (hcons₁ : R₁.IsExactParentConsistent) (hcov₁ : R₁.IsInitialSegmentCovering)
    (hFC₁ : FiniteCutReceiving R₁) (hcons₂ : R₂.IsExactParentConsistent)
    (hcov₂ : R₂.IsInitialSegmentCovering) (hFC₂ : FiniteCutReceiving R₂) {k : ℕ} {B₁ : Fin k ↪ M₁}
      {B₂ : Fin k ↪ M₂} {b : S α.1 k}
    (h₁ : R₁.eval B₁ = some b) (h₂ : R₂.eval B₂ = some b) (r₁ : RigidCore R₁ B₁)
    (r₂ : RigidCore R₂ B₂) : Nonempty (R₁.Iso R₂) :=
  let ⟨e, _⟩ := exists_iso_of_rigidCores_of_receiving hcons₁ hcov₁ hFC₁ hcons₂ hcov₂ hFC₂ h₁ h₂ r₁
    r₂
  ⟨e⟩

/-- The classification with the core arities and types given up to `HEq`. -/
theorem nonempty_iso_of_rigidCores'_of_receiving [Countable M₁] [Countable M₂] [Nonempty M₁]
    [Nonempty M₂] (hcons₁ : R₁.IsExactParentConsistent) (hcov₁ : R₁.IsInitialSegmentCovering)
    (hFC₁ : FiniteCutReceiving R₁) (hcons₂ : R₂.IsExactParentConsistent)
    (hcov₂ : R₂.IsInitialSegmentCovering) (hFC₂ : FiniteCutReceiving R₂) {k₁ k₂ : ℕ} {B₁ : Fin k₁
      ↪ M₁} {B₂ : Fin k₂ ↪ M₂} {b₁ : S α.1 k₁}
    {b₂ : S α.1 k₂} (h₁ : R₁.eval B₁ = some b₁) (h₂ : R₂.eval B₂ = some b₂)
    (r₁ : RigidCore R₁ B₁) (r₂ : RigidCore R₂ B₂) (hk : k₁ = k₂) (hb : HEq b₁ b₂) :
    Nonempty (R₁.Iso R₂) := by
  subst hk
  obtain rfl := eq_of_heq hb
  exact nonempty_iso_of_rigidCores_of_receiving hcons₁ hcov₁ hFC₁ hcons₂ hcov₂ hFC₂ h₁ h₂ r₁ r₂

end Classification

end VaughtConjecture.Knight.TopSupportRigidCore

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.TwoPointSlots
section _Consolidated_020

/-! # Installing the slot family on the complete two-point plan

The singleton rows admit independent visible labels. Both slot controllers
are installed at the full grade-one index, with their directed cross-readings
unchanged; the required grade-two cell is mute. All occurrences remain distinct.
This is a first geometric installation, not an iteration or a higher-grade
request construction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.TwoPointSlots

open AmalgamationPlan Transform Value ExtOrd DonorSlotAssembly

abbrev scheme := BranchAvailability.scheme
abbrev Inventory := Occ Unit

noncomputable def source : Unit → ExtOrd := fun _ => SeparatedGradeOne.band 1

def embed : Inventory → Cell scheme
  | .inl none => 1
  | .inl (some _) => 0
  | .inr j => ⟨j.val + 2, by have h : j.val < 2 := j.isLt; change j.val + 2 < 5; omega⟩

def project (d : Cell scheme) : Inventory :=
  if d = 0 then old () else if d = 1 then fresh else
    controller (if d = 2 then 0 else 1)

theorem project_embed (d : Inventory) : project (embed d) = d := by
  rcases d with (_ | u) | j
  · rfl
  · cases u; rfl
  · fin_cases j <;> rfl

theorem embed_project (d : Cell scheme) (hd : d ≠ 4) : embed (project d) = d := by
  fin_cases d <;> simp_all [embed, project, old, fresh, controller]

theorem embed_ne_four (d : Inventory) : embed d ≠ 4 := by
  rcases d with (_ | u) | j
  · decide
  · cases u; decide
  · fin_cases j <;> decide

theorem embed_grade (d : Inventory) : scheme.grade (embed d) = 1 := by
  rcases d with (_ | u) | j
  · rfl
  · rfl
  · fin_cases j <;> rfl

theorem controller_cell (j : Fin 2) :
    scheme.cell (embed (controller j)) = (Finset.univ, 1) := by
  fin_cases j <;> rfl

theorem below_grade_one {c d : Cell scheme} (hc : c ≠ 4)
    (hd : GradedLe (scheme.cell d) (scheme.cell c)) : scheme.grade d = 1 := by
  have h : ∀ c d : Fin 5, c ≠ 4 → GradedLe (scheme.cell d) (scheme.cell c) →
      scheme.grade d = 1 := by unfold GradedLe; decide
  exact h c d hc hd

theorem grade_one_ne_four {d : Cell scheme} (hd : scheme.grade d = 1) : d ≠ 4 := by
  rintro rfl
  contradiction

theorem singleton_below (i : Fin 2) (d : Cell scheme)
    (hd : GradedLe (scheme.cell d) (scheme.cell (Fin.castAdd 3 i))) :
    d = Fin.castAdd 3 i := by
  have h : ∀ i : Fin 2, ∀ d : Fin 5,
      GradedLe (scheme.cell d) (scheme.cell (Fin.castAdd 3 i)) → d = Fin.castAdd 3 i := by
    unfold GradedLe; decide
  exact h i d hd

noncomputable def table (c d : Cell scheme) : ExtOrd :=
  if c = 4 then ⊥ else if c = 0 ∨ c = 1 then SlotControllerFamily.value 1
  else DonorSlotAssembly.row source (if c = 2 then 0 else 1) (project d)

noncomputable def rows : Semantics scheme where
  E c d := table c d.1
  orderly c d := by
    by_cases hc : c = 4
    · simp only [table, hc, ↓reduceIte, extVisibilityReplace_bot]
    have hg := below_grade_one hc d.2
    change table c d.1 = extVisibilityReplace (table c d.1) (scheme.grade d.1) (scheme.grade d.1)
    rw [hg]
    unfold table
    rw [ite_eq_right hc]
    split
    · exact (SlotControllerFamily.value_visible 1).symm
    · exact ((DonorSlotAssembly.rows_joint source _).1 _).symm

theorem row_controller (j : Fin 2) (d : scheme.below (scheme.cell (embed (controller j)))) :
    rows.E (embed (controller j)) d = DonorSlotAssembly.row source j (project d.1) := by
  fin_cases j <;> rfl

theorem coded : rows.IsCoded := by
  intro c d
  change IsCodedLabel _ (table c d.1)
  by_cases hc : c = 4
  · exact Or.inl (by simp only [table, hc, ↓reduceIte])
  have hg : scheme.grade c = 1 := below_grade_one hc (GradedLe.refl _)
  rw [hg]
  unfold table
  rw [ite_eq_right hc]
  split
  · exact SlotControllerFamily.value_coded 1
  · exact DonorSlotAssembly.row_coded source _ _

def extend (r : Inventory → ExtOrd) (d : Cell scheme) : ExtOrd :=
  if d = 4 then ⊥ else r (project d)

theorem extend_embed (r : Inventory → ExtOrd) (d : Inventory) : extend r (embed d) = r d := by
  simp only [extend, embed_ne_four d, ↓reduceIte, project_embed]

private theorem controller_locality {r : Inventory → ExtOrd} (hr : Joint source r) (j : Fin 2) :
    TransformsTo
      (fun d : scheme.below (scheme.cell (embed (controller j))) => scheme.grade d.1)
      (rows.E (embed (controller j)))
      (fun d => min (extend r d.1) (extend r (embed (controller j)))) := by
  have ht := (hr.2.1 j).reindex
    (fun d : scheme.below (scheme.cell (embed (controller j))) => project d.1)
  convert ht using 1
  · funext d
    exact below_grade_one (embed_ne_four _) d.2
  · funext d
    exact row_controller j d
  · funext d
    rw [extend_embed]
    have hd := grade_one_ne_four (below_grade_one (embed_ne_four (controller j)) d.2)
    simp only [extend, hd, ↓reduceIte, Function.comp_apply]

private theorem singleton_locality (i : Fin 2) (p : Cell scheme → ExtOrd)
    (hv : SelfVis 1 (p (Fin.castAdd 3 i))) :
    TransformsTo (fun d : scheme.below (scheme.cell (Fin.castAdd 3 i)) => scheme.grade d.1)
      (rows.E (Fin.castAdd 3 i)) (fun d => min (p d.1) (p (Fin.castAdd 3 i))) := by
  have he : ∀ d : scheme.below (scheme.cell (Fin.castAdd 3 i)),
      d.1 = Fin.castAdd 3 i := fun d => singleton_below i d.1 d.2
  have ht := SlotControllerFamily.transforms_of_table
    (fun _ : scheme.below (scheme.cell (Fin.castAdd 3 i)) => 1)
    (fun _ => p (Fin.castAdd 3 i)) (fun _ => hv)
    (fun _ h => False.elim (by omega)) (fun _ _ _ => le_rfl)
  convert ht using 1
  · funext d
    rw [he d]
    fin_cases i <;> rfl
  · funext d
    fin_cases i <;> rfl
  · funext d
    rw [he d, min_self]

/-- Joint row-layer lawfulness supplies every locality and every actual
availability request of the installed whole scheme. -/
theorem extend_respects {r : Inventory → ExtOrd} (hr : Joint source r) :
    RespectsSemantics rows (extend r) where
  orderly d := by
    by_cases hd : d = 4
    · simp only [extend, hd, ↓reduceIte, extVisibilityReplace_bot]
    have hg : scheme.grade d = 1 := below_grade_one hd (GradedLe.refl _)
    simpa only [extend, hd, ↓reduceIte, hg] using (hr.1 (project d)).symm
  locality c := by
    fin_cases c
    · exact singleton_locality 0 _ (hr.1 _)
    · exact singleton_locality 1 _ (hr.1 _)
    · exact controller_locality hr 0
    · exact controller_locality hr 1
    · change TransformsTo (fun d : scheme.below (scheme.cell 4) => scheme.grade d.1)
        (rows.E 4) (fun d => min (extend r d.1) ⊥)
      simpa only [min_bot_right] using
        (TransformsTo.to_bot (grade := fun d : scheme.below (scheme.cell 4) => scheme.grade d.1)
          (rows.E 4))
  availability d e hs hg := by
    have proper : ∀ d e : Cell scheme, e = 0 ∨ e = 1 ∨ e = 4 →
        scheme.scope d ⊆ scheme.scope e → scheme.grade d = scheme.grade e → d = e := by
      decide
    by_cases he : e = 0 ∨ e = 1 ∨ e = 4
    · exact ⟨e, rfl, (proper d e he hs hg) ▸ le_rfl⟩
    have hec : ∃ j : Fin 2, e = embed (controller j) := by
      fin_cases e <;> simp_all [embed, controller]
    obtain ⟨j, rfl⟩ := hec
    have hd : d ≠ 4 := grade_one_ne_four (hg.trans (embed_grade _))
    obtain ⟨k, hk⟩ := hr.2.2 (project d)
    refine ⟨embed (controller k), (controller_cell k).trans (controller_cell j).symm, ?_⟩
    rw [extend_embed]
    simpa only [extend, hd, ↓reduceIte] using hk

def low {j : ℕ} (hj : 1 ≤ j) (d : Inventory) : scheme.below (Finset.univ, j) :=
  ⟨embed d, Finset.subset_univ _, (embed_grade d).le.trans hj⟩

def under (j : Fin 2) (d : Inventory) : scheme.below (scheme.cell (embed (controller j))) :=
  ⟨embed d, by rw [controller_cell]; exact ⟨Finset.subset_univ _, (embed_grade d).le⟩⟩

/-- Every actual target-local ambient supplies the row-layer hypotheses;
it is not assumed to extend to a larger domain or to be a selected row. -/
theorem joint_of_respects {j : ℕ} (hj : 1 ≤ j)
    {q : scheme.below (Finset.univ, j) → ExtOrd}
    (hq : RespectsSemanticsBelow rows (Finset.univ, j) q) :
    Joint source (fun d => q (low hj d)) := by
  refine ⟨fun d => ?_, ?_, ?_⟩
  · simpa only [low, embed_grade] using (hq.orderly (low hj d)).symm
  · intro c
    have ht := (hq.locality (low hj (controller c))).reindex (under c)
    convert ht using 1
    · funext d; exact (embed_grade d).symm
    · funext d
      exact ((row_controller c (under c d)).trans
        (congrArg (DonorSlotAssembly.row source c) (project_embed d))).symm
    · rfl
  · intro d
    obtain ⟨e, he, hle⟩ := hq.availability (low hj d) (low hj (controller 0))
      (by change scheme.scope (embed d) ⊆ Finset.univ; exact Finset.subset_univ _)
      (embed_grade d)
    have hcases : ∀ e : Cell scheme, scheme.cell e = scheme.cell 2 →
        e = embed (controller (0 : Fin 2)) ∨ e = embed (controller (1 : Fin 2)) := by decide
    rcases hcases e.1 he with h | h
    · refine ⟨0, ?_⟩
      simpa only [show e = low hj (controller 0) from Subtype.ext h] using hle
    · refine ⟨1, ?_⟩
      simpa only [show e = low hj (controller 1) from Subtype.ext h] using hle

theorem mute_label {BJ : Finset (Fin 2) × ℕ} {q : scheme.below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow rows BJ q) (h : GradedLe (scheme.cell 4) BJ) :
    q ⟨4, h⟩ = ⊥ := by
  obtain ⟨g, σ, _, _, hb, _, _, hr⟩ := hq.locality ⟨4, h⟩
  have hh := hr ⟨4, GradedLe.refl _⟩
  change min (q ⟨4, h⟩) (q ⟨4, h⟩) = min (σ ⊥) (g 2) at hh
  simpa only [min_self, hb, min_bot_left] using hh

theorem full_recover {j : ℕ} (hj : 1 ≤ j)
    {q : scheme.below (Finset.univ, j) → ExtOrd}
    (hq : RespectsSemanticsBelow rows (Finset.univ, j) q) (d : scheme.below (Finset.univ, j)) :
    extend (fun e => q (low hj e)) d.1 = q d := by
  by_cases hd : d.1 = 4
  · rcases d with ⟨d, h⟩; dsimp only at hd; subst d
    simpa only [extend, ↓reduceIte] using (mute_label hq h).symm
  · simp only [extend, hd, ↓reduceIte]
    exact congrArg q (Subtype.ext (embed_project d.1 hd))

private theorem singleton_consistent (i : Fin 2) :
    RespectsSemanticsBelow rows (scheme.cell (Fin.castAdd 3 i))
      (rows.E (Fin.castAdd 3 i)) where
  orderly := rows.orderly _
  locality c := by
    have hc := singleton_below i c.1 c.2
    rcases c with ⟨c, h⟩
    dsimp only at hc
    subst c
    convert TransformsTo.refl (grade := fun d : scheme.below (scheme.cell (Fin.castAdd 3 i)) =>
      scheme.grade d.1) (rows.E (Fin.castAdd 3 i)) using 1
    funext d
    fin_cases i <;> exact min_self _
  availability d e _ _ := by
    refine ⟨e, rfl, ?_⟩
    fin_cases i <;> exact le_rfl

private theorem controller_consistent (j : Fin 2) :
    RespectsSemanticsBelow rows (scheme.cell (embed (controller j)))
      (rows.E (embed (controller j))) := by
  have hr := (extend_respects (DonorSlotAssembly.rows_joint source j)).toBelow
    (scheme.cell (embed (controller j)))
  convert hr using 1
  funext d
  rw [row_controller]
  have hd := grade_one_ne_four (below_grade_one (embed_ne_four (controller j)) d.2)
  exact (ite_eq_right hd).symm

/-- Consistency is proved on the actual complete lower domains, not merely
on the four-cell grade-one row layer. -/
theorem consistent : rows.IsConsistent := by
  intro c
  fin_cases c
  · exact singleton_consistent 0
  · exact singleton_consistent 1
  · exact controller_consistent 0
  · exact controller_consistent 1
  · refine ⟨rows.orderly 4, ?_, ?_⟩
    · intro d
      change TransformsTo (fun e : scheme.below (scheme.cell d.1) => scheme.grade e.1)
        (rows.E d.1) (fun _ => min ⊥ ⊥)
      simpa only [min_self] using
        (TransformsTo.to_bot (grade := fun e : scheme.below (scheme.cell d.1) => scheme.grade e.1)
          (rows.E d.1))
    · intro d e _ _
      exact ⟨e, rfl, le_rfl⟩

/-- Arbitrary independent singleton prescriptions have a simultaneous
whole-scheme section; a dominating serving label may also be prescribed. -/
theorem sections {u v U : ExtOrd} (hu : SelfVis 1 u) (hv : SelfVis 1 v)
    (hU : SelfVis 1 U) (huU : u ≤ U) (hvU : v ≤ U) :
    ∃ r : Cell scheme → ExtOrd, RespectsSemantics rows r ∧ r 0 = u ∧ r 1 = v ∧
      ∃ j : Fin 2, r (embed (controller j)) = U := by
  obtain ⟨r, hr, h0, h1, j, hUj⟩ := DonorSlotAssembly.exists_section
    (E := source) (p := fun _ : Unit => u) (fun _ => hu) hv hU (fun _ _ _ => le_rfl)
    (fun _ h => False.elim (ofOrd_ne_bot _ h)) (fun _ => huU) hvU
  refine ⟨extend r, extend_respects hr, ?_, ?_, j, ?_⟩
  · exact h0 ()
  · exact h1
  · simpa only [extend_embed] using hUj

/-- The two singleton faces can be prescribed simultaneously while retaining
every actual target-local ambient cap, including the two auxiliary controllers.
The target grade is arbitrary above one; no whole-ambient completion is used. -/
theorem simultaneous_lift {j : ℕ} (hj : 1 ≤ j)
    {q : scheme.below (Finset.univ, j) → ExtOrd} {u v γ : ExtOrd}
    (hq : RespectsSemanticsBelow rows (Finset.univ, j) q)
    (hu : SelfVis 1 u) (hv : SelfVis 1 v) (hγ : SelfVis 1 γ)
    (h0 : min (q (low hj (old ()))) γ = min u γ)
    (h1 : min (q (low hj fresh)) γ = min v γ) :
    ∃ r : Cell scheme → ExtOrd, RespectsSemantics rows r ∧ r 0 = u ∧ r 1 = v ∧
      ∀ d : scheme.below (Finset.univ, j), min (r d.1) γ = min (q d) γ := by
  obtain ⟨r, hr, hcap, hpres⟩ := SlotCappedLifting.lift
    (joint_of_respects hj hq) (p := fun _ : Unit => u) (fun _ => hu) hv hγ
    (fun _ _ _ => le_rfl) (fun _ h => False.elim (ofOrd_ne_bot _ h)) (by
      rintro (_ | d)
      · exact h1
      · exact h0)
  refine ⟨extend r, extend_respects hr, hpres (some ()), hpres none, ?_⟩
  intro d
  rw [← full_recover hj hq d]
  by_cases hd : d.1 = 4
  · simp only [extend, hd, ↓reduceIte]
  · simpa only [extend, hd, ↓reduceIte] using hcap (project d.1)

private theorem singleton_lift (i : Fin 2) {j : ℕ} (hj : 1 ≤ j)
    (h : GradedLe (scheme.cell (Fin.castAdd 3 i)) (Finset.univ, j))
    (p : scheme.below (scheme.cell (Fin.castAdd 3 i)) → ExtOrd)
    (q : scheme.below (Finset.univ, j) → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow rows (scheme.cell (Fin.castAdd 3 i)) p)
    (hq : RespectsSemanticsBelow rows (Finset.univ, j) q) (hγ : SelfVis j γ)
    (hag : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ r, RespectsSemanticsBelow rows (Finset.univ, j) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      (∀ d, r (CellScheme.below.mono h d) = p d) := by
  let o : scheme.below (scheme.cell (Fin.castAdd 3 i)) :=
    ⟨Fin.castAdd 3 i, GradedLe.refl _⟩
  have hv : SelfVis 1 (p o) := by
    have hh := (hp.orderly o).symm
    fin_cases i <;> exact hh
  let u := if i = 0 then p o else q (low hj (old ()))
  let v := if i = 1 then p o else q (low hj fresh)
  have hu : SelfVis 1 u := by
    unfold u
    split
    · exact hv
    · exact (hq.orderly (low hj (old ()))).symm
  have hv' : SelfVis 1 v := by
    unfold v
    split
    · exact hv
    · exact (hq.orderly (low hj fresh)).symm
  have h0 : min (q (low hj (old ()))) γ = min u γ := by
    fin_cases i
    · exact hag o
    · rfl
  have h1 : min (q (low hj fresh)) γ = min v γ := by
    fin_cases i
    · rfl
    · exact hag o
  obtain ⟨r, hr, hr0, hr1, hcap⟩ := simultaneous_lift hj hq hu hv' (hγ.mono hj) h0 h1
  refine ⟨fun d => r d.1, hr.toBelow _, hcap, ?_⟩
  intro d
  have hd : d = o := Subtype.ext (singleton_below i d.1 d.2)
  subst d
  fin_cases i
  · exact hr0
  · exact hr1

/-- Exhaustive unrestricted bountifulness of the installed scheme. There
are four singleton-to-full pairs and one full-scope grade-change pair. -/
theorem bountiful : rows.IsBountiful := by
  intro CI BJ hCI hBJ h hne p q γ hp hq hγ hag
  have pairs : ∀ CI ∈ Plan.gradedPlan scheme.plan, ∀ BJ ∈ Plan.gradedPlan scheme.plan,
      GradedLe CI BJ → CI ≠ BJ →
      (CI = scheme.cell 0 ∧ (BJ = scheme.cell 2 ∨ BJ = scheme.cell 4)) ∨
      (CI = scheme.cell 1 ∧ (BJ = scheme.cell 2 ∨ BJ = scheme.cell 4)) ∨
      (CI = scheme.cell 2 ∧ BJ = scheme.cell 4) := by
    unfold GradedLe; decide
  rcases pairs CI hCI BJ hBJ h hne with
    ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl⟩
  · exact singleton_lift 0 (by decide) h p q γ hp hq hγ hag
  · exact singleton_lift 0 (by decide) h p q γ hp hq hγ hag
  · exact singleton_lift 1 (by decide) h p q γ hp hq hγ hag
  · exact singleton_lift 1 (by decide) h p q γ hp hq hγ hag
  · exact bountiful_full_scope rows h p q γ hp hq hγ hag

/-- A complete coded legal domain, with actual two-point geometry and no
remaining lifting hypotheses. Higher-grade nonbottom requests are not served. -/
noncomputable def domain : SemScheme 2 :=
  ⟨scheme, rows, coded, consistent, bountiful, BranchAvailability.complete⟩

def face (i : Fin 2) : Fin 1 ↪ Fin 2 :=
  ⟨fun _ => i, fun _ _ _ => Subsingleton.elim _ _⟩

theorem face_visible (i : Fin 2) : Finset.univ.image (face i) ∈ scheme.plan := by
  fin_cases i <;> decide

theorem face_cell (i : Fin 2) (c : Cell (scheme.restrictFace (face i) (face_visible i))) :
    CellScheme.restrictFace.toCell scheme (face i) (face_visible i) c = Fin.castAdd 3 i := by
  have hs := CellScheme.restrictFace.scope_toCell_subset scheme (face i) (face_visible i) c
  have ht : ∀ i : Fin 2, ∀ d : Cell scheme,
      scheme.scope d ⊆ Finset.univ.image (face i) → d = Fin.castAdd 3 i := by decide
  exact ht i _ hs

/-- Both ordered singleton domains are literally the original non-mute
singleton faces. Only the two full controller rows have been replaced. -/
theorem faces_preserved (i : Fin 2) :
    domain.restrictFace (face i) (face_visible i) =
      BranchAvailability.domain.restrictFace (face i) (face_visible i) := by
  refine SemScheme.ext rfl ?_
  apply heq_of_eq
  apply Semantics.ext
  funext c d
  change rows.E (CellScheme.restrictFace.toCell scheme (face i) (face_visible i) c) _ =
    BranchAvailability.rows.E
      (CellScheme.restrictFace.toCell scheme (face i) (face_visible i) c) _
  have hrow : ∀ c : Cell scheme, c = 0 ∨ c = 1 →
      ∀ d : scheme.below (scheme.cell c), rows.E c d = BranchAvailability.rows.E c d := by
    rintro c (rfl | rfl) d <;>
      change SlotControllerFamily.value 1 = BranchAvailability.source 1 <;>
      simp [SlotControllerFamily.value, SeparatedGradeOne.band, BranchAvailability.source]
  apply hrow
  have hi : Fin.castAdd 3 i = 0 ∨ Fin.castAdd 3 i = 1 := by fin_cases i <;> simp
  exact hi.imp (fun h => (face_cell i c).trans h) (fun h => (face_cell i c).trans h)

/-- Actual lower-domain sections, not just two scalar readings, amalgamate
without an equality or order condition between the prescribed faces. -/
theorem amalgamate (p : scheme.below (scheme.cell 0) → ExtOrd)
    (q : scheme.below (scheme.cell 1) → ExtOrd)
    (hp : RespectsSemanticsBelow rows (scheme.cell 0) p)
    (hq : RespectsSemanticsBelow rows (scheme.cell 1) q) :
    ∃ r : Cell scheme → ExtOrd, RespectsSemantics rows r ∧
      (∀ d, r d.1 = p d) ∧ (∀ d, r d.1 = q d) := by
  let a : scheme.below (scheme.cell 0) := ⟨0, GradedLe.refl _⟩
  let b : scheme.below (scheme.cell 1) := ⟨1, GradedLe.refl _⟩
  obtain ⟨r, hr, h0, h1, _⟩ := sections (hp.orderly a).symm (hq.orderly b).symm
    (selfVis_max (hp.orderly a).symm (hq.orderly b).symm)
    (le_max_left _ _) (le_max_right _ _)
  refine ⟨r, hr, ?_, ?_⟩
  · intro d
    have hd : d = a := Subtype.ext (singleton_below 0 d.1 d.2)
    subst d
    exact h0
  · intro d
    have hd : d = b := Subtype.ext (singleton_below 1 d.1 d.2)
    subst d
    exact h1

private theorem row_nonbottom (d : Inventory) : DonorSlotAssembly.row source 0 d ≠ ⊥ := by
  rcases d with (_ | u) | j
  · rw [show Sum.inl (none : Option Unit) = fresh from rfl, fresh_reading]
    exact ofOrd_ne_bot _
  · rw [show Sum.inl (some u) = old u from rfl, old_reading]
    exact fun h => ofOrd_ne_bot _ ((FreshSourceSlots.oldSource_bot_iff source u).mp h)
  · change SlotControllerFamily.value (SlotControllerFamily.cross 0 j) ≠ ⊥
    rw [SlotControllerFamily.value,
      ite_eq_right (Nat.ne_of_gt (SlotControllerFamily.cross_pos 0 j))]
    exact ofOrd_ne_bot _

theorem constant_ambient {v : ExtOrd} (hv : SelfVis 1 v) :
    RespectsSemantics rows (extend (fun _ => v)) := by
  apply extend_respects
  apply ordered_joint source 0
  · exact fun _ => hv
  · exact fun d h => False.elim (row_nonbottom d h)
  · exact fun _ _ _ => le_rfl

private theorem nat_visible (n : ℕ) (hn : 1 ≤ n) : SelfVis 1 (ofOrd (n : Ordinal)) := by
  rwa [selfVis_ofOrd_iff, finitePart_natCast]

/-- The old and fresh labels rise independently above the original cap 2,
while every controller cap in the actual grade-two target stays unchanged. -/
theorem positive_cap_regression :
    ∃ r : Cell scheme → ExtOrd, RespectsSemantics rows r ∧
      r 0 = ofOrd 3 ∧ r 1 = ofOrd 4 ∧
      (∀ d, min (r d) (ofOrd 2) = min (extend (fun _ => ofOrd 2) d) (ofOrd 2)) := by
  have ha := (constant_ambient (nat_visible 2 (by decide))).toBelow (Finset.univ, 2)
  obtain ⟨r, hr, h0, h1, hcap⟩ := simultaneous_lift (by decide : 1 ≤ 2) ha
    (nat_visible 3 (by decide)) (nat_visible 4 (by decide)) (nat_visible 2 (by decide))
    (by exact (min_self _).trans (min_eq_right (ofOrd_le_ofOrd.mpr
      (Nat.cast_le.mpr (by decide : (2 : ℕ) ≤ 3)))).symm)
    (by exact (min_self _).trans (min_eq_right (ofOrd_le_ofOrd.mpr
      (Nat.cast_le.mpr (by decide : (2 : ℕ) ≤ 4)))).symm)
  refine ⟨r, hr, h0, h1, fun d => ?_⟩
  have hd : GradedLe (scheme.cell d) (Finset.univ, 2) := by
    have hh : ∀ d : Cell scheme, GradedLe (scheme.cell d) (Finset.univ, 2) := by
      unfold GradedLe; decide
    exact hh d
  exact hcap ⟨d, hd⟩

/-- Literal endpoints remain independent on the installed complete scheme. -/
theorem bottom_top_section :
    ∃ r : Cell scheme → ExtOrd, RespectsSemantics rows r ∧ r 0 = ⊥ ∧ r 1 = ⊤ := by
  obtain ⟨r, hr, h0, h1, _⟩ := sections (selfVis_bot 1) (extVisibilityReplace_top 1 1)
    (extVisibilityReplace_top 1 1) bot_le le_rfl
  exact ⟨r, hr, h0, h1⟩

theorem top_bottom_section :
    ∃ r : Cell scheme → ExtOrd, RespectsSemantics rows r ∧ r 0 = ⊤ ∧ r 1 = ⊥ := by
  obtain ⟨r, hr, h0, h1, _⟩ := sections (extVisibilityReplace_top 1 1) (selfVis_bot 1)
    (extVisibilityReplace_top 1 1) le_rfl bot_le
  exact ⟨r, hr, h0, h1⟩

/-- The output does not satisfy the unique-full-donor hypothesis of the
earlier generic source-refinement theorem. This is not a failure of lifting. -/
theorem no_unique_full_donor (o : Cell scheme)
    (ho : scheme.cell o = (Finset.univ, 1)) : ¬ DonorSourceRefinement.UniqueAt o := by
  have hc : ∀ o : Cell scheme, scheme.cell o = (Finset.univ, 1) → o = 2 ∨ o = 3 := by decide
  rcases hc o ho with rfl | rfl
  · intro h
    have hh := h ⟨3, by unfold GradedLe; decide⟩ rfl
    exact (by decide : (3 : Fin 5) ≠ 2) hh
  · intro h
    have hh := h ⟨2, by unfold GradedLe; decide⟩ rfl
    exact (by decide : (2 : Fin 5) ≠ 3) hh

/-- No one scalar source order accommodates all lawful output labellings:
the two independent singleton labels can occur in either strict order.
Iteration therefore cannot freeze this output into one old source profile. -/
theorem no_common_source_order :
    ¬ ∃ E : Cell scheme → ExtOrd, ∀ p : Cell scheme → ExtOrd,
      RespectsSemantics rows p → ∀ d e, E d ≤ E e → p d ≤ p e := by
  rintro ⟨E, hE⟩
  rcases le_total (E 0) (E 1) with h | h
  · obtain ⟨p, hp, h0, h1⟩ := top_bottom_section
    have hh := hE p hp 0 1 h
    rw [h0, h1] at hh
    exact (not_le_of_gt (bot_lt_top : (⊥ : ExtOrd) < ⊤)) hh
  · obtain ⟨p, hp, h0, h1⟩ := bottom_top_section
    have hh := hE p hp 1 0 h
    rw [h0, h1] at hh
    exact (not_le_of_gt (bot_lt_top : (⊥ : ExtOrd) < ⊤)) hh

end VaughtConjecture.Knight.TwoPointSlots

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.ThreePointSlotBoundary
section _Consolidated_021

/-! # Literal two-point faces of the next three-point boundary

The nine occurrences are three singletons, two controllers on each of the
faces `{0,1}` and `{1,2}`, and one mute cell on each face. Both faces are the
actual complete bountiful two-point domain, not a single source profile.

This module supplies simultaneous proper-face sections and original-cap
retuning, retaining every controller occurrence. Full-scope rows and a legal
three-point extension are not supplied by this boundary predicate.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ThreePointSlotBoundary

open Transform Value ExtOrd

def left : Fin 5 → Fin 9 := ![0, 1, 3, 4, 7]
def right : Fin 5 → Fin 9 := ![1, 2, 5, 6, 8]

theorem left_injective : Function.Injective left := by decide
theorem right_injective : Function.Injective right := by decide

/-- Only the shared singleton is identified; the four controllers remain distinct. -/
theorem overlap (d e : Fin 5) : left d = right e ↔ d = 1 ∧ e = 0 := by
  fin_cases d <;> fin_cases e <;> decide

theorem covered (d : Fin 9) : (∃ e, left e = d) ∨ ∃ e, right e = d := by
  fin_cases d <;> decide

def Lawful (p : Fin 9 → ExtOrd) : Prop :=
  RespectsSemantics TwoPointSlots.rows (p ∘ left) ∧
  RespectsSemantics TwoPointSlots.rows (p ∘ right)

theorem Lawful.visible {p : Fin 9 → ExtOrd} (hp : Lawful p) (d : Fin 9) :
    SelfVis 1 (p d) := by
  have hg : ∀ e : Fin 5, 1 ≤ TwoPointSlots.scheme.grade e := by decide
  rcases covered d with ⟨e, rfl⟩ | ⟨e, rfl⟩
  · exact selfVis_mono (hp.1.orderly e).symm (hg e)
  · exact selfVis_mono (hp.2.orderly e).symm (hg e)

def join (p q : Fin 5 → ExtOrd) : Fin 9 → ExtOrd :=
  ![p 0, p 1, q 1, p 2, p 3, q 2, q 3, p 4, q 4]

theorem join_left (p q : Fin 5 → ExtOrd) (d : Fin 5) : join p q (left d) = p d := by
  fin_cases d <;> rfl

theorem join_right {p q : Fin 5 → ExtOrd} (h : p 1 = q 0) (d : Fin 5) :
    join p q (right d) = q d := by
  fin_cases d
  · exact h
  all_goals rfl

theorem join_lawful {p q : Fin 5 → ExtOrd}
    (hp : RespectsSemantics TwoPointSlots.rows p)
    (hq : RespectsSemantics TwoPointSlots.rows q) (h : p 1 = q 0) : Lawful (join p q) := by
  constructor
  · have he : join p q ∘ left = p := funext (join_left p q)
    rwa [he]
  · have he : join p q ∘ right = q := funext (join_right h)
    rwa [he]

/-- Simultaneous lawful faces require exactly their literal overlap equality.
All auxiliary labels on both faces are part of the prescription. -/
theorem section_iff {p q : Fin 5 → ExtOrd}
    (hp : RespectsSemantics TwoPointSlots.rows p)
    (hq : RespectsSemantics TwoPointSlots.rows q) :
    (∃ r, Lawful r ∧ (∀ d, r (left d) = p d) ∧ (∀ d, r (right d) = q d)) ↔
      p 1 = q 0 := by
  constructor
  · rintro ⟨r, _, hl, hr⟩
    exact (hl 1).symm.trans (hr 0)
  · intro h
    exact ⟨join p q, join_lawful hp hq h, join_left p q, join_right h⟩

/-- A whole lawful left face extends with an arbitrary independent third
singleton. Neither of the left face's controller choices is changed. -/
theorem extend_face {p : Fin 5 → ExtOrd} (hp : RespectsSemantics TwoPointSlots.rows p)
    {v : ExtOrd} (hv : SelfVis 1 v) :
    ∃ r, Lawful r ∧ (∀ d, r (left d) = p d) ∧ r 2 = v := by
  have hu : SelfVis 1 (p 1) := (hp.orderly 1).symm
  obtain ⟨q, hq, h0, h1, _⟩ := TwoPointSlots.sections hu hv
    (selfVis_max hu hv) (le_max_left _ _) (le_max_right _ _)
  exact ⟨join p q, join_lawful hp hq h0.symm, join_left p q, h1⟩

/-- Simultaneously retune the left face and third singleton against an
arbitrary lawful boundary ambient. Every right-face auxiliary retains its
original capped value; the ambient is not assumed to have a full extension. -/
theorem capped_extend_face {a : Fin 9 → ExtOrd} (ha : Lawful a)
    {p : Fin 5 → ExtOrd} (hp : RespectsSemantics TwoPointSlots.rows p)
    {v γ : ExtOrd} (hv : SelfVis 1 v) (hγ : SelfVis 1 γ)
    (hl : ∀ d, min (p d) γ = min (a (left d)) γ)
    (hvag : min v γ = min (a 2) γ) :
    ∃ r, Lawful r ∧ (∀ d, r (left d) = p d) ∧ r 2 = v ∧
      ∀ d, min (r d) γ = min (a d) γ := by
  have hu : SelfVis 1 (p 1) := (hp.orderly 1).symm
  obtain ⟨q, hq, h0, h1, hc⟩ := TwoPointSlots.simultaneous_lift
    (by decide : 1 ≤ 2) (ha.2.toBelow (Finset.univ, 2)) hu hv hγ
    (by simpa [TwoPointSlots.low, TwoPointSlots.embed, DonorSlotAssembly.old,
      right, left, Function.comp_def] using (hl 1).symm)
    (by simpa [TwoPointSlots.low, TwoPointSlots.embed, DonorSlotAssembly.fresh,
      right, Function.comp_def] using hvag.symm)
  refine ⟨join p q, join_lawful hp hq h0.symm, join_left p q, h1, ?_⟩
  intro d
  rcases covered d with ⟨e, rfl⟩ | ⟨e, rfl⟩
  · rw [join_left]
    exact hl e
  · rw [join_right h0.symm]
    have he : GradedLe (TwoPointSlots.scheme.cell e) (Finset.univ, 2) := by
      have hh : ∀ e : Fin 5,
          GradedLe (TwoPointSlots.scheme.cell e) (Finset.univ, 2) := by
        unfold GradedLe
        decide
      exact hh e
    exact hc ⟨e, he⟩

end VaughtConjecture.Knight.ThreePointSlotBoundary

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.ThreePointSlotProfiles
section _Consolidated_022

/-! # A finite controller family covering every lawful three-point boundary

Profiles code all nine proper-face occurrences, including the two mute zeros,
and are normalized by occurrence rank rather than allowing arbitrary code gaps.
Every lawful boundary has an order- and bottom-preserving profile in this
fixed finite family, and therefore a whole joint row-layer section. No old
source order is chosen uniformly across inputs. Normalization here supplies
sections, not original-cap lifting for the new full-scope controllers.

This is a row-family construction. The two mute coordinates are zero
coordinates in the grade-one layer; an actual full-scope scheme and its
higher-grade lower domains still have to be installed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ThreePointSlotProfiles

open Transform Value ExtOrd SlotControllerFamily ThreePointSlotBoundary

/-- In this particular two-point domain, a bottom-preserving change of the
finite output order preserves respect. The witness is reconstructed directly
from the selected source table, not by composing faithful transformations. -/
theorem respects_of_order {p q : Fin 5 → ExtOrd}
    (hp : RespectsSemantics TwoPointSlots.rows p)
    (hv : ∀ d, SelfVis 1 (q d)) (hb : ∀ d, p d = ⊥ → q d = ⊥)
    (hm : ∀ d e, p d ≤ p e → q d ≤ q e) : RespectsSemantics TwoPointSlots.rows q := by
  have hj := TwoPointSlots.joint_of_respects (by decide : 1 ≤ 2)
    (hp.toBelow (Finset.univ, 2))
  obtain ⟨c, f, hf, h0, _, he⟩ := hj.exists_shape
  change ∀ d, p (TwoPointSlots.embed d) =
    f (SlotControllerFamily.index c (DonorSlotAssembly.position TwoPointSlots.source d)) at he
  have hjq : DonorSlotAssembly.Joint TwoPointSlots.source
      (fun d => q (TwoPointSlots.embed d)) := by
    apply DonorSlotAssembly.ordered_joint TwoPointSlots.source c
    · exact fun d => hv _
    · intro d hd
      apply hb
      have hz : SlotControllerFamily.index c
          (DonorSlotAssembly.position TwoPointSlots.source d) = 0 := by
        have hh := (value_le_iff _ 0).mp (le_of_eq hd)
        exact Nat.eq_zero_of_le_zero hh
      rw [he d, hz, h0]
    · intro d e hde
      have hi := (value_le_iff _ _).mp hde
      apply hm
      rw [he d, he e]
      exact hf hi
  have hq := TwoPointSlots.extend_respects hjq
  have hext : TwoPointSlots.extend (fun d => q (TwoPointSlots.embed d)) = q := by
    funext d
    by_cases hd : d = 4
    · subst d
      change ⊥ = q 4
      apply (hb 4 ?_).symm
      exact TwoPointSlots.mute_label (hp.toBelow (Finset.univ, 2)) (by
        unfold GradedLe
        decide)
    · simp only [TwoPointSlots.extend, hd, ↓reduceIte, TwoPointSlots.embed_project d hd]
  rwa [hext] at hq

theorem lawful_of_order {p q : Fin 9 → ExtOrd} (hp : Lawful p)
    (hv : ∀ d, SelfVis 1 (q d)) (hb : ∀ d, p d = ⊥ → q d = ⊥)
    (hm : ∀ d e, p d ≤ p e → q d ≤ q e) : Lawful q := by
  constructor
  · exact respects_of_order hp.1 (fun d => hv _) (fun d => hb _) (fun d e => hm _ _)
  · exact respects_of_order hp.2 (fun d => hv _) (fun d => hb _) (fun d e => hm _ _)

open Classical in
noncomputable def code (p : Fin 9 → ExtOrd) (d : Fin 9) : ℕ :=
  if p d = ⊥ then 0 else FreshSourceSlots.rank p d + 1

theorem code_le (p : Fin 9 → ExtOrd) (d : Fin 9) : code p d ≤ 9 := by
  classical
  have hr := FreshSourceSlots.rank_lt_card p d
  simp only [Fintype.card_fin] at hr
  unfold code
  split_ifs <;> omega

theorem code_zero (p : Fin 9 → ExtOrd) (d : Fin 9) : code p d = 0 ↔ p d = ⊥ := by
  classical
  simp [code]

theorem code_order (p : Fin 9 → ExtOrd) (d e : Fin 9) :
    code p d ≤ code p e ↔ p d ≤ p e := by
  classical
  by_cases hd : p d = ⊥
  · simp [code, hd]
  by_cases he : p e = ⊥
  · simp [code, hd, he]
  simp only [code, hd, he, ↓reduceIte, Nat.add_le_add_iff_right]
  exact FreshSourceSlots.rank_le_iff p d e

theorem encoded_lawful {p : Fin 9 → ExtOrd} (hp : Lawful p) :
    Lawful (fun d => value (code p d)) := by
  apply lawful_of_order hp
  · exact fun d => value_visible _
  · intro d hd
    rw [(code_zero p d).mpr hd]
    rfl
  · intro d e hde
    exact value_mono ((code_order p d e).mpr hde)

theorem value_code_bot (p : Fin 9 → ExtOrd) (d : Fin 9) :
    value (code p d) = ⊥ ↔ p d = ⊥ := by
  rw [← le_bot_iff, show (⊥ : ExtOrd) = value 0 from rfl, value_le_iff,
    Nat.le_zero, code_zero]
  rfl

theorem rank_encoded (p : Fin 9 → ExtOrd) (d : Fin 9) :
    FreshSourceSlots.rank (fun e => value (code p e)) d = FreshSourceSlots.rank p d := by
  classical
  unfold FreshSourceSlots.rank
  congr 1
  ext e
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, lt_iff_not_ge,
    value_le_iff, code_order]

theorem code_idempotent (p : Fin 9 → ExtOrd) (d : Fin 9) :
    code (fun e => value (code p e)) d = code p d := by
  classical
  change (if value (code p d) = ⊥ then 0 else
    FreshSourceSlots.rank (fun e => value (code p e)) d + 1) = code p d
  simp only [value_code_bot, rank_encoded]
  rfl

/-- This family is fixed before prescribing any boundary labels. The rank
condition excludes extraneous gaps, without assuming a common source order. -/
def Profile := {p : Fin 9 → Fin 10 // Lawful (fun d => value (p d).val) ∧
  ∀ d, code (fun e => value (p e).val) d = (p d).val}

instance : Finite Profile := by unfold Profile; infer_instance

def profile (q : Profile) (d : Fin 9) : ℕ := (q.val d).val

theorem profile_bound (q : Profile) (d : Fin 9) : profile q d ≤ 9 :=
  Nat.le_of_lt_succ (q.val d).isLt

noncomputable def encode {p : Fin 9 → ExtOrd} (hp : Lawful p) : Profile :=
  ⟨fun d => ⟨code p d, Nat.lt_succ_of_le (code_le p d)⟩,
    encoded_lawful hp, code_idempotent p⟩

theorem encoding_transforms {p : Fin 9 → ExtOrd} (hp : Lawful p) :
    TransformsTo (fun _ : Fin 9 => 1) (fun d => value (profile (encode hp) d)) p := by
  apply transforms_of_table
  · exact hp.visible
  · intro d hd
    exact (code_zero p d).mp hd
  · intro d e hde
    exact (code_order p d e).mp hde

/-- Every actual proper-face input extends over all full-index profile
controllers at once. The two proper faces, including all four old controller
labels and both mute zeros, are retained literally. -/
theorem boundary_section {p : Fin 9 → ExtOrd} (hp : Lawful p) :
    ∃ r : Fin 9 ⊕ Profile → ExtOrd,
      FiniteProfileControllers.Joint 9 profile r ∧ (∀ d, r (.inl d) = p d) :=
  FiniteProfileControllers.section_of_transform profile_bound (encode hp)
    (encoding_transforms hp)

/-- Each controller's old restriction is lawful on both literal faces, and
all new/new localities hold at the row's actual controller readings. -/
theorem profile_consistency (q : Profile) :
    Lawful (fun d => FiniteProfileControllers.row 9 profile q (.inl d)) ∧
      FiniteProfileControllers.Joint 9 profile (FiniteProfileControllers.row 9 profile q) :=
  ⟨q.property.1, FiniteProfileControllers.rows_joint profile_bound q⟩

/-- No additional proper-face localities have been hidden in a hypothesis:
every joint labelling of this family restricts to two lawful literal faces. -/
theorem joint_lawful_boundary {r : Fin 9 ⊕ Profile → ExtOrd}
    (hr : FiniteProfileControllers.Joint 9 profile r) : Lawful (fun d => r (.inl d)) := by
  obtain ⟨q₀, _⟩ := hr.2.2 (.inl 0)
  let : Nonempty Profile := ⟨q₀⟩
  obtain ⟨q, f, hf, h0, _, he⟩ := hr.exists_shape
  apply lawful_of_order q.property.1
  · exact fun d => hr.1 _
  · intro d hd
    have hz : profile q d = 0 := Nat.eq_zero_of_le_zero ((value_le_iff _ 0).mp (le_of_eq hd))
    rw [he]
    change f (profile q d) = ⊥
    rw [hz, h0]
  · intro d e hde
    rw [he, he]
    exact hf ((value_le_iff _ _).mp hde)

/-- Exact section supply for the whole proper boundary, including all old
auxiliaries. This is not capped lifting against full-controller ambients. -/
theorem boundary_section_iff (p : Fin 9 → ExtOrd) :
    (∃ r : Fin 9 ⊕ Profile → ExtOrd,
      FiniteProfileControllers.Joint 9 profile r ∧ (∀ d, r (.inl d) = p d)) ↔ Lawful p := by
  refine ⟨?_, boundary_section⟩
  rintro ⟨r, hr, he⟩
  have hp := joint_lawful_boundary hr
  have hh : (fun d => r (.inl d)) = p := funext he
  rwa [hh] at hp

/-- A second extension step at the row-family level: retain the entire
previous two-point labelling, including both competing controllers, and
prescribe the third singleton independently. No unique-donor input is used. -/
theorem next_section {p : Fin 5 → ExtOrd} (hp : RespectsSemantics TwoPointSlots.rows p)
    {v : ExtOrd} (hv : SelfVis 1 v) :
    ∃ r : Fin 9 ⊕ Profile → ExtOrd, FiniteProfileControllers.Joint 9 profile r ∧
      Lawful (fun d => r (.inl d)) ∧
      (∀ d, r (.inl (left d)) = p d) ∧ r (.inl 2) = v := by
  obtain ⟨b, hb, hl, hvb⟩ := extend_face hp hv
  obtain ⟨r, hr, he⟩ := boundary_section hb
  exact ⟨r, hr, joint_lawful_boundary hr, fun d => (he _).trans (hl d),
    (he _).trans hvb⟩

/-- Regression: even this next boundary has no common scalar source order
that accommodates all lawful inputs. The family really retains branching. -/
theorem no_common_boundary_order :
    ¬ ∃ E : Fin 9 → ExtOrd, ∀ p : Fin 9 → ExtOrd,
      Lawful p → ∀ d e, E d ≤ E e → p d ≤ p e := by
  rintro ⟨E, hE⟩
  apply TwoPointSlots.no_common_source_order
  refine ⟨E ∘ left, ?_⟩
  intro p hp d e hde
  obtain ⟨r, hr, hl, _⟩ := extend_face hp (selfVis_bot 1)
  have hh := hE r hr (left d) (left e) hde
  rwa [hl d, hl e] at hh

end VaughtConjecture.Knight.ThreePointSlotProfiles

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.TwoPointSlotPatterns
section _Consolidated_023

/-! # The two exact order cones of the slot domain

This exposes the complete lawful-label criterion used to refine a three-point
boundary below and above a source cut. All four grade-one occurrences remain
in the criterion; neither competing controller is suppressed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.TwoPointSlotPatterns

open Transform Value ExtOrd SlotControllerFamily

def Pattern {α : Type*} [LE α] (p : Fin 5 → α) : Prop :=
  (p 1 = p 3 ∧ p 1 ≤ p 0 ∧ p 0 ≤ p 2) ∨
  (p 0 = p 2 ∧ p 0 ≤ p 1 ∧ p 1 ≤ p 3)

def sourceIndex (c : Fin 2) : Fin 5 → ℕ :=
  if c = 0 then ![2, 1, 6, 1, 0] else ![2, 3, 2, 6, 0]

private theorem index_table (c : Fin 2) (d : TwoPointSlots.Inventory) :
    index c (DonorSlotAssembly.position TwoPointSlots.source d) =
      sourceIndex c (TwoPointSlots.embed d) := by
  fin_cases c <;> fin_cases d <;>
    simp [DonorSlotAssembly.position, TwoPointSlots.source, TwoPointSlots.embed,
      FreshSourceSlots.rank, SeparatedGradeOne.band, sourceIndex, index,
      SlotControllerFamily.old, SlotControllerFamily.fresh, SlotControllerFamily.controller,
      cross, height]

theorem source_respects (c : Fin 2) :
    RespectsSemantics TwoPointSlots.rows (fun d => value (sourceIndex c d)) := by
  have hh := TwoPointSlots.extend_respects (DonorSlotAssembly.rows_joint TwoPointSlots.source c)
  have he : TwoPointSlots.extend (DonorSlotAssembly.row TwoPointSlots.source c) =
      fun d => value (sourceIndex c d) := by
    funext d
    by_cases hd : d = 4
    · subst d
      fin_cases c <;> rfl
    · change (if d = 4 then ⊥ else value
        (index c (DonorSlotAssembly.position TwoPointSlots.source (TwoPointSlots.project d)))) = _
      rw [ite_eq_right hd, index_table, TwoPointSlots.embed_project d hd]
  rwa [he] at hh

theorem pattern_of_respects {p : Fin 5 → ExtOrd}
    (hp : RespectsSemantics TwoPointSlots.rows p) : Pattern p := by
  have hj := TwoPointSlots.joint_of_respects (by decide : 1 ≤ 2)
    (hp.toBelow (Finset.univ, 2))
  obtain ⟨c, f, hf, _, _, he⟩ := hj.exists_shape
  have he' (d : Fin 5) (hd : d ≠ 4) : p d = f (sourceIndex c d) := by
    have hh := he (TwoPointSlots.project d)
    change p (TwoPointSlots.embed (TwoPointSlots.project d)) = _ at hh
    simpa only [TwoPointSlots.embed_project d hd] using
      hh.trans (congrArg f (index_table c (TwoPointSlots.project d)))
  have h0 := he' 0 (by decide)
  have h1 := he' 1 (by decide)
  have h2 := he' 2 (by decide)
  have h3 := he' 3 (by decide)
  fin_cases c
  · left
    exact ⟨h1.trans h3.symm, h1.trans_le ((hf (by decide : 1 ≤ 2)).trans_eq h0.symm),
      h0.trans_le ((hf (by decide : 2 ≤ 6)).trans_eq h2.symm)⟩
  · right
    exact ⟨h0.trans h2.symm, h0.trans_le ((hf (by decide : 2 ≤ 3)).trans_eq h1.symm),
      h1.trans_le ((hf (by decide : 3 ≤ 6)).trans_eq h3.symm)⟩

theorem respects_of_pattern {p : Fin 5 → ExtOrd} (hv : ∀ d, SelfVis 1 (p d))
    (hb : p 4 = ⊥) (hp : Pattern p) : RespectsSemantics TwoPointSlots.rows p := by
  rcases hp with ⟨htie, hlo, hhi⟩ | ⟨htie, hlo, hhi⟩
  · apply ThreePointSlotProfiles.respects_of_order (source_respects 0) hv
    · intro d hd
      fin_cases d <;> simp_all [sourceIndex, value, SeparatedGradeOne.band]
    · intro d e hde
      have h02 := hlo.trans hhi
      have hh := (value_le_iff _ _).mp hde
      fin_cases d <;> fin_cases e <;>
        simp_all [sourceIndex]
  · apply ThreePointSlotProfiles.respects_of_order (source_respects 1) hv
    · intro d hd
      fin_cases d <;> simp_all [sourceIndex, value, SeparatedGradeOne.band]
    · intro d e hde
      have h03 := hlo.trans hhi
      have hh := (value_le_iff _ _).mp hde
      fin_cases d <;> fin_cases e <;>
        simp_all [sourceIndex]

theorem respects_iff (p : Fin 5 → ExtOrd) :
    RespectsSemantics TwoPointSlots.rows p ↔
      (∀ d, SelfVis 1 (p d)) ∧ p 4 = ⊥ ∧ Pattern p := by
  refine ⟨fun hp => ⟨?_, ?_, pattern_of_respects hp⟩, fun h => respects_of_pattern h.1 h.2.1 h.2.2⟩
  · intro d
    exact selfVis_mono (hp.orderly d).symm (by
      have hh : ∀ d : Fin 5, 1 ≤ TwoPointSlots.scheme.grade d := by decide
      exact hh d)
  · exact TwoPointSlots.mute_label (hp.toBelow (Finset.univ, 2)) (by
      unfold GradedLe
      decide)

end VaughtConjecture.Knight.TwoPointSlotPatterns

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.SlotPatternRefinement
section _Consolidated_024

/-! # Refining the proper boundary across a source cut

Below the cut retain the ambient source order, including distinctions erased
by its decoder. Above it use the prescribed order. The two slot cones are
closed under this operation when lower prescribed values precede upper ones.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SlotPatternRefinement

open Transform Value ExtOrd SlotControllerFamily ThreePointSlotBoundary TwoPointSlotPatterns

def mix {X : Type*} (q b : X → ℕ) (a : ℕ) (d : X) : ℕ :=
  if q d < a then q d else a + b d

set_option maxHeartbeats 800000 in
-- Four slot cones and the four threshold decisions give a finite linear-order split.
theorem pattern_mix (q b : Fin 5 → ℕ) (a : ℕ) (hq : Pattern q) (hb : Pattern b)
    (hs : ∀ d e, q d < a → a ≤ q e → b d < b e) : Pattern (mix q b a) := by
  have h01 := hs 0 1
  have h02 := hs 0 2
  have h03 := hs 0 3
  have h10 := hs 1 0
  have h12 := hs 1 2
  have h13 := hs 1 3
  have h20 := hs 2 0
  have h21 := hs 2 1
  have h23 := hs 2 3
  have h30 := hs 3 0
  have h31 := hs 3 1
  have h32 := hs 3 2
  rcases hq with ⟨hq1, hq2, hq3⟩ | ⟨hq1, hq2, hq3⟩ <;>
    rcases hb with ⟨hb1, hb2, hb3⟩ | ⟨hb1, hb2, hb3⟩ <;>
    unfold Pattern mix <;> split_ifs <;> omega

theorem pattern_value (q : Fin 5 → ℕ) : Pattern (fun d => value (q d)) ↔ Pattern q := by
  have eqv (i j : ℕ) : value i = value j ↔ i = j := by
    rw [le_antisymm_iff, value_le_iff, value_le_iff, le_antisymm_iff]
  simp only [Pattern, eqv, value_le_iff]

theorem face_mix {q b : Fin 5 → ℕ} {a : ℕ} (ha : 0 < a)
    (hq : RespectsSemantics TwoPointSlots.rows (fun d => value (q d)))
    (hb : RespectsSemantics TwoPointSlots.rows (fun d => value (b d)))
    (hs : ∀ d e, q d < a → a ≤ q e → b d < b e) :
    RespectsSemantics TwoPointSlots.rows (fun d => value (mix q b a d)) := by
  apply respects_of_pattern (fun d => value_visible _)
  · have hz := (respects_iff _).mp hq |>.2.1
    have he : q 4 = 0 := Nat.eq_zero_of_le_zero ((value_le_iff _ 0).mp (le_of_eq hz))
    simp only [mix, he, ha, ↓reduceIte]
    rfl
  · apply (pattern_value _).mpr
    exact pattern_mix q b a ((pattern_value _).mp (pattern_of_respects hq))
      ((pattern_value _).mp (pattern_of_respects hb)) hs

theorem boundary_mix {q b : Fin 9 → ℕ} {a : ℕ} (ha : 0 < a)
    (hq : Lawful (fun d => value (q d))) (hb : Lawful (fun d => value (b d)))
    (hs : ∀ d e, q d < a → a ≤ q e → b d < b e) :
    Lawful (fun d => value (mix q b a d)) := by
  constructor
  · exact face_mix ha hq.1 hb.1 (fun d e => hs (left d) (left e))
  · exact face_mix ha hq.2 hb.2 (fun d e => hs (right d) (right e))

end VaughtConjecture.Knight.SlotPatternRefinement

end

end _Consolidated_024

-- Source: VaughtConjecture.Knight.FiniteProfileRefinement
section _Consolidated_025

/-! # Preservation of whole-profile lawfulness under source refinement

For any finite profile family, its whole joint labellings are closed under
visible bottom-preserving changes of order and under separated two-region
refinement. The latter selects a controller maximal for the upper prescription;
separation makes it active for the lower prescription too. All controller
occurrences participate. No transformation is composed and no new profile
membership hypothesis is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.FiniteProfileRefinement

open Transform Value ExtOrd SlotControllerFamily FiniteProfileControllers
open SlotPatternRefinement (mix)

variable {X Q : Type*} [Finite X] [Finite Q] [Nonempty Q]
variable {H : ℕ} {profile : Q → X → ℕ}

omit [Nonempty Q] in
theorem joint_of_order (hbound : ∀ q d, profile q d ≤ H) (q : Q)
    (r : X ⊕ Q → ExtOrd) (hv : ∀ d, SelfVis 1 (r d))
    (hz : ∀ d, index H profile q d = 0 → r d = ⊥)
    (hm : ∀ d e, index H profile q d ≤ index H profile q e → r d ≤ r e) :
    Joint H profile r := by
  have ht : TransformsTo (fun _ : X ⊕ Q => 1) (row H profile q) r :=
    transforms_of_table _ _ hv hz hm
  obtain ⟨f, hf, h0, hfv, he⟩ := table_of_transform ht
  have h := label_joint hbound q f hf h0 hfv
  rwa [show (fun d => f (index H profile q d)) = r from funext he] at h

/-- Order transport is rebuilt from one actual serving row, not from a
composition of the ambient's faithful witness with an arbitrary map. -/
theorem order_image (hbound : ∀ q d, profile q d ≤ H)
    {p r : X ⊕ Q → ExtOrd} (hp : Joint H profile p)
    (hv : ∀ d, SelfVis 1 (r d)) (hz : ∀ d, p d = ⊥ → r d = ⊥)
    (hm : ∀ d e, p d ≤ p e → r d ≤ r e) : Joint H profile r := by
  obtain ⟨q, f, hf, h0, _, he⟩ := hp.exists_shape
  apply joint_of_order hbound q r hv
  · intro d hd
    apply hz d
    rw [he, hd, h0]
  · intro d e hde
    apply hm d e
    rw [he, he]
    exact hf hde

omit [Finite X] [Finite Q] [Nonempty Q] in
theorem capped_order {p : X ⊕ Q → ℕ}
    (hp : Joint H profile (fun d => value (p d))) (q : Q) (d e : X ⊕ Q)
    (hde : index H profile q d ≤ index H profile q e) :
    min (p d) (p (.inr q)) ≤ min (p e) (p (.inr q)) := by
  obtain ⟨g, σ, _, _, _, hm, _, he⟩ := hp.2.1 q
  dsimp only at he
  have h : min (value (p d)) (value (p (.inr q))) ≤
      min (value (p e)) (value (p (.inr q))) := by
    rw [he d, he e]
    exact min_le_min_right _ (hm (value_mono hde))
  rw [← value_mono.map_min, ← value_mono.map_min] at h
  exact (value_le_iff _ _).mp h

omit [Finite X] [Finite Q] [Nonempty Q] in
theorem capped_zero {p : X ⊕ Q → ℕ}
    (hp : Joint H profile (fun d => value (p d))) (q : Q) (d : X ⊕ Q)
    (hd : index H profile q d = 0) : min (p d) (p (.inr q)) = 0 := by
  obtain ⟨g, σ, _, _, h0, _, _, he⟩ := hp.2.1 q
  have h := he d
  change min (value (p d)) (value (p (.inr q))) =
    min (σ (value (index H profile q d))) (g 1) at h
  rw [hd, show value 0 = ⊥ from rfl, h0, min_bot_left,
    ← value_mono.map_min] at h
  exact Nat.eq_zero_of_le_zero ((value_le_iff _ 0).mp h.le)

/-- Whole joint profiles are closed under the same two-region refinement
used to construct ambient-active controllers. This is uniform in the finite
inventory and profile family, including all previously added controllers. -/
theorem joint_mix (hbound : ∀ q d, profile q d ≤ H)
    {q b : X ⊕ Q → ℕ} {a : ℕ} (ha : 0 < a)
    (hq : Joint H profile (fun d => value (q d)))
    (hb : Joint H profile (fun d => value (b d)))
    (hs : ∀ d e, q d < a → a ≤ q e → b d < b e) :
    Joint H profile (fun d => value (mix q b a d)) := by
  by_cases hreach : ∃ d, a ≤ q d
  swap
  · have he : mix q b a = q := by
      funext d
      exact ite_eq_left (lt_of_not_ge (fun h => hreach ⟨d, h⟩))
    rwa [he]
  obtain ⟨c, hc⟩ := Finite.exists_max (fun c : Q => b (.inr c))
  have hmax (d : X ⊕ Q) : b d ≤ b (.inr c) := by
    obtain ⟨e, he⟩ := hb.2.2 d
    exact ((value_le_iff _ _).mp he).trans (hc e)
  have hactive : a ≤ q (.inr c) := by
    by_contra hn
    obtain ⟨d, hd⟩ := hreach
    exact (not_lt_of_ge (hmax d)) (hs (.inr c) d (lt_of_not_ge hn) hd)
  apply joint_of_order hbound c _ (fun _ => value_visible _)
  · intro d hd
    have hz := capped_zero hq c d hd
    have hqd : q d = 0 := by omega
    simp only [mix, hqd, ha, ↓reduceIte]
    rfl
  · intro d e hde
    apply value_mono
    have hqde := capped_order hq c d e hde
    have hbde : b d ≤ b e := by
      have h := capped_order hb c d e hde
      rwa [min_eq_left (hmax d), min_eq_left (hmax e)] at h
    unfold mix
    split_ifs <;> omega

end VaughtConjecture.Knight.FiniteProfileRefinement

end

end _Consolidated_025

-- Source: VaughtConjecture.Knight.NormalizedProfileFamily
section _Consolidated_026

/-! # Finite normalized profile families with a preserved algebraic contract

`OrderLaw` records the properties of a class of lawful grade-one labellings
used by source refinement. `family` constructs a whole joint controller
family and proves those properties again for its output. These are row-layer
properties, not a support plan, mixed-grade bountifulness, or request forcing.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.NormalizedProfileFamily

open Transform Value ExtOrd SlotControllerFamily
open SlotPatternRefinement (mix)

theorem value_ne_bot {n : ℕ} (hn : 0 < n) : value n ≠ ⊥ := by
  intro h
  have hh := (value_le_iff n 0).mp h.le
  omega

/-- The algebraic input contract for finite source-profile saturation. Its
fields are proved for the constructed output below, not supplied anew. -/
structure OrderLaw (X : Type*) where
  holds : (X → ExtOrd) → Prop
  bottom : holds (fun _ => ⊥)
  visible : ∀ {p}, holds p → ∀ d, SelfVis 1 (p d)
  order : ∀ {p r}, holds p → (∀ d, SelfVis 1 (r d)) →
    (∀ d, p d = ⊥ → r d = ⊥) → (∀ d e, p d ≤ p e → r d ≤ r e) → holds r
  refine : ∀ {q b : X → ℕ} {a : ℕ}, 0 < a →
    holds (fun d => value (q d)) → holds (fun d => value (b d)) →
    (∀ d e, q d < a → a ≤ q e → b d < b e) → holds (fun d => value (mix q b a d))

variable {X : Type*} [Fintype X]

open Classical in
noncomputable def code (p : X → ExtOrd) (d : X) : ℕ :=
  if p d = ⊥ then 0 else FreshSourceSlots.rank p d + 1

theorem code_le (p : X → ExtOrd) (d : X) : code p d ≤ Fintype.card X := by
  classical
  have h := FreshSourceSlots.rank_lt_card p d
  unfold code
  split_ifs <;> omega

theorem code_zero (p : X → ExtOrd) (d : X) : code p d = 0 ↔ p d = ⊥ := by
  classical
  simp [code]

theorem code_order (p : X → ExtOrd) (d e : X) : code p d ≤ code p e ↔ p d ≤ p e := by
  classical
  by_cases hd : p d = ⊥
  · simp [code, hd]
  by_cases he : p e = ⊥
  · simp [code, hd, he]
  simp only [code, hd, he, ↓reduceIte, Nat.add_le_add_iff_right]
  exact FreshSourceSlots.rank_le_iff p d e

theorem value_code_bot (p : X → ExtOrd) (d : X) : value (code p d) = ⊥ ↔ p d = ⊥ := by
  rw [← le_bot_iff, show (⊥ : ExtOrd) = value 0 from rfl, value_le_iff,
    Nat.le_zero, code_zero]
  rfl

theorem rank_encoded (p : X → ExtOrd) (d : X) :
    FreshSourceSlots.rank (fun e => value (code p e)) d = FreshSourceSlots.rank p d := by
  classical
  unfold FreshSourceSlots.rank
  congr 1
  ext e
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, lt_iff_not_ge,
    value_le_iff, code_order]

theorem code_idempotent (p : X → ExtOrd) (d : X) :
    code (fun e => value (code p e)) d = code p d := by
  classical
  change (if value (code p d) = ⊥ then 0 else
    FreshSourceSlots.rank (fun e => value (code p e)) d + 1) = code p d
  simp only [value_code_bot, rank_encoded]
  rfl

variable (L : OrderLaw X)

theorem encoded_lawful {p : X → ExtOrd} (hp : L.holds p) :
    L.holds (fun d => value (code p d)) := by
  apply L.order hp (fun _ => value_visible _)
  · intro d hd
    rw [(code_zero p d).mpr hd]
    rfl
  · intro d e hde
    exact value_mono ((code_order p d e).mpr hde)

def Profile := {p : X → Fin (Fintype.card X + 1) //
  L.holds (fun d => value (p d).val) ∧ ∀ d, code (fun e => value (p e).val) d = (p d).val}

instance : Finite (Profile L) := by unfold Profile; infer_instance
noncomputable instance : Fintype (Profile L) := Fintype.ofFinite (Profile L)

theorem profile_card_le :
    Fintype.card (Profile L) ≤ (Fintype.card X + 1) ^ Fintype.card X := by
  classical
  have h := Fintype.card_le_of_injective (fun p : Profile L => p.val) Subtype.val_injective
  simpa only [Fintype.card_fun, Fintype.card_fin] using h

def profile (q : Profile L) (d : X) : ℕ := (q.val d).val

theorem profile_bound (q : Profile L) (d : X) : profile L q d ≤ Fintype.card X :=
  Nat.le_of_lt_succ (q.val d).isLt

noncomputable def encode {p : X → ExtOrd} (hp : L.holds p) : Profile L :=
  ⟨fun d => ⟨code p d, Nat.lt_succ_of_le (code_le p d)⟩,
    encoded_lawful L hp, code_idempotent p⟩

instance : Nonempty (Profile L) := ⟨encode L L.bottom⟩

theorem encoding_transforms {p : X → ExtOrd} (hp : L.holds p) :
    TransformsTo (fun _ : X => 1) (fun d => value (profile L (encode L hp) d)) p := by
  apply transforms_of_table
  · exact L.visible hp
  · intro d hd
    exact (code_zero p d).mp hd
  · intro d e hde
    exact (code_order p d e).mp hde

/-- The output satisfies the same order/refinement contract, now on the
enlarged inventory containing every old and new controller occurrence. -/
noncomputable def family : OrderLaw (X ⊕ Profile L) where
  holds := FiniteProfileControllers.Joint (Fintype.card X) (profile L)
  bottom := FiniteProfileControllers.label_joint (profile_bound L) (encode L L.bottom)
    (fun _ => ⊥) (fun _ _ _ => le_rfl) rfl (fun _ => selfVis_bot 1)
  visible hp := hp.1
  order := FiniteProfileRefinement.order_image (profile_bound L)
  refine := FiniteProfileRefinement.joint_mix (profile_bound L)

theorem restriction {p : X ⊕ Profile L → ExtOrd} (hp : (family L).holds p) :
    L.holds (fun d => p (.inl d)) := by
  obtain ⟨q, f, hf, h0, _, he⟩ := hp.exists_shape
  apply L.order q.property.1 (fun d => hp.1 (.inl d))
  · intro d hd
    have hz : profile L q d = 0 :=
      Nat.eq_zero_of_le_zero ((value_le_iff _ 0).mp hd.le)
    rw [he]
    change f (profile L q d) = ⊥
    rw [hz, h0]
  · intro d e hde
    rw [he, he]
    exact hf ((value_le_iff _ _).mp hde)

theorem exists_section {p : X → ExtOrd} (hp : L.holds p) :
    ∃ r, (family L).holds r ∧ ∀ d, r (.inl d) = p d :=
  FiniteProfileControllers.section_of_transform (profile_bound L) (encode L hp)
    (encoding_transforms L hp)

theorem section_iff (p : X → ExtOrd) :
    (∃ r, (family L).holds r ∧ ∀ d, r (.inl d) = p d) ↔ L.holds p := by
  refine ⟨?_, exists_section L⟩
  rintro ⟨r, hr, he⟩
  have h := restriction L hr
  rwa [show (fun d => r (.inl d)) = p from funext he] at h

theorem lower_code (q : Profile L) (s : X → ℕ) (a : ℕ)
    (hl : ∀ d, profile L q d < a → s d = profile L q d)
    (hu : ∀ d, a ≤ profile L q d → a ≤ s d)
    (d : X) (hd : profile L q d < a) :
    code (fun e => value (s e)) d = profile L q d := by
  classical
  have hr : FreshSourceSlots.rank (fun e => value (s e)) d =
      FreshSourceSlots.rank (fun e => value (profile L q e)) d := by
    unfold FreshSourceSlots.rank
    congr 1
    ext e
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, lt_iff_not_ge, value_le_iff]
    rw [hl d hd]
    by_cases he : profile L q e < a
    · rw [hl e he]
    · have hse := hu e (Nat.le_of_not_gt he)
      omega
  have hz : value (s d) = value (profile L q d) := congrArg value (hl d hd)
  calc
    code (fun e => value (s e)) d = code (fun e => value (profile L q e)) d := by
      simp only [code, hr, hz]
    _ = profile L q d := q.property.2 d

theorem upper_code (q : Profile L) (s : X → ℕ) {a : ℕ} (ha : 0 < a)
    (hl : ∀ d, profile L q d < a → s d = profile L q d)
    (hu : ∀ d, a ≤ profile L q d → a ≤ s d)
    (d : X) (hd : a ≤ profile L q d) : a ≤ code (fun e => value (s e)) d := by
  classical
  let U := Finset.univ.filter (fun e => a ≤ profile L q e)
  have hU : U.Nonempty := ⟨d, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩⟩
  obtain ⟨e, heU, hemin⟩ := Finset.exists_min_image U (profile L q) hU
  have he : a ≤ profile L q e := (Finset.mem_filter.mp heU).2
  have hset : (Finset.univ.filter (fun j => profile L q j < profile L q e)) =
      Finset.univ.filter (fun j => profile L q j < a) := by
    ext j
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · intro hj
      by_contra hn
      have hjU : j ∈ U := Finset.mem_filter.mpr ⟨Finset.mem_univ _, Nat.le_of_not_gt hn⟩
      have hm := hemin j hjU
      omega
    · intro hj
      omega
  have hrq : FreshSourceSlots.rank (fun j => value (profile L q j)) e =
      (Finset.univ.filter (fun j => profile L q j < a)).card := by
    unfold FreshSourceSlots.rank
    rw [← hset]
    congr 1
    ext j
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    rw [lt_iff_not_ge, value_le_iff, not_le]
  have hn := q.property.2 e
  change code (fun j => value (profile L q j)) e = profile L q e at hn
  simp only [code, value_ne_bot (ha.trans_le he),
    ↓reduceIte, hrq] at hn
  have hcount : (Finset.univ.filter (fun j => profile L q j < a)).card ≤
      FreshSourceSlots.rank (fun j => value (s j)) d := by
    apply Finset.card_le_card
    intro j hj
    have hjl := (Finset.mem_filter.mp hj).2
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _, ?_⟩
    rw [lt_iff_not_ge, value_le_iff, hl j hjl]
    have hsd := hu d hd
    omega
  have hsd := hu d hd
  simp only [code, value_ne_bot (ha.trans_le hsd), ↓reduceIte]
  omega

theorem prefix_agree (q : Profile L) (s : X → ℕ) {a : ℕ} (ha : 0 < a)
    (hl : ∀ d, profile L q d < a → s d = profile L q d)
    (hu : ∀ d, a ≤ profile L q d → a ≤ s d) :
    FiniteProfileControllers.Agree (profile L q) (code (fun d => value (s d))) a := by
  intro d
  by_cases hd : profile L q d < a
  · rw [lower_code L q s a hl hu d hd]
  · have hqd := Nat.le_of_not_gt hd
    rw [min_eq_right hqd, min_eq_right (upper_code L q s ha hl hu d hqd)]

end VaughtConjecture.Knight.NormalizedProfileFamily

end

end _Consolidated_026

-- Source: VaughtConjecture.Knight.GradeOneSelectedSections
section _Consolidated_027

/-! # Explicit selected grade-one sections

The decoder is a finite right-filled table, not a chosen transformation.
It returns the first represented value above a source index, or the supplied
ceiling. Consequently its whole range has literal boundary/ceiling support.
All ordinals, bottom and literal top are permitted as boundary values.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GradeOneSelectedSections

open Transform Value ExtOrd SlotControllerFamily
open NormalizedProfileFamily (code_le code_zero code_order)

local notation "rankCode" => NormalizedProfileFamily.code

variable {X : Type*} [Fintype X]

open Classical in
noncomputable def decode (p : X → ExtOrd) (C : ExtOrd) (i : ℕ) : ExtOrd :=
  if i = 0 then ⊥ else min C ((Finset.univ.filter (fun d => i ≤ rankCode p d)).inf p)

@[simp] theorem decode_zero (p : X → ExtOrd) (C : ExtOrd) : decode p C 0 = ⊥ := by
  simp only [decode, ↓reduceIte]

theorem decode_bound (p : X → ExtOrd) (C : ExtOrd) (i : ℕ) : decode p C i ≤ C := by
  classical
  unfold decode
  split_ifs
  · exact bot_le
  · exact min_le_left _ _

theorem decode_le (p : X → ExtOrd) (C : ExtOrd) {i : ℕ} {d : X}
    (hd : i ≤ rankCode p d) : decode p C i ≤ p d := by
  classical
  unfold decode
  split_ifs
  · exact bot_le
  · exact (min_le_right _ _).trans (Finset.inf_le (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩))

theorem le_decode {p : X → ExtOrd} {C h : ExtOrd} {i : ℕ}
    (hi : i ≠ 0) (hC : h ≤ C) (hp : ∀ d, i ≤ rankCode p d → h ≤ p d) :
    h ≤ decode p C i := by
  classical
  simp only [decode, hi, ↓reduceIte]
  exact le_min hC (Finset.le_inf fun d hd => hp d (Finset.mem_filter.mp hd).2)

theorem decode_mono (p : X → ExtOrd) (C : ExtOrd) : Monotone (decode p C) := by
  classical
  intro i j hij
  by_cases hi : i = 0
  · subst i
    exact bot_le
  have hj : j ≠ 0 := by omega
  apply le_decode hj (decode_bound p C i)
  intro d hd
  exact decode_le p C (hij.trans hd)

theorem decode_read {p : X → ExtOrd} {C : ExtOrd} (hC : ∀ d, p d ≤ C) (d : X) :
    decode p C (rankCode p d) = p d := by
  by_cases hd : rankCode p d = 0
  · rw [hd, decode_zero, (code_zero p d).mp hd]
  apply le_antisymm (decode_le p C le_rfl)
  exact le_decode hd (hC d) (fun e he => (code_order p d e).mp he)

theorem decode_support (p : X → ExtOrd) (C : ExtOrd) (i : ℕ) :
    decode p C i = ⊥ ∨ decode p C i = C ∨ ∃ d, decode p C i = p d := by
  classical
  by_cases hi : i = 0
  · subst i
    exact Or.inl (decode_zero p C)
  right
  let S := Finset.univ.filter (fun d => i ≤ rankCode p d)
  by_cases hs : S.Nonempty
  · obtain ⟨d, _, hd⟩ := Finset.inf_mem_of_nonempty (f := p) hs
    change p d = S.inf p at hd
    simp only [decode, hi, ↓reduceIte]
    change min C (S.inf p) = C ∨ ∃ d, min C (S.inf p) = p d
    rw [← hd]
    rcases le_total C (p d) with h | h
    · exact Or.inl (min_eq_left h)
    · exact Or.inr ⟨d, min_eq_right h⟩
  · have hs' : S = ∅ := Finset.not_nonempty_iff_eq_empty.mp hs
    left
    simp only [decode, hi, ↓reduceIte]
    change min C (S.inf p) = C
    rw [hs', Finset.inf_empty, min_top_right]

theorem decode_visible {p : X → ExtOrd} {C : ExtOrd}
    (hp : ∀ d, SelfVis 1 (p d)) (hC : SelfVis 1 C) (i : ℕ) :
    SelfVis 1 (decode p C i) := by
  rcases decode_support p C i with h | h | ⟨d, h⟩
  · rw [h]; exact selfVis_bot _
  · rw [h]; exact hC
  · rw [h]; exact hp d

theorem decode_ceiling (p : X → ExtOrd) (C : ExtOrd) :
    decode p C (Fintype.card X + 1) = C := by
  apply le_antisymm (decode_bound _ _ _)
  apply le_decode (by omega) le_rfl
  intro d hd
  have := code_le p d
  omega

omit [Fintype X] in
theorem eq_of_agree_lt {p q : X → ExtOrd} {h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) {d : X} (hd : p d < h) : p d = q d := by
  have he := hpq d
  by_cases hq : q d < h
  · simpa only [min_eq_left hd.le, min_eq_left hq.le] using he
  · rw [min_eq_left hd.le, min_eq_right (le_of_not_gt hq)] at he
    exact False.elim ((ne_of_lt hd) he)

theorem code_eq_of_agree_lt {p q : X → ExtOrd} {h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) {d : X} (hd : p d < h) :
    rankCode p d = rankCode q d := by
  classical
  have he := eq_of_agree_lt hpq hd
  have hr : FreshSourceSlots.rank p d = FreshSourceSlots.rank q d := by
    unfold FreshSourceSlots.rank
    congr 1
    ext e
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    calc
      p e < p d ↔ min (p e) h < p d := by simp [min_lt_iff, not_lt_of_ge hd.le]
      _ ↔ min (q e) h < p d := by rw [hpq e]
      _ ↔ q e < p d := by simp [min_lt_iff, not_lt_of_ge hd.le]
      _ ↔ q e < q d := by rw [he]
  simp only [NormalizedProfileFamily.code, he, hr]

theorem decode_cap_le {p q : X → ExtOrd} {C h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) (i : ℕ) :
    min (decode p C i) h ≤ decode q C i := by
  by_cases hi : i = 0
  · subst i; simp
  apply le_decode hi ((min_le_left _ _).trans (decode_bound _ _ _))
  intro d hd
  by_cases hq : q d < h
  · have hqp : SourcePrefixRows.Agree q p h := fun e => (hpq e).symm
    have he := eq_of_agree_lt hqp hq
    have hc := code_eq_of_agree_lt hqp hq
    rw [hc] at hd
    exact (min_le_left _ _).trans ((decode_le p C hd).trans_eq he.symm)
  · exact (min_le_right _ _).trans (le_of_not_gt hq)

/-- Right-filled scalar readings are natural at every cap; no visible-cut
restriction is needed for this grade-one comparison. -/
theorem decode_caps {p q : X → ExtOrd} {C h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) (i : ℕ) :
    min (decode p C i) h = min (decode q C i) h := by
  apply le_antisymm
  · exact le_min (decode_cap_le hpq i) (min_le_right _ _)
  · exact le_min (decode_cap_le (fun d => (hpq d).symm) i) (min_le_right _ _)

open Classical in
noncomputable def splitCut (p : X → ExtOrd) (h : ExtOrd) : ℕ :=
  (Finset.univ.filter (fun d => p d < h)).sup (rankCode p) + 1

theorem splitCut_pos (p : X → ExtOrd) (h : ExtOrd) : 0 < splitCut p h := Nat.succ_pos _

theorem splitCut_bound (p : X → ExtOrd) (h : ExtOrd) :
    splitCut p h ≤ Fintype.card X + 1 := by
  classical
  exact Nat.add_le_add_right (Finset.sup_le fun d _ => code_le p d) 1

theorem code_lt_splitCut {p : X → ExtOrd} {h : ExtOrd} {d : X} (hd : p d < h) :
    rankCode p d < splitCut p h := by
  classical
  exact Nat.lt_succ_of_le (Finset.le_sup (f := rankCode p)
    (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩))

theorem splitCut_le_code {p q : X → ExtOrd} {h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) (hh : ⊥ < h) {d : X} (hd : h ≤ q d) :
    splitCut p h ≤ rankCode q d := by
  classical
  have hdpos : 0 < rankCode q d := by
    have hn : q d ≠ ⊥ := ne_bot_of_gt (hh.trans_le hd)
    exact Nat.pos_of_ne_zero (fun he => hn ((code_zero q d).mp he))
  have hs : (Finset.univ.filter (fun e => p e < h)).sup (rankCode p) ≤ rankCode q d - 1 := by
    apply Finset.sup_le
    intro e he
    have hel := (Finset.mem_filter.mp he).2
    have heq := eq_of_agree_lt hpq hel
    have hc := code_eq_of_agree_lt hpq hel
    have hlt : rankCode q e < rankCode q d := by
      rw [lt_iff_not_ge, code_order]
      exact not_le_of_gt (heq ▸ hel.trans_le hd)
    omega
  change _ + 1 ≤ rankCode q d
  omega

theorem encoded_agree_splitCut {p q : X → ExtOrd} {h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) (hh : ⊥ < h) :
    FiniteProfileControllers.Agree (rankCode p) (rankCode q) (splitCut p h) := by
  intro d
  by_cases hd : p d < h
  · rw [code_eq_of_agree_lt hpq hd]
  · have hpd := splitCut_le_code (fun _ => rfl) hh (le_of_not_gt hd)
    have hqd : h ≤ q d := by
      have he := hpq d
      rw [min_eq_right (le_of_not_gt hd)] at he
      exact he.trans_le (min_le_left _ _)
    rw [min_eq_right hpd, min_eq_right (splitCut_le_code hpq hh hqd)]

theorem cut_reaches {p q : X → ExtOrd} {C h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) (hh : ⊥ < h) (hC : h ≤ C) :
    h ≤ decode p C (FiniteProfileControllers.cut
      (Fintype.card X + 1) (rankCode p) (rankCode q)) ∧
    h ≤ decode q C (FiniteProfileControllers.cut
      (Fintype.card X + 1) (rankCode p) (rankCode q)) := by
  let e := FiniteProfileControllers.cut (Fintype.card X + 1) (rankCode p) (rankCode q)
  have he : splitCut p h ≤ e := FiniteProfileControllers.le_cut
    (splitCut_bound p h) (encoded_agree_splitCut hpq hh)
  have hen : e ≠ 0 := by have := splitCut_pos p h; omega
  constructor
  · apply le_decode hen hC
    intro d hd
    by_contra hn
    have := code_lt_splitCut (lt_of_not_ge hn)
    omega
  · apply le_decode hen hC
    intro d hd
    by_contra hn
    have hq := lt_of_not_ge hn
    have hqp : SourcePrefixRows.Agree q p h := fun d => (hpq d).symm
    have hpd : p d < h := (eq_of_agree_lt hqp hq) ▸ hq
    have heq := code_eq_of_agree_lt hpq hpd
    have := code_lt_splitCut hpd
    omega

variable {Q : Type*}

/-- The selected whole section, on distinct boundary and controller occurrences. -/
noncomputable def selected (profiles : Q → X → ℕ) (p : X → ExtOrd) (C : ExtOrd) :
    X ⊕ Q → ExtOrd
  | .inl d => p d
  | .inr q => decode p C
      (FiniteProfileControllers.cut (Fintype.card X + 1) (rankCode p) (profiles q))

theorem selected_read (profiles : Q → X → ℕ) (p : X → ExtOrd) (C : ExtOrd) (d : X) :
    selected profiles p C (.inl d) = p d := rfl

theorem selected_bound (profiles : Q → X → ℕ) {p : X → ExtOrd} {C : ExtOrd}
    (hp : ∀ d, p d ≤ C) (d : X ⊕ Q) : selected profiles p C d ≤ C := by
  cases d with
  | inl d => exact hp d
  | inr q => exact decode_bound _ _ _

theorem selected_support (profiles : Q → X → ℕ) (p : X → ExtOrd) (C : ExtOrd) (d : X ⊕ Q) :
    selected profiles p C d = ⊥ ∨ selected profiles p C d = C ∨
      ∃ x, selected profiles p C d = p x := by
  cases d with
  | inl d => exact Or.inr (Or.inr ⟨d, rfl⟩)
  | inr q => exact decode_support _ _ _

/-- No chosen whole completion enters this cap-naturality theorem. Both
sections are the explicit finite decoder construction above. -/
theorem selected_agreement (profiles : Q → X → ℕ) {p q : X → ExtOrd} {C h : ExtOrd}
    (hpq : SourcePrefixRows.Agree p q h) (hC : h ≤ C) :
    SourcePrefixRows.Agree (selected profiles p C) (selected profiles q C) h := by
  intro d
  cases d with
  | inl d => exact hpq d
  | inr c =>
    change min (decode p C _) h = min (decode q C _) h
    by_cases hh : h = ⊥
    · subst h; simp
    have hpos := bot_lt_iff_ne_bot.mpr hh
    let H := Fintype.card X + 1
    let e := FiniteProfileControllers.cut H (rankCode p) (rankCode q)
    let i := FiniteProfileControllers.cut H (rankCode p) (profiles c)
    let j := FiniteProfileControllers.cut H (rankCode q) (profiles c)
    have hij : min i e = min j e :=
      FiniteProfileControllers.cross_agreement H (rankCode p) (rankCode q) (profiles c)
    have hreach := cut_reaches hpq hpos hC
    change min (decode p C i) h = min (decode q C j) h
    by_cases hi : i < e
    · have hj : j = i := by omega
      rw [hj]
      exact decode_caps hpq i
    · have hie : e ≤ i := Nat.le_of_not_gt hi
      have hje : e ≤ j := by omega
      rw [min_eq_right (hreach.1.trans (decode_mono p C hie)),
        min_eq_right (hreach.2.trans (decode_mono q C hje))]

theorem selected_joint [Finite Q] {profiles : Q → X → ℕ}
    (hprofiles : ∀ q d, profiles q d ≤ Fintype.card X + 1)
    {p : X → ExtOrd} {C : ExtOrd} (hp : ∀ d, SelfVis 1 (p d))
    (hC : SelfVis 1 C) (hbound : ∀ d, p d ≤ C)
    (q : Q) (heq : profiles q = rankCode p) :
    FiniteProfileControllers.Joint (Fintype.card X + 1) profiles (selected profiles p C) := by
  have h := FiniteProfileControllers.label_joint hprofiles q (decode p C)
    (decode_mono p C) (decode_zero p C) (decode_visible hp hC)
  have he : (fun d => decode p C
      (FiniteProfileControllers.index (Fintype.card X + 1) profiles q d)) =
      selected profiles p C := by
    funext d
    cases d with
    | inl d => simpa only [FiniteProfileControllers.index, selected, heq] using decode_read hbound d
    | inr c => simp only [FiniteProfileControllers.index, selected, heq]
  rwa [he] at h

end VaughtConjecture.Knight.GradeOneSelectedSections

end

end _Consolidated_027
