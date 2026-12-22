/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer036
public import VaughtConjecture.Layer041
public import VaughtConjecture.Layer109
public import VaughtConjecture.Layer135
public import VaughtConjecture.Layer140
public import VaughtConjecture.Layer141

/-!
# `VaughtConjecture.Layer143`

DAG-level consolidated bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.GrowthMixedGradeOne
section _Consolidated_001

/-! # The grade-one mixed case on the replicated growth carrier

On the replicated growth carrier over **any** installed layer `P` (the grade-one lower domain is
the literal padded base on every layer, through `P.baseMap`), for an eligible mixed scope `U`
(`U = A` or `Mixed B C U`, `U` in the plan) and an **arbitrary** lawful section `p` below
`(U, 1)`:

* **Recognition** (`exists_spare_chart`, `shadowSup_eq_spare`, `original_readback_one`): the
  maximal spare copy at `U` carries a chart `τ` through grade one reading every padded copy
  exactly and every present original as the rank-coded source of its field; the uncapped
  complete-field vector `B_p f` is `τ (source rungs (rank_a f))` on every field, present, hidden
  or future.
* **Extension** (`extension`, `extension_lawful`, `extension_original`, `extension_auxiliary`,
  `extension_restrict`): the section `τ ∘ ladderRow (spare a)` on the padded base — hidden
  originals receive their recognized field values, every auxiliary receives the value of its
  actual `U`-copy — is lawful on the base (`RelativeLadderLayer.ladder_respects` transported
  by finite bottom reflection), hence on `P` (`base_respects`), hence duplicated on the whole
  replicated carrier (`ScopeReplicationLifting.duplicate_lawful`); it restricts to `p` literally.
* **Uniqueness** (`eq_of_restriction`): two lawful sections below `(A, 1)` agreeing on the
  `U`-copies agree everywhere: auxiliaries by `ScopeReplicationRestriction.auxiliary_eq`,
  originals through the full-scope recognition of each.
* **The capped lift** (`cappedLift`, `cappedLift_built`): `ExtensionInjectivity` gives
  `CoatomBoundaryExtension.CappedLift` for `(U, 1) ≤ (A, 1)` at every permitted cap, bottom and
  top included, on every installed layer and in particular on every built carrier.

The zero section, literal top, unused rungs and long tips are covered: nothing is assumed of `p`
beyond lawfulness, and no admission or activation hypothesis enters.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GrowthMixedGradeOne

open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open SupportLadderRows LadderScalarRendering SharpWitnessComposition
open GrowthPaddedContract ScopeReplicationCarrier

noncomputable section

theorem one_le_card {ι : Type*} {A B C U : Finset ι} (hA : 2 ≤ A.card)
    (hm : U = A ∨ Mixed B C U) : 1 ≤ U.card := by
  rcases hm with rfl | hm
  · omega
  · exact Finset.card_pos.mpr (Finset.ne_empty_iff_nonempty.mp
      (fun h => hm.1 (h ▸ Finset.empty_subset _)))

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  {k : ℕ} (P : Layer I X T hA hB hC k)

local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "Pt" => RelativeLadderLayer.Point (X := Fld) (Q := Catalogue X 1)
local notation "ranks₁" => RelativeLadderLayer.ranks (fields X 1)
local notation "rungs" => RelativeLadderLayer.rungs (X := Fld)
local notation "spare" => SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I)
local notation "Base" => GrowthPaddedContract.base I X T hA hB hC
local notation "BaseRows" => GrowthPaddedContract.baseRows I X T hA hB hC
local notation "Carrier" => GrowthReplicatedRows.carrier P
local notation "Rows" => GrowthReplicatedRows.rows P
local notation "eraseP" => GrowthReplicatedRows.erase P
local notation "coverP" => GrowthReplicatedRows.proper_covered P
local notation "addedB" => RelativeLadderLayer.added I.boundary (GrowthLeafRecognition.card_pos hA)
local notation "oldB" => RelativeLadderLayer.old I.boundary (GrowthLeafRecognition.card_pos hA)
local notation "ladderRow₁" =>
  RelativeLadderLayer.ladderRow I.boundary (GrowthLeafRecognition.card_pos hA)
    (GrowthOrderedBase.field I) (fields X 1)

/-! ## The grade-one geometry of an installed layer -/

theorem base_added_cell (v : Pt) : CellScheme.cell Base (addedB v) = (A, 1) :=
  RelativeLadderLayer.added_index I.boundary (GrowthLeafRecognition.card_pos hA) v

theorem base_old_cell (d : Cell I.boundary) : CellScheme.cell Base (oldB d) = I.boundary.cell d :=
  RelativeLadderLayer.old_index I.boundary (GrowthLeafRecognition.card_pos hA) d

theorem carrier_added_cell (v : Pt) : P.carrier.cell (P.baseMap (addedB v)) = (A, 1) :=
  (P.base_index _).trans (base_added_cell I X T hA hB hC v)

theorem carrier_old_cell (d : Cell I.boundary) :
    P.carrier.cell (P.baseMap (oldB d)) = I.boundary.cell d :=
  (P.base_index _).trans (base_old_cell I X T hA hB hC d)

/-- Every cell of grade at most one is a base cell. -/
theorem eq_baseMap_of_grade_le_one (c : Cell P.carrier) (hc : P.carrier.grade c ≤ 1) :
    ∃ b, c = P.baseMap b := by
  rcases P.cases c with h | ⟨_, hg, _⟩
  · exact h
  · omega

/-- Every full-scope grade-one cell is the image of a padded point. -/
theorem eq_added_of_full_one (c : Cell P.carrier) (hc : P.carrier.cell c = (A, 1)) :
    ∃ v : Pt, c = P.baseMap (addedB v) := by
  obtain ⟨b, rfl⟩ := eq_baseMap_of_grade_le_one I X T hA hB hC P c
    (by change (P.carrier.cell _).2 ≤ 1; rw [hc])
  rcases RelativeLadderLayer.cell_cases I.boundary (GrowthLeafRecognition.card_pos hA) b with
    ⟨d, rfl⟩ | ⟨v, rfl⟩
  · exfalso
    apply GrowthOrderedBase.proper I hB hC d
    exact (congrArg Prod.fst (carrier_old_cell I X T hA hB hC P d)).symm.trans
      (congrArg Prod.fst hc)
  · exact ⟨v, rfl⟩

/-! ## Occurrences at an eligible mixed scope -/

variable (U : Finset ι) (hU : U ∈ P.carrier.plan) (hm : U = A ∨ Mixed B C U)

theorem scope_added (v : Pt) : P.carrier.scope (P.baseMap (addedB v)) = A := by
  change (P.carrier.cell _).1 = A
  rw [carrier_added_cell]

theorem grade_added (v : Pt) : P.carrier.grade (P.baseMap (addedB v)) = 1 := by
  change (P.carrier.cell _).2 = 1
  rw [carrier_added_cell]

include hm in
theorem grade_added_le (v : Pt) : P.carrier.grade (P.baseMap (addedB v)) ≤ U.card := by
  rw [grade_added]; exact one_le_card hA hm

/-- The copy at `U` of a padded point. -/
def ladderAt (v : Pt) : CellScheme.below Carrier (U, 1) :=
  ⟨atScope P.carrier B C U hU hm (P.baseMap (addedB v)) (scope_added I X T hA hB hC P v)
      (grade_added_le I X T hA hB hC P U hm v), by
    rw [atScope_index, grade_added]
    exact GradedLe.refl _⟩

theorem ladder_index (v : Pt) :
    CellScheme.cell Carrier (ladderAt I X T hA hB hC P U hU hm v).1 = (U, 1) := by
  unfold ladderAt
  rw [atScope_index, grade_added]

theorem erase_ladder (v : Pt) :
    eraseP (ladderAt I X T hA hB hC P U hU hm v).1 = P.baseMap (addedB v) :=
  erase_atScope P.carrier B C U hU hm (P.baseMap (addedB v)) (scope_added I X T hA hB hC P v)
    (grade_added_le I X T hA hB hC P U hm v)

/-- A padded copy below a padded copy. -/
def ladderBelow (c v : Pt) :
    CellScheme.below Carrier (CellScheme.cell Carrier (ladderAt I X T hA hB hC P U hU hm c).1) :=
  ⟨(ladderAt I X T hA hB hC P U hU hm v).1, by
    rw [ladder_index, ladder_index]; exact GradedLe.refl _⟩

/-- The inherited row of a padded copy at a padded copy is the actual ladder row. -/
theorem row_ladder (c v : Pt) :
    Semantics.E Rows (ladderAt I X T hA hB hC P U hU hm c).1
      (ladderBelow I X T hA hB hC P U hU hm c v) = SupportLadderRows.row ranks₁ c v := by
  have hv : GradedLe (CellScheme.cell Base (addedB v)) (CellScheme.cell Base (addedB c)) := by
    rw [base_added_cell, base_added_cell]; exact GradedLe.refl _
  have h1 : Semantics.E Rows (ladderAt I X T hA hB hC P U hU hm c).1
      (ladderBelow I X T hA hB hC P U hU hm c v) =
      P.rows.E (P.baseMap (addedB c)) ⟨P.baseMap (⟨addedB v, hv⟩ :
        CellScheme.below Base (CellScheme.cell Base (addedB c))).1,
        by simpa only [P.base_index] using hv⟩ :=
    P.rows.E_congr (erase_ladder I X T hA hB hC P U hU hm c)
      (erase_ladder I X T hA hB hC P U hU hm v)
  rw [h1, P.base_row (addedB c) ⟨addedB v, hv⟩]
  have h2 : ladderRow₁ c (addedB v) = SupportLadderRows.row ranks₁ c v := by
    change SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ c)
      (RelativeLadderLayer.rankIndex I.boundary (GrowthLeafRecognition.card_pos hA)
        (GrowthOrderedBase.field I) (fields X 1) (SupportLadderRows.parent c) (addedB v)) = _
    rw [RelativeLadderLayer.rankIndex_added]
    rfl
  exact (RelativeLadderLayer.row_added I.boundary I.rows (GrowthLeafRecognition.card_pos hA)
    (GrowthOrderedBase.field I) (fields X 1) (GrowthOrderedBase.proper I hB hC) c
    ⟨addedB v, hv⟩).trans h2

/-- The inherited row of a padded copy at a present original is the rank-coded source. -/
theorem row_ladder_original (v : Pt) (z : CellScheme.below Carrier (U, 1)) (d : Cell I.boundary)
    (hz : eraseP z.1 = P.baseMap (oldB d)) :
    Semantics.E Rows (ladderAt I X T hA hB hC P U hU hm v).1
      ⟨z.1, by rw [ladder_index]; exact z.2⟩ =
      SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ v)
        (ranks₁ (SupportLadderRows.parent v) (GrowthOrderedBase.field I d)) := by
  have hgd : I.boundary.grade d ≤ 1 := by
    have he := erase_grade P.carrier B C z.1
    change P.carrier.grade (eraseP z.1) = CellScheme.grade Carrier z.1 at he
    rw [hz] at he
    have h1 := congrArg Prod.snd (carrier_old_cell I X T hA hB hC P d)
    change P.carrier.grade (P.baseMap (oldB d)) = I.boundary.grade d at h1
    have h2 : CellScheme.grade Carrier z.1 ≤ 1 := z.2.2
    omega
  have hd : GradedLe (CellScheme.cell Base (oldB d)) (CellScheme.cell Base (addedB v)) := by
    rw [base_old_cell, base_added_cell]
    exact ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d), hgd⟩
  have h1 : Semantics.E Rows (ladderAt I X T hA hB hC P U hU hm v).1
      ⟨z.1, by rw [ladder_index]; exact z.2⟩ =
      P.rows.E (P.baseMap (addedB v)) ⟨P.baseMap (⟨oldB d, hd⟩ :
        CellScheme.below Base (CellScheme.cell Base (addedB v))).1,
        by simpa only [P.base_index] using hd⟩ :=
    P.rows.E_congr (erase_ladder I X T hA hB hC P U hU hm v) hz
  rw [h1, P.base_row (addedB v) ⟨oldB d, hd⟩]
  have h2 : ladderRow₁ v (oldB d) = SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ v)
      (ranks₁ (SupportLadderRows.parent v) (GrowthOrderedBase.field I d)) := by
    change SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ v)
      (RelativeLadderLayer.rankIndex I.boundary (GrowthLeafRecognition.card_pos hA)
        (GrowthOrderedBase.field I) (fields X 1) (SupportLadderRows.parent v) (oldB d)) = _
    rw [RelativeLadderLayer.rankIndex_old]
  exact (RelativeLadderLayer.row_added I.boundary I.rows (GrowthLeafRecognition.card_pos hA)
    (GrowthOrderedBase.field I) (fields X 1) (GrowthOrderedBase.proper I hB hC) v
    ⟨oldB d, hd⟩).trans h2

/-! ## Recognition at grade one -/

variable {p : CellScheme.below (GrowthReplicatedRows.carrier P) (U, 1) → ExtOrd}

theorem ladder_lawful (hp : RespectsSemanticsBelow Rows (U, 1) p) :
    Lawful ranks₁ (fun v => p (ladderAt I X T hA hB hC P U hU hm v)) := by
  constructor
  · intro v
    have hv := hp.orderly (ladderAt I X T hA hB hC P U hU hm v)
    change p _ = extVisibilityReplace (p _) (CellScheme.cell Carrier _).2
      (CellScheme.cell Carrier _).2 at hv
    rw [ladder_index] at hv
    exact hv.symm
  · intro c
    have ht := (hp.locality (ladderAt I X T hA hB hC P U hU hm c)).reindex
      (ladderBelow I X T hA hB hC P U hU hm c)
    exact transformsTo_congr
      (funext fun v => congrArg Prod.snd (ladder_index I X T hA hB hC P U hU hm v))
      (funext fun v => row_ladder I X T hA hB hC P U hU hm c v) rfl ht

variable (p)

/-- The maximum of `p` over the copies at `U` of the shadows of a field. -/
def shadowSup (f : Fld) : ExtOrd :=
  (Finset.univ : Finset (Catalogue X 1)).sup fun b =>
    p (ladderAt I X T hA hB hC P U hU hm (shadow b f))

/-- The maximum of `p` over the copies at `U` of the spare rungs. -/
def spareSup : ExtOrd :=
  (Finset.univ : Finset (Catalogue X 1)).sup fun b =>
    p (ladderAt I X T hA hB hC P U hU hm (spare b))

variable {p}

theorem ladder_le_spareSup (hp : RespectsSemanticsBelow Rows (U, 1) p) (v : Pt) :
    p (ladderAt I X T hA hB hC P U hU hm v) ≤ spareSup I X T hA hB hC P U hU hm p :=
  ((ladder_lawful I X T hA hB hC P U hU hm hp).le_parent
    (GrowthLeafRecognition.rank_le_rungs I X) (GrowthLeafRecognition.rungs_pos I) v).trans
    (Finset.le_sup (f := fun b => p (ladderAt I X T hA hB hC P U hU hm (spare b)))
      (Finset.mem_univ _))

