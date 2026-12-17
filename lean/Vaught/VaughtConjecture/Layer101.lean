/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer009
public import VaughtConjecture.Layer021
public import VaughtConjecture.Layer041
public import VaughtConjecture.Layer058
public import VaughtConjecture.Layer062
public import VaughtConjecture.Layer067
public import VaughtConjecture.Layer081
public import VaughtConjecture.Layer084
public import VaughtConjecture.Layer097
public import VaughtConjecture.Layer098
public import VaughtConjecture.Layer099

/-!
# `VaughtConjecture.Layer101`

DAG-level consolidated bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CappedDonorReceiving
section _Consolidated_001

/-! # The gated receiving-input family and both original-state fibres (notes32 §§4–6)

The reviewer's notes32 §§4–6 (audit5 §§3–5) on the coherent capped-donor selector of
`Knight/CappedDonorSelector.lean`: a **constructed family of receiving inputs** — states of the
request scheme `P` and the private scheme `C` at every numerical cutoff `j`, with a free
grade-one gate and numerical persistent shadow fields — and **both original-state fibres**,
proved from the unchanged old bountifulness of `P` and `C` alone.  This is the receiving-input
side only; the physical (legal-probe) realization of notes32 §7 is not here.

**Effective grades.**  At cutoff `j` the present fields of `P` are its lower set
`effP nP j = (univ, min j (nP + 1))` and those of `C` (arity `J ≥ N`) are
`effC J j = (univ, min j J)`; the cap (grade `N`) is present exactly when `N ≤ j`, and then the
cap's lower domain `Low` — the acquisition face's cells of grade at most `N` — is present
(`capLe`); the private cells above grade `N` are present only from their own grade on.  A
section at such a cutoff restricts to the cap's lower domain (`lowC`), which is all the selector
reads.  Caps are
permissible at a scheme's *own* effective grade: an `N`-visible cut is permissible for `P`
because every grade of `P` is below `N` (`selfVis_effP_of_N`); the external cap `γ` is
`j`-visible, hence visible at every present grade, including those above `N`.

**States** (`State j`): lawful current numerical sections `u` of `effP nP j` and `v` of
`effC J j`, the grade-one gate, and **numerical persistent shadows** `shadowP`, `shadowC` —
`1`-visible values for *every* field, present or future (**future-field visibility**).

**The filtered literal face** (newapproach2 §3.1).  The common face `(A, KA)` is the literal
root, of any arity `KA ≥ 0`; at cutoff `j` its **present portion** is the grade-`≤ j` part, and
admissibility demands the two numerical sections to agree on it **at every cutoff**
(`Admissible.face`, through `reqFace`/`privFace`) — not only once the whole face is present.
For `KA > K` this is what lets the low-reference repairs (`CappedDonorRetarget`,
`CappedDonorRelease`) control the already-present high-grade root values.  Installing a face
prescription (`exists_installP`, `exists_installC`) is old bountifulness on the present lower set
`(A, min KA j)` (`faceSec`, `faceCSec`), through the equal-index form
`Semantics.IsBountiful.extend`; an empty present portion (empty root, or `j = 0`) needs no
extension call.
**Admissibility** (`Admissible`): both sections lawful; the whole common face literal whenever
it is present; gate and shadows `1`-visible; each present field's shadow has the field's
numerical support; the finite support guard (11) — a positive gate and cap shadow force positive
reference shadows and the donor's support on the request fields; and the numerical relation
(10), **only when the cap is present**, the gate is positive and the cap is positive:

    u ∧ cut v = sel v        on every request cell.

A positive future cap shadow never forces a positive numerical cap before grade `N`.

**The fibres.**  Both retain the entire common face, every original cap coordinate, and the
**cap receipts** of the gate and of every shadow (`CapReceipts`: agreement below the comparison
cap); at a positive cap the gate and every shadow are retained literally:

* `exists_private_lift` (§5): for an independently lawful private prescription `v₁` agreeing
  with `v` below a permissible `γ`, there is an admissible state with `v₁` literally and `u`
  retained below `γ`.  Two cases when active: `cut v₁ ≤ γ` uses old `P`-bountifulness at `γ`
  from the old ambient `u`; `γ < cut v₁` uses old `P`-bountifulness at `cut v₁` from the lawful
  ambient `sel v₁` with the exact face prescription, whose compatibility hypothesis is the
  capped-donor boundary (7).
* `exists_request_lift` (§6): for a lawful request prescription `u₁` agreeing with `u` below
  `γ`, old `C`-bountifulness installs the face and **clipping every private coordinate of grade
  at least `N` at `γ`** (`clip`, lawful by grade-sensitive capping) restores the relation
  through the clip identities of the selector.
* **Bottom cap** (`offState`): at `γ = ⊥` the gate is switched off and the shadows of the
  present fields recomputed as the `1`-visible roundings of the new values (the future shadows
  are retained); the relation and the guard are then vacuous.  At a positive cap an already
  positive gate is never switched off (the persistence lemma `admissible_persist`).

The **empty block list** needs no representative: the selector is then identically bottom and
the relation is vacuous (`Ref.sel_of_isEmpty`).  The actual pair with the gate on is admissible
at every cutoff (`actual_admissible`), by `sel vact = p ∧ cut vact`.  All old extension calls
are inside the unchanged `P` and `C`; no new-domain bountifulness is an input.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd SharpWitnessComposition AmalgamationPlan

/-! ## Bountifulness with equal indices -/

