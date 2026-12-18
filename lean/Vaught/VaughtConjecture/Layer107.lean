/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer034
public import VaughtConjecture.Layer039
public import VaughtConjecture.Layer041
public import VaughtConjecture.Layer090
public import VaughtConjecture.Layer100

/-!
# `VaughtConjecture.Layer107`

DAG-level consolidated bundle of 16 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.SeparatedSourceLayerCarrier
section _Consolidated_001

/-! # A source layer admitting retained proper owners at the same grade

Reuse the ordered sum inventory unchanged. Separation is the exact geometric
condition that a new full controller is not below an old owner. Proper scope
supplies it even when the old owner has the new controller's grade.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.SeparatedSourceLayerCarrier

open AmalgamationPlan Transform Value ExtOrd SourceLayerCarrier

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : Type*) [Fintype Q] (k : ℕ)
variable (hk : 0 < k) (hA : k ≤ A.card)

theorem separated_of_proper (hp : ∀ d : Cell D, D.scope d ≠ A) :
    ∀ d : Cell D, ¬ GradedLe (A, k) (D.cell d) := by
  intro d hd
  exact hp d (Finset.Subset.antisymm
    (D.isPlan.subset_of_mem (D.scope_mem_plan d)) hd.1)

variable (hseparated : ∀ d : Cell D, ¬ GradedLe (A, k) (D.cell d))

omit [Fintype Q] in
include hseparated in
theorem below_old (x : Cell D ⊕ Q) (c : Cell D)
    (h : GradedLe (index D Q k x) (D.cell c)) :
    ∃ d : D.below (D.cell c), x = .inl d.1 := by
  cases x with
  | inl d => exact ⟨⟨d, h⟩, rfl⟩
  | inr q => exact False.elim (hseparated c h)

noncomputable def ownerEquiv (c : Cell D) : D.below (D.cell c) ≃
    (scheme D Q k hk hA).below ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl c))) :=
  Equiv.ofBijective
    (fun d => ⟨toCell D Q k hk hA (.inl d.1), by
      simpa only [cell_toCell, index] using d.2⟩)
    ⟨by
      intro d e h
      exact Subtype.ext ((old_order D Q k hk hA).injective (congrArg Subtype.val h)), by
      intro e
      have he : GradedLe (index D Q k (toOcc D Q k hk hA e.1)) (D.cell c) := by
        simpa only [cell_eq, toOcc_toCell, index] using e.2
      obtain ⟨d, hd⟩ := below_old D Q k hseparated _ c he
      refine ⟨d, Subtype.ext ?_⟩
      change toCell D Q k hk hA (.inl d.1) = e.1
      rw [← hd, toCell_toOcc]⟩

theorem ownerEquiv_val (c : Cell D) (d : D.below (D.cell c)) :
    (ownerEquiv D Q k hk hA hseparated c d).1 = toCell D Q k hk hA (.inl d.1) := rfl

include hseparated in
theorem old_not_full (d : Cell D) :
    (scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl d)) ≠ (A, k) := by
  rw [cell_toCell]
  exact fun he => hseparated d (he.symm ▸ GradedLe.refl (A, k))

theorem old_occurrence (d : Cell (scheme D Q k hk hA))
    (hd : (scheme D Q k hk hA).cell d ≠ (A, k)) :
    ∃ x : Cell D, d = toCell D Q k hk hA (.inl x) := by
  cases he : toOcc D Q k hk hA d with
  | inl x => exact ⟨x, by rw [← he, toCell_toOcc]⟩
  | inr q => exact False.elim (hd (by rw [cell_eq, he]; rfl))

noncomputable def controller (q : Q) :
    SourcePrefixLayer.Controller (scheme D Q k hk hA) k :=
  ⟨toCell D Q k hk hA (.inr q), cell_toCell D Q k hk hA (.inr q)⟩

noncomputable def controllerEquiv : Q ≃ SourcePrefixLayer.Controller (scheme D Q k hk hA) k :=
  Equiv.ofBijective (controller D Q k hk hA) ⟨by
    intro p q hpq
    exact Sum.inr.inj ((enumeration D Q k hk hA).injective (congrArg Subtype.val hpq)), by
    intro c
    have hc := c.2
    rw [cell_eq] at hc
    cases he : toOcc D Q k hk hA c.1 with
    | inl d =>
      rw [he] at hc
      exact False.elim (hseparated d (hc.symm ▸ GradedLe.refl (A, k)))
    | inr q =>
      refine ⟨q, Subtype.ext ?_⟩
      change toCell D Q k hk hA (.inr q) = c.1
      rw [← he, toCell_toOcc]⟩

variable (sem : Semantics D)

noncomputable def oldTable : (Cell D ⊕ Q) → (Cell D ⊕ Q) → ExtOrd
  | .inl c, .inl d => AmalgamatedBoundaryRows.total sem c d
  | _, _ => ⊥

omit [Fintype Q] in
include hseparated in
theorem oldTable_visible (c d : Cell D ⊕ Q) (h : GradedLe (index D Q k d) (index D Q k c)) :
    SelfVis (index D Q k d).2 (oldTable D Q sem c d) := by
  cases c with
  | inl c =>
    obtain ⟨e, rfl⟩ := below_old D Q k hseparated d c h
    change SelfVis (D.grade e.1) (AmalgamatedBoundaryRows.total sem c e.1)
    rw [AmalgamatedBoundaryRows.total_below]
    exact (sem.orderly c e).symm
  | inr q => cases d <;> exact selfVis_bot _

noncomputable def base : Semantics (scheme D Q k hk hA) where
  E c d := oldTable D Q sem (toOcc D Q k hk hA c) (toOcc D Q k hk hA d.1)
  orderly c d := by
    have h : GradedLe (index D Q k (toOcc D Q k hk hA d.1))
        (index D Q k (toOcc D Q k hk hA c)) := by
      simpa only [← cell_eq] using d.2
    have hv := oldTable_visible D Q k hseparated sem _ _ h
    change oldTable D Q sem (toOcc D Q k hk hA c) (toOcc D Q k hk hA d.1) =
      extVisibilityReplace (oldTable D Q sem (toOcc D Q k hk hA c) (toOcc D Q k hk hA d.1))
        ((scheme D Q k hk hA).cell d.1).2 ((scheme D Q k hk hA).cell d.1).2
    simpa only [cell_eq] using hv.symm

theorem base_old (c : Cell D) (d : D.below (D.cell c)) :
    (base D Q k hk hA hseparated sem).E (toCell D Q k hk hA (.inl c))
      (ownerEquiv D Q k hk hA hseparated c d) = sem.E c d := by
  change oldTable D Q sem (toOcc D Q k hk hA (toCell D Q k hk hA (.inl c)))
    (toOcc D Q k hk hA (ownerEquiv D Q k hk hA hseparated c d).1) = _
  rw [ownerEquiv_val, toOcc_toCell, toOcc_toCell]
  exact AmalgamatedBoundaryRows.total_below sem c d

theorem base_respects_iff (c : Cell D)
    (p : (scheme D Q k hk hA).below
      ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl c))) → ExtOrd) :
    RespectsSemanticsBelow (base D Q k hk hA hseparated sem) _ p ↔
      RespectsSemanticsBelow sem (D.cell c) (p ∘ ownerEquiv D Q k hk hA hseparated c) := by
  have h := respects_iff_of_equiv (sem' := sem) (sem := base D Q k hk hA hseparated sem)
    (ownerEquiv D Q k hk hA hseparated c)
    (fun d => (congrArg Prod.snd (cell_toCell D Q k hk hA (.inl d.1))).symm)
    (fun d e => ?_) (fun b d hd => ?_) (p ∘ ownerEquiv D Q k hk hA hseparated c)
  · have he : (p ∘ ownerEquiv D Q k hk hA hseparated c) ∘
        (ownerEquiv D Q k hk hA hseparated c).symm = p := by
      funext d; simp only [Function.comp_apply, Equiv.apply_symm_apply]
    rw [he] at h
    exact h.symm
  · change D.scope d.1 ⊆ D.scope e.1 ↔
      ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl d.1))).1 ⊆
      ((scheme D Q k hk hA).cell (toCell D Q k hk hA (.inl e.1))).1
    rw [cell_toCell, cell_toCell]
    rfl
  · exact (base_old D Q k hk hA hseparated sem b.1 d).symm
end VaughtConjecture.Knight.SeparatedSourceLayerCarrier

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.HighLayerBountiful
section _Consolidated_002

/-! # Bountifulness survives a strictly higher full-scope layer

Only literal old rows and old bountifulness are required. A proper prescription
has no new-grade occurrences: lift below the old grade ceiling, then paste the
new upper tail at the original permitted cap. This does not cover prescribed
proper owners of the new grade, nor force positive upper continuation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HighLayerBountiful
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan SourceLayerCarrier
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : Type*) [Fintype Q] (l : ℕ) (hl : 0 < l) (hlA : l ≤ A.card)

abbrev old (d : Cell D) := toCell D Q l hl hlA (.inl d)

/-- Exact domains whenever the new index is absent: proper scopes and low
full-scope cuts are handled by the same equivalence. -/
def equiv (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, l) J) :
    D.below J ≃ (scheme D Q l hl hlA).below J :=
  Equiv.ofBijective (fun d => ⟨old D Q l hl hlA d.1, by
    simpa only [old, cell_toCell, index] using d.2⟩) ⟨by
      intro d e h
      exact Subtype.ext ((old_order D Q l hl hlA).injective (congrArg Subtype.val h)), by
      intro d
      cases he : toOcc D Q l hl hlA d.1 with
      | inl c =>
        have hc : GradedLe (D.cell c) J := by
          simpa only [cell_eq, he, index] using d.2
        refine ⟨⟨c, hc⟩, Subtype.ext ?_⟩
        change toCell D Q l hl hlA (.inl c) = d.1
        rw [← he, toCell_toOcc]
      | inr q => exact False.elim (hJ (by
          simpa only [cell_eq, he, index] using d.2))⟩

theorem equiv_cell (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, l) J) (d : D.below J) :
    (scheme D Q l hl hlA).cell (equiv D Q l hl hlA J hJ d).1 = D.cell d.1 :=
  cell_toCell _ _ _ _ _ (.inl d.1)

variable (K : ℕ) (hK : ∀ d : Cell D, D.grade d ≤ K) (hKl : K < l)

include hK hKl in
theorem separated (d : Cell D) : ¬ GradedLe (A, l) (D.cell d) :=
  fun h => (not_le_of_gt hKl) (h.2.trans (hK d))

variable (sem : Semantics D) (out : Semantics (scheme D Q l hl hlA))
variable (hrow : ∀ (c : Cell D) (d : D.below (D.cell c)),
  out.E (old D Q l hl hlA c)
    (SeparatedSourceLayerCarrier.ownerEquiv D Q l hl hlA (separated D l K hK hKl) c d) =
    sem.E c d)

include hrow in
theorem respects_iff (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, l) J)
    (p : D.below J → ExtOrd) :
    RespectsSemanticsBelow sem J p ↔
      RespectsSemanticsBelow out J (p ∘ (equiv D Q l hl hlA J hJ).symm) := by
  apply respects_iff_of_equiv (equiv D Q l hl hlA J hJ)
    (fun d => (congrArg Prod.snd (equiv_cell D Q l hl hlA J hJ d)).symm)
    (fun d e => ?_) (fun b d _ => ?_) p
  · simp only [CellScheme.scope, equiv_cell]
  · exact (hrow b.1 d).symm

include hrow in
theorem pullback_respects {J : Finset ι × ℕ} (hJ : ¬ GradedLe (A, l) J)
    {q : (scheme D Q l hl hlA).below J → ExtOrd}
    (hq : RespectsSemanticsBelow out J q) :
    RespectsSemanticsBelow sem J (q ∘ equiv D Q l hl hlA J hJ) := by
  apply (respects_iff D Q l hl hlA K hK hKl sem out hrow J hJ _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hq

include hrow in
theorem transport_lift {I J : Finset ι × ℕ} (h : GradedLe I J)
    (hJ : ¬ GradedLe (A, l) J) (hb : CappedLift sem h) : CappedLift out h := by
  intro p q γ hp hq hγ hag
  have hI : ¬ GradedLe (A, l) I := fun hI => hJ (hI.trans h)
  let eI := equiv D Q l hl hlA I hI
  let eJ := equiv D Q l hl hlA J hJ
  have hm (d : D.below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  obtain ⟨r, hr, hcap, hread⟩ := hb (p ∘ eI) (q ∘ eJ) γ
    (pullback_respects D Q l hl hlA K hK hKl sem out hrow hI hp)
    (pullback_respects D Q l hl hlA K hK hKl sem out hrow hJ hq) hγ
    (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm,
    (respects_iff D Q l hl hlA K hK hKl sem out hrow J hJ r).mp hr, fun d => ?_, fun d => ?_⟩
  · simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (eJ.symm d)
  · have hd : eJ.symm (CellScheme.below.mono h d) =
        CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, hd, hread]
    exact congrArg p (eI.apply_symm_apply d)

end
end VaughtConjecture.Knight.HighLayerBountiful

namespace VaughtConjecture.Knight
open Transform Value ExtOrd CoatomBoundaryExtension

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

/-- Proper-to-full lifting above an effective prescribed grade ceiling.
The lower lift is an actual already-proved clause, not a new-output completion
assumption. Every old prescribed value, including top, remains literal. -/
theorem cappedLift_of_prescribed_grade_bound {C B : Finset ι} {i n : ℕ}
    (hCB : C ⊆ B) (hin : i ≤ n)
    (hbound : ∀ d : D.below (C, n), D.grade d.1 ≤ i)
    (hlower : CappedLift sem (show GradedLe (C, i) (B, i) from ⟨hCB, le_rfl⟩)) :
    CappedLift sem (show GradedLe (C, n) (B, n) from ⟨hCB, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let hCi : GradedLe (C, i) (C, n) := ⟨Finset.Subset.refl _, hin⟩
  let hBi : GradedLe (B, i) (B, n) := ⟨Finset.Subset.refl _, hin⟩
  let hlow : GradedLe (C, i) (B, i) := ⟨hCB, le_rfl⟩
  obtain ⟨u, hu, hucap, huread⟩ := hlower
    (p ∘ CellScheme.below.mono hCi) (q ∘ CellScheme.below.mono hBi) γ
    (hp.mono hCi) (hq.mono hBi) (hγ.mono hin) (fun d => hag (CellScheme.below.mono hCi d))
  obtain ⟨r, hr, hcap, hread⟩ := bountiful_same_scope sem hBi u q γ hu hq hγ
    (fun d => (hucap d).symm)
  refine ⟨r, hr, hcap, fun d => ?_⟩
  let e : D.below (C, i) := ⟨d.1, d.2.1, hbound d⟩
  exact (hread (CellScheme.below.mono hlow e)).trans (huread e)

end VaughtConjecture.Knight

namespace VaughtConjecture.Knight.HighLayerBountiful
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan SourceLayerCarrier
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : Type*) [Fintype Q] (l : ℕ) (hl : 0 < l) (hlA : l ≤ A.card)
variable (K : ℕ) (hK : ∀ d : Cell D, D.grade d ≤ K) (hKl : K < l)
variable (sem : Semantics D) (out : Semantics (scheme D Q l hl hlA))
variable (hrow : ∀ (c : Cell D) (d : D.below (D.cell c)),
  out.E (old D Q l hl hlA c)
    (SeparatedSourceLayerCarrier.ownerEquiv D Q l hl hlA (separated D l K hK hKl) c d) =
    sem.E c d)

include hrow in
/-- No condition on the new source profiles is needed for this lifting
reduction: their consistency is a separate construction theorem. -/
theorem bountiful (hpos : 0 < K) (hb : sem.IsBountiful) : out.IsBountiful := by
  have hmax (d : Cell (scheme D Q l hl hlA)) : (scheme D Q l hl hlA).grade d ≤ l := by
    rw [CellScheme.grade, cell_eq]
    cases toOcc D Q l hl hlA d with
    | inl x => exact (hK x).trans hKl.le
    | inr q => exact le_rfl
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade hmax hl
  intro C B n hC hB hn hCB
  change (C, n) ∈ Plan.gradedPlan D.plan at hC
  change (B, n) ∈ Plan.gradedPlan D.plan at hB
  by_cases hnew : GradedLe (A, l) (B, n)
  · have hBA : B = A := Finset.Subset.antisymm
      (D.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hB).1) hnew.1
    have hnl : n = l := le_antisymm hn hnew.2
    subst B; subst n
    by_cases hCA : C = A
    · subst C; exact lift_refl
    have hproper : ¬ A ⊆ C := fun hAC => hCA (Finset.Subset.antisymm hCB hAC)
    apply cappedLift_of_prescribed_grade_bound hCB hKl.le
    · intro d
      obtain ⟨c, hc⟩ := (equiv D Q l hl hlA (C, l) (fun h => hproper h.1)).surjective d
      rw [← hc]
      change ((scheme D Q l hl hlA).cell _).2 ≤ K
      rw [equiv_cell]
      exact hK c.1
    · apply transport_lift D Q l hl hlA K hK hKl sem out hrow
        (I := (C, K)) (J := (A, K)) ⟨hCB, le_rfl⟩
        (fun h => (not_le_of_gt hKl) h.2)
      apply lift_of_bountiful hb
      · exact Plan.mem_gradedPlan.mpr
          ⟨(Plan.mem_gradedPlan.mp hC).1, hpos, hKl.le.trans (Plan.mem_gradedPlan.mp hC).2.2⟩
      · exact Plan.mem_gradedPlan.mpr
          ⟨(Plan.mem_gradedPlan.mp hB).1, hpos, hKl.le.trans hlA⟩
  · exact transport_lift D Q l hl hlA K hK hKl sem out hrow
      (I := (C, n)) (J := (B, n)) ⟨hCB, le_rfl⟩ hnew
      (lift_of_bountiful hb hC hB ⟨hCB, le_rfl⟩)

end
end VaughtConjecture.Knight.HighLayerBountiful

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.HighLayerSections
section _Consolidated_003

/-! # Literal section supply with a zero high tail

This construction accepts arbitrary lawful old values, including literal top.
It requires neither positive continuation nor a supported canonical encoding.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.HighLayerBountiful
open Transform Value ExtOrd CoatomBoundaryExtension SourceLayerCarrier GradeTailRestoration
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : Type*) [Fintype Q] (l : ℕ) (hl : 0 < l) (hlA : l ≤ A.card)
variable (K : ℕ) (hK : ∀ d : Cell D, D.grade d ≤ K) (hKl : K < l)
variable (sem : Semantics D) (out : Semantics (scheme D Q l hl hlA))
variable (hrow : ∀ (c : Cell D) (d : D.below (D.cell c)),
  out.E (old D Q l hl hlA c)
    (SeparatedSourceLayerCarrier.ownerEquiv D Q l hl hlA (separated D l K hK hKl) c d) =
    sem.E c d)

