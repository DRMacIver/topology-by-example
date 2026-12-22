/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer083
public import VaughtConjecture.Layer085
public import VaughtConjecture.Layer089
public import VaughtConjecture.Layer105
public import VaughtConjecture.Layer123
public import VaughtConjecture.Layer124

/-!
# `VaughtConjecture.Layer135`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.GrowthLeafRecognition
section _Consolidated_001

/-! # Complete-field recognition from the maximal leaf chart on the growth successor rows

On the actual one-scope grade-two growth rows (`GrowthPaddedSuccessor`), an **arbitrary** lawful
section `p` below `(A, 2)` is recognized by the chart of its maximal ceiling leaf.  No admission,
selected display, bottom-pattern class or hidden-original completion of `p` is assumed, and no
probe interface is introduced: the chart is extracted from lawfulness alone
(`AmbientGradeCharts.exists_chart`), and its owner is necessarily a leaf.

Write `B_p f` for the finite maximum of `p` over the shadows of the complete field `f`
(`shadowSup`), `M₂ p` for its maximum over the ceiling leaves (`leafSup`) and `M₁ p` for its
maximum over the spare rungs (`spareSup`).  With `a` the maximal leaf and `σ` its chart:

* **Complete-field recognition** (`recognition`): `σ (a f) = min (B_p f) (M₂ p)` for **every**
  complete field `f`, present, hidden or future — the shadows of every field are installed —
  because the native row reads the field as the finite maximum of its shadow columns
  (`source_shadow_sup`) and a monotone bottom-preserving chart commutes with finite maxima.
* **Finite bottom reflection** (`bottom_reflection`): when `M₂ p ≠ ⊥`, `σ (a f) = ⊥` forces
  `a f = ⊥`, on the ladder's tracked values only (`SupportLadderRows.bottom_reflection_image`
  on the actual ladder restriction of `p`, whose lawfulness is derived in `ladder_lawful`, with
  the spare rung reading the ceiling).  Nothing global about `σ` is asserted.
* **The reconstructed complete vector is admitted** (`exists_admitted`): the transported
  state `(state a).map σ` is `Growth.Admitted X 2` by `Admitted.map_on_profile`, and its
  profile is `f ↦ min (B_p f) (M₂ p)`; at `M₂ p = ⊥` it is the zero state.
* **Readouts** (`present_readback`, `present_readback_of_grade_two`, `leafSup_le_spareSup`):
  every present original cell reads `min (B_p (field d)) (M₂ p)` below `M₂ p`, exactly so at
  grade two, and `M₂ p ≤ M₁ p` through the maximal leaf's birth spare.

Grade one (the uncapped values `B_p f` themselves and the grade-one original vector) needs the
maximal spare chart of the checked base and is not treated here.  Mixed scopes are not treated
here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GrowthLeafRecognition

open Transform Value ExtOrd Growth GrowthHigherSources GrowthPaddedSuccessor
open SupportLadderRows LadderScalarRendering SharpWitnessComposition

noncomputable section

theorem card_pos {ι : Type*} {A : Finset ι} (h : 2 ≤ A.card) : 0 < A.card := by omega

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "Ωc" => carrier I X T hA hB hC
local notation "Occ" => CellScheme.below (carrier I X T hA hB hC) (A, 2)
local notation "cellΩ" => CellScheme.cell (carrier I X T hA hB hC)
local notation "gradeΩ" => CellScheme.grade (carrier I X T hA hB hC)
local notation "Eρ" => Semantics.E (rows I X T hA hB hC)
local notation "Rows" => rows I X T hA hB hC
local notation "src" => source I X T hA hB hC
local notation "Pt" => RelativeLadderLayer.Point (X := Fld) (Q := Catalogue X 1)
local notation "ranks₁" => RelativeLadderLayer.ranks (fields X 1)
local notation "rungs" => RelativeLadderLayer.rungs (X := Fld)
local notation "ceil" => RecursiveRungRendering.ceiling Fld 2
local notation "lowerΩ" => LadderWeightedSuccessor.Input.lower (input I X T hA hB hC)

theorem rungs_pos : 0 < rungs := Nat.succ_pos _

/-! ## Occurrences below `(A, 2)` -/

theorem cell_old (x : Cell lowerΩ) :
    cellΩ (GrowthPaddedSuccessor.old I X T hA hB hC x) = CellScheme.cell lowerΩ x :=
  SourceLayerCarrier.cell_toCell _ _ _ _ _ _

theorem cell_added (v : Pt) :
    cellΩ (GrowthPaddedSuccessor.old I X T hA hB hC
      (RelativeLadderLayer.added I.boundary (card_pos hA) v)) = (A, 1) := by
  rw [cell_old]
  exact RelativeLadderLayer.added_index I.boundary (card_pos hA) v

/-- A padded point of the checked base as an occurrence of the successor. -/
def ladderAt (v : Pt) : Occ :=
  ⟨GrowthPaddedSuccessor.old I X T hA hB hC (RelativeLadderLayer.added I.boundary (card_pos hA) v),
    by rw [cell_added]; exact ⟨Finset.Subset.refl _, Nat.le_succ 1⟩⟩

/-- A ceiling leaf as an occurrence of the successor. -/
def leafAt (a : Catalogue X 2) : Occ :=
  ⟨GrowthPaddedSuccessor.leaf I X T hA hB hC a, by
    rw [GrowthPaddedSuccessor.leaf_index]; exact GradedLe.refl _⟩

/-- A present original cell as an occurrence of the successor. -/
def originalAt (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 2)) : Occ :=
  ⟨GrowthPaddedSuccessor.original I X T hA hB hC d, by
    rw [GrowthPaddedSuccessor.original_index]; exact hd⟩

theorem cell_ladderAt (v : Pt) : cellΩ (ladderAt I X T hA hB hC v).1 = (A, 1) :=
  cell_added I X T hA hB hC v

theorem grade_ladderAt (v : Pt) : gradeΩ (ladderAt I X T hA hB hC v).1 = 1 :=
  congrArg Prod.snd (cell_ladderAt I X T hA hB hC v)

theorem grade_leafAt (a : Catalogue X 2) : gradeΩ (leafAt I X T hA hB hC a).1 = 2 :=
  congrArg Prod.snd (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a)

/-- Every occurrence of index `(A, 2)` is a ceiling leaf: the inherited cells are separated. -/
theorem eq_leaf_of_index (c : Cell Ωc) (hc : cellΩ c = (A, 2)) :
    ∃ a : Catalogue X 2, c = GrowthPaddedSuccessor.leaf I X T hA hB hC a := by
  rcases GrowthPaddedSuccessor.cell_cases I X T hA hB hC c with ⟨x, hx⟩ | ⟨a, ha⟩
  · exfalso
    apply LadderWeightedSuccessor.Input.separation (input I X T hA hB hC) x
    rw [← cell_old I X T hA hB hC x, ← hx, hc]
    exact GradedLe.refl _
  · exact ⟨a, ha⟩

/-! ## The finite maxima -/

variable (p : CellScheme.below (carrier I X T hA hB hC) (A, 2) → ExtOrd)

/-- The maximum of `p` over the shadows of a complete field. -/
def shadowSup (f : Fld) : ExtOrd :=
  (Finset.univ : Finset (Catalogue X 1)).sup fun b => p (ladderAt I X T hA hB hC (shadow b f))

/-- The maximum of `p` over the spare rungs. -/
def spareSup : ExtOrd :=
  (Finset.univ : Finset (Catalogue X 1)).sup fun b =>
    p (ladderAt I X T hA hB hC (SupportLadderRows.leaf (rungs_pos I) b))

/-- The maximum of `p` over the ceiling leaves. -/
def leafSup : ExtOrd :=
  (Finset.univ : Finset (Catalogue X 2)).sup fun a => p (leafAt I X T hA hB hC a)

theorem le_leafSup (a : Catalogue X 2) :
    p (leafAt I X T hA hB hC a) ≤ leafSup I X T hA hB hC p :=
  Finset.le_sup (f := fun a => p (leafAt I X T hA hB hC a)) (Finset.mem_univ a)

theorem le_spareSup (b : Catalogue X 1) :
    p (ladderAt I X T hA hB hC (SupportLadderRows.leaf (rungs_pos I) b)) ≤
      spareSup I X T hA hB hC p :=
  Finset.le_sup
    (f := fun b => p (ladderAt I X T hA hB hC (SupportLadderRows.leaf (rungs_pos I) b)))
    (Finset.mem_univ b)

