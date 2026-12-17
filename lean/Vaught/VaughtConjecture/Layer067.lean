/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer009
public import VaughtConjecture.Layer059

/-!
# `VaughtConjecture.Layer067`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.GradeTwoBountifulTest
section _Consolidated_001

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

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GradeTwoInvariant
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GradeTwoAgreeingMember
section _Consolidated_003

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

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GradeTwoReadOneStable
section _Consolidated_004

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

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GradeTwoCodedBountiful
section _Consolidated_005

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

end _Consolidated_005