include hrow in
theorem exists_zero_tail {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    ∃ r : Cell (scheme D Q l hl hlA) → ExtOrd,
      RespectsSemantics out r ∧
      (∀ d, r (old D Q l hl hlA d) = p d) ∧
      ∀ q : Q, r (SourceLayerCarrier.controller D Q l hl hlA q).1 = ⊥ := by
  let e := equiv D Q l hl hlA (A, K) (fun h => (not_le_of_gt hKl) h.2)
  let v : (scheme D Q l hl hlA).below (A, K) → ExtOrd := fun d => p (e.symm d).1
  have hv : RespectsSemanticsBelow out (A, K) v :=
    (respects_iff D Q l hl hlA K hK hKl sem out hrow (A, K)
      (fun h => (not_le_of_gt hKl) h.2) _).mp (hp.toBelow _)
  let u : (scheme D Q l hl hlA).below (A, l) → ExtOrd := fun _ => ⊥
  have hu : RespectsSemanticsBelow out (A, l) u :=
    (bottomSection out (A, l) (A, l)).left_lawful
  have hs : RespectsSemanticsBelow out (A, l) (splice u v) :=
    splice_respects hKl.le hu hv (M := ⊥) (fun _ _ => le_rfl)
      (fun _ => by simp only [u, min_bot_right])
  have hall (d : Cell (scheme D Q l hl hlA)) :
      GradedLe ((scheme D Q l hl hlA).cell d) (A, l) := by
    refine ⟨(scheme D Q l hl hlA).isPlan.subset_of_mem
      ((scheme D Q l hl hlA).scope_mem_plan d), ?_⟩
    rw [cell_eq]
    cases toOcc D Q l hl hlA d with
    | inl x => exact (hK x).trans hKl.le
    | inr q => exact le_rfl
  refine ⟨fun d => splice u v ⟨d, hall d⟩, hs.toRespects hall, ?_, ?_⟩
  · intro d
    have hd : (scheme D Q l hl hlA).grade (old D Q l hl hlA d) ≤ K := by
      simpa only [CellScheme.grade, old, cell_toCell, index] using hK d
    apply (splice_low u v ⟨old D Q l hl hlA d, hall _⟩ hd).trans
    let d₀ : D.below (A, K) := ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hK d⟩
    change p (e.symm (e d₀)).1 = p d
    rw [Equiv.symm_apply_apply]
  · intro q
    apply splice_high u v _
    change ¬ ((scheme D Q l hl hlA).cell
      (SourceLayerCarrier.controller D Q l hl hlA q).1).2 ≤ K
    rw [(SourceLayerCarrier.controller D Q l hl hlA q).2]
    exact not_le_of_gt hKl

end
end VaughtConjecture.Knight.HighLayerBountiful

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ProperBoundarySourceLayer
section _Consolidated_004

/-! # Common-prefix rows over a genuinely mixed proper boundary

The old inventory may contain active owners at the new grade. Every old
occurrence is a boundary coordinate, so the lower section is constructed by
literal readback, not supplied as a future completion. This installs the
full-grade layer; it does not fill missing indices of the support plan.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ProperBoundarySourceLayer

open Transform Value ExtOrd SourcePrefixRows
open SourceLayerCarrier

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (sem : Semantics D)
variable (Q : Type*) [Fintype Q] (k : ℕ) (hk : 0 < k) (hA : k ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (hgrade : ∀ d : Cell D, D.grade d ≤ k)

noncomputable abbrev carrier := SourceLayerCarrier.scheme D Q k hk hA

noncomputable abbrev old (d : Cell D) : Cell (carrier D Q k hk hA) :=
  toCell D Q k hk hA (.inl d)

noncomputable abbrev ownerEquiv (c : Cell D) :=
  SeparatedSourceLayerCarrier.ownerEquiv D Q k hk hA
    (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) c

noncomputable abbrev base : Semantics (carrier D Q k hk hA) :=
  SeparatedSourceLayerCarrier.base D Q k hk hA
    (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) sem

noncomputable def member (c : SourcePrefixLayer.Controller (carrier D Q k hk hA) k) : Q :=
  (SeparatedSourceLayerCarrier.controllerEquiv D Q k hk hA
    (SeparatedSourceLayerCarrier.separated_of_proper D k hproper)).symm c

theorem member_controller (q : Q) :
    member D Q k hk hA hproper (controller D Q k hk hA q) = q :=
  (SeparatedSourceLayerCarrier.controllerEquiv D Q k hk hA
    (SeparatedSourceLayerCarrier.separated_of_proper D k hproper)).symm_apply_apply q

noncomputable def lower (p : Q → Cell D → ExtOrd) (q : Q)
    (d : Cell (carrier D Q k hk hA)) : ExtOrd :=
  match toOcc D Q k hk hA d with
  | .inl x => p q x
  | .inr _ => ⊥

theorem lower_old (p : Q → Cell D → ExtOrd) (q : Q) (d : Cell D) :
    lower D Q k hk hA p q (old D Q k hk hA d) = p q d := by
  simp only [lower, old, toOcc_toCell]

variable (G : Finset ExtOrd) (C : ExtOrd)
variable (hbot : ⊥ ∈ G) (hC : C ∈ G) (hG : ∀ h ∈ G, h ≤ C)
variable (hvis : ∀ h ∈ G, SelfVis k h)
variable (p : Q → Cell D → ExtOrd)
variable (hp : ∀ q, RespectsSemantics sem (p q))
variable (hb : ∀ q d, p q d ≤ C)

noncomputable def data : SourcePrefixLayer.Data (carrier D Q k hk hA) k (Cell D) where
  base := base D sem Q k hk hA hproper
  max_grade d := by
    rw [CellScheme.grade, cell_eq]
    cases toOcc D Q k hk hA d with
    | inl x => exact hgrade x
    | inr q => exact le_rfl
  grid := G
  bot_mem := hbot
  ceiling := C
  ceiling_mem := hC
  grid_bound := hG
  grid_visible := hvis
  boundary c := p (member D Q k hk hA hproper c)
  lower c := lower D Q k hk hA p (member D Q k hk hA hproper c)
  lower_bound c d hd := by
    obtain ⟨x, rfl⟩ := old_occurrence D Q k hk hA d hd
    rw [lower_old]
    exact hb _ x
  lower_lawful c d hd := by
    obtain ⟨x, rfl⟩ := old_occurrence D Q k hk hA d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff D Q k hk hA
      (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) sem x _).mpr
    change RespectsSemanticsBelow sem (D.cell x)
      (fun d => lower D Q k hk hA p (member D Q k hk hA hproper c)
        (old D Q k hk hA d.1))
    simpa only [lower_old] using (hp (member D Q k hk hA hproper c)).toBelow (D.cell x)
  grid_agreement a b h _ hab d hd := by
    obtain ⟨x, rfl⟩ := old_occurrence D Q k hk hA d hd
    simpa only [lower_old] using hab x

noncomputable abbrev rows :=
  (data D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb).rows

noncomputable def sectionOf (q : Q) : Cell (carrier D Q k hk hA) → ExtOrd :=
  (data D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb).profile
    (controller D Q k hk hA q)

theorem section_old (q : Q) (d : Cell D) :
    sectionOf D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb q
      (old D Q k hk hA d) = p q d := by
  rw [sectionOf, SourcePrefixLayer.Data.profile_old _ _ (SeparatedSourceLayerCarrier.old_not_full
    D Q k hk hA (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) d)]
  change lower D Q k hk hA p
    (member D Q k hk hA hproper (controller D Q k hk hA q)) (old D Q k hk hA d) = _
  rw [member_controller, lower_old]

theorem section_lawful (q : Q) :
    RespectsSemantics (rows D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb)
      (sectionOf D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb q) :=
  SourcePrefixLayer.Data.profile_respects _ _

theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb).E
      (old D Q k hk hA c) (ownerEquiv D Q k hk hA hproper c d) = sem.E c d := by
  rw [SourcePrefixLayer.Data.row_old _ (SeparatedSourceLayerCarrier.old_not_full
    D Q k hk hA (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) c)]
  exact SeparatedSourceLayerCarrier.base_old D Q k hk hA
    (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) sem c d

theorem consistent (hs : sem.IsConsistent) :
    (rows D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb).IsConsistent := by
  apply SourcePrefixLayer.Data.consistent
  intro d hd
  obtain ⟨c, rfl⟩ := old_occurrence D Q k hk hA d hd
  apply (SeparatedSourceLayerCarrier.base_respects_iff D Q k hk hA
    (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) sem c _).mpr
  have he : (base D sem Q k hk hA hproper).E (old D Q k hk hA c) ∘
      ownerEquiv D Q k hk hA hproper c = sem.E c := by
    funext d
    exact SeparatedSourceLayerCarrier.base_old D Q k hk hA
      (SeparatedSourceLayerCarrier.separated_of_proper D k hproper) sem c d
  change RespectsSemanticsBelow sem (D.cell c)
    ((base D sem Q k hk hA hproper).E (old D Q k hk hA c) ∘
      ownerEquiv D Q k hk hA hproper c)
  rw [he]
  exact hs c

theorem section_prefix (a b : Q) {h : ExtOrd} (hh : h ∈ G)
    (hab : Agree (p a) (p b) h) :
    Agree (sectionOf D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb a)
      (sectionOf D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb b) h := by
  apply SourcePrefixLayer.Data.profile_prefix _ hh
  change Agree (p (member D Q k hk hA hproper (controller D Q k hk hA a)))
    (p (member D Q k hk hA hproper (controller D Q k hk hA b))) h
  simpa only [member_controller] using hab

theorem section_supported (q : Q) (d : Cell (carrier D Q k hk hA)) :
    Supported G k (p q)
      (sectionOf D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb q d) := by
  have hs := SourcePrefixLayer.Data.profile_supported
    (data D sem Q k hk hA hproper hgrade G C hbot hC hG hvis p hp hb)
    (fun c x hx => ?_) (controller D Q k hk hA q) d
  · change Supported G k (p (member D Q k hk hA hproper (controller D Q k hk hA q))) _ at hs
    simpa only [member_controller, sectionOf] using hs
  · obtain ⟨x, rfl⟩ := old_occurrence D Q k hk hA x hx
    exact Or.inr (Or.inr (Or.inl ⟨x, lower_old D Q k hk hA p _ x⟩))

end VaughtConjecture.Knight.ProperBoundarySourceLayer

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.PairedBoundarySections
section _Consolidated_005

/-! # Constructed paired-decoded sections of a proper boundary layer

The finite controller family, incoming normalization, rows, and selected decoded
sections are constructed from the actual boundary semantics. Retained owners may
have the new grade and arbitrary long source rows. The new rows alone are short.

This is one layer, with every old occurrence in its proper boundary. It supplies
the decoder-to-carrier step of Plan 29, not the induction adding all lower full
indices, arbitrary-ambient lifting, or coatom amalgamation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.PairedBoundarySections

open Transform Value ExtOrd SourcePrefixRows SharpWitnessComposition
open PairedSlotEncoding PairedSlotComparison

noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ)

/-- All lawful short coded profiles, not a chosen list of displays. Including
non-normalized coded profiles avoids needing idempotence for family membership. -/
def Profile := {p : Cell D → ExtOrd // RespectsSemantics sem p ∧
  (∀ d, p d ∈ ExtOrd.codedAlphabet (2 * Fintype.card (Cell D)) j) ∧ ∀ d, Short j (p d)}

instance : Fintype (Profile sem j) :=
  by
    unfold Profile
    refine Set.Finite.fintype (s := {p : Cell D → ExtOrd | RespectsSemantics sem p ∧
        (∀ d, p d ∈ ExtOrd.codedAlphabet (2 * Fintype.card (Cell D)) j) ∧ ∀ d, Short j (p d)}) ?_
    apply (codedLabellings_finite (Cell D) (2 * Fintype.card (Cell D)) j).subset
    intro p h
    exact h.2.1

theorem normalize_lawful (hg : ∀ d : Cell D, D.grade d ≤ j)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    RespectsSemantics sem (PairedSlotEncoding.normalize j p) := by
  have hr := FiniteOrbitEmbedding.map_respects (hp.toBelow (A, j))
    (fun d => hg d.1) (PairedSlotIncoming.encoder_witness j (values p))
    (PairedSlotIncoming.encoder_reflects_bottom j (values p))
  have hw := hr.toRespects
    (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩)
  change RespectsSemantics sem (fun d => PairedSlotIncoming.encoder j (values p) (p d)) at hw
  simpa only [PairedSlotIncoming.encoder_profile] using hw

def encode (hg : ∀ d : Cell D, D.grade d ≤ j)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤) :
    Profile sem j :=
  ⟨PairedSlotEncoding.normalize j p, normalize_lawful sem j hg hp,
    fun d => normalize_mem j p d (ht d), PairedSlotProfiles.normalize_short j p⟩

def ceiling : ExtOrd :=
  ofOrd (Ordinal.omega0 * (2 * Fintype.card (Cell D) + 1 : ℕ) + j)

theorem grid_bound {h : ExtOrd} (hh : h ∈ sourceGrid j (Fintype.card (Cell D))) :
    h ≤ ceiling (D := D) j := by
  classical
  rcases Finset.mem_insert.mp hh with rfl | hh
  · exact bot_le
  · obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hh
    have hb' : b ≤ 2 * Fintype.card (Cell D) + 1 := by
      have := Finset.mem_range.mp hb
      omega
    apply ofOrd_le_ofOrd.mpr
    gcongr

theorem grid_short {h : ExtOrd} (hh : h ∈ sourceGrid j (Fintype.card (Cell D))) :
    Short j h := by
  classical
  rcases Finset.mem_insert.mp hh with rfl | hh
  · exact Or.inl rfl
  · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hh
    exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_mul_add]⟩)

theorem profile_bound (q : Profile sem j) (d : Cell D) : q.val d ≤ ceiling (D := D) j := by
  rcases ExtOrd.mem_codedAlphabet_iff.mp (q.property.2.1 d) with hb | ⟨b, i, hb, hi, he⟩
  · rw [hb]; exact bot_le
  · have hij : i ≤ j := by
      rcases q.property.2.2 d with hz | hz | ⟨a, ha, haj⟩
      · exact (ofOrd_ne_bot _ (he.symm.trans hz)).elim
      · exact (ofOrd_ne_top _ (he.symm.trans hz)).elim
      · have ha' := ofOrd_inj.mp (he.symm.trans ha)
        simpa only [← ha', finitePart_mul_add] using haj
    rw [he]
    apply ofOrd_le_ofOrd.mpr
    have hb' := hb.trans (Nat.le_succ (2 * Fintype.card (Cell D)))
    gcongr

variable (hj : 0 < j) (hA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (hg : ∀ d : Cell D, D.grade d ≤ j)

abbrev scheme := ProperBoundarySourceLayer.carrier D (Profile sem j) j hj hA

abbrev old (d : Cell D) : Cell (scheme sem j hj hA) :=
  ProperBoundarySourceLayer.old D (Profile sem j) j hj hA d

abbrev data := ProperBoundarySourceLayer.data D sem (Profile sem j) j hj hA hproper hg
  (sourceGrid j (Fintype.card (Cell D))) (ceiling (D := D) j)
  (sourceGrid_bot _ _) (sourceGrid_endpoint le_rfl) (fun _ hh => grid_bound j hh)
  (fun _ hh => sourceGrid_visible hh) (fun q => q.val) (fun q => q.property.1)
  (profile_bound sem j)

abbrev rows : Semantics (scheme sem j hj hA) := (data sem j hj hA hproper hg).rows

abbrev ownerEquiv (c : Cell D) :=
  ProperBoundarySourceLayer.ownerEquiv D (Profile sem j) j hj hA hproper c

abbrev controller (q : Profile sem j) :=
  SourceLayerCarrier.controller D (Profile sem j) j hj hA q

abbrev source (q : Profile sem j) : Cell (scheme sem j hj hA) → ExtOrd :=
  (data sem j hj hA hproper hg).profile (controller sem j hj hA q)

theorem source_old (q : Profile sem j) (d : Cell D) :
    source sem j hj hA hproper hg q (old sem j hj hA d) = q.val d :=
  ProperBoundarySourceLayer.section_old D sem (Profile sem j) j hj hA hproper hg
    _ _ _ _ _ _ _ _ _ q d

theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem j hj hA hproper hg).E (old sem j hj hA c)
      (ownerEquiv sem j hj hA hproper c d) = sem.E c d :=
  ProperBoundarySourceLayer.inherited_row D sem (Profile sem j) j hj hA hproper hg
    _ _ _ _ _ _ _ _ _ c d

theorem consistent (hs : sem.IsConsistent) :
    (rows sem j hj hA hproper hg).IsConsistent :=
  ProperBoundarySourceLayer.consistent D sem (Profile sem j) j hj hA hproper hg
    _ _ _ _ _ _ _ _ _ hs

theorem source_agreement (p q : Profile sem j) :
    Agree (source sem j hj hA hproper hg p) (source sem j hj hA hproper hg q)
      (cut (sourceGrid j (Fintype.card (Cell D))) p.val q.val) := by
  apply ProperBoundarySourceLayer.section_prefix D sem (Profile sem j) j hj hA hproper hg
    _ _ _ _ _ _ _ _ _ p q
    (cut_mem (sourceGrid_bot _ _) _ _) (agree_cut (sourceGrid_bot _ _) _ _)

theorem full_source_short (c : Cell (scheme sem j hj hA))
    (hc : (scheme sem j hj hA).scope c = A)
    (d : (scheme sem j hj hA).below ((scheme sem j hj hA).cell c)) :
    Short ((scheme sem j hj hA).grade c) ((rows sem j hj hA hproper hg).E c d) := by
  apply (data sem j hj hA hproper hg).full_source_short
    (fun _ hh => grid_short j hh) _ _ c hc d
  · intro q x hx
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j) j hj hA x hx
    change Short j (ProperBoundarySourceLayer.lower D (Profile sem j) j hj hA
      (fun q => q.val) _ (old sem j hj hA y))
    rw [ProperBoundarySourceLayer.lower_old]
    exact (ProperBoundarySourceLayer.member D (Profile sem j) j hj hA hproper q).property.2.2 y
  · intro x hs hx
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j) j hj hA x hx
    exact (hproper y (by simpa only [CellScheme.scope, SourceLayerCarrier.cell_toCell,
      SourceLayerCarrier.index] using hs)).elim