/-- Availability bounds every grade-one value at `U` by the spare maximum. -/
theorem grade_one_le (hp : RespectsSemanticsBelow Rows (U, 1) p)
    (z : CellScheme.below Carrier (U, 1)) (hz : CellScheme.grade Carrier z.1 = 1) :
    p z ≤ spareSup I X T hA hB hC P U hU hm p := by
  let a₀ := GrowthLeafRecognition.zeroMember I X 1 le_rfl
  obtain ⟨w, hw, hzw⟩ := hp.availability z (ladderAt I X T hA hB hC P U hU hm (spare a₀))
    (by change CellScheme.scope Carrier z.1 ⊆ (CellScheme.cell Carrier _).1
        rw [ladder_index]; exact z.2.1)
    (hz.trans (congrArg Prod.snd (ladder_index I X T hA hB hC P U hU hm _)).symm)
  have hw' := hw.trans (ladder_index I X T hA hB hC P U hU hm _)
  have hei := ScopeReplicationCharts.erase_index P.carrier B C coverP hm w.1 hw'
  obtain ⟨v, hv⟩ := eq_added_of_full_one I X T hA hB hC P _ hei
  have he : p w = p (ladderAt I X T hA hB hC P U hU hm v) :=
    GrowthReplicatedRows.copy_eq P hp w _
      (by change (CellScheme.cell Carrier w.1).1 ⊆ (CellScheme.cell Carrier _).1
          rw [hw', ladder_index])
      (hv.trans (erase_ladder I X T hA hB hC P U hU hm v).symm)
  exact hzw.trans (he.trans_le (ladder_le_spareSup I X T hA hB hC P U hU hm hp v))

/-- **The maximal spare chart at `U`**: it reads every padded copy exactly and every present
original as the rank-coded source of its field. -/
theorem exists_spare_chart (hp : RespectsSemanticsBelow Rows (U, 1) p) :
    ∃ (a : Catalogue X 1) (τ : ExtOrd → ExtOrd), Witness (gTop 1) τ ∧
      p (ladderAt I X T hA hB hC P U hU hm (spare a)) = spareSup I X T hA hB hC P U hU hm p ∧
      (∀ x, τ x ≤ spareSup I X T hA hB hC P U hU hm p) ∧
      (∀ v : Pt, τ (SupportLadderRows.row ranks₁ (spare a) v) =
        p (ladderAt I X T hA hB hC P U hU hm v)) ∧
      ∀ (z : CellScheme.below Carrier (U, 1)) (d : Cell I.boundary),
        eraseP z.1 = P.baseMap (oldB d) →
        τ (SupportLadderRows.source rungs (ranks₁ a (GrowthOrderedBase.field I d))) = p z := by
  obtain ⟨a, -, hmax⟩ := Finset.exists_max_image (Finset.univ : Finset (Catalogue X 1))
    (fun b => p (ladderAt I X T hA hB hC P U hU hm (spare b)))
    ⟨GrowthLeafRecognition.zeroMember I X 1 le_rfl, Finset.mem_univ _⟩
  let c := ladderAt I X T hA hB hC P U hU hm (spare a)
  have hpc : p c = spareSup I X T hA hB hC P U hU hm p :=
    le_antisymm (Finset.le_sup (f := fun b => p (ladderAt I X T hA hB hC P U hU hm (spare b)))
      (Finset.mem_univ a)) (Finset.sup_le hmax)
  let self : CellScheme.below Carrier (CellScheme.cell Carrier c.1) := ⟨c.1, GradedLe.refl _⟩
  obtain ⟨τ, hτ, hb, hr⟩ := exists_bounded_exact_capped_witness
    (c := self) (fun d => d.2.2) (hp.orderly c).symm (hp.locality c)
  have hgrade : CellScheme.grade Carrier c.1 = 1 :=
    congrArg Prod.snd (ladder_index I X T hA hB hC P U hU hm _)
  refine ⟨a, τ, hgrade ▸ hτ, hpc, fun x => (hb x).trans_eq hpc, ?_, ?_⟩
  · intro v
    have h := hr (ladderBelow I X T hA hB hC P U hU hm (spare a) v)
    rw [row_ladder] at h
    exact h.trans (min_eq_left
      ((ladder_le_spareSup I X T hA hB hC P U hU hm hp v).trans_eq hpc.symm))
  · intro z d hz
    have hg : CellScheme.grade Carrier z.1 = 1 := by
      have h1 : CellScheme.grade Carrier z.1 ≤ 1 := z.2.2
      have h2 := CellScheme.grade_pos Carrier z.1
      omega
    let e : CellScheme.below Carrier (CellScheme.cell Carrier c.1) :=
      ⟨z.1, by rw [ladder_index]; exact z.2⟩
    have h := hr e
    rw [row_ladder_original I X T hA hB hC P U hU hm (spare a) z d hz,
      SupportLadderRows.ceiling_leaf] at h
    exact h.trans (min_eq_left
      ((grade_one_le I X T hA hB hC P U hU hm hp z hg).trans_eq hpc.symm))

section Chart

variable {a : Catalogue X 1} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) a) v) =
        p (ladderAt I X T hA hB hC P U hU hm v))

include hτ hread

/-- **Uncapped complete-field recognition at `U`**, on every field. -/
theorem shadowSup_eq_spare (f : Fld) :
    shadowSup I X T hA hB hC P U hU hm p f =
      τ (SupportLadderRows.source rungs (ranks₁ a f)) := by
  have he := SupportLadderRows.readout_image (H := rungs)
    (GrowthLeafRecognition.rank_le_rungs I X) a (SupportLadderRows.source_mono rungs) f
  simp only [SupportLadderRows.readout] at he
  rw [show Fintype.ofFinite (Catalogue X 1) = (inferInstance : Fintype (Catalogue X 1)) from
    Subsingleton.elim _ _] at he
  rw [← he, Finset.apply_sup_eq_sup_comp_of_linearOrder τ hτ.mono hτ.bot, shadowSup]
  congr 1
  funext b
  rw [Function.comp_apply, ← hread, GrowthSpareRecognition.row_spare]
  rfl

/-- **Finite bottom reflection** on every ladder value of the maximal spare, when `M₁ p ≠ ⊥`. -/
theorem spare_bottom_reflection (hp : RespectsSemanticsBelow Rows (U, 1) p)
    (hmax : p (ladderAt I X T hA hB hC P U hU hm (spare a)) =
      spareSup I X T hA hB hC P U hU hm p)
    (hne : spareSup I X T hA hB hC P U hU hm p ≠ ⊥) (v : Pt) :
    τ (SupportLadderRows.row ranks₁ (spare a) v) = ⊥ ↔
      SupportLadderRows.row ranks₁ (spare a) v = ⊥ := by
  have : Nonempty (Catalogue X 1) := ⟨GrowthLeafRecognition.zeroMember I X 1 le_rfl⟩
  have hread' (w : Pt) : τ (SupportLadderRows.row ranks₁ (spare a) w) =
      min (p (ladderAt I X T hA hB hC P U hU hm w)) (spareSup I X T hA hB hC P U hU hm p) := by
    rw [hread, min_eq_left (ladder_le_spareSup I X T hA hB hC P U hU hm hp w)]
  have hdiag : τ (SupportLadderRows.row ranks₁ (spare a) (spare a)) =
      spareSup I X T hA hB hC P U hU hm p := (hread _).trans hmax
  exact SupportLadderRows.bottom_reflection (GrowthLeafRecognition.rank_le_rungs I X)
    (GrowthLeafRecognition.rungs_pos I) (ladder_lawful I X T hA hB hC P U hU hm hp)
    (spare a) hτ.bot hne hread' hdiag v

end Chart

/-- **Exact readback of present originals at `U`**: uncapped. -/
theorem original_readback_one (hp : RespectsSemanticsBelow Rows (U, 1) p)
    (z : CellScheme.below Carrier (U, 1)) (d : Cell I.boundary)
    (hz : eraseP z.1 = P.baseMap (oldB d)) :
    p z = shadowSup I X T hA hB hC P U hU hm p (GrowthOrderedBase.field I d) := by
  obtain ⟨a, τ, hτ, -, -, hread, horig⟩ := exists_spare_chart I X T hA hB hC P U hU hm hp
  exact (horig z d hz).symm.trans
    (shadowSup_eq_spare I X T hA hB hC P U hU hm hτ hread _).symm

/-! ## The lawful extension to the full scope -/

section Extension

variable {a : Catalogue X 1} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hp : RespectsSemanticsBelow (GrowthReplicatedRows.rows P) (U, 1) p)
  (hmax : p (ladderAt I X T hA hB hC P U hU hm (SupportLadderRows.leaf
    (GrowthLeafRecognition.rungs_pos I) a)) = spareSup I X T hA hB hC P U hU hm p)
  (hb : ∀ x, τ x ≤ spareSup I X T hA hB hC P U hU hm p)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) a) v) =
        p (ladderAt I X T hA hB hC P U hU hm v))

include hτ hp hmax hb hread

/-- The chart transports the spare's whole ladder row on the padded base. -/
theorem base_section_lawful :
    RespectsSemanticsBelow BaseRows (A, 1) (fun d => τ (ladderRow₁ (spare a) d.1)) := by
  have hlad := RelativeLadderLayer.ladder_respects I.boundary I.rows
    (GrowthLeafRecognition.card_pos hA) (GrowthOrderedBase.field I) (fields X 1)
    (GrowthOrderedBase.proper I hB hC) (GrowthOrderedBase.anchor_lawful I X T) (spare a)
  by_cases hne : spareSup I X T hA hB hC P U hU hm p = ⊥
  · have hz : ∀ x, τ x = ⊥ := fun x => le_bot_iff.mp ((hb x).trans_eq hne)
    simp only [hz]
    exact respectsBelow_bot _ (A, 1)
  · refine map_respects_of_bottom_reflection hlad (fun d => d.2.2) (boundedMap_of_witness hτ)
      fun d => ?_
    rcases RelativeLadderLayer.cell_cases I.boundary (GrowthLeafRecognition.card_pos hA) d.1 with
      ⟨e, he⟩ | ⟨v, hv⟩
    · rw [he, GrowthSpareRecognition.ladderRow_spare_old I X hA a e,
        ← GrowthLeafRecognition.index_shadow_self I X a, ← GrowthSpareRecognition.row_spare I X a]
      exact spare_bottom_reflection I X T hA hB hC P U hU hm hτ hread hp hmax hne _
    · rw [hv, GrowthSpareRecognition.ladderRow_spare_added I X hA a v]
      exact spare_bottom_reflection I X T hA hB hC P U hU hm hτ hread hp hmax hne v

end Extension

/-- The extension's values on the installed layer: the chart's reading of the spare's row at
base cells, `⊥` elsewhere (no other cell lies below grade one). -/
def layerSection (a : Catalogue X 1) (τ : ExtOrd → ExtOrd) (c : Cell P.carrier) : ExtOrd := by
  classical
  exact if h : ∃ b, c = P.baseMap b then τ (ladderRow₁ (spare a) h.choose) else ⊥

theorem layerSection_baseMap (a : Catalogue X 1) (τ : ExtOrd → ExtOrd) (b : Cell Base) :
    layerSection I X T hA hB hC P a τ (P.baseMap b) = τ (ladderRow₁ (spare a) b) := by
  classical
  unfold layerSection
  split_ifs with h
  · exact congrArg (fun x => τ (ladderRow₁ (spare a) x)) (P.base_mono.injective h.choose_spec.symm)
  · exact absurd ⟨b, rfl⟩ h

section Extension

variable {a : Catalogue X 1} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hp : RespectsSemanticsBelow (GrowthReplicatedRows.rows P) (U, 1) p)
  (hmax : p (ladderAt I X T hA hB hC P U hU hm (SupportLadderRows.leaf
    (GrowthLeafRecognition.rungs_pos I) a)) = spareSup I X T hA hB hC P U hU hm p)
  (hb : ∀ x, τ x ≤ spareSup I X T hA hB hC P U hU hm p)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) a) v) =
        p (ladderAt I X T hA hB hC P U hU hm v))

include hτ hp hmax hb hread

/-- The layer section is lawful through grade one on the installed layer. -/
theorem layerSection_lawful :
    RespectsSemanticsBelow P.rows (A, 1) (fun d => layerSection I X T hA hB hC P a τ d.1) := by
  have hbase := base_section_lawful I X T hA hB hC P U hU hm hτ hp hmax hb hread
  have h := P.base_respects (addedB (spare a)) (layerSection I X T hA hB hC P a τ)
  have hrhs : RespectsSemanticsBelow BaseRows (CellScheme.cell Base (addedB (spare a)))
      (fun d => layerSection I X T hA hB hC P a τ (P.baseMap d.1)) := by
    have hc := GradeCutLayerRows.cast_respects Base BaseRows
      (base_added_cell I X T hA hB hC (spare a)).symm hbase
    have he : (fun d : CellScheme.below Base (CellScheme.cell Base (addedB (spare a))) =>
        τ (ladderRow₁ (spare a) d.1)) =
        fun d => layerSection I X T hA hB hC P a τ (P.baseMap d.1) :=
      funext fun d => (layerSection_baseMap I X T hA hB hC P a τ d.1).symm
    rw [← he]
    exact hc
  have hlhs := h.mpr hrhs
  have hc := GradeCutLayerRows.cast_respects P.carrier P.rows
    (carrier_added_cell I X T hA hB hC P (spare a)) hlhs
  exact hc

end Extension

/-! ## The extension on the replicated carrier -/

/-- **The extension**: the layer section duplicated to every scope copy. -/
def extension (a : Catalogue X 1) (τ : ExtOrd → ExtOrd) :
    CellScheme.below Carrier (A, 1) → ExtOrd :=
  ScopeReplicationLifting.duplicate P.carrier B C (fun d => layerSection I X T hA hB hC P a τ d.1)

theorem extension_val (a : Catalogue X 1) (τ : ExtOrd → ExtOrd)
    (z : CellScheme.below Carrier (A, 1)) :
    extension I X T hA hB hC P a τ z = layerSection I X T hA hB hC P a τ (eraseP z.1) := rfl

/-- Hidden and present originals receive the chart's reading of their rank-coded field. -/
theorem extension_original (a : Catalogue X 1) (τ : ExtOrd → ExtOrd)
    (z : CellScheme.below Carrier (A, 1)) (d : Cell I.boundary)
    (hz : eraseP z.1 = P.baseMap (oldB d)) :
    extension I X T hA hB hC P a τ z =
      τ (SupportLadderRows.source rungs (ranks₁ a (GrowthOrderedBase.field I d))) := by
  rw [extension_val, hz, layerSection_baseMap, GrowthSpareRecognition.ladderRow_spare_old I X hA]

/-- Every auxiliary copy receives the chart's reading of its prototype's ladder row. -/
theorem extension_auxiliary (a : Catalogue X 1) (τ : ExtOrd → ExtOrd)
    (z : CellScheme.below Carrier (A, 1)) (v : Pt) (hz : eraseP z.1 = P.baseMap (addedB v)) :
    extension I X T hA hB hC P a τ z = τ (SupportLadderRows.row ranks₁ (spare a) v) := by
  rw [extension_val, hz, layerSection_baseMap, GrowthSpareRecognition.ladderRow_spare_added I X hA]

theorem A_mem_plan : A ∈ P.carrier.plan := by
  have h := P.carrier.scope_mem_plan
    (P.baseMap (addedB (spare (GrowthLeafRecognition.zeroMember I X 1 le_rfl))))
  rwa [scope_added] at h

include hU in
theorem le_full : GradedLe ((U, 1) : Finset ι × ℕ) (A, 1) :=
  ⟨P.carrier.isPlan.subset_of_mem hU, le_rfl⟩

section Extension

variable {a : Catalogue X 1} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hp : RespectsSemanticsBelow (GrowthReplicatedRows.rows P) (U, 1) p)
  (hmax : p (ladderAt I X T hA hB hC P U hU hm (SupportLadderRows.leaf
    (GrowthLeafRecognition.rungs_pos I) a)) = spareSup I X T hA hB hC P U hU hm p)
  (hb : ∀ x, τ x ≤ spareSup I X T hA hB hC P U hU hm p)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) a) v) =
        p (ladderAt I X T hA hB hC P U hU hm v))
  (horig : ∀ (z : CellScheme.below (GrowthReplicatedRows.carrier P) (U, 1)) (d : Cell I.boundary),
    GrowthReplicatedRows.erase P z.1 = P.baseMap (RelativeLadderLayer.old I.boundary
      (GrowthLeafRecognition.card_pos hA) d) →
    τ (SupportLadderRows.source (RelativeLadderLayer.rungs (X := Field I.right.scheme
      I.left.scheme)) (RelativeLadderLayer.ranks (fields X 1) a (GrowthOrderedBase.field I d))) =
      p z)

include hτ hp hmax hb hread

/-- **The extension is lawful** through grade one on the whole replicated carrier. -/
theorem extension_lawful :
    RespectsSemanticsBelow Rows (A, 1) (extension I X T hA hB hC P a τ) :=
  ScopeReplicationLifting.duplicate_lawful P.carrier B C coverP P.rows
    (layerSection_lawful I X T hA hB hC P U hU hm hτ hp hmax hb hread)

omit hτ hmax hb in
include horig in
/-- **Literal retention**: the extension restricts to `p` on every occurrence below `(U, 1)`. -/
theorem extension_restrict (z : CellScheme.below Carrier (U, 1)) :
    extension I X T hA hB hC P a τ (CellScheme.below.mono (le_full I X T hA hB hC P U hU) z) =
      p z := by
  have hg : P.carrier.grade (eraseP z.1) ≤ 1 := by
    rw [erase_grade]; exact z.2.2
  obtain ⟨b, hb⟩ := eq_baseMap_of_grade_le_one I X T hA hB hC P _ hg
  rcases RelativeLadderLayer.cell_cases I.boundary (GrowthLeafRecognition.card_pos hA) b with
    ⟨d, rfl⟩ | ⟨v, rfl⟩
  · rw [extension_original I X T hA hB hC P a τ _ d hb]
    exact horig z d hb
  · rw [extension_auxiliary I X T hA hB hC P a τ _ v hb, hread]
    refine (GrowthReplicatedRows.copy_eq P hp z (ladderAt I X T hA hB hC P U hU hm v) ?_
      (hb.trans (erase_ladder I X T hA hB hC P U hU hm v).symm)).symm
    change CellScheme.scope Carrier z.1 ⊆ (CellScheme.cell Carrier _).1
    rw [ladder_index]
    exact z.2.1

