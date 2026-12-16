/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Finite
public import VaughtConjecture.Knight.Part01
public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part05
public import VaughtConjecture.Knight.Part07
public import VaughtConjecture.Knight.Part08

/-!
# `VaughtConjecture.Knight.Part09`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.GradeTwoConsistency
section _Consolidated_001

/-! # Consistency of the two-level tower: the localities

Every new row of the tower (`Knight/GradeTwoTower.lean`) is local at every lower controller,
derived from the actual rows:

* **at an old controller**: the member's base locality, reindexed along the old lower set
  (`locality_at_old`);
* **at a level-one controller from a level-one row**: the identity shifter with the step
  suppressor at the level cap — base cells agree below the cap (`min_eq_of_levelCap`), siblings
  by the capped ultrametric identity (`min_levelCap_eq`) (`locality_one_one`);
* **at a level-one controller from a level-two row**: `Factorization.locality` with the owned
  witness and the decoder — (13) holds by construction (`factor_old`, `factor_new`), (14) is the
  level-one cap identity between the witness and the controller (`locality_two_one`);
* **at a level-two controller from a level-two row**: the identity shifter with the step
  suppressor at the level cap of the full decoded vectors (`locality_two_two`);
* **from a mute row**: the bottom transformation (`locality_mute`).

The availability clauses and the assembly into `towerSem_consistent` follow in
`Knight/GradeTwoAvailability.lean`.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}
  (sem₀ : Semantics D₀) (I M : ℕ) (P : (BaseCells D₀ 2 → ExtOrd) → Prop)
  (hAk : ∀ k, 1 ≤ k → k ≤ M + 2 → (A, k) ∈ Plan.gradedPlan D₀.plan)
  (hI : Fintype.card (Cell D₀) + 2 ≤ I) (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A)

include sem₀ I M P hAk hI hproper

/-- The tower semantics' rows. -/
local notation "SE" => Semantics.E (towerSem sem₀ I M P hAk hI hproper)
/-- The tower's lower sets. -/
local notation "Tbelow" => CellScheme.below (tower sem₀ I M P hAk)
/-- The tower's graded indices. -/
local notation "Tcell" => CellScheme.cell (tower sem₀ I M P hAk)
/-- The tower's grades. -/
local notation "Tgrade" => CellScheme.grade (tower sem₀ I M P hAk)
/-- A new cell. -/
local notation "NEW" => addFull.new (hlevel sem₀ I M P hAk)
/-- An old cell. -/
local notation "OLD" => addFull.old (hlevel sem₀ I M P hAk)
/-- The lower-set equivalence of a new cell. -/
local notation "BN" => addFull.belowNew (hlevel sem₀ I M P hAk)
/-- The lower-set equivalence of an old cell. -/
local notation "BO" => addFull.belowOld (hlevel sem₀ I M P hAk) hproper
/-- The level of a new cell. -/
local notation "LV" => level sem₀ I M P
/-- The member of a new cell. -/
local notation "MEM" => memOf sem₀ I M P
/-- The row of a new cell. -/
local notation "ROW" => newRow sem₀ I M P hI

/-! ## Evaluating the rows -/

theorem E_new_apply (j : Fin (famCard sem₀ I M P)) (x) : SE (NEW j) (BN j x) = ROW j x :=
  addFull.addFullSem_E_new_apply (hlevel sem₀ I M P hAk) hproper sem₀ _ _ j x

theorem E_new_old (j : Fin (famCard sem₀ I M P)) (b : Cell D₀) (hb : D₀.grade b ≤ LV j) (h) :
    SE (NEW j) ⟨OLD b, h⟩ = ROW j (Sum.inl ⟨b, hb⟩) := by
  have := addFull.addFullSem_E_new (hlevel sem₀ I M P hAk) hproper sem₀ (newRow sem₀ I M P hI)
    (newRow_orderly sem₀ I M P hI) j ⟨OLD b, h⟩
  rw [addFull.belowNew_symm_old (hlevel sem₀ I M P hAk) j b hb h] at this
  exact this

theorem E_new_new (j j' : Fin (famCard sem₀ I M P)) (hj' : LV j' ≤ LV j) (h) :
    SE (NEW j) ⟨NEW j', h⟩ = ROW j (Sum.inr ⟨j', hj'⟩) := by
  have := addFull.addFullSem_E_new (hlevel sem₀ I M P hAk) hproper sem₀ (newRow sem₀ I M P hI)
    (newRow_orderly sem₀ I M P hI) j ⟨NEW j', h⟩
  rw [addFull.belowNew_symm_new (hlevel sem₀ I M P hAk) j j' hj' h] at this
  exact this

theorem E_old (i : Cell D₀) (d) : SE (OLD i) d = sem₀.E i ((BO i).symm d) :=
  addFull.addFullSem_E_old (hlevel sem₀ I M P hAk) hproper sem₀ _ _ i d

omit hI in
theorem grade_old_cell (i : Cell D₀) (d : Tbelow (Tcell (OLD i))) :
    Tgrade d.1 = D₀.grade ((BO i).symm d).1 := by
  conv_lhs => rw [← Equiv.apply_symm_apply (BO i) d]
  rw [addFull.belowOld_val]
  exact addFull.grade_old (hlevel sem₀ I M P hAk) _

omit hI in
theorem val_old_cell (i : Cell D₀) (d : Tbelow (Tcell (OLD i))) :
    d.1 = OLD ((BO i).symm d).1 := by
  conv_lhs => rw [← Equiv.apply_symm_apply (BO i) d]
  rw [addFull.belowOld_val]

/-- The row of a new cell at the inclusion of an old cell below a new controller. -/
theorem E_new_incl_old (j j' : Fin (famCard sem₀ I M P)) (hj' : LV j' ≤ LV j) (b : Cell D₀)
    (hb : D₀.grade b ≤ LV j') :
    SE (NEW j) (CellScheme.below.incl (BN j (Sum.inr ⟨j', hj'⟩)) (BN j' (Sum.inl ⟨b, hb⟩))) =
      ROW j (Sum.inl ⟨b, hb.trans hj'⟩) :=
  E_new_old sem₀ I M P hAk hI hproper j b (hb.trans hj') _

/-- The row of a new cell at the inclusion of a new cell below a new controller. -/
theorem E_new_incl_new (j j' j'' : Fin (famCard sem₀ I M P)) (hj' : LV j' ≤ LV j)
    (hj'' : LV j'' ≤ LV j') :
    SE (NEW j) (CellScheme.below.incl (BN j (Sum.inr ⟨j', hj'⟩)) (BN j' (Sum.inr ⟨j'', hj''⟩))) =
      ROW j (Sum.inr ⟨j'', hj''.trans hj'⟩) :=
  E_new_new sem₀ I M P hAk hI hproper j j'' (hj''.trans hj') _

omit hI hproper in
theorem grade_belowNew_old (j : Fin (famCard sem₀ I M P)) (b : Cell D₀) (hb : D₀.grade b ≤ LV j) :
    Tgrade (BN j (Sum.inl ⟨b, hb⟩)).1 = D₀.grade b := by
  rw [addFull.belowNew_inl]; exact addFull.grade_old _ b

omit hI hproper in
theorem grade_belowNew_new (j j' : Fin (famCard sem₀ I M P)) (hj' : LV j' ≤ LV j) :
    Tgrade (BN j (Sum.inr ⟨j', hj'⟩)).1 = LV j' := by
  rw [addFull.belowNew_inr]; exact addFull.grade_new _ j'

omit hI hproper in
/-- A cell of the lower set of a new cell is an old cell or a new cell of no larger level. -/
theorem below_new_cases (j : Fin (famCard sem₀ I M P)) (Sig : Tbelow (Tcell (NEW j))) :
    (∃ (b : Cell D₀) (hb : D₀.grade b ≤ LV j), Sig = BN j (Sum.inl ⟨b, hb⟩)) ∨
    ∃ (j' : Fin (famCard sem₀ I M P)) (hj' : LV j' ≤ LV j), Sig = BN j (Sum.inr ⟨j', hj'⟩) := by
  obtain ⟨x, rfl⟩ := (BN j).surjective Sig
  rcases x with ⟨b, hb⟩ | ⟨j', hj'⟩
  · exact Or.inl ⟨b, hb, rfl⟩
  · exact Or.inr ⟨j', hj', rfl⟩

/-! ## Rows evaluated on identified members -/

omit hAk hproper in
theorem newRow_one_old {j : Fin (famCard sem₀ I M P)} {m : Member₁ sem₀ I} (hm : MEM j = Sum.inl m)
    (b : Cell D₀) (hb : D₀.grade b ≤ LV j) :
    ROW j (Sum.inl ⟨b, hb⟩) = m.F ⟨b, hb.trans_eq (level_eq_of_memOf_inl sem₀ I M P hm)⟩ := by
  rw [newRow_eq sem₀ I M P hI hm]; rfl

omit hAk hproper in
theorem newRow_two_old {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) (b : Cell D₀) (hb : D₀.grade b ≤ LV j) :
    ROW j (Sum.inl ⟨b, hb⟩) = m.F ⟨b, hb.trans_eq (level_eq_of_memOf_inr_inl sem₀ I M P hm)⟩ := by
  rw [newRow_eq sem₀ I M P hI hm]; rfl

omit hAk hproper in
theorem newRow_one_new {j : Fin (famCard sem₀ I M P)} {m : Member₁ sem₀ I} (hm : MEM j = Sum.inl m)
    (j' : Fin (famCard sem₀ I M P)) (hj' : LV j' ≤ LV j) :
    ROW j (Sum.inr ⟨j', hj'⟩) =
      match MEM j' with
      | Sum.inl m' => levelCap 1 I m.F m.γ m'.F m'.γ
      | Sum.inr _ => ⊥ := by
  rw [newRow_eq sem₀ I M P hI hm]; rfl

omit hAk hproper in
theorem newRow_two_new {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) (j' : Fin (famCard sem₀ I M P)) (hj' : LV j' ≤ LV j) :
    ROW j (Sum.inr ⟨j', hj'⟩) =
      match MEM j' with
      | Sum.inl m' => readOne sem₀ I P hI m m'
      | Sum.inr (Sum.inl m') =>
          levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
      | Sum.inr (Sum.inr _) => ⊥ := by
  rw [newRow_eq sem₀ I M P hI hm]; rfl

omit hAk hproper in
theorem newRow_mute {j : Fin (famCard sem₀ I M P)} {i : Fin M} (hm : MEM j = Sum.inr (Sum.inr i))
    (x) : ROW j x = ⊥ := by
  rw [newRow_eq sem₀ I M P hI hm]
  rcases x with _ | _ <;> rfl

/-! ## Locality at an old controller -/

/-- **Locality of a new row at an old controller**, from the member's base locality. -/
theorem locality_at_old {j : Fin (famCard sem₀ I M P)} {k : ℕ} (F : BaseCells D₀ k → ExtOrd)
    (hF : RespectsBase sem₀ k F) (hk : LV j = k)
    (hrow : ∀ (b' : Cell D₀) (hb' : D₀.grade b' ≤ LV j),
      ROW j (Sum.inl ⟨b', hb'⟩) = F ⟨b', hb'.trans_eq hk⟩)
    (b : Cell D₀) (hb : D₀.grade b ≤ LV j) :
    TransformsTo (fun d : Tbelow (Tcell (OLD b)) => Tgrade d.1) (SE (OLD b))
      (fun d => min (SE (NEW j) (CellScheme.below.incl (BN j (Sum.inl ⟨b, hb⟩)) d))
        (SE (NEW j) (BN j (Sum.inl ⟨b, hb⟩)))) := by
  set e := BO b with he
  have loc := (hF.locality ⟨b, hb.trans_eq hk⟩).reindex e.symm
  convert loc using 1
  · funext d
    exact grade_old_cell sem₀ I M P hAk hproper b d
  · funext d
    exact E_old sem₀ I M P hAk hI hproper b d
  · funext d
    simp only [Function.comp]
    have h1 : SE (NEW j) (BN j (Sum.inl ⟨b, hb⟩)) = F ⟨b, hb.trans_eq hk⟩ := by
      rw [E_new_apply]
      exact hrow b hb
    have hgr : D₀.grade (e.symm d).1 ≤ LV j :=
      ((e.symm d).2.2 : D₀.grade (e.symm d).1 ≤ D₀.grade b).trans hb
    have hd : SE (NEW j) (CellScheme.below.incl (BN j (Sum.inl ⟨b, hb⟩)) d) =
        F ⟨(e.symm d).1, hgr.trans_eq hk⟩ := by
      have hval : CellScheme.below.incl (BN j (Sum.inl ⟨b, hb⟩)) d =
          ⟨OLD (e.symm d).1, by
            rw [← val_old_cell sem₀ I M P hAk hproper b d]
            exact (CellScheme.below.incl (BN j (Sum.inl ⟨b, hb⟩)) d).2⟩ :=
        Subtype.ext (val_old_cell sem₀ I M P hAk hproper b d)
      rw [hval, E_new_old sem₀ I M P hAk hI hproper j _ hgr, hrow _ hgr]
    rw [h1, hd]

/-! ## Locality at a level-one controller, from a level-one row -/

/-- **Sibling locality at level one**: the identity shifter with the step suppressor at the level
cap. -/
theorem locality_one_one {j : Fin (famCard sem₀ I M P)} {m : Member₁ sem₀ I}
    (hm : MEM j = Sum.inl m) {j' : Fin (famCard sem₀ I M P)} {m' : Member₁ sem₀ I}
    (hm' : MEM j' = Sum.inl m')
    (hj' : LV j' ≤ LV j) :
    TransformsTo (fun d : Tbelow (Tcell (NEW j')) => Tgrade d.1) (SE (NEW j'))
      (fun d => min (SE (NEW j) (CellScheme.below.incl (BN j (Sum.inr ⟨j', hj'⟩)) d))
        (SE (NEW j) (BN j (Sum.inr ⟨j', hj'⟩)))) := by
  have hl1' := level_eq_of_memOf_inl sem₀ I M P hm'
  set e := levelCap 1 I m.F m.γ m'.F m'.γ with he
  have hSig : SE (NEW j) (BN j (Sum.inr ⟨j', hj'⟩)) = e := by
    rw [E_new_apply, newRow_one_new sem₀ I M P hI hm, hm']
  refine ⟨stepSuppressor 1 e, id, fun n m hnm => stepSuppressor_anti _ _ hnm,
    fun n => (stepSuppressor_selfVis (levelCap_selfVis _ _ _ _ _ _) n).symm, rfl, monotone_id,
    fun _ _ _ _ _ => rfl, fun d => ?_⟩
  dsimp only
  rw [hSig]
  rcases below_new_cases sem₀ I M P hAk j' d with ⟨b, hb, rfl⟩ | ⟨j'', hj'', rfl⟩
  · have h1 := E_new_incl_old sem₀ I M P hAk hI hproper j j' hj' b hb
    rw [newRow_one_old sem₀ I M P hI hm] at h1
    have h2 := E_new_apply sem₀ I M P hAk hI hproper j' (Sum.inl ⟨b, hb⟩)
    rw [newRow_one_old sem₀ I M P hI hm'] at h2
    rw [h1, h2, grade_belowNew_old sem₀ I M P hAk, stepSuppressor_of_le (hb.trans hl1'.le)]
    exact min_eq_of_levelCap 1 I m.F m.γ m'.F m'.γ _
  · have h1 := E_new_incl_new sem₀ I M P hAk hI hproper j j' j'' hj' hj''
    rw [newRow_one_new sem₀ I M P hI hm] at h1
    have h2 := E_new_apply sem₀ I M P hAk hI hproper j' (Sum.inr ⟨j'', hj''⟩)
    rw [newRow_one_new sem₀ I M P hI hm'] at h2
    rw [h1, h2, grade_belowNew_new sem₀ I M P hAk, stepSuppressor_of_le (hj''.trans hl1'.le)]
    rcases hm'' : MEM j'' with m'' | m''
    · exact min_levelCap_eq 1 I m.F m.γ m'.F m'.γ m''.F m''.γ
    · simp

/-! ## Locality at a level-one controller, from a level-two row -/

omit hproper in
/-- The owned witness of a level-two member as a cell of the lower set of that member's cell. -/
noncomputable def witnessCell {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) : Tbelow (Tcell (NEW j)) :=
  BN j (Sum.inr ⟨idx sem₀ I M P (Sum.inl (m.witness hI)), by
    rw [level_idx, level_eq_of_memOf_inr_inl sem₀ I M P hm]; exact one_le_two⟩)

omit hAk hproper in
theorem memOf_witness (m : Member sem₀ I 2 P) :
    MEM (idx sem₀ I M P (Sum.inl (m.witness hI))) = Sum.inl (m.witness hI) :=
  memOf_idx _ _ _ _ _

omit hAk hproper in
theorem level_witness (m : Member sem₀ I 2 P) : LV (idx sem₀ I M P (Sum.inl (m.witness hI))) = 1 :=
  level_idx _ _ _ _ _

omit hproper in
theorem cell_witnessCell {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) :
    Tcell (witnessCell sem₀ I M P hAk hI hm).1 = ((Tcell (NEW j)).1, 1) := by
  unfold witnessCell
  rw [addFull.belowNew_inr, addFull.cell_new, addFull.cell_new, level_witness sem₀ I M P hI m]

/-- The witness row at an old cell below the controller. -/
theorem witness_at_old (m : Member sem₀ I 2 P) (b : Cell D₀) (hb1 : D₀.grade b ≤ 1) (h) :
    SE (NEW (idx sem₀ I M P (Sum.inl (m.witness hI)))) ⟨OLD b, h⟩ = (m.witness hI).F ⟨b, hb1⟩ := by
  have := E_new_old sem₀ I M P hAk hI hproper (idx sem₀ I M P (Sum.inl (m.witness hI))) b
    (by rw [level_witness sem₀ I M P hI m]; exact hb1) h
  rw [newRow_one_old sem₀ I M P hI (memOf_witness sem₀ I M P hI m)] at this
  exact this

/-- The witness row at a level-one cell below the controller. -/
theorem witness_at_new (m : Member sem₀ I 2 P) (j'' : Fin (famCard sem₀ I M P)) (hj1 : LV j'' ≤ 1)
    (h) :
    SE (NEW (idx sem₀ I M P (Sum.inl (m.witness hI)))) ⟨NEW j'', h⟩ =
      match MEM j'' with
      | Sum.inl m'' => levelCap 1 I (m.witness hI).F (m.witness hI).γ m''.F m''.γ
      | Sum.inr _ => ⊥ := by
  have := E_new_new sem₀ I M P hAk hI hproper (idx sem₀ I M P (Sum.inl (m.witness hI))) j''
    (by rw [level_witness sem₀ I M P hI m]; exact hj1) h
  rw [newRow_one_new sem₀ I M P hI (memOf_witness sem₀ I M P hI m)] at this
  exact this

/-- The witness row at the controller: the level-one cap of the witness and the controller. -/
theorem witness_at_controller (m : Member sem₀ I 2 P) {j' : Fin (famCard sem₀ I M P)}
    {m' : Member₁ sem₀ I} (hm' : MEM j' = Sum.inl m') (h) :
    SE (NEW (idx sem₀ I M P (Sum.inl (m.witness hI)))) ⟨NEW j', h⟩ =
      levelCap 1 I (m.witness hI).F (m.witness hI).γ m'.F m'.γ := by
  rw [witness_at_new sem₀ I M P hAk hI hproper m j' (level_eq_of_memOf_inl sem₀ I M P hm').le h,
    hm']

/-- **(13) at an old cell**: the level-two row is the decoded witness row. -/
theorem factor_old {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) (b : Cell D₀) (hb : D₀.grade b ≤ LV j)
    (hb1 : D₀.grade b ≤ 1) (h) :
    SE (NEW j) (BN j (Sum.inl ⟨b, hb⟩)) =
      m.dec (SE (NEW (idx sem₀ I M P (Sum.inl (m.witness hI)))) ⟨OLD b, h⟩) := by
  rw [witness_at_old sem₀ I M P hAk hI hproper m b hb1, E_new_apply,
    newRow_two_old sem₀ I M P hI hm, Member.dec_witness]
  rfl

/-- **(13) at a level-one cell**: the level-two row is the decoded witness row. -/
theorem factor_new {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) (j'' : Fin (famCard sem₀ I M P)) (hj'' : LV j'' ≤ LV j)
    (hj1 : LV j'' ≤ 1) (h) :
    SE (NEW j) (BN j (Sum.inr ⟨j'', hj''⟩)) =
      m.dec (SE (NEW (idx sem₀ I M P (Sum.inl (m.witness hI)))) ⟨NEW j'', h⟩) := by
  rw [witness_at_new sem₀ I M P hAk hI hproper m j'' hj1, E_new_apply,
    newRow_two_new sem₀ I M P hI hm]
  rcases hm'' : MEM j'' with m'' | m'' | i''
  · rfl
  · exfalso
    have := level_eq_of_memOf_inr_inl sem₀ I M P hm''
    omega
  · simp only
    unfold Member.dec
    rw [shift_bot]

/-- **The factorization of a level-two row at a level-one controller.** -/
noncomputable def factorization {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) {j' : Fin (famCard sem₀ I M P)} {m' : Member₁ sem₀ I}
    (hm' : MEM j' = Sum.inl m') (hj' : LV j' ≤ LV j) :
    Factorization (towerSem sem₀ I M P hAk hI hproper) (NEW j) (BN j (Sum.inr ⟨j', hj'⟩)) where
  j := 1
  grade_y := by rw [grade_belowNew_new sem₀ I M P hAk]; exact level_eq_of_memOf_inl sem₀ I M P hm'
  w := witnessCell sem₀ I M P hAk hI hm
  cell_w := cell_witnessCell sem₀ I M P hAk hI hm
  Dec := m.decoder _
  factor z hz := by
    rw [Member.decoder_toFun]
    rcases below_new_cases sem₀ I M P hAk j z with ⟨b, hb, rfl⟩ | ⟨j'', hj'', rfl⟩
    · exact factor_old sem₀ I M P hAk hI hproper hm b hb
        (by rw [grade_belowNew_old sem₀ I M P hAk] at hz; exact hz) _
    · exact factor_new sem₀ I M P hAk hI hproper hm j'' hj''
        (by rw [grade_belowNew_new sem₀ I M P hAk] at hz; exact hz) _
  meet z := by
    have hl1' := level_eq_of_memOf_inl sem₀ I M P hm'
    have ha := witness_at_controller sem₀ I M P hAk hI hproper m hm'
      (toWitness (cell_witnessCell sem₀ I M P hAk hI hm) (BN j (Sum.inr ⟨j', hj'⟩))
        (by rw [grade_belowNew_new sem₀ I M P hAk]; exact hl1'.le)).2
    rcases below_new_cases sem₀ I M P hAk j' z with ⟨b, hb, rfl⟩ | ⟨j'', hj'', rfl⟩
    · have hX := witness_at_old sem₀ I M P hAk hI hproper m b (hb.trans hl1'.le)
        (toWitness (cell_witnessCell sem₀ I M P hAk hI hm)
          (CellScheme.below.incl (BN j (Sum.inr ⟨j', hj'⟩)) (BN j' (Sum.inl ⟨b, hb⟩)))
          ((grade_belowNew_old sem₀ I M P hAk j' b hb).trans_le (hb.trans hl1'.le))).2
      have hY := E_new_apply sem₀ I M P hAk hI hproper j' (Sum.inl ⟨b, hb⟩)
      rw [newRow_one_old sem₀ I M P hI hm'] at hY
      exact (congrArg₂ min hX ha).trans
        ((min_eq_of_levelCap 1 I (m.witness hI).F (m.witness hI).γ m'.F m'.γ
          ⟨b, hb.trans hl1'.le⟩).trans (congrArg₂ min hY ha).symm)
    · have hX := witness_at_new sem₀ I M P hAk hI hproper m j'' (hj''.trans hl1'.le)
        (toWitness (cell_witnessCell sem₀ I M P hAk hI hm)
          (CellScheme.below.incl (BN j (Sum.inr ⟨j', hj'⟩)) (BN j' (Sum.inr ⟨j'', hj''⟩)))
          ((grade_belowNew_new sem₀ I M P hAk j' j'' hj'').trans_le (hj''.trans hl1'.le))).2
      have hY := E_new_apply sem₀ I M P hAk hI hproper j' (Sum.inr ⟨j'', hj''⟩)
      rw [newRow_one_new sem₀ I M P hI hm'] at hY
      rcases hm'' : MEM j'' with m'' | m''
      · rw [hm''] at hX hY
        dsimp only at hX hY
        exact (congrArg₂ min hX ha).trans
          ((min_levelCap_eq 1 I (m.witness hI).F (m.witness hI).γ m'.F m'.γ m''.F m''.γ).trans
            (congrArg₂ min hY ha).symm)
      · rw [hm''] at hX hY
        dsimp only at hX hY
        exact (congrArg₂ min hX ha).trans (congrArg₂ min hY ha).symm

/-- **Locality of a level-two row at a level-one controller**, by factorization. -/
theorem locality_two_one {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) {j' : Fin (famCard sem₀ I M P)} {m' : Member₁ sem₀ I}
    (hm' : MEM j' = Sum.inl m') (hj' : LV j' ≤ LV j) :
    TransformsTo (fun d : Tbelow (Tcell (NEW j')) => Tgrade d.1) (SE (NEW j'))
      (fun d => min (SE (NEW j) (CellScheme.below.incl (BN j (Sum.inr ⟨j', hj'⟩)) d))
        (SE (NEW j) (BN j (Sum.inr ⟨j', hj'⟩)))) :=
  (factorization sem₀ I M P hAk hI hproper hm hm' hj').locality

/-! ## Locality at a level-two controller, from a level-two row -/

/-- **Sibling locality at level two**: the identity shifter with the step suppressor at the level
cap of the full decoded vectors. -/
theorem locality_two_two {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) {j' : Fin (famCard sem₀ I M P)} {m' : Member sem₀ I 2 P}
    (hm' : MEM j' = Sum.inr (Sum.inl m')) (hj' : LV j' ≤ LV j) :
    TransformsTo (fun d : Tbelow (Tcell (NEW j')) => Tgrade d.1) (SE (NEW j'))
      (fun d => min (SE (NEW j) (CellScheme.below.incl (BN j (Sum.inr ⟨j', hj'⟩)) d))
        (SE (NEW j) (BN j (Sum.inr ⟨j', hj'⟩)))) := by
  have hl2' := level_eq_of_memOf_inr_inl sem₀ I M P hm'
  set e := levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ with he
  have hSig : SE (NEW j) (BN j (Sum.inr ⟨j', hj'⟩)) = e := by
    rw [E_new_apply, newRow_two_new sem₀ I M P hI hm, hm']
  refine ⟨stepSuppressor 2 e, id, fun n m hnm => stepSuppressor_anti _ _ hnm,
    fun n => (stepSuppressor_selfVis (levelCap_selfVis _ _ _ _ _ _) n).symm, rfl, monotone_id,
    fun _ _ _ _ _ => rfl, fun d => ?_⟩
  dsimp only
  rw [hSig]
  rcases below_new_cases sem₀ I M P hAk j' d with ⟨b, hb, rfl⟩ | ⟨j'', hj'', rfl⟩
  · have h1 := E_new_incl_old sem₀ I M P hAk hI hproper j j' hj' b hb
    rw [newRow_two_old sem₀ I M P hI hm] at h1
    have h2 := E_new_apply sem₀ I M P hAk hI hproper j' (Sum.inl ⟨b, hb⟩)
    rw [newRow_two_old sem₀ I M P hI hm'] at h2
    rw [h1, h2, grade_belowNew_old sem₀ I M P hAk, stepSuppressor_of_le (hb.trans hl2'.le)]
    exact min_eq_of_levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
      (Sum.inl ⟨b, hb.trans hl2'.le⟩)
  · have h1 := E_new_incl_new sem₀ I M P hAk hI hproper j j' j'' hj' hj''
    rw [newRow_two_new sem₀ I M P hI hm] at h1
    have h2 := E_new_apply sem₀ I M P hAk hI hproper j' (Sum.inr ⟨j'', hj''⟩)
    rw [newRow_two_new sem₀ I M P hI hm'] at h2
    rw [h1, h2, grade_belowNew_new sem₀ I M P hAk, stepSuppressor_of_le (hj''.trans hl2'.le)]
    rcases hm'' : MEM j'' with m'' | m'' | i''
    · exact min_eq_of_levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
        (Sum.inr m'')
    · exact min_levelCap_eq 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
        (fullVec sem₀ I P hI m'') m''.γ
    · simp

/-! ## Locality from a mute row -/

theorem locality_mute {j : Fin (famCard sem₀ I M P)} {i : Fin M} (hm : MEM j = Sum.inr (Sum.inr i))
    (Sig : Tbelow (Tcell (NEW j))) :
    TransformsTo (fun d : Tbelow (Tcell Sig.1) => Tgrade d.1) (SE Sig.1)
      (fun d => min (SE (NEW j) (CellScheme.below.incl Sig d)) (SE (NEW j) Sig)) := by
  have hrow : ∀ d, SE (NEW j) d = ⊥ := by
    intro d
    rw [addFull.addFullSem_E_new, newRow_mute sem₀ I M P hI hm]
  refine ⟨fun _ => ⊤, fun _ => ⊥, fun _ _ _ => le_refl ⊤, fun _ => rfl, rfl, monotone_const,
    fun _ _ _ _ _ => (extVisibilityReplace_bot _ _).symm, fun d => ?_⟩
  simp [hrow]

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GradeTwoAvailability
section _Consolidated_002

/-! # The two-level tower: availability, consistency, coding, completeness

* **Availability** of every new row toward every index of its lower set (`availability_new`):
  toward a proper index by the member's base availability; toward `(A, 1)` by a level-one member
  itself (its self-reading is its cap, `levelCap_self`) or by the owned witness of a level-two
  member (whose decoded reading of the witness is the member's cap, `dec_witness_cap`); toward
  `(A, 2)` by the level-two member itself.  Every reading of a member's row is under its cap
  (`row_le_cap_one`, `row_le_cap_two`).
* **Consistency** of every new row (`respects_new`, from the localities of
  `Knight/GradeTwoConsistency.lean`) and of the whole semantics (`towerSem_consistent`, with
  the base rows).
* **Coding** (`towerSem_isCoded`) and **completeness** (`tower_complete`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}
  (sem₀ : Semantics D₀) (I M : ℕ) (P : (BaseCells D₀ 2 → ExtOrd) → Prop)
  (hAk : ∀ k, 1 ≤ k → k ≤ M + 2 → (A, k) ∈ Plan.gradedPlan D₀.plan)
  (hI : Fintype.card (Cell D₀) + 2 ≤ I) (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A)

include sem₀ I M P hAk hI hproper

/-- The tower semantics' rows. -/
local notation "SE" => Semantics.E (towerSem sem₀ I M P hAk hI hproper)
/-- The tower's lower sets. -/
local notation "Tbelow" => CellScheme.below (tower sem₀ I M P hAk)
/-- The tower's graded indices. -/
local notation "Tcell" => CellScheme.cell (tower sem₀ I M P hAk)
/-- The tower's grades. -/
local notation "Tgrade" => CellScheme.grade (tower sem₀ I M P hAk)
/-- The tower's scopes. -/
local notation "Tscope" => CellScheme.scope (tower sem₀ I M P hAk)
/-- A new cell. -/
local notation "NEW" => addFull.new (hlevel sem₀ I M P hAk)
/-- An old cell. -/
local notation "OLD" => addFull.old (hlevel sem₀ I M P hAk)
/-- The lower-set equivalence of a new cell. -/
local notation "BN" => addFull.belowNew (hlevel sem₀ I M P hAk)
/-- The level of a new cell. -/
local notation "LV" => level sem₀ I M P
/-- The member of a new cell. -/
local notation "MEM" => memOf sem₀ I M P
/-- The row of a new cell. -/
local notation "ROW" => newRow sem₀ I M P hI

/-! ## Every reading is under the cap -/

omit M hAk hproper in
theorem readOne_le_cap (m : Member sem₀ I 2 P) (m' : Member₁ sem₀ I) :
    readOne sem₀ I P hI m m' ≤ m.γ :=
  m.dec_le_cap (ne_top_of_mem_alph (levelCap_mem _ _ _ _ _ _))

omit hAk hproper in
theorem row_le_cap_one (m : Member₁ sem₀ I) (k : ℕ) (hk : lv sem₀ I M P (Sum.inl m) = k) (x) :
    rowOf sem₀ I M P hI (Sum.inl m) k hk x ≤ m.γ := by
  rcases x with b | j'
  · exact m.le_cap _
  · change (match MEM j'.1 with
      | Sum.inl m' => levelCap 1 I m.F m.γ m'.F m'.γ
      | Sum.inr _ => ⊥) ≤ m.γ
    rcases MEM j'.1 with m' | m'
    · exact levelCap_le_left _ _ _ _ _ _
    · exact bot_le

omit hAk hproper in
theorem row_le_cap_two (m : Member sem₀ I 2 P) (k : ℕ)
    (hk : lv sem₀ I M P (Sum.inr (Sum.inl m)) = k)
    (x) : rowOf sem₀ I M P hI (Sum.inr (Sum.inl m)) k hk x ≤ m.γ := by
  rcases x with b | j'
  · exact m.le_cap _
  · change (match MEM j'.1 with
      | Sum.inl m' => readOne sem₀ I P hI m m'
      | Sum.inr (Sum.inl m') =>
          levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
      | Sum.inr (Sum.inr _) => ⊥) ≤ m.γ
    rcases MEM j'.1 with m' | m' | i'
    · exact readOne_le_cap sem₀ I P hI m m'
    · exact levelCap_le_left _ _ _ _ _ _
    · exact bot_le

/-- Every reading of a level-one row is under the member's cap. -/
theorem E_le_cap_one {j : Fin (famCard sem₀ I M P)} {m : Member₁ sem₀ I} (hm : MEM j = Sum.inl m)
    (d : Tbelow (Tcell (NEW j))) : SE (NEW j) d ≤ m.γ := by
  obtain ⟨x, rfl⟩ := (BN j).surjective d
  rw [E_new_apply, newRow_eq sem₀ I M P hI hm]
  exact row_le_cap_one sem₀ I M P hI m _ _ x

/-- Every reading of a level-two row is under the member's cap. -/
theorem E_le_cap_two {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) (d : Tbelow (Tcell (NEW j))) : SE (NEW j) d ≤ m.γ := by
  obtain ⟨x, rfl⟩ := (BN j).surjective d
  rw [E_new_apply, newRow_eq sem₀ I M P hI hm]
  exact row_le_cap_two sem₀ I M P hI m _ _ x

/-! ## The self-readings -/

/-- A level-one member reads itself at its cap. -/
theorem E_self_one {j : Fin (famCard sem₀ I M P)} {m : Member₁ sem₀ I} (hm : MEM j = Sum.inl m) :
    SE (NEW j) (BN j (Sum.inr ⟨j, le_rfl⟩)) = m.γ := by
  rw [E_new_apply, newRow_one_new sem₀ I M P hI hm, hm]
  exact levelCap_self _ _ _ _ m.γ_mem m.γ_vis

/-- A level-two member reads itself at its cap. -/
theorem E_self_two {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) : SE (NEW j) (BN j (Sum.inr ⟨j, le_rfl⟩)) = m.γ := by
  rw [E_new_apply, newRow_two_new sem₀ I M P hI hm, hm]
  exact levelCap_self _ _ _ _ m.γ_mem m.γ_vis

/-- A level-two member reads its owned witness at its cap. -/
theorem E_witness_two {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (hm : MEM j = Sum.inr (Sum.inl m)) :
    SE (NEW j) (witnessCell sem₀ I M P hAk hI hm) = m.γ := by
  unfold witnessCell
  rw [E_new_apply, newRow_two_new sem₀ I M P hI hm, memOf_witness sem₀ I M P hI m]
  change m.dec (levelCap 1 I (m.witness hI).F (m.witness hI).γ (m.witness hI).F (m.witness hI).γ) =
    m.γ
  rw [levelCap_self _ _ _ _ (m.witness hI).γ_mem (m.witness hI).γ_vis, Member.dec_witness_cap]

/-! ## Availability -/

omit hI in
/-- Below a new cell, a cell whose scope is contained in an old cell's scope is old. -/
theorem old_of_scope_subset {j : Fin (famCard sem₀ I M P)} (Sig : Tbelow (Tcell (NEW j)))
    (b₀ : Cell D₀) (hs : Tscope Sig.1 ⊆ Tscope (OLD b₀)) :
    ∃ (b : Cell D₀) (hb : D₀.grade b ≤ LV j), Sig = BN j (Sum.inl ⟨b, hb⟩) := by
  rcases below_new_cases sem₀ I M P hAk j Sig with ⟨b, hb, rfl⟩ | ⟨j', hj', rfl⟩
  · exact ⟨b, hb, rfl⟩
  · exfalso
    apply hproper b₀
    rw [addFull.belowNew_inr, addFull.scope_new, addFull.scope_old] at hs
    exact le_antisymm (D₀.isPlan.subset_of_mem (D₀.scope_mem_plan b₀)) hs

/-- **Availability toward a proper index**, from a member's base availability. -/
theorem availability_old {j : Fin (famCard sem₀ I M P)} {k : ℕ} (F : BaseCells D₀ k → ExtOrd)
    (hF : RespectsBase sem₀ k F) (hk : LV j = k)
    (hrow : ∀ (b' : Cell D₀) (hb' : D₀.grade b' ≤ LV j),
      ROW j (Sum.inl ⟨b', hb'⟩) = F ⟨b', hb'.trans_eq hk⟩)
    (Sig : Tbelow (Tcell (NEW j))) (b₀ : Cell D₀) (hb₀ : D₀.grade b₀ ≤ LV j)
    (hs : Tscope Sig.1 ⊆ Tscope (BN j (Sum.inl ⟨b₀, hb₀⟩)).1)
    (hg : Tgrade Sig.1 = Tgrade (BN j (Sum.inl ⟨b₀, hb₀⟩)).1) :
    ∃ Xi : Tbelow (Tcell (NEW j)), Tcell Xi.1 = Tcell (BN j (Sum.inl ⟨b₀, hb₀⟩)).1 ∧
      SE (NEW j) Sig ≤ SE (NEW j) Xi := by
  obtain ⟨b, hb, rfl⟩ := old_of_scope_subset sem₀ I M P hAk hproper Sig b₀ hs
  rw [addFull.belowNew_inl, addFull.belowNew_inl, addFull.scope_old, addFull.scope_old] at hs
  rw [addFull.belowNew_inl, addFull.belowNew_inl, addFull.grade_old, addFull.grade_old] at hg
  obtain ⟨Xi, hXi, hle⟩ := hF.availability ⟨b, hb.trans_eq hk⟩ ⟨b₀, hb₀.trans_eq hk⟩ hs hg
  have hgX : D₀.grade Xi.1 ≤ LV j := by
    unfold CellScheme.grade; rw [hXi]; exact hb₀
  refine ⟨BN j (Sum.inl ⟨Xi.1, hgX⟩), ?_, ?_⟩
  · rw [addFull.belowNew_inl, addFull.belowNew_inl, addFull.cell_old, addFull.cell_old, hXi]
  · rw [E_new_apply, E_new_apply, hrow, hrow]
    exact hle

/-- **Availability of every new row** toward every index of its lower set. -/
theorem availability_new (j : Fin (famCard sem₀ I M P)) (Sig Xi₀ : Tbelow (Tcell (NEW j)))
    (hs : Tscope Sig.1 ⊆ Tscope Xi₀.1) (hg : Tgrade Sig.1 = Tgrade Xi₀.1) :
    ∃ Xi : Tbelow (Tcell (NEW j)), Tcell Xi.1 = Tcell Xi₀.1 ∧ SE (NEW j) Sig ≤ SE (NEW j) Xi := by
  obtain ⟨t, hm⟩ : ∃ t, MEM j = t := ⟨_, rfl⟩
  rcases below_new_cases sem₀ I M P hAk j Xi₀ with ⟨b₀, hb₀, rfl⟩ | ⟨j₀, hj₀, rfl⟩
  · -- toward a proper index
    rcases t with m | m | i
    · exact availability_old sem₀ I M P hAk hI hproper m.F m.respects
        (level_eq_of_memOf_inl sem₀ I M P hm) (fun b' hb' => newRow_one_old sem₀ I M P hI hm b' hb')
        Sig b₀ hb₀ hs hg
    · exact availability_old sem₀ I M P hAk hI hproper m.F m.respects
        (level_eq_of_memOf_inr_inl sem₀ I M P hm)
        (fun b' hb' => newRow_two_old sem₀ I M P hI hm b' hb') Sig b₀ hb₀ hs hg
    · refine ⟨BN j (Sum.inl ⟨b₀, hb₀⟩), rfl, ?_⟩
      rw [addFull.addFullSem_E_new, addFull.addFullSem_E_new, newRow_mute sem₀ I M P hI hm,
        newRow_mute sem₀ I M P hI hm]
  · -- toward a full-scope index
    have hg' : Tgrade Sig.1 = LV j₀ := by rw [hg, grade_belowNew_new sem₀ I M P hAk]
    rcases t with m | m | i
    · -- a level-one member: itself
      have hl := level_eq_of_memOf_inl sem₀ I M P hm
      have hj₀' : LV j₀ = 1 := le_antisymm (hj₀.trans hl.le) (one_le_lv _ _ _ _ _)
      refine ⟨BN j (Sum.inr ⟨j, le_rfl⟩), ?_, ?_⟩
      · change Tcell (NEW j) = Tcell (NEW j₀)
        rw [addFull.cell_new, addFull.cell_new, hl, hj₀']
      · rw [E_self_one sem₀ I M P hAk hI hproper hm]
        exact E_le_cap_one sem₀ I M P hAk hI hproper hm Sig
    · -- a level-two member: its witness at level one, itself at level two
      have hl := level_eq_of_memOf_inr_inl sem₀ I M P hm
      have hj₀' : LV j₀ = 1 ∨ LV j₀ = 2 := by
        have h2 : LV j₀ ≤ 2 := hj₀.trans hl.le
        have h1 : 1 ≤ LV j₀ := one_le_lv sem₀ I M P (MEM j₀)
        omega
      rcases hj₀' with hj₀' | hj₀'
      · refine ⟨witnessCell sem₀ I M P hAk hI hm, ?_, ?_⟩
        · rw [cell_witnessCell sem₀ I M P hAk hI hm]
          change ((Tcell (NEW j)).1, 1) = Tcell (NEW j₀)
          rw [addFull.cell_new, addFull.cell_new, hj₀']
        · rw [E_witness_two sem₀ I M P hAk hI hproper hm]
          exact E_le_cap_two sem₀ I M P hAk hI hproper hm Sig
      · refine ⟨BN j (Sum.inr ⟨j, le_rfl⟩), ?_, ?_⟩
        · change Tcell (NEW j) = Tcell (NEW j₀)
          rw [addFull.cell_new, addFull.cell_new, hl, hj₀']
        · rw [E_self_two sem₀ I M P hAk hI hproper hm]
          exact E_le_cap_two sem₀ I M P hAk hI hproper hm Sig
    · refine ⟨BN j (Sum.inr ⟨j₀, hj₀⟩), rfl, ?_⟩
      rw [addFull.addFullSem_E_new, addFull.addFullSem_E_new, newRow_mute sem₀ I M P hI hm,
        newRow_mute sem₀ I M P hI hm]

/-! ## Consistency -/

/-- **Every new row respects the tower semantics** on its lower set. -/
theorem respects_new (j : Fin (famCard sem₀ I M P)) :
    RespectsSemanticsBelow (towerSem sem₀ I M P hAk hI hproper) (Tcell (NEW j)) (SE (NEW j)) where
  orderly := (towerSem sem₀ I M P hAk hI hproper).orderly (NEW j)
  locality Sig := by
    obtain ⟨t, hm⟩ : ∃ t, MEM j = t := ⟨_, rfl⟩
    rcases t with m | m | i
    · rcases below_new_cases sem₀ I M P hAk j Sig with ⟨b, hb, rfl⟩ | ⟨j', hj', rfl⟩
      · exact locality_at_old sem₀ I M P hAk hI hproper m.F m.respects
          (level_eq_of_memOf_inl sem₀ I M P hm)
          (fun b' hb' => newRow_one_old sem₀ I M P hI hm b' hb') b hb
      · obtain ⟨t', hm'⟩ : ∃ t', MEM j' = t' := ⟨_, rfl⟩
        rcases t' with m' | m' | i'
        · exact locality_one_one sem₀ I M P hAk hI hproper hm hm' hj'
        · exfalso
          have h1 := level_eq_of_memOf_inl sem₀ I M P hm
          have h2 := level_eq_of_memOf_inr_inl sem₀ I M P hm'
          omega
        · exfalso
          have h1 := level_eq_of_memOf_inl sem₀ I M P hm
          have h2 := level_eq_of_memOf_inr_inr sem₀ I M P hm'
          omega
    · rcases below_new_cases sem₀ I M P hAk j Sig with ⟨b, hb, rfl⟩ | ⟨j', hj', rfl⟩
      · exact locality_at_old sem₀ I M P hAk hI hproper m.F m.respects
          (level_eq_of_memOf_inr_inl sem₀ I M P hm)
          (fun b' hb' => newRow_two_old sem₀ I M P hI hm b' hb') b hb
      · obtain ⟨t', hm'⟩ : ∃ t', MEM j' = t' := ⟨_, rfl⟩
        rcases t' with m' | m' | i'
        · exact locality_two_one sem₀ I M P hAk hI hproper hm hm' hj'
        · exact locality_two_two sem₀ I M P hAk hI hproper hm hm' hj'
        · exfalso
          have h1 := level_eq_of_memOf_inr_inl sem₀ I M P hm
          have h2 := level_eq_of_memOf_inr_inr sem₀ I M P hm'
          omega
    · exact locality_mute sem₀ I M P hAk hI hproper hm Sig
  availability := availability_new sem₀ I M P hAk hI hproper j

/-- **The tower semantics is consistent**, given a consistent base. -/
theorem towerSem_consistent (hcons₀ : sem₀.IsConsistent) :
    (towerSem sem₀ I M P hAk hI hproper).IsConsistent := by
  intro Sig
  rcases addFull.cases (hlevel sem₀ I M P hAk) Sig with ⟨i, rfl⟩ | ⟨j, rfl⟩
  · exact addFull.respects_old (hlevel sem₀ I M P hAk) hproper sem₀ _ _ hcons₀ i
  · exact respects_new sem₀ I M P hAk hI hproper j

/-! ## Coding -/

omit hAk hproper in
theorem rowOf_isCoded (t : Fam sem₀ I M P) (k : ℕ) (hk : lv sem₀ I M P t = k) (x) :
    IsCodedLabel k (rowOf sem₀ I M P hI t k hk x) := by
  rcases t with m | m | i
  · have hk1 : k = 1 := hk.symm
    subst hk1
    rcases x with b | j'
    · exact m.F_isCoded _
    · change IsCodedLabel 1 (match MEM j'.1 with
        | Sum.inl m' => levelCap 1 I m.F m.γ m'.F m'.γ
        | Sum.inr _ => ⊥)
      rcases MEM j'.1 with m' | m'
      · exact isCodedLabel_of_mem_alph (levelCap_mem _ _ _ _ _ _)
      · exact Or.inl rfl
  · have hk2 : k = 2 := hk.symm
    subst hk2
    rcases x with b | j'
    · exact m.F_isCoded _
    · change IsCodedLabel 2 (match MEM j'.1 with
        | Sum.inl m' => readOne sem₀ I P hI m m'
        | Sum.inr (Sum.inl m') =>
            levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
        | Sum.inr (Sum.inr _) => ⊥)
      rcases MEM j'.1 with m' | m' | i'
      · exact m.dec_isCoded _
      · exact isCodedLabel_of_mem_alph (levelCap_mem _ _ _ _ _ _)
      · exact Or.inl rfl
  · exact Or.inl rfl

/-- **The tower semantics is coded**, given a coded base. -/
theorem towerSem_isCoded (hcoded₀ : sem₀.IsCoded) :
    (towerSem sem₀ I M P hAk hI hproper).IsCoded := by
  intro Sig d
  rcases addFull.cases (hlevel sem₀ I M P hAk) Sig with ⟨i, rfl⟩ | ⟨j, rfl⟩
  · rw [addFull.grade_old, E_old sem₀ I M P hAk hI hproper]
    exact hcoded₀ i _
  · rw [addFull.grade_new, addFull.addFullSem_E_new]
    exact rowOf_isCoded sem₀ I M P hI (MEM j) (LV j) rfl _

/-! ## Completeness -/

omit hI hproper in
/-- **The tower is complete**, given a base complete at every proper index and enough mute
levels. -/
theorem tower_complete (m₀ : Member sem₀ I 2 P)
    (hcomp₀ : ∀ BJ ∈ Plan.gradedPlan D₀.plan, BJ.1 ≠ A → ∃ d, D₀.cell d = BJ)
    (hM : ∀ k, 3 ≤ k → k ≤ A.card → k - 3 < M) : (tower sem₀ I M P hAk).IsComplete := by
  intro BJ hBJ
  by_cases hB : BJ.1 = A
  · have h := Plan.mem_gradedPlan.mp hBJ
    have hcard : BJ.2 ≤ A.card := by rw [← hB]; exact h.2.2
    have hpos : 0 < BJ.2 := h.2.1
    rcases Nat.lt_or_ge BJ.2 3 with hk3 | hk3
    · rcases Nat.lt_or_ge BJ.2 2 with hk2 | hk2
      · have hk : BJ.2 = 1 := by omega
        refine ⟨NEW (idx sem₀ I M P (Sum.inl (Member.bot sem₀ I 1))), ?_⟩
        rw [addFull.cell_new, level_idx]
        exact Prod.ext hB.symm hk.symm
      · have hk : BJ.2 = 2 := by omega
        refine ⟨NEW (idx sem₀ I M P (Sum.inr (Sum.inl m₀))), ?_⟩
        rw [addFull.cell_new, level_idx]
        exact Prod.ext hB.symm hk.symm
    · refine ⟨NEW (idx sem₀ I M P (Sum.inr (Sum.inr ⟨BJ.2 - 3, hM BJ.2 hk3 hcard⟩))), ?_⟩
      rw [addFull.cell_new, level_idx]
      refine Prod.ext hB.symm ?_
      change BJ.2 - 3 + 3 = BJ.2
      omega
  · obtain ⟨d, hd⟩ := hcomp₀ BJ hBJ hB
    exact ⟨OLD d, by rw [addFull.cell_old, hd]⟩

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GradeTwoCutoff
section _Consolidated_003

/-! # The two-level tower: the intended section and the cutoff forcing at a controller

**Part one of the acceptance test — the intended section exists.**  Every level-two member `m`
extends to a labelling respecting the whole tower semantics: its own row on the lower set of
its cell, `⊥` above grade two (`section_of_member`, by the full-scope zero extension of
`Knight/FullScopeZeroExtension.lean`).  The section carries the member's base labels literally
(`section_old`) and reads the member's cell at its cap (`section_self`).  A coded display —
context labels and requested labels in the alphabet at grade two, respecting the base, under a
cap — is a member, so its intended section exists.

**Part two — the forcing at a controller.**  At any cell `Sig` of any scheme whose row satisfies
the cutoff bound for reference data on its lower set, a respecting labelling that activates
`Sig` **above the cap** — `s Sig ≠ ⊥` and `s cap ≤ s Sig` — and carries the proper reference
`β + j` at the representative reads the request at least `β`: `truncExt β (s req) = ⊤`
(`readback_at_controller`: locality at `Sig` transports the bound, `CutoffBound.readback_top`
finishes).  On the tower, the display member's cell is such a controller (`tower_readback`).

**What this does not yet give.**  A respecting labelling may activate the display's cell *below*
the cap, `⊥ < s Sig < s cap`, and rely on another level-two member for availability; then the
transported bound is capped at `s Sig` and the request is forced only above `min β (s Sig)`.
Forcing it for every activating labelling requires every member dominating the cap to be
cutoff-correct — the correctness thinning of Def. 8.3.2 on this tower, carried out through the
family predicate in `Knight/GradeTwoForcing.lean` (`tower_readback_of_availability`); the thinned
family's bountifulness (§§9.1, 9.4–9.6) is not proved.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}

/-! ## The forcing at a controller, for any scheme -/

/-- **Readback at a cutoff-correct controller.**  If the row of `Sig` satisfies the cutoff bound
for reference data on its lower set whose trigger is `Sig` itself, then every respecting labelling
activating `Sig` above the cap, with the proper reference `β + j` at the representative under the
cap, reads the request at least `β`. -/
theorem readback_at_controller {D : CellScheme A} {sem : Semantics D} {s : Cell D → ExtOrd}
    (hs : RespectsSemantics sem s) (Sig : Cell D)
    (R : FiniteReferenceData (D.below (D.cell Sig)) (fun d => D.grade d.1))
    (hrow : R.CutoffBound (sem.E Sig)) (htrigger : R.trigger.1 = Sig) (hSig : s Sig ≠ ⊥)
    (hcap : s R.cap.1 ≤ s Sig) {r : FiniteRequest (D.below (D.cell Sig))} (hr : r ∈ R.requests)
    (h0 : r.offset = 0) {β : Ordinal.{0}} (hβ : limitPart β = β) {j : ℕ} (hj : j < R.N)
    (href : s (R.rep r.block).1 = ofOrd (β + j)) (hcapβ : ofOrd β ≤ s R.cap.1)
    (hrepcap : s (R.rep r.block).1 ≤ s R.cap.1) :
    truncExt β (s r.cell.1) = ⊤ := by
  have hc : R.CutoffBound (fun d => min (s d.1) (s Sig)) := hrow.transport (hs.locality Sig)
  have key := hc.readback_top (by rw [htrigger, min_self]; exact hSig) hr h0 hβ hj
    (by rw [min_eq_left (hrepcap.trans hcap), href])
    (by rw [min_eq_left hcap]; exact hcapβ)
  exact truncExt_eq_top_of_ge ((truncExt_eq_top_iff.mp key).trans (min_le_left _ _))

/-- Transport of respect along an equality of graded indices. -/
theorem RespectsSemanticsBelow.castIndex {D : CellScheme A} {sem : Semantics D}
    {BJ BJ' : Finset ι × ℕ} (h : BJ = BJ') {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) :
    RespectsSemanticsBelow sem BJ' (fun d => r ⟨d.1, h ▸ d.2⟩) := by
  subst h
  exact hr

/-! ## The tower -/

variable {D₀ : CellScheme A} (sem₀ : Semantics D₀) (I M : ℕ) (P : (BaseCells D₀ 2 → ExtOrd) → Prop)
  (hAk : ∀ k, 1 ≤ k → k ≤ M + 2 → (A, k) ∈ Plan.gradedPlan D₀.plan)
  (hI : Fintype.card (Cell D₀) + 2 ≤ I) (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A)

include sem₀ I M P hAk hI hproper

/-- The tower semantics' rows. -/
local notation "SE" => Semantics.E (towerSem sem₀ I M P hAk hI hproper)
/-- The tower's lower sets. -/
local notation "Tbelow" => CellScheme.below (tower sem₀ I M P hAk)
/-- The tower's graded indices. -/
local notation "Tcell" => CellScheme.cell (tower sem₀ I M P hAk)
/-- A new cell. -/
local notation "NEW" => addFull.new (hlevel sem₀ I M P hAk)
/-- An old cell. -/
local notation "OLD" => addFull.old (hlevel sem₀ I M P hAk)
/-- The lower-set equivalence of a new cell. -/
local notation "BN" => addFull.belowNew (hlevel sem₀ I M P hAk)
/-- The member of a new cell. -/
local notation "MEM" => memOf sem₀ I M P

omit hI hproper in
/-- The cell of a level-two member. -/
noncomputable def memberCell (m : Member sem₀ I 2 P) : Cell (tower sem₀ I M P hAk) :=
  NEW (idx sem₀ I M P (Sum.inr (Sum.inl m)))

omit hAk hI hproper in
theorem memOf_memberCell (m : Member sem₀ I 2 P) :
    MEM (idx sem₀ I M P (Sum.inr (Sum.inl m))) = Sum.inr (Sum.inl m) :=
  memOf_idx _ _ _ _ _

omit hI hproper in
theorem cell_memberCell (m : Member sem₀ I 2 P) : Tcell (memberCell sem₀ I M P hAk m) = (A, 2) := by
  unfold memberCell
  rw [addFull.cell_new, level_idx]
  rfl

/-- **The row of a level-two member on the lower set of `(A, 2)`.** -/
noncomputable def memberRow (m : Member sem₀ I 2 P) : Tbelow (A, 2) → ExtOrd :=
  fun d => SE (memberCell sem₀ I M P hAk m) ⟨d.1, (cell_memberCell sem₀ I M P hAk m).symm ▸ d.2⟩

theorem memberRow_respects (m : Member sem₀ I 2 P) :
    RespectsSemanticsBelow (towerSem sem₀ I M P hAk hI hproper) (A, 2)
      (memberRow sem₀ I M P hAk hI hproper m) :=
  (respects_new sem₀ I M P hAk hI hproper _).castIndex (cell_memberCell sem₀ I M P hAk m)

/-- **The intended section**: the member's row, `⊥` above grade two. -/
noncomputable def section' (m : Member sem₀ I 2 P) : Cell (tower sem₀ I M P hAk) → ExtOrd :=
  CellScheme.zeroAbove (memberRow sem₀ I M P hAk hI hproper m)

/-- **Part one of the acceptance test: the intended section respects the tower semantics.** -/
theorem section_of_member (m : Member sem₀ I 2 P) :
    RespectsSemantics (towerSem sem₀ I M P hAk hI hproper) (section' sem₀ I M P hAk hI hproper m) :=
  (memberRow_respects sem₀ I M P hAk hI hproper m).zeroAbove

/-- The section carries the member's base labels literally. -/
theorem section_old (m : Member sem₀ I 2 P) (b : Cell D₀) (hb : D₀.grade b ≤ 2) :
    section' sem₀ I M P hAk hI hproper m (OLD b) = m.F ⟨b, hb⟩ := by
  have hmem : GradedLe (Tcell (OLD b)) (A, 2) := by
    rw [addFull.cell_old]
    exact ⟨D₀.isPlan.subset_of_mem (D₀.scope_mem_plan b), hb⟩
  have h1 : section' sem₀ I M P hAk hI hproper m (OLD b) =
      memberRow sem₀ I M P hAk hI hproper m ⟨OLD b, hmem⟩ :=
    CellScheme.zeroAbove_low _ ⟨OLD b, hmem⟩
  rw [h1]
  unfold memberRow memberCell
  refine (E_new_old sem₀ I M P hAk hI hproper _ b (by rw [level_idx]; exact hb) _).trans ?_
  exact newRow_two_old sem₀ I M P hI (memOf_memberCell sem₀ I M P m) b _

/-- The section reads the member's own cell at its cap. -/
theorem section_self (m : Member sem₀ I 2 P) :
    section' sem₀ I M P hAk hI hproper m (memberCell sem₀ I M P hAk m) = m.γ := by
  have hmem : GradedLe (Tcell (memberCell sem₀ I M P hAk m)) (A, 2) := by
    rw [cell_memberCell]; exact GradedLe.refl _
  have h1 : section' sem₀ I M P hAk hI hproper m (memberCell sem₀ I M P hAk m) =
      memberRow sem₀ I M P hAk hI hproper m ⟨memberCell sem₀ I M P hAk m, hmem⟩ :=
    CellScheme.zeroAbove_low _ ⟨memberCell sem₀ I M P hAk m, hmem⟩
  rw [h1]
  unfold memberRow
  exact E_self_two sem₀ I M P hAk hI hproper (memOf_memberCell sem₀ I M P m)

/-- The section is `⊥` above grade two. -/
theorem section_high (m : Member sem₀ I 2 P) (d : Cell (tower sem₀ I M P hAk))
    (hd : ¬ (tower sem₀ I M P hAk).grade d ≤ 2) : section' sem₀ I M P hAk hI hproper m d = ⊥ :=
  CellScheme.zeroAbove_high _ hd

/-! ## The forcing on the tower -/

omit hI hproper in
/-- A base cell of grade `≤ 2` as a cell of the lower set of a level-two member's cell. -/
noncomputable def baseBelow (m : Member sem₀ I 2 P) (b : Cell D₀) (hb : D₀.grade b ≤ 2) :
    Tbelow (Tcell (memberCell sem₀ I M P hAk m)) :=
  ⟨OLD b, by
    rw [cell_memberCell, addFull.cell_old]
    exact ⟨D₀.isPlan.subset_of_mem (D₀.scope_mem_plan b), hb⟩⟩

omit hI hproper in
/-- The member's cell as a cell of its own lower set. -/
noncomputable def selfBelow (m : Member sem₀ I 2 P) :
    Tbelow (Tcell (memberCell sem₀ I M P hAk m)) :=
  ⟨memberCell sem₀ I M P hAk m, GradedLe.refl _⟩

/-- The row of the display member at a base cell is the display's label. -/
theorem E_memberCell_base (m : Member sem₀ I 2 P) (b : Cell D₀) (hb : D₀.grade b ≤ 2) :
    SE (memberCell sem₀ I M P hAk m) (baseBelow sem₀ I M P hAk m b hb) = m.F ⟨b, hb⟩ := by
  unfold baseBelow memberCell
  refine (E_new_old sem₀ I M P hAk hI hproper _ b (by rw [level_idx]; exact hb) _).trans ?_
  exact newRow_two_old sem₀ I M P hI (memOf_memberCell sem₀ I M P m) b _

/-- The row of the display member at its own cell is its cap. -/
theorem E_memberCell_self (m : Member sem₀ I 2 P) :
    SE (memberCell sem₀ I M P hAk m) (selfBelow sem₀ I M P hAk m) = m.γ :=
  E_self_two sem₀ I M P hAk hI hproper (memOf_memberCell sem₀ I M P m)

omit hI hproper in
/-- **The one-reference data** on the lower set of the display member's cell: threshold two, the
cap `c` (a base cell of grade two), the trigger the member's own cell, the representative `ρ`
at every block, and one request at the cell `q`, block `β`, offset zero. -/
noncomputable def oneReference (m : Member sem₀ I 2 P) (c ρ q : Cell D₀) (hc : D₀.grade c = 2)
    (hρ : D₀.grade ρ ≤ 2) (hq : D₀.grade q ≤ 2) (β : Ordinal.{0}) :
    FiniteReferenceData (Tbelow (Tcell (memberCell sem₀ I M P hAk m)))
      (fun d => (tower sem₀ I M P hAk).grade d.1) where
  N := 2
  cap := baseBelow sem₀ I M P hAk m c hc.le
  cap_grade := by
    change (tower sem₀ I M P hAk).grade (OLD c) = 2
    rw [addFull.grade_old]; exact hc
  trigger := selfBelow sem₀ I M P hAk m
  rep _ := baseBelow sem₀ I M P hAk m ρ hρ
  requests := [⟨baseBelow sem₀ I M P hAk m q hq, β, 0⟩]
  req_grade_le r hr := by
    rw [List.mem_singleton] at hr
    subst hr
    change (tower sem₀ I M P hAk).grade (OLD q) ≤ 2
    rw [addFull.grade_old]; exact hq
  rep_grade_le _ _ := by
    change (tower sem₀ I M P hAk).grade (OLD ρ) ≤ 2
    rw [addFull.grade_old]; exact hρ
  offset_lt r hr := by
    rw [List.mem_singleton] at hr
    subst hr
    exact two_pos

/-- **The display member's row satisfies the cutoff bound** when its representative carries the
proper reference `β + j`, `j < 2`, under a cap at least `β`, and its request is at least `β`. -/
theorem cutoffBound_memberCell (m : Member sem₀ I 2 P) (c ρ q : Cell D₀) (hc : D₀.grade c = 2)
    (hρ : D₀.grade ρ ≤ 2) (hq : D₀.grade q ≤ 2) {β : Ordinal.{0}} (hβ : limitPart β = β)
    {j : ℕ} (hj : j < 2) (hmρ : m.F ⟨ρ, hρ⟩ = ofOrd (β + j)) (hmc : ofOrd β ≤ m.F ⟨c, hc.le⟩)
    (hmq : ofOrd β ≤ m.F ⟨q, hq⟩) :
    (oneReference sem₀ I M P hAk m c ρ q hc hρ hq β).CutoffBound
      (SE (memberCell sem₀ I M P hAk m)) := by
  intro _ r hr
  have hr' : r = ⟨baseBelow sem₀ I M P hAk m q hq, β, 0⟩ := List.mem_singleton.mp hr
  subst hr'
  change min (extVisibilityReplace
        (SE (memberCell sem₀ I M P hAk m) (baseBelow sem₀ I M P hAk m ρ hρ)) 2 0)
      (SE (memberCell sem₀ I M P hAk m) (baseBelow sem₀ I M P hAk m c hc.le)) ≤
    min (SE (memberCell sem₀ I M P hAk m) (baseBelow sem₀ I M P hAk m q hq))
      (SE (memberCell sem₀ I M P hAk m) (baseBelow sem₀ I M P hAk m c hc.le))
  rw [E_memberCell_base, E_memberCell_base, E_memberCell_base, hmρ, extVisibilityReplace_rep hβ hj,
    Nat.cast_zero, add_zero, min_eq_left hmc]
  exact le_min hmq hmc

/-- **Part two of the acceptance test, at the display's controller**: every respecting labelling
of the tower that activates the display member's cell above the cap and carries the context's
reference labels reads the request at least `β`. -/
theorem tower_readback (m : Member sem₀ I 2 P) (c ρ q : Cell D₀) (hc : D₀.grade c = 2)
    (hρ : D₀.grade ρ ≤ 2) (hq : D₀.grade q ≤ 2) {β : Ordinal.{0}} (hβ : limitPart β = β)
    {j : ℕ} (hj : j < 2) (hmρ : m.F ⟨ρ, hρ⟩ = ofOrd (β + j)) (hmc : ofOrd β ≤ m.F ⟨c, hc.le⟩)
    (hmq : ofOrd β ≤ m.F ⟨q, hq⟩) {s : Cell (tower sem₀ I M P hAk) → ExtOrd}
    (hs : RespectsSemantics (towerSem sem₀ I M P hAk hI hproper) s)
    (hSig : s (memberCell sem₀ I M P hAk m) ≠ ⊥)
    (hcap : s (OLD c) ≤ s (memberCell sem₀ I M P hAk m))
    (hsρ : s (OLD ρ) = ofOrd (β + j)) (hsc : ofOrd β ≤ s (OLD c)) (hρc : s (OLD ρ) ≤ s (OLD c)) :
    truncExt β (s (OLD q)) = ⊤ :=
  readback_at_controller hs (memberCell sem₀ I M P hAk m)
    (oneReference sem₀ I M P hAk m c ρ q hc hρ hq β)
    (cutoffBound_memberCell sem₀ I M P hAk hI hproper m c ρ q hc hρ hq hβ hj hmρ hmc hmq) rfl hSig
    hcap (List.mem_singleton_self _) rfl hβ hj hsρ hsc hρc

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GradeTwoForcing
section _Consolidated_004

/-! # The two-level tower: forcing through the availability witness actually used

**The gap of `Knight/GradeTwoCutoff.lean`.**  `tower_readback` forces the request only for
labellings activating the *designated* display's cell above the cap; a respecting labelling may
activate it below the cap, or not at all, and satisfy availability at the cap through another
level-two member.  This module closes that gap by **thinning the level-two family** — the family
predicate `P` of `Member`, the thinning parameter of `Knight/GradeTwoTower.lean` — to
**cutoff-correct** members (`CutoffCorrect`: the cutoff bound at the representative, the cap and
the request, read on the base labels), and forcing through the availability witness the labelling
actually uses:

* `exists_member_of_cell_two`: every cell at `(A, 2)` is a level-two member's cell;
* `cutoffBound_of_correct`: a correct member's row satisfies the cutoff bound at its own cell;
* `tower_readback_of_availability`: on a tower whose level-two family is cutoff-correct, **every**
  respecting labelling carrying the reference `β + j` at `ρ` under the cap `c ≥ β` reads the
  request at least `β`.  Availability at the cap toward `(A, 2)` supplies a level-two cell
  activated at least at the cap, that cell is a correct member's, and `readback_at_controller`
  applies there.  No hypothesis on which member is activated, nor on the display, is needed.
* The display is a member of the correct family (`Member.select`, `cutoffCorrect_of_reference`).

**The retained subfamily keeps the owned witnesses and availability.**  The thinning is a
parameter of the whole construction: level one is never thinned (`Member₁`), each level-two
member's owned witness is its own counted recoding at level one, and its availability toward
`(A, 2)` is itself; so `towerSem_consistent`, `towerSem_isCoded` and `tower_complete` (given one
retained member) hold for **every** family predicate, in particular for the correct family.

**Designated-display lifting obstruction.**  Suppose a lift is required to carry the display's
base labels *and* to activate the display's own cell at its cap.  `sibling_ge_of_lift` shows what
locality at the display's cell then forces at every sibling member's cell: the lifted labelling,
capped at the display's cap, reads the sibling at least at every base label of the display lying
under their level cap; so an ambient sibling label `⊥` cannot be preserved when the display has a
base label in `(⊥, levelCap]` (`no_capped_lift_of_sibling_bot`).  This is an obstruction to lifts
*through the designated display only*: the literal bountifulness clause (Def. 2.5.14) does not
demand that activation, and both conclusions here are conditional on it.  The literal clause,
with the availability controller free to change, is tested in `Knight/GradeTwoBountifulTest.lean`.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}

/-! ## Cutoff-correct base labellings -/

/-- **Cutoff-correctness** of a grade-two base labelling for the reference cells `c` (cap), `ρ`
(representative) and `q` (request): the cutoff bound of `Knight/FiniteCutoffBound.lean` for the
one-reference data, read on the base labels. -/
def CutoffCorrect (c ρ q : Cell D₀) (hc : D₀.grade c ≤ 2) (hρ : D₀.grade ρ ≤ 2)
    (hq : D₀.grade q ≤ 2) (F : BaseCells D₀ 2 → ExtOrd) : Prop :=
  min (extVisibilityReplace (F ⟨ρ, hρ⟩) 2 0) (F ⟨c, hc⟩) ≤ min (F ⟨q, hq⟩) (F ⟨c, hc⟩)

/-- A labelling carrying the proper reference `β + j` at `ρ`, a cap at least `β` and a request at
least `β` is cutoff-correct. -/
theorem cutoffCorrect_of_reference {c ρ q : Cell D₀} {hc : D₀.grade c ≤ 2} {hρ : D₀.grade ρ ≤ 2}
    {hq : D₀.grade q ≤ 2} {F : BaseCells D₀ 2 → ExtOrd} {β : Ordinal.{0}} (hβ : limitPart β = β)
    {j : ℕ} (hj : j < 2) (hρF : F ⟨ρ, hρ⟩ = ofOrd (β + j)) (hcF : ofOrd β ≤ F ⟨c, hc⟩)
    (hqF : ofOrd β ≤ F ⟨q, hq⟩) : CutoffCorrect c ρ q hc hρ hq F := by
  unfold CutoffCorrect
  rw [hρF, extVisibilityReplace_rep hβ hj, Nat.cast_zero, add_zero, min_eq_left hcF]
  exact le_min hqF hcF

/-- Re-selecting a level-two member into another family whose predicate its labelling
satisfies. -/
def Member.select {sem₀ : Semantics D₀} {I : ℕ} {P : (BaseCells D₀ 2 → ExtOrd) → Prop}
    (m : Member sem₀ I 2 P) (P' : (BaseCells D₀ 2 → ExtOrd) → Prop) (h : P' m.F) :
    Member sem₀ I 2 P' :=
  { m with sel := h }

@[simp] theorem Member.select_F {sem₀ : Semantics D₀} {I : ℕ}
    {P : (BaseCells D₀ 2 → ExtOrd) → Prop} (m : Member sem₀ I 2 P)
    (P' : (BaseCells D₀ 2 → ExtOrd) → Prop) (h : P' m.F) : (m.select P' h).F = m.F := rfl

@[simp] theorem Member.select_γ {sem₀ : Semantics D₀} {I : ℕ}
    {P : (BaseCells D₀ 2 → ExtOrd) → Prop} (m : Member sem₀ I 2 P)
    (P' : (BaseCells D₀ 2 → ExtOrd) → Prop) (h : P' m.F) : (m.select P' h).γ = m.γ := rfl

/-! ## The tower -/

variable (sem₀ : Semantics D₀) (I M : ℕ) (P : (BaseCells D₀ 2 → ExtOrd) → Prop)
  (hAk : ∀ k, 1 ≤ k → k ≤ M + 2 → (A, k) ∈ Plan.gradedPlan D₀.plan)
  (hI : Fintype.card (Cell D₀) + 2 ≤ I) (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A)

include sem₀ I M P hAk hI hproper

/-- The tower semantics' rows. -/
local notation "SE" => Semantics.E (towerSem sem₀ I M P hAk hI hproper)
/-- The tower's lower sets. -/
local notation "Tbelow" => CellScheme.below (tower sem₀ I M P hAk)
/-- The tower's graded indices. -/
local notation "Tcell" => CellScheme.cell (tower sem₀ I M P hAk)
/-- An old cell. -/
local notation "OLD" => addFull.old (hlevel sem₀ I M P hAk)
/-- The member of a new cell. -/
local notation "MEM" => memOf sem₀ I M P

omit hI in
/-- Every cell of the tower at the graded index `(A, 2)` is the cell of a level-two member. -/
theorem exists_member_of_cell_two (Xi : Cell (tower sem₀ I M P hAk)) (hXi : Tcell Xi = (A, 2)) :
    ∃ m : Member sem₀ I 2 P, Xi = memberCell sem₀ I M P hAk m := by
  rcases addFull.cases (hlevel sem₀ I M P hAk) Xi with ⟨i, rfl⟩ | ⟨j, rfl⟩
  · exfalso
    rw [addFull.cell_old] at hXi
    exact hproper i (congrArg Prod.fst hXi)
  · rw [addFull.cell_new] at hXi
    have hl : level sem₀ I M P j = 2 := congrArg Prod.snd hXi
    rcases hm : MEM j with m | m | i
    · exfalso
      have := level_eq_of_memOf_inl sem₀ I M P hm
      omega
    · refine ⟨m, ?_⟩
      unfold memberCell
      rw [← hm, idx_memOf]
    · exfalso
      have := level_eq_of_memOf_inr_inr sem₀ I M P hm
      omega

/-- **A correct member's row satisfies the cutoff bound** at its own cell. -/
theorem cutoffBound_of_correct (m : Member sem₀ I 2 P) (c ρ q : Cell D₀) (hc : D₀.grade c = 2)
    (hρ : D₀.grade ρ ≤ 2) (hq : D₀.grade q ≤ 2) (β : Ordinal.{0})
    (hm : CutoffCorrect c ρ q hc.le hρ hq m.F) :
    (oneReference sem₀ I M P hAk m c ρ q hc hρ hq β).CutoffBound
      (SE (memberCell sem₀ I M P hAk m)) := by
  intro _ r hr
  have hr' : r = ⟨baseBelow sem₀ I M P hAk m q hq, β, 0⟩ := List.mem_singleton.mp hr
  subst hr'
  change min (extVisibilityReplace
        (SE (memberCell sem₀ I M P hAk m) (baseBelow sem₀ I M P hAk m ρ hρ)) 2 0)
      (SE (memberCell sem₀ I M P hAk m) (baseBelow sem₀ I M P hAk m c hc.le)) ≤
    min (SE (memberCell sem₀ I M P hAk m) (baseBelow sem₀ I M P hAk m q hq))
      (SE (memberCell sem₀ I M P hAk m) (baseBelow sem₀ I M P hAk m c hc.le))
  rw [E_memberCell_base, E_memberCell_base, E_memberCell_base]
  exact hm

/-- **Forcing through the availability witness actually used.**  On a tower whose level-two
family is cutoff-correct for the reference cells `(c, ρ, q)` and nonempty, every respecting
labelling carrying the proper reference `β + j` at `ρ`, under a cap at `c` at least `β`, reads the
request at least `β` — whichever level-two member it activates. -/
theorem tower_readback_of_availability (c ρ q : Cell D₀) (hc : D₀.grade c = 2)
    (hρ : D₀.grade ρ ≤ 2) (hq : D₀.grade q ≤ 2) (hP : ∀ F, P F → CutoffCorrect c ρ q hc.le hρ hq F)
    (m₀ : Member sem₀ I 2 P) {β : Ordinal.{0}} (hβ : limitPart β = β) {j : ℕ} (hj : j < 2)
    {s : Cell (tower sem₀ I M P hAk) → ExtOrd}
    (hs : RespectsSemantics (towerSem sem₀ I M P hAk hI hproper) s)
    (hsρ : s (OLD ρ) = ofOrd (β + j)) (hsc : ofOrd β ≤ s (OLD c)) (hρc : s (OLD ρ) ≤ s (OLD c)) :
    truncExt β (s (OLD q)) = ⊤ := by
  have hscope : (tower sem₀ I M P hAk).scope (OLD c) ⊆
      (tower sem₀ I M P hAk).scope (memberCell sem₀ I M P hAk m₀) := by
    rw [addFull.scope_old]
    change D₀.scope c ⊆ (Tcell (memberCell sem₀ I M P hAk m₀)).1
    rw [cell_memberCell]
    exact D₀.isPlan.subset_of_mem (D₀.scope_mem_plan c)
  have hgrade : (tower sem₀ I M P hAk).grade (OLD c) =
      (tower sem₀ I M P hAk).grade (memberCell sem₀ I M P hAk m₀) := by
    rw [addFull.grade_old]
    change D₀.grade c = (Tcell (memberCell sem₀ I M P hAk m₀)).2
    rw [cell_memberCell]
    exact hc
  obtain ⟨Xi, hXi, hle⟩ := hs.availability (OLD c) (memberCell sem₀ I M P hAk m₀) hscope hgrade
  obtain ⟨m, rfl⟩ := exists_member_of_cell_two sem₀ I M P hAk hproper Xi
    (hXi.trans (cell_memberCell sem₀ I M P hAk m₀))
  have hSig : s (memberCell sem₀ I M P hAk m) ≠ ⊥ := by
    intro h
    have h1 : ofOrd β ≤ (⊥ : ExtOrd) := hsc.trans (hle.trans_eq h)
    exact ofOrd_ne_bot β (le_bot_iff.mp h1)
  exact readback_at_controller hs (memberCell sem₀ I M P hAk m)
    (oneReference sem₀ I M P hAk m c ρ q hc hρ hq β)
    (cutoffBound_of_correct sem₀ I M P hAk hI hproper m c ρ q hc hρ hq β (hP _ m.sel)) rfl hSig
    hle (List.mem_singleton_self _) rfl hβ hj hsρ hsc hρc

/-! ## Capped lifting from ambient sibling labels: the failed clause -/

omit hI hproper in
/-- A sibling member's cell as a cell of the lower set of a member's cell. -/
noncomputable def siblingBelow (m m' : Member sem₀ I 2 P) :
    Tbelow (Tcell (memberCell sem₀ I M P hAk m)) :=
  ⟨memberCell sem₀ I M P hAk m', by
    rw [cell_memberCell, cell_memberCell]
    exact GradedLe.refl _⟩

/-- The row of a member at a sibling's cell is their level cap. -/
theorem E_memberCell_sibling (m m' : Member sem₀ I 2 P) :
    SE (memberCell sem₀ I M P hAk m) (siblingBelow sem₀ I M P hAk m m') =
      levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ := by
  have hj' : level sem₀ I M P (idx sem₀ I M P (Sum.inr (Sum.inl m'))) ≤
      level sem₀ I M P (idx sem₀ I M P (Sum.inr (Sum.inl m))) := by
    rw [level_idx, level_idx]
    exact le_rfl
  have h := E_new_new sem₀ I M P hAk hI hproper (idx sem₀ I M P (Sum.inr (Sum.inl m)))
    (idx sem₀ I M P (Sum.inr (Sum.inl m'))) hj' (siblingBelow sem₀ I M P hAk m m').2
  rw [newRow_two_new sem₀ I M P hI (memOf_memberCell sem₀ I M P m) _ hj',
    memOf_memberCell] at h
  exact h

/-- **Designated-display lifting: what activating the display at its cap forces at a sibling.**
If a respecting labelling carries the display's base labels and activates the display's cell at
its cap, then at every sibling member's cell the labelling, capped at the display's cap, is at
least every base label of the display lying under their level cap.  (Conditional on the
activation; the bountifulness clause does not demand it.) -/
theorem sibling_ge_of_lift (m m' : Member sem₀ I 2 P) {s : Cell (tower sem₀ I M P hAk) → ExtOrd}
    (hs : RespectsSemantics (towerSem sem₀ I M P hAk hI hproper) s)
    (hbase : ∀ (b : Cell D₀) (hb : D₀.grade b ≤ 2), s (OLD b) = m.F ⟨b, hb⟩)
    (hself : s (memberCell sem₀ I M P hAk m) = m.γ) (b : Cell D₀) (hb : D₀.grade b ≤ 2)
    (hbℓ : m.F ⟨b, hb⟩ ≤
      levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ) :
    m.F ⟨b, hb⟩ ≤ min (s (memberCell sem₀ I M P hAk m')) (s (memberCell sem₀ I M P hAk m)) := by
  obtain ⟨g, σ, -, -, -, hσmono, -, hrow⟩ := hs.locality (memberCell sem₀ I M P hAk m)
  have hg : (tower sem₀ I M P hAk).grade (memberCell sem₀ I M P hAk m) = 2 :=
    congrArg Prod.snd (cell_memberCell sem₀ I M P hAk m)
  have hg' : (tower sem₀ I M P hAk).grade (memberCell sem₀ I M P hAk m') = 2 :=
    congrArg Prod.snd (cell_memberCell sem₀ I M P hAk m')
  have h1 : min (s (OLD b)) (s (memberCell sem₀ I M P hAk m)) =
      min (σ (SE (memberCell sem₀ I M P hAk m) (baseBelow sem₀ I M P hAk m b hb)))
        (g ((tower sem₀ I M P hAk).grade (OLD b))) := hrow (baseBelow sem₀ I M P hAk m b hb)
  rw [E_memberCell_base, hbase b hb, hself, min_eq_left (m.le_cap _)] at h1
  have h2 : min (s (memberCell sem₀ I M P hAk m)) (s (memberCell sem₀ I M P hAk m)) =
      min (σ (SE (memberCell sem₀ I M P hAk m) (selfBelow sem₀ I M P hAk m)))
        (g ((tower sem₀ I M P hAk).grade (memberCell sem₀ I M P hAk m))) :=
    hrow (selfBelow sem₀ I M P hAk m)
  rw [E_memberCell_self, hself, min_self, hg] at h2
  have h3 : min (s (memberCell sem₀ I M P hAk m')) (s (memberCell sem₀ I M P hAk m)) =
      min (σ (SE (memberCell sem₀ I M P hAk m) (siblingBelow sem₀ I M P hAk m m')))
        (g ((tower sem₀ I M P hAk).grade (memberCell sem₀ I M P hAk m'))) :=
    hrow (siblingBelow sem₀ I M P hAk m m')
  rw [E_memberCell_sibling, hg'] at h3
  rw [h3]
  refine le_min ?_ ?_
  · exact (h1.le.trans (min_le_left _ _)).trans (hσmono hbℓ)
  · exact (m.le_cap _).trans (h2.le.trans (min_le_right _ _))

/-- **Designated-display lifting obstruction.**  A labelling carrying the display's base labels and
activating the display at its cap cannot read a sibling member's cell at `⊥` as soon as the
display has a base label strictly above `⊥` under their level cap.  This obstructs only lifts
that activate the designated display; it is not a counterexample to the bountifulness clause. -/
theorem no_capped_lift_of_sibling_bot (m m' : Member sem₀ I 2 P)
    {s : Cell (tower sem₀ I M P hAk) → ExtOrd}
    (hs : RespectsSemantics (towerSem sem₀ I M P hAk hI hproper) s)
    (hbase : ∀ (b : Cell D₀) (hb : D₀.grade b ≤ 2), s (OLD b) = m.F ⟨b, hb⟩)
    (hself : s (memberCell sem₀ I M P hAk m) = m.γ) (b : Cell D₀) (hb : D₀.grade b ≤ 2)
    (hbℓ : m.F ⟨b, hb⟩ ≤
      levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ)
    (hb0 : m.F ⟨b, hb⟩ ≠ ⊥) : s (memberCell sem₀ I M P hAk m') ≠ ⊥ := by
  intro h0
  have h := sibling_ge_of_lift sem₀ I M P hAk hI hproper m m' hs hbase hself b hb hbℓ
  rw [h0, min_eq_left bot_le] at h
  exact hb0 (le_bot_iff.mp h)

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GradeTwoBountifulTest
section _Consolidated_005

/-! # The two-level tower: the literal bountifulness clause, tested

The literal clause (Knight, Def. 2.5.14, `Semantics.IsBountiful`) at the proper-to-full pair
`⟨C,2⟩ ≺ ⟨A,2⟩`: a *prescribed* labelling `p` of `D⟨C,2⟩` respecting `E⟨C,2⟩`, an *ambient*
labelling `q` of `D⟨A,2⟩` respecting `E⟨A,2⟩`, a cap `γ` self-visible at grade two, and capped
agreement `(q ∧ γ) ↾ D⟨C,2⟩ = p ∧ γ`; required: `q'` on `D⟨A,2⟩` respecting `E⟨A,2⟩` with
`q' ∧ γ = q ∧ γ` and `q' ↾ D⟨C,2⟩ = p`.  On the tower, `D⟨C,2⟩` consists of base cells only
(`properCell`; the new cells have scope `A ≠ C`), and `D⟨A,2⟩` of the base cells of grade `≤ 2`,
the level-one cells and the level-two cells.  Nothing here demands that any particular controller
be activated: the controller is free to change.

**A genuine counterexample, at cap `⊥`** (`not_bountiful_of_incorrect_proper`).  On a tower whose
level-two family is cutoff-correct for the reference cells `(c, ρ, q)` lying under `C`, suppose
the base admits a lawful labelling `p` of `D⟨C,2⟩` carrying the reference — `p ρ = β + j`,
`β ≤ p c`, `p ρ ≤ p c` — with an *incorrect* request, `truncExt β (p q) ≠ ⊤`.  Then the clause
fails at `(⟨C,2⟩, ⟨A,2⟩, γ = ⊥)`: capped agreement is vacuous, so any lift `q'` extends `p`
literally; `q'` extended by `⊥` above grade two respects the tower; and the forcing through the
availability witness actually used (`tower_readback_of_availability`) reads the request at least
`β` — contradicting `p`.  The required activation is *derived* from the clause's premises
(availability of `q'` at the cap toward `⟨A,2⟩`), not assumed.  Consequently the correctness
thinning is bountiful only over a base that already forces correctness at every proper scope
containing the reference — the situation of the paper's inductive construction, where the base at
`⟨C,2⟩` is itself a forced tower over `C`.

**The lift at cap `⊥`** (`lift_of_member_extends`): whenever `p` extends to a *retained* member
`m` — `m.F = p` on the base cells under `C` — the member's row `memberRow m` is a lift (respect by
consistency; literal restriction by `memberRow_old`).  With the correct thinning this is exactly
the obligation that the counterexample shows can fail: the extension must be correct.

**The lift by controller change at a member's cap** (`lift_of_agreeing_member`).  Take the ambient
to be the row of a retained member `m` and the cap its own cap `m.γ` (self-visible, in the
alphabet).  If some retained member `m'` extends `p` literally and **agrees with `m` under `m`'s
cap** — `levelCap m m' = m.γ`, equivalently `m.γ ≤ agreeCap (fullVec m) (fullVec m')` and
`m.γ ≤ m'.γ` (`levelCap_eq_left_of`) — then `memberRow m'` is a lift: capped agreement holds at
every base cell and every level-one cell by the full-vector agreement
(`memberRow_agree_of_levelCap`), and at every level-two sibling by the capped ultrametric
identity `min_levelCap_eq` — the controller changes from `m` to `m'`, and every sibling's
capped reading is preserved.  The controller freedom that repaired the forcing is what makes this
lift possible: activating the designated `m` instead is exactly what the designated-display
obstruction of `Knight/GradeTwoForcing.lean` rules out.

**What remains open.**  (1) The existence of the retained member `m'` — an alphabet-valued,
correct extension of `p` to all base cells of grade `≤ 2` agreeing with the ambient's controller
under its cap — is a base-level extension obligation, not supplied here.  (2) Ambient labellings
that are not member rows: their controllers activated above the cap must be replaced by
controllers compatible with `p`, subject to the ambient's readings of the replacement cells under
the cap.  (3) Bountifulness at the other graded pairs.  None of these is claimed.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}

/-- A proper graded index at grade two lies below the full index. -/
theorem gradedLe_full_two {C : Finset ι} (hC : (C, 2) ∈ Plan.gradedPlan D₀.plan) :
    GradedLe (C, 2) (A, 2) :=
  ⟨D₀.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hC).1, le_rfl⟩

/-- The level cap of a pair is the first cap when the second member agrees with the first under
that cap and has at least that cap. -/
theorem levelCap_eq_left_of {Z : Type*} [Fintype Z] {I : ℕ} {F G : Z → ExtOrd} {γ δ : ExtOrd}
    (hγ : γ ∈ alph 2 I) (hs : SelfVis 2 γ) (hag : γ ≤ agreeCap F G) (hδ : γ ≤ δ) :
    levelCap 2 I F γ G δ = γ := by
  unfold levelCap
  rw [min_eq_left hδ, min_eq_right hag, roundDown_eq_self hγ hs]

/-! ## The tower -/

variable (sem₀ : Semantics D₀) (I M : ℕ) (P : (BaseCells D₀ 2 → ExtOrd) → Prop)
  (hAk : ∀ k, 1 ≤ k → k ≤ M + 2 → (A, k) ∈ Plan.gradedPlan D₀.plan)
  (hI : Fintype.card (Cell D₀) + 2 ≤ I) (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A)

include sem₀ I M P hAk hI hproper

/-- The tower semantics' rows. -/
local notation "SE" => Semantics.E (towerSem sem₀ I M P hAk hI hproper)
/-- The tower's lower sets. -/
local notation "Tbelow" => CellScheme.below (tower sem₀ I M P hAk)
/-- The tower's graded indices. -/
local notation "Tcell" => CellScheme.cell (tower sem₀ I M P hAk)
/-- A new cell. -/
local notation "NEW" => addFull.new (hlevel sem₀ I M P hAk)
/-- An old cell. -/
local notation "OLD" => addFull.old (hlevel sem₀ I M P hAk)
/-- The member of a new cell. -/
local notation "MEM" => memOf sem₀ I M P
/-- The member row of a level-two member. -/
local notation "MROW" => memberRow sem₀ I M P hAk hI hproper

omit hI hproper in
/-- A base cell of scope within `C` and grade `≤ 2` as a cell of the tower's lower set `D⟨C,2⟩`. -/
noncomputable def properCell (C : Finset ι) (b : Cell D₀) (hb : D₀.scope b ⊆ C)
    (hg : D₀.grade b ≤ 2) : Tbelow (C, 2) :=
  ⟨OLD b, by
    rw [addFull.cell_old]
    exact ⟨hb, hg⟩⟩

/-- The member row at an old cell is the member's label. -/
theorem memberRow_old (m : Member sem₀ I 2 P) (b : Cell D₀) (hg : D₀.grade b ≤ 2)
    (h : GradedLe (Tcell (OLD b)) (A, 2)) : MROW m ⟨OLD b, h⟩ = m.F ⟨b, hg⟩ := by
  unfold memberRow memberCell
  refine (E_new_old sem₀ I M P hAk hI hproper _ b (by rw [level_idx]; exact hg) _).trans ?_
  exact newRow_two_old sem₀ I M P hI (memOf_memberCell sem₀ I M P m) b _

/-- The member row at a new cell of level `≤ 2`, by the member of that cell. -/
theorem memberRow_new (m : Member sem₀ I 2 P) (j : Fin (famCard sem₀ I M P))
    (hj : level sem₀ I M P j ≤ 2) (h : GradedLe (Tcell (NEW j)) (A, 2)) :
    MROW m ⟨NEW j, h⟩ =
      match MEM j with
      | Sum.inl m' => readOne sem₀ I P hI m m'
      | Sum.inr (Sum.inl m') =>
          levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
      | Sum.inr (Sum.inr _) => ⊥ := by
  have hj' : level sem₀ I M P j ≤ level sem₀ I M P (idx sem₀ I M P (Sum.inr (Sum.inl m))) := by
    rw [level_idx]; exact hj
  unfold memberRow memberCell
  refine (E_new_new sem₀ I M P hAk hI hproper _ j hj' _).trans ?_
  exact newRow_two_new sem₀ I M P hI (memOf_memberCell sem₀ I M P m) j hj'

/-- **Literal restriction**: a member extending the prescribed labelling on the base cells under
`C` has its row restrict to `p` on `D⟨C,2⟩`. -/
theorem memberRow_restrict (C : Finset ι) (hC : (C, 2) ∈ Plan.gradedPlan D₀.plan) (hCA : C ≠ A)
    (p : Tbelow (C, 2) → ExtOrd) (m : Member sem₀ I 2 P)
    (hm : ∀ (b : Cell D₀) (hb : D₀.scope b ⊆ C) (hg : D₀.grade b ≤ 2),
      m.F ⟨b, hg⟩ = p (properCell sem₀ I M P hAk C b hb hg))
    (d : Tbelow (C, 2)) : MROW m (CellScheme.below.mono (gradedLe_full_two hC) d) = p d := by
  obtain ⟨x, hx⟩ := d
  rcases addFull.cases (hlevel sem₀ I M P hAk) x with ⟨b, rfl⟩ | ⟨j, rfl⟩
  · have hx' : GradedLe (D₀.cell b) (C, 2) := by rw [addFull.cell_old] at hx; exact hx
    have hb : D₀.scope b ⊆ C := hx'.1
    have hg : D₀.grade b ≤ 2 := hx'.2
    change MROW m (CellScheme.below.mono (gradedLe_full_two hC)
      (properCell sem₀ I M P hAk C b hb hg)) = p (properCell sem₀ I M P hAk C b hb hg)
    rw [← hm b hb hg]
    exact memberRow_old sem₀ I M P hAk hI hproper m b hg _
  · exfalso
    have hx' : GradedLe (A, level sem₀ I M P j) (C, 2) := by rw [addFull.cell_new] at hx; exact hx
    exact hCA (Finset.Subset.antisymm (D₀.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hC).1)
      hx'.1)

/-! ## A genuine counterexample at cap `⊥` -/

/-- **The correct thinning is not bountiful over a base admitting an incorrect lawful proper
labelling.**  If a lawful labelling `p` of `D⟨C,2⟩` carries the reference `β + j` at `ρ` under a
cap at `c` at least `β` but reads the request `q` below the cut, then the literal clause fails at
`(⟨C,2⟩, ⟨A,2⟩, ⊥)`: any lift extends `p` literally and, extended by `⊥` above grade two, is a
respecting labelling of the tower, whose availability at the cap activates some correct member —
forcing the request at least `β`. -/
theorem not_bountiful_of_incorrect_proper (c ρ q : Cell D₀) (hc : D₀.grade c = 2)
    (hρ : D₀.grade ρ ≤ 2) (hq : D₀.grade q ≤ 2) (hP : ∀ F, P F → CutoffCorrect c ρ q hc.le hρ hq F)
    (m₀ : Member sem₀ I 2 P) (C : Finset ι) (hC : (C, 2) ∈ Plan.gradedPlan D₀.plan) (hCA : C ≠ A)
    (hcC : D₀.scope c ⊆ C) (hρC : D₀.scope ρ ⊆ C) (hqC : D₀.scope q ⊆ C) {β : Ordinal.{0}}
    (hβ : limitPart β = β) {j : ℕ} (hj : j < 2) (p : Tbelow (C, 2) → ExtOrd)
    (hp : RespectsSemanticsBelow (towerSem sem₀ I M P hAk hI hproper) (C, 2) p)
    (hpρ : p (properCell sem₀ I M P hAk C ρ hρC hρ) = ofOrd (β + j))
    (hpc : ofOrd β ≤ p (properCell sem₀ I M P hAk C c hcC hc.le))
    (hρc : p (properCell sem₀ I M P hAk C ρ hρC hρ) ≤ p (properCell sem₀ I M P hAk C c hcC hc.le))
    (hpq : truncExt β (p (properCell sem₀ I M P hAk C q hqC hq)) ≠ ⊤) :
    ¬ (towerSem sem₀ I M P hAk hI hproper).IsBountiful := by
  intro hB
  have h := gradedLe_full_two (D₀ := D₀) hC
  obtain ⟨q', hq', -, hres⟩ := hB (C, 2) (A, 2) hC (hAk 2 (by omega) (by omega)) h
    (fun e => hCA (congrArg Prod.fst e)) p (MROW m₀) ⊥ hp
    (memberRow_respects sem₀ I M P hAk hI hproper m₀) (extVisibilityReplace_bot _ _)
    (fun d => by rw [min_eq_right bot_le, min_eq_right bot_le])
  have hs := hq'.zeroAbove
  have hval : ∀ (b : Cell D₀) (hb : D₀.scope b ⊆ C) (hg : D₀.grade b ≤ 2),
      CellScheme.zeroAbove q' (OLD b) = p (properCell sem₀ I M P hAk C b hb hg) := fun b hb hg =>
    (CellScheme.zeroAbove_low q'
      (CellScheme.below.mono h (properCell sem₀ I M P hAk C b hb hg))).trans (hres _)
  have key := tower_readback_of_availability sem₀ I M P hAk hI hproper c ρ q hc hρ hq hP m₀ hβ hj hs
    ((hval ρ hρC hρ).trans hpρ) ((hval c hcC hc.le).symm ▸ hpc)
    (((hval ρ hρC hρ).trans_le hρc).trans_eq (hval c hcC hc.le).symm)
  rw [hval q hqC hq] at key
  exact hpq key

/-! ## The lift at cap `⊥`, and the lift by controller change at a member's cap -/

/-- **The lift at cap `⊥`**: whenever the prescribed labelling extends to a retained member, that
member's row is a lift — respecting, trivially capped-agreeing at `⊥` with any ambient, and
restricting literally to `p`. -/
theorem lift_of_member_extends (C : Finset ι) (hC : (C, 2) ∈ Plan.gradedPlan D₀.plan) (hCA : C ≠ A)
    (p : Tbelow (C, 2) → ExtOrd) (qa : Tbelow (A, 2) → ExtOrd) (m : Member sem₀ I 2 P)
    (hm : ∀ (b : Cell D₀) (hb : D₀.scope b ⊆ C) (hg : D₀.grade b ≤ 2),
      m.F ⟨b, hg⟩ = p (properCell sem₀ I M P hAk C b hb hg)) :
    ∃ q' : Tbelow (A, 2) → ExtOrd,
      RespectsSemanticsBelow (towerSem sem₀ I M P hAk hI hproper) (A, 2) q' ∧
      (∀ d, min (q' d) ⊥ = min (qa d) ⊥) ∧
      ∀ d : Tbelow (C, 2), q' (CellScheme.below.mono (gradedLe_full_two hC) d) = p d :=
  ⟨MROW m, memberRow_respects sem₀ I M P hAk hI hproper m,
    fun _ => by rw [min_eq_right bot_le, min_eq_right bot_le],
    memberRow_restrict sem₀ I M P hAk hI hproper C hC hCA p m hm⟩

/-- **Capped agreement of two member rows** under the first member's cap, when the pair's level
cap is that cap: at base and level-one cells by the full-vector agreement, at level-two cells by
the capped ultrametric identity. -/
theorem memberRow_agree_of_levelCap (m m' : Member sem₀ I 2 P)
    (hmm : levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ = m.γ)
    (d : Tbelow (A, 2)) : min (MROW m' d) m.γ = min (MROW m d) m.γ := by
  have hag : m.γ ≤ agreeCap (fullVec sem₀ I P hI m) (fullVec sem₀ I P hI m') :=
    hmm.symm.le.trans (levelCap_le_agreeCap _ _ _ _ _ _)
  rw [le_agreeCap_iff] at hag
  obtain ⟨x, hx⟩ := d
  rcases addFull.cases (hlevel sem₀ I M P hAk) x with ⟨b, rfl⟩ | ⟨j, rfl⟩
  · have hg : D₀.grade b ≤ 2 := by
      have hx' : GradedLe (D₀.cell b) (A, 2) := by rw [addFull.cell_old] at hx; exact hx
      exact hx'.2
    rw [memberRow_old sem₀ I M P hAk hI hproper m' b hg,
      memberRow_old sem₀ I M P hAk hI hproper m b hg]
    exact (hag (Sum.inl ⟨b, hg⟩)).symm
  · have hj : level sem₀ I M P j ≤ 2 := by
      have hx' : GradedLe (A, level sem₀ I M P j) (A, 2) := by rw [addFull.cell_new] at hx; exact hx
      exact hx'.2
    rw [memberRow_new sem₀ I M P hAk hI hproper m' j hj,
      memberRow_new sem₀ I M P hAk hI hproper m j hj]
    rcases hm : MEM j with m₁ | m'' | i
    · exact (hag (Sum.inr m₁)).symm
    · have := min_levelCap_eq (l := 2) (I := I) (F := fullVec sem₀ I P hI m) (γ := m.γ)
        (G := fullVec sem₀ I P hI m') (δ := m'.γ) (fullVec sem₀ I P hI m'') m''.γ
      rw [hmm] at this
      exact this.symm
    · exfalso
      have := level_eq_of_memOf_inr_inr sem₀ I M P hm
      omega

/-- **The lift by controller change at a member's cap.**  With the ambient the row of a retained
member `m` and the cap `m.γ`, any retained member `m'` extending `p` literally and agreeing with
`m` under `m`'s cap gives a lift: its row respects, agrees with the ambient under the cap at every
cell, and restricts to `p`. -/
theorem lift_of_agreeing_member (C : Finset ι) (hC : (C, 2) ∈ Plan.gradedPlan D₀.plan)
    (hCA : C ≠ A) (p : Tbelow (C, 2) → ExtOrd) (m m' : Member sem₀ I 2 P)
    (hmm : levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ = m.γ)
    (hm' : ∀ (b : Cell D₀) (hb : D₀.scope b ⊆ C) (hg : D₀.grade b ≤ 2),
      m'.F ⟨b, hg⟩ = p (properCell sem₀ I M P hAk C b hb hg)) :
    ∃ q' : Tbelow (A, 2) → ExtOrd,
      RespectsSemanticsBelow (towerSem sem₀ I M P hAk hI hproper) (A, 2) q' ∧
      (∀ d, min (q' d) m.γ = min (MROW m d) m.γ) ∧
      ∀ d : Tbelow (C, 2), q' (CellScheme.below.mono (gradedLe_full_two hC) d) = p d :=
  ⟨MROW m', memberRow_respects sem₀ I M P hAk hI hproper m',
    memberRow_agree_of_levelCap sem₀ I M P hAk hI hproper m m' hmm,
    memberRow_restrict sem₀ I M P hAk hI hproper C hC hCA p m' hm'⟩

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GradeTwoInvariant
section _Consolidated_006

/-! # The two-level tower: proper-scope correctness as an inductive invariant

`Knight/GradeTwoBountifulTest.lean` showed that, at cap `⊥`, the literal bountifulness clause
cannot exclude an already-lawful proper-face input by imposing correctness only at full scope:
if the base admits a lawful labelling of `D⟨C,2⟩` carrying the reference with an incorrect
request, the correct thinning is not bountiful.  This module turns the missing condition into an
explicit invariant and proves its induction step.

* `CorrectAt sem BJ c ρ q`: every labelling of `D⟨BJ⟩` respecting `E⟨BJ⟩` that carries the proper
  reference `β + j` (`j < 2`) at `ρ` under a cap at `c` at least `β` reads the request `q` at
  least `β`.  `ProperCorrect` asks this at every *proper* grade-two index containing the
  reference cells; `FullCorrect` at every grade-two index.
* **Base case** (`properCorrect_of_no_proper_scope`): when no proper scope of the plan contains
  the three reference cells jointly — the reference is attached at full scope — the proper
  invariant holds vacuously.  This is a concrete base realizing the hypothesis; the paper's
  inductive situation (a base that is itself a forced tower) is *not* an available hypothesis and
  is not assumed.
* **Induction step** (`fullCorrect_tower`): over a base satisfying `ProperCorrect`, the tower
  with a cutoff-correct level-two family satisfies `FullCorrect` — at every proper index because
  its lower set consists of base cells only, whose lawful labellings are exactly the base's
  (`belowProper`, `respectsBelow_of_tower`, `respectsBelow_tower_of_base`), and at the full
  index by the forcing through the availability witness actually used
  (`tower_readback_of_availability`).  `FullCorrect` of the tower is `ProperCorrect` for any
  construction over a strictly larger scope: the invariant propagates.
* **Necessity** (`properCorrect_of_isBountiful`): if the thinned tower is bountiful, the base
  satisfies `ProperCorrect` at every proper scope containing the reference — the contrapositive
  of the bottom-cap counterexample.  So, at bottom cap, the invariant is exactly what
  bountifulness of the correctness thinning requires of its base.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}

/-! ## The invariant, for any semantics -/

section Invariant

variable {D : CellScheme A}

/-- **Correctness below a graded index**: every labelling of `D⟨BJ⟩` respecting `E⟨BJ⟩` carrying
the proper reference `β + j`, `j < 2`, at `ρ` under a cap at `c` at least `β` reads the request
`q` at least `β`. -/
def CorrectAt (sem : Semantics D) (BJ : Finset ι × ℕ) (c ρ q : Cell D)
    (hc : GradedLe (D.cell c) BJ) (hρ : GradedLe (D.cell ρ) BJ) (hq : GradedLe (D.cell q) BJ) :
    Prop :=
  ∀ p : D.below BJ → ExtOrd, RespectsSemanticsBelow sem BJ p →
    ∀ β : Ordinal.{0}, limitPart β = β → ∀ j : ℕ, j < 2 →
      p ⟨ρ, hρ⟩ = ofOrd (β + j) → ofOrd β ≤ p ⟨c, hc⟩ → p ⟨ρ, hρ⟩ ≤ p ⟨c, hc⟩ →
        truncExt β (p ⟨q, hq⟩) = ⊤

/-- **The proper-scope correctness invariant**: correctness at every proper grade-two index of
the plan containing the reference cells. -/
def ProperCorrect (sem : Semantics D) (c ρ q : Cell D) : Prop :=
  ∀ B : Finset ι, (B, 2) ∈ Plan.gradedPlan D.plan → B ≠ A →
    ∀ (hc : GradedLe (D.cell c) (B, 2)) (hρ : GradedLe (D.cell ρ) (B, 2))
      (hq : GradedLe (D.cell q) (B, 2)), CorrectAt sem (B, 2) c ρ q hc hρ hq

/-- **Full correctness**: at every grade-two index of the plan containing the reference cells. -/
def FullCorrect (sem : Semantics D) (c ρ q : Cell D) : Prop :=
  ∀ B : Finset ι, (B, 2) ∈ Plan.gradedPlan D.plan →
    ∀ (hc : GradedLe (D.cell c) (B, 2)) (hρ : GradedLe (D.cell ρ) (B, 2))
      (hq : GradedLe (D.cell q) (B, 2)), CorrectAt sem (B, 2) c ρ q hc hρ hq

theorem FullCorrect.properCorrect {sem : Semantics D} {c ρ q : Cell D} (h : FullCorrect sem c ρ q) :
    ProperCorrect sem c ρ q :=
  fun B hB _ hc hρ hq => h B hB hc hρ hq

/-- **Base case**: when no proper scope of the plan contains the three reference cells jointly,
the proper invariant holds vacuously. -/
theorem properCorrect_of_no_proper_scope (sem : Semantics D) {c ρ q : Cell D}
    (h : ∀ B ∈ D.plan, B ≠ A → ¬ (D.scope c ⊆ B ∧ D.scope ρ ⊆ B ∧ D.scope q ⊆ B)) :
    ProperCorrect sem c ρ q :=
  fun B hB hBA hc hρ hq =>
    absurd ⟨hc.1, hρ.1, hq.1⟩ (h B (Plan.mem_gradedPlan.mp hB).1 hBA)

end Invariant

/-! ## The tower -/

variable {D₀ : CellScheme A} (sem₀ : Semantics D₀) (I M : ℕ)
  (P : (BaseCells D₀ 2 → ExtOrd) → Prop)
  (hAk : ∀ k, 1 ≤ k → k ≤ M + 2 → (A, k) ∈ Plan.gradedPlan D₀.plan)
  (hI : Fintype.card (Cell D₀) + 2 ≤ I) (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A)

include sem₀ I M P hAk hI hproper

/-- The tower semantics' rows. -/
local notation "SE" => Semantics.E (towerSem sem₀ I M P hAk hI hproper)
/-- The tower's lower sets. -/
local notation "Tbelow" => CellScheme.below (tower sem₀ I M P hAk)
/-- The tower's graded indices. -/
local notation "Tcell" => CellScheme.cell (tower sem₀ I M P hAk)
/-- An old cell. -/
local notation "OLD" => addFull.old (hlevel sem₀ I M P hAk)
/-- The lower-set equivalence of an old cell. -/
local notation "BO" => addFull.belowOld (hlevel sem₀ I M P hAk) hproper

omit hI hproper in
/-- **The lower set of a proper index is the base's**: the old cells embed onto it. -/
noncomputable def belowProper (B : Finset ι) (hB : (B, 2) ∈ Plan.gradedPlan D₀.plan)
    (hBA : B ≠ A) : D₀.below (B, 2) ≃ Tbelow (B, 2) :=
  Equiv.ofBijective (fun d => ⟨OLD d.1, by rw [addFull.cell_old]; exact d.2⟩)
    ⟨fun a b h => Subtype.ext (addFull.old_injective _ (congrArg Subtype.val h)), fun e => by
      rcases addFull.cases (hlevel sem₀ I M P hAk) e.1 with ⟨i, hi⟩ | ⟨j, hj⟩
      · refine ⟨⟨i, ?_⟩, Subtype.ext hi.symm⟩
        have := e.2
        rw [hi, addFull.cell_old] at this
        exact this
      · exfalso
        have := e.2
        rw [hj, addFull.cell_new] at this
        exact hBA (Finset.Subset.antisymm
          (D₀.isPlan.subset_of_mem (Plan.mem_gradedPlan.mp hB).1) this.1)⟩

omit hI hproper in
theorem belowProper_apply (B : Finset ι) (hB : (B, 2) ∈ Plan.gradedPlan D₀.plan) (hBA : B ≠ A)
    (d : D₀.below (B, 2)) :
    (belowProper sem₀ I M P hAk B hB hBA d).1 = OLD d.1 := rfl

omit hI hproper in
theorem belowProper_symm (B : Finset ι) (hB : (B, 2) ∈ Plan.gradedPlan D₀.plan) (hBA : B ≠ A)
    (b : Cell D₀) (hb : GradedLe (D₀.cell b) (B, 2)) (h : GradedLe (Tcell (OLD b)) (B, 2)) :
    (belowProper sem₀ I M P hAk B hB hBA).symm ⟨OLD b, h⟩ = ⟨b, hb⟩ :=
  (belowProper sem₀ I M P hAk B hB hBA).symm_apply_eq.mpr (Subtype.ext rfl)

/-- **Lawful labellings of a proper lower set of the tower are lawful for the base.** -/
theorem respectsBelow_of_tower (B : Finset ι) (hB : (B, 2) ∈ Plan.gradedPlan D₀.plan) (hBA : B ≠ A)
    {p : Tbelow (B, 2) → ExtOrd}
    (hp : RespectsSemanticsBelow (towerSem sem₀ I M P hAk hI hproper) (B, 2) p) :
    RespectsSemanticsBelow sem₀ (B, 2)
      (fun d => p (belowProper sem₀ I M P hAk B hB hBA d)) where
  orderly d := by
    have h := hp.orderly (belowProper sem₀ I M P hAk B hB hBA d)
    have hg : (tower sem₀ I M P hAk).grade (OLD d.1) = D₀.grade d.1 := addFull.grade_old _ _
    change p (belowProper sem₀ I M P hAk B hB hBA d) =
      extVisibilityReplace (p (belowProper sem₀ I M P hAk B hB hBA d))
        ((tower sem₀ I M P hAk).grade (OLD d.1)) ((tower sem₀ I M P hAk).grade (OLD d.1)) at h
    rw [hg] at h
    exact h
  locality Sig := by
    obtain ⟨g, σ, h1, h2, h3, h4, h5, h6⟩ :=
      hp.locality (belowProper sem₀ I M P hAk B hB hBA Sig)
    refine ⟨g, σ, h1, h2, h3, h4, h5, fun d => ?_⟩
    have h := h6 (BO Sig.1 d)
    have hE : SE (OLD Sig.1) (BO Sig.1 d) = sem₀.E Sig.1 d :=
      addFull.addFullSem_E_old_apply (hlevel sem₀ I M P hAk) hproper sem₀ _ _ Sig.1 d
    have hg : (tower sem₀ I M P hAk).grade (OLD d.1) = D₀.grade d.1 := addFull.grade_old _ _
    change min (p (CellScheme.below.incl (belowProper sem₀ I M P hAk B hB hBA Sig)
        (BO Sig.1 d))) (p (belowProper sem₀ I M P hAk B hB hBA Sig)) =
      min (σ (SE (OLD Sig.1) (BO Sig.1 d))) (g ((tower sem₀ I M P hAk).grade (OLD d.1))) at h
    rw [hE, hg] at h
    exact h
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hXi, hle⟩ := hp.availability (belowProper sem₀ I M P hAk B hB hBA Sig)
      (belowProper sem₀ I M P hAk B hB hBA Xi₀)
      (by
        change (tower sem₀ I M P hAk).scope (OLD Sig.1) ⊆ (tower sem₀ I M P hAk).scope (OLD Xi₀.1)
        rw [addFull.scope_old, addFull.scope_old]
        exact hs)
      (by
        change (tower sem₀ I M P hAk).grade (OLD Sig.1) = (tower sem₀ I M P hAk).grade (OLD Xi₀.1)
        rw [addFull.grade_old, addFull.grade_old]
        exact hg)
    refine ⟨(belowProper sem₀ I M P hAk B hB hBA).symm Xi, ?_, ?_⟩
    · have h1 : Tcell (belowProper sem₀ I M P hAk B hB hBA
          ((belowProper sem₀ I M P hAk B hB hBA).symm Xi)).1 =
          D₀.cell ((belowProper sem₀ I M P hAk B hB hBA).symm Xi).1 :=
        addFull.cell_old _ _
      rw [Equiv.apply_symm_apply] at h1
      have h2 : Tcell (belowProper sem₀ I M P hAk B hB hBA Xi₀).1 = D₀.cell Xi₀.1 :=
        addFull.cell_old _ _
      rw [← h1, hXi, h2]
    · rw [Equiv.apply_symm_apply]
      exact hle

/-- **Lawful labellings of the base at a proper index are lawful for the tower.** -/
theorem respectsBelow_tower_of_base (B : Finset ι) (hB : (B, 2) ∈ Plan.gradedPlan D₀.plan)
    (hBA : B ≠ A) {r : D₀.below (B, 2) → ExtOrd} (hr : RespectsSemanticsBelow sem₀ (B, 2) r) :
    RespectsSemanticsBelow (towerSem sem₀ I M P hAk hI hproper) (B, 2)
      (fun d' => r ((belowProper sem₀ I M P hAk B hB hBA).symm d')) :=
  RespectsSemanticsBelow.of_lowerEquiv (sem := sem₀)
    (sem' := towerSem sem₀ I M P hAk hI hproper) (belowProper sem₀ I M P hAk B hB hBA)
    (fun d => addFull.cell_old _ d.1) (fun Sig => BO Sig.1) (fun _ d => addFull.cell_old _ d.1)
    (fun _ _ => Subtype.ext rfl)
    (fun Sig d => addFull.addFullSem_E_old_apply (hlevel sem₀ I M P hAk) hproper sem₀ _ _ Sig.1 d)
    hr

omit hI hproper in
/-- An old cell of grade `≤ 2` lies below the full index. -/
theorem oldFull (b : Cell D₀) (hg : D₀.grade b ≤ 2) : GradedLe (Tcell (OLD b)) (A, 2) := by
  rw [addFull.cell_old]
  exact ⟨D₀.isPlan.subset_of_mem (D₀.scope_mem_plan b), hg⟩

omit hI hproper in
/-- An old cell below a base index lies below it in the tower. -/
theorem oldProper {B : Finset ι} (b : Cell D₀) (h : GradedLe (D₀.cell b) (B, 2)) :
    GradedLe (Tcell (OLD b)) (B, 2) := by
  rw [addFull.cell_old]
  exact h

/-! ## The induction step -/

/-- **Correctness at the full index, by the forcing**: on a tower with a cutoff-correct level-two
family, every lawful labelling of `D⟨A,2⟩` carrying the reference reads the request at least the
cut — through whichever member availability at the cap activates. -/
theorem correctAt_full (c ρ q : Cell D₀) (hc : D₀.grade c = 2) (hρ : D₀.grade ρ ≤ 2)
    (hq : D₀.grade q ≤ 2) (hP : ∀ F, P F → CutoffCorrect c ρ q hc.le hρ hq F)
    (m₀ : Member sem₀ I 2 P) :
    CorrectAt (towerSem sem₀ I M P hAk hI hproper) (A, 2) (OLD c) (OLD ρ) (OLD q)
      (oldFull sem₀ I M P hAk c hc.le) (oldFull sem₀ I M P hAk ρ hρ)
      (oldFull sem₀ I M P hAk q hq) := by
  intro p hp β hβ j hj hpρ hpc hρc
  have hs := hp.zeroAbove
  have hv : ∀ (b : Cell D₀) (hg : D₀.grade b ≤ 2),
      CellScheme.zeroAbove p (OLD b) = p ⟨OLD b, oldFull sem₀ I M P hAk b hg⟩ := fun b hg =>
    CellScheme.zeroAbove_low p ⟨OLD b, oldFull sem₀ I M P hAk b hg⟩
  have key := tower_readback_of_availability sem₀ I M P hAk hI hproper c ρ q hc hρ hq hP m₀ hβ hj
    hs ((hv ρ hρ).trans hpρ) ((hv c hc.le).symm ▸ hpc)
    (((hv ρ hρ).trans_le hρc).trans_eq (hv c hc.le).symm)
  rw [hv q hq] at key
  exact key

/-- **Correctness at a proper index is inherited from the base.** -/
theorem correctAt_proper_of_base (B : Finset ι) (hB : (B, 2) ∈ Plan.gradedPlan D₀.plan)
    (hBA : B ≠ A) (c ρ q : Cell D₀) (hc : GradedLe (D₀.cell c) (B, 2))
    (hρ : GradedLe (D₀.cell ρ) (B, 2)) (hq : GradedLe (D₀.cell q) (B, 2))
    (h₀ : CorrectAt sem₀ (B, 2) c ρ q hc hρ hq) :
    CorrectAt (towerSem sem₀ I M P hAk hI hproper) (B, 2) (OLD c) (OLD ρ) (OLD q)
      (oldProper sem₀ I M P hAk c hc) (oldProper sem₀ I M P hAk ρ hρ)
      (oldProper sem₀ I M P hAk q hq) := by
  intro p hp β hβ j hj hpρ hpc hρc
  exact h₀ _ (respectsBelow_of_tower sem₀ I M P hAk hI hproper B hB hBA hp) β hβ j hj hpρ hpc hρc

/-- **The induction step**: over a base satisfying the proper-scope invariant, the tower with a
cutoff-correct level-two family is fully correct — at proper indices from the base, at the full
index by the forcing. -/
theorem fullCorrect_tower (c ρ q : Cell D₀) (hc : D₀.grade c = 2) (hρ : D₀.grade ρ ≤ 2)
    (hq : D₀.grade q ≤ 2) (hP : ∀ F, P F → CutoffCorrect c ρ q hc.le hρ hq F)
    (m₀ : Member sem₀ I 2 P) (h₀ : ProperCorrect sem₀ c ρ q) :
    FullCorrect (towerSem sem₀ I M P hAk hI hproper) (OLD c) (OLD ρ) (OLD q) := by
  intro B hB hcB hρB hqB
  by_cases hBA : B = A
  · subst hBA
    exact correctAt_full sem₀ I M P hAk hI hproper c ρ q hc hρ hq hP m₀
  · have hc' : GradedLe (D₀.cell c) (B, 2) := by rw [addFull.cell_old] at hcB; exact hcB
    have hρ' : GradedLe (D₀.cell ρ) (B, 2) := by rw [addFull.cell_old] at hρB; exact hρB
    have hq' : GradedLe (D₀.cell q) (B, 2) := by rw [addFull.cell_old] at hqB; exact hqB
    exact correctAt_proper_of_base sem₀ I M P hAk hI hproper B hB hBA c ρ q hc' hρ' hq'
      (h₀ B hB hBA hc' hρ' hq')

/-! ## Necessity: bountifulness of the thinning requires the invariant of the base -/

/-- **If the thinned tower is bountiful, the base satisfies the proper-scope invariant** at every
proper scope containing the reference: the contrapositive of the bottom-cap counterexample. -/
theorem properCorrect_of_isBountiful (c ρ q : Cell D₀) (hc : D₀.grade c = 2)
    (hρ : D₀.grade ρ ≤ 2) (hq : D₀.grade q ≤ 2) (hP : ∀ F, P F → CutoffCorrect c ρ q hc.le hρ hq F)
    (m₀ : Member sem₀ I 2 P) (hB : (towerSem sem₀ I M P hAk hI hproper).IsBountiful) :
    ProperCorrect sem₀ c ρ q := by
  intro B hBp hBA hcB hρB hqB p hp β hβ j hj hpρ hpc hρc
  by_contra hpq
  refine not_bountiful_of_incorrect_proper sem₀ I M P hAk hI hproper c ρ q hc hρ hq hP m₀ B hBp
    hBA hcB.1 hρB.1 hqB.1 hβ hj
    (fun d' => p ((belowProper sem₀ I M P hAk B hBp hBA).symm d'))
    (respectsBelow_tower_of_base sem₀ I M P hAk hI hproper B hBp hBA hp) ?_ ?_ ?_ ?_ hB
  · change p ((belowProper sem₀ I M P hAk B hBp hBA).symm ⟨OLD ρ, _⟩) = _
    rw [belowProper_symm sem₀ I M P hAk B hBp hBA ρ hρB]
    exact hpρ
  · change ofOrd β ≤ p ((belowProper sem₀ I M P hAk B hBp hBA).symm ⟨OLD c, _⟩)
    rw [belowProper_symm sem₀ I M P hAk B hBp hBA c hcB]
    exact hpc
  · change p ((belowProper sem₀ I M P hAk B hBp hBA).symm ⟨OLD ρ, _⟩) ≤
      p ((belowProper sem₀ I M P hAk B hBp hBA).symm ⟨OLD c, _⟩)
    rw [belowProper_symm sem₀ I M P hAk B hBp hBA ρ hρB,
      belowProper_symm sem₀ I M P hAk B hBp hBA c hcB]
    exact hρc
  · change truncExt β (p ((belowProper sem₀ I M P hAk B hBp hBA).symm ⟨OLD q, _⟩)) ≠ ⊤
    rw [belowProper_symm sem₀ I M P hAk B hBp hBA q hqB]
    exact hpq

end VaughtConjecture.Knight

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.GradeTwoAgreeingMember
section _Consolidated_007

/-! # The two-level tower: constructing the agreeing retained member

`lift_of_agreeing_member` (`Knight/GradeTwoBountifulTest.lean`) lifts a prescribed input over the
row of a retained member `m` at `m`'s cap once a retained member `m'` extends the input literally
and agrees with `m` on the **full decoded vector** under `m`'s cap.  This module constructs `m'`
for the coded inputs that `Member` actually represents — the prescribed labelling is the row of a
retained member `mp` restricted to `D⟨C,2⟩` — from an explicit base obligation, and isolates the
one clause of full-vector agreement that the counted recoding must supply.

* **The base obligation** `CodedBountiful sem₀ I`: bountifulness of the base at the pair
  `⟨C,2⟩ ≺ ⟨A,2⟩` with alphabet-valued inputs and output, under alphabet caps.  It is derived
  from ordinary bountifulness of the base in `Knight/GradeTwoCodedBountiful.lean`
  (`codedBountiful_of_isBountiful`).
* **The member** `agreeingMember`: the base output, capped at the larger of the two caps; it is
  alphabet-valued, respects the base, is retained whenever the family predicate depends only on
  the cells under `C` (`hPC`), extends `mp` literally under `C`, and agrees with `m` under `m.γ`
  at every base cell (`agreeingMember_agree`).
* **Full-vector agreement** (`levelCap_eq_of_agree`): base agreement together with agreement of
  the **level-one readings** under `m.γ` gives `levelCap m m' = m.γ`, the hypothesis of the lift.
* **The level-one clause** `ReadOneStable m`: a member agreeing with `m` under `m.γ` at every base
  cell, with at least `m`'s cap, has its decoded level-one readings agree with `m`'s under `m.γ`.
  It holds trivially when the grade-`≤ 1` parts coincide (`readOne_agree_of_low_eq`: the witnesses
  are then the same member and the decoder differs only at its cap, `shift_min_of_le`), and in
  general by the stability of the counted recoding under the cap
  (`Knight/GradeTwoReadOneStable.lean`, `readOneStable_of_member`).
* **The lift for coded inputs** (`lift_of_coded_input`): under the base obligation and
  `ReadOneStable m`, the literal clause instance at `⟨C,2⟩ ≺ ⟨A,2⟩` with ambient `memberRow m`,
  cap `m.γ` and prescribed input `memberRow mp ↾ D⟨C,2⟩` has a lift by controller change to
  `agreeingMember`; unconditionally in `Knight/GradeTwoReadOneStable.lean`
  (`lift_of_coded_input'`).

Arbitrary ambient labellings (not member rows) are not addressed.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}

/-! ## The decoder under a larger cap -/

/-- The decoder with a larger cap agrees with the decoder under the smaller cap: the cap enters
only at the top and past the last block. -/
theorem shift_min_of_le {l : ℕ} {S : Finset Ordinal.{0}} {γ γ' : ExtOrd} (h : γ ≤ γ')
    (x : ExtOrd) : min (shift l S γ' x) γ = min (shift l S γ x) γ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [shift_bot, shift_bot]
  · rw [shift_top, shift_top, min_eq_right h, min_self]
  · rw [shift_ofOrd, shift_ofOrd]
    split_ifs with hb
    · rw [min_eq_right h, min_self]
    · rfl

/-! ## The base obligation -/

/-- **Coded bountifulness of the base at a proper-to-full pair** (derived from ordinary
bountifulness in `Knight/GradeTwoCodedBountiful.lean`): for alphabet-valued base labellings `F`
(the ambient controller's) and
`G` (the prescribed input's) at grade two, respecting the base under caps `γ` and `δ`, agreeing
under `γ` on the cells under `C`, there is an alphabet-valued respecting `F'` under `max γ δ`
agreeing with `F` under `γ` everywhere and equal to `G` under `C`. -/
def CodedBountiful (sem₀ : Semantics D₀) (I : ℕ) : Prop :=
  ∀ (C : Finset ι), (C, 2) ∈ Plan.gradedPlan D₀.plan → C ≠ A →
    ∀ (F G : BaseCells D₀ 2 → ExtOrd) (γ δ : ExtOrd),
      (∀ d, F d ∈ alph 2 I) → RespectsBase sem₀ 2 F → (∀ d, F d ≤ γ) →
      (∀ d, G d ∈ alph 2 I) → RespectsBase sem₀ 2 G → (∀ d, G d ≤ δ) →
      γ ∈ alph 2 I → SelfVis 2 γ →
      (∀ d : BaseCells D₀ 2, D₀.scope d.1 ⊆ C → min (G d) γ = min (F d) γ) →
      ∃ F' : BaseCells D₀ 2 → ExtOrd, (∀ d, F' d ∈ alph 2 I) ∧ RespectsBase sem₀ 2 F' ∧
        (∀ d, F' d ≤ max γ δ) ∧ (∀ d, min (F' d) γ = min (F d) γ) ∧
        ∀ d : BaseCells D₀ 2, D₀.scope d.1 ⊆ C → F' d = G d

/-! ## The member -/

section Construct

variable {sem₀ : Semantics D₀} {I : ℕ} {P : (BaseCells D₀ 2 → ExtOrd) → Prop}

/-- The agreeing retained member: the base output of `CodedBountiful` for the ambient controller
`m` and the coded input `mp`, capped at `max m.γ mp.γ`. -/
noncomputable def agreeingMember (hcb : CodedBountiful sem₀ I) (C : Finset ι)
    (hC : (C, 2) ∈ Plan.gradedPlan D₀.plan) (hCA : C ≠ A) (m mp : Member sem₀ I 2 P)
    (hagree : ∀ d : BaseCells D₀ 2, D₀.scope d.1 ⊆ C → min (mp.F d) m.γ = min (m.F d) m.γ)
    (hPC : ∀ F F' : BaseCells D₀ 2 → ExtOrd, (∀ d, D₀.scope d.1 ⊆ C → F d = F' d) → P F → P F') :
    Member sem₀ I 2 P :=
  let spec := hcb C hC hCA m.F mp.F m.γ mp.γ m.F_mem m.respects m.le_cap mp.F_mem mp.respects
    mp.le_cap m.γ_mem m.γ_vis hagree
  { F := Classical.choose spec
    γ := max m.γ mp.γ
    F_mem := (Classical.choose_spec spec).1
    γ_mem := by
      rcases le_total m.γ mp.γ with h | h
      · rw [max_eq_right h]; exact mp.γ_mem
      · rw [max_eq_left h]; exact m.γ_mem
    γ_vis := by
      rcases le_total m.γ mp.γ with h | h
      · rw [max_eq_right h]; exact mp.γ_vis
      · rw [max_eq_left h]; exact m.γ_vis
    le_cap := (Classical.choose_spec spec).2.2.1
    respects := (Classical.choose_spec spec).2.1
    sel := hPC mp.F _ (fun d hd => ((Classical.choose_spec spec).2.2.2.2 d hd).symm) mp.sel }

variable (hcb : CodedBountiful sem₀ I) (C : Finset ι) (hC : (C, 2) ∈ Plan.gradedPlan D₀.plan)
  (hCA : C ≠ A) (m mp : Member sem₀ I 2 P)
  (hagree : ∀ d : BaseCells D₀ 2, D₀.scope d.1 ⊆ C → min (mp.F d) m.γ = min (m.F d) m.γ)
  (hPC : ∀ F F' : BaseCells D₀ 2 → ExtOrd, (∀ d, D₀.scope d.1 ⊆ C → F d = F' d) → P F → P F')

theorem agreeingMember_γ : (agreeingMember hcb C hC hCA m mp hagree hPC).γ = max m.γ mp.γ := rfl

theorem le_agreeingMember_γ : m.γ ≤ (agreeingMember hcb C hC hCA m mp hagree hPC).γ :=
  le_max_left _ _

/-- The member agrees with the ambient controller under its cap at every base cell. -/
theorem agreeingMember_agree (d : BaseCells D₀ 2) :
    min ((agreeingMember hcb C hC hCA m mp hagree hPC).F d) m.γ = min (m.F d) m.γ :=
  (Classical.choose_spec (hcb C hC hCA m.F mp.F m.γ mp.γ m.F_mem m.respects m.le_cap mp.F_mem
    mp.respects mp.le_cap m.γ_mem m.γ_vis hagree)).2.2.2.1 d

/-- The member extends the coded input literally under `C`. -/
theorem agreeingMember_F_of_scope (d : BaseCells D₀ 2) (hd : D₀.scope d.1 ⊆ C) :
    (agreeingMember hcb C hC hCA m mp hagree hPC).F d = mp.F d :=
  (Classical.choose_spec (hcb C hC hCA m.F mp.F m.γ mp.γ m.F_mem m.respects m.le_cap mp.F_mem
    mp.respects mp.le_cap m.γ_mem m.γ_vis hagree)).2.2.2.2 d hd

end Construct

/-! ## Full-vector agreement and the level-one clause -/

section Agreement

variable {sem₀ : Semantics D₀} {I : ℕ} {P : (BaseCells D₀ 2 → ExtOrd) → Prop}
  (hI : Fintype.card (Cell D₀) + 2 ≤ I)

/-- **The level-one clause**: every member agreeing with `m` under `m.γ` at every base cell, with
at least `m`'s cap, has its decoded level-one readings agree with `m`'s under `m.γ`.  Proved for
every member in `Knight/GradeTwoReadOneStable.lean` (`readOneStable_of_member`); the same-low case
is `readOne_agree_of_low_eq`. -/
def ReadOneStable (m : Member sem₀ I 2 P) : Prop :=
  ∀ m' : Member sem₀ I 2 P, (∀ d, min (m'.F d) m.γ = min (m.F d) m.γ) → m.γ ≤ m'.γ →
    ∀ m₁ : Member₁ sem₀ I, min (readOne sem₀ I P hI m' m₁) m.γ = min (readOne sem₀ I P hI m m₁) m.γ

/-- Members with the same grade-`≤ 1` part have the same owned witness. -/
theorem Member.witness_eq_of_low_eq {m m' : Member sem₀ I 2 P} (h : m'.low = m.low) :
    m'.witness hI = m.witness hI :=
  Member.ext (funext fun d => by rw [Member.witness_F, Member.witness_F, h])
    (by rw [Member.witness_γ, Member.witness_γ, h])

/-- **The level-one clause in the same-low case**: when the grade-`≤ 1` parts coincide, the
witnesses coincide and the decoders differ only at their caps, so the readings agree under the
smaller cap. -/
theorem readOne_agree_of_low_eq {m m' : Member sem₀ I 2 P} (h : m'.low = m.low) (hγ : m.γ ≤ m'.γ)
    (m₁ : Member₁ sem₀ I) :
    min (readOne sem₀ I P hI m' m₁) m.γ = min (readOne sem₀ I P hI m m₁) m.γ := by
  unfold readOne Member.dec
  rw [Member.witness_eq_of_low_eq hI h, h]
  exact shift_min_of_le hγ _

/-- **Full-vector agreement**: base agreement and level-one agreement under `m.γ`, with at least
`m`'s cap, give `levelCap m m' = m.γ`. -/
theorem levelCap_eq_of_agree (m m' : Member sem₀ I 2 P)
    (hbase : ∀ d, min (m'.F d) m.γ = min (m.F d) m.γ)
    (hone : ∀ m₁ : Member₁ sem₀ I,
      min (readOne sem₀ I P hI m' m₁) m.γ = min (readOne sem₀ I P hI m m₁) m.γ)
    (hγ : m.γ ≤ m'.γ) :
    levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ = m.γ := by
  refine levelCap_eq_left_of m.γ_mem m.γ_vis (le_agreeCap_iff.mpr ?_) hγ
  rintro (b | m₁)
  · exact (hbase b).symm
  · exact (hone m₁).symm

end Agreement

/-! ## The lift for coded inputs -/

variable (sem₀ : Semantics D₀) (I M : ℕ) (P : (BaseCells D₀ 2 → ExtOrd) → Prop)
  (hAk : ∀ k, 1 ≤ k → k ≤ M + 2 → (A, k) ∈ Plan.gradedPlan D₀.plan)
  (hI : Fintype.card (Cell D₀) + 2 ≤ I) (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A)

include sem₀ I M P hAk hI hproper

/-- The tower's lower sets. -/
local notation "Tbelow" => CellScheme.below (tower sem₀ I M P hAk)
/-- The member row of a level-two member. -/
local notation "MROW" => memberRow sem₀ I M P hAk hI hproper

/-- **The lift for coded inputs, under the level-one clause.**  With the ambient the row of a
retained member `m` at its cap and the prescribed input the row of a retained member `mp`
restricted to `D⟨C,2⟩`, agreeing under `m.γ`, the base obligation and `ReadOneStable m` give a
lift by controller change to `agreeingMember`. -/
theorem lift_of_coded_input (hcb : CodedBountiful sem₀ I) (C : Finset ι)
    (hC : (C, 2) ∈ Plan.gradedPlan D₀.plan) (hCA : C ≠ A) (m mp : Member sem₀ I 2 P)
    (hagree : ∀ d : BaseCells D₀ 2, D₀.scope d.1 ⊆ C → min (mp.F d) m.γ = min (m.F d) m.γ)
    (hPC : ∀ F F' : BaseCells D₀ 2 → ExtOrd, (∀ d, D₀.scope d.1 ⊆ C → F d = F' d) → P F → P F')
    (hstable : ReadOneStable hI m) :
    ∃ q' : Tbelow (A, 2) → ExtOrd,
      RespectsSemanticsBelow (towerSem sem₀ I M P hAk hI hproper) (A, 2) q' ∧
      (∀ d, min (q' d) m.γ = min (MROW m d) m.γ) ∧
      ∀ d : Tbelow (C, 2), q' (CellScheme.below.mono (gradedLe_full_two hC) d) =
        MROW mp (CellScheme.below.mono (gradedLe_full_two hC) d) := by
  refine lift_of_agreeing_member sem₀ I M P hAk hI hproper C hC hCA _ m
    (agreeingMember hcb C hC hCA m mp hagree hPC) ?_ ?_
  · exact levelCap_eq_of_agree hI m _ (agreeingMember_agree hcb C hC hCA m mp hagree hPC)
      (hstable _ (agreeingMember_agree hcb C hC hCA m mp hagree hPC)
        (le_agreeingMember_γ hcb C hC hCA m mp hagree hPC))
      (le_agreeingMember_γ hcb C hC hCA m mp hagree hPC)
  · intro b hb hg
    rw [agreeingMember_F_of_scope hcb C hC hCA m mp hagree hPC ⟨b, hg⟩ hb]
    exact (memberRow_old sem₀ I M P hAk hI hproper mp b hg _).symm

/-- **The lift for coded inputs, unconditionally, in the same-low case**: when the constructed
member has the grade-`≤ 1` part of the ambient controller. -/
theorem lift_of_coded_input_of_low_eq (hcb : CodedBountiful sem₀ I) (C : Finset ι)
    (hC : (C, 2) ∈ Plan.gradedPlan D₀.plan) (hCA : C ≠ A) (m mp : Member sem₀ I 2 P)
    (hagree : ∀ d : BaseCells D₀ 2, D₀.scope d.1 ⊆ C → min (mp.F d) m.γ = min (m.F d) m.γ)
    (hPC : ∀ F F' : BaseCells D₀ 2 → ExtOrd, (∀ d, D₀.scope d.1 ⊆ C → F d = F' d) → P F → P F')
    (hlow : (agreeingMember hcb C hC hCA m mp hagree hPC).low = m.low) :
    ∃ q' : Tbelow (A, 2) → ExtOrd,
      RespectsSemanticsBelow (towerSem sem₀ I M P hAk hI hproper) (A, 2) q' ∧
      (∀ d, min (q' d) m.γ = min (MROW m d) m.γ) ∧
      ∀ d : Tbelow (C, 2), q' (CellScheme.below.mono (gradedLe_full_two hC) d) =
        MROW mp (CellScheme.below.mono (gradedLe_full_two hC) d) := by
  refine lift_of_agreeing_member sem₀ I M P hAk hI hproper C hC hCA _ m
    (agreeingMember hcb C hC hCA m mp hagree hPC) ?_ ?_
  · exact levelCap_eq_of_agree hI m _ (agreeingMember_agree hcb C hC hCA m mp hagree hPC)
      (readOne_agree_of_low_eq hI hlow (le_agreeingMember_γ hcb C hC hCA m mp hagree hPC))
      (le_agreeingMember_γ hcb C hC hCA m mp hagree hPC)
  · intro b hb hg
    rw [agreeingMember_F_of_scope hcb C hC hCA m mp hagree hPC ⟨b, hg⟩ hb]
    exact (memberRow_old sem₀ I M P hAk hI hproper mp b hg _).symm

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.GradeTwoReadOneStable
section _Consolidated_008

/-! # The level-one clause: decoded readings are stable under capped agreement

`ReadOneStable m` (`Knight/GradeTwoAgreeingMember.lean`) asks that every member `m'` agreeing
with `m` under `m`'s cap `γ = ofOrd g` at every base cell, with at least that cap, has its decoded
level-one readings agree with `m`'s under `γ`.  This module proves it for every member
(`readOneStable_of_member`), through the counted recoding:

* **Keys under the cap are stable** (`mem_keys_iff_of_lt`): the value sets `S` of `m.low` and
  `S'` of `m'.low` have the same keys below `g` — a value of `S` is at most `g`, and a value at
  least `g` has key at least `g` (`le_keyOrd_of_le`, since `g` is self-visible at grade two).
  Hence blocks and codes of values below `g` coincide (`blockOfKey_eq_of_lt`, `code_eq_of_lt`),
  and every key at least `g` has block beyond the low keys (`le_blockOfKey_of_ge`).
* **The witness vectors agree under the code cap** `c₀ = ω·(n+1) + 1`, `n` the number of low
  keys (`witness_agree`): at a cell where `m.low` is below `g` the codes are equal; where it is
  `g` the code is `c₀` and `m'`'s code is at least `c₀` (its value is at least `g`, its finite
  part at least one by orderliness).
* **The level caps with any level-one member agree under `c₀`** (`levelCap_min_eq`): the
  capped ultrametric identity for agreement caps and rounding commuting with capping.
* **The decoders agree under `γ`** (`shift_min_eq_of_agree`): an input below `c₀` is common to
  both and decodes through the same hosted key (`keyAt_eq_of_le_lowCount`); an input at least
  `c₀` decodes on both sides to at least `γ` (`ofOrd_le_shift_of_lowCount_lt`).

With it, `lift_of_coded_input` holds unconditionally for coded inputs
(`lift_of_coded_input'`): the agreeing retained member agrees with the ambient controller on the
full decoded vector, level-one readings included.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Value ExtOrd

/-! ## Keys under a cap -/

section Keys

variable (g : Ordinal.{0})

/-- The keys of a value set below the cap. -/
noncomputable def lowKeys (T : Finset Ordinal.{0}) : Finset Ordinal.{0} :=
  (keys 1 T).filter fun κ => κ < g

theorem lowKeys_card_le (T : Finset Ordinal.{0}) : (lowKeys g T).card ≤ (keys 1 T).card :=
  Finset.card_le_card (Finset.filter_subset _ _)

variable {g}

/-- A cap self-visible at grade two is its own key at grade one. -/
theorem keyOrd_one_eq_self (hg : 2 ≤ finitePart g) : keyOrd 1 g = g := by
  unfold keyOrd
  split_ifs with h
  · omega
  · rfl

/-- A value at least a cap self-visible at grade two has key at least the cap. -/
theorem le_keyOrd_of_le (hg : 2 ≤ finitePart g) {v : Ordinal.{0}} (hv : g ≤ v) :
    g ≤ keyOrd 1 v := by
  unfold keyOrd
  split_ifs with h
  · rcases lt_or_eq_of_le (limitPart_mono hv) with hlt | heq
    · have := limitPart_add_nat_le_of_lt hlt (finitePart g)
      rw [limitPart_add_finitePart] at this
      exact this
    · have := finitePart_le_of_le_of_limitPart_eq hv heq
      omega
  · exact hv

/-- **Capped agreement of two value sets under the cut `g`**: the two have the same values below
`g`, and the second has finite parts at least one.  (No bound on the first set: the cut may be
interior to both.) -/
structure LowAgree (g : Ordinal.{0}) (S S' : Finset Ordinal.{0}) : Prop where
  /-- The two sets have the same values below the cut. -/
  low : ∀ v, v < g → (v ∈ S ↔ v ∈ S')
  /-- Values of the second set have finite part at least one. -/
  fp : ∀ v ∈ S', 1 ≤ finitePart v

variable {S S' : Finset Ordinal.{0}}

theorem mem_keys_iff_of_lt (hg : 2 ≤ finitePart g) (h : LowAgree g S S') {κ : Ordinal.{0}}
    (hκ : κ < g) : κ ∈ keys 1 S ↔ κ ∈ keys 1 S' := by
  constructor
  · intro hk
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hk
    have hvg : v < g := by
      by_contra hge
      exact absurd hκ (not_lt.mpr (le_keyOrd_of_le hg (not_lt.mp hge)))
    exact Finset.mem_image.mpr ⟨v, (h.low v hvg).mp hv, rfl⟩
  · intro hk
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hk
    have hvg : v < g := by
      by_contra hge
      exact absurd hκ (not_lt.mpr (le_keyOrd_of_le hg (not_lt.mp hge)))
    exact Finset.mem_image.mpr ⟨v, (h.low v hvg).mpr hv, rfl⟩

theorem lowKeys_eq (hg : 2 ≤ finitePart g) (h : LowAgree g S S') : lowKeys g S = lowKeys g S' := by
  ext κ
  simp only [lowKeys, Finset.mem_filter]
  constructor
  · rintro ⟨hk, hκ⟩
    exact ⟨(mem_keys_iff_of_lt hg h hκ).mp hk, hκ⟩
  · rintro ⟨hk, hκ⟩
    exact ⟨(mem_keys_iff_of_lt hg h hκ).mpr hk, hκ⟩

theorem blockOfKey_eq_of_lt (hg : 2 ≤ finitePart g) (h : LowAgree g S S') {κ : Ordinal.{0}}
    (hκ : κ < g) : blockOfKey 1 S κ = blockOfKey 1 S' κ := by
  unfold blockOfKey
  congr 1
  ext κ'
  simp only [Finset.mem_filter]
  constructor
  · rintro ⟨hk, hle⟩
    exact ⟨(mem_keys_iff_of_lt hg h (hle.trans_lt hκ)).mp hk, hle⟩
  · rintro ⟨hk, hle⟩
    exact ⟨(mem_keys_iff_of_lt hg h (hle.trans_lt hκ)).mpr hk, hle⟩

theorem code_eq_of_lt (hg : 2 ≤ finitePart g) (h : LowAgree g S S') {v : Ordinal.{0}}
    (hv : v < g) : code 1 S v = code 1 S' v := by
  unfold code blockOf
  rw [blockOfKey_eq_of_lt hg h ((keyOrd_le 1 v).trans_lt hv)]

/-- A key at least the cap has block beyond the low keys. -/
theorem le_blockOfKey_of_ge (T : Finset Ordinal.{0}) {κ : Ordinal.{0}} (hκ : κ ∈ keys 1 T)
    (hgκ : g ≤ κ) : (lowKeys g T).card + 1 ≤ blockOfKey 1 T κ := by
  unfold blockOfKey
  have hnot : κ ∉ lowKeys g T := by
    simp only [lowKeys, Finset.mem_filter, not_and, not_lt]
    exact fun _ => hgκ
  have hsub : insert κ (lowKeys g T) ⊆ (keys 1 T).filter fun κ' => κ' ≤ κ := by
    intro x hx
    rw [Finset.mem_insert] at hx
    rw [Finset.mem_filter]
    rcases hx with rfl | hx
    · exact ⟨hκ, le_rfl⟩
    · simp only [lowKeys, Finset.mem_filter] at hx
      exact ⟨hx.1, hx.2.le.trans hgκ⟩
  calc (lowKeys g T).card + 1 = (insert κ (lowKeys g T)).card :=
        (Finset.card_insert_of_notMem hnot).symm
    _ ≤ _ := Finset.card_le_card hsub

/-- A key below the cap has block within the low keys. -/
theorem blockOfKey_le_lowCount_of_lt (T : Finset Ordinal.{0}) {κ : Ordinal.{0}} (hκ : κ < g) :
    blockOfKey 1 T κ ≤ (lowKeys g T).card := by
  unfold blockOfKey
  apply Finset.card_le_card
  intro x hx
  simp only [lowKeys, Finset.mem_filter] at hx ⊢
  exact ⟨hx.1, hx.2.trans_lt hκ⟩

/-- The cap, when it is a value, has block one past the low keys. -/
theorem blockOfKey_g (hg : 2 ≤ finitePart g) {T : Finset Ordinal.{0}} (hgT : g ∈ T) :
    blockOfKey 1 T g = (lowKeys g T).card + 1 := by
  have hmem : g ∈ keys 1 T := Finset.mem_image.mpr ⟨g, hgT, keyOrd_one_eq_self hg⟩
  have hnot : g ∉ lowKeys g T := by
    simp only [lowKeys, Finset.mem_filter, not_and, not_lt]
    exact fun _ => le_rfl
  have hfil : ((keys 1 T).filter fun κ => κ ≤ g) = insert g (lowKeys g T) := by
    ext x
    simp only [lowKeys, Finset.mem_filter, Finset.mem_insert]
    constructor
    · rintro ⟨hx, hle⟩
      rcases hle.lt_or_eq with hlt | rfl
      · exact Or.inr ⟨hx, hlt⟩
      · exact Or.inl rfl
    · rintro (rfl | ⟨hx, hlt⟩)
      · exact ⟨hmem, le_rfl⟩
      · exact ⟨hx, hlt.le⟩
  unfold blockOfKey
  rw [hfil, Finset.card_insert_of_notMem hnot]

/-- The hosted keys on the low blocks coincide. -/
theorem keyAt_eq_of_le_lowCount (hg : 2 ≤ finitePart g) (h : LowAgree g S S') {i : ℕ}
    (hi : i ≤ (lowKeys g S).card) : keyAt 1 S i = keyAt 1 S' i := by
  unfold keyAt
  congr 1
  ext κ
  simp only [Finset.mem_filter]
  have hn := lowKeys_eq hg h
  constructor
  · rintro ⟨hk, hb⟩
    have hb' : blockOfKey 1 S κ ≤ i := by exact_mod_cast hb
    have hκ : κ < g := by
      by_contra hge
      have := le_blockOfKey_of_ge S hk (not_lt.mp hge)
      omega
    refine ⟨(mem_keys_iff_of_lt hg h hκ).mp hk, ?_⟩
    rw [← blockOfKey_eq_of_lt hg h hκ]
    exact hb
  · rintro ⟨hk, hb⟩
    have hb' : blockOfKey 1 S' κ ≤ i := by exact_mod_cast hb
    have hκ : κ < g := by
      by_contra hge
      have := le_blockOfKey_of_ge S' hk (not_lt.mp hge)
      rw [← hn] at this
      omega
    refine ⟨(mem_keys_iff_of_lt hg h hκ).mpr hk, ?_⟩
    rw [blockOfKey_eq_of_lt hg h hκ]
    exact hb

/-- Decoding an input on a block beyond the low keys gives at least the cap. -/
theorem ofOrd_le_shift_of_lowCount_lt (T : Finset Ordinal.{0}) {γT : ExtOrd}
    (hγT : ofOrd g ≤ γT) {i j : ℕ} (hi : (lowKeys g T).card + 1 ≤ i) :
    ofOrd g ≤ shift 1 T γT (ofOrd (Ordinal.omega0 * (i : Ordinal) + (j : Ordinal))) := by
  rw [shift_ofOrd, blockIdx_mul_add, finitePart_mul_add]
  split_ifs with hc
  · exact hγT
  · have hc' : i ≤ (keys 1 T).card := by
      have : ¬ ((keys 1 T).card + 1 ≤ i) := fun h => hc (by exact_mod_cast h)
      omega
    obtain ⟨κ, hκ, hκi, hb⟩ := keyAt_nat_eq_some 1 T (by omega) hc'
    rw [hκi]
    have hgκ : g ≤ κ := by
      by_contra hlt
      have := blockOfKey_le_lowCount_of_lt T (not_le.mp hlt)
      omega
    exact ofOrd_le_ofOrd.mpr (hgκ.trans (decodeIn_ge 1 κ j))

/-- An input in a block within the low keys, with positive finite part, lies below the code cap. -/
theorem omega_mul_add_lt_of_le {i j n : ℕ} (hi : i ≤ n) :
    Ordinal.omega0 * (i : Ordinal) + (j : Ordinal) <
      Ordinal.omega0 * ((n + 1 : ℕ) : Ordinal) + ((1 : ℕ) : Ordinal) := by
  have h1 : Ordinal.omega0 * (i : Ordinal) + (j : Ordinal) <
      Ordinal.omega0 * (i : Ordinal) + Ordinal.omega0 :=
    (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 j)
  have h2 : Ordinal.omega0 * (i : Ordinal) + Ordinal.omega0 =
      Ordinal.omega0 * ((i + 1 : ℕ) : Ordinal) := by
    rw [Nat.cast_succ, mul_add_one]
  have h3 : ((i + 1 : ℕ) : Ordinal) ≤ ((n + 1 : ℕ) : Ordinal) := by
    exact_mod_cast Nat.succ_le_succ hi
  calc Ordinal.omega0 * (i : Ordinal) + (j : Ordinal)
      < Ordinal.omega0 * ((i + 1 : ℕ) : Ordinal) := h2 ▸ h1
    _ ≤ Ordinal.omega0 * ((n + 1 : ℕ) : Ordinal) := by gcongr
    _ ≤ Ordinal.omega0 * ((n + 1 : ℕ) : Ordinal) + ((1 : ℕ) : Ordinal) := le_self_add

/-- **The decoders agree under the cap** on inputs agreeing under the code cap. -/
theorem shift_min_eq_of_agree {I : ℕ} (hg : 2 ≤ finitePart g) (h : LowAgree g S S')
    {γ γ' : ExtOrd} (hγ : ofOrd g ≤ γ) (hγ' : ofOrd g ≤ γ') {u u' : ExtOrd} (hu : u ∈ alph 1 I)
    (hus : SelfVis 1 u)
    (hu' : u' ∈ alph 1 I)
    (hagree : min u' (ofOrd (Ordinal.omega0 * (((lowKeys g S).card + 1 : ℕ) : Ordinal) +
      ((1 : ℕ) : Ordinal))) =
      min u (ofOrd (Ordinal.omega0 * (((lowKeys g S).card + 1 : ℕ) : Ordinal) +
        ((1 : ℕ) : Ordinal)))) :
    min (shift 1 S' γ' u') (ofOrd g) = min (shift 1 S γ u) (ofOrd g) := by
  set n := (lowKeys g S).card with hn
  set c₀ : ExtOrd := ofOrd (Ordinal.omega0 * ((n + 1 : ℕ) : Ordinal) + ((1 : ℕ) : Ordinal))
    with hc₀
  have hn' : (lowKeys g S').card = n := by rw [hn, lowKeys_eq hg h]
  rcases ExtOrd.cases u with rfl | rfl | ⟨α, rfl⟩
  · have hu'b : u' = ⊥ := by
      rw [min_eq_left bot_le] at hagree
      exact (min_eq_bot.mp hagree).resolve_right (ofOrd_ne_bot _)
    rw [hu'b, shift_bot, shift_bot]
  · exact absurd rfl (ne_top_of_mem_alph hu)
  · obtain ⟨i, j, -, hj2, hα⟩ := (mem_alph_iff.mp hu).resolve_left (ofOrd_ne_bot α)
    rw [ofOrd_inj] at hα
    subst hα
    have hj1 : 1 ≤ j := by
      rw [selfVis_ofOrd_iff, finitePart_mul_add] at hus
      exact hus
    rcases Nat.lt_or_ge i (n + 1) with hi | hi
    · -- below the code cap: common input, common hosted key
      have hlt : ofOrd (Ordinal.omega0 * (i : Ordinal) + (j : Ordinal)) < c₀ :=
        ofOrd_lt_ofOrd.mpr (omega_mul_add_lt_of_le (Nat.lt_succ_iff.mp hi))
      have hu'e : u' = ofOrd (Ordinal.omega0 * (i : Ordinal) + (j : Ordinal)) := by
        rw [min_eq_left hlt.le] at hagree
        rcases le_total u' c₀ with hle | hle
        · rw [min_eq_left hle] at hagree
          exact hagree
        · rw [min_eq_right hle] at hagree
          exact absurd hagree hlt.ne'
      rw [hu'e]
      congr 1
      rw [shift_ofOrd, shift_ofOrd, blockIdx_mul_add]
      have hiS : ¬ (((keys 1 S).card + 1 : ℕ) : Ordinal) ≤ (i : Ordinal) := by
        have := lowKeys_card_le g S
        intro hle
        have hle' : (keys 1 S).card + 1 ≤ i := by exact_mod_cast hle
        omega
      have hiS' : ¬ (((keys 1 S').card + 1 : ℕ) : Ordinal) ≤ (i : Ordinal) := by
        have := lowKeys_card_le g S'
        intro hle
        have hle' : (keys 1 S').card + 1 ≤ i := by exact_mod_cast hle
        omega
      rw [ite_eq_right_of_eq_false _ _ (eq_false hiS'), ite_eq_right_of_eq_false _ _ (eq_false hiS),
        keyAt_eq_of_le_lowCount hg h (Nat.lt_succ_iff.mp hi)]
    · -- at least the code cap: both decode to at least the cap
      have hge : c₀ ≤ ofOrd (Ordinal.omega0 * (i : Ordinal) + (j : Ordinal)) := by
        rw [hc₀, ofOrd_le_ofOrd]
        have h1 : ((n + 1 : ℕ) : Ordinal) ≤ (i : Ordinal) := by exact_mod_cast hi
        have h2 : ((1 : ℕ) : Ordinal) ≤ (j : Ordinal) := by exact_mod_cast hj1
        gcongr
      have hge' : c₀ ≤ u' := by
        rw [min_eq_right hge] at hagree
        rw [← hagree]
        exact min_le_left _ _
      have h1 : ofOrd g ≤
          shift 1 S γ (ofOrd (Ordinal.omega0 * (i : Ordinal) + (j : Ordinal))) :=
        ofOrd_le_shift_of_lowCount_lt S hγ hi
      have h2 : ofOrd g ≤ shift 1 S' γ' u' := by
        rcases ExtOrd.cases u' with rfl | rfl | ⟨α', rfl⟩
        · exact absurd hge' (not_le.mpr (bot_lt_ofOrd _))
        · exact absurd rfl (ne_top_of_mem_alph hu')
        · obtain ⟨i', j', -, -, hα'⟩ := (mem_alph_iff.mp hu').resolve_left (ofOrd_ne_bot α')
          rw [ofOrd_inj] at hα'
          subst hα'
          have hi' : (lowKeys g S').card + 1 ≤ i' := by
            rw [hn']
            have := blockIdx_mono (ofOrd_le_ofOrd.mp hge')
            rw [blockIdx_mul_add, blockIdx_mul_add] at this
            exact_mod_cast this
          exact ofOrd_le_shift_of_lowCount_lt S' hγ' hi'
      rw [min_eq_right h1, min_eq_right h2]

end Keys

/-! ## Level caps under the code cap -/

theorem min_min_min_eq {α : Type*} [LinearOrder α] (a b x c : α) :
    min (min a (min b x)) c = min (min a c) (min (min b c) x) := by
  apply le_antisymm
  · exact le_min (le_min ((min_le_left _ _).trans (min_le_left _ _)) (min_le_right _ _))
      (le_min (le_min ((min_le_left _ _).trans ((min_le_right _ _).trans (min_le_left _ _)))
        (min_le_right _ _)) ((min_le_left _ _).trans ((min_le_right _ _).trans (min_le_right _ _))))
  · exact le_min (le_min ((min_le_left _ _).trans (min_le_left _ _))
      (le_min ((min_le_right _ _).trans ((min_le_left _ _).trans (min_le_left _ _)))
        ((min_le_right _ _).trans (min_le_right _ _)))) ((min_le_left _ _).trans (min_le_right _ _))

/-- **Level caps with a common partner agree under a cap** below the agreement of the two
labellings and below both their caps. -/
theorem levelCap_min_eq {Z : Type*} [Fintype Z] {I : ℕ} {W W' X : Z → ExtOrd}
    {Wγ W'γ Xγ c : ExtOrd} (hc : c ∈ alph 1 I) (hcs : SelfVis 1 c) (hW : c ≤ agreeCap W' W)
    (hWγ : c ≤ Wγ) (hW'γ : c ≤ W'γ) :
    min (levelCap 1 I W' W'γ X Xγ) c = min (levelCap 1 I W Wγ X Xγ) c := by
  unfold levelCap
  rw [roundDown_min_right hc hcs, roundDown_min_right hc hcs]
  congr 1
  have h1 := min_agreeCap_eq hW X
  rw [min_min_min_eq, min_min_min_eq, h1, min_eq_right hWγ, min_eq_right hW'γ]

/-! ## The members -/

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}

section Members

variable {sem₀ : Semantics D₀} {I : ℕ} {P : (BaseCells D₀ 2 → ExtOrd) → Prop}
  (hI : Fintype.card (Cell D₀) + 2 ≤ I)

/-- A member's grade-`≤ 1` values have finite part at least one (orderliness at positive grade). -/
theorem Member.one_le_finitePart_of_low (m : Member sem₀ I 2 P) {d : BaseCells D₀ 1}
    {v : Ordinal.{0}} (hv : m.low d = ofOrd v) : 1 ≤ finitePart v := by
  have h := m.respects.orderly ⟨d.1, d.2.trans (by omega)⟩
  rw [← Member.low_apply, hv] at h
  have h1 := SelfVis.mono h (D₀.grade_pos d.1)
  rw [selfVis_ofOrd_iff] at h1
  exact h1

section Stable

variable (m m' : Member sem₀ I 2 P) {g : Ordinal.{0}} (hg : m.γ = ofOrd g)
  (hbase : ∀ d, min (m'.F d) m.γ = min (m.F d) m.γ)

include hg hbase

omit hg in
theorem low_min_eq (d : BaseCells D₀ 1) : min (m'.low d) m.γ = min (m.low d) m.γ := by
  rw [Member.low_apply, Member.low_apply]
  exact hbase _

/-- The value sets of the two members agree under the cap. -/
theorem lowAgree_of_members : LowAgree g (baseRange m.low) (baseRange m'.low) where
  low v hv := by
    constructor
    · intro hS
      obtain ⟨d, hd⟩ := Member.exists_of_mem_baseRange hS
      have h := low_min_eq m m' hbase d
      rw [hd, hg, min_eq_left (ofOrd_le_ofOrd.mpr hv.le)] at h
      have hd' : m'.low d = ofOrd v := by
        rcases le_total (m'.low d) (ofOrd g) with hle | hle
        · rw [min_eq_left hle] at h
          exact h
        · rw [min_eq_right hle] at h
          exact absurd h (ofOrd_lt_ofOrd.mpr hv).ne'
      exact mem_primRange_of_eq hd'
    · intro hS'
      obtain ⟨d, hd⟩ := Member.exists_of_mem_baseRange hS'
      have h := low_min_eq m m' hbase d
      rw [hd, hg, min_eq_left (ofOrd_le_ofOrd.mpr hv.le)] at h
      have hd' : m.low d = ofOrd v := by
        rcases le_total (m.low d) (ofOrd g) with hle | hle
        · rw [min_eq_left hle] at h
          exact h.symm
        · rw [min_eq_right hle] at h
          exact absurd h.symm (ofOrd_lt_ofOrd.mpr hv).ne'
      exact mem_primRange_of_eq hd'
  fp v hv := by
    obtain ⟨d, hd⟩ := Member.exists_of_mem_baseRange hv
    exact m'.one_le_finitePart_of_low hd

omit hbase in
theorem two_le_finitePart_of_cap : 2 ≤ finitePart g := by
  have := m.γ_vis
  rw [hg, selfVis_ofOrd_iff] at this
  exact this

/-- The code cap of the first member. -/
noncomputable def codeCap : ExtOrd :=
  ofOrd (Ordinal.omega0 * (((lowKeys g (baseRange m.low)).card + 1 : ℕ) : Ordinal) +
    ((1 : ℕ) : Ordinal))

omit hg hbase in
include hI in
theorem codeCap_mem_alph : codeCap m (g := g) ∈ alph 1 I := by
  refine mem_alph_iff.mpr (Or.inr ⟨(lowKeys g (baseRange m.low)).card + 1, 1, ?_, by omega, rfl⟩)
  have h1 := lowKeys_card_le g (baseRange m.low)
  have h2 := card_keys_baseRange_le m.low
  have h3 := Member.card_baseCells_le (D₀ := D₀) 1
  omega

omit hg hbase in
theorem codeCap_selfVis : SelfVis 1 (codeCap m (g := g)) := by
  unfold codeCap
  rw [selfVis_ofOrd_iff, finitePart_mul_add]

omit hg hbase in
/-- The code cap is at most the witness cap of any member with the same number of low keys. -/
theorem codeCap_le_capCode {T : Finset Ordinal.{0}}
    (hT : (lowKeys g (baseRange m.low)).card ≤ (keys 1 T).card) :
    codeCap m (g := g) ≤ ofOrd (capCode 1 T) := by
  unfold codeCap capCode
  rw [ofOrd_le_ofOrd]
  have h1 : (((lowKeys g (baseRange m.low)).card + 1 : ℕ) : Ordinal) ≤
      (((keys 1 T).card + 1 : ℕ) : Ordinal) := by exact_mod_cast Nat.succ_le_succ hT
  gcongr

/-- **The witness vectors agree under the code cap.** -/
theorem witness_agree (d : BaseCells D₀ 1) :
    min ((m'.witness hI).F d) (codeCap m (g := g)) =
      min ((m.witness hI).F d) (codeCap m (g := g)) := by
  have hfp := two_le_finitePart_of_cap m hg
  have hL := lowAgree_of_members m m' hg hbase
  have hd := low_min_eq m m' hbase d
  rw [Member.witness_F, Member.witness_F]
  rcases ExtOrd.cases (m.low d) with h0 | h0 | ⟨v, hv⟩
  · have h1 : m'.low d = ⊥ := by
      rw [h0, min_eq_left bot_le] at hd
      exact (min_eq_bot.mp hd).resolve_right (by rw [hg]; exact ofOrd_ne_bot g)
    rw [h0, h1, encT_bot, encT_bot]
  · exact absurd h0 (m.low_ne_top d)
  · rcases lt_or_eq_of_le (ofOrd_le_ofOrd.mp
        (hg ▸ m.baseRange_le_cap v (mem_primRange_of_eq hv))) with hvg | rfl
    · have h1 : m'.low d = ofOrd v := by
        rw [hv, hg, min_eq_left (ofOrd_le_ofOrd.mpr hvg.le)] at hd
        rcases le_total (m'.low d) (ofOrd g) with hle | hle
        · rw [min_eq_left hle] at hd
          exact hd
        · rw [min_eq_right hle] at hd
          exact absurd hd (ofOrd_lt_ofOrd.mpr hvg).ne'
      rw [hv, h1, encT_ofOrd, encT_ofOrd, encOrdK_eq_code, encOrdK_eq_code,
        code_eq_of_lt hfp hL hvg]
    · -- the first member attains the cap: its code is the code cap, the second's is at least it
      have hcode : encT 1 (baseRange m.low) (m.low d) = codeCap m (g := v) := by
        rw [hv, encT_ofOrd, encOrdK_eq_code]
        unfold code blockOf codeCap
        rw [keyOrd_one_eq_self hfp,
          blockOfKey_g hfp (T := baseRange m.low) (mem_primRange_of_eq hv),
          min_eq_right (by omega : 1 ≤ finitePart v)]
      have hge : ofOrd v ≤ m'.low d := by
        rw [hv, hg, min_self] at hd
        rcases le_total (m'.low d) (ofOrd v) with hle | hle
        · rw [min_eq_left hle] at hd
          exact hd.ge
        · exact hle
      rcases ExtOrd.cases (m'.low d) with h0' | h0' | ⟨v', hv'⟩
      · exact absurd (h0' ▸ hge) (not_ofOrd_le_bot v)
      · exact absurd h0' (m'.low_ne_top d)
      · rw [hv'] at hge
        have hgv' : v ≤ v' := ofOrd_le_ofOrd.mp hge
        have hcode' : codeCap m (g := v) ≤ encT 1 (baseRange m'.low) (m'.low d) := by
          rw [hv', encT_ofOrd, encOrdK_eq_code]
          unfold code blockOf codeCap
          rw [ofOrd_le_ofOrd, min_eq_right (hL.fp v' (mem_primRange_of_eq hv'))]
          have hb := le_blockOfKey_of_ge (baseRange m'.low)
            (keyOrd_mem_keys 1 (baseRange m'.low) (mem_primRange_of_eq hv'))
            (le_keyOrd_of_le hfp hgv')
          rw [← lowKeys_eq hfp hL] at hb
          have h1 : (((lowKeys v (baseRange m.low)).card + 1 : ℕ) : Ordinal) ≤
              ((blockOfKey 1 (baseRange m'.low) (keyOrd 1 v') : ℕ) : Ordinal) := by
            exact_mod_cast hb
          gcongr
        rw [hcode, min_self, min_eq_right hcode']

/-- **The level-one readings agree under the cap.** -/
theorem readOne_min_eq (hγ : m.γ ≤ m'.γ) (m₁ : Member₁ sem₀ I) :
    min (readOne sem₀ I P hI m' m₁) m.γ = min (readOne sem₀ I P hI m m₁) m.γ := by
  have hfp := two_le_finitePart_of_cap m hg
  have hL := lowAgree_of_members m m' hg hbase
  unfold readOne Member.dec
  rw [hg]
  have hcap : min (levelCap 1 I (m'.witness hI).F (m'.witness hI).γ m₁.F m₁.γ)
        (codeCap m (g := g)) =
      min (levelCap 1 I (m.witness hI).F (m.witness hI).γ m₁.F m₁.γ) (codeCap m (g := g)) := by
    refine levelCap_min_eq (codeCap_mem_alph hI m) (codeCap_selfVis m)
      (le_agreeCap_iff.mpr fun d => witness_agree hI m m' hg hbase d) ?_ ?_
    · rw [Member.witness_γ]
      exact codeCap_le_capCode m (lowKeys_card_le g _)
    · rw [Member.witness_γ]
      refine codeCap_le_capCode m ?_
      rw [lowKeys_eq hfp hL]
      exact lowKeys_card_le g _
  exact shift_min_eq_of_agree hfp hL le_rfl (hg ▸ hγ) (roundDown_mem _ _ _)
    (roundDown_selfVis _ _ _)
    (roundDown_mem _ _ _) hcap

end Stable

/-- **The level-one clause holds for every member.** -/
theorem readOneStable_of_member (m : Member sem₀ I 2 P) : ReadOneStable hI m := by
  intro m' hbase hγ m₁
  rcases ExtOrd.cases m.γ with hb | ht | ⟨g, hg⟩
  · rw [hb, min_eq_right bot_le, min_eq_right bot_le]
  · exact absurd ht (ne_top_of_mem_alph m.γ_mem)
  · exact readOne_min_eq hI m m' hg hbase hγ m₁

end Members

/-! ## The lift for coded inputs, unconditionally -/

variable (sem₀ : Semantics D₀) (I M : ℕ) (P : (BaseCells D₀ 2 → ExtOrd) → Prop)
  (hAk : ∀ k, 1 ≤ k → k ≤ M + 2 → (A, k) ∈ Plan.gradedPlan D₀.plan)
  (hI : Fintype.card (Cell D₀) + 2 ≤ I) (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A)

include sem₀ I M P hAk hI hproper

/-- The tower's lower sets. -/
local notation "Tbelow" => CellScheme.below (tower sem₀ I M P hAk)
/-- The member row of a level-two member. -/
local notation "MROW" => memberRow sem₀ I M P hAk hI hproper

/-- **The lift for coded inputs**, with the ambient a retained member's row at its cap and the
prescribed input a retained member's row restricted to `D⟨C,2⟩`: under the base obligation
alone, the lift by controller change to the agreeing retained member exists, agreeing with the
ambient on the full decoded vector under its cap. -/
theorem lift_of_coded_input' (hcb : CodedBountiful sem₀ I) (C : Finset ι)
    (hC : (C, 2) ∈ Plan.gradedPlan D₀.plan) (hCA : C ≠ A) (m mp : Member sem₀ I 2 P)
    (hagree : ∀ d : BaseCells D₀ 2, D₀.scope d.1 ⊆ C → min (mp.F d) m.γ = min (m.F d) m.γ)
    (hPC : ∀ F F' : BaseCells D₀ 2 → ExtOrd, (∀ d, D₀.scope d.1 ⊆ C → F d = F' d) → P F → P F') :
    ∃ q' : Tbelow (A, 2) → ExtOrd,
      RespectsSemanticsBelow (towerSem sem₀ I M P hAk hI hproper) (A, 2) q' ∧
      (∀ d, min (q' d) m.γ = min (MROW m d) m.γ) ∧
      ∀ d : Tbelow (C, 2), q' (CellScheme.below.mono (gradedLe_full_two hC) d) =
        MROW mp (CellScheme.below.mono (gradedLe_full_two hC) d) :=
  lift_of_coded_input sem₀ I M P hAk hI hproper hcb C hC hCA m mp hagree hPC
    (readOneStable_of_member hI m)

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.PositiveNormalization
section _Consolidated_009

/-! # Positive normalization: finite coded respecting representatives without closure

After the reassessment note's `PositiveNormalizationDraft.lean`
(`vc-notes/reassessment/gap-work`, 2026-09-08; compiled here with two one-token fixes).

**The mechanism.**  Normalize each actual controller witness to a bounded exact witness with the
step suppressor `g_m` (`exists_bounded_exact_capped_witness`, `Knight/WitnessAlgebra.lean`), then
postcompose with a normalized witness at a larger grade bound `K` that **reflects bottom**.  The
composite is again a witness with suppressor `g_m` (`Witness.comp_of_bottom_reflecting`): at
thresholds `≤ m` both commute unguardedly, and above `m` the composite's guard, through bottom
reflection, restores the inner witness's guard.  This is not transformation transitivity and
not closure of all normalized witnesses under composition.

**Bottom reflection from ordinal zero.**  The canonical normalizer `ν_{S,K}` sends an ordinal to
`⊥` exactly when its item-rank is zero (`canonicalNormalizer_eq_bot_iff`); with `0 ∈ S` zero is
an item below every ordinal, so `ν_{S,K}` reflects bottom
(`canonicalNormalizer_reflects_bottom_of_zero_mem`).  Hence, with the semantic rows unchanged,
respect is closed under `ν_{insert 0 S, K}` (`RespectsSemanticsBelow.canonical_insert_zero`).

**The finite cover** (`RespectsSemanticsBelow.exists_coded_representative`): on a fixed finite
lower domain with `m` cells and grades at most `K`, every respecting labelling has a respecting
representative taking values in the one finite coded alphabet `codedAlphabet (m + 1) K`, with the
canonical decoder recovering the original labelling exactly on every cell.  Tracking the
labelling's ordinal values plus zero costs at most `m + 1` inventory items
(`items_card_le`); the existing alphabet and decoder theorems supply the rest.

**Boundaries.**  This is the existential finite normal form: it does not prove the universally
quantified `NormalizationClosure` (#128, stated only), it is not a relative normalizer preserving
prescribed codes below a cut, the decoder depends on the labelling (one decoder per labelling,
not one for all), inherited labels are not preserved literally, and normalizing two profiles
separately says nothing about their compatibility or a common extension.  It removes a coding
obstacle, not the mixed-grade amalgamation problem.  Also recorded: faithful transformation
cannot reverse two same-grade sources (`TransformsTo.same_grade_order`), a same-grade form of the
fixed-row order law of `Knight/CoupledGradeTwoRequest.lean`.

**Decoder transport** (after the reviewer's decoder-closure scout,
`vc-decoder-normalization/DecoderNormalizationScout.lean`, 2026-09-08; ported with attribution).
The canonical decoder reflects bottom for *every* inventory (`canonicalDecoder_reflects_bottom`:
every nonbottom branch returns an ordinal or `⊤`), so the same composition argument gives
closure of respect under every bottom-reflecting `K`-step shifter
(`RespectsSemanticsBelow.map_bottom_reflecting`), in particular under decoding
(`RespectsSemanticsBelow.decoded`), with the semantic rows unchanged.  With zero in the inventory
and the labelling's ordinal values tracked, respect of a labelling is *equivalent* to respect of
its canonical encoding (`respects_canonical_iff`), and a respecting lift of jointly encoded
inputs decodes to a respecting lift with literal protected labels and the original capped
agreement (`decode_relative_lift`).  This upgrades one-way compression to transport of solutions
over one shared codebook; it builds no section, controller family, or extension domain, and
faces encoded with unrelated codebooks are not covered.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-- A normalized witness may be followed by a normalized, bottom-reflecting
witness at a larger grade. Bottom reflection is used only above the inner grade. -/
theorem Witness.comp_of_bottom_reflecting
    {m K : ℕ} {τ ν : ExtOrd → ExtOrd}
    (hτ : Witness (gTop m) τ) (hν : Witness (gTop K) ν)
    (hmK : m ≤ K) (hbot : ∀ x, ν x = ⊥ → x = ⊥) :
    Witness (gTop m) (ν ∘ τ) where
  anti := hτ.anti
  vis := hτ.vis
  bot := by simp only [Function.comp_apply, hτ.bot, hν.bot]
  mono := hν.mono.comp hτ.mono
  clause5 := by
    intro x k hact i hi
    change ν (τ (extVisibilityReplace x k i)) =
      extVisibilityReplace (ν (τ x)) k i
    by_cases hk : k ≤ m
    · rw [hτ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi,
        hν.clause5 (τ x) k (by rw [gTop_of_le (hk.trans hmK)]; exact le_top) i hi]
    · have hz : ν (τ x) = ⊥ := by
        apply le_bot_iff.mp
        simpa only [Function.comp_apply, gTop_of_gt (not_le.mp hk)] using hact
      have ht : τ x = ⊥ := hbot _ hz
      rw [hτ.clause5 x k (by rw [ht]; exact bot_le) i hi,
        ht, extVisibilityReplace_bot, hν.bot, extVisibilityReplace_bot]

/-- The two existing names for the normalized suppressor have the same definition. -/
theorem Transform.IsStepShifter.normalizedWitness {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hν : IsStepShifter K ν) : Witness (gTop K) ν where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := hν.map_bot
  mono := hν.mono
  clause5 := by
    intro x k hact i hi
    exact hν.clause5 x k hact i hi

/-- Adding ordinal zero to the finite inventory removes every nonbottom point
from the canonical normalizer's bottom fibre. -/
theorem canonicalNormalizer_reflects_bottom_of_zero_mem
    {S : Finset Ordinal.{0}} {K : ℕ} (h0 : (0 : Ordinal.{0}) ∈ S)
    (x : ExtOrd) (hx : canonicalNormalizer S K x = ⊥) : x = ⊥ := by
  classical
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · rfl
  · rw [canonicalNormalizer_top] at hx
    exact False.elim (ofOrd_ne_bot _ hx)
  · have hfp : finitePart (0 : Ordinal.{0}) = 0 := by
      simpa only [Nat.cast_zero] using finitePart_natCast 0
    have hlim : limitPart (0 : Ordinal.{0}) = 0 := by
      simpa only [Nat.cast_zero] using limitPart_natCast 0
    have hitem : (0 : Ordinal.{0}) ∈ items S K := by
      simpa only [hlim] using
        (limitPart_mem_items (K := K) h0 (by rw [hfp]; exact Nat.zero_le K))
    have hpos : 0 < rank S K ξ := rank_pos_of_item hitem (zero_le (a := ξ))
    have hzero : rank S K ξ = 0 := (canonicalNormalizer_eq_bot_iff.mp hx).1
    exact False.elim ((Nat.ne_of_gt hpos) hzero)

/-- Transport one actual controller locality, after normalizing its witness.
The semantic source row is unchanged. -/
theorem map_capped_locality_of_bottom_reflecting
    {X : Type*} {grade : X → ℕ} {E p : X → ExtOrd} {c : X}
    {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hmax : ∀ d, grade d ≤ grade c) (hcK : grade c ≤ K)
    (hvis : SelfVis (grade c) (p c))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c)))
    (hν : Witness (gTop K) ν) (hbot : ∀ x, ν x = ⊥ → x = ⊥) :
    TransformsTo grade E (fun d => min (ν (p d)) (ν (p c))) := by
  obtain ⟨τ, hτ, _, hread⟩ := exists_bounded_exact_capped_witness hmax hvis hloc
  apply (hτ.comp_of_bottom_reflecting hν hcK hbot).transformsTo
  intro d
  simp only [Function.comp_apply, gTop_of_le (hmax d), min_top_right]
  rw [hread d, hν.mono.map_min]

/-- **Respect is closed under every bottom-reflecting `K`-step shifter**, with the semantic rows
unchanged (after the reviewer's decoder scout). -/
theorem RespectsSemanticsBelow.map_bottom_reflecting
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    {K : ℕ} {ν : ExtOrd → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (hν : IsStepShifter K ν) (hbot : ∀ x, ν x = ⊥ → x = ⊥) :
    RespectsSemanticsBelow sem BJ (fun d => ν (r d)) where
  orderly d := (hν.selfVis (r d) (D.grade d.1) (hK d) (hr.orderly d).symm).symm
  locality Sig := by
    let c : D.below (D.cell Sig.1) := ⟨Sig.1, GradedLe.refl _⟩
    let p : D.below (D.cell Sig.1) → ExtOrd :=
      fun d => r (CellScheme.below.incl Sig d)
    have hmax : ∀ d : D.below (D.cell Sig.1), D.grade d.1 ≤ D.grade c.1 :=
      fun d => d.2.2
    have hcvis : SelfVis (D.grade c.1) (p c) := (hr.orderly Sig).symm
    have hloc : TransformsTo (fun d : D.below (D.cell Sig.1) => D.grade d.1)
        (sem.E Sig.1) (fun d => min (p d) (p c)) := hr.locality Sig
    exact map_capped_locality_of_bottom_reflecting hmax (hK Sig) hcvis hloc
      hν.normalizedWitness hbot
  availability Sig Xi₀ hscope hgrade := by
    obtain ⟨Xi, hcell, hle⟩ := hr.availability Sig Xi₀ hscope hgrade
    exact ⟨Xi, hcell, hν.mono hle⟩

/-- Respecting labellings are closed under the existing canonical normalizer
when zero is included in its inventory. This is a restricted NC theorem, not
an assertion of the repository's universally quantified NormalizationClosure. -/
theorem RespectsSemanticsBelow.canonical_of_zero_mem
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    {K : ℕ} {S : Finset Ordinal.{0}}
    (hr : RespectsSemanticsBelow sem BJ r)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (h0 : (0 : Ordinal.{0}) ∈ S) :
    RespectsSemanticsBelow sem BJ (fun d => canonicalNormalizer S K (r d)) :=
  hr.map_bottom_reflecting hK isStepShifter_canonicalNormalizer
    (canonicalNormalizer_reflects_bottom_of_zero_mem h0)

/-- The existential normalization needed for a finite inventory costs at most
one extra ordinal item. Existing coding and decoder results apply unchanged. -/
theorem RespectsSemanticsBelow.canonical_insert_zero
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    {K : ℕ} (S : Finset Ordinal.{0})
    (hr : RespectsSemanticsBelow sem BJ r)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) :
    RespectsSemanticsBelow sem BJ (fun d => canonicalNormalizer (insert 0 S) K (r d)) := by
  classical
  exact hr.canonical_of_zero_mem hK (Finset.mem_insert_self _ _)

/-- Faithful transformation cannot reverse two sources of the same grade.
This needs no composition or normalization theorem. -/
theorem TransformsTo.same_grade_order
    {X : Type*} {grade : X → ℕ} {E p : X → ExtOrd}
    (h : TransformsTo grade E p) {u v : X}
    (hg : grade u = grade v) (huv : E u ≤ E v) : p u ≤ p v := by
  obtain ⟨g, σ, _, _, _, hmono, _, hread⟩ := h
  rw [hread u, hread v, hg]
  exact min_le_min (hmono huv) le_rfl

/-- If a controller's source orders u before v, but the prescribed labels reverse
that order, its value cannot exceed the smaller prescribed label. -/
theorem no_high_cap_of_same_grade_reversal
    {X : Type*} {grade : X → ℕ} {E p : X → ExtOrd} {c : ExtOrd}
    (h : TransformsTo grade E (fun d => min (p d) c)) {u v : X}
    (hg : grade u = grade v) (huv : E u ≤ E v)
    (hrev : p v < p u) (hc : p v < c) : False := by
  have hle := TransformsTo.same_grade_order h hg huv
  rw [min_eq_left hc.le] at hle
  exact (not_le_of_gt (lt_min hrev hc)) hle

/-! ## The finite cover of a fixed finite lower domain -/

section FiniteCover

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

open Classical in
/-- The ordinal carried by a label (`0` at the endpoints). -/
noncomputable def ordOf (x : ExtOrd) : Ordinal.{0} :=
  if h : ∃ s : Ordinal.{0}, x = ofOrd s then h.choose else 0

theorem ordOf_ofOrd (s : Ordinal.{0}) : ordOf (ofOrd s) = s := by
  have h : ∃ t : Ordinal.{0}, ofOrd s = ofOrd t := ⟨s, rfl⟩
  unfold ordOf
  rw [dite_eq_left h]
  exact (ofOrd_inj.mp h.choose_spec).symm

/-- **Every respecting labelling of a finite lower domain has a respecting representative in one
uniformly bounded finite coded inventory, decoding exactly to it.**  With at most `m` cells and
grades at most `K`, the inventory is `codedAlphabet (m + 1) K`: the labelling's ordinal values
plus zero cost at most `m + 1` items. -/
theorem RespectsSemanticsBelow.exists_coded_representative {sem : Semantics D}
    {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd} {K m : ℕ}
    (hr : RespectsSemanticsBelow sem BJ r) (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (hm : Nat.card (D.below BJ) ≤ m) :
    ∃ (S : Finset Ordinal.{0}) (r' : D.below BJ → ExtOrd),
      RespectsSemanticsBelow sem BJ r' ∧ S.card ≤ m + 1 ∧
      (∀ d, r' d ∈ ExtOrd.codedAlphabet (m + 1) K) ∧
      (∀ d, canonicalDecoder S K (r' d) = r d) := by
  have hfin : Fintype (D.below BJ) := Fintype.ofFinite _
  obtain ⟨S₀, hS₀⟩ : ∃ S₀ : Finset Ordinal.{0},
      S₀ = (Finset.univ : Finset (D.below BJ)).image fun d => ordOf (r d) := ⟨_, rfl⟩
  have hS₀card : S₀.card ≤ m := by
    refine le_trans ?_ hm
    rw [hS₀, Nat.card_eq_fintype_card, ← Finset.card_univ]
    exact Finset.card_image_le
  have hcard : (insert (0 : Ordinal.{0}) S₀).card ≤ m + 1 :=
    (Finset.card_insert_le _ _).trans (Nat.succ_le_succ hS₀card)
  refine ⟨insert 0 S₀, fun d => canonicalNormalizer (insert 0 S₀) K (r d),
    hr.canonical_insert_zero S₀ hK, hcard, fun d => canonicalNormalizer_mem_codedAlphabet hcard _,
    fun d => ?_⟩
  refine canonicalDecoder_canonicalNormalizer ?_
  rcases ExtOrd.cases (r d) with h | h | ⟨s, hs⟩
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · refine Or.inr (Or.inr ⟨s, Finset.mem_insert_of_mem ?_, hs⟩)
    rw [hS₀, Finset.mem_image]
    exact ⟨d, Finset.mem_univ _, by rw [hs, ordOf_ofOrd]⟩

end FiniteCover

/-! ## Decoder transport (after the reviewer's decoder scout) -/

section DecoderTransport

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- The canonical decoder reflects bottom for every inventory: each nonbottom branch returns an
ordinal or `⊤`. -/
theorem canonicalDecoder_reflects_bottom
    {S : Finset Ordinal.{0}} {K : ℕ} (x : ExtOrd)
    (hx : canonicalDecoder S K x = ⊥) : x = ⊥ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · rfl
  · exact False.elim (top_ne_bot hx)
  · exfalso
    by_cases hy : ξ < Ordinal.omega0 * (items S K).card
    · by_cases h0 : finitePart (blockItem S K ξ) = 0
      · rw [canonicalDecoder_interval hy h0] at hx
        exact ofOrd_ne_bot _ hx
      · by_cases hfp : finitePart ξ ≤ K
        · rw [canonicalDecoder_singLow hy h0 hfp] at hx
          exact ofOrd_ne_bot _ hx
        · rw [canonicalDecoder_singHigh hy h0 hfp] at hx
          exact ofOrd_ne_bot _ hx
    · rw [canonicalDecoder_topRegion hy] at hx
      exact top_ne_bot hx

/-- **Decoding preserves respect**, for every inventory, with the semantic rows unchanged. -/
theorem RespectsSemanticsBelow.decoded
    {sem : Semantics D} {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    {K : ℕ} (S : Finset Ordinal.{0})
    (hr : RespectsSemanticsBelow sem BJ r)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) :
    RespectsSemanticsBelow sem BJ (fun d => canonicalDecoder S K (r d)) :=
  hr.map_bottom_reflecting hK isStepShifter_canonicalDecoder canonicalDecoder_reflects_bottom

/-- **Normalization preserves and reflects respect** when zero is in the inventory and the
inventory tracks the labelling's ordinal values. -/
theorem respects_canonical_iff
    {sem : Semantics D} {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    {K : ℕ} {S : Finset Ordinal.{0}}
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (h0 : (0 : Ordinal.{0}) ∈ S)
    (hS : ∀ (d : D.below BJ) (s : Ordinal.{0}), r d = ofOrd s → s ∈ S) :
    RespectsSemanticsBelow sem BJ (fun d => canonicalNormalizer S K (r d)) ↔
      RespectsSemanticsBelow sem BJ r := by
  constructor
  · intro h
    have hd := h.decoded S hK
    have heq : (fun d => canonicalDecoder S K (canonicalNormalizer S K (r d))) = r := by
      funext d
      refine canonicalDecoder_canonicalNormalizer ?_
      rcases ExtOrd.cases (r d) with h | h | ⟨t, h⟩
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr ⟨t, hS d t h, h⟩)
    rwa [heq] at hd
  · intro h
    exact h.canonical_of_zero_mem hK h0

/-- **Decoding a relative lift.**  A respecting labelling `s` over the *encoded* inputs — literal
on the encoded protected labels `p` on `P`, agreeing with the encoded ambient `q` below the
encoded cap `γ` — decodes to a respecting labelling literal on `p` and agreeing with `q` below
`γ`, provided the one codebook `S` decodes `p` on `P`, `q`, and `γ` exactly (which
`canonicalDecoder_canonicalNormalizer` supplies once `S` tracks their ordinal values).  No
section existence is assumed and the output need not encode a known respecting labelling. -/
theorem decode_relative_lift
    {sem : Semantics D} {BJ : Finset ι × ℕ}
    {p q s : D.below BJ → ExtOrd} {P : Set (D.below BJ)}
    {K : ℕ} {S : Finset Ordinal.{0}} {γ : ExtOrd}
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    (hs : RespectsSemanticsBelow sem BJ s)
    (hp : ∀ d ∈ P, canonicalDecoder S K (canonicalNormalizer S K (p d)) = p d)
    (hq : ∀ d, canonicalDecoder S K (canonicalNormalizer S K (q d)) = q d)
    (hγ : canonicalDecoder S K (canonicalNormalizer S K γ) = γ)
    (hface : ∀ d ∈ P, s d = canonicalNormalizer S K (p d))
    (hag : ∀ d, min (s d) (canonicalNormalizer S K γ) =
      min (canonicalNormalizer S K (q d)) (canonicalNormalizer S K γ)) :
    ∃ r : D.below BJ → ExtOrd, RespectsSemanticsBelow sem BJ r ∧
      (∀ d ∈ P, r d = p d) ∧ (∀ d, min (r d) γ = min (q d) γ) := by
  refine ⟨fun d => canonicalDecoder S K (s d), hs.decoded S hK, ?_, ?_⟩
  · intro d hd
    change canonicalDecoder S K (s d) = p d
    rw [hface d hd, hp d hd]
  · intro d
    calc
      min (canonicalDecoder S K (s d)) γ =
          canonicalDecoder S K (min (s d) (canonicalNormalizer S K γ)) := by
            rw [canonicalDecoder_mono.map_min, hγ]
      _ = canonicalDecoder S K
          (min (canonicalNormalizer S K (q d)) (canonicalNormalizer S K γ)) :=
            congrArg (canonicalDecoder S K) (hag d)
      _ = min (q d) γ := by rw [canonicalDecoder_mono.map_min, hq d, hγ]

end DecoderTransport

end VaughtConjecture.Knight

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.GradeTwoCodedBountiful
section _Consolidated_010

/-! # The coded base obligation from ordinary base bountifulness

`CodedBountiful sem₀ I` (`Knight/GradeTwoAgreeingMember.lean`) asked the base for an
alphabet-valued lift under `max γ δ`.  This module derives it from **ordinary** bountifulness
of the base (`codedBountiful_of_isBountiful`), so that the coded member-extension argument rests
on `sem₀.IsBountiful` alone, with the tower's existing size hypotheses.

* **The alphabet retraction** `alphRetract I`: the identity on `alph 2 I`, sending every other
  label into the alphabet — a value in a block below `I` keeps its block and has its finite part
  cut at `3`; a value at or beyond block `I`, and `⊤`, go to the alphabet's top.  It is a
  bottom-reflecting `2`-step shifter (`isStepShifter_alphRetract`), so it preserves respect
  with the semantic rows unchanged (`RespectsSemanticsBelow.map_bottom_reflecting`), fixes the
  boundary (`alphRetract_eq_self_of_mem_alph`), and commutes with capping (monotone).  Index
  check: for positive `I`, `alph 2 I` is the coded alphabet at block bound `I - 1` and grade `2`.
* **Grade-sensitive capping** (`RespectsSemanticsBelow.gradeCap`): capping a respecting
  labelling at a grade-dependent, antitone family of caps self-visible at their grades preserves
  respect — at each controller the row is capped by the controller's own cap (the Cap Lemma
  `TransformsTo.cap`), the cells below carrying larger caps.  The caps used are the largest
  alphabet values self-visible at each grade below `max γ δ` (`roundDownVis`): a grade-one
  value invisible at grade two survives under the grade-one cap, so no visibility of `δ` is
  needed and the bound `F' ≤ max γ δ` holds as stated.
* **The base bridge** (`baseEquiv`, `RespectsBase.toBelow`, `RespectsBase.ofBelow`): respect of
  the base semantics on the base cells of grade `≤ 2` is respect of `E⟨A,2⟩`.
* **The derivation** (`codedBountiful_of_isBountiful`): the ordinary lift, retracted into the
  alphabet, then capped grade-sensitively.  Literal labels and cap agreement survive both steps
  because the prescribed labels, the ambient labels and the cap are alphabet values below the
  caps.
* **Specialization to the cutoff-correct family** (`cutoffCorrect_congr_of_scope`,
  `lift_of_coded_input_cutoff`): when the prescribed scope contains the three reference cells,
  the family predicate depends only on the cells under it, so the lift by controller change for
  coded inputs holds over any bountiful base — ordinary base bountifulness is the substantive
  inductive hypothesis.  Faces missing a reference cell and arbitrary ambient labellings are not
  addressed, and tower bountifulness is not claimed.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd

/-! ## The alphabet retraction -/

section Retract

variable (I : ℕ)

/-- The top of the alphabet `alph 2 I`: `ω·(I-1) + 3`. -/
noncomputable def alphTop : ExtOrd :=
  ofOrd (Ordinal.omega0 * ((I - 1 : ℕ) : Ordinal) + ((3 : ℕ) : Ordinal))

/-- **The alphabet retraction**: the identity on `alph 2 I`; a value in a block below `I` keeps
its block with finite part cut at `3`; every other value goes to the top of the alphabet. -/
noncomputable def alphRetract : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => alphTop I
  | some (some v) =>
      if blockIdx v < (I : Ordinal) then
        ofOrd (limitPart v + ((min (finitePart v) 3 : ℕ) : Ordinal))
      else alphTop I

theorem alphRetract_bot : alphRetract I ⊥ = ⊥ := rfl
theorem alphRetract_top : alphRetract I ⊤ = alphTop I := rfl
theorem alphRetract_ofOrd (v : Ordinal.{0}) :
    alphRetract I (ofOrd v) =
      if blockIdx v < (I : Ordinal) then
        ofOrd (limitPart v + ((min (finitePart v) 3 : ℕ) : Ordinal))
      else alphTop I := rfl

variable {I}

theorem alphTop_mem_alph (hI : 0 < I) : alphTop I ∈ alph 2 I :=
  mem_alph_iff.mpr (Or.inr ⟨I - 1, 3, by omega, by omega, rfl⟩)

theorem alphTop_selfVis (k : ℕ) (hk : k ≤ 3) : SelfVis k (alphTop I) := by
  unfold alphTop
  rw [selfVis_ofOrd_iff, finitePart_mul_add]
  exact hk

theorem le_alphTop_of_mem_alph (hI : 0 < I) {x : ExtOrd} (hx : x ∈ alph 2 I) : x ≤ alphTop I := by
  rcases mem_alph_iff.mp hx with rfl | ⟨i, j, hi, hj, rfl⟩
  · exact bot_le
  · unfold alphTop
    rw [ofOrd_le_ofOrd]
    have h1 : (i : Ordinal) ≤ ((I - 1 : ℕ) : Ordinal) := by exact_mod_cast (by omega : i ≤ I - 1)
    have h2 : (j : Ordinal) ≤ ((3 : ℕ) : Ordinal) := by exact_mod_cast hj
    gcongr

/-- The block index of a block-start-plus-natural is the block index. -/
theorem blockIdx_limitPart_add_nat (ξ : Ordinal.{0}) (i : ℕ) :
    blockIdx (limitPart ξ + i) = blockIdx ξ := by
  rw [limitPart_eq_mul_blockIdx]
  unfold blockIdx
  rw [Ordinal.mul_add_div _ Ordinal.omega0_ne_zero,
    Ordinal.div_eq_zero_of_lt (Ordinal.natCast_lt_omega0 i), add_zero]

theorem alphRetract_mem_alph (hI : 0 < I) (x : ExtOrd) : alphRetract I x ∈ alph 2 I := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · rw [alphRetract_bot]; exact bot_mem_alph _ _
  · rw [alphRetract_top]; exact alphTop_mem_alph hI
  · rw [alphRetract_ofOrd]
    split_ifs with h
    · obtain ⟨t, ht⟩ : ∃ t : ℕ, blockIdx v = t :=
        Ordinal.lt_omega0.mp (h.trans (Ordinal.natCast_lt_omega0 I))
      have htI : t < I := by rw [ht] at h; exact_mod_cast h
      have hl : limitPart v = Ordinal.omega0 * (t : Ordinal) := by
        rw [limitPart_eq_mul_blockIdx, ht]
      rw [hl]
      exact mem_alph_iff.mpr (Or.inr ⟨t, min (finitePart v) 3, htI, by omega, rfl⟩)
    · exact alphTop_mem_alph hI

theorem alphRetract_eq_self_of_mem_alph {x : ExtOrd} (hx : x ∈ alph 2 I) : alphRetract I x = x := by
  rcases mem_alph_iff.mp hx with rfl | ⟨i, j, hi, hj, rfl⟩
  · rfl
  · rw [alphRetract_ofOrd, blockIdx_mul_add, limitPart_mul_add, finitePart_mul_add,
      min_eq_left hj, ite_eq_left_of_eq_true _ _ (eq_true (by exact_mod_cast hi))]

theorem alphRetract_ne_bot_of_ne_bot {x : ExtOrd} (hx : x ≠ ⊥) : alphRetract I x ≠ ⊥ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact absurd rfl hx
  · rw [alphRetract_top]; exact ofOrd_ne_bot _
  · rw [alphRetract_ofOrd]
    split_ifs
    · exact ofOrd_ne_bot _
    · exact ofOrd_ne_bot _

theorem alphRetract_bot_reflecting (x : ExtOrd) (h : alphRetract I x = ⊥) : x = ⊥ := by
  by_contra hx
  exact alphRetract_ne_bot_of_ne_bot hx h

/-- The retraction is monotone. -/
theorem alphRetract_mono (hI : 0 < I) : Monotone (alphRetract I) := by
  intro x y hxy
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · rw [alphRetract_bot]; exact bot_le
  · rw [top_le_iff.mp hxy]
  · rcases ExtOrd.cases y with rfl | rfl | ⟨w, rfl⟩
    · exact absurd hxy (not_ofOrd_le_bot v)
    · rw [alphRetract_top]; exact le_alphTop_of_mem_alph hI (alphRetract_mem_alph hI _)
    · have hvw : v ≤ w := ofOrd_le_ofOrd.mp hxy
      rw [alphRetract_ofOrd, alphRetract_ofOrd]
      split_ifs with hv hw hw
      · rw [ofOrd_le_ofOrd]
        rcases lt_or_eq_of_le (limitPart_mono hvw) with hlt | heq
        · have h3 : limitPart v + ((min (finitePart v) 3 : ℕ) : Ordinal) ≤
              limitPart v + ((3 : ℕ) : Ordinal) :=
            add_le_add_right (by exact_mod_cast min_le_right _ _) _
          exact h3.trans ((limitPart_add_nat_le_of_lt hlt 3).trans le_self_add)
        · rw [heq]
          exact add_le_add_right (by
            exact_mod_cast min_le_min_right 3
              (finitePart_le_of_le_of_limitPart_eq hvw heq)) _
      · have hmem := alphRetract_mem_alph hI (ofOrd v)
        rw [alphRetract_ofOrd, ite_eq_left_of_eq_true _ _ (eq_true hv)] at hmem
        exact le_alphTop_of_mem_alph hI hmem
      · exact absurd ((blockIdx_mono hvw).trans_lt hw) hv
      · exact le_rfl

theorem alphRetract_selfVis {x : ExtOrd} {k : ℕ} (hk : k ≤ 2) (hx : SelfVis k x) :
    SelfVis k (alphRetract I x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · rw [alphRetract_bot]; exact selfVis_bot k
  · rw [alphRetract_top]; exact alphTop_selfVis k (by omega)
  · rw [selfVis_ofOrd_iff] at hx
    rw [alphRetract_ofOrd]
    split_ifs
    · rw [selfVis_ofOrd_iff, finitePart_limitPart_add_nat]
      omega
    · exact alphTop_selfVis k (by omega)

/-- **The retraction is a bottom-reflecting `2`-step shifter.** -/
theorem isStepShifter_alphRetract (hI : 0 < I) : IsStepShifter 2 (alphRetract I) where
  map_bot := rfl
  mono := alphRetract_mono hI
  selfVis x k hk hx := alphRetract_selfVis hk hx
  blockwise ξ := by
    by_cases h : blockIdx ξ < (I : Ordinal)
    · refine Or.inl ⟨limitPart ξ, finitePart_limitPart ξ, fun i hi => ?_⟩
      rw [alphRetract_ofOrd, blockIdx_limitPart_add_nat, limitPart_limitPart_add_nat,
        finitePart_limitPart_add_nat, min_eq_left (by omega : i ≤ 3),
        ite_eq_left_of_eq_true _ _ (eq_true h)]
    · refine Or.inr ⟨alphTop I, alphTop_selfVis 2 (by omega), fun i _ => ?_⟩
      rw [alphRetract_ofOrd, blockIdx_limitPart_add_nat, ite_eq_right_of_eq_false _ _ (eq_false h)]
  bot_blocks ξ ζ _ h := absurd h (alphRetract_ne_bot_of_ne_bot (ofOrd_ne_bot ξ))

end Retract

/-! ## Grade-sensitive rounding and capping -/

section GradeCap

/-- The largest alphabet value self-visible at grade `k` below `x` (`⊥` at worst): rounding in
`alph 2 I`, with the visibility threshold `k` decoupled from the alphabet grade. -/
noncomputable def roundDownVis (k I : ℕ) (x : ExtOrd) : ExtOrd :=
  ((alph 2 I).filter fun a => SelfVis k a ∧ a ≤ x).max'
    ⟨⊥, Finset.mem_filter.mpr ⟨bot_mem_alph 2 I, selfVis_bot k, bot_le⟩⟩

theorem roundDownVis_spec (k I : ℕ) (x : ExtOrd) :
    roundDownVis k I x ∈ alph 2 I ∧ SelfVis k (roundDownVis k I x) ∧ roundDownVis k I x ≤ x := by
  have h := Finset.max'_mem ((alph 2 I).filter fun a => SelfVis k a ∧ a ≤ x)
    ⟨⊥, Finset.mem_filter.mpr ⟨bot_mem_alph 2 I, selfVis_bot k, bot_le⟩⟩
  rw [Finset.mem_filter] at h
  exact ⟨h.1, h.2.1, h.2.2⟩

theorem roundDownVis_mem (k I : ℕ) (x : ExtOrd) : roundDownVis k I x ∈ alph 2 I :=
  (roundDownVis_spec k I x).1

theorem roundDownVis_selfVis (k I : ℕ) (x : ExtOrd) : SelfVis k (roundDownVis k I x) :=
  (roundDownVis_spec k I x).2.1

theorem roundDownVis_le (k I : ℕ) (x : ExtOrd) : roundDownVis k I x ≤ x :=
  (roundDownVis_spec k I x).2.2

theorem le_roundDownVis {k I : ℕ} {a x : ExtOrd} (ha : a ∈ alph 2 I) (hs : SelfVis k a)
    (hax : a ≤ x) : a ≤ roundDownVis k I x :=
  Finset.le_max' _ _ (Finset.mem_filter.mpr ⟨ha, hs, hax⟩)

/-- Rounding is antitone in the visibility threshold. -/
theorem roundDownVis_anti {k k' I : ℕ} (hkk' : k ≤ k') (x : ExtOrd) :
    roundDownVis k' I x ≤ roundDownVis k I x :=
  le_roundDownVis (roundDownVis_mem k' I x) (SelfVis.mono (roundDownVis_selfVis k' I x) hkk')
    (roundDownVis_le k' I x)

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- **Grade-sensitive capping preserves respect**: capping a respecting labelling at an
antitone family of caps self-visible at their grades respects again — at each controller the row
is capped by the controller's own cap (the Cap Lemma), the cells below carrying larger caps. -/
theorem RespectsSemanticsBelow.gradeCap {sem : Semantics D} {BJ : Finset ι × ℕ}
    {r : D.below BJ → ExtOrd} (h : RespectsSemanticsBelow sem BJ r) (g : ℕ → ExtOrd)
    (hanti : ∀ k k', k ≤ k' → g k' ≤ g k) (hvis : ∀ k, k ≤ BJ.2 → SelfVis k (g k)) :
    RespectsSemanticsBelow sem BJ (fun d => min (r d) (g (D.grade d.1))) where
  orderly d := (selfVis_min (h.orderly d).symm (hvis _ d.2.2)).symm
  locality Sig := by
    have key : TransformsTo (fun d : D.below (D.cell Sig.1) => D.grade d.1) (sem.E Sig.1)
        (fun d => min (min (r (CellScheme.below.incl Sig d)) (r Sig)) (g (D.grade Sig.1))) :=
      (h.locality Sig).cap (fun d => d.2.2) (hvis _ Sig.2.2)
    have heq : (fun d : D.below (D.cell Sig.1) =>
        min (min (r (CellScheme.below.incl Sig d)) (g (D.grade (CellScheme.below.incl Sig d).1)))
          (min (r Sig) (g (D.grade Sig.1)))) =
        fun d => min (min (r (CellScheme.below.incl Sig d)) (r Sig)) (g (D.grade Sig.1)) := by
      funext d
      have hgd : g (D.grade Sig.1) ≤ g (D.grade (CellScheme.below.incl Sig d).1) :=
        hanti _ _ d.2.2
      rw [min_min_min_comm, min_eq_right hgd]
    rw [heq]
    exact key
  availability Sig Xi₀ hscope hgrade := by
    obtain ⟨Xi, hcell, hle⟩ := h.availability Sig Xi₀ hscope hgrade
    refine ⟨Xi, hcell, ?_⟩
    have hg : D.grade Xi.1 = D.grade Sig.1 := by
      change (D.cell Xi.1).2 = (D.cell Sig.1).2
      rw [hcell]
      exact hgrade.symm
    rw [hg]
    exact min_le_min hle le_rfl

end GradeCap

/-! ## The base bridge -/

section Bridge

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A} {sem₀ : Semantics D₀}

/-- The base cells of grade `≤ 2` are the lower set of the full index at grade two. -/
def baseEquiv : BaseCells D₀ 2 ≃ D₀.below (A, 2) where
  toFun d := ⟨d.1, ⟨D₀.isPlan.subset_of_mem (D₀.scope_mem_plan d.1), d.2⟩⟩
  invFun d := ⟨d.1, d.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

theorem baseEquiv_val (d : BaseCells D₀ 2) : (baseEquiv (D₀ := D₀) d).1 = d.1 := rfl

/-- Respect of the base semantics on the base cells is respect of `E⟨A,2⟩`. -/
theorem RespectsBase.toBelow {F : BaseCells D₀ 2 → ExtOrd} (h : RespectsBase sem₀ 2 F) :
    RespectsSemanticsBelow sem₀ (A, 2) (fun d => F ⟨d.1, d.2.2⟩) where
  orderly d := (h.orderly ⟨d.1, d.2.2⟩).symm
  locality Sig := h.locality ⟨Sig.1, Sig.2.2⟩
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hXi, hle⟩ := h.availability ⟨Sig.1, Sig.2.2⟩ ⟨Xi₀.1, Xi₀.2.2⟩ hs hg
    exact ⟨⟨Xi.1, ⟨D₀.isPlan.subset_of_mem (D₀.scope_mem_plan Xi.1), Xi.2⟩⟩, hXi, hle⟩

/-- Respect of `E⟨A,2⟩` is respect of the base semantics on the base cells. -/
theorem RespectsBase.ofBelow {r : D₀.below (A, 2) → ExtOrd}
    (h : RespectsSemanticsBelow sem₀ (A, 2) r) :
    RespectsBase sem₀ 2 (fun d => r (baseEquiv d)) where
  orderly d := (h.orderly (baseEquiv d)).symm
  locality y := h.locality (baseEquiv y)
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hXi, hle⟩ := h.availability (baseEquiv Sig) (baseEquiv Xi₀) hs hg
    exact ⟨⟨Xi.1, Xi.2.2⟩, hXi, hle⟩

end Bridge

/-! ## The derivation -/

section Derivation

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A} {sem₀ : Semantics D₀}
  {I : ℕ}

theorem min_mem_alph {l : ℕ} {a b : ExtOrd} (ha : a ∈ alph l I) (hb : b ∈ alph l I) :
    min a b ∈ alph l I := by
  rcases le_total a b with h | h
  · rw [min_eq_left h]; exact ha
  · rw [min_eq_right h]; exact hb

/-- **The coded base obligation follows from ordinary base bountifulness**: the ordinary lift,
retracted into the alphabet and capped grade-sensitively below `max γ δ`. -/
theorem codedBountiful_of_isBountiful (hB : sem₀.IsBountiful)
    (hA2 : (A, 2) ∈ Plan.gradedPlan D₀.plan) (hI : 0 < I) : CodedBountiful sem₀ I := by
  intro C hC hCA F G γ δ hF hFr hFγ hG hGr hGδ hγm hγv hag
  have h := gradedLe_full_two (D₀ := D₀) hC
  obtain ⟨q', hq', hcap, hres⟩ := hB (C, 2) (A, 2) hC hA2 h (fun e => hCA (congrArg Prod.fst e))
    (fun d => G ⟨d.1, d.2.2⟩) (fun d => F ⟨d.1, d.2.2⟩) γ (hGr.toBelow.mono h) hFr.toBelow hγv
    (fun d => (hag ⟨d.1, d.2.2⟩ d.2.1).symm)
  have hr₁ : RespectsSemanticsBelow sem₀ (A, 2) (fun d => alphRetract I (q' d)) :=
    hq'.map_bottom_reflecting (fun d => d.2.2) (isStepShifter_alphRetract hI)
      (alphRetract_bot_reflecting (I := I))
  have hr₂ := hr₁.gradeCap (fun k => roundDownVis k I (max γ δ))
    (fun k k' hkk' => roundDownVis_anti hkk' _) (fun k _ => roundDownVis_selfVis k I _)
  refine ⟨fun d => min (alphRetract I (q' (baseEquiv d)))
    (roundDownVis (D₀.grade (baseEquiv d).1) I (max γ δ)), ?_, RespectsBase.ofBelow hr₂, ?_, ?_,
    ?_⟩
  · exact fun d => min_mem_alph (alphRetract_mem_alph hI _) (roundDownVis_mem _ _ _)
  · exact fun d => (min_le_right _ _).trans (roundDownVis_le _ _ _)
  · intro d
    have hγg : γ ≤ roundDownVis (D₀.grade (baseEquiv d).1) I (max γ δ) :=
      le_roundDownVis hγm (SelfVis.mono hγv d.2) (le_max_left _ _)
    calc min (min (alphRetract I (q' (baseEquiv d)))
          (roundDownVis (D₀.grade (baseEquiv d).1) I (max γ δ))) γ
        = min (alphRetract I (q' (baseEquiv d))) γ := by rw [min_assoc, min_eq_right hγg]
      _ = alphRetract I (min (q' (baseEquiv d)) γ) := by
          rw [(alphRetract_mono hI).map_min, alphRetract_eq_self_of_mem_alph hγm]
      _ = alphRetract I (min (F d) γ) := by
          rw [hcap (baseEquiv d)]
          rfl
      _ = min (F d) γ := by
          rw [(alphRetract_mono hI).map_min, alphRetract_eq_self_of_mem_alph (hF d),
            alphRetract_eq_self_of_mem_alph hγm]
  · intro d hd
    have hq : q' (baseEquiv d) = G d := hres ⟨d.1, ⟨hd, d.2⟩⟩
    change min (alphRetract I (q' (baseEquiv d)))
      (roundDownVis (D₀.grade (baseEquiv d).1) I (max γ δ)) = G d
    rw [hq, alphRetract_eq_self_of_mem_alph (hG d)]
    exact min_eq_left (le_roundDownVis (hG d) (hGr.orderly d) ((hGδ d).trans (le_max_right _ _)))

end Derivation

/-! ## Specialization to the cutoff-correct family -/

section Cutoff

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}

/-- When the prescribed scope contains the three reference cells, cutoff-correctness depends only
on the labels under it. -/
theorem cutoffCorrect_congr_of_scope (c ρ q : Cell D₀) (hc : D₀.grade c ≤ 2)
    (hρ : D₀.grade ρ ≤ 2) (hq : D₀.grade q ≤ 2) {C : Finset ι} (hcC : D₀.scope c ⊆ C)
    (hρC : D₀.scope ρ ⊆ C) (hqC : D₀.scope q ⊆ C) (F F' : BaseCells D₀ 2 → ExtOrd)
    (h : ∀ d : BaseCells D₀ 2, D₀.scope d.1 ⊆ C → F d = F' d)
    (hF : CutoffCorrect c ρ q hc hρ hq F) : CutoffCorrect c ρ q hc hρ hq F' := by
  unfold CutoffCorrect at hF ⊢
  rw [← h ⟨ρ, hρ⟩ hρC, ← h ⟨c, hc⟩ hcC, ← h ⟨q, hq⟩ hqC]
  exact hF

variable (sem₀ : Semantics D₀) (I M : ℕ) (c ρ q : Cell D₀) (hc : D₀.grade c = 2)
  (hρ : D₀.grade ρ ≤ 2) (hq : D₀.grade q ≤ 2)
  (hAk : ∀ k, 1 ≤ k → k ≤ M + 2 → (A, k) ∈ Plan.gradedPlan D₀.plan)
  (hI : Fintype.card (Cell D₀) + 2 ≤ I) (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A)

include sem₀ I M c ρ q hc hρ hq hAk hI hproper

/-- The tower's lower sets, over the cutoff-correct family. -/
local notation "Tbelow" =>
  CellScheme.below (tower sem₀ I M (CutoffCorrect c ρ q hc.le hρ hq) hAk)
/-- The member row of a cutoff-correct member. -/
local notation "MROW" =>
  memberRow sem₀ I M (CutoffCorrect c ρ q hc.le hρ hq) hAk hI hproper

/-- **The lift for coded inputs over a bountiful base, on the cutoff-correct family.**  With the
prescribed scope containing the three reference cells, ordinary bountifulness of the base gives,
for an ambient the row of a correct member `m` at its cap and a prescribed input the row of a
correct member `mp` restricted to `D⟨C,2⟩` agreeing under `m.γ`, a lift by controller change
agreeing with the ambient on the full decoded vector under its cap. -/
theorem lift_of_coded_input_cutoff (hB : sem₀.IsBountiful) (C : Finset ι)
    (hC : (C, 2) ∈ Plan.gradedPlan D₀.plan) (hCA : C ≠ A) (hcC : D₀.scope c ⊆ C)
    (hρC : D₀.scope ρ ⊆ C) (hqC : D₀.scope q ⊆ C)
    (m mp : Member sem₀ I 2 (CutoffCorrect c ρ q hc.le hρ hq))
    (hagree : ∀ d : BaseCells D₀ 2, D₀.scope d.1 ⊆ C → min (mp.F d) m.γ = min (m.F d) m.γ) :
    ∃ q' : Tbelow (A, 2) → ExtOrd,
      RespectsSemanticsBelow
        (towerSem sem₀ I M (CutoffCorrect c ρ q hc.le hρ hq) hAk hI hproper) (A, 2) q' ∧
      (∀ d, min (q' d) m.γ = min (MROW m d) m.γ) ∧
      ∀ d : Tbelow (C, 2), q' (CellScheme.below.mono (gradedLe_full_two hC) d) =
        MROW mp (CellScheme.below.mono (gradedLe_full_two hC) d) :=
  lift_of_coded_input' sem₀ I M (CutoffCorrect c ρ q hc.le hρ hq) hAk hI hproper
    (codedBountiful_of_isBountiful hB (hAk 2 (by omega) (by omega)) (by omega)) C hC hCA m mp
    hagree (cutoffCorrect_congr_of_scope c ρ q hc.le hρ hq hcC hρC hqC)

end Cutoff

end VaughtConjecture.Knight

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.PullbackSemantics
section _Consolidated_011

/-! # Pullback semantics along a graded retraction, with mute cells

A scheme `D'` whose cells retract onto the cells of a scheme `D` carrying a semantics `sem`:
`ret : Cell D' → Cell D` preserves grades and scope inclusions on the non-mute cells.  The
**pullback semantics** (`Semantics.pullback`) gives a non-mute cell `x` the row of `ret x` read
through `ret`, and a mute cell the row `⊥`.

* It is **coded** when `sem` is, and **consistent** when `sem` is, provided mute cells never lie
  below non-mute cells and `ret` has **sections over graded indices**: for every non-mute cell `Xi₀`
  and old cell `Xi'` of the graded index of `ret Xi₀`, some cell of the graded index of `Xi₀`
  retracts to `Xi'` (availability witnesses lift; `Semantics.pullback_isConsistent`).
* **Respect transports** both ways along a bijective retraction of lower sets
  (`RespectsSemanticsBelow.of_pullback`, `RespectsSemanticsBelow.pullback`), and the pullback of a
  respecting labelling along a retraction with sections respects (`pullback_of_sect`).
* **Bountifulness transports** along bijective retractions of both lower sets
  (`bountiful_pullback_of_bij`).
* **Controller probes** (`RespectsSemanticsBelow.eq_of_controller_probes`): two cells of the same
  grade at which every full-scope controller of that grade reads the same value carry the same
  label under every respecting labelling.  For a pullback along a retraction this gives
  **uniqueness of extension over a fixed old labelling**: respecting labellings factor through the
  retraction (`Knight/FourPointDuplication.lean`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

section Pullback

variable {ι ι' : Type*} [DecidableEq ι] [DecidableEq ι'] {A : Finset ι} {A' : Finset ι'}
  {D : CellScheme A} {D' : CellScheme A'} (sem : Semantics D) (ret : Cell D' → Cell D)
  (mute : Cell D' → Prop) [DecidablePred mute]
  (hgrade : ∀ x, ¬ mute x → D'.grade x = D.grade (ret x))
  (hscope : ∀ x y, ¬ mute x → ¬ mute y → D'.scope x ⊆ D'.scope y →
    D.scope (ret x) ⊆ D.scope (ret y))
  (hmute_below : ∀ x d, ¬ mute x → GradedLe (D'.cell d) (D'.cell x) → ¬ mute d)

omit [DecidablePred mute] in
include hgrade hscope hmute_below in
/-- The graded preorder is preserved by the retraction below a non-mute cell. -/
theorem gradedLe_ret {a b : Cell D'} (hb : ¬ mute b) (h : GradedLe (D'.cell a) (D'.cell b)) :
    GradedLe (D.cell (ret a)) (D.cell (ret b)) :=
  have ha : ¬ mute a := hmute_below b a hb h
  ⟨hscope a b ha hb h.1, by
    change D.grade (ret a) ≤ D.grade (ret b)
    rw [← hgrade a ha, ← hgrade b hb]; exact h.2⟩

/-- The lower set of a non-mute cell maps into the lower set of its retraction. -/
def retBelow {x : Cell D'} (hx : ¬ mute x) (d : D'.below (D'.cell x)) : D.below (D.cell (ret x)) :=
  ⟨ret d.1, gradedLe_ret ret mute hgrade hscope hmute_below hx d.2⟩

/-- **The pullback semantics.** -/
noncomputable def Semantics.pullback : Semantics D' where
  E x d := if hx : mute x then ⊥ else
    sem.E (ret x) (retBelow ret mute hgrade hscope hmute_below hx d)
  orderly x d := by
    change (if hx : mute x then ⊥ else
      sem.E (ret x) (retBelow ret mute hgrade hscope hmute_below hx d)) =
      extVisibilityReplace _ (D'.grade d.1) (D'.grade d.1)
    split_ifs with hx
    · exact (extVisibilityReplace_bot _ _).symm
    · rw [hgrade d.1 (hmute_below x d.1 hx d.2)]
      exact sem.orderly (ret x) (retBelow ret mute hgrade hscope hmute_below hx d)

variable {sem ret mute hgrade hscope hmute_below}

theorem Semantics.pullback_E_of_mute {x : Cell D'} (hx : mute x) (d : D'.below (D'.cell x)) :
    (sem.pullback ret mute hgrade hscope hmute_below).E x d = ⊥ := by
  change (if hx : mute x then ⊥ else _) = ⊥
  rw [dite_of_pos hx]

theorem Semantics.pullback_E_of_not_mute {x : Cell D'} (hx : ¬ mute x) (d : D'.below (D'.cell x)) :
    (sem.pullback ret mute hgrade hscope hmute_below).E x d =
      sem.E (ret x) (retBelow ret mute hgrade hscope hmute_below hx d) := by
  change (if hx : mute x then ⊥ else _) = _
  rw [dite_of_neg hx]

/-- Coding pulls back (the grade of the owner is preserved). -/
theorem Semantics.pullback_isCoded (h : sem.IsCoded) :
    (sem.pullback ret mute hgrade hscope hmute_below).IsCoded := by
  intro x d
  by_cases hx : mute x
  · rw [Semantics.pullback_E_of_mute hx]; exact Or.inl rfl
  · rw [Semantics.pullback_E_of_not_mute hx, hgrade x hx]; exact h (ret x) _

/-- **Consistency pulls back**: locality at a non-mute cell is the old locality reindexed along
the retraction of lower sets; availability lifts the old witness through a section. -/
theorem Semantics.pullback_isConsistent (hcons : sem.IsConsistent)
    (hsect : ∀ (Xi₀ : Cell D') (Xi' : Cell D), ¬ mute Xi₀ → D.cell Xi' = D.cell (ret Xi₀) →
      ∃ Xi : Cell D', D'.cell Xi = D'.cell Xi₀ ∧ ret Xi = Xi') :
    (sem.pullback ret mute hgrade hscope hmute_below).IsConsistent := by
  intro x
  by_cases hx : mute x
  · refine ⟨(sem.pullback ret mute hgrade hscope hmute_below).orderly x, ?_, ?_⟩
    · intro Sig
      refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
      funext d
      rw [Semantics.pullback_E_of_mute hx (CellScheme.below.incl Sig d),
        Semantics.pullback_E_of_mute hx Sig, min_self]
    · intro Sig Xi₀ _ _
      exact ⟨Xi₀, rfl, by rw [Semantics.pullback_E_of_mute hx, Semantics.pullback_E_of_mute hx]⟩
  · have hold := hcons (ret x)
    refine ⟨(sem.pullback ret mute hgrade hscope hmute_below).orderly x, ?_, ?_⟩
    · intro Sig
      have hSig : ¬ mute Sig.1 := hmute_below x Sig.1 hx Sig.2
      have key := (hold.locality (retBelow ret mute hgrade hscope hmute_below hx Sig)).reindex
        (retBelow ret mute hgrade hscope hmute_below hSig)
      refine transformsTo_congr ?_ ?_ ?_ key
      · funext d; exact (hgrade d.1 (hmute_below Sig.1 d.1 hSig d.2)).symm
      · funext d; exact (Semantics.pullback_E_of_not_mute hSig d).symm
      · funext d
        rw [Semantics.pullback_E_of_not_mute hx, Semantics.pullback_E_of_not_mute hx]
        rfl
    · intro Sig Xi₀ hs hg
      have hSig : ¬ mute Sig.1 := hmute_below x Sig.1 hx Sig.2
      have hXi₀ : ¬ mute Xi₀.1 := hmute_below x Xi₀.1 hx Xi₀.2
      obtain ⟨Xi', hcell, hle⟩ := hold.availability
        (retBelow ret mute hgrade hscope hmute_below hx Sig)
        (retBelow ret mute hgrade hscope hmute_below hx Xi₀) (hscope _ _ hSig hXi₀ hs)
        (by
          change D.grade (ret Sig.1) = D.grade (ret Xi₀.1)
          rw [← hgrade _ hSig, ← hgrade _ hXi₀]; exact hg)
      obtain ⟨Xi, hXi, hret⟩ := hsect Xi₀.1 Xi'.1 hXi₀ hcell
      set XiB : D'.below (D'.cell x) := ⟨Xi, by rw [hXi]; exact Xi₀.2⟩ with hXiB
      refine ⟨XiB, hXi, ?_⟩
      rw [Semantics.pullback_E_of_not_mute hx Sig, Semantics.pullback_E_of_not_mute hx XiB]
      have e : retBelow ret mute hgrade hscope hmute_below hx XiB = Xi' := Subtype.ext hret
      rw [e]
      exact hle

/-! ### Transport of respect and bountifulness along a bijective retraction of lower sets -/

theorem GradedLe.antisymm' {κ : Type*} {X Y : Finset κ × ℕ} (h₁ : GradedLe X Y)
    (h₂ : GradedLe Y X) :
    X = Y :=
  Prod.ext (Finset.Subset.antisymm h₁.1 h₂.1) (le_antisymm h₁.2 h₂.2)

section Transport

variable {BJ : Finset ι' × ℕ} {BJ' : Finset ι × ℕ}

theorem ret_symm_val (e : D'.below BJ ≃ D.below BJ') (he : ∀ a, (e a).1 = ret a.1)
    (d' : D.below BJ') : ret (e.symm d').1 = d'.1 := by
  rw [← he, Equiv.apply_symm_apply]

omit [DecidablePred mute] in
theorem grade_symm (hg : ∀ x, ¬ mute x → D'.grade x = D.grade (ret x))
    (hnm : ∀ a : D'.below BJ, ¬ mute a.1) (e : D'.below BJ ≃ D.below BJ')
    (he : ∀ a, (e a).1 = ret a.1) (d' : D.below BJ') : D'.grade (e.symm d').1 = D.grade d'.1 := by
  rw [hg _ (hnm _), ret_symm_val e he]

theorem gradedLe_symm_iff (e : D'.below BJ ≃ D.below BJ') (he : ∀ a, (e a).1 = ret a.1)
    (hle : ∀ a b : D'.below BJ, GradedLe (D'.cell a.1) (D'.cell b.1) ↔
      GradedLe (D.cell (ret a.1)) (D.cell (ret b.1))) (a' b' : D.below BJ') :
    GradedLe (D'.cell (e.symm a').1) (D'.cell (e.symm b').1) ↔
      GradedLe (D.cell a'.1) (D.cell b'.1) := by
  rw [hle, ret_symm_val e he, ret_symm_val e he]

/-- The inverse bijection on the lower set of a cell. -/
def belowInv (e : D'.below BJ ≃ D.below BJ') (he : ∀ a, (e a).1 = ret a.1)
    (hle : ∀ a b : D'.below BJ, GradedLe (D'.cell a.1) (D'.cell b.1) ↔
      GradedLe (D.cell (ret a.1)) (D.cell (ret b.1)))
    (Sig' : D.below BJ') (d' : D.below (D.cell Sig'.1)) : D'.below (D'.cell (e.symm Sig').1) :=
  ⟨(e.symm ⟨d'.1, d'.2.trans Sig'.2⟩).1, (gradedLe_symm_iff e he hle _ _).mpr d'.2⟩

/-- **Respect transports from the pullback to the old semantics** along a bijective retraction of
lower sets. -/
theorem RespectsSemanticsBelow.of_pullback (hnm : ∀ a : D'.below BJ, ¬ mute a.1)
    (e : D'.below BJ ≃ D.below BJ') (he : ∀ a, (e a).1 = ret a.1)
    (hle : ∀ a b : D'.below BJ, GradedLe (D'.cell a.1) (D'.cell b.1) ↔
      GradedLe (D.cell (ret a.1)) (D.cell (ret b.1)))
    {r : D'.below BJ → ExtOrd}
    (h : RespectsSemanticsBelow (sem.pullback ret mute hgrade hscope hmute_below) BJ r) :
    RespectsSemanticsBelow sem BJ' (r ∘ e.symm) where
  orderly d' := by
    have := h.orderly (e.symm d')
    dsimp only at this ⊢
    rw [grade_symm hgrade hnm e he] at this
    exact this
  locality Sig' := by
    have hSig : ¬ mute (e.symm Sig').1 := hnm _
    have key := (h.locality (e.symm Sig')).reindex (belowInv e he hle Sig')
    refine transformsTo_congr ?_ ?_ ?_ key
    · funext d'
      exact grade_symm hgrade hnm e he _
    · funext d'
      change (sem.pullback ret mute hgrade hscope hmute_below).E (e.symm Sig').1
        (belowInv e he hle Sig' d') = sem.E Sig'.1 d'
      rw [Semantics.pullback_E_of_not_mute hSig]
      exact sem.E_congr (ret_symm_val e he Sig') (ret_symm_val e he _)
    · funext d'
      rfl
  availability Sig' Xi₀' hs hg := by
    have hs' : D'.scope (e.symm Sig').1 ⊆ D'.scope (e.symm Xi₀').1 :=
      ((gradedLe_symm_iff e he hle _ _).mpr ⟨hs, hg.le⟩).1
    have hg' : D'.grade (e.symm Sig').1 = D'.grade (e.symm Xi₀').1 := by
      rw [grade_symm hgrade hnm e he, grade_symm hgrade hnm e he]; exact hg
    obtain ⟨Xi, hcell, hle'⟩ := h.availability (e.symm Sig') (e.symm Xi₀') hs' hg'
    refine ⟨e Xi, ?_, ?_⟩
    · have h1 : GradedLe (D'.cell Xi.1) (D'.cell (e.symm Xi₀').1) := hcell ▸ GradedLe.refl _
      have h2 : GradedLe (D'.cell (e.symm Xi₀').1) (D'.cell Xi.1) := hcell ▸ GradedLe.refl _
      have h1' := (hle _ _).mp h1
      have h2' := (hle _ _).mp h2
      rw [ret_symm_val e he] at h1' h2'
      rw [he]
      exact GradedLe.antisymm' h1' h2'
    · simpa only [Function.comp_apply, Equiv.symm_apply_apply] using hle'

/-- **Respect transports from the old semantics to the pullback** along a bijective retraction of
lower sets. -/
theorem RespectsSemanticsBelow.pullback (hnm : ∀ a : D'.below BJ, ¬ mute a.1)
    (e : D'.below BJ ≃ D.below BJ') (he : ∀ a, (e a).1 = ret a.1)
    (hle : ∀ a b : D'.below BJ, GradedLe (D'.cell a.1) (D'.cell b.1) ↔
      GradedLe (D.cell (ret a.1)) (D.cell (ret b.1)))
    {r' : D.below BJ' → ExtOrd} (h : RespectsSemanticsBelow sem BJ' r') :
    RespectsSemanticsBelow (sem.pullback ret mute hgrade hscope hmute_below) BJ (r' ∘ e) where
  orderly d := by
    have := h.orderly (e d)
    dsimp only at this ⊢
    rw [he, ← hgrade _ (hnm d)] at this
    exact this
  locality Sig := by
    have hSig : ¬ mute Sig.1 := hnm Sig
    let φ : D'.below (D'.cell Sig.1) → D.below (D.cell (e Sig).1) := fun d =>
      ⟨ret d.1, by rw [he Sig]; exact gradedLe_ret ret mute hgrade hscope hmute_below hSig d.2⟩
    have key := (h.locality (e Sig)).reindex φ
    refine transformsTo_congr ?_ ?_ ?_ key
    · funext d
      exact (hgrade _ (hmute_below Sig.1 d.1 hSig d.2)).symm
    · funext d
      change sem.E (e Sig).1 (φ d) = (sem.pullback ret mute hgrade hscope hmute_below).E Sig.1 d
      rw [Semantics.pullback_E_of_not_mute hSig]
      exact sem.E_congr (he Sig) rfl
    · funext d
      change min (r' (CellScheme.below.incl (e Sig) (φ d))) (r' (e Sig)) =
        min (r' (e (CellScheme.below.incl Sig d))) (r' (e Sig))
      congr 2
      apply Subtype.ext
      rw [he]
      rfl
  availability Sig Xi₀ hs hg := by
    have hs' : D.scope (e Sig).1 ⊆ D.scope (e Xi₀).1 := by
      rw [he, he]; exact hscope _ _ (hnm Sig) (hnm Xi₀) hs
    have hg' : D.grade (e Sig).1 = D.grade (e Xi₀).1 := by
      rw [he, he, ← hgrade _ (hnm Sig), ← hgrade _ (hnm Xi₀)]; exact hg
    obtain ⟨Xi', hcell, hle'⟩ := h.availability (e Sig) (e Xi₀) hs' hg'
    refine ⟨e.symm Xi', ?_, ?_⟩
    · have h1 : GradedLe (D.cell Xi'.1) (D.cell (e Xi₀).1) := hcell ▸ GradedLe.refl _
      have h2 : GradedLe (D.cell (e Xi₀).1) (D.cell Xi'.1) := hcell ▸ GradedLe.refl _
      rw [he] at h1 h2
      have h1' : GradedLe (D.cell (ret (e.symm Xi').1)) (D.cell (ret Xi₀.1)) := by
        rwa [ret_symm_val e he]
      have h2' : GradedLe (D.cell (ret Xi₀.1)) (D.cell (ret (e.symm Xi').1)) := by
        rwa [ret_symm_val e he]
      exact GradedLe.antisymm' ((hle _ _).mpr h1') ((hle _ _).mpr h2')
    · simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hle'

end Transport

/-- **Bountifulness transports along bijective retractions of lower sets**: an instance of
Def. 2.5.14 for the pullback at `CI ≤ BJ` follows from the instance for the old semantics at
`CI' ≤ BJ'` when the retraction is a bijection of both lower sets. -/
theorem bountiful_pullback_of_bij {CI BJ : Finset ι' × ℕ} {CI' BJ' : Finset ι × ℕ}
    (h : GradedLe CI BJ) (h' : GradedLe CI' BJ')
    (hnmB : ∀ a : D'.below BJ, ¬ mute a.1) (hnmC : ∀ a : D'.below CI, ¬ mute a.1)
    (eB : D'.below BJ ≃ D.below BJ') (heB : ∀ a, (eB a).1 = ret a.1)
    (hleB : ∀ a b : D'.below BJ, GradedLe (D'.cell a.1) (D'.cell b.1) ↔
      GradedLe (D.cell (ret a.1)) (D.cell (ret b.1)))
    (eC : D'.below CI ≃ D.below CI') (heC : ∀ a, (eC a).1 = ret a.1)
    (hleC : ∀ a b : D'.below CI, GradedLe (D'.cell a.1) (D'.cell b.1) ↔
      GradedLe (D.cell (ret a.1)) (D.cell (ret b.1)))
    (hb : ∀ (p : D.below CI' → ExtOrd) (q : D.below BJ' → ExtOrd) (γ : ExtOrd),
      RespectsSemanticsBelow sem CI' p → RespectsSemanticsBelow sem BJ' q →
      extVisibilityReplace γ BJ'.2 BJ'.2 = γ →
      (∀ d : D.below CI', min (q (CellScheme.below.mono h' d)) γ = min (p d) γ) →
      ∃ q' : D.below BJ' → ExtOrd, RespectsSemanticsBelow sem BJ' q' ∧
        (∀ d : D.below BJ', min (q' d) γ = min (q d) γ) ∧
        (∀ d : D.below CI', q' (CellScheme.below.mono h' d) = p d))
    (hgradeBJ : BJ.2 = BJ'.2)
    (p : D'.below CI → ExtOrd) (q : D'.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow (sem.pullback ret mute hgrade hscope hmute_below) CI p)
    (hq : RespectsSemanticsBelow (sem.pullback ret mute hgrade hscope hmute_below) BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (hagree : ∀ d : D'.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D'.below BJ → ExtOrd,
      RespectsSemanticsBelow (sem.pullback ret mute hgrade hscope hmute_below) BJ q' ∧
      (∀ d : D'.below BJ, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D'.below CI, q' (CellScheme.below.mono h d) = p d) := by
  -- the bijections commute with the inclusions of lower sets
  have hmonoE : ∀ d : D'.below CI, eB (CellScheme.below.mono h d) =
      CellScheme.below.mono h' (eC d) := fun d => by
    apply Subtype.ext; rw [heB]; change ret d.1 = (eC d).1; rw [heC]
  obtain ⟨q₀, hq₀, hq₀γ, hq₀p⟩ := hb (p ∘ eC.symm) (q ∘ eB.symm) γ
    (RespectsSemanticsBelow.of_pullback hnmC eC heC hleC hp)
    (RespectsSemanticsBelow.of_pullback hnmB eB heB hleB hq)
    (by rwa [← hgradeBJ])
    (fun d' => by
      have e1 : CellScheme.below.mono h' d' = eB (CellScheme.below.mono h (eC.symm d')) := by
        rw [hmonoE, Equiv.apply_symm_apply]
      simp only [Function.comp_apply]
      rw [e1, Equiv.symm_apply_apply]
      exact hagree _)
  refine ⟨q₀ ∘ eB, RespectsSemanticsBelow.pullback hnmB eB heB hleB hq₀, fun d => ?_, fun d => ?_⟩
  · simp only [Function.comp_apply]
    rw [hq₀γ, Function.comp_apply, Equiv.symm_apply_apply]
  · simp only [Function.comp_apply]
    rw [hmonoE, hq₀p, Function.comp_apply, Equiv.symm_apply_apply]

/-- **Pullback of a respecting labelling** along the retraction (not necessarily bijective): when
every cell of the lower set is non-mute, the retraction maps it into the old lower set, and
sections exist, the pullback of a labelling respecting the old semantics respects the pullback. -/
theorem RespectsSemanticsBelow.pullback_of_sect {BJ : Finset ι' × ℕ} {BJ' : Finset ι × ℕ}
    (hnm : ∀ a : D'.below BJ, ¬ mute a.1)
    (hretB : ∀ a : D'.below BJ, GradedLe (D.cell (ret a.1)) BJ')
    (hsect : ∀ (Xi₀ : Cell D') (Xi' : Cell D), ¬ mute Xi₀ → D.cell Xi' = D.cell (ret Xi₀) →
      ∃ Xi : Cell D', D'.cell Xi = D'.cell Xi₀ ∧ ret Xi = Xi')
    {r' : D.below BJ' → ExtOrd} (h : RespectsSemanticsBelow sem BJ' r') :
    RespectsSemanticsBelow (sem.pullback ret mute hgrade hscope hmute_below) BJ
      (fun a => r' ⟨ret a.1, hretB a⟩) where
  orderly a := by
    have := h.orderly ⟨ret a.1, hretB a⟩
    dsimp only at this ⊢
    rw [← hgrade _ (hnm a)] at this
    exact this
  locality Sig := by
    have hSig : ¬ mute Sig.1 := hnm Sig
    have key := (h.locality ⟨ret Sig.1, hretB Sig⟩).reindex
      (retBelow ret mute hgrade hscope hmute_below hSig)
    refine transformsTo_congr ?_ ?_ ?_ key
    · funext d
      exact (hgrade _ (hmute_below Sig.1 d.1 hSig d.2)).symm
    · funext d
      exact (Semantics.pullback_E_of_not_mute hSig d).symm
    · funext d
      rfl
  availability Sig Xi₀ hs hg := by
    have hSig : ¬ mute Sig.1 := hnm Sig
    have hXi₀ : ¬ mute Xi₀.1 := hnm Xi₀
    obtain ⟨Xi', hcell, hle⟩ := h.availability ⟨ret Sig.1, hretB Sig⟩ ⟨ret Xi₀.1, hretB Xi₀⟩
      (hscope _ _ hSig hXi₀ hs)
      (by change D.grade (ret Sig.1) = D.grade (ret Xi₀.1)
          rw [← hgrade _ hSig, ← hgrade _ hXi₀]; exact hg)
    obtain ⟨Xi, hXi, hret⟩ := hsect Xi₀.1 Xi'.1 hXi₀ hcell
    refine ⟨⟨Xi, by rw [hXi]; exact Xi₀.2⟩, hXi, ?_⟩
    have e : (⟨ret Xi, hretB ⟨Xi, by rw [hXi]; exact Xi₀.2⟩⟩ : D.below BJ') = Xi' :=
      Subtype.ext hret
    dsimp only
    rw [e]
    exact hle

end Pullback

section ControllerProbes

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ} {q : D.below BJ → ExtOrd}

/-- **Equal readings at every full-scope controller force equal labels** (review lemma,
2026-09-05): for two cells of the same grade in a lower set, if every controller at the full-scope
index of that grade reads the same value at both, then every respecting labelling agrees at them —
locality at each controller equalizes the probes `min (q x) (q Ξ) = min (q y) (q Ξ)`, and
availability supplies a controller dominating `q x` (respectively `q y`), giving each inequality.
Respecting labellings therefore factor through any retraction whose rows are pulled back. -/
theorem RespectsSemanticsBelow.eq_of_controller_probes
    (hq : RespectsSemanticsBelow sem BJ q) (x y : D.below BJ)
    (hgrade : D.grade x.1 = D.grade y.1)
    (hc : ∃ c : D.below BJ, D.cell c.1 = (BJ.1, D.grade x.1))
    (hrows : ∀ (c : D.below BJ) (hx : GradedLe (D.cell x.1) (D.cell c.1))
      (hy : GradedLe (D.cell y.1) (D.cell c.1)),
      D.cell c.1 = (BJ.1, D.grade x.1) →
      sem.E c.1 ⟨x.1, hx⟩ = sem.E c.1 ⟨y.1, hy⟩) : q x = q y := by
  obtain ⟨c0, hc0⟩ := hc
  have hc0scope : D.scope c0.1 = BJ.1 := by
    change (D.cell c0.1).1 = BJ.1
    rw [hc0]
  have hc0grade : D.grade c0.1 = D.grade x.1 := by
    change (D.cell c0.1).2 = D.grade x.1
    rw [hc0]
  have probes : ∀ c : D.below BJ, D.cell c.1 = (BJ.1, D.grade x.1) →
      min (q x) (q c) = min (q y) (q c) := by
    intro c hc
    have hx : GradedLe (D.cell x.1) (D.cell c.1) := by
      rw [hc]; exact ⟨x.2.1, le_rfl⟩
    have hy : GradedLe (D.cell y.1) (D.cell c.1) := by
      rw [hc]; exact ⟨y.2.1, hgrade.symm.le⟩
    obtain ⟨g, σ, _, _, _, _, _, heq⟩ := hq.locality c
    have ex := heq ⟨x.1, hx⟩
    have ey := heq ⟨y.1, hy⟩
    change min (q x) (q c) = min (σ (sem.E c.1 ⟨x.1, hx⟩)) (g (D.grade x.1)) at ex
    change min (q y) (q c) = min (σ (sem.E c.1 ⟨y.1, hy⟩)) (g (D.grade y.1)) at ey
    rw [ex, ey, hrows c hx hy hc, hgrade]
  obtain ⟨cx, hcx, hxle⟩ := hq.availability x c0
    (hc0scope.symm ▸ x.2.1) hc0grade.symm
  obtain ⟨cy, hcy, hyle⟩ := hq.availability y c0
    (hc0scope.symm ▸ y.2.1) (hgrade.symm.trans hc0grade.symm)
  apply le_antisymm
  · calc q x = min (q x) (q cx) := (min_eq_left hxle).symm
         _ = min (q y) (q cx) := probes cx (hcx.trans hc0)
         _ ≤ q y := min_le_left _ _
  · calc q y = min (q y) (q cy) := (min_eq_left hyle).symm
         _ = min (q x) (q cy) := (probes cy (hcy.trans hc0)).symm
         _ ≤ q x := min_le_left _ _
end ControllerProbes

end VaughtConjecture.Knight

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.FourPointDuplication
section _Consolidated_012

/-! # The four-point duplication context over the assembled scheme

A **legal extension of the assembled three-point domain** by one fresh point, with literal old-face
preservation and universal fresh-cell readback.

**The construction.**  The fourth point is a *copy* of the point `0`: the folding
`fold : Fin 4 → Fin 3` sends `3 ↦ 0` and fixes the rest.  The plan `plan₄` consists of the old
faces (pushed along `castSucc`), their copies under the fold (`{3}`, `{1,3}`, `{1,2,3}`), and the
domain — a support plan with pivots `3, 0` (`isPlan₄`, and the face equation `hface₄`, by
`decide`).  The new cells are one copy of every old cell for every new face whose fold is the
cell's scope (`Copy`), plus one mute cell at `(univ, 4)`.  The retraction `ret` sends a copy to
its original, and the rows are the old rows pulled back
(`rows₄ := family₀.rows.pullback ret mute₄ …`, `Knight/PullbackSemantics.lean`).

**Legality.**  `D₄` is complete (`D₄_complete`); `rows₄` is coded and consistent
(`rows₄_isCoded`, `rows₄_isConsistent`, by the pullback theorems with the section property
`hsect₄`).  Bountifulness: at proper-scope pairs it transports from `semScheme₀` — the retraction is
a bijection of lower sets on every proper face, old or copied (`eProper`, `bountiful₄_proper`); at
full-scope pairs it is `bountiful_full_scope`; the proper-to-full cases (`ProperToFull₄`) reduce,
through restriction to the old cells (`restrict_old_respects`) and the pullback of the old extension
(`pullback_of_sect`), to old bountifulness plus **rigidity** (`Rigidity₄`,
`properToFull₄_of_rigidity`; the grade-four case by `bountiful_full_scope`).  Rigidity —
**uniqueness of extension over a fixed old labelling**: every respecting labelling of a full-scope
lower set of grade at most three agrees at a cell and at its retraction — is the controller-probe
lemma applied to a copy and its original (`rigidity₄`).  Hence `fourPointDomain : SemScheme 4`.

**Readback.**  The old labelled type `p₀ : S (ω·2) 3` carries the row of the capped cell with cap
`ω + 4`; `extendsDomain_fourPoint` is literal face readback (rows included); the coface
`fourPointCoface` is the old labelling pulled back (`isCoface_fourPoint`).  The inherited reference
data `R₄` keep the old cap and trigger (grade three, `ω + 4`), threshold `3`, the old singleton at
`ω + 1` as representative, and one fresh request at the copied singleton `s3copy` (block `ω`,
offset `1`); every controller at `(univ, 3)` is correct because both full copies read the old row at
the singleton (`fourPointInputs`).  `readback_fourPoint` is Lemma 10.1.1's readback: every coface
with the `⊥`-pattern of the coface reads `ω + 1` at the fresh cell; `fourPointCoface_readback`
realizes it with the trigger active.

**Scope.**  This is a legal *duplication* extension.  It forces the copied cell's label to equal
its original's; it does not support independently prescribed fresh labels, arbitrary requests, or
realization inside two fixed models (the two-context experiment).  Construction-private (not
root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

section FourPoint

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-- The folding of the fourth point onto the first. -/
def fold : Fin 4 → Fin 3
  | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 0

theorem fold_castSucc (i : Fin 3) : fold (Fin.castSuccEmb i) = i := by revert i; decide

theorem image_fold_image_castSucc (B : Finset (Fin 3)) :
    (B.image Fin.castSuccEmb).image fold = B := by
  rw [Finset.image_image]
  conv_rhs => rw [← Finset.image_id (s := B)]
  exact Finset.image_congr fun i _ => fold_castSucc i

/-- The two-copy plan on `Fin 4`. -/
def plan₄ : Finset (Finset (Fin 4)) :=
  {∅, {0}, {1}, {2}, {3}, {0, 1}, {1, 2}, {1, 3}, {0, 1, 2}, {1, 2, 3}, Finset.univ}

/-- The plan on a pair `{x, y}` (the full powerset). -/
theorem isPlan_pair (x y : Fin 4) (hxy : x ≠ y) :
    Plan.IsPlan ({x, y} : Finset (Fin 4)) {∅, {x}, {y}, {x, y}} := by
  refine Plan.IsPlan.step (a := x) (b := y) (Q := {∅, {y}}) (R := {∅, {x}})
    (by simp) (by simp) hxy ?_ ?_ ?_ ?_ ?_
  · rw [Finset.erase_insert (by simpa using hxy)]; exact Plan.IsPlan.singleton y
  · rw [Finset.pair_comm, Finset.erase_insert (by simpa using hxy.symm)]
    exact Plan.IsPlan.singleton x
  · rw [Finset.erase_insert (by simpa using hxy), Finset.erase_singleton]; simp
  · rw [Finset.erase_insert (by simpa using hxy), Finset.erase_singleton]
    ext B; simp only [Finset.mem_inter, Finset.mem_insert, Finset.mem_singleton,
      Finset.mem_powerset, Finset.subset_empty]
    constructor
    · rintro ⟨h1 | h1, h2⟩
      · exact ⟨Or.inl h1, h2⟩
      · exact absurd (h1 ▸ h2) (by simp)
    · rintro ⟨h1 | h1, h2⟩
      · exact ⟨Or.inl h1, h2⟩
      · exact absurd (h1 ▸ h2) (by simp)
  · ext B
    simp only [Finset.mem_insert, Finset.mem_singleton, Finset.mem_union]
    tauto

theorem isPlan₄ : Plan.IsPlan (Finset.univ : Finset (Fin 4)) plan₄ := by
  have hR : Plan.IsPlan ({1, 2, 3} : Finset (Fin 4))
      {∅, {1}, {2}, {3}, {1, 2}, {1, 3}, {1, 2, 3}} := by
    refine Plan.IsPlan.step (a := 3) (b := 2) (Q := {∅, {1}, {2}, {1, 2}})
      (R := {∅, {1}, {3}, {1, 3}})
      (by decide) (by decide) (by decide) ?_ ?_ (by decide) (by decide) (by decide)
    · rw [show ({1, 2, 3} : Finset (Fin 4)).erase 3 = {1, 2} by decide]
      exact isPlan_pair 1 2 (by decide)
    · rw [show ({1, 2, 3} : Finset (Fin 4)).erase 2 = {1, 3} by decide]
      exact isPlan_pair 1 3 (by decide)
  have hQ : Plan.IsPlan ({0, 1, 2} : Finset (Fin 4))
      {∅, {0}, {1}, {2}, {0, 1}, {1, 2}, {0, 1, 2}} := by
    refine Plan.IsPlan.step (a := 0) (b := 2) (Q := {∅, {1}, {2}, {1, 2}})
      (R := {∅, {0}, {1}, {0, 1}})
      (by decide) (by decide) (by decide) ?_ ?_ (by decide) (by decide) (by decide)
    · rw [show ({0, 1, 2} : Finset (Fin 4)).erase 0 = {1, 2} by decide]
      exact isPlan_pair 1 2 (by decide)
    · rw [show ({0, 1, 2} : Finset (Fin 4)).erase 2 = {0, 1} by decide]
      exact isPlan_pair 0 1 (by decide)
  refine Plan.IsPlan.step (a := 3) (b := 0) (Q := {∅, {0}, {1}, {2}, {0, 1}, {1, 2}, {0, 1, 2}})
    (R := {∅, {1}, {2}, {3}, {1, 2}, {1, 3}, {1, 2, 3}}) (by decide) (by decide) (by decide) ?_ ?_
    (by decide) (by decide) (by decide)
  · rw [show (Finset.univ : Finset (Fin 4)).erase 3 = {0, 1, 2} by decide]; exact hQ
  · rw [show (Finset.univ : Finset (Fin 4)).erase 0 = {1, 2, 3} by decide]; exact hR

/-- The face equation of the plan: a face of `Fin 3` is visible iff its push-forward is. -/
theorem hface₄ : ∀ B : Finset (Fin 3), B.image Fin.castSuccEmb ∈ plan₄ ↔ B ∈ Prop3.plan := by
  decide

/-- The new faces: the copies of the old faces, and the domain. -/
def newFaces : Finset (Finset (Fin 4)) := {{3}, {1, 3}, {1, 2, 3}, Finset.univ}

theorem newFaces_subset : ∀ B ∈ newFaces, B ∈ plan₄ := by decide
theorem last_mem_newFaces : ∀ B ∈ newFaces, (3 : Fin 4) ∈ B := by decide
theorem mem_newFaces_of_last : ∀ B ∈ plan₄, (3 : Fin 4) ∈ B → B ∈ newFaces := by decide
theorem fold_newFaces_mem : ∀ B ∈ newFaces, B.image fold ∈ Prop3.plan := by decide
theorem card_fold_newFaces : ∀ B ∈ newFaces, B ≠ Finset.univ → (B.image fold).card = B.card := by
  decide
theorem card_fold_univ : ((Finset.univ : Finset (Fin 4)).image fold).card = 3 := by decide

/-- The old scheme. -/
noncomputable abbrev C₀ : CellScheme (ι := Fin 3) Finset.univ := family₀.scheme

/-- **The copies**: an old cell together with a new face whose fold is its scope. -/
abbrev Copy : Type := {p : ↥newFaces × Cell C₀ // C₀.scope p.2 = (p.1.1).image fold}

/-- The new cells: the copies and the mute top cell. -/
abbrev New : Type := Copy ⊕ Unit

noncomputable def newCell₄ : New → Finset (Fin 4) × ℕ
  | .inl p => (p.1.1.1, C₀.grade p.1.2)
  | .inr _ => (Finset.univ, 4)

theorem newCell₄_mem (x : New) : newCell₄ x ∈ Plan.gradedPlan plan₄ := by
  rcases x with p | _
  · refine Plan.mem_gradedPlan.mpr ⟨newFaces_subset _ p.1.1.2, C₀.grade_pos _, ?_⟩
    change C₀.grade p.1.2 ≤ (p.1.1.1).card
    calc C₀.grade p.1.2 ≤ (C₀.scope p.1.2).card := C₀.grade_le_card_scope _
      _ = ((p.1.1.1).image fold).card := by rw [p.2]
      _ ≤ (p.1.1.1).card := Finset.card_image_le
  · change (Finset.univ, 4) ∈ _
    exact Plan.mem_gradedPlan.mpr ⟨by decide, by decide, by decide⟩

theorem newCell₄_last (x : New) : Fin.last 3 ∈ (newCell₄ x).1 := by
  rcases x with p | _
  · exact last_mem_newFaces _ p.1.1.2
  · exact Finset.mem_univ _

/-- **The four-point scheme.** -/
noncomputable abbrev D₄ : CellScheme (ι := Fin 4) Finset.univ :=
  CellScheme.extendOneWith C₀ plan₄ isPlan₄ hface₄ newCell₄ newCell₄_mem

theorem D₄_complete : D₄.IsComplete := by
  refine CellScheme.IsComplete.extendOneWith family₀.scheme_isComplete ?_
  rintro ⟨B, j⟩ hBJ hlast
  obtain ⟨hB, hj0, hjB⟩ := Plan.mem_gradedPlan.mp hBJ
  dsimp only at hB hj0 hjB hlast
  have hBn : B ∈ newFaces := mem_newFaces_of_last B hB hlast
  by_cases htop : B = Finset.univ ∧ j = 4
  · exact ⟨.inr (), by rw [htop.1, htop.2]; rfl⟩
  · have hj3 : j ≤ (B.image fold).card := by
      by_cases hBu : B = Finset.univ
      · subst hBu
        rw [card_fold_univ]
        have : j ≠ 4 := fun h => htop ⟨rfl, h⟩
        rw [Finset.card_univ, Fintype.card_fin] at hjB
        omega
      · rw [card_fold_newFaces B hBn hBu]; exact hjB
    obtain ⟨x, hx⟩ := family₀.scheme_isComplete (B.image fold, j)
      (Plan.mem_gradedPlan.mpr ⟨fold_newFaces_mem B hBn, hj0, hj3⟩)
    refine ⟨.inl ⟨(⟨B, hBn⟩, x), congrArg Prod.fst hx⟩, ?_⟩
    change (B, C₀.grade x) = (B, j)
    rw [show C₀.grade x = j from congrArg Prod.snd hx]

/-- The old cell with cap `ω + 4`, the target of the mute cell under the (irrelevant) retraction. -/
noncomputable def a₂cell : Cell C₀ := family₀.e (.inr (.inr (.inr a₂c)))

/-- The retraction on new cells. -/
noncomputable def retNew : New → Cell C₀
  | .inl p => p.1.2
  | .inr _ => a₂cell

/-- **The retraction**: old cells to themselves, copies to their originals. -/
noncomputable def ret : Cell D₄ → Cell C₀ :=
  Fin.addCases (fun i => i) (fun j => retNew ((Fintype.equivFin New).symm j))

theorem ret_castAdd (i : Cell C₀) : ret (Fin.castAdd (Fintype.card New) i) = i := by
  unfold ret; exact Fin.addCases_left i

theorem ret_natAdd (j : Fin (Fintype.card New)) :
    ret (Fin.natAdd C₀.card j) = retNew ((Fintype.equivFin New).symm j) := by
  unfold ret; exact Fin.addCases_right j

/-- The mute cell: the graded index `(univ, 4)`. -/
noncomputable def mute₄ (d : Cell D₄) : Prop := D₄.cell d = (Finset.univ, 4)

noncomputable instance : DecidablePred mute₄ := fun d => inferInstanceAs (Decidable (D₄.cell d = _))

theorem D₄_cell_castAdd (i : Cell C₀) :
    D₄.cell (Fin.castAdd (Fintype.card New) i) = pushGraded Fin.castSuccEmb (C₀.cell i) :=
  CellScheme.extendOneWith_cell_castAdd i

theorem D₄_cell_natAdd (j : Fin (Fintype.card New)) :
    D₄.cell (Fin.natAdd C₀.card j) = newCell₄ ((Fintype.equivFin New).symm j) :=
  CellScheme.extendOneWith_cell_natAdd j

theorem D₄_scope_castAdd (i : Cell C₀) :
    D₄.scope (Fin.castAdd (Fintype.card New) i) = (C₀.scope i).image Fin.castSuccEmb :=
  CellScheme.extendOneWith_scope_castAdd i
theorem D₄_grade_castAdd (i : Cell C₀) : D₄.grade (Fin.castAdd (Fintype.card New) i) = C₀.grade i :=
  CellScheme.extendOneWith_grade_castAdd i
theorem D₄_scope_natAdd (j : Fin (Fintype.card New)) :
    D₄.scope (Fin.natAdd C₀.card j) = (newCell₄ ((Fintype.equivFin New).symm j)).1 :=
  congrArg Prod.fst (D₄_cell_natAdd j)
theorem D₄_grade_natAdd (j : Fin (Fintype.card New)) :
    D₄.grade (Fin.natAdd C₀.card j) = (newCell₄ ((Fintype.equivFin New).symm j)).2 :=
  congrArg Prod.snd (D₄_cell_natAdd j)

/-- The scope of the retraction of a non-mute cell is the fold of its scope. -/
theorem scope_ret (x : Cell D₄) (hx : ¬ mute₄ x) : C₀.scope (ret x) = (D₄.scope x).image fold := by
  induction x using Fin.addCases with
  | left i =>
    rw [ret_castAdd]
    change C₀.scope i = ((D₄.cell (Fin.castAdd _ i)).1).image fold
    rw [D₄_cell_castAdd]
    exact (image_fold_image_castSucc _).symm
  | right j =>
    rw [ret_natAdd]
    change C₀.scope (retNew _) = ((D₄.cell (Fin.natAdd _ j)).1).image fold
    rw [D₄_cell_natAdd]
    rcases hy : (Fintype.equivFin New).symm j with p | u
    · exact p.2
    · exfalso; apply hx
      change D₄.cell (Fin.natAdd _ j) = _
      rw [D₄_cell_natAdd, hy]; rfl

/-- The grade of the retraction of a non-mute cell is its grade. -/
theorem grade_ret (x : Cell D₄) (hx : ¬ mute₄ x) : D₄.grade x = C₀.grade (ret x) := by
  induction x using Fin.addCases with
  | left i =>
    rw [ret_castAdd]
    exact CellScheme.extendOneWith_grade_castAdd i
  | right j =>
    rw [ret_natAdd]
    change (D₄.cell (Fin.natAdd _ j)).2 = _
    rw [D₄_cell_natAdd]
    rcases hy : (Fintype.equivFin New).symm j with p | u
    · rfl
    · exfalso; apply hx
      change D₄.cell (Fin.natAdd _ j) = _
      rw [D₄_cell_natAdd, hy]; rfl

theorem hscope₄ (x y : Cell D₄) (hx : ¬ mute₄ x) (hy : ¬ mute₄ y) (h : D₄.scope x ⊆ D₄.scope y) :
    C₀.scope (ret x) ⊆ C₀.scope (ret y) := by
  rw [scope_ret x hx, scope_ret y hy]
  exact Finset.image_subset_image h

/-- Mute cells lie below no non-mute cell. -/
theorem hmute_below₄ (x d : Cell D₄) (hx : ¬ mute₄ x) (h : GradedLe (D₄.cell d) (D₄.cell x)) :
    ¬ mute₄ d := by
  intro hd
  apply hx
  change D₄.cell d = (Finset.univ, 4) at hd
  have hs : Finset.univ ⊆ D₄.scope x := by
    have := h.1; rw [hd] at this; exact this
  have hg : 4 ≤ D₄.grade x := by
    have := h.2; rw [hd] at this; exact this
  have hcard : D₄.grade x ≤ 4 := by
    have := D₄.grade_le_card_scope x
    have h4 : (D₄.scope x).card ≤ 4 := (Finset.card_le_univ _).trans (by simp)
    omega
  change D₄.cell x = (Finset.univ, 4)
  exact Prod.ext (Finset.univ_subset_iff.mp hs) (by change D₄.grade x = 4; omega)

/-- **Sections over graded indices**: an old cell of the graded index of a copy's original has a
copy at the graded index of that copy. -/
theorem hsect₄ (Xi₀ : Cell D₄) (Xi' : Cell C₀) (hXi₀ : ¬ mute₄ Xi₀)
    (h : C₀.cell Xi' = C₀.cell (ret Xi₀)) :
    ∃ Xi : Cell D₄, D₄.cell Xi = D₄.cell Xi₀ ∧ ret Xi = Xi' := by
  induction Xi₀ using Fin.addCases with
  | left i =>
    rw [ret_castAdd] at h
    refine ⟨Fin.castAdd _ Xi', ?_, ret_castAdd _⟩
    rw [D₄_cell_castAdd, D₄_cell_castAdd, h]
  | right j =>
    rw [ret_natAdd] at h
    rcases hy : (Fintype.equivFin New).symm j with p | u
    · rw [hy] at h
      change C₀.cell Xi' = C₀.cell p.1.2 at h
      have hs : C₀.scope Xi' = (p.1.1.1).image fold := by
        rw [← p.2]; exact congrArg Prod.fst h
      refine ⟨Fin.natAdd C₀.card ((Fintype.equivFin New) (.inl ⟨(p.1.1, Xi'), hs⟩)), ?_, ?_⟩
      · rw [D₄_cell_natAdd, D₄_cell_natAdd, Equiv.symm_apply_apply, hy]
        change (p.1.1.1, C₀.grade Xi') = (p.1.1.1, C₀.grade p.1.2)
        rw [show C₀.grade Xi' = C₀.grade p.1.2 from congrArg Prod.snd h]
      · rw [ret_natAdd, Equiv.symm_apply_apply]; rfl
    · exfalso; apply hXi₀
      change D₄.cell (Fin.natAdd _ j) = _
      rw [D₄_cell_natAdd, hy]; rfl

/-- **The rows of the four-point scheme**: the old rows pulled back along the retraction, the top
cell mute. -/
noncomputable def rows₄ : Semantics D₄ :=
  family₀.rows.pullback ret mute₄ grade_ret hscope₄ hmute_below₄

theorem rows₄_E_of_not_mute {x : Cell D₄} (hx : ¬ mute₄ x) (d : D₄.below (D₄.cell x)) :
    rows₄.E x d = family₀.rows.E (ret x) (retBelow ret mute₄ grade_ret hscope₄ hmute_below₄ hx d) :=
  Semantics.pullback_E_of_not_mute hx d

theorem rows₄_E_of_mute {x : Cell D₄} (hx : mute₄ x) (d : D₄.below (D₄.cell x)) :
    rows₄.E x d = ⊥ :=
  Semantics.pullback_E_of_mute hx d

theorem rows₄_isCoded : rows₄.IsCoded := Semantics.pullback_isCoded family₀.rows_isCoded

theorem rows₄_isConsistent : rows₄.IsConsistent :=
  Semantics.pullback_isConsistent family₀.rows_isConsistent hsect₄

/-! ### Bountifulness: proper-scope pairs transport, full-scope pairs are general -/

/-- Decidable facts about the plan and the fold. -/
theorem copy_no_zero : ∀ B ∈ plan₄, (3 : Fin 4) ∈ B → B ≠ Finset.univ → (0 : Fin 4) ∉ B := by decide
theorem fold_injOn : ∀ B ∈ plan₄, B ≠ Finset.univ →
    ∀ x ∈ B, ∀ y ∈ B, fold x = fold y → x = y := by decide
theorem fold_mem_plan : ∀ B ∈ plan₄, B ≠ Finset.univ → B.image fold ∈ Prop3.plan := by decide
theorem card_fold_proper : ∀ B ∈ plan₄, B ≠ Finset.univ → (B.image fold).card = B.card := by decide
theorem newFaces_fold_inj : ∀ B' ∈ newFaces, ∀ B'' ∈ newFaces, B' ≠ Finset.univ →
    B'' ≠ Finset.univ → B'.image fold = B''.image fold → B' = B'' := by decide
theorem castSucc_sub_old : ∀ B ∈ plan₄, (3 : Fin 4) ∉ B →
    ∀ S : Finset (Fin 3), S ⊆ B.image fold → S.image Fin.castSuccEmb ⊆ B := by decide
theorem castSucc_sub_copy : ∀ B ∈ plan₄, (3 : Fin 4) ∈ B → B ≠ Finset.univ →
    ∀ S : Finset (Fin 3), S ⊆ B.image fold → (0 : Fin 3) ∉ S → S.image Fin.castSuccEmb ⊆ B := by
  decide

/-- The unfolding of an old face containing `0` into the copy containing `3`. -/
def unfold (S : Finset (Fin 3)) : Finset (Fin 4) :=
  S.image fun i => if i = 0 then 3 else Fin.castSuccEmb i

theorem unfold_spec : ∀ B ∈ plan₄, (3 : Fin 4) ∈ B → B ≠ Finset.univ →
    ∀ S ∈ Prop3.plan, S ⊆ B.image fold → (0 : Fin 3) ∈ S →
      unfold S ∈ newFaces ∧ unfold S ⊆ B ∧ (unfold S).image fold = S := by decide

/-- Cells below a proper graded pair are non-mute. -/
theorem not_mute_of_proper {B : Finset (Fin 4)} {j : ℕ} (hB : B ≠ Finset.univ)
    (a : D₄.below (B, j)) : ¬ mute₄ a.1 := by
  intro h
  change D₄.cell a.1 = (Finset.univ, 4) at h
  have := a.2.1
  rw [h] at this
  exact hB (Finset.univ_subset_iff.mp this)

/-- Cells below a full-scope pair of grade at most three are non-mute. -/
theorem not_mute_of_proper' {j : ℕ} (hj : j ≤ 3) (a : D₄.below (Finset.univ, j)) :
    ¬ mute₄ a.1 := by
  intro h
  change D₄.cell a.1 = (Finset.univ, 4) at h
  have := a.2.2
  rw [h] at this
  change 4 ≤ j at this
  omega

/-- The retraction maps the lower set of a proper pair into the lower set of its fold. -/
theorem ret_mem_below {B : Finset (Fin 4)} {j : ℕ} (hB : B ≠ Finset.univ) (a : D₄.below (B, j)) :
    GradedLe (C₀.cell (ret a.1)) (B.image fold, j) := by
  have hnm := not_mute_of_proper hB a
  refine ⟨?_, ?_⟩
  · change C₀.scope (ret a.1) ⊆ B.image fold
    rw [scope_ret _ hnm]
    exact Finset.image_subset_image a.2.1
  · change C₀.grade (ret a.1) ≤ j
    rw [← grade_ret _ hnm]; exact a.2.2

/-- The retraction reflects the graded order on the lower set of a proper pair. -/
theorem hle_proper {B : Finset (Fin 4)} {j : ℕ} (hBp : B ∈ plan₄) (hB : B ≠ Finset.univ)
    (a b : D₄.below (B, j)) :
    GradedLe (D₄.cell a.1) (D₄.cell b.1) ↔ GradedLe (C₀.cell (ret a.1)) (C₀.cell (ret b.1)) := by
  have hna := not_mute_of_proper hB a
  have hnb := not_mute_of_proper hB b
  constructor
  · exact gradedLe_ret ret mute₄ grade_ret hscope₄ hmute_below₄ hnb
  · rintro ⟨hs, hg⟩
    refine ⟨?_, ?_⟩
    · intro x hx
      have hs' : C₀.scope (ret a.1) ⊆ C₀.scope (ret b.1) := hs
      rw [scope_ret _ hna, scope_ret _ hnb] at hs'
      have hx' : fold x ∈ (D₄.scope b.1).image fold :=
        hs' (Finset.mem_image_of_mem fold (hx : x ∈ D₄.scope a.1))
      obtain ⟨y, hy, hxy⟩ := Finset.mem_image.mp hx'
      have := fold_injOn B hBp hB y (b.2.1 hy) x (a.2.1 hx) hxy
      rw [← this]; exact hy
    · change D₄.grade a.1 ≤ D₄.grade b.1
      rw [grade_ret _ hna, grade_ret _ hnb]; exact hg

/-- The retraction is injective on the lower set of a proper pair. -/
theorem ret_inj_proper {B : Finset (Fin 4)} {j : ℕ} (hBp : B ∈ plan₄) (hB : B ≠ Finset.univ)
    (a b : D₄.below (B, j)) (h : ret a.1 = ret b.1) : a = b := by
  apply Subtype.ext
  obtain ⟨a, ha⟩ := a
  obtain ⟨b, hb⟩ := b
  change ret a = ret b at h
  change a = b
  induction a using Fin.addCases with
  | left i =>
    induction b using Fin.addCases with
    | left i' =>
      rw [ret_castAdd, ret_castAdd] at h; rw [h]
    | right j' =>
      exfalso
      rw [ret_castAdd, ret_natAdd] at h
      rcases hy : (Fintype.equivFin New).symm j' with p | u
      · rw [hy] at h
        change i = p.1.2 at h
        -- the scope of the copy's original contains `0`, so the old cell's scope contains `0 ∈ B`
        have h0 : (0 : Fin 3) ∈ C₀.scope i := by
          rw [h, p.2]
          exact Finset.mem_image_of_mem fold (last_mem_newFaces _ p.1.1.2)
        have hsub : D₄.scope (Fin.castAdd _ i) ⊆ B := ha.1
        rw [D₄_scope_castAdd] at hsub
        have h0' : (0 : Fin 4) ∈ B := hsub (Finset.mem_image_of_mem _ h0)
        have h3 : (3 : Fin 4) ∈ B := by
          have := hb.1
          change D₄.scope (Fin.natAdd _ j') ⊆ B at this
          exact this (CellScheme.last_mem_extendOneWith_scope_natAdd newCell₄_last j')
        exact copy_no_zero B hBp h3 hB h0'
      · exfalso
        apply not_mute_of_proper hB ⟨Fin.natAdd _ j', hb⟩
        change D₄.cell (Fin.natAdd _ j') = _
        rw [D₄_cell_natAdd, hy]; rfl
  | right j' =>
    induction b using Fin.addCases with
    | left i' =>
      exfalso
      rw [ret_natAdd, ret_castAdd] at h
      rcases hy : (Fintype.equivFin New).symm j' with p | u
      · rw [hy] at h
        change p.1.2 = i' at h
        have h0 : (0 : Fin 3) ∈ C₀.scope i' := by
          rw [← h, p.2]
          exact Finset.mem_image_of_mem fold (last_mem_newFaces _ p.1.1.2)
        have hsub : D₄.scope (Fin.castAdd _ i') ⊆ B := hb.1
        rw [D₄_scope_castAdd] at hsub
        have h0' : (0 : Fin 4) ∈ B := hsub (Finset.mem_image_of_mem _ h0)
        have h3 : (3 : Fin 4) ∈ B := by
          have := ha.1
          change D₄.scope (Fin.natAdd _ j') ⊆ B at this
          exact this (CellScheme.last_mem_extendOneWith_scope_natAdd newCell₄_last j')
        exact copy_no_zero B hBp h3 hB h0'
      · exfalso
        apply not_mute_of_proper hB ⟨Fin.natAdd _ j', ha⟩
        change D₄.cell (Fin.natAdd _ j') = _
        rw [D₄_cell_natAdd, hy]; rfl
    | right j'' =>
      rw [ret_natAdd, ret_natAdd] at h
      rcases hy : (Fintype.equivFin New).symm j' with p | u
      · rcases hy' : (Fintype.equivFin New).symm j'' with p' | u'
        · rw [hy, hy'] at h
          change p.1.2 = p'.1.2 at h
          -- the two faces have the same fold, hence coincide
          have hf : p.1.1.1.image fold = p'.1.1.1.image fold := by rw [← p.2, ← p'.2, h]
          have hp3 : (3 : Fin 4) ∈ B := by
            have := ha.1
            change D₄.scope (Fin.natAdd _ j') ⊆ B at this
            exact this (CellScheme.last_mem_extendOneWith_scope_natAdd newCell₄_last j')
          have hBu : p.1.1.1 ≠ Finset.univ := by
            intro hu
            apply hB
            have := ha.1
            change D₄.scope (Fin.natAdd _ j') ⊆ B at this
            rw [D₄_scope_natAdd, hy] at this
            change p.1.1.1 ⊆ B at this
            rw [hu] at this
            exact Finset.univ_subset_iff.mp this
          have hBu' : p'.1.1.1 ≠ Finset.univ := by
            intro hu
            apply hB
            have := hb.1
            change D₄.scope (Fin.natAdd _ j'') ⊆ B at this
            rw [D₄_scope_natAdd, hy'] at this
            change p'.1.1.1 ⊆ B at this
            rw [hu] at this
            exact Finset.univ_subset_iff.mp this
          have hfaces : p.1.1.1 = p'.1.1.1 :=
            newFaces_fold_inj _ p.1.1.2 _ p'.1.1.2 hBu hBu' hf
          have hpp : p = p' := by
            apply Subtype.ext
            exact Prod.ext (Subtype.ext hfaces) h
          have : j' = j'' := by
            apply (Fintype.equivFin New).symm.injective
            rw [hy, hy', hpp]
          rw [this]
        · exfalso
          apply not_mute_of_proper hB ⟨Fin.natAdd _ j'', hb⟩
          change D₄.cell (Fin.natAdd _ j'') = _
          rw [D₄_cell_natAdd, hy']; rfl
      · exfalso
        apply not_mute_of_proper hB ⟨Fin.natAdd _ j', ha⟩
        change D₄.cell (Fin.natAdd _ j') = _
        rw [D₄_cell_natAdd, hy]; rfl

/-- The retraction is surjective from the lower set of a proper pair onto that of its fold. -/
theorem ret_surj_proper {B : Finset (Fin 4)} {j : ℕ} (hBp : B ∈ plan₄) (hB : B ≠ Finset.univ)
    (y : C₀.below (B.image fold, j)) : ∃ a : D₄.below (B, j), ret a.1 = y.1 := by
  by_cases h3 : (3 : Fin 4) ∈ B
  · by_cases h0 : (0 : Fin 3) ∈ C₀.scope y.1
    · -- the copy of `y` in the unfolded face
      obtain ⟨hnf, hsub, hfold⟩ := unfold_spec B hBp h3 hB _ (C₀.scope_mem_plan y.1) y.2.1 h0
      let p : Copy := ⟨(⟨unfold (C₀.scope y.1), hnf⟩, y.1), hfold.symm⟩
      refine ⟨⟨Fin.natAdd C₀.card ((Fintype.equivFin New) (.inl p)), ?_⟩, ?_⟩
      · refine ⟨?_, ?_⟩
        · change D₄.scope _ ⊆ B
          rw [D₄_scope_natAdd, Equiv.symm_apply_apply]
          exact hsub
        · change D₄.grade _ ≤ j
          rw [D₄_grade_natAdd, Equiv.symm_apply_apply]
          exact y.2.2
      · rw [ret_natAdd, Equiv.symm_apply_apply]; rfl
    · refine ⟨⟨Fin.castAdd _ y.1, ?_⟩, ret_castAdd _⟩
      refine ⟨?_, ?_⟩
      · change D₄.scope _ ⊆ B
        rw [D₄_scope_castAdd]
        exact castSucc_sub_copy B hBp h3 hB _ y.2.1 h0
      · change D₄.grade _ ≤ j
        rw [D₄_grade_castAdd]; exact y.2.2
  · refine ⟨⟨Fin.castAdd _ y.1, ?_⟩, ret_castAdd _⟩
    refine ⟨?_, ?_⟩
    · change D₄.scope _ ⊆ B
      rw [D₄_scope_castAdd]
      exact castSucc_sub_old B hBp h3 _ y.2.1
    · change D₄.grade _ ≤ j
      rw [D₄_grade_castAdd]; exact y.2.2

/-- **The bijection of lower sets** at a proper pair. -/
noncomputable def eProper {B : Finset (Fin 4)} {j : ℕ} (hBp : B ∈ plan₄) (hB : B ≠ Finset.univ) :
    D₄.below (B, j) ≃ C₀.below (B.image fold, j) :=
  Equiv.ofBijective (fun a => ⟨ret a.1, ret_mem_below hB a⟩)
    ⟨fun a b h => ret_inj_proper hBp hB a b (congrArg Subtype.val h),
     fun y => by
      obtain ⟨a, ha⟩ := ret_surj_proper hBp hB y
      exact ⟨a, Subtype.ext ha⟩⟩

theorem eProper_val {B : Finset (Fin 4)} {j : ℕ} (hBp : B ∈ plan₄) (hB : B ≠ Finset.univ)
    (a : D₄.below (B, j)) : (eProper hBp hB a).1 = ret a.1 := rfl

/-- **Bountifulness at proper-scope pairs**, transported from `semScheme₀`. -/
theorem bountiful₄_proper (CI BJ : Finset (Fin 4) × ℕ) (hCI : CI ∈ Plan.gradedPlan plan₄)
    (hBJ : BJ ∈ Plan.gradedPlan plan₄) (h : GradedLe CI BJ) (hne : CI ≠ BJ)
    (hB : BJ.1 ≠ Finset.univ)
    (p : D₄.below CI → ExtOrd) (q : D₄.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow rows₄ CI p) (hq : RespectsSemanticsBelow rows₄ BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (hagree : ∀ d : D₄.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D₄.below BJ → ExtOrd, RespectsSemanticsBelow rows₄ BJ q' ∧
      (∀ d : D₄.below BJ, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D₄.below CI, q' (CellScheme.below.mono h d) = p d) := by
  obtain ⟨B, j⟩ := BJ
  obtain ⟨C, i⟩ := CI
  dsimp only at hB
  have hBp : B ∈ plan₄ := (Plan.mem_gradedPlan.mp hBJ).1
  have hCp : C ∈ plan₄ := (Plan.mem_gradedPlan.mp hCI).1
  have hC : C ≠ Finset.univ := fun e => hB (Finset.univ_subset_iff.mp (e ▸ h.1))
  have hfoldC : (C.image fold, i) ∈ Plan.gradedPlan Prop3.plan := by
    obtain ⟨-, hi0, hiC⟩ := Plan.mem_gradedPlan.mp hCI
    exact Plan.mem_gradedPlan.mpr ⟨fold_mem_plan C hCp hC, hi0, by
      change i ≤ (C.image fold).card; rw [card_fold_proper C hCp hC]; exact hiC⟩
  have hfoldB : (B.image fold, j) ∈ Plan.gradedPlan Prop3.plan := by
    obtain ⟨-, hj0, hjB⟩ := Plan.mem_gradedPlan.mp hBJ
    exact Plan.mem_gradedPlan.mpr ⟨fold_mem_plan B hBp hB, hj0, by
      change j ≤ (B.image fold).card; rw [card_fold_proper B hBp hB]; exact hjB⟩
  have h' : GradedLe (C.image fold, i) (B.image fold, j) :=
    ⟨Finset.image_subset_image h.1, h.2⟩
  have hne' : (C.image fold, i) ≠ (B.image fold, j) := by
    intro e
    apply hne
    have hi : i = j := congrArg Prod.snd e
    have hCB : C = B := by
      apply Finset.Subset.antisymm h.1
      intro x hx
      have hx' : fold x ∈ C.image fold := by
        rw [show C.image fold = B.image fold from congrArg Prod.fst e]
        exact Finset.mem_image_of_mem fold hx
      obtain ⟨y, hy, hxy⟩ := Finset.mem_image.mp hx'
      rw [← fold_injOn B hBp hB y (h.1 hy) x hx hxy]; exact hy
    rw [hi, hCB]
  exact bountiful_pullback_of_bij (sem := family₀.rows) h h' (not_mute_of_proper hB)
    (not_mute_of_proper hC) (eProper hBp hB) (eProper_val hBp hB) (hle_proper hBp hB)
    (eProper hCp hC) (eProper_val hCp hC) (hle_proper hCp hC)
    (semScheme₀.bountiful _ _ hfoldC hfoldB h' hne') rfl p q γ hp hq hγ hagree

/-- **The remaining obligation**: bountifulness from a proper-scope pair to a full-scope pair of
the four-point scheme (the scope-changing cases). -/
def ProperToFull₄ : Prop :=
  ∀ (CI : Finset (Fin 4) × ℕ) (j : ℕ), CI ∈ Plan.gradedPlan plan₄ → CI.1 ≠ Finset.univ →
    (Finset.univ, j) ∈ Plan.gradedPlan plan₄ → (h : GradedLe CI (Finset.univ, j)) →
    ∀ (p : D₄.below CI → ExtOrd) (q : D₄.below (Finset.univ, j) → ExtOrd) (γ : ExtOrd),
      RespectsSemanticsBelow rows₄ CI p → RespectsSemanticsBelow rows₄ (Finset.univ, j) q →
      extVisibilityReplace γ j j = γ →
      (∀ d : D₄.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) →
      ∃ q' : D₄.below (Finset.univ, j) → ExtOrd, RespectsSemanticsBelow rows₄ (Finset.univ, j) q' ∧
        (∀ d, min (q' d) γ = min (q d) γ) ∧
        (∀ d : D₄.below CI, q' (CellScheme.below.mono h d) = p d)

/-- Bountifulness of the four-point scheme from the scope-changing cases. -/
theorem rows₄_isBountiful_of (H : ProperToFull₄) : rows₄.IsBountiful := by
  intro CI BJ hCI hBJ h hne p q γ hp hq hγ hagree
  by_cases hB : BJ.1 = Finset.univ
  · by_cases hC : CI.1 = Finset.univ
    · obtain ⟨B, j⟩ := BJ
      obtain ⟨C, i⟩ := CI
      dsimp only at hB hC
      subst hB hC
      exact bountiful_full_scope rows₄ h p q γ hp hq hγ hagree
    · obtain ⟨B, j⟩ := BJ
      dsimp only at hB
      subst hB
      exact H CI j hCI hC hBJ h p q γ hp hq hγ hagree
  · exact bountiful₄_proper CI BJ hCI hBJ h hne hB p q γ hp hq hγ hagree

/-- **The four-point domain with its associated semantics**, conditional on the scope-changing
cases. -/
noncomputable abbrev semScheme₄ (H : ProperToFull₄) : SemScheme 4 where
  scheme := D₄
  rows := rows₄
  rows_coded := rows₄_isCoded
  consistent := rows₄_isConsistent
  bountiful := rows₄_isBountiful_of H
  complete := D₄_complete

/-! ## Part 4 — the old labelled type, literal face readback, the coface, the readback inputs -/

/-- Every old cell lies below the top cell. -/
theorem hall₀ (d : Cell C₀) : GradedLe (C₀.cell d) (C₀.cell top) := by
  rw [cell_top]
  refine ⟨Finset.subset_univ _, ?_⟩
  change C₀.grade d ≤ 3
  exact (C₀.grade_le_card_scope d).trans ((Finset.card_le_univ _).trans (by simp))

/-- **The old labelled type**: `semScheme₀` labelled by the row of the capped cell with cap
`ω + 4`, at the stage `ω·2`. -/
noncomputable def p₀ : S stage 3 where
  scheme := semScheme₀
  label d := rowA₂ ⟨d, hall₀ d⟩
  label_bound _ := Or.inl (rowA₂_stage_bound _)
  respects := rowA₂_respects.toRespects hall₀

theorem vis₄ : Finset.univ.image Fin.castSuccEmb ∈ D₄.plan := CellScheme.extendOneWith_visible

theorem hE₄ : D₄.restrictFace Fin.castSuccEmb vis₄ = C₀ :=
  CellScheme.restrictFace_extendOneWith newCell₄_last

theorem hcard₄ : (D₄.restrictFace Fin.castSuccEmb vis₄).card = C₀.card :=
  congrArg CellScheme.card hE₄

/-- The cell map of the face restriction is `castAdd`. -/
theorem toCell_cast₄ (i : Cell C₀) :
    toCell D₄ Fin.castSuccEmb vis₄ (Fin.cast hcard₄.symm i) = Fin.castAdd (Fintype.card New) i :=
  CellScheme.restrictFace.toCell_cast_eq_of_emb D₄ Fin.castSuccEmb vis₄ (e := Fin.castAdd _)
    (Fin.strictMono_castAdd _)
    (fun c => (CellScheme.extendOneWith_scope_subset_iff newCell₄_last _).mpr ⟨c, rfl⟩) hcard₄ i

theorem not_mute_castAdd (i : Cell C₀) : ¬ mute₄ (Fin.castAdd (Fintype.card New) i) := by
  intro h
  change D₄.cell _ = _ at h
  rw [D₄_cell_castAdd] at h
  have h2 : C₀.grade i = 4 := congrArg Prod.snd h
  have := (C₀.grade_le_card_scope i).trans
    ((Finset.card_le_univ _).trans (by simp : Fintype.card (Fin 3) ≤ 3))
  omega

/-- The restricted rows are the old rows (read through `castAdd` and the retraction). -/
theorem rows₄_restrict (Sig : Cell C₀) (d : C₀.below (C₀.cell Sig))
    (pf : GradedLe ((D₄.restrictFace Fin.castSuccEmb vis₄).cell (Fin.cast hcard₄.symm d.1))
      ((D₄.restrictFace Fin.castSuccEmb vis₄).cell (Fin.cast hcard₄.symm Sig))) :
    (rows₄.restrictFace Fin.castSuccEmb vis₄).E (Fin.cast hcard₄.symm Sig)
      ⟨Fin.cast hcard₄.symm d.1, pf⟩ = family₀.rows.E Sig d := by
  change rows₄.E (toCell D₄ Fin.castSuccEmb vis₄ (Fin.cast hcard₄.symm Sig))
    ⟨toCell D₄ Fin.castSuccEmb vis₄ (Fin.cast hcard₄.symm d.1), _⟩ = family₀.rows.E Sig d
  have hc : GradedLe (D₄.cell (Fin.castAdd (Fintype.card New) d.1))
      (D₄.cell (Fin.castAdd (Fintype.card New) Sig)) := by
    rw [D₄_cell_castAdd, D₄_cell_castAdd]
    exact (CellScheme.restrictFace.gradedLe_pushGraded_iff _).mpr d.2
  rw [rows₄.E_congr (toCell_cast₄ Sig) (toCell_cast₄ d.1) (hd := hc)]
  erw [rows₄_E_of_not_mute (not_mute_castAdd Sig)]
  change family₀.rows.E (ret (Fin.castAdd _ Sig)) ⟨ret (Fin.castAdd _ d.1), _⟩ = _
  exact family₀.rows.E_congr (ret_castAdd Sig) (ret_castAdd d.1)

variable (H : ProperToFull₄)

/-- **Literal face readback**: the four-point domain extends the old labelled type — its face
restriction along the initial segment is `semScheme₀`, rows included. -/
theorem extendsDomain₄ : ExtendsDomain p₀ (semScheme₄ H) where
  visible := vis₄
  restrict := by
    refine SemScheme.ext_of_components (congrArg CellScheme.plan hE₄) (congrArg CellScheme.card hE₄)
      (fun i => CellScheme.cell_cast_of_eq hE₄ i) (fun Sig d => ?_)
    exact rows₄_restrict Sig d _

theorem cellOf₄ (d : Cell C₀) : (extendsDomain₄ H).cellOf d = Fin.castAdd (Fintype.card New) d :=
  toCell_cast₄ d

/-! ### The coface: the pullback of the old labelling -/

/-- The labelling of the four-point scheme: the old labelling pulled back along the retraction,
`⊥` at the mute cell. -/
noncomputable def label₄ (d : Cell D₄) : ExtOrd :=
  if mute₄ d then ⊥ else rowA₂ ⟨ret d, hall₀ (ret d)⟩

theorem label₄_of_not_mute {d : Cell D₄} (hd : ¬ mute₄ d) :
    label₄ d = rowA₂ ⟨ret d, hall₀ (ret d)⟩ := by
  unfold label₄; rw [ite_eq_right hd]

theorem label₄_castAdd (i : Cell C₀) : label₄ (Fin.castAdd (Fintype.card New) i) = p₀.label i := by
  rw [label₄_of_not_mute (not_mute_castAdd i)]
  change rowA₂ ⟨ret (Fin.castAdd _ i), _⟩ = rowA₂ ⟨i, _⟩
  congr 1
  exact Subtype.ext (ret_castAdd i)

theorem scope_a₂cell : C₀.scope a₂cell = Finset.univ := by
  change (family₀.cellX (family₀.e.symm (family₀.e _))).1 = _
  rw [Equiv.symm_apply_apply]; rfl

theorem grade_a₂cell : C₀.grade a₂cell = 3 := by
  change (family₀.cellX (family₀.e.symm (family₀.e _))).2 = _
  rw [Equiv.symm_apply_apply]; rfl

theorem univ_mem_newFaces : (Finset.univ : Finset (Fin 4)) ∈ newFaces := by decide
theorem image_fold_univ : (Finset.univ : Finset (Fin 4)).image fold = Finset.univ := by decide

/-- The copy of the capped cell with cap `ω + 4` at the full face: the controller. -/
noncomputable def u3b : Cell D₄ :=
  Fin.natAdd C₀.card ((Fintype.equivFin New)
    (.inl ⟨(⟨Finset.univ, univ_mem_newFaces⟩, a₂cell), by rw [scope_a₂cell, image_fold_univ]⟩))

theorem cell_u3b : D₄.cell u3b = (Finset.univ, 3) := by
  unfold u3b
  rw [D₄_cell_natAdd, Equiv.symm_apply_apply]
  change (Finset.univ, C₀.grade a₂cell) = _
  rw [grade_a₂cell]

theorem ret_u3b : ret u3b = a₂cell := by
  unfold u3b; rw [ret_natAdd, Equiv.symm_apply_apply]; rfl

theorem not_mute_u3b : ¬ mute₄ u3b := by
  intro h; change D₄.cell u3b = _ at h; rw [cell_u3b] at h
  exact absurd (congrArg Prod.snd h) (by decide)

/-- Every non-mute cell lies below the controller. -/
theorem below_u3b {d : Cell D₄} (hd : ¬ mute₄ d) : GradedLe (D₄.cell d) (D₄.cell u3b) := by
  rw [cell_u3b]
  refine ⟨Finset.subset_univ _, ?_⟩
  change D₄.grade d ≤ 3
  have h4 : D₄.grade d ≤ 4 :=
    (D₄.grade_le_card_scope d).trans ((Finset.card_le_univ _).trans (by simp))
  by_contra hlt
  apply hd
  have hg : D₄.grade d = 4 := by omega
  have hs : D₄.scope d = Finset.univ := by
    apply Finset.eq_univ_of_card
    have := D₄.grade_le_card_scope d
    have h4' : (D₄.scope d).card ≤ 4 := (Finset.card_le_univ _).trans (by simp)
    rw [Fintype.card_fin]; omega
  exact Prod.ext hs hg

/-- The controller's row is the labelling on its lower set. -/
theorem rows₄_u3b (d : D₄.below (D₄.cell u3b)) : rows₄.E u3b d = label₄ d.1 := by
  have hd : ¬ mute₄ d.1 := hmute_below₄ u3b d.1 not_mute_u3b d.2
  rw [rows₄_E_of_not_mute not_mute_u3b, label₄_of_not_mute hd]
  change family₀.rows.E (ret u3b) ⟨ret d.1, _⟩ = family₀.rows.E top ⟨ret d.1, _⟩
  exact family₀.rows.E_congr ret_u3b rfl

/-- **The coface**: the four-point domain labelled by the pulled-back labelling. -/
noncomputable def q₀ : S stage 4 where
  scheme := semScheme₄ H
  label := label₄
  label_bound d := by
    by_cases hd : mute₄ d
    · left; unfold label₄; rw [ite_eq_left hd]; exact bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
    · left; rw [label₄_of_not_mute hd]; exact rowA₂_stage_bound _
  respects := by
    have hu := rows₄_isConsistent u3b
    refine ⟨?_, ?_, ?_⟩
    · intro d
      by_cases hd : mute₄ d
      · unfold label₄; rw [ite_eq_left hd]; exact (extVisibilityReplace_bot _ _).symm
      · have := hu.orderly ⟨d, below_u3b hd⟩
        dsimp only at this
        erw [rows₄_u3b] at this
        exact this
    · intro Sig
      by_cases hSig : mute₄ Sig
      · refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
        funext d
        unfold label₄; rw [ite_eq_left hSig, min_eq_right bot_le]
      · have key := hu.locality ⟨Sig, below_u3b hSig⟩
        refine transformsTo_congr rfl rfl ?_ key
        funext d
        erw [rows₄_u3b, rows₄_u3b]
        rfl
    · intro Sig Xi₀ hs hg
      by_cases hSig : mute₄ Sig
      · have hXi : mute₄ Xi₀ := by
          change D₄.cell Xi₀ = _
          change D₄.cell Sig = _ at hSig
          have hs' : Finset.univ ⊆ D₄.scope Xi₀ := by
            have := hs; change (D₄.cell Sig).1 ⊆ _ at this; rw [hSig] at this; exact this
          have hg' : D₄.grade Xi₀ = 4 := by
            have := hg; change (D₄.cell Sig).2 = _ at this; rw [hSig] at this; exact this.symm
          exact Prod.ext (Finset.univ_subset_iff.mp hs') hg'
        refine ⟨Xi₀, rfl, ?_⟩
        unfold label₄; rw [ite_eq_left hSig]; exact bot_le
      · have hXi : ¬ mute₄ Xi₀ := by
          intro hXi
          apply hSig
          change D₄.cell Xi₀ = _ at hXi
          change D₄.cell Sig = _
          have hg' : D₄.grade Sig = 4 := by
            have := hg; change _ = (D₄.cell Xi₀).2 at this; rw [hXi] at this; exact this
          have hs' : D₄.scope Sig = Finset.univ := by
            apply Finset.eq_univ_of_card
            have := D₄.grade_le_card_scope Sig
            have h4' : (D₄.scope Sig).card ≤ 4 := (Finset.card_le_univ _).trans (by simp)
            rw [Fintype.card_fin]; omega
          exact Prod.ext hs' hg'
        obtain ⟨Xi, hcell, hle⟩ := hu.availability ⟨Sig, below_u3b hSig⟩ ⟨Xi₀, below_u3b hXi⟩ hs hg
        refine ⟨Xi.1, hcell, ?_⟩
        erw [rows₄_u3b, rows₄_u3b] at hle; exact hle

/-- **The coface relation**: the face restriction of `q₀` along the initial segment is `p₀`. -/
theorem isCoface₄ : IsCoface p₀ (q₀ H) := by
  change typeMap Fin.castSuccEmb (q₀ H) = some p₀
  rw [typeMap_eq_some _ _ vis₄]
  congr 1
  refine StageType.ext_of_components (congrArg CellScheme.plan hE₄) (congrArg CellScheme.card hE₄)
    (fun i => CellScheme.cell_cast_of_eq hE₄ i) (fun i => ?_) (fun Sig d => ?_)
  · change label₄ (toCell D₄ Fin.castSuccEmb vis₄ (Fin.cast hcard₄.symm i)) = p₀.label i
    erw [toCell_cast₄, label₄_castAdd]
  · exact rows₄_restrict Sig d _

/-! ### The inherited reference data and the fresh request -/

/-- The old singleton cell of the point `0`. -/
noncomputable def s0cell : Cell C₀ := family₀.e (.inl .s0)

theorem scope_s0cell : C₀.scope s0cell = {0} := by
  change (family₀.cellX (family₀.e.symm (family₀.e _))).1 = _
  rw [Equiv.symm_apply_apply]; rfl

theorem grade_s0cell : C₀.grade s0cell = 1 := by
  change (family₀.cellX (family₀.e.symm (family₀.e _))).2 = _
  rw [Equiv.symm_apply_apply]; rfl

theorem three_mem_newFaces : ({3} : Finset (Fin 4)) ∈ newFaces := by decide
theorem image_fold_three : ({3} : Finset (Fin 4)).image fold = {0} := by decide

/-- **The fresh cell**: the copy of the singleton cell at the new point. -/
noncomputable def s3copy : Cell D₄ :=
  Fin.natAdd C₀.card ((Fintype.equivFin New)
    (.inl ⟨(⟨{3}, three_mem_newFaces⟩, s0cell), by rw [scope_s0cell, image_fold_three]⟩))

theorem ret_s3copy : ret s3copy = s0cell := by
  unfold s3copy; rw [ret_natAdd, Equiv.symm_apply_apply]; rfl

theorem cell_s3copy : D₄.cell s3copy = ({3}, 1) := by
  unfold s3copy
  rw [D₄_cell_natAdd, Equiv.symm_apply_apply]
  change ({3}, C₀.grade s0cell) = _
  rw [grade_s0cell]

/-- **The inherited reference data**: threshold `3`, cap and trigger the old capped cell, the
old singleton cell as representative, one fresh request at the copied singleton: block `ω`,
offset `1`. -/
noncomputable def R₄ : FiniteReferenceData (Cell D₄) D₄.grade where
  N := 3
  cap := Fin.castAdd (Fintype.card New) a₂cell
  cap_grade := by rw [D₄_grade_castAdd, grade_a₂cell]
  trigger := Fin.castAdd (Fintype.card New) a₂cell
  rep _ := Fin.castAdd (Fintype.card New) s0cell
  requests := [⟨s3copy, Ordinal.omega0 * (1 : ℕ), 1⟩]
  req_grade_le r hr := by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    subst hr
    change D₄.grade s3copy ≤ 3
    rw [CellScheme.grade, cell_s3copy]; decide
  rep_grade_le r _ := by
    rw [D₄_grade_castAdd, grade_s0cell]; decide
  offset_lt r hr := by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    subst hr; decide

theorem p₀_label_a₂cell : p₀.label a₂cell = γ₀ := rowA₂_cap
theorem p₀_label_s0cell : p₀.label s0cell = ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) := rowA₂_s0

/-- Cells of the old scheme at the full grade-three index are the capped cells. -/
theorem old_full_three {x : family₀.X} (h : family₀.cellX x = (Finset.univ, 3)) :
    ∃ b : ↥family₀.S₃, x = .inr (.inr (.inr b)) := by
  rcases x with c | H' | s' | b
  · exact absurd (congrArg Prod.fst h) (Prop3.scope_ne_univ c)
  · exact absurd (congrArg Prod.snd h) (by decide : (1 : ℕ) ≠ 3)
  · exact absurd (congrArg Prod.snd h) (by decide : (2 : ℕ) ≠ 3)
  · exact ⟨b, rfl⟩

theorem v₀_le_η₁ : v₀ ≤ η₁ := by
  unfold v₀ η₁; rw [ofOrd_le_ofOrd]
  exact add_le_add_right
    (Nat.cast_le.mpr (by decide : (1 : ℕ) ≤ 3) : ((1 : ℕ) : Ordinal) ≤ (3 : ℕ)) _

/-- The value of an old grade-three row at the singleton cell is `ω + 1`. -/
theorem old_three_at_s0 (y : Cell C₀) (hy : C₀.cell y = (Finset.univ, 3))
    (hd : GradedLe (C₀.cell s0cell) (C₀.cell y)) :
    family₀.rows.E y ⟨s0cell, hd⟩ = ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) := by
  have hy' : family₀.cellX (family₀.e.symm y) = (Finset.univ, 3) := by
    rw [← Family.cell_eq]; exact hy
  obtain ⟨b, hb⟩ := old_full_three hy'
  change family₀.rowX (family₀.e.symm y) (family₀.e.symm (family₀.e (.inl .s0))) = _
  rw [Equiv.symm_apply_apply, hb, Family.rowX_a_inl]
  rcases mem_S₃_cases b.2 with hb' | hb' <;> rw [hb']
  · change min (t₀.F .s0) η₁ = _
    rw [t₀_F_eq (by decide)]; exact min_eq_left v₀_le_η₁
  · change min (t₀.F .s0) γ₀ = _
    rw [t₀_F_eq (by decide)]; exact min_eq_left v₀_le_γ₀

theorem evr_omega_add_one :
    extVisibilityReplace (ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ))) 3 1 =
      ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) := by
  rw [extVisibilityReplace_ofOrd, visibilityReplace,
    ite_eq_left (by rw [finitePart_mul_add]; decide),
    ordinalReplace, limitPart_omega_add_one]

/-- **The readback inputs** for the four-point context, with the fresh request at the copied
singleton and every controller at `(univ, 3)` correct. -/
noncomputable def inputs₄ : ReadbackInputs (extendsDomain₄ H) (q₀ H).label R₄ where
  trigger_grade_le_m := by
    change D₄.grade (Fin.castAdd _ a₂cell) ≤ 3
    rw [D₄_grade_castAdd, grade_a₂cell]
  trigger_grade_le_N := by
    change D₄.grade (Fin.castAdd _ a₂cell) ≤ 3
    rw [D₄_grade_castAdd, grade_a₂cell]
  trigger_pattern := by
    change label₄ (Fin.castAdd _ a₂cell) ≠ ⊥
    rw [label₄_castAdd, p₀_label_a₂cell]; exact ofOrd_ne_bot _
  capBase := a₂cell
  cap_eq := (cellOf₄ H a₂cell).symm
  cap_dom r hr := by
    simp only [R₄, List.mem_cons, List.not_mem_nil, or_false] at hr
    subst hr
    change ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) < p₀.label a₂cell
    rw [p₀_label_a₂cell]; unfold γ₀; rw [ofOrd_lt_ofOrd]
    exact add_lt_add_right
      (Nat.cast_lt.mpr (by decide : (1 : ℕ) < 4) : ((1 : ℕ) : Ordinal) < (4 : ℕ)) _
  repBase _ := s0cell
  repOff _ := 1
  rep_eq r _ := (cellOf₄ H s0cell).symm
  rep_label r hr := by
    simp only [R₄, List.mem_cons, List.not_mem_nil, or_false] at hr
    subst hr
    exact p₀_label_s0cell
  rep_off_lt r _ := by change (1 : ℕ) < 3; decide
  rep_le_cap r _ := by rw [p₀_label_s0cell, p₀_label_a₂cell]; exact v₀_le_γ₀
  block_limit r hr := by
    simp only [R₄, List.mem_cons, List.not_mem_nil, or_false] at hr
    subst hr
    exact limitPart_mul_nat _
  controller_exists := ⟨u3b, cell_u3b⟩
  rows_correct Ξ hΞ := by
    intro _ r hr
    simp only [R₄, List.mem_cons, List.not_mem_nil, or_false] at hr
    subst hr
    -- both the fresh cell and the representative read the old row at the singleton cell
    have hΞn : ¬ mute₄ Ξ := by
      intro h; change D₄.cell Ξ = _ at h; rw [hΞ] at h
      have h4 : R₄.N = 4 := congrArg Prod.snd h
      exact absurd h4 (by decide : ¬ ((3 : ℕ) = 4))
    have hbelow : ∀ d : Cell D₄, D₄.grade d ≤ 3 → GradedLe (D₄.cell d) (D₄.cell Ξ) := fun d hd => by
      rw [hΞ]; exact ⟨Finset.subset_univ _, hd⟩
    have hΘ : D₄.grade s3copy ≤ 3 := by rw [CellScheme.grade, cell_s3copy]; decide
    have hrep : D₄.grade (Fin.castAdd (Fintype.card New) s0cell) ≤ 3 := by
      rw [D₄_grade_castAdd, grade_s0cell]; decide
    have hretΞ : C₀.cell (ret Ξ) = (Finset.univ, 3) := by
      have h1 : C₀.scope (ret Ξ) = Finset.univ := by
        rw [scope_ret Ξ hΞn, show D₄.scope Ξ = Finset.univ from congrArg Prod.fst hΞ,
          image_fold_univ]
      have h2 : C₀.grade (ret Ξ) = 3 := by
        rw [← grade_ret Ξ hΞn]; exact congrArg Prod.snd hΞ
      exact Prod.ext h1 h2
    have hval : ∀ (d : Cell D₄) (hd : D₄.grade d ≤ 3), ret d = s0cell →
        (semScheme₄ H).rowOf Ξ d = ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) := fun d hd hret => by
      rw [SemScheme.rowOf_of_le _ _ (hbelow d hd)]
      change rows₄.E Ξ ⟨d, _⟩ = _
      erw [rows₄_E_of_not_mute hΞn]
      change family₀.rows.E (ret Ξ) ⟨ret d, _⟩ = _
      have hd' : GradedLe (C₀.cell s0cell) (C₀.cell (ret Ξ)) := by
        rw [hretΞ]
        exact ⟨Finset.subset_univ _, by change C₀.grade s0cell ≤ 3; rw [grade_s0cell]; decide⟩
      rw [family₀.rows.E_congr rfl hret (hd := hd')]
      exact old_three_at_s0 (ret Ξ) hretΞ hd'
    change min ((semScheme₄ H).rowOf Ξ s3copy) _ =
      min (extVisibilityReplace ((semScheme₄ H).rowOf Ξ (Fin.castAdd _ s0cell)) 3 1) _
    rw [hval s3copy hΘ ret_s3copy, hval _ hrep (ret_castAdd s0cell), evr_omega_add_one]

/-- **The universal fresh readback**: every coface of `p₀` on the four-point domain with the
`⊥`-pattern of `q₀` reads `ω + 1` at the fresh cell. -/
theorem readback₄ (q : S stage 4) (hqD : q.scheme = semScheme₄ H)
    (hpat : ∀ Θ : (semScheme₄ H).scheme.below (Finset.univ, 3),
      q.label (SemScheme.castCell hqD.symm Θ.1) = ⊥ ↔ label₄ Θ.1 = ⊥)
    (hq : IsCoface p₀ q) :
    q.label (SemScheme.castCell hqD.symm s3copy) = ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) := by
  have := (inputs₄ H).readback q hqD hpat hq ⟨s3copy, Ordinal.omega0 * (1 : ℕ), 1⟩
    (List.mem_singleton_self _)
  exact this

theorem castCell_q₀ (h : semScheme₄ H = (q₀ H).scheme) (d : Cell (semScheme₄ H).scheme) :
    SemScheme.castCell h d = d := Fin.ext rfl

/-- The realization: `q₀` itself, with the trigger active. -/
theorem q₀_readback : (q₀ H).label s3copy = ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) := by
  have := readback₄ H (q₀ H) rfl (fun Θ => by rw [castCell_q₀]; exact Iff.rfl) (isCoface₄ H)
  rwa [castCell_q₀] at this

theorem q₀_trigger : (q₀ H).label R₄.trigger ≠ ⊥ := (inputs₄ H).trigger_pattern

/-! ## Part 5 — the scope-changing cases: reduction to old bountifulness through rigidity -/

/-- Respect transports along an equality of graded pairs. -/
theorem RespectsSemanticsBelow.cast {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {BJ BJ' : Finset ι × ℕ} (h : BJ = BJ') {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) :
    RespectsSemanticsBelow sem BJ' (fun d => r ⟨d.1, by rw [h]; exact d.2⟩) := by
  subst h
  exact hr

/-- The old cells inside a full-scope lower set. -/
noncomputable def toOld (j : ℕ) (d : C₀.below (Finset.univ, j)) : D₄.below (Finset.univ, j) :=
  ⟨Fin.castAdd (Fintype.card New) d.1, by
    rw [D₄_cell_castAdd]; exact ⟨Finset.subset_univ _, d.2.2⟩⟩

theorem toOld_val (j : ℕ) (d : C₀.below (Finset.univ, j)) :
    (toOld j d).1 = Fin.castAdd (Fintype.card New) d.1 := rfl

/-- A cell of the four-point scheme with a pushed graded index is an old cell of that index. -/
theorem old_of_cell_push {x : Cell D₄} {y : Cell C₀}
    (h : D₄.cell x = pushGraded Fin.castSuccEmb (C₀.cell y)) :
    ∃ i : Cell C₀, x = Fin.castAdd (Fintype.card New) i ∧ C₀.cell i = C₀.cell y := by
  have hvis : D₄.scope x ⊆ Finset.univ.image Fin.castSuccEmb := by
    change (D₄.cell x).1 ⊆ _
    rw [h]
    exact Finset.image_subset_image (Finset.subset_univ _)
  obtain ⟨i, rfl⟩ := (CellScheme.extendOneWith_scope_subset_iff newCell₄_last x).mp hvis
  rw [D₄_cell_castAdd] at h
  exact ⟨i, rfl, CellScheme.restrictFace.pushGraded_injective _ h⟩

/-- **Restriction to the old cells** of a respecting labelling of a full-scope lower set respects
the old semantics (old cells below old cells are old; availability witnesses at old indices are
old). -/
theorem restrict_old_respects {j : ℕ} {q : D₄.below (Finset.univ, j) → ExtOrd}
    (hq : RespectsSemanticsBelow rows₄ (Finset.univ, j) q) :
    RespectsSemanticsBelow family₀.rows (Finset.univ, j) (q ∘ toOld j) where
  orderly d := by
    have := hq.orderly (toOld j d)
    dsimp only at this ⊢
    rw [toOld_val, D₄_grade_castAdd] at this
    exact this
  locality Sig := by
    let φ : C₀.below (C₀.cell Sig.1) → D₄.below (D₄.cell (toOld j Sig).1) := fun d =>
      ⟨Fin.castAdd _ d.1, by
        rw [toOld_val, D₄_cell_castAdd, D₄_cell_castAdd]
        exact (CellScheme.restrictFace.gradedLe_pushGraded_iff _).mpr d.2⟩
    have key := (hq.locality (toOld j Sig)).reindex φ
    refine transformsTo_congr ?_ ?_ ?_ key
    · funext d
      change D₄.grade (Fin.castAdd _ d.1) = C₀.grade d.1
      exact D₄_grade_castAdd d.1
    · funext d
      change rows₄.E (Fin.castAdd _ Sig.1) (φ d) = family₀.rows.E Sig.1 d
      erw [rows₄_E_of_not_mute (not_mute_castAdd Sig.1)]
      change family₀.rows.E (ret (Fin.castAdd _ Sig.1)) ⟨ret (Fin.castAdd _ d.1), _⟩ = _
      exact family₀.rows.E_congr (ret_castAdd Sig.1) (ret_castAdd d.1)
    · funext d
      rfl
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hcell, hle⟩ := hq.availability (toOld j Sig) (toOld j Xi₀)
      (by change D₄.scope (Fin.castAdd _ Sig.1) ⊆ D₄.scope (Fin.castAdd _ Xi₀.1)
          rw [D₄_scope_castAdd, D₄_scope_castAdd]; exact Finset.image_subset_image hs)
      (by change D₄.grade (Fin.castAdd _ Sig.1) = D₄.grade (Fin.castAdd _ Xi₀.1)
          rw [D₄_grade_castAdd, D₄_grade_castAdd]; exact hg)
    have hcell' : D₄.cell Xi.1 = pushGraded Fin.castSuccEmb (C₀.cell Xi₀.1) := by
      rw [hcell, toOld_val, D₄_cell_castAdd]
    obtain ⟨y, hy, hcy⟩ := old_of_cell_push hcell'
    have hy₂ : GradedLe (C₀.cell y) (Finset.univ, j) := by
      have := Xi.2
      rw [hy, D₄_cell_castAdd] at this
      exact ⟨Finset.subset_univ _, this.2⟩
    refine ⟨⟨y, hy₂⟩, hcy, ?_⟩
    have e : toOld j ⟨y, hy₂⟩ = Xi := Subtype.ext hy.symm
    change q (toOld j Sig) ≤ q (toOld j ⟨y, hy₂⟩)
    rw [e]; exact hle

/-- **Rigidity**: every respecting labelling of a full-scope lower set of grade at most three takes
the same value at a cell and at the old cell it retracts to. -/
def Rigidity₄ : Prop :=
  ∀ (j : ℕ) (hj : j ≤ 3) (q : D₄.below (Finset.univ, j) → ExtOrd),
    RespectsSemanticsBelow rows₄ (Finset.univ, j) q →
    ∀ x : D₄.below (Finset.univ, j),
      q x = q ⟨Fin.castAdd (Fintype.card New) (ret x.1), by
        rw [D₄_cell_castAdd]
        refine ⟨Finset.subset_univ _, ?_⟩
        change C₀.grade (ret x.1) ≤ j
        rw [← grade_ret x.1 (not_mute_of_proper' hj x)]
        exact x.2.2⟩

/-- The scope-changing cases of grade at most three, from rigidity. -/
theorem properToFull₄_low_of_rigidity (R : Rigidity₄) (CI : Finset (Fin 4) × ℕ) (j : ℕ)
    (hj3 : j ≤ 3) (hCI : CI ∈ Plan.gradedPlan plan₄) (hC : CI.1 ≠ Finset.univ)
    (hj : (Finset.univ, j) ∈ Plan.gradedPlan plan₄) (h : GradedLe CI (Finset.univ, j))
    (p : D₄.below CI → ExtOrd) (q : D₄.below (Finset.univ, j) → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow rows₄ CI p) (hq : RespectsSemanticsBelow rows₄ (Finset.univ, j) q)
    (hγ : extVisibilityReplace γ j j = γ)
    (hagree : ∀ d : D₄.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D₄.below (Finset.univ, j) → ExtOrd, RespectsSemanticsBelow rows₄ (Finset.univ, j) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D₄.below CI, q' (CellScheme.below.mono h d) = p d) := by
  obtain ⟨C, i⟩ := CI
  dsimp only at hC
  have hCp : C ∈ plan₄ := (Plan.mem_gradedPlan.mp hCI).1
  -- the old lower sets
  have hfoldC : (C.image fold, i) ∈ Plan.gradedPlan Prop3.plan := by
    obtain ⟨-, hi0, hiC⟩ := Plan.mem_gradedPlan.mp hCI
    exact Plan.mem_gradedPlan.mpr ⟨fold_mem_plan C hCp hC, hi0, by
      change i ≤ (C.image fold).card; rw [card_fold_proper C hCp hC]; exact hiC⟩
  have hunivj : (Finset.univ, j) ∈ Plan.gradedPlan Prop3.plan := by
    obtain ⟨-, hj0, -⟩ := Plan.mem_gradedPlan.mp hj
    exact Plan.mem_gradedPlan.mpr ⟨C₀.isPlan.domain_mem, hj0, by
      change j ≤ (Finset.univ : Finset (Fin 3)).card
      rw [Finset.card_univ, Fintype.card_fin]; exact hj3⟩
  have h' : GradedLe (C.image fold, i) (Finset.univ, j) := ⟨Finset.subset_univ _, h.2⟩
  -- the old data
  let e := eProper (j := i) hCp hC
  have hp' : RespectsSemanticsBelow family₀.rows (C.image fold, i) (p ∘ e.symm) :=
    RespectsSemanticsBelow.of_pullback (not_mute_of_proper hC) e (eProper_val hCp hC)
      (hle_proper hCp hC) hp
  have hq' := restrict_old_respects hq
  -- old agreement, through rigidity
  have hag' : ∀ d' : C₀.below (C.image fold, i),
      min ((q ∘ toOld j) (CellScheme.below.mono h' d')) γ = min ((p ∘ e.symm) d') γ := by
    intro d'
    have hr := R j hj3 q hq (CellScheme.below.mono h (e.symm d'))
    have hret : ret (CellScheme.below.mono h (e.symm d')).1 = d'.1 :=
      ret_symm_val e (eProper_val hCp hC) d'
    change min (q (toOld j (CellScheme.below.mono h' d'))) γ = min (p (e.symm d')) γ
    rw [← hagree (e.symm d'), hr]
    congr 2
    apply Subtype.ext
    change Fin.castAdd _ d'.1 = Fin.castAdd _ (ret (CellScheme.below.mono h (e.symm d')).1)
    rw [hret]
  -- the old extension: by old bountifulness, or `p` itself when the pairs coincide
  obtain ⟨p₁, hp₁, hp₁γ, hp₁ext⟩ : ∃ p₁ : C₀.below (Finset.univ, j) → ExtOrd,
      RespectsSemanticsBelow family₀.rows (Finset.univ, j) p₁ ∧
      (∀ d, min (p₁ d) γ = min ((q ∘ toOld j) d) γ) ∧
      (∀ d : C₀.below (C.image fold, i), p₁ (CellScheme.below.mono h' d) = (p ∘ e.symm) d) := by
    by_cases hne' : (C.image fold, i) = (Finset.univ, j)
    · refine ⟨fun d => (p ∘ e.symm) ⟨d.1, by rw [hne']; exact d.2⟩, ?_, ?_, ?_⟩
      · have := RespectsSemanticsBelow.cast hne' hp'
        exact this
      · intro d
        have := hag' ⟨d.1, by rw [hne']; exact d.2⟩
        exact this.symm
      · intro d; rfl
    · exact semScheme₀.bountiful _ _ hfoldC hunivj h' hne' (p ∘ e.symm) (q ∘ toOld j) γ hp' hq'
        hγ hag'
  -- the pullback of the old extension
  have hretB : ∀ a : D₄.below (Finset.univ, j), GradedLe (C₀.cell (ret a.1)) (Finset.univ, j) := by
    intro a
    refine ⟨Finset.subset_univ _, ?_⟩
    change C₀.grade (ret a.1) ≤ j
    rw [← grade_ret a.1 (not_mute_of_proper' hj3 a)]
    exact a.2.2
  refine ⟨fun a => p₁ ⟨ret a.1, hretB a⟩,
    RespectsSemanticsBelow.pullback_of_sect (not_mute_of_proper' hj3) hretB hsect₄ hp₁, ?_, ?_⟩
  · intro x
    rw [R j hj3 q hq x]
    exact hp₁γ ⟨ret x.1, hretB x⟩
  · intro d
    have h2 := hp₁ext (e d)
    change p₁ (CellScheme.below.mono h' (e d)) = p (e.symm (e d)) at h2
    rw [e.symm_apply_apply] at h2
    have e3 : (⟨ret (CellScheme.below.mono h d).1, hretB _⟩ : C₀.below (Finset.univ, j)) =
        CellScheme.below.mono h' (e d) := by
      apply Subtype.ext
      change ret d.1 = (e d).1
      rw [eProper_val]
    change p₁ ⟨ret (CellScheme.below.mono h d).1, hretB _⟩ = p d
    rw [e3]; exact h2

/-- **The scope-changing cases from rigidity**: grade four by the general full-scope extension. -/
theorem properToFull₄_of_rigidity (R : Rigidity₄) : ProperToFull₄ := by
  intro CI j hCI hC hj h p q γ hp hq hγ hagree
  by_cases hj3 : j ≤ 3
  · exact properToFull₄_low_of_rigidity R CI j hj3 hCI hC hj h p q γ hp hq hγ hagree
  · have hj4 : j = 4 := by
      obtain ⟨-, -, hjc⟩ := Plan.mem_gradedPlan.mp hj
      change j ≤ (Finset.univ : Finset (Fin 4)).card at hjc
      rw [Finset.card_univ, Fintype.card_fin] at hjc
      omega
    subst hj4
    have h₃ : GradedLe ((Finset.univ : Finset (Fin 4)), 3) (Finset.univ, 4) :=
      ⟨Finset.Subset.refl _, by omega⟩
    have hC3 : GradedLe CI (Finset.univ, 3) := by
      refine ⟨Finset.subset_univ _, ?_⟩
      obtain ⟨-, -, hiC⟩ := Plan.mem_gradedPlan.mp hCI
      have h4 : CI.1.card ≤ 4 := (Finset.card_le_univ _).trans (by simp)
      have hne4 : CI.1.card ≠ 4 := fun e =>
        hC (Finset.eq_univ_of_card _ (by rw [Fintype.card_fin]; exact e))
      exact hiC.trans (by omega)
    have hu3 : ((Finset.univ : Finset (Fin 4)), 3) ∈ Plan.gradedPlan plan₄ :=
      Plan.mem_gradedPlan.mpr ⟨by decide, by decide, by decide⟩
    obtain ⟨q₃, hq₃, hq₃γ, hq₃ext⟩ := properToFull₄_low_of_rigidity R CI 3 le_rfl hCI hC hu3 hC3
      p (fun d => q (CellScheme.below.mono h₃ d)) γ hp (hq.mono h₃)
      ((show SelfVis 4 γ from hγ).mono (by omega)) (fun d => hagree d)
    obtain ⟨q', hq', hq'γ, hq'ext⟩ := bountiful_full_scope rows₄ h₃ q₃ q γ hq₃ hq hγ
      (fun d => (hq₃γ d).symm)
    refine ⟨q', hq', hq'γ, fun d => ?_⟩
    have e : CellScheme.below.mono h d =
        CellScheme.below.mono h₃ (CellScheme.below.mono hC3 d) := rfl
    rw [e, hq'ext, hq₃ext]

/-- **Rigidity — uniqueness of extension over a fixed old labelling**: every respecting labelling
of a full-scope lower set of grade at most three agrees at a cell and at its retraction, by the
controller-probe lemma with the copy and its original, whose controller readings agree by the
pullback definition. -/
theorem rigidity₄ : Rigidity₄ := by
  intro j hj q hq x
  let y : D₄.below (Finset.univ, j) :=
    ⟨Fin.castAdd (Fintype.card New) (ret x.1), by
      rw [D₄_cell_castAdd]
      refine ⟨Finset.subset_univ _, ?_⟩
      change C₀.grade (ret x.1) ≤ j
      rw [← grade_ret x.1 (not_mute_of_proper' hj x)]
      exact x.2.2⟩
  change q x = q y
  apply hq.eq_of_controller_probes x y
  · change D₄.grade x.1 = D₄.grade (Fin.castAdd (Fintype.card New) (ret x.1))
    rw [D₄_grade_castAdd]
    exact grade_ret x.1 (not_mute_of_proper' hj x)
  · obtain ⟨c, hc⟩ := D₄_complete (Finset.univ, D₄.grade x.1)
      (Plan.mem_gradedPlan.mpr ⟨D₄.isPlan.domain_mem, D₄.grade_pos x.1,
        (x.2.2.trans hj).trans (by decide : 3 ≤ (Finset.univ : Finset (Fin 4)).card)⟩)
    exact ⟨⟨c, by rw [hc]; exact ⟨Finset.Subset.refl _, x.2.2⟩⟩, hc⟩
  · intro c hx hy hc
    have hret : ret x.1 = ret y.1 := (ret_castAdd (ret x.1)).symm
    exact (rows₄_E_of_not_mute (not_mute_of_proper' hj c) ⟨x.1, hx⟩).trans
      ((family₀.rows.E_congr rfl hret).trans
        (rows₄_E_of_not_mute (not_mute_of_proper' hj c) ⟨y.1, hy⟩).symm)

/-- **The scope-changing cases**, unconditionally. -/
theorem properToFull₄ : ProperToFull₄ := properToFull₄_of_rigidity rigidity₄

/-! ## The endpoint: the legal duplication extension

A **legal duplication extension**: the fourth point duplicates the point `0`; the four-point domain
with its associated semantics is unconditional (`fourPointDomain`: coded, complete, consistent,
bountiful); it extends the old labelled type with literal old-face preservation
(`extendsDomain_fourPoint`, `isCoface_fourPoint`); and the fresh cell reads back universally
(`readback_fourPoint`: every coface with the `⊥`-pattern of the coface `fourPointCoface` reads
`ω + 1` at the copied singleton), realized by the coface with the trigger active
(`fourPointCoface_readback`, `fourPointCoface_trigger`).

**Scope.**  The extension forces the copied cell's label to equal its original's (uniqueness of
extension over a fixed old labelling).  It does not support independently prescribed fresh
labels, arbitrary requests, or realization inside two fixed models. -/

/-- **The four-point domain with its associated semantics**, unconditional. -/
noncomputable def fourPointDomain : SemScheme 4 := semScheme₄ properToFull₄

theorem fourPointDomain_scheme : fourPointDomain.scheme = D₄ := rfl
theorem fourPointDomain_rows : fourPointDomain.rows = rows₄ := rfl

/-- Literal face readback, unconditional. -/
theorem extendsDomain_fourPoint : ExtendsDomain p₀ fourPointDomain := extendsDomain₄ properToFull₄

/-- The coface, unconditional. -/
noncomputable def fourPointCoface : S stage 4 := q₀ properToFull₄

theorem isCoface_fourPoint : IsCoface p₀ fourPointCoface := isCoface₄ properToFull₄

/-- The readback inputs with the inherited reference data, unconditional. -/
noncomputable def fourPointInputs :
    ReadbackInputs extendsDomain_fourPoint fourPointCoface.label R₄ :=
  inputs₄ properToFull₄

/-- **Universal fresh readback**: every coface of `p₀` on the four-point domain with the
`⊥`-pattern of the coface reads `ω + 1` at the copied singleton. -/
theorem readback_fourPoint (q : S stage 4) (hqD : q.scheme = fourPointDomain)
    (hpat : ∀ Θ : fourPointDomain.scheme.below (Finset.univ, 3),
      q.label (SemScheme.castCell hqD.symm Θ.1) = ⊥ ↔ label₄ Θ.1 = ⊥)
    (hq : IsCoface p₀ q) :
    q.label (SemScheme.castCell hqD.symm s3copy) = ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) :=
  readback₄ properToFull₄ q hqD hpat hq

/-- The realization, with the trigger active. -/
theorem fourPointCoface_readback :
    fourPointCoface.label s3copy = ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) :=
  q₀_readback properToFull₄

theorem fourPointCoface_trigger : fourPointCoface.label R₄.trigger ≠ ⊥ := q₀_trigger properToFull₄

end FourPoint

end VaughtConjecture.Knight

end

end _Consolidated_012