variable {G : Finset ExtOrd} {C : ExtOrd}

/-- A selected whole section, with no whole-section or decoder-comparison input. -/
def sectionOf {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    (G : Finset ExtOrd) (C : ExtOrd) (d : Cell (scheme sem j hj hA)) : ExtOrd :=
  PairedSlotDecoder.decode j (values p) G C
    (source sem j hj hA hproper hg (encode sem j hg hp ht) d)

theorem section_old {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (d : Cell D) :
    sectionOf sem j hj hA hproper hg hp ht G C (old sem j hj hA d) = p d := by
  rw [sectionOf, source_old]
  exact PairedSlotDecoder.decode_normalize hG hC ht d

theorem section_bound {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hC : SelfVis j C) (hb : ∀ d, p d ≤ C)
    (d : Cell (scheme sem j hj hA)) :
    sectionOf sem j hj hA hproper hg hp ht G C d ≤ C := by
  apply PairedSlotDecoder.decode_le hC
  intro a ha
  obtain ⟨x, hx⟩ := mem_values.mp ha
  simpa only [hx] using hb x

/-- Proper owners use the literal input's locality, not composition through
their possibly long source rows. New owners use short-source composition. -/
theorem section_lawful {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) :
    RespectsSemantics (rows sem j hj hA hproper hg)
      (sectionOf sem j hj hA hproper hg hp ht G C) := by
  apply (data sem j hj hA hproper hg).decoded_respects
    (controller sem j hj hA (encode sem j hg hp ht)) le_rfl
    (PairedSlotDecoder.decode_witness hG hC) _ (full_source_short sem j hj hA hproper hg)
  intro c hc
  have hc' : (scheme sem j hj hA).cell c ≠ (A, j) :=
    fun he => hc (congrArg Prod.fst he)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j) j hj hA c hc'
  apply (SeparatedSourceLayerCarrier.base_respects_iff D (Profile sem j) j hj hA
    (SeparatedSourceLayerCarrier.separated_of_proper D j hproper) sem x _).mpr
  change RespectsSemanticsBelow sem (D.cell x) (fun d =>
    PairedSlotDecoder.decode j (values p) G C
      (ProperBoundarySourceLayer.lower D (Profile sem j) j hj hA (fun q => q.val)
        (ProperBoundarySourceLayer.member D (Profile sem j) j hj hA hproper
          (controller sem j hj hA (encode sem j hg hp ht))) (old sem j hj hA d.1)))
  simp only [controller, ProperBoundarySourceLayer.member_controller,
    ProperBoundarySourceLayer.lower_old]
  change RespectsSemanticsBelow sem (D.cell x)
    (fun d => PairedSlotDecoder.decode j (values p) G C (PairedSlotEncoding.normalize j p d.1))
  simpa only [PairedSlotDecoder.decode_normalize hG hC ht] using hp.toBelow (D.cell x)

theorem section_diagonal {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hC : SelfVis j C) (hb : ∀ d, p d ≤ C) :
    sectionOf sem j hj hA hproper hg hp ht G C
      (controller sem j hj hA (encode sem j hg hp ht)).1 = C := by
  unfold sectionOf source
  rw [SourcePrefixLayer.Data.profile_diagonal]
  exact decode_reserved_ceiling hC hb

theorem section_supported {K : ℕ} (hjK : j ≤ K) (hC : C ∈ G)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    (d : Cell (scheme sem j hj hA)) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
      (sectionOf sem j hj hA hproper hg hp ht G C d) :=
  PairedSlotDecoder.decode_supported hjK hC _

/-- The paired comparison includes unused gaps. It yields agreement of every
actual output coordinate, not only of the old boundary or selected diagonal. -/
theorem section_agreement {p q : Cell D → ExtOrd}
    (hp : RespectsSemantics sem p) (hq : RespectsSemantics sem q)
    (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)
    {C' h : ExtOrd} (hG : ∀ z ∈ G, SelfVis j z)
    (hC : SelfVis j C) (hC' : SelfVis j C') (hh : h ∈ G)
    (hhC : h ≤ C) (hhC' : h ≤ C') (hag : Agree p q h) :
    Agree (sectionOf sem j hj hA hproper hg hp htp G C)
      (sectionOf sem j hj hA hproper hg hq htq G C') h := by
  obtain ⟨heG, _, heAgree, hpReach, hqReach, hcompare⟩ :=
    largestCommonCut_spec hG hC hC' hh hhC hhC' htp htq hag
  have hs : Agree (source sem j hj hA hproper hg (encode sem j hg hp htp))
      (source sem j hj hA hproper hg (encode sem j hg hq htq)) (largestCommonCut j p q) :=
    ProperBoundarySourceLayer.section_prefix D sem (Profile sem j) j hj hA
      hproper hg _ _ _ _ _ _ _ _ _ (encode sem j hg hp htp) (encode sem j hg hq htq)
      heG heAgree
  exact hs.decode (PairedSlotDecoder.decode_witness hG hC).mono
    (PairedSlotDecoder.decode_witness hG hC').mono hpReach hqReach
    (fun d _ => hcompare _)

/-- A producer with the full grade/ceiling parameters of the coupled operator.
Properness follows from the finite ceiling; no coded whole section is supplied.
This still adds only one full-scope layer to a proper boundary. -/
theorem exists_supported_section {K : ℕ} (hjK : j ≤ K)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (hG : ∀ z ∈ G, SelfVis K z) (hCG : C ∈ G) (hCt : C ≠ ⊤)
    (hb : ∀ d, p d ≤ C) :
    ∃ r : Cell (scheme sem j hj hA) → ExtOrd,
      RespectsSemantics (rows sem j hj hA hproper hg) r ∧
      (∀ d, r (old sem j hj hA d) = p d) ∧
      (∀ d, r d ≤ C) ∧
      (∀ d, OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (r d)) := by
  have ht : ∀ d, p d ≠ ⊤ := by
    intro d hd
    exact hCt (top_le_iff.mp (hd ▸ hb d))
  have hv : ∀ z ∈ G, SelfVis j z := fun z hz => selfVis_mono (hG z hz) hjK
  exact ⟨sectionOf sem j hj hA hproper hg hp ht G C,
    section_lawful sem j hj hA hproper hg hp ht hv (hv C hCG),
    section_old sem j hj hA hproper hg hp ht hv (hv C hCG),
    section_bound sem j hj hA hproper hg hp ht (hv C hCG) hb,
    section_supported sem j hj hA hproper hg hjK hCG hp ht⟩

/-- Relative supply for two *constructed* sections. The ambient here is produced
from a second lawful boundary input; it is not an arbitrary ambient on the new
carrier. A retained owner above `h` remains literal, and every auxiliary capped
reading agrees with the constructed ambient at the original `h`. -/
theorem exists_agreeing_sections {p q : Cell D → ExtOrd}
    (hp : RespectsSemantics sem p) (hq : RespectsSemantics sem q)
    (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)
    {C' h : ExtOrd} (hG : ∀ z ∈ G, SelfVis j z)
    (hC : SelfVis j C) (hC' : SelfVis j C') (hh : h ∈ G)
    (hhC : h ≤ C) (hhC' : h ≤ C') (hag : Agree p q h) :
    ∃ r s : Cell (scheme sem j hj hA) → ExtOrd,
      RespectsSemantics (rows sem j hj hA hproper hg) r ∧
      RespectsSemantics (rows sem j hj hA hproper hg) s ∧
      (∀ d, r (old sem j hj hA d) = p d) ∧
      (∀ d, s (old sem j hj hA d) = q d) ∧ Agree r s h :=
  ⟨sectionOf sem j hj hA hproper hg hp htp G C,
    sectionOf sem j hj hA hproper hg hq htq G C',
    section_lawful sem j hj hA hproper hg hp htp hG hC,
    section_lawful sem j hj hA hproper hg hq htq hG hC',
    section_old sem j hj hA hproper hg hp htp hG hC,
    section_old sem j hj hA hproper hg hq htq hG hC',
    section_agreement sem j hj hA hproper hg hp hq htp htq hG hC hC' hh hhC hhC' hag⟩

/-- Join the actual two-face boundary, then construct its section on the new
layer. The whole boundary's lawfulness is proved by gluing, not assumed. -/
theorem exists_over_faces {U V : Finset ι × ℕ}
    (a : CoatomBoundaryExtension.Section sem U V)
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    {K : ℕ} (hjK : j ≤ K) (hG : ∀ z ∈ G, SelfVis K z)
    (hCG : C ∈ G) (hCt : C ≠ ⊤)
    (hbU : ∀ d, a.onLeft d ≤ C) (hbV : ∀ d, a.onRight d ≤ C) :
    ∃ r : Cell (scheme sem j hj hA) → ExtOrd,
      RespectsSemantics (rows sem j hj hA hproper hg) r ∧
      (∀ d : D.below U, r (old sem j hj hA d.1) = a.onLeft d) ∧
      (∀ d : D.below V, r (old sem j hj hA d.1) = a.onRight d) ∧
      (∀ d, r d ≤ C) ∧
      (∀ d, OrbitPrefixSupport.Supported K (G : Set ExtOrd) (a.whole hcover) (r d)) := by
  have hb : ∀ d, a.whole hcover d ≤ C := by
    intro d
    rcases hcover d with hd | hd
    · rw [a.whole_left hcover ⟨d, hd⟩]
      exact hbU ⟨d, hd⟩
    · rw [a.whole_right hcover ⟨d, hd⟩]
      exact hbV ⟨d, hd⟩
  obtain ⟨r, hr, hread, hbound, hsupp⟩ :=
    exists_supported_section sem j hj hA hproper hg hjK
      (a.whole_respects hcover) hG hCG hCt hb
  exact ⟨r, hr, fun d => (hread d.1).trans (a.whole_left hcover d),
    fun d => (hread d.1).trans (a.whole_right hcover d), hbound, hsupp⟩

end
end VaughtConjecture.Knight.PairedBoundarySections

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GradeCutBoundary
section _Consolidated_006

/-! # Exact ordered grade cuts of the retained boundary

Grade restriction filters actual occurrences, not source values. Every lower
domain at a retained grade is unchanged, including all availability witnesses.
The point plan is retained; completeness at grades above the cut is not asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GradeCutBoundary

open Transform Value ExtOrd
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (j : ℕ)

def inventory : Finset (Cell D) := Finset.univ.filter (fun d => D.grade d ≤ j)

def scheme : CellScheme A where
  plan := D.plan
  isPlan := D.isPlan
  card := (inventory D j).card
  cell c := D.cell ((inventory D j).orderEmbOfFin rfl c)
  cell_mem _c := D.cell_mem _

def toCell : Cell (scheme D j) ↪o Cell D := (inventory D j).orderEmbOfFin rfl

theorem cell_eq (d : Cell (scheme D j)) : (scheme D j).cell d = D.cell (toCell D j d) := rfl

theorem grade_bound (d : Cell (scheme D j)) : D.grade (toCell D j d) ≤ j :=
  (Finset.mem_filter.mp ((inventory D j).orderEmbOfFin_mem rfl d)).2

theorem exhaustive {d : Cell D} (hd : D.grade d ≤ j) : ∃ c, toCell D j c = d := by
  have hm : d ∈ Set.range ((inventory D j).orderEmbOfFin (k := (inventory D j).card) rfl) := by
    rw [Finset.range_orderEmbOfFin]
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩
  exact hm

def fromCell (d : Cell D) (hd : D.grade d ≤ j) : Cell (scheme D j) :=
  (exhaustive D j hd).choose

theorem to_from (d : Cell D) (hd : D.grade d ≤ j) :
    toCell D j (fromCell D j d hd) = d := (exhaustive D j hd).choose_spec

theorem from_to (d : Cell (scheme D j)) :
    fromCell D j (toCell D j d) (grade_bound D j d) = d :=
  (toCell D j).injective (to_from D j _ _)

def belowEquiv (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j) :
    (scheme D j).below BJ ≃ D.below BJ :=
  Equiv.ofBijective (fun d => ⟨toCell D j d.1, d.2⟩) ⟨by
    intro a b hab
    have he : toCell D j a.1 = toCell D j b.1 :=
      congrArg (fun z : D.below BJ => z.1) hab
    exact Subtype.ext ((toCell D j).injective he), by
    intro d
    obtain ⟨c, hc⟩ := exhaustive D j (d.2.2.trans hBJ)
    refine ⟨⟨c, ?_⟩, Subtype.ext hc⟩
    simpa only [cell_eq, hc] using d.2⟩

theorem belowEquiv_val (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j)
    (d : (scheme D j).below BJ) : (belowEquiv D j BJ hBJ d).1 = toCell D j d.1 := rfl

variable (sem : Semantics D)

def rows : Semantics (scheme D j) where
  E c d := sem.E (toCell D j c) (belowEquiv D j ((scheme D j).cell c) (grade_bound D j c) d)
  orderly c _d := sem.orderly (toCell D j c) _

theorem row_read (c : Cell (scheme D j)) (d : (scheme D j).below ((scheme D j).cell c)) :
    (rows D j sem).E c d =
      sem.E (toCell D j c) (belowEquiv D j ((scheme D j).cell c) (grade_bound D j c) d) := rfl

theorem respects_iff (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j)
    (p : (scheme D j).below BJ → ExtOrd) :
    RespectsSemanticsBelow (rows D j sem) BJ p ↔
      RespectsSemanticsBelow sem BJ (p ∘ (belowEquiv D j BJ hBJ).symm) :=
  respects_iff_of_equiv (belowEquiv D j BJ hBJ) (fun _ => rfl) (fun _ _ => Iff.rfl)
    (fun _ _ _ => rfl) p

theorem pullback_respects {BJ : Finset ι × ℕ} (hBJ : BJ.2 ≤ j)
    {p : D.below BJ → ExtOrd} (hp : RespectsSemanticsBelow sem BJ p) :
    RespectsSemanticsBelow (rows D j sem) BJ (p ∘ belowEquiv D j BJ hBJ) := by
  apply (respects_iff D j sem BJ hBJ _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hp

theorem restrict_respects {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    RespectsSemantics (rows D j sem) (fun d => p (toCell D j d)) := by
  have hr := pullback_respects D j sem le_rfl (hp.toBelow (A, j))
  exact hr.toRespects (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _), grade_bound D j d⟩)

theorem consistent (hs : sem.IsConsistent) : (rows D j sem).IsConsistent := by
  intro c
  exact pullback_respects D j sem (grade_bound D j c) (hs (toCell D j c))

theorem proper (hp : ∀ d : Cell D, D.scope d ≠ A) (d : Cell (scheme D j)) :
    (scheme D j).scope d ≠ A := hp (toCell D j d)

end
end VaughtConjecture.Knight.GradeCutBoundary

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.GradeCutLayerCarrier
section _Consolidated_007

/-! # Admitting higher proper owners alongside a constructed lower layer

The small carrier adds full-scope grade-j controllers to the grade-j boundary
cut. The enlarged carrier retains the entire original boundary and the very
same controller inventory. Its lower domains through j are exactly the small
carrier's, while every proper old owner's lower domain is exactly the old one.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GradeCutLayerCarrier

open Transform Value ExtOrd
open SourceLayerCarrier
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : Type*) [Fintype Q] (j : ℕ)
variable (hj : 0 < j) (hA : j ≤ A.card)

abbrev small := scheme (GradeCutBoundary.scheme D j) Q j hj hA
abbrev enlarged := scheme D Q j hj hA

def embedOcc : Cell (GradeCutBoundary.scheme D j) ⊕ Q → Cell D ⊕ Q :=
  Sum.map (GradeCutBoundary.toCell D j) id

def embed (d : Cell (small D Q j hj hA)) : Cell (enlarged D Q j hj hA) :=
  toCell D Q j hj hA (embedOcc D Q j (toOcc (GradeCutBoundary.scheme D j) Q j hj hA d))

theorem embed_toCell (x : Cell (GradeCutBoundary.scheme D j) ⊕ Q) :
    embed D Q j hj hA (toCell (GradeCutBoundary.scheme D j) Q j hj hA x) =
      toCell D Q j hj hA (embedOcc D Q j x) := by
  simp only [embed, toOcc_toCell]

theorem embed_cell (d : Cell (small D Q j hj hA)) :
    (enlarged D Q j hj hA).cell (embed D Q j hj hA d) =
      (small D Q j hj hA).cell d := by
  rw [embed, cell_toCell, cell_eq]
  cases toOcc (GradeCutBoundary.scheme D j) Q j hj hA d <;> rfl

theorem embed_injective : Function.Injective (embed D Q j hj hA) := by
  intro d e h
  apply (enumeration (GradeCutBoundary.scheme D j) Q j hj hA).symm.injective
  have he := (enumeration D Q j hj hA).injective h
  change embedOcc D Q j _ = embedOcc D Q j _ at he
  exact (Sum.map_injective.mpr
    ⟨(GradeCutBoundary.toCell D j).injective, Function.injective_id⟩) he

theorem small_grade (d : Cell (small D Q j hj hA)) :
    (small D Q j hj hA).grade d ≤ j := by
  change ((small D Q j hj hA).cell d).2 ≤ j
  rw [cell_eq]
  cases toOcc (GradeCutBoundary.scheme D j) Q j hj hA d with
  | inl c => exact GradeCutBoundary.grade_bound D j c
  | inr q => exact le_rfl

theorem exhaustive (d : Cell (enlarged D Q j hj hA))
    (hd : (enlarged D Q j hj hA).grade d ≤ j) : ∃ c, embed D Q j hj hA c = d := by
  cases he : toOcc D Q j hj hA d with
  | inl c =>
    have hc : D.grade c ≤ j := by
      simpa only [CellScheme.grade, cell_eq, he, index] using hd
    obtain ⟨a, ha⟩ := GradeCutBoundary.exhaustive D j hc
    refine ⟨toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inl a), ?_⟩
    rw [embed_toCell]
    change toCell D Q j hj hA (.inl (GradeCutBoundary.toCell D j a)) = d
    rw [ha, ← he, toCell_toOcc]
  | inr q =>
    refine ⟨toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q), ?_⟩
    rw [embed_toCell]
    change toCell D Q j hj hA (.inr q) = d
    rw [← he, toCell_toOcc]

def belowEquiv (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j) :
    (small D Q j hj hA).below BJ ≃ (enlarged D Q j hj hA).below BJ :=
  Equiv.ofBijective (fun d => ⟨embed D Q j hj hA d.1, by
    simpa only [embed_cell] using d.2⟩) ⟨by
      intro d e h
      exact Subtype.ext (embed_injective D Q j hj hA (congrArg Subtype.val h)), by
      intro d
      obtain ⟨c, hc⟩ := exhaustive D Q j hj hA d.1 (d.2.2.trans hBJ)
      refine ⟨⟨c, ?_⟩, Subtype.ext hc⟩
      simpa only [← embed_cell D Q j hj hA c, hc] using d.2⟩

theorem belowEquiv_val (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j)
    (d : (small D Q j hj hA).below BJ) :
    (belowEquiv D Q j hj hA BJ hBJ d).1 = embed D Q j hj hA d.1 := rfl

def wholeEquiv : Cell (small D Q j hj hA) ≃ (enlarged D Q j hj hA).below (A, j) :=
  Equiv.ofBijective (fun d => ⟨embed D Q j hj hA d, by
    rw [embed_cell]
    exact ⟨D.isPlan.subset_of_mem ((small D Q j hj hA).scope_mem_plan d),
      small_grade D Q j hj hA d⟩⟩) ⟨by
      intro d e h
      exact embed_injective D Q j hj hA (congrArg Subtype.val h), by
      intro d
      obtain ⟨c, hc⟩ := exhaustive D Q j hj hA d.1 d.2.2
      exact ⟨c, Subtype.ext hc⟩⟩

theorem wholeEquiv_val (d : Cell (small D Q j hj hA)) :
    (wholeEquiv D Q j hj hA d).1 = embed D Q j hj hA d := rfl

abbrev ownerEquiv (hp : ∀ d : Cell D, D.scope d ≠ A) (c : Cell D) :=
  SeparatedSourceLayerCarrier.ownerEquiv D Q j hj hA
    (SeparatedSourceLayerCarrier.separated_of_proper D j hp) c

def properEquiv (BJ : Finset ι × ℕ) (hB : ¬ A ⊆ BJ.1) :
    D.below BJ ≃ (enlarged D Q j hj hA).below BJ :=
  Equiv.ofBijective (fun d => ⟨toCell D Q j hj hA (.inl d.1), by
    simpa only [cell_toCell, index] using d.2⟩) ⟨by
      intro d e h
      exact Subtype.ext ((old_order D Q j hj hA).injective (congrArg Subtype.val h)), by
      intro d
      cases he : toOcc D Q j hj hA d.1 with
      | inl c =>
        have hc : GradedLe (D.cell c) BJ := by
          simpa only [cell_eq, he, index] using d.2
        refine ⟨⟨c, hc⟩, Subtype.ext ?_⟩
        change toCell D Q j hj hA (.inl c) = d.1
        rw [← he, toCell_toOcc]
      | inr q =>
        have hc : A ⊆ BJ.1 := by
          simpa only [CellScheme.scope, cell_eq, he, index] using d.2.1
        exact False.elim (hB hc)⟩

end
end VaughtConjecture.Knight.GradeCutLayerCarrier

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.GradeCutLayerRows
section _Consolidated_008

/-! # Literal row splice at a grade cut

Retain all proper boundary rows, including higher-grade and long rows. The
full-scope rows already constructed on the smaller grade cut are transported
across their exact lower domains; their source values are not renormalized.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GradeCutLayerRows

open Transform Value ExtOrd SourceLayerCarrier GradeCutLayerCarrier
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q : Type*) [Fintype Q] (j : ℕ)
variable (hj : 0 < j) (hA : j ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (sem : Semantics D) (low : Semantics (small D Q j hj hA))

include hp in
theorem proper_scope (c : Cell D) : ¬ A ⊆ D.scope c := by
  intro hc
  exact hp c (Finset.Subset.antisymm (D.isPlan.subset_of_mem (D.scope_mem_plan c)) hc)

def oldBelow (c : Cell D) := properEquiv D Q j hj hA (D.cell c) (proper_scope D hp c)

def rowAt (x : Cell D ⊕ Q) : (enlarged D Q j hj hA).below (index D Q j x) → ExtOrd :=
  match x with
  | .inl c => fun d => sem.E c ((oldBelow D Q j hj hA hp c).symm d)
  | .inr q => fun d => low.E (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q))
      ⟨((belowEquiv D Q j hj hA (A, j) le_rfl).symm d).1, by
        simpa only [cell_toCell, index] using
          ((belowEquiv D Q j hj hA (A, j) le_rfl).symm d).2⟩

theorem oldBelow_cell (c : Cell D) (d : (enlarged D Q j hj hA).below (D.cell c)) :
    D.cell ((oldBelow D Q j hj hA hp c).symm d).1 =
      (enlarged D Q j hj hA).cell d.1 := by
  have he := congrArg Subtype.val ((oldBelow D Q j hj hA hp c).apply_symm_apply d)
  change toCell D Q j hj hA (.inl _) = d.1 at he
  rw [← he, cell_toCell]
  rfl

theorem lowBelow_cell (d : (enlarged D Q j hj hA).below (A, j)) :
    (small D Q j hj hA).cell ((belowEquiv D Q j hj hA (A, j) le_rfl).symm d).1 =
      (enlarged D Q j hj hA).cell d.1 := by
  have he := congrArg Subtype.val
    ((belowEquiv D Q j hj hA (A, j) le_rfl).apply_symm_apply d)
  change embed D Q j hj hA _ = d.1 at he
  rw [← he, embed_cell]

theorem rowAt_orderly (x : Cell D ⊕ Q)
    (d : (enlarged D Q j hj hA).below (index D Q j x)) :
    rowAt D Q j hj hA hp sem low x d =
      extVisibilityReplace (rowAt D Q j hj hA hp sem low x d)
        ((enlarged D Q j hj hA).grade d.1) ((enlarged D Q j hj hA).grade d.1) := by
  cases x with
  | inl a =>
    have hv := sem.orderly a ((oldBelow D Q j hj hA hp a).symm d)
    have hg := congrArg Prod.snd (oldBelow_cell D Q j hj hA hp a d)
    change D.grade _ = (enlarged D Q j hj hA).grade d.1 at hg
    exact hv.trans (congrArg (fun i => extVisibilityReplace _ i i) hg)
  | inr q =>
    have hv := low.orderly (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q))
      ⟨((belowEquiv D Q j hj hA (A, j) le_rfl).symm d).1, by
        rw [cell_toCell]
        exact ((belowEquiv D Q j hj hA (A, j) le_rfl).symm d).2⟩
    have hg := congrArg Prod.snd (lowBelow_cell D Q j hj hA d)
    change (small D Q j hj hA).grade _ = (enlarged D Q j hj hA).grade d.1 at hg
    exact hv.trans (congrArg (fun i => extVisibilityReplace _ i i) hg)

def rows : Semantics (enlarged D Q j hj hA) where
  E c d := rowAt D Q j hj hA hp sem low (toOcc D Q j hj hA c)
    ⟨d.1, by simpa only [← cell_eq] using d.2⟩
  orderly c d := rowAt_orderly D Q j hj hA hp sem low _ _

theorem rowAt_congr {x y : Cell D ⊕ Q} (hxy : x = y)
    {d : (enlarged D Q j hj hA).below (index D Q j x)}
    {e : (enlarged D Q j hj hA).below (index D Q j y)} (hde : d.1 = e.1) :
    rowAt D Q j hj hA hp sem low x d = rowAt D Q j hj hA hp sem low y e := by
  subst y
  rw [Subtype.ext hde]

theorem rows_toCell (x : Cell D ⊕ Q)
    (d : (enlarged D Q j hj hA).below ((enlarged D Q j hj hA).cell
      (toCell D Q j hj hA x))) :
    (rows D Q j hj hA hp sem low).E (toCell D Q j hj hA x) d =
      rowAt D Q j hj hA hp sem low x
        ⟨d.1, by simpa only [cell_toCell] using d.2⟩ :=
  rowAt_congr D Q j hj hA hp sem low (toOcc_toCell D Q j hj hA x) rfl

theorem old_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows D Q j hj hA hp sem low).E (toCell D Q j hj hA (.inl c))
      (ownerEquiv D Q j hj hA hp c d) = sem.E c d := by
  rw [rows_toCell]
  change sem.E c ((oldBelow D Q j hj hA hp c).symm ((oldBelow D Q j hj hA hp c) d)) = _
  rw [Equiv.symm_apply_apply]

