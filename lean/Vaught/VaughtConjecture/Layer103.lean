/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer038
public import VaughtConjecture.Layer101

/-!
# `VaughtConjecture.Layer103`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CappedDonorLowRef
section _Consolidated_001

/-! # The two-threshold (LOW/HIGH) receiving family: low reference, states, policy (audit16 §1)

The reviewer's audit16 / `same_grade_LOW_HIGH.md` (audit-notes4) strengthen the receiving family
of `Knight/CappedDonorReceiving.lean` by a **stored cutoff** `b` of numerical grade `K` and a
second numerical condition **LOW**, present from grade `K`, next to the selector relation
**HIGH** of grade `N`.  This module sets up the data; the row operations, the fibres and the
normalization are in the following modules.

**The low reference** (`LowRef`): an original grade-`K` owner `c` of the private scheme whose
scope contains the private copy of the common face, a source cell `r ≤ c`, and the **strict
source gap** (GAP) on the *original* row of `c`, stated as explicit inputs:

    h = R_K(E_c r) < E_c c,      h < E_c a   for every donor-top face cell a.

Every donor-top occurrence has grade at most `K` (`top_grade`) and `K < N`.  **No bound on the
root arity** is imposed (newapproach2 §3.2): only the grade-`≤ K` part of the face lies in the
owner's lower domain (`faceLow`), and that is all the low reference reads — every donor-top face
cell has grade at most `K`, so its source gap is stated.  Nothing here is derived from the
receiving construction; these are the reference-row facts the note lists as inputs.

**The frontier** `e v = v c ∧ R_K (v r)` of a lawful section is `K`-visible (`e_selfVis`), at
most every donor-top face value (`e_le_top`, from GAP through the exact normalized witness of
the section at `c`), and commutes with every `K`-visible cap (`e_min`).

**Two-threshold states** (`TState`): a receiving state together with the stored cutoff.
**Admissibility** (`TAdmissible`): the receiving admissibility, `1`-visibility of `b` (its
persistent observation) and `K`-visibility once `b` is numerically present (`K ≤ j`), and, for a
positive gate,

    LOW  (K ≤ j) :  m(u) < b < H  ⟹  max b (e v) ≤ u t   for every donor-top field t,
    HIGH (N ≤ j) :  b ∧ H = cut v,

where `m(u)` is the maximum of the request fields with a non-top donor label (present or
future, read from the source vector, empty maximum bottom: `nonTopMax`) and `H` is the cap field
(numerical once present, persistent before: `capField`).  The selector half of HIGH is the
receiving relation.

**The cutoff policy** (`policy`, audit16 (2)): below `N` a positive-cap repair keeps `b` when
`H ≤ b` and clips it at the comparison cap otherwise; it is `K`-visible, carries `b`'s cap
receipt (`policy_min`), and can only activate LOW when it is the clipped value below the cap
(`policy_barrier`).  The **actual pair** with `b` the actual cut is admissible: HIGH is
`cut_actual ≤ vact cap` and LOW is discharged because every donor-top field is literally top
(`actual_tadmissible`), without imposing any physical history.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

/-! ## Order facts about visibility replacement -/

/-- A `k`-visible value strictly below `x` stays strictly below every `k`-replacement of `x`. -/
theorem lt_evr_of_selfVis_lt {k i : ℕ} {a x : ExtOrd} (ha : SelfVis k a) (hax : a < x) :
    a < extVisibilityReplace x k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact absurd hax not_lt_bot
  · rw [extVisibilityReplace_top]; exact hax
  · rw [extVisibilityReplace_ofOrd]
    unfold visibilityReplace
    split_ifs with hβ
    · unfold ordinalReplace
      rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
      · exact bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
      · exact absurd hax not_top_lt
      · rw [selfVis_ofOrd_iff] at ha
        rw [ofOrd_lt_ofOrd] at hax ⊢
        apply lt_of_limitPart_lt
        rw [limitPart_limitPart_add_nat]
        by_contra hle
        have hle' : limitPart β ≤ limitPart α := not_lt.mp hle
        have h1 : limitPart β + (k : Ordinal) ≤ α :=
          calc limitPart β + (k : Ordinal) ≤ limitPart α + k := add_le_add_left hle' _
            _ ≤ limitPart α + (finitePart α : Ordinal) :=
              (add_le_add_iff_left _).mpr (Nat.cast_le.mpr ha)
            _ = α := decomposition α
        have h2 : β < limitPart β + (k : Ordinal) := by
          conv_lhs => rw [← decomposition β]
          exact (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr hβ)
        exact absurd (h2.trans_le h1) (not_lt.mpr hax.le)
    · exact hax

/-- A replacement through `k ≤ K` of a value at most a `K`-visible `b` stays at most `b`. -/
theorem evr_le_of_le_selfVis {K k i : ℕ} {b x : ExtOrd} (hb : SelfVis K b) (hk : k ≤ K)
    (hi : i ≤ k) (hx : x ≤ b) : extVisibilityReplace x k i ≤ b :=
  extVisibilityReplace_le_of_le_selfVis hi (hb.mono hk) hx

/-- Cap agreement below a cap pins every value strictly below the cap. -/
theorem eq_of_capAgree_of_lt {x y γ : ExtOrd} (h : min x γ = min y γ) (hx : x < γ) : y = x := by
  rw [min_eq_left hx.le] at h
  rcases le_total y γ with hy | hy
  · rw [min_eq_left hy] at h
    exact h.symm
  · rw [min_eq_right hy] at h
    exact absurd h hx.ne

/-- Cap agreement below a cap and a value at least the cap force the other value at least the
cap. -/
theorem le_of_capAgree_of_le {x y γ : ExtOrd} (h : min x γ = min y γ) (hx : γ ≤ x) : γ ≤ y := by
  rw [min_eq_right hx] at h
  exact h.symm ▸ min_le_left _ _

namespace CappedDonor

/-! ## The cutoff policy -/

/-- The cutoff policy (audit16 (2)): keep `b` when `H ≤ b`, clip it at `γ` otherwise. -/
noncomputable def policy (b H γ : ExtOrd) : ExtOrd := if H ≤ b then b else min b γ

theorem policy_of_le {b H γ : ExtOrd} (h : H ≤ b) : policy b H γ = b := by
  unfold policy; rw [ite_eq_left h]

theorem policy_of_lt {b H γ : ExtOrd} (h : b < H) : policy b H γ = min b γ := by
  unfold policy; rw [ite_eq_right (not_le.mpr h)]

theorem policy_le (b H γ : ExtOrd) : policy b H γ ≤ b := by
  unfold policy; split_ifs
  · exact le_rfl
  · exact min_le_left _ _

/-- The policy carries the cap receipt of `b`. -/
theorem policy_min (b H γ : ExtOrd) : min (policy b H γ) γ = min b γ := by
  unfold policy; split_ifs
  · rfl
  · rw [min_assoc, min_self]

theorem policy_selfVis {K : ℕ} {b H γ : ExtOrd} (hb : SelfVis K b) (hγ : SelfVis K γ) :
    SelfVis K (policy b H γ) := by
  unfold policy; split_ifs
  · exact hb
  · exact selfVis_min hb hγ

/-- **The activation barrier** (audit16 (3)): the policy value is below `H` only in the clipped
branch, where it is at most `γ` and the old cutoff was below `H`. -/
theorem policy_barrier {b H γ : ExtOrd} (h : policy b H γ < H) :
    policy b H γ = min b γ ∧ policy b H γ ≤ γ ∧ b < H := by
  have hlt : b < H := by
    by_contra hle
    rw [policy_of_le (not_lt.mp hle)] at h
    exact absurd h (not_lt.mpr (not_lt.mp hle))
  exact ⟨policy_of_lt hlt, by rw [policy_of_lt hlt]; exact min_le_right _ _, hlt⟩

/-- **The floor cap** (audit16 (4)): floors built from cap-equivalent data are cap-equivalent. -/
theorem floor_min {b b' e e' γ : ExtOrd} (hb : min b' γ = min b γ) (he : min e' γ = min e γ) :
    min (max b' e') γ = min (max b e) γ := by
  rw [min_max_distrib_right, min_max_distrib_right, hb, he]

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  (R : Ref I nP N J P C)

/-! ## The low reference -/

/-- **The low reference** (same_grade_LOW_HIGH §2, explicit inputs): an original grade-`K` owner
`c` of the private scheme whose scope contains the private copy of the face, a source cell
`r ≤ c`, the strict source gap on the original row of `c`, and the grade bounds: donor-top
occurrences have grade at most `K`, and `K < N`.  The root arity is unrestricted. -/
structure LowRef (K : ℕ) where
  K_pos : 1 ≤ K
  K_lt_N : K < N
  /-- The low reference owner. -/
  c : Cell C.scheme
  c_grade : C.scheme.grade c = K
  /-- The low reference source, below its owner. -/
  r : C.scheme.below (C.scheme.cell c)
  /-- The private copy of the face lies in the owner's scope. -/
  A'_sub : R.A' ⊆ C.scheme.scope c
  /-- Every donor-top occurrence has grade at most `K`. -/
  top_grade : ∀ d, R.p d = ⊤ → P.scheme.grade d ≤ K
  /-- The strict source gap at the owner (GAP). -/
  gap_c : extVisibilityReplace (C.rows.E c r) K K < C.rows.E c ⟨c, GradedLe.refl _⟩
  /-- The strict source gap at every donor-top face cell (GAP). -/
  gap_top : ∀ (a : P.scheme.below (R.A, R.KA))
    (h : GradedLe (C.scheme.cell (R.face a).1) (C.scheme.cell c)),
    R.p a.1 = ⊤ → extVisibilityReplace (C.rows.E c r) K K < C.rows.E c ⟨(R.face a).1, h⟩

namespace LowRef

variable {R} {K : ℕ} (L : R.LowRef K)

/-- The lower domain of the low reference owner. -/
abbrev Dom : Type := C.scheme.below (C.scheme.cell L.c)

/-- The owner in its own lower domain. -/
def cL : L.Dom := ⟨L.c, GradedLe.refl _⟩

theorem grade_dom (d : L.Dom) : C.scheme.grade d.1 ≤ K := d.2.2.trans_eq L.c_grade

/-- A face cell of grade at most `K` lies in the owner's lower domain. -/
theorem face_le_dom (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ K) :
    GradedLe (C.scheme.cell (R.face a).1) (C.scheme.cell L.c) :=
  ⟨(R.face a).2.1.trans L.A'_sub, (R.face_grade a).trans_le (h.trans_eq L.c_grade.symm)⟩

/-- A face cell of grade at most `K` in the owner's lower domain. -/
def faceLow (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ K) : L.Dom :=
  ⟨(R.face a).1, L.face_le_dom a h⟩

theorem faceLow_val (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ K) :
    (L.faceLow a h).1 = (R.face a).1 := rfl

/-- The rounded source of the low reference. -/
noncomputable def h : ExtOrd := extVisibilityReplace (C.rows.E L.c L.r) K K

theorem h_selfVis : SelfVis K L.h := TopSupport.selfVis_evr_self K _

theorem h_lt_c : L.h < C.rows.E L.c L.cL := L.gap_c

theorem h_lt_top (a : P.scheme.below (R.A, R.KA)) (ht : R.p a.1 = ⊤) :
    L.h < C.rows.E L.c (L.faceLow a (L.top_grade a.1 ht)) :=
  L.gap_top a (L.face_le_dom a (L.top_grade a.1 ht)) ht

theorem srcE_r_le_h : C.rows.E L.c L.r ≤ L.h := TopSupport.le_evr_self _ K

/-! ## The frontier -/

/-- The frontier `e v = v c ∧ R_K (v r)`. -/
noncomputable def e (v : L.Dom → ExtOrd) : ExtOrd :=
  min (v L.cL) (extVisibilityReplace (v L.r) K K)

theorem e_le_c (v : L.Dom → ExtOrd) : L.e v ≤ v L.cL := min_le_left _ _

theorem e_congr {v₁ v₂ : L.Dom → ExtOrd} (hc : v₁ L.cL = v₂ L.cL) (hr : v₁ L.r = v₂ L.r) :
    L.e v₁ = L.e v₂ := by
  unfold e; rw [hc, hr]

/-- The frontier commutes with every `K`-visible cap. -/
theorem e_min {γ : ExtOrd} (hγ : SelfVis K γ) (v : L.Dom → ExtOrd) :
    L.e (fun d => min (v d) γ) = min (L.e v) γ := by
  unfold e
  rw [evr_min_of_selfVis hγ le_rfl le_rfl, min_min_min_comm, min_self]

section Lawful

variable {v : L.Dom → ExtOrd} (hv : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) v)
include hv

theorem c_selfVis : SelfVis K (v L.cL) := by
  have h : SelfVis (C.scheme.grade L.c) (v L.cL) := (hv.orderly L.cL).symm
  rwa [L.c_grade] at h

theorem e_selfVis : SelfVis K (L.e v) :=
  selfVis_min (L.c_selfVis hv) (TopSupport.selfVis_evr_self K _)