/-- Finite maxima commute with capping. -/
theorem cap_sup {Y : Type*} [Fintype Y] (g : Y → ExtOrd) (h : ExtOrd) :
    min (Finset.univ.sup g) h = Finset.univ.sup fun y => min (g y) h :=
  Finset.apply_sup_eq_sup_comp_of_linearOrder (fun x => min x h)
    (fun _ _ hxy => min_le_min_right _ hxy) (min_bot_left _)

/-! ## The native rows on the padded base -/

theorem rank_le_rungs (a : Catalogue X 1) (f : Fld) : ranks₁ a f ≤ rungs :=
  (RelativeLadderLayer.rank_bound (fields X 1) a f).le

/-- The retained padded source of a leaf is the ceiling-filled table on its birth anchor. -/
theorem source_ladder (a : Catalogue X 2) (v : Pt) :
    src a (ladderAt I X T hA hB hC v).1 =
      SupportLadderRows.image ranks₁ (baseAnchor X a)
        (LadderScalarRendering.level (LadderScalarRendering.values (fields X 2 a)) ceil) v := by
  change (input I X T hA hB hC).source a ((input I X T hA hB hC).old
    (RelativeLadderLayer.added I.boundary (card_pos hA) v)) = _
  rw [LadderWeightedSuccessor.Input.source_old]
  change RelativeLadderLayer.image I.boundary (card_pos hA) (GrowthOrderedBase.field I)
    (fields X 1) (baseAnchor X a)
    (LadderScalarRendering.level (LadderScalarRendering.values (fields X 2 a)) ceil)
    (RelativeLadderLayer.added I.boundary (card_pos hA) v) = _
  rw [RelativeLadderLayer.image, RelativeLadderLayer.rankIndex_added]
  rfl

/-- The birth anchor's own shadow of `f` is indexed by the rank of `f`. -/
theorem index_shadow_self (a : Catalogue X 1) (f : Fld) :
    SupportLadderRows.index (H := rungs) ranks₁ a (shadow a f) = ranks₁ a f := by
  change min (FiniteProfileControllers.cut rungs (ranks₁ a) (ranks₁ a)) (ranks₁ a f) = _
  rw [FiniteProfileControllers.cut_refl]
  exact min_eq_right (rank_le_rungs I X a f)

/-- The complete-field readback of a leaf's row through its own birth shadow. -/
theorem source_shadow_birth (a : Catalogue X 2) (f : Fld) :
    src a (ladderAt I X T hA hB hC (shadow (baseAnchor X a) f)).1 = fields X 2 a f := by
  rw [source_ladder, SupportLadderRows.image, index_shadow_self, baseAnchor_ranks,
    field_readback]

/-- **Shadow recognition of the native row**: the finite maximum of a leaf's source over the
shadows of `f` is its original `f`-column. -/
theorem source_shadow_sup (a : Catalogue X 2) (f : Fld) :
    ((Finset.univ : Finset (Catalogue X 1)).sup fun b =>
      src a (ladderAt I X T hA hB hC (shadow b f)).1) = fields X 2 a f := by
  have he := SupportLadderRows.readout_image (H := rungs) (rank_le_rungs I X) (baseAnchor X a)
    (level_mono (values_bound (anchor_bound X a))) f
  simp only [SupportLadderRows.readout] at he
  rw [show Fintype.ofFinite (Catalogue X 1) = (inferInstance : Fintype (Catalogue X 1)) from
    Subsingleton.elim _ _] at he
  simp only [source_ladder]
  rw [he, baseAnchor_ranks, field_readback]

/-- The birth spare of a leaf reads the ceiling. -/
theorem source_spare (a : Catalogue X 2) :
    src a (ladderAt I X T hA hB hC (SupportLadderRows.leaf (rungs_pos I) (baseAnchor X a))).1 =
      ceil := by
  rw [source_ladder, SupportLadderRows.image, SupportLadderRows.index_leaf,
    FiniteProfileControllers.cut_refl, LadderScalarRendering.level]
  apply ite_eq_left
  exact lt_of_le_of_lt (values_card_le (fields X 2 a)) (Nat.lt_succ_self _)

/-! ## The ladder restriction of an arbitrary lawful section -/

variable {p}

/-- The row of an occurrence known to be a leaf. -/
theorem row_of_eq_leaf {c : Cell Ωc} (a : Catalogue X 2)
    (hc : c = GrowthPaddedSuccessor.leaf I X T hA hB hC a) (d : CellScheme.below Ωc (cellΩ c)) :
    Eρ c d = src a d.1 := by
  subst hc
  exact GrowthPaddedSuccessor.leaf_row I X T hA hB hC a d

/-- A padded point below a padded owner. -/
def ladderBelow (c v : Pt) : CellScheme.below Ωc (cellΩ (ladderAt I X T hA hB hC c).1) :=
  ⟨(ladderAt I X T hA hB hC v).1, by
    rw [cell_ladderAt, cell_ladderAt]
    exact GradedLe.refl _⟩

/-- A padded point of the checked base below a padded owner of the checked base. -/
def lowerBelow (c v : Pt) : CellScheme.below lowerΩ
    (CellScheme.cell lowerΩ (RelativeLadderLayer.added I.boundary (card_pos hA) c)) :=
  ⟨RelativeLadderLayer.added I.boundary (card_pos hA) v, by
    change GradedLe ((RelativeLadderLayer.carrier I.boundary (card_pos hA)).cell
      (RelativeLadderLayer.added I.boundary (card_pos hA) v))
      ((RelativeLadderLayer.carrier I.boundary (card_pos hA)).cell
        (RelativeLadderLayer.added I.boundary (card_pos hA) c))
    rw [RelativeLadderLayer.added_index, RelativeLadderLayer.added_index]
    exact GradedLe.refl _⟩

/-- The checked base's row of a padded owner at a padded argument is the actual ladder row. -/
theorem lower_row_ladder (c v : Pt) :
    Semantics.E (input I X T hA hB hC).lowerRows
      (RelativeLadderLayer.added I.boundary (card_pos hA) c) (lowerBelow I X T hA hB hC c v) =
      SupportLadderRows.row ranks₁ c v := by
  rw [GrowthPaddedSuccessor.lower_rows_literal, RelativeLadderLayer.row_added]
  change SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ c)
    (RelativeLadderLayer.rankIndex I.boundary (card_pos hA) (GrowthOrderedBase.field I)
      (fields X 1) (SupportLadderRows.parent c)
      (RelativeLadderLayer.added I.boundary (card_pos hA) v)) = _
  rw [RelativeLadderLayer.rankIndex_added]
  rfl

/-- The inherited row of a padded owner at a padded argument is the actual ladder row. -/
theorem row_ladder (c v : Pt) :
    Eρ (ladderAt I X T hA hB hC c).1 (ladderBelow I X T hA hB hC c v) =
      SupportLadderRows.row ranks₁ c v := by
  have h1 := GrowthPaddedSuccessor.inherited_row I X T hA hB hC
    (RelativeLadderLayer.added I.boundary (card_pos hA) c) (lowerBelow I X T hA hB hC c v)
  exact h1.trans (lower_row_ladder I X T hA hB hC c v)

/-- **The ladder restriction of an arbitrary lawful section is a lawful ladder table.**  No
whole-ambient extension, synchronization or normalization assumption is used. -/
theorem ladder_lawful (hp : RespectsSemanticsBelow Rows (A, 2) p) :
    Lawful ranks₁ (fun v => p (ladderAt I X T hA hB hC v)) := by
  constructor
  · intro v
    have hv := hp.orderly (ladderAt I X T hA hB hC v)
    change p _ = extVisibilityReplace (p _) (gradeΩ (ladderAt I X T hA hB hC v).1)
      (gradeΩ (ladderAt I X T hA hB hC v).1) at hv
    rw [grade_ladderAt] at hv
    exact hv.symm
  · intro c
    have ht := (hp.locality (ladderAt I X T hA hB hC c)).reindex (ladderBelow I X T hA hB hC c)
    have hr : Eρ (ladderAt I X T hA hB hC c).1 ∘ ladderBelow I X T hA hB hC c =
        SupportLadderRows.row ranks₁ c := funext fun v => row_ladder I X T hA hB hC c v
    have hg : ((fun d : CellScheme.below Ωc (cellΩ (ladderAt I X T hA hB hC c).1) =>
        gradeΩ d.1) ∘ ladderBelow I X T hA hB hC c) = fun _ => 1 :=
      funext fun v => grade_ladderAt I X T hA hB hC v
    have hq : ((fun d : CellScheme.below Ωc (cellΩ (ladderAt I X T hA hB hC c).1) =>
        min (p (CellScheme.below.incl (ladderAt I X T hA hB hC c) d))
          (p (ladderAt I X T hA hB hC c))) ∘ ladderBelow I X T hA hB hC c) =
        fun v => min (p (ladderAt I X T hA hB hC v)) (p (ladderAt I X T hA hB hC c)) :=
      funext fun v => rfl
    rw [hr, hg, hq] at ht
    exact ht