theorem controller_row (q : Q)
    (d : (small D Q j hj hA).below (A, j)) :
    (rows D Q j hj hA hp sem low).E (toCell D Q j hj hA (.inr q))
      ⟨embed D Q j hj hA d.1, by
        rw [cell_toCell, embed_cell]; exact d.2⟩ =
    low.E (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q))
      ⟨d.1, by rw [cell_toCell]; exact d.2⟩ := by
  refine (rows_toCell D Q j hj hA hp sem low (.inr q) _).trans ?_
  apply low.E_congr' rfl
  exact congrArg (fun z : (small D Q j hj hA).below (A, j) => z.1)
    ((belowEquiv D Q j hj hA (A, j) le_rfl).symm_apply_apply d)

theorem old_respects_iff (c : Cell D)
    (p : (enlarged D Q j hj hA).below
      ((enlarged D Q j hj hA).cell (toCell D Q j hj hA (.inl c))) → ExtOrd) :
    RespectsSemanticsBelow (rows D Q j hj hA hp sem low) _ p ↔
      RespectsSemanticsBelow sem (D.cell c) (p ∘ ownerEquiv D Q j hj hA hp c) := by
  have ht := respects_iff_of_equiv (sem' := sem) (sem := rows D Q j hj hA hp sem low)
    (ownerEquiv D Q j hj hA hp c)
    (fun d => (congrArg Prod.snd (cell_toCell D Q j hj hA (.inl d.1))).symm)
    (fun d e => by
      change D.scope d.1 ⊆ D.scope e.1 ↔
        ((enlarged D Q j hj hA).cell (toCell D Q j hj hA (.inl d.1))).1 ⊆
        ((enlarged D Q j hj hA).cell (toCell D Q j hj hA (.inl e.1))).1
      rw [cell_toCell, cell_toCell]; rfl)
    (fun b d _ => (old_row D Q j hj hA hp sem low b.1 d).symm)
    (p ∘ ownerEquiv D Q j hj hA hp c)
  have he : (p ∘ ownerEquiv D Q j hj hA hp c) ∘
      (ownerEquiv D Q j hj hA hp c).symm = p := by
    funext d; simp only [Function.comp_apply, Equiv.apply_symm_apply]
  rw [he] at ht
  exact ht.symm

variable (hmatch : ∀ (c : Cell (GradeCutBoundary.scheme D j))
  (d : (GradeCutBoundary.scheme D j).below ((GradeCutBoundary.scheme D j).cell c)),
  low.E (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inl c))
    (ownerEquiv (GradeCutBoundary.scheme D j) Q j hj hA (GradeCutBoundary.proper D j hp) c d) =
  (GradeCutBoundary.rows D j sem).E c d)

include hmatch

theorem embedded_row (c : Cell (small D Q j hj hA))
    (d : (small D Q j hj hA).below ((small D Q j hj hA).cell c)) :
    (rows D Q j hj hA hp sem low).E (embed D Q j hj hA c)
      ⟨embed D Q j hj hA d.1, by simpa only [embed_cell] using d.2⟩ = low.E c d := by
  obtain ⟨x, rfl⟩ := (enumeration (GradeCutBoundary.scheme D j) Q j hj hA).surjective c
  cases x with
  | inl a =>
    obtain ⟨e, rfl⟩ := (ownerEquiv (GradeCutBoundary.scheme D j) Q j hj hA
      (GradeCutBoundary.proper D j hp) a).surjective d
    have he := old_row D Q j hj hA hp sem low (GradeCutBoundary.toCell D j a)
      (GradeCutBoundary.belowEquiv D j ((GradeCutBoundary.scheme D j).cell a)
        (GradeCutBoundary.grade_bound D j a) e)
    refine (Semantics.E_congr' _ (embed_toCell D Q j hj hA (.inl a)) ?_).trans
      (he.trans (hmatch a e).symm)
    exact embed_toCell D Q j hj hA (.inl e.1)
  | inr q =>
    let e : (small D Q j hj hA).below (A, j) :=
      ⟨d.1, by
        have hc := d.2
        change GradedLe ((small D Q j hj hA).cell d.1)
          ((small D Q j hj hA).cell
            (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q))) at hc
        rwa [cell_toCell] at hc⟩
    exact (Semantics.E_congr' _ (embed_toCell D Q j hj hA (.inr q)) rfl).trans
      (controller_row D Q j hj hA hp sem low q e)

theorem lower_respects_iff (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j)
    (p : (small D Q j hj hA).below BJ → ExtOrd) :
    RespectsSemanticsBelow low BJ p ↔
      RespectsSemanticsBelow (rows D Q j hj hA hp sem low) BJ
        (p ∘ (belowEquiv D Q j hj hA BJ hBJ).symm) :=
  respects_iff_of_equiv (belowEquiv D Q j hj hA BJ hBJ)
    (fun d => (congrArg Prod.snd (embed_cell D Q j hj hA d.1)).symm)
    (fun d e => by
      change ((small D Q j hj hA).cell d.1).1 ⊆ ((small D Q j hj hA).cell e.1).1 ↔
        ((enlarged D Q j hj hA).cell (embed D Q j hj hA d.1)).1 ⊆
        ((enlarged D Q j hj hA).cell (embed D Q j hj hA e.1)).1
      rw [embed_cell, embed_cell])
    (fun b d _ => (embedded_row D Q j hj hA hp sem low hmatch b.1 d).symm) p

omit hmatch in
theorem cast_respects {B C : Finset ι × ℕ} (h : B = C)
    {p : D.below B → ExtOrd} (hr : RespectsSemanticsBelow sem B p) :
    RespectsSemanticsBelow sem C (fun d => p ⟨d.1, h.symm ▸ d.2⟩) := by
  subst C
  exact hr

theorem consistent (hs : sem.IsConsistent) (hl : low.IsConsistent) :
    (rows D Q j hj hA hp sem low).IsConsistent := by
  intro c
  obtain ⟨x, rfl⟩ := (enumeration D Q j hj hA).surjective c
  cases x with
  | inl a =>
    apply (old_respects_iff D Q j hj hA hp sem low a _).mpr
    change RespectsSemanticsBelow sem (D.cell a) (fun d =>
      (rows D Q j hj hA hp sem low).E (toCell D Q j hj hA (.inl a))
        (ownerEquiv D Q j hj hA hp a d))
    simpa only [old_row] using hs a
  | inr q =>
    have hc := cast_respects (small D Q j hj hA) low
      (cell_toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q))
      (hl (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q)))
    have ht := (lower_respects_iff D Q j hj hA hp sem low hmatch (A, j) le_rfl _).mp
      hc
    have hu := cast_respects (enlarged D Q j hj hA) (rows D Q j hj hA hp sem low)
      (cell_toCell D Q j hj hA (.inr q)).symm ht
    convert hu using 1 <;> try rfl
    apply heq_of_eq
    funext d
    exact rows_toCell D Q j hj hA hp sem low (.inr q) d

omit hmatch in
theorem respects_of_lower {p : Cell D → ExtOrd}
    (hr : ∀ c, RespectsSemanticsBelow sem (D.cell c) (fun d => p d.1)) :
    RespectsSemantics sem p where
  orderly c := (hr c).orderly ⟨c, GradedLe.refl _⟩
  locality c := (hr c).locality ⟨c, GradedLe.refl _⟩
  availability c t hs hg := by
    obtain ⟨w, hw, hb⟩ := (hr t).availability ⟨c, hs, hg.le⟩
      ⟨t, GradedLe.refl _⟩ hs hg
    exact ⟨w.1, hw, hb⟩

omit hmatch in
def glue (p : Cell D → ExtOrd) (r : Cell (small D Q j hj hA) → ExtOrd)
    (d : Cell (enlarged D Q j hj hA)) : ExtOrd :=
  match toOcc D Q j hj hA d with
  | .inl c => p c
  | .inr q => r (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inr q))

omit hmatch in
theorem glue_old (p : Cell D → ExtOrd) (r : Cell (small D Q j hj hA) → ExtOrd)
    (c : Cell D) : glue D Q j hj hA p r (toCell D Q j hj hA (.inl c)) = p c := by
  simp only [glue, toOcc_toCell]

omit hmatch in
theorem glue_embed (p : Cell D → ExtOrd) (r : Cell (small D Q j hj hA) → ExtOrd)
    (hr : ∀ c, r (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inl c)) =
      p (GradeCutBoundary.toCell D j c)) (c : Cell (small D Q j hj hA)) :
    glue D Q j hj hA p r (embed D Q j hj hA c) = r c := by
  obtain ⟨x, rfl⟩ := (enumeration (GradeCutBoundary.scheme D j) Q j hj hA).surjective c
  change glue D Q j hj hA p r (embed D Q j hj hA
    (toCell (GradeCutBoundary.scheme D j) Q j hj hA x)) = _
  rw [embed_toCell]
  cases x with
  | inl c => exact (glue_old D Q j hj hA p r _).trans (hr c).symm
  | inr q =>
    change glue D Q j hj hA p r (toCell D Q j hj hA (.inr q)) = _
    simp only [glue, toOcc_toCell]
    rfl