/-- One exact bounded witness for any lawful labelling of the owner's lower domain. -/
theorem exists_witness : ∃ τ : ExtOrd → ExtOrd, Witness (gTop K) τ ∧ (∀ x, τ x ≤ v L.cL) ∧
    ∀ d : L.Dom, τ (C.rows.E L.c d) = min (v d) (v L.cL) := by
  have h := exists_bounded_exact_capped_witness (grade := fun d : L.Dom => C.scheme.grade d.1)
    (c := L.cL) (p := v) (fun d => d.2.2) (hv.orderly L.cL).symm (hv.locality L.cL)
  have hg : C.scheme.grade L.cL.1 = K := L.c_grade
  rwa [hg] at h

omit hv in
/-- The frontier is the witness's reading of the rounded source. -/
theorem e_eq_read {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop K) τ)
    (hread : ∀ d : L.Dom, τ (C.rows.E L.c d) = min (v d) (v L.cL)) (hvis : SelfVis K (v L.cL)) :
    L.e v = τ L.h := by
  unfold e h
  rw [hτ.comm_gTop _ le_rfl, hread, evr_min_of_selfVis hvis le_rfl le_rfl, min_comm]

/-- The frontier is at most every donor-top face value (GAP through the witness). -/
theorem e_le_top (a : P.scheme.below (R.A, R.KA)) (ht : R.p a.1 = ⊤) :
    L.e v ≤ v (L.faceLow a (L.top_grade a.1 ht)) := by
  obtain ⟨τ, hτ, -, hread⟩ := L.exists_witness hv
  rw [L.e_eq_read hτ hread (L.c_selfVis hv)]
  exact (hτ.mono (L.h_lt_top a ht).le).trans ((hread _).le.trans (min_le_left _ _))

end Lawful

/-! ## The frontier at a cutoff -/

theorem domLe {j : ℕ} (hj : K ≤ j) : GradedLe (C.scheme.cell L.c) (effC J j) :=
  ⟨Finset.subset_univ _, by
    change C.scheme.grade L.c ≤ min j J
    rw [L.c_grade]; exact le_min hj (L.K_lt_N.le.trans R.N_le)⟩

/-- The restriction of a present private section to the owner's lower domain. -/
def lowD {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC J j) → ExtOrd) (d : L.Dom) : ExtOrd :=
  v (CellScheme.below.mono (L.domLe hj) d)

theorem lowD_respects {j : ℕ} (hj : K ≤ j) {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v) :
    RespectsSemanticsBelow C.rows (C.scheme.cell L.c) (L.lowD hj v) :=
  hv.mono (L.domLe hj)

theorem lowD_face {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC J j) → ExtOrd)
    (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ K) :
    L.lowD hj v (L.faceLow a h) = v (R.privFace a (h.trans hj)) := rfl

/-- The frontier of a present private section. -/
noncomputable def eC {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC J j) → ExtOrd) : ExtOrd :=
  L.e (L.lowD hj v)

theorem eC_selfVis {j : ℕ} (hj : K ≤ j) {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v) : SelfVis K (L.eC hj v) :=
  L.e_selfVis (L.lowD_respects hj hv)

theorem eC_min {j : ℕ} (hj : K ≤ j) {γ : ExtOrd} (hγ : SelfVis K γ)
    (v : C.scheme.below (effC J j) → ExtOrd) :
    L.eC hj (fun d => min (v d) γ) = min (L.eC hj v) γ :=
  L.e_min hγ (L.lowD hj v)

/-- Cap agreement of two present sections gives cap agreement of their frontiers. -/
theorem eC_agree {j : ℕ} (hj : K ≤ j) {γ : ExtOrd} (hγ : SelfVis K γ)
    {v v₁ : C.scheme.below (effC J j) → ExtOrd} (hagree : ∀ d, min (v₁ d) γ = min (v d) γ) :
    min (L.eC hj v₁) γ = min (L.eC hj v) γ := by
  rw [← L.eC_min hj hγ, ← L.eC_min hj hγ]
  congr 1
  funext d
  exact hagree _

theorem eC_le_top {j : ℕ} (hj : K ≤ j) {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v) (a : P.scheme.below (R.A, R.KA))
    (ht : R.p a.1 = ⊤) : L.eC hj v ≤ v (R.privFace a ((L.top_grade a.1 ht).trans hj)) :=
  L.e_le_top (L.lowD_respects hj hv) a ht

include L in
/-- A cap permissible at the cutoff is `K`-visible once the low reference is present. -/
theorem selfVis_K_of_effC {j : ℕ} (hj : K ≤ j) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) :
    SelfVis K γ := hγ.mono (le_min hj ((L.K_lt_N).le.trans R.N_le))

end LowRef

/-! ## Two-threshold states -/

/-- A two-threshold state: a receiving state and the stored cutoff. -/
structure TState (R : Ref I nP N J P C) (j : ℕ) where
  /-- The receiving state. -/
  st : R.State j
  /-- The stored cutoff. -/
  b : ExtOrd

variable {R}

open Classical in
/-- The maximum of the request fields with a non-top donor label, present or future (empty
maximum bottom). -/
noncomputable def State.nonTopMax {j : ℕ} (st : R.State j) : ExtOrd :=
  (Finset.univ.filter fun d : Cell P.scheme => R.p d ≠ ⊤).sup fun d => st.sourceProfile (.req d)

/-- The cap field: numerical once present, persistent before. -/
noncomputable def State.capField {j : ℕ} (st : R.State j) : ExtOrd := st.sourceProfile (.priv R.cap)

theorem State.le_nonTopMax {j : ℕ} (st : R.State j) {d : Cell P.scheme} (hd : R.p d ≠ ⊤) :
    st.sourceProfile (.req d) ≤ st.nonTopMax := by
  classical
  exact Finset.le_sup (f := fun d => st.sourceProfile (.req d)) (Finset.mem_filter.mpr
    ⟨Finset.mem_univ _, hd⟩)

theorem State.nonTopMax_lt_iff {j : ℕ} (st : R.State j) {b : ExtOrd} (hb : ⊥ < b) :
    st.nonTopMax < b ↔ ∀ d, R.p d ≠ ⊤ → st.sourceProfile (.req d) < b := by
  classical
  unfold State.nonTopMax
  rw [Finset.sup_lt_iff hb]
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]

theorem State.nonTopMax_congr {j : ℕ} {st st₁ : R.State j}
    (h : ∀ d, R.p d ≠ ⊤ → st₁.sourceProfile (.req d) = st.sourceProfile (.req d)) :
    st₁.nonTopMax = st.nonTopMax := by
  classical
  unfold State.nonTopMax
  apply Finset.sup_congr rfl
  intro d hd
  exact h d (Finset.mem_filter.mp hd).2

theorem State.capField_of_present {j : ℕ} (st : R.State j) (hj : N ≤ j) :
    st.capField = st.v (R.capC hj) := by
  unfold State.capField
  rw [st.sourceProfile_of_present (f := .priv R.cap) (by
    change C.scheme.grade R.cap ≤ j; rw [R.grade_cap]; exact hj)]
  rfl

theorem State.capField_of_future {j : ℕ} (st : R.State j) (hj : ¬ N ≤ j) :
    st.capField = st.shadowC R.cap := by
  unfold State.capField
  rw [st.sourceProfile_of_future (f := .priv R.cap) (by
    change ¬ C.scheme.grade R.cap ≤ j; rw [R.grade_cap]; exact hj)]
  rfl

theorem State.sourceProfile_req_of_present {j : ℕ} (st : R.State j) (d : Cell P.scheme)
    (h : P.scheme.grade d ≤ j) : st.sourceProfile (.req d) = st.u (reqCell d h) :=
  st.sourceProfile_of_present (f := .req d) h

theorem State.sourceProfile_req_of_future {j : ℕ} (st : R.State j) (d : Cell P.scheme)
    (h : ¬ P.scheme.grade d ≤ j) : st.sourceProfile (.req d) = st.shadowP d :=
  st.sourceProfile_of_future (f := .req d) h

/-- **Two-threshold admissibility**: receiving admissibility, `K`-visibility of the stored
cutoff, LOW from grade `K` and HIGH from grade `N` (its selector half is the receiving
relation). -/
structure LowRef.TAdmissible {K : ℕ} (L : R.LowRef K) {j : ℕ} (S : R.TState j) : Prop where
  adm : R.Admissible S.st
  /-- The stored cutoff's persistent grade-one observation. -/
  b_vis : SelfVis 1 S.b
  /-- The stored cutoff is `K`-visible once numerically present. -/
  b_visK : K ≤ j → SelfVis K S.b
  low : ∀ hj : K ≤ j, S.st.gate ≠ ⊥ → S.st.nonTopMax < S.b → S.b < S.st.capField →
    ∀ t (ht : R.p t = ⊤),
      max S.b (L.eC hj S.st.v) ≤ S.st.u (reqCell t ((L.top_grade t ht).trans hj))
  high : ∀ hj : N ≤ j, S.st.gate ≠ ⊥ → min S.b (S.st.v (R.capC hj)) = R.cut (R.lowC hj S.st.v)

/-! ## The actual state -/

variable (R) in
/-- The actual two-threshold state: the actual pair with the stored cutoff the actual cut. -/
noncomputable def actualTState (j : ℕ) : R.TState j := ⟨R.actualState j, R.cut R.vactL⟩

/-- The actual state is admissible: HIGH because the actual cut is below the actual cap, LOW
because every donor-top field is literally top — no physical history is imposed. -/
theorem LowRef.actual_tadmissible {K : ℕ} (L : R.LowRef K) (j : ℕ) :
    L.TAdmissible (R.actualTState j) where
  adm := R.actual_admissible j
  b_vis := (R.selfVis_cut (Active.selfVis_cap R R.actual_active)).mono (L.K_pos.trans L.K_lt_N.le)
  b_visK _ := (R.selfVis_cut (Active.selfVis_cap R R.actual_active)).mono L.K_lt_N.le
  low _ _ _ _ t ht := by
    change _ ≤ R.p t
    rw [ht]; exact le_top
  high _ _ := by
    change min (R.cut R.vactL) (R.vact R.cap) = R.cut R.vactL
    exact min_eq_left (R.cut_le_cap _)

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CappedDonorRelease
section _Consolidated_002

/-! # Exact release of the private frontier (audit16 §2, note §3.2)

The second original-row operation of the two-threshold family, on the **unchanged private scheme
`C`**, from the strict source gap (GAP) and numerical shielding.

Every extension call below goes through the equal-index form of bountifulness
(`Semantics.IsBountiful.extend`, in `CappedDonorReceiving`), so no separate case is needed when
the owner's lower domain is the whole cutoff or the low face is the owner's whole lower domain.

**Exact frontier release, arbitrary root** (`LowRef.exists_release`; newapproach2 §5): let `v`
be lawful at a cutoff `j ≥ K`, let `γ > ⊥` be permissible there, and suppose the frontier
exceeds `γ` while every present donor non-top face value is strictly below `γ` (SHIELD, on the
whole present root, high grades included).  Then there is a lawful `v'` with the whole present
face literal, every value retained below `γ`, the low source exactly `γ`, the owner's value not
lowered, and frontier exactly `γ`:

* with `L = v c > γ` and `τ` the exact normalized witness of `v` at `c`, retune
  `ν x = τ x ∧ γ` for `x ≤ h` and `ν x = τ x` above `h` (`releaseShifter`) — bounded, monotone
  and replacement-compatible through `K` because `h` is `K`-visible (`releaseShifter_witness`);
* `w = ν ∘ E_c` is lawful on the owner's whole lower domain by source-block transport: it has the
  bottom pattern of the lawful capped old target `v ∧ L = τ ∘ E_c` because `γ` is positive;
  GAP keeps the donor-top face values at `τ ∘ E_c`, SHIELD keeps the non-top ones, so
  `w = v ∧ L` on the face, `w c = L` and `w r = γ`;
* restore the exact **grade-`≤ K` part of the face** at cap `L` inside the owner's lower domain
  (`L` is a valid grade-`K` cap there; an empty low part needs no call) and prescribe the result
  into the cutoff at cap `γ` by old `C`-bountifulness — two extension calls inside the unchanged
  `C`;
* a face cell of grade above `K` is donor non-top, so SHIELD and the `γ`-cap agreement fix its
  value exactly: the two caps `L` (through `K` only) and `γ` (at the cutoff) are kept apart.

This may alter private values above `γ`; it does not retain them literally.  Still-future
coordinates are outside the current numerical domain and are untouched when the lemma is applied
to a source-state fibre.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd SharpWitnessComposition AmalgamationPlan

namespace CappedDonor

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C} {K : ℕ} (L : R.LowRef K)

namespace LowRef

/-! ## The release shifter -/

/-- The release shifter: the old witness capped at `γ` up to `h`, the old witness above. -/
noncomputable def releaseShifter (τ : ExtOrd → ExtOrd) (h γ : ExtOrd) (x : ExtOrd) : ExtOrd :=
  if x ≤ h then min (τ x) γ else τ x

omit L in
theorem releaseShifter_of_le {τ : ExtOrd → ExtOrd} {h γ x : ExtOrd} (hx : x ≤ h) :
    releaseShifter τ h γ x = min (τ x) γ := by
  unfold releaseShifter; rw [ite_eq_left hx]

omit L in
theorem releaseShifter_of_lt {τ : ExtOrd → ExtOrd} {h γ x : ExtOrd} (hx : h < x) :
    releaseShifter τ h γ x = τ x := by
  unfold releaseShifter; rw [ite_eq_right (not_le.mpr hx)]

