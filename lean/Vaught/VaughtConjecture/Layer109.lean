/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer034
public import VaughtConjecture.Layer041
public import VaughtConjecture.Layer083
public import VaughtConjecture.Layer100

/-!
# `VaughtConjecture.Layer109`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ScopeReplicationCarrier
section _Consolidated_001

/-! # Replicating full-scope auxiliary occurrences at mixed scopes

Keep the entire original enumeration and append one scope-tagged copy of each
full-scope cell at every proper mixed plan scope permitting its grade. Erasing
a scope tag preserves the grade, but need not preserve the scope. Original
proper owners retain their domains; auxiliary owners acquire new arguments.
No semantic or lifting hypothesis enters this finite carrier construction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopeReplicationCarrier
open AmalgamationPlan
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (B C : Finset ι)

def Mixed (U : Finset ι) : Prop := ¬ U ⊆ B ∧ ¬ U ⊆ C

abbrev Copy := {p : (↑D.plan) × Cell D //
  p.1.1 ≠ A ∧ Mixed B C p.1.1 ∧ D.scope p.2 = A ∧ D.grade p.2 ≤ p.1.1.card}

instance : Fintype (Copy D B C) := Fintype.ofFinite _

def scheme : CellScheme A where
  plan := D.plan
  isPlan := D.isPlan
  card := D.card + Fintype.card (Copy D B C)
  cell := Fin.addCases D.cell (fun i =>
    let p := (Fintype.equivFin (Copy D B C)).symm i
    (p.1.1.1, D.grade p.1.2))
  cell_mem c := by
    refine Fin.addCases ?_ ?_ c
    · intro d; simpa only [Fin.addCases_left] using D.cell_mem d
    · intro i
      simp only [Fin.addCases_right]
      let p := (Fintype.equivFin (Copy D B C)).symm i
      exact Plan.mem_gradedPlan.mpr ⟨p.1.1.2, D.grade_pos _, p.2.2.2.2⟩

def enumeration : (Cell D ⊕ Copy D B C) ≃ Cell (scheme D B C) :=
  (Equiv.sumCongr (Equiv.refl _) (Fintype.equivFin (Copy D B C))).trans finSumFinEquiv

abbrev old (d : Cell D) : Cell (scheme D B C) := enumeration D B C (.inl d)
abbrev added (p : Copy D B C) : Cell (scheme D B C) := enumeration D B C (.inr p)

theorem old_index (d : Cell D) : (scheme D B C).cell (old D B C d) = D.cell d := by
  change (scheme D B C).cell (Fin.castAdd (Fintype.card (Copy D B C)) d) = D.cell d
  unfold scheme
  simp only [Fin.addCases_left]

theorem added_index (p : Copy D B C) :
    (scheme D B C).cell (added D B C p) = (p.1.1.1, D.grade p.1.2) := by
  change (scheme D B C).cell (Fin.natAdd D.card (Fintype.equivFin (Copy D B C) p)) = _
  unfold scheme
  simp only [Fin.addCases_right, Equiv.symm_apply_apply]

theorem old_order : StrictMono (old D B C) := Fin.strictMono_castAdd _

theorem cases (d : Cell (scheme D B C)) :
    (∃ c, d = old D B C c) ∨ ∃ p, d = added D B C p := by
  obtain ⟨x, rfl⟩ := (enumeration D B C).surjective d
  cases x with
  | inl c => exact Or.inl ⟨c, rfl⟩
  | inr p => exact Or.inr ⟨p, rfl⟩

def erase (d : Cell (scheme D B C)) : Cell D :=
  match (enumeration D B C).symm d with
  | .inl c => c
  | .inr p => p.1.2

@[simp] theorem erase_old (d : Cell D) : erase D B C (old D B C d) = d := by
  simp only [erase, old, Equiv.symm_apply_apply]

@[simp] theorem erase_added (p : Copy D B C) : erase D B C (added D B C p) = p.1.2 := by
  simp only [erase, added, Equiv.symm_apply_apply]

theorem erase_grade (d : Cell (scheme D B C)) :
    D.grade (erase D B C d) = (scheme D B C).grade d := by
  rcases cases D B C d with ⟨c, rfl⟩ | ⟨p, rfl⟩
  · rw [erase_old]; exact (congrArg Prod.snd (old_index D B C c)).symm
  · rw [erase_added]; exact (congrArg Prod.snd (added_index D B C p)).symm

theorem erase_scope_of_ne (d : Cell (scheme D B C)) (h : D.scope (erase D B C d) ≠ A) :
    D.scope (erase D B C d) = (scheme D B C).scope d := by
  rcases cases D B C d with ⟨c, rfl⟩ | ⟨p, rfl⟩
  · rw [erase_old]; exact (congrArg Prod.fst (old_index D B C c)).symm
  · exact (h (by rw [erase_added]; exact p.2.2.2.1)).elim