/-! ## The maximal leaf chart -/

/-- The catalogue is nonempty: the zero state is admitted and canonical. -/
def zeroMember (j : ℕ) (hj : 1 ≤ j) : Catalogue X j :=
  Growth.zeroMember X j hj

/-- **The maximal leaf chart of an arbitrary lawful section**: a ceiling leaf attaining `M₂ p`,
whose chart through grade two is bounded by `M₂ p` and reads every occurrence below `(A, 2)`
capped at `M₂ p`.  Extracted from lawfulness alone. -/
theorem exists_leaf_chart (hp : RespectsSemanticsBelow Rows (A, 2) p) :
    ∃ (a : Catalogue X 2) (σ : ExtOrd → ExtOrd), Witness (gTop 2) σ ∧
      p (leafAt I X T hA hB hC a) = leafSup I X T hA hB hC p ∧
      (∀ x, σ x ≤ leafSup I X T hA hB hC p) ∧
      ∀ z : Occ, σ (src a z.1) = min (p z) (leafSup I X T hA hB hC p) := by
  obtain ⟨Ch⟩ := AmbientGradeCharts.exists_chart hp
    ⟨leafAt I X T hA hB hC (zeroMember I X 2 (by decide)), leaf_index I X T hA hB hC _⟩
  obtain ⟨a, ha⟩ := eq_leaf_of_index I X T hA hB hC Ch.owner.1 Ch.index
  have howner : Ch.owner = leafAt I X T hA hB hC a := Subtype.ext ha
  have hmax : p (leafAt I X T hA hB hC a) = leafSup I X T hA hB hC p := by
    apply le_antisymm (le_leafSup I X T hA hB hC p a)
    apply Finset.sup_le
    intro b _
    rw [← howner]
    exact Ch.dominates _ (grade_leafAt I X T hA hB hC b)
  refine ⟨a, Ch.shift, Ch.witness, hmax, fun x => (Ch.bounded x).trans_eq (by rw [howner, hmax]),
    fun z => ?_⟩
  have hz : GradedLe (cellΩ z.1) (cellΩ Ch.owner.1) := by rw [Ch.index]; exact z.2
  have hr := Ch.read ⟨z.1, hz⟩
  have e := row_of_eq_leaf I X T hA hB hC a ha ⟨z.1, hz⟩
  have hr' : Ch.shift (src a z.1) =
      min (p (CellScheme.below.incl Ch.owner ⟨z.1, hz⟩)) (p Ch.owner) := by
    rw [← e]
    exact hr
  have h1 : CellScheme.below.incl Ch.owner ⟨z.1, hz⟩ = z := Subtype.ext rfl
  have h2 : p Ch.owner = leafSup I X T hA hB hC p := by rw [howner]; exact hmax
  rw [hr', h1, h2]

/-! ## Recognition and finite bottom reflection -/

theorem exists_zero_admitted (h : leafSup I X T hA hB hC p = ⊥) :
    ∃ S : State I.right.scheme I.left.scheme, Admitted X 2 S ∧
      ∀ f, S.profile f = min (shadowSup I X T hA hB hC p f) (leafSup I X T hA hB hC p) :=
  ⟨zero, zero_admitted X 2, fun f => by rw [h, min_bot_right]; cases f <;> rfl⟩

section Chart

variable {a : Catalogue X 2} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop 2) σ)
  (hread : ∀ z : CellScheme.below (carrier I X T hA hB hC) (A, 2),
    σ (source I X T hA hB hC a z.1) = min (p z) (leafSup I X T hA hB hC p))

include hσ hread

/-- **Complete-field recognition**: on every complete field — present, hidden or future — the
chart reads the leaf's numerical value as the shadow maximum capped at `M₂ p`. -/
theorem recognition (f : Fld) :
    σ (fields X 2 a f) = min (shadowSup I X T hA hB hC p f) (leafSup I X T hA hB hC p) := by
  rw [← source_shadow_sup I X T hA hB hC a f,
    Finset.apply_sup_eq_sup_comp_of_linearOrder σ hσ.mono hσ.bot, shadowSup, cap_sup]
  congr 1
  funext b
  exact hread _

omit hσ in
/-- The maximal leaf's chart reads the ceiling as `M₂ p`. -/
theorem read_ceiling (hmax : p (leafAt I X T hA hB hC a) = leafSup I X T hA hB hC p) :
    σ ceil = leafSup I X T hA hB hC p := by
  have h := hread (leafAt I X T hA hB hC a)
  change σ (src a (GrowthPaddedSuccessor.leaf I X T hA hB hC a)) = _ at h
  rw [GrowthPaddedSuccessor.source_ceiling] at h
  rw [h, hmax, min_self]

omit hσ in
/-- `M₂ p ≤ M₁ p`: the maximal leaf's birth spare reads the ceiling. -/
theorem leafSup_le_spareSup (hmax : p (leafAt I X T hA hB hC a) = leafSup I X T hA hB hC p) :
    leafSup I X T hA hB hC p ≤ spareSup I X T hA hB hC p := by
  have h := hread (ladderAt I X T hA hB hC
    (SupportLadderRows.leaf (rungs_pos I) (baseAnchor X a)))
  rw [source_spare, read_ceiling I X T hA hB hC hread hmax] at h
  exact (min_eq_right_iff.mp h.symm).trans (le_spareSup I X T hA hB hC p _)

/-- Every present original cell reads the recognized value below `M₂ p`. -/
theorem present_readback (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 2)) :
    min (p (originalAt I X T hA hB hC d hd)) (leafSup I X T hA hB hC p) =
      min (shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d))
        (leafSup I X T hA hB hC p) := by
  rw [← recognition I X T hA hB hC hσ hread, ← hread (originalAt I X T hA hB hC d hd)]
  change σ (src a (GrowthPaddedSuccessor.original I X T hA hB hC d)) = _
  rw [GrowthPaddedSuccessor.original_readback]

/-- **Finite bottom reflection on every complete field**, from the maximal leaf's actual ladder
restriction.  Reflection is asserted only on the leaf's tracked values. -/
theorem bottom_reflection (hp : RespectsSemanticsBelow Rows (A, 2) p)
    (hmax : p (leafAt I X T hA hB hC a) = leafSup I X T hA hB hC p)
    (hne : leafSup I X T hA hB hC p ≠ ⊥) (f : Fld) :
    σ (fields X 2 a f) = ⊥ → fields X 2 a f = ⊥ := by
  have hCne : ceil ≠ ⊥ := fun hz =>
    hne (by rw [← read_ceiling I X T hA hB hC hread hmax, hz, hσ.bot])
  have : Nonempty (Catalogue X 1) := ⟨zeroMember I X 1 le_rfl⟩
  have h0 : LadderScalarRendering.level (LadderScalarRendering.values (fields X 2 a)) ceil 0 =
      ⊥ := level_zero _ _
  have hf : ∀ i, 0 < i → i ≤ rungs →
      LadderScalarRendering.level (LadderScalarRendering.values (fields X 2 a)) ceil i ≠ ⊥ :=
    fun i hi _ => level_pos (bot_not_values _) (values_bound (anchor_bound X a)) hCne hi
  have hspare : σ (LadderScalarRendering.level (LadderScalarRendering.values (fields X 2 a))
      ceil rungs) = leafSup I X T hA hB hC p := by
    have h := source_spare I X T hA hB hC a
    rw [source_ladder, SupportLadderRows.image, SupportLadderRows.index_leaf,
      FiniteProfileControllers.cut_refl] at h
    rw [h]
    exact read_ceiling I X T hA hB hC hread hmax
  have hread' : ∀ v : Pt, σ (SupportLadderRows.image ranks₁ (baseAnchor X a)
      (LadderScalarRendering.level (LadderScalarRendering.values (fields X 2 a)) ceil) v) =
      min (p (ladderAt I X T hA hB hC v)) (leafSup I X T hA hB hC p) := fun v => by
    rw [← source_ladder]
    exact hread _
  have hrefl := SupportLadderRows.bottom_reflection_image (rank_le_rungs I X) (rungs_pos I)
    (ladder_lawful I X T hA hB hC hp) (baseAnchor X a) h0 hf hne hread' hspare
    (shadow (baseAnchor X a) f)
  rw [SupportLadderRows.image, index_shadow_self, baseAnchor_ranks, field_readback] at hrefl
  exact hrefl.mp

