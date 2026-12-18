/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer037
public import VaughtConjecture.Layer039
public import VaughtConjecture.Layer041
public import VaughtConjecture.Layer090
public import VaughtConjecture.Layer091
public import VaughtConjecture.Layer107
public import VaughtConjecture.Layer108
public import VaughtConjecture.Layer113
public import VaughtConjecture.Layer115
public import VaughtConjecture.Layer122
public import VaughtConjecture.Layer126
public import VaughtConjecture.Layer136

/-!
# `VaughtConjecture.Layer138`

DAG-level consolidated bundle of 25 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.CanonicalRecursiveAmbient
section _Consolidated_001

/-! # Arbitrary ambient extraction on the recursive successor

Actual availability chooses a source row; its clipped locality witness reads
the entire target-local cap vector. No canonical-ambient hypothesis or supplied
serving controller is used. Higher proper owners outside the target stay in
the carrier without entering this domain.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CanonicalRecursiveAmbient

open Transform Value ExtOrd SourcePrefixRows CanonicalRecursiveSuccessorRows
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))

private def seed : Profile sem n :=
  CanonicalRecursiveInventory.encode sem (n + 1) (p := fun _ => ⊥)
    ((RespectsSemantics.bot sem).toBelow (A, (n + 4))) (fun _ => bot_ne_top)

abbrev target := (carrier sem n hA).below (A, (n + 4))

/-- An arbitrary active ambient has a genuine source-family representation
at the original cap, with a constructed first reaching grid cut. -/
theorem exists_capped_source {q : target sem n hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem n hA hp P) (A, (n + 4)) q)
    (d : target sem n hA)
    (hd : (carrier sem n hA).grade d.1 = (n + 4))
    {γ : ExtOrd} (hγ : SelfVis (n + 4) γ) (hb : γ ≠ ⊥) (hactive : γ ≤ q d) :
    ∃ (a : Profile sem n) (τ : ExtOrd → ExtOrd) (h : ExtOrd),
      Witness (gTop (n + 4)) τ ∧ (∀ x, τ x ≤ γ) ∧
      τ (ceiling (D := D) n) = γ ∧
      h ∈ grid (D := D) n ∧ SelfVis (n + 4) h ∧ ⊥ < h ∧
      h ≤ ceiling (D := D) n ∧ τ h = γ ∧
      (∀ z ∈ grid (D := D) n, z < h → τ z < γ) ∧
      (∀ x : target sem n hA,
        τ (source sem n hA hp P a x.1) = min (q x) γ) ∧
      RespectsSemanticsBelow (rows sem n hA hp P) (A, (n + 4))
        (fun x => τ (source sem n hA hp P a x.1)) := by
  let F := data sem n hA hp P
  obtain ⟨c, τ, _, hτ, hbound, hC, hread⟩ := ScopedSourcePrefixAmbient.exists_active_source F
    (controller sem n hA (seed sem n)) hq d hd hγ hactive
  let a := member sem n hA hp c
  have ha : controller sem n hA a = c :=
    (controllerEquiv sem n hA hp).apply_symm_apply c
  have hr (x : target sem n hA) :
      τ (source sem n hA hp P a x.1) = min (q x) γ := by
    change τ (F.profile (controller sem n hA a) x.1) = _
    rw [ha]
    exact hread x
  obtain ⟨h, hh, hv, hpos, hc, he, hm⟩ :=
    ScopedSourcePrefixAmbient.exists_first_cut F hτ hb hbound hC
  refine ⟨a, τ, h, hτ, hbound, hC, hh, hv, hpos, hc, he, hm, hr, ?_⟩
  have hf : (fun x : target sem n hA =>
      τ (source sem n hA hp P a x.1)) =
      (fun x => min (q x) γ) := funext hr
  rw [hf]
  exact hq.cap hγ

/-- Cap agreement with a prescribed owner above the cap supplies activation.
This uses the actual inclusion of the prescribed lower domain. -/
theorem prescribed_owner_active {CI : Finset ι × ℕ} (hCI : GradedLe CI (A, (n + 4)))
    {p : (carrier sem n hA).below CI → ExtOrd}
    {q : target sem n hA → ExtOrd} {γ : ExtOrd}
    (hag : ∀ x : (carrier sem n hA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (carrier sem n hA).below CI) (hpd : γ < p d) :
    γ ≤ q ⟨d.1, d.2.trans hCI⟩ :=
  (AmbientGradeCharts.cap_reaches_iff (hag d)).mp hpd.le

/-- Source extraction for an active prescribed owner, at the original cap.
Literal restoration above that cap is not asserted here. -/
theorem exists_source_of_prescribed_owner {CI : Finset ι × ℕ}
    (hCI : GradedLe CI (A, (n + 4)))
    {p : (carrier sem n hA).below CI → ExtOrd}
    {q : target sem n hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem n hA hp P) (A, (n + 4)) q)
    {γ : ExtOrd} (hγ : SelfVis (n + 4) γ) (hb : γ ≠ ⊥)
    (hag : ∀ x : (carrier sem n hA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (carrier sem n hA).below CI)
    (hd : (carrier sem n hA).grade d.1 = (n + 4)) (hpd : γ < p d) :
    ∃ (a : Profile sem n) (τ : ExtOrd → ExtOrd),
      Witness (gTop (n + 4)) τ ∧ (∀ x, τ x ≤ γ) ∧
      (∀ x : target sem n hA,
        τ (source sem n hA hp P a x.1) = min (q x) γ) ∧
      (∀ x : (carrier sem n hA).below CI,
        τ (source sem n hA hp P a x.1) = min (p x) γ) ∧
      RespectsSemanticsBelow (rows sem n hA hp P) (A, (n + 4))
        (fun x => τ (source sem n hA hp P a x.1)) := by
  have hactive := prescribed_owner_active sem n hA hCI hag d hpd
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hr, hl⟩ :=
    exists_capped_source sem n hA hp P hq
      ⟨d.1, d.2.trans hCI⟩ hd hγ hb hactive
  refine ⟨a, τ, hτ, hbound, hr, ?_, hl⟩
  intro x
  exact (hr ⟨x.1, x.2.trans hCI⟩).trans (hag x).symm

end
end VaughtConjecture.Knight.CanonicalRecursiveAmbient

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.CanonicalRecursiveBoundaryTransport
section _Consolidated_002

/-! # Exact proper-boundary transport through the recursive semantics

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveBoundaryTransport
open Transform Value ExtOrd CanonicalRecursiveContract
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D)

theorem plan_eq (m : ℕ) (hm : m ≤ A.card) :
    (CanonicalRecursiveInventory.scheme sem m hm).plan = D.plan := by
  induction m with
  | zero => rfl
  | succ m ih => exact ih (Nat.le_of_succ_le hm)

def properEquiv : (n : ℕ) → (hA : n + 3 ≤ A.card) →
    (J : Finset ι × ℕ) → ¬ A ⊆ J.1 → D.below J ≃ (carrier sem n hA).below J
  | 0, hA, J, hJ => CanonicalRecursiveSeedSections.properEquiv sem hA J hJ
  | n + 1, hA, J, hJ =>
    (properEquiv n (Nat.le_of_succ_le hA) J hJ).trans
      (CanonicalRecursiveSuccessorSections.equiv sem n hA J (fun h => hJ h.1))

theorem properEquiv_val (n : ℕ) (hA : n + 3 ≤ A.card)
    (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (d : D.below J) :
    (properEquiv sem n hA J hJ d).1 = boundary sem n hA d.1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    exact congrArg (CanonicalRecursiveSuccessorRows.old sem n hA)
      (ih (Nat.le_of_succ_le hA))

theorem proper_respects_iff (hp : ∀ d : Cell D, D.scope d ≠ A)
    (n : ℕ) (hA : n + 3 ≤ A.card) (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1)
    (p : D.below J → ExtOrd) :
    RespectsSemanticsBelow sem J p ↔
      RespectsSemanticsBelow (CanonicalRecursiveSemantics.rows sem hp n hA) J
        (p ∘ (properEquiv sem n hA J hJ).symm) := by
  induction n with
  | zero => exact CanonicalRecursiveSeedSections.proper_respects_iff sem hA hp J hJ p
  | succ n ih =>
    exact (ih (Nat.le_of_succ_le hA)).trans
      (CanonicalRecursiveSuccessorSections.respects_iff sem n hA hp
        (CanonicalRecursiveSemantics.state sem hp n (Nat.le_of_succ_le hA)) J
        (fun h => hJ h.1) _)

theorem pullback_respects (hp : ∀ d : Cell D, D.scope d ≠ A)
    (n : ℕ) (hA : n + 3 ≤ A.card) (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1)
    {p : (carrier sem n hA).below J → ExtOrd}
    (hpr : RespectsSemanticsBelow (CanonicalRecursiveSemantics.rows sem hp n hA) J p) :
    RespectsSemanticsBelow sem J (p ∘ properEquiv sem n hA J hJ) := by
  apply (proper_respects_iff sem hp n hA J hJ _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hpr

/-- Proper targets retain all original rows and all original lifting clauses. -/
theorem proper_lift (hp : ∀ d : Cell D, D.scope d ≠ A)
    (n : ℕ) (hA : n + 3 ≤ A.card) {I J : Finset ι × ℕ}
    (h : GradedLe I J) (hJ : ¬ A ⊆ J.1)
    (hl : CoatomBoundaryExtension.CappedLift sem h) :
    CoatomBoundaryExtension.CappedLift (CanonicalRecursiveSemantics.rows sem hp n hA) h := by
  intro p q γ hpr hqr hγ hag
  have hI : ¬ A ⊆ I.1 := fun hi => hJ (hi.trans h.1)
  let eI := properEquiv sem n hA I hI
  let eJ := properEquiv sem n hA J hJ
  have hm (d : D.below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := by
    apply Subtype.ext
    exact (properEquiv_val sem n hA J hJ _).trans
      (properEquiv_val sem n hA I hI d).symm
  obtain ⟨r, hr, hc, hread⟩ := hl (p ∘ eI) (q ∘ eJ) γ
    (pullback_respects sem hp n hA I hI hpr)
    (pullback_respects sem hp n hA J hJ hqr) hγ
    (fun d => by simpa only [Function.comp_apply, hm] using hag (eI d))
  refine ⟨r ∘ eJ.symm, (proper_respects_iff sem hp n hA J hJ r).mp hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hc (eJ.symm d)
  · intro d
    have hd : eJ.symm (CellScheme.below.mono h d) =
        CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, hd, hread]
    exact congrArg p (eI.apply_symm_apply d)

end
end VaughtConjecture.Knight.CanonicalRecursiveBoundaryTransport

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CanonicalRecursiveCoverage
section _Consolidated_003

/-! # Actual index coverage of the recursive canonical inventory

Every positive constructed full grade has a controller, constructed from the
bottom profile. Proper indices retain their original witnesses. No catalogue
nonemptiness or output completeness is an additional assumption.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveCoverage
open AmalgamationPlan Transform Value ExtOrd
noncomputable section

def bottomProfile {ι X : Type*} [DecidableEq ι] [Fintype X]
    {A : Finset ι} {D : CellScheme A} (sem : Semantics D) (j : ℕ) (occ : Cell D → X) :
    CanonicalFieldLayer.Profile sem j X occ := by
  refine ⟨fun _ => ⊥, ⟨?_, ?_, ?_⟩, rfl, fun _ => bot_ne_top⟩
  · intro d
    exact (extVisibilityReplace_bot _ _).symm
  · intro c
    simpa only [Function.comp_apply, min_self] using TransformsTo.to_bot (sem.E c)
  · intro _ b _ _
    exact ⟨b, rfl, le_rfl⟩

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D)

def bottom (j : ℕ) : CanonicalRecursiveInventory.Profile sem j := by
  rcases j with _ | _ | _ | j
  · exact PUnit.unit
  · exact bottomProfile _ _ _
  · exact bottomProfile _ _ _
  · exact bottomProfile _ _ _

theorem full_index (n : ℕ) (hn : n ≤ A.card) (j : ℕ) (hj : 0 < j) (hjn : j ≤ n) :
    ∃ d : Cell (CanonicalRecursiveInventory.scheme sem n hn),
      (CanonicalRecursiveInventory.scheme sem n hn).cell d = (A, j) := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hj)
  obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hjn
  exact ⟨RecursiveSourceCarrier.retained D (CanonicalRecursiveInventory.Profile sem)
    i t hn (bottom sem (i + 1)),
    RecursiveSourceCarrier.retained_cell D (CanonicalRecursiveInventory.Profile sem)
      i t hn (bottom sem (i + 1))⟩

theorem grade_bound (n : ℕ) (hn : n ≤ A.card)
    (hg : ∀ d : Cell D, D.grade d ≤ n)
    (d : Cell (CanonicalRecursiveInventory.scheme sem n hn)) :
    (CanonicalRecursiveInventory.scheme sem n hn).grade d ≤ n := by
  rcases RecursiveSourceCarrier.classify D (CanonicalRecursiveInventory.Profile sem) n hn d
    with ⟨c, rfl⟩ | ⟨j, _, hj, he⟩
  · exact (congrArg Prod.snd
      (CanonicalRecursiveInventory.boundary_cell sem n hn c)).le.trans (hg c)
  · exact (congrArg Prod.snd he).le.trans hj

/-- Completeness through the constructed height, not at the still absent apex. -/
theorem complete_through (n : ℕ) (hn : n ≤ A.card)
    (hc : ∀ J ∈ Plan.gradedPlan D.plan, J.1 ≠ A → ∃ d : Cell D, D.cell d = J)
    (J : Finset ι × ℕ)
    (hJ : J ∈ Plan.gradedPlan (CanonicalRecursiveInventory.scheme sem n hn).plan)
    (hj : J.2 ≤ n) :
    ∃ d, (CanonicalRecursiveInventory.scheme sem n hn).cell d = J := by
  have hm : J ∈ Plan.gradedPlan D.plan := by
    simpa only [CanonicalRecursiveBoundaryTransport.plan_eq] using hJ
  by_cases hs : J.1 = A
  · obtain ⟨d, hd⟩ := full_index sem n hn J.2 (Plan.mem_gradedPlan.mp hm).2.1 hj
    exact ⟨d, hd.trans (Prod.ext hs.symm rfl)⟩
  · obtain ⟨d, hd⟩ := hc J hm hs
    exact ⟨CanonicalRecursiveInventory.boundary sem n hn d,
      (CanonicalRecursiveInventory.boundary_cell sem n hn d).trans hd⟩

end
end VaughtConjecture.Knight.CanonicalRecursiveCoverage

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CanonicalRecursiveLifting
section _Consolidated_004

/-! # Recursive lifting: inherited targets and vertical pasting

Inherited lifting is transported by actual row and occurrence equations, not
catalogue equivalence. Vertical pasting retains the original upper-visible
cap and requires no bountifulness of the new output.
The active new-grade proper-face lift is not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveLifting
open Transform Value ExtOrd CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))
open CanonicalRecursiveSuccessorRows CanonicalRecursiveSuccessorSections

/-- Every target omitting the new controller index transports its full
single-face lifting clause from the actual predecessor semantics. -/
theorem inherited_lift {I J : Finset ι × ℕ} (h : GradedLe I J)
    (hJ : ¬ GradedLe (A, n + 4) J) (hb : CappedLift P.rows h) :
    CappedLift (rows sem n hA hp P) h := by
  intro p q γ hpr hqr hγ hag
  have hI : ¬ GradedLe (A, n + 4) I := fun hi => hJ (hi.trans h)
  let eI := equiv sem n hA I hI
  let eJ := equiv sem n hA J hJ
  have pull (B : Finset ι × ℕ) (hB : ¬ GradedLe (A, n + 4) B)
      (u : (carrier sem n hA).below B → ExtOrd)
      (hu : RespectsSemanticsBelow (rows sem n hA hp P) B u) :
      RespectsSemanticsBelow P.rows B (u ∘ equiv sem n hA B hB) := by
    apply (respects_iff sem n hA hp P B hB _).mpr
    simpa only [Function.comp_def, Equiv.apply_symm_apply] using hu
  have hm (d : (predecessor sem n hA).below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  obtain ⟨r, hr, hcap, hread⟩ := hb (p ∘ eI) (q ∘ eJ) γ
    (pull I hI p hpr) (pull J hJ q hqr) hγ (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm, (respects_iff sem n hA hp P J hJ r).mp hr,
    fun d => ?_, fun d => ?_⟩
  · simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (eJ.symm d)
  · have hd : eJ.symm (CellScheme.below.mono h d) =
        CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, hd, hread]
    exact congrArg p (eI.apply_symm_apply d)

theorem lower_lift {I J : Finset ι × ℕ} (h : GradedLe I J) (hJ : J.2 ≤ n + 3)
    (hb : CappedLift P.rows h) : CappedLift (rows sem n hA hp P) h :=
  inherited_lift sem n hA hp P h (fun he => by have := he.2; omega) hb

/-- Vertical lifting uses the fixed rows at the original upper-visible cap;
it does not demand positive upward continuation of every lower state. -/
theorem same_scope_lift {B : Finset ι} {i j : ℕ} (h : GradedLe (B, i) (B, j)) :
    CappedLift (rows sem n hA hp P) h := bountiful_same_scope _ h

end
end VaughtConjecture.Knight.CanonicalRecursiveLifting

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.CanonicalRecursiveLiteralRows
section _Consolidated_005

/-! # Literal boundary rows on the recursive inventory

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveLiteralRows
open Transform Value ExtOrd CanonicalRecursiveContract
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hp : ∀ d : Cell D, D.scope d ≠ A)