end Extension

include hm in
/-- **Existence**: every lawful section below `(U, 1)` extends lawfully to `(A, 1)`. -/
theorem lawfulExtension :
    ExtensionInjectivity.LawfulExtension Rows (le_full I X T hA hB hC P U hU) := by
  intro p hp
  obtain ⟨a, τ, hτ, hmax, hb, hread, horig⟩ := exists_spare_chart I X T hA hB hC P U hU hm hp
  exact ⟨extension I X T hA hB hC P a τ,
    extension_lawful I X T hA hB hC P U hU hm hτ hp hmax hb hread,
    extension_restrict I X T hA hB hC P U hU hm hp hread horig⟩

/-! ## Uniqueness -/

include hm in
/-- **Restriction injectivity**: lawful sections below `(A, 1)` agreeing on the copies at `U`
agree everywhere — auxiliaries individually, originals through their full-scope recognition. -/
theorem eq_of_restriction {r r' : CellScheme.below Carrier (A, 1) → ExtOrd}
    (hr : RespectsSemanticsBelow Rows (A, 1) r) (hr' : RespectsSemanticsBelow Rows (A, 1) r')
    (hag : ∀ z : CellScheme.below Carrier (U, 1),
      r (CellScheme.below.mono (le_full I X T hA hB hC P U hU) z) =
        r' (CellScheme.below.mono (le_full I X T hA hB hC P U hU) z))
    (z : CellScheme.below Carrier (A, 1)) : r z = r' z := by
  have hAm := A_mem_plan I X T hA hB hC P
  have haux (w : CellScheme.below Carrier (A, 1)) (hw : P.carrier.scope (eraseP w.1) = A) :
      r w = r' w :=
    ScopeReplicationRestriction.auxiliary_eq P.carrier B C coverP P.rows hU hm
      (one_le_card hA hm) hAm (Or.inl rfl) (by omega)
      (P.carrier.isPlan.subset_of_mem hU) hr hr' hag w hw
  have hg : P.carrier.grade (eraseP z.1) ≤ 1 := by
    rw [erase_grade]; exact z.2.2
  obtain ⟨b, hb⟩ := eq_baseMap_of_grade_le_one I X T hA hB hC P _ hg
  rcases RelativeLadderLayer.cell_cases I.boundary (GrowthLeafRecognition.card_pos hA) b with
    ⟨d, rfl⟩ | ⟨v, rfl⟩
  · rw [original_readback_one I X T hA hB hC P A hAm (Or.inl rfl) hr z d hb,
      original_readback_one I X T hA hB hC P A hAm (Or.inl rfl) hr' z d hb]
    apply Finset.sup_congr rfl
    intro c _
    apply haux
    rw [erase_ladder]
    exact scope_added I X T hA hB hC P _
  · apply haux
    rw [hb]
    exact scope_added I X T hA hB hC P v

include hm in
theorem restrictionInjective :
    ExtensionInjectivity.RestrictionInjective Rows (le_full I X T hA hB hC P U hU) :=
  fun _ _ hr hr' hag => eq_of_restriction I X T hA hB hC P U hU hm hr hr' hag

/-! ## The grade-one mixed capped lift -/

include hm in
/-- One extension on the fixed installed layer preserves every compatible cap and ambient. -/
theorem allCapsExtension :
    ExtensionInjectivity.AllCapsExtension Rows (le_full I X T hA hB hC P U hU) :=
  ExtensionInjectivity.allCapsExtension_of_extension_injective
    (lawfulExtension I X T hA hB hC P U hU hm) (restrictionInjective I X T hA hB hC P U hU hm)

include hm in
/-- **The same-grade mixed capped lift at grade one**, on every installed layer, at every
permitted cap, bottom and top included. -/
theorem cappedLift :
    CoatomBoundaryExtension.CappedLift Rows (le_full I X T hA hB hC P U hU) :=
  (allCapsExtension I X T hA hB hC P U hU hm).cappedLift

/-- The lift on the built carrier of any height, for a plan scope. -/
theorem cappedLift_built (t : ℕ) (ht : t + 2 ≤ A.card) {V : Finset ι} (hV : V ∈ I.boundary.plan)
    (hmV : V = A ∨ Mixed B C V) :
    CoatomBoundaryExtension.CappedLift
      (GrowthReplicatedRows.rows (GrowthPaddedIteration.build I X T hA hB hC t ht))
      (le_full I X T hA hB hC (GrowthPaddedIteration.build I X T hA hB hC t ht) V
        (by rw [GrowthPaddedIteration.build_plan]; exact hV)) :=
  cappedLift I X T hA hB hC _ V (by rw [GrowthPaddedIteration.build_plan]; exact hV) hmV

end
end VaughtConjecture.Knight.GrowthMixedGradeOne

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthPaddedAllCutoff
section _Consolidated_002

/-! # Original-face lifting at all cutoffs on one fixed growth carrier

The native-height lifts transport through literal later installations. Proper
subface prescriptions are first extended inside their original legal scheme.
No mixed-prescription lifting or whole-carrier bountifulness is asserted.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedAllCutoff
open Transform Value ExtOrd Growth
open GrowthPaddedContract GrowthPaddedIteration GrowthPaddedLayerFaces
open AmalgamationPlan CoatomBoundaryExtension
noncomputable section
section Layer
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X T hA hB hC k)

theorem native_private (hl : GrowthPaddedStepPrivateLift.PrivateLowerLift P) :
    CappedLift P.rows (show GradedLe (C, k) (A, k) from ⟨hC.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.right I.placeRight I.imageRight (privateFace P) k
  have hid (d) : CellScheme.below.mono
      (show GradedLe (C, k) (A, k) from ⟨hC.subset, le_rfl⟩) (e d) =
      GrowthPaddedStepPrivateLift.previousPrivateAt P d := rfl
  obtain ⟨r, hr, hread, hcap⟩ := hl (p ∘ e) q γ
    ((full_respects_iff I.right I.placeRight I.imageRight (privateFace P) k p).mp hp)
    hq hγ (fun d => hag (e d))
  refine ⟨r, hr, hcap, ?_⟩
  intro d
  obtain ⟨x, rfl⟩ := e.surjective d
  rw [hid]
  exact hread x

theorem native_donor (hl : GrowthPaddedStepDonorLift.DonorLowerLift P) :
    CappedLift P.rows (show GradedLe (B, k) (A, k) from ⟨hB.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.left I.placeLeft I.imageLeft (donorFace P) k
  have hid (d) : CellScheme.below.mono
      (show GradedLe (B, k) (A, k) from ⟨hB.subset, le_rfl⟩) (e d) =
      GrowthPaddedStepDonorLift.previousDonorAt P d := rfl
  obtain ⟨r, hr, hread, hcap⟩ := hl (p ∘ e) q γ
    ((full_respects_iff I.left I.placeLeft I.imageLeft (donorFace P) k p).mp hp)
    hq hγ (fun d => hag (e d))
  refine ⟨r, hr, hcap, ?_⟩
  intro d
  obtain ⟨x, rfl⟩ := e.surjective d
  rw [hid]
  exact hread x

/-- Every installed layer has exactly the checked padded grade-one lift. -/
theorem private_one :
    CappedLift P.rows (show GradedLe (C, 1) (A, 1) from ⟨hC.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.right I.placeRight I.imageRight (privateFace P) 1
  let b := GrowthPaddedCutTransport.baseEquiv P
  have hq' : RespectsSemanticsBelow (baseRows I X T hA hB hC) (A, 1) (q ∘ b) := by
    apply (GrowthPaddedCutTransport.base_respects_iff P _).mpr
    simpa only [b, Function.comp_def, Equiv.apply_symm_apply] using hq
  obtain ⟨r, hr, hread, hcap⟩ := GrowthOrderedBase.private_lift I X T
    (by omega) hB hC
    ((full_respects_iff I.right I.placeRight I.imageRight (privateFace P) 1 p).mp hp)
    hq' hγ (fun d => hag (e d))
  refine ⟨r ∘ b.symm, (GrowthPaddedCutTransport.base_respects_iff P r).mp hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (b.symm d)
  · intro d
    obtain ⟨x, rfl⟩ := e.surjective d
    have hid : CellScheme.below.mono
        (show GradedLe (C, 1) (A, 1) from ⟨hC.subset, le_rfl⟩) (e x) =
        b (GrowthOrderedBase.privateAt I X (by omega) x) := rfl
    rw [Function.comp_apply, hid, Equiv.symm_apply_apply]
    exact hread x

theorem donor_one (hsmall : n + 1 < X.req.N) :
    CappedLift P.rows (show GradedLe (B, 1) (A, 1) from ⟨hB.subset, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  let e := fullEquiv I.left I.placeLeft I.imageLeft (donorFace P) 1
  let b := GrowthPaddedCutTransport.baseEquiv P
  have hq' : RespectsSemanticsBelow (baseRows I X T hA hB hC) (A, 1) (q ∘ b) := by
    apply (GrowthPaddedCutTransport.base_respects_iff P _).mpr
    simpa only [b, Function.comp_def, Equiv.apply_symm_apply] using hq
  obtain ⟨r, hr, hread, hcap⟩ := GrowthOrderedBase.donor_lift_of_arity I X T
    (by omega) hB hC hsmall
    ((full_respects_iff I.left I.placeLeft I.imageLeft (donorFace P) 1 p).mp hp)
    hq' hγ (fun d => hag (e d))
  refine ⟨r ∘ b.symm, (GrowthPaddedCutTransport.base_respects_iff P r).mp hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (b.symm d)
  · intro d
    obtain ⟨x, rfl⟩ := e.surjective d
    have hid : CellScheme.below.mono
        (show GradedLe (B, 1) (A, 1) from ⟨hB.subset, le_rfl⟩) (e x) =
        b (GrowthOrderedBase.donorAt I X (by omega) x) := rfl
    rw [Function.comp_apply, hid, Equiv.symm_apply_apply]
    exact hread x
end Layer

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : Growth.RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Every positive cutoff on one fixed built carrier; all external caps. -/
theorem private_clause (t : ℕ) (ht : t + 2 ≤ A.card)
    (j : ℕ) (hj : 1 ≤ j) (hjt : j ≤ t + 2) :
    CappedLift (build I X T hA hB hC t ht).rows
      (show GradedLe (C, j) (A, j) from ⟨hC.subset, le_rfl⟩) := by
  induction t with
  | zero =>
    have he : j = 1 ∨ j = 2 := by omega
    rcases he with rfl | rfl
    · exact private_one _
    · exact native_private _ (GrowthPaddedOriginalInduction.build_private I X T hA hB hC 0 ht)
  | succ t ih =>
    by_cases he : j = t + 1 + 2
    · subst j
      exact native_private _ (GrowthPaddedOriginalInduction.build_private I X T hA hB hC _ ht)
    · exact GrowthPaddedCutTransport.step_lift (build I X T hA hB hC t (by omega))
        (by omega) (by omega) _ (by omega) (ih (by omega) (by omega))

/-- Strict donor arity suffices at every cutoff, including activated heights. -/
theorem donor_clause (hsmall : n + 1 < X.req.N) (t : ℕ) (ht : t + 2 ≤ A.card)
    (j : ℕ) (hj : 1 ≤ j) (hjt : j ≤ t + 2) :
    CappedLift (build I X T hA hB hC t ht).rows
      (show GradedLe (B, j) (A, j) from ⟨hB.subset, le_rfl⟩) := by
  induction t with
  | zero =>
    have he : j = 1 ∨ j = 2 := by omega
    rcases he with rfl | rfl
    · exact donor_one _ hsmall
    · exact native_donor _
        (GrowthPaddedOriginalInduction.build_donor I X T hA hB hC hsmall 0 ht)
  | succ t ih =>
    by_cases he : j = t + 1 + 2
    · subst j
      exact native_donor _
        (GrowthPaddedOriginalInduction.build_donor I X T hA hB hC hsmall _ ht)
    · exact GrowthPaddedCutTransport.step_lift (build I X T hA hB hC t (by omega))
        (by omega) (by omega) _ (by omega) (ih (by omega) (by omega))

/-- A private-contained subface is extended inside the original legal scheme
against the restricted actual ambient before the full private lift is used. -/
theorem private_subface (t : ℕ) (ht : t + 2 ≤ A.card)
    {S : Finset ι} {i j : ℕ} (hS : (S, i) ∈ Plan.gradedPlan R)
    (hSC : S ⊆ C) (hij : i ≤ j) (hj : j ≤ t + 2) :
    CappedLift (build I X T hA hB hC t ht).rows
      (show GradedLe (S, i) (A, j) from ⟨hSC.trans hC.subset, hij⟩) := by
  have hCi : (C, i) ∈ Plan.gradedPlan R := Plan.mem_gradedPlan.mpr
    ⟨I.rightPlan_le I.rightScheme.isPlan.domain_mem, (Plan.mem_gradedPlan.mp hS).2.1,
      (Plan.mem_gradedPlan.mp hS).2.2.trans (Finset.card_le_card hSC)⟩
  have hl := (inherited_lift (build I X T hA hB hC t ht) hS hCi
    (show GradedLe (S, i) (C, i) from ⟨hSC, le_rfl⟩)
    (Or.inr (Finset.Subset.refl _))).comp
      (private_clause I X T hA hB hC t ht i (Plan.mem_gradedPlan.mp hS).2.1 (hij.trans hj))
  exact hl.raise_target (h := hSC.trans hC.subset) hij

/-- The donor direction uses its own constructed lifts; the asymmetric
growth admission is not exchanged with the private family. -/
theorem donor_subface (hsmall : n + 1 < X.req.N) (t : ℕ) (ht : t + 2 ≤ A.card)
    {S : Finset ι} {i j : ℕ} (hS : (S, i) ∈ Plan.gradedPlan R)
    (hSB : S ⊆ B) (hij : i ≤ j) (hj : j ≤ t + 2) :
    CappedLift (build I X T hA hB hC t ht).rows
      (show GradedLe (S, i) (A, j) from ⟨hSB.trans hB.subset, hij⟩) := by
  have hBi : (B, i) ∈ Plan.gradedPlan R := Plan.mem_gradedPlan.mpr
    ⟨I.leftPlan_le I.leftScheme.isPlan.domain_mem, (Plan.mem_gradedPlan.mp hS).2.1,
      (Plan.mem_gradedPlan.mp hS).2.2.trans (Finset.card_le_card hSB)⟩
  have hl := (inherited_lift (build I X T hA hB hC t ht) hS hBi
    (show GradedLe (S, i) (B, i) from ⟨hSB, le_rfl⟩)
    (Or.inl (Finset.Subset.refl _))).comp
      (donor_clause I X T hA hB hC hsmall t ht i (Plan.mem_gradedPlan.mp hS).2.1
        (hij.trans hj))
  exact hl.raise_target (h := hSB.trans hB.subset) hij

/-- Exactly the original-contained pair fragment. There is no mixed-source
clause and no assertion of TargetGradeLifting.Through. -/
theorem lift (hsmall : n + 1 < X.req.N) (t : ℕ) (ht : t + 2 ≤ A.card)
    {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R)
    (h : GradedLe U V)
    (hcase : (V.1 ⊆ B ∨ V.1 ⊆ C) ∨
      (V.1 = A ∧ V.2 ≤ t + 2 ∧ (U.1 ⊆ B ∨ U.1 ⊆ C))) :
    CappedLift (build I X T hA hB hC t ht).rows h := by
  rcases hcase with ho | ⟨hf, hj, ho⟩
  · exact inherited_lift _ hU hV h ho
  · rcases U with ⟨S, i⟩
    rcases V with ⟨V, j⟩
    dsimp only at hf hj ho
    subst V
    rcases ho with hb | hc
    · exact donor_subface I X T hA hB hC hsmall t ht hU hb h.2 hj
    · exact private_subface I X T hA hB hC t ht hU hc h.2 hj

/-- Acceptance endpoint on the final full-height carrier. The entire lawful
subface prescription, including invisible values and top above the cap, is
retained; cap equality quantifies over every actual target occurrence. -/
theorem full_height (hsmall : n + 1 < X.req.N)
    {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R) (h : GradedLe U V)
    (hcase : (V.1 ⊆ B ∨ V.1 ⊆ C) ∨ (V.1 = A ∧ (U.1 ⊆ B ∨ U.1 ⊆ C))) :
    CappedLift (build I X T hA hB hC (A.card - 2) (by omega)).rows h := by
  apply lift I X T hA hB hC hsmall _ _ hU hV h
  rcases hcase with ho | ⟨hf, ho⟩
  · exact Or.inl ho
  · refine Or.inr ⟨hf, ?_, ho⟩
    have hg := (Plan.mem_gradedPlan.mp hV).2.2
    rw [hf] at hg
    omega

/-- Expanded acceptance test: a genuinely lower target cutoff on the final
full-height carrier, arbitrary original-contained subface input and all caps.
No bound is imposed on prescribed values above the cap, and top is allowed. -/
theorem lower_cutoff (hsmall : n + 1 < X.req.N)
    {S : Finset ι} {i j : ℕ} (hS : (S, i) ∈ Plan.gradedPlan R)
    (hface : S ⊆ B ∨ S ⊆ C) (hij : i ≤ j) (hj : j < A.card)
    {p : (build I X T hA hB hC (A.card - 2) (by omega)).carrier.below (S, i) → ExtOrd}
    {q : (build I X T hA hB hC (A.card - 2) (by omega)).carrier.below (A, j) → ExtOrd}
    (hp : RespectsSemanticsBelow
      (build I X T hA hB hC (A.card - 2) (by omega)).rows (S, i) p)
    (hq : RespectsSemanticsBelow
      (build I X T hA hB hC (A.card - 2) (by omega)).rows (A, j) q)
    {γ : ExtOrd} (hγ : SelfVis j γ)
    (hag : ∀ d, min (q (CellScheme.below.mono
      (show GradedLe (S, i) (A, j) from
        ⟨hface.elim (fun h => h.trans hB.subset) (fun h => h.trans hC.subset), hij⟩) d)) γ =
      min (p d) γ) :
    ∃ r : (build I X T hA hB hC (A.card - 2) (by omega)).carrier.below (A, j) → ExtOrd,
      RespectsSemanticsBelow
        (build I X T hA hB hC (A.card - 2) (by omega)).rows (A, j) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ d, r (CellScheme.below.mono
        (show GradedLe (S, i) (A, j) from
          ⟨hface.elim (fun h => h.trans hB.subset) (fun h => h.trans hC.subset), hij⟩) d) =
        p d := by
  apply full_height I X T hA hB hC hsmall hS
    (Plan.mem_gradedPlan.mpr ⟨I.isPlan.domain_mem,
      (Plan.mem_gradedPlan.mp hS).2.1.trans_le hij, hj.le⟩) _
    (Or.inr ⟨rfl, hface⟩) p q γ hp hq hγ hag

end
end VaughtConjecture.Knight.GrowthPaddedAllCutoff

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthPaddedNativeRows
section _Consolidated_003

/-! # Native higher-owner columns on the installed growth tower

The catalogue member at the owner's birth determines its entire padded table.
These are native row identities, not recognition assumptions or equalities
between independently selected renderings. The shadow maximum calculation
follows the grade-two calculation in V-C's GrowthLeafRecognition.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedNativeRows
open Transform Value ExtOrd Growth GrowthOrderedBase GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- An actual leaf in its native build. -/
def owner : (t : ℕ) → (ht : t + 2 ≤ A.card) → Catalogue X (t + 2) →
    Cell (build I X T hA hB hC t ht).carrier
  | 0, _, a => GrowthPaddedSuccessor.leaf I X T hA hB hC a
  | t + 1, _, a => (GrowthPaddedStepRows.controller
      (build I X T hA hB hC t (by omega)) (by omega) a).1

def source : (t : ℕ) → (ht : t + 2 ≤ A.card) → Catalogue X (t + 2) →
    Cell (build I X T hA hB hC t ht).carrier → ExtOrd
  | 0, _, a => GrowthPaddedSuccessor.source I X T hA hB hC a
  | t + 1, _, a => GrowthPaddedStepRows.source
      (build I X T hA hB hC t (by omega)) (by omega) (by omega) a

def anchor : (t : ℕ) → (ht : t + 2 ≤ A.card) → Catalogue X (t + 2) → Catalogue X 1
  | 0, _, a => GrowthPaddedSuccessor.baseAnchor X a
  | t + 1, _, a => GrowthPaddedStepSupply.birth
      (build I X T hA hB hC t (by omega)) a

def ceiling (t : ℕ) : ExtOrd := CanonicalFieldLayer.ceiling (t + 2)
  (Field I.right.scheme I.left.scheme)

theorem owner_index (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2)) :
    (build I X T hA hB hC t ht).carrier.cell (owner I X T hA hB hC t ht a) =
      (A, t + 2) := by
  cases t with
  | zero => exact GrowthPaddedSuccessor.leaf_index I X T hA hB hC a
  | succ t => exact (GrowthPaddedStepRows.controller _ _ a).2

theorem owner_row (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (d : (build I X T hA hB hC t ht).carrier.below
      ((build I X T hA hB hC t ht).carrier.cell (owner I X T hA hB hC t ht a))) :
    (build I X T hA hB hC t ht).rows.E (owner I X T hA hB hC t ht a) d =
      source I X T hA hB hC t ht a d.1 := by
  cases t with
  | zero => exact GrowthPaddedSuccessor.leaf_row I X T hA hB hC a d
  | succ t => exact ScopedSourcePrefixLayer.Data.row_new _ _ d

theorem anchor_ranks (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (f : Field I.right.scheme I.left.scheme) :
    RelativeLadderLayer.ranks (fields X 1) (anchor I X T hA hB hC t ht a) f =
      LadderScalarRendering.fieldRank (fields X (t + 2) a) f := by
  cases t with
  | zero => exact GrowthPaddedSuccessor.baseAnchor_ranks X a f
  | succ t => exact GrowthPaddedStepSupply.birth_ranks _ a f

/-- The complete table, including unused ranks and every foreign shadow. -/
theorem source_base (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (d : Cell (base I X T hA hB hC)) :
    source I X T hA hB hC t ht a ((build I X T hA hB hC t ht).baseMap d) =
      RelativeLadderLayer.renderWith I.boundary (by omega : 0 < A.card)
        (field I) (fields X 1) (anchor I X T hA hB hC t ht a)
        (fields X (t + 2) a) (ceiling I t) d := by
  cases t with
  | zero => exact LadderWeightedSuccessor.Input.source_old _ a d
  | succ t => exact GrowthPaddedStepSupply.source_base _ _ _ a d

theorem source_bound (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (d : Cell (build I X T hA hB hC t ht).carrier) :
    source I X T hA hB hC t ht a d ≤ ceiling I t := by
  cases t with
  | zero => exact GrowthPaddedSuccessor.source_bound I X T hA hB hC a d
  | succ t => exact GrowthPaddedStepRows.source_bound _ _ _ a d

theorem source_diagonal (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2)) :
    source I X T hA hB hC t ht a (owner I X T hA hB hC t ht a) =
      ceiling I t := by
  cases t with
  | zero => exact GrowthPaddedSuccessor.source_ceiling I X T hA hB hC a
  | succ t => exact ScopedSourcePrefixLayer.Data.profile_diagonal _ _

theorem source_lawful (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2)) :
    RespectsSemanticsBelow (build I X T hA hB hC t ht).rows (A, t + 2)
      (fun d => source I X T hA hB hC t ht a d.1) := by
  cases t with
  | zero => exact GrowthPaddedSuccessor.source_lawful I X T hA hB hC a
  | succ t => exact GrowthPaddedStepRows.source_lawful _ _ _ a

theorem source_original (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (d : Cell I.boundary) :
    source I X T hA hB hC t ht a ((build I X T hA hB hC t ht).baseMap
      (RelativeLadderLayer.old I.boundary (by omega : 0 < A.card) d)) =
        fields X (t + 2) a (field I d) := by
  rw [source_base]
  exact RelativeLadderLayer.renderWith_old _ _ _ _ _ _ _ (anchor_ranks I X T hA hB hC t ht a) d

abbrev ladder (t : ℕ) (ht : t + 2 ≤ A.card)
    (v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1)) :=
  (build I X T hA hB hC t ht).baseMap
    (RelativeLadderLayer.added I.boundary (by omega : 0 < A.card) v)

theorem ladder_index (t : ℕ) (ht : t + 2 ≤ A.card)
    (v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1)) :
    (build I X T hA hB hC t ht).carrier.cell (ladder I X T hA hB hC t ht v) = (A, 1) := by
  rw [ladder, Layer.base_index, RelativeLadderLayer.added_index]

theorem source_ladder (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
      (Q := Catalogue X 1)) :
    source I X T hA hB hC t ht a (ladder I X T hA hB hC t ht v) =
      SupportLadderRows.image (RelativeLadderLayer.ranks (fields X 1))
        (anchor I X T hA hB hC t ht a)
        (LadderScalarRendering.level (LadderScalarRendering.values (fields X (t + 2) a))
          (ceiling I t)) v := by
  rw [ladder, source_base]
  change RelativeLadderLayer.image _ _ _ _ _ _ (RelativeLadderLayer.added _ _ v) = _
  rw [RelativeLadderLayer.image, RelativeLadderLayer.rankIndex_added]
  rfl

theorem source_shadow_birth (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (f : Field I.right.scheme I.left.scheme) :
    source I X T hA hB hC t ht a (ladder I X T hA hB hC t ht
      (SupportLadderRows.shadow (anchor I X T hA hB hC t ht a) f)) =
        fields X (t + 2) a f := by
  rw [source_ladder, SupportLadderRows.image]
  have he : SupportLadderRows.index (H := RelativeLadderLayer.rungs
      (X := Field I.right.scheme I.left.scheme)) (RelativeLadderLayer.ranks (fields X 1))
      (anchor I X T hA hB hC t ht a)
      (SupportLadderRows.shadow (anchor I X T hA hB hC t ht a) f) =
        RelativeLadderLayer.ranks (fields X 1) (anchor I X T hA hB hC t ht a) f := by
    change min (FiniteProfileControllers.cut _
      (RelativeLadderLayer.ranks (fields X 1) (anchor I X T hA hB hC t ht a))
      (RelativeLadderLayer.ranks (fields X 1) (anchor I X T hA hB hC t ht a))) _ = _
    rw [FiniteProfileControllers.cut_refl]
    exact min_eq_right (le_of_lt (RelativeLadderLayer.rank_bound _ _ _))
  unfold ceiling
  rw [he, anchor_ranks, LadderScalarRendering.field_readback]

/-- Complete fields, including hidden/future fields, are actual shadow maxima. -/
theorem source_shadow_sup (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (f : Field I.right.scheme I.left.scheme) :
    (Finset.univ : Finset (Catalogue X 1)).sup (fun b =>
      source I X T hA hB hC t ht a
        (ladder I X T hA hB hC t ht (SupportLadderRows.shadow b f))) =
          fields X (t + 2) a f := by
  classical
  have he := SupportLadderRows.readout_image
    (H := RelativeLadderLayer.rungs (X := Field I.right.scheme I.left.scheme))
    (fun b f => le_of_lt (RelativeLadderLayer.rank_bound (fields X 1) b f))
    (anchor I X T hA hB hC t ht a)
    (LadderScalarRendering.level_mono (LadderScalarRendering.values_bound (anchor_bound X a))) f
  simp only [SupportLadderRows.readout] at he
  rw [show Fintype.ofFinite (Catalogue X 1) = (inferInstance : Fintype (Catalogue X 1))
    from Subsingleton.elim _ _] at he
  simp only [source_ladder]
  unfold ceiling
  rw [he, anchor_ranks, LadderScalarRendering.field_readback]

theorem source_spare (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2)) :
    source I X T hA hB hC t ht a (ladder I X T hA hB hC t ht
      (SupportLadderRows.leaf (by exact Nat.succ_pos _) (anchor I X T hA hB hC t ht a))) =
        ceiling I t := by
  rw [source_ladder, SupportLadderRows.image]
  have he := SupportLadderRows.index_leaf (profile := RelativeLadderLayer.ranks (fields X 1))
    (show 0 < RelativeLadderLayer.rungs (X := Field I.right.scheme I.left.scheme)
      from Nat.succ_pos _) (anchor I X T hA hB hC t ht a) (anchor I X T hA hB hC t ht a)
  rw [FiniteProfileControllers.cut_refl] at he
  exact (congrArg (LadderScalarRendering.level
    (LadderScalarRendering.values (fields X (t + 2) a)) (ceiling I t)) he).trans (by
    rw [LadderScalarRendering.level]
    apply ite_eq_left
    exact lt_of_le_of_lt (LadderScalarRendering.values_card_le (fields X (t + 2) a))
      (Nat.lt_succ_self _))

/-- Every earlier grade has a real ceiling occurrence in this native row.
The lower renderer is invoked with this row's fixed outer grid and ceiling. -/
theorem source_ceiling_at (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2))
    (i : ℕ) (hi : 1 ≤ i) (hit : i ≤ t + 2) :
    ∃ c : Cell (build I X T hA hB hC t ht).carrier,
      (build I X T hA hB hC t ht).carrier.cell c = (A, i) ∧
        source I X T hA hB hC t ht a c = ceiling I t := by
  by_cases he : i = t + 2
  · subst i
    exact ⟨_, owner_index I X T hA hB hC t ht a, source_diagonal I X T hA hB hC t ht a⟩
  cases t with
  | zero =>
    have hie : i = 1 := by omega
    subst i
    exact ⟨_, ladder_index I X T hA hB hC 0 ht _, source_spare I X T hA hB hC 0 ht a⟩
  | succ t =>
    let P := build I X T hA hB hC t (by omega)
    obtain ⟨c, hc, hv⟩ := P.ceiling_at (Nat.le_succ (t + 2))
      (state X a) (state_admitted X a) (state_proper X a)
      (G := GrowthPaddedStepRows.grid P) (H := GrowthPaddedStepRows.ceiling P)
      (fun _ hz => (PairedSlotComparison.sourceGrid_visible hz).mono (Nat.le_succ _))
      ((PairedSlotComparison.sourceGrid_visible
        (PairedSlotComparison.sourceGrid_endpoint le_rfl)).mono (Nat.le_succ _))
      (fun f => by rw [state_profile]; exact anchor_bound X a f) i hi (by omega)
    refine ⟨GrowthPaddedStepRows.old P (by omega) c,
      (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans hc, ?_⟩
    change GrowthPaddedStepRows.source P _ _ a (GrowthPaddedStepRows.old P _ c) = _
    rw [GrowthPaddedStepRows.source_old]
    exact hv

end
end VaughtConjecture.Knight.GrowthPaddedNativeRows

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GrowthPaddedOwnerProvenance
section _Consolidated_004

/-! # Birth provenance for every inherited higher growth owner

The producer exhausts the actual installed inventory. Its returned maps preserve
occurrence order, every base coordinate, and the owner's entire native row.
No provenance or hidden-completion hypothesis is supplied by the caller.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedOwnerProvenance
open Transform Value ExtOrd Growth GrowthOrderedBase GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration GrowthPaddedNativeRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Constructed birth data for an actual owner on a fixed final carrier. -/
structure Origin (t : ℕ) (ht : t + 2 ≤ A.card)
    (c : Cell (build I X T hA hB hC t ht).carrier) where
  birth : ℕ
  birth_le : birth ≤ t
  height : birth + 2 ≤ A.card
  member : Catalogue X (birth + 2)
  map : Cell (build I X T hA hB hC birth height).carrier →
    Cell (build I X T hA hB hC t ht).carrier
  order : StrictMono map
  index : ∀ d, (build I X T hA hB hC t ht).carrier.cell (map d) =
    (build I X T hA hB hC birth height).carrier.cell d
  base : ∀ d, map ((build I X T hA hB hC birth height).baseMap d) =
    (build I X T hA hB hC t ht).baseMap d
  occurrence : map (owner I X T hA hB hC birth height member) = c
  domain : (build I X T hA hB hC birth height).carrier.below
      ((build I X T hA hB hC birth height).carrier.cell
        (owner I X T hA hB hC birth height member)) ≃
    (build I X T hA hB hC t ht).carrier.below
      ((build I X T hA hB hC t ht).carrier.cell c)
  domain_val : ∀ d, (domain d).1 = map d.1
  row : ∀ d, (build I X T hA hB hC t ht).rows.E c (domain d) =
    source I X T hA hB hC birth height member d.1

def native (t : ℕ) (ht : t + 2 ≤ A.card) (a : Catalogue X (t + 2)) :
    Origin I X T hA hB hC t ht (owner I X T hA hB hC t ht a) where
  birth := t
  birth_le := le_rfl
  height := ht
  member := a
  map := id
  order := strictMono_id
  index _ := rfl
  base _ := rfl
  occurrence := rfl
  domain := Equiv.refl _
  domain_val _ := rfl
  row := owner_row I X T hA hB hC t ht a

def inherit (t : ℕ) (ht : (t + 1) + 2 ≤ A.card)
    (c : Cell (build I X T hA hB hC t (by omega)).carrier)
    (O : Origin I X T hA hB hC t (by omega) c) :
    Origin I X T hA hB hC (t + 1) ht
      (GrowthPaddedStepRows.old (build I X T hA hB hC t (by omega)) (by omega) c) where
  birth := O.birth
  birth_le := O.birth_le.trans (Nat.le_succ t)
  height := O.height
  member := O.member
  map d := GrowthPaddedStepRows.old (build I X T hA hB hC t (by omega)) (by omega) (O.map d)
  order := (SourceLayerCarrier.old_order _ _ _ (Nat.succ_pos _) (by omega)).comp O.order
  index d := (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans (O.index d)
  base d := congrArg (GrowthPaddedStepRows.old _ _) (O.base d)
  occurrence := congrArg (GrowthPaddedStepRows.old _ _) O.occurrence
  domain := O.domain.trans (GrowthPaddedStepRows.ownerEquiv
    (build I X T hA hB hC t (by omega)) (by omega) (by omega) c)
  domain_val d := congrArg (GrowthPaddedStepRows.old _ _) (O.domain_val d)
  row d := (GrowthPaddedStepRows.inherited_row
    (build I X T hA hB hC t (by omega)) (by omega) (by omega) c (O.domain d)).trans (O.row d)

/-- Exhaustive actual-owner provenance, including every inherited layer. -/
theorem exists_origin (t : ℕ) (ht : t + 2 ≤ A.card)
    (c : Cell (build I X T hA hB hC t ht).carrier)
    (hc : (build I X T hA hB hC t ht).carrier.scope c = A)
    (hg : 2 ≤ (build I X T hA hB hC t ht).carrier.grade c) :
    Nonempty (Origin I X T hA hB hC t ht c) := by
  induction t with
  | zero =>
    rcases GrowthPaddedSuccessor.cell_cases I X T hA hB hC c with ⟨d, rfl⟩ | ⟨a, rfl⟩
    · have hi : (build I X T hA hB hC 0 ht).carrier.cell
          (GrowthPaddedSuccessor.old I X T hA hB hC d) =
          (base I X T hA hB hC).cell d :=
        SourceLayerCarrier.cell_toCell _ _ _ _ _ _
      have hs : (base I X T hA hB hC).scope d = A :=
        (congrArg Prod.fst hi).symm.trans hc
      have he := base_full_grade I X T hA hB hC d hs
      have hh : 2 ≤ (base I X T hA hB hC).grade d :=
        hg.trans_eq (congrArg Prod.snd hi)
      omega
    · exact ⟨native I X T hA hB hC 0 ht a⟩
  | succ t ih =>
    let P := build I X T hA hB hC t (by omega)
    obtain ⟨x, hx⟩ := (SourceLayerCarrier.enumeration P.carrier
      (Catalogue X (t + 2 + 1)) (t + 2 + 1) (Nat.succ_pos _) (by omega)).surjective c
    change SourceLayerCarrier.toCell _ _ _ _ _ x = c at hx
    rcases x with d | a
    · rw [← hx] at hc hg ⊢
      have hi : (build I X T hA hB hC (t + 1) ht).carrier.cell
          (SourceLayerCarrier.toCell P.carrier (Catalogue X (t + 2 + 1))
            (t + 2 + 1) (Nat.succ_pos _) (by omega) (.inl d)) = P.carrier.cell d :=
        SourceLayerCarrier.cell_toCell _ _ _ _ _ _
      obtain ⟨O⟩ := ih (by omega) d ((congrArg Prod.fst hi).symm.trans hc)
        (hg.trans_eq (congrArg Prod.snd hi))
      exact ⟨inherit I X T hA hB hC t ht d O⟩
    · rw [← hx]
      exact ⟨native I X T hA hB hC (t + 1) ht a⟩

/-- Canonical chosen provenance, constructed from the actual inventory. -/
def origin (t : ℕ) (ht : t + 2 ≤ A.card)
    (c : Cell (build I X T hA hB hC t ht).carrier)
    (hc : (build I X T hA hB hC t ht).carrier.scope c = A)
    (hg : 2 ≤ (build I X T hA hB hC t ht).carrier.grade c) :
    Origin I X T hA hB hC t ht c :=
  Classical.choice (exists_origin I X T hA hB hC t ht c hc hg)

/-- Arbitrary actual higher owner, arbitrary argument in its entire final
domain: the native source is recovered without supplied provenance. -/
theorem row_of_owner (t : ℕ) (ht : t + 2 ≤ A.card)
    (c : Cell (build I X T hA hB hC t ht).carrier)
    (hc : (build I X T hA hB hC t ht).carrier.scope c = A)
    (hg : 2 ≤ (build I X T hA hB hC t ht).carrier.grade c)
    (d : (build I X T hA hB hC t ht).carrier.below
      ((build I X T hA hB hC t ht).carrier.cell c)) :
    let O := origin I X T hA hB hC t ht c hc hg
    (build I X T hA hB hC t ht).rows.E c d =
      source I X T hA hB hC O.birth O.height O.member (O.domain.symm d).1 := by
  dsimp only
  let O := origin I X T hA hB hC t ht c hc hg
  exact (congrArg ((build I X T hA hB hC t ht).rows.E c)
    (O.domain.apply_symm_apply d)).symm.trans (O.row (O.domain.symm d))

namespace Origin
variable {I X T hA hB hC} {t : ℕ} {ht : t + 2 ≤ A.card}
  {c : Cell (build I X T hA hB hC t ht).carrier}
  (O : Origin I X T hA hB hC t ht c)

theorem owner_index : (build I X T hA hB hC t ht).carrier.cell c = (A, O.birth + 2) :=
  (congrArg _ O.occurrence).symm.trans ((O.index _).trans
    (GrowthPaddedNativeRows.owner_index I X T hA hB hC O.birth O.height O.member))

theorem row_bound (d : (build I X T hA hB hC t ht).carrier.below
    ((build I X T hA hB hC t ht).carrier.cell c)) :
    (build I X T hA hB hC t ht).rows.E c d ≤ ceiling I O.birth := by
  have he := O.row (O.domain.symm d)
  rw [O.domain.apply_symm_apply] at he
  exact he.le.trans (source_bound I X T hA hB hC O.birth O.height O.member _)

theorem row_diagonal :
    (build I X T hA hB hC t ht).rows.E c ⟨c, GradedLe.refl _⟩ =
      ceiling I O.birth := by
  let e : (build I X T hA hB hC O.birth O.height).carrier.below
      ((build I X T hA hB hC O.birth O.height).carrier.cell
        (owner I X T hA hB hC O.birth O.height O.member)) :=
    ⟨owner I X T hA hB hC O.birth O.height O.member, GradedLe.refl _⟩
  have he : O.domain e = ⟨c, GradedLe.refl _⟩ :=
    Subtype.ext ((O.domain_val e).trans O.occurrence)
  exact (congrArg ((build I X T hA hB hC t ht).rows.E c) he).symm.trans
    ((O.row e).trans (source_diagonal I X T hA hB hC O.birth O.height O.member))

/-- An actual base occurrence in this inherited owner's domain. -/
def baseArgument (d : Cell (GrowthPaddedContract.base I X T hA hB hC))
    (hd : GradedLe ((GrowthPaddedContract.base I X T hA hB hC).cell d) (A, O.birth + 2)) :
    (build I X T hA hB hC t ht).carrier.below
      ((build I X T hA hB hC t ht).carrier.cell c) :=
  ⟨(build I X T hA hB hC t ht).baseMap d, by rw [Layer.base_index, O.owner_index]; exact hd⟩

theorem row_base_source (d : Cell (GrowthPaddedContract.base I X T hA hB hC))
    (hd : GradedLe ((GrowthPaddedContract.base I X T hA hB hC).cell d) (A, O.birth + 2)) :
    (build I X T hA hB hC t ht).rows.E c (O.baseArgument d hd) =
      source I X T hA hB hC O.birth O.height O.member
        ((build I X T hA hB hC O.birth O.height).baseMap d) := by
  let e : (build I X T hA hB hC O.birth O.height).carrier.below
      ((build I X T hA hB hC O.birth O.height).carrier.cell
        (owner I X T hA hB hC O.birth O.height O.member)) :=
    ⟨(build I X T hA hB hC O.birth O.height).baseMap d, by
      rw [Layer.base_index, GrowthPaddedNativeRows.owner_index]; exact hd⟩
  have he : O.domain e = O.baseArgument d hd := Subtype.ext
    ((O.domain_val e).trans (O.base d))
  rw [← he, O.row]

/-- Present original fields are literal numerical columns. The membership
premise only asserts presence; absent future fields use the shadow theorem. -/
theorem row_original (d : Cell I.boundary)
    (hd : GradedLe (I.boundary.cell d) (A, O.birth + 2)) :
    (build I X T hA hB hC t ht).rows.E c
      (O.baseArgument (RelativeLadderLayer.old I.boundary (by omega : 0 < A.card) d)
        (by simpa only [RelativeLadderLayer.old_index] using hd)) =
      fields X (O.birth + 2) O.member (field I d) := by
  rw [row_base_source, source_original]

def ladderArgument (v : RelativeLadderLayer.Point
    (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1)) :
    (build I X T hA hB hC t ht).carrier.below
      ((build I X T hA hB hC t ht).carrier.cell c) :=
  O.baseArgument (RelativeLadderLayer.added I.boundary (by omega : 0 < A.card) v)
    (by rw [RelativeLadderLayer.added_index]; exact ⟨le_rfl, by omega⟩)

theorem row_ladder_source (v : RelativeLadderLayer.Point
    (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1)) :
    (build I X T hA hB hC t ht).rows.E c (O.ladderArgument v) =
      source I X T hA hB hC O.birth O.height O.member
        (ladder I X T hA hB hC O.birth O.height v) :=
  O.row_base_source _ _

/-- The full rank table, not merely represented-field readouts. -/
theorem row_ladder (v : RelativeLadderLayer.Point
    (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1)) :
    (build I X T hA hB hC t ht).rows.E c (O.ladderArgument v) =
      SupportLadderRows.image (RelativeLadderLayer.ranks (fields X 1))
        (anchor I X T hA hB hC O.birth O.height O.member)
        (LadderScalarRendering.level
          (LadderScalarRendering.values (fields X (O.birth + 2) O.member))
          (ceiling I O.birth)) v := by
  rw [O.row_ladder_source, source_ladder]

theorem row_shadow_sup (f : Field I.right.scheme I.left.scheme) :
    (Finset.univ : Finset (Catalogue X 1)).sup
      (fun b => (build I X T hA hB hC t ht).rows.E c
        (O.ladderArgument (SupportLadderRows.shadow b f))) =
      fields X (O.birth + 2) O.member f := by
  simp only [O.row_ladder_source]
  exact source_shadow_sup I X T hA hB hC O.birth O.height O.member f

theorem row_spare :
    (build I X T hA hB hC t ht).rows.E c
      (O.ladderArgument (SupportLadderRows.leaf (by exact Nat.succ_pos _)
        (anchor I X T hA hB hC O.birth O.height O.member))) = ceiling I O.birth := by
  rw [O.row_ladder_source]
  exact source_spare I X T hA hB hC O.birth O.height O.member

theorem row_ceiling_at (i : ℕ) (hi : 1 ≤ i) (hib : i ≤ O.birth + 2) :
    ∃ d : (build I X T hA hB hC t ht).carrier.below
        ((build I X T hA hB hC t ht).carrier.cell c),
      (build I X T hA hB hC t ht).carrier.cell d.1 = (A, i) ∧
        (build I X T hA hB hC t ht).rows.E c d = ceiling I O.birth := by
  obtain ⟨d, hd, hv⟩ := source_ceiling_at I X T hA hB hC O.birth O.height O.member i hi hib
  let e : (build I X T hA hB hC O.birth O.height).carrier.below
      ((build I X T hA hB hC O.birth O.height).carrier.cell
        (owner I X T hA hB hC O.birth O.height O.member)) :=
    ⟨d, by rw [hd, GrowthPaddedNativeRows.owner_index]; exact ⟨le_rfl, hib⟩⟩
  exact ⟨O.domain e, (congrArg _ (O.domain_val e)).trans ((O.index d).trans hd),
    (O.row e).trans hv⟩

end Origin

open GrowthPaddedCutTransport

/-- Explicit provenance of a specified birth leaf after any suffix of
installations. This uses the existing literal occurrence embedding. -/
def retained (s : ℕ) (hs : s + 2 ≤ A.card) (a : Catalogue X (s + 2)) :
    (u : ℕ) → (hu : s + u + 2 ≤ A.card) →
      Origin I X T hA hB hC (s + u) hu
        (advanceMap I X T hA hB hC s hs u hu (owner I X T hA hB hC s hs a))
  | 0, _ => native I X T hA hB hC s hs a
  | u + 1, hu => inherit I X T hA hB hC (s + u) hu _
      (retained s hs a u (by omega))

theorem retained_birth (s : ℕ) (hs : s + 2 ≤ A.card) (a : Catalogue X (s + 2))
    (u : ℕ) (hu : s + u + 2 ≤ A.card) :
    (retained I X T hA hB hC s hs a u hu).birth = s := by
  induction u with
  | zero => rfl
  | succ u ih => exact ih (by omega)

/-- Literal native row in every later build, at every actual birth-domain
argument (the domain transport is an equivalence). -/
theorem retained_row (s : ℕ) (hs : s + 2 ≤ A.card) (a : Catalogue X (s + 2))
    (u : ℕ) (hu : s + u + 2 ≤ A.card)
    (d : (build I X T hA hB hC s hs).carrier.below
      ((build I X T hA hB hC s hs).carrier.cell (owner I X T hA hB hC s hs a))) :
    (build I X T hA hB hC (s + u) hu).rows.E
      (advanceMap I X T hA hB hC s hs u hu (owner I X T hA hB hC s hs a))
      ⟨advanceMap I X T hA hB hC s hs u hu d.1, by
        rw [advance_index, advance_index]; exact d.2⟩ =
      source I X T hA hB hC s hs a d.1 :=
  (advance_row I X T hA hB hC s hs u hu _ d).trans
    (GrowthPaddedNativeRows.owner_row I X T hA hB hC s hs a d)

theorem retained_ladder_row (s : ℕ) (hs : s + 2 ≤ A.card) (a : Catalogue X (s + 2))
    (u : ℕ) (hu : s + u + 2 ≤ A.card)
    (v : RelativeLadderLayer.Point
      (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1)) :
    (build I X T hA hB hC (s + u) hu).rows.E
      (advanceMap I X T hA hB hC s hs u hu (owner I X T hA hB hC s hs a))
      ⟨ladder I X T hA hB hC (s + u) hu v, by
        rw [ladder_index, advance_index, GrowthPaddedNativeRows.owner_index]
        exact ⟨le_rfl, by omega⟩⟩ =
      SupportLadderRows.image (RelativeLadderLayer.ranks (fields X 1))
        (anchor I X T hA hB hC s hs a)
        (LadderScalarRendering.level (LadderScalarRendering.values (fields X (s + 2) a))
          (ceiling I s)) v := by
  have hr := retained_row I X T hA hB hC s hs a u hu
    ⟨ladder I X T hA hB hC s hs v, by
      rw [ladder_index, GrowthPaddedNativeRows.owner_index]; exact ⟨le_rfl, by omega⟩⟩
  have hv := advance_baseMap I X T hA hB hC s hs u hu
    (RelativeLadderLayer.added I.boundary (by omega : 0 < A.card) v)
  exact ((build I X T hA hB hC (s + u) hu).rows.E_congr' rfl hv.symm).trans
    (hr.trans (source_ladder I X T hA hB hC s hs a v))

/-- Acceptance regression: a grade-three owner inherited in grade four or
any later build retains its entire native padded table, unused rungs and
foreign shadows included. -/
theorem grade_three_in_later (h3 : 3 ≤ A.card) (u : ℕ)
    (hu : 1 + (u + 1) + 2 ≤ A.card) (a : Catalogue X 3)
    (v : RelativeLadderLayer.Point
      (X := Field I.right.scheme I.left.scheme) (Q := Catalogue X 1)) :
    (build I X T hA hB hC (1 + (u + 1)) hu).rows.E
      (advanceMap I X T hA hB hC 1 h3 (u + 1) hu (owner I X T hA hB hC 1 h3 a))
      ⟨ladder I X T hA hB hC (1 + (u + 1)) hu v, by
        rw [ladder_index, advance_index, GrowthPaddedNativeRows.owner_index]
        exact ⟨le_rfl, by omega⟩⟩ =
      SupportLadderRows.image (RelativeLadderLayer.ranks (fields X 1))
        (anchor I X T hA hB hC 1 h3 a)
        (LadderScalarRendering.level (LadderScalarRendering.values (fields X 3 a))
          (ceiling I 1)) v :=
  retained_ladder_row I X T hA hB hC 1 h3 a (u + 1) hu v

end
end VaughtConjecture.Knight.GrowthPaddedOwnerProvenance

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GrowthHigherMixedRows
section _Consolidated_005

/-! # Higher-owner columns on the actual replicated growth carrier

The final build and observation cutoff are independent. Every inherited higher
owner has its own birth provenance, and the entire padded base has named copies
at the observed mixed scope. No lawful extension is used to obtain these rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration SupportLadderRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)

abbrev tower := build I X T hA hB hC t ht
abbrev carrier := GrowthReplicatedRows.carrier (tower I X T hA hB hC t ht)
abbrev rows := GrowthReplicatedRows.rows (tower I X T hA hB hC t ht)
abbrev erase := GrowthReplicatedRows.erase (tower I X T hA hB hC t ht)

local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "Pt" => RelativeLadderLayer.Point (X := Fld) (Q := Catalogue X 1)

def original (d : Cell I.boundary) : Cell (P).carrier :=
  (P).baseMap (RelativeLadderLayer.old I.boundary (by omega : 0 < A.card) d)

theorem original_index (d : Cell I.boundary) : (P).carrier.cell
    (original I X T hA hB hC t ht d) = I.boundary.cell d :=
  ((P).base_index _).trans (RelativeLadderLayer.old_index _ _ d)

abbrev ladder (v : Pt) : Cell (P).carrier :=
  GrowthPaddedNativeRows.ladder I X T hA hB hC t ht v

theorem ladder_index (v : Pt) : (P).carrier.cell
    (ladder I X T hA hB hC t ht v) = (A, 1) :=
  GrowthPaddedNativeRows.ladder_index I X T hA hB hC t ht v

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (j : ℕ) (hj : j ≤ U.card)

def place (c : Cell (P).carrier) (hc : (P).carrier.scope c = A)
    (hg : (P).carrier.grade c ≤ j) : (D).below (U, j) :=
  ⟨ScopeReplicationCarrier.atScope (P).carrier B C U
      (by rw [GrowthPaddedIteration.build_plan]; exact hU) hm c hc (hg.trans hj),
    by rw [ScopeReplicationCarrier.atScope_index]; exact ⟨le_rfl, hg⟩⟩

theorem place_index (c) (hc) (hg) : (D).cell
    (place I X T hA hB hC t ht U hU hm j hj c hc hg).1 = (U, (P).carrier.grade c) :=
  ScopeReplicationCarrier.atScope_index (P).carrier B C U _ hm c hc (hg.trans hj)

theorem erase_place (c) (hc) (hg) : erase I X T hA hB hC t ht
    (place I X T hA hB hC t ht U hU hm j hj c hc hg).1 = c :=
  ScopeReplicationCarrier.erase_atScope (P).carrier B C U _ hm c hc (hg.trans hj)

variable (hj0 : 1 ≤ j)

def ladderAt (v : Pt) : (D).below (U, j) :=
  place I X T hA hB hC t ht U hU hm j hj (ladder I X T hA hB hC t ht v)
    (congrArg Prod.fst (ladder_index I X T hA hB hC t ht v))
    ((congrArg Prod.snd (ladder_index I X T hA hB hC t ht v)).le.trans hj0)

theorem ladderAt_index (v : Pt) : (D).cell
    (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 v).1 = (U, 1) :=
  (place_index I X T hA hB hC t ht U hU hm j hj _ _ _).trans
    (congrArg (fun k => (U, k)) (congrArg Prod.snd (ladder_index I X T hA hB hC t ht v)))

theorem erase_ladderAt (v : Pt) : erase I X T hA hB hC t ht
    (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 v).1 =
      ladder I X T hA hB hC t ht v :=
  erase_place I X T hA hB hC t ht U hU hm j hj _ _ _

def shadowSup (p : (D).below (U, j) → ExtOrd) (f : Fld) : ExtOrd :=
  Finset.univ.sup fun a : Catalogue X 1 =>
    p (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 (shadow a f))

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GrowthHigherMixedCharts
section _Consolidated_006

/-! # Actual higher-owner charts and decreasing grade maxima

The row identities are consumed on an arbitrary lawful mixed prescription.
Each owner's own locality reads the complete shadow vector capped at that
owner. Its actual lower ceiling occurrences force the bounds needed for a
grade-dependent original projection. No cross-grade rendering equality occurs.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration SupportLadderRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Rows" => rows I X T hA hB hC t ht
local notation "Fld" => Field I.right.scheme I.left.scheme

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (j : ℕ) (hj : j ≤ U.card) (hj0 : 1 ≤ j)
  {p : CellScheme.below (carrier I X T hA hB hC t ht) (U, j) → ExtOrd}

def nativeArgument (c : Cell (P).carrier) (hc : (P).carrier.scope c = A)
    (z : (D).below (U, j)) (hz : (D).grade z.1 ≤ (P).carrier.grade c) :
    (P).carrier.below ((P).carrier.cell c) :=
  ⟨erase I X T hA hB hC t ht z.1,
    ((P).carrier.isPlan.subset_of_mem ((P).carrier.scope_mem_plan _)).trans hc.symm.le,
    (ScopeReplicationCarrier.erase_grade (P).carrier B C z.1).le.trans hz⟩

theorem exists_owner_chart (hp : RespectsSemanticsBelow Rows (U, j) p)
    (c : Cell (P).carrier) (hc : (P).carrier.scope c = A) (hg : (P).carrier.grade c ≤ j) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop ((P).carrier.grade c)) τ ∧
      ∀ (z : (D).below (U, j)) (hz : (D).grade z.1 ≤ (P).carrier.grade c),
        τ ((P).rows.E c (nativeArgument I X T hA hB hC t ht U j c hc z hz)) =
          min (p z) (p (place I X T hA hB hC t ht U hU hm j hj c hc hg)) := by
  let q := place I X T hA hB hC t ht U hU hm j hj c hc hg
  let self : (D).below ((D).cell q.1) := ⟨q.1, GradedLe.refl _⟩
  obtain ⟨τ, hτ, -, hr⟩ := exists_bounded_exact_capped_witness
    (c := self) (fun d => d.2.2) (hp.orderly q).symm (hp.locality q)
  have hgrade := congrArg Prod.snd (place_index I X T hA hB hC t ht U hU hm j hj c hc hg)
  change (D).grade q.1 = (P).carrier.grade c at hgrade
  change Witness (gTop ((D).grade q.1)) τ at hτ
  rw [hgrade] at hτ
  refine ⟨τ, hτ, ?_⟩
  intro z hz
  let d : (D).below ((D).cell q.1) :=
    ⟨z.1, by rw [place_index]; exact ⟨z.2.1, hz⟩⟩
  have he : Semantics.E Rows q.1 d =
      (P).rows.E c (nativeArgument I X T hA hB hC t ht U j c hc z hz) :=
    (P).rows.E_congr (erase_place I X T hA hB hC t ht U hU hm j hj c hc hg) rfl
  exact (congrArg τ he.symm).trans (hr d)

section Owner
variable (c : Cell (tower I X T hA hB hC t ht).carrier)
  (hc : (tower I X T hA hB hC t ht).carrier.scope c = A)
  (hg : (tower I X T hA hB hC t ht).carrier.grade c ≤ j)
  (O : GrowthPaddedOwnerProvenance.Origin I X T hA hB hC t ht c)
  {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop ((tower I X T hA hB hC t ht).carrier.grade c)) τ)
  (hread : ∀ (z : CellScheme.below (carrier I X T hA hB hC t ht) (U, j))
      (hz : (carrier I X T hA hB hC t ht).grade z.1 ≤
        (tower I X T hA hB hC t ht).carrier.grade c),
    τ ((tower I X T hA hB hC t ht).rows.E c
      (nativeArgument I X T hA hB hC t ht U j c hc z hz)) =
        min (p z) (p (place I X T hA hB hC t ht U hU hm j hj c hc hg)))

include hτ hread in
theorem owner_recognition (f : Fld) :
    τ (fields X (O.birth + 2) O.member f) =
      min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p f)
        (p (place I X T hA hB hC t ht U hU hm j hj c hc hg)) := by
  rw [← O.row_shadow_sup f, Finset.apply_sup_eq_sup_comp_of_linearOrder τ hτ.mono hτ.bot,
    shadowSup, GrowthLeafRecognition.cap_sup]
  apply Finset.sup_congr rfl
  intro a _
  have hz : (D).grade
      (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 (shadow a f)).1 ≤
      (P).carrier.grade c :=
    (congrArg Prod.snd (ladderAt_index I X T hA hB hC t ht U hU hm j hj hj0 _)).le.trans
      ((P).carrier.grade_pos c)
  exact (congrArg τ ((P).rows.E_congr rfl
    (erase_ladderAt I X T hA hB hC t ht U hU hm j hj hj0 (shadow a f))).symm).trans
      (hread _ hz)

include hread in
theorem owner_ceiling : τ (GrowthPaddedNativeRows.ceiling I O.birth) =
    p (place I X T hA hB hC t ht U hU hm j hj c hc hg) := by
  have hz : (D).grade (place I X T hA hB hC t ht U hU hm j hj c hc hg).1 ≤
      (P).carrier.grade c :=
    (congrArg Prod.snd (place_index I X T hA hB hC t ht U hU hm j hj c hc hg)).le
  have hr := hread (place I X T hA hB hC t ht U hU hm j hj c hc hg) hz
  have he : (P).rows.E c (nativeArgument I X T hA hB hC t ht U j c hc
      (place I X T hA hB hC t ht U hU hm j hj c hc hg) hz) =
        GrowthPaddedNativeRows.ceiling I O.birth :=
    ((P).rows.E_congr rfl (erase_place I X T hA hB hC t ht U hU hm j hj c hc hg)).trans
      O.row_diagonal
  rw [he, min_self] at hr
  exact hr

include O hread in
/-- An actual earlier-grade occurrence, not just a numerical height bound. -/
theorem exists_lower_dominator (i : ℕ) (hi : 1 ≤ i) (hic : i ≤ (P).carrier.grade c) :
    ∃ d : (D).below (U, j), (D).cell d.1 = (U, i) ∧
      p (place I X T hA hB hC t ht U hU hm j hj c hc hg) ≤ p d := by
  have hbirth := congrArg Prod.snd O.owner_index
  change (P).carrier.grade c = O.birth + 2 at hbirth
  obtain ⟨d, hd, hv⟩ := O.row_ceiling_at i hi (hic.trans_eq hbirth)
  have hds : (P).carrier.scope d.1 = A := congrArg Prod.fst hd
  have hdg : (P).carrier.grade d.1 = i := congrArg Prod.snd hd
  let z := place I X T hA hB hC t ht U hU hm j hj d.1 hds (hdg.le.trans (hic.trans hg))
  have hzi : (D).cell z.1 = (U, i) :=
    (place_index I X T hA hB hC t ht U hU hm j hj _ _ _).trans
      (congrArg (fun k => (U, k)) hdg)
  have hzg : (D).grade z.1 ≤ (P).carrier.grade c := (congrArg Prod.snd hzi).le.trans hic
  have he : (P).rows.E c (nativeArgument I X T hA hB hC t ht U j c hc z hzg) =
      GrowthPaddedNativeRows.ceiling I O.birth :=
    ((P).rows.E_congr rfl (erase_place I X T hA hB hC t ht U hU hm j hj _ _ _)).trans hv
  have hr := hread z hzg
  rw [he, owner_ceiling I X T hA hB hC t ht U hU hm j hj c hc hg O hread] at hr
  exact ⟨z, hzi, min_eq_right_iff.mp hr.symm⟩

include O hτ hread in
theorem owner_original_readback (z : (D).below (U, j)) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC t ht z.1 = original I X T hA hB hC t ht d)
    (hzc : (D).grade z.1 ≤ (P).carrier.grade c) :
    min (p z) (p (place I X T hA hB hC t ht U hU hm j hj c hc hg)) =
      min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d))
        (p (place I X T hA hB hC t ht U hU hm j hj c hc hg)) := by
  have hdg : I.boundary.grade d ≤ O.birth + 2 := by
    have he := ScopeReplicationCarrier.erase_grade (P).carrier B C z.1
    change (P).carrier.grade (erase I X T hA hB hC t ht z.1) = (D).grade z.1 at he
    rw [hz] at he
    have hi := congrArg Prod.snd (original_index I X T hA hB hC t ht d)
    have hb := congrArg Prod.snd O.owner_index
    change (P).carrier.grade c = O.birth + 2 at hb
    exact hi.symm.le.trans (he.le.trans (hzc.trans_eq hb))
  have hd : GradedLe (I.boundary.cell d) (A, O.birth + 2) :=
    ⟨I.boundary.isPlan.subset_of_mem (I.boundary.scope_mem_plan d), hdg⟩
  have he : (P).rows.E c (nativeArgument I X T hA hB hC t ht U j c hc z hzc) =
      fields X (O.birth + 2) O.member (GrowthOrderedBase.field I d) :=
    ((P).rows.E_congr rfl hz).trans (O.row_original d hd)
  exact (hread z hzc).symm.trans ((congrArg τ he).trans
    (owner_recognition I X T hA hB hC t ht U hU hm j hj hj0 c hc hg O hτ hread _))

end Owner

/-- Maximum over every actual occurrence of this grade, not just selected leaves. -/
def gradeMax (p : (D).below (U, j) → ExtOrd) (i : ℕ) : ExtOrd := by
  classical
  letI := Fintype.ofFinite ((D).below (U, j))
  exact (Finset.univ : Finset ((D).below (U, j))).sup fun z =>
    if (D).grade z.1 = i then p z else ⊥

theorem le_gradeMax (p : (D).below (U, j) → ExtOrd) (i : ℕ)
    (z : (D).below (U, j)) (hz : (D).grade z.1 = i) :
    p z ≤ gradeMax I X T hA hB hC t ht U j p i := by
  classical
  let _ := Fintype.ofFinite ((D).below (U, j))
  have h := Finset.le_sup (s := (Finset.univ : Finset ((D).below (U, j))))
    (f := fun w => if (D).grade w.1 = i then p w else ⊥) (Finset.mem_univ z)
  simpa only [gradeMax, ite_eq_left hz] using h

theorem chart_gradeMax {i : ℕ} (Ch : AmbientGradeCharts.Chart Rows (U, j) p i) :
    p Ch.owner = gradeMax I X T hA hB hC t ht U j p i := by
  classical
  let _ := Fintype.ofFinite ((D).below (U, j))
  refine le_antisymm (le_gradeMax I X T hA hB hC t ht U j p i _ Ch.grade) ?_
  apply Finset.sup_le
  intro z _
  split_ifs with hz
  · exact Ch.dominates z hz
  · exact bot_le

include hU hj in
theorem exists_grade_chart (hp : RespectsSemanticsBelow Rows (U, j) p)
    (i : ℕ) (hi : 1 ≤ i) (hij : i ≤ j) (hit : i ≤ t + 2) :
    Nonempty (AmbientGradeCharts.Chart Rows (U, j) p i) := by
  obtain ⟨c, hc⟩ := GrowthReplicatedRows.complete_through I X T hA hB hC t ht
    (V := (U, i)) (Plan.mem_gradedPlan.mpr ⟨hU, hi, hij.trans hj⟩) hit
  exact AmbientGradeCharts.exists_chart hp
    ⟨⟨c, by rw [hc]; exact ⟨le_rfl, hij⟩⟩, hc⟩

theorem exists_maximal_owner (hp : RespectsSemanticsBelow Rows (U, j) p)
    (i : ℕ) (hi : 1 ≤ i) (hij : i ≤ j) (hit : i ≤ t + 2) :
    ∃ (c : Cell (P).carrier) (hc : (P).carrier.scope c = A)
      (hg : (P).carrier.grade c = i),
      p (place I X T hA hB hC t ht U hU hm j hj c hc (hg.le.trans hij)) =
        gradeMax I X T hA hB hC t ht U j p i := by
  obtain ⟨Ch⟩ := exists_grade_chart I X T hA hB hC t ht U hU j hj hp i hi hij hit
  have he := ScopeReplicationCharts.erase_index (P).carrier B C
    (GrowthReplicatedRows.proper_covered P) hm Ch.owner.1 Ch.index
  let c := erase I X T hA hB hC t ht Ch.owner.1
  have hc : (P).carrier.scope c = A := congrArg Prod.fst he
  have hg : (P).carrier.grade c = i := congrArg Prod.snd he
  refine ⟨c, hc, hg, ?_⟩
  have hv := GrowthReplicatedRows.copy_eq P hp Ch.owner
    (place I X T hA hB hC t ht U hU hm j hj c hc (hg.le.trans hij))
    (by change ((D).cell Ch.owner.1).1 ⊆ ((D).cell _).1
        rw [Ch.index, place_index])
    (erase_place I X T hA hB hC t ht U hU hm j hj c hc (hg.le.trans hij)).symm
  exact hv.symm.trans (chart_gradeMax I X T hA hB hC t ht U j Ch)

include hU hm hj in
/-- Native lower ceilings force decreasing maxima, including comparison to
grade one. Nothing is inferred from independent selected renderings. -/
theorem gradeMax_antitone (hp : RespectsSemanticsBelow Rows (U, j) p)
    (i k : ℕ) (hi : 1 ≤ i) (hk : 2 ≤ k) (hik : i ≤ k)
    (hkj : k ≤ j) (hkt : k ≤ t + 2) :
    gradeMax I X T hA hB hC t ht U j p k ≤ gradeMax I X T hA hB hC t ht U j p i := by
  obtain ⟨c, hc, hg, hmax⟩ := exists_maximal_owner I X T hA hB hC t ht U hU hm j hj hp
    k (by omega) hkj hkt
  let O := GrowthPaddedOwnerProvenance.origin I X T hA hB hC t ht c hc (hk.trans_eq hg.symm)
  obtain ⟨τ, hτ, hr⟩ := exists_owner_chart I X T hA hB hC t ht U hU hm j hj hp
    c hc (hg.le.trans hkj)
  obtain ⟨d, hd, hle⟩ := exists_lower_dominator I X T hA hB hC t ht U hU hm j hj
    c hc (hg.le.trans hkj) O hr i hi (hik.trans_eq hg.symm)
  exact hmax.symm.le.trans (hle.trans (le_gradeMax I X T hA hB hC t ht U j p i d
    (congrArg Prod.snd hd)))

/-- Exact present-original readback at every grade at least two on the fixed
final carrier. Lower values are not clipped to a higher owner's maximum. -/
theorem original_readback (hp : RespectsSemanticsBelow Rows (U, j) p)
    (z : (D).below (U, j)) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC t ht z.1 = original I X T hA hB hC t ht d)
    (hg2 : 2 ≤ (D).grade z.1) (hgt : (D).grade z.1 ≤ t + 2) :
    p z = min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d))
      (gradeMax I X T hA hB hC t ht U j p ((D).grade z.1)) := by
  obtain ⟨c, hc, hg, hmax⟩ := exists_maximal_owner I X T hA hB hC t ht U hU hm j hj hp
    ((D).grade z.1) (by omega) z.2.2 hgt
  let O := GrowthPaddedOwnerProvenance.origin I X T hA hB hC t ht c hc (hg2.trans_eq hg.symm)
  obtain ⟨τ, hτ, hr⟩ := exists_owner_chart I X T hA hB hC t ht U hU hm j hj hp
    c hc (hg.le.trans z.2.2)
  have he := owner_original_readback I X T hA hB hC t ht U hU hm j hj hj0
    c hc (hg.le.trans z.2.2) O hτ hr z d hz hg.symm.le
  rw [hmax, min_eq_left (le_gradeMax I X T hA hB hC t ht U j p _ z rfl)] at he
  exact he

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.GrowthHigherMixedRecognition
section _Consolidated_007