/-- **The recognized complete vector is admitted at grade two.** -/
theorem exists_admitted (hp : RespectsSemanticsBelow Rows (A, 2) p)
    (hmax : p (leafAt I X T hA hB hC a) = leafSup I X T hA hB hC p) :
    ∃ S : State I.right.scheme I.left.scheme, Admitted X 2 S ∧
      ∀ f, S.profile f = min (shadowSup I X T hA hB hC p f) (leafSup I X T hA hB hC p) := by
  by_cases hne : leafSup I X T hA hB hC p = ⊥
  · exact exists_zero_admitted I X T hA hB hC hne
  refine ⟨(state X a).map σ, ?_, fun f => ?_⟩
  · refine Admitted.map_on_profile X (state_admitted X a) hσ (by decide) fun f hz => ?_
    rw [state_profile] at hz ⊢
    exact bottom_reflection I X T hA hB hC hσ hread hp hmax hne f hz
  · rw [State.profile_map, state_profile]
    exact recognition I X T hA hB hC hσ hread f

end Chart

/-- Grade-two original cells are read exactly: availability puts them below a leaf. -/
theorem present_readback_of_grade_two (hp : RespectsSemanticsBelow Rows (A, 2) p)
    {a : Catalogue X 2} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop 2) σ)
    (hread : ∀ z : Occ, σ (src a z.1) = min (p z) (leafSup I X T hA hB hC p))
    (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 2))
    (hg : I.boundary.grade d = 2) :
    p (originalAt I X T hA hB hC d hd) =
      min (shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d))
        (leafSup I X T hA hB hC p) := by
  rw [← present_readback I X T hA hB hC hσ hread d hd]
  symm
  apply min_eq_left
  have hgrade : gradeΩ (originalAt I X T hA hB hC d hd).1 =
      gradeΩ (leafAt I X T hA hB hC a).1 := by
    rw [grade_leafAt]
    change (cellΩ (GrowthPaddedSuccessor.original I X T hA hB hC d)).2 = 2
    rw [GrowthPaddedSuccessor.original_index]
    exact hg
  obtain ⟨e, he, hle⟩ := hp.availability (originalAt I X T hA hB hC d hd)
    (leafAt I X T hA hB hC a) (by
      change CellScheme.scope Ωc (originalAt I X T hA hB hC d hd).1 ⊆
        (cellΩ (leafAt I X T hA hB hC a).1).1
      rw [leafAt, GrowthPaddedSuccessor.leaf_index]
      exact (originalAt I X T hA hB hC d hd).2.1) hgrade
  obtain ⟨b, hb⟩ := eq_leaf_of_index I X T hA hB hC e.1
    (he.trans (GrowthPaddedSuccessor.leaf_index I X T hA hB hC a))
  have heb : e = leafAt I X T hA hB hC b := Subtype.ext hb
  rw [heb] at hle
  exact hle.trans (le_leafSup I X T hA hB hC p b)

/-- **The headline**: an arbitrary lawful section of the one-scope growth successor rows is
recognized by its maximal leaf chart — complete-field recognition on every field, finite bottom
reflection when the leaf maximum is positive, an admitted complete vector, and the readouts. -/
theorem recognize (hp : RespectsSemanticsBelow Rows (A, 2) p) :
    ∃ (a : Catalogue X 2) (σ : ExtOrd → ExtOrd), Witness (gTop 2) σ ∧
      p (leafAt I X T hA hB hC a) = leafSup I X T hA hB hC p ∧
      (∀ z : Occ, σ (src a z.1) = min (p z) (leafSup I X T hA hB hC p)) ∧
      (∀ f, σ (fields X 2 a f) =
        min (shadowSup I X T hA hB hC p f) (leafSup I X T hA hB hC p)) ∧
      (leafSup I X T hA hB hC p ≠ ⊥ → ∀ f, σ (fields X 2 a f) = ⊥ → fields X 2 a f = ⊥) ∧
      leafSup I X T hA hB hC p ≤ spareSup I X T hA hB hC p := by
  obtain ⟨a, σ, hσ, hmax, -, hread⟩ := exists_leaf_chart I X T hA hB hC hp
  exact ⟨a, σ, hσ, hmax, hread, recognition I X T hA hB hC hσ hread,
    fun hne => bottom_reflection I X T hA hB hC hσ hread hp hmax hne,
    leafSup_le_spareSup I X T hA hB hC hread hmax⟩

end
end VaughtConjecture.Knight.GrowthLeafRecognition

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthSpareRecognition
section _Consolidated_002

/-! # Grade-one recognition from the maximal spare chart, and the two-grade projection

`GrowthLeafRecognition` recognizes the **capped** vector `min (B_p f) (M₂ p)` from the maximal
leaf chart.  The mixed extension needs the **uncapped** shadow vector `B_p f` at grade one:
grade-one values above `M₂ p` must survive literally.  This module supplies it on the same
installed rows, again for an arbitrary lawful section `p` below `(A, 2)`, and combines the two
grades.

* **The base restriction** (`oldAt`, `base_lawful`): `p` restricted to the checked padded base
  below `(A, 1)` is lawful for the base rows (the inherited rows are literal, availability at
  grade one stays inside the base).
* **The maximal spare chart** (`exists_spare_chart`, from `RelativeLadderLayer.exists_leaf_chart`
  on the base): a spare rung attaining `M₁ p` whose chart `τ` through grade one reads every
  padded point **exactly** (uncapped) and every present grade-one original as the rank-coded
  source of its field.
* **Uncapped recognition** (`shadowSup_eq_spare`): `B_p f = τ (source rungs (rank_a f))` for every
  complete field, present, hidden or future; hence `present_readback_of_grade_one`.
* **Finite bottom reflection** (`spare_bottom_reflection`) on the rank-coded values when
  `M₁ p ≠ ⊥`, from `SupportLadderRows.bottom_reflection` on the ladder restriction.
* **Lawfulness and admission of `B_p` at grade one** (`private_uncapped_lawful`,
  `donor_uncapped_lawful`, `uncapped_visible`, `uncapped_shared`, `admitted_one`): the rank-coded
  original vectors are lawful (`RelativeLadderLayer.rank_respects`) and the chart transports them
  by finite reflection; admission at grade one additionally needs the activation grade to lie
  above one (`1 < X.req.N`, explicit: the correctness clause is not transported by a grade-one
  chart, and grade one is below activation in the intended regime).
* **The two-grade hidden-original projection** (`gradeHeight`, `private_projection_lawful`,
  `donor_projection_lawful`, `two_grade_projection`): the section `d ↦ min (B_p (field d))
  (H (grade d))` with `H 1 = ⊤` and `H 2 = M₂ p` is lawful below grade two on each original
  scheme (`GradePrefixProjection.respectsBelow`, antitone heights), and every present original
  reads it exactly: grade-one values uncapped, grade-two values at the leaf maximum.

Everything stays on the actual one-scope carrier; replication, mixed extension and lifting are not
touched.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.GrowthSpareRecognition

open Transform Value ExtOrd Growth GrowthHigherSources GrowthPaddedSuccessor GrowthLeafRecognition
open SupportLadderRows LadderScalarRendering SharpWitnessComposition CappedDonor.Ref

noncomputable section

theorem one_le_two_index {ι : Type*} {A : Finset ι} : GradedLe ((A, 1) : Finset ι × ℕ) (A, 2) :=
  ⟨Finset.Subset.refl _, Nat.le_succ 1⟩

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

local notation "Fld" => Field I.right.scheme I.left.scheme
local notation "Ωc" => carrier I X T hA hB hC
local notation "Occ" => CellScheme.below (carrier I X T hA hB hC) (A, 2)
local notation "cellΩ" => CellScheme.cell (carrier I X T hA hB hC)
local notation "gradeΩ" => CellScheme.grade (carrier I X T hA hB hC)
local notation "Eρ" => Semantics.E (rows I X T hA hB hC)
local notation "Rows" => rows I X T hA hB hC
local notation "Pt" => RelativeLadderLayer.Point (X := Fld) (Q := Catalogue X 1)
local notation "ranks₁" => RelativeLadderLayer.ranks (fields X 1)
local notation "rungs" => RelativeLadderLayer.rungs (X := Fld)
local notation "lowerΩ" => LadderWeightedSuccessor.Input.lower (input I X T hA hB hC)
local notation "BaseRows" => LadderWeightedSuccessor.Input.lowerRows (input I X T hA hB hC)
local notation "Low" =>
  CellScheme.below (LadderWeightedSuccessor.Input.lower (input I X T hA hB hC)) (A, 1)