theorem scope_le_erase (d : Cell (scheme D B C)) :
    (scheme D B C).scope d ⊆ D.scope (erase D B C d) := by
  rcases cases D B C d with ⟨c, rfl⟩ | ⟨p, rfl⟩
  · rw [erase_old]
    exact (congrArg Prod.fst (old_index D B C c)).le
  · rw [erase_added, p.2.2.2.1]
    exact (scheme D B C).isPlan.subset_of_mem ((scheme D B C).scope_mem_plan _)

theorem full_or_mixed (d : Cell (scheme D B C))
    (h : D.scope (erase D B C d) = A) :
    (scheme D B C).scope d = A ∨ Mixed B C ((scheme D B C).scope d) := by
  rcases cases D B C d with ⟨c, rfl⟩ | ⟨p, rfl⟩
  · exact Or.inl ((congrArg Prod.fst (old_index D B C c)).trans
      (by simpa only [erase_old, CellScheme.scope] using h))
  · exact Or.inr (by simpa only [CellScheme.scope, added_index] using p.2.2.1)

variable (hcover : ∀ c : Cell D, D.scope c ≠ A → D.scope c ⊆ B ∨ D.scope c ⊆ C)

include hcover in
theorem erase_le {d c : Cell (scheme D B C)}
    (h : GradedLe ((scheme D B C).cell d) ((scheme D B C).cell c)) :
    GradedLe (D.cell (erase D B C d)) (D.cell (erase D B C c)) := by
  refine ⟨?_, ?_⟩
  swap
  · change D.grade (erase D B C d) ≤ D.grade (erase D B C c)
    rw [erase_grade, erase_grade]
    exact h.2
  change D.scope (erase D B C d) ⊆ D.scope (erase D B C c)
  by_cases hc : D.scope (erase D B C c) = A
  · rw [hc]; exact D.isPlan.subset_of_mem (D.scope_mem_plan _)
  · rw [erase_scope_of_ne D B C c hc]
    rcases cases D B C d with ⟨e, rfl⟩ | ⟨p, rfl⟩
    · simpa only [erase_old, CellScheme.scope, old_index] using h.1
    · have hs : p.1.1.1 ⊆ D.scope (erase D B C c) := by
        rw [erase_scope_of_ne D B C c hc]
        simpa only [CellScheme.scope, added_index] using h.1
      rcases hcover _ hc with hb | hc'
      · exact (p.2.2.1.1 (hs.trans hb)).elim
      · exact (p.2.2.1.2 (hs.trans hc')).elim

def belowErase (c : Cell (scheme D B C)) :
    (scheme D B C).below ((scheme D B C).cell c) → D.below (D.cell (erase D B C c)) :=
  fun d => ⟨erase D B C d.1, erase_le D B C hcover d.2⟩

include hcover in
/-- New occurrences occupy formerly empty proper mixed indices. -/
theorem old_index_exhaustive (c : Cell D) (z : Cell (scheme D B C))
    (hz : (scheme D B C).cell z = D.cell c) : ∃ d, old D B C d = z := by
  rcases cases D B C z with ⟨d, rfl⟩ | ⟨p, rfl⟩
  · exact ⟨d, rfl⟩
  · have hs : p.1.1.1 = D.scope c := (congrArg Prod.fst (added_index D B C p)).symm.trans
      (congrArg Prod.fst hz)
    by_cases hc : D.scope c = A
    · exact (p.2.1 (hs.trans hc)).elim
    · rcases hcover c hc with hb | hc'
      · exact (p.2.2.1.1 (hs ▸ hb)).elim
      · exact (p.2.2.1.2 (hs ▸ hc')).elim

def oldBelow (J : Finset ι × ℕ) (d : D.below J) : (scheme D B C).below J :=
  ⟨old D B C d.1, by rw [old_index]; exact d.2⟩

/-- Relocate a full-scope prototype to an actual mixed scope, retaining its
identity. At the full scope use its existing occurrence. -/
def atScope (U : Finset ι) (hU : U ∈ D.plan) (hm : U = A ∨ Mixed B C U)
    (c : Cell D) (hc : D.scope c = A) (hg : D.grade c ≤ U.card) :
    Cell (scheme D B C) := by
  classical
  exact if h : U = A then old D B C c else
    added D B C ⟨(⟨U, hU⟩, c), h, hm.resolve_left h, hc, hg⟩

theorem atScope_index (U : Finset ι) (hU : U ∈ D.plan) (hm : U = A ∨ Mixed B C U)
    (c : Cell D) (hc : D.scope c = A) (hg : D.grade c ≤ U.card) :
    (scheme D B C).cell (atScope D B C U hU hm c hc hg) = (U, D.grade c) := by
  classical
  unfold atScope
  split_ifs with h
  · exact (old_index D B C c).trans (Prod.ext (hc.trans h.symm) rfl)
  · exact added_index D B C _

theorem erase_atScope (U : Finset ι) (hU : U ∈ D.plan) (hm : U = A ∨ Mixed B C U)
    (c : Cell D) (hc : D.scope c = A) (hg : D.grade c ≤ U.card) :
    erase D B C (atScope D B C U hU hm c hc hg) = c := by
  classical
  unfold atScope
  split_ifs <;> simp only [erase_old, erase_added]

/-- Any original availability witness at the erased target has an actual
occurrence at that target's scope, with exactly the same prototype. -/
theorem exists_at_index (t : Cell (scheme D B C)) (w : Cell D)
    (hw : D.cell w = D.cell (erase D B C t)) :
    ∃ z : Cell (scheme D B C),
      (scheme D B C).cell z = (scheme D B C).cell t ∧ erase D B C z = w := by
  by_cases ht : D.scope (erase D B C t) = A
  · have hws : D.scope w = A := (congrArg Prod.fst hw).trans ht
    have hwg : D.grade w = (scheme D B C).grade t :=
      (congrArg Prod.snd hw).trans (erase_grade D B C t)
    let z := atScope D B C ((scheme D B C).scope t) ((scheme D B C).scope_mem_plan t)
      (full_or_mixed D B C t ht) w hws (hwg ▸ (scheme D B C).grade_le_card_scope t)
    refine ⟨z, ?_, erase_atScope D B C _ _ _ _ _ _⟩
    exact (atScope_index D B C _ _ _ _ _ _).trans (by rw [hwg]; rfl)
  · refine ⟨old D B C w, (old_index D B C w).trans (hw.trans ?_), erase_old D B C w⟩
    exact Prod.ext (erase_scope_of_ne D B C t ht) (erase_grade D B C t)

end
end VaughtConjecture.Knight.ScopeReplicationCarrier

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ScopeReplicationSemantics
section _Consolidated_002

/-! # Actual rows and lawful duplication across mixed scopes

The rows are pulled back along prototype erasure. Locality reuses the same
faithful witness on the enlarged domain; availability relocates the original
witness to the actual target scope. This proves consistency without any mixed
lifting or arbitrary-section extension premise. Only original proper owners
retain an entire lower domain. Full-scope owners retain their old columns.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopeReplicationSemantics
open AmalgamationPlan Transform Value ExtOrd ScopeReplicationCarrier
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (B C : Finset ι)
  (hcover : ∀ c : Cell D, D.scope c ≠ A → D.scope c ⊆ B ∨ D.scope c ⊆ C)
  (sem : Semantics D)

def rows : Semantics (scheme D B C) where
  E c d := sem.E (erase D B C c) (belowErase D B C hcover c d)
  orderly c d := by
    change sem.E _ _ = extVisibilityReplace (sem.E _ _)
      ((scheme D B C).grade d.1) ((scheme D B C).grade d.1)
    rw [← erase_grade]
    exact sem.orderly _ _

theorem row_eq (c : Cell (scheme D B C))
    (d : (scheme D B C).below ((scheme D B C).cell c)) :
    (rows D B C hcover sem).E c d = sem.E (erase D B C c) (belowErase D B C hcover c d) :=
  rfl

/-- Every old source column is literal, even when the owner's new lower domain
contains additional copies. -/
theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows D B C hcover sem).E (old D B C c)
      ⟨old D B C d.1, by rw [old_index, old_index]; exact d.2⟩ = sem.E c d := by
  change sem.E _ _ = _
  exact sem.E_congr (erase_old D B C c) (erase_old D B C d.1)

/-- Lawful pullback to an actual lower domain. Its erased coordinates must lie
in the supplied original domain; no completeness or extension is assumed. -/
theorem duplicateBelow_respects {J K : Finset ι × ℕ}
    (hdom : ∀ d : (scheme D B C).below J, GradedLe (D.cell (erase D B C d.1)) K)
    {p : D.below K → ExtOrd} (hp : RespectsSemanticsBelow sem K p) :
    RespectsSemanticsBelow (rows D B C hcover sem) J
      (fun d => p ⟨erase D B C d.1, hdom d⟩) where
  orderly d := by
    change p _ = extVisibilityReplace (p _) ((scheme D B C).grade d.1)
      ((scheme D B C).grade d.1)
    rw [← erase_grade]
    exact hp.orderly _
  locality c := by
    have ht := (hp.locality ⟨erase D B C c.1, hdom c⟩).reindex
      (belowErase D B C hcover c.1)
    exact transformsTo_congr (funext fun d => erase_grade D B C d.1) rfl rfl ht
  availability c t hs hg := by
    have he := erase_le D B C hcover (d := c.1) (c := t.1) ⟨hs, hg.le⟩
    have heg : D.grade (erase D B C c.1) = D.grade (erase D B C t.1) := by
      rw [erase_grade, erase_grade]; exact hg
    obtain ⟨w, hw, hle⟩ := hp.availability
      ⟨erase D B C c.1, hdom c⟩ ⟨erase D B C t.1, hdom t⟩ he.1 heg
    obtain ⟨z, hz, hez⟩ := exists_at_index D B C t.1 w.1 hw
    refine ⟨⟨z, hz ▸ t.2⟩, hz, ?_⟩
    have hsub : (⟨erase D B C z, hdom ⟨z, hz ▸ t.2⟩⟩ : D.below K) = w :=
      Subtype.ext hez
    simpa only [hsub] using hle

/-- Duplication of any lawful whole section is lawful, including long source
rows, literal top and unsynchronized auxiliary values. -/
theorem duplicate_respects {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    RespectsSemantics (rows D B C hcover sem) (p ∘ erase D B C) := by
  have hd (d : (scheme D B C).below (A, A.card)) :
      GradedLe (D.cell (erase D B C d.1)) (A, A.card) :=
    ⟨D.isPlan.subset_of_mem (D.scope_mem_plan _),
      (D.grade_le_card_scope _).trans
        (Finset.card_le_card (D.isPlan.subset_of_mem (D.scope_mem_plan _)))⟩
  exact (duplicateBelow_respects D B C hcover sem hd (hp.toBelow (A, A.card))).toRespects
    (fun d => ⟨(scheme D B C).isPlan.subset_of_mem ((scheme D B C).scope_mem_plan d),
      ((scheme D B C).grade_le_card_scope d).trans
        (Finset.card_le_card ((scheme D B C).isPlan.subset_of_mem
          ((scheme D B C).scope_mem_plan d)))⟩)

/-- Consistency of the installed replicated rows is constructed, independently
of any lifting theorem. -/
theorem consistent (hc : sem.IsConsistent) : (rows D B C hcover sem).IsConsistent := by
  intro c
  exact duplicateBelow_respects D B C hcover sem
    (fun d => erase_le D B C hcover d.2) (hc (erase D B C c))

/-- Restriction to the retained single-copy occurrences is lawful. Availability
witnesses at old indices cannot be newly appended copies. -/
theorem restrict_respects {J : Finset ι × ℕ}
    {p : (scheme D B C).below J → ExtOrd}
    (hp : RespectsSemanticsBelow (rows D B C hcover sem) J p) :
    RespectsSemanticsBelow sem J (p ∘ ScopeReplicationCarrier.oldBelow D B C J) where
  orderly d := by
    simpa only [Function.comp_apply, CellScheme.grade, ScopeReplicationCarrier.oldBelow, old_index]
      using hp.orderly (ScopeReplicationCarrier.oldBelow D B C J d)
  locality c := by
    have ht := (hp.locality (ScopeReplicationCarrier.oldBelow D B C J c)).reindex
      (fun d : D.below (D.cell c.1) =>
        (⟨old D B C d.1, by rw [old_index, old_index]; exact d.2⟩ :
          (scheme D B C).below ((scheme D B C).cell (old D B C c.1))))
    exact transformsTo_congr
      (funext fun d => congrArg Prod.snd (old_index D B C d.1))
      (funext fun d => inherited_row D B C hcover sem c.1 d) rfl ht
  availability c t hs hg := by
    obtain ⟨w, hw, hle⟩ := hp.availability (ScopeReplicationCarrier.oldBelow D B C J c) (ScopeReplicationCarrier.oldBelow D B C J t)
      (by simpa only [CellScheme.scope, ScopeReplicationCarrier.oldBelow, old_index] using hs)
      (by simpa only [CellScheme.grade, ScopeReplicationCarrier.oldBelow, old_index] using hg)
    obtain ⟨z, hz⟩ := old_index_exhaustive D B C hcover t.1 w.1
      (hw.trans (old_index D B C t.1))
    have hzJ : GradedLe (D.cell z) J := by rw [← old_index D B C z, hz]; exact w.2
    refine ⟨⟨z, hzJ⟩, ?_, ?_⟩
    · exact (old_index D B C z).symm.trans (hz ▸ hw.trans (old_index D B C t.1))
    · have he : ScopeReplicationCarrier.oldBelow D B C J ⟨z, hzJ⟩ = w := Subtype.ext hz
      change p (ScopeReplicationCarrier.oldBelow D B C J c) ≤ p (ScopeReplicationCarrier.oldBelow D B C J ⟨z, hzJ⟩)
      rw [he]
      exact hle

/-- An arbitrary lawful section assigns the same value to nested copies of
one prototype. This uses actual locality and availability, not a renderer or
any synchronization/admission hypothesis. -/
theorem copy_eq {J : Finset ι × ℕ} {p : (scheme D B C).below J → ExtOrd}
    (hp : RespectsSemanticsBelow (rows D B C hcover sem) J p)
    (a b : (scheme D B C).below J)
    (hs : (scheme D B C).scope a.1 ⊆ (scheme D B C).scope b.1)
    (he : erase D B C a.1 = erase D B C b.1) : p a = p b := by
  have hg : (scheme D B C).grade a.1 = (scheme D B C).grade b.1 :=
    (erase_grade D B C a.1).symm.trans
      ((congrArg D.grade he).trans (erase_grade D B C b.1))
  have hw : ∃ w : (scheme D B C).below J,
      (scheme D B C).cell w.1 = (scheme D B C).cell b.1 ∧ p a ≤ p w ∧ p b ≤ p w := by
    rcases le_total (p a) (p b) with h | h
    · exact ⟨b, rfl, h, le_rfl⟩
    · obtain ⟨w, hi, hv⟩ := hp.availability a b hs hg
      exact ⟨w, hi, hv, h.trans hv⟩
  obtain ⟨w, hi, ha, hb⟩ := hw
  let da : (scheme D B C).below ((scheme D B C).cell w.1) :=
    ⟨a.1, hi ▸ (show GradedLe ((scheme D B C).cell a.1) ((scheme D B C).cell b.1)
      from ⟨hs, hg.le⟩)⟩
  let db : (scheme D B C).below ((scheme D B C).cell w.1) :=
    ⟨b.1, hi ▸ GradedLe.refl _⟩
  have hrow : (rows D B C hcover sem).E w.1 da = (rows D B C hcover sem).E w.1 db :=
    sem.E_congr rfl he
  obtain ⟨g, σ, _, _, _, _, _, hread⟩ := hp.locality w
  have hval : min (p a) (p w) = min (p b) (p w) := by
    calc
      _ = min (σ ((rows D B C hcover sem).E w.1 da))
          (g ((scheme D B C).grade a.1)) := hread da
      _ = min (σ ((rows D B C hcover sem).E w.1 db))
          (g ((scheme D B C).grade b.1)) := by rw [hrow, hg]
      _ = _ := (hread db).symm
  simpa only [min_eq_left ha, min_eq_left hb] using hval

/-- Any literal original face contained in either side remains occurrence-exact. -/
def face {T : Finset ι} {E : CellScheme T} {semE : Semantics E}
    (F : ExactSemanticFace semE sem) (hT : T ⊆ B ∨ T ⊆ C) :
    ExactSemanticFace semE (rows D B C hcover sem) where
  map := F.map.trans ⟨old D B C, (old_order D B C).injective⟩
  index d := (old_index D B C (F.map d)).trans (F.index d)
  exhaustive z hz := by
    rcases cases D B C z with ⟨d, rfl⟩ | ⟨p, rfl⟩
    · obtain ⟨e, he⟩ := F.exhaustive d (by
        simpa only [CellScheme.scope, old_index] using hz)
      exact ⟨e, congrArg (old D B C) he⟩
    · have hs : p.1.1.1 ⊆ T := by
        simpa only [CellScheme.scope, added_index] using hz
      exact (hT.elim (fun h => p.2.2.1.1 (hs.trans h))
        (fun h => p.2.2.1.2 (hs.trans h))).elim
  row c d := (inherited_row D B C hcover sem (F.map c)
    ⟨F.map d.1, by rw [F.index, F.index]; exact d.2⟩).trans (F.row c d)

end
end VaughtConjecture.Knight.ScopeReplicationSemantics

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.ScopeReplicationCharts
section _Consolidated_003

/-! # Maximal charts directly on a mixed lower domain

No whole-section extension is used. An actual chart at a mixed index has a
full-scope prototype, and reads the original prototype row through erasure.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopeReplicationCharts
open AmalgamationPlan Transform Value ExtOrd ScopeReplicationCarrier
open ScopeReplicationSemantics AmbientGradeCharts
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (B C : Finset ι)
  (hcover : ∀ c : Cell D, D.scope c ≠ A → D.scope c ⊆ B ∨ D.scope c ⊆ C)
  (sem : Semantics D)

include hcover in
theorem erase_index {U : Finset ι} {j : ℕ} (hm : U = A ∨ Mixed B C U)
    (c : Cell (scheme D B C)) (hc : (scheme D B C).cell c = (U, j)) :
    D.cell (erase D B C c) = (A, j) := by
  apply Prod.ext
  · change D.scope (erase D B C c) = A
    by_contra hne
    have hs : D.scope (erase D B C c) = U :=
      (erase_scope_of_ne D B C c hne).trans (congrArg Prod.fst hc)
    rcases hm with rfl | hm
    · exact hne hs
    · rcases hcover _ hne with hb | hc'
      · exact hm.1 (hs ▸ hb)
      · exact hm.2 (hs ▸ hc')
  · change D.grade (erase D B C c) = j
    exact (erase_grade D B C c).trans (congrArg Prod.snd hc)

theorem exists_chart {U : Finset ι} {j : ℕ}
    (hU : U ∈ D.plan) (hm : U = A ∨ Mixed B C U) (hj : j ≤ U.card)
    (c : Cell D) (hc : D.cell c = (A, j))
    {p : (scheme D B C).below (U, j) → ExtOrd}
    (hp : RespectsSemanticsBelow (rows D B C hcover sem) (U, j) p) :
    Nonempty (Chart (rows D B C hcover sem) (U, j) p j) := by
  let d := atScope D B C U hU hm c (congrArg Prod.fst hc)
    ((congrArg Prod.snd hc).le.trans hj)
  have hd : (scheme D B C).cell d = (U, j) :=
    (atScope_index D B C U hU hm c _ _).trans
      (by rw [show D.grade c = j from congrArg Prod.snd hc])
  exact AmbientGradeCharts.exists_chart hp ⟨⟨d, hd ▸ GradedLe.refl _⟩, hd⟩

variable {U : Finset ι} {j : ℕ} {p : (scheme D B C).below (U, j) → ExtOrd}
  (Ch : Chart (rows D B C hcover sem) (U, j) p j)

theorem chart_prototype_index (hm : U = A ∨ Mixed B C U) :
    D.cell (erase D B C Ch.owner.1) = (A, j) :=
  erase_index D B C hcover hm Ch.owner.1 Ch.index

/-- Read the original row on the actual mixed domain; no missing original
coordinate is assigned a value or assumed lawful. -/
theorem read_erased (d : (scheme D B C).below (U, j)) :
    Ch.shift (sem.E (erase D B C Ch.owner.1)
      (belowErase D B C hcover Ch.owner.1 (Ch.occurrence d d.2.2))) =
      min (p d) (p Ch.owner) :=
  Ch.read_capped d d.2.2

end
end VaughtConjecture.Knight.ScopeReplicationCharts

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ScopeReplicationAuxExtension
section _Consolidated_004

/-! # The auxiliary part of mixed extension, with individual cap receipts

At each target auxiliary use the prescription's actual copy of the same
prototype at the prescribed mixed scope. Literal retention follows from
nested copy equality. For cap retention, compare both occurrences to their
common target-scope copy in the actual ambient. No field readout determines
an unused rung's value, and no hidden-original lawfulness is assumed.
This is the auxiliary part only, not a theorem of whole extension lawfulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopeReplicationAuxExtension
open AmalgamationPlan Transform Value ExtOrd ScopeReplicationCarrier ScopeReplicationSemantics
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (B C : Finset ι)
  (hcover : ∀ c : Cell D, D.scope c ≠ A → D.scope c ⊆ B ∨ D.scope c ⊆ C)
  (sem : Semantics D)

def replica {U : Finset ι} {j : ℕ} (hU : U ∈ D.plan)
    (hm : U = A ∨ Mixed B C U) (hj : j ≤ U.card)
    (c : Cell D) (hc : D.scope c = A) (hg : D.grade c ≤ j) :
    (scheme D B C).below (U, j) :=
  ⟨atScope D B C U hU hm c hc (hg.trans hj),
    (atScope_index D B C U hU hm c hc (hg.trans hj)) ▸ ⟨le_rfl, hg⟩⟩

theorem replica_index {U j} (hU : U ∈ D.plan) (hm : U = A ∨ Mixed B C U) (hj : j ≤ U.card)
    (c) (hc) (hg) :
    (scheme D B C).cell (replica D B C hU hm hj c hc hg).1 = (U, D.grade c) :=
  atScope_index D B C U hU hm c hc (hg.trans hj)

theorem erase_replica {U j} (hU : U ∈ D.plan) (hm : U = A ∨ Mixed B C U) (hj : j ≤ U.card)
    (c) (hc) (hg) : erase D B C (replica D B C hU hm hj c hc hg).1 = c :=
  erase_atScope D B C U hU hm c hc (hg.trans hj)

variable {U V : Finset ι} {j : ℕ}
  (hU : U ∈ D.plan) (hmU : U = A ∨ Mixed B C U) (hjU : j ≤ U.card)

def value (p : (scheme D B C).below (U, j) → ExtOrd)
    (z : (scheme D B C).below (V, j)) (hz : D.scope (erase D B C z.1) = A) : ExtOrd :=
  p (replica D B C hU hmU hjU (erase D B C z.1) hz
    ((erase_grade D B C z.1).le.trans z.2.2))

/-- Exact retention at each prescribed auxiliary, irrespective of its height. -/
theorem literal (p : (scheme D B C).below (U, j) → ExtOrd)
    (hp : RespectsSemanticsBelow (rows D B C hcover sem) (U, j) p)
    (hUV : U ⊆ V) (z : (scheme D B C).below (U, j))
    (hz : D.scope (erase D B C z.1) = A) :
    value D B C hU hmU hjU p
      (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) z) hz = p z := by
  exact (copy_eq D B C hcover sem hp z
    (replica D B C hU hmU hjU (erase D B C z.1) hz
      ((erase_grade D B C z.1).le.trans z.2.2))
    (by
      change (scheme D B C).scope z.1 ⊆ ((scheme D B C).cell _).1
      rw [replica_index]; exact z.2.1)
    (erase_replica D B C hU hmU hjU _ _ _).symm).symm

/-- Any auxiliary under the target equals its own target-scope copy, in an
arbitrary lawful target-local section. -/
theorem eq_target_copy (hV : V ∈ D.plan) (hmV : V = A ∨ Mixed B C V) (hjV : j ≤ V.card)
    {q : (scheme D B C).below (V, j) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows D B C hcover sem) (V, j) q)
    (z : (scheme D B C).below (V, j)) (hz : D.scope (erase D B C z.1) = A) :
    q z = q (replica D B C hV hmV hjV (erase D B C z.1) hz
      ((erase_grade D B C z.1).le.trans z.2.2)) :=
  copy_eq D B C hcover sem hq z _
    (by
      change (scheme D B C).scope z.1 ⊆ ((scheme D B C).cell _).1
      rw [replica_index]; exact z.2.1)
    (erase_replica D B C hV hmV hjV _ _ _).symm

/-- Every auxiliary keeps its own old cap, including unused rungs and tips.
Only the actual prescription's cap equations and target lawfulness are used. -/
theorem cap (hV : V ∈ D.plan) (hmV : V = A ∨ Mixed B C V) (hjV : j ≤ V.card)
    (hUV : U ⊆ V) (p : (scheme D B C).below (U, j) → ExtOrd)
    {q : (scheme D B C).below (V, j) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows D B C hcover sem) (V, j) q)
    {γ : ExtOrd} (hag : ∀ d, min (q (CellScheme.below.mono
      (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) d)) γ = min (p d) γ)
    (z : (scheme D B C).below (V, j)) (hz : D.scope (erase D B C z.1) = A) :
    min (value D B C hU hmU hjU p z hz) γ = min (q z) γ := by
  let u := replica D B C hU hmU hjU (erase D B C z.1) hz
    ((erase_grade D B C z.1).le.trans z.2.2)
  let v := replica D B C hV hmV hjV (erase D B C z.1) hz
    ((erase_grade D B C z.1).le.trans z.2.2)
  let u' := CellScheme.below.mono (D := scheme D B C) (show GradedLe (U, j) (V, j)
    from ⟨hUV, le_rfl⟩) u
  have huq : q u' = q v := copy_eq D B C hcover sem hq u' v
    (by
      change ((scheme D B C).cell u.1).1 ⊆ ((scheme D B C).cell v.1).1
      rw [replica_index, replica_index]; exact hUV)
    ((erase_replica D B C hU hmU hjU (erase D B C z.1) hz
      ((erase_grade D B C z.1).le.trans z.2.2)).trans
      (erase_replica D B C hV hmV hjV (erase D B C z.1) hz
        ((erase_grade D B C z.1).le.trans z.2.2)).symm)
  have hzq : q z = q v := eq_target_copy D B C hcover sem hV hmV hjV hq z hz
  exact (hag u).symm.trans (congrArg (fun x => min x γ) (huq.trans hzq.symm))

end
end VaughtConjecture.Knight.ScopeReplicationAuxExtension

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.ScopeReplicationLifting
section _Consolidated_005

/-! # Whole-target section equivalence and all-coordinate lift transport

On a full-scope graded domain, lawful replicated sections are exactly the
duplicates of lawful single-copy sections. This is derived from actual copy
equality. Consequently an original-face lift transfers with every occurrence's
cap retained. No mixed-prescription extension, source admission, or missing
original-face lift is assumed proved by this module.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopeReplicationLifting
open AmalgamationPlan Transform Value ExtOrd ScopeReplicationCarrier
open ScopeReplicationSemantics CoatomBoundaryExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (B C : Finset ι)
  (hcover : ∀ c : Cell D, D.scope c ≠ A → D.scope c ⊆ B ∨ D.scope c ⊆ C)
  (sem : Semantics D)

def fullErase (j : ℕ) (d : (scheme D B C).below (A, j)) : D.below (A, j) :=
  ⟨erase D B C d.1, D.isPlan.subset_of_mem (D.scope_mem_plan _),
    (erase_grade D B C d.1).le.trans d.2.2⟩

def duplicate {j : ℕ} (p : D.below (A, j) → ExtOrd) : (scheme D B C).below (A, j) → ExtOrd :=
  p ∘ fullErase D B C j

theorem duplicate_lawful {j : ℕ} {p : D.below (A, j) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (A, j) p) :
    RespectsSemanticsBelow (rows D B C hcover sem) (A, j) (duplicate D B C p) :=
  duplicateBelow_respects D B C hcover sem (fun d => (fullErase D B C j d).2) hp

theorem restrict_duplicate {j : ℕ} (p : D.below (A, j) → ExtOrd) :
    duplicate D B C p ∘ ScopeReplicationCarrier.oldBelow D B C (A, j) = p := by
  funext d
  exact congrArg p (Subtype.ext (erase_old D B C d.1))

/-- Every auxiliary copy is retained individually, not reconstructed from
field readouts or a selected profile. -/
theorem duplicate_restrict {j : ℕ} {p : (scheme D B C).below (A, j) → ExtOrd}
    (hp : RespectsSemanticsBelow (rows D B C hcover sem) (A, j) p) :
    duplicate D B C (p ∘ ScopeReplicationCarrier.oldBelow D B C (A, j)) = p := by
  funext d
  apply (copy_eq D B C hcover sem hp d (ScopeReplicationCarrier.oldBelow D B C (A, j) (fullErase D B C j d))
    ?_ ?_).symm
  · change (scheme D B C).scope d.1 ⊆ (scheme D B C).scope (old D B C (erase D B C d.1))
    simpa only [CellScheme.scope, old_index] using scope_le_erase D B C d.1
  · exact (erase_old D B C (erase D B C d.1)).symm

/-- A single-copy original-face lift gives a replicated full-target lift at
the same external cap, bottom and top included. -/
theorem lift_to_full {I : Finset ι × ℕ} {j : ℕ} (h : GradedLe I (A, j))
    (hside : I.1 ⊆ B ∨ I.1 ⊆ C) (hl : CappedLift sem h) :
    CappedLift (rows D B C hcover sem) h := by
  intro p q γ hp hq hγ hag
  let p' := p ∘ ScopeReplicationCarrier.oldBelow D B C I
  let q' := q ∘ ScopeReplicationCarrier.oldBelow D B C (A, j)
  have hp' : RespectsSemanticsBelow sem I p' := restrict_respects D B C hcover sem hp
  have hq' : RespectsSemanticsBelow sem (A, j) q' := restrict_respects D B C hcover sem hq
  obtain ⟨r, hr, hcap, hread⟩ := hl p' q' γ hp' hq' hγ (fun d => hag (ScopeReplicationCarrier.oldBelow D B C I d))
  refine ⟨duplicate D B C r, duplicate_lawful D B C hcover sem hr, ?_, ?_⟩
  · intro d
    have hc := hcap (fullErase D B C j d)
    have he := congrFun (duplicate_restrict D B C hcover sem hq) d
    exact hc.trans (congrArg (fun x => min x γ) he)
  · intro d
    rcases cases D B C d.1 with ⟨c, hc⟩ | ⟨a, ha⟩
    · have hcI : GradedLe (D.cell c) I := by rw [← old_index D B C c, ← hc]; exact d.2
      have he : ScopeReplicationCarrier.oldBelow D B C I ⟨c, hcI⟩ = d := Subtype.ext hc.symm
      rw [← he]
      change r (fullErase D B C j (CellScheme.below.mono h
        (ScopeReplicationCarrier.oldBelow D B C I ⟨c, hcI⟩))) = p' ⟨c, hcI⟩
      have hf : fullErase D B C j (CellScheme.below.mono h
          (ScopeReplicationCarrier.oldBelow D B C I ⟨c, hcI⟩)) = CellScheme.below.mono h ⟨c, hcI⟩ :=
        Subtype.ext (erase_old D B C c)
      exact (congrArg r hf).trans (hread ⟨c, hcI⟩)
    · have hs : a.1.1.1 ⊆ I.1 := by
        simpa only [ha, added_index] using d.2.1
      exact (hside.elim (fun hb => a.2.2.1.1 (hs.trans hb))
        (fun hc => a.2.2.1.2 (hs.trans hc))).elim

end
end VaughtConjecture.Knight.ScopeReplicationLifting

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.ScopeReplicationRestriction
section _Consolidated_006

/-! # Restriction determines every auxiliary occurrence

The smaller mixed domain contains a copy of each relevant auxiliary prototype.
Two lawful target sections agreeing there agree at every auxiliary, including
copies at scopes incomparable with the prescribed scope. No field recognition
or hidden-original completion is assumed in this generic lemma.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopeReplicationRestriction
open AmalgamationPlan Transform Value ExtOrd ScopeReplicationCarrier
open ScopeReplicationSemantics ScopeReplicationAuxExtension
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
  (D : CellScheme A) (B C : Finset ι)
  (hcover : ∀ c : Cell D, D.scope c ≠ A → D.scope c ⊆ B ∨ D.scope c ⊆ C)
  (sem : Semantics D) {U V : Finset ι} {j : ℕ}
  (hU : U ∈ D.plan) (hmU : U = A ∨ Mixed B C U) (hjU : j ≤ U.card)
  (hV : V ∈ D.plan) (hmV : V = A ∨ Mixed B C V) (hjV : j ≤ V.card)
  (hUV : U ⊆ V)

include hU hmU hjU hV hmV hjV in
theorem auxiliary_eq {p q : (scheme D B C).below (V, j) → ExtOrd}
    (hp : RespectsSemanticsBelow (rows D B C hcover sem) (V, j) p)
    (hq : RespectsSemanticsBelow (rows D B C hcover sem) (V, j) q)
    (hag : ∀ d : (scheme D B C).below (U, j),
      p (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) d) =
      q (CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩) d))
    (z : (scheme D B C).below (V, j)) (hz : D.scope (erase D B C z.1) = A) :
    p z = q z := by
  let p₀ := p ∘ CellScheme.below.mono (show GradedLe (U, j) (V, j) from ⟨hUV, le_rfl⟩)
  have hpz := cap D B C hcover sem hU hmU hjU hV hmV hjV hUV p₀ hp
    (γ := ⊤) (fun _ => rfl) z hz
  have hqz := cap D B C hcover sem hU hmU hjU hV hmV hjV hUV p₀ hq
    (γ := ⊤) (fun d => congrArg (fun x => min x ⊤) (hag d).symm) z hz
  simp only [min_top_right] at hpz hqz
  exact hpz.symm.trans hqz

end
end VaughtConjecture.Knight.ScopeReplicationRestriction

end

end _Consolidated_006