omit L in
theorem releaseShifter_eq_bot_iff {τ : ExtOrd → ExtOrd} {h γ : ExtOrd} (hγ : γ ≠ ⊥) (x : ExtOrd) :
    releaseShifter τ h γ x = ⊥ ↔ τ x = ⊥ := by
  unfold releaseShifter
  split_ifs
  · simp only [min_eq_bot, hγ, or_false]
  · exact Iff.rfl

omit L in
theorem releaseShifter_le {τ : ExtOrd → ExtOrd} (h γ x : ExtOrd) :
    releaseShifter τ h γ x ≤ τ x := by
  unfold releaseShifter
  split_ifs
  · exact min_le_left _ _
  · exact le_rfl

omit L in
/-- The release shifter is a normalized witness through `K` whenever the old witness is, the
split point `h` and the cap `γ` are `K`-visible and `γ` is positive. -/
theorem releaseShifter_witness {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop K) τ) {h γ : ExtOrd}
    (hh : SelfVis K h) (hγ : SelfVis K γ) (hγpos : γ ≠ ⊥) :
    Witness (gTop K) (releaseShifter τ h γ) where
  anti := hτ.anti
  vis := hτ.vis
  bot := by rw [releaseShifter_of_le bot_le, hτ.bot, min_bot_left]
  mono := by
    intro x y hxy
    by_cases hy : y ≤ h
    · rw [releaseShifter_of_le (hxy.trans hy), releaseShifter_of_le hy]
      exact min_le_min_right _ (hτ.mono hxy)
    · rw [releaseShifter_of_lt (not_le.mp hy)]
      exact (releaseShifter_le h γ x).trans (hτ.mono hxy)
  clause5 := by
    intro x kk hle i hi
    by_cases hkk : kk ≤ K
    · have h1 : τ (extVisibilityReplace x kk i) = extVisibilityReplace (τ x) kk i :=
        hτ.clause5 x kk (by rw [gTop_of_le hkk]; exact le_top) i hi
      by_cases hx : x ≤ h
      · rw [releaseShifter_of_le hx, releaseShifter_of_le (evr_le_of_le_selfVis hh hkk hi hx), h1,
          evr_min_of_selfVis hγ hkk hi]
      · rw [releaseShifter_of_lt (not_le.mp hx),
          releaseShifter_of_lt (lt_evr_of_selfVis_lt (hh.mono hkk) (not_le.mp hx)), h1]
    · rw [gTop_of_gt (not_le.mp hkk), le_bot_iff] at hle
      have hx : τ x = ⊥ := (releaseShifter_eq_bot_iff hγpos x).mp hle
      have h1 : τ (extVisibilityReplace x kk i) = ⊥ := by
        rw [hτ.clause5 x kk (by rw [gTop_of_gt (not_le.mp hkk), hx]) i hi, hx,
          extVisibilityReplace_bot]
      rw [hle, extVisibilityReplace_bot]
      exact (releaseShifter_eq_bot_iff hγpos _).mpr h1

/-! ## Geometry of the owner's lower domain at a cutoff -/

/-- The low part of the face lies in the owner's lower domain. -/
theorem faceLe : GradedLe (R.A', min R.KA K) (C.scheme.cell L.c) :=
  ⟨L.A'_sub, (min_le_right _ _).trans_eq L.c_grade.symm⟩

theorem grade_cell_c : (C.scheme.cell L.c).2 = K := L.c_grade

/-- The owner as a present private cell. -/
def cC {j : ℕ} (hj : K ≤ j) : C.scheme.below (effC J j) := CellScheme.below.mono (L.domLe hj) L.cL

/-- The low source as a present private cell. -/
def rC {j : ℕ} (hj : K ≤ j) : C.scheme.below (effC J j) := CellScheme.below.mono (L.domLe hj) L.r

theorem lowD_cL {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC J j) → ExtOrd) :
    L.lowD hj v L.cL = v (L.cC hj) := rfl

theorem lowD_r {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC J j) → ExtOrd) :
    L.lowD hj v L.r = v (L.rC hj) := rfl

/-- The frontier bounds the low source from below at a positive cap. -/
theorem le_r_of_lt_e {v : L.Dom → ExtOrd} {γ : ExtOrd} (hγ : SelfVis K γ) (he : γ < L.e v) :
    γ ≤ v L.r := by
  by_contra hlt
  have h1 : extVisibilityReplace (v L.r) K K ≤ γ :=
    evr_le_of_le_selfVis hγ le_rfl le_rfl (not_le.mp hlt).le
  exact absurd ((he.trans_le (min_le_right _ _)).trans_le h1) (lt_irrefl _)

/-! ## Exact frontier release -/