local notation "spare" => SupportLadderRows.leaf (rungs_pos I)

/-! ## The base restriction of an arbitrary lawful section -/

/-- A cell of the checked base below `(A, 1)` as an occurrence of the successor. -/
def oldAt (x : Low) : Occ :=
  ⟨GrowthPaddedSuccessor.old I X T hA hB hC x.1, by
    rw [cell_old]; exact x.2.trans one_le_two_index⟩

theorem cell_oldAt (x : Low) : cellΩ (oldAt I X T hA hB hC x).1 = CellScheme.cell lowerΩ x.1 :=
  cell_old I X T hA hB hC x.1

theorem grade_oldAt (x : Low) : gradeΩ (oldAt I X T hA hB hC x).1 = CellScheme.grade lowerΩ x.1 :=
  congrArg Prod.snd (cell_oldAt I X T hA hB hC x)

variable {p : CellScheme.below (carrier I X T hA hB hC) (A, 2) → ExtOrd}

/-- **The base restriction is lawful for the base rows.**  Inherited rows are literal; availability
at grade one stays inside the base since every index-`(A, 2)` occurrence is a leaf. -/
theorem base_lawful (hp : RespectsSemanticsBelow Rows (A, 2) p) :
    RespectsSemanticsBelow BaseRows (A, 1) (fun x => p (oldAt I X T hA hB hC x)) := by
  refine ⟨fun x => ?_, fun c => ?_, fun c v hs hg => ?_⟩
  · have h := hp.orderly (oldAt I X T hA hB hC x)
    change p _ = extVisibilityReplace (p _) (gradeΩ (oldAt I X T hA hB hC x).1)
      (gradeΩ (oldAt I X T hA hB hC x).1) at h
    rw [grade_oldAt] at h
    exact h
  · let e := SeparatedSourceLayerCarrier.ownerEquiv lowerΩ
      (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
      2 (by decide) hA (input I X T hA hB hC).separation c.1
    have ht := (hp.locality (oldAt I X T hA hB hC c)).reindex e
    have hg : ((fun d : CellScheme.below Ωc (cellΩ (oldAt I X T hA hB hC c).1) =>
        gradeΩ d.1) ∘ e) = fun d => CellScheme.grade lowerΩ d.1 := by
      funext d
      change gradeΩ (GrowthPaddedSuccessor.old I X T hA hB hC d.1) = _
      exact congrArg Prod.snd (cell_old I X T hA hB hC d.1)
    have hr : (Eρ (oldAt I X T hA hB hC c).1 ∘ e) = Semantics.E BaseRows c.1 :=
      funext fun d => GrowthPaddedSuccessor.inherited_row I X T hA hB hC c.1 d
    have hq : ((fun d : CellScheme.below Ωc (cellΩ (oldAt I X T hA hB hC c).1) =>
        min (p (CellScheme.below.incl (oldAt I X T hA hB hC c) d))
          (p (oldAt I X T hA hB hC c))) ∘ e) =
        fun d => min (p (oldAt I X T hA hB hC (CellScheme.below.incl c d)))
          (p (oldAt I X T hA hB hC c)) :=
      funext fun d => rfl
    rw [hg, hr, hq] at ht
    exact ht
  · obtain ⟨w, hw, hle⟩ := hp.availability (oldAt I X T hA hB hC c) (oldAt I X T hA hB hC v)
      (by
        change (cellΩ (oldAt I X T hA hB hC c).1).1 ⊆ (cellΩ (oldAt I X T hA hB hC v).1).1
        rw [cell_oldAt, cell_oldAt]; exact hs)
      (by rw [grade_oldAt, grade_oldAt]; exact hg)
    rw [cell_oldAt] at hw
    have hne : cellΩ w.1 ≠ (A, 2) := by
      rw [hw]
      intro h
      have h2 := congrArg Prod.snd h
      have h1 := v.2.2
      change CellScheme.grade lowerΩ v.1 ≤ 1 at h1
      change CellScheme.grade lowerΩ v.1 = 2 at h2
      omega
    obtain ⟨y, hy⟩ := SourceLayerCarrier.old_occurrence lowerΩ
      (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty)) 2 (by decide) hA
      w.1 hne
    have hcy : CellScheme.cell lowerΩ y = CellScheme.cell lowerΩ v.1 := by
      rw [← hw, hy]; exact (cell_old I X T hA hB hC y).symm
    refine ⟨⟨y, hcy ▸ v.2⟩, hcy, ?_⟩
    have hwy : w = oldAt I X T hA hB hC ⟨y, hcy ▸ v.2⟩ := Subtype.ext hy
    rw [hwy] at hle
    exact hle

/-! ## The maximal spare chart -/

/-- The spare rung of an anchor as an occurrence of the base. -/
def spareLow (a : Catalogue X 1) : Low :=
  ⟨RelativeLadderLayer.added I.boundary (card_pos hA) (spare a), by
    change GradedLe ((RelativeLadderLayer.carrier I.boundary (card_pos hA)).cell _) _
    rw [RelativeLadderLayer.added_index]; exact GradedLe.refl _⟩

/-- A padded point as an occurrence of the base. -/
def ladderLow (v : Pt) : Low :=
  ⟨RelativeLadderLayer.added I.boundary (card_pos hA) v, by
    change GradedLe ((RelativeLadderLayer.carrier I.boundary (card_pos hA)).cell _) _
    rw [RelativeLadderLayer.added_index]; exact GradedLe.refl _⟩

/-- A present grade-one original as an occurrence of the base. -/
def originalLow (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 1)) : Low :=
  ⟨RelativeLadderLayer.old I.boundary (card_pos hA) d, by
    change GradedLe ((RelativeLadderLayer.carrier I.boundary (card_pos hA)).cell _) _
    rw [RelativeLadderLayer.old_index]; exact hd⟩

theorem oldAt_ladderLow (v : Pt) :
    oldAt I X T hA hB hC (ladderLow I X T hA hB hC v) = ladderAt I X T hA hB hC v := rfl

theorem oldAt_originalLow (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 1)) :
    oldAt I X T hA hB hC (originalLow I X T hA hB hC d hd) =
      originalAt I X T hA hB hC d (hd.trans one_le_two_index) := rfl

/-- The ladder row of a spare at a padded point is the actual ladder row. -/
theorem ladderRow_spare_added (a : Catalogue X 1) (v : Pt) :
    RelativeLadderLayer.ladderRow I.boundary (card_pos hA) (GrowthOrderedBase.field I) (fields X 1)
      (spare a) (RelativeLadderLayer.added I.boundary (card_pos hA) v) =
      SupportLadderRows.row ranks₁ (spare a) v := by
  change SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ (spare a))
    (RelativeLadderLayer.rankIndex I.boundary (card_pos hA) (GrowthOrderedBase.field I)
      (fields X 1) (SupportLadderRows.parent (spare a))
      (RelativeLadderLayer.added I.boundary (card_pos hA) v)) = _
  rw [RelativeLadderLayer.rankIndex_added]
  rfl

/-- The ladder row of a spare at an original is the rank-coded source of its field. -/
theorem ladderRow_spare_old (a : Catalogue X 1) (d : Cell I.boundary) :
    RelativeLadderLayer.ladderRow I.boundary (card_pos hA) (GrowthOrderedBase.field I) (fields X 1)
      (spare a) (RelativeLadderLayer.old I.boundary (card_pos hA) d) =
      SupportLadderRows.source rungs (ranks₁ a (GrowthOrderedBase.field I d)) := by
  change SupportLadderRows.source (SupportLadderRows.ceiling ranks₁ (spare a))
    (RelativeLadderLayer.rankIndex I.boundary (card_pos hA) (GrowthOrderedBase.field I)
      (fields X 1) (SupportLadderRows.parent (spare a))
      (RelativeLadderLayer.old I.boundary (card_pos hA) d)) = _
  rw [RelativeLadderLayer.rankIndex_old, SupportLadderRows.ceiling_leaf]
  rfl

/-- The spare's row at a padded point is the rank-coded source at the point's index. -/
theorem row_spare (a : Catalogue X 1) (v : Pt) :
    SupportLadderRows.row ranks₁ (spare a) v =
      SupportLadderRows.source rungs (SupportLadderRows.index ranks₁ a v) := by
  rw [SupportLadderRows.row, SupportLadderRows.ceiling_leaf]
  rfl