theorem row (n : ℕ) (hA : n + 3 ≤ A.card) (c : Cell D) (d : D.below (D.cell c)) :
    (CanonicalRecursiveSemantics.rows sem hp n hA).E (boundary sem n hA c)
      ⟨boundary sem n hA d.1, by
        rw [CanonicalRecursiveInventory.boundary_cell, CanonicalRecursiveInventory.boundary_cell]
        exact d.2⟩ = sem.E c d := by
  induction n with
  | zero =>
    let h2 := CanonicalRecursiveSeedRows.two_le hA
    let h1 := CanonicalPairLocalSections.one_le h2
    let cp := CanonicalPairLocalSections.original sem h2 c
    let dp : (CanonicalRecursiveSeedRows.predecessor sem hA).below
        ((CanonicalRecursiveSeedRows.predecessor sem hA).cell cp) :=
      ⟨CanonicalPairLocalSections.original sem h2 d.1, by
        simpa only [cp, CanonicalPairLocalSections.original, CanonicalPairBoundary.old,
          GradeCutPairCarrier.old, GradeCutPairCarrier.cell_idx, GradeCutPairCarrier.idx]
          using d.2⟩
    exact (CanonicalRecursiveSeedRows.inherited_row sem hA hp cp dp).trans
      (GradeCutPairRows.old_row D _ _ 1 2 (by decide) h1 (by decide) h2 hp (by decide)
        sem (CanonicalPairLocalSections.smallRows sem h2 hp) c d)
  | succ n ih =>
    let hn := Nat.le_of_succ_le hA
    let c' := boundary sem n hn c
    let d' : (carrier sem n hn).below ((carrier sem n hn).cell c') :=
      ⟨boundary sem n hn d.1, by
        rw [CanonicalRecursiveInventory.boundary_cell, CanonicalRecursiveInventory.boundary_cell]
        exact d.2⟩
    exact (CanonicalRecursiveSuccessorRows.inherited_row sem n hA hp
      (CanonicalRecursiveSemantics.state sem hp n hn) c' d').trans (ih hn)

end
end VaughtConjecture.Knight.CanonicalRecursiveLiteralRows

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.CanonicalRecursiveFace
section _Consolidated_006

/-! # Exact faces survive ordinary full-scope recursion

This is occurrence-level transport for composing the ordinary constructor
across scopes. Entire old lower domains and rows are retained; no shortness
or bound on the grades of inherited owners is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveFace
open Transform Value ExtOrd CanonicalRecursiveContract
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B : Finset ι}
variable {D : CellScheme A} {E : CellScheme B}
variable {sem : Semantics D} {old : Semantics E}
variable (F : ExactSemanticFace old sem) (hB : ¬ A ⊆ B)
variable (hp : ∀ d : Cell D, D.scope d ≠ A) (n : ℕ) (hA : n + 3 ≤ A.card)

def face : ExactSemanticFace old (CanonicalRecursiveSemantics.rows sem hp n hA) where
  map := F.map.trans (boundary sem n hA).toEmbedding
  index c := (CanonicalRecursiveInventory.boundary_cell sem (n + 3) hA (F.map c)).trans
    (F.index c)
  exhaustive z hz := by
    rcases RecursiveSourceCarrier.classify D (CanonicalRecursiveInventory.Profile sem)
      (n + 3) hA z with ⟨d, rfl⟩ | ⟨j, _, _, he⟩
    · have hd : D.scope d ⊆ B := by
        change (D.cell d).1 ⊆ B
        change ((carrier sem n hA).cell (boundary sem n hA d)).1 ⊆ B at hz
        simpa only [CanonicalRecursiveInventory.boundary_cell] using hz
      obtain ⟨c, rfl⟩ := F.exhaustive d hd
      exact ⟨c, rfl⟩
    · change ((carrier sem n hA).cell z).1 ⊆ B at hz
      rw [he] at hz
      exact (hB hz).elim
  row c d := (CanonicalRecursiveLiteralRows.row sem hp n hA (F.map c)
    (F.belowMap c d)).trans (F.row c d)

theorem map_order (hF : StrictMono F.map) : StrictMono (face F hB hp n hA).map :=
  (boundary sem n hA).strictMono.comp hF

end
end VaughtConjecture.Knight.CanonicalRecursiveFace

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.CanonicalRecursivePrefix
section _Consolidated_007

/-! # Supported source-prefix completion on the recursive successor

The proper old-boundary repair is normalized and decoded by a constructed
supported inverse. Every recursive controller and every retained old occurrence
keeps its source-grid cap. Lawfulness concerns the actual current lower domain;
retained proper owners above it are not incorrectly assumed to have low grade.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursivePrefix
open Transform Value ExtOrd SourcePrefixRows CanonicalRecursiveSuccessorRows
open CanonicalPairedInverse PairedSlotEncoding
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))

/-- The repair is an old-boundary input; its whole recursive extension,
supported inverse and all auxiliary source-cap equations are constructed. -/
theorem exists_section
    (a : Profile sem n)
    {p : Cell D → ExtOrd}
    (hpr : RespectsSemanticsBelow sem (A, (n + 4)) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤)
    {B : ℕ} (hB : B ≤ 2 * Fintype.card (Cell D) + 1)
    (hag : ∀ d, min (a.val d) (CanonicalPairedInverse.grid (n + 4) B) =
      min (p d) (CanonicalPairedInverse.grid (n + 4) B)) :
    ∃ r : Cell (carrier sem n hA) → ExtOrd,
      RespectsSemanticsBelow (rows sem n hA hp P) (A, (n + 4)) (fun d => r d.1) ∧
      (∀ d, r (boundary sem n hA d) = p d) ∧
      (∀ d, min (r d) (CanonicalPairedInverse.grid (n + 4) B) =
        min (source sem n hA hp P a d) (CanonicalPairedInverse.grid (n + 4) B)) := by
  let F := data sem n hA hp P
  let b := CanonicalRecursiveInventory.encode sem (n + 1) hpr ht
  have hb : ∀ d, min (b.val d) (CanonicalPairedInverse.grid (n + 4) B) =
      min (a.val d) (CanonicalPairedInverse.grid (n + 4) B) :=
    CanonicalPairedProfiles.normalize_cap (Cell D) (n + 4) a.property.2 hag
  have hgrid : CanonicalPairedInverse.grid (n + 4) B ∈
      CanonicalRecursiveSuccessorRows.grid (D := D) n :=
    PairedSlotComparison.sourceGrid_endpoint hB
  have hsource := source_agreement_all sem n hA hp P
    b a hgrid hb
  obtain ⟨κ, hw, hread, hfix, hreach, _⟩ :=
    CanonicalPairedInverse.exists_supported_inverse a.property.2 ht hag
  have hfixGrid : ∀ z ∈ CanonicalRecursiveSuccessorRows.grid (D := D) n,
      z < CanonicalPairedInverse.grid (n + 4) B → κ z = z := by
    classical
    intro z hz hzB
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact hw.bot
    · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hz
      apply hfix b
      by_contra hn
      have hBn : B ≤ b := Nat.le_of_not_gt hn
      have he : CanonicalPairedInverse.grid (n + 4) B ≤
          CanonicalPairedInverse.grid (n + 4) b :=
        ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl)
      exact (not_le_of_gt hzB) he
  have hfixBoundary : ∀ d, a.val d < CanonicalPairedInverse.grid (n + 4) B →
      κ (a.val d) = a.val d := by
    intro d hd
    have hba : a.val d = b.val d := eq_of_cap_eq_lt (hb d).symm hd
    have hpa : a.val d = p d := eq_of_cap_eq_lt (hag d) hd
    calc
      κ (a.val d) = κ (b.val d) := congrArg κ hba
      _ = p d := hread d
      _ = a.val d := hpa.symm
  have hguard : CanonicalPairedInverse.grid (n + 4) B ≤ gTop (n + 4) (n + 4) := by
    rw [gTop_of_le le_rfl]
    exact le_top
  have hcaps := OrbitPrefixSupport.decode_agree hw (grid_visible (n + 4) B) hguard hreach
    hfixGrid hfixBoundary (source_supported sem n hA hp P a)
    hsource
  have hpos : CanonicalPairedInverse.grid (n + 4) B ≠ ⊥ := ofOrd_ne_bot _
  have hwhole := SharpWitnessComposition.map_respects_of_positive_cap_agreement
    (F.profile_respects (controller sem n hA b))
    (F.profile_respects (controller sem n hA a))
    (fun d => d.2.2) (SharpWitnessComposition.boundedMap_of_witness hw)
    hpos (fun d => hcaps d.1)
  refine ⟨fun d => κ (source sem n hA hp P b d),
    hwhole, ?_, hcaps⟩
  intro d
  dsimp only
  rw [source_boundary]
  exact hread d

end
end VaughtConjecture.Knight.CanonicalRecursivePrefix

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.CanonicalRecursiveCutPrefix
section _Consolidated_008

/-! # Current-boundary repair with the complete persistent field inventory

Only the actual grade cut participates in old-face completion. Every other
original field is retained before normalization, so controller caps continue
to refer to the same full inventory.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveCutPrefix
open Transform Value ExtOrd CanonicalRecursiveSuccessorRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))

abbrev cut := GradeCutBoundary.scheme D (n + 4)
abbrev cutRows := GradeCutBoundary.rows D (n + 4) sem
abbrev occurrence := GradeCutBoundary.toCell D (n + 4)

def oldTarget (d : Cell (cut (D := D) n)) : CanonicalRecursiveAmbient.target sem n hA :=
  ⟨boundary sem n hA (occurrence (D := D) n d), by
    have he : (carrier sem n hA).cell (boundary sem n hA (occurrence (D := D) n d)) =
        D.cell (occurrence (D := D) n d) :=
      CanonicalRecursiveInventory.boundary_cell sem (n + 4) hA _
    rw [he]
    exact ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _), GradeCutBoundary.grade_bound D _ d⟩⟩

theorem oldTarget_cell (d : Cell (cut (D := D) n)) :
    (carrier sem n hA).cell (oldTarget sem n hA d).1 = (cut (D := D) n).cell d :=
  CanonicalRecursiveInventory.boundary_cell sem (n + 4) hA _

theorem exists_section (a : Profile sem n)
    {p : Cell (cut (D := D) n) → ExtOrd} (hpr : RespectsSemantics (cutRows sem n) p)
    (ht : ∀ d, p d ≠ ⊤) {B : ℕ} (hB : B ≤ 2 * Fintype.card (Cell D) + 1)
    (hag : ∀ d, min (a.val (occurrence (D := D) n d)) (CanonicalPairedInverse.grid (n + 4) B) =
      min (p d) (CanonicalPairedInverse.grid (n + 4) B)) :
    ∃ r : Cell (carrier sem n hA) → ExtOrd,
      RespectsSemanticsBelow (rows sem n hA hp P) (A, n + 4) (fun d => r d.1) ∧
      (∀ d, r (oldTarget sem n hA d).1 = p d) ∧
      ∀ d, min (r d) (CanonicalPairedInverse.grid (n + 4) B) =
        min (source sem n hA hp P a d) (CanonicalPairedInverse.grid (n + 4) B) := by
  classical
  let occ := occurrence (D := D) n
  let v := Function.extend occ p a.val
  have hv (d) : v (occ d) = p d := occ.injective.extend_apply p a.val d
  have hvp : RespectsSemantics (cutRows sem n) (v ∘ occ) := by
    simpa only [Function.comp_def, hv] using hpr
  have hl := (GradeCutBoundary.respects_iff D (n + 4) sem (A, n + 4) le_rfl _).mp
    (hvp.toBelow (A, n + 4))
  have hvl : RespectsSemanticsBelow sem (A, n + 4) (fun d => v d.1) := by
    convert hl using 1
    funext d
    exact (congrArg v (congrArg Subtype.val
      ((GradeCutBoundary.belowEquiv D (n + 4) (A, n + 4) le_rfl).apply_symm_apply d))).symm
  have hvt : ∀ x, v x ≠ ⊤ := by
    intro x
    by_cases hx : ∃ d, occ d = x
    · obtain ⟨d, rfl⟩ := hx
      rw [hv]; exact ht d
    · rw [show v x = a.val x from Function.extend_apply' p a.val x hx]
      exact a.property.2.2 x
  have hva : ∀ x, min (a.val x) (CanonicalPairedInverse.grid (n + 4) B) =
      min (v x) (CanonicalPairedInverse.grid (n + 4) B) := by
    intro x
    by_cases hx : ∃ d, occ d = x
    · obtain ⟨d, rfl⟩ := hx
      rw [hv]; exact hag d
    · rw [show v x = a.val x from Function.extend_apply' p a.val x hx]
  obtain ⟨r, hr, hread, hcap⟩ :=
    CanonicalRecursivePrefix.exists_section sem n hA hp P a hvl hvt hB hva
  exact ⟨r, hr, fun d => (hread (occ d)).trans (hv d), hcap⟩

end
end VaughtConjecture.Knight.CanonicalRecursiveCutPrefix

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.CanonicalRecursiveOwnerLift
section _Consolidated_009

/-! # Constructed active-owner capped lifting on the recursive successor

Owner alignment and old-face completion run on the current boundary cut.
The complete persistent field inventory is retained before recursive prefix
completion. Arbitrary target-local ambient caps survive at every coordinate.
Literal lower restoration is the next composition step.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveOwnerLift
open Transform Value ExtOrd SharpWitnessComposition CoatomBoundaryExtension
open CanonicalRecursiveSuccessorRows CanonicalRecursiveCutPrefix
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))