/-! # Complete-field admission from arbitrary higher mixed sections

The lawful grade-one restriction provides finite bottom reflection for each
higher owner's actual chart. Each positive grade maximum therefore produces
an admitted capped complete vector; a zero maximum uses the independent zero
state. Neither admission nor a whole-section extension is an input.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration SupportLadderRows LadderScalarRendering
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Rows" => rows I X T hA hB hC t ht
local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "Pt" => RelativeLadderLayer.Point (X := Fld) (Q := Catalogue X 1)
local notation "ranks₁" => RelativeLadderLayer.ranks (fields X 1)
local notation "rungs" => RelativeLadderLayer.rungs (X := Fld)

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (j : ℕ) (hj : j ≤ U.card) (hj0 : 1 ≤ j)
  {p : CellScheme.below (carrier I X T hA hB hC t ht) (U, j) → ExtOrd}

theorem ladder_lawful (hp : RespectsSemanticsBelow Rows (U, j) p) :
    SupportLadderRows.Lawful ranks₁
      (fun v => p (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 v)) := by
  exact GrowthMixedGradeOne.ladder_lawful I X T hA hB hC P U
    (by rw [GrowthPaddedIteration.build_plan]; exact hU) hm
    (hp.mono (show GradedLe (U, 1) (U, j) from ⟨le_rfl, hj0⟩))