/-- **The maximal spare chart**: a spare rung attaining `M₁ p`, with a chart through grade one,
bounded by `M₁ p`, reading every padded point exactly and every present grade-one original as the
rank-coded source of its field.  Extracted from lawfulness alone. -/
theorem exists_spare_chart (hp : RespectsSemanticsBelow Rows (A, 2) p) :
    ∃ (a : Catalogue X 1) (τ : ExtOrd → ExtOrd), Witness (gTop 1) τ ∧
      p (ladderAt I X T hA hB hC (spare a)) = spareSup I X T hA hB hC p ∧
      (∀ x, τ x ≤ spareSup I X T hA hB hC p) ∧
      (∀ v : Pt, τ (SupportLadderRows.row ranks₁ (spare a) v) = p (ladderAt I X T hA hB hC v)) ∧
      ∀ (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 1)),
        τ (SupportLadderRows.source rungs (ranks₁ a (GrowthOrderedBase.field I d))) =
          p (originalAt I X T hA hB hC d (hd.trans one_le_two_index)) := by
  obtain ⟨a, τ, hτ, hb, hr⟩ := RelativeLadderLayer.exists_leaf_chart I.boundary I.rows
    (card_pos hA) (GrowthOrderedBase.field I) (fields X 1) (GrowthOrderedBase.proper I hB hC)
    (zeroMember I X 1 le_rfl) (base_lawful I X T hA hB hC hp)
  have hleaf : RelativeLadderLayer.leafOccurrence I.boundary (card_pos hA) a =
      spareLow I X T hA hB hC a := rfl
  have hread (v : Pt) : τ (SupportLadderRows.row ranks₁ (spare a) v) =
      p (ladderAt I X T hA hB hC v) := by
    have h := hr (ladderLow I X T hA hB hC v)
    rw [← ladderRow_spare_added I X hA a v]
    exact h
  have hmax : p (ladderAt I X T hA hB hC (spare a)) = spareSup I X T hA hB hC p := by
    apply le_antisymm (le_spareSup I X T hA hB hC p a)
    apply Finset.sup_le
    intro b _
    rw [← hread]
    exact hb _
  refine ⟨a, τ, hτ, hmax, fun x => (hb x).trans_eq hmax, hread, fun d hd => ?_⟩
  have h := hr (originalLow I X T hA hB hC d hd)
  rw [← ladderRow_spare_old I X hA a d]
  exact h

/-! ## Uncapped recognition of the complete shadow vector -/

section Chart

variable {a : Catalogue X 1} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
    (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (rungs_pos I) a) v) = p (ladderAt I X T hA hB hC v))

include hτ hread

/-- **Uncapped complete-field recognition**: every shadow maximum is the chart's reading of the
rank-coded source of that field, present, hidden or future. -/
theorem shadowSup_eq_spare (f : Fld) :
    shadowSup I X T hA hB hC p f = τ (SupportLadderRows.source rungs (ranks₁ a f)) := by
  have he := SupportLadderRows.readout_image (H := rungs) (rank_le_rungs I X) a
    (SupportLadderRows.source_mono rungs) f
  simp only [SupportLadderRows.readout] at he
  rw [show Fintype.ofFinite (Catalogue X 1) = (inferInstance : Fintype (Catalogue X 1)) from
    Subsingleton.elim _ _] at he
  rw [← he, Finset.apply_sup_eq_sup_comp_of_linearOrder τ hτ.mono hτ.bot, shadowSup]
  congr 1
  funext b
  rw [Function.comp_apply, ← hread, row_spare]
  rfl

omit hτ in
/-- The spare reads `M₁ p`. -/
theorem read_spare (hmax : p (ladderAt I X T hA hB hC (spare a)) = spareSup I X T hA hB hC p) :
    τ (SupportLadderRows.source rungs rungs) = spareSup I X T hA hB hC p := by
  rw [← hmax, ← hread, row_spare, SupportLadderRows.index_leaf,
    FiniteProfileControllers.cut_refl]

/-- **Finite bottom reflection on the rank-coded values** of every field, when `M₁ p ≠ ⊥`. -/
theorem spare_bottom_reflection (hp : RespectsSemanticsBelow Rows (A, 2) p)
    (hmax : p (ladderAt I X T hA hB hC (spare a)) = spareSup I X T hA hB hC p)
    (hne : spareSup I X T hA hB hC p ≠ ⊥) (f : Fld) :
    τ (SupportLadderRows.source rungs (ranks₁ a f)) = ⊥ ↔
      SupportLadderRows.source rungs (ranks₁ a f) = ⊥ := by
  have : Nonempty (Catalogue X 1) := ⟨zeroMember I X 1 le_rfl⟩
  have hread' (v : Pt) : τ (SupportLadderRows.row ranks₁ (spare a) v) =
      min (p (ladderAt I X T hA hB hC v)) (spareSup I X T hA hB hC p) := by
    rw [hread]
    refine (min_eq_left ?_).symm
    rw [← hmax, ← hread, ← hread]
    exact hτ.mono (by
      rw [row_spare, row_spare, SupportLadderRows.index_leaf, FiniteProfileControllers.cut_refl]
      exact SupportLadderRows.source_mono rungs (SupportLadderRows.index_le a v))
  have hdiag : τ (SupportLadderRows.row ranks₁ (spare a) (spare a)) =
      spareSup I X T hA hB hC p := by
    rw [hread]; exact hmax
  have h := SupportLadderRows.bottom_reflection (rank_le_rungs I X) (rungs_pos I)
    (ladder_lawful I X T hA hB hC hp) (spare a) hτ.bot hne hread' hdiag (shadow a f)
  rwa [row_spare, index_shadow_self] at h

end Chart

/-- **Exact readback of present grade-one originals**: uncapped. -/
theorem present_readback_of_grade_one (hp : RespectsSemanticsBelow Rows (A, 2) p)
    (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 1)) :
    p (originalAt I X T hA hB hC d (hd.trans one_le_two_index)) =
      shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d) := by
  obtain ⟨a, τ, hτ, -, -, hread, horig⟩ := exists_spare_chart I X T hA hB hC hp
  rw [← horig d hd, shadowSup_eq_spare I X T hA hB hC hτ hread]

/-! ## Lawfulness and admission of the uncapped vector at grade one -/

theorem profile_inl (S : State I.right.scheme I.left.scheme) (d : Cell I.right.scheme) :
    S.profile (Sum.inl d) = S.privateValues d := rfl

theorem profile_inr (S : State I.right.scheme I.left.scheme) (d : Cell I.left.scheme) :
    S.profile (Sum.inr d) = S.donorValues d := rfl

/-- The uncapped shadow vector, as a growth state. -/
def uncapped (p : Occ → ExtOrd) : State I.right.scheme I.left.scheme :=
  ⟨fun d => shadowSup I X T hA hB hC p (Sum.inl d), fun d => shadowSup I X T hA hB hC p (Sum.inr d)⟩

theorem uncapped_profile (p : Occ → ExtOrd) (f : Fld) :
    (uncapped I X T hA hB hC p).profile f = shadowSup I X T hA hB hC p f := by
  cases f <;> rfl

section Admission

variable (hp : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) p) {a : Catalogue X 1}
  {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hmax : p (ladderAt I X T hA hB hC (SupportLadderRows.leaf (rungs_pos I) a)) =
    spareSup I X T hA hB hC p)
  (hb : ∀ x, τ x ≤ spareSup I X T hA hB hC p)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
    (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (rungs_pos I) a) v) = p (ladderAt I X T hA hB hC v))

include hp hτ hmax hb hread

/-- The transported rank-coded original vector on either original scheme is lawful through grade
one; at `M₁ p = ⊥` every value is `⊥`. -/
theorem uncapped_values_lawful {ιS : Type*} [DecidableEq ιS] {S : Finset ιS}
    {DS : CellScheme S} (semS : Semantics DS) (emb : Cell DS → Fld)
    (hlaw : RespectsSemanticsBelow semS (S, 1) (fun d => fields X 1 a (emb d.1))) :
    RespectsSemanticsBelow semS (S, 1) (fun d => shadowSup I X T hA hB hC p (emb d.1)) := by
  have hcoded := RelativeLadderLayer.rank_respects DS semS emb (fields X 1) a hlaw rungs
  have he : (fun d : DS.below (S, 1) => shadowSup I X T hA hB hC p (emb d.1)) =
      fun d => τ (SupportLadderRows.source rungs (ranks₁ a (emb d.1))) :=
    funext fun d => shadowSup_eq_spare I X T hA hB hC hτ hread (emb d.1)
  rw [he]
  by_cases hne : spareSup I X T hA hB hC p = ⊥
  · have hz : ∀ x, τ x = ⊥ := fun x => le_bot_iff.mp ((hb x).trans_eq hne)
    simp only [hz]
    exact respectsBelow_bot semS (S, 1)
  · exact map_respects_of_bottom_reflection hcoded (fun d => d.2.2) (boundedMap_of_witness hτ)
      (fun d => spare_bottom_reflection I X T hA hB hC hτ hread hp hmax hne (emb d.1))