/-- **Exact frontier release, arbitrary root** (audit16 §2 (1), note §3.2; newapproach2 §5):
with the frontier above a positive permissible cap `γ` and every present donor non-top face
value strictly below `γ` (SHIELD), there is a lawful private section with the whole present face
literal, every value retained below `γ`, the low source exactly `γ`, the owner's value not
lowered, and frontier exactly `γ`. -/
theorem exists_release {j : ℕ} (hj : K ≤ j) {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hγpos : γ ≠ ⊥) (he : γ < L.eC hj v)
    (hshield : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j), R.p a.1 ≠ ⊤ →
      v (R.privFace a h) < γ) :
    ∃ v' : C.scheme.below (effC J j) → ExtOrd, RespectsSemanticsBelow C.rows (effC J j) v' ∧
      (∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
        v' (R.privFace a h) = v (R.privFace a h)) ∧
      (∀ d, min (v' d) γ = min (v d) γ) ∧ v' (L.rC hj) = γ ∧ v (L.cC hj) ≤ v' (L.cC hj) ∧
      L.eC hj v' = γ := by
  have hγK : SelfVis K γ := L.selfVis_K_of_effC hj hγ
  -- the old section on the owner's lower domain and its exact witness
  set w₀ := L.lowD hj v with hw₀def
  have hw₀ : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) w₀ := L.lowD_respects hj hv
  have hLvis : SelfVis K (w₀ L.cL) := L.c_selfVis hw₀
  have hγL : γ < w₀ L.cL := he.trans_le (L.e_le_c _)
  have hγr : γ ≤ w₀ L.r := L.le_r_of_lt_e hγK he
  obtain ⟨τ, hτ, -, hread⟩ := L.exists_witness hw₀
  -- the retuned shifter and the released section on the owner's lower domain
  have hν : Witness (gTop K) (releaseShifter τ L.h γ) :=
    releaseShifter_witness hτ L.h_selfVis hγK hγpos
  set w : L.Dom → ExtOrd := fun d => releaseShifter τ L.h γ (C.rows.E L.c d) with hwdef
  have hE : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) (C.rows.E L.c) := C.consistent L.c
  have hgrade : ∀ d : L.Dom, C.scheme.grade d.1 ≤ K := L.grade_dom
  -- the capped old target is lawful with the same bottom pattern
  have hcapL : extVisibilityReplace (w₀ L.cL) (C.scheme.cell L.c).2 (C.scheme.cell L.c).2 =
      w₀ L.cL := by
    rw [L.grade_cell_c]; exact hLvis
  have ht : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) (fun d => τ (C.rows.E L.c d)) := by
    have := hw₀.cap hcapL
    have heq : (fun d : L.Dom => τ (C.rows.E L.c d)) = fun d => min (w₀ d) (w₀ L.cL) :=
      funext hread
    rw [heq]; exact this
  have hw : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) w := by
    refine (map_respects_iff_rowBlockBottom hE hgrade (boundedMap_of_witness hν)).mpr ?_
    refine rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects ht) fun d => ?_
    exact releaseShifter_eq_bot_iff hγpos _
  -- values of the released section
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
  have hwface : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ K),
      w (L.faceLow a h) = min (w₀ (L.faceLow a h)) (w₀ L.cL) := by
    intro a h
    change releaseShifter τ L.h γ (C.rows.E L.c (L.faceLow a h)) = _
    by_cases hat : R.p a.1 = ⊤
    · have hlt : L.h < C.rows.E L.c (L.faceLow a h) := L.h_lt_top a hat
      rw [releaseShifter_of_lt hlt, hread]
    · have hlt : w₀ (L.faceLow a h) < γ := hshield a (h.trans hj) hat
      unfold releaseShifter
      split_ifs
      · rw [hread, min_eq_left ((min_le_left _ _).trans hlt.le)]
      · rw [hread]
  -- restore the exact low part of the face at cap `L` inside the owner's lower domain
  have hrest : ∃ w' : L.Dom → ExtOrd, RespectsSemanticsBelow C.rows (C.scheme.cell L.c) w' ∧
      (∀ d, min (w' d) (w₀ L.cL) = min (w d) (w₀ L.cL)) ∧
      ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ K),
        w' (L.faceLow a h) = w₀ (L.faceLow a h) := by
    by_cases hk : 0 < min R.KA K
    · obtain ⟨w', hw', hcap', hface'⟩ := C.bountiful.extend (R.face_mem' hk (min_le_left _ _))
        (C.scheme.cell_mem L.c) L.faceLe (hw₀.mono L.faceLe) hw hcapL (by
          intro x
          have hx : P.scheme.grade (R.face.symm (R.faceLift' (min_le_left _ _) x)).1 ≤ K := by
            rw [R.face_symm_grade]; exact x.2.2.trans (min_le_right _ _)
          have e : CellScheme.below.mono L.faceLe x =
              L.faceLow (R.face.symm (R.faceLift' (min_le_left _ _) x)) hx := by
            apply Subtype.ext
            change x.1 = (R.face (R.face.symm (R.faceLift' _ x))).1
            rw [Equiv.apply_symm_apply]
            rfl
          rw [e, hwface _ hx, min_assoc, min_self])
      refine ⟨w', hw', hcap', fun a h => ?_⟩
      have hb : GradedLe (C.scheme.cell (R.face a).1) (R.A', min R.KA K) :=
        ⟨(R.face a).2.1, le_min ((R.face_grade a).trans_le a.2.2) ((R.face_grade a).trans_le h)⟩
      exact hface' ⟨(R.face a).1, hb⟩
    · exact ⟨w, hw, fun _ => rfl, fun a h => (R.face_absent hk a h).elim⟩
  obtain ⟨w', hw', hcap', hface'⟩ := hrest
  have hw'r : w' L.r = γ := by
    have h := hcap' L.r
    rw [hwr, min_eq_left hγL.le] at h
    exact eq_of_capAgree_of_lt (x := γ) (by rw [min_eq_left hγL.le]; exact h.symm) hγL
  have hw'c : w₀ L.cL ≤ w' L.cL := by
    have h := hcap' L.cL
    rw [hwc, min_self] at h
    exact le_of_capAgree_of_le (x := w₀ L.cL) (by rw [min_self]; exact h.symm) le_rfl
  have hw'cap : ∀ d, min (w' d) γ = min (w₀ d) γ := by
    intro d
    calc min (w' d) γ = min (min (w' d) (w₀ L.cL)) γ := by rw [min_assoc, min_eq_right hγL.le]
      _ = min (min (w d) (w₀ L.cL)) γ := by rw [hcap' d]
      _ = min (w d) γ := by rw [min_assoc, min_eq_right hγL.le]
      _ = min (w₀ d) γ := hwcap d
  -- prescribe the released lower section into the cutoff at cap `γ`
  obtain ⟨v', hv', hcap, hlow⟩ := C.bountiful.extend (C.scheme.cell_mem L.c)
    (R.effC_mem' (L.K_pos.trans hj)) (L.domLe hj) hw' hv hγ (fun d => (hw'cap d).symm)
  have hlowD : L.lowD hj v' = w' := funext fun d => hlow d
  refine ⟨v', hv', fun a h => ?_, hcap, ?_, ?_, ?_⟩
  · by_cases hK : P.scheme.grade a.1 ≤ K
    · change L.lowD hj v' (L.faceLow a hK) = L.lowD hj v (L.faceLow a hK)
      rw [hlowD]
      exact hface' a hK
    · exact eq_of_capAgree_of_lt (hcap _).symm (hshield a h fun ht => hK (L.top_grade a.1 ht))
  · change L.lowD hj v' L.r = γ
    rw [hlowD, hw'r]
  · change L.lowD hj v L.cL ≤ L.lowD hj v' L.cL
    rw [hlowD]; exact hw'c
  · unfold eC
    rw [hlowD]
    unfold e
    rw [hw'r, evr_eq_self_of_selfVis hγK, min_eq_right (hγL.le.trans hw'c)]

end LowRef

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CappedDonorRetarget
section _Consolidated_003

/-! # Uniform top retargeting and exact old-face restoration (audit16 §2, note §3.1)

The first of the two original-row operations of the two-threshold family: on the **unchanged
request scheme `P`**, using only its original rows and the original donor.

**Vertical gluing** (`RespectsSemanticsBelow.glue`): a lawful section on a lower grade set and a
lawful section on the full set with the same scope glue to a lawful section when, at every owner
above the lower grade, the lower section reads like the full one below the owner's own value.

**Uniform retargeting** (`retargetTops`, `retargetTops_respects`): let `u` be lawful at a cutoff
`j ≥ K`,
let `b` be positive and `K`-visible with every donor non-top value strictly below `b` and every
donor-top value at least `b`, and let `η ≥ b` be `K`-visible.  Replacing every designated
donor-top value by `η` and retaining every other value is lawful.  At a donor non-top owner the
capped target is unchanged.  At a donor-top owner `o` (grade `k ≤ K`) the original donor gives
`R_k(E_o d) < E_o t` between donor non-top and donor-top sources (`srcP_nonTop_lt_top`, from
the donor's exact witness at `o`); with `a_o` the maximum of the rounded non-top sources, the
new shifter is the exact normalized witness of `u` at `o` below `a_o`, constantly `η` above, and
bottom wherever the old witness is bottom — monotone, replacement-compatible through `k`, and
bottom-closed above `k` (`retargetShifter_witness`).  Availability uses the donor's witnesses at
designated tops and `u`'s witnesses elsewhere.  This is per-owner surgery, not one scalar
function of the values.

**Exact old-face restoration, arbitrary root** (`exists_retarget_restore`; newapproach2 §4):
given further a lawful private section whose present face values agree with `u` at every donor
non-top face cell and are at least `η` at every donor-top face cell, there is a lawful section
at the cutoff with the whole present face literally that section's, every donor non-top value
literally `u`'s, and every donor-top value at least `η`: restore only the **grade-`≤ K` part of
the face** inside the retargeted section through the effective grade `min K (arity P)` by old
`P`-bountifulness at cap `η`, then attach the unchanged higher-grade values by gluing — every
higher owner is donor non-top and lies below `b ≤ η`, so its whole locality target is unchanged.
The higher-grade face cells are donor non-top, so their prescribed values are `u`'s and the
gluing restores them too.  No bound `KA ≤ K` on the root arity is needed; an empty low part
needs no extension call.  The cap `η` is used as a bountifulness cap only through `K`, never at
a higher grade.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

/-! ## Vertical gluing -/

section Glue

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

open Classical in
/-- The glued section: the lower section on the lower set, the full section above. -/
noncomputable def glueSection {CI BJ : Finset ι × ℕ} (w : D.below CI → ExtOrd)
    (q : D.below BJ → ExtOrd) (d : D.below BJ) : ExtOrd :=
  if hd : GradedLe (D.cell d.1) CI then w ⟨d.1, hd⟩ else q d

theorem glueSection_of_le {CI BJ : Finset ι × ℕ} (w : D.below CI → ExtOrd)
    (q : D.below BJ → ExtOrd) {d : D.below BJ} (hd : GradedLe (D.cell d.1) CI) :
    glueSection w q d = w ⟨d.1, hd⟩ := by
  unfold glueSection; rw [dite_eq_left hd]

theorem glueSection_of_not_le {CI BJ : Finset ι × ℕ} (w : D.below CI → ExtOrd)
    (q : D.below BJ → ExtOrd) {d : D.below BJ} (hd : ¬ GradedLe (D.cell d.1) CI) :
    glueSection w q d = q d := by
  unfold glueSection; rw [dite_eq_right hd]

/-- **Vertical gluing**: with `CI` of the same scope as `BJ` and lower grade, a lawful section
`w` on `CI` and a lawful section `q` on `BJ` glue to a lawful section on `BJ` provided that, at
every owner `Sig` of `BJ` above `CI`, `w` reads like `q` below `Sig` capped at `q Sig`. -/
theorem RespectsSemanticsBelow.glue {CI BJ : Finset ι × ℕ} (h : GradedLe CI BJ)
    (hscope : CI.1 = BJ.1) {q : D.below BJ → ExtOrd} (hq : RespectsSemanticsBelow sem BJ q)
    {w : D.below CI → ExtOrd} (hw : RespectsSemanticsBelow sem CI w)
    (hcompat : ∀ Sig : D.below BJ, ¬ GradedLe (D.cell Sig.1) CI →
      ∀ (d : D.below (D.cell Sig.1)) (hd : GradedLe (D.cell d.1) CI),
        min (w ⟨d.1, hd⟩) (q Sig) = min (q (CellScheme.below.incl Sig d)) (q Sig)) :
    RespectsSemanticsBelow sem BJ (glueSection w q) where
  orderly d := by
    by_cases hd : GradedLe (D.cell d.1) CI
    · rw [glueSection_of_le w q hd]; exact hw.orderly ⟨d.1, hd⟩
    · rw [glueSection_of_not_le w q hd]; exact hq.orderly d
  locality Sig := by
    by_cases hS : GradedLe (D.cell Sig.1) CI
    · have key := hw.locality ⟨Sig.1, hS⟩
      have heq : (fun d : D.below (D.cell Sig.1) =>
          min (glueSection w q (CellScheme.below.incl Sig d)) (glueSection w q Sig)) =
          fun d => min (w (CellScheme.below.incl ⟨Sig.1, hS⟩ d)) (w ⟨Sig.1, hS⟩) := by
        funext d
        rw [glueSection_of_le w q hS, glueSection_of_le w q (d.2.trans hS)]
        rfl
      rw [heq]; exact key
    · have key := hq.locality Sig
      have heq : (fun d : D.below (D.cell Sig.1) =>
          min (glueSection w q (CellScheme.below.incl Sig d)) (glueSection w q Sig)) =
          fun d => min (q (CellScheme.below.incl Sig d)) (q Sig) := by
        funext d
        rw [glueSection_of_not_le w q hS]
        by_cases hd : GradedLe (D.cell d.1) CI
        · rw [glueSection_of_le w q (d := CellScheme.below.incl Sig d) hd]
          exact hcompat Sig hS d hd
        · rw [glueSection_of_not_le w q (d := CellScheme.below.incl Sig d) hd]
      rw [heq]; exact key
  availability Sig Xi₀ hs hg := by
    by_cases hS : GradedLe (D.cell Sig.1) CI
    · have hX : GradedLe (D.cell Xi₀.1) CI :=
        ⟨by rw [hscope]; exact Xi₀.2.1, by
          change D.grade Xi₀.1 ≤ CI.2
          rw [← hg]; exact hS.2⟩
      obtain ⟨Xi, hcell, hle⟩ := hw.availability ⟨Sig.1, hS⟩ ⟨Xi₀.1, hX⟩ hs hg
      refine ⟨⟨Xi.1, Xi.2.trans h⟩, hcell, ?_⟩
      rw [glueSection_of_le w q hS, glueSection_of_le w q (d := ⟨Xi.1, Xi.2.trans h⟩) Xi.2]
      exact hle
    · obtain ⟨Xi, hcell, hle⟩ := hq.availability Sig Xi₀ hs hg
      have hX : ¬ GradedLe (D.cell Xi.1) CI := by
        intro hX
        apply hS
        refine ⟨by rw [hscope]; exact Sig.2.1, ?_⟩
        have h1 : D.grade Xi.1 = D.grade Xi₀.1 := congrArg Prod.snd hcell
        change D.grade Sig.1 ≤ CI.2
        rw [hg, ← h1]; exact hX.2
      refine ⟨Xi, hcell, ?_⟩
      rw [glueSection_of_not_le w q hS, glueSection_of_not_le w q hX]
      exact hle

end Glue

namespace CappedDonor

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-! ## The donor's source separation at a donor-top owner -/

/-- At a donor-top owner, the original donor separates the sources: every donor non-top source
rounded at the owner's grade lies strictly below every donor-top source. -/
theorem srcP_nonTop_lt_top {j : ℕ} (o : P.scheme.below (effP nP j)) (ho : R.p o.1 = ⊤)
    (d t : P.scheme.below (P.scheme.cell o.1)) (hd : R.p d.1 ≠ ⊤) (ht : R.p t.1 = ⊤) :
    extVisibilityReplace (P.rows.E o.1 d) (P.scheme.grade o.1) (P.scheme.grade o.1) <
      P.rows.E o.1 t := by
  have hp := R.p_respects.toBelow (effP nP j)
  obtain ⟨τ, hτ, -, hread⟩ := exists_bounded_exact_capped_witness
    (grade := fun d : P.scheme.below (P.scheme.cell o.1) => P.scheme.grade d.1)
    (c := ⟨o.1, GradedLe.refl _⟩) (p := fun d => R.p d.1) (fun d => d.2.2)
    (hp.orderly o).symm (hp.locality o)
  have hd' : τ (P.rows.E o.1 d) = R.p d.1 := by
    rw [hread]
    change min (R.p d.1) (R.p o.1) = _
    rw [ho, min_top_right]
  have ht' : τ (P.rows.E o.1 t) = ⊤ := by
    rw [hread]
    change min (R.p t.1) (R.p o.1) = _
    rw [ho, ht, min_top_right]
  by_contra hle
  have h := hτ.mono (not_lt.mp hle)
  rw [ht', hτ.comm_gTop _ le_rfl, hd', top_le_iff] at h
  exact TopSupport.evr_ne_top hd _ _ h

/-! ## Uniform retargeting -/

open Classical in
/-- Replace every designated donor-top value by `η`, retain every other value. -/
noncomputable def retargetTops {j : ℕ} (η : ExtOrd) (u : P.scheme.below (effP nP j) → ExtOrd)
    (d : P.scheme.below (effP nP j)) : ExtOrd :=
  if R.p d.1 = ⊤ then η else u d

theorem retargetTops_of_top {j : ℕ} (η : ExtOrd) (u : P.scheme.below (effP nP j) → ExtOrd)
    {d : P.scheme.below (effP nP j)} (h : R.p d.1 = ⊤) : retargetTops (R := R) η u d = η := by
  unfold retargetTops; rw [ite_eq_left h]

theorem retargetTops_of_nonTop {j : ℕ} (η : ExtOrd) (u : P.scheme.below (effP nP j) → ExtOrd)
    {d : P.scheme.below (effP nP j)} (h : R.p d.1 ≠ ⊤) : retargetTops (R := R) η u d = u d := by
  unfold retargetTops; rw [ite_eq_right h]

section Retarget

variable {K : ℕ} (L : R.LowRef K) {j : ℕ} {u : P.scheme.below (effP nP j) → ExtOrd}
  {b η : ExtOrd}

/-- The hypotheses of the retargeting lemma: a lawful section whose donor non-top values lie
strictly below a positive `K`-visible `b` and whose donor-top values are at least `b`, and a
`K`-visible target `η ≥ b`. -/
structure RetargetData (u : P.scheme.below (effP nP j) → ExtOrd) (b η : ExtOrd) : Prop where
  respects : RespectsSemanticsBelow P.rows (effP nP j) u
  b_vis : SelfVis K b
  b_pos : ⊥ < b
  nonTop_lt : ∀ d, R.p d.1 ≠ ⊤ → u d < b
  top_ge : ∀ d, R.p d.1 = ⊤ → b ≤ u d
  η_vis : SelfVis K η
  b_le_η : b ≤ η

variable (hj : K ≤ j) (hu : RetargetData (R := R) (K := K) u b η)

include L hj hu

omit L hj in
theorem RetargetData.retargetTops_le (d : P.scheme.below (effP nP j)) :
    retargetTops (R := R) η u d ≤ η := by
  by_cases h : R.p d.1 = ⊤
  · rw [retargetTops_of_top η u h]
  · rw [retargetTops_of_nonTop η u h]; exact ((hu.nonTop_lt d h).le.trans hu.b_le_η)

omit L hj in
theorem RetargetData.top_pos {d : P.scheme.below (effP nP j)} (h : R.p d.1 = ⊤) : ⊥ < u d :=
  hu.b_pos.trans_le (hu.top_ge d h)

omit hj in
/-- The rounded non-top sources below an owner. -/
noncomputable def RetargetData.srcMax (o : P.scheme.below (effP nP j)) : ExtOrd :=
  letI := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
  (Finset.univ.filter fun d : P.scheme.below (P.scheme.cell o.1) => R.p d.1 ≠ ⊤).sup
    fun d => extVisibilityReplace (P.rows.E o.1 d) (P.scheme.grade o.1) (P.scheme.grade o.1)

omit L hj hu in
theorem RetargetData.srcMax_selfVis (o : P.scheme.below (effP nP j)) :
    SelfVis (P.scheme.grade o.1) (RetargetData.srcMax (R := R) o) :=
  TopSupport.selfVis_sup_evr _ _ _

omit L hj hu in
theorem RetargetData.le_srcMax (o : P.scheme.below (effP nP j))
    {d : P.scheme.below (P.scheme.cell o.1)} (hd : R.p d.1 ≠ ⊤) :
    P.rows.E o.1 d ≤ RetargetData.srcMax (R := R) o := by
  let _ := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
  exact (TopSupport.le_evr_self _ _).trans (Finset.le_sup (f := fun d =>
    extVisibilityReplace (P.rows.E o.1 d) (P.scheme.grade o.1) (P.scheme.grade o.1))
    (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩))

omit L hj hu in
/-- Every donor-top source below a donor-top owner exceeds the rounded non-top sources. -/
theorem RetargetData.srcMax_lt_top (o : P.scheme.below (effP nP j)) (ho : R.p o.1 = ⊤)
    {t : P.scheme.below (P.scheme.cell o.1)} (ht : R.p t.1 = ⊤) :
    RetargetData.srcMax (R := R) o < P.rows.E o.1 t := by
  let _ := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
  have hpos : ⊥ < P.rows.E o.1 t := by
    have hp := R.p_respects.toBelow (effP nP j)
    obtain ⟨τ, hτ, -, hread⟩ := exists_bounded_exact_capped_witness
      (grade := fun d : P.scheme.below (P.scheme.cell o.1) => P.scheme.grade d.1)
      (c := ⟨o.1, GradedLe.refl _⟩) (p := fun d => R.p d.1) (fun d => d.2.2)
      (hp.orderly o).symm (hp.locality o)
    have h := hread t
    change τ (P.rows.E o.1 t) = min (R.p t.1) (R.p o.1) at h
    rw [ht, ho, min_top_right] at h
    apply bot_lt_iff_ne_bot.mpr
    intro hbot
    rw [hbot, hτ.bot] at h
    exact bot_ne_top h
  unfold RetargetData.srcMax
  rw [Finset.sup_lt_iff hpos]
  intro d hd
  exact R.srcP_nonTop_lt_top o ho d t (Finset.mem_filter.mp hd).2 ht

/-- The shifter at a donor-top owner: the old witness where it is bottom or below the rounded
non-top sources, constantly `η` above. -/
noncomputable def retargetShifter (τ : ExtOrd → ExtOrd) (a η : ExtOrd) (x : ExtOrd) : ExtOrd :=
  if τ x = ⊥ then ⊥ else if x ≤ a then τ x else η

omit L hj hu in
theorem retargetShifter_of_bot {τ : ExtOrd → ExtOrd} {a η x : ExtOrd} (h : τ x = ⊥) :
    retargetShifter τ a η x = ⊥ := by
  unfold retargetShifter; rw [ite_eq_left h]

omit L hj hu in
theorem retargetShifter_of_le {τ : ExtOrd → ExtOrd} {a η x : ExtOrd} (hx : x ≤ a) :
    retargetShifter τ a η x = τ x := by
  unfold retargetShifter
  by_cases h : τ x = ⊥
  · rw [ite_eq_left h, h]
  · rw [ite_eq_right h, ite_eq_left hx]

omit L hj hu in
theorem retargetShifter_of_lt {τ : ExtOrd → ExtOrd} {a η x : ExtOrd} (h : τ x ≠ ⊥) (hx : a < x) :
    retargetShifter τ a η x = η := by
  unfold retargetShifter; rw [ite_eq_right h, ite_eq_right (not_le.mpr hx)]

omit L hj hu in
/-- The retargeting shifter is a normalized witness through `k` whenever the old witness is, the
split point is `k`-visible with the old witness at most `b ≤ η` there, and `η` is `k`-visible and
positive. -/
theorem retargetShifter_witness {k : ℕ} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop k) τ)
    {a b η : ExtOrd} (ha : SelfVis k a) (hτa : τ a ≤ b) (hbη : b ≤ η) (hη : SelfVis k η)
    (hηpos : ⊥ < η) : Witness (gTop k) (retargetShifter τ a η) where
  anti := hτ.anti
  vis := hτ.vis
  bot := retargetShifter_of_bot hτ.bot
  mono := by
    intro x y hxy
    by_cases hx : τ x = ⊥
    · rw [retargetShifter_of_bot hx]; exact bot_le
    have hy : τ y ≠ ⊥ := fun hy => hx (le_bot_iff.mp (hy ▸ hτ.mono hxy))
    by_cases hya : y ≤ a
    · rw [retargetShifter_of_le (hxy.trans hya), retargetShifter_of_le hya]
      exact hτ.mono hxy
    · rw [retargetShifter_of_lt hy (not_le.mp hya)]
      by_cases hxa : x ≤ a
      · rw [retargetShifter_of_le hxa]
        exact (hτ.mono hxa).trans (hτa.trans hbη)
      · rw [retargetShifter_of_lt hx (not_le.mp hxa)]
  clause5 := by
    intro x kk hle i hi
    by_cases hkk : kk ≤ k
    · by_cases hx : τ x = ⊥
      · have h1 : τ (extVisibilityReplace x kk i) = ⊥ := by
          rw [hτ.clause5 x kk (by rw [gTop_of_le hkk]; exact le_top) i hi, hx,
            extVisibilityReplace_bot]
        rw [retargetShifter_of_bot hx, retargetShifter_of_bot h1, extVisibilityReplace_bot]
      · have h1 : τ (extVisibilityReplace x kk i) = extVisibilityReplace (τ x) kk i :=
          hτ.clause5 x kk (by rw [gTop_of_le hkk]; exact le_top) i hi
        by_cases hxa : x ≤ a
        · have h2 : extVisibilityReplace x kk i ≤ a := evr_le_of_le_selfVis ha hkk hi hxa
          rw [retargetShifter_of_le hxa, retargetShifter_of_le h2, h1]
        · have h2 : a < extVisibilityReplace x kk i :=
            lt_evr_of_selfVis_lt (ha.mono hkk) (not_le.mp hxa)
          have h3 : τ (extVisibilityReplace x kk i) ≠ ⊥ := by
            rw [h1]; exact extVisibilityReplace_ne_bot hx _ _
          rw [retargetShifter_of_lt hx (not_le.mp hxa), retargetShifter_of_lt h3 h2,
            evr_eq_self_of_selfVis (hη.mono hkk) i]
    · -- above `k` the suppressor is bottom: bottom is closed under replacement
      rw [gTop_of_gt (not_le.mp hkk), le_bot_iff] at hle
      have hx : τ x = ⊥ := by
        by_contra hx
        unfold retargetShifter at hle
        rw [ite_eq_right hx] at hle
        split_ifs at hle with hxa
        · exact hx hle
        · exact absurd hle (ne_bot_of_gt hηpos)
      have h1 : τ (extVisibilityReplace x kk i) = ⊥ := by
        rw [hτ.clause5 x kk (by rw [gTop_of_gt (not_le.mp hkk), hx]) i hi, hx,
          extVisibilityReplace_bot]
      rw [hle, retargetShifter_of_bot h1, extVisibilityReplace_bot]

omit hj in
/-- **Uniform top retargeting is lawful** (audit16 §2, note §3.1). -/
theorem RetargetData.retargetTops_respects :
    RespectsSemanticsBelow P.rows (effP nP j) (retargetTops (R := R) η u) where
  orderly d := by
    by_cases h : R.p d.1 = ⊤
    · rw [retargetTops_of_top η u h]
      exact (hu.η_vis.mono ((L.top_grade d.1 h).trans_eq' rfl)).symm
    · rw [retargetTops_of_nonTop η u h]; exact hu.respects.orderly d
  locality o := by
    by_cases ho : R.p o.1 = ⊤
    · -- a donor-top owner: per-owner surgery on the exact witness
      obtain ⟨τ, hτ, -, hread⟩ := exists_bounded_exact_capped_witness
        (grade := fun d : P.scheme.below (P.scheme.cell o.1) => P.scheme.grade d.1)
        (c := ⟨o.1, GradedLe.refl _⟩) (p := fun d => u (CellScheme.below.incl o d))
        (fun d => d.2.2) (hu.respects.orderly o).symm (hu.respects.locality o)
      have hko : P.scheme.grade o.1 ≤ K := L.top_grade o.1 ho
      have hτa : τ (RetargetData.srcMax (R := R) o) ≤ b := by
        let _ := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
        unfold RetargetData.srcMax
        rw [Finset.apply_sup_eq_sup_comp τ (fun _ _ => hτ.mono.map_max) hτ.bot]
        refine Finset.sup_le fun d hd => ?_
        simp only [Function.comp_apply]
        rw [hτ.comm_gTop _ le_rfl, hread]
        change extVisibilityReplace (min (u (CellScheme.below.incl o d)) (u o)) _ _ ≤ b
        exact evr_le_of_le_selfVis hu.b_vis hko le_rfl ((min_le_left _ _).trans
          (hu.nonTop_lt _ (Finset.mem_filter.mp hd).2).le)
      have hw := retargetShifter_witness hτ (RetargetData.srcMax_selfVis (R := R) o) hτa
        hu.b_le_η (hu.η_vis.mono hko) (hu.b_pos.trans_le hu.b_le_η)
      refine hw.transformsTo fun d => ?_
      have hg : gTop (P.scheme.grade (⟨o.1, GradedLe.refl _⟩ :
          P.scheme.below (P.scheme.cell o.1)).1) (P.scheme.grade d.1) = ⊤ :=
        gTop_of_le d.2.2
      rw [hg, min_top_right, retargetTops_of_top η u ho]
      by_cases hd : R.p d.1 = ⊤
      · rw [retargetTops_of_top η u (d := CellScheme.below.incl o d) hd, min_self]
        have hne : τ (P.rows.E o.1 d) ≠ ⊥ := by
          rw [hread]
          change min (u (CellScheme.below.incl o d)) (u o) ≠ ⊥
          exact ne_bot_of_gt (lt_min (hu.top_pos hd) (hu.top_pos ho))
        rw [retargetShifter_of_lt hne (RetargetData.srcMax_lt_top (R := R) o ho hd)]
      · rw [retargetTops_of_nonTop η u (d := CellScheme.below.incl o d) hd,
          retargetShifter_of_le (RetargetData.le_srcMax (R := R) o hd), hread]
        change min (u (CellScheme.below.incl o d)) η = min (u (CellScheme.below.incl o d)) (u o)
        rw [min_eq_left ((hu.nonTop_lt _ hd).le.trans hu.b_le_η),
          min_eq_left ((hu.nonTop_lt _ hd).le.trans (hu.top_ge o ho))]
    · -- a donor non-top owner: the capped target is unchanged
      have key := hu.respects.locality o
      have heq : (fun d : P.scheme.below (P.scheme.cell o.1) =>
          min (retargetTops (R := R) η u (CellScheme.below.incl o d))
            (retargetTops (R := R) η u o)) =
          fun d => min (u (CellScheme.below.incl o d)) (u o) := by
        funext d
        rw [retargetTops_of_nonTop η u ho]
        by_cases hd : R.p d.1 = ⊤
        · rw [retargetTops_of_top η u (d := CellScheme.below.incl o d) hd,
            min_eq_right ((hu.nonTop_lt o ho).le.trans hu.b_le_η),
            min_eq_right ((hu.nonTop_lt o ho).le.trans (hu.top_ge _ hd))]
        · rw [retargetTops_of_nonTop η u (d := CellScheme.below.incl o d) hd]
      rw [heq]; exact key
  availability Sig Xi₀ hs hg := by
    by_cases hS : R.p Sig.1 = ⊤
    · obtain ⟨Xi, hcell, hle⟩ := (R.p_respects.toBelow (effP nP j)).availability Sig Xi₀ hs hg
      have hX : R.p Xi.1 = ⊤ := top_le_iff.mp (hS ▸ hle)
      refine ⟨Xi, hcell, ?_⟩
      rw [retargetTops_of_top η u hS, retargetTops_of_top η u hX]
    · obtain ⟨Xi, hcell, hle⟩ := hu.respects.availability Sig Xi₀ hs hg
      refine ⟨Xi, hcell, ?_⟩
      rw [retargetTops_of_nonTop η u hS]
      by_cases hX : R.p Xi.1 = ⊤
      · rw [retargetTops_of_top η u hX]
        exact (hu.nonTop_lt Sig hS).le.trans hu.b_le_η
      · rw [retargetTops_of_nonTop η u hX]; exact hle

/-! ## Exact old-face restoration -/

/-- **Exact old-face restoration, arbitrary root** (audit16 §2, note §3.1; newapproach2 §4): a
lawful private section whose present face values agree with `u` at the donor non-top face cells
and are at least `η` at the donor-top face cells is matched, on the whole present face, by a
lawful section at the cutoff that retains every donor non-top value literally and puts every
donor-top value at least `η`.  Only the grade-`≤ K` part of the face goes through bountifulness;
the higher-grade face values are attached by vertical gluing. -/
theorem exists_retarget_restore {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁)
    (hnon : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j), R.p a.1 ≠ ⊤ →
      v₁ (R.privFace a h) = u (R.reqFace a h))
    (htop : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j), R.p a.1 = ⊤ →
      η ≤ v₁ (R.privFace a h)) :
    ∃ u' : P.scheme.below (effP nP j) → ExtOrd, RespectsSemanticsBelow P.rows (effP nP j) u' ∧
      (∀ d, R.p d.1 ≠ ⊤ → u' d = u d) ∧ (∀ d, R.p d.1 = ⊤ → η ≤ u' d) ∧
      ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
        u' (R.reqFace a h) = v₁ (R.privFace a h) := by
  have hw := hu.retargetTops_respects L
  -- the lower set through the effective grade `min K (arity P)`
  have hKj : GradedLe (effP nP K) (effP nP j) := effP_mono hj
  have hwK : RespectsSemanticsBelow P.rows (effP nP K)
      (fun d => retargetTops (R := R) η u (CellScheme.below.mono hKj d)) := hw.mono hKj
  have hηK : extVisibilityReplace η (effP nP K).2 (effP nP K).2 = η :=
    hu.η_vis.mono (min_le_left _ _)
  -- restore the grade-`≤ K` part of the face inside the effective grade-`K` lower set
  have hrest : ∃ u'' : P.scheme.below (effP nP K) → ExtOrd,
      RespectsSemanticsBelow P.rows (effP nP K) u'' ∧
      (∀ d, min (u'' d) η = min (retargetTops (R := R) η u (CellScheme.below.mono hKj d)) η) ∧
      ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ K),
        u'' (R.reqFace a h) = v₁ (R.privFace a (h.trans hj)) := by
    by_cases hk : 0 < min R.KA K
    · have hv₁K : RespectsSemanticsBelow C.rows (effC J K)
          (fun d => v₁ (CellScheme.below.mono (effC_mono hj) d)) := hv₁.mono (effC_mono hj)
      obtain ⟨u'', hu'', hcap, hface⟩ := P.bountiful.extend (R.face_mem hk (min_le_left _ _))
        (effP_mem L.K_pos) R.face_le_effP (R.faceSec_respects hv₁K) hwK hηK (by
          intro a
          have ha : P.scheme.grade a.1 ≤ K := a.2.2.trans (min_le_right _ _)
          by_cases hat : R.p a.1 = ⊤
          · rw [retargetTops_of_top η u (d := CellScheme.below.mono hKj
              (CellScheme.below.mono R.face_le_effP a)) hat, min_self]
            exact (min_eq_right (htop (R.faceLift (min_le_left _ _) a) (ha.trans hj) hat)).symm
          · rw [retargetTops_of_nonTop η u (d := CellScheme.below.mono hKj
              (CellScheme.below.mono R.face_le_effP a)) hat]
            exact congrArg (fun x => min x η)
              (hnon (R.faceLift (min_le_left _ _) a) (ha.trans hj) hat).symm)
      exact ⟨u'', hu'', hcap, fun a h => hface ⟨a.1, ⟨a.2.1, le_min a.2.2 h⟩⟩⟩
    · exact ⟨fun d => retargetTops (R := R) η u (CellScheme.below.mono hKj d), hwK, fun _ => rfl,
        fun a h => (R.face_absent hk a h).elim⟩
  obtain ⟨u'', hu'', hcap, hface⟩ := hrest
  -- the values of the restored lower section
  have hlowNon : ∀ d : P.scheme.below (effP nP K), R.p d.1 ≠ ⊤ →
      u'' d = u (CellScheme.below.mono hKj d) := by
    intro d hd
    have h := hcap d
    rw [retargetTops_of_nonTop η u (d := CellScheme.below.mono hKj d) hd] at h
    exact eq_of_capAgree_of_lt h.symm ((hu.nonTop_lt _ hd).trans_le hu.b_le_η)
  have hlowTop : ∀ d : P.scheme.below (effP nP K), R.p d.1 = ⊤ → η ≤ u'' d := by
    intro d hd
    have h := hcap d
    rw [retargetTops_of_top η u (d := CellScheme.below.mono hKj d) hd, min_self] at h
    exact le_of_capAgree_of_le (x := η) (by rw [min_self]; exact h.symm) le_rfl
  have hhighNon : ∀ d : P.scheme.below (effP nP j), ¬ GradedLe (P.scheme.cell d.1) (effP nP K) →
      R.p d.1 ≠ ⊤ := by
    intro d hd ht
    exact hd ⟨Finset.subset_univ _, le_min (L.top_grade d.1 ht) (gradeP_le d.1)⟩
  refine ⟨glueSection u'' u, hu.respects.glue hKj rfl hu'' ?_, ?_, ?_, ?_⟩
  · intro Sig hS d hd
    have hSn := hhighNon Sig hS
    by_cases hdt : R.p d.1 = ⊤
    · rw [min_eq_right ((hu.nonTop_lt Sig hSn).le.trans (hu.b_le_η.trans
        (hlowTop ⟨d.1, hd⟩ hdt))),
        min_eq_right ((hu.nonTop_lt Sig hSn).le.trans (hu.top_ge _ hdt))]
    · rw [hlowNon ⟨d.1, hd⟩ hdt]; rfl
  · intro d hd
    by_cases h : GradedLe (P.scheme.cell d.1) (effP nP K)
    · rw [glueSection_of_le u'' u h, hlowNon ⟨d.1, h⟩ hd]; rfl
    · rw [glueSection_of_not_le u'' u h]
  · intro d hd
    have h : GradedLe (P.scheme.cell d.1) (effP nP K) :=
      ⟨Finset.subset_univ _, le_min (L.top_grade d.1 hd) (gradeP_le d.1)⟩
    rw [glueSection_of_le u'' u h]
    exact hlowTop ⟨d.1, h⟩ hd
  · intro a h
    by_cases hK : P.scheme.grade a.1 ≤ K
    · have hg : GradedLe (P.scheme.cell a.1) (effP nP K) :=
        ⟨Finset.subset_univ _, le_min hK (gradeP_le a.1)⟩
      rw [glueSection_of_le u'' u (d := R.reqFace a h) hg]
      exact hface a hK
    · have hg : ¬ GradedLe (P.scheme.cell a.1) (effP nP K) := fun hg =>
        hK (hg.2.trans (min_le_left _ _))
      rw [glueSection_of_not_le u'' u (d := R.reqFace a h) hg]
      exact (hnon a h fun ht => hK (L.top_grade a.1 ht)).symm

end Retarget

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CappedDonorLowHighBelowN
section _Consolidated_004

/-! # The two-threshold fibres below the high grade (audit16 §§3, 5; note §§4, 6)

Both same-grade fibres of the two-threshold family at cutoffs `j < N`, with **every future field
retained literally at a positive cap** and the stored cutoff repaired by the policy.

* **Below `K`** neither numerical condition is present: the receiving fibres with the stored
  cutoff unchanged (`exists_private_lift_lt_K`, `exists_request_lift_lt_K`).
* **At bottom cap** the gate is switched off and the stored cutoff set to bottom
  (`exists_private_lift_bot`, `exists_request_lift_bot`).
* **Between `K` and `N`** (`exists_private_lift_belowN`, `exists_request_lift_belowN`): the
  receiving fibre installs the face by old bountifulness; the cap field `H` and every other future
  field are kept literally, and the stored cutoff becomes `policy b H γ`.  If the new LOW
  condition activates, the **activation barrier** (`policy_barrier`, `barrier`) shows that it is
  the clipped branch below the cap, every new donor non-top value is pinned below the cap, so the
  old LOW condition was active as well.  Then, with the new floor `max b' (e v₁)`:
  - private context prescribed: if the floor is at most the cap, the **floor cap** (`floor_min`)
    shows the lifted request section already satisfies LOW; otherwise every request top reaches the
    cap and the exact old-face restoration (`exists_retarget_restore`) raises the tops to the floor
    with every non-top value literal;
  - request prescribed: if the frontier is at most the cap, the floor cap suffices; otherwise
    every prescribed top reaches the cap, SHIELD holds because every protected non-top value is
    strictly below the clipped cutoff, and the exact frontier release (`exists_release`) makes
    the frontier exactly the cap.

The negative control of audit16 §6 (unconditional clipping can activate a condition disabled by
`H ≤ b`) is exactly why the policy keeps `b` when `H ≤ b`.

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

/-! ## Helpers on the non-top maximum -/

theorem State.u_le_nonTopMax {j : ℕ} (st : R.State j) (d : P.scheme.below (effP nP j))
    (hd : R.p d.1 ≠ ⊤) : st.u d ≤ st.nonTopMax := by
  have h := st.le_nonTopMax hd
  rwa [st.sourceProfile_req_of_present d.1 ((present_req_iff j d.1).mp d.2)] at h

/-- Two states with the same request shadows and the same non-top request values have the same
non-top maximum. -/
theorem State.nonTopMax_eq_of_pinned {j : ℕ} {st st₁ : R.State j} (hP : st₁.shadowP = st.shadowP)
    (hu : ∀ d, R.p d.1 ≠ ⊤ → st₁.u d = st.u d) : st₁.nonTopMax = st.nonTopMax := by
  apply State.nonTopMax_congr
  intro d hd
  by_cases h : P.scheme.grade d ≤ j
  · rw [st₁.sourceProfile_req_of_present d h, st.sourceProfile_req_of_present d h]
    exact hu (reqCell d h) hd
  · rw [st₁.sourceProfile_req_of_future d h, st.sourceProfile_req_of_future d h, hP]

/-- A non-top maximum strictly below a value at most the cap pins every non-top request value
of a cap-equivalent state. -/
theorem State.pin_of_nonTopMax_lt {j : ℕ} {st st₁ : R.State j} {γ b' : ExtOrd}
    (hagree : ∀ d, min (st₁.u d) γ = min (st.u d) γ) (hm : st₁.nonTopMax < b') (hb' : b' ≤ γ) :
    ∀ d, R.p d.1 ≠ ⊤ → st₁.u d = st.u d := fun d hd =>
  (eq_of_capAgree_of_lt (hagree d) (((st₁.u_le_nonTopMax d hd).trans_lt hm).trans_le hb')).symm

variable {K : ℕ} (L : R.LowRef K)

/-! ## Admissibility in the vacuous cases -/

/-- Below `K` neither condition is present. -/
theorem LowRef.tadmissible_of_lt_K {j : ℕ} (hj : j < K) {st : R.State j} (hst : R.Admissible st)
    {b : ExtOrd} (hb : SelfVis 1 b) : L.TAdmissible ⟨st, b⟩ where
  adm := hst
  b_vis := hb
  b_visK hK := absurd hK (not_le.mpr hj)
  low hK := absurd hK (not_le.mpr hj)
  high hN := absurd hN (not_le.mpr (hj.trans L.K_lt_N))

/-- With the gate off neither condition is imposed. -/
theorem LowRef.tadmissible_of_gate_bot {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (hg : st.gate = ⊥) {b : ExtOrd} (hb : SelfVis 1 b) (hbK : K ≤ j → SelfVis K b) :
    L.TAdmissible ⟨st, b⟩ where
  adm := hst
  b_vis := hb
  b_visK := hbK
  low _ hne := absurd hg hne
  high _ hne := absurd hg hne

/-! ## Below `K` and at bottom cap -/

theorem LowRef.exists_private_lift_lt_K {j : ℕ} (hj : j < K) {S : R.TState j}
    (hS : L.TAdmissible S) {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hagree : ∀ d, min (v₁ d) γ = min (S.st.v d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.v = v₁ ∧
      (∀ d, min (S₁.st.u d) γ = min (S.st.u d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ ∧
      (γ ≠ ⊥ → S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧
        S₁.st.shadowC = S.st.shadowC) := by
  obtain ⟨st₁, hst₁, hv, hu, hrec, hlit⟩ := R.exists_private_lift hS.adm hv₁ hγ hagree
  exact ⟨⟨st₁, S.b⟩, L.tadmissible_of_lt_K hj hst₁ hS.b_vis, hv, hu, hrec, rfl, hlit⟩

theorem LowRef.exists_request_lift_lt_K {j : ℕ} (hj : j < K) {S : R.TState j}
    (hS : L.TAdmissible S) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hagree : ∀ d, min (u₁ d) γ = min (S.st.u d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.u = u₁ ∧
      (∀ d, min (S₁.st.v d) γ = min (S.st.v d) γ) ∧ R.CapReceipts γ S.st S₁.st ∧
      min S₁.b γ = min S.b γ ∧
      (γ ≠ ⊥ → S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧
        S₁.st.shadowC = S.st.shadowC) := by
  obtain ⟨st₁, hst₁, hu, hv, hrec, hlit⟩ := R.exists_request_lift hS.adm hu₁ hγ hagree
  exact ⟨⟨st₁, S.b⟩, L.tadmissible_of_lt_K hj hst₁ hS.b_vis, hu, hv, hrec, rfl, hlit⟩

/-- At bottom cap: the gate off, the stored cutoff bottom. -/
theorem LowRef.exists_private_lift_bot {j : ℕ} {S : R.TState j} (hS : L.TAdmissible S)
    {v₁ : C.scheme.below (effC J j) → ExtOrd} (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.v = v₁ ∧ S₁.b = ⊥ := by
  obtain ⟨u₁, hu₁, -, hface⟩ := R.exists_installP hS.adm.u_respects hv₁ (selfVis_bot _)
    (fun _ _ => by rw [min_bot_right, min_bot_right])
  exact ⟨⟨R.offState S.st u₁ v₁, ⊥⟩, L.tadmissible_of_gate_bot (R.admissible_off hS.adm hu₁ hv₁
    hface) rfl (selfVis_bot 1) (fun _ => selfVis_bot K), rfl, rfl⟩

theorem LowRef.exists_request_lift_bot {j : ℕ} {S : R.TState j} (hS : L.TAdmissible S)
    {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.u = u₁ ∧ S₁.b = ⊥ := by
  obtain ⟨v₀, hv₀, -, hface⟩ := R.exists_installC hS.adm.v_respects hu₁ (selfVis_bot _)
    (fun _ _ => by rw [min_bot_right, min_bot_right])
  exact ⟨⟨R.offState S.st u₁ v₀, ⊥⟩, L.tadmissible_of_gate_bot (R.admissible_off hS.adm hu₁ hv₀
    hface) rfl (selfVis_bot 1) (fun _ => selfVis_bot K), rfl, rfl⟩

/-! ## The activation barrier between `K` and `N` -/

/-- **The activation barrier** (audit16 (3)): if the policy cutoff activates LOW in a state whose
request section agrees with the old one below the cap and whose shadows are the old ones, then it
is the clipped cutoff, at most the cap, the non-top maxima coincide, and the old LOW antecedent
held. -/
theorem barrier {j : ℕ} (hjN : j < N) {S : R.TState j} {st₁ : R.State j}
    (hP : st₁.shadowP = S.st.shadowP) (hC : st₁.shadowC = S.st.shadowC) {γ : ExtOrd}
    (hagree : ∀ d, min (st₁.u d) γ = min (S.st.u d) γ)
    (hm : st₁.nonTopMax < policy S.b S.st.capField γ)
    (hH : policy S.b S.st.capField γ < st₁.capField) :
    st₁.nonTopMax = S.st.nonTopMax ∧ S.st.nonTopMax < S.b ∧ S.b < S.st.capField ∧
      policy S.b S.st.capField γ ≤ γ := by
  have hcapF : st₁.capField = S.st.capField := by
    rw [st₁.capField_of_future (not_le.mpr hjN), S.st.capField_of_future (not_le.mpr hjN), hC]
  rw [hcapF] at hH
  obtain ⟨-, hb'γ, hbH⟩ := policy_barrier hH
  have hmeq : st₁.nonTopMax = S.st.nonTopMax :=
    State.nonTopMax_eq_of_pinned hP (State.pin_of_nonTopMax_lt hagree hm hb'γ)
  exact ⟨hmeq, hmeq ▸ hm.trans_le (policy_le _ _ _), hbH, hb'γ⟩

/-! ## The private fibre between `K` and `N` -/

/-- **The private fibre between `K` and `N`** (audit16 §3, note §4.1): every future field, the
gate and the shadows retained literally; the stored cutoff repaired by the policy; the request
tops raised to the new floor by exact old-face restoration when the floor exceeds the cap. -/
theorem LowRef.exists_private_lift_belowN {j : ℕ} (hj : K ≤ j) (hjN : j < N) {S : R.TState j}
    (hS : L.TAdmissible S) {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hbot : γ ≠ ⊥) (hagree : ∀ d, min (v₁ d) γ = min (S.st.v d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.v = v₁ ∧
      (∀ d, min (S₁.st.u d) γ = min (S.st.u d) γ) ∧ min S₁.b γ = min S.b γ ∧
      S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧ S₁.st.shadowC = S.st.shadowC := by
  obtain ⟨st₁, hst₁, hv, hu, -, hlit⟩ := R.exists_private_lift hS.adm hv₁ hγ hagree
  obtain ⟨hg, hP, hC⟩ := hlit hbot
  have hnotN : ¬ N ≤ j := not_le.mpr hjN
  have hγK : SelfVis K γ := L.selfVis_K_of_effC hj hγ
  have hb'vis : SelfVis K (policy S.b S.st.capField γ) := policy_selfVis (hS.b_visK hj) hγK
  have hb'min : min (policy S.b S.st.capField γ) γ = min S.b γ := policy_min _ _ _
  have hfloor : min (max (policy S.b S.st.capField γ) (L.eC hj v₁)) γ =
      min (max S.b (L.eC hj S.st.v)) γ :=
    floor_min hb'min (L.eC_agree hj hγK hagree)
  by_cases hact : st₁.gate ≠ ⊥ ∧ st₁.nonTopMax < policy S.b S.st.capField γ ∧
      policy S.b S.st.capField γ < st₁.capField ∧ γ < max (policy S.b S.st.capField γ) (L.eC hj v₁)
  · -- the floor exceeds the cap: retarget the request tops
    obtain ⟨hg₁, hm, hH, hη⟩ := hact
    obtain ⟨-, hm₀, hbH₀, hb'γ⟩ := barrier hjN hP hC hu hm hH
    have hlow₀ := hS.low hj (by rw [← hg]; exact hg₁) hm₀ hbH₀
    have hγfloor : γ ≤ max S.b (L.eC hj S.st.v) := by
      rw [min_eq_right hη.le] at hfloor
      exact min_eq_right_iff.mp hfloor.symm
    have htopγ : ∀ d : P.scheme.below (effP nP j), R.p d.1 = ⊤ → γ ≤ st₁.u d := fun d hd =>
      le_of_capAgree_of_le (hu d).symm (hγfloor.trans (hlow₀ d.1 hd))
    have hRD : RetargetData (R := R) (K := K) st₁.u (policy S.b S.st.capField γ)
        (max (policy S.b S.st.capField γ) (L.eC hj v₁)) :=
      ⟨hst₁.u_respects, hb'vis, bot_lt_iff_ne_bot.mpr fun h => absurd (h ▸ hm) not_lt_bot,
        fun d hd => (st₁.u_le_nonTopMax d hd).trans_lt hm, fun d hd => hb'γ.trans (htopγ d hd),
        TopSupport.selfVis_max_of hb'vis (L.eC_selfVis hj hv₁), le_max_left _ _⟩
    obtain ⟨u', hu', hnon', htop', hface'⟩ := exists_retarget_restore L hj hRD hv₁
      (fun a h _ => by rw [hst₁.face a h, hv])
      (fun a h ha => by
        have h1 : γ ≤ st₁.u (R.reqFace a h) := htopγ _ ha
        rw [hst₁.face a h, hv] at h1
        exact max_le (hb'γ.trans h1) (L.eC_le_top hj hv₁ a ha))
    have hcap₂ : ∀ d, min (u' d) γ = min (S.st.u d) γ := by
      intro d
      by_cases hd : R.p d.1 = ⊤
      · rw [min_eq_right ((htop' d hd).trans' hη.le)]
        exact (min_eq_right (hγfloor.trans (hlow₀ d.1 hd))).symm
      · rw [hnon' d hd, hu d]
    have hadm₂ : R.Admissible ⟨u', v₁, S.st.gate, S.st.shadowP, S.st.shadowC⟩ :=
      R.admissible_persist hS.adm hbot hu' hv₁ hcap₂ hagree hface' (fun hN => absurd hN hnotN)
    refine ⟨⟨⟨u', v₁, S.st.gate, S.st.shadowP, S.st.shadowC⟩, policy S.b S.st.capField γ⟩,
      ⟨hadm₂, hb'vis.mono L.K_pos, fun _ => hb'vis, fun _ _ _ _ t ht => htop' _ ht,
        fun hN => absurd hN hnotN⟩, rfl, hcap₂,
      hb'min, rfl, rfl, rfl⟩
  · -- the floor is at most the cap, or LOW is inactive: the lifted state with the policy cutoff
    refine ⟨⟨st₁, policy S.b S.st.capField γ⟩,
      ⟨hst₁, hb'vis.mono L.K_pos, fun _ => hb'vis, ?_, fun hN => absurd hN hnotN⟩, hv, hu, hb'min,
      hg, hP, hC⟩
    intro hj₁ hg₁ hm hH t ht
    obtain ⟨-, hm₀, hbH₀, hb'γ⟩ := barrier hjN hP hC hu hm hH
    have hlow₀ := hS.low hj (by rw [← hg]; exact hg₁) hm₀ hbH₀ t ht
    have hη : ¬ γ < max (policy S.b S.st.capField γ) (L.eC hj v₁) := fun h =>
      hact ⟨hg₁, hm, hH, h⟩
    change max _ (L.eC hj₁ st₁.v) ≤ st₁.u (reqCell t _)
    rw [hv]
    calc max (policy S.b S.st.capField γ) (L.eC hj₁ v₁)
        = min (max (policy S.b S.st.capField γ) (L.eC hj v₁)) γ :=
          (min_eq_left (not_lt.mp hη)).symm
      _ = min (max S.b (L.eC hj S.st.v)) γ := hfloor
      _ ≤ min (S.st.u (reqCell t ((L.top_grade t ht).trans hj))) γ :=
          min_le_min_right _ hlow₀
      _ = min (st₁.u (reqCell t ((L.top_grade t ht).trans hj))) γ := (hu _).symm
      _ ≤ st₁.u (reqCell t _) := min_le_left _ _

/-! ## The request fibre between `K` and `N` -/

/-- **The request fibre between `K` and `N`** (audit16 §3, note §4.2): every future field, the
gate and the shadows retained literally; the stored cutoff repaired by the policy; the private
frontier released exactly to the cap when it exceeds the cap under an active LOW condition. -/
theorem LowRef.exists_request_lift_belowN {j : ℕ} (hj : K ≤ j) (hjN : j < N) {S : R.TState j}
    (hS : L.TAdmissible S) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hbot : γ ≠ ⊥) (hagree : ∀ d, min (u₁ d) γ = min (S.st.u d) γ) :
    ∃ S₁ : R.TState j, L.TAdmissible S₁ ∧ S₁.st.u = u₁ ∧
      (∀ d, min (S₁.st.v d) γ = min (S.st.v d) γ) ∧ min S₁.b γ = min S.b γ ∧
      S₁.st.gate = S.st.gate ∧ S₁.st.shadowP = S.st.shadowP ∧ S₁.st.shadowC = S.st.shadowC := by
  obtain ⟨st₁, hst₁, hu, hv, -, hlit⟩ := R.exists_request_lift hS.adm hu₁ hγ hagree
  obtain ⟨hg, hP, hC⟩ := hlit hbot
  have hnotN : ¬ N ≤ j := not_le.mpr hjN
  have hγK : SelfVis K γ := L.selfVis_K_of_effC hj hγ
  have hagree₁ : ∀ d, min (st₁.u d) γ = min (S.st.u d) γ := by rw [hu]; exact hagree
  have hb'vis : SelfVis K (policy S.b S.st.capField γ) := policy_selfVis (hS.b_visK hj) hγK
  have hb'min : min (policy S.b S.st.capField γ) γ = min S.b γ := policy_min _ _ _
  have hfloor : min (max (policy S.b S.st.capField γ) (L.eC hj st₁.v)) γ =
      min (max S.b (L.eC hj S.st.v)) γ :=
    floor_min hb'min (L.eC_agree hj hγK hv)
  by_cases hact : st₁.gate ≠ ⊥ ∧ st₁.nonTopMax < policy S.b S.st.capField γ ∧
      policy S.b S.st.capField γ < st₁.capField ∧ γ < L.eC hj st₁.v
  · -- the frontier exceeds the cap under an active condition: release it exactly to the cap
    obtain ⟨hg₁, hm, hH, he⟩ := hact
    obtain ⟨-, hm₀, hbH₀, hb'γ⟩ := barrier hjN hP hC hagree₁ hm hH
    have hlow₀ := hS.low hj (by rw [← hg]; exact hg₁) hm₀ hbH₀
    have hγfloor : γ ≤ max S.b (L.eC hj S.st.v) := by
      rw [min_eq_right (he.le.trans (le_max_right _ _))] at hfloor
      exact min_eq_right_iff.mp hfloor.symm
    have hshield : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
        R.p a.1 ≠ ⊤ → st₁.v (R.privFace a h) < γ := by
      intro a h ha
      rw [← hst₁.face a h]
      exact ((st₁.u_le_nonTopMax _ ha).trans_lt hm).trans_le hb'γ
    obtain ⟨v', hv', hface', hcap', -, -, he'⟩ :=
      L.exists_release hj hst₁.v_respects hγ hbot he hshield
    have hcap₂ : ∀ d, min (v' d) γ = min (S.st.v d) γ := fun d => (hcap' d).trans (hv d)
    have hadm₂ : R.Admissible ⟨st₁.u, v', S.st.gate, S.st.shadowP, S.st.shadowC⟩ :=
      R.admissible_persist hS.adm hbot hst₁.u_respects hv' hagree₁ hcap₂
        (fun a h => (hst₁.face a h).trans (hface' a h).symm) (fun hN => absurd hN hnotN)
    refine ⟨⟨⟨st₁.u, v', S.st.gate, S.st.shadowP, S.st.shadowC⟩, policy S.b S.st.capField γ⟩,
      ⟨hadm₂, hb'vis.mono L.K_pos, fun _ => hb'vis, ?_, fun hN => absurd hN hnotN⟩, hu, hcap₂,
      hb'min, rfl, rfl, rfl⟩
    intro hj₁ _ _ _ t ht
    change max _ (L.eC hj₁ v') ≤ st₁.u (reqCell t _)
    rw [he', max_eq_right hb'γ]
    exact le_of_capAgree_of_le (hagree₁ _).symm (hγfloor.trans (hlow₀ t ht))
  · -- the frontier is at most the cap, or LOW is inactive
    refine ⟨⟨st₁, policy S.b S.st.capField γ⟩,
      ⟨hst₁, hb'vis.mono L.K_pos, fun _ => hb'vis, ?_, fun hN => absurd hN hnotN⟩, hu, hv, hb'min,
      hg, hP, hC⟩
    intro hj₁ hg₁ hm hH t ht
    obtain ⟨-, hm₀, hbH₀, hb'γ⟩ := barrier hjN hP hC hagree₁ hm hH
    have hlow₀ := hS.low hj (by rw [← hg]; exact hg₁) hm₀ hbH₀ t ht
    have he : ¬ γ < L.eC hj st₁.v := fun h => hact ⟨hg₁, hm, hH, h⟩
    change max _ (L.eC hj₁ st₁.v) ≤ st₁.u (reqCell t _)
    calc max (policy S.b S.st.capField γ) (L.eC hj₁ st₁.v)
        = min (max (policy S.b S.st.capField γ) (L.eC hj st₁.v)) γ :=
          (min_eq_left (max_le hb'γ (not_lt.mp he))).symm
      _ = min (max S.b (L.eC hj S.st.v)) γ := hfloor
      _ ≤ min (S.st.u (reqCell t ((L.top_grade t ht).trans hj))) γ :=
          min_le_min_right _ hlow₀
      _ = min (st₁.u (reqCell t ((L.top_grade t ht).trans hj))) γ := (hagree₁ _).symm
      _ ≤ st₁.u (reqCell t _) := min_le_left _ _

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.LowOnlyRetarget
section _Consolidated_005

/-! # LOW-only donor retargeting without reference-context geometry

This factors the donor surgery of `CappedDonorRetarget` through a lawful donor display,
on an arbitrary actual lower domain. No reference context or arity inequality is required.
The existing scalar shifter is reused; locality and availability are constructed on the
unchanged donor rows. Attribution: the corresponding proofs in `CappedDonorRetarget`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.LowOnly

open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref

variable {n : ℕ} {P : SemScheme n} {BJ : Finset (Fin n) × ℕ}
  {p : Cell P.scheme → ExtOrd} (hp : RespectsSemantics P.rows p)

include hp in
/-- Rounded non-top sources lie below top sources in the original lawful donor. -/
theorem srcP_nonTop_lt_top (o : P.scheme.below (BJ)) (ho : p o.1 = ⊤)
    (d t : P.scheme.below (P.scheme.cell o.1)) (hd : p d.1 ≠ ⊤) (ht : p t.1 = ⊤) :
    extVisibilityReplace (P.rows.E o.1 d) (P.scheme.grade o.1) (P.scheme.grade o.1) <
      P.rows.E o.1 t := by
  have hp := hp.toBelow (BJ)
  obtain ⟨τ, hτ, -, hread⟩ := exists_bounded_exact_capped_witness
    (grade := fun d : P.scheme.below (P.scheme.cell o.1) => P.scheme.grade d.1)
    (c := ⟨o.1, GradedLe.refl _⟩) (p := fun d => p d.1) (fun d => d.2.2)
    (hp.orderly o).symm (hp.locality o)
  have hd' : τ (P.rows.E o.1 d) = p d.1 := by
    rw [hread]
    change min (p d.1) (p o.1) = _
    rw [ho, min_top_right]
  have ht' : τ (P.rows.E o.1 t) = ⊤ := by
    rw [hread]
    change min (p t.1) (p o.1) = _
    rw [ho, ht, min_top_right]
  by_contra hle
  have h := hτ.mono (not_lt.mp hle)
  rw [ht', hτ.comm_gTop _ le_rfl, hd', top_le_iff] at h
  exact TopSupport.evr_ne_top hd _ _ h

/-! ## Uniform retargeting -/

open Classical in
/-- Replace every designated donor-top value by `η`, retain every other value. -/
noncomputable def retargetTops (η : ExtOrd) (u : P.scheme.below (BJ) → ExtOrd)
    (d : P.scheme.below (BJ)) : ExtOrd :=
  if p d.1 = ⊤ then η else u d

theorem retargetTops_of_top (η : ExtOrd) (u : P.scheme.below (BJ) → ExtOrd)
    {d : P.scheme.below (BJ)} (h : p d.1 = ⊤) : retargetTops (p := p) η u d = η := by
  unfold retargetTops; rw [ite_eq_left h]

theorem retargetTops_of_nonTop (η : ExtOrd) (u : P.scheme.below (BJ) → ExtOrd)
    {d : P.scheme.below (BJ)} (h : p d.1 ≠ ⊤) : retargetTops (p := p) η u d = u d := by
  unfold retargetTops; rw [ite_eq_right h]

section Retarget

variable {K : ℕ} {u : P.scheme.below (BJ) → ExtOrd}
  {b η : ExtOrd}

/-- The hypotheses of the retargeting lemma: a lawful section whose donor non-top values lie
strictly below a positive `K`-visible `b` and whose donor-top values are at least `b`, and a
`K`-visible target `η ≥ b`. -/
structure RetargetData (u : P.scheme.below (BJ) → ExtOrd) (b η : ExtOrd) : Prop where
  respects : RespectsSemanticsBelow P.rows (BJ) u
  b_vis : SelfVis K b
  b_pos : ⊥ < b
  nonTop_lt : ∀ d, p d.1 ≠ ⊤ → u d < b
  top_ge : ∀ d, p d.1 = ⊤ → b ≤ u d
  η_vis : SelfVis K η
  b_le_η : b ≤ η

variable (hu : RetargetData (p := p) (K := K) u b η)

include hu

theorem RetargetData.retargetTops_le (d : P.scheme.below (BJ)) :
    retargetTops (p := p) η u d ≤ η := by
  by_cases h : p d.1 = ⊤
  · rw [retargetTops_of_top η u h]
  · rw [retargetTops_of_nonTop η u h]; exact ((hu.nonTop_lt d h).le.trans hu.b_le_η)

theorem RetargetData.top_pos {d : P.scheme.below (BJ)} (h : p d.1 = ⊤) : ⊥ < u d :=
  hu.b_pos.trans_le (hu.top_ge d h)

/-- The rounded non-top sources below an owner. -/
noncomputable def RetargetData.srcMax (o : P.scheme.below (BJ)) : ExtOrd :=
  letI := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
  (Finset.univ.filter fun d : P.scheme.below (P.scheme.cell o.1) => p d.1 ≠ ⊤).sup
    fun d => extVisibilityReplace (P.rows.E o.1 d) (P.scheme.grade o.1) (P.scheme.grade o.1)

omit hu in
theorem RetargetData.srcMax_selfVis (o : P.scheme.below (BJ)) :
    SelfVis (P.scheme.grade o.1) (RetargetData.srcMax (p := p) o) :=
  TopSupport.selfVis_sup_evr _ _ _

omit hu in
theorem RetargetData.le_srcMax (o : P.scheme.below (BJ))
    {d : P.scheme.below (P.scheme.cell o.1)} (hd : p d.1 ≠ ⊤) :
    P.rows.E o.1 d ≤ RetargetData.srcMax (p := p) o := by
  let _ := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
  exact (TopSupport.le_evr_self _ _).trans (Finset.le_sup (f := fun d =>
    extVisibilityReplace (P.rows.E o.1 d) (P.scheme.grade o.1) (P.scheme.grade o.1))
    (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩))

omit hu in
include hp in
/-- Every donor-top source below a donor-top owner exceeds the rounded non-top sources. -/
theorem RetargetData.srcMax_lt_top (o : P.scheme.below (BJ)) (ho : p o.1 = ⊤)
    {t : P.scheme.below (P.scheme.cell o.1)} (ht : p t.1 = ⊤) :
    RetargetData.srcMax (p := p) o < P.rows.E o.1 t := by
  let _ := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
  have hpos : ⊥ < P.rows.E o.1 t := by
    have hp := hp.toBelow (BJ)
    obtain ⟨τ, hτ, -, hread⟩ := exists_bounded_exact_capped_witness
      (grade := fun d : P.scheme.below (P.scheme.cell o.1) => P.scheme.grade d.1)
      (c := ⟨o.1, GradedLe.refl _⟩) (p := fun d => p d.1) (fun d => d.2.2)
      (hp.orderly o).symm (hp.locality o)
    have h := hread t
    change τ (P.rows.E o.1 t) = min (p t.1) (p o.1) at h
    rw [ht, ho, min_top_right] at h
    apply bot_lt_iff_ne_bot.mpr
    intro hbot
    rw [hbot, hτ.bot] at h
    exact bot_ne_top h
  unfold RetargetData.srcMax
  rw [Finset.sup_lt_iff hpos]
  intro d hd
  exact srcP_nonTop_lt_top hp o ho d t (Finset.mem_filter.mp hd).2 ht

include hp in
/-- **Uniform top retargeting is lawful** (audit16 §2, note §3.1). -/
theorem RetargetData.retargetTops_respects
    (htop : ∀ d, p d = ⊤ → P.scheme.grade d ≤ K) :
    RespectsSemanticsBelow P.rows (BJ) (retargetTops (p := p) η u) where
  orderly d := by
    by_cases h : p d.1 = ⊤
    · rw [retargetTops_of_top η u h]
      exact (hu.η_vis.mono ((htop d.1 h).trans_eq' rfl)).symm
    · rw [retargetTops_of_nonTop η u h]; exact hu.respects.orderly d
  locality o := by
    by_cases ho : p o.1 = ⊤
    · -- a donor-top owner: per-owner surgery on the exact witness
      obtain ⟨τ, hτ, -, hread⟩ := exists_bounded_exact_capped_witness
        (grade := fun d : P.scheme.below (P.scheme.cell o.1) => P.scheme.grade d.1)
        (c := ⟨o.1, GradedLe.refl _⟩) (p := fun d => u (CellScheme.below.incl o d))
        (fun d => d.2.2) (hu.respects.orderly o).symm (hu.respects.locality o)
      have hko : P.scheme.grade o.1 ≤ K := htop o.1 ho
      have hτa : τ (RetargetData.srcMax (p := p) o) ≤ b := by
        let _ := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
        unfold RetargetData.srcMax
        rw [Finset.apply_sup_eq_sup_comp τ (fun _ _ => hτ.mono.map_max) hτ.bot]
        refine Finset.sup_le fun d hd => ?_
        simp only [Function.comp_apply]
        rw [hτ.comm_gTop _ le_rfl, hread]
        change extVisibilityReplace (min (u (CellScheme.below.incl o d)) (u o)) _ _ ≤ b
        exact evr_le_of_le_selfVis hu.b_vis hko le_rfl ((min_le_left _ _).trans
          (hu.nonTop_lt _ (Finset.mem_filter.mp hd).2).le)
      have hw := retargetShifter_witness hτ (RetargetData.srcMax_selfVis (p := p) o) hτa
        hu.b_le_η (hu.η_vis.mono hko) (hu.b_pos.trans_le hu.b_le_η)
      refine hw.transformsTo fun d => ?_
      have hg : gTop (P.scheme.grade (⟨o.1, GradedLe.refl _⟩ :
          P.scheme.below (P.scheme.cell o.1)).1) (P.scheme.grade d.1) = ⊤ :=
        gTop_of_le d.2.2
      rw [hg, min_top_right, retargetTops_of_top η u ho]
      by_cases hd : p d.1 = ⊤
      · rw [retargetTops_of_top η u (d := CellScheme.below.incl o d) hd, min_self]
        have hne : τ (P.rows.E o.1 d) ≠ ⊥ := by
          rw [hread]
          change min (u (CellScheme.below.incl o d)) (u o) ≠ ⊥
          exact ne_bot_of_gt (lt_min (hu.top_pos hd) (hu.top_pos ho))
        rw [retargetShifter_of_lt hne (RetargetData.srcMax_lt_top (p := p) hp o ho hd)]
      · rw [retargetTops_of_nonTop η u (d := CellScheme.below.incl o d) hd,
          retargetShifter_of_le (RetargetData.le_srcMax (p := p) o hd), hread]
        change min (u (CellScheme.below.incl o d)) η = min (u (CellScheme.below.incl o d)) (u o)
        rw [min_eq_left ((hu.nonTop_lt _ hd).le.trans hu.b_le_η),
          min_eq_left ((hu.nonTop_lt _ hd).le.trans (hu.top_ge o ho))]
    · -- a donor non-top owner: the capped target is unchanged
      have key := hu.respects.locality o
      have heq : (fun d : P.scheme.below (P.scheme.cell o.1) =>
          min (retargetTops (p := p) η u (CellScheme.below.incl o d))
            (retargetTops (p := p) η u o)) =
          fun d => min (u (CellScheme.below.incl o d)) (u o) := by
        funext d
        rw [retargetTops_of_nonTop η u ho]
        by_cases hd : p d.1 = ⊤
        · rw [retargetTops_of_top η u (d := CellScheme.below.incl o d) hd,
            min_eq_right ((hu.nonTop_lt o ho).le.trans hu.b_le_η),
            min_eq_right ((hu.nonTop_lt o ho).le.trans (hu.top_ge _ hd))]
        · rw [retargetTops_of_nonTop η u (d := CellScheme.below.incl o d) hd]
      rw [heq]; exact key
  availability Sig Xi₀ hs hg := by
    by_cases hS : p Sig.1 = ⊤
    · obtain ⟨Xi, hcell, hle⟩ := (hp.toBelow (BJ)).availability Sig Xi₀ hs hg
      have hX : p Xi.1 = ⊤ := top_le_iff.mp (hS ▸ hle)
      refine ⟨Xi, hcell, ?_⟩
      rw [retargetTops_of_top η u hS, retargetTops_of_top η u hX]
    · obtain ⟨Xi, hcell, hle⟩ := hu.respects.availability Sig Xi₀ hs hg
      refine ⟨Xi, hcell, ?_⟩
      rw [retargetTops_of_nonTop η u hS]
      by_cases hX : p Xi.1 = ⊤
      · rw [retargetTops_of_top η u hX]
        exact (hu.nonTop_lt Sig hS).le.trans hu.b_le_η
      · rw [retargetTops_of_nonTop η u hX]; exact hle

end Retarget

end VaughtConjecture.Knight.LowOnly

end

end _Consolidated_005