/-- Bountifulness with the source index allowed to equal the target index. -/
theorem Semantics.IsBountiful.extend {ι : Type*} [DecidableEq ι] {A : Finset ι}
    {D : CellScheme A} {sem : Semantics D} (hb : sem.IsBountiful) {CI BJ : Finset ι × ℕ}
    (hCI : CI ∈ Plan.gradedPlan D.plan) (hBJ : BJ ∈ Plan.gradedPlan D.plan) (h : GradedLe CI BJ)
    {p : D.below CI → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hp : RespectsSemanticsBelow sem CI p) (hq : RespectsSemanticsBelow sem BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (hcompat : ∀ d : D.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D.below BJ → ExtOrd, RespectsSemanticsBelow sem BJ q' ∧
      (∀ d : D.below BJ, min (q' d) γ = min (q d) γ) ∧
      ∀ d : D.below CI, q' (CellScheme.below.mono h d) = p d := by
  by_cases heq : CI = BJ
  · subst heq
    exact ⟨p, hp, fun d => (hcompat d).symm, fun _ => rfl⟩
  · exact hb CI BJ hCI hBJ h heq p q γ hp hq hγ hcompat

namespace CappedDonor

/-! ## Effective cutoffs -/

/-- The present request fields at cutoff `j`. -/
def effP (nP j : ℕ) : Finset (Fin (nP + 1)) × ℕ := (Finset.univ, min j (nP + 1))

/-- The present private fields at cutoff `j`. -/
def effC (J j : ℕ) : Finset (Fin J) × ℕ := (Finset.univ, min j J)

theorem effP_snd (nP j : ℕ) : (effP nP j).2 = min j (nP + 1) := rfl

theorem effC_snd (J j : ℕ) : (effC J j).2 = min j J := rfl

section Cutoffs

variable {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}

theorem effP_mem {j : ℕ} (hj : 0 < j) : effP nP j ∈ Plan.gradedPlan P.scheme.plan :=
  Plan.mem_gradedPlan.mpr ⟨P.scheme.isPlan.domain_mem, lt_min hj (Nat.succ_pos _), by
    change min j (nP + 1) ≤ (Finset.univ : Finset (Fin (nP + 1))).card
    rw [Finset.card_univ, Fintype.card_fin]
    exact min_le_right _ _⟩

theorem gradeC_le (d : Cell C.scheme) : C.scheme.grade d ≤ J :=
  (C.scheme.grade_le_card_scope d).trans (by simpa using Finset.card_le_univ (C.scheme.scope d))

theorem effC_mem {j : ℕ} (hj : 0 < j) (hJ : 0 < J) : effC J j ∈ Plan.gradedPlan C.scheme.plan :=
  Plan.mem_gradedPlan.mpr ⟨C.scheme.isPlan.domain_mem, lt_min hj hJ, by
    change min j J ≤ (Finset.univ : Finset (Fin J)).card
    rw [Finset.card_univ, Fintype.card_fin]
    exact min_le_right _ _⟩

/-- The clipping caps: `⊤` below grade `N`, `γ` from grade `N` on. -/
noncomputable def clipCap (N : ℕ) (γ : ExtOrd) (k : ℕ) : ExtOrd := if k < N then ⊤ else γ

theorem clipCap_of_lt {γ : ExtOrd} {k : ℕ} (h : k < N) : clipCap N γ k = ⊤ := by
  unfold clipCap; rw [ite_eq_left h]

theorem clipCap_of_le {γ : ExtOrd} {k : ℕ} (h : N ≤ k) : clipCap N γ k = γ := by
  unfold clipCap; rw [ite_eq_right (not_lt.mpr h)]

theorem clipCap_anti (γ : ExtOrd) (k k' : ℕ) (h : k ≤ k') : clipCap N γ k' ≤ clipCap N γ k := by
  unfold clipCap
  split_ifs <;> first | exact le_rfl | exact le_top | omega

/-- Clipping every private coordinate of grade at least `N` at `γ`. -/
noncomputable def clip {j : ℕ} (γ : ExtOrd) (v : C.scheme.below (effC J j) → ExtOrd)
    (d : C.scheme.below (effC J j)) : ExtOrd :=
  min (v d) (clipCap N γ (C.scheme.grade d.1))

/-- Clipping is lawful: the external cap is visible at every present grade. -/
theorem clip_respects {j : ℕ} {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    {v : C.scheme.below (effC J j) → ExtOrd} (hv : RespectsSemanticsBelow C.rows (effC J j) v) :
    RespectsSemanticsBelow C.rows (effC J j) (clip (N := N) γ v) := by
  refine hv.gradeCap _ (clipCap_anti γ) ?_
  intro k hk
  unfold clipCap
  split_ifs
  · exact TopSupport.selfVis_top_ext k
  · exact hγ.mono hk

theorem clip_of_lt {j : ℕ} (γ : ExtOrd) (v : C.scheme.below (effC J j) → ExtOrd)
    {d : C.scheme.below (effC J j)} (h : C.scheme.grade d.1 < N) : clip (N := N) γ v d = v d := by
  unfold clip; rw [clipCap_of_lt h, min_top_right]

theorem clip_agree {j : ℕ} (γ : ExtOrd) (v : C.scheme.below (effC J j) → ExtOrd)
    (d : C.scheme.below (effC J j)) : min (clip (N := N) γ v d) γ = min (v d) γ := by
  unfold clip clipCap
  split_ifs
  · rw [min_top_right]
  · rw [min_assoc, min_self]

end Cutoffs

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  (R : Ref I nP N J P C)

/-! ## Effective grades relative to the reference data -/

include R in
theorem effP_snd_le_N (j : ℕ) : (effP nP j).2 ≤ N := (min_le_right _ _).trans R.arity_lt.le

include R in
theorem effP_snd_le_effC (j : ℕ) : (effP nP j).2 ≤ (effC J j).2 :=
  min_le_min_left j (R.arity_lt.le.trans R.N_le)

include R in
theorem effC_mem' {j : ℕ} (hj : 0 < j) : effC J j ∈ Plan.gradedPlan C.scheme.plan :=
  effC_mem hj ((Nat.succ_pos _).trans_le (R.arity_lt.le.trans R.N_le))

include R in
/-- Once the cap is present, every request cell is present. -/
theorem effP_all {j : ℕ} (hj : N ≤ j) (d : Cell P.scheme) :
    GradedLe (P.scheme.cell d) (effP nP j) :=
  ⟨Finset.subset_univ _, le_min ((gradeP_le d).trans (R.arity_lt.le.trans hj)) (gradeP_le d)⟩

/-- Once the cap is present, its whole lower domain is present. -/
theorem capLe {j : ℕ} (hj : N ≤ j) : GradedLe (C.scheme.cell R.cap) (effC J j) := by
  rw [R.cap_cell]
  exact ⟨Finset.subset_univ _, le_min hj R.N_le⟩

/-- The cap as a present field. -/
def capC {j : ℕ} (hj : N ≤ j) : C.scheme.below (effC J j) :=
  CellScheme.below.mono (R.capLe hj) R.capL

/-- The restriction of a present private section to the cap's lower domain. -/
def lowC {j : ℕ} (hj : N ≤ j) (v : C.scheme.below (effC J j) → ExtOrd) (d : R.Low) : ExtOrd :=
  v (CellScheme.below.mono (R.capLe hj) d)

theorem lowC_respects {j : ℕ} (hj : N ≤ j) {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v) :
    RespectsSemanticsBelow C.rows (C.scheme.cell R.cap) (R.lowC hj v) :=
  hv.mono (R.capLe hj)

theorem lowC_cap {j : ℕ} (hj : N ≤ j) (v : C.scheme.below (effC J j) → ExtOrd) :
    R.lowC hj v R.capL = v (R.capC hj) := rfl

include R in
theorem selfVis_N_of_effC {j : ℕ} (hj : N ≤ j) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) :
    SelfVis N γ := hγ.mono (le_min hj R.N_le)

include R in
theorem selfVis_effP_of_effC {j : ℕ} {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) :
    SelfVis (effP nP j).2 γ := hγ.mono (R.effP_snd_le_effC j)

include R in
/-- An `N`-visible cut is permissible at the request scheme's own effective grade. -/
theorem selfVis_effP_of_N (j : ℕ) {β : ExtOrd} (hβ : SelfVis N β) : SelfVis (effP nP j).2 β :=
  hβ.mono (R.effP_snd_le_N j)

/-! ## The present portion of the face -/

/-- A face cell present at cutoff `j` as a present request field. -/
def reqFace {j : ℕ} (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j) :
    P.scheme.below (effP nP j) :=
  ⟨a.1, ⟨Finset.subset_univ _, le_min h (gradeP_le a.1)⟩⟩

/-- The private copy of a face cell present at cutoff `j` as a present private field. -/
def privFace {j : ℕ} (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j) :
    C.scheme.below (effC J j) :=
  ⟨(R.face a).1, ⟨Finset.subset_univ _, le_min ((R.face_grade a).trans_le h) (gradeC_le _)⟩⟩

theorem reqFace_val {j : ℕ} (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j) :
    (R.reqFace a h).1 = a.1 := rfl

theorem privFace_val {j : ℕ} (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j) :
    (R.privFace a h).1 = (R.face a).1 := rfl

theorem reqFace_congr {j : ℕ} {a a' : P.scheme.below (R.A, R.KA)} (e : a = a')
    (h : P.scheme.grade a.1 ≤ j) (h' : P.scheme.grade a'.1 ≤ j) :
    R.reqFace a h = R.reqFace a' h' := by
  subst e; rfl

theorem privFace_congr {j : ℕ} {a a' : P.scheme.below (R.A, R.KA)} (e : a = a')
    (h : P.scheme.grade a.1 ≤ j) (h' : P.scheme.grade a'.1 ≤ j) :
    R.privFace a h = R.privFace a' h' := by
  subst e; rfl

/-- Every face cell is present once the cap is. -/
theorem face_grade_le_of_N {j : ℕ} (hj : N ≤ j) (a : P.scheme.below (R.A, R.KA)) :
    P.scheme.grade a.1 ≤ j := a.2.2.trans (R.KA_lt_N.le.trans hj)

/-- The present portion `(A, min KA j)` of the face at cutoff `j`. -/
theorem face_le_effP {j : ℕ} : GradedLe (R.A, min R.KA j) (effP nP j) :=
  ⟨Finset.subset_univ _, le_min (min_le_right _ _) ((min_le_left _ _).trans R.KA_le)⟩

theorem face_le_effC {j : ℕ} : GradedLe (R.A', min R.KA j) (effC J j) :=
  ⟨Finset.subset_univ _, le_min (min_le_right _ _)
    ((min_le_left _ _).trans (R.KA_lt_N.le.trans R.N_le))⟩

/-- No face cell is present when the present portion has grade zero. -/
theorem face_absent {j : ℕ} (hk : ¬ 0 < min R.KA j) (a : P.scheme.below (R.A, R.KA))
    (h : P.scheme.grade a.1 ≤ j) : False :=
  hk (lt_min ((P.scheme.grade_pos a.1).trans_le a.2.2) ((P.scheme.grade_pos a.1).trans_le h))

/-- A private section read on the present portion of the request copy of the face. -/
def faceSec {j : ℕ} (v : C.scheme.below (effC J j) → ExtOrd)
    (a : P.scheme.below (R.A, min R.KA j)) : ExtOrd :=
  v (R.privFace (R.faceLift (min_le_left _ _) a) (a.2.2.trans (min_le_right _ _)))

/-- A request section read on the present portion of the private copy of the face. -/
def faceCSec {j : ℕ} (u : P.scheme.below (effP nP j) → ExtOrd)
    (b : C.scheme.below (R.A', min R.KA j)) : ExtOrd :=
  u (R.reqFace (R.face.symm (R.faceLift' (min_le_left _ _) b))
    (by rw [R.face_symm_grade]; exact b.2.2.trans (min_le_right _ _)))

theorem faceSec_respects {j : ℕ} {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v) :
    RespectsSemanticsBelow P.rows (R.A, min R.KA j) (R.faceSec v) :=
  (R.faceAt_respects (min_le_left _ _) _).mp (hv.mono R.face_le_effC)

theorem faceCSec_respects {j : ℕ} {u : P.scheme.below (effP nP j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effP nP j) u) :
    RespectsSemanticsBelow C.rows (R.A', min R.KA j) (R.faceCSec u) := by
  refine (R.faceAt_respects (min_le_left _ _) (R.faceCSec u)).mpr ?_
  have heq : (fun a : P.scheme.below (R.A, min R.KA j) =>
      R.faceCSec u (R.faceAt (min_le_left _ _) a)) =
      fun a => u (CellScheme.below.mono R.face_le_effP a) := by
    funext a
    unfold faceCSec
    congr 1
    apply Subtype.ext
    change (R.face.symm (R.faceLift' _ (R.faceAt _ a))).1 = a.1
    have h : R.faceLift' (min_le_left R.KA j) (R.faceAt (min_le_left _ _) a) =
        R.face (R.faceLift (min_le_left _ _) a) := rfl
    rw [h, Equiv.symm_apply_apply]
    rfl
  rw [heq]
  exact hu.mono R.face_le_effP

theorem lowC_face {j : ℕ} (hj : N ≤ j) (v : C.scheme.below (effC J j) → ExtOrd)
    (a : P.scheme.below (R.A, R.KA)) :
    R.lowC hj v (R.lowFace a) = v (R.privFace a (R.face_grade_le_of_N hj a)) := rfl

/-! ## States and admissibility -/

/-- A state at cutoff `j`: the present numerical sections, the gate, and the numerical
persistent shadows of every field (present or future). -/
structure State (R : Ref I nP N J P C) (j : ℕ) where
  /-- The current request section. -/
  u : P.scheme.below (effP nP j) → ExtOrd
  /-- The current private section. -/
  v : C.scheme.below (effC J j) → ExtOrd
  /-- The free grade-one gate. -/
  gate : ExtOrd
  /-- The persistent grade-one shadow of every request field. -/
  shadowP : Cell P.scheme → ExtOrd
  /-- The persistent grade-one shadow of every private field. -/
  shadowC : Cell C.scheme → ExtOrd

/-- **Admissibility** (notes32 §4): lawful sections, the literal common face on its present
portion (at every cutoff), `1`-visible gate and shadows, shadows carrying the present numerical
supports, the support guard (11), and the numerical relation (10) whenever the cap is present,
the gate is positive and the cap is positive. -/
structure Admissible {j : ℕ} (st : R.State j) : Prop where
  u_respects : RespectsSemanticsBelow P.rows (effP nP j) st.u
  v_respects : RespectsSemanticsBelow C.rows (effC J j) st.v
  face : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
    st.u (R.reqFace a h) = st.v (R.privFace a h)
  gate_vis : SelfVis 1 st.gate
  shadowP_vis : ∀ d, SelfVis 1 (st.shadowP d)
  shadowC_vis : ∀ d, SelfVis 1 (st.shadowC d)
  shadowP_iff : ∀ d : P.scheme.below (effP nP j), st.shadowP d.1 ≠ ⊥ ↔ st.u d ≠ ⊥
  shadowC_iff : ∀ d : C.scheme.below (effC J j), st.shadowC d.1 ≠ ⊥ ↔ st.v d ≠ ⊥
  support : st.gate ≠ ⊥ → st.shadowC R.cap ≠ ⊥ →
    (∀ i, st.shadowC (R.ref i) ≠ ⊥) ∧ ∀ d, st.shadowP d ≠ ⊥ ↔ R.p d ≠ ⊥
  relation : ∀ (hj : N ≤ j), st.gate ≠ ⊥ → st.v (R.capC hj) ≠ ⊥ →
    ∀ d : P.scheme.below (effP nP j),
      min (st.u d) (R.cut (R.lowC hj st.v)) = R.sel (R.lowC hj st.v) d.1

/-- In an active admissible state the restricted private section is active for the selector. -/
theorem Admissible.active {j : ℕ} {st : R.State j} (hst : R.Admissible st) (hj : N ≤ j)
    (hg : st.gate ≠ ⊥) (hc : st.v (R.capC hj) ≠ ⊥) : R.Active (R.lowC hj st.v) := by
  obtain ⟨href, hsupp⟩ := hst.support hg ((hst.shadowC_iff (R.capC hj)).mpr hc)
  refine ⟨R.lowC_respects hj hst.v_respects, hc, fun i => ?_, ?_⟩
  · exact (hst.shadowC_iff (CellScheme.below.mono (R.capLe hj) (R.lowRef i))).mp (href i)
  · intro a ha
    have hu : st.u (R.reqFace a (R.face_grade_le_of_N hj a)) = ⊥ := by
      by_contra hne
      exact (hsupp a.1).mp ((hst.shadowP_iff _).mpr hne) ha
    rw [R.lowC_face, ← hst.face a (R.face_grade_le_of_N hj a), hu]

/-! ## Cap receipts, persistence at a positive cap, and the bottom-cap state -/

/-- **Cap receipts**: the gate and every shadow of the new state agree with the old ones below
the comparison cap `γ`. -/
def CapReceipts {j : ℕ} (γ : ExtOrd) (st st₁ : R.State j) : Prop :=
  min st₁.gate γ = min st.gate γ ∧ (∀ d, min (st₁.shadowP d) γ = min (st.shadowP d) γ) ∧
    ∀ d, min (st₁.shadowC d) γ = min (st.shadowC d) γ

theorem capReceipts_bot {j : ℕ} (st st₁ : R.State j) : R.CapReceipts ⊥ st st₁ :=
  ⟨by rw [min_bot_right, min_bot_right], fun _ => by rw [min_bot_right, min_bot_right],
    fun _ => by rw [min_bot_right, min_bot_right]⟩

theorem capReceipts_of_eq {j : ℕ} (γ : ExtOrd) {st st₁ : R.State j} (hg : st₁.gate = st.gate)
    (hP : st₁.shadowP = st.shadowP) (hC : st₁.shadowC = st.shadowC) : R.CapReceipts γ st st₁ :=
  ⟨by rw [hg], fun _ => by rw [hP], fun _ => by rw [hC]⟩

/-- **Persistence**: at a positive cap the gate and every shadow are retained; new lawful
sections agreeing with the old ones below the cap, with the literal face and the relation, form
an admissible state. -/
theorem admissible_persist {j : ℕ} {st : R.State j} (hst : R.Admissible st) {γ : ExtOrd}
    (hγ : γ ≠ ⊥) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁)
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁)
    (hu : ∀ d, min (u₁ d) γ = min (st.u d) γ) (hv : ∀ d, min (v₁ d) γ = min (st.v d) γ)
    (hface : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      u₁ (R.reqFace a h) = v₁ (R.privFace a h))
    (hrel : ∀ (hj : N ≤ j), st.gate ≠ ⊥ → v₁ (R.capC hj) ≠ ⊥ →
      ∀ d : P.scheme.below (effP nP j),
        min (u₁ d) (R.cut (R.lowC hj v₁)) = R.sel (R.lowC hj v₁) d.1) :
    R.Admissible ⟨u₁, v₁, st.gate, st.shadowP, st.shadowC⟩ where
  u_respects := hu₁
  v_respects := hv₁
  face := hface
  gate_vis := hst.gate_vis
  shadowP_vis := hst.shadowP_vis
  shadowC_vis := hst.shadowC_vis
  shadowP_iff d := by
    rw [hst.shadowP_iff d]
    exact not_congr (bottom_pattern_of_cap_agreement hγ hu d).symm
  shadowC_iff d := by
    rw [hst.shadowC_iff d]
    exact not_congr (bottom_pattern_of_cap_agreement hγ hv d).symm
  support := hst.support
  relation := hrel

open Classical in
/-- **The bottom-cap state**: the gate switched off, the shadows of the present fields
recomputed as the `1`-visible roundings of the new sections, the shadows of the future fields
retained. -/
noncomputable def offState {j : ℕ} (st : R.State j) (u₁ : P.scheme.below (effP nP j) → ExtOrd)
    (v₁ : C.scheme.below (effC J j) → ExtOrd) : R.State j where
  u := u₁
  v := v₁
  gate := ⊥
  shadowP d := if h : GradedLe (P.scheme.cell d) (effP nP j) then
    extVisibilityReplace (u₁ ⟨d, h⟩) 1 1 else st.shadowP d
  shadowC d := if h : GradedLe (C.scheme.cell d) (effC J j) then
    extVisibilityReplace (v₁ ⟨d, h⟩) 1 1 else st.shadowC d

open Classical in
theorem admissible_off {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    {u₁ : P.scheme.below (effP nP j) → ExtOrd} {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁)
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁)
    (hface : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      u₁ (R.reqFace a h) = v₁ (R.privFace a h)) :
    R.Admissible (R.offState st u₁ v₁) where
  u_respects := hu₁
  v_respects := hv₁
  face := hface
  gate_vis := selfVis_bot 1
  shadowP_vis d := by
    change SelfVis 1 (if h : GradedLe (P.scheme.cell d) (effP nP j) then
      extVisibilityReplace (u₁ ⟨d, h⟩) 1 1 else st.shadowP d)
    split_ifs
    · exact TopSupport.selfVis_evr_self 1 _
    · exact hst.shadowP_vis d
  shadowC_vis d := by
    change SelfVis 1 (if h : GradedLe (C.scheme.cell d) (effC J j) then
      extVisibilityReplace (v₁ ⟨d, h⟩) 1 1 else st.shadowC d)
    split_ifs
    · exact TopSupport.selfVis_evr_self 1 _
    · exact hst.shadowC_vis d
  shadowP_iff d := by
    change (if h : GradedLe (P.scheme.cell d.1) (effP nP j) then
      extVisibilityReplace (u₁ ⟨d.1, h⟩) 1 1 else st.shadowP d.1) ≠ ⊥ ↔ u₁ d ≠ ⊥
    rw [dite_eq_left d.2]
    exact not_congr (evr_eq_bot_iff 1 1)
  shadowC_iff d := by
    change (if h : GradedLe (C.scheme.cell d.1) (effC J j) then
      extVisibilityReplace (v₁ ⟨d.1, h⟩) 1 1 else st.shadowC d.1) ≠ ⊥ ↔ v₁ d ≠ ⊥
    rw [dite_eq_left d.2]
    exact not_congr (evr_eq_bot_iff 1 1)
  support h := (h rfl).elim
  relation _ h := (h rfl).elim

/-! ## Installing a face prescription by old bountifulness -/

/-- Old `P`-bountifulness installs a lawful private face prescription into a request section at
a permissible cap, on the present portion of the face; nothing is done when that portion is
empty. -/
theorem exists_installP {j : ℕ} {u : P.scheme.below (effP nP j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effP nP j) u)
    {v₁ : C.scheme.below (effC J j) → ExtOrd} (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁)
    {γ : ExtOrd} (hγ : SelfVis (effP nP j).2 γ)
    (hcompat : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      min (u (R.reqFace a h)) γ = min (v₁ (R.privFace a h)) γ) :
    ∃ u₁ : P.scheme.below (effP nP j) → ExtOrd, RespectsSemanticsBelow P.rows (effP nP j) u₁ ∧
      (∀ d, min (u₁ d) γ = min (u d) γ) ∧
      ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
        u₁ (R.reqFace a h) = v₁ (R.privFace a h) := by
  by_cases hk : 0 < min R.KA j
  · obtain ⟨u₁, hu₁, hcap, hface⟩ := P.bountiful.extend (R.face_mem hk (min_le_left _ _))
      (effP_mem (hk.trans_le (min_le_right _ _))) R.face_le_effP (R.faceSec_respects hv₁) hu hγ
      (fun a => hcompat (R.faceLift (min_le_left _ _) a) (a.2.2.trans (min_le_right _ _)))
    exact ⟨u₁, hu₁, hcap, fun a h => hface ⟨a.1, ⟨a.2.1, le_min a.2.2 h⟩⟩⟩
  · exact ⟨u, hu, fun _ => rfl, fun a h => (R.face_absent hk a h).elim⟩

/-- Old `C`-bountifulness installs a lawful request face prescription into a private section at
a permissible cap, on the present portion of the face; nothing is done when that portion is
empty. -/
theorem exists_installC {j : ℕ} {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v)
    {u₁ : P.scheme.below (effP nP j) → ExtOrd} (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁)
    {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hcompat : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      min (v (R.privFace a h)) γ = min (u₁ (R.reqFace a h)) γ) :
    ∃ v₁ : C.scheme.below (effC J j) → ExtOrd, RespectsSemanticsBelow C.rows (effC J j) v₁ ∧
      (∀ d, min (v₁ d) γ = min (v d) γ) ∧
      ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
        u₁ (R.reqFace a h) = v₁ (R.privFace a h) := by
  by_cases hk : 0 < min R.KA j
  · obtain ⟨v₁, hv₁, hcap, hface⟩ := C.bountiful.extend (R.face_mem' hk (min_le_left _ _))
      (R.effC_mem' (hk.trans_le (min_le_right _ _))) R.face_le_effC (R.faceCSec_respects hu₁) hv
      hγ (by
        intro b
        have hb : P.scheme.grade (R.face.symm (R.faceLift' (min_le_left _ _) b)).1 ≤ j := by
          rw [R.face_symm_grade]; exact b.2.2.trans (min_le_right _ _)
        have h := hcompat (R.face.symm (R.faceLift' (min_le_left _ _) b)) hb
        have e : R.privFace (R.face.symm (R.faceLift' (min_le_left _ _) b)) hb =
            CellScheme.below.mono R.face_le_effC b := by
          apply Subtype.ext
          change (R.face (R.face.symm (R.faceLift' _ b))).1 = b.1
          rw [Equiv.apply_symm_apply]
          rfl
        rw [e] at h
        exact h)
    refine ⟨v₁, hv₁, hcap, fun a h => ?_⟩
    have hb : GradedLe (C.scheme.cell (R.face a).1) (R.A', min R.KA j) :=
      ⟨(R.face a).2.1, le_min ((R.face_grade a).trans_le a.2.2) ((R.face_grade a).trans_le h)⟩
    have h1 := hface ⟨(R.face a).1, hb⟩
    have e : R.face.symm (R.faceLift' (min_le_left _ _) ⟨(R.face a).1, hb⟩) = a := by
      change R.face.symm (R.face a) = a
      exact Equiv.symm_apply_apply _ _
    unfold faceCSec at h1
    rw [R.reqFace_congr e _ h] at h1
    exact h1.symm
  · exact ⟨v, hv, fun _ => rfl, fun a h => (R.face_absent hk a h).elim⟩

/-! ## Clipping the coordinates of grade at least `N` -/

theorem clip_cap {j : ℕ} (hj : N ≤ j) (γ : ExtOrd) (v : C.scheme.below (effC J j) → ExtOrd) :
    R.lowC hj (clip (N := N) γ v) R.capL = min (R.lowC hj v R.capL) γ := by
  change min (v (R.capC hj)) (clipCap N γ (C.scheme.grade R.cap)) = _
  rw [R.grade_cap, clipCap_of_le le_rfl]
  rfl

theorem clip_ref {j : ℕ} (hj : N ≤ j) (γ : ExtOrd) (v : C.scheme.below (effC J j) → ExtOrd)
    (i : I) : R.lowC hj (clip (N := N) γ v) (R.lowRef i) = R.lowC hj v (R.lowRef i) :=
  clip_of_lt γ v (R.ref_grade_lt i)

theorem clip_face {j : ℕ} (γ : ExtOrd) (v : C.scheme.below (effC J j) → ExtOrd)
    (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j) :
    clip (N := N) γ v (R.privFace a h) = v (R.privFace a h) :=
  clip_of_lt γ v (by rw [R.privFace_val, R.face_grade]; exact a.2.2.trans_lt R.KA_lt_N)

/-! ## The private-context-prescribed fibre (notes32 §5) -/

/-- **The private fibre**: an independently lawful private prescription `v₁` agreeing with the
current private section below a permissible cap `γ` lifts to an admissible state retaining `v₁`
literally, the whole request cap vector `u ∧ γ`, the entire common face, the cap receipts of the
gate and of every shadow — and, at a positive cap, the gate and every shadow literally.  The only
extension operation is old `P`-bountifulness. -/
theorem exists_private_lift {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    {v₁ : C.scheme.below (effC J j) → ExtOrd} (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁)
    {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (v₁ d) γ = min (st.v d) γ) :
    ∃ st₁ : R.State j, R.Admissible st₁ ∧ st₁.v = v₁ ∧ (∀ d, min (st₁.u d) γ = min (st.u d) γ) ∧
      R.CapReceipts γ st st₁ ∧
      (γ ≠ ⊥ → st₁.gate = st.gate ∧ st₁.shadowP = st.shadowP ∧ st₁.shadowC = st.shadowC) := by
  have hcompat : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      min (st.u (R.reqFace a h)) γ = min (v₁ (R.privFace a h)) γ := by
    intro a h
    rw [hst.face a h]
    exact (hagree _).symm
  by_cases hbot : γ = ⊥
  · -- bottom cap: switch the gate off
    subst hbot
    obtain ⟨u₁, hu₁, hcap, hface⟩ := R.exists_installP hst.u_respects hv₁ (selfVis_bot _) hcompat
    exact ⟨R.offState st u₁ v₁, R.admissible_off hst hu₁ hv₁ hface, rfl, hcap,
      R.capReceipts_bot _ _, fun h => absurd rfl h⟩
  have hγP : SelfVis (effP nP j).2 γ := R.selfVis_effP_of_effC hγ
  have hpat := bottom_pattern_of_cap_agreement hbot hagree
  by_cases hact : ∃ hj : N ≤ j, st.gate ≠ ⊥ ∧ st.v (R.capC hj) ≠ ⊥
  · obtain ⟨hj, hg, hc⟩ := hact
    have hγN : SelfVis N γ := R.selfVis_N_of_effC hj hγ
    have hA₀ := Admissible.active R hst hj hg hc
    have hrel₀ := hst.relation hj hg hc
    have hA₁ : R.Active (R.lowC hj v₁) :=
      ⟨R.lowC_respects hj hv₁, fun h => hc ((hpat _).mp h),
        fun i h => hA₀.ref_pos i ((hpat _).mp h), fun a ha => (hpat _).mpr (hA₀.face_bot a ha)⟩
    have hVγ : (fun d => min (R.lowC hj v₁ d) γ) = fun d => min (R.lowC hj st.v d) γ :=
      funext fun d => hagree _
    have hcutγ : min (R.cut (R.lowC hj v₁)) γ = min (R.cut (R.lowC hj st.v)) γ := by
      rw [← R.cut_min hγN, ← R.cut_min hγN, hVγ]
    have hselγ : ∀ e, min (R.sel (R.lowC hj v₁) e) γ = min (R.sel (R.lowC hj st.v) e) γ := by
      intro e
      rw [← R.sel_min hγN, ← R.sel_min hγN, hVγ]
    have hcutvis : SelfVis N (R.cut (R.lowC hj v₁)) :=
      R.selfVis_cut (Active.selfVis_cap R hA₁)
    by_cases hβ : R.cut (R.lowC hj v₁) ≤ γ
    · -- the cut is at most the cap: extend from the old ambient at `γ`
      obtain ⟨u₁, hu₁, hcap, hface⟩ := R.exists_installP hst.u_respects hv₁ hγP hcompat
      refine ⟨⟨u₁, v₁, st.gate, st.shadowP, st.shadowC⟩,
        R.admissible_persist hst hbot hu₁ hv₁ hcap hagree hface ?_, rfl, hcap,
        R.capReceipts_of_eq γ rfl rfl rfl, fun _ => ⟨rfl, rfl, rfl⟩⟩
      intro hj' _ _ d
      change min (u₁ d) (R.cut (R.lowC hj v₁)) = R.sel (R.lowC hj v₁) d.1
      have hβ' : R.cut (R.lowC hj v₁) = min (R.cut (R.lowC hj st.v)) γ := by
        rw [← hcutγ, min_eq_left hβ]
      calc min (u₁ d) (R.cut (R.lowC hj v₁))
          = min (min (u₁ d) γ) (R.cut (R.lowC hj v₁)) := by rw [min_assoc, min_eq_right hβ]
        _ = min (min (st.u d) γ) (R.cut (R.lowC hj v₁)) := by rw [hcap d]
        _ = min (st.u d) (R.cut (R.lowC hj v₁)) := by rw [min_assoc, min_eq_right hβ]
        _ = min (min (st.u d) (R.cut (R.lowC hj st.v))) γ := by rw [hβ', min_assoc]
        _ = min (R.sel (R.lowC hj st.v) d.1) γ := by rw [hrel₀ d]
        _ = min (R.sel (R.lowC hj v₁) d.1) γ := (hselγ d.1).symm
        _ = R.sel (R.lowC hj v₁) d.1 := min_eq_left ((R.sel_le_cut _ d.1).trans hβ)
    · -- the cap is below the cut: extend from the lawful selector at the cut
      have hγβ : γ ≤ R.cut (R.lowC hj v₁) := (not_le.mp hβ).le
      obtain ⟨u₁, hu₁, hcap₁, hface₁⟩ := R.exists_installP
        (u := fun d => R.sel (R.lowC hj v₁) d.1) ((Active.sel_respects R hA₁).toBelow _) hv₁
        (R.selfVis_effP_of_N j hcutvis) (by
          intro a h
          change min (R.sel (R.lowC hj v₁) a.1) (R.cut (R.lowC hj v₁)) =
            min (v₁ (R.privFace a h)) (R.cut (R.lowC hj v₁))
          rw [Active.sel_face R hA₁ a, R.lowC_face, min_assoc, min_self])
      have hrel₁ : ∀ d, min (u₁ d) (R.cut (R.lowC hj v₁)) = R.sel (R.lowC hj v₁) d.1 := by
        intro d
        rw [hcap₁ d]
        exact min_eq_left (R.sel_le_cut _ d.1)
      have hcap : ∀ d, min (u₁ d) γ = min (st.u d) γ := by
        intro d
        calc min (u₁ d) γ
            = min (min (u₁ d) (R.cut (R.lowC hj v₁))) γ := by
              rw [min_assoc, min_eq_right hγβ]
          _ = min (R.sel (R.lowC hj v₁) d.1) γ := by rw [hrel₁ d]
          _ = min (R.sel (R.lowC hj st.v) d.1) γ := hselγ d.1
          _ = min (min (st.u d) (R.cut (R.lowC hj st.v))) γ := by rw [hrel₀ d]
          _ = min (st.u d) (min (R.cut (R.lowC hj v₁)) γ) := by rw [min_assoc, hcutγ]
          _ = min (st.u d) γ := by rw [min_eq_right hγβ]
      refine ⟨⟨u₁, v₁, st.gate, st.shadowP, st.shadowC⟩,
        R.admissible_persist hst hbot hu₁ hv₁ hcap hagree hface₁ ?_, rfl, hcap,
        R.capReceipts_of_eq γ rfl rfl rfl, fun _ => ⟨rfl, rfl, rfl⟩⟩
      intro _ _ _ d
      exact hrel₁ d
  · -- inactive: plain matching-face bountifulness; the relation stays vacuous
    obtain ⟨u₁, hu₁, hcap, hface⟩ := R.exists_installP hst.u_respects hv₁ hγP hcompat
    refine ⟨⟨u₁, v₁, st.gate, st.shadowP, st.shadowC⟩,
      R.admissible_persist hst hbot hu₁ hv₁ hcap hagree hface ?_, rfl, hcap,
      R.capReceipts_of_eq γ rfl rfl rfl, fun _ => ⟨rfl, rfl, rfl⟩⟩
    intro hj hg hc
    exact absurd ⟨hj, hg, fun h => hc ((hpat _).mpr h)⟩ hact

/-! ## The request-prescribed fibre (notes32 §6) -/

/-- **The clipped request state**: a lawful request prescription agreeing with the current one
below a positive permissible cap, together with a lawful private section carrying the prescribed
face and agreeing with the current one below the cap, give an admissible state after clipping the
private coordinates of grade at least `N` at the cap; the clipped section retains the private cap
vector. -/
theorem admissible_clip {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    {u₁ : P.scheme.below (effP nP j) → ExtOrd} (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁)
    {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (u₁ d) γ = min (st.u d) γ)
    (hbot : γ ≠ ⊥) {v₀ : C.scheme.below (effC J j) → ExtOrd}
    (hv₀ : RespectsSemanticsBelow C.rows (effC J j) v₀) (hcap₀ : ∀ d, min (v₀ d) γ = min (st.v d) γ)
    (hface₀ : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      u₁ (R.reqFace a h) = v₀ (R.privFace a h)) :
    R.Admissible ⟨u₁, clip (N := N) γ v₀, st.gate, st.shadowP, st.shadowC⟩ ∧
      ∀ d, min (clip (N := N) γ v₀ d) γ = min (st.v d) γ := by
  have hclip : ∀ d, min (clip (N := N) γ v₀ d) γ = min (st.v d) γ := fun d => by
    rw [clip_agree, hcap₀ d]
  refine ⟨R.admissible_persist hst hbot hu₁ (clip_respects hγ hv₀) hagree hclip
    (fun a h => by rw [hface₀ a h, R.clip_face]) ?_, hclip⟩
  intro hj hg hc d
  have hγN : SelfVis N γ := R.selfVis_N_of_effC hj hγ
  have hcap' : R.lowC hj (clip (N := N) γ v₀) R.capL = min (R.lowC hj v₀ R.capL) γ :=
    R.clip_cap hj γ v₀
  have href' : ∀ i, R.lowC hj (clip (N := N) γ v₀) (R.lowRef i) = R.lowC hj v₀ (R.lowRef i) :=
    R.clip_ref hj γ v₀
  have hcut₁ : R.cut (R.lowC hj (clip (N := N) γ v₀)) = min (R.cut (R.lowC hj v₀)) γ :=
    R.cut_clip hcap' href'
  have hsel₁ : R.sel (R.lowC hj (clip (N := N) γ v₀)) d.1 =
      min (R.sel (R.lowC hj v₀) d.1) γ :=
    R.sel_clip hcap' href' d.1
  have hV₀γ : (fun e => min (R.lowC hj v₀ e) γ) = fun e => min (R.lowC hj st.v e) γ :=
    funext fun e => hcap₀ _
  have hcutγ : min (R.cut (R.lowC hj v₀)) γ = min (R.cut (R.lowC hj st.v)) γ := by
    rw [← R.cut_min hγN, ← R.cut_min hγN, hV₀γ]
  have hselγ : min (R.sel (R.lowC hj v₀) d.1) γ = min (R.sel (R.lowC hj st.v) d.1) γ := by
    rw [← R.sel_min hγN, ← R.sel_min hγN, hV₀γ]
  have hc₀ : st.v (R.capC hj) ≠ ⊥ := by
    intro h
    apply hc
    change R.lowC hj (clip (N := N) γ v₀) R.capL = ⊥
    rw [hcap']
    change min (v₀ (R.capC hj)) γ = ⊥
    rw [hcap₀, h, min_bot_left]
  have hrel₀ := hst.relation hj hg hc₀ d
  calc min (u₁ d) (R.cut (R.lowC hj (clip (N := N) γ v₀)))
      = min (min (u₁ d) γ) (R.cut (R.lowC hj v₀)) := by
        rw [hcut₁, min_comm (R.cut _) γ, ← min_assoc]
    _ = min (min (st.u d) γ) (R.cut (R.lowC hj v₀)) := by rw [hagree d]
    _ = min (st.u d) (min (R.cut (R.lowC hj st.v)) γ) := by
        rw [min_assoc, min_comm γ, hcutγ]
    _ = min (R.sel (R.lowC hj st.v) d.1) γ := by rw [← min_assoc, hrel₀]
    _ = R.sel (R.lowC hj (clip (N := N) γ v₀)) d.1 := by rw [hsel₁, hselγ]

/-- **The request fibre**: a lawful request prescription `u₁` agreeing with the current request
section below a permissible cap `γ` lifts to an admissible state retaining `u₁` literally, the
whole private cap vector `v ∧ γ`, the entire common face, the cap receipts — and, at a positive
cap, the gate and every shadow literally.  Old `C`-bountifulness installs the face; clipping the
coordinates of grade at least `N` at `γ` restores the relation. -/
theorem exists_request_lift {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    {u₁ : P.scheme.below (effP nP j) → ExtOrd} (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁)
    {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (u₁ d) γ = min (st.u d) γ) :
    ∃ st₁ : R.State j, R.Admissible st₁ ∧ st₁.u = u₁ ∧ (∀ d, min (st₁.v d) γ = min (st.v d) γ) ∧
      R.CapReceipts γ st st₁ ∧
      (γ ≠ ⊥ → st₁.gate = st.gate ∧ st₁.shadowP = st.shadowP ∧ st₁.shadowC = st.shadowC) := by
  have hcompat : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      min (st.v (R.privFace a h)) γ = min (u₁ (R.reqFace a h)) γ := by
    intro a h
    rw [← hst.face a h]
    exact (hagree _).symm
  obtain ⟨v₀, hv₀, hcap₀, hface₀⟩ := R.exists_installC hst.v_respects hu₁ hγ hcompat
  by_cases hbot : γ = ⊥
  · subst hbot
    exact ⟨R.offState st u₁ v₀, R.admissible_off hst hu₁ hv₀ hface₀, rfl, hcap₀,
      R.capReceipts_bot _ _, fun h => absurd rfl h⟩
  obtain ⟨hadm, hclip⟩ := R.admissible_clip hst hu₁ hγ hagree hbot hv₀ hcap₀ hface₀
  exact ⟨⟨u₁, clip (N := N) γ v₀, st.gate, st.shadowP, st.shadowC⟩, hadm, rfl, hclip,
    R.capReceipts_of_eq γ rfl rfl rfl, fun _ => ⟨rfl, rfl, rfl⟩⟩

/-! ## The actual state -/

/-- The actual pair — the donor on the request scheme and the actual private labelling — with
the gate on and the shadows the `1`-visible roundings of the actual values, at any cutoff. -/
noncomputable def actualState (j : ℕ) : R.State j where
  u d := R.p d.1
  v d := R.vact d.1
  gate := ⊤
  shadowP d := extVisibilityReplace (R.p d) 1 1
  shadowC d := extVisibilityReplace (R.vact d) 1 1

/-- The actual pair is admissible with a positive gate (notes32 §8, first step): it matches on
the face and satisfies the relation by `sel_actual`. -/
theorem actual_admissible (j : ℕ) : R.Admissible (R.actualState j) where
  u_respects := R.p_respects.toBelow _
  v_respects := R.vact_respects.toBelow _
  face a _ := (R.face_actual a).symm
  gate_vis := TopSupport.selfVis_top_ext 1
  shadowP_vis _ := TopSupport.selfVis_evr_self 1 _
  shadowC_vis _ := TopSupport.selfVis_evr_self 1 _
  shadowP_iff _ := not_congr (evr_eq_bot_iff 1 1)
  shadowC_iff _ := not_congr (evr_eq_bot_iff 1 1)
  support _ _ := ⟨fun i => by
    change extVisibilityReplace (R.vact (R.ref i)) 1 1 ≠ ⊥
    rw [R.vact_ref, ne_eq, evr_eq_bot_iff]
    exact ofOrd_ne_bot _, fun _ => not_congr (evr_eq_bot_iff 1 1)⟩
  relation _ _ _ d := by
    change min (R.p d.1) (R.cut R.vactL) = R.sel R.vactL d.1
    exact (R.sel_actual d.1).symm

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CappedDonorContext
section _Consolidated_002

/-! # The receiving input from an actual model (notes32 §1, the adapter)

The capped-donor reference data `CappedDonor.Ref` — hence the receiving-input family and both
fibres of `Knight/CappedDonorReceiving.lean` — **obtained from an actual model**: a model `R`,
a realized root tuple `t` of type `p`, and a lawful stage-`α` donor `q`, a coface of `p` (the
request scheme on `A + x` with the actual tuple's type on `A`).

* The **requests** are the block and offset of every proper donor label (`donorRequests`,
  `mem_donorRequests`); their blocks are non-successors below the stage (`donorRequests_ok`).
  The block list `blocks q` may be empty: no representative is then required.
* The **private context** is the reference context with the endpoint margin
  (`exists_referenceContext_margin`, floor `n + 1`), of arity `J = C.m ≥ N`; its cap is the
  full-scope grade-`N` controller `FullController` dominating the reference cap, so the
  acquisition face is the whole context here (`C₀ = univ`).
* The **common face** is literal: the root type is the restriction of the context along the
  projection (the model's consistency clause) and of the donor along the initial segment (the
  coface condition), so `commonFace` / `commonFace_respects` supply the identification and its
  lawfulness transport **at every grade** (`commonFace_grade`, `commonFace_val_congr`), and the
  labels agree on the face (`face_actual`) by `StageType.label_castCell`.  The root arity is
  arbitrary: `KA = n`, with `n = 0` the empty root (the empty face is visible).

`exists_ref` packages all of this: the reference data exists with the donor as `p`, the actual
context labelling as `vact` and the controller as `cap`.  The only model clauses used are those
of the existing reference-context construction (Uniformity, High-Grade Dominance) and
consistency; the margin is supplied by the same High-Grade Dominance step with a larger finite
bound, so no branch is left unsupplied.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CellScheme.restrictFace

namespace CappedDonor

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}

/-! ## The requests of a donor -/

/-- The block request of a proper label: its block and offset. -/
noncomputable def properRequest : ExtOrd → Option BlockRequest
  | some (some β) => some ⟨limitPart β, finitePart β⟩
  | _ => none

theorem properRequest_ofOrd (β : Ordinal.{0}) :
    properRequest (ofOrd β) = some ⟨limitPart β, finitePart β⟩ := rfl

theorem properRequest_eq_some {x : ExtOrd} {r : BlockRequest} (h : properRequest x = some r) :
    ∃ β : Ordinal.{0}, x = ofOrd β ∧ r = ⟨limitPart β, finitePart β⟩ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact nomatch h
  · exact nomatch h
  · rw [properRequest_ofOrd] at h
    exact ⟨β, rfl, (Option.some.inj h).symm⟩

/-- The requests of a donor: the block and offset of each proper label. -/
noncomputable def donorRequests (q : S α.1 (n + 1)) : List BlockRequest :=
  (List.finRange q.scheme.scheme.card).filterMap fun d => properRequest (q.label d)

theorem mem_donorRequests {q : S α.1 (n + 1)} {r : BlockRequest} :
    r ∈ donorRequests q ↔ ∃ (d : Cell q.scheme.scheme) (β : Ordinal.{0}),
      q.label d = ofOrd β ∧ r = ⟨limitPart β, finitePart β⟩ := by
  unfold donorRequests
  rw [List.mem_filterMap]
  constructor
  · rintro ⟨d, -, hd⟩
    obtain ⟨β, hβ, hr⟩ := properRequest_eq_some hd
    exact ⟨d, β, hβ, hr⟩
  · rintro ⟨d, β, hβ, rfl⟩
    exact ⟨d, List.mem_finRange d, by rw [hβ, properRequest_ofOrd]⟩

/-- The limit part of an ordinal is a non-successor (ported from the reviewer's private lemma in
`FiniteBlockBridge`, with attribution). -/
theorem isNonSuccessor_limitPart (δ : Ordinal.{0}) : IsNonSuccessor (limitPart δ) := by
  by_cases h0 : limitPart δ = 0
  · exact Or.inl h0
  · refine Or.inr ?_
    rw [Order.isSuccLimit_iff]
    refine ⟨by simpa using h0, (Ordinal.isSuccPrelimit_iff_omega0_dvd).2 ?_⟩
    exact ⟨δ / Ordinal.omega0, rfl⟩

/-- The requested blocks are non-successors below the stage. -/
theorem donorRequests_ok (q : S α.1 (n + 1)) :
    ∀ r ∈ donorRequests q, IsNonSuccessor r.block ∧ r.block < α.1 := by
  intro r hr
  obtain ⟨d, β, hβ, rfl⟩ := mem_donorRequests.mp hr
  refine ⟨isNonSuccessor_limitPart β, ?_⟩
  rcases q.label_bound d with h | h
  · rw [hβ, ofOrd_lt_ofOrd] at h
    exact (limitPart_le β).trans_lt h
  · rw [hβ] at h
    exact absurd h (ofOrd_ne_top β)

open Classical in
/-- The blocks of a request list. -/
noncomputable def blocksOf (reqs : List BlockRequest) : Finset Ordinal.{0} :=
  reqs.toFinset.image BlockRequest.block

open Classical in
theorem mem_blocksOf {reqs : List BlockRequest} {μ : Ordinal.{0}} :
    μ ∈ blocksOf reqs ↔ ∃ r ∈ reqs, r.block = μ := by
  unfold blocksOf
  simp only [Finset.mem_image, List.mem_toFinset]

/-- The requested blocks of a donor. -/
noncomputable def blocks (q : S α.1 (n + 1)) : Finset Ordinal.{0} := blocksOf (donorRequests q)

theorem mem_blocks {q : S α.1 (n + 1)} {μ : Ordinal.{0}} :
    μ ∈ blocks q ↔ ∃ r ∈ donorRequests q, r.block = μ := mem_blocksOf

/-- The comparison-only block-zero request (audit18 §5): block `0`, requested offset `0`; the
actual offset of its representative is observed by the context construction. -/
def zeroRequest : BlockRequest := ⟨0, 0⟩

/-- Block zero is a non-successor below every limit stage. -/
theorem zeroRequest_ok : Value.IsNonSuccessor zeroRequest.block ∧ zeroRequest.block < α.1 :=
  ⟨Or.inl rfl, by
    rcases eq_or_ne α.1 0 with h | h
    · exact absurd (by rw [h, ← Ordinal.bot_eq_zero]; exact isMin_bot) α.2.not_isMin
    · exact pos_iff_ne_zero.mpr h⟩

/-! ## The reference data from the model -/

/-- **The receiving input from a reference context**: over a realized root tuple `t` of type `p`
(any arity, the empty root included), a lawful donor `q`, a coface of `p`, and a reference
context with the endpoint margin for a request list containing the donor's requests, there are a
full-scope grade-`N` controller and capped-donor reference data over the blocks of the list whose
donor is `q`, whose actual private labelling is the context's, and whose cap is the controller.
Extra requests are
**comparison-only references**: representatives acquired and their offsets observed before the
threshold is chosen.  This form exports the geometric receipts of the construction: the block map
is the block itself (`μ = Subtype.val`), the faces, representatives and offsets are the context's,
and the face identification is the literal common face `commonFace`. -/
theorem ref_of_referenceContext' (hM : R.IsModel) (p : S α.1 n)
    (hp : R.eval t = some p) (q : S α.1 (n + 1)) (hq : IsCoface p q) {reqs : List BlockRequest}
    (hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1)
    (hsub : ∀ r ∈ donorRequests q, r ∈ reqs) (C : ReferenceContext R t reqs)
    (hNmin : n + 1 < C.N) (hcap_pos : ⊥ < C.p₀.label C.capBase)
    (hmargin : ∀ r ∈ reqs, ofOrd (r.block + C.N) < C.p₀.label C.capBase) :
    ∃ (F : C.FullController) (Rf : Ref ↥(blocksOf reqs) n C.N C.m q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n ∧
      Rf.A' = Finset.univ.image C.proj ∧ Rf.A = Finset.univ.image Fin.castSuccEmb ∧
      Rf.μ = Subtype.val ∧ Rf.C₀ = Finset.univ ∧ Rf.ref = (fun i => C.repBase i.1) ∧
      Rf.off = (fun i => C.repOff i.1) ∧
      ∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
        (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
        (hvC : Finset.univ.image C.proj ∈ C.p₀.scheme.scheme.plan)
        (hC : C.p₀.scheme.restrictFace C.proj hvC = p.scheme),
        HEq Rf.face (commonFace Fin.castSuccEmb hvP hP C.proj hvC hC n) := by
  classical
  obtain ⟨F⟩ := C.exists_fullController
  -- the consistency clause: the root type is the restriction of the context along the projection
  have hcons : typeMap C.proj C.p₀ = some p := by
    have h := hM.consistent C.ctx C.p₀ C.proj C.eval_ctx
    rw [C.proj_ctx, hp, knightTower_pull] at h
    exact h.symm
  have hvC : Finset.univ.image C.proj ∈ C.p₀.scheme.scheme.plan :=
    (typeMap_isSome_iff _ _).mp (by rw [hcons]; rfl)
  have hC' : C.p₀.restrictFace C.proj hvC = p := by
    have h := hcons
    rw [typeMap_eq_some _ _ hvC, Option.some.injEq] at h
    exact h
  -- the coface condition: the root type is the restriction of the donor along the initial face
  have hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan := hq.extendsDomain.visible
  have hP' : q.restrictFace Fin.castSuccEmb hvP = p := by
    have h : typeMap Fin.castSuccEmb q = some p := hq
    rw [typeMap_eq_some _ _ hvP, Option.some.injEq] at h
    exact h
  have hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme := congrArg StageType.scheme hP'
  have hC : C.p₀.scheme.restrictFace C.proj hvC = p.scheme := congrArg StageType.scheme hC'
  -- the controller's grade is at most the context arity
  have hNm : C.N ≤ C.m := by
    have h := C.p₀.scheme.scheme.grade_le_card_scope F.cell
    rw [show C.p₀.scheme.scheme.grade F.cell = C.N from congrArg Prod.snd F.index,
      show C.p₀.scheme.scheme.scope F.cell = Finset.univ from congrArg Prod.fst F.index,
      Finset.card_univ, Fintype.card_fin] at h
    exact h
  -- each block is the block of a request
  have hblk : ∀ i : ↥(blocksOf reqs), ∃ r ∈ reqs, r.block = i.1 := fun i =>
    mem_blocksOf.mp i.2
  refine ⟨F, {
    arity_lt := hNmin
    N_le := hNm
    μ := Subtype.val
    μ_limit := fun i => by
      obtain ⟨r, hr, hrb⟩ := hblk i
      rw [← hrb]
      exact limitPart_eq_self_of_isNonSuccessor (hreqs r hr).1
    μ_inj := Subtype.val_injective
    ref := fun i => C.repBase i.1
    off := fun i => C.repOff i.1
    off_lt := fun i => by
      obtain ⟨r, hr, hrb⟩ := hblk i
      have h := C.rep_off_lt r hr
      rwa [hrb] at h
    C₀ := Finset.univ
    cap := F.cell
    cap_cell := F.index
    ref_scope := fun _ => Finset.subset_univ _
    vact := C.p₀.label
    vact_respects := C.p₀.respects
    vact_ref := fun i => by
      obtain ⟨r, hr, hrb⟩ := hblk i
      have h := C.rep_label r hr
      rwa [hrb] at h
    cap_pos := hcap_pos.trans_le F.dominates
    margin := fun i => by
      obtain ⟨r, hr, hrb⟩ := hblk i
      have h := hmargin r hr
      rw [hrb] at h
      exact h.trans_le F.dominates
    p := q.label
    p_respects := q.respects
    p_code := fun d hb ht => by
      rcases ExtOrd.cases (q.label d) with h | h | ⟨β, hβ⟩
      · exact absurd h hb
      · exact absurd h ht
      have hr : (⟨limitPart β, finitePart β⟩ : BlockRequest) ∈ reqs :=
        hsub _ (mem_donorRequests.mpr ⟨d, β, hβ, rfl⟩)
      refine ⟨⟨limitPart β, mem_blocksOf.mpr ⟨_, hr, rfl⟩⟩, finitePart β, C.offset_lt _ hr, ?_⟩
      rw [hβ]
      exact congrArg ofOrd (decomposition β).symm
    A := Finset.univ.image Fin.castSuccEmb
    A' := Finset.univ.image C.proj
    KA := n
    A_mem := hvP
    A'_mem := hvC
    KA_le_card := by
      rw [Finset.card_image_of_injective _ Fin.castSuccEmb.injective, Finset.card_univ,
        Fintype.card_fin]
    KA_le_card' := by
      rw [Finset.card_image_of_injective _ C.proj.injective, Finset.card_univ, Fintype.card_fin]
    A'_sub := Finset.subset_univ _
    face := commonFace Fin.castSuccEmb hvP hP C.proj hvC hC n
    face_grade := commonFace_grade Fin.castSuccEmb hvP hP C.proj hvC hC n
    face_actual := fun a => by
      rw [commonFace_val]
      exact (StageType.label_castCell hC'.symm _).trans ((StageType.label_castCell hP' _).trans
        (congrArg q.label (toCell_belowEquiv_symm_val _ _ _ _ a)))
    face_respects := fun k hk r => by
      refine (commonFace_respects Fin.castSuccEmb hvP hP C.proj hvC hC k r).trans ?_
      refine Iff.of_eq (congrArg (RespectsSemanticsBelow q.scheme.rows _) (funext fun a => ?_))
      congr 1
      apply Subtype.ext
      exact commonFace_val_congr Fin.castSuccEmb hvP hP C.proj hvC hC k a _ rfl }, rfl, rfl, rfl,
    rfl, rfl, rfl, rfl, rfl, rfl, rfl, hvP, hP, hvC, hC, HEq.rfl⟩

/-- **The receiving input from a reference context** (the geometric receipts of
`ref_of_referenceContext'` dropped). -/
theorem ref_of_referenceContext (hM : R.IsModel) (p : S α.1 n)
    (hp : R.eval t = some p) (q : S α.1 (n + 1)) (hq : IsCoface p q) {reqs : List BlockRequest}
    (hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1)
    (hsub : ∀ r ∈ donorRequests q, r ∈ reqs) (C : ReferenceContext R t reqs)
    (hNmin : n + 1 < C.N) (hcap_pos : ⊥ < C.p₀.label C.capBase)
    (hmargin : ∀ r ∈ reqs, ofOrd (r.block + C.N) < C.p₀.label C.capBase) :
    ∃ (F : C.FullController) (Rf : Ref ↥(blocksOf reqs) n C.N C.m q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n ∧
      Rf.A' = Finset.univ.image C.proj := by
  obtain ⟨F, Rf, h1, h2, h3, h4, h5, -⟩ :=
    ref_of_referenceContext' hM p hp q hq hreqs hsub C hNmin hcap_pos hmargin
  exact ⟨F, Rf, h1, h2, h3, h4, h5⟩

/-- **The receiving input exists in every model, for any request list containing the donor's
requests** (the reference context with the margin, then `ref_of_referenceContext`). -/
theorem exists_ref_of_reqs (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q) (reqs : List BlockRequest)
    (hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1)
    (hsub : ∀ r ∈ donorRequests q, r ∈ reqs) :
    ∃ (C : ReferenceContext R t reqs) (F : C.FullController)
      (Rf : Ref ↥(blocksOf reqs) n C.N C.m q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n := by
  obtain ⟨C, hNmin, hcap_pos, hmargin⟩ :=
    exists_referenceContext_margin hM p hp reqs hreqs (n + 1)
  obtain ⟨F, Rf, h1, h2, h3, h4, -⟩ :=
    ref_of_referenceContext hM p hp q hq hreqs hsub C hNmin hcap_pos hmargin
  exact ⟨C, F, Rf, h1, h2, h3, h4⟩

/-- **The receiving input exists in every model** (the donor's own requests). -/
theorem exists_ref (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q) :
    ∃ (C : ReferenceContext R t (donorRequests q)) (F : C.FullController)
      (Rf : Ref ↥(blocks q) n C.N C.m q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n :=
  exists_ref_of_reqs hM p hp q hq (donorRequests q) (donorRequests_ok q) fun _ h => h

/-- **The comparison-only reference** (audit18 §5): with the block-zero request added, the
reference data always has a block (`0`), so the actual cut is positive — with no proper donor
block, `cut vact = N` instead of bottom.  The order of choices is the context construction's:
acquire the representative, observe its offset, choose the threshold above it, request the
controller.  This changes the chosen reference data; it does not make the empty maximum
positive. -/
theorem exists_ref_zero (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q) :
    ∃ (C : ReferenceContext R t (zeroRequest :: donorRequests q)) (F : C.FullController)
      (Rf : Ref ↥(blocksOf (zeroRequest :: donorRequests q)) n C.N C.m q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n ∧
      (0 : Ordinal.{0}) ∈ blocksOf (zeroRequest :: donorRequests q) ∧ ⊥ < Rf.cut Rf.vactL := by
  obtain ⟨C, F, Rf, hp', hv, hc, hKA⟩ := exists_ref_of_reqs hM p hp q hq
    (zeroRequest :: donorRequests q) (by
      intro r hr
      rcases List.mem_cons.mp hr with rfl | hr
      · exact zeroRequest_ok
      · exact donorRequests_ok q r hr)
    (fun r hr => List.mem_cons_of_mem _ hr)
  have h0 : (0 : Ordinal.{0}) ∈ blocksOf (zeroRequest :: donorRequests q) :=
    mem_blocksOf.mpr ⟨zeroRequest, List.mem_cons_self, rfl⟩
  refine ⟨C, F, Rf, hp', hv, hc, hKA, h0, ?_⟩
  rw [Rf.cut_actual]
  exact (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)).trans_le
    (Finset.le_sup (f := fun i : ↥(blocksOf (zeroRequest :: donorRequests q)) =>
      ofOrd (Rf.μ i + C.N)) (Finset.mem_univ ⟨0, h0⟩))

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CappedDonorFields
section _Consolidated_003

/-! # The complete field vector of the receiving family (the compiler-facing adapter)

The receiving-input family of `Knight/CappedDonorReceiving.lean` read as **one fixed field
inventory** with numerical and persistent components, the cross-grade restriction of states, and
the non-top readback of notes32 §8.

**Field inventory** (`Field`): one field per request cell (`req`), one per private cell
(`priv`), and the gate.  Each field has a grade (`Field.grade`): the cell's grade, and `1` for
the gate.  A field is *present* at cutoff `j` when its grade is at most `j`
(`present_req_iff`, `present_priv_iff`: the request and private lower sets `effP`, `effC` are
exactly the present cells).  A state at cutoff `j` has

* a **numerical value** at every present field (`State.numeric`), and
* a **persistent value** at every field, present or future (`State.persistent`): the gate itself
  and the numerical `1`-visible shadows.

For an admissible state the numerical value of a present field is self-visible at the field's
grade (`numeric_selfVis`), every persistent value is `1`-visible (`persistent_selfVis`), and the
persistent value of a present field carries exactly the field's numerical support
(`persistent_ne_bot_iff`).  The cap receipts of both fibres are receipts for **every** persistent
field, present or not (`capReceipts_iff`).

**Restriction across grades** (`restrict`): lowering the cutoff drops the numerical fields above
it and retains every persistent field; admissibility is preserved (`Admissible.restrict`) — the
face, the guard and the relation are forgotten only where their fields disappear — and the
persistent vector is unchanged (`restrict_persistent`), the numerical vector is the restriction
(`restrict_numeric`); restriction is coherent (`restrict_restrict`, `restrict_self`).

**Non-top readback** (notes32 §8, the receiving half): in any admissible state at a cutoff where
the cap is present, with a positive gate and with the actual cap and reference values, every
request field with a non-top donor label reads back the donor label literally, every donor-top
field reads at least the actual cut, and every donor-bottom field is bottom
(`nonTop_readback`).  The cut is `cut_actual`, the maximum of the reference-block endpoints —
not the private cap — so this is proper-cut correctness at the block endpoints; with no proper
block the cut is bottom and bottom-label correctness comes from the support guard alone, not from
cancellation at a positive cut.  The existence of a physical probe realizing such a state is a
separate obligation, not asserted here.

**Where the numerical relation first activates.**  Every request field has grade below `N`, so
the request vector is complete at cutoff `N - 1`, before the cap is numerically present; at the
step `N - 1 → N` only the private fields of grade `N` are added.  The cross-grade completion
property at that step is not derived here from the two same-grade fibres.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

namespace CappedDonor

/-! ## The field inventory -/

/-- The field inventory: request fields, private fields, and the gate. -/
inductive Field {nP J : ℕ} (P : SemScheme (nP + 1)) (C : SemScheme J)
  | req (d : Cell P.scheme)
  | priv (d : Cell C.scheme)
  | gate

variable {nP J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}

/-- The grade of a field: the cell's grade, and `1` for the gate. -/
def Field.grade : Field P C → ℕ
  | .req d => P.scheme.grade d
  | .priv d => C.scheme.grade d
  | .gate => 1

/-- A request cell is present at cutoff `j` exactly when its grade is at most `j`. -/
theorem present_req_iff (j : ℕ) (d : Cell P.scheme) :
    GradedLe (P.scheme.cell d) (effP nP j) ↔ P.scheme.grade d ≤ j :=
  ⟨fun h => h.2.trans (min_le_left _ _),
    fun h => ⟨Finset.subset_univ _, le_min h (Ref.gradeP_le d)⟩⟩

/-- A private cell is present at cutoff `j` exactly when its grade is at most `j`. -/
theorem present_priv_iff (j : ℕ) (d : Cell C.scheme) :
    GradedLe (C.scheme.cell d) (effC J j) ↔ C.scheme.grade d ≤ j :=
  ⟨fun h => h.2.trans (min_le_left _ _), fun h => ⟨Finset.subset_univ _, le_min h (gradeC_le d)⟩⟩

namespace Ref

variable {I : Type*} [Fintype I] {N : ℕ} {R : Ref I nP N J P C}

/-- The numerical value of a present field. -/
def State.numeric {j : ℕ} (st : R.State j) : (f : Field P C) → f.grade ≤ j → ExtOrd
  | .req d, h => st.u ⟨d, (present_req_iff j d).mpr h⟩
  | .priv d, h => st.v ⟨d, (present_priv_iff j d).mpr h⟩
  | .gate, _ => st.gate

/-- The persistent value of every field: the gate and the numerical shadows. -/
def State.persistent {j : ℕ} (st : R.State j) : Field P C → ExtOrd
  | .req d => st.shadowP d
  | .priv d => st.shadowC d
  | .gate => st.gate

/-- Numerical values are self-visible at their field's grade. -/
theorem Admissible.numeric_selfVis {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (f : Field P C) (h : f.grade ≤ j) : SelfVis f.grade (st.numeric f h) := by
  cases f with
  | req d => exact (hst.u_respects.orderly ⟨d, (present_req_iff j d).mpr h⟩).symm
  | priv d => exact (hst.v_respects.orderly ⟨d, (present_priv_iff j d).mpr h⟩).symm
  | gate => exact hst.gate_vis

/-- Persistent values are `1`-visible. -/
theorem Admissible.persistent_selfVis {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (f : Field P C) : SelfVis 1 (st.persistent f) := by
  cases f with
  | req d => exact hst.shadowP_vis d
  | priv d => exact hst.shadowC_vis d
  | gate => exact hst.gate_vis

/-- The persistent value of a present field carries exactly its numerical support. -/
theorem Admissible.persistent_ne_bot_iff {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (f : Field P C) (h : f.grade ≤ j) : st.persistent f ≠ ⊥ ↔ st.numeric f h ≠ ⊥ := by
  cases f with
  | req d => exact hst.shadowP_iff ⟨d, (present_req_iff j d).mpr h⟩
  | priv d => exact hst.shadowC_iff ⟨d, (present_priv_iff j d).mpr h⟩
  | gate => exact Iff.rfl

/-- The cap receipts are receipts for every persistent field, present or future. -/
theorem capReceipts_iff {j : ℕ} (γ : ExtOrd) (st st₁ : R.State j) :
    R.CapReceipts γ st st₁ ↔
      ∀ f : Field P C, min (st₁.persistent f) γ = min (st.persistent f) γ := by
  constructor
  · rintro ⟨hg, hP, hC⟩ f
    cases f with
    | req d => exact hP d
    | priv d => exact hC d
    | gate => exact hg
  · intro h
    exact ⟨h .gate, fun d => h (.req d), fun d => h (.priv d)⟩

/-! ## Restriction across grades -/

theorem effP_mono {j' j : ℕ} (h : j' ≤ j) : GradedLe (effP nP j') (effP nP j) :=
  ⟨Finset.Subset.refl _, min_le_min_right _ h⟩

theorem effC_mono {j' j : ℕ} (h : j' ≤ j) : GradedLe (effC J j') (effC J j) :=
  ⟨Finset.Subset.refl _, min_le_min_right _ h⟩

/-- **Restriction to a lower cutoff**: the numerical fields above the cutoff are dropped, every
persistent field is retained. -/
def restrict {j' j : ℕ} (h : j' ≤ j) (st : R.State j) : R.State j' where
  u d := st.u (CellScheme.below.mono (effP_mono h) d)
  v d := st.v (CellScheme.below.mono (effC_mono h) d)
  gate := st.gate
  shadowP := st.shadowP
  shadowC := st.shadowC

theorem restrict_persistent {j' j : ℕ} (h : j' ≤ j) (st : R.State j) :
    (restrict h st).persistent = st.persistent := by
  funext f
  cases f <;> rfl

theorem restrict_numeric {j' j : ℕ} (h : j' ≤ j) (st : R.State j) (f : Field P C)
    (hf : f.grade ≤ j') : (restrict h st).numeric f hf = st.numeric f (hf.trans h) := by
  cases f <;> rfl

theorem restrict_self {j : ℕ} (st : R.State j) : restrict le_rfl st = st := rfl

theorem restrict_restrict {j'' j' j : ℕ} (h' : j'' ≤ j') (h : j' ≤ j) (st : R.State j) :
    restrict h' (restrict h st) = restrict (h'.trans h) st := rfl

/-- **Admissibility is preserved by restriction**: the face, the support guard and the relation
are inherited wherever their fields remain present. -/
theorem Admissible.restrict {j' j : ℕ} (h : j' ≤ j) {st : R.State j} (hst : R.Admissible st) :
    R.Admissible (restrict h st) where
  u_respects := hst.u_respects.mono (effP_mono h)
  v_respects := hst.v_respects.mono (effC_mono h)
  face a ha := hst.face a (ha.trans h)
  gate_vis := hst.gate_vis
  shadowP_vis := hst.shadowP_vis
  shadowC_vis := hst.shadowC_vis
  shadowP_iff d := hst.shadowP_iff (CellScheme.below.mono (effP_mono h) d)
  shadowC_iff d := hst.shadowC_iff (CellScheme.below.mono (effC_mono h) d)
  support := hst.support
  relation hj hg hc d := hst.relation (hj.trans h) hg hc (CellScheme.below.mono (effP_mono h) d)

/-! ## The non-top readback (notes32 §8) -/

/-- The cut depends only on the cap and reference values. -/
theorem cut_congr {v₁ v₂ : R.Low → ExtOrd} (hcap : v₁ R.capL = v₂ R.capL)
    (href : ∀ i, v₁ (R.lowRef i) = v₂ (R.lowRef i)) : R.cut v₁ = R.cut v₂ := by
  unfold cut
  simp only [hcap, href]

/-- The selector depends only on the cap and reference values. -/
theorem sel_congr {v₁ v₂ : R.Low → ExtOrd} (hcap : v₁ R.capL = v₂ R.capL)
    (href : ∀ i, v₁ (R.lowRef i) = v₂ (R.lowRef i)) (d : Cell P.scheme) :
    R.sel v₁ d = R.sel v₂ d := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · rw [R.sel_of_proper h, R.sel_of_proper h, cut_congr hcap href, href]
  by_cases hb : R.p d = ⊥
  · rw [R.sel_of_bot hb, R.sel_of_bot hb]
  · have ht := not_not.mp fun ht => h ⟨hb, ht⟩
    rw [R.sel_of_top ht, R.sel_of_top ht, cut_congr hcap href]

/-- **The non-top readback**: an admissible state with the cap present, a positive gate, and the
actual cap and reference values reads every non-top donor label back literally, every donor-top
field at least at the actual cut, and every donor-bottom field as bottom.  The cut is the maximum
of the reference-block endpoints (`cut_actual`); donor-bottom correctness comes from the support
guard, which also covers the empty block list. -/
theorem nonTop_readback {j : ℕ} (hj : N ≤ j) {st : R.State j} (hst : R.Admissible st)
    (hg : st.gate ≠ ⊥) (hcap : st.v (R.capC hj) = R.vact R.cap)
    (href : ∀ i, st.v (CellScheme.below.mono (R.capLe hj) (R.lowRef i)) = R.vact (R.ref i)) :
    (∀ d : P.scheme.below (effP nP j), R.p d.1 ≠ ⊤ → st.u d = R.p d.1) ∧
      (∀ d : P.scheme.below (effP nP j), R.p d.1 = ⊤ → R.cut R.vactL ≤ st.u d) := by
  have hc : st.v (R.capC hj) ≠ ⊥ := by rw [hcap]; exact ne_bot_of_gt R.cap_pos
  have hrel := hst.relation hj hg hc
  have hcut : R.cut (R.lowC hj st.v) = R.cut R.vactL := cut_congr hcap href
  have hsel : ∀ d, R.sel (R.lowC hj st.v) d = R.sel R.vactL d := sel_congr hcap href
  -- the support guard: the request section has the donor's bottom pattern
  obtain ⟨-, hsupp⟩ := hst.support hg ((hst.shadowC_iff (R.capC hj)).mpr hc)
  have hpat : ∀ d : P.scheme.below (effP nP j), st.u d = ⊥ ↔ R.p d.1 = ⊥ := fun d =>
    not_iff_not.mp ((hst.shadowP_iff d).symm.trans (hsupp d.1))
  refine ⟨fun d ht => ?_, fun d ht => ?_⟩
  · by_cases hb : R.p d.1 = ⊥
    · rw [hb]; exact (hpat d).mpr hb
    · have hlt := R.p_lt_cut_actual ⟨hb, ht⟩
      have h := hrel d
      rw [hcut, hsel, R.sel_actual, min_eq_left hlt.le] at h
      rcases le_total (st.u d) (R.cut R.vactL) with hle | hle
      · rwa [min_eq_left hle] at h
      · rw [min_eq_right hle] at h
        exact absurd h hlt.ne'
  · have h := hrel d
    rw [hcut, hsel, R.sel_actual, ht, min_top_left] at h
    exact (min_eq_right_iff.mp h)

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CappedDonorSource
section _Consolidated_004

/-! # The synchronized source-profile family and its normalization (the source-family adapter)

The **source profiles** are the specialization of the receiving family of
`Knight/CappedDonorReceiving.lean` in which the two-component state is one field vector: the
persistent value of every *present* field is the `1`-visible rounding of its numerical value
(`Synchronized`), while the persistent values of *future* fields are retained as they are.  Such
a state is determined by its single source vector `State.sourceProfile` (numerical values at
present fields, persistent values at future fields): `persistent = R₁ ∘ sourceProfile`
(`Synchronized`, `synchronized_iff`).

This is a specialization of the source family only.  Arbitrary physical sections are **not**
required to satisfy it (a positive persistent shadow with a bottom numerical owner at an inactive
controller is a legitimate physical section but not a source profile); nothing here extracts a
source profile from a physical section, and no positive-continuability filtering is imposed.

* **Resynchronization** (`resync`): recompute the present persistent fields from the numerical
  values, retain the future ones.  It preserves admissibility (`Admissible.resync`) and makes any
  admissible state synchronized (`resync_synchronized`); when the numerical fields agree with a
  synchronized state below a permissible cap, the cap receipts of every persistent field survive
  resynchronization (`resync_capReceipts`).
* **Both same-grade fibres on source profiles** (`exists_private_lift_sync`,
  `exists_request_lift_sync`): the general fibres followed by resynchronization — the lifted
  state is admissible and synchronized, retains the prescription literally and the other section
  below the cap, and carries **complete cap receipts** for every persistent field, present or
  future.  At bottom cap the general fibres already resynchronize (`offState`).
* **Normalization preservation** (`mapState`, `Admissible.map`, `Synchronized.map`): applying a
  bottom-reflecting normalized witness `σ` with suppressor `gTop K`, `K` at least the grades
  currently present and at least `1` (the arity form `K ≥ J` is `Admissible.map_of_arity`), to
  every field —
  the shape of the incoming normalization maps (`FiniteOrbitEmbedding.interpolate`,
  `SourceBlockPadding.pad`; `Admissible.interpolate`, `Admissible.pad`) — preserves admissibility
  and synchronization.  The selector commutes with such maps (`cut_map`, `sel_map`), so the
  numerical relation is preserved exactly; supports are preserved because `σ` reflects bottom.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

namespace CappedDonor

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-! ## The source profile and synchronization -/

/-- A present request cell as a present field. -/
def reqCell {j : ℕ} (d : Cell P.scheme) (h : P.scheme.grade d ≤ j) : P.scheme.below (effP nP j) :=
  ⟨d, (present_req_iff j d).mpr h⟩

/-- A present private cell as a present field. -/
def privCell {j : ℕ} (d : Cell C.scheme) (h : C.scheme.grade d ≤ j) : C.scheme.below (effC J j) :=
  ⟨d, (present_priv_iff j d).mpr h⟩

/-- The single source field vector: numerical values at present fields, persistent values at
future fields. -/
noncomputable def State.sourceProfile {j : ℕ} (st : R.State j) (f : Field P C) : ExtOrd :=
  if h : f.grade ≤ j then st.numeric f h else st.persistent f

theorem State.sourceProfile_of_present {j : ℕ} (st : R.State j) {f : Field P C}
    (h : f.grade ≤ j) : st.sourceProfile f = st.numeric f h := by
  unfold State.sourceProfile; rw [dite_eq_left h]

theorem State.sourceProfile_of_future {j : ℕ} (st : R.State j) {f : Field P C}
    (h : ¬ f.grade ≤ j) : st.sourceProfile f = st.persistent f := by
  unfold State.sourceProfile; rw [dite_eq_right h]

/-- **Synchronized**: every persistent value is the `1`-visible rounding of the source vector. -/
def Synchronized {j : ℕ} (st : R.State j) : Prop :=
  ∀ f : Field P C, st.persistent f = extVisibilityReplace (st.sourceProfile f) 1 1

theorem Synchronized.shadowP {j : ℕ} {st : R.State j} (hs : Synchronized st)
    (d : P.scheme.below (effP nP j)) : st.shadowP d.1 = extVisibilityReplace (st.u d) 1 1 := by
  have h := hs (.req d.1)
  rw [st.sourceProfile_of_present (f := .req d.1) ((present_req_iff j d.1).mp d.2)] at h
  exact h

theorem Synchronized.shadowC {j : ℕ} {st : R.State j} (hs : Synchronized st)
    (d : C.scheme.below (effC J j)) : st.shadowC d.1 = extVisibilityReplace (st.v d) 1 1 := by
  have h := hs (.priv d.1)
  rw [st.sourceProfile_of_present (f := .priv d.1) ((present_priv_iff j d.1).mp d.2)] at h
  exact h

theorem Synchronized.shadowP' {j : ℕ} {st : R.State j} (hs : Synchronized st) (d : Cell P.scheme)
    (h : P.scheme.grade d ≤ j) : st.shadowP d = extVisibilityReplace (st.u (reqCell d h)) 1 1 :=
  hs.shadowP (reqCell d h)

theorem Synchronized.shadowC' {j : ℕ} {st : R.State j} (hs : Synchronized st) (d : Cell C.scheme)
    (h : C.scheme.grade d ≤ j) : st.shadowC d = extVisibilityReplace (st.v (privCell d h)) 1 1 :=
  hs.shadowC (privCell d h)

/-- Synchronization of an admissible state is the synchronization of its present cells. -/
theorem synchronized_iff {j : ℕ} {st : R.State j} (hst : R.Admissible st) :
    Synchronized st ↔
      (∀ d : P.scheme.below (effP nP j), st.shadowP d.1 = extVisibilityReplace (st.u d) 1 1) ∧
      ∀ d : C.scheme.below (effC J j), st.shadowC d.1 = extVisibilityReplace (st.v d) 1 1 := by
  refine ⟨fun hs => ⟨hs.shadowP, hs.shadowC⟩, fun ⟨hP, hC⟩ f => ?_⟩
  by_cases h : f.grade ≤ j
  · rw [st.sourceProfile_of_present h]
    cases f with
    | req d => exact hP ⟨d, (present_req_iff j d).mpr h⟩
    | priv d => exact hC ⟨d, (present_priv_iff j d).mpr h⟩
    | gate => exact hst.gate_vis.symm
  · rw [st.sourceProfile_of_future h]
    exact (hst.persistent_selfVis f).symm

/-! ## Resynchronization -/

/-- Recompute the present persistent fields from the numerical values; retain the future ones. -/
noncomputable def resync {j : ℕ} (st : R.State j) : R.State j where
  u := st.u
  v := st.v
  gate := st.gate
  shadowP d := if h : P.scheme.grade d ≤ j then
    extVisibilityReplace (st.u (reqCell d h)) 1 1 else st.shadowP d
  shadowC d := if h : C.scheme.grade d ≤ j then
    extVisibilityReplace (st.v (privCell d h)) 1 1 else st.shadowC d

theorem resync_shadowP_of_present {j : ℕ} (st : R.State j) (d : Cell P.scheme)
    (h : P.scheme.grade d ≤ j) :
    (resync st).shadowP d = extVisibilityReplace (st.u (reqCell d h)) 1 1 := by
  change (if h : P.scheme.grade d ≤ j then
    extVisibilityReplace (st.u (reqCell d h)) 1 1 else st.shadowP d) = _
  rw [dite_eq_left h]

theorem resync_shadowC_of_present {j : ℕ} (st : R.State j) (d : Cell C.scheme)
    (h : C.scheme.grade d ≤ j) :
    (resync st).shadowC d = extVisibilityReplace (st.v (privCell d h)) 1 1 := by
  change (if h : C.scheme.grade d ≤ j then
    extVisibilityReplace (st.v (privCell d h)) 1 1 else st.shadowC d) = _
  rw [dite_eq_left h]

theorem resync_shadowP_of_future {j : ℕ} (st : R.State j) {d : Cell P.scheme}
    (h : ¬ P.scheme.grade d ≤ j) : (resync st).shadowP d = st.shadowP d := by
  change (if h : P.scheme.grade d ≤ j then _ else st.shadowP d) = _
  rw [dite_eq_right h]

theorem resync_shadowC_of_future {j : ℕ} (st : R.State j) {d : Cell C.scheme}
    (h : ¬ C.scheme.grade d ≤ j) : (resync st).shadowC d = st.shadowC d := by
  change (if h : C.scheme.grade d ≤ j then _ else st.shadowC d) = _
  rw [dite_eq_right h]

/-- Resynchronization preserves every persistent support. -/
theorem resync_shadowP_ne_bot_iff {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (d : Cell P.scheme) : (resync st).shadowP d ≠ ⊥ ↔ st.shadowP d ≠ ⊥ := by
  by_cases h : P.scheme.grade d ≤ j
  · rw [resync_shadowP_of_present st d h]
    exact (not_congr (evr_eq_bot_iff 1 1)).trans (hst.shadowP_iff (reqCell d h)).symm
  · rw [resync_shadowP_of_future st h]

theorem resync_shadowC_ne_bot_iff {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (d : Cell C.scheme) : (resync st).shadowC d ≠ ⊥ ↔ st.shadowC d ≠ ⊥ := by
  by_cases h : C.scheme.grade d ≤ j
  · rw [resync_shadowC_of_present st d h]
    exact (not_congr (evr_eq_bot_iff 1 1)).trans (hst.shadowC_iff (privCell d h)).symm
  · rw [resync_shadowC_of_future st h]

/-- Resynchronization preserves admissibility. -/
theorem Admissible.resync {j : ℕ} {st : R.State j} (hst : R.Admissible st) :
    R.Admissible (resync st) where
  u_respects := hst.u_respects
  v_respects := hst.v_respects
  face := hst.face
  gate_vis := hst.gate_vis
  shadowP_vis d := by
    by_cases h : P.scheme.grade d ≤ j
    · rw [resync_shadowP_of_present st d h]
      exact TopSupport.selfVis_evr_self 1 _
    · rw [resync_shadowP_of_future st h]; exact hst.shadowP_vis d
  shadowC_vis d := by
    by_cases h : C.scheme.grade d ≤ j
    · rw [resync_shadowC_of_present st d h]
      exact TopSupport.selfVis_evr_self 1 _
    · rw [resync_shadowC_of_future st h]; exact hst.shadowC_vis d
  shadowP_iff d := by
    rw [resync_shadowP_of_present st d.1 ((present_req_iff j d.1).mp d.2)]
    exact not_congr (evr_eq_bot_iff 1 1)
  shadowC_iff d := by
    rw [resync_shadowC_of_present st d.1 ((present_priv_iff j d.1).mp d.2)]
    exact not_congr (evr_eq_bot_iff 1 1)
  support hg hc := by
    obtain ⟨href, hsupp⟩ := hst.support hg ((resync_shadowC_ne_bot_iff hst R.cap).mp hc)
    exact ⟨fun i => (resync_shadowC_ne_bot_iff hst _).mpr (href i),
      fun d => (resync_shadowP_ne_bot_iff hst d).trans (hsupp d)⟩
  relation := hst.relation

/-- The resynchronized state of an admissible state is synchronized. -/
theorem resync_synchronized {j : ℕ} {st : R.State j} (hst : R.Admissible st) :
    Synchronized (resync st) :=
  (synchronized_iff hst.resync).mpr
    ⟨fun d => resync_shadowP_of_present st d.1 ((present_req_iff j d.1).mp d.2),
      fun d => resync_shadowC_of_present st d.1 ((present_priv_iff j d.1).mp d.2)⟩

include R in
/-- The comparison cap of a nonempty cutoff is `1`-visible. -/
theorem selfVis_one_of_effC {j : ℕ} (hj : 1 ≤ j) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) :
    SelfVis 1 γ := by
  have hJ : 1 ≤ J := (Nat.succ_pos _).trans_le (R.arity_lt.le.trans R.N_le)
  exact hγ.mono (le_min hj hJ)

include R in
/-- **Cap receipts survive resynchronization**: if the numerical fields of a new admissible state
agree below a permissible cap with those of a synchronized state, and the persistent fields carry
receipts, then the resynchronized new state carries receipts for every persistent field. -/
theorem resync_capReceipts {j : ℕ} {st st₁ : R.State j} (hs : Synchronized st) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hu : ∀ d, min (st₁.u d) γ = min (st.u d) γ)
    (hv : ∀ d, min (st₁.v d) γ = min (st.v d) γ) (hrec : R.CapReceipts γ st st₁) :
    R.CapReceipts γ st (resync st₁) := by
  obtain ⟨hg, hP, hC⟩ := hrec
  refine ⟨hg, fun d => ?_, fun d => ?_⟩
  · by_cases h : P.scheme.grade d ≤ j
    · have h1 : SelfVis 1 γ := selfVis_one_of_effC (R := R) ((P.scheme.grade_pos d).trans_le h) hγ
      rw [resync_shadowP_of_present st₁ d h, hs.shadowP' d h,
        ← evr_min_of_selfVis h1 le_rfl le_rfl, ← evr_min_of_selfVis h1 le_rfl le_rfl,
        hu (reqCell d h)]
    · rw [resync_shadowP_of_future st₁ h]; exact hP d
  · by_cases h : C.scheme.grade d ≤ j
    · have h1 : SelfVis 1 γ := selfVis_one_of_effC (R := R) ((C.scheme.grade_pos d).trans_le h) hγ
      rw [resync_shadowC_of_present st₁ d h, hs.shadowC' d h,
        ← evr_min_of_selfVis h1 le_rfl le_rfl, ← evr_min_of_selfVis h1 le_rfl le_rfl,
        hv (privCell d h)]
    · rw [resync_shadowC_of_future st₁ h]; exact hC d

/-! ## Both same-grade fibres on source profiles -/

/-- **The private fibre on source profiles**: the general private fibre followed by
resynchronization; the lift is admissible and synchronized, with complete cap receipts. -/
theorem exists_private_lift_sync {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (hs : Synchronized st) {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (v₁ d) γ = min (st.v d) γ) :
    ∃ st₁ : R.State j, R.Admissible st₁ ∧ Synchronized st₁ ∧ st₁.v = v₁ ∧
      (∀ d, min (st₁.u d) γ = min (st.u d) γ) ∧ R.CapReceipts γ st st₁ := by
  obtain ⟨st₁, hst₁, hv, hu, hrec, -⟩ := R.exists_private_lift hst hv₁ hγ hagree
  refine ⟨resync st₁, hst₁.resync, resync_synchronized hst₁, hv, hu, ?_⟩
  exact resync_capReceipts (R := R) hs hγ hu (fun d => by rw [hv]; exact hagree d) hrec

/-- **The request fibre on source profiles**: the general request fibre followed by
resynchronization; the lift is admissible and synchronized, with complete cap receipts. -/
theorem exists_request_lift_sync {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (hs : Synchronized st) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (u₁ d) γ = min (st.u d) γ) :
    ∃ st₁ : R.State j, R.Admissible st₁ ∧ Synchronized st₁ ∧ st₁.u = u₁ ∧
      (∀ d, min (st₁.v d) γ = min (st.v d) γ) ∧ R.CapReceipts γ st st₁ := by
  obtain ⟨st₁, hst₁, hu, hv, hrec, -⟩ := R.exists_request_lift hst hu₁ hγ hagree
  refine ⟨resync st₁, hst₁.resync, resync_synchronized hst₁, hu, hv, ?_⟩
  exact resync_capReceipts (R := R) hs hγ (fun d => by rw [hu]; exact hagree d) hv hrec

/-! ## Normalization preservation -/

/-- Apply a scalar map to every field of a state. -/
def mapState {j : ℕ} (σ : ExtOrd → ExtOrd) (st : R.State j) : R.State j where
  u d := σ (st.u d)
  v d := σ (st.v d)
  gate := σ st.gate
  shadowP d := σ (st.shadowP d)
  shadowC d := σ (st.shadowC d)

theorem sourceProfile_map (σ : ExtOrd → ExtOrd) {j : ℕ} (st : R.State j) (f : Field P C) :
    (mapState σ st).sourceProfile f = σ (st.sourceProfile f) := by
  by_cases h : f.grade ≤ j
  · rw [State.sourceProfile_of_present _ h, State.sourceProfile_of_present _ h]
    cases f <;> rfl
  · rw [State.sourceProfile_of_future _ h, State.sourceProfile_of_future _ h]
    cases f <;> rfl

section Map

variable {K : ℕ} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop K) σ)

include hσ

theorem map_comm {k : ℕ} (hk : k ≤ K) (x : ExtOrd) {i : ℕ} (hi : i ≤ k) :
    σ (extVisibilityReplace x k i) = extVisibilityReplace (σ x) k i :=
  hσ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi

theorem selfVis_map {k : ℕ} (hk : k ≤ K) {x : ExtOrd} (h : SelfVis k x) : SelfVis k (σ x) := by
  change extVisibilityReplace (σ x) k k = σ x
  rw [← map_comm hσ hk x le_rfl, h]

theorem map_ne_bot_iff (hbot : ∀ x, σ x = ⊥ → x = ⊥) (x : ExtOrd) : σ x ≠ ⊥ ↔ x ≠ ⊥ :=
  not_congr ⟨hbot x, fun h => by rw [h, hσ.bot]⟩

theorem map_sup (f : I → ExtOrd) :
    σ (Finset.univ.sup f) = Finset.univ.sup fun i => σ (f i) :=
  Finset.apply_sup_eq_sup_comp σ (fun _ _ => hσ.mono.map_max) hσ.bot

/-- The cut commutes with a normalized witness through `N`. -/
theorem cut_map (hN : N ≤ K) (v : R.Low → ExtOrd) : R.cut (fun d => σ (v d)) = σ (R.cut v) := by
  unfold cut
  rw [hσ.mono.map_min, map_sup hσ]
  congr 2
  funext i
  exact (map_comm hσ hN _ le_rfl).symm

/-- The selector commutes with a normalized witness through `N`. -/
theorem sel_map (hN : N ≤ K) (v : R.Low → ExtOrd) (d : Cell P.scheme) :
    R.sel (fun d => σ (v d)) d = σ (R.sel v d) := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · rw [R.sel_of_proper h, R.sel_of_proper h, cut_map hσ hN, hσ.mono.map_min,
      map_comm hσ hN _ (R.poff_lt d h).le]
  by_cases hb : R.p d = ⊥
  · rw [R.sel_of_bot hb, R.sel_of_bot hb, hσ.bot]
  · have ht := not_not.mp fun ht => h ⟨hb, ht⟩
    rw [R.sel_of_top ht, R.sel_of_top ht, cut_map hσ hN]

/-- **Admissibility is preserved by every bottom-reflecting normalized witness through the grades
currently present** (and grade one, for the gate and the persistent fields): lawfulness by
`FiniteOrbitEmbedding.map_respects`, visibility and supports by commutation and bottom reflection,
the relation by `cut_map`/`sel_map` — which needs commutation through `N` only when the cap is
present, i.e. when `N` is among the present grades. -/
theorem Admissible.map {j : ℕ} (hK : (effC J j).2 ≤ K) (h1 : 1 ≤ K)
    (hbot : ∀ x, σ x = ⊥ → x = ⊥) {st : R.State j} (hst : R.Admissible st) :
    R.Admissible (mapState σ st) where
  u_respects := FiniteOrbitEmbedding.map_respects hst.u_respects
    (fun d => d.2.2.trans ((R.effP_snd_le_effC j).trans hK)) hσ hbot
  v_respects := FiniteOrbitEmbedding.map_respects hst.v_respects (fun d => d.2.2.trans hK) hσ hbot
  face a h := congrArg σ (hst.face a h)
  gate_vis := selfVis_map hσ h1 hst.gate_vis
  shadowP_vis d := selfVis_map hσ h1 (hst.shadowP_vis d)
  shadowC_vis d := selfVis_map hσ h1 (hst.shadowC_vis d)
  shadowP_iff d := (map_ne_bot_iff hσ hbot _).trans ((hst.shadowP_iff d).trans
    (map_ne_bot_iff hσ hbot _).symm)
  shadowC_iff d := (map_ne_bot_iff hσ hbot _).trans ((hst.shadowC_iff d).trans
    (map_ne_bot_iff hσ hbot _).symm)
  support hg hc := by
    obtain ⟨href, hsupp⟩ := hst.support ((map_ne_bot_iff hσ hbot _).mp hg)
      ((map_ne_bot_iff hσ hbot _).mp hc)
    exact ⟨fun i => (map_ne_bot_iff hσ hbot _).mpr (href i),
      fun d => (map_ne_bot_iff hσ hbot _).trans (hsupp d)⟩
  relation hj hg hc d := by
    have hN : N ≤ K := (le_min hj R.N_le).trans hK
    have h := hst.relation hj ((map_ne_bot_iff hσ hbot _).mp hg)
      ((map_ne_bot_iff hσ hbot _).mp hc) d
    change min (σ (st.u d)) (R.cut (fun e => σ (R.lowC hj st.v e))) =
      R.sel (fun e => σ (R.lowC hj st.v e)) d.1
    rw [cut_map hσ hN, sel_map hσ hN, ← hσ.mono.map_min, h]

/-- The arity form: a witness through the whole private arity. -/
theorem Admissible.map_of_arity (hK : J ≤ K) (hbot : ∀ x, σ x = ⊥ → x = ⊥) {j : ℕ}
    {st : R.State j} (hst : R.Admissible st) : R.Admissible (mapState σ st) :=
  hst.map hσ ((min_le_right _ _).trans hK)
    ((Nat.succ_pos _).trans_le (R.arity_lt.le.trans (R.N_le.trans hK))) hbot

/-- Synchronization is preserved by every normalized witness through a grade at least `1`. -/
theorem Synchronized.map (hK : 1 ≤ K) {j : ℕ} {st : R.State j} (hs : Synchronized st) :
    Synchronized (mapState σ st) := by
  intro f
  rw [sourceProfile_map σ, ← map_comm hσ hK _ le_rfl, ← hs f]
  cases f <;> rfl

end Map

/-- The incoming block interpolation preserves admissibility. -/
theorem Admissible.interpolate {I' : Type*} [Fintype I'] {K : ℕ} (hK : J ≤ K)
    (μ ν : I' → Ordinal.{0}) (hν : ∀ i, limitPart (ν i) = ν i) {j : ℕ} {st : R.State j}
    (hst : R.Admissible st) :
    R.Admissible (mapState (FiniteOrbitEmbedding.interpolate K μ ν) st) :=
  hst.map_of_arity (FiniteOrbitEmbedding.interpolate_witness K μ ν hν) hK
    (FiniteOrbitEmbedding.interpolate_reflects_bottom K μ ν)

/-- Source-block padding preserves admissibility. -/
theorem Admissible.pad {j : ℕ} {st : R.State j} (hst : R.Admissible st) :
    R.Admissible (mapState SourceBlockPadding.pad st) :=
  hst.map_of_arity (SourceBlockPadding.pad_step J).normalizedWitness le_rfl
    SourceBlockPadding.pad_reflects_bottom

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GrowthFilteredRoot
section _Consolidated_005

/-! # Filtered literal common roots for growth repairs

Restriction identities supply the actual cutoff bijections and lawfulness
transport. Compatibility with a supplied relative datum is an explicit literal
occurrence identity, not an assumption of filtered lawfulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd AmalgamationPlan CappedDonor
noncomputable section

section Nominal
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

def cutoffEquiv (B : Finset ι) (j : ℕ) :
    D.below (B, min j B.card) ≃ D.below (B, j) where
  toFun d := ⟨d.1, d.2.1, (le_min_iff.mp d.2.2).1⟩
  invFun d := ⟨d.1, d.2.1, le_min d.2.2
    ((D.grade_le_card_scope d.1).trans (Finset.card_le_card d.2.1))⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem cutoff_respects {sem : Semantics D} (B : Finset ι) (j : ℕ)
    (p : D.below (B, min j B.card) → ExtOrd) :
    RespectsSemanticsBelow sem (B, min j B.card) p ↔
      RespectsSemanticsBelow sem (B, j) (p ∘ (cutoffEquiv B j).symm) :=
  respects_iff_of_equiv (cutoffEquiv B j) (fun _ => rfl) (fun _ _ => Iff.rfl)
    (fun _ _ _ => rfl) p

/-- Original-scheme lifting at a nominal cutoff, including an empty filtered
root. The output remains on the actual full original lower domain. -/
theorem extend_cutoff {sem : Semantics D} (hb : sem.IsBountiful)
    {B : Finset ι} (hB : B ∈ D.plan) {j : ℕ}
    {p : D.below (B, j) → ExtOrd} {q : D.below (A, j) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (B, j) p)
    (hq : RespectsSemanticsBelow sem (A, j) q)
    {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d, min (q (CellScheme.below.mono
      (show GradedLe (B, j) (A, j) from ⟨D.isPlan.subset_of_mem hB, le_rfl⟩) d)) γ =
        min (p d) γ) :
    ∃ q', RespectsSemanticsBelow sem (A, j) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      ∀ d, q' (CellScheme.below.mono
        (show GradedLe (B, j) (A, j) from ⟨D.isPlan.subset_of_mem hB, le_rfl⟩) d) = p d := by
  by_cases hz : 0 < min j B.card
  · have hsub := D.isPlan.subset_of_mem hB
    have hp' : RespectsSemanticsBelow sem (B, min j B.card)
        (p ∘ cutoffEquiv B j) := (cutoff_respects B j _).mpr hp
    have hq' : RespectsSemanticsBelow sem (A, min j A.card)
        (q ∘ cutoffEquiv A j) := (cutoff_respects A j _).mpr hq
    obtain ⟨r, hr, hcap, hread⟩ := hb.extend
      (Plan.mem_gradedPlan.mpr ⟨hB, hz, min_le_right _ _⟩)
      (Plan.mem_gradedPlan.mpr ⟨D.isPlan.domain_mem,
        hz.trans_le (min_le_min_left j (Finset.card_le_card hsub)), min_le_right _ _⟩)
      ⟨hsub, min_le_min_left j (Finset.card_le_card hsub)⟩ hp' hq'
      (hγ.mono (min_le_left _ _)) (fun d => hag (cutoffEquiv B j d))
    exact ⟨r ∘ (cutoffEquiv A j).symm, (cutoff_respects A j r).mp hr,
      fun d => hcap ((cutoffEquiv A j).symm d),
      fun d => hread ((cutoffEquiv B j).symm d)⟩
  · refine ⟨q, hq, fun _ => rfl, fun d => ?_⟩
    exact (hz ((D.grade_pos d.1).trans_le ((cutoffEquiv B j).symm d).2.2)).elim
end Nominal

variable {n J r : ℕ} {P : SemScheme (n + 1)} {C : SemScheme J}
  (F : SemScheme r) (fP : Fin r ↪ Fin (n + 1))
  (hvP : Finset.univ.image fP ∈ P.scheme.plan) (hP : P.restrictFace fP hvP = F)
  (fC : Fin r ↪ Fin J) (hvC : Finset.univ.image fC ∈ C.scheme.plan)
  (hC : C.restrictFace fC hvC = F)

abbrev rootMap (j : ℕ) := commonFace fP hvP hP fC hvC hC j

theorem rootMap_grade (j : ℕ) (a : P.scheme.below (Finset.univ.image fP, j)) :
    C.scheme.grade (rootMap F fP hvP hP fC hvC hC j a).1 = P.scheme.grade a.1 :=
  commonFace_grade fP hvP hP fC hvC hC j a

theorem rootMap_lawful (j : ℕ) (p : C.scheme.below (Finset.univ.image fC, j) → ExtOrd) :
    RespectsSemanticsBelow C.rows (Finset.univ.image fC, j) p ↔
      RespectsSemanticsBelow P.rows (Finset.univ.image fP, j)
        (fun a => p (rootMap F fP hvP hP fC hvC hC j a)) :=
  commonFace_respects fP hvP hP fC hvC hC j p

/-- The actual relative-data occurrence map, constructed from literal face
restrictions and containment of the private root in the cap's lower domain. -/
def literalKappa (c : Cell C.scheme)
    (hc : GradedLe (Finset.univ.image fC, r) (C.scheme.cell c)) :
    P.scheme.below (Finset.univ.image fP, r) → C.scheme.below (C.scheme.cell c) :=
  fun a => CellScheme.below.mono hc (rootMap F fP hvP hP fC hvC hC r a)

theorem literalKappa_grade (c : Cell C.scheme)
    (hc : GradedLe (Finset.univ.image fC, r) (C.scheme.cell c))
    (a : P.scheme.below (Finset.univ.image fP, r)) :
    C.scheme.grade (literalKappa F fP hvP hP fC hvC hC c hc a).1 = P.scheme.grade a.1 :=
  rootMap_grade F fP hvP hP fC hvC hC r a

theorem literalKappa_lawful (c : Cell C.scheme)
    (hc : GradedLe (Finset.univ.image fC, r) (C.scheme.cell c))
    {s : C.scheme.below (C.scheme.cell c) → ExtOrd}
    (hs : RespectsSemanticsBelow C.rows (C.scheme.cell c) s) :
    RespectsSemanticsBelow P.rows (Finset.univ.image fP, r)
      (fun a => s (literalKappa F fP hvP hP fC hvC hC c hc a)) :=
  (rootMap_lawful F fP hvP hP fC hvC hC r _).mp (hs.mono hc)

/-- Only actual literal geometry is supplied. Grade preservation and all
filtered transports below are derived, not fields of this record. -/
structure RootAttachment (X : RelativeData C.scheme C.rows P.scheme P.rows) where
  root_eq : X.root = (Finset.univ.image fP, r)
  occurrence : ∀ a : P.scheme.below X.root,
    (X.κ a).1 = (rootMap F fP hvP hP fC hvC hC r
      ⟨a.1, root_eq ▸ a.2⟩).1

namespace RootAttachment
variable {F fP hvP hP fC hvC hC}
  {X : RelativeData C.scheme C.rows P.scheme P.rows}
  (R : RootAttachment F fP hvP hP fC hvC hC X)

include R in
theorem grade (a : P.scheme.below X.root) : C.scheme.grade (X.κ a).1 = P.scheme.grade a.1 := by
  rw [R.occurrence a]
  exact rootMap_grade _ _ _ _ _ _ _ _ _

def full {j : ℕ} (a : P.scheme.below (Finset.univ.image fP, j)) :
    P.scheme.below X.root :=
  ⟨a.1, R.root_eq.symm ▸ show GradedLe (P.scheme.cell a.1)
      (Finset.univ.image fP, r) from ⟨a.2.1, by
    change P.scheme.grade a.1 ≤ r
    have h := (P.scheme.grade_le_card_scope a.1).trans (Finset.card_le_card a.2.1)
    simpa only [Finset.card_image_of_injective _ fP.injective, Finset.card_univ,
      Fintype.card_fin] using h⟩⟩

theorem at_occurrence {j : ℕ} (a : P.scheme.below (Finset.univ.image fP, j)) :
    (rootMap F fP hvP hP fC hvC hC j a).1 = (X.κ (R.full a)).1 := by
  rw [R.occurrence]
  exact commonFace_val_congr _ _ _ _ _ _ _ _ _ rfl

def filtered {j : ℕ} (a : P.scheme.below X.root) (hj : P.scheme.grade a.1 ≤ j) :
    P.scheme.below (Finset.univ.image fP, j) :=
  ⟨a.1, (show GradedLe (P.scheme.cell a.1) (Finset.univ.image fP, r) from
    R.root_eq ▸ a.2).1, hj⟩

theorem at_full {j : ℕ} (a : P.scheme.below X.root) (hj : P.scheme.grade a.1 ≤ j) :
    R.full (R.filtered a hj) = a := rfl

end RootAttachment
end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GrowthPreactivation
section _Consolidated_006

/-! # Both growth fibres before activation

Only the original schemes are lifted. Every future coordinate of both complete
vectors remains literal, since the literal common-root maps preserve grades.
Bottom caps, top caps and top prescriptions require no separate positivity
argument. The activation relation is not weakened; it is inactive at this cutoff.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.Growth
open Transform Value ExtOrd AmalgamationPlan
noncomputable section

section Complete
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {j : ℕ} (u : Cell D → ExtOrd)
  {p : D.below (A, j) → ExtOrd}

theorem complete_lawful (hp : RespectsSemanticsBelow sem (A, j) p) :
    RespectsSemanticsBelow sem (A, j) (fun d => complete u p d.1) := by
  simpa only [complete_present] using hp

theorem complete_visible (hu : ∀ d, SelfVis 1 (u d))
    (hp : RespectsSemanticsBelow sem (A, j) p) (d : Cell D) : SelfVis 1 (complete u p d) := by
  by_cases hd : D.grade d ≤ j
  · let e : D.below (A, j) := ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩
    rw [complete_present u p e]
    have h : SelfVis (D.grade d) (p e) := (hp.orderly e).symm
    exact h.mono (D.grade_pos d)
  · rw [complete_future u p d (not_le.mp hd)]
    exact hu d

theorem complete_caps {γ : ExtOrd} (h : ∀ d, min (p d) γ = min (u d.1) γ)
    (d : Cell D) : min (complete u p d) γ = min (u d) γ := by
  by_cases hd : D.grade d ≤ j
  · let e : D.below (A, j) := ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩
    rw [complete_present u p e]
    exact h e
  · rw [complete_future u p d (not_le.mp hd)]
end Complete

variable {n J r : ℕ} {P : SemScheme (n + 1)} {C : SemScheme J}
  {F : SemScheme r} {fP : Fin r ↪ Fin (n + 1)}
  {hvP : Finset.univ.image fP ∈ P.scheme.plan} {hP : P.restrictFace fP hvP = F}
  {fC : Fin r ↪ Fin J} {hvC : Finset.univ.image fC ∈ C.scheme.plan}
  {hC : C.restrictFace fC hvC = F}
  {X : RelativeData C.scheme C.rows P.scheme P.rows}
  (R : RootAttachment F fP hvP hP fC hvC hC X)

namespace RootAttachment

theorem privateIncl (j : ℕ) : GradedLe (Finset.univ.image fC, j) (Finset.univ, j) :=
  ⟨Finset.subset_univ _, le_rfl⟩
theorem donorIncl (j : ℕ) : GradedLe (Finset.univ.image fP, j) (Finset.univ, j) :=
  ⟨Finset.subset_univ _, le_rfl⟩

local notation "aP" => donorIncl (fP := fP)
local notation "aC" => privateIncl (fC := fC)
local notation "e" => rootMap F fP hvP hP fC hvC hC

include R in
theorem shared_at {S : State C.scheme P.scheme} {j : ℕ} (hS : Admitted X j S)
    (a : P.scheme.below (Finset.univ.image fP, j)) :
    S.donorValues a.1 = S.privateValues (e j a).1 := by
  rw [R.at_occurrence a]
  exact hS.shared (R.full a)

def replace {j : ℕ} (S : State C.scheme P.scheme)
    (u : C.scheme.below (Finset.univ, j) → ExtOrd)
    (v : P.scheme.below (Finset.univ, j) → ExtOrd) : State C.scheme P.scheme :=
  ⟨complete S.privateValues u, complete S.donorValues v⟩

include R

theorem replace_shared {j : ℕ} {S : State C.scheme P.scheme} (hS : Admitted X j S)
    (u : C.scheme.below (Finset.univ, j) → ExtOrd)
    (v : P.scheme.below (Finset.univ, j) → ExtOrd)
    (he : ∀ a : P.scheme.below (Finset.univ.image fP, j),
      v (CellScheme.below.mono (aP j) a) = u (CellScheme.below.mono (aC j) (e j a))) :
    ∀ d : P.scheme.below X.root,
      (replace S u v).donorValues d.1 = (replace S u v).privateValues (X.κ d).1 := by
  intro d
  by_cases hd : P.scheme.grade d.1 ≤ j
  · let a := R.filtered d hd
    have hc : (e j a).1 = (X.κ d).1 := R.at_occurrence a
    change complete S.donorValues v d.1 = complete S.privateValues u (X.κ d).1
    exact (complete_present S.donorValues v (CellScheme.below.mono (aP j) a)).trans
      ((he a).trans ((complete_present S.privateValues u
        (CellScheme.below.mono (aC j) (e j a))).symm.trans
        (congrArg (complete S.privateValues u) hc)))
  · change complete S.donorValues v d.1 = complete S.privateValues u (X.κ d).1
    rw [complete_future S.donorValues v d.1 (not_le.mp hd),
      complete_future S.privateValues u (X.κ d).1 (by rw [R.grade]; exact not_le.mp hd)]
    exact hS.shared d

theorem replace_admitted {j : ℕ} (hj : j < X.req.N) {S : State C.scheme P.scheme}
    (hS : Admitted X j S)
    {u : C.scheme.below (Finset.univ, j) → ExtOrd}
    {v : P.scheme.below (Finset.univ, j) → ExtOrd}
    (hu : RespectsSemanticsBelow C.rows (Finset.univ, j) u)
    (hv : RespectsSemanticsBelow P.rows (Finset.univ, j) v)
    (he : ∀ a : P.scheme.below (Finset.univ.image fP, j),
      v (CellScheme.below.mono (aP j) a) = u (CellScheme.below.mono (aC j) (e j a))) :
    Admitted X j (replace S u v) where
  private_lawful := complete_lawful _ hu
  donor_lawful := complete_lawful _ hv
  visible f := by
    cases f with
    | inl d => exact complete_visible S.privateValues (fun d => hS.visible (.inl d)) hu d
    | inr d => exact complete_visible S.donorValues (fun d => hS.visible (.inr d)) hv d
  shared := R.replace_shared hS u v he
  correct hN := (not_le.mpr hj hN).elim

/-- Private pre-activation fibre: literal prescription, all complete caps,
and literal future fields on both sides. -/
theorem private_before {j : ℕ} (hj : j < X.req.N) {S : State C.scheme P.scheme}
    (hS : Admitted X j S) {u : C.scheme.below (Finset.univ, j) → ExtOrd}
    (hu : RespectsSemanticsBelow C.rows (Finset.univ, j) u)
    {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d, min (u d) γ = min (S.privateValues d.1) γ) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : C.scheme.below (Finset.univ, j), T.privateValues d.1 = u d) ∧
      S.CapEq γ T ∧
      (∀ d, j < C.scheme.grade d → T.privateValues d = S.privateValues d) ∧
      ∀ d, j < P.scheme.grade d → T.donorValues d = S.donorValues d := by
  have hlaw := (rootMap_lawful F fP hvP hP fC hvC hC j _).mp (hu.mono (aC j))
  obtain ⟨v, hv, hcap, hread⟩ := extend_cutoff P.bountiful hvP hlaw hS.donor_lawful hγ
    (fun a => by
      change min (S.donorValues a.1) γ = min (u (CellScheme.below.mono (aC j) (e j a))) γ
      rw [R.shared_at hS a]
      exact (hag (CellScheme.below.mono (aC j) (e j a))).symm)
  refine ⟨replace S u v, R.replace_admitted hj hS hu hv hread,
    complete_present S.privateValues u, ?_, complete_future S.privateValues u,
    complete_future S.donorValues v⟩
  intro f
  cases f with
  | inl d => exact complete_caps S.privateValues hag d
  | inr d => exact complete_caps S.donorValues hcap d

/-- Donor pre-activation fibre uses private bountifulness through the inverse
literal root map. This is not an exchange of the active request relation. -/
theorem donor_before {j : ℕ} (hj : j < X.req.N) {S : State C.scheme P.scheme}
    (hS : Admitted X j S) {v : P.scheme.below (Finset.univ, j) → ExtOrd}
    (hv : RespectsSemanticsBelow P.rows (Finset.univ, j) v)
    {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d, min (v d) γ = min (S.donorValues d.1) γ) :
    ∃ T : State C.scheme P.scheme, Admitted X j T ∧
      (∀ d : P.scheme.below (Finset.univ, j), T.donorValues d.1 = v d) ∧
      S.CapEq γ T ∧
      (∀ d, j < C.scheme.grade d → T.privateValues d = S.privateValues d) ∧
      ∀ d, j < P.scheme.grade d → T.donorValues d = S.donorValues d := by
  let p := fun a => v (CellScheme.below.mono (aP j) ((e j).symm a))
  have hlaw : RespectsSemanticsBelow C.rows (Finset.univ.image fC, j) p := by
    apply (rootMap_lawful F fP hvP hP fC hvC hC j p).mpr
    simpa only [p, Equiv.symm_apply_apply] using hv.mono (aP j)
  obtain ⟨u, hu, hcap, hread⟩ := extend_cutoff C.bountiful hvC hlaw hS.private_lawful hγ
    (fun a => by
      have hs := R.shared_at hS ((e j).symm a)
      rw [Equiv.apply_symm_apply] at hs
      change min (S.privateValues a.1) γ = min (p a) γ
      rw [← hs]
      exact (hag (CellScheme.below.mono (aP j) ((e j).symm a))).symm)
  have he (a : P.scheme.below (Finset.univ.image fP, j)) :
      v (CellScheme.below.mono (aP j) a) = u (CellScheme.below.mono (aC j) (e j a)) := by
    simpa only [p, Equiv.symm_apply_apply] using (hread (e j a)).symm
  refine ⟨replace S u v, R.replace_admitted hj hS hu hv he,
    complete_present S.donorValues v, ?_, complete_future S.privateValues u,
    complete_future S.donorValues v⟩
  intro f
  cases f with
  | inl d => exact complete_caps S.privateValues hcap d
  | inr d => exact complete_caps S.donorValues hag d

end RootAttachment
end
end VaughtConjecture.Knight.Growth

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.GrowthStableSelectedInput
section _Consolidated_007

/-! # Stable-root compatibility for selected growth donors

The donor extends the stable root, not the actual root. The stable labelling
of an actual private cover supplies a lawful compatible complete vector. This
uses the original model only, not modelhood of its stable lift. Admission is
proved below activation; calibrated request correctness above activation is
deliberately not assumed or asserted here.

The proper-field bound is at the next block. A proper stable value of an
actual top prevents replacing that bound by the original stage bound.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthStableSelectedInput
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
open CellScheme.restrictFace
open SharpWitnessComposition
noncomputable section
universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}
  (hM : W.IsModel) {n J : ℕ} {t : Fin n ↪ M} {p : S α.1 n}
  (hp : W.eval t = some p) {u : Fin J ↪ M} {C : S α.1 J}
  (hC : W.eval u = some C) {f : Fin n ↪ Fin J} (hfu : f.trans u = t)
  (hf : typeMap f C = some p)
  {q : S α.nextBlock.1 (n + 1)} (hq : IsCoface (stableLiftType hM t p hp) q)

include hfu in
/-- Stable face compatibility follows from consistency of the original model;
no occurrence of the chosen donor is assumed. -/
theorem stable_face :
    typeMap f (stableLiftType hM u C hC) = some (stableLiftType hM t p hp) := by
  have h := stableLift_consistent hM u (stableLiftType hM u C hC) f
    (stableLift_eval_some hM hC)
  rw [hfu, stableLift_eval_some hM hp] at h
  exact h.symm

/-- All fields are stored, including those beyond a later physical cutoff. -/
def state : Growth.State C.scheme.scheme q.scheme.scheme :=
  ⟨W.stableValue u C, q.label⟩

include hM hC in
theorem private_lawful : RespectsSemantics C.scheme.rows (state (W := W) (u := u)
    (C := C) (q := q)).privateValues := stableLiftRespects hM hC

theorem donor_lawful : RespectsSemantics q.scheme.rows (state (W := W) (u := u)
    (C := C) (q := q)).donorValues := q.respects

include hC hfu in
/-- The two actual occurrence maps, rather than an isomorphism of label
vectors, identify the complete root. -/
theorem root_readback (d : Cell p.scheme.scheme) :
    q.label (mapCell hq d) = W.stableValue u C (mapCell hf d) := by
  exact (label_mapCell hq d).trans
    (stableValue_mapCell hM.consistent hM.covering hp hC hfu hf d).symm

include hf hq in
/-- Both ordered schemes have the literal original root scheme. Only their
labellings have moved to the next block. -/
theorem common_faces :
    ∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
      (hvC : Finset.univ.image f ∈ C.scheme.scheme.plan),
      q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme ∧
      C.scheme.restrictFace f hvC = p.scheme := by
  refine ⟨visible_of_typeMap_eq_some hq, visible_of_typeMap_eq_some hf, ?_, ?_⟩
  · exact congrArg scheme (restrictFace_eq_of_typeMap_eq_some hq)
  · exact congrArg scheme (restrictFace_eq_of_typeMap_eq_some hf)

/-- Exact criterion for mistakenly using the actual private vector. -/
theorem actual_root_compatible_iff :
    (∀ d : Cell p.scheme.scheme, q.label (mapCell hq d) = C.label (mapCell hf d)) ↔
      ∀ d, W.stableValue t p d = p.label d := by
  have hr (d : Cell p.scheme.scheme) :
      q.label (mapCell hq d) = W.stableValue t p d := label_mapCell hq d
  simp only [hr, label_mapCell hf]

/-- An actual root top with proper stable value obstructs the actual-label
recipe, even though both proposed component labellings are lawful. -/
theorem actual_root_obstruction (d : Cell p.scheme.scheme) (hd : p.label d = ⊤)
    (hs : W.stableValue t p d ≠ ⊤) :
    q.label (mapCell hq d) ≠ C.label (mapCell hf d) := by
  have hr : q.label (mapCell hq d) = W.stableValue t p d := label_mapCell hq d
  rwa [hr, label_mapCell hf, hd]

include hM hC in
theorem proper_bound (a : Growth.Field C.scheme.scheme q.scheme.scheme)
    (ha : (state (W := W) (u := u) (C := C) (q := q)).profile a ≠ ⊤) :
    (state (W := W) (u := u) (C := C) (q := q)).profile a < ofOrd α.nextBlock.1 := by
  cases a with
  | inl d => exact ((stableLiftType hM u C hC).label_bound d).resolve_right ha
  | inr d => exact (q.label_bound d).resolve_right ha

include hM hC in
/-- Stable private labels have the actual private bottom pattern, even where
they do not have the actual private values. -/
theorem private_bottom (d : Cell C.scheme.scheme) :
    W.stableValue u C d = ⊥ ↔ C.label d = ⊥ := by
  have h := truncExt_stableValue hM.consistent hM.covering hC d
  rw [← h]
  exact truncExt_eq_bot_iff.symm

include hM hC in
/-- Cleaning uses the actual top cap; decoding uses its independently lawful
stable labelling. Consequently a proper stable cap is no obstruction to
constructing the lawful cleaned source and its bounded reading chart. -/
theorem exists_cleaned_source_chart (c : Cell C.scheme.scheme) (hc : C.label c = ⊤) :
    ∃ e : C.scheme.scheme.below (C.scheme.scheme.cell c) → ExtOrd,
      RespectsSemanticsBelow C.scheme.rows (C.scheme.scheme.cell c) e ∧
      (∀ d, e d = ⊥ ↔ C.label d.1 = ⊥) ∧
      (∀ d, C.label d.1 ≠ ⊥ → e d = C.scheme.rows.E c d) ∧
      ∃ θ : ExtOrd → ExtOrd, BoundedMap (C.scheme.scheme.grade c) θ ∧
        (∀ x, θ x ≤ W.stableValue u C c) ∧
        ∀ d, θ (e d) = min (W.stableValue u C d.1) (W.stableValue u C c) := by
  have hl := stableLiftRespects hM hC
  have hvis : SelfVis (C.scheme.scheme.grade c) (W.stableValue u C c) :=
    (hl.orderly c).symm
  obtain ⟨τ, hbot, hmono, hread, hcomm, -⟩ := exists_exact_capped_shifter
    (D := C.scheme.scheme.below (C.scheme.scheme.cell c))
    (grade := fun d => C.scheme.scheme.grade d.1) (p := fun d => W.stableValue u C d.1)
    (c := ⟨c, GradedLe.refl _⟩) (fun d => d.2.2) hvis (hl.locality c)
  have hcb : W.stableValue u C c ≠ ⊥ := by
    intro h
    exact top_ne_bot (hc.symm.trans ((private_bottom hM hC c).mp h))
  have hbottom (d : C.scheme.scheme.below (C.scheme.scheme.cell c)) :
      τ (C.scheme.rows.E c d) = ⊥ ↔ W.stableValue u C d.1 = ⊥ := by
    rw [hread d]
    exact ⟨fun h => (min_eq_bot.mp h).resolve_right hcb,
      fun h => by rw [h, min_eq_left bot_le]⟩
  let e : C.scheme.scheme.below (C.scheme.scheme.cell c) → ExtOrd :=
    fun d => if C.label d.1 = ⊥ then ⊥ else C.scheme.rows.E c d
  have he : RespectsSemanticsBelow C.scheme.rows (C.scheme.scheme.cell c) e := by
    have h := cleaned_respects_of_bottom_agreement (C.scheme.consistent c) (hl.toBelow _)
      (fun d => d.2.2) ⟨hbot, hmono, hcomm⟩ hbottom
    simpa only [private_bottom hM hC] using h
  have heq (d) (hd : C.label d.1 ≠ ⊥) : e d = C.scheme.rows.E c d := ite_eq_right hd
  have heb (d) : e d = ⊥ ↔ C.label d.1 = ⊥ := by
    by_cases hd : C.label d.1 = ⊥
    · simp only [e, hd, ite_true]
    · rw [heq d hd]
      exact ⟨fun h => (hd ((private_bottom hM hC d.1).mp
        ((hbottom d).mp (by rw [h, hbot])))).elim, fun h => (hd h).elim⟩
  refine ⟨e, he, heb, heq, fun x => min (τ x) (W.stableValue u C c),
    ⟨?_, ?_, ?_⟩, fun x => min_le_right _ _, ?_⟩
  · rw [hbot, min_eq_left bot_le]
  · intro x y hxy
    exact min_le_min_right _ (hmono hxy)
  · intro x k i hk hi
    rw [hcomm x k i hk hi, evr_min_of_selfVis hvis hk hi]
  · intro d
    change min (τ (e d)) (W.stableValue u C c) =
      min (W.stableValue u C d.1) (W.stableValue u C c)
    by_cases hd : C.label d.1 = ⊥
    · rw [(heb d).mpr hd, hbot, (private_bottom hM hC d.1).mpr hd]
    · rw [heq d hd, hread d, min_assoc, min_self]

include hC in
theorem no_old_stage_bound (d : Cell C.scheme.scheme) (hd : C.label d = ⊤)
    (hs : W.stableValue u C d ≠ ⊤) :
    ¬ ∀ a : Growth.Field C.scheme.scheme q.scheme.scheme,
      (state (W := W) (u := u) (C := C) (q := q)).profile a ≠ ⊤ →
      (state (W := W) (u := u) (C := C) (q := q)).profile a < ofOrd α.1 := by
  intro hb
  exact (not_lt_of_ge (le_stableValue_of_top hC hd)) (hb (.inl d) hs)

/-- Minimal obstruction to calibrating a proper new-block request with the
actual labels of an actual top reference and top cap. Stable labels are
needed for this calculation; merely installing the same scheme is not enough. -/
theorem actual_top_reference_obstruction
    (r : Requests C.scheme.scheme q.scheme.scheme)
    (hc : C.label r.C = ⊤) (d : Cell q.scheme.scheme) (hd : d ∈ r.F)
    (hr : C.label (r.ρ d).1 = ⊤) (hdp : q.label d ≠ ⊤) :
    ¬ r.Correct (r.sec C.label) q.label := by
  intro h
  have he := h.2.1 d hd
  change min (q.label d) (C.label r.C) =
    min (extVisibilityReplace (C.label (r.ρ d).1) r.N (r.off d)) (C.label r.C) at he
  rw [hc, hr, extVisibilityReplace_top, min_top_right, min_self] at he
  exact hdp he

section Attachment
variable
  (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
  (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
  (hvC : Finset.univ.image f ∈ C.scheme.scheme.plan)
  (hF : C.scheme.restrictFace f hvC = p.scheme)
  (X : RelativeData C.scheme.scheme C.scheme.rows q.scheme.scheme q.scheme.rows)
  (T : Growth.RootAttachment p.scheme Fin.castSuccEmb hvP hP f hvC hF X)

include hM hp hC hfu hq T in
/-- The occurrence receipt required by `Growth.Admitted.shared`, on the
literal attachment used by the existing physical carrier. -/
theorem shared (a : q.scheme.scheme.below X.root) :
    q.label a.1 = W.stableValue u C (X.κ a).1 := by
  let b : q.scheme.scheme.below (Finset.univ.image Fin.castSuccEmb, n) :=
    ⟨a.1, T.root_eq ▸ a.2⟩
  have hP' : q.restrictFace Fin.castSuccEmb hvP = stableLiftType hM t p hp :=
    restrictFace_eq_of_typeMap_eq_some hq
  have hC' : (stableLiftType hM u C hC).restrictFace f hvC =
      stableLiftType hM t p hp :=
    restrictFace_eq_of_typeMap_eq_some (stable_face hM hp hC hfu)
  have he := (congrArg (W.stableValue u C)
    (commonFace_val Fin.castSuccEmb hvP hP f hvC hF n b)).trans
    ((StageType.label_castCell hC'.symm _).trans
    ((StageType.label_castCell hP' _).trans
      (congrArg q.label (toCell_belowEquiv_symm_val _ _ _ _ b))))
  exact he.symm.trans (congrArg (W.stableValue u C) (T.occurrence a)).symm

include hM hp hC hfu hq T in
/-- Genuine pre-activation admission: component lawfulness and the literal
root equation are derived from the actual model and the donor coface. This
does not construct the calibrated relative datum `X`. -/
theorem admitted_before {j : ℕ} (hj : j < X.req.N) :
    Growth.Admitted X j (state (W := W) (u := u) (C := C) (q := q)) where
  private_lawful := (stableLiftRespects hM hC).toBelow _
  donor_lawful := q.respects.toBelow _
  visible a := by
    cases a with
    | inl d =>
      have hv : SelfVis (C.scheme.scheme.grade d) (W.stableValue u C d) :=
        ((stableLiftRespects hM hC).orderly d).symm
      exact hv.mono (C.scheme.scheme.grade_pos d)
    | inr d =>
      have hv : SelfVis (q.scheme.scheme.grade d) (q.label d) := (q.respects.orderly d).symm
      exact hv.mono (q.scheme.scheme.grade_pos d)
  shared := shared hM hp hC hfu hq hvP hP hvC hF X T
  correct hn := (not_le_of_gt hj hn).elim

include hM hp hC hfu hq T in
/-- Audit boundary at activation: with the intended actual bottom class,
request correctness is exactly the remaining admission obligation. This is
an equivalence exposing that obligation, not a supplied-correctness producer. -/
theorem admitted_at_activation_iff {j : ℕ} (hj : X.req.N ≤ j)
    (hZ : X.ZA = {d | C.label d.1 = ⊥}) :
    Growth.Admitted X j (state (W := W) (u := u) (C := C) (q := q)) ↔
      X.req.Correct (X.req.sec (W.stableValue u C)) q.label := by
  have hc : InClass X.ZA (W.stableValue u C) := by
    intro d
    rw [hZ]
    exact private_bottom hM hC d.1
  constructor
  · intro h
    exact h.correct hj hc
  · intro h
    have hb := admitted_before hM hp hC hfu hq hvP hP hvC hF X T
      ((Nat.zero_le X.req.R).trans_lt X.req.R_lt_N)
    exact ⟨(stableLiftRespects hM hC).toBelow _, q.respects.toBelow _,
      hb.visible, hb.shared, fun _ _ => h⟩

end Attachment

/-- The hollow producer's full-width block encoder cannot represent the new
stable block below a marker in that same block at offset `L < N`. This
rejects that encoder instantiation, not the existence of a capped encoder. -/
theorem no_full_width_new_block (B : BlockCode) {μ ξ : Ordinal.{0}} {L N : ℕ}
    (hLN : L < N) (hN : B.N = N) (hμ : B.Λ μ = some ξ)
    (htop : B.htop = ξ + L) : False := by
  have hle := B.Λ_le μ ξ hμ
  rw [hN, htop] at hle
  have hlt : ξ + (L : Ordinal.{0}) < ξ + (N : Ordinal.{0}) :=
    (add_lt_add_iff_left ξ).mpr (Nat.cast_lt.mpr hLN)
  exact (not_le_of_gt hlt) hle

end
end VaughtConjecture.Knight.GrowthStableSelectedInput

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.ReceivingContextReceipts
section _Consolidated_008

/-! # Literal root and private-class receipts for the receiving template

Compatibility import for `exists_relativeData_of_context_with_root`. The constructor now
lives in `ReceivingContext` and retains the literal root, top, root map and private bottom
class from the outset. Its original weaker interface is a projection of the same theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.HollowGrowthTemplate
section _Consolidated_009

/-! # Actual hollow-growth contexts supply the relative receiving template

The references, marker and root map are actual occurrences. The template's
distinguished class is the whole actual private bottom class below its cap.
This constructs scalar data, not a physical receiving scheme. The positive
root-arity hypothesis is the unchanged graded-root premise of `RelativeData`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HollowGrowthTemplate
open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CappedDonor
open CellScheme.restrictFace
noncomputable section
private theorem belowMap_val_of_heq {ιA ιB : Type*} [DecidableEq ιA] [DecidableEq ιB]
    {A : Finset ιA} {B : Finset ιB} {DA : CellScheme A} {DB : CellScheme B}
    {I J : Finset ιA × ℕ} {U V : Finset ιB × ℕ} (hIJ : I = J) (hUV : U = V)
    {f : DA.below I → DB.below U} {g : DA.below J → DB.below V}
    (hfg : HEq f g) (a : DA.below I) :
    (f a).1 = (g ⟨a.1, hIJ ▸ a.2⟩).1 := by
  subst J
  subst V
  exact congrArg Subtype.val (congrFun (eq_of_heq hfg) a)

universe w
variable {M : Type w} {α : LimitStage} {W : KnightRealization α M}
  {n : ℕ} {t : Fin n ↪ M} {p : S α.1 n} (q : S α.1 (n + 1)) {Nmin : ℕ}
  (D : HollowGrowthReference.Data (W := W) t p (donorRequests q) (n + 1) Nmin)

def requests : Requests D.context.type.scheme.scheme q.scheme.scheme where
  C := D.cap
  N := D.context.type.topGrade
  R := n + 1
  R_lt_N := (le_max_right n (n + 1)).trans_lt ((le_max_left _ Nmin).trans_lt D.large)
  Z := {d | q.label d = ⊥}
  F := {d | q.label d ≠ ⊥ ∧ q.label d ≠ ⊤}
  T := {d | q.label d = ⊤}
  ρ d := D.ref (limitPart (ordOf (q.label d)))
  off d := finitePart (ordOf (q.label d))
  a := D.marker

/-- The actual acquired references read the requested proper values exactly. -/
theorem actual_tOf {d : Cell q.scheme.scheme} (hd : d ∈ (requests q D).F) :
    (requests q D).tOf ((requests q D).sec D.context.type.label) d = q.label d := by
  rcases ExtOrd.cases (q.label d) with hb | ht | ⟨β, hβ⟩
  · exact (hd.1 hb).elim
  · exact (hd.2 ht).elim
  have hr := mem_donorRequests.mpr ⟨d, β, hβ, rfl⟩
  have hμ : limitPart (limitPart β) = limitPart β := limitPart_idem β
  have hoff := D.ref_off_lt _ hr
  change min (extVisibilityReplace
    (D.context.type.label (D.ref (limitPart (ordOf (q.label d)))).1)
    D.context.type.topGrade (finitePart (ordOf (q.label d))))
      (D.context.type.label D.cap) = q.label d
  rw [D.cap_top, min_top_right, hβ, ordOf_ofOrd, D.ref_label _ hr]
  rw [extVisibilityReplace_of_finitePart_lt (by
    rw [finitePart_add_nat_of_limit hμ]; exact hoff),
    limitPart_add_nat_of_limit hμ, limitPart_add_finitePart]

theorem actual_dOf :
    (requests q D).dOf ((requests q D).sec D.context.type.label) = ⊤ := by
  change min (extVisibilityReplace (D.context.type.label D.marker.1)
    D.context.type.topGrade (n + 1)) (D.context.type.label D.cap) = ⊤
  rw [D.marker_top, D.cap_top, extVisibilityReplace_top, min_self]

/-- The actual pair satisfies the request relation without a bottom-class
assumption. This does not assert physical readback or occurrence. -/
theorem actual_correct : (requests q D).Correct ((requests q D).sec D.context.type.label)
    q.label := by
  refine ⟨?_, ?_, ?_⟩
  · intro d hd
    change min (q.label d) (D.context.type.label D.cap) = ⊥
    rw [D.cap_top, min_top_right]
    exact hd
  · intro d hd
    change min (q.label d) (D.context.type.label D.cap) = _
    rw [D.cap_top, min_top_right, actual_tOf q D hd]
  · intro d hd
    rw [actual_dOf]
    change ⊤ ≤ min (q.label d) (D.context.type.label D.cap)
    rw [D.cap_top, min_top_right, hd]

/-- Scalar correctness over the actual private face is exact donor readback.
The physical construction must still establish that correctness. -/
theorem correct_iff_eq_actual (v : Cell q.scheme.scheme → ExtOrd) :
    (requests q D).Correct ((requests q D).sec D.context.type.label) v ↔ v = q.label := by
  constructor
  · intro h
    funext d
    by_cases hb : q.label d = ⊥
    · have hz := h.1 d hb
      change min (v d) (D.context.type.label D.cap) = ⊥ at hz
      rw [D.cap_top, min_top_right] at hz
      exact hz.trans hb.symm
    by_cases ht : q.label d = ⊤
    · have htop := h.2.2 d ht
      rw [actual_dOf] at htop
      change ⊤ ≤ min (v d) (D.context.type.label D.cap) at htop
      rw [D.cap_top, min_top_right] at htop
      exact (top_le_iff.mp htop).trans ht.symm
    have hp := h.2.1 d ⟨hb, ht⟩
    change min (v d) (D.context.type.label D.cap) = _ at hp
    rw [D.cap_top, min_top_right, actual_tOf q D ⟨hb, ht⟩] at hp
    exact hp
  · rintro rfl
    exact actual_correct q D

/-- Every proper donor label, every donor top, and every donor bottom is a
request; no donor coordinate is omitted by the coverage proof. -/
theorem exists_template (hn : 0 < n) (hq : IsCoface p q) :
    ∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
      (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
      (hvC : Finset.univ.image D.face ∈ D.context.type.scheme.scheme.plan)
      (hC : D.context.type.scheme.restrictFace D.face hvC = p.scheme)
      (X : RelativeData D.context.type.scheme.scheme D.context.type.scheme.rows
        q.scheme.scheme q.scheme.rows),
      X.req = requests q D ∧ X.top = (Finset.univ, n + 1) ∧
      Nonempty (Growth.RootAttachment p.scheme Fin.castSuccEmb hvP hP D.face hvC hC X) ∧
      HEq X.ZA {d : D.context.type.scheme.scheme.below
        (D.context.type.scheme.scheme.cell D.cap) | D.context.type.label d.1 = ⊥} := by
  classical
  let C := D.context.type
  have hvP := hq.extendsDomain.visible
  have hP' : q.restrictFace Fin.castSuccEmb hvP = p :=
    restrictFace_eq_of_typeMap_eq_some hq
  have hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme := congrArg scheme hP'
  have hvC := visible_of_typeMap_eq_some D.face_type
  have hC' : C.restrictFace D.face hvC = p := restrictFace_eq_of_typeMap_eq_some D.face_type
  have hC : C.scheme.restrictFace D.face hvC = p.scheme := congrArg scheme hC'
  let root : Finset (Fin (n + 1)) × ℕ := (Finset.univ.image Fin.castSuccEmb, n)
  let top : Finset (Fin (n + 1)) × ℕ := (Finset.univ, n + 1)
  have hnc : n ≤ C.topGrade := (Nat.le_succ n).trans (requests q D).R_lt_N.le
  have hc : GradedLe (Finset.univ.image D.face, n) (C.scheme.scheme.cell D.cap) := by
    constructor
    · change Finset.univ.image D.face ⊆ C.scheme.scheme.scope D.cap
      rw [D.cap_scope]
      exact Finset.subset_univ _
    · change n ≤ C.scheme.scheme.grade D.cap
      rw [D.cap_grade]
      exact hnc
  let κ := Growth.literalKappa p.scheme Fin.castSuccEmb hvP hP D.face hvC hC D.cap hc
  have hlit (a : q.scheme.scheme.below root) : q.label a.1 = C.label (κ a).1 := by
    change q.label a.1 = C.label (commonFace Fin.castSuccEmb hvP hP D.face hvC hC n a).1
    rw [commonFace_val]
    exact ((StageType.label_castCell hC'.symm _).trans
      ((StageType.label_castCell hP' _).trans
        (congrArg q.label (toCell_belowEquiv_symm_val _ _ _ _ a)))).symm
  have hroot : ∀ s, RespectsSemanticsBelow C.scheme.rows (C.scheme.scheme.cell D.cap) s →
      RespectsSemanticsBelow q.scheme.rows root (fun a => s (κ a)) :=
    fun _ hs => Growth.literalKappa_lawful _ _ _ _ _ _ _ _ _ hs
  have htoproot (a : q.scheme.scheme.below root) (ha : C.label (κ a).1 = ⊤) :
      extVisibilityReplace (C.scheme.rows.E D.cap D.marker) C.topGrade (n + 1) ≤
        C.scheme.rows.E D.cap (κ a) := by
    let d : Cell p.scheme.scheme := SemScheme.castCell hP ((bP Fin.castSuccEmb hvP n).symm a).1
    have he : (κ a).1 = mapCell D.face_type d := by
      change (commonFace Fin.castSuccEmb hvP hP D.face hvC hC n a).1 = _
      rw [commonFace_val]
      rfl
    have hd : p.label d = ⊤ := by
      rw [he, label_mapCell] at ha
      exact ha
    have he' : κ a = ⟨mapCell D.face_type d, D.root_below d⟩ := Subtype.ext he
    rw [he']
    exact D.top_root d hd
  have hmarker : C.scheme.rows.E D.cap D.marker ≠ ⊤ := by
    rcases C.scheme.rows_coded D.cap D.marker with h | ⟨i, j, _, h⟩
    · rw [h]; exact bot_ne_top
    · rw [h]; exact ofOrd_ne_top _
  have hS (μ) (hμ : μ ∈ blocks q) : limitPart μ = μ := by
    obtain ⟨r, hr, rfl⟩ := mem_blocks.mp hμ
    exact limitPart_eq_self_of_isNonSuccessor (donorRequests_ok q r hr).1
  have href (μ) (hμ : μ ∈ blocks q) :
      ∃ j < C.topGrade, C.label (D.ref μ).1 = ofOrd (μ + j) := by
    obtain ⟨r, hr, rfl⟩ := mem_blocks.mp hμ
    exact ⟨D.off r.block, D.ref_off_lt r hr, D.ref_label r hr⟩
  have hblocks (d) (β) (hd : q.label d = ofOrd β) :
      limitPart β ∈ blocks q ∧ finitePart β < C.topGrade := by
    have hr := mem_donorRequests.mpr ⟨d, β, hd, rfl⟩
    exact ⟨mem_blocks.mpr ⟨_, hr, rfl⟩, D.request_off_lt _ hr⟩
  have hF (d) (hd : d ∈ (requests q D).F) :
      ∃ β, q.label d = ofOrd β ∧ (requests q D).ρ d = D.ref (limitPart β) ∧
        (requests q D).off d = finitePart β := by
    rcases ExtOrd.cases (q.label d) with hb | ht | ⟨β, hβ⟩
    · exact (hd.1 hb).elim
    · exact (hd.2 ht).elim
    · exact ⟨β, hβ, by dsimp [requests]; rw [hβ, ordOf_ofOrd],
        by dsimp [requests]; rw [hβ, ordOf_ofOrd]⟩
  have hrootmem : root ∈ Plan.gradedPlan q.scheme.scheme.plan := by
    refine Plan.mem_gradedPlan.mpr ⟨hvP, hn, ?_⟩
    dsimp only [root]
    simp only [Finset.card_image_of_injective _ Fin.castSuccEmb.injective,
      Finset.card_univ, Fintype.card_fin, le_refl]
  have htopmem : top ∈ Plan.gradedPlan q.scheme.scheme.plan := by
    exact Plan.mem_gradedPlan.mpr ⟨q.scheme.scheme.isPlan.domain_mem,
      Nat.succ_pos n, by dsimp only [top]; simp only [Finset.card_univ, Fintype.card_fin, le_refl]⟩
  have hrt : GradedLe root top := ⟨Finset.subset_univ _, Nat.le_succ n⟩
  have hne : root ≠ top := fun h => Nat.ne_add_one n (congrArg Prod.snd h)
  have hbelow (d : Cell q.scheme.scheme) : GradedLe (q.scheme.scheme.cell d) top :=
    ⟨Finset.subset_univ _, (q.scheme.scheme.grade_le_card_scope d).trans
      (by simpa only [Finset.card_univ, Fintype.card_fin] using
        Finset.card_le_univ (q.scheme.scheme.scope d))⟩
  have hcover (d) : d ∈ (requests q D).Z ∨ d ∈ (requests q D).F ∨
      d ∈ (requests q D).T ∨ ∃ r : q.scheme.scheme.below root, r.1 = d := by
    by_cases hb : q.label d = ⊥
    · exact Or.inl hb
    by_cases ht : q.label d = ⊤
    · exact Or.inr (Or.inr (Or.inl ht))
    exact Or.inr (Or.inl ⟨hb, ht⟩)
  obtain ⟨X, hreq, hr, ht, hk, hz, _⟩ :=
    exists_relativeData_of_context_with_root (requests q D) D.cap_grade
      (C.scheme.consistent D.cap) C.respects D.cap_top D.marker_top hmarker
      (blocks q) hS D.ref href q.respects hrootmem htopmem hrt hne hbelow le_rfl κ hroot
      q.scheme.bountiful hcover hlit hblocks (fun _ h => h) (fun _ h => h) hF htoproot
  refine ⟨hvP, hP, hvC, hC, X, hreq, ht, ?_, hz⟩
  refine ⟨⟨hr, ?_⟩⟩
  intro a
  exact belowMap_val_of_heq hr (congrArg (fun r => C.scheme.scheme.cell r.C) hreq) hk a

end
end VaughtConjecture.Knight.HollowGrowthTemplate

end

end _Consolidated_009
