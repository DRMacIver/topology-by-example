/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer008
public import VaughtConjecture.Layer077

/-!
# `VaughtConjecture.Layer078`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.BranchAvailability
section _Consolidated_001

/-! # Branching availability and face-aware retuning

A complete, coded, consistent and bountiful binary scheme with two controllers at the
same graded index separates locality from availability. Its controller labels `a,b`
jointly dominate a proper label `max a b`.

Two actual respecting labellings have a non-respecting cellwise paste, even at a cut
with an extra grade of visibility and agreement on both proper cells. More strongly,
no output can preserve every accidentally agreeing coordinate and retain global capped
agreement. The protected collection in that no-go is not a face.

Face-aware retuning succeeds: change the unprotected controller choices along with the
proper value. `paste_retunes_attained_cover` is the index-independent order lemma; the
binary instance gives unrestricted bountifulness of this regression domain. It does not
assert semantic sufficiency for arbitrary controller families or solve mixed-row sections.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd VaughtConjecture.AmalgamationPlan

/-- Retune an attained upper bound across any family of branches. No branch is chosen:
all are retuned, and any old maximizing branch attains the prescribed new value.
This is order algebra, not a semantic extension theorem for arbitrary row families. -/
theorem paste_retunes_attained_cover {I α : Type*} [LinearOrder α]
    {a : I → α} {g v v' : α} (hbound : ∀ i, a i ≤ v) (hattain : ∃ i, a i = v)
    (hagree : min v g = min v' g) :
    (∀ i, paste g (a i) v' ≤ v') ∧ (∃ i, paste g (a i) v' = v') ∧
      (∀ i, min (paste g (a i) v') g = min (a i) g) := by
  have hv : paste g v v' = v' := paste_eq_of_agree hagree
  refine ⟨fun i => ?_, ?_, fun i => paste_cap _ _ _⟩
  · exact (paste_mono (hbound i) le_rfl).trans_eq hv
  · obtain ⟨i, hi⟩ := hattain
    exact ⟨i, by rw [hi, hv]⟩

namespace BranchAvailability

def indices (d : Fin 5) : Finset (Fin 2) × ℕ :=
  match d.val with
  | 0 => ({0}, 1)
  | 1 => ({1}, 1)
  | 4 => (Finset.univ, 2)
  | _ => (Finset.univ, 1)

theorem binary_plan : Plan.IsPlan (Finset.univ : Finset (Fin 2))
    {∅, {0}, {1}, Finset.univ} := by
  apply Plan.IsPlan.step (a := 0) (b := 1)
    (Q := {∅, {1}}) (R := {∅, {0}}) (by decide) (by decide) (by decide)
  · convert Plan.IsPlan.singleton (1 : Fin 2) using 1
    decide
  · convert Plan.IsPlan.singleton (0 : Fin 2) using 1
    decide
  all_goals decide

/-- Two proper singletons, two competing full grade-one controllers, and a mute top. -/
abbrev scheme : CellScheme (ι := Fin 2) Finset.univ where
  plan := {∅, {0}, {1}, Finset.univ}
  isPlan := binary_plan
  card := 5
  cell := indices
  cell_mem := by decide

theorem complete : scheme.IsComplete := by
  intro BJ h
  have hlist : ∀ BJ ∈ Plan.gradedPlan scheme.plan, ∃ d : Fin 5, indices d = BJ := by decide
  exact hlist BJ h

/-- A positive source in block `n`, visible at grade one. -/
noncomputable def source (n : ℕ) : ExtOrd := ofOrd (Ordinal.omega0 * n + 1)

theorem source_visible (n : ℕ) : SelfVis 1 (source n) := by
  unfold source
  rw [selfVis_ofOrd_iff]
  simpa only [Nat.cast_one] using (finitePart_mul_add n 1).ge

theorem source_coded (n k : ℕ) : IsCodedLabel k (source n) :=
  Or.inr ⟨n, 1, by omega, by simp only [source, Nat.cast_one]⟩

noncomputable def row (c d : Fin 5) : ExtOrd :=
  match c.val with
  | 0 | 1 => source 1
  | 2 => if d.val = 3 then source 1 else source 2
  | 3 => if d.val = 2 then source 1 else source 2
  | _ => ⊥

private theorem row_cases (c d : Fin 5) :
    row c d = ⊥ ∨ row c d = source 1 ∨ row c d = source 2 := by
  fin_cases c <;> fin_cases d <;> simp [row]

private theorem lower_grade_one {c d : Fin 5} (hc : c ≠ 4)
    (hd : GradedLe (scheme.cell d) (scheme.cell c)) : scheme.grade d = 1 := by
  have h : ∀ c d : Fin 5, c ≠ 4 → GradedLe (scheme.cell d) (scheme.cell c) →
      scheme.grade d = 1 := by unfold GradedLe; decide
  exact h c d hc hd

/-- The two controller rows interchange their low source at the other controller. -/
noncomputable def rows : Semantics scheme where
  E c d := row c d.1
  orderly := by
    intro c ⟨d, hd⟩
    by_cases hc : c = 4
    · subst c
      exact (extVisibilityReplace_bot _ _).symm
    change row c d = extVisibilityReplace (row c d) (scheme.grade d) (scheme.grade d)
    rw [lower_grade_one hc hd]
    rcases row_cases c d with h | h | h
    · rw [h, extVisibilityReplace_bot]
    · rw [h]; exact (source_visible 1).symm
    · rw [h]; exact (source_visible 2).symm

theorem coded : rows.IsCoded := by
  intro c d
  change IsCodedLabel _ (row c d.1)
  rcases row_cases c d.1 with h | h | h
  · exact Or.inl h
  · rw [h]; exact source_coded _ _
  · rw [h]; exact source_coded _ _

/-- Two controller values and their common proper maximum; the top cell stays mute. -/
noncomputable def label (a b : ExtOrd) (d : Fin 5) : ExtOrd :=
  match d.val with
  | 0 | 1 => max a b
  | 2 => a
  | 3 => b
  | _ => ⊥

private theorem step_source_low {a b : ExtOrd} : stepShifter 2 a b (source 1) = a := by
  apply stepShifter_of_lt (ofOrd_ne_bot _)
  rw [ofOrd_lt_ofOrd]
  simp only [Nat.cast_one, mul_one, Nat.cast_ofNat, Ordinal.mul_two, add_lt_add_iff_left,
      Ordinal.one_lt_omega0]

private theorem step_source_high {a b : ExtOrd} : stepShifter 2 a b (source 2) = b := by
  apply stepShifter_of_ge
  exact ofOrd_le_ofOrd.mpr (le_self_add)

attribute [-simp] CellScheme.cell_eq in
/-- Every pair of visible controller labels gives an actual respecting labelling. -/
theorem label_respects {a b : ExtOrd} (ha : SelfVis 1 a) (hb : SelfVis 1 b) :
    RespectsSemantics rows (label a b) := by
  have hm : SelfVis 1 (max a b) := by
    rcases le_total a b with h | h
    · simpa only [max_eq_right h] using hb
    · simpa only [max_eq_left h] using ha
  refine { orderly := ?_, locality := ?_, availability := ?_ }
  · intro d
    fin_cases d <;> simp_all [label, indices, CellScheme.grade, SelfVis]
  · intro c
    fin_cases c
    · apply (Witness.stepLimit 1 2 (le_refl (max a b)) hm hm).transformsTo
      intro ⟨d, hd⟩
      have heq : d = 0 := by
        have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 0) → d = 0 := by
          unfold GradedLe; decide
        exact h d hd
      subst d
      simp only [label, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod, min_self, rows, indices,
          row, Fin.zero_eta, step_source_low, gTop, CellScheme.grade, Std.le_refl, ↓reduceIte,
          le_top, inf_of_le_left]
    · apply (Witness.stepLimit 1 2 (le_refl (max a b)) hm hm).transformsTo
      intro ⟨d, hd⟩
      have heq : d = 1 := by
        have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 1) → d = 1 := by
          unfold GradedLe; decide
        exact h d hd
      subst d
      simp only [label, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.one_mod, min_self, rows, indices,
          row, Fin.mk_one, Nat.reduceMod, step_source_low, gTop, CellScheme.grade, Std.le_refl,
          ↓reduceIte, le_top, inf_of_le_left]
    · apply (Witness.stepLimit 1 2 (min_le_left a b) (selfVis_min' ha hb) ha).transformsTo
      intro ⟨d, hd⟩
      fin_cases d <;> simp_all [rows, row, label, scheme, indices, GradedLe,
        CellScheme.grade, gTop, step_source_low, step_source_high, min_comm]
    · apply (Witness.stepLimit 1 2 (min_le_right a b) (selfVis_min' ha hb) hb).transformsTo
      intro ⟨d, hd⟩
      fin_cases d <;> simp_all [rows, row, label, scheme, indices, GradedLe,
        CellScheme.grade, gTop, step_source_low, step_source_high]
    · simpa [label] using (TransformsTo.to_bot
        (grade := fun d : scheme.below (scheme.cell 4) => scheme.grade d.1) (rows.E 4))
  · intro c d hs hg
    have hbound : ∀ c : Fin 5, label a b c ≤ max a b := by
      intro c; fin_cases c <;> simp [label]
    have hfull : ∃ e : Fin 5, scheme.cell e = (Finset.univ, 1) ∧
        label a b c ≤ label a b e := by
      rcases le_total a b with h | h
      · refine ⟨3, rfl, ?_⟩
        change label a b c ≤ b
        simpa only [max_eq_right h] using hbound c
      · refine ⟨2, rfl, ?_⟩
        change label a b c ≤ a
        simpa only [max_eq_left h] using hbound c
    fin_cases d
    · refine ⟨0, rfl, ?_⟩
      fin_cases c <;> simp_all [indices, CellScheme.scope, CellScheme.grade, label]
    · refine ⟨1, rfl, ?_⟩
      fin_cases c <;> simp_all [indices, CellScheme.scope, CellScheme.grade, label]
    · exact hfull
    · exact hfull
    · refine ⟨4, rfl, ?_⟩
      fin_cases c <;> simp_all [indices, CellScheme.scope, CellScheme.grade, label]

private theorem consistent_of_label (c : Fin 5) {a b : ExtOrd}
    (ha : SelfVis 1 a) (hb : SelfVis 1 b)
    (heq : ∀ d : scheme.below (scheme.cell c), row c d.1 = label a b d.1) :
    RespectsSemanticsBelow rows (scheme.cell c) (rows.E c) := by
  have hfun : rows.E c = fun d => label a b d.1 := funext heq
  rw [hfun]
  exact (label_respects ha hb).toBelow _

attribute [-simp] CellScheme.cell_eq in
/-- The branching rows are consistent, not merely orderly source tables. -/
theorem consistent : rows.IsConsistent := by
  have h12 : source 1 ≤ source 2 := by
    apply ofOrd_le_ofOrd.mpr
    gcongr
    norm_num
  intro c
  fin_cases c
  · apply consistent_of_label 0 (source_visible 1) (source_visible 1)
    intro ⟨d, hd⟩
    have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 0) → d = 0 := by
      unfold GradedLe; decide
    have hd0 := h d hd
    subst d
    simp only [row, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod, label, max_self]
  · apply consistent_of_label 1 (source_visible 1) (source_visible 1)
    intro ⟨d, hd⟩
    have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 1) → d = 1 := by
      unfold GradedLe; decide
    have hd1 := h d hd
    subst d
    simp only [row, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.one_mod, label, max_self]
  · apply consistent_of_label 2 (source_visible 2) (source_visible 1)
    intro ⟨d, hd⟩
    have hg := lower_grade_one (c := 2) (by decide) hd
    fin_cases d <;> simp_all [row, label, indices, CellScheme.grade]
  · apply consistent_of_label 3 (source_visible 1) (source_visible 2)
    intro ⟨d, hd⟩
    have hg := lower_grade_one (c := 3) (by decide) hd
    fin_cases d <;> simp_all [row, label, indices, CellScheme.grade]
  · apply consistent_of_label 4 (a := ⊥) (b := ⊥) (extVisibilityReplace_bot _ _)
      (extVisibilityReplace_bot _ _)
    intro ⟨d, hd⟩
    fin_cases d <;> simp [row, label]

/-- Every respecting labelling must choose one of the two grade-one controllers. -/
theorem proper_le_some {p : Fin 5 → ExtOrd} (hp : RespectsSemantics rows p) :
    p 0 ≤ p 2 ∨ p 0 ≤ p 3 := by
  obtain ⟨e, he, hp⟩ := hp.availability 0 2 (Finset.subset_univ _) rfl
  have h : ∀ e : Fin 5, scheme.cell e = scheme.cell 2 → e = 2 ∨ e = 3 := by decide
  rcases h e he with rfl | rfl
  · exact Or.inl hp
  · exact Or.inr hp

private theorem nat_visible {k n : ℕ} (h : k ≤ n) : SelfVis k (ofOrd (n : Ordinal)) := by
  rw [selfVis_ofOrd_iff, finitePart_natCast]
  exact h

noncomputable def num (n : ℕ) : ExtOrd := ofOrd (n : Ordinal)

@[local simp] private theorem num_le (m n : ℕ) : num m ≤ num n ↔ m ≤ n := by
  simp only [num, ofOrd_le_ofOrd, Nat.cast_le]

@[local simp] private theorem num_lt (m n : ℕ) : num m < num n ↔ m < n := by
  simp only [num, ofOrd_lt_ofOrd, Nat.cast_lt]

/-- Two actual respecting labellings with different availability witnesses. -/
noncomputable def first : Fin 5 → ExtOrd := label (num 5) (num 1)

noncomputable def second : Fin 5 → ExtOrd := label (num 6) (num 7)

theorem first_respects : RespectsSemantics rows first :=
  label_respects (nat_visible (by norm_num)) (nat_visible (by norm_num))

theorem second_respects : RespectsSemantics rows second :=
  label_respects (nat_visible (by norm_num)) (nat_visible (by norm_num))

/-- The pasting cut is strictly more visible than either active controller needs. -/
theorem cut_visible : SelfVis 3 (num 4) := nat_visible (by norm_num)

/-- All localities of the failing paste still hold: availability is the only obstruction. -/
theorem pasted_locality (c : Fin 5) :
    TransformsTo (fun d : scheme.below (scheme.cell c) => scheme.grade d.1)
      (rows.E c) (fun d => min (paste (num 4) (first d.1) (second d.1))
        (paste (num 4) (first c) (second c))) := by
  have hall : ∀ d : Fin 5, GradedLe (scheme.cell d) (Finset.univ, 2) := by
    unfold GradedLe; decide
  exact (first_respects.toBelow (Finset.univ, 2)).locality_paste_of_slack
    (second_respects.toBelow (Finset.univ, 2)) cut_visible ⟨c, hall c⟩

/-- Actual respecting inputs can lose availability under a slack-cut paste. -/
theorem not_respects_paste :
    ¬ RespectsSemantics rows (fun d => paste (num 4) (first d) (second d)) := by
  intro h
  have hh := proper_le_some h
  norm_num [first, second, label, paste, min_def, max_def] at hh

/-- No alternative output can preserve *all* accidentally agreeing coordinates. This
set of protected coordinates is not a face, so this is not a bountifulness no-go. -/
theorem no_universal_agreement_preservation :
    ¬ ∃ r : Fin 5 → ExtOrd, RespectsSemantics rows r ∧
      (∀ d, min (r d) (num 4) = min (first d) (num 4)) ∧
      (∀ d, min (first d) (num 4) = min (second d) (num 4) → r d = second d) := by
  rintro ⟨r, hr, hcap, hlit⟩
  have h0 : r 0 = num 7 := by
    have := hlit 0 (by norm_num [first, second, label, min_def, max_def])
    simpa only [Fin.isValue, second, label, Fin.coe_ofNat_eq_mod, Nat.zero_mod, num_le,
        Nat.reduceLeDiff, sup_of_le_right] using this
  have h2 : r 2 = num 6 := hlit 2 (by norm_num [first, second, label, min_def, max_def])
  have h3 : r 3 = num 1 := by
    have h := hcap 3
    have h14 : num 1 < num 4 := by simp
    have hmin : min (r 3) (num 4) = num 1 := by simpa [first, label, min_def] using h
    have hlow : r 3 < num 4 := by grind
    simpa only [min_eq_left hlow.le] using hmin
  have h := proper_le_some hr
  rw [h0, h2, h3] at h
  norm_num at h

/-- A maximum of branches can be retuned uniformly without preserving the unprotected
section's branch choices. Valid for an arbitrary linear order, including endpoint cuts. -/
theorem max_retune {α : Type*} [LinearOrder α] {g a b v : α}
    (h : min (max a b) g = min v g) :
    max (paste g a v) (paste g b v) = v := by
  have hm : max (paste g a v) (paste g b v) = paste g (max a b) v := by
    rcases le_total a b with hab | hba
    · rw [max_eq_right hab, max_eq_right (paste_mono hab le_rfl)]
    · rw [max_eq_left hba, max_eq_left (paste_mono hba le_rfl)]
  rw [hm, paste_eq_of_agree h]

/-- A proper value agreeing below the cut has a respecting extension. Only the face is
prescribed; the free controllers are chosen jointly to retain their maximum. -/
theorem face_retune {g a b v : ExtOrd} (hg : SelfVis 1 g)
    (ha : SelfVis 1 a) (hb : SelfVis 1 b) (hv : SelfVis 1 v)
    (h : min (max a b) g = min v g) :
    ∃ r : Fin 5 → ExtOrd, RespectsSemantics rows r ∧ r 0 = v ∧ r 1 = v ∧
      ∀ d, min (r d) g = min (label a b d) g := by
  refine ⟨label (paste g a v) (paste g b v),
    label_respects (paste_visible hg ha hv) (paste_visible hg hb hv), ?_, ?_, ?_⟩
  · exact max_retune h
  · exact max_retune h
  · intro d
    fin_cases d <;> simp [label, max_retune h, h, paste_cap]

def low (j : ℕ) (hj : 1 ≤ j) (d : Fin 4) : scheme.below (Finset.univ, j) :=
  ⟨d.castSucc, Finset.subset_univ _, by
    have h : ∀ d : Fin 4, scheme.grade d.castSucc = 1 := by decide
    exact (h d).le.trans hj⟩

/-- On every full lower set containing grade one, these are all respecting labellings. -/
theorem shape {j : ℕ} (hj : 1 ≤ j) {q : scheme.below (Finset.univ, j) → ExtOrd}
    (hq : RespectsSemanticsBelow rows (Finset.univ, j) q) :
    ∀ d, q d = label (q (low j hj 2)) (q (low j hj 3)) d.1 := by
  have hproper : ∀ i : Fin 2,
      q (low j hj (Fin.castAdd 2 i)) = max (q (low j hj 2)) (q (low j hj 3)) := by
    intro i
    have h2 : q (low j hj 2) ≤ q (low j hj (Fin.castAdd 2 i)) := by
      exact hq.ge_of_row_eq_diag (low j hj 2)
        ⟨Fin.castAdd 3 i, ⟨Finset.subset_univ _, by fin_cases i <;> exact le_rfl⟩⟩
        (by fin_cases i <;> rfl) (by fin_cases i <;> exact le_rfl)
    have h3 : q (low j hj 3) ≤ q (low j hj (Fin.castAdd 2 i)) := by
      exact hq.ge_of_row_eq_diag (low j hj 3)
        ⟨Fin.castAdd 3 i, ⟨Finset.subset_univ _, by fin_cases i <;> exact le_rfl⟩⟩
        (by fin_cases i <;> rfl) (by fin_cases i <;> exact le_rfl)
    apply le_antisymm _ (max_le h2 h3)
    obtain ⟨e, he, hv⟩ := hq.availability (low j hj (Fin.castAdd 2 i)) (low j hj 2)
      (Finset.subset_univ _) (by fin_cases i <;> rfl)
    have h : ∀ e : Fin 5, scheme.cell e = scheme.cell 2 → e = 2 ∨ e = 3 := by decide
    rcases h e.1 he with h | h
    · have heq : e = low j hj 2 := Subtype.ext h
      exact heq ▸ hv.trans (le_max_left _ _)
    · have heq : e = low j hj 3 := Subtype.ext h
      exact heq ▸ hv.trans (le_max_right _ _)
  intro ⟨d, hd⟩
  fin_cases d
  · exact hproper 0
  · exact hproper 1
  · rfl
  · rfl
  · obtain ⟨g, σ, _, _, hb, _, _, he⟩ := hq.locality ⟨4, hd⟩
    have hh := he ⟨4, GradedLe.refl _⟩
    change min (q ⟨4, hd⟩) (q ⟨4, hd⟩) = min (σ ⊥) (g 2) at hh
    change q ⟨4, hd⟩ = ⊥
    simpa only [min_self, hb, min_bot_left] using hh

/-- The exact whole-domain classification used by the discovery script. -/
theorem respects_iff (p : Fin 5 → ExtOrd) :
    RespectsSemantics rows p ↔ SelfVis 1 (p 2) ∧ SelfVis 1 (p 3) ∧
      p = label (p 2) (p 3) := by
  constructor
  · intro hp
    refine ⟨(hp.orderly 2).symm, (hp.orderly 3).symm, ?_⟩
    funext d
    have hd : GradedLe (scheme.cell d) (Finset.univ, 2) := by
      have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (Finset.univ, 2) := by
        unfold GradedLe; decide
      exact h d
    exact shape (by decide) (hp.toBelow (Finset.univ, 2)) ⟨d, hd⟩
  · rintro ⟨ha, hb, he⟩
    rw [he]
    exact label_respects ha hb

private theorem singleton_lift (i : Fin 2) {j : ℕ} (hj : 1 ≤ j)
    (h : GradedLe (scheme.cell (Fin.castAdd 3 i)) (Finset.univ, j))
    (p : scheme.below (scheme.cell (Fin.castAdd 3 i)) → ExtOrd)
    (q : scheme.below (Finset.univ, j) → ExtOrd) (g : ExtOrd)
    (hp : RespectsSemanticsBelow rows (scheme.cell (Fin.castAdd 3 i)) p)
    (hq : RespectsSemanticsBelow rows (Finset.univ, j) q) (hg : SelfVis j g)
    (hagree : ∀ d, min (q (CellScheme.below.mono h d)) g = min (p d) g) :
    ∃ q', RespectsSemanticsBelow rows (Finset.univ, j) q' ∧
      (∀ d, min (q' d) g = min (q d) g) ∧
      (∀ d, q' (CellScheme.below.mono h d) = p d) := by
  let d0 : scheme.below (scheme.cell (Fin.castAdd 3 i)) := ⟨Fin.castAdd 3 i, GradedLe.refl _⟩
  have hv : SelfVis 1 (p d0) := by
    have hh := (hp.orderly d0).symm
    fin_cases i <;> exact hh
  have ha : SelfVis 1 (q (low j hj 2)) := (hq.orderly _).symm
  have hb : SelfVis 1 (q (low j hj 3)) := (hq.orderly _).symm
  have hcap : min (max (q (low j hj 2)) (q (low j hj 3))) g = min (p d0) g := by
    have hh := hagree d0
    rw [shape hj hq] at hh
    fin_cases i <;> exact hh
  obtain ⟨r, hr, h0, h1, hcapr⟩ := face_retune (hg.mono hj) ha hb hv hcap
  refine ⟨fun d => r d.1, hr.toBelow _, ?_, ?_⟩
  · intro d
    rw [shape hj hq d]
    exact hcapr d.1
  · intro ⟨d, hd⟩
    have heq : d = Fin.castAdd 3 i := by
      have ht : ∀ i : Fin 2, ∀ d : Fin 5,
          GradedLe (scheme.cell d) (scheme.cell (Fin.castAdd 3 i)) → d = Fin.castAdd 3 i := by
        unfold GradedLe; decide
      exact ht i d hd
    subst d
    fin_cases i
    · exact h0
    · exact h1

/-- The regression scheme is bountiful. The availability failure of the universal paste
does not prevent a face-sensitive extension, even at bottom or top caps. -/
theorem bountiful : rows.IsBountiful := by
  intro CI BJ hCI hBJ h hne p q g hp hq hg hagree
  have hc : ∀ CI ∈ Plan.gradedPlan scheme.plan, ∀ BJ ∈ Plan.gradedPlan scheme.plan,
      GradedLe CI BJ → CI ≠ BJ →
      (CI = scheme.cell 0 ∧ (BJ = scheme.cell 2 ∨ BJ = scheme.cell 4)) ∨
      (CI = scheme.cell 1 ∧ (BJ = scheme.cell 2 ∨ BJ = scheme.cell 4)) ∨
      (CI = scheme.cell 2 ∧ BJ = scheme.cell 4) := by
    unfold GradedLe
    decide
  rcases hc CI hCI BJ hBJ h hne with ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl⟩
  · exact singleton_lift 0 (by decide) h p q g hp hq hg hagree
  · exact singleton_lift 0 (by decide) h p q g hp hq hg hagree
  · exact singleton_lift 1 (by decide) h p q g hp hq hg hagree
  · exact singleton_lift 1 (by decide) h p q g hp hq hg hagree
  · exact bountiful_full_scope rows h p q g hp hq hg hagree

/-- A complete, sharply coded, consistent and bountiful domain with branching availability. -/
noncomputable def domain : SemScheme 2 :=
  ⟨scheme, rows, coded, consistent, bountiful, complete⟩

end BranchAvailability

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ControllerOrderCover
section _Consolidated_002

/-! # Opposite source orders in a jointly lawful controller family

A fixed controller cannot expose opposite orders of one pair of sources in two
labellings. A bottom/nonbottom split also requires different source blocks. These
are necessary conditions, not a sufficiency test for arbitrary rows.

The binary example has two fixed controllers with opposite source orders. Every
pair of grade-one-visible proper values extends, with locality at BOTH controllers.
The controller seeing the larger value has the larger cap; the other controller
sees the capped, constant target. The rows do not depend on the input labelling.
The example does not construct mixed rows over arbitrary input semantics.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd VaughtConjecture.AmalgamationPlan

/-- At a maximal-grade controller, strict capped targets require strict source order,
even if the two observed cells have different grades. -/
theorem TransformsTo.source_lt_of_capped_lt {D : Type*} {grade : D → ℕ}
    {E p : D → ExtOrd} {c d e : D} (hmax : ∀ x, grade x ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (h : TransformsTo grade E (fun x => min (p x) (p c)))
    (hlt : min (p d) (p c) < min (p e) (p c)) : E d < E e := by
  obtain ⟨τ, _, hm, hs, _, _⟩ := exists_exact_capped_shifter hmax hvis h
  apply lt_of_not_ge
  intro he
  have hh := hm he
  rw [hs, hs] at hh
  exact (not_le_of_gt hlt) hh

/-- No one fixed row can expose a strict pair in opposite orders in two faithful
controller localities. The caps and witnesses may differ. -/
theorem TransformsTo.no_capped_order_reversal {D : Type*} {grade : D → ℕ}
    {E p q : D → ExtOrd} {c d e : D} (hmax : ∀ x, grade x ≤ grade c)
    (hpvis : SelfVis (grade c) (p c)) (hqvis : SelfVis (grade c) (q c))
    (hp : TransformsTo grade E (fun x => min (p x) (p c)))
    (hq : TransformsTo grade E (fun x => min (q x) (q c)))
    (hpord : min (p d) (p c) < min (p e) (p c)) :
    ¬ min (q e) (q c) < min (q d) (q c) := by
  intro hqord
  exact (asymm (TransformsTo.source_lt_of_capped_lt hmax hpvis hp hpord))
    (TransformsTo.source_lt_of_capped_lt hmax hqvis hq hqord)

/-- Splitting a source equality only inside its old block cannot expose a
bottom/nonbottom distinction. This uses clause 5 at every threshold. -/
theorem TransformsTo.source_blocks_ne_of_capped_bot {D : Type*} {grade : D → ℕ}
    {E p : D → ExtOrd} {c d e : D} (hmax : ∀ x, grade x ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (h : TransformsTo grade E (fun x => min (p x) (p c)))
    (hd : min (p d) (p c) = ⊥) (he : min (p e) (p c) ≠ ⊥) :
    blockFloor (E d) ≠ blockFloor (E e) := by
  obtain ⟨τ, _, _, hs, _, hb⟩ := exists_exact_capped_shifter hmax hvis h
  intro hblock
  have hh := bot_of_same_block hb hblock ((hs d).trans hd)
  exact he ((hs e).symm.trans hh)

namespace ControllerOrderCover

def indices (d : Fin 5) : Finset (Fin 2) × ℕ :=
  match d.val with
  | 0 => ({0}, 1)
  | 1 => ({1}, 1)
  | 4 => (Finset.univ, 2)
  | _ => (Finset.univ, 1)

/-- The same binary support plan as the branching-availability regression. -/
abbrev scheme : CellScheme (ι := Fin 2) Finset.univ where
  plan := BranchAvailability.scheme.plan
  isPlan := BranchAvailability.scheme.isPlan
  card := 5
  cell := indices
  cell_mem := by decide

theorem complete : scheme.IsComplete := by
  intro BJ h
  have hc : ∀ BJ ∈ Plan.gradedPlan scheme.plan, ∃ d : Fin 5, indices d = BJ := by decide
  exact hc BJ h

open BranchAvailability (source source_visible source_coded)

/-- Ascending at controller 2, descending at controller 3. The other controller is
always read at the lower source, so both row equations can hold simultaneously. -/
noncomputable def row (c d : Fin 5) : ExtOrd :=
  match c.val with
  | 0 | 1 => source 1
  | 2 => if d.val = 0 ∨ d.val = 3 then source 1 else source 2
  | 3 => if d.val = 1 ∨ d.val = 2 then source 1 else source 2
  | _ => ⊥

private theorem lower_grade_one {c d : Fin 5} (hc : c ≠ 4)
    (hd : GradedLe (scheme.cell d) (scheme.cell c)) : scheme.grade d = 1 := by
  have h : ∀ c d : Fin 5, c ≠ 4 → GradedLe (scheme.cell d) (scheme.cell c) →
      scheme.grade d = 1 := by unfold GradedLe; decide
  exact h c d hc hd

private theorem row_cases (c d : Fin 5) :
    row c d = ⊥ ∨ row c d = source 1 ∨ row c d = source 2 := by
  fin_cases c <;> fin_cases d <;> simp [row]

/-- The source rows are fixed before either proper value is supplied. -/
noncomputable def rows : Semantics scheme where
  E c d := row c d.1
  orderly := by
    intro c ⟨d, hd⟩
    by_cases hc : c = 4
    · subst c
      exact (extVisibilityReplace_bot _ _).symm
    change row c d = extVisibilityReplace (row c d) (scheme.grade d) (scheme.grade d)
    rw [lower_grade_one hc hd]
    rcases row_cases c d with h | h | h
    · rw [h, extVisibilityReplace_bot]
    · rw [h]; exact (source_visible 1).symm
    · rw [h]; exact (source_visible 2).symm

theorem coded : rows.IsCoded := by
  intro c d
  change IsCodedLabel _ (row c d.1)
  rcases row_cases c d.1 with h | h | h
  · exact Or.inl h
  · rw [h]; exact source_coded _ _
  · rw [h]; exact source_coded _ _

/-- Both proper labels are free; each is copied at the oppositely named controller. -/
noncomputable def label (a b : ExtOrd) (d : Fin 5) : ExtOrd :=
  match d.val with
  | 0 | 3 => a
  | 1 | 2 => b
  | _ => ⊥

private theorem step_low {a b : ExtOrd} : stepShifter 2 a b (source 1) = a := by
  apply stepShifter_of_lt (ofOrd_ne_bot _)
  rw [ofOrd_lt_ofOrd]
  simp only [Nat.cast_one, mul_one, Nat.cast_ofNat, Ordinal.mul_two, add_lt_add_iff_left,
      Ordinal.one_lt_omega0]

private theorem step_high {a b : ExtOrd} : stepShifter 2 a b (source 2) = b := by
  apply stepShifter_of_ge
  exact ofOrd_le_ofOrd.mpr (le_self_add)

attribute [-simp] CellScheme.cell_eq in
/-- Every visible pair has a section with all faithful localities and availability.
Bottom and literal top are allowed independently in either coordinate. -/
theorem label_respects {a b : ExtOrd} (ha : SelfVis 1 a) (hb : SelfVis 1 b) :
    RespectsSemantics rows (label a b) := by
  refine ⟨?_, ?_, ?_⟩
  · intro d
    fin_cases d <;> simp_all [label, indices, CellScheme.grade, SelfVis]
  · intro c
    fin_cases c
    · apply (Witness.stepLimit 1 2 (le_refl a) ha ha).transformsTo
      intro ⟨d, hd⟩
      have hc : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 0) → d = 0 := by
        unfold GradedLe; decide
      have he := hc d hd
      subst d
      simp only [label, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod, min_self, rows, indices,
          row, Fin.val_eq_zero_iff, Fin.zero_eta, step_low, gTop, CellScheme.grade, Std.le_refl,
          ↓reduceIte, le_top, inf_of_le_left]
    · apply (Witness.stepLimit 1 2 (le_refl b) hb hb).transformsTo
      intro ⟨d, hd⟩
      have hc : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 1) → d = 1 := by
        unfold GradedLe; decide
      have he := hc d hd
      subst d
      simp only [label, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.one_mod, min_self, rows, indices,
          row, Fin.val_eq_zero_iff, Fin.mk_one, Nat.reduceMod, step_low, gTop, CellScheme.grade,
          Std.le_refl, ↓reduceIte, le_top, inf_of_le_left]
    · apply (Witness.stepLimit 1 2 (min_le_right a b) (selfVis_min' ha hb) hb).transformsTo
      intro ⟨d, hd⟩
      fin_cases d <;> simp_all [rows, row, label, indices, GradedLe,
        CellScheme.grade, gTop, step_low, step_high]
    · apply (Witness.stepLimit 1 2 (min_le_left a b) (selfVis_min' ha hb) ha).transformsTo
      intro ⟨d, hd⟩
      fin_cases d <;> simp_all [rows, row, label, indices, GradedLe,
        CellScheme.grade, gTop, step_low, step_high, min_comm]
    · simpa [label] using (TransformsTo.to_bot
        (grade := fun d : scheme.below (scheme.cell 4) => scheme.grade d.1) (rows.E 4))
  · intro c d hs hg
    let pick : Fin 5 → Fin 5 := fun c =>
      match c.val with
      | 0 => 3
      | 1 => 2
      | _ => c
    have geom : ∀ c d : Fin 5, scheme.scope c ⊆ scheme.scope d →
        scheme.grade c = scheme.grade d → c = d ∨ scheme.cell (pick c) = scheme.cell d := by
      decide
    rcases geom c d hs hg with rfl | he
    · exact ⟨c, rfl, le_rfl⟩
    · refine ⟨pick c, he, ?_⟩
      have hl : label a b (pick c) = label a b c := by fin_cases c <;> rfl
      rw [hl]

private theorem consistent_of_label (c : Fin 5) {a b : ExtOrd}
    (ha : SelfVis 1 a) (hb : SelfVis 1 b)
    (heq : ∀ d : scheme.below (scheme.cell c), row c d.1 = label a b d.1) :
    RespectsSemanticsBelow rows (scheme.cell c) (rows.E c) := by
  have hfun : rows.E c = fun d => label a b d.1 := funext heq
  rw [hfun]
  exact (label_respects ha hb).toBelow _

attribute [-simp] CellScheme.cell_eq in
/-- Both opposite-order controllers are consistent against each other. -/
theorem consistent : rows.IsConsistent := by
  intro c
  fin_cases c
  · apply consistent_of_label 0 (source_visible 1) (source_visible 1)
    intro ⟨d, hd⟩
    have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 0) → d = 0 := by
      unfold GradedLe; decide
    have he := h d hd
    subst d
    rfl
  · apply consistent_of_label 1 (source_visible 1) (source_visible 1)
    intro ⟨d, hd⟩
    have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (scheme.cell 1) → d = 1 := by
      unfold GradedLe; decide
    have he := h d hd
    subst d
    rfl
  · apply consistent_of_label 2 (source_visible 1) (source_visible 2)
    intro ⟨d, hd⟩
    have hg := lower_grade_one (c := 2) (by decide) hd
    fin_cases d <;> simp_all [row, label, indices, CellScheme.grade]
  · apply consistent_of_label 3 (source_visible 2) (source_visible 1)
    intro ⟨d, hd⟩
    have hg := lower_grade_one (c := 3) (by decide) hd
    fin_cases d <;> simp_all [row, label, indices, CellScheme.grade]
  · apply consistent_of_label 4 (a := ⊥) (b := ⊥) (extVisibilityReplace_bot _ _)
      (extVisibilityReplace_bot _ _)
    intro ⟨d, hd⟩
    fin_cases d <;> rfl

/-- The two prescribed proper labels are realized literally in one fixed semantics. -/
theorem prescribed_pair_section {a b : ExtOrd} (ha : SelfVis 1 a) (hb : SelfVis 1 b) :
    ∃ p : Fin 5 → ExtOrd, RespectsSemantics rows p ∧ p 0 = a ∧ p 1 = b :=
  ⟨label a b, label_respects ha hb, rfl, rfl⟩

/-- The ascending controller dominates both probes exactly in the ascending case. -/
theorem ascending_dominates_iff (a b : ExtOrd) : max a b ≤ label a b 2 ↔ a ≤ b := by
  change max a b ≤ b ↔ a ≤ b
  simp only [max_le_iff, le_refl, and_true]

/-- The descending controller dominates both probes exactly in the descending case. -/
theorem descending_dominates_iff (a b : ExtOrd) : max a b ≤ label a b 3 ↔ b ≤ a := by
  change max a b ≤ a ↔ b ≤ a
  simp only [max_le_iff, le_refl, true_and]

/-- Requiring both opposite controllers to dominate both probes would lose the
independent-pair property. In the actual section the smaller controller is capped low. -/
theorem both_dominate_iff (a b : ExtOrd) :
    (max a b ≤ label a b 2 ∧ max a b ≤ label a b 3) ↔ a = b := by
  rw [ascending_dominates_iff, descending_dominates_iff]
  exact le_antisymm_iff.symm

/-- The two capped probe equations and availability force coordinate copies.
No ordinal arithmetic or visibility assumption is needed for this order calculation. -/
theorem cap_pair_shape {α : Type*} [LinearOrder α] {a b u v : α}
    (hub : u ≤ b) (hva : v ≤ a)
    (h0 : min a u = min v u) (h1 : min b v = min u v)
    (ha : a ≤ max u v) (hb : b ≤ max u v) : u = b ∧ v = a := by
  grind

def low (j : ℕ) (hj : 1 ≤ j) (d : Fin 4) : scheme.below (Finset.univ, j) :=
  ⟨d.castSucc, Finset.subset_univ _, by
    have h : ∀ d : Fin 4, scheme.grade d.castSucc = 1 := by decide
    exact (h d).le.trans hj⟩

/-- Every respecting full labelling has precisely the two free proper coordinates.
The copies are forced by locality AND availability, not by graded-index equality. -/
theorem shape {j : ℕ} (hj : 1 ≤ j) {q : scheme.below (Finset.univ, j) → ExtOrd}
    (hq : RespectsSemanticsBelow rows (Finset.univ, j) q) :
    ∀ d, q d = label (q (low j hj 0)) (q (low j hj 1)) d.1 := by
  have h2 : q (low j hj 2) ≤ q (low j hj 1) :=
    hq.ge_of_row_eq_diag (low j hj 2)
      ⟨1, by change GradedLe (scheme.cell 1) (scheme.cell 2); unfold GradedLe; decide⟩ rfl le_rfl
  have h3 : q (low j hj 3) ≤ q (low j hj 0) :=
    hq.ge_of_row_eq_diag (low j hj 3)
      ⟨0, by change GradedLe (scheme.cell 0) (scheme.cell 3); unfold GradedLe; decide⟩ rfl le_rfl
  have h0 : min (q (low j hj 0)) (q (low j hj 2)) =
      min (q (low j hj 3)) (q (low j hj 2)) :=
    hq.probe_eq_of_row_eq (low j hj 2)
      ⟨0, by change GradedLe (scheme.cell 0) (scheme.cell 2); unfold GradedLe; decide⟩
      ⟨3, GradedLe.refl _⟩ rfl rfl
  have h1 : min (q (low j hj 1)) (q (low j hj 3)) =
      min (q (low j hj 2)) (q (low j hj 3)) :=
    hq.probe_eq_of_row_eq (low j hj 3)
      ⟨1, by change GradedLe (scheme.cell 1) (scheme.cell 3); unfold GradedLe; decide⟩
      ⟨2, GradedLe.refl _⟩ rfl rfl
  have hav : ∀ i : Fin 2, q (low j hj (Fin.castAdd 2 i)) ≤
      max (q (low j hj 2)) (q (low j hj 3)) := by
    intro i
    obtain ⟨e, he, hv⟩ := hq.availability (low j hj (Fin.castAdd 2 i)) (low j hj 2)
      (Finset.subset_univ _) (by fin_cases i <;> rfl)
    have h : ∀ e : Fin 5, scheme.cell e = scheme.cell 2 → e = 2 ∨ e = 3 := by decide
    rcases h e.1 he with h | h
    · have heq : e = low j hj 2 := Subtype.ext h
      exact heq ▸ hv.trans (le_max_left _ _)
    · have heq : e = low j hj 3 := Subtype.ext h
      exact heq ▸ hv.trans (le_max_right _ _)
  obtain ⟨hu, hv⟩ := cap_pair_shape h2 h3 h0 h1 (hav 0) (hav 1)
  intro ⟨d, hd⟩
  fin_cases d
  · rfl
  · rfl
  · exact hu
  · exact hv
  · obtain ⟨g, σ, _, _, hb, _, _, he⟩ := hq.locality ⟨4, hd⟩
    have hh := he ⟨4, GradedLe.refl _⟩
    change min (q ⟨4, hd⟩) (q ⟨4, hd⟩) = min (σ ⊥) (g 2) at hh
    change q ⟨4, hd⟩ = ⊥
    simpa only [min_self, hb, min_bot_left] using hh

/-- An exact unrestricted-ordinal characterization, including independent bottom/top values. -/
theorem respects_iff (p : Fin 5 → ExtOrd) :
    RespectsSemantics rows p ↔ SelfVis 1 (p 0) ∧ SelfVis 1 (p 1) ∧
      p = label (p 0) (p 1) := by
  constructor
  · intro hp
    refine ⟨(hp.orderly 0).symm, (hp.orderly 1).symm, ?_⟩
    funext d
    have hd : GradedLe (scheme.cell d) (Finset.univ, 2) := by
      have h : ∀ d : Fin 5, GradedLe (scheme.cell d) (Finset.univ, 2) := by
        unfold GradedLe; decide
      exact h d
    exact shape (by decide) (hp.toBelow (Finset.univ, 2)) ⟨d, hd⟩
  · rintro ⟨ha, hb, he⟩
    rw [he]
    exact label_respects ha hb

private theorem singleton_lift (i : Fin 2) {j : ℕ} (hj : 1 ≤ j)
    (h : GradedLe (scheme.cell (Fin.castAdd 3 i)) (Finset.univ, j))
    (p : scheme.below (scheme.cell (Fin.castAdd 3 i)) → ExtOrd)
    (q : scheme.below (Finset.univ, j) → ExtOrd) (g : ExtOrd)
    (hp : RespectsSemanticsBelow rows (scheme.cell (Fin.castAdd 3 i)) p)
    (hq : RespectsSemanticsBelow rows (Finset.univ, j) q)
    (hagree : ∀ d, min (q (CellScheme.below.mono h d)) g = min (p d) g) :
    ∃ q', RespectsSemanticsBelow rows (Finset.univ, j) q' ∧
      (∀ d, min (q' d) g = min (q d) g) ∧
      (∀ d, q' (CellScheme.below.mono h d) = p d) := by
  let d0 : scheme.below (scheme.cell (Fin.castAdd 3 i)) :=
    ⟨Fin.castAdd 3 i, GradedLe.refl _⟩
  have hv : SelfVis 1 (p d0) := by
    have hh := (hp.orderly d0).symm
    fin_cases i <;> exact hh
  have hsingle : ∀ d : scheme.below (scheme.cell (Fin.castAdd 3 i)), d.1 = Fin.castAdd 3 i := by
    intro d
    have ht : ∀ i : Fin 2, ∀ d : Fin 5,
        GradedLe (scheme.cell d) (scheme.cell (Fin.castAdd 3 i)) → d = Fin.castAdd 3 i := by
      unfold GradedLe; decide
    exact ht i d.1 d.2
  have ha : SelfVis 1 (q (low j hj 0)) := (hq.orderly _).symm
  have hb : SelfVis 1 (q (low j hj 1)) := (hq.orderly _).symm
  have hc := hagree d0
  fin_cases i
  · refine ⟨fun d => label (p d0) (q (low j hj 1)) d.1,
      (label_respects hv hb).toBelow _, ?_, ?_⟩
    · intro ⟨d, hd⟩
      rw [shape hj hq ⟨d, hd⟩]
      fin_cases d <;> first | exact hc.symm | rfl
    · intro d
      have he : d = d0 := Subtype.ext (hsingle d)
      subst d
      rfl
  · refine ⟨fun d => label (q (low j hj 0)) (p d0) d.1,
      (label_respects ha hv).toBelow _, ?_, ?_⟩
    · intro ⟨d, hd⟩
      rw [shape hj hq ⟨d, hd⟩]
      fin_cases d <;> first | exact hc.symm | rfl
    · intro d
      have he : d = d0 := Subtype.ext (hsingle d)
      subst d
      rfl

/-- Arbitrary singleton-face retuning is coordinatewise; full-scope grade extension is
the generic theorem. In particular the example is genuinely bountiful. -/
theorem bountiful : rows.IsBountiful := by
  intro CI BJ hCI hBJ h hne p q g hp hq hg hagree
  have hc : ∀ CI ∈ Plan.gradedPlan scheme.plan, ∀ BJ ∈ Plan.gradedPlan scheme.plan,
      GradedLe CI BJ → CI ≠ BJ →
      (CI = scheme.cell 0 ∧ (BJ = scheme.cell 2 ∨ BJ = scheme.cell 4)) ∨
      (CI = scheme.cell 1 ∧ (BJ = scheme.cell 2 ∨ BJ = scheme.cell 4)) ∨
      (CI = scheme.cell 2 ∧ BJ = scheme.cell 4) := by
    unfold GradedLe
    decide
  rcases hc CI hCI BJ hBJ h hne with ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl⟩
  · exact singleton_lift 0 (by decide) h p q g hp hq hagree
  · exact singleton_lift 0 (by decide) h p q g hp hq hagree
  · exact singleton_lift 1 (by decide) h p q g hp hq hagree
  · exact singleton_lift 1 (by decide) h p q g hp hq hagree
  · exact bountiful_full_scope rows h p q g hp hq hg hagree

/-- One fixed legal domain realizes either proper ordering, not a row chosen per input. -/
noncomputable def domain : SemScheme 2 :=
  ⟨scheme, rows, coded, consistent, bountiful, complete⟩

end ControllerOrderCover

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.ControllerPrefixFamily
section _Consolidated_003

/-! # A prefix-organized family of six controller rows

Three independent grade-one probes admit six strict orders. A controller is an
order, and its cross-entry at another controller is their first divergence.
All rows are fixed in advance. One sorted order supplies every controller label
coherently, including ties; choosing their largest caps independently fails.

This module verifies the joint row layer with actual faithful transformations.
It does not provide a support plan, arbitrary inherited rows, or bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

namespace ControllerPrefixFamily

/-- The six permutations, in lexicographic order. -/
def order : Fin 6 → Fin 3 → Fin 3 :=
  ![![0, 1, 2], ![0, 2, 1], ![1, 0, 2], ![1, 2, 0], ![2, 0, 1], ![2, 1, 0]]

/-- The inverse position map for each order. -/
def position : Fin 6 → Fin 3 → Fin 3 :=
  ![![0, 1, 2], ![0, 2, 1], ![1, 0, 2], ![2, 0, 1], ![1, 2, 0], ![2, 1, 0]]

/-- Zero-based first divergence; the last level is used on the diagonal. -/
def overlap (p q : Fin 6) : Fin 3 :=
  if p = q then 2 else if order p 0 = order q 0 then 1 else 0

def probe (i : Fin 3) : Fin 9 := Fin.castAdd 6 i
def controller (p : Fin 6) : Fin 9 := ⟨p.val + 3, by omega⟩

/-- Proper sources use their position; cross-controller sources use the prefix. -/
def rank (p : Fin 6) (d : Fin 9) : Fin 3 :=
  if h : d.val < 3 then position p ⟨d.val, h⟩ else overlap p ⟨d.val - 3, by omega⟩

theorem order_position (p : Fin 6) (i : Fin 3) : order p (position p i) = i := by decide +revert
theorem rank_probe (p : Fin 6) (i : Fin 3) : rank p (probe i) = position p i := by decide +revert
theorem rank_diagonal (p : Fin 6) : rank p (controller p) = 2 := by decide +revert
theorem rank_at_order (p : Fin 6) (i : Fin 3) : rank p (probe (order p i)) = i := by
  decide +revert
theorem inventory_exhaustive (d : Fin 9) : (∃ i, d = probe i) ∨ ∃ p, d = controller p := by
  decide +revert

/-- The finite prefix identity supplies every capped source readback. -/
theorem rank_capped_readback (p q : Fin 6) (d : Fin 9) :
    min (rank q d) (rank q (controller p)) =
      min (rank q (probe (order p (rank p d)))) (rank q (controller p)) := by decide +revert

/-- All three capped output levels are ordered, even when the uncapped orders differ. -/
theorem rank_capped_mono (p q : Fin 6) :
    Monotone (fun i => min (rank q (probe (order p i))) (rank q (controller p))) := by
  decide +revert

open BranchAvailability (source source_visible source_coded)

/-- Three separated source blocks, not three offsets inside one block. -/
noncomputable def row (p : Fin 6) (d : Fin 9) : ExtOrd := source ((rank p d).val + 1)

theorem row_visible (p : Fin 6) (d : Fin 9) : SelfVis 1 (row p d) := source_visible _
theorem row_coded (p : Fin 6) (d : Fin 9) : IsCodedLabel 1 (row p d) := source_coded _ _

/-- A monotone list of three visible levels, read through one chosen order. -/
noncomputable def label (q : Fin 6) (v : Fin 3 → ExtOrd) (d : Fin 9) : ExtOrd := v (rank q d)

noncomputable def threeStep (v : Fin 3 → ExtOrd) (a : ExtOrd) : ExtOrd :=
  max (stepShifter 2 (v 0) (v 1) a) (stepShifter 3 (v 0) (v 2) a)

theorem threeStep_witness {v : Fin 3 → ExtOrd} (hm : Monotone v)
    (hv : ∀ i, SelfVis 1 (v i)) : Witness (gTop 1) (threeStep v) :=
  (Witness.stepLimit 1 2 (hm (by decide : (0 : Fin 3) ≤ 1)) (hv 0) (hv 1)).max
    (Witness.stepLimit 1 3 (hm (by decide : (0 : Fin 3) ≤ 2)) (hv 0) (hv 2))

private theorem source_lt_cut {i n : ℕ} (h : i < n) :
    source i < ofOrd (Ordinal.omega0 * (n : Ordinal)) := by
  change ofOrd (Ordinal.omega0 * (i : Ordinal) + 1) < _
  have hi : (i : Ordinal.{0}) < (n : Ordinal.{0}) := by exact_mod_cast h
  apply ofOrd_lt_ofOrd.mpr
  simpa only [Nat.cast_one] using code_add_lt_mul hi 1

private theorem source_ge_cut {i n : ℕ} (h : n ≤ i) :
    ofOrd (Ordinal.omega0 * (n : Ordinal)) ≤ source i := by
  apply ofOrd_le_ofOrd.mpr
  exact ((Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.monotone
    (by exact_mod_cast h)).trans (le_self_add)

theorem threeStep_source {v : Fin 3 → ExtOrd} (hm : Monotone v) (i : Fin 3) :
    threeStep v (source (i.val + 1)) = v i := by
  fin_cases i
  · change threeStep v (source 1) = v 0
    rw [threeStep,
      stepShifter_of_lt (show source 1 ≠ ⊥ from ofOrd_ne_bot _) (source_lt_cut (by decide : 1 < 2)),
      stepShifter_of_lt (show source 1 ≠ ⊥ from ofOrd_ne_bot _) (source_lt_cut (by decide : 1 < 3)),
      max_self]
  · change threeStep v (source 2) = v 1
    rw [threeStep, stepShifter_of_ge (source_ge_cut (by decide : 2 ≤ 2)),
      stepShifter_of_lt (show source 2 ≠ ⊥ from ofOrd_ne_bot _) (source_lt_cut (by decide : 2 < 3)),
      max_eq_left (hm (by decide : (0 : Fin 3) ≤ 1))]
  · change threeStep v (source 3) = v 2
    rw [threeStep, stepShifter_of_ge (source_ge_cut (by decide : 2 ≤ 3)),
      stepShifter_of_ge (source_ge_cut (by decide : 3 ≤ 3)),
      max_eq_right (hm (by decide : (1 : Fin 3) ≤ 2))]

/-- Every controller has a full faithful witness on all nine entries. -/
theorem label_locality (p q : Fin 6) {v : Fin 3 → ExtOrd} (hm : Monotone v)
    (hv : ∀ i, SelfVis 1 (v i)) :
    TransformsTo (fun _ : Fin 9 => 1) (row p)
      (fun d => min (label q v d) (label q v (controller p))) := by
  let w : Fin 3 → ExtOrd := fun i => v (min (rank q (probe (order p i))) (rank q (controller p)))
  have hw : Monotone w := hm.comp (rank_capped_mono p q)
  apply (threeStep_witness hw (fun i => hv _)).transformsTo
  intro d
  rw [show row p d = source ((rank p d).val + 1) from rfl, threeStep_source hw]
  simp only [gTop, ite_eq_left (le_refl 1), min_eq_left le_top]
  change min (v (rank q d)) (v (rank q (controller p))) =
    v (min (rank q (probe (order p (rank p d)))) (rank q (controller p)))
  rw [← hm.map_min, rank_capped_readback]

/-- The chosen controller dominates every entry, not just the proper probes. -/
theorem label_dominated (q : Fin 6) {v : Fin 3 → ExtOrd} (hm : Monotone v) (d : Fin 9) :
    label q v d ≤ label q v (controller q) := by
  unfold label
  rw [rank_diagonal]
  exact hm (by omega)

/-- The joint row-layer predicate: all localities, with alternatives only for
probe availability. This is not a complete cell-scheme interface. -/
def Joint (p : Fin 9 → ExtOrd) : Prop :=
  (∀ d, SelfVis 1 (p d)) ∧
  (∀ c, TransformsTo (fun _ : Fin 9 => 1) (row c)
    (fun d => min (p d) (p (controller c)))) ∧
  ∀ i, ∃ c, p (probe i) ≤ p (controller c)

theorem label_joint (q : Fin 6) {v : Fin 3 → ExtOrd} (hm : Monotone v)
    (hv : ∀ i, SelfVis 1 (v i)) : Joint (label q v) :=
  ⟨fun _ => hv _, fun p => label_locality p q hm hv,
    fun i => ⟨q, label_dominated q hm (probe i)⟩⟩

/-- Every triple has a weakly sorted order; ties may be resolved in more than one way. -/
theorem exists_sorted_order (a : Fin 3 → ExtOrd) :
    ∃ q : Fin 6, Monotone (fun i => a (order q i)) := by
  have hs : ∃ q : Fin 6, a (order q 0) ≤ a (order q 1) ∧ a (order q 1) ≤ a (order q 2) := by
    rcases le_total (a 0) (a 1) with h01 | h10
    · rcases le_total (a 1) (a 2) with h12 | h21
      · exact ⟨0, h01, h12⟩
      · rcases le_total (a 0) (a 2) with h02 | h20
        · exact ⟨1, h02, h21⟩
        · exact ⟨4, h20, h01⟩
    · rcases le_total (a 0) (a 2) with h02 | h20
      · exact ⟨2, h10, h02⟩
      · rcases le_total (a 1) (a 2) with h12 | h21
        · exact ⟨3, h12, h20⟩
        · exact ⟨5, h21, h10⟩
  obtain ⟨q, h01, h12⟩ := hs
  have h02 := h01.trans h12
  refine ⟨q, ?_⟩
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp_all

/-- Three arbitrary visible proper values have a simultaneous section through
the entire fixed family, including bottom and literal top in any coordinate. -/
theorem exists_joint_section (a : Fin 3 → ExtOrd) (ha : ∀ i, SelfVis 1 (a i)) :
    ∃ p, Joint p ∧ ∀ i, p (probe i) = a i := by
  obtain ⟨q, hm⟩ := exists_sorted_order a
  refine ⟨label q (fun i => a (order q i)), label_joint q hm (fun i => ha _), ?_⟩
  intro i
  change a (order q (rank q (probe i))) = a i
  rw [rank_probe, order_position]

private theorem source_mono : Monotone (fun i : Fin 3 => source (i.val + 1)) := by
  intro i j hij
  apply ofOrd_le_ofOrd.mpr
  apply add_le_add_left
  exact (Ordinal.isNormal_mul_right Ordinal.omega0_pos).strictMono.monotone
    (by exact_mod_cast (show i.val + 1 ≤ j.val + 1 by omega))

/-- Every source row itself satisfies every other row's locality and probe
availability. This is mutual consistency of the nine-entry row layer. -/
theorem rows_joint (q : Fin 6) : Joint (row q) :=
  label_joint q source_mono (fun _ => source_visible _)

/-- A controller's diagonal shares its source with the last proper probe in its
order. Thus its label cannot exceed all the proper labels. -/
theorem Joint.controller_le_probe {p : Fin 9 → ExtOrd} (hp : Joint p) (c : Fin 6) :
    p (controller c) ≤ p (probe (order c 2)) := by
  obtain ⟨g, σ, _, _, _, _, _, he⟩ := hp.2.1 c
  have hrow : row c (controller c) = row c (probe (order c 2)) := by
    unfold row; rw [rank_diagonal, rank_at_order]
  have hc := he (controller c)
  have hd := he (probe (order c 2))
  dsimp only at hc hd
  rw [min_self, hrow, ← hd] at hc
  exact hc.le.trans (min_le_left _ _)

/-- Probe availability supplies a controller dominating the entire nine-entry
labelling, because every other controller is below its own last proper probe. -/
theorem Joint.exists_dominator {p : Fin 9 → ExtOrd} (hp : Joint p) :
    ∃ q, ∀ d, p d ≤ p (controller q) := by
  obtain ⟨i, hi⟩ := Finite.exists_max (fun i : Fin 3 => p (probe i))
  obtain ⟨q, hq⟩ := hp.2.2 i
  refine ⟨q, fun d => ?_⟩
  rcases inventory_exhaustive d with ⟨j, rfl⟩ | ⟨c, rfl⟩
  · exact (hi j).trans hq
  · exact (hp.controller_le_probe c).trans ((hi _).trans hq)

/-- A dominating controller determines every entry through one ordered list.
This is necessity from actual faithful localities, not assumed scalar laws. -/
theorem Joint.exists_shape {p : Fin 9 → ExtOrd} (hp : Joint p) :
    ∃ q v, Monotone v ∧ (∀ i, SelfVis 1 (v i)) ∧ p = label q v := by
  obtain ⟨q, hq⟩ := hp.exists_dominator
  obtain ⟨τ, _, hm, hr, _, _⟩ := exists_exact_capped_shifter
    (grade := fun _ : Fin 9 => 1) (c := controller q)
    (fun _ => le_refl 1) (hp.1 _) (hp.2.1 q)
  have hr' : ∀ d, τ (row q d) = p d := by
    intro d
    rw [hr, min_eq_left (hq d)]
  let v : Fin 3 → ExtOrd := fun i => p (probe (order q i))
  have hv : ∀ i, v i = τ (source (i.val + 1)) := by
    intro i
    dsimp only [v]
    rw [← hr' (probe (order q i))]
    unfold row
    rw [rank_at_order]
  refine ⟨q, v, ?_, fun i => hp.1 _, ?_⟩
  · intro i j hij
    rw [hv i, hv j]
    exact hm (source_mono hij)
  · funext d
    change p d = v (rank q d)
    rw [hv, ← hr' d]
    rfl

/-- The row layer is exactly the union of six ordered branches. No uniqueness
of the branch, and no logical extension-spectrum theorem, is asserted. -/
theorem joint_iff (p : Fin 9 → ExtOrd) : Joint p ↔
    ∃ q v, Monotone v ∧ (∀ i, SelfVis 1 (v i)) ∧ p = label q v := by
  constructor
  · exact Joint.exists_shape
  · rintro ⟨q, v, hm, hv, rfl⟩
    exact label_joint q hm hv

/-- The individually maximal proper-probe caps at `(⊥, ⊥, a)` are not a joint
section: the first and third controllers cannot both expose `a`. -/
theorem independent_caps_not_joint {a : ExtOrd} (ha : a ≠ ⊥) :
    ¬ Joint ![⊥, ⊥, a, a, ⊥, a, ⊥, ⊥, ⊥] := by
  intro hp
  obtain ⟨g, σ, _, _, _, _, _, he⟩ := hp.2.1 0
  have h0 := he (probe 0)
  have h2 := he (controller 2)
  change min ⊥ a = min (σ (source 1)) (g 1) at h0
  change min a a = min (σ (source 1)) (g 1) at h2
  rw [min_self, ← h0, min_eq_left bot_le] at h2
  exact ha h2

/-- Equal proper probes do not force equal auxiliary sections. Arbitrarily
choosing a new sorting convention can therefore lose existing capped data. -/
theorem distinct_tied_sections {a b : ExtOrd} (ha : SelfVis 1 a) (hb : SelfVis 1 b)
    (hab : a < b) : ∃ p q, Joint p ∧ Joint q ∧
      (∀ i, p (probe i) = q (probe i)) ∧ p ≠ q := by
  let v : Fin 3 → ExtOrd := ![a, a, b]
  have hm : Monotone v := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all [v, hab.le]
  have hv : ∀ i, SelfVis 1 (v i) := by
    intro i; fin_cases i <;> assumption
  refine ⟨label 0 v, label 2 v, label_joint 0 hm hv, label_joint 2 hm hv, ?_, ?_⟩
  · intro i; fin_cases i <;> rfl
  · intro he
    have hh := congrFun he (controller 0)
    change b = a at hh
    exact (ne_of_lt hab) hh.symm

end ControllerPrefixFamily
end VaughtConjecture.Knight

end

end _Consolidated_003