theorem exists_owner_capped_lift
    (c : Cell (cut (D := D) n)) (hc : (cut (D := D) n).grade c = n + 4)
    {p : (cut (D := D) n).below ((cut (D := D) n).cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow (cutRows sem n) ((cut (D := D) n).cell c) p)
    {q : CanonicalRecursiveAmbient.target sem n hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem n hA hproper P) (A, n + 4) q)
    {γ : ExtOrd} (hγ : SelfVis (n + 4) γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e, min (p e) γ = min (q (oldTarget sem n hA e.1)) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell (cut (D := D) n),
      GradedLe ((cut (D := D) n).cell d) U ∨ GradedLe ((cut (D := D) n).cell d) V)
    (hcU : GradedLe ((cut (D := D) n).cell c) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell (cut (D := D) n), GradedLe ((cut (D := D) n).cell d) U →
      GradedLe ((cut (D := D) n).cell d) V → GradedLe ((cut (D := D) n).cell d) O)
    (hleft : CappedLift (cutRows sem n) hcU) (hright : CappedLift (cutRows sem n) hOV)
    (hU : U.2 ≤ n + 4) (hV : V.2 ≤ n + 4) :
    ∃ r : CanonicalRecursiveAmbient.target sem n hA → ExtOrd,
      RespectsSemanticsBelow (rows sem n hA hproper P) (A, n + 4) r ∧
      (∀ e, r (oldTarget sem n hA e.1) = min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  classical
  let _ := Fintype.ofFinite ((cut (D := D) n).below ((cut (D := D) n).cell c))
  let F := data sem n hA hproper P
  let M := p ⟨c, GradedLe.refl _⟩
  let pp := fun e => min (p e) M
  have hactive : γ ≤ q (oldTarget sem n hA c) :=
    (AmbientGradeCharts.cap_reaches_iff (hag ⟨c, GradedLe.refl _⟩)).mp hpc.le
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hambient, _⟩ :=
    CanonicalRecursiveAmbient.exists_capped_source sem n hA hproper P hq
      (oldTarget sem n hA c) ((congrArg Prod.snd (oldTarget_cell sem n hA c)).trans hc)
      hγ hγb hactive
  have hface (e : (cut (D := D) n).below ((cut (D := D) n).cell c)) :
      τ (a.val (occurrence (D := D) n e.1)) = min (p e) γ := by
    have he := hambient (oldTarget sem n hA e.1)
    change τ (source sem n hA hproper P a
      (boundary sem n hA (occurrence (D := D) n e.1))) = _ at he
    rw [source_boundary] at he
    exact he.trans (hag e).symm
  have H := CanonicalOwnerBoundary.exists_completion (sem := cutRows sem n) (a := a.val) c
    (by simpa only [hc] using a.property.2) (occurrence (D := D) n) a.property.1 hp
    hcover hcU hOU hOV hinter hleft hright
    (by simpa only [hc] using hU) (by simpa only [hc] using hV)
    (by simpa only [hc] using hτ) (by simpa only [hc] using hγ)
    (bot_lt_iff_ne_bot.mpr hγb) hbound hface hpc
  simp only [hc] at H
  obtain ⟨h, ρ, δ, u, _, _, ⟨B, hB, hBeq⟩, hρ, hγδ, hδM, hδvis,
      hρh, hu, hucap, huface, _, hread, hretune⟩ := H
  let tail := 2 * Fintype.card (Cell D) + 1
  have hroom : h < ofOrd (Ordinal.omega0 * tail) := by
    rw [hBeq]
    exact ofOrd_lt_ofOrd.mpr (code_add_lt_mul
      (Nat.cast_lt.mpr (by dsimp only [tail]; omega)) _)
  let S := RelativePrefixEncoding.inventory pp δ
  let T := S.card + tail
  let C := CanonicalPairedInverse.grid (n + 4) (T + 1)
  have hC : SelfVis (n + 4) C := CanonicalPairedInverse.grid_visible (n + 4) (T + 1)
  have hhC : h ≤ C := hroom.le.trans (ofOrd_le_ofOrd.mpr (le_trans
    (by gcongr; dsimp only [T]; omega) le_self_add))
  have hfC (e : (cut (D := D) n).below ((cut (D := D) n).cell c)) : u e.1 ≤ C := by
    rw [huface]
    change AlignedCutEncoding.encode (fun e => a.val (occurrence (D := D) n e.1))
      pp (n + 4) tail h δ e ≤ C
    by_cases he : pp e ≤ δ
    · rw [AlignedCutEncoding.encode_of_le _ _ _ _ _ _ e he]
      exact (min_le_right _ _).trans hhC
    · rw [AlignedCutEncoding.encode_of_gt _ _ hroom e (not_le.mp he)]
      rcases mem_codedAlphabet_iff.mp (PaddedSourceDecoder.encode_mem S ((n + 4)) tail
          (pp e)) with hb | ⟨b, n, hb, _, he⟩
      · rw [hb]; exact bot_le
      · rw [he]
        exact ofOrd_le_ofOrd.mpr ((code_add_lt_mul
          (Nat.cast_lt.mpr (by dsimp only [T]; omega)) n).le.trans le_self_add)
  let v : Cell (cut (D := D) n) → ExtOrd := fun d => min (u d) C
  have hv : RespectsSemantics (cutRows sem n) v :=
    ((hu.toBelow (A, (n + 4))).cap hC).toRespects
      (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _),
        GradeCutBoundary.grade_bound D (n + 4) d⟩)
  have hvt : ∀ d, v d ≠ ⊤ := by
    intro d hd
    change min (u d) C = ⊤ at hd
    exact ofOrd_ne_top _ (top_le_iff.mp (hd ▸ min_le_right (u d) C))
  have hvcap (d : Cell (cut (D := D) n)) :
      min (v d) h = min (a.val (occurrence (D := D) n d)) h := by
    dsimp only [v]
    rw [min_assoc, min_eq_right hhC]
    exact hucap d
  obtain ⟨w, hw, hwold, hwcap⟩ := CanonicalRecursiveCutPrefix.exists_section
    sem n hA hproper P a hv hvt (hB.trans (Nat.le_succ _))
    (fun d => by rw [← hBeq]; exact (hvcap d).symm)
  have hwcap' (d) : min (w d) h = min (source sem n hA hproper P a d) h := by
    rw [hBeq]
    exact hwcap d
  apply RetunedCutDecoding.decode_lift
    (fun d => source sem n hA hproper P a d.1)
    pp (fun e => oldTarget sem n hA e.1)
    (F.profile_respects (controller sem n hA a))
    hw hq (fun d => d.2.2) hρ hδvis hγb hγδ hroom hρh.ge
    (fun d => hwcap' d.1)
  · intro d
    exact (hretune _ (source_short sem n hA hproper P a d.1)).trans
      ((min_eq_left (hbound _)).trans (hambient d))
  · intro e
    change min (pp e) δ = min (ρ (source sem n hA hproper P a
      (boundary sem n hA (occurrence (D := D) n e.1)))) δ
    rw [source_boundary]
    dsimp only [pp]
    rw [min_assoc, min_eq_right hδM]
    exact hread e
  · intro e
    have hs : ((fun d => source sem n hA hproper P a d.1) ∘
        fun e : (cut (D := D) n).below ((cut (D := D) n).cell c) => oldTarget sem n hA e.1) =
        fun e => a.val (occurrence (D := D) n e.1) := by
      funext e
      exact source_boundary sem n hA hproper P a (occurrence (D := D) n e.1)
    rw [hs]
    change w (oldTarget sem n hA e.1).1 = _
    rw [hwold, show v e.1 = u e.1 from min_eq_left (hfC e), huface]

end
end VaughtConjecture.Knight.CanonicalRecursiveOwnerLift

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.CanonicalRecursiveRestoration
section _Consolidated_010

/-! # Predecessor-powered restoration on the actual recursive successor

The predecessor supplies the lower lift through exact occurrence and row
transport. The lower ambient is constructed, not supplied. Arbitrary distinct
lower labels, including top and upper-invisible values, remain literal.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveRestoration
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan
open CanonicalRecursiveSuccessorRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (P : CanonicalRecursiveContract.State sem n (Nat.le_of_succ_le hA))
abbrev LowerBountiful :=
  (GradeCutBoundary.rows (predecessor sem n hA) (n + 3) P.rows).IsBountiful
variable (hb : LowerBountiful sem n hA P) {C : Finset ι}
variable (hC : C ∈ D.plan) (hCc : n + 3 ≤ C.card)

include hb hC hCc in
theorem lower_clause : CappedLift (rows sem n hA hp P)
    (show GradedLe (C, n + 3) (A, n + 3) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  apply CanonicalRecursiveLifting.lower_lift sem n hA hp P _ le_rfl
  apply (GradeCutLifting.lift_iff P.rows (n + 3) _ le_rfl).mp
  apply lift_of_bountiful hb
  · change (C, n + 3) ∈ Plan.gradedPlan (predecessor sem n hA).plan
    rw [CanonicalRecursiveBoundaryTransport.plan_eq]
    exact Plan.mem_gradedPlan.mpr ⟨hC, by omega, hCc⟩
  · change (A, n + 3) ∈ Plan.gradedPlan (predecessor sem n hA).plan
    rw [CanonicalRecursiveBoundaryTransport.plan_eq]
    exact Plan.mem_gradedPlan.mpr ⟨D.isPlan.domain_mem, by omega, Nat.le_of_succ_le hA⟩

include hb hC hCc in
/-- Restore a constructed owner-capped lift. The capped lift is an internal
input to this composition lemma, not an assumed public active-branch result. -/
theorem restore
    {p : (carrier sem n hA).below (C, n + 4) → ExtOrd}
    (hpr : RespectsSemanticsBelow (rows sem n hA hp P) (C, n + 4) p)
    {u q : (carrier sem n hA).below (A, n + 4) → ExtOrd}
    (hu : RespectsSemanticsBelow (rows sem n hA hp P) (A, n + 4) u)
    {M γ : ExtOrd} (hM : SelfVis (n + 4) M) (hγM : γ ≤ M)
    (hread : ∀ e, u (CellScheme.below.mono
      (show GradedLe (C, n + 4) (A, n + 4) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) =
        min (p e) M)
    (hhigh : ∀ e : (carrier sem n hA).below (C, n + 4),
      (carrier sem n hA).grade e.1 = n + 4 → p e ≤ M)
    (hcap : ∀ d, min (u d) γ = min (q d) γ) :
    ∃ r : (carrier sem n hA).below (A, n + 4) → ExtOrd,
      RespectsSemanticsBelow (rows sem n hA hp P) (A, n + 4) r ∧
      (∀ e, r (CellScheme.below.mono
        (show GradedLe (C, n + 4) (A, n + 4) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) =
          p e) ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ d, n + 3 < (carrier sem n hA).grade d.1 → r d ≤ M := by
  obtain ⟨r, hr, hrlit, hrM, hrbound⟩ := SingleFaceTailRestoration.exists_restore
    (rows sem n hA hp P) (D.isPlan.subset_of_mem hC)
    (lower_clause sem n hA hp P hb hC hCc) hpr hu hM hread hhigh
  exact ⟨r, hr, hrlit, fun d =>
    (GradeTailRestoration.cap_below (hrM d) hγM).trans (hcap d), hrbound⟩

include hb hC hCc in
/-- Complete inactive branch, uniformly in the successor grade. No serving
controller, completion, or lawful lower ambient is an input. -/
theorem inactive
    {p : (carrier sem n hA).below (C, n + 4) → ExtOrd}
    (hpr : RespectsSemanticsBelow (rows sem n hA hp P) (C, n + 4) p)
    {q : (carrier sem n hA).below (A, n + 4) → ExtOrd}
    (hqr : RespectsSemanticsBelow (rows sem n hA hp P) (A, n + 4) q)
    {γ : ExtOrd} (hγ : SelfVis (n + 4) γ)
    (hag : ∀ e, min (q (CellScheme.below.mono
      (show GradedLe (C, n + 4) (A, n + 4) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e)) γ =
        min (p e) γ)
    (hhigh : ∀ e : (carrier sem n hA).below (C, n + 4),
      (carrier sem n hA).grade e.1 = n + 4 → p e ≤ γ) :
    ∃ r : (carrier sem n hA).below (A, n + 4) → ExtOrd,
      RespectsSemanticsBelow (rows sem n hA hp P) (A, n + 4) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ e, r (CellScheme.below.mono
        (show GradedLe (C, n + 4) (A, n + 4) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) =
          p e :=
  SingleFaceTailRestoration.exists_inactive (rows sem n hA hp P) (D.isPlan.subset_of_mem hC)
    (lower_clause sem n hA hp P hb hC hCc) hpr hqr hγ hag hhigh

end
end VaughtConjecture.Knight.CanonicalRecursiveRestoration

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.CanonicalRecursiveActiveLift
section _Consolidated_011

/-! # Literal active-owner lifting on the recursive successor

The prescription and ambient are arbitrary lawful physical sections. A maximal
prescribed owner is constructed by availability. Old-face lifting constructs
the coded boundary repair; predecessor bountifulness restores the complete
lower prescription, including distinct values above the owner and literal top.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveActiveLift
open Transform Value ExtOrd CoatomBoundaryExtension
open CanonicalRecursiveSuccessorRows CanonicalRecursiveCutPrefix
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)

abbrev predecessorState := CanonicalRecursiveSemantics.state sem hp n (Nat.le_of_succ_le hA)
abbrev outputRows := rows sem n hA hp (predecessorState sem n hA hp)

def faceEquiv (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ n + 4) :
    (cut (D := D) n).below J ≃ (carrier sem n hA).below J :=
  (GradeCutBoundary.belowEquiv D (n + 4) J hj).trans
    (CanonicalRecursiveBoundaryTransport.properEquiv sem (n + 1) hA J hJ)

theorem faceEquiv_val (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ n + 4)
    (d : (cut (D := D) n).below J) :
    (faceEquiv sem n hA J hJ hj d).1 = (oldTarget sem n hA d.1).1 :=
  CanonicalRecursiveBoundaryTransport.properEquiv_val sem (n + 1) hA J hJ _

theorem faceEquiv_cell (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ n + 4)
    (d : (cut (D := D) n).below J) :
    (carrier sem n hA).cell (faceEquiv sem n hA J hJ hj d).1 =
      (cut (D := D) n).cell d.1 := by
  rw [faceEquiv_val, oldTarget_cell]

theorem pullback_respects (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ n + 4)
    {p : (carrier sem n hA).below J → ExtOrd}
    (hpr : RespectsSemanticsBelow (outputRows sem n hA hp) J p) :
    RespectsSemanticsBelow (cutRows sem n) J (p ∘ faceEquiv sem n hA J hJ hj) :=
  GradeCutBoundary.pullback_respects D (n + 4) sem hj
    (CanonicalRecursiveBoundaryTransport.pullback_respects sem hp (n + 1) hA J hJ hpr)

/-- Uniform active branch. Every auxiliary cap is retained. The only lifting
inputs concern the actual predecessor and the two old boundary faces. -/
theorem exists_lift
    (hb : CanonicalRecursiveRestoration.LowerBountiful sem n hA (predecessorState sem n hA hp))
    {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A) (hCc : n + 4 ≤ C.card)
    (hfull : ∃ c : (cut (D := D) n).below (C, n + 4),
      (cut (D := D) n).cell c.1 = (C, n + 4))
    {p : (carrier sem n hA).below (C, n + 4) → ExtOrd}
    (hpr : RespectsSemanticsBelow (outputRows sem n hA hp) (C, n + 4) p)
    {q : CanonicalRecursiveAmbient.target sem n hA → ExtOrd}
    (hqr : RespectsSemanticsBelow (outputRows sem n hA hp) (A, n + 4) q)
    {γ : ExtOrd} (hγ : SelfVis (n + 4) γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e, min (p e) γ = min (q (CellScheme.below.mono
      (show GradedLe (C, n + 4) (A, n + 4) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e)) γ)
    (hactive : ∃ d : (carrier sem n hA).below (C, n + 4),
      (carrier sem n hA).grade d.1 = n + 4 ∧ γ < p d)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell (cut (D := D) n),
      GradedLe ((cut (D := D) n).cell d) U ∨ GradedLe ((cut (D := D) n).cell d) V)
    (hCU : GradedLe (C, n + 4) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell (cut (D := D) n), GradedLe ((cut (D := D) n).cell d) U →
      GradedLe ((cut (D := D) n).cell d) V → GradedLe ((cut (D := D) n).cell d) O)
    (hleft : CappedLift (cutRows sem n) hCU) (hright : CappedLift (cutRows sem n) hOV)
    (hU : U.2 ≤ n + 4) (hV : V.2 ≤ n + 4) :
    ∃ r : CanonicalRecursiveAmbient.target sem n hA → ExtOrd,
      RespectsSemanticsBelow (outputRows sem n hA hp) (A, n + 4) r ∧
      (∀ e, r (CellScheme.below.mono
        (show GradedLe (C, n + 4) (A, n + 4) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  have hCnot : ¬ A ⊆ C := fun h =>
    hCA (Finset.Subset.antisymm (D.isPlan.subset_of_mem hC) h)
  let E := faceEquiv sem n hA (C, n + 4) hCnot le_rfl
  let p₀ := p ∘ E
  have hp₀ := pullback_respects sem n hA hp (C, n + 4) hCnot le_rfl hpr
  obtain ⟨c, hci, hmax⟩ := AmbientGradeCharts.exists_maximizer hp₀ hfull
  let M := p₀ c
  have hpc : γ < M := by
    obtain ⟨d, hd, hpd⟩ := hactive
    obtain ⟨e, rfl⟩ := E.surjective d
    have he : (cut (D := D) n).grade e.1 = n + 4 := by
      change ((carrier sem n hA).cell (E e).1).2 = n + 4 at hd
      rw [faceEquiv_cell] at hd
      exact hd
    exact hpd.trans_le (hmax e he)
  have hc : (cut (D := D) n).grade c.1 = n + 4 := congrArg Prod.snd hci
  have hM : SelfVis (n + 4) M := by simpa only [hc] using (hp₀.orderly c).symm
  have hcle : GradedLe ((cut (D := D) n).cell c.1) (C, n + 4) := c.2
  let pc := fun e : (cut (D := D) n).below ((cut (D := D) n).cell c.1) =>
    p₀ ⟨e.1, e.2.trans hcle⟩
  have hpcLaw : RespectsSemanticsBelow (cutRows sem n)
      ((cut (D := D) n).cell c.1) pc := hp₀.mono hcle
  have hag₀ (e : (cut (D := D) n).below (C, n + 4)) :
      min (p₀ e) γ = min (q (oldTarget sem n hA e.1)) γ := by
    have he : CellScheme.below.mono
        (show GradedLe (C, n + 4) (A, n + 4) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) (E e) = oldTarget sem n hA e.1 :=
      Subtype.ext (faceEquiv_val sem n hA _ hCnot le_rfl e)
    simpa only [p₀, Function.comp_apply, he] using hag (E e)
  have hl : CappedLift (cutRows sem n) (hcle.trans hCU) := by
    simpa only [hci] using hleft
  obtain ⟨u, hu, hread, hcap⟩ := CanonicalRecursiveOwnerLift.exists_owner_capped_lift
    sem n hA hp (predecessorState sem n hA hp) c.1 hc hpcLaw hqr hγ hγb
    (fun e => hag₀ ⟨e.1, e.2.trans hcle⟩) hpc
    hcover (hcle.trans hCU) hOU hOV hinter hl hright hU hV
  have huold (e : (cut (D := D) n).below (C, n + 4)) :
      u (oldTarget sem n hA e.1) = min (p₀ e) M := by
    have he : GradedLe ((cut (D := D) n).cell e.1) ((cut (D := D) n).cell c.1) := by
      rw [hci]; exact e.2
    exact hread ⟨e.1, he⟩
  have hreadPhys (e : (carrier sem n hA).below (C, n + 4)) :
      u (CellScheme.below.mono
        (show GradedLe (C, n + 4) (A, n + 4) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) = min (p e) M := by
    obtain ⟨d, rfl⟩ := E.surjective e
    have hd : CellScheme.below.mono
        (show GradedLe (C, n + 4) (A, n + 4) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) (E d) = oldTarget sem n hA d.1 :=
      Subtype.ext (faceEquiv_val sem n hA _ hCnot le_rfl d)
    rw [hd]
    exact huold d
  have hmaxPhys (e : (carrier sem n hA).below (C, n + 4))
      (he : (carrier sem n hA).grade e.1 = n + 4) : p e ≤ M := by
    obtain ⟨d, rfl⟩ := E.surjective e
    apply hmax d
    change ((carrier sem n hA).cell (E d).1).2 = n + 4 at he
    rw [faceEquiv_cell] at he
    exact he
  obtain ⟨r, hr, hrlit, hrcap, _⟩ := CanonicalRecursiveRestoration.restore
    sem n hA hp (predecessorState sem n hA hp) hb hC (Nat.le_of_succ_le hCc)
    hpr hu hM hpc.le hreadPhys hmaxPhys hcap
  exact ⟨r, hr, hrlit, hrcap⟩

end
end VaughtConjecture.Knight.CanonicalRecursiveActiveLift

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.CanonicalRecursiveTopSections
section _Consolidated_012

/-! # Literal-top boundary sections on the constructed recursive carrier

Finite outer coding gives a proper source profile; decoding recovers every
current old-boundary coordinate literally. No lower lifting or output
bountifulness is assumed. Future old fields outside the target are not part
of this prescription.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveTopSections
open Transform Value ExtOrd CanonicalRecursiveContract
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (n : ℕ) (hA : n + 3 ≤ A.card)

def boundaryTarget (d : D.below (A, n + 3)) : (carrier sem n hA).below (A, n + 3) :=
  ⟨boundary sem n hA d.1, by
    rw [CanonicalRecursiveInventory.boundary_cell]
    exact d.2⟩

/-- Arbitrary lawful current boundary values, including literal top, extend
through every recursive controller. This is section supply, not cap lifting. -/
theorem exists_section {p : D.below (A, n + 3) → ExtOrd}
    (hpr : RespectsSemanticsBelow sem (A, n + 3) p) :
    ∃ r : (carrier sem n hA).below (A, n + 3) → ExtOrd,
      RespectsSemanticsBelow (CanonicalRecursiveSemantics.rows sem hp n hA) (A, n + 3) r ∧
      ∀ d, r (boundaryTarget sem n hA d) = p d := by
  classical
  obtain ⟨S, u, hu, _, hcode, hdecode⟩ := hpr.exists_coded_representative
    (fun d => d.2.2) (le_refl (Nat.card (D.below (A, n + 3))))
  let v : Cell D → ExtOrd := fun d => if hd : D.grade d ≤ n + 3 then
    u ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩ else ⊥
  have hv (d : D.below (A, n + 3)) : v d.1 = u d := dite_eq_left d.2.2
  have hvr : RespectsSemanticsBelow sem (A, n + 3) (fun d => v d.1) := by
    simpa only [hv] using hu
  have hvt (d : Cell D) : v d ≠ ⊤ := by
    dsimp only [v]
    split_ifs with hd
    · rcases mem_codedAlphabet_iff.mp
        (hcode ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩) with
        hb | ⟨b, i, _, _, he⟩
      · exact hb.trans_ne bot_ne_top
      · exact he.trans_ne (ofOrd_ne_top _)
    · exact bot_ne_top
  let T := CanonicalRecursiveSemantics.state sem hp n hA
  let w := T.sectionOf le_rfl hvr hvt ∅ ⊤
  have hw : RespectsSemanticsBelow T.rows (A, n + 3) (fun d => w d.1) :=
    T.section_lawful le_rfl hvr hvt (by simp) (extVisibilityReplace_top _ _)
  refine ⟨fun d => canonicalDecoder S (n + 3) (w d.1),
    hw.decoded S (fun d => d.2.2), ?_⟩
  intro d
  have hr := T.section_boundary le_rfl hvr hvt (G := ∅) (by simp)
    (extVisibilityReplace_top (n + 3) (n + 3)) d.1
  change canonicalDecoder S (n + 3) (w (boundary sem n hA d.1)) = p d
  exact (congrArg (canonicalDecoder S (n + 3)) (hr.trans (hv d))).trans (hdecode d)

end
end VaughtConjecture.Knight.CanonicalRecursiveTopSections

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.CanonicalRecursiveFullLift
section _Consolidated_013

/-! # All-cap proper-face lifting at the recursive successor grade

Bottom-cap supply first completes the actual old boundary using its two
lifting clauses, then extends through the recursive layers with exact top
decoding. Positive caps split into active and inactive prescribed owners.
No future completion or output bountifulness is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveFullLift
open Transform Value ExtOrd CoatomBoundaryExtension
open CanonicalRecursiveSuccessorRows CanonicalRecursiveCutPrefix CanonicalRecursiveActiveLift
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A)
variable {U V O : Finset ι × ℕ}
variable (hcover : ∀ d : Cell (cut (D := D) n),
  GradedLe ((cut (D := D) n).cell d) U ∨ GradedLe ((cut (D := D) n).cell d) V)
variable (hCU : GradedLe (C, n + 4) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
variable (hinter : ∀ d : Cell (cut (D := D) n), GradedLe ((cut (D := D) n).cell d) U →
  GradedLe ((cut (D := D) n).cell d) V → GradedLe ((cut (D := D) n).cell d) O)
variable (hleft : CappedLift (cutRows sem n) hCU) (hright : CappedLift (cutRows sem n) hOV)

include hC hCA hcover hOU hinter hleft hright in
/-- Local bottom-cap supply, not just extension of an already whole boundary.
The prescription may contain literal top. No ambient is needed. -/
theorem exists_section
    {p : (carrier sem n hA).below (C, n + 4) → ExtOrd}
    (hpr : RespectsSemanticsBelow (outputRows sem n hA hp) (C, n + 4) p) :
    ∃ r : CanonicalRecursiveAmbient.target sem n hA → ExtOrd,
      RespectsSemanticsBelow (outputRows sem n hA hp) (A, n + 4) r ∧
      ∀ e, r (CellScheme.below.mono
        (show GradedLe (C, n + 4) (A, n + 4) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) = p e := by
  have hCnot : ¬ A ⊆ C := fun h =>
    hCA (Finset.Subset.antisymm (D.isPlan.subset_of_mem hC) h)
  let E := faceEquiv sem n hA (C, n + 4) hCnot le_rfl
  have hp₀ := pullback_respects sem n hA hp (C, n + 4) hCnot le_rfl hpr
  obtain ⟨b, hbread⟩ := CoatomBoundaryExtension.section_left
    hCU hOU hOV hinter hleft hright (p ∘ E) hp₀
  let F := GradeCutBoundary.belowEquiv D (n + 4) (A, n + 4) le_rfl
  have hu := (GradeCutBoundary.respects_iff D (n + 4) sem (A, n + 4) le_rfl _).mp
    ((b.whole_respects hcover).toBelow (A, n + 4))
  obtain ⟨r, hr, hread⟩ := CanonicalRecursiveTopSections.exists_section sem hp (n + 1) hA hu
  refine ⟨r, hr, ?_⟩
  intro e
  obtain ⟨d, rfl⟩ := E.surjective e
  let dA : (cut (D := D) n).below (A, n + 4) :=
    ⟨d.1, d.2.1.trans (D.isPlan.subset_of_mem hC), d.2.2⟩
  have hd : CellScheme.below.mono
      (show GradedLe (C, n + 4) (A, n + 4) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) (E d) =
      CanonicalRecursiveTopSections.boundaryTarget sem (n + 1) hA (F dA) :=
    Subtype.ext (faceEquiv_val sem n hA _ hCnot le_rfl d)
  rw [hd, hread]
  change b.whole hcover (F.symm (F dA)).1 = p (E d)
  rw [Equiv.symm_apply_apply]
  exact (b.whole_left hcover (CellScheme.below.mono hCU d)).trans
    ((b.value_left _).symm.trans (hbread d))

include hC hCA hcover hOU hinter hleft hright in
/-- All original permitted caps at the new same-grade proper-to-full pair.
The predecessor supplies only lower restoration. Old-face clauses supply
only boundary completion. Every actual successor auxiliary cap survives. -/
theorem full_lift
    (hb : CanonicalRecursiveRestoration.LowerBountiful sem n hA (predecessorState sem n hA hp))
    (hCc : n + 4 ≤ C.card)
    (hfull : ∃ c : (cut (D := D) n).below (C, n + 4),
      (cut (D := D) n).cell c.1 = (C, n + 4))
    (hU : U.2 ≤ n + 4) (hV : V.2 ≤ n + 4) :
    CappedLift (outputRows sem n hA hp)
      (show GradedLe (C, n + 4) (A, n + 4) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  intro p q γ hpr hqr hγ hag
  by_cases hγb : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := exists_section sem n hA hp hC hCA
      hcover hCU hOU hOV hinter hleft hright hpr
    exact ⟨r, hr, fun _ => by simp only [hγb, min_bot_right], hread⟩
  by_cases hactive : ∃ d : (carrier sem n hA).below (C, n + 4),
      (carrier sem n hA).grade d.1 = n + 4 ∧ γ < p d
  · obtain ⟨r, hr, hread, hcap⟩ := CanonicalRecursiveActiveLift.exists_lift
      sem n hA hp hb hC hCA hCc hfull hpr hqr hγ hγb (fun d => (hag d).symm)
      hactive hcover hCU hOU hOV hinter hleft hright hU hV
    exact ⟨r, hr, hcap, hread⟩
  · exact CanonicalRecursiveRestoration.inactive sem n hA hp
      (predecessorState sem n hA hp) hb hC (Nat.le_of_succ_le hCc) hpr hqr hγ hag
      (fun d hd => not_lt.mp (fun h => hactive ⟨d, hd, h⟩))

end
end VaughtConjecture.Knight.CanonicalRecursiveFullLift

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.CanonicalRecursiveBountiful
section _Consolidated_014

/-! # Bountifulness preservation at the recursive current grade

The predecessor retains higher proper owners. Only its current grade cut is
assumed bountiful; the successor supplies bountifulness at the enlarged cut.
Every proper row and occurrence remains literal, and the constructed state
already supplies the selected-section contract. Old coatom geometry and
old-face lifting remain explicit, separate from ordered installation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalRecursiveBountiful
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan
open CanonicalRecursiveSuccessorRows CanonicalRecursiveCutPrefix CanonicalRecursiveActiveLift
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (n : ℕ) (hA : n + 4 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (hb : CanonicalRecursiveRestoration.LowerBountiful sem n hA
  (predecessorState sem n hA hp))
variable (hold : CanonicalCoatomBountiful.OldLifts sem) {L R : Finset ι}
variable (hL : L ∈ D.plan) (hR : R ∈ D.plan) (hLA : L ≠ A) (hRA : R ≠ A)
variable (hLc : n + 4 ≤ L.card) (hRc : n + 4 ≤ R.card) (hO : L ∩ R ∈ D.plan)
variable (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)
variable (hcomplete : ∀ C ∈ D.plan, C ≠ A → n + 4 ≤ C.card →
  ∃ d : Cell D, D.cell d = (C, n + 4))

include hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
theorem full_left {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A)
    (hCc : n + 4 ≤ C.card) (hCL : C ⊆ L) :
    CappedLift (outputRows sem n hA hp)
      (show GradedLe (C, n + 4) (A, n + 4) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  have cover (d : Cell (cut (D := D) n)) :
      GradedLe ((cut (D := D) n).cell d) (L, n + 4) ∨
      GradedLe ((cut (D := D) n).cell d) (R, n + 4) :=
    (hcover _ (D.scope_mem_plan _) (hp (occurrence (D := D) n d))).imp
      (fun h => ⟨h, GradeCutBoundary.grade_bound D _ d⟩)
      (fun h => ⟨h, GradeCutBoundary.grade_bound D _ d⟩)
  have left : CappedLift (cutRows sem n)
      (show GradedLe (C, n + 4) (L, n + 4) from ⟨hCL, le_rfl⟩) :=
    (GradeCutLifting.lift_iff sem (n + 4) _ le_rfl).mpr
      (hold (C, n + 4) (L, n + 4) (Plan.mem_gradedPlan.mpr ⟨hC, by omega, hCc⟩)
        (Plan.mem_gradedPlan.mpr ⟨hL, by omega, hLc⟩) hLA ⟨hCL, le_rfl⟩)
  have right : CappedLift (cutRows sem n)
      (target_le_right (U := (L, n + 4)) (V := (R, n + 4))) := by
    apply (GradeCutLifting.lift_iff sem (n + 4) _ le_rfl).mpr
    by_cases hne : (L ∩ R).Nonempty
    · exact hold _ _ (target_mem_gradedPlan hO
        (by omega : 0 < n + 4) (by omega : 0 < n + 4) hne)
        (Plan.mem_gradedPlan.mpr ⟨hR, by omega, hRc⟩) hRA target_le_right
    · let := target_empty (D := D) (U := (L, n + 4)) (V := (R, n + 4))
        (Finset.not_nonempty_iff_eq_empty.mp hne)
      exact lift_empty target_le_right
  have hfull : ∃ c : (cut (D := D) n).below (C, n + 4),
      (cut (D := D) n).cell c.1 = (C, n + 4) := by
    obtain ⟨d, hd⟩ := hcomplete C hC hCA hCc
    have hgd : D.grade d ≤ n + 4 := (congrArg Prod.snd hd).le
    let c := GradeCutBoundary.fromCell D (n + 4) d hgd
    have hc : (cut (D := D) n).cell c = (C, n + 4) := by
      change D.cell (GradeCutBoundary.toCell D (n + 4) c) = _
      rw [GradeCutBoundary.to_from, hd]
    exact ⟨⟨c, by rw [hc]; exact GradedLe.refl _⟩, hc⟩
  exact CanonicalRecursiveFullLift.full_lift sem n hA hp hC hCA cover
    ⟨hCL, le_rfl⟩ target_le_left target_le_right
    (fun d hl hr => (below_target_iff d).mpr ⟨hl, hr⟩) left right hb hCc hfull le_rfl le_rfl

include hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
theorem full_lift {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A)
    (hCc : n + 4 ≤ C.card) :
    CappedLift (outputRows sem n hA hp)
      (show GradedLe (C, n + 4) (A, n + 4) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  rcases hcover C hC hCA with hl | hr
  · exact full_left sem n hA hp hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete
      hC hCA hCc hl
  · exact full_left sem n hA hp hb hold hR hL hRA hLA hRc hLc
      (Finset.inter_comm L R ▸ hO) (fun C hC hCA => (hcover C hC hCA).symm)
      hcomplete hC hCA hCc hr

include hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
/-- Exhaustive literal-pair ledger on the enlarged actual grade cut.
The original permitted cap is unchanged, including bottom and literal top. -/
theorem bountiful :
    (GradeCutBoundary.rows (carrier sem n hA) (n + 4) (outputRows sem n hA hp)).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
    (GradeCutBoundary.grade_bound (carrier sem n hA) (n + 4)) (by omega)
  intro C B i hC hB hi hCB
  change (C, i) ∈ Plan.gradedPlan (carrier sem n hA).plan at hC
  change (B, i) ∈ Plan.gradedPlan (carrier sem n hA).plan at hB
  have hc : (C, i) ∈ Plan.gradedPlan D.plan := by
    simpa only [carrier_eq_recursive, CanonicalRecursiveBoundaryTransport.plan_eq] using hC
  have hb' : (B, i) ∈ Plan.gradedPlan D.plan := by
    simpa only [carrier_eq_recursive, CanonicalRecursiveBoundaryTransport.plan_eq] using hB
  apply (GradeCutLifting.lift_iff (outputRows sem n hA hp) (n + 4) _ hi).mpr
  by_cases hil : i ≤ n + 3
  · apply CanonicalRecursiveLifting.lower_lift sem n hA hp
      (predecessorState sem n hA hp) _ hil
    apply (GradeCutLifting.lift_iff (predecessorState sem n hA hp).rows (n + 3) _ hil).mp
    apply lift_of_bountiful hb
    · change (C, i) ∈ Plan.gradedPlan (predecessor sem n hA).plan
      rw [CanonicalRecursiveBoundaryTransport.plan_eq]; exact hc
    · change (B, i) ∈ Plan.gradedPlan (predecessor sem n hA).plan
      rw [CanonicalRecursiveBoundaryTransport.plan_eq]; exact hb'
  have hik : i = n + 4 := by omega
  subst i
  by_cases hBA : B = A
  · subst B
    by_cases hCA : C = A
    · subst C; exact lift_refl
    · exact full_lift sem n hA hp hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete
        (Plan.mem_gradedPlan.mp hc).1 hCA (Plan.mem_gradedPlan.mp hc).2.2
  · apply CanonicalRecursiveBoundaryTransport.proper_lift sem hp (n + 1) hA _
      (fun h => hBA (Finset.Subset.antisymm
        (D.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hb').1) h))
    exact hold _ _ hc hb' hBA ⟨hCB, le_rfl⟩

end
end VaughtConjecture.Knight.CanonicalRecursiveBountiful

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.CanonicalSeedAmbient
section _Consolidated_015

/-! # Arbitrary ambient extraction on the recursive seed

Actual availability chooses a source row; its clipped locality witness reads
the entire target-local cap vector. No canonical-ambient hypothesis or supplied
serving controller is used. Higher proper owners outside the target stay in
the carrier without entering this domain.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CanonicalSeedAmbient

open Transform Value ExtOrd SourcePrefixRows CanonicalRecursiveSeedRows
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)

private def seed : Profile sem :=
  CanonicalRecursiveInventory.encode sem 0 (p := fun _ => ⊥)
    ((RespectsSemantics.bot sem).toBelow (A, 3)) (fun _ => bot_ne_top)

abbrev target := (carrier sem hA).below (A, 3)

/-- An arbitrary active ambient has a genuine source-family representation
at the original cap, with a constructed first reaching grid cut. -/
theorem exists_capped_source {q : target sem hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem hA hp) (A, 3) q)
    (d : target sem hA)
    (hd : (carrier sem hA).grade d.1 = 3)
    {γ : ExtOrd} (hγ : SelfVis 3 γ) (hb : γ ≠ ⊥) (hactive : γ ≤ q d) :
    ∃ (a : Profile sem) (τ : ExtOrd → ExtOrd) (h : ExtOrd),
      Witness (gTop 3) τ ∧ (∀ x, τ x ≤ γ) ∧
      τ (ceiling (D := D)) = γ ∧
      h ∈ grid (D := D) ∧ SelfVis 3 h ∧ ⊥ < h ∧
      h ≤ ceiling (D := D) ∧ τ h = γ ∧
      (∀ z ∈ grid (D := D), z < h → τ z < γ) ∧
      (∀ x : target sem hA,
        τ (source sem hA hp a x.1) = min (q x) γ) ∧
      RespectsSemanticsBelow (rows sem hA hp) (A, 3)
        (fun x => τ (source sem hA hp a x.1)) := by
  let F := data sem hA hp
  obtain ⟨c, τ, _, hτ, hbound, hC, hread⟩ := ScopedSourcePrefixAmbient.exists_active_source F
    (controller sem hA (seed sem)) hq d hd hγ hactive
  let a := member sem hA hp c
  have ha : controller sem hA a = c :=
    (controllerEquiv sem hA hp).apply_symm_apply c
  have hr (x : target sem hA) :
      τ (source sem hA hp a x.1) = min (q x) γ := by
    change τ (F.profile (controller sem hA a) x.1) = _
    rw [ha]
    exact hread x
  obtain ⟨h, hh, hv, hpos, hc, he, hm⟩ :=
    ScopedSourcePrefixAmbient.exists_first_cut F hτ hb hbound hC
  refine ⟨a, τ, h, hτ, hbound, hC, hh, hv, hpos, hc, he, hm, hr, ?_⟩
  have hf : (fun x : target sem hA =>
      τ (source sem hA hp a x.1)) =
      (fun x => min (q x) γ) := funext hr
  rw [hf]
  exact hq.cap hγ

/-- Cap agreement with a prescribed owner above the cap supplies activation.
This uses the actual inclusion of the prescribed lower domain. -/
theorem prescribed_owner_active {CI : Finset ι × ℕ} (hCI : GradedLe CI (A, 3))
    {p : (carrier sem hA).below CI → ExtOrd}
    {q : target sem hA → ExtOrd} {γ : ExtOrd}
    (hag : ∀ x : (carrier sem hA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (carrier sem hA).below CI) (hpd : γ < p d) :
    γ ≤ q ⟨d.1, d.2.trans hCI⟩ :=
  (AmbientGradeCharts.cap_reaches_iff (hag d)).mp hpd.le

/-- Source extraction for an active prescribed owner, at the original cap.
Literal restoration above that cap is not asserted here. -/
theorem exists_source_of_prescribed_owner {CI : Finset ι × ℕ}
    (hCI : GradedLe CI (A, 3))
    {p : (carrier sem hA).below CI → ExtOrd}
    {q : target sem hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem hA hp) (A, 3) q)
    {γ : ExtOrd} (hγ : SelfVis 3 γ) (hb : γ ≠ ⊥)
    (hag : ∀ x : (carrier sem hA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (carrier sem hA).below CI)
    (hd : (carrier sem hA).grade d.1 = 3) (hpd : γ < p d) :
    ∃ (a : Profile sem) (τ : ExtOrd → ExtOrd),
      Witness (gTop 3) τ ∧ (∀ x, τ x ≤ γ) ∧
      (∀ x : target sem hA,
        τ (source sem hA hp a x.1) = min (q x) γ) ∧
      (∀ x : (carrier sem hA).below CI,
        τ (source sem hA hp a x.1) = min (p x) γ) ∧
      RespectsSemanticsBelow (rows sem hA hp) (A, 3)
        (fun x => τ (source sem hA hp a x.1)) := by
  have hactive := prescribed_owner_active sem hA hCI hag d hpd
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hr, hl⟩ :=
    exists_capped_source sem hA hp hq
      ⟨d.1, d.2.trans hCI⟩ hd hγ hb hactive
  refine ⟨a, τ, hτ, hbound, hr, ?_, hl⟩
  intro x
  exact (hr ⟨x.1, x.2.trans hCI⟩).trans (hag x).symm

end
end VaughtConjecture.Knight.CanonicalSeedAmbient

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.CanonicalSeedLifting
section _Consolidated_016

/-! # Recursive lifting: inherited targets and vertical pasting

Inherited lifting is transported by actual row and occurrence equations, not
catalogue equivalence. Vertical pasting retains the original upper-visible
cap and requires no bountifulness of the new output.
The active new-grade proper-face lift is not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedLifting
open Transform Value ExtOrd CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
open CanonicalRecursiveSeedRows CanonicalRecursiveSeedSections

/-- Every target omitting the new controller index transports its full
single-face lifting clause from the actual predecessor semantics. -/
theorem inherited_lift {I J : Finset ι × ℕ} (h : GradedLe I J)
    (hJ : ¬ GradedLe (A, 3) J) (hb : CappedLift (predecessorRows sem hA hp) h) :
    CappedLift (rows sem hA hp) h := by
  intro p q γ hpr hqr hγ hag
  have hI : ¬ GradedLe (A, 3) I := fun hi => hJ (hi.trans h)
  let eI := equiv sem hA I hI
  let eJ := equiv sem hA J hJ
  have pull (B : Finset ι × ℕ) (hB : ¬ GradedLe (A, 3) B)
      (u : (carrier sem hA).below B → ExtOrd)
      (hu : RespectsSemanticsBelow (rows sem hA hp) B u) :
      RespectsSemanticsBelow (predecessorRows sem hA hp) B (u ∘ equiv sem hA B hB) := by
    apply (respects_iff sem hA hp B hB _).mpr
    simpa only [Function.comp_def, Equiv.apply_symm_apply] using hu
  have hm (d : (predecessor sem hA).below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  obtain ⟨r, hr, hcap, hread⟩ := hb (p ∘ eI) (q ∘ eJ) γ
    (pull I hI p hpr) (pull J hJ q hqr) hγ (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm, (respects_iff sem hA hp J hJ r).mp hr,
    fun d => ?_, fun d => ?_⟩
  · simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (eJ.symm d)
  · have hd : eJ.symm (CellScheme.below.mono h d) =
        CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, hd, hread]
    exact congrArg p (eI.apply_symm_apply d)

theorem lower_lift {I J : Finset ι × ℕ} (h : GradedLe I J) (hJ : J.2 ≤ 2)
    (hb : CappedLift (predecessorRows sem hA hp) h) : CappedLift (rows sem hA hp) h :=
  inherited_lift sem hA hp h (fun he => by have := he.2; omega) hb

/-- Vertical lifting uses the fixed rows at the original upper-visible cap;
it does not demand positive upward continuation of every lower state. -/
theorem same_scope_lift {B : Finset ι} {i j : ℕ} (h : GradedLe (B, i) (B, j)) :
    CappedLift (rows sem hA hp) h := bountiful_same_scope _ h

/-- Actual lower-pair bountifulness comes from the banked two-grade theorem
through its proved row transport, not from a catalogue identification. -/
theorem predecessor_bountiful (hold : CanonicalCoatomBountiful.OldLifts sem)
    {L R : Finset ι} (hL : L ∈ D.plan) (hR : R ∈ D.plan)
    (hLA : L ≠ A) (hRA : R ≠ A) (hLc : 2 ≤ L.card) (hRc : 2 ≤ R.card)
    (hO : L ∩ R ∈ D.plan)
    (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)
    (hcomplete : ∀ C ∈ D.plan, C ≠ A → ∀ i, 0 < i → i ≤ C.card → i ≤ 2 →
      ∃ d : Cell D, D.cell d = (C, i)) :
    (GradeCutBoundary.rows (predecessor sem hA) 2 (predecessorRows sem hA hp)).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
    (GradeCutBoundary.grade_bound (predecessor sem hA) 2) (by decide)
  intro C B i hC hB hi hCB
  apply (GradeCutLifting.lift_iff (predecessorRows sem hA hp) 2 _ hi).mpr
  exact CanonicalPairLowerLifting.lower_lift sem hp (two_le hA)
    hold hL hR hLA hRA hLc hRc hO hcover hcomplete hC hB ⟨hCB, le_rfl⟩ hi

end
end VaughtConjecture.Knight.CanonicalSeedLifting

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.CanonicalSeedPrefix
section _Consolidated_017

/-! # Supported source-prefix completion on the recursive seed

The proper old-boundary repair is normalized and decoded by a constructed
supported inverse. Every seed controller and every retained old occurrence
keeps its source-grid cap. Lawfulness concerns the actual current lower domain;
retained proper owners above it are not incorrectly assumed to have low grade.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedPrefix
open Transform Value ExtOrd SourcePrefixRows CanonicalRecursiveSeedRows
open CanonicalPairedInverse PairedSlotEncoding
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)

/-- The repair is an old-boundary input; its whole recursive extension,
supported inverse and all auxiliary source-cap equations are constructed. -/
theorem exists_section
    (a : Profile sem)
    {p : Cell D → ExtOrd}
    (hpr : RespectsSemanticsBelow sem (A, 3) (fun d => p d.1)) (ht : ∀ d, p d ≠ ⊤)
    {B : ℕ} (hB : B ≤ 2 * Fintype.card (Cell D) + 1)
    (hag : ∀ d, min (a.val d) (CanonicalPairedInverse.grid 3 B) =
      min (p d) (CanonicalPairedInverse.grid 3 B)) :
    ∃ r : Cell (carrier sem hA) → ExtOrd,
      RespectsSemanticsBelow (rows sem hA hp) (A, 3) (fun d => r d.1) ∧
      (∀ d, r (boundary sem hA d) = p d) ∧
      (∀ d, min (r d) (CanonicalPairedInverse.grid 3 B) =
        min (source sem hA hp a d) (CanonicalPairedInverse.grid 3 B)) := by
  let F := data sem hA hp
  let b := CanonicalRecursiveInventory.encode sem 0 hpr ht
  have hb : ∀ d, min (b.val d) (CanonicalPairedInverse.grid 3 B) =
      min (a.val d) (CanonicalPairedInverse.grid 3 B) :=
    CanonicalPairedProfiles.normalize_cap (Cell D) 3 a.property.2 hag
  have hgrid : CanonicalPairedInverse.grid 3 B ∈
      CanonicalRecursiveSeedRows.grid (D := D) :=
    PairedSlotComparison.sourceGrid_endpoint hB
  have hsource := source_agreement_all sem hA hp
    b a hgrid hb
  obtain ⟨κ, hw, hread, hfix, hreach, _⟩ :=
    CanonicalPairedInverse.exists_supported_inverse a.property.2 ht hag
  have hfixGrid : ∀ z ∈ CanonicalRecursiveSeedRows.grid (D := D),
      z < CanonicalPairedInverse.grid 3 B → κ z = z := by
    classical
    intro z hz hzB
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact hw.bot
    · obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hz
      apply hfix b
      by_contra hn
      have hBn : B ≤ b := Nat.le_of_not_gt hn
      have he : CanonicalPairedInverse.grid 3 B ≤
          CanonicalPairedInverse.grid 3 b :=
        ofOrd_le_ofOrd.mpr (add_le_add (by gcongr) le_rfl)
      exact (not_le_of_gt hzB) he
  have hfixBoundary : ∀ d, a.val d < CanonicalPairedInverse.grid 3 B →
      κ (a.val d) = a.val d := by
    intro d hd
    have hba : a.val d = b.val d := eq_of_cap_eq_lt (hb d).symm hd
    have hpa : a.val d = p d := eq_of_cap_eq_lt (hag d) hd
    calc
      κ (a.val d) = κ (b.val d) := congrArg κ hba
      _ = p d := hread d
      _ = a.val d := hpa.symm
  have hguard : CanonicalPairedInverse.grid 3 B ≤ gTop 3 3 := by
    rw [gTop_of_le le_rfl]
    exact le_top
  have hcaps := OrbitPrefixSupport.decode_agree hw (grid_visible 3 B) hguard hreach
    hfixGrid hfixBoundary (source_supported sem hA hp a)
    hsource
  have hpos : CanonicalPairedInverse.grid 3 B ≠ ⊥ := ofOrd_ne_bot _
  have hwhole := SharpWitnessComposition.map_respects_of_positive_cap_agreement
    (F.profile_respects (controller sem hA b))
    (F.profile_respects (controller sem hA a))
    (fun d => d.2.2) (SharpWitnessComposition.boundedMap_of_witness hw)
    hpos (fun d => hcaps d.1)
  refine ⟨fun d => κ (source sem hA hp b d),
    hwhole, ?_, hcaps⟩
  intro d
  dsimp only
  rw [source_boundary]
  exact hread d

end
end VaughtConjecture.Knight.CanonicalSeedPrefix

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.CanonicalSeedCutPrefix
section _Consolidated_018

/-! # Current-boundary repair with the complete persistent field inventory

Only the actual grade cut participates in old-face completion. Every other
original field is retained before normalization, so controller caps continue
to refer to the same full inventory.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedCutPrefix
open Transform Value ExtOrd CanonicalRecursiveSeedRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)

abbrev cut := GradeCutBoundary.scheme D 3
abbrev cutRows := GradeCutBoundary.rows D 3 sem
abbrev occurrence := GradeCutBoundary.toCell D 3

def oldTarget (d : Cell (cut (D := D))) : CanonicalSeedAmbient.target sem hA :=
  ⟨boundary sem hA (occurrence (D := D) d), by
    have he : (carrier sem hA).cell (boundary sem hA (occurrence (D := D) d)) =
        D.cell (occurrence (D := D) d) :=
      CanonicalRecursiveInventory.boundary_cell sem 3 hA _
    rw [he]
    exact ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _), GradeCutBoundary.grade_bound D _ d⟩⟩

theorem oldTarget_cell (d : Cell (cut (D := D))) :
    (carrier sem hA).cell (oldTarget sem hA d).1 = (cut (D := D)).cell d :=
  CanonicalRecursiveInventory.boundary_cell sem 3 hA _

theorem exists_section (a : Profile sem)
    {p : Cell (cut (D := D)) → ExtOrd} (hpr : RespectsSemantics (cutRows sem) p)
    (ht : ∀ d, p d ≠ ⊤) {B : ℕ} (hB : B ≤ 2 * Fintype.card (Cell D) + 1)
    (hag : ∀ d, min (a.val (occurrence (D := D) d)) (CanonicalPairedInverse.grid 3 B) =
      min (p d) (CanonicalPairedInverse.grid 3 B)) :
    ∃ r : Cell (carrier sem hA) → ExtOrd,
      RespectsSemanticsBelow (rows sem hA hp) (A, 3) (fun d => r d.1) ∧
      (∀ d, r (oldTarget sem hA d).1 = p d) ∧
      ∀ d, min (r d) (CanonicalPairedInverse.grid 3 B) =
        min (source sem hA hp a d) (CanonicalPairedInverse.grid 3 B) := by
  classical
  let occ := occurrence (D := D)
  let v := Function.extend occ p a.val
  have hv (d) : v (occ d) = p d := occ.injective.extend_apply p a.val d
  have hvp : RespectsSemantics (cutRows sem) (v ∘ occ) := by
    simpa only [Function.comp_def, hv] using hpr
  have hl := (GradeCutBoundary.respects_iff D 3 sem (A, 3) le_rfl _).mp
    (hvp.toBelow (A, 3))
  have hvl : RespectsSemanticsBelow sem (A, 3) (fun d => v d.1) := by
    convert hl using 1
    funext d
    exact (congrArg v (congrArg Subtype.val
      ((GradeCutBoundary.belowEquiv D 3 (A, 3) le_rfl).apply_symm_apply d))).symm
  have hvt : ∀ x, v x ≠ ⊤ := by
    intro x
    by_cases hx : ∃ d, occ d = x
    · obtain ⟨d, rfl⟩ := hx
      rw [hv]; exact ht d
    · rw [show v x = a.val x from Function.extend_apply' p a.val x hx]
      exact a.property.2.2 x
  have hva : ∀ x, min (a.val x) (CanonicalPairedInverse.grid 3 B) =
      min (v x) (CanonicalPairedInverse.grid 3 B) := by
    intro x
    by_cases hx : ∃ d, occ d = x
    · obtain ⟨d, rfl⟩ := hx
      rw [hv]; exact hag d
    · rw [show v x = a.val x from Function.extend_apply' p a.val x hx]
  obtain ⟨r, hr, hread, hcap⟩ :=
    CanonicalSeedPrefix.exists_section sem hA hp a hvl hvt hB hva
  exact ⟨r, hr, fun d => (hread (occ d)).trans (hv d), hcap⟩

end
end VaughtConjecture.Knight.CanonicalSeedCutPrefix

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.CanonicalSeedOwnerLift
section _Consolidated_019

/-! # Constructed active-owner capped lifting on the recursive seed

Owner alignment and old-face completion run on the current boundary cut.
The complete persistent field inventory is retained before recursive prefix
completion. Arbitrary target-local ambient caps survive at every coordinate.
Literal lower restoration is the next composition step.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedOwnerLift
open Transform Value ExtOrd SharpWitnessComposition CoatomBoundaryExtension
open CanonicalRecursiveSeedRows CanonicalSeedCutPrefix
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)

theorem exists_owner_capped_lift
    (c : Cell (cut (D := D))) (hc : (cut (D := D)).grade c = 3)
    {p : (cut (D := D)).below ((cut (D := D)).cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow (cutRows sem) ((cut (D := D)).cell c) p)
    {q : CanonicalSeedAmbient.target sem hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem hA hproper) (A, 3) q)
    {γ : ExtOrd} (hγ : SelfVis 3 γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e, min (p e) γ = min (q (oldTarget sem hA e.1)) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell (cut (D := D)),
      GradedLe ((cut (D := D)).cell d) U ∨ GradedLe ((cut (D := D)).cell d) V)
    (hcU : GradedLe ((cut (D := D)).cell c) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell (cut (D := D)), GradedLe ((cut (D := D)).cell d) U →
      GradedLe ((cut (D := D)).cell d) V → GradedLe ((cut (D := D)).cell d) O)
    (hleft : CappedLift (cutRows sem) hcU) (hright : CappedLift (cutRows sem) hOV)
    (hU : U.2 ≤ 3) (hV : V.2 ≤ 3) :
    ∃ r : CanonicalSeedAmbient.target sem hA → ExtOrd,
      RespectsSemanticsBelow (rows sem hA hproper) (A, 3) r ∧
      (∀ e, r (oldTarget sem hA e.1) = min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  classical
  let _ := Fintype.ofFinite ((cut (D := D)).below ((cut (D := D)).cell c))
  let F := data sem hA hproper
  let M := p ⟨c, GradedLe.refl _⟩
  let pp := fun e => min (p e) M
  have hactive : γ ≤ q (oldTarget sem hA c) :=
    (AmbientGradeCharts.cap_reaches_iff (hag ⟨c, GradedLe.refl _⟩)).mp hpc.le
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hambient, _⟩ :=
    CanonicalSeedAmbient.exists_capped_source sem hA hproper hq
      (oldTarget sem hA c) ((congrArg Prod.snd (oldTarget_cell sem hA c)).trans hc)
      hγ hγb hactive
  have hface (e : (cut (D := D)).below ((cut (D := D)).cell c)) :
      τ (a.val (occurrence (D := D) e.1)) = min (p e) γ := by
    have he := hambient (oldTarget sem hA e.1)
    change τ (source sem hA hproper a
      (boundary sem hA (occurrence (D := D) e.1))) = _ at he
    rw [source_boundary] at he
    exact he.trans (hag e).symm
  have H := CanonicalOwnerBoundary.exists_completion (sem := cutRows sem) (a := a.val) c
    (by simpa only [hc] using a.property.2) (occurrence (D := D)) a.property.1 hp
    hcover hcU hOU hOV hinter hleft hright
    (by simpa only [hc] using hU) (by simpa only [hc] using hV)
    (by simpa only [hc] using hτ) (by simpa only [hc] using hγ)
    (bot_lt_iff_ne_bot.mpr hγb) hbound hface hpc
  simp only [hc] at H
  obtain ⟨h, ρ, δ, u, _, _, ⟨B, hB, hBeq⟩, hρ, hγδ, hδM, hδvis,
      hρh, hu, hucap, huface, _, hread, hretune⟩ := H
  let tail := 2 * Fintype.card (Cell D) + 1
  have hroom : h < ofOrd (Ordinal.omega0 * tail) := by
    rw [hBeq]
    exact ofOrd_lt_ofOrd.mpr (code_add_lt_mul
      (Nat.cast_lt.mpr (by dsimp only [tail]; omega)) _)
  let S := RelativePrefixEncoding.inventory pp δ
  let T := S.card + tail
  let C := CanonicalPairedInverse.grid 3 (T + 1)
  have hC : SelfVis 3 C := CanonicalPairedInverse.grid_visible 3 (T + 1)
  have hhC : h ≤ C := hroom.le.trans (ofOrd_le_ofOrd.mpr (le_trans
    (by gcongr; dsimp only [T]; omega) le_self_add))
  have hfC (e : (cut (D := D)).below ((cut (D := D)).cell c)) : u e.1 ≤ C := by
    rw [huface]
    change AlignedCutEncoding.encode (fun e => a.val (occurrence (D := D) e.1))
      pp 3 tail h δ e ≤ C
    by_cases he : pp e ≤ δ
    · rw [AlignedCutEncoding.encode_of_le _ _ _ _ _ _ e he]
      exact (min_le_right _ _).trans hhC
    · rw [AlignedCutEncoding.encode_of_gt _ _ hroom e (not_le.mp he)]
      rcases mem_codedAlphabet_iff.mp (PaddedSourceDecoder.encode_mem S (3) tail
          (pp e)) with hb | ⟨b, n, hb, _, he⟩
      · rw [hb]; exact bot_le
      · rw [he]
        exact ofOrd_le_ofOrd.mpr ((code_add_lt_mul
          (Nat.cast_lt.mpr (by dsimp only [T]; omega)) n).le.trans le_self_add)
  let v : Cell (cut (D := D)) → ExtOrd := fun d => min (u d) C
  have hv : RespectsSemantics (cutRows sem) v :=
    ((hu.toBelow (A, 3)).cap hC).toRespects
      (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _),
        GradeCutBoundary.grade_bound D 3 d⟩)
  have hvt : ∀ d, v d ≠ ⊤ := by
    intro d hd
    change min (u d) C = ⊤ at hd
    exact ofOrd_ne_top _ (top_le_iff.mp (hd ▸ min_le_right (u d) C))
  have hvcap (d : Cell (cut (D := D))) :
      min (v d) h = min (a.val (occurrence (D := D) d)) h := by
    dsimp only [v]
    rw [min_assoc, min_eq_right hhC]
    exact hucap d
  obtain ⟨w, hw, hwold, hwcap⟩ := CanonicalSeedCutPrefix.exists_section
    sem hA hproper a hv hvt (hB.trans (Nat.le_succ _))
    (fun d => by rw [← hBeq]; exact (hvcap d).symm)
  have hwcap' (d) : min (w d) h = min (source sem hA hproper a d) h := by
    rw [hBeq]
    exact hwcap d
  apply RetunedCutDecoding.decode_lift
    (fun d => source sem hA hproper a d.1)
    pp (fun e => oldTarget sem hA e.1)
    (F.profile_respects (controller sem hA a))
    hw hq (fun d => d.2.2) hρ hδvis hγb hγδ hroom hρh.ge
    (fun d => hwcap' d.1)
  · intro d
    exact (hretune _ (source_short sem hA hproper a d.1)).trans
      ((min_eq_left (hbound _)).trans (hambient d))
  · intro e
    change min (pp e) δ = min (ρ (source sem hA hproper a
      (boundary sem hA (occurrence (D := D) e.1)))) δ
    rw [source_boundary]
    dsimp only [pp]
    rw [min_assoc, min_eq_right hδM]
    exact hread e
  · intro e
    have hs : ((fun d => source sem hA hproper a d.1) ∘
        fun e : (cut (D := D)).below ((cut (D := D)).cell c) => oldTarget sem hA e.1) =
        fun e => a.val (occurrence (D := D) e.1) := by
      funext e
      exact source_boundary sem hA hproper a (occurrence (D := D) e.1)
    rw [hs]
    change w (oldTarget sem hA e.1).1 = _
    rw [hwold, show v e.1 = u e.1 from min_eq_left (hfC e), huface]

end
end VaughtConjecture.Knight.CanonicalSeedOwnerLift

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.CanonicalSeedRestoration
section _Consolidated_020

/-! # Predecessor-powered restoration on the actual recursive seed

The predecessor supplies the lower lift through exact occurrence and row
transport. The lower ambient is constructed, not supplied. Arbitrary distinct
lower labels, including top and upper-invisible values, remain literal.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedRestoration
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan
open CanonicalRecursiveSeedRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
abbrev LowerBountiful :=
  (GradeCutBoundary.rows (predecessor sem hA) 2 (predecessorRows sem hA hp)).IsBountiful
variable (hb : LowerBountiful sem hA hp) {C : Finset ι}
variable (hC : C ∈ D.plan) (hCc : 2 ≤ C.card)

include hb hC hCc in
theorem lower_clause : CappedLift (rows sem hA hp)
    (show GradedLe (C, 2) (A, 2) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  apply CanonicalSeedLifting.lower_lift sem hA hp _ le_rfl
  apply (GradeCutLifting.lift_iff (predecessorRows sem hA hp) 2 _ le_rfl).mp
  apply lift_of_bountiful hb
  · change (C, 2) ∈ Plan.gradedPlan D.plan
    exact Plan.mem_gradedPlan.mpr ⟨hC, (by decide : 0 < 2), hCc⟩
  · change (A, 2) ∈ Plan.gradedPlan D.plan
    exact Plan.mem_gradedPlan.mpr
      ⟨D.isPlan.domain_mem, (by decide : 0 < 2), Nat.le_of_succ_le hA⟩

include hb hC hCc in
/-- Restore a constructed owner-capped lift. The capped lift is an internal
input to this composition lemma, not an assumed public active-branch result. -/
theorem restore
    {p : (carrier sem hA).below (C, 3) → ExtOrd}
    (hpr : RespectsSemanticsBelow (rows sem hA hp) (C, 3) p)
    {u q : (carrier sem hA).below (A, 3) → ExtOrd}
    (hu : RespectsSemanticsBelow (rows sem hA hp) (A, 3) u)
    {M γ : ExtOrd} (hM : SelfVis 3 M) (hγM : γ ≤ M)
    (hread : ∀ e, u (CellScheme.below.mono
      (show GradedLe (C, 3) (A, 3) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) =
        min (p e) M)
    (hhigh : ∀ e : (carrier sem hA).below (C, 3),
      (carrier sem hA).grade e.1 = 3 → p e ≤ M)
    (hcap : ∀ d, min (u d) γ = min (q d) γ) :
    ∃ r : (carrier sem hA).below (A, 3) → ExtOrd,
      RespectsSemanticsBelow (rows sem hA hp) (A, 3) r ∧
      (∀ e, r (CellScheme.below.mono
        (show GradedLe (C, 3) (A, 3) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) =
          p e) ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ d, 2 < (carrier sem hA).grade d.1 → r d ≤ M := by
  obtain ⟨r, hr, hrlit, hrM, hrbound⟩ := SingleFaceTailRestoration.exists_restore
    (rows sem hA hp) (D.isPlan.subset_of_mem hC)
    (lower_clause sem hA hp hb hC hCc) hpr hu hM hread hhigh
  exact ⟨r, hr, hrlit, fun d =>
    (GradeTailRestoration.cap_below (hrM d) hγM).trans (hcap d), hrbound⟩

include hb hC hCc in
/-- Complete inactive branch, uniformly in the successor grade. No serving
controller, completion, or lawful lower ambient is an input. -/
theorem inactive
    {p : (carrier sem hA).below (C, 3) → ExtOrd}
    (hpr : RespectsSemanticsBelow (rows sem hA hp) (C, 3) p)
    {q : (carrier sem hA).below (A, 3) → ExtOrd}
    (hqr : RespectsSemanticsBelow (rows sem hA hp) (A, 3) q)
    {γ : ExtOrd} (hγ : SelfVis 3 γ)
    (hag : ∀ e, min (q (CellScheme.below.mono
      (show GradedLe (C, 3) (A, 3) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e)) γ =
        min (p e) γ)
    (hhigh : ∀ e : (carrier sem hA).below (C, 3),
      (carrier sem hA).grade e.1 = 3 → p e ≤ γ) :
    ∃ r : (carrier sem hA).below (A, 3) → ExtOrd,
      RespectsSemanticsBelow (rows sem hA hp) (A, 3) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ e, r (CellScheme.below.mono
        (show GradedLe (C, 3) (A, 3) from ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) =
          p e :=
  SingleFaceTailRestoration.exists_inactive (rows sem hA hp) (D.isPlan.subset_of_mem hC)
    (lower_clause sem hA hp hb hC hCc) hpr hqr hγ hag hhigh

end
end VaughtConjecture.Knight.CanonicalSeedRestoration

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.CanonicalSeedActiveLift
section _Consolidated_021

/-! # Literal active-owner lifting on the recursive seed

The prescription and ambient are arbitrary lawful physical sections. A maximal
prescribed owner is constructed by availability. Old-face lifting constructs
the coded boundary repair; predecessor bountifulness restores the complete
lower prescription, including distinct values above the owner and literal top.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedActiveLift
open Transform Value ExtOrd CoatomBoundaryExtension
open CanonicalRecursiveSeedRows CanonicalSeedCutPrefix
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)

abbrev outputRows := rows sem hA hp

def faceEquiv (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ 3) :
    (cut (D := D)).below J ≃ (carrier sem hA).below J :=
  (GradeCutBoundary.belowEquiv D 3 J hj).trans
    (CanonicalRecursiveBoundaryTransport.properEquiv sem 0 hA J hJ)

theorem faceEquiv_val (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ 3)
    (d : (cut (D := D)).below J) :
    (faceEquiv sem hA J hJ hj d).1 = (oldTarget sem hA d.1).1 :=
  CanonicalRecursiveBoundaryTransport.properEquiv_val sem 0 hA J hJ _

theorem faceEquiv_cell (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ 3)
    (d : (cut (D := D)).below J) :
    (carrier sem hA).cell (faceEquiv sem hA J hJ hj d).1 =
      (cut (D := D)).cell d.1 := by
  rw [faceEquiv_val, oldTarget_cell]

theorem pullback_respects (J : Finset ι × ℕ) (hJ : ¬ A ⊆ J.1) (hj : J.2 ≤ 3)
    {p : (carrier sem hA).below J → ExtOrd}
    (hpr : RespectsSemanticsBelow (outputRows sem hA hp) J p) :
    RespectsSemanticsBelow (cutRows sem) J (p ∘ faceEquiv sem hA J hJ hj) :=
  GradeCutBoundary.pullback_respects D 3 sem hj
    (CanonicalRecursiveBoundaryTransport.pullback_respects sem hp 0 hA J hJ hpr)

/-- Active seed branch. Every auxiliary cap is retained. The only lifting
inputs concern the actual predecessor and the two old boundary faces. -/
theorem exists_lift
    (hb : CanonicalSeedRestoration.LowerBountiful sem hA hp)
    {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A) (hCc : 3 ≤ C.card)
    (hfull : ∃ c : (cut (D := D)).below (C, 3),
      (cut (D := D)).cell c.1 = (C, 3))
    {p : (carrier sem hA).below (C, 3) → ExtOrd}
    (hpr : RespectsSemanticsBelow (outputRows sem hA hp) (C, 3) p)
    {q : CanonicalSeedAmbient.target sem hA → ExtOrd}
    (hqr : RespectsSemanticsBelow (outputRows sem hA hp) (A, 3) q)
    {γ : ExtOrd} (hγ : SelfVis 3 γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e, min (p e) γ = min (q (CellScheme.below.mono
      (show GradedLe (C, 3) (A, 3) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e)) γ)
    (hactive : ∃ d : (carrier sem hA).below (C, 3),
      (carrier sem hA).grade d.1 = 3 ∧ γ < p d)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell (cut (D := D)),
      GradedLe ((cut (D := D)).cell d) U ∨ GradedLe ((cut (D := D)).cell d) V)
    (hCU : GradedLe (C, 3) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell (cut (D := D)), GradedLe ((cut (D := D)).cell d) U →
      GradedLe ((cut (D := D)).cell d) V → GradedLe ((cut (D := D)).cell d) O)
    (hleft : CappedLift (cutRows sem) hCU) (hright : CappedLift (cutRows sem) hOV)
    (hU : U.2 ≤ 3) (hV : V.2 ≤ 3) :
    ∃ r : CanonicalSeedAmbient.target sem hA → ExtOrd,
      RespectsSemanticsBelow (outputRows sem hA hp) (A, 3) r ∧
      (∀ e, r (CellScheme.below.mono
        (show GradedLe (C, 3) (A, 3) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  have hCnot : ¬ A ⊆ C := fun h =>
    hCA (Finset.Subset.antisymm (D.isPlan.subset_of_mem hC) h)
  let E := faceEquiv sem hA (C, 3) hCnot le_rfl
  let p₀ := p ∘ E
  have hp₀ := pullback_respects sem hA hp (C, 3) hCnot le_rfl hpr
  obtain ⟨c, hci, hmax⟩ := AmbientGradeCharts.exists_maximizer hp₀ hfull
  let M := p₀ c
  have hpc : γ < M := by
    obtain ⟨d, hd, hpd⟩ := hactive
    obtain ⟨e, rfl⟩ := E.surjective d
    have he : (cut (D := D)).grade e.1 = 3 := by
      change ((carrier sem hA).cell (E e).1).2 = 3 at hd
      rw [faceEquiv_cell] at hd
      exact hd
    exact hpd.trans_le (hmax e he)
  have hc : (cut (D := D)).grade c.1 = 3 := congrArg Prod.snd hci
  have hM : SelfVis 3 M := by simpa only [hc] using (hp₀.orderly c).symm
  have hcle : GradedLe ((cut (D := D)).cell c.1) (C, 3) := c.2
  let pc := fun e : (cut (D := D)).below ((cut (D := D)).cell c.1) =>
    p₀ ⟨e.1, e.2.trans hcle⟩
  have hpcLaw : RespectsSemanticsBelow (cutRows sem)
      ((cut (D := D)).cell c.1) pc := hp₀.mono hcle
  have hag₀ (e : (cut (D := D)).below (C, 3)) :
      min (p₀ e) γ = min (q (oldTarget sem hA e.1)) γ := by
    have he : CellScheme.below.mono
        (show GradedLe (C, 3) (A, 3) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) (E e) = oldTarget sem hA e.1 :=
      Subtype.ext (faceEquiv_val sem hA _ hCnot le_rfl e)
    simpa only [p₀, Function.comp_apply, he] using hag (E e)
  have hl : CappedLift (cutRows sem) (hcle.trans hCU) := by
    simpa only [hci] using hleft
  obtain ⟨u, hu, hread, hcap⟩ := CanonicalSeedOwnerLift.exists_owner_capped_lift
    sem hA hp  c.1 hc hpcLaw hqr hγ hγb
    (fun e => hag₀ ⟨e.1, e.2.trans hcle⟩) hpc
    hcover (hcle.trans hCU) hOU hOV hinter hl hright hU hV
  have huold (e : (cut (D := D)).below (C, 3)) :
      u (oldTarget sem hA e.1) = min (p₀ e) M := by
    have he : GradedLe ((cut (D := D)).cell e.1) ((cut (D := D)).cell c.1) := by
      rw [hci]; exact e.2
    exact hread ⟨e.1, he⟩
  have hreadPhys (e : (carrier sem hA).below (C, 3)) :
      u (CellScheme.below.mono
        (show GradedLe (C, 3) (A, 3) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) = min (p e) M := by
    obtain ⟨d, rfl⟩ := E.surjective e
    have hd : CellScheme.below.mono
        (show GradedLe (C, 3) (A, 3) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) (E d) = oldTarget sem hA d.1 :=
      Subtype.ext (faceEquiv_val sem hA _ hCnot le_rfl d)
    rw [hd]
    exact huold d
  have hmaxPhys (e : (carrier sem hA).below (C, 3))
      (he : (carrier sem hA).grade e.1 = 3) : p e ≤ M := by
    obtain ⟨d, rfl⟩ := E.surjective e
    apply hmax d
    change ((carrier sem hA).cell (E d).1).2 = 3 at he
    rw [faceEquiv_cell] at he
    exact he
  obtain ⟨r, hr, hrlit, hrcap, _⟩ := CanonicalSeedRestoration.restore
    sem hA hp  hb hC (Nat.le_of_succ_le hCc)
    hpr hu hM hpc.le hreadPhys hmaxPhys hcap
  exact ⟨r, hr, hrlit, hrcap⟩

end
end VaughtConjecture.Knight.CanonicalSeedActiveLift

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.CanonicalSeedFullLift
section _Consolidated_022

/-! # All-cap proper-face lifting at the recursive seed grade

Bottom-cap supply first completes the actual old boundary using its two
lifting clauses, then extends through the recursive layers with exact top
decoding. Positive caps split into active and inactive prescribed owners.
No future completion or output bountifulness is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedFullLift
open Transform Value ExtOrd CoatomBoundaryExtension
open CanonicalRecursiveSeedRows CanonicalSeedCutPrefix CanonicalSeedActiveLift
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A)
variable {U V O : Finset ι × ℕ}
variable (hcover : ∀ d : Cell (cut (D := D)),
  GradedLe ((cut (D := D)).cell d) U ∨ GradedLe ((cut (D := D)).cell d) V)
variable (hCU : GradedLe (C, 3) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
variable (hinter : ∀ d : Cell (cut (D := D)), GradedLe ((cut (D := D)).cell d) U →
  GradedLe ((cut (D := D)).cell d) V → GradedLe ((cut (D := D)).cell d) O)
variable (hleft : CappedLift (cutRows sem) hCU) (hright : CappedLift (cutRows sem) hOV)

include hC hCA hcover hOU hinter hleft hright in
/-- Local bottom-cap supply, not just extension of an already whole boundary.
The prescription may contain literal top. No ambient is needed. -/
theorem exists_section
    {p : (carrier sem hA).below (C, 3) → ExtOrd}
    (hpr : RespectsSemanticsBelow (outputRows sem hA hp) (C, 3) p) :
    ∃ r : CanonicalSeedAmbient.target sem hA → ExtOrd,
      RespectsSemanticsBelow (outputRows sem hA hp) (A, 3) r ∧
      ∀ e, r (CellScheme.below.mono
        (show GradedLe (C, 3) (A, 3) from
          ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) e) = p e := by
  have hCnot : ¬ A ⊆ C := fun h =>
    hCA (Finset.Subset.antisymm (D.isPlan.subset_of_mem hC) h)
  let E := faceEquiv sem hA (C, 3) hCnot le_rfl
  have hp₀ := pullback_respects sem hA hp (C, 3) hCnot le_rfl hpr
  obtain ⟨b, hbread⟩ := CoatomBoundaryExtension.section_left
    hCU hOU hOV hinter hleft hright (p ∘ E) hp₀
  let F := GradeCutBoundary.belowEquiv D 3 (A, 3) le_rfl
  have hu := (GradeCutBoundary.respects_iff D 3 sem (A, 3) le_rfl _).mp
    ((b.whole_respects hcover).toBelow (A, 3))
  obtain ⟨r, hr, hread⟩ := CanonicalRecursiveTopSections.exists_section sem hp 0 hA hu
  refine ⟨r, hr, ?_⟩
  intro e
  obtain ⟨d, rfl⟩ := E.surjective e
  let dA : (cut (D := D)).below (A, 3) :=
    ⟨d.1, d.2.1.trans (D.isPlan.subset_of_mem hC), d.2.2⟩
  have hd : CellScheme.below.mono
      (show GradedLe (C, 3) (A, 3) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) (E d) =
      CanonicalRecursiveTopSections.boundaryTarget sem 0 hA (F dA) :=
    Subtype.ext (faceEquiv_val sem hA _ hCnot le_rfl d)
  rw [hd, hread]
  change b.whole hcover (F.symm (F dA)).1 = p (E d)
  rw [Equiv.symm_apply_apply]
  exact (b.whole_left hcover (CellScheme.below.mono hCU d)).trans
    ((b.value_left _).symm.trans (hbread d))

include hC hCA hcover hOU hinter hleft hright in
/-- All original permitted caps at the new same-grade proper-to-full pair.
The predecessor supplies only lower restoration. Old-face clauses supply
only boundary completion. Every actual successor auxiliary cap survives. -/
theorem full_lift
    (hb : CanonicalSeedRestoration.LowerBountiful sem hA hp)
    (hCc : 3 ≤ C.card)
    (hfull : ∃ c : (cut (D := D)).below (C, 3),
      (cut (D := D)).cell c.1 = (C, 3))
    (hU : U.2 ≤ 3) (hV : V.2 ≤ 3) :
    CappedLift (outputRows sem hA hp)
      (show GradedLe (C, 3) (A, 3) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  intro p q γ hpr hqr hγ hag
  by_cases hγb : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := exists_section sem hA hp hC hCA
      hcover hCU hOU hOV hinter hleft hright hpr
    exact ⟨r, hr, fun _ => by simp only [hγb, min_bot_right], hread⟩
  by_cases hactive : ∃ d : (carrier sem hA).below (C, 3),
      (carrier sem hA).grade d.1 = 3 ∧ γ < p d
  · obtain ⟨r, hr, hread, hcap⟩ := CanonicalSeedActiveLift.exists_lift
      sem hA hp hb hC hCA hCc hfull hpr hqr hγ hγb (fun d => (hag d).symm)
      hactive hcover hCU hOU hOV hinter hleft hright hU hV
    exact ⟨r, hr, hcap, hread⟩
  · exact CanonicalSeedRestoration.inactive sem hA hp
       hb hC (Nat.le_of_succ_le hCc) hpr hqr hγ hag
      (fun d hd => not_lt.mp (fun h => hactive ⟨d, hd, h⟩))

end
end VaughtConjecture.Knight.CanonicalSeedFullLift

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.CanonicalSeedBountiful
section _Consolidated_023

/-! # Bountifulness of the actual recursive grade-three seed

The predecessor retains higher proper owners. Only its current grade cut is
supplied by the proved lower-pair theorem at initialization; this layer supplies
bountifulness at the grade-three cut.
Every proper row and occurrence remains literal, and the constructed state
already supplies the selected-section contract. Old coatom geometry and
old-face lifting remain explicit, separate from ordered installation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSeedBountiful
open Transform Value ExtOrd CoatomBoundaryExtension AmalgamationPlan
open CanonicalRecursiveSeedRows CanonicalSeedCutPrefix CanonicalSeedActiveLift
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 3 ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A)
variable (hb : CanonicalSeedRestoration.LowerBountiful sem hA hp)
variable (hold : CanonicalCoatomBountiful.OldLifts sem) {L R : Finset ι}
variable (hL : L ∈ D.plan) (hR : R ∈ D.plan) (hLA : L ≠ A) (hRA : R ≠ A)
variable (hLc : 3 ≤ L.card) (hRc : 3 ≤ R.card) (hO : L ∩ R ∈ D.plan)
variable (hcover : ∀ C ∈ D.plan, C ≠ A → C ⊆ L ∨ C ⊆ R)
variable (hcomplete : ∀ C ∈ D.plan, C ≠ A → 3 ≤ C.card →
  ∃ d : Cell D, D.cell d = (C, 3))

include hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
theorem full_left {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A)
    (hCc : 3 ≤ C.card) (hCL : C ⊆ L) :
    CappedLift (outputRows sem hA hp)
      (show GradedLe (C, 3) (A, 3) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  have cover (d : Cell (cut (D := D))) :
      GradedLe ((cut (D := D)).cell d) (L, 3) ∨
      GradedLe ((cut (D := D)).cell d) (R, 3) :=
    (hcover _ (D.scope_mem_plan _) (hp (occurrence (D := D) d))).imp
      (fun h => ⟨h, GradeCutBoundary.grade_bound D _ d⟩)
      (fun h => ⟨h, GradeCutBoundary.grade_bound D _ d⟩)
  have left : CappedLift (cutRows sem)
      (show GradedLe (C, 3) (L, 3) from ⟨hCL, le_rfl⟩) :=
    (GradeCutLifting.lift_iff sem 3 _ le_rfl).mpr
      (hold (C, 3) (L, 3) (Plan.mem_gradedPlan.mpr ⟨hC, by omega, hCc⟩)
        (Plan.mem_gradedPlan.mpr ⟨hL, by omega, hLc⟩) hLA ⟨hCL, le_rfl⟩)
  have right : CappedLift (cutRows sem)
      (target_le_right (U := (L, 3)) (V := (R, 3))) := by
    apply (GradeCutLifting.lift_iff sem 3 _ le_rfl).mpr
    by_cases hne : (L ∩ R).Nonempty
    · exact hold _ _ (target_mem_gradedPlan hO
        (by omega : 0 < 3) (by omega : 0 < 3) hne)
        (Plan.mem_gradedPlan.mpr ⟨hR, by omega, hRc⟩) hRA target_le_right
    · let := target_empty (D := D) (U := (L, 3)) (V := (R, 3))
        (Finset.not_nonempty_iff_eq_empty.mp hne)
      exact lift_empty target_le_right
  have hfull : ∃ c : (cut (D := D)).below (C, 3),
      (cut (D := D)).cell c.1 = (C, 3) := by
    obtain ⟨d, hd⟩ := hcomplete C hC hCA hCc
    have hgd : D.grade d ≤ 3 := (congrArg Prod.snd hd).le
    let c := GradeCutBoundary.fromCell D 3 d hgd
    have hc : (cut (D := D)).cell c = (C, 3) := by
      change D.cell (GradeCutBoundary.toCell D 3 c) = _
      rw [GradeCutBoundary.to_from, hd]
    exact ⟨⟨c, by rw [hc]; exact GradedLe.refl _⟩, hc⟩
  exact CanonicalSeedFullLift.full_lift sem hA hp hC hCA cover
    ⟨hCL, le_rfl⟩ target_le_left target_le_right
    (fun d hl hr => (below_target_iff d).mpr ⟨hl, hr⟩) left right hb hCc hfull le_rfl le_rfl

include hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
theorem full_lift {C : Finset ι} (hC : C ∈ D.plan) (hCA : C ≠ A)
    (hCc : 3 ≤ C.card) :
    CappedLift (outputRows sem hA hp)
      (show GradedLe (C, 3) (A, 3) from
        ⟨D.isPlan.subset_of_mem hC, le_rfl⟩) := by
  rcases hcover C hC hCA with hl | hr
  · exact full_left sem hA hp hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete
      hC hCA hCc hl
  · exact full_left sem hA hp hb hold hR hL hRA hLA hRc hLc
      (Finset.inter_comm L R ▸ hO) (fun C hC hCA => (hcover C hC hCA).symm)
      hcomplete hC hCA hCc hr

include hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete in
/-- Exhaustive literal-pair ledger on the enlarged actual grade cut.
The original permitted cap is unchanged, including bottom and literal top. -/
theorem bountiful :
    (GradeCutBoundary.rows (carrier sem hA) 3 (outputRows sem hA hp)).IsBountiful := by
  apply EffectiveGradeLifting.bountiful_of_bounded_same_grade
    (GradeCutBoundary.grade_bound (carrier sem hA) 3) (by omega)
  intro C B i hC hB hi hCB
  change (C, i) ∈ Plan.gradedPlan (carrier sem hA).plan at hC
  change (B, i) ∈ Plan.gradedPlan (carrier sem hA).plan at hB
  have hc : (C, i) ∈ Plan.gradedPlan D.plan := by
    simpa only [carrier_eq_recursive, CanonicalRecursiveBoundaryTransport.plan_eq] using hC
  have hb' : (B, i) ∈ Plan.gradedPlan D.plan := by
    simpa only [carrier_eq_recursive, CanonicalRecursiveBoundaryTransport.plan_eq] using hB
  apply (GradeCutLifting.lift_iff (outputRows sem hA hp) 3 _ hi).mpr
  by_cases hil : i ≤ 2
  · apply CanonicalSeedLifting.lower_lift sem hA hp
      _ hil
    apply (GradeCutLifting.lift_iff (predecessorRows sem hA hp) 2 _ hil).mp
    apply lift_of_bountiful hb
    · change (C, i) ∈ Plan.gradedPlan D.plan
      exact hc
    · change (B, i) ∈ Plan.gradedPlan D.plan
      exact hb'
  have hik : i = 3 := by omega
  subst i
  by_cases hBA : B = A
  · subst B
    by_cases hCA : C = A
    · subst C; exact lift_refl
    · exact full_lift sem hA hp hb hold hL hR hLA hRA hLc hRc hO hcover hcomplete
        (Plan.mem_gradedPlan.mp hc).1 hCA (Plan.mem_gradedPlan.mp hc).2.2
  · apply CanonicalRecursiveBoundaryTransport.proper_lift sem hp 0 hA _
      (fun h => hBA (Finset.Subset.antisymm
        (D.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hb').1) h))
    exact hold _ _ hc hb' hBA ⟨hCB, le_rfl⟩

end
end VaughtConjecture.Knight.CanonicalSeedBountiful

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.WholeDonorOrdinarySections
section _Consolidated_024

/-! # Ordinary selected sections over two literal input faces

This is the first scope step for new31, independent of LOW/HIGH catalogues.
The original schemes supply consistency and lawful input sections. The ordinary
grade recursion constructs the output rows and all selected-section receipts.
One fixed external grid and ceiling are used, and support is stated over the two
original occurrence vectors, not over unidentified intermediate coordinates.

This module does not fill missing proper mixed scopes. Inherited-target lifting
is transported, but full mixed-target lifting still needs the scope induction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.WholeDonorOrdinarySections
open AmalgamationPlan Transform Value ExtOrd SourcePrefixRows OrbitPrefixSupport
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι} {R : Finset (Finset ι)}
variable {m nL nR : ℕ} (I : WholeDonorBoundary.Input A B C R m nL nR)

theorem covered (d : Cell I.boundary) :
    (∃ c, I.leftFace.map c = d) ∨ ∃ c, I.rightFace.map c = d :=
  OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared
    R I.isPlan I.leftPlan_le I.rightPlan_le d

/-- The scalar union preserves properness without imposing any visibility
condition on inherited labels. -/
theorem paste_proper {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)
    (hroot : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∀ d, I.paste p q d ≠ ⊤ := by
  intro d
  rcases covered I d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (I.paste_left p q c) ▸ htp c
  · exact (I.paste_right p q hroot c) ▸ htq c

theorem paste_bound {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    {θ : ExtOrd} (hp : ∀ d, p d ≤ θ) (hq : ∀ d, q d ≤ θ)
    (hroot : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∀ d, I.paste p q d ≤ θ := by
  intro d
  rcases covered I d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (I.paste_left p q c) ▸ hp c
  · exact (I.paste_right p q hroot c) ▸ hq c

theorem paste_agreement {p p' : Cell I.left.scheme → ExtOrd}
    {q q' : Cell I.right.scheme → ExtOrd} {h : ExtOrd}
    (hr : ∀ i, p (I.shared.f i) = q (I.shared.g i))
    (hr' : ∀ i, p' (I.shared.f i) = q' (I.shared.g i))
    (hp : Agree p p' h) (hq : Agree q q' h) : Agree (I.paste p q) (I.paste p' q') h := by
  intro d
  rcases covered I d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (congrArg (fun v => min v h) (I.paste_left p q c)).trans
      ((hp c).trans (congrArg (fun v => min v h) (I.paste_left p' q' c)).symm)
  · exact (congrArg (fun v => min v h) (I.paste_right p q hr c)).trans
      ((hq c).trans (congrArg (fun v => min v h) (I.paste_right p' q' hr' c)).symm)

/-- Substitute support by any earlier original-field inventory. This is the
cross-scope version, not just the first two input schemes. -/
theorem paste_supported {X : Type*} {v : X → ExtOrd} {K : ℕ} {G : Set ExtOrd}
    {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
    (hp : ∀ d, Supported K G v (p d)) (hq : ∀ d, Supported K G v (q d))
    (hroot : ∀ i, p (I.shared.f i) = q (I.shared.g i)) :
    ∀ d, Supported K G v (I.paste p q d) := by
  intro d
  rcases covered I d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact (I.paste_left p q c) ▸ hp c
  · exact (I.paste_right p q hroot c) ▸ hq c

variable (hBA : B ≠ A) (hCA : C ≠ A)

include hBA hCA in
theorem proper_boundary (d : Cell I.boundary) : I.boundary.scope d ≠ A := by
  rcases covered I d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · intro he
    have hc := I.leftScheme.isPlan.subset_of_mem (I.leftScheme.scope_mem_plan c)
    change (I.leftScheme.cell c).1 ⊆ B at hc
    rw [← I.leftFace.index c] at hc
    change I.boundary.scope (I.leftFace.map c) ⊆ B at hc
    rw [he] at hc
    exact hBA (Finset.Subset.antisymm
      (I.isPlan.subset_of_mem (I.leftPlan_le I.leftScheme.isPlan.domain_mem)) hc)
  · intro he
    have hc := I.rightScheme.isPlan.subset_of_mem (I.rightScheme.scope_mem_plan c)
    change (I.rightScheme.cell c).1 ⊆ C at hc
    rw [← I.rightFace.index c] at hc
    change I.boundary.scope (I.rightFace.map c) ⊆ C at hc
    rw [he] at hc
    exact hCA (Finset.Subset.antisymm
      (I.isPlan.subset_of_mem (I.rightPlan_le I.rightScheme.isPlan.domain_mem)) hc)

variable (n : ℕ) (hA : n + 3 ≤ A.card)

abbrev carrier := CanonicalRecursiveContract.carrier I.rows n hA
abbrev original := CanonicalRecursiveContract.boundary I.rows n hA
abbrev rows := CanonicalRecursiveSemantics.rows I.rows (proper_boundary I hBA hCA) n hA

theorem consistent : (rows I hBA hCA n hA).IsConsistent :=
  CanonicalRecursiveSemantics.consistent I.rows (proper_boundary I hBA hCA) I.consistent n hA

/-- Every new full-scope row is short at its own grade; no such assertion
is made about the inherited rows. -/
theorem new_short (c : Cell (carrier I n hA)) (hc : (carrier I n hA).scope c = A)
    (d : (carrier I n hA).below ((carrier I n hA).cell c)) :
    SharpWitnessComposition.Short ((carrier I n hA).grade c) ((rows I hBA hCA n hA).E c d) :=
  (CanonicalRecursiveSemantics.state I.rows (proper_boundary I hBA hCA) n hA).full_short c hc d

theorem original_row (c : Cell I.boundary) (d : I.boundary.below (I.boundary.cell c)) :
    (rows I hBA hCA n hA).E (original I n hA c)
      ⟨original I n hA d.1, by
        rw [CanonicalRecursiveInventory.boundary_cell, CanonicalRecursiveInventory.boundary_cell]
        exact d.2⟩ = I.rows.E c d :=
  CanonicalRecursiveLiteralRows.row I.rows (proper_boundary I hBA hCA) n hA c d

variable {p : Cell I.left.scheme → ExtOrd} {q : Cell I.right.scheme → ExtOrd}
variable (hp : RespectsSemantics I.left.rows p) (hq : RespectsSemantics I.right.rows q)
variable (hr : ∀ i, p (I.shared.f i) = q (I.shared.g i))
variable (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)

/-- A specified operator, not a choice of an existential amalgamation witness. -/
def sectionOf (G : Finset ExtOrd) (θ : ExtOrd) : Cell (carrier I n hA) → ExtOrd :=
  (CanonicalRecursiveSemantics.state I.rows (proper_boundary I hBA hCA) n hA).sectionOf hA
    ((I.paste_respects hp hq hr).toBelow (A, A.card))
    (paste_proper I htp htq hr) G θ

variable {G : Finset ExtOrd} {θ : ExtOrd}
variable (hG : ∀ z ∈ G, SelfVis (n + 3) z) (hθ : SelfVis (n + 3) θ)

include hG hθ in
theorem section_boundary (d : Cell I.boundary) :
    sectionOf I hBA hCA n hA hp hq hr htp htq G θ (original I n hA d) = I.paste p q d :=
  (CanonicalRecursiveSemantics.state I.rows (proper_boundary I hBA hCA) n hA).section_boundary
    hA _ _ hG hθ d

include hG hθ in
theorem section_left (d : Cell I.left.scheme) :
    sectionOf I hBA hCA n hA hp hq hr htp htq G θ
      (original I n hA (I.leftFace.map d)) = p d :=
  (section_boundary I hBA hCA n hA hp hq hr htp htq hG hθ _).trans (I.paste_left p q d)

include hG hθ in
theorem section_right (d : Cell I.right.scheme) :
    sectionOf I hBA hCA n hA hp hq hr htp htq G θ
      (original I n hA (I.rightFace.map d)) = q d :=
  (section_boundary I hBA hCA n hA hp hq hr htp htq hG hθ _).trans
    (I.paste_right p q hr d)

include hG hθ in
theorem section_lawful : RespectsSemantics (rows I hBA hCA n hA)
    (sectionOf I hBA hCA n hA hp hq hr htp htq G θ) := by
  have hl :=
    (CanonicalRecursiveSemantics.state I.rows (proper_boundary I hBA hCA) n hA).section_lawful
      hA ((I.paste_respects hp hq hr).toBelow (A, A.card))
      (paste_proper I htp htq hr) hG hθ
  exact hl.toRespects (fun d =>
    ⟨(carrier I n hA).isPlan.subset_of_mem ((carrier I n hA).scope_mem_plan d),
      ((carrier I n hA).grade_le_card_scope d).trans (Finset.card_le_card
        ((carrier I n hA).isPlan.subset_of_mem ((carrier I n hA).scope_mem_plan d)))⟩)

include hθ in
theorem section_bound (hbp : ∀ d, p d ≤ θ) (hbq : ∀ d, q d ≤ θ)
    (d : Cell (carrier I n hA)) :
    sectionOf I hBA hCA n hA hp hq hr htp htq G θ d ≤ θ :=
  (CanonicalRecursiveSemantics.state I.rows (proper_boundary I hBA hCA) n hA).section_bound
    hA _ _ hθ (paste_bound I hbp hbq hr) d

include hθ in
theorem section_proper (hbp : ∀ d, p d ≤ θ) (hbq : ∀ d, q d ≤ θ) (hθtop : θ ≠ ⊤)
    (d : Cell (carrier I n hA)) :
    sectionOf I hBA hCA n hA hp hq hr htp htq G θ d ≠ ⊤ :=
  ne_top_of_le_ne_top hθtop (section_bound I hBA hCA n hA hp hq hr htp htq hθ hbp hbq d)

/-- Complete output support can be flattened to the inventory before either
input face was constructed. The grid is fixed, not enlarged with auxiliaries. -/
theorem section_supported_original {X : Type*} {v : X → ExtOrd} {K : ℕ}
    (hK : n + 3 ≤ K) (hGK : ∀ z ∈ G, SelfVis K z) (hθG : θ ∈ G)
    (hsp : ∀ d, Supported K (G : Set ExtOrd) v (p d))
    (hsq : ∀ d, Supported K (G : Set ExtOrd) v (q d))
    (d : Cell (carrier I n hA)) :
    Supported K (G : Set ExtOrd) v (sectionOf I hBA hCA n hA hp hq hr htp htq G θ d) :=
  ((CanonicalRecursiveSemantics.state I.rows (proper_boundary I hBA hCA) n hA).section_supported
    hA _ _ hK hθG d).substitute hGK (paste_supported I hsp hsq hr)

/-- In the first scope the support inventory is exactly the two original vectors. -/
theorem section_supported {K : ℕ} (hK : n + 3 ≤ K)
    (hGK : ∀ z ∈ G, SelfVis K z) (hθG : θ ∈ G) (d : Cell (carrier I n hA)) :
    Supported K (G : Set ExtOrd) (Sum.elim p q)
      (sectionOf I hBA hCA n hA hp hq hr htp htq G θ d) :=
  section_supported_original I hBA hCA n hA hp hq hr htp htq hK hGK hθG
    (fun c => supported_field K (G : Set ExtOrd) (Sum.elim p q) (.inl c))
    (fun c => supported_field K (G : Set ExtOrd) (Sum.elim p q) (.inr c)) d

include hG hθ in
/-- Agreement is on every actual output coordinate, at fixed outer parameters. -/
theorem section_agreement {p' : Cell I.left.scheme → ExtOrd}
    {q' : Cell I.right.scheme → ExtOrd}
    (hp' : RespectsSemantics I.left.rows p') (hq' : RespectsSemantics I.right.rows q')
    (hr' : ∀ i, p' (I.shared.f i) = q' (I.shared.g i))
    (htp' : ∀ d, p' d ≠ ⊤) (htq' : ∀ d, q' d ≠ ⊤)
    {h : ExtOrd} (hh : h ∈ G) (hhθ : h ≤ θ) (hap : Agree p p' h) (haq : Agree q q' h) :
    Agree (sectionOf I hBA hCA n hA hp hq hr htp htq G θ)
      (sectionOf I hBA hCA n hA hp' hq' hr' htp' htq' G θ) h :=
  CanonicalRecursiveSemantics.selected_agreement I.rows (proper_boundary I hBA hCA) n hA
    hA _ _ _ _ hG hθ hh hhθ (paste_agreement I hr hr' hap haq)

end
end VaughtConjecture.Knight.WholeDonorOrdinarySections

end

end _Consolidated_024

-- Source: VaughtConjecture.Knight.OrdinaryReceivingSources
section _Consolidated_025

/-! # Ordinary catalogue sources on the literal two-face boundary

All fields are present at the final cutoff. Admission therefore supplies two
lawful whole input sections, agreeing on the literal common face. Pasting them
uses the actual ordered boundary; no auxiliary agreement or lawful extension
is assumed. The face identification below is purely an occurrence equation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OrdinaryReceivingSources
open Transform Value ExtOrd AmalgamationPlan CappedDonor CappedDonor.Ref
open OrdinaryFinalCatalogue SourcePrefixRows OrbitPrefixSupport
noncomputable section

variable {I : Type*} [Fintype I] {nP N : ℕ}
variable {P : SemScheme (nP + 1)} {C : SemScheme N} (R : Ref I nP N N P C)

theorem private_lawful (a : OrdinaryFinalCatalogue.Member R) :
    RespectsSemantics C.rows (fun d => a.val (.priv d)) := by
  obtain ⟨st, hs, -, -, he⟩ := a.property.2
  have h := hs.v_respects.toRespects (fun d => (present_priv_iff N d).mpr (gradeC_le d))
  convert h using 1
  funext d
  rw [← he, profile_present]
  rfl

theorem request_lawful (a : OrdinaryFinalCatalogue.Member R) :
    RespectsSemantics P.rows (fun d => a.val (.req d)) := by
  obtain ⟨st, hs, -, -, he⟩ := a.property.2
  have h := hs.u_respects.toRespects (fun d => (present_req_iff N d).mpr (req_grade_le R d))
  convert h using 1
  funext d
  rw [← he, profile_present]
  rfl

theorem face_agreement (a : OrdinaryFinalCatalogue.Member R) (d : P.scheme.below (R.A, R.KA)) :
    a.val (.priv (R.face d).1) = a.val (.req d.1) := by
  obtain ⟨st, hs, -, -, he⟩ := a.property.2
  rw [← he, profile_present, profile_present]
  exact (hs.face d (req_grade_le R d.1)).symm

variable {ι : Type*} [DecidableEq ι] {A B T : Finset ι} {plan : Finset (Finset ι)}
variable (W : WholeDonorBoundary.Input A B T plan nP N (nP + 1))
variable (R : Ref I nP N N W.right W.left)
variable (hface : ∀ i : Cell W.common.scheme,
  ∃ d : W.right.scheme.below (R.A, R.KA),
    d.1 = W.shared.g i ∧ (R.face d).1 = W.shared.f i)

include hface in
theorem shared (a : OrdinaryFinalCatalogue.Member R) (i : Cell W.common.scheme) :
    a.val (.priv (W.shared.f i)) = a.val (.req (W.shared.g i)) := by
  obtain ⟨d, hd, he⟩ := hface i
  rw [← hd, ← he]
  exact face_agreement R a d

def boundary (a : OrdinaryFinalCatalogue.Member R) : Cell W.boundary → ExtOrd :=
  W.paste (fun d => a.val (.priv d)) (fun d => a.val (.req d))

theorem boundary_private (a : OrdinaryFinalCatalogue.Member R) (d : Cell W.left.scheme) :
    boundary W R a (W.leftFace.map d) = a.val (.priv d) :=
  W.paste_left _ _ d

include hface in
theorem boundary_request (a : OrdinaryFinalCatalogue.Member R) (d : Cell W.right.scheme) :
    boundary W R a (W.rightFace.map d) = a.val (.req d) :=
  W.paste_right _ _ (shared W R hface a) d

include hface in
theorem boundary_lawful (a : OrdinaryFinalCatalogue.Member R) :
    RespectsSemantics W.rows (boundary W R a) :=
  W.paste_respects (private_lawful R a) (request_lawful R a) (shared W R hface a)

include hface in
theorem boundary_bound (a : OrdinaryFinalCatalogue.Member R) (d : Cell W.boundary) :
    boundary W R a d ≤ CanonicalFieldLayer.ceiling N (Field W.right W.left) :=
  WholeDonorOrdinarySections.paste_bound W (fun _ => member_bound R a _)
    (fun _ => member_bound R a _) (shared W R hface a) d

include hface in
theorem boundary_agreement {a b : OrdinaryFinalCatalogue.Member R} {h : ExtOrd}
    (hab : Agree a.val b.val h) :
    Agree (boundary W R a) (boundary W R b) h :=
  WholeDonorOrdinarySections.paste_agreement W (shared W R hface a) (shared W R hface b)
    (fun _ => hab _) (fun _ => hab _)

include hface in
theorem boundary_field (a : OrdinaryFinalCatalogue.Member R) (d : Cell W.boundary) :
    ∃ f : Field W.right W.left, boundary W R a d = a.val f := by
  rcases WholeDonorOrdinarySections.covered W d with ⟨c, rfl⟩ | ⟨c, rfl⟩
  · exact ⟨.priv c, boundary_private W R a c⟩
  · exact ⟨.req c, boundary_request W R hface a c⟩

include hface in
theorem boundary_support (a : OrdinaryFinalCatalogue.Member R) (G : Set ExtOrd)
    (d : Cell W.boundary) :
    Supported N G a.val (boundary W R a d) := by
  obtain ⟨f, hf⟩ := boundary_field W R hface a d
  rw [hf]
  exact supported_field N G a.val f

end
end VaughtConjecture.Knight.OrdinaryReceivingSources

end

end _Consolidated_025