section Owner
variable (c : Cell (tower I X T hA hB hC t ht).carrier)
  (hc : (tower I X T hA hB hC t ht).carrier.scope c = A)
  (hg : (tower I X T hA hB hC t ht).carrier.grade c ≤ j)
  (O : GrowthPaddedOwnerProvenance.Origin I X T hA hB hC t ht c)
  {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop ((tower I X T hA hB hC t ht).carrier.grade c)) τ)
  (hread : ∀ (z : CellScheme.below (carrier I X T hA hB hC t ht) (U, j))
      (hz : (carrier I X T hA hB hC t ht).grade z.1 ≤
        (tower I X T hA hB hC t ht).carrier.grade c),
    τ ((tower I X T hA hB hC t ht).rows.E c
      (nativeArgument I X T hA hB hC t ht U j c hc z hz)) =
        min (p z) (p (place I X T hA hB hC t ht U hU hm j hj c hc hg)))

include hread in
theorem owner_ladder_read (v : Pt) :
    τ (SupportLadderRows.image ranks₁
      (GrowthPaddedNativeRows.anchor I X T hA hB hC O.birth O.height O.member)
      (LadderScalarRendering.level (values (fields X (O.birth + 2) O.member))
        (GrowthPaddedNativeRows.ceiling I O.birth)) v) =
      min (p (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 v))
        (p (place I X T hA hB hC t ht U hU hm j hj c hc hg)) := by
  have hz : (D).grade (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 v).1 ≤
      (P).carrier.grade c :=
    (congrArg Prod.snd (ladderAt_index I X T hA hB hC t ht U hU hm j hj hj0 v)).le.trans
      ((P).carrier.grade_pos c)
  have he : (P).rows.E c (nativeArgument I X T hA hB hC t ht U j c hc
      (ladderAt I X T hA hB hC t ht U hU hm j hj hj0 v) hz) =
      (P).rows.E c (O.ladderArgument v) :=
    (P).rows.E_congr rfl (erase_ladderAt I X T hA hB hC t ht U hU hm j hj hj0 v)
  exact (congrArg τ (he.trans (O.row_ladder v)).symm).trans (hread _ hz)