theorem glue_respects {p : Cell D → ExtOrd} {r : Cell (small D Q j hj hA) → ExtOrd}
    (hpr : RespectsSemantics sem p) (hr : RespectsSemantics low r)
    (hag : ∀ c, r (toCell (GradeCutBoundary.scheme D j) Q j hj hA (.inl c)) =
      p (GradeCutBoundary.toCell D j c)) :
    RespectsSemantics (rows D Q j hj hA hp sem low) (glue D Q j hj hA p r) := by
  apply respects_of_lower
  intro c
  obtain ⟨x, rfl⟩ := (enumeration D Q j hj hA).surjective c
  cases x with
  | inl a =>
    apply (old_respects_iff D Q j hj hA hp sem low a _).mpr
    change RespectsSemanticsBelow sem (D.cell a)
      (fun d => glue D Q j hj hA p r (toCell D Q j hj hA (.inl d.1)))
    simpa only [glue_old] using hpr.toBelow (D.cell a)
  | inr q =>
    let BJ := (enlarged D Q j hj hA).cell (toCell D Q j hj hA (.inr q))
    have hBJ : BJ.2 ≤ j := by dsimp only [BJ]; rw [cell_toCell]; exact le_rfl
    have ht := (lower_respects_iff D Q j hj hA hp sem low hmatch BJ hBJ _).mp (hr.toBelow BJ)
    change RespectsSemanticsBelow (rows D Q j hj hA hp sem low) BJ _
    have heq : (fun d : (enlarged D Q j hj hA).below BJ => glue D Q j hj hA p r d.1) =
        (fun d : (small D Q j hj hA).below BJ => r d.1) ∘
          (belowEquiv D Q j hj hA BJ hBJ).symm := by
      funext d
      have he := congrArg (fun z : (enlarged D Q j hj hA).below BJ => z.1)
        ((belowEquiv D Q j hj hA BJ hBJ).apply_symm_apply d)
      exact (congrArg (glue D Q j hj hA p r) he).symm.trans
        (glue_embed D Q j hj hA p r hag _)
    exact heq.symm ▸ ht

end
end VaughtConjecture.Knight.GradeCutLayerRows

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.GradeCutLifting
section _Consolidated_009

/-! # Exact lifting transport across an actual grade cut

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GradeCutLifting
open Transform Value ExtOrd CoatomBoundaryExtension GradeCutBoundary
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (k : ℕ)

theorem lift_iff {I J : Finset ι × ℕ} (h : GradedLe I J) (hJ : J.2 ≤ k) :
    CappedLift (rows D k sem) h ↔ CappedLift sem h := by
  let eI := belowEquiv D k I (h.2.trans hJ)
  let eJ := belowEquiv D k J hJ
  have hm (d : (scheme D k).below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  have hi (d : D.below I) :
      eJ.symm (CellScheme.below.mono h d) = CellScheme.below.mono h (eI.symm d) := by
    apply eJ.injective
    rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
  constructor
  · intro hl p q γ hp hq hγ hag
    obtain ⟨r, hr, hc, hread⟩ := hl (p ∘ eI) (q ∘ eJ) γ
      (pullback_respects D k sem (h.2.trans hJ) hp)
      (pullback_respects D k sem hJ hq) hγ (fun d => hag (eI d))
    refine ⟨r ∘ eJ.symm, (respects_iff D k sem J hJ r).mp hr, ?_, ?_⟩
    · intro d
      simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hc (eJ.symm d)
    · intro d
      rw [Function.comp_apply, hi, hread]
      exact congrArg p (eI.apply_symm_apply d)
  · intro hl p q γ hp hq hγ hag
    obtain ⟨r, hr, hc, hread⟩ := hl (p ∘ eI.symm) (q ∘ eJ.symm) γ
      ((respects_iff D k sem I (h.2.trans hJ) p).mp hp)
      ((respects_iff D k sem J hJ q).mp hq) hγ (fun d => by
        simpa only [Function.comp_apply, hi] using hag (eI.symm d))
    refine ⟨r ∘ eJ, pullback_respects D k sem hJ hr, ?_, ?_⟩
    · intro d
      simpa only [Function.comp_apply, Equiv.symm_apply_apply] using hc (eJ d)
    · intro d
      rw [Function.comp_apply, hm, hread]
      exact congrArg p (eI.symm_apply_apply d)

end VaughtConjecture.Knight.GradeCutLifting

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.GradeCutPairCarrier
section _Consolidated_010

/-! # Retaining higher proper owners around two constructed lower layers

The same two controller inventories are installed over the cut boundary and
over the entire boundary. Their lower domains through the cut are identical.
No higher proper owner, lower controller, or occurrence is discarded.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GradeCutPairCarrier
open Transform Value ExtOrd SourceLayerCarrier
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q R : Type*) [Fintype Q] [Fintype R]
variable (j k : ℕ) (hj : 0 < j) (hjA : j ≤ A.card) (hk : 0 < k) (hkA : k ≤ A.card)

abbrev lower := SourceLayerCarrier.scheme D Q j hj hjA
abbrev enlarged := SourceLayerCarrier.scheme (lower D Q j hj hjA) R k hk hkA
abbrev small := enlarged (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA

def occEquiv : ((Cell D ⊕ Q) ⊕ R) ≃ Cell (enlarged D Q R j k hj hjA hk hkA) :=
  (Equiv.sumCongr (enumeration D Q j hj hjA) (Equiv.refl R)).trans
    (enumeration (lower D Q j hj hjA) R k hk hkA)

def cell (x : (Cell D ⊕ Q) ⊕ R) := occEquiv D Q R j k hj hjA hk hkA x

def idx : (Cell D ⊕ Q) ⊕ R → Finset ι × ℕ
  | .inl (.inl d) => D.cell d
  | .inl (.inr _) => (A, j)
  | .inr _ => (A, k)

theorem cell_idx (x : (Cell D ⊕ Q) ⊕ R) :
    (enlarged D Q R j k hj hjA hk hkA).cell (cell D Q R j k hj hjA hk hkA x) =
      idx D Q R j k x := by
  rcases x with (d | q) | r
  · change (enlarged D Q R j k hj hjA hk hkA).cell
      (toCell _ R k hk hkA (.inl (toCell D Q j hj hjA (.inl d)))) = D.cell d
    simp only [cell_toCell, index]
  · change (enlarged D Q R j k hj hjA hk hkA).cell
      (toCell _ R k hk hkA (.inl (toCell D Q j hj hjA (.inr q)))) = (A, j)
    simp only [cell_toCell, index]
  · exact cell_toCell _ R k hk hkA (.inr r)

abbrev old (d : Cell D) := cell D Q R j k hj hjA hk hkA (.inl (.inl d))

theorem old_order : StrictMono (old D Q R j k hj hjA hk hkA) :=
  (SourceLayerCarrier.old_order (lower D Q j hj hjA) R k hk hkA).comp
    (SourceLayerCarrier.old_order D Q j hj hjA)

def embed (d : Cell (small D Q R j k hj hjA hk hkA)) :=
  cell D Q R j k hj hjA hk hkA
    (Sum.map (Sum.map (GradeCutBoundary.toCell D k) id) id
      ((occEquiv (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA).symm d))

theorem embed_cell (x : (Cell (GradeCutBoundary.scheme D k) ⊕ Q) ⊕ R) :
    embed D Q R j k hj hjA hk hkA
      (cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA x) =
    cell D Q R j k hj hjA hk hkA (Sum.map (Sum.map (GradeCutBoundary.toCell D k) id) id x) := by
  simp only [embed, cell, Equiv.symm_apply_apply]

theorem embed_index (d : Cell (small D Q R j k hj hjA hk hkA)) :
    (enlarged D Q R j k hj hjA hk hkA).cell (embed D Q R j k hj hjA hk hkA d) =
      (small D Q R j k hj hjA hk hkA).cell d := by
  obtain ⟨x, rfl⟩ := (occEquiv (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA).surjective d
  change (enlarged D Q R j k hj hjA hk hkA).cell
    (embed D Q R j k hj hjA hk hkA (cell _ _ _ _ _ _ _ _ _ x)) =
      (small D Q R j k hj hjA hk hkA).cell (cell _ _ _ _ _ _ _ _ _ x)
  rw [embed_cell, cell_idx, cell_idx]
  rcases x with (d | q) | r <;> rfl

theorem embed_injective : Function.Injective (embed D Q R j k hj hjA hk hkA) := by
  intro d e h
  apply (occEquiv (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA).symm.injective
  exact (Sum.map_injective.mpr ⟨Sum.map_injective.mpr
    ⟨(GradeCutBoundary.toCell D k).injective, Function.injective_id⟩,
      Function.injective_id⟩) ((occEquiv D Q R j k hj hjA hk hkA).injective h)

theorem exhaustive (d : Cell (enlarged D Q R j k hj hjA hk hkA))
    (hd : (enlarged D Q R j k hj hjA hk hkA).grade d ≤ k) :
    ∃ c, embed D Q R j k hj hjA hk hkA c = d := by
  obtain ⟨x, rfl⟩ := (occEquiv D Q R j k hj hjA hk hkA).surjective d
  change (enlarged D Q R j k hj hjA hk hkA).grade (cell _ _ _ _ _ _ _ _ _ x) ≤ k at hd
  rw [CellScheme.grade, cell_idx] at hd
  rcases x with (d | q) | r
  · obtain ⟨c, hc⟩ := GradeCutBoundary.exhaustive D k hd
    refine ⟨cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inl (.inl c)), ?_⟩
    rw [embed_cell]
    change cell _ _ _ _ _ _ _ _ _ (.inl (.inl (GradeCutBoundary.toCell D k c))) = _
    rw [hc]; rfl
  · exact ⟨cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inl (.inr q)),
      embed_cell D Q R j k hj hjA hk hkA _⟩
  · exact ⟨cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inr r),
      embed_cell D Q R j k hj hjA hk hkA _⟩

def belowEquiv (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ k) :
    (small D Q R j k hj hjA hk hkA).below BJ ≃
      (enlarged D Q R j k hj hjA hk hkA).below BJ :=
  Equiv.ofBijective (fun d => ⟨embed D Q R j k hj hjA hk hkA d.1, by
    simpa only [embed_index] using d.2⟩) ⟨by
      intro d e h
      exact Subtype.ext (embed_injective D Q R j k hj hjA hk hkA (congrArg Subtype.val h)), by
      intro d
      obtain ⟨c, hc⟩ := exhaustive D Q R j k hj hjA hk hkA d.1 (d.2.2.trans hBJ)
      refine ⟨⟨c, ?_⟩, Subtype.ext hc⟩
      simpa only [← embed_index D Q R j k hj hjA hk hkA c, hc] using d.2⟩

def properEquiv (BJ : Finset ι × ℕ) (hB : ¬ A ⊆ BJ.1) :
    D.below BJ ≃ (enlarged D Q R j k hj hjA hk hkA).below BJ :=
  (GradeCutLayerCarrier.properEquiv D Q j hj hjA BJ hB).trans
    (GradeCutLayerCarrier.properEquiv (lower D Q j hj hjA) R k hk hkA BJ hB)

theorem properEquiv_val (BJ : Finset ι × ℕ) (hB : ¬ A ⊆ BJ.1) (d : D.below BJ) :
    (properEquiv D Q R j k hj hjA hk hkA BJ hB d).1 = old D Q R j k hj hjA hk hkA d.1 := rfl

theorem small_grade (hjk : j ≤ k) (d : Cell (small D Q R j k hj hjA hk hkA)) :
    (small D Q R j k hj hjA hk hkA).grade d ≤ k := by
  obtain ⟨x, rfl⟩ := (occEquiv (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA).surjective d
  change (small D Q R j k hj hjA hk hkA).grade (cell _ _ _ _ _ _ _ _ _ x) ≤ k
  rw [CellScheme.grade, cell_idx]
  rcases x with (d | q) | r
  · exact GradeCutBoundary.grade_bound D k d
  · exact hjk
  · exact le_rfl

end
end VaughtConjecture.Knight.GradeCutPairCarrier

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.PairedCoupledSections
section _Consolidated_011

/-! # Coupling paired controller layers on their actual carriers

The upper source family remains indexed by the original proper boundary.
Its readings at every lower controller are constructed by the lower paired
section operator. No lower-section existence, agreement or future locality
hypothesis is supplied. Both original long rows and the lower controller rows
remain literal. This is a two-layer construction, not arbitrary-ambient lifting.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.PairedCoupledSections

open Transform Value ExtOrd SourcePrefixRows SharpWitnessComposition
open PairedSlotEncoding PairedSlotComparison

noncomputable section

theorem short_replace {k i : ℕ} {x : ExtOrd} (hx : Short k x) (hi : i ≤ k) :
    Short k (extVisibilityReplace x k i) := by
  rcases hx with rfl | rfl | ⟨a, rfl, ha⟩
  · exact Or.inl (extVisibilityReplace_bot _ _)
  · exact Or.inr (Or.inl (extVisibilityReplace_top _ _))
  · by_cases hk : finitePart a < k
    · rw [extVisibilityReplace_of_finitePart_lt hk]
      exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_limitPart_add_nat]; exact hi⟩)
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hk)]
      exact Or.inr (Or.inr ⟨a, rfl, ha⟩)

theorem supported_short {X : Type*} {k : ℕ} {G : Finset ExtOrd} {p : X → ExtOrd}
    (hG : ∀ z ∈ G, Short k z) (hp : ∀ x, Short k (p x))
    {v : ExtOrd} (hv : OrbitPrefixSupport.Supported k (G : Set ExtOrd) p v) : Short k v := by
  rcases hv with rfl | hv | ⟨d, i, hi, rfl⟩
  · exact Or.inl rfl
  · exact hG _ hv
  · exact short_replace (hp d) hi

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ j)

abbrev lowerScheme := PairedBoundarySections.scheme sem j hj hjA
abbrev lowerSem := PairedBoundarySections.rows sem j hj hjA hproper hg
abbrev lowerOld (d : Cell D) := PairedBoundarySections.old sem j hj hjA d

variable (k : ℕ) (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

include hproper hg hjk in
theorem lower_grade (d : Cell (lowerScheme sem j hj hjA)) :
    (lowerScheme sem j hj hjA).grade d < k :=
  ((PairedBoundarySections.data sem j hj hjA hproper hg).max_grade d).trans_lt hjk

abbrev upperGrid := sourceGrid k (Fintype.card (Cell D))
abbrev upperCeiling := PairedBoundarySections.ceiling (D := D) k

theorem profile_proper (q : PairedBoundarySections.Profile sem k) (d : Cell D) :
    q.val d ≠ ⊤ := by
  intro ht
  exact ofOrd_ne_top _ (top_le_iff.mp (ht ▸ PairedBoundarySections.profile_bound sem k q d))

include hjk in
theorem grid_lower_visible {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) :
    SelfVis j h := selfVis_mono (sourceGrid_visible hh) hjk.le

abbrev lowerSection (q : PairedBoundarySections.Profile sem k) :
    Cell (lowerScheme sem j hj hjA) → ExtOrd :=
  PairedBoundarySections.sectionOf sem j hj hjA hproper hg q.property.1
    (profile_proper sem k q) (upperGrid (D := D) k) (upperCeiling (D := D) k)

include hjk in
theorem lowerSection_lawful (q : PairedBoundarySections.Profile sem k) :
    RespectsSemantics (lowerSem sem j hj hjA hproper hg)
      (lowerSection sem j hj hjA hproper hg k q) :=
  PairedBoundarySections.section_lawful sem j hj hjA hproper hg q.property.1
    (profile_proper sem k q) (fun _ hh => grid_lower_visible j k hjk hh)
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl))

include hjk in
theorem lowerSection_old (q : PairedBoundarySections.Profile sem k) (d : Cell D) :
    lowerSection sem j hj hjA hproper hg k q (lowerOld sem j hj hjA d) = q.val d :=
  PairedBoundarySections.section_old sem j hj hjA hproper hg q.property.1
    (profile_proper sem k q) (fun _ hh => grid_lower_visible j k hjk hh)
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl)) d

include hjk in
theorem lowerSection_bound (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    lowerSection sem j hj hjA hproper hg k q d ≤ upperCeiling (D := D) k :=
  PairedBoundarySections.section_bound sem j hj hjA hproper hg q.property.1
    (profile_proper sem k q) (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl))
    (PairedBoundarySections.profile_bound sem k q) d

include hjk in
theorem lowerSection_supported (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    OrbitPrefixSupport.Supported k (upperGrid (D := D) k : Set ExtOrd) q.val
      (lowerSection sem j hj hjA hproper hg k q d) :=
  PairedBoundarySections.section_supported sem j hj hjA hproper hg hjk.le
    (sourceGrid_endpoint le_rfl) q.property.1 (profile_proper sem k q) d

include hjk in
theorem lowerSection_short (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    Short k (lowerSection sem j hj hjA hproper hg k q d) :=
  supported_short (fun _ hh => PairedBoundarySections.grid_short k hh) q.property.2.2
    (lowerSection_supported sem j hj hjA hproper hg k hjk q d)

include hjk in
theorem lowerSection_agreement (p q : PairedBoundarySections.Profile sem k)
    {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) (hag : Agree p.val q.val h) :
    Agree (lowerSection sem j hj hjA hproper hg k p)
      (lowerSection sem j hj hjA hproper hg k q) h :=
  PairedBoundarySections.section_agreement sem j hj hjA hproper hg p.property.1 q.property.1
    (profile_proper sem k p) (profile_proper sem k q)
    (fun _ hz => grid_lower_visible j k hjk hz)
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl))
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl)) hh
    (PairedBoundarySections.grid_bound k hh) (PairedBoundarySections.grid_bound k hh) hag

abbrev scheme := SourceLayerCarrier.scheme (lowerScheme sem j hj hjA)
  (PairedBoundarySections.Profile sem k) k hk hkA