/-- The uncapped vector is lawful on the private scheme through grade one. -/
theorem private_uncapped_lawful :
    RespectsSemanticsBelow I.right.rows (Finset.univ, 1)
      (fun d => (uncapped I X T hA hB hC p).privateValues d.1) :=
  uncapped_values_lawful I X T hA hB hC hp hτ hmax hb hread I.right.rows Sum.inl (by
    have h := (state_admitted X a).private_lawful
    have he : (fun d : I.right.scheme.below (Finset.univ, 1) => (state X a).privateValues d.1) =
        fun d => fields X 1 a (Sum.inl d.1) :=
      funext fun d => congrFun (state_profile X a) (Sum.inl d.1)
    rw [he] at h
    exact h)

/-- The uncapped vector is lawful on the donor scheme through grade one. -/
theorem donor_uncapped_lawful :
    RespectsSemanticsBelow I.left.rows (Finset.univ, 1)
      (fun d => (uncapped I X T hA hB hC p).donorValues d.1) :=
  uncapped_values_lawful I X T hA hB hC hp hτ hmax hb hread I.left.rows Sum.inr (by
    have h := (state_admitted X a).donor_lawful
    have he : (fun d : I.left.scheme.below (Finset.univ, 1) => (state X a).donorValues d.1) =
        fun d => fields X 1 a (Sum.inr d.1) :=
      funext fun d => congrFun (state_profile X a) (Sum.inr d.1)
    rw [he] at h
    exact h)

omit hp hmax hb in
/-- Every uncapped value is one-visible. -/
theorem uncapped_visible (f : Fld) : SelfVis 1 (shadowSup I X T hA hB hC p f) := by
  rw [shadowSup_eq_spare I X T hA hB hC hτ hread]
  exact selfVis_map hτ le_rfl (SupportLadderRows.source_visible _ _)

omit hp hmax hb in
/-- The uncapped vector agrees on the root: the anchor's fields do, hence their ranks. -/
theorem uncapped_shared (d : I.left.scheme.below X.root) :
    (uncapped I X T hA hB hC p).donorValues d.1 =
      (uncapped I X T hA hB hC p).privateValues (X.κ d).1 := by
  change shadowSup I X T hA hB hC p (Sum.inr d.1) = shadowSup I X T hA hB hC p (Sum.inl (X.κ d).1)
  rw [shadowSup_eq_spare I X T hA hB hC hτ hread, shadowSup_eq_spare I X T hA hB hC hτ hread]
  have hv : fields X 1 a (Sum.inr d.1) = fields X 1 a (Sum.inl (X.κ d).1) := by
    rw [← state_profile X a]
    exact (state_admitted X a).shared d
  simp only [RelativeLadderLayer.ranks, fieldRank, hv]

/-- **Admission of the uncapped vector at grade one.**  The correctness clause is vacuous below the
activation grade; a grade-one chart does not transport it, so `1 < X.req.N` is explicit. -/
theorem admitted_one (hN : 1 < X.req.N) : Admitted X 1 (uncapped I X T hA hB hC p) where
  private_lawful := private_uncapped_lawful I X T hA hB hC hp hτ hmax hb hread
  donor_lawful := donor_uncapped_lawful I X T hA hB hC hp hτ hmax hb hread
  visible f := by rw [uncapped_profile]; exact uncapped_visible I X T hA hB hC hτ hread f
  shared := uncapped_shared I X T hA hB hC hτ hread
  correct h := absurd h (by omega)

end Admission

/-- **The uncapped shadow vector is admitted at grade one**, for every lawful section, below the
activation grade. -/
theorem exists_admitted_one (hp : RespectsSemanticsBelow Rows (A, 2) p) (hN : 1 < X.req.N) :
    ∃ S : State I.right.scheme I.left.scheme, Admitted X 1 S ∧
      ∀ f, S.profile f = shadowSup I X T hA hB hC p f := by
  obtain ⟨a, τ, hτ, hmax, hb, hread, -⟩ := exists_spare_chart I X T hA hB hC hp
  exact ⟨uncapped I X T hA hB hC p, admitted_one I X T hA hB hC hp hτ hmax hb hread hN,
    uncapped_profile I X T hA hB hC p⟩

/-! ## The two-grade hidden-original projection -/

/-- The height at each grade: uncapped through grade one, the leaf maximum above. -/
def gradeHeight (p : CellScheme.below (carrier I X T hA hB hC) (A, 2) → ExtOrd) (j : ℕ) :
    ExtOrd :=
  if j ≤ 1 then ⊤ else leafSup I X T hA hB hC p

theorem gradeHeight_antitone (p : CellScheme.below (carrier I X T hA hB hC) (A, 2) → ExtOrd) :
    Antitone (gradeHeight I X T hA hB hC p) := by
  intro j k hjk
  unfold gradeHeight
  split_ifs with hk hj hj
  · exact le_rfl
  · exact absurd (hjk.trans hk) hj
  · exact le_top
  · exact le_rfl

theorem gradeHeight_one (p : CellScheme.below (carrier I X T hA hB hC) (A, 2) → ExtOrd) :
    gradeHeight I X T hA hB hC p 1 = ⊤ := by
  unfold gradeHeight; rfl

theorem gradeHeight_two (p : CellScheme.below (carrier I X T hA hB hC) (A, 2) → ExtOrd) :
    gradeHeight I X T hA hB hC p 2 = leafSup I X T hA hB hC p := by
  unfold gradeHeight; rfl

/-- Lawfulness below grade zero is vacuous: every cell has positive grade. -/
theorem respectsBelow_zero {ιS : Type*} [DecidableEq ιS] {S : Finset ιS} {DS : CellScheme S}
    (semS : Semantics DS) (r : DS.below (S, 0) → ExtOrd) :
    RespectsSemanticsBelow semS (S, 0) r := by
  have hno (d : DS.below (S, 0)) : False := by
    have h1 := d.2.2
    have h2 := DS.grade_pos d.1
    change DS.grade d.1 ≤ 0 at h1
    omega
  exact ⟨fun d => (hno d).elim, fun d => (hno d).elim, fun d => (hno d).elim⟩

/-- **The projected section on one original scheme is lawful through grade two**, from the
uncapped grade-one section and the capped grade-two section. -/
theorem projection_lawful {ιS : Type*} [DecidableEq ιS] {S : Finset ιS} {DS : CellScheme S}
    (semS : Semantics DS) (ρ : Cell DS → ExtOrd)
    (h₁ : RespectsSemanticsBelow semS (S, 1) (fun d => ρ d.1))
    (h₂ : RespectsSemanticsBelow semS (S, 2)
      (fun d => min (ρ d.1) (leafSup I X T hA hB hC p))) :
    RespectsSemanticsBelow semS (S, 2)
      (fun d => min (ρ d.1) (gradeHeight I X T hA hB hC p (DS.grade d.1))) := by
  apply GradePrefixProjection.respectsBelow (gradeHeight_antitone I X T hA hB hC p)
  intro j hj
  change j ≤ 2 at hj
  rcases Nat.lt_or_ge j 1 with h0 | h1
  · have hj0 : j = 0 := by omega
    subst hj0
    exact respectsBelow_zero semS _
  rcases Nat.lt_or_ge j 2 with h1' | h2
  · have hj1 : j = 1 := by omega
    subst hj1
    rw [gradeHeight_one]
    have he : (fun d : DS.below (S, 1) => min (ρ d.1) (⊤ : ExtOrd)) = fun d => ρ d.1 :=
      funext fun d => min_eq_left le_top
    rw [he]
    exact h₁
  · have hj2 : j = 2 := by omega
    subst hj2
    rw [gradeHeight_two]
    exact h₂