include hj0 hτ hread in
/-- Reflection on every complete field, including hidden and future fields.
No global bottom-reflection property of the chart is asserted. -/
theorem owner_bottom_reflection (hp : RespectsSemanticsBelow Rows (U, j) p)
    (hne : p (place I X T hA hB hC t ht U hU hm j hj c hc hg) ≠ ⊥) (f : Fld) :
    τ (fields X (O.birth + 2) O.member f) = ⊥ → fields X (O.birth + 2) O.member f = ⊥ := by
  let a := GrowthPaddedNativeRows.anchor I X T hA hB hC O.birth O.height O.member
  let H := GrowthPaddedNativeRows.ceiling I O.birth
  have hceil := owner_ceiling I X T hA hB hC t ht U hU hm j hj c hc hg O hread
  have hHne : H ≠ ⊥ := fun hz => hne (hceil.symm.trans ((congrArg τ hz).trans hτ.bot))
  have : Nonempty (Catalogue X 1) := ⟨GrowthLeafRecognition.zeroMember I X 1 le_rfl⟩
  have h0 : LadderScalarRendering.level (values (fields X (O.birth + 2) O.member)) H 0 = ⊥ :=
    level_zero _ _
  have hf : ∀ i, 0 < i → i ≤ rungs →
      LadderScalarRendering.level (values (fields X (O.birth + 2) O.member)) H i ≠ ⊥ :=
    fun i hi _ => level_pos (bot_not_values _) (values_bound (anchor_bound X O.member)) hHne hi
  have hspare : τ (LadderScalarRendering.level (values (fields X (O.birth + 2) O.member)) H rungs) =
      p (place I X T hA hB hC t ht U hU hm j hj c hc hg) := by
    have he := O.row_ladder (SupportLadderRows.leaf (GrowthLeafRecognition.rungs_pos I) a)
    rw [O.row_spare] at he
    rw [SupportLadderRows.image, SupportLadderRows.index_leaf,
      FiniteProfileControllers.cut_refl] at he
    exact (congrArg τ he.symm).trans hceil
  have hr := owner_ladder_read I X T hA hB hC t ht U hU hm j hj hj0 c hc hg O hread
  have hrefl := SupportLadderRows.bottom_reflection_image (GrowthLeafRecognition.rank_le_rungs I X)
    (GrowthLeafRecognition.rungs_pos I) (ladder_lawful I X T hA hB hC t ht U hU hm j hj hj0 hp)
    a h0 hf hne hr hspare (shadow a f)
  rw [SupportLadderRows.image, GrowthLeafRecognition.index_shadow_self,
    GrowthPaddedNativeRows.anchor_ranks, field_readback] at hrefl
  exact hrefl.mp