abbrev oldCell (d : Cell (lowerScheme sem j hj hjA)) : Cell (scheme sem j hj hjA k hk hkA) :=
  SourceLayerCarrier.toCell (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA (.inl d)

abbrev controller (q : PairedBoundarySections.Profile sem k) :=
  SourceLayerCarrier.controller (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA q

def member (c : SourcePrefixLayer.Controller (scheme sem j hj hjA k hk hkA) k) :
    PairedBoundarySections.Profile sem k :=
  (SourceLayerCarrier.controllerEquiv (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_grade sem j hj hjA hproper hg k hjk)).symm c

theorem member_controller (q : PairedBoundarySections.Profile sem k) :
    member sem j hj hjA hproper hg k hk hkA hjk (controller sem j hj hjA k hk hkA q) = q :=
  (SourceLayerCarrier.controllerEquiv (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_grade sem j hj hjA hproper hg k hjk)).symm_apply_apply q

abbrev ownerEquiv (c : Cell (lowerScheme sem j hj hjA)) :=
  SourceLayerCarrier.ownerEquiv (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_grade sem j hj hjA hproper hg k hjk) c

def lower (q : PairedBoundarySections.Profile sem k)
    (d : Cell (scheme sem j hj hjA k hk hkA)) : ExtOrd :=
  match SourceLayerCarrier.toOcc (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d with
  | .inl x => lowerSection sem j hj hjA hproper hg k q x
  | .inr _ => ⊥

theorem lower_old (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    lower sem j hj hjA hproper hg k hk hkA q (oldCell sem j hj hjA k hk hkA d) =
      lowerSection sem j hj hjA hproper hg k q d := by
  simp only [lower, oldCell, SourceLayerCarrier.toOcc_toCell]

def data : SourcePrefixLayer.Data (scheme sem j hj hjA k hk hkA) k (Cell D) where
  base := SourceLayerCarrier.base (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_grade sem j hj hjA hproper hg k hjk) (lowerSem sem j hj hjA hproper hg)
  max_grade d := by
    rw [CellScheme.grade, SourceLayerCarrier.cell_eq]
    cases SourceLayerCarrier.toOcc (lowerScheme sem j hj hjA)
        (PairedBoundarySections.Profile sem k) k hk hkA d with
    | inl x => exact (lower_grade sem j hj hjA hproper hg k hjk x).le
    | inr q => exact le_rfl
  grid := upperGrid (D := D) k
  bot_mem := sourceGrid_bot _ _
  ceiling := upperCeiling (D := D) k
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := PairedBoundarySections.grid_bound k hh
  grid_visible _ hh := sourceGrid_visible hh
  boundary c := (member sem j hj hjA hproper hg k hk hkA hjk c).val
  lower c := lower sem j hj hjA hproper hg k hk hkA
    (member sem j hj hjA hproper hg k hk hkA hjk c)
  lower_bound c d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d hd
    rw [lower_old]
    exact lowerSection_bound sem j hj hjA hproper hg k hjk _ x
  lower_lawful c d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d hd
    apply (SourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA
      (lower_grade sem j hj hjA hproper hg k hjk) (lowerSem sem j hj hjA hproper hg) x _).mpr
    change RespectsSemanticsBelow (lowerSem sem j hj hjA hproper hg) _ (fun d =>
      lower sem j hj hjA hproper hg k hk hkA _ (oldCell sem j hj hjA k hk hkA d.1))
    simpa only [lower_old] using
      (lowerSection_lawful sem j hj hjA hproper hg k hjk _).toBelow _
  grid_agreement p q h hh hag d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d hd
    simpa only [lower_old] using
      lowerSection_agreement sem j hj hjA hproper hg k hjk _ _ hh hag x

abbrev rows := (data sem j hj hjA hproper hg k hk hkA hjk).rows
abbrev source (q : PairedBoundarySections.Profile sem k) :=
  (data sem j hj hjA hproper hg k hk hkA hjk).profile (controller sem j hj hjA k hk hkA q)

theorem source_lower (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    source sem j hj hjA hproper hg k hk hkA hjk q (oldCell sem j hj hjA k hk hkA d) =
      lowerSection sem j hj hjA hproper hg k q d := by
  rw [source, SourcePrefixLayer.Data.profile_old _ _ (SourceLayerCarrier.old_not_full
    (lowerScheme sem j hj hjA) (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_grade sem j hj hjA hproper hg k hjk) d)]
  change lower sem j hj hjA hproper hg k hk hkA
    (member sem j hj hjA hproper hg k hk hkA hjk (controller sem j hj hjA k hk hkA q)) _ = _
  rw [member_controller, lower_old]

theorem source_boundary (q : PairedBoundarySections.Profile sem k) (d : Cell D) :
    source sem j hj hjA hproper hg k hk hkA hjk q
      (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = q.val d := by
  rw [source_lower, lowerSection_old sem j hj hjA hproper hg k hjk]

theorem inherited_row (c : Cell (lowerScheme sem j hj hjA))
    (d : (lowerScheme sem j hj hjA).below ((lowerScheme sem j hj hjA).cell c)) :
    (rows sem j hj hjA hproper hg k hk hkA hjk).E (oldCell sem j hj hjA k hk hkA c)
      (ownerEquiv sem j hj hjA hproper hg k hk hkA hjk c d) =
      (lowerSem sem j hj hjA hproper hg).E c d := by
  rw [SourcePrefixLayer.Data.row_old _ (SourceLayerCarrier.old_not_full
    (lowerScheme sem j hj hjA) (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_grade sem j hj hjA hproper hg k hjk) c)]
  exact SourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem inherited_order : StrictMono (oldCell sem j hj hjA k hk hkA) :=
  SourceLayerCarrier.old_order _ _ _ _ _

theorem original_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem j hj hjA hproper hg k hk hkA hjk).E
      (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA c))
      (ownerEquiv sem j hj hjA hproper hg k hk hkA hjk (lowerOld sem j hj hjA c)
        (PairedBoundarySections.ownerEquiv sem j hj hjA hproper c d)) = sem.E c d := by
  rw [inherited_row]
  exact PairedBoundarySections.inherited_row sem j hj hjA hproper hg c d

theorem consistent (hs : sem.IsConsistent) :
    (rows sem j hj hjA hproper hg k hk hkA hjk).IsConsistent := by
  apply SourcePrefixLayer.Data.consistent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA c hc
  apply (SourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_grade sem j hj hjA hproper hg k hjk) (lowerSem sem j hj hjA hproper hg) x _).mpr
  have he : (data sem j hj hjA hproper hg k hk hkA hjk).base.E
      (oldCell sem j hj hjA k hk hkA x) ∘ ownerEquiv sem j hj hjA hproper hg k hk hkA hjk x =
      (lowerSem sem j hj hjA hproper hg).E x := by
    funext d
    exact SourceLayerCarrier.base_old _ _ _ _ _ _ _ x d
  rw [he]
  exact PairedBoundarySections.consistent sem j hj hjA hproper hg hs x

theorem source_agreement (p q : PairedBoundarySections.Profile sem k)
    {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) (hag : Agree p.val q.val h) :
    Agree (source sem j hj hjA hproper hg k hk hkA hjk p)
      (source sem j hj hjA hproper hg k hk hkA hjk q) h := by
  apply (data sem j hj hjA hproper hg k hk hkA hjk).profile_prefix hh
  simpa only [data, member_controller] using hag

theorem source_supported (q : PairedBoundarySections.Profile sem k)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    OrbitPrefixSupport.Supported k (upperGrid (D := D) k : Set ExtOrd) q.val
      (source sem j hj hjA hproper hg k hk hkA hjk q d) := by
  by_cases hd : (scheme sem j hj hjA k hk hkA).cell d = (A, k)
  · have he := (data sem j hj hjA hproper hg k hk hkA hjk).profile_new
      (controller sem j hj hjA k hk hkA q) ⟨d, hd⟩
    apply Or.inr
    apply Or.inl
    change (data sem j hj hjA hproper hg k hk hkA hjk).profile
      (controller sem j hj hjA k hk hkA q) d ∈ upperGrid (D := D) k
    rw [he]
    exact cut_mem (sourceGrid_bot _ _) _ _
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d hd
    rw [source_lower]
    exact lowerSection_supported sem j hj hjA hproper hg k hjk q x

theorem source_short (q : PairedBoundarySections.Profile sem k)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    Short k (source sem j hj hjA hproper hg k hk hkA hjk q d) :=
  supported_short (fun _ hh => PairedBoundarySections.grid_short k hh) q.property.2.2
    (source_supported sem j hj hjA hproper hg k hk hkA hjk q d)

/-- Retained full owners use their own grade's shortness, not the upper grade. -/
theorem full_source_short (c : Cell (scheme sem j hj hjA k hk hkA))
    (hc : (scheme sem j hj hjA k hk hkA).scope c = A)
    (d : (scheme sem j hj hjA k hk hkA).below ((scheme sem j hj hjA k hk hkA).cell c)) :
    Short ((scheme sem j hj hjA k hk hkA).grade c)
      ((rows sem j hj hjA hproper hg k hk hkA hjk).E c d) := by
  apply (data sem j hj hjA hproper hg k hk hkA hjk).full_source_short
    (fun _ hh => PairedBoundarySections.grid_short k hh) _ _ c hc d
  · intro q x hx
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA x hx
    change Short k (lower sem j hj hjA hproper hg k hk hkA _
      (oldCell sem j hj hjA k hk hkA y))
    rw [lower_old]
    exact lowerSection_short sem j hj hjA hproper hg k hjk _ y
  · intro x hs hx e
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA x hx
    obtain ⟨z, rfl⟩ := (ownerEquiv sem j hj hjA hproper hg k hk hkA hjk y).surjective e
    have he := SourceLayerCarrier.base_old (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA
      (lower_grade sem j hj hjA hproper hg k hjk) (lowerSem sem j hj hjA hproper hg) y z
    change (data sem j hj hjA hproper hg k hk hkA hjk).base.E _ _ = _ at he
    rw [he]
    have hi := SourceLayerCarrier.cell_toCell (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA (.inl y)
    change Short ((scheme sem j hj hjA k hk hkA).grade (oldCell sem j hj hjA k hk hkA y)) _
    rw [show (scheme sem j hj hjA k hk hkA).grade (oldCell sem j hj hjA k hk hkA y) =
      (lowerScheme sem j hj hjA).grade y from congrArg Prod.snd hi]
    exact PairedBoundarySections.full_source_short sem j hj hjA hproper hg y
      ((congrArg Prod.fst hi).symm.trans hs) z

/-- A proper old owner still sees exactly its original lower domain. This
recovers locality from literal readback even when the old semantic row is long. -/
theorem lower_proper_respects {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    {r : Cell (lowerScheme sem j hj hjA) → ExtOrd}
    (hread : ∀ d, r (lowerOld sem j hj hjA d) = p d)
    (c : Cell (lowerScheme sem j hj hjA)) (hc : (lowerScheme sem j hj hjA).scope c ≠ A) :
    RespectsSemanticsBelow (lowerSem sem j hj hjA hproper hg)
      ((lowerScheme sem j hj hjA).cell c) (fun d => r d.1) := by
  have hc' : (lowerScheme sem j hj hjA).cell c ≠ (A, j) :=
    fun he => hc (congrArg Prod.fst he)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D
    (PairedBoundarySections.Profile sem j) j hj hjA c hc'
  apply ((PairedBoundarySections.data sem j hj hjA hproper hg).old_respects_iff
    (SeparatedSourceLayerCarrier.old_not_full D (PairedBoundarySections.Profile sem j) j hj hjA
      (SeparatedSourceLayerCarrier.separated_of_proper D j hproper) x)).mpr
  apply (SeparatedSourceLayerCarrier.base_respects_iff D
    (PairedBoundarySections.Profile sem j) j hj hjA
    (SeparatedSourceLayerCarrier.separated_of_proper D j hproper) sem x _).mpr
  change RespectsSemanticsBelow sem (D.cell x) (fun d => r (lowerOld sem j hj hjA d.1))
  simpa only [hread] using hp.toBelow (D.cell x)

abbrev normalized {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) : PairedBoundarySections.Profile sem k :=
  PairedBoundarySections.encode sem k (fun d => (hg d).trans hjk.le) hp ht

variable {G : Finset ExtOrd} {C : ExtOrd}

/-- The new selected section decodes the complete coupled source, including
all retained lower controllers. Lower sections are not supplied as parameters. -/
def sectionOf {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (G : Finset ExtOrd) (C : ExtOrd)
    (d : Cell (scheme sem j hj hjA k hk hkA)) : ExtOrd :=
  PairedSlotDecoder.decode k (values p) G C
    (source sem j hj hjA hproper hg k hk hkA hjk (normalized sem j hg k hjk hp ht) d)

theorem section_boundary {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis k z) (hC : SelfVis k C) (d : Cell D) :
    sectionOf sem j hj hjA hproper hg k hk hkA hjk hp ht G C
      (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d := by
  rw [sectionOf, source_boundary]
  exact PairedSlotDecoder.decode_normalize hG hC ht d

theorem section_lawful {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis k z) (hC : SelfVis k C) :
    RespectsSemantics (rows sem j hj hjA hproper hg k hk hkA hjk)
      (sectionOf sem j hj hjA hproper hg k hk hkA hjk hp ht G C) := by
  apply (data sem j hj hjA hproper hg k hk hkA hjk).decoded_respects
    (controller sem j hj hjA k hk hkA (normalized sem j hg k hjk hp ht)) le_rfl
    (PairedSlotDecoder.decode_witness hG hC) _
    (full_source_short sem j hj hjA hproper hg k hk hkA hjk)
  intro c hc
  have hc' : (scheme sem j hj hjA k hk hkA).cell c ≠ (A, k) :=
    fun he => hc (congrArg Prod.fst he)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA c hc'
  apply (SourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_grade sem j hj hjA hproper hg k hjk) (lowerSem sem j hj hjA hproper hg) x _).mpr
  change RespectsSemanticsBelow (lowerSem sem j hj hjA hproper hg) _ (fun d =>
    PairedSlotDecoder.decode k (values p) G C
      (lower sem j hj hjA hproper hg k hk hkA
        (member sem j hj hjA hproper hg k hk hkA hjk
          (controller sem j hj hjA k hk hkA (normalized sem j hg k hjk hp ht)))
        (oldCell sem j hj hjA k hk hkA d.1)))
  simp only [member_controller, lower_old]
  apply lower_proper_respects sem j hj hjA hproper hg hp
    (r := fun y => PairedSlotDecoder.decode k (values p) G C
      (lowerSection sem j hj hjA hproper hg k (normalized sem j hg k hjk hp ht) y)) _ x
    (by simpa only [CellScheme.scope, oldCell, SourceLayerCarrier.cell_toCell,
      SourceLayerCarrier.index] using hc)
  intro d
  rw [lowerSection_old sem j hj hjA hproper hg k hjk]
  exact PairedSlotDecoder.decode_normalize hG hC ht d

theorem section_bound {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hC : SelfVis k C) (hb : ∀ d, p d ≤ C)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    sectionOf sem j hj hjA hproper hg k hk hkA hjk hp ht G C d ≤ C := by
  apply PairedSlotDecoder.decode_le hC
  intro a ha
  obtain ⟨x, hx⟩ := mem_values.mp ha
  simpa only [hx] using hb x

theorem section_supported {K : ℕ} (hkK : k ≤ K) (hCG : C ∈ G)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
      (sectionOf sem j hj hjA hproper hg k hk hkA hjk hp ht G C d) :=
  PairedSlotDecoder.decode_supported hkK hCG _

theorem section_diagonal {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hC : SelfVis k C) (hb : ∀ d, p d ≤ C) :
    sectionOf sem j hj hjA hproper hg k hk hkA hjk hp ht G C
      (controller sem j hj hjA k hk hkA (normalized sem j hg k hjk hp ht)).1 = C := by
  unfold sectionOf source
  rw [SourcePrefixLayer.Data.profile_diagonal]
  exact decode_reserved_ceiling hC hb

theorem section_agreement {p q : Cell D → ExtOrd}
    (hp : RespectsSemantics sem p) (hq : RespectsSemantics sem q)
    (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)
    {C' h : ExtOrd} (hG : ∀ z ∈ G, SelfVis k z)
    (hC : SelfVis k C) (hC' : SelfVis k C') (hh : h ∈ G)
    (hhC : h ≤ C) (hhC' : h ≤ C') (hag : Agree p q h) :
    Agree (sectionOf sem j hj hjA hproper hg k hk hkA hjk hp htp G C)
      (sectionOf sem j hj hjA hproper hg k hk hkA hjk hq htq G C') h := by
  obtain ⟨heG, _, heAgree, hpReach, hqReach, hcompare⟩ :=
    largestCommonCut_spec hG hC hC' hh hhC hhC' htp htq hag
  have hs := source_agreement sem j hj hjA hproper hg k hk hkA hjk
    (normalized sem j hg k hjk hp htp) (normalized sem j hg k hjk hq htq) heG heAgree
  exact hs.decode (PairedSlotDecoder.decode_witness hG hC).mono
    (PairedSlotDecoder.decode_witness hG hC').mono hpReach hqReach (fun d _ => hcompare _)

/-- The constructed two-layer operator with independent owner grade k and
support grade K. The selected whole section is a conclusion, not an input. -/
theorem exists_supported_section {K : ℕ} (hkK : k ≤ K)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (hG : ∀ z ∈ G, SelfVis K z) (hCG : C ∈ G) (hCt : C ≠ ⊤)
    (hb : ∀ d, p d ≤ C) :
    ∃ r : Cell (scheme sem j hj hjA k hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j hj hjA hproper hg k hk hkA hjk) r ∧
      (∀ d, r (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d) ∧
      (∀ d, r d ≤ C) ∧
      (∀ d, OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (r d)) := by
  have ht : ∀ d, p d ≠ ⊤ := by
    intro d hd
    exact hCt (top_le_iff.mp (hd ▸ hb d))
  have hv : ∀ z ∈ G, SelfVis k z := fun z hz => selfVis_mono (hG z hz) hkK
  exact ⟨sectionOf sem j hj hjA hproper hg k hk hkA hjk hp ht G C,
    section_lawful sem j hj hjA hproper hg k hk hkA hjk hp ht hv (hv C hCG),
    section_boundary sem j hj hjA hproper hg k hk hkA hjk hp ht hv (hv C hCG),
    section_bound sem j hj hjA hproper hg k hk hkA hjk hp ht (hv C hCG) hb,
    section_supported sem j hj hjA hproper hg k hk hkA hjk hkK hCG hp ht⟩

/-- Both coupled sections are constructed. All auxiliary capped values agree,
but no arbitrary lawful ambient on the coupled carrier is quantified here. -/
theorem exists_agreeing_sections {p q : Cell D → ExtOrd}
    (hp : RespectsSemantics sem p) (hq : RespectsSemantics sem q)
    (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)
    {C' h : ExtOrd} (hG : ∀ z ∈ G, SelfVis k z)
    (hC : SelfVis k C) (hC' : SelfVis k C') (hh : h ∈ G)
    (hhC : h ≤ C) (hhC' : h ≤ C') (hag : Agree p q h) :
    ∃ r s : Cell (scheme sem j hj hjA k hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j hj hjA hproper hg k hk hkA hjk) r ∧
      RespectsSemantics (rows sem j hj hjA hproper hg k hk hkA hjk) s ∧
      (∀ d, r (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d) ∧
      (∀ d, s (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = q d) ∧
      Agree r s h :=
  ⟨sectionOf sem j hj hjA hproper hg k hk hkA hjk hp htp G C,
    sectionOf sem j hj hjA hproper hg k hk hkA hjk hq htq G C',
    section_lawful sem j hj hjA hproper hg k hk hkA hjk hp htp hG hC,
    section_lawful sem j hj hjA hproper hg k hk hkA hjk hq htq hG hC',
    section_boundary sem j hj hjA hproper hg k hk hkA hjk hp htp hG hC,
    section_boundary sem j hj hjA hproper hg k hk hkA hjk hq htq hG hC',
    section_agreement sem j hj hjA hproper hg k hk hkA hjk hp hq htp htq
      hG hC hC' hh hhC hhC' hag⟩

end
end VaughtConjecture.Knight.PairedCoupledSections

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.CanonicalFieldLayer
section _Consolidated_012

/-! # Canonical controllers normalized over the complete field inventory

`X` retains all fields, including fields not yet present at this grade. Both
normalization and controller agreement cuts use all of `X`. Only the actual
occurrence map is projected when checking inherited-row lawfulness. The new
controller family and its selected sections are constructed, not supplied.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalFieldLayer
open Transform Value ExtOrd SourcePrefixRows SharpWitnessComposition
open PairedSlotEncoding PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (X : Type*) [Fintype X] (occ : Cell D → X)

def Profile := {p : X → ExtOrd // RespectsSemantics sem (p ∘ occ) ∧
  p ∈ CanonicalPairedProfiles.inventory X j}

instance : Fintype (Profile sem j X occ) :=
  Set.Finite.fintype (s := {p : X → ExtOrd | RespectsSemantics sem (p ∘ occ) ∧
      p ∈ CanonicalPairedProfiles.inventory X j}) (by
    apply (CanonicalPairedProfiles.inventory_finite X j).subset
    intro p h
    exact h.2)

theorem profile_short (q : Profile sem j X occ) (x : X) : Short j (q.val x) :=
  CanonicalPairedProfiles.inventory_short X j q.property.2 x

def ceiling : ExtOrd := ofOrd (Ordinal.omega0 * (2 * Fintype.card X + 1 : ℕ) + j)

theorem grid_bound {h : ExtOrd} (hh : h ∈ sourceGrid j (Fintype.card X)) :
    h ≤ ceiling j X := by
  classical
  rcases Finset.mem_insert.mp hh with rfl | hh
  · exact bot_le
  · obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hh
    have hb' : b ≤ 2 * Fintype.card X + 1 := by
      have := Finset.mem_range.mp hb
      omega
    exact ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl)

theorem profile_bound (q : Profile sem j X occ) (x : X) : q.val x ≤ ceiling j X := by
  apply (CanonicalPairedProfiles.inventory_bound X j q.property.2 x).trans
  exact ofOrd_le_ofOrd.mpr (add_le_add (by gcongr; omega) le_rfl)

theorem grid_short {h : ExtOrd} (hh : h ∈ sourceGrid j (Fintype.card X)) :
    Short j h := by
  classical
  rcases Finset.mem_insert.mp hh with rfl | hh
  · exact Or.inl rfl
  · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hh
    exact Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_mul_add]⟩)

variable (hj : 0 < j) (hA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (hg : ∀ d : Cell D, D.grade d ≤ j)

def encode {p : X → ExtOrd} (hp : RespectsSemantics sem (p ∘ occ))
    (ht : ∀ x, p x ≠ ⊤) : Profile sem j X occ := by
  refine ⟨PairedSlotEncoding.normalize j p, ?_,
    CanonicalPairedProfiles.normalize_mem_inventory X j ht⟩
  have hr := FiniteOrbitEmbedding.map_respects (hp.toBelow (A, j))
    (fun d => hg d.1) (PairedSlotIncoming.encoder_witness j (values p))
    (PairedSlotIncoming.encoder_reflects_bottom j (values p))
  have hw := hr.toRespects
    (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩)
  simpa only [Function.comp_def, PairedSlotIncoming.encoder_profile] using hw

abbrev scheme := SourceLayerCarrier.scheme D (Profile sem j X occ) j hj hA
abbrev old (d : Cell D) : Cell (scheme sem j X occ hj hA) :=
  SourceLayerCarrier.toCell D (Profile sem j X occ) j hj hA (.inl d)
abbrev controller (q : Profile sem j X occ) :=
  SourceLayerCarrier.controller D (Profile sem j X occ) j hj hA q
abbrev member := ProperBoundarySourceLayer.member D (Profile sem j X occ) j hj hA hproper
abbrev ownerEquiv := ProperBoundarySourceLayer.ownerEquiv D (Profile sem j X occ) j hj hA hproper
abbrev lower (q : Profile sem j X occ) :=
  ProperBoundarySourceLayer.lower D (Profile sem j X occ) j hj hA (fun q => q.val ∘ occ) q

def data : SourcePrefixLayer.Data (scheme sem j X occ hj hA) j X where
  base := ProperBoundarySourceLayer.base D sem (Profile sem j X occ) j hj hA hproper
  max_grade d := by
    rw [CellScheme.grade, SourceLayerCarrier.cell_eq]
    cases SourceLayerCarrier.toOcc D (Profile sem j X occ) j hj hA d with
    | inl x => exact hg x
    | inr q => exact le_rfl
  grid := sourceGrid j (Fintype.card X)
  bot_mem := sourceGrid_bot _ _
  ceiling := ceiling j X
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := grid_bound j X hh
  grid_visible _ hh := sourceGrid_visible hh
  boundary c := (member sem j X occ hj hA hproper c).val
  lower c := lower sem j X occ hj hA (member sem j X occ hj hA hproper c)
  lower_bound c d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j X occ) j hj hA d hd
    simpa only [lower, ProperBoundarySourceLayer.lower_old, Function.comp_apply] using
      profile_bound sem j X occ (member sem j X occ hj hA hproper c) (occ x)
  lower_lawful c d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j X occ) j hj hA d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff D (Profile sem j X occ) j hj hA
      (SeparatedSourceLayerCarrier.separated_of_proper D j hproper) sem x _).mpr
    change RespectsSemanticsBelow sem (D.cell x) (fun d =>
      lower sem j X occ hj hA (member sem j X occ hj hA hproper c)
        (old sem j X occ hj hA d.1))
    simpa only [lower, old, ProperBoundarySourceLayer.lower_old] using
      (member sem j X occ hj hA hproper c).property.1.toBelow (D.cell x)
  grid_agreement p q h _ hag d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j X occ) j hj hA d hd
    simpa only [lower, old, ProperBoundarySourceLayer.lower_old, Function.comp_apply]
      using hag (occ x)

abbrev rows := (data sem j X occ hj hA hproper hg).rows
abbrev source (q : Profile sem j X occ) :=
  (data sem j X occ hj hA hproper hg).profile (controller sem j X occ hj hA q)

theorem source_old (q : Profile sem j X occ) (d : Cell D) :
    source sem j X occ hj hA hproper hg q (old sem j X occ hj hA d) = q.val (occ d) := by
  rw [source, SourcePrefixLayer.Data.profile_old _ _ (SeparatedSourceLayerCarrier.old_not_full
    D (Profile sem j X occ) j hj hA
    (SeparatedSourceLayerCarrier.separated_of_proper D j hproper) d)]
  change lower sem j X occ hj hA
    (member sem j X occ hj hA hproper (controller sem j X occ hj hA q)) _ = _
  simp only [lower, member, controller, ProperBoundarySourceLayer.member_controller,
    ProperBoundarySourceLayer.lower_old, Function.comp_apply]

theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem j X occ hj hA hproper hg).E (old sem j X occ hj hA c)
      (ownerEquiv sem j X occ hj hA hproper c d) = sem.E c d := by
  rw [SourcePrefixLayer.Data.row_old _ (SeparatedSourceLayerCarrier.old_not_full
    D (Profile sem j X occ) j hj hA
    (SeparatedSourceLayerCarrier.separated_of_proper D j hproper) c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem consistent (hs : sem.IsConsistent) : (rows sem j X occ hj hA hproper hg).IsConsistent := by
  apply SourcePrefixLayer.Data.consistent
  intro d hd
  obtain ⟨c, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j X occ) j hj hA d hd
  apply (SeparatedSourceLayerCarrier.base_respects_iff D (Profile sem j X occ) j hj hA
    (SeparatedSourceLayerCarrier.separated_of_proper D j hproper) sem c _).mpr
  have he : (data sem j X occ hj hA hproper hg).base.E (old sem j X occ hj hA c) ∘
      ownerEquiv sem j X occ hj hA hproper c = sem.E c := by
    funext d
    exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d
  rw [he]
  exact hs c

theorem source_prefix (p q : Profile sem j X occ) {h : ExtOrd}
    (hh : h ∈ sourceGrid j (Fintype.card X)) (hag : Agree p.val q.val h) :
    Agree (source sem j X occ hj hA hproper hg p)
      (source sem j X occ hj hA hproper hg q) h := by
  apply (data sem j X occ hj hA hproper hg).profile_prefix hh
  change Agree (member sem j X occ hj hA hproper (controller sem j X occ hj hA p)).val
    (member sem j X occ hj hA hproper (controller sem j X occ hj hA q)).val h
  simpa only [member, controller, ProperBoundarySourceLayer.member_controller] using hag

theorem full_source_short (c : Cell (scheme sem j X occ hj hA))
    (hc : (scheme sem j X occ hj hA).scope c = A)
    (d : (scheme sem j X occ hj hA).below ((scheme sem j X occ hj hA).cell c)) :
    Short ((scheme sem j X occ hj hA).grade c) ((rows sem j X occ hj hA hproper hg).E c d) := by
  apply (data sem j X occ hj hA hproper hg).full_source_short
    (fun _ hh => grid_short j X hh) _ _ c hc d
  · intro q x hx
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j X occ) j hj hA x hx
    change Short j (lower sem j X occ hj hA (member sem j X occ hj hA hproper q)
      (old sem j X occ hj hA y))
    simpa only [lower, ProperBoundarySourceLayer.lower_old, Function.comp_apply] using
      profile_short sem j X occ (member sem j X occ hj hA hproper q) (occ y)
  · intro x hs hx
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j X occ) j hj hA x hx
    exact (hproper y (by simpa only [CellScheme.scope, SourceLayerCarrier.cell_toCell,
      SourceLayerCarrier.index] using hs)).elim

variable {p : X → ExtOrd} (hp : RespectsSemantics sem (p ∘ occ)) (ht : ∀ x, p x ≠ ⊤)
variable {G : Finset ExtOrd} {C : ExtOrd}

def sectionOf (G : Finset ExtOrd) (C : ExtOrd) (d : Cell (scheme sem j X occ hj hA)) : ExtOrd :=
  PairedSlotDecoder.decode j (values p) G C
    (source sem j X occ hj hA hproper hg (encode sem j X occ hg hp ht) d)

theorem section_old (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (d : Cell D) :
    sectionOf sem j X occ hj hA hproper hg hp ht G C (old sem j X occ hj hA d) = p (occ d) := by
  rw [sectionOf, source_old]
  exact PairedSlotDecoder.decode_normalize hG hC ht (occ d)

theorem section_lawful (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) :
    RespectsSemantics (rows sem j X occ hj hA hproper hg)
      (sectionOf sem j X occ hj hA hproper hg hp ht G C) := by
  apply (data sem j X occ hj hA hproper hg).decoded_respects
    (controller sem j X occ hj hA (encode sem j X occ hg hp ht)) le_rfl
    (PairedSlotDecoder.decode_witness hG hC) _ (full_source_short sem j X occ hj hA hproper hg)
  intro c hc
  have hc' : (scheme sem j X occ hj hA).cell c ≠ (A, j) := fun he => hc (congrArg Prod.fst he)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j X occ) j hj hA c hc'
  apply (SeparatedSourceLayerCarrier.base_respects_iff D (Profile sem j X occ) j hj hA
    (SeparatedSourceLayerCarrier.separated_of_proper D j hproper) sem x _).mpr
  change RespectsSemanticsBelow sem (D.cell x) (fun d =>
    PairedSlotDecoder.decode j (values p) G C
      (lower sem j X occ hj hA
        (member sem j X occ hj hA hproper
          (controller sem j X occ hj hA (encode sem j X occ hg hp ht)))
        (old sem j X occ hj hA d.1)))
  simp only [lower, member, controller, ProperBoundarySourceLayer.member_controller,
    ProperBoundarySourceLayer.lower_old, Function.comp_apply]
  change RespectsSemanticsBelow sem (D.cell x) (fun d =>
    PairedSlotDecoder.decode j (values p) G C (PairedSlotEncoding.normalize j p (occ d.1)))
  simpa only [PairedSlotDecoder.decode_normalize hG hC ht, Function.comp_apply] using
    hp.toBelow (D.cell x)

theorem section_bound (hC : SelfVis j C) (hb : ∀ x, p x ≤ C)
    (d : Cell (scheme sem j X occ hj hA)) :
    sectionOf sem j X occ hj hA hproper hg hp ht G C d ≤ C := by
  apply PairedSlotDecoder.decode_le hC
  intro a ha
  obtain ⟨x, hx⟩ := mem_values.mp ha
  simpa only [hx] using hb x

theorem section_supported {K : ℕ} (hjK : j ≤ K) (hCG : C ∈ G)
    (d : Cell (scheme sem j X occ hj hA)) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
      (sectionOf sem j X occ hj hA hproper hg hp ht G C d) :=
  PairedSlotDecoder.decode_supported hjK hCG _

/-- Both outer decoder parameters are held fixed. Agreement includes all
actual new controller coordinates, not just the projected old fields. -/
theorem section_agreement {q : X → ExtOrd} (hq : RespectsSemantics sem (q ∘ occ))
    (htq : ∀ x, q x ≠ ⊤) {h : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (sectionOf sem j X occ hj hA hproper hg hp ht G C)
      (sectionOf sem j X occ hj hA hproper hg hq htq G C) h := by
  obtain ⟨heG, _, heAgree, hpReach, hqReach, hcompare⟩ :=
    largestCommonCut_spec hG hC hC hh hhC hhC ht htq hag
  have hs := source_prefix sem j X occ hj hA hproper hg
    (encode sem j X occ hg hp ht) (encode sem j X occ hg hq htq) heG heAgree
  exact hs.decode (PairedSlotDecoder.decode_witness hG hC).mono
    (PairedSlotDecoder.decode_witness hG hC).mono hpReach hqReach (fun _ _ => hcompare _)

end
end VaughtConjecture.Knight.CanonicalFieldLayer

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.CanonicalFieldPrefix
section _Consolidated_013

/-! # Prefix completion on the actual canonical lower layer

Unrepresented fields remain part of the normalization inventory and of every
controller agreement cut. A repaired physical boundary is extended to those
fields by retaining their old source values, not by dropping them.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalFieldPrefix
open Transform Value ExtOrd SourcePrefixRows CanonicalFieldLayer
open CanonicalPairedInverse PairedSlotEncoding
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (X : Type*) [Fintype X] (occ : Cell D → X)
variable (hj : 0 < j) (hA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ j)

theorem exists_section (a : Profile sem j X occ)
    {p : X → ExtOrd} (hp : RespectsSemantics sem (p ∘ occ)) (ht : ∀ x, p x ≠ ⊤)
    {B : ℕ} (hB : B ≤ 2 * Fintype.card X + 1)
    (hag : ∀ x, min (a.val x) (grid j B) = min (p x) (grid j B)) :
    ∃ r : Cell (scheme sem j X occ hj hA) → ExtOrd,
      RespectsSemantics (rows sem j X occ hj hA hproper hg) r ∧
      (∀ d, r (old sem j X occ hj hA d) = p (occ d)) ∧
      ∀ d, min (r d) (grid j B) =
        min (source sem j X occ hj hA hproper hg a d) (grid j B) := by
  let F := data sem j X occ hj hA hproper hg
  let b := encode sem j X occ hg hp ht
  have hb : ∀ x, min (b.val x) (grid j B) = min (a.val x) (grid j B) :=
    CanonicalPairedProfiles.normalize_cap X j a.property.2 hag
  have hgrid : grid j B ∈ PairedSlotComparison.sourceGrid j (Fintype.card X) :=
    PairedSlotComparison.sourceGrid_endpoint hB
  have hs := source_prefix sem j X occ hj hA hproper hg b a hgrid hb
  obtain ⟨κ, hw, hread, hfix, hreach, _⟩ :=
    exists_supported_inverse a.property.2 ht hag
  have hfixGrid : ∀ z ∈ PairedSlotComparison.sourceGrid j (Fintype.card X),
      z < grid j B → κ z = z := by
    classical
    intro z hz hzB
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact hw.bot
    · obtain ⟨n, _, rfl⟩ := Finset.mem_image.mp hz
      apply hfix n
      by_contra hn
      have hBn : B ≤ n := Nat.le_of_not_gt hn
      exact (not_le_of_gt hzB) (ofOrd_le_ofOrd.mpr
        (add_le_add (by gcongr) le_rfl))
  have hfixBoundary (x : X) (hx : a.val x < grid j B) : κ (a.val x) = a.val x := by
    have hba := eq_of_cap_eq_lt (hb x).symm hx
    have hpa := eq_of_cap_eq_lt (hag x) hx
    exact (congrArg κ hba).trans ((hread x).trans hpa.symm)
  have hfixSource (d : Cell (scheme sem j X occ hj hA))
      (hd : source sem j X occ hj hA hproper hg a d < grid j B) :
      κ (source sem j X occ hj hA hproper hg a d) =
        source sem j X occ hj hA hproper hg a d := by
    by_cases he : (scheme sem j X occ hj hA).cell d = (A, j)
    · have hh : source sem j X occ hj hA hproper hg a d ∈ F.grid := by
        change F.profile (controller sem j X occ hj hA a) d ∈ F.grid
        rw [show d = (⟨d, he⟩ : SourcePrefixLayer.Controller _ j).1 from rfl,
          F.profile_new]
        exact cut_mem F.bot_mem _ _
      exact hfixGrid _ hh hd
    · obtain ⟨e, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j X occ)
        j hj hA d he
      rw [source_old] at hd ⊢
      exact hfixBoundary (occ e) hd
  have hcaps : ∀ d, min (κ (source sem j X occ hj hA hproper hg b d)) (grid j B) =
      min (source sem j X occ hj hA hproper hg a d) (grid j B) := by
    apply hs.decode hw.mono monotone_id hreach le_rfl
    intro d hd
    have he := eq_of_cap_eq_lt (hs d) hd
    rw [he, hfixSource d (he ▸ hd)]
    rfl
  have hr := SharpWitnessComposition.map_respects_of_positive_cap_agreement
    ((F.profile_respects (controller sem j X occ hj hA b)).toBelow (A, j))
    ((F.profile_respects (controller sem j X occ hj hA a)).toBelow (A, j))
    (fun d => F.max_grade d.1) (SharpWitnessComposition.boundedMap_of_witness hw)
    (ofOrd_ne_bot _) (fun d => hcaps d.1)
  refine ⟨fun d => κ (source sem j X occ hj hA hproper hg b d),
    hr.toRespects (fun d => ⟨(scheme sem j X occ hj hA).isPlan.subset_of_mem
      ((scheme sem j X occ hj hA).scope_mem_plan d), F.max_grade d⟩), ?_, hcaps⟩
  intro d
  dsimp only
  rw [source_old]
  exact hread (occ d)

/-- Completion of physical occurrences, with all other fields retained before
normalization. Injectivity is occurrence injectivity, not label injectivity. -/
theorem exists_boundary_section (hinj : Function.Injective occ) (a : Profile sem j X occ)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    {B : ℕ} (hB : B ≤ 2 * Fintype.card X + 1)
    (hag : ∀ d, min (a.val (occ d)) (grid j B) = min (p d) (grid j B)) :
    ∃ r : Cell (scheme sem j X occ hj hA) → ExtOrd,
      RespectsSemantics (rows sem j X occ hj hA hproper hg) r ∧
      (∀ d, r (old sem j X occ hj hA d) = p d) ∧
      ∀ d, min (r d) (grid j B) =
        min (source sem j X occ hj hA hproper hg a d) (grid j B) := by
  classical
  let v := Function.extend occ p a.val
  have hv (d : Cell D) : v (occ d) = p d := hinj.extend_apply p a.val d
  have hvp : RespectsSemantics sem (v ∘ occ) := by
    simpa only [Function.comp_def, hv] using hp
  have hvt : ∀ x, v x ≠ ⊤ := by
    intro x
    by_cases hx : ∃ d, occ d = x
    · obtain ⟨d, rfl⟩ := hx
      rw [hv]; exact ht d
    · rw [show v x = a.val x from Function.extend_apply' p a.val x hx]
      exact a.property.2.2 x
  have hva : ∀ x, min (a.val x) (grid j B) = min (v x) (grid j B) := by
    intro x
    by_cases hx : ∃ d, occ d = x
    · obtain ⟨d, rfl⟩ := hx
      rw [hv]; exact hag d
    · rw [show v x = a.val x from Function.extend_apply' p a.val x hx]
  obtain ⟨r, hr, hread, hcap⟩ := exists_section sem j X occ hj hA hproper hg
    a hvp hvt hB hva
  exact ⟨r, hr, fun d => (hread d).trans (hv d), hcap⟩

end
end VaughtConjecture.Knight.CanonicalFieldPrefix

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.ScopeBoundary
section _Consolidated_014

/-! # Literal restriction to a point scope without changing point names

This restriction keeps the actual ordered occurrences whose supports lie in
`B`. Every retained owner's entire lower domain is preserved. It is used before
installing a full-scope source layer on a proper mixed scope of a larger carrier.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopeBoundary
open AmalgamationPlan Transform Value ExtOrd
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (B : Finset ι) (hB : B ∈ D.plan)

def inventory : Finset (Cell D) := Finset.univ.filter (fun d => D.scope d ⊆ B)

def scheme : CellScheme B where
  plan := Plan.restrictPlan D.plan B
  isPlan := Plan.restrict_isPlan D.isPlan hB
  card := (inventory D B).card
  cell c := D.cell ((inventory D B).orderEmbOfFin rfl c)
  cell_mem c := by
    obtain ⟨hs, hk, hc⟩ := Plan.mem_gradedPlan.mp
      (D.cell_mem ((inventory D B).orderEmbOfFin rfl c))
    exact Plan.mem_gradedPlan.mpr ⟨Finset.mem_inter.mpr
      ⟨hs, Finset.mem_powerset.mpr
        (Finset.mem_filter.mp ((inventory D B).orderEmbOfFin_mem rfl c)).2⟩, hk, hc⟩

def toCell : Cell (scheme D B hB) ↪o Cell D := (inventory D B).orderEmbOfFin rfl

theorem cell_eq (d : Cell (scheme D B hB)) :
    (scheme D B hB).cell d = D.cell (toCell D B hB d) := rfl

theorem scope_bound (d : Cell (scheme D B hB)) : D.scope (toCell D B hB d) ⊆ B :=
  (Finset.mem_filter.mp ((inventory D B).orderEmbOfFin_mem rfl d)).2

theorem exhaustive {d : Cell D} (hd : D.scope d ⊆ B) : ∃ c, toCell D B hB c = d := by
  have hm : d ∈ Set.range ((inventory D B).orderEmbOfFin (k := (inventory D B).card) rfl) := by
    rw [Finset.range_orderEmbOfFin]
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩
  exact hm

def belowEquiv (BJ : Finset ι × ℕ) (hBJ : BJ.1 ⊆ B) :
    (scheme D B hB).below BJ ≃ D.below BJ :=
  Equiv.ofBijective (fun d => ⟨toCell D B hB d.1, d.2⟩) ⟨by
    intro a b hab
    exact Subtype.ext ((toCell D B hB).injective
      (congrArg (fun z : D.below BJ => z.1) hab)), by
    intro d
    obtain ⟨c, hc⟩ := exhaustive D B hB (d.2.1.trans hBJ)
    refine ⟨⟨c, ?_⟩, Subtype.ext hc⟩
    simpa only [cell_eq, hc] using d.2⟩

variable (sem : Semantics D)

def rows : Semantics (scheme D B hB) where
  E c d := sem.E (toCell D B hB c)
    (belowEquiv D B hB ((scheme D B hB).cell c) (scope_bound D B hB c) d)
  orderly c _d := sem.orderly (toCell D B hB c) _

theorem row_read (c : Cell (scheme D B hB))
    (d : (scheme D B hB).below ((scheme D B hB).cell c)) :
    (rows D B hB sem).E c d = sem.E (toCell D B hB c)
      (belowEquiv D B hB ((scheme D B hB).cell c) (scope_bound D B hB c) d) := rfl

theorem respects_iff (BJ : Finset ι × ℕ) (hBJ : BJ.1 ⊆ B)
    (p : (scheme D B hB).below BJ → ExtOrd) :
    RespectsSemanticsBelow (rows D B hB sem) BJ p ↔
      RespectsSemanticsBelow sem BJ (p ∘ (belowEquiv D B hB BJ hBJ).symm) :=
  respects_iff_of_equiv (belowEquiv D B hB BJ hBJ) (fun _ => rfl) (fun _ _ => Iff.rfl)
    (fun _ _ _ => rfl) p

theorem pullback_respects {BJ : Finset ι × ℕ} (hBJ : BJ.1 ⊆ B)
    {p : D.below BJ → ExtOrd} (hp : RespectsSemanticsBelow sem BJ p) :
    RespectsSemanticsBelow (rows D B hB sem) BJ (p ∘ belowEquiv D B hB BJ hBJ) := by
  apply (respects_iff D B hB sem BJ hBJ _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hp

theorem consistent (hs : sem.IsConsistent) : (rows D B hB sem).IsConsistent := by
  intro c
  exact pullback_respects D B hB sem (scope_bound D B hB c) (hs (toCell D B hB c))

theorem coded (hs : sem.IsCoded) : (rows D B hB sem).IsCoded := fun _ _ => hs _ _

end
end VaughtConjecture.Knight.ScopeBoundary

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.SeparatedLayerFace
section _Consolidated_015

/-! # Literal face transport through a separated full-scope layer

Proper inherited owners may have grades above the added layer. Only separation
and literal rows are used; no global predecessor grade bound is imposed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.SeparatedLayerFace
open Transform Value ExtOrd CoatomBoundaryExtension SourceLayerCarrier
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B : Finset ι}
  (D : CellScheme A) (Q : Type*) [Fintype Q] (k : ℕ) (hk : 0 < k) (hA : k ≤ A.card)
  (hs : ∀ d : Cell D, ¬ GradedLe (A, k) (D.cell d))
  (sem : Semantics D) (out : Semantics (scheme D Q k hk hA))
  (hrow : ∀ (c : Cell D) (d : D.below (D.cell c)),
    out.E (toCell D Q k hk hA (.inl c))
      (SeparatedSourceLayerCarrier.ownerEquiv D Q k hk hA hs c d) = sem.E c d)

def face {E : CellScheme B} {old : Semantics E}
    (F : ExactSemanticFace old sem) (hB : ¬ A ⊆ B) : ExactSemanticFace old out where
  map := F.map.trans ⟨fun d => toCell D Q k hk hA (.inl d),
    (old_order D Q k hk hA).injective⟩
  index d := (cell_toCell D Q k hk hA (.inl (F.map d))).trans (F.index d)
  exhaustive z hz := by
    obtain ⟨x, rfl⟩ := (enumeration D Q k hk hA).surjective z
    change ((scheme D Q k hk hA).cell (toCell D Q k hk hA x)).1 ⊆ B at hz
    rw [cell_toCell] at hz
    cases x with
    | inl d =>
      obtain ⟨e, rfl⟩ := F.exhaustive d hz
      exact ⟨e, rfl⟩
    | inr q => exact False.elim (hB hz)
  row c d := (hrow (F.map c) ⟨F.map d.1, by rw [F.index, F.index]; exact d.2⟩).trans
    (F.row c d)

include hrow in
theorem respects_iff (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, k) J)
    (p : D.below J → ExtOrd) :
    RespectsSemanticsBelow sem J p ↔ RespectsSemanticsBelow out J
      (p ∘ (HighLayerBountiful.equiv D Q k hk hA J hJ).symm) := by
  apply respects_iff_of_equiv (HighLayerBountiful.equiv D Q k hk hA J hJ)
    (fun d => (congrArg Prod.snd (HighLayerBountiful.equiv_cell D Q k hk hA J hJ d)).symm)
    (fun d e => ?_) (fun c d _ => (hrow c.1 d).symm) p
  simp only [CellScheme.scope, HighLayerBountiful.equiv_cell]

include hrow in
/-- Transport an already proved lower clause, without assuming any output
bountifulness or bounding the grades of retained proper owners. -/
theorem lift {I J : Finset ι × ℕ} (h : GradedLe I J)
    (hJ : ¬ GradedLe (A, k) J) (hl : CappedLift sem h) : CappedLift out h := by
  intro p q γ hp hq hγ hag
  have hI : ¬ GradedLe (A, k) I := fun hi => hJ (hi.trans h)
  let eI := HighLayerBountiful.equiv D Q k hk hA I hI
  let eJ := HighLayerBountiful.equiv D Q k hk hA J hJ
  have hp' : RespectsSemanticsBelow sem I (p ∘ eI) := by
    apply (respects_iff D Q k hk hA hs sem out hrow I hI _).mpr
    simpa only [eI, Function.comp_def, Equiv.apply_symm_apply] using hp
  have hq' : RespectsSemanticsBelow sem J (q ∘ eJ) := by
    apply (respects_iff D Q k hk hA hs sem out hrow J hJ _).mpr
    simpa only [eJ, Function.comp_def, Equiv.apply_symm_apply] using hq
  obtain ⟨r, hr, hcap, hread⟩ := hl (p ∘ eI) (q ∘ eJ) γ hp' hq' hγ (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm,
    (respects_iff D Q k hk hA hs sem out hrow J hJ r).mp hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (eJ.symm d)
  · intro d
    obtain ⟨e, rfl⟩ := eI.surjective d
    change r (eJ.symm (eJ (CellScheme.below.mono h e))) = p (eI e)
    rw [Equiv.symm_apply_apply]
    exact hread e

end
end VaughtConjecture.Knight.SeparatedLayerFace

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.TargetGradeLifting
section _Consolidated_016

/-! # Target-grade induction for original-cap lifting

The induction ranges over all graded pairs on one actual carrier, including
scope-raising clauses. It is not a bountifulness assumption on an unfinished
output. Literal separated-layer transport supplies the lower clauses when a
successor is installed. Native repair and independent bottom supply remain
separate construction obligations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.TargetGradeLifting
open Transform Value ExtOrd AmalgamationPlan CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  (sem : Semantics D)

/-- Every valid pair up to a target grade; no completeness assertion is included. -/
def Through (r : ℕ) : Prop :=
  ∀ {I J : Finset ι × ℕ}, I ∈ Plan.gradedPlan D.plan →
    J ∈ Plan.gradedPlan D.plan → (h : GradedLe I J) → J.2 ≤ r → CappedLift sem h

theorem zero : Through sem 0 := by
  intro I J _ hJ _ hj
  exact False.elim ((not_lt_of_ge hj) (Plan.mem_gradedPlan.mp hJ).2.1)

/-- The successor ledger requires only the genuinely new same-grade clauses.
All lower-source grade changes are constructed using the lawful upper ambient. -/
theorem successor {r : ℕ} (hprev : Through sem r)
    (hnext : ∀ (C B : Finset ι), (C, r + 1) ∈ Plan.gradedPlan D.plan →
      (B, r + 1) ∈ Plan.gradedPlan D.plan → (h : C ⊆ B) →
      CappedLift sem (show GradedLe (C, r + 1) (B, r + 1) from ⟨h, le_rfl⟩)) :
    Through sem (r + 1) := by
  rintro ⟨C, i⟩ ⟨B, j⟩ hC hB h hj
  by_cases hi : i ≤ r
  · have hBi : (B, i) ∈ Plan.gradedPlan D.plan := Plan.mem_gradedPlan.mpr
      ⟨(Plan.mem_gradedPlan.mp hB).1, (Plan.mem_gradedPlan.mp hC).2.1,
        h.2.trans (Plan.mem_gradedPlan.mp hB).2.2⟩
    exact (hprev hC hBi (show GradedLe (C, i) (B, i) from ⟨h.1, le_rfl⟩) hi).raise_target
      (h := h.1) h.2
  · have hi' : i = r + 1 := by have := h.2; dsimp only at hj this; omega
    have hj' : j = r + 1 := by have := h.2; dsimp only at hj this; omega
    subst i; subst j
    exact hnext C B hC hB h.1

/-- Restore lower labels above the owner from the already proved target-grade
induction hypothesis. The lower ambient is constructed by the splice theorem.
The lawful owner-capped repair is an internal composition input, not a claim
that its source producer has been supplied. -/
theorem restore {C B : Finset ι} {j : ℕ} (hprev : Through sem j)
    (hC : (C, j) ∈ Plan.gradedPlan D.plan) (hB : (B, j) ∈ Plan.gradedPlan D.plan)
    (hCB : C ⊆ B)
    {p : D.below (C, j + 1) → ExtOrd} {u q : D.below (B, j + 1) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (C, j + 1) p)
    (hu : RespectsSemanticsBelow sem (B, j + 1) u)
    {M γ : ExtOrd} (hM : SelfVis (j + 1) M) (hγM : γ ≤ M)
    (hread : ∀ d, u (CellScheme.below.mono
      (show GradedLe (C, j + 1) (B, j + 1) from ⟨hCB, le_rfl⟩) d) = min (p d) M)
    (hmax : ∀ d : D.below (C, j + 1), D.grade d.1 = j + 1 → p d ≤ M)
    (hcap : ∀ d, min (u d) γ = min (q d) γ) :
    ∃ r, RespectsSemanticsBelow sem (B, j + 1) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ d, r (CellScheme.below.mono
        (show GradedLe (C, j + 1) (B, j + 1) from ⟨hCB, le_rfl⟩) d) = p d := by
  obtain ⟨r, hr, hread', hcap', _⟩ := SingleFaceTailRestoration.exists_restore sem hCB
    (hprev hC hB ⟨hCB, le_rfl⟩ le_rfl) hp hu hM hread hmax
  exact ⟨r, hr, fun d => (GradeTailRestoration.cap_below (hcap' d) hγM).trans (hcap d), hread'⟩

/-- The induction invariant gives bountifulness of the actual grade-cut
semantics, not of the unfilled full carrier. The cut retains the point plan;
this statement does not add missing higher owners. -/
theorem gradeCut_bountiful {r : ℕ} (hr : 0 < r) (hprev : Through sem r) :
    (GradeCutBoundary.rows D r sem).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
    (fun d => GradeCutBoundary.grade_bound D r d) hr
  intro C B i hC hB hi hCB
  apply (GradeCutLifting.lift_iff sem r
    (show GradedLe (C, i) (B, i) from ⟨hCB, le_rfl⟩) hi).mpr
  exact hprev hC hB ⟨hCB, le_rfl⟩ hi

section Transport
variable (Q : Type*) [Fintype Q] (k : ℕ) (hk : 0 < k) (hA : k ≤ A.card)
  (hs : ∀ d : Cell D, ¬ GradedLe (A, k) (D.cell d))
  (out : Semantics (SourceLayerCarrier.scheme D Q k hk hA))
  (hrow : ∀ (c : Cell D) (d : D.below (D.cell c)),
    out.E (SourceLayerCarrier.toCell D Q k hk hA (.inl c))
      (SeparatedSourceLayerCarrier.ownerEquiv D Q k hk hA hs c d) = sem.E c d)

include hrow in
/-- Transfer the complete lower induction invariant through literal installation.
Retained proper owners may be above the new grade; only full-scope separation
is used. The generic row premise must be discharged by the concrete installer. -/
theorem through_separated {r : ℕ} (hrk : r < k) (hprev : Through sem r) :
    Through out r := by
  intro I J hI hJ h hj
  apply SeparatedLayerFace.lift D Q k hk hA hs sem out hrow h
    (fun hn => (not_le_of_gt hrk) (hn.2.trans hj))
  exact hprev hI hJ h hj
end Transport

end
end VaughtConjecture.Knight.TargetGradeLifting

end

end _Consolidated_016