/-- **The two-grade hidden-original projection.**  For every lawful section `p` below `(A, 2)`:
the projection `d ↦ min (B_p (field d)) (H (grade d))`, uncapped at grade one and capped at the
leaf maximum at grade two, is lawful through grade two on the private and on the donor scheme,
and every present original reads it exactly. -/
theorem two_grade_projection (hp : RespectsSemanticsBelow Rows (A, 2) p) :
    RespectsSemanticsBelow I.right.rows (Finset.univ, 2) (fun d =>
      min (shadowSup I X T hA hB hC p (Sum.inl d.1))
        (gradeHeight I X T hA hB hC p (I.right.scheme.grade d.1))) ∧
    RespectsSemanticsBelow I.left.rows (Finset.univ, 2) (fun d =>
      min (shadowSup I X T hA hB hC p (Sum.inr d.1))
        (gradeHeight I X T hA hB hC p (I.left.scheme.grade d.1))) ∧
    (∀ (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 1)),
      p (originalAt I X T hA hB hC d (hd.trans one_le_two_index)) =
        shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d)) ∧
    ∀ (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 2)),
      I.boundary.grade d = 2 →
      p (originalAt I X T hA hB hC d hd) =
        min (shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d))
          (leafSup I X T hA hB hC p) := by
  obtain ⟨a₁, τ, hτ, hmax₁, hb, hread₁, -⟩ := exists_spare_chart I X T hA hB hC hp
  obtain ⟨a₂, σ, hσ, hmax₂, -, hread₂⟩ := exists_leaf_chart I X T hA hB hC hp
  obtain ⟨S₂, hS₂, hS₂p⟩ := exists_admitted I X T hA hB hC hσ hread₂ hp hmax₂
  refine ⟨?_, ?_, present_readback_of_grade_one I X T hA hB hC hp,
    present_readback_of_grade_two I X T hA hB hC hp hσ hread₂⟩
  · apply projection_lawful I X T hA hB hC (p := p) I.right.rows
      (fun c => shadowSup I X T hA hB hC p (Sum.inl c))
    · exact private_uncapped_lawful I X T hA hB hC hp hτ hmax₁ hb hread₁
    · have h := hS₂.private_lawful
      have he : (fun d : I.right.scheme.below (Finset.univ, 2) => S₂.privateValues d.1) =
          fun d => min (shadowSup I X T hA hB hC p (Sum.inl d.1)) (leafSup I X T hA hB hC p) :=
        funext fun d => hS₂p (Sum.inl d.1)
      rw [he] at h
      exact h
  · apply projection_lawful I X T hA hB hC (p := p) I.left.rows
      (fun c => shadowSup I X T hA hB hC p (Sum.inr c))
    · exact donor_uncapped_lawful I X T hA hB hC hp hτ hmax₁ hb hread₁
    · have h := hS₂.donor_lawful
      have he : (fun d : I.left.scheme.below (Finset.univ, 2) => S₂.donorValues d.1) =
          fun d => min (shadowSup I X T hA hB hC p (Sum.inr d.1)) (leafSup I X T hA hB hC p) :=
        funext fun d => hS₂p (Sum.inr d.1)
      rw [he] at h
      exact h

/-! ## On the whole ordered boundary

The same conclusions on `I.rows`, the native catalogue's whole ordered boundary, without
reconstructing and gluing the two faces: the anchor's boundary lawfulness
(`GrowthOrderedBase.anchor_lawful`, `GrowthHigherSources.boundary_lawful_at`) feeds the generic
transports directly.  Root agreement of the grade-dependent projection follows from the uncapped
root agreement and root-grade preservation (`RootAttachment.grade`).  None of this uses the
admission hypothesis `1 < X.req.N`. -/

section Boundary

variable (hp : RespectsSemanticsBelow (rows I X T hA hB hC) (A, 2) p) {a : Catalogue X 1}
  {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop 1) τ)
  (hmax : p (ladderAt I X T hA hB hC (SupportLadderRows.leaf (rungs_pos I) a)) =
    spareSup I X T hA hB hC p)
  (hb : ∀ x, τ x ≤ spareSup I X T hA hB hC p)
  (hread : ∀ v : RelativeLadderLayer.Point (X := Field I.right.scheme I.left.scheme)
    (Q := Catalogue X 1),
    τ (SupportLadderRows.row (RelativeLadderLayer.ranks (fields X 1))
      (SupportLadderRows.leaf (rungs_pos I) a) v) = p (ladderAt I X T hA hB hC v))

include hp hτ hmax hb hread

/-- **Uncapped grade-one lawfulness on the whole ordered boundary.** -/
theorem boundary_uncapped_lawful :
    RespectsSemanticsBelow I.rows (A, 1)
      (fun d => shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d.1)) :=
  uncapped_values_lawful I X T hA hB hC hp hτ hmax hb hread I.rows (GrowthOrderedBase.field I)
    (GrowthOrderedBase.anchor_lawful I X T a)

/-- **The two-grade projection on the whole ordered boundary**, from the uncapped grade-one
section and any admitted grade-two state with the capped profile. -/
theorem boundary_projection_lawful {S₂ : State I.right.scheme I.left.scheme}
    (hS₂ : Admitted X 2 S₂)
    (hS₂p : ∀ f, S₂.profile f = min (shadowSup I X T hA hB hC p f) (leafSup I X T hA hB hC p)) :
    RespectsSemanticsBelow I.rows (A, 2) (fun d =>
      min (shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d.1))
        (gradeHeight I X T hA hB hC p (I.boundary.grade d.1))) := by
  apply projection_lawful I X T hA hB hC (p := p) I.rows
    (fun c => shadowSup I X T hA hB hC p (GrowthOrderedBase.field I c))
  · exact boundary_uncapped_lawful I X T hA hB hC hp hτ hmax hb hread
  · have h := boundary_lawful_at I X T hS₂
    have he : (fun d : I.boundary.below (A, 2) => S₂.profile (GrowthOrderedBase.field I d.1)) =
        fun d => min (shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d.1))
          (leafSup I X T hA hB hC p) :=
      funext fun d => hS₂p _
    rw [he] at h
    exact h

omit hp hmax hb in
/-- **Root agreement of the grade-dependent projection**: uncapped root agreement together with
root-grade preservation. -/
theorem projection_shared (d : I.left.scheme.below X.root) :
    min (shadowSup I X T hA hB hC p (Sum.inr d.1))
        (gradeHeight I X T hA hB hC p (I.left.scheme.grade d.1)) =
      min (shadowSup I X T hA hB hC p (Sum.inl (X.κ d).1))
        (gradeHeight I X T hA hB hC p (I.right.scheme.grade (X.κ d).1)) := by
  rw [T.grade d]
  exact congrArg (fun x => min x _) (uncapped_shared I X T hA hB hC hτ hread d)

end Boundary

/-- **The headline on the whole ordered boundary.**  For every lawful section `p` below `(A, 2)`:
the uncapped shadow vector is lawful through grade one on `I.rows`; the two-grade projection is
lawful through grade two on `I.rows`; the projection agrees on the root; every present original
reads it exactly.  No admission hypothesis is used. -/
theorem boundary_two_grade_projection (hp : RespectsSemanticsBelow Rows (A, 2) p) :
    RespectsSemanticsBelow I.rows (A, 1)
      (fun d => shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d.1)) ∧
    RespectsSemanticsBelow I.rows (A, 2) (fun d =>
      min (shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d.1))
        (gradeHeight I X T hA hB hC p (I.boundary.grade d.1))) ∧
    (∀ d : I.left.scheme.below X.root,
      min (shadowSup I X T hA hB hC p (Sum.inr d.1))
          (gradeHeight I X T hA hB hC p (I.left.scheme.grade d.1)) =
        min (shadowSup I X T hA hB hC p (Sum.inl (X.κ d).1))
          (gradeHeight I X T hA hB hC p (I.right.scheme.grade (X.κ d).1))) ∧
    (∀ (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 1)),
      p (originalAt I X T hA hB hC d (hd.trans one_le_two_index)) =
        shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d)) ∧
    ∀ (d : Cell I.boundary) (hd : GradedLe (I.boundary.cell d) (A, 2)),
      I.boundary.grade d = 2 →
      p (originalAt I X T hA hB hC d hd) =
        min (shadowSup I X T hA hB hC p (GrowthOrderedBase.field I d))
          (leafSup I X T hA hB hC p) := by
  obtain ⟨a₁, τ, hτ, hmax₁, hb, hread₁, -⟩ := exists_spare_chart I X T hA hB hC hp
  obtain ⟨a₂, σ, hσ, hmax₂, -, hread₂⟩ := exists_leaf_chart I X T hA hB hC hp
  obtain ⟨S₂, hS₂, hS₂p⟩ := exists_admitted I X T hA hB hC hσ hread₂ hp hmax₂
  exact ⟨boundary_uncapped_lawful I X T hA hB hC hp hτ hmax₁ hb hread₁,
    boundary_projection_lawful I X T hA hB hC hp hτ hmax₁ hb hread₁ hS₂ hS₂p,
    projection_shared I X T hA hB hC hτ hread₁,
    present_readback_of_grade_one I X T hA hB hC hp,
    present_readback_of_grade_two I X T hA hB hC hp hσ hread₂⟩

end
end VaughtConjecture.Knight.GrowthSpareRecognition

end

end _Consolidated_002