end Owner

/-- Admission of each grade-capped complete shadow vector is constructed from
the actual maximal owner's chart. There is no upward-admission step. -/
theorem exists_admitted_at (hp : RespectsSemanticsBelow Rows (U, j) p)
    (k : ℕ) (hk : 2 ≤ k) (hkj : k ≤ j) (hkt : k ≤ t + 2) :
    ∃ S : State I.right.scheme I.left.scheme, Admitted X k S ∧
      ∀ f, S.profile f = min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p f)
        (gradeMax I X T hA hB hC t ht U j p k) := by
  by_cases hz : gradeMax I X T hA hB hC t ht U j p k = ⊥
  · exact ⟨zero, zero_admitted X k, fun f => by rw [hz, min_bot_right]; cases f <;> rfl⟩
  obtain ⟨c, hc, hg, hmax⟩ := exists_maximal_owner I X T hA hB hC t ht U hU hm j hj hp
    k (by omega) hkj hkt
  let O := GrowthPaddedOwnerProvenance.origin I X T hA hB hC t ht c hc (hk.trans_eq hg.symm)
  obtain ⟨τ, hτ, hr⟩ := exists_owner_chart I X T hA hB hC t ht U hU hm j hj hp
    c hc (hg.le.trans hkj)
  have hb : O.birth + 2 = k := (congrArg Prod.snd O.owner_index).symm.trans hg
  have hτ' : Witness (gTop (O.birth + 2)) τ := hb.symm ▸ (hg ▸ hτ)
  refine ⟨(state X O.member).map τ, hb ▸ ?_, fun f => ?_⟩
  · refine Admitted.map_on_profile X (state_admitted X O.member) hτ' (by omega) fun f hf => ?_
    rw [state_profile] at hf ⊢
    exact owner_bottom_reflection I X T hA hB hC t ht U hU hm j hj hj0 c hc
      (hg.le.trans hkj) O hτ hr hp (fun he => hz (hmax.symm.trans he)) f hf
  · rw [State.profile_map, state_profile, ← hmax]
    exact owner_recognition I X T hA hB hC t ht U hU hm j hj hj0 c hc (hg.le.trans hkj) O hτ hr f

/-- Lawfulness on the entire original boundary, including originals absent
from the prescribed mixed scope, follows from the constructed admitted state. -/
theorem boundary_capped_lawful (hp : RespectsSemanticsBelow Rows (U, j) p)
    (k : ℕ) (hk : 2 ≤ k) (hkj : k ≤ j) (hkt : k ≤ t + 2) :
    RespectsSemanticsBelow I.rows (A, k) (fun d =>
      min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d.1))
        (gradeMax I X T hA hB hC t ht U j p k)) := by
  obtain ⟨S, hS, he⟩ := exists_admitted_at I X T hA hB hC t ht U hU hm j hj hj0 hp k hk hkj hkt
  have hl := boundary_lawful_at I X T hS
  simpa only [he] using hl

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.GrowthHigherMixedProjection
section _Consolidated_008

/-! # One lawful original projection at every installed mixed cutoff

Grade one is uncapped. At every higher grade the original projection uses
that grade's actual maximum. All capped prefixes are lawful on the whole
ordered boundary, so decreasing heights splice them lawfully without requiring
one uncapped higher-grade state or identifying different chart anchors.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthHigherMixed
open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract GrowthPaddedIteration SupportLadderRows LadderScalarRendering
open SharpWitnessComposition
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)
local notation "P" => tower I X T hA hB hC t ht
local notation "D" => carrier I X T hA hB hC t ht
local notation "Rows" => rows I X T hA hB hC t ht
local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "ranks₁" => RelativeLadderLayer.ranks (fields X 1)
local notation "rungs" => RelativeLadderLayer.rungs (X := Fld)

variable (U : Finset ι) (hU : U ∈ R)
  (hm : U = A ∨ ScopeReplicationCarrier.Mixed B C U)
  (j : ℕ) (hj : j ≤ U.card) (hj0 : 1 ≤ j)
  {p : CellScheme.below (carrier I X T hA hB hC t ht) (U, j) → ExtOrd}

theorem original_readback_one (hp : RespectsSemanticsBelow Rows (U, j) p)
    (z : (D).below (U, j)) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC t ht z.1 = original I X T hA hB hC t ht d)
    (hg : (D).grade z.1 = 1) :
    p z = shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d) := by
  exact GrowthMixedGradeOne.original_readback_one I X T hA hB hC P U
    (by rw [GrowthPaddedIteration.build_plan]; exact hU) hm
    (hp.mono (show GradedLe (U, 1) (U, j) from ⟨le_rfl, hj0⟩))
    ⟨z.1, z.2.1, hg.le⟩ d hz

theorem boundary_one (hp : RespectsSemanticsBelow Rows (U, j) p) :
    RespectsSemanticsBelow I.rows (A, 1)
      (fun d => shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p
        (GrowthOrderedBase.field I d.1)) := by
  have hplan : U ∈ (P).carrier.plan := by rw [GrowthPaddedIteration.build_plan]; exact hU
  let q : (D).below (U, 1) → ExtOrd := fun d => p (CellScheme.below.mono
    (show GradedLe (U, 1) (U, j) from ⟨le_rfl, hj0⟩) d)
  have hq : RespectsSemanticsBelow Rows (U, 1) q :=
    hp.mono (show GradedLe (U, 1) (U, j) from ⟨le_rfl, hj0⟩)
  obtain ⟨a, τ, hτ, hmax, hb, hread, -⟩ :=
    GrowthMixedGradeOne.exists_spare_chart I X T hA hB hC P U hplan hm hq
  have hl := RelativeLadderLayer.rank_respects I.boundary I.rows (GrowthOrderedBase.field I)
    (fields X 1) a (GrowthHigherSources.anchor_lawful_at I X T a) rungs
  have he : (fun d : I.boundary.below (A, 1) =>
      shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d.1)) =
      fun d => τ (SupportLadderRows.source rungs (ranks₁ a (GrowthOrderedBase.field I d.1))) :=
    funext fun d => GrowthMixedGradeOne.shadowSup_eq_spare I X T hA hB hC P U hplan hm hτ hread _
  rw [he]
  by_cases hz : GrowthMixedGradeOne.spareSup I X T hA hB hC P U hplan hm q = ⊥
  · have htau : ∀ x, τ x = ⊥ := fun x => le_bot_iff.mp ((hb x).trans_eq hz)
    simp only [htau]
    exact respectsBelow_bot I.rows (A, 1)
  · apply map_respects_of_bottom_reflection hl (fun d => d.2.2) (boundedMap_of_witness hτ)
    intro d
    have hr := GrowthMixedGradeOne.spare_bottom_reflection I X T hA hB hC P U hplan hm
      hτ hread hq hmax hz (shadow a (GrowthOrderedBase.field I d.1))
    rwa [GrowthSpareRecognition.row_spare, GrowthLeafRecognition.index_shadow_self] at hr

/-- Heights outside the observed range are bottom only to give a globally
antitone function; no occurrence of that range is projected. -/
def height (p : (D).below (U, j) → ExtOrd) (k : ℕ) : ExtOrd :=
  if k ≤ 1 then ⊤ else if k ≤ j then gradeMax I X T hA hB hC t ht U j p k else ⊥

include hU hm hj in
theorem height_antitone (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2) :
    Antitone (height I X T hA hB hC t ht U j p) := by
  intro a b hab
  by_cases hb : b ≤ 1
  · simp only [height, ite_eq_left hb, ite_eq_left (hab.trans hb), le_refl]
  by_cases ha : a ≤ 1
  · rw [height, height, ite_eq_left ha]
    exact le_top
  by_cases hbj : b ≤ j
  · simp only [height, ite_eq_right hb, ite_eq_right ha,
      ite_eq_left hbj, ite_eq_left (hab.trans hbj)]
    exact gradeMax_antitone I X T hA hB hC t ht U hU hm j hj hp a b
      (by omega) (by omega) hab hbj (hbj.trans hjt)
  · simp only [height, ite_eq_right hb, ite_eq_right hbj, bot_le]

/-- One lawful vector on the entire original boundary, including hidden
owners, preserving lower values above later grade maxima. -/
theorem boundary_projection (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2) :
    RespectsSemanticsBelow I.rows (A, j) (fun d =>
      min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d.1))
        (height I X T hA hB hC t ht U j p (I.boundary.grade d.1))) := by
  apply GradePrefixProjection.respectsBelow (sem := I.rows) (BJ := (A, j))
    (ρ := fun d => shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d))
    (height_antitone I X T hA hB hC t ht U hU hm j hj hp hjt)
  intro k hkj
  by_cases hk0 : k = 0
  · subst k
    exact GrowthSpareRecognition.respectsBelow_zero I.rows _
  by_cases hk1 : k = 1
  · subst k
    simpa only [height, ite_eq_left (le_refl (1 : ℕ)), min_top_right] using
      boundary_one I X T hA hB hC t ht U hU hm j hj hj0 hp
  · simpa only [height, ite_eq_right (by omega : ¬ k ≤ 1), ite_eq_left hkj] using
      boundary_capped_lawful I X T hA hB hC t ht U hU hm j hj hj0 hp k
        (by omega) hkj (hkj.trans hjt)

theorem projection_readback (hp : RespectsSemanticsBelow Rows (U, j) p) (hjt : j ≤ t + 2)
    (z : (D).below (U, j)) (d : Cell I.boundary)
    (hz : erase I X T hA hB hC t ht z.1 = original I X T hA hB hC t ht d) :
    p z = min (shadowSup I X T hA hB hC t ht U hU hm j hj hj0 p (GrowthOrderedBase.field I d))
      (height I X T hA hB hC t ht U j p (I.boundary.grade d)) := by
  have hg : I.boundary.grade d = (D).grade z.1 :=
    (congrArg Prod.snd (original_index I X T hA hB hC t ht d)).symm.trans
      ((congrArg (P).carrier.grade hz).symm.trans (ScopeReplicationCarrier.erase_grade _ B C z.1))
  have hpos := (D).grade_pos z.1
  have hle : (D).grade z.1 ≤ j := z.2.2
  rw [height, hg]
  by_cases h1 : (D).grade z.1 ≤ 1
  · rw [ite_eq_left h1, min_top_right]
    exact original_readback_one I X T hA hB hC t ht U hU hm j hj hj0 hp z d hz (by omega)
  · rw [ite_eq_right h1, ite_eq_left hle]
    exact original_readback I X T hA hB hC t ht U hU hm j hj hj0 hp z d hz
      (by omega) (hle.trans hjt)

end
end VaughtConjecture.Knight.GrowthHigherMixed

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.GrowthReplicatedAllCutoff
section _Consolidated_009

/-! # Fixed-carrier original-contained lifting on the replicated growth rows

KVC's literal lower-domain transport and all-cutoff producers at 3cfacaf are
consumed without changes. Replication retains the cap at each actual copy.
Mixed prescriptions and proper mixed targets remain separate obligations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthReplicatedAllCutoff
open AmalgamationPlan Transform Value ExtOrd Growth CoatomBoundaryExtension
open GrowthPaddedIteration GrowthReplicatedRows
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)
  (t : ℕ) (ht : t + 2 ≤ A.card)

theorem private_subface {S : Finset ι} {i j : ℕ}
    (hS : (S, i) ∈ Plan.gradedPlan R) (hSC : S ⊆ C) (hij : i ≤ j) (hj : j ≤ t + 2) :
    CappedLift (rows (build I X T hA hB hC t ht))
      (show GradedLe (S, i) (A, j) from ⟨hSC.trans hC.subset, hij⟩) :=
  lift_to_full (build I X T hA hB hC t ht) _ (Or.inr hSC)
    (GrowthPaddedAllCutoff.private_subface I X T hA hB hC t ht hS hSC hij hj)

theorem donor_subface (hsmall : n + 1 < X.req.N) {S : Finset ι} {i j : ℕ}
    (hS : (S, i) ∈ Plan.gradedPlan R) (hSB : S ⊆ B) (hij : i ≤ j) (hj : j ≤ t + 2) :
    CappedLift (rows (build I X T hA hB hC t ht))
      (show GradedLe (S, i) (A, j) from ⟨hSB.trans hB.subset, hij⟩) :=
  lift_to_full (build I X T hA hB hC t ht) _ (Or.inl hSB)
    (GrowthPaddedAllCutoff.donor_subface I X T hA hB hC hsmall t ht hS hSB hij hj)

/-- The fixed-carrier ledger fragment: original-contained targets, or a full
target with an original-contained source. No mixed extension is a premise. -/
theorem lift (hsmall : n + 1 < X.req.N) {U V : Finset ι × ℕ}
    (hU : U ∈ Plan.gradedPlan R) (hV : V ∈ Plan.gradedPlan R) (h : GradedLe U V)
    (hcases : V.1 ⊆ B ∨ V.1 ⊆ C ∨
      (V.1 = A ∧ V.2 ≤ t + 2 ∧ (U.1 ⊆ B ∨ U.1 ⊆ C))) :
    CappedLift (rows (build I X T hA hB hC t ht)) h := by
  rcases hcases with hb | hc | ⟨hv, hj, hs⟩
  · exact inherited_lift t ht hU hV h (Or.inl hb)
  · exact inherited_lift t ht hU hV h (Or.inr hc)
  · rcases U with ⟨S, i⟩
    rcases V with ⟨V, j⟩
    change V = A at hv
    subst V
    rcases hs with hb | hc
    · exact donor_subface I X T hA hB hC t ht hsmall hU hb h.2 hj
    · exact private_subface I X T hA hB hC t ht hU hc h.2 hj

end
end VaughtConjecture.Knight.GrowthReplicatedAllCutoff

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.GrowthMixedGradeOneLedger
section _Consolidated_010

/-! # The complete same-grade-one ledger on every built growth carrier

Three steps close grade one on the replicated growth carrier.

* **Mixed to mixed** (`cappedLift_to`): for eligible scopes `U ⊆ V`, extend the prescription to the
  full scope (`GrowthMixedGradeOne.lawfulExtension`) and restrict back to `V`; two lawful sections
  below `(V, 1)` agreeing on the `U`-copies agree everywhere, by the same recognition at `V`.
  `ExtensionInjectivity` then gives the capped lift `(U, 1) ≤ (V, 1)`.
* **Original-contained source, mixed target** (`face_to_mixed`): extend the target ambient to the
  full scope, lift the prescription there by KVC's fixed-carrier original-face lift
  (`GrowthReplicatedAllCutoff`, with the explicit strict donor-arity bound on the donor side),
  and restrict the result back to the target; every cap and the literal prescription survive.
* **The ledger** (`ledger`): every grade-one graded pair of the plan on every built carrier —
  original-contained targets by the inherited face lifts, mixed targets by the two steps above.

No row changes, no higher grade, no admission or activation hypothesis beyond KVC's explicit
donor-arity bound.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GrowthMixedGradeOneLedger

open AmalgamationPlan Transform Value ExtOrd Growth GrowthHigherSources
open GrowthPaddedContract ScopeReplicationCarrier CoatomBoundaryExtension GrowthMixedGradeOne

noncomputable section

theorem le_target {ι : Type*} {U V : Finset ι} (hUV : U ⊆ V) :
    GradedLe ((U, 1) : Finset ι × ℕ) (V, 1) := ⟨hUV, le_rfl⟩

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-! ## Mixed source, mixed target, on any installed layer -/

section Layer

variable {k : ℕ} (P : Layer I X T hA hB hC k)
  (U V : Finset ι) (hU : U ∈ P.carrier.plan) (hV : V ∈ P.carrier.plan)
  (hmU : U = A ∨ Mixed B C U) (hmV : V = A ∨ Mixed B C V) (hUV : U ⊆ V)

local notation "Carrier" => GrowthReplicatedRows.carrier P
local notation "Rows" => GrowthReplicatedRows.rows P

include hU hV hmU in
/-- Extend to the full scope, then restrict to the target: literal on the source. -/
theorem lawfulExtension_to :
    ExtensionInjectivity.LawfulExtension Rows (le_target hUV) := by
  intro p hp
  obtain ⟨r, hr, hres⟩ := lawfulExtension I X T hA hB hC P U hU hmU p hp
  refine ⟨fun d => r (CellScheme.below.mono (le_full I X T hA hB hC P V hV) d),
    hr.mono (le_full I X T hA hB hC P V hV), fun d => ?_⟩
  exact hres d

include hU hV hmU hmV in
/-- Two lawful sections below `(V, 1)` agreeing on the `U`-copies agree everywhere. -/
theorem eq_of_restriction_to {r r' : CellScheme.below Carrier (V, 1) → ExtOrd}
    (hr : RespectsSemanticsBelow Rows (V, 1) r) (hr' : RespectsSemanticsBelow Rows (V, 1) r')
    (hag : ∀ z : CellScheme.below Carrier (U, 1),
      r (CellScheme.below.mono (le_target hUV) z) =
        r' (CellScheme.below.mono (le_target hUV) z))
    (z : CellScheme.below Carrier (V, 1)) : r z = r' z := by
  have haux (w : CellScheme.below Carrier (V, 1))
      (hw : P.carrier.scope (GrowthReplicatedRows.erase P w.1) = A) : r w = r' w :=
    ScopeReplicationRestriction.auxiliary_eq P.carrier B C
      (GrowthReplicatedRows.proper_covered P) P.rows hU hmU (one_le_card hA hmU) hV hmV
      (one_le_card hA hmV) hUV hr hr' hag w hw
  have hg : P.carrier.grade (GrowthReplicatedRows.erase P z.1) ≤ 1 := by
    rw [erase_grade]; exact z.2.2
  obtain ⟨b, hb⟩ := eq_baseMap_of_grade_le_one I X T hA hB hC P _ hg
  rcases RelativeLadderLayer.cell_cases I.boundary (GrowthLeafRecognition.card_pos hA) b with
    ⟨d, rfl⟩ | ⟨v, rfl⟩
  · rw [original_readback_one I X T hA hB hC P V hV hmV hr z d hb,
      original_readback_one I X T hA hB hC P V hV hmV hr' z d hb]
    apply Finset.sup_congr rfl
    intro c _
    apply haux
    rw [erase_ladder]
    exact scope_added I X T hA hB hC P _
  · apply haux
    rw [hb]
    exact scope_added I X T hA hB hC P v

include hU hV hmU hmV in
theorem restrictionInjective_to :
    ExtensionInjectivity.RestrictionInjective Rows (le_target hUV) :=
  fun _ _ hr hr' hag => eq_of_restriction_to I X T hA hB hC P U V hU hV hmU hmV hUV hr hr' hag

include hU hV hmU hmV in
/-- Mixed-to-mixed extension is independent of all subsequently supplied caps and ambients. -/
theorem allCapsExtension_to : ExtensionInjectivity.AllCapsExtension Rows (le_target hUV) :=
  ExtensionInjectivity.allCapsExtension_of_extension_injective
    (lawfulExtension_to I X T hA hB hC P U V hU hV hmU hUV)
    (restrictionInjective_to I X T hA hB hC P U V hU hV hmU hmV hUV)

include hU hV hmU hmV in
/-- **The mixed-to-mixed grade-one capped lift**, on any installed layer, every permitted cap. -/
theorem cappedLift_to : CappedLift Rows (le_target hUV) :=
  (allCapsExtension_to I X T hA hB hC P U V hU hV hmU hmV hUV).cappedLift

end Layer

/-! ## Original-contained source, mixed target, on a built carrier -/

section Fixed

variable (t : ℕ) (ht : t + 2 ≤ A.card)

local notation "Built" => GrowthPaddedIteration.build I X T hA hB hC t ht
local notation "BRows" =>
  GrowthReplicatedRows.rows (GrowthPaddedIteration.build I X T hA hB hC t ht)

theorem mem_plan_of_graded {U : Finset ι} (hU : (U, 1) ∈ Plan.gradedPlan R) :
    U ∈ (GrowthPaddedIteration.build I X T hA hB hC t ht).carrier.plan := by
  rw [GrowthPaddedIteration.build_plan]
  exact (Plan.mem_gradedPlan.mp hU).1

/-- Lift an original-contained prescription against a mixed target: extend the target ambient to
the full scope, lift there by the fixed-carrier original-face lift, restrict back. -/
theorem face_to_mixed_of_full {S V : Finset ι} (hV : (V, 1) ∈ Plan.gradedPlan R)
    (hmV : V = A ∨ Mixed B C V) (hSV : S ⊆ V)
    (hfull : CappedLift BRows (show GradedLe (S, 1) (A, 1) from
      ⟨hSV.trans ((GrowthPaddedIteration.build I X T hA hB hC t ht).carrier.isPlan.subset_of_mem
        (mem_plan_of_graded I X T hA hB hC t ht hV)), le_rfl⟩)) :
    CappedLift BRows (show GradedLe (S, 1) (V, 1) from ⟨hSV, le_rfl⟩) := by
  intro p q γ hp hq hγ hag
  have hVp := mem_plan_of_graded I X T hA hB hC t ht hV
  obtain ⟨qf, hqf, hqres⟩ := lawfulExtension I X T hA hB hC Built V hVp hmV q hq
  obtain ⟨rf, hrf, hrcap, hrres⟩ := hfull p qf γ hp hqf hγ (fun d => by
    change min (qf (CellScheme.below.mono (le_full I X T hA hB hC Built V hVp)
      (CellScheme.below.mono (show GradedLe (S, 1) (V, 1) from ⟨hSV, le_rfl⟩) d))) γ = _
    rw [hqres]
    exact hag d)
  refine ⟨fun d => rf (CellScheme.below.mono (le_full I X T hA hB hC Built V hVp) d),
    hrf.mono (le_full I X T hA hB hC Built V hVp), fun d => ?_, fun d => hrres d⟩
  rw [hrcap, hqres]

/-- Private-face source (inside `C`), mixed target. -/
theorem private_to_mixed {S V : Finset ι} (hS : (S, 1) ∈ Plan.gradedPlan R)
    (hSC : S ⊆ C) (hV : (V, 1) ∈ Plan.gradedPlan R) (hmV : V = A ∨ Mixed B C V) (hSV : S ⊆ V) :
    CappedLift BRows (show GradedLe (S, 1) (V, 1) from ⟨hSV, le_rfl⟩) :=
  face_to_mixed_of_full I X T hA hB hC t ht hV hmV hSV
    (GrowthReplicatedAllCutoff.private_subface I X T hA hB hC t ht hS hSC le_rfl (by omega))

/-- Donor-face source (inside `B`), mixed target; the strict donor-arity bound stays explicit. -/
theorem donor_to_mixed (hsmall : n + 1 < X.req.N) {S V : Finset ι}
    (hS : (S, 1) ∈ Plan.gradedPlan R) (hSB : S ⊆ B) (hV : (V, 1) ∈ Plan.gradedPlan R)
    (hmV : V = A ∨ Mixed B C V) (hSV : S ⊆ V) :
    CappedLift BRows (show GradedLe (S, 1) (V, 1) from ⟨hSV, le_rfl⟩) :=
  face_to_mixed_of_full I X T hA hB hC t ht hV hmV hSV
    (GrowthReplicatedAllCutoff.donor_subface I X T hA hB hC t ht hsmall hS hSB le_rfl (by omega))

/-! ## The ledger -/

/-- **The complete same-grade-one ledger** on every built carrier: every grade-one graded pair
of the plan has the capped lift at every permitted cap. -/
theorem ledger (hsmall : n + 1 < X.req.N) {U V : Finset ι}
    (hU : (U, 1) ∈ Plan.gradedPlan R) (hV : (V, 1) ∈ Plan.gradedPlan R) (hUV : U ⊆ V) :
    CappedLift BRows (show GradedLe (U, 1) (V, 1) from ⟨hUV, le_rfl⟩) := by
  by_cases hside : V ⊆ B ∨ V ⊆ C
  · exact GrowthReplicatedRows.inherited_lift t ht hU hV ⟨hUV, le_rfl⟩ hside
  have hmV : V = A ∨ Mixed B C V :=
    Or.inr ⟨fun h => hside (Or.inl h), fun h => hside (Or.inr h)⟩
  by_cases hUB : U ⊆ B
  · exact donor_to_mixed I X T hA hB hC t ht hsmall hU hUB hV hmV hUV
  by_cases hUC : U ⊆ C
  · exact private_to_mixed I X T hA hB hC t ht hU hUC hV hmV hUV
  exact cappedLift_to I X T hA hB hC Built U V (mem_plan_of_graded I X T hA hB hC t ht hU)
    (mem_plan_of_graded I X T hA hB hC t ht hV) (Or.inr ⟨hUB, hUC⟩) hmV hUV

end Fixed

end
end VaughtConjecture.Knight.GrowthMixedGradeOneLedger

end

end _Consolidated_010
