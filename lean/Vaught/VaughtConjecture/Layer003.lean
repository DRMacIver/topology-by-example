/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.Finset.Basic
public import Mathlib.Data.Finset.Sort
public import Mathlib.Order.MinMax
public import Mathlib.Order.Monotone.Basic
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import VaughtConjecture.Layer001
public import VaughtConjecture.Layer002

/-!
# `VaughtConjecture.Layer003`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.Cell
section _Consolidated_001

/-! # Knight's cell schemes: cells, scopes, grades

Ported from Knight-VC `KnightVC/Semantics.lean` @ f7c7847d (`Sem.GradedLe`, `Sem.Domain`,
`Sem.Domain.arity`, `Sem.Domain.restrict`) and `KnightVC/TypeSpaceCountable.lean`
(`countable_Iic_ordinal`, `countable_boundedExtOrd`, `countable_SemDomain`,
`finite_domRestrict`), with Knight-VC's `Domain` renamed `CellScheme`, `arity` renamed
`grade`, and `restrict` renamed `below` (see `docs/TERMINOLOGY.md`: *domain* is reserved for
the carrier of a model, *arity* for tuples and characteristic arity).

A **cell scheme** on a finite set `A` (Knight's "domain" `D` of a type, Defs. 2.4.*/2.5.*) is
a support plan `P` on `A` together with a finite family of **cells**, each cell carrying a
**scope** (a visible face `B ∈ P`, the finite subset the cell sees) and a **grade**
`0 < j ≤ |B|` (Knight's "arity" of the cell), i.e. a point of the graded plan `P̂`
(`Plan.gradedPlan`).  The cells are indexed canonically by `Fin card`, so that two schemes with
the same plan, size and cell data are definitionally equal; `Cell D` is that index type.

* `GradedLe X Y` is the product preorder on graded indices, `X.1 ⊆ Y.1 ∧ X.2 ≤ Y.2`
  (cf. Def. 2.5.1);
* `D.below BJ` is the **lower set** of cells whose graded index lies below `BJ` (Knight-VC's
  `restrict`; this is not a face restriction of the scheme — that lives in the type space,
  see `docs/DESIGN.md` §4).  It is finite, and the **semantic row** of a cell `Sig` is a
  labelling of `D.below (D.cell Sig)` (`Knight.Semantics`).

Countability (the inputs to `Countable (S α n)` for countable `α`, Knight-VC
`countable_S`, assembled in `Knight.Type`): the cell schemes over `Fin n` form a
countable type (`CellScheme.countable_fin`), and the labels bounded at a countable stage `α`,
`{x : ExtOrd // x ≤ ofOrd α ∨ x = ⊤}`, form a countable set (`ExtOrd.countable_bounded`, via
`Ordinal.countable_Iic_of_card_le_aleph0`), as do the strictly bounded labels
`{x : ExtOrd // x < ofOrd α ∨ x = ⊤}` of the stage types (`ExtOrd.countable_bounded_lt`).

**Face restriction** (the scheme part of Knight-VC's `typeMap`, which inlines it; Knight,
Def. 3.1.5): for a scheme `D` on `Fin n` and an injection `f : Fin m ↪ Fin n` whose range is a
visible face (`hr`), `D.restrictFace f hr` is the scheme on `Fin m` whose plan is the pullback
plan `{C ⊆ Fin m | f[C] ∈ D.plan}` (`Plan.pullbackPlan`) and whose cells are the cells of `D`
**visible through `f`** (scope inside the range of `f`, `D.visibleCells f`), each with its scope
pulled back along `f` and its grade kept (`D.pullCell f`), enumerated in increasing order
(`Finset.orderEmbOfFin`, so that the restriction is canonical).  The enumeration is the cell map
`CellScheme.restrictFace.toCell : Cell (D.restrictFace f hr) ↪o Cell D`; the graded preorder is
reflected (`gradedLe_restrictFace_iff`), so rows transport (`Knight.Semantics`).  The laws of
restriction (`Knight.Type`: `typeMap_refl`, `typeMap_trans`) all reduce to one fact,
`restrictFace.toCell_cast_eq_of_emb`: any strictly monotone enumeration of exactly the visible
cells is `toCell` up to `Fin.cast`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open VaughtConjecture.AmalgamationPlan
open scoped Cardinal

variable {ι : Type*}

/-- The product preorder on graded indices `(B, j)` (cf. Knight, Def. 2.5.1): `X ≤ Y` iff the
scope of `X` is contained in that of `Y` and the grade of `X` is at most that of `Y`. -/
def GradedLe (X Y : Finset ι × ℕ) : Prop :=
  X.1 ⊆ Y.1 ∧ X.2 ≤ Y.2

theorem GradedLe.refl (X : Finset ι × ℕ) : GradedLe X X :=
  ⟨Finset.Subset.refl _, le_rfl⟩

theorem GradedLe.trans {X Y Z : Finset ι × ℕ} (hXY : GradedLe X Y) (hYZ : GradedLe Y Z) :
    GradedLe X Z :=
  ⟨hXY.1.trans hYZ.1, hXY.2.trans hYZ.2⟩

variable [DecidableEq ι]

/-- A **cell scheme** on the finite set `A` (Knight's "domain" of a type, Defs. 2.4.*/2.5.*):
a support plan `plan` on `A` and `card` cells, the `d`-th cell having graded index
`cell d = (scope, grade)` in the graded plan `P̂`.  The cells are indexed by `Fin card`, so
schemes with the same `plan`, `card` and `cell` are definitionally equal. -/
structure CellScheme (A : Finset ι) where
  /-- The support plan of the scheme. -/
  plan : Finset (Finset ι)
  /-- `plan` is a support plan on `A`. -/
  isPlan : Plan.IsPlan A plan
  /-- The number of cells. -/
  card : ℕ
  /-- The graded index (scope, grade) of each cell. -/
  cell : Fin card → (Finset ι × ℕ)
  /-- Every cell's graded index lies in the graded plan `P̂`. -/
  cell_mem : ∀ d : Fin card, cell d ∈ Plan.gradedPlan plan

/-- The cells of a scheme `D`: the canonical index type `Fin D.card`. -/
abbrev Cell {A : Finset ι} (D : CellScheme A) : Type := Fin D.card

namespace CellScheme

variable {A : Finset ι} (D : CellScheme A)

/-- The **scope** of a cell: the visible face it sees. -/
def scope (d : Cell D) : Finset ι := (D.cell d).1

/-- The **grade** of a cell (Knight's "arity" of the cell): its graded index `j`. -/
def grade (d : Cell D) : ℕ := (D.cell d).2

@[simp] theorem cell_eq (d : Cell D) : D.cell d = (D.scope d, D.grade d) := rfl

/-- The scope of a cell is a visible face of the plan. -/
theorem scope_mem_plan (d : Cell D) : D.scope d ∈ D.plan :=
  (Plan.mem_gradedPlan.mp (D.cell_mem d)).1

/-- The grade of a cell is positive. -/
theorem grade_pos (d : Cell D) : 0 < D.grade d :=
  (Plan.mem_gradedPlan.mp (D.cell_mem d)).2.1

/-- The grade of a cell is at most the size of its scope. -/
theorem grade_le_card_scope (d : Cell D) : D.grade d ≤ (D.scope d).card :=
  (Plan.mem_gradedPlan.mp (D.cell_mem d)).2.2

/-- The lower set of cells whose graded index lies below `BJ` (Knight-VC's `restrict`;
Def. 2.5.2 style).  This is a lower set in the graded preorder `GradedLe`, not a face
restriction of the scheme.  The semantic row of a cell `Sig` lives on `D.below (D.cell Sig)`. -/
def below (BJ : Finset ι × ℕ) : Type :=
  { d : Cell D // GradedLe (D.cell d) BJ }

/-- `D.below BJ` is finite: a subtype of the finite index type `Cell D`.  (Stated explicitly
because `below` is not reducible.) -/
instance finite_below (BJ : Finset ι × ℕ) : Finite (D.below BJ) := by
  unfold below
  exact Subtype.finite

/-- The cell schemes over `Fin n` form a countable type: all data fields are `Finset`/`ℕ`
data (`isPlan` and `cell_mem` are proofs), so the scheme injects into
`Finset (Finset (Fin n)) × Σ c, (Fin c → Finset (Fin n) × ℕ)`. -/
instance countable_fin (n : ℕ) :
    Countable (CellScheme (ι := Fin n) (Finset.univ : Finset (Fin n))) := by
  let f : CellScheme (ι := Fin n) (Finset.univ : Finset (Fin n)) →
      Finset (Finset (Fin n)) × (Σ c : ℕ, Fin c → (Finset (Fin n) × ℕ)) :=
    fun d => (d.plan, ⟨d.card, d.cell⟩)
  have hinj : Function.Injective f := by
    rintro ⟨p1, ip1, c1, cl1, cm1⟩ ⟨p2, ip2, c2, cl2, cm2⟩ h
    simp only [f, Prod.mk.injEq, Sigma.mk.injEq] at h
    obtain ⟨hp, hc, hcl⟩ := h
    subst hp; subst hc
    simp only [heq_eq_eq] at hcl
    subst hcl
    rfl
  exact hinj.countable

end CellScheme

/-! ### Countability of bounded labels -/

/-- Ordinals `≤ α` form a countable set when `α.card ≤ ℵ₀`: `Set.Iic α ⊆ Set.Iio (α + 1)` and
`#(Set.Iio (α + 1)) = lift (α + 1).card ≤ ℵ₀` (`Cardinal.mk_Iio_ordinal`). -/
theorem Ordinal.countable_Iic_of_card_le_aleph0 {α : Ordinal.{0}} (hα : α.card ≤ ℵ₀) :
    (Set.Iic α).Countable := by
  rw [← Set.countable_coe_iff, ← Cardinal.mk_le_aleph0_iff]
  have hsucc : (Order.succ α).card ≤ ℵ₀ := by
    rw [Order.succ_eq_add_one, Ordinal.card_add, Ordinal.card_one]
    exact Cardinal.add_le_aleph0.mpr ⟨hα, Cardinal.one_le_aleph0⟩
  calc #(Set.Iic α) ≤ #(Set.Iio (Order.succ α)) :=
        Cardinal.mk_le_mk_of_subset
          (fun β hβ => Set.mem_Iio.mpr (Order.lt_succ_iff.mpr (Set.mem_Iic.mp hβ)))
    _ = Cardinal.lift.{1} (Order.succ α).card := Ordinal.cardinalMk_Iio _
    _ ≤ ℵ₀ := by rw [Cardinal.lift_le_aleph0]; exact hsucc

/-- The labels non-strictly bounded at a countable stage `α` (`x ≤ ofOrd α ∨ x = ⊤`) form a
countable type: they lie in `{⊤, ⊥} ∪ ofOrd '' Set.Iic α`.  (The stage types use the strict
bound, `ExtOrd.countable_bounded_lt` below.) -/
theorem ExtOrd.countable_bounded {α : Ordinal.{0}} (hα : α.card ≤ ℵ₀) :
    Countable {x : ExtOrd // x ≤ ExtOrd.ofOrd α ∨ x = ⊤} := by
  have key : {x : ExtOrd | x ≤ ExtOrd.ofOrd α ∨ x = ⊤}
      ⊆ insert ⊤ (insert ⊥ (ExtOrd.ofOrd '' Set.Iic α)) := by
    rintro x (hle | htop)
    · rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
      · exact Set.mem_insert_of_mem _ (Set.mem_insert _ _)
      · exact Set.mem_insert _ _
      · exact Set.mem_insert_of_mem _
          (Set.mem_insert_of_mem _ ⟨β, ExtOrd.ofOrd_le_ofOrd.mp hle, rfl⟩)
    · exact Set.mem_insert_iff.mpr (Or.inl htop)
  have hc : (insert (⊤ : ExtOrd) (insert ⊥ (ExtOrd.ofOrd '' Set.Iic α))).Countable :=
    (((Ordinal.countable_Iic_of_card_le_aleph0 hα).image _).insert _).insert _
  exact (hc.mono key).to_subtype

/-- The labels **strictly** bounded at a countable stage `α` (`x < ofOrd α ∨ x = ⊤`, the label
bound of a stage-`α` type under the strict convention of #84) form a countable type: they
inject into the non-strictly bounded labels of `ExtOrd.countable_bounded`. -/
theorem ExtOrd.countable_bounded_lt {α : Ordinal.{0}} (hα : α.card ≤ ℵ₀) :
    Countable {x : ExtOrd // x < ExtOrd.ofOrd α ∨ x = ⊤} := by
  have := ExtOrd.countable_bounded hα
  exact Function.Injective.countable
    (f := fun x : {x : ExtOrd // x < ExtOrd.ofOrd α ∨ x = ⊤} =>
      (⟨x.1, x.2.imp le_of_lt id⟩ : {x : ExtOrd // x ≤ ExtOrd.ofOrd α ∨ x = ⊤}))
    fun _ _ h => Subtype.ext (Subtype.mk.inj h)

/-! ### Face restriction of a cell scheme -/

namespace CellScheme

variable {m n : ℕ} (D : CellScheme (ι := Fin n) Finset.univ) (f : Fin m ↪ Fin n)

/-- The cells of `D` **visible through** `f`: those whose scope lies in the range of `f`. -/
def visibleCells : Finset (Cell D) :=
  Finset.univ.filter (fun d => D.scope d ⊆ Finset.univ.image f)

theorem mem_visibleCells {d : Cell D} :
    d ∈ D.visibleCells f ↔ D.scope d ⊆ Finset.univ.image f := by
  simp [visibleCells]

/-- The graded index of a cell of `D` pulled back along `f`: the preimage of its scope under
`f`, with the same grade. -/
def pullCell (d : Cell D) : Finset (Fin m) × ℕ :=
  (Finset.univ.filter (fun i => f i ∈ D.scope d), D.grade d)

/-- The pulled-back graded index depends only on the graded index of the cell. -/
theorem pullCell_congr {a b : Cell D} (h : D.cell a = D.cell b) :
    D.pullCell f a = D.pullCell f b := by
  have hs : D.scope a = D.scope b := congrArg Prod.fst h
  have hg : D.grade a = D.grade b := congrArg Prod.snd h
  unfold pullCell
  rw [hs, hg]

/-- The pulled-back scope maps back onto the original scope when the latter is visible. -/
theorem image_pullCell_fst {d : Cell D} (hd : D.scope d ⊆ Finset.univ.image f) :
    (D.pullCell f d).1.image f = D.scope d := by
  ext x
  simp only [pullCell, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
  refine ⟨fun ⟨i, hi, hix⟩ => hix ▸ hi, fun hx => ?_⟩
  obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp (hd hx)
  exact ⟨i, hx, rfl⟩

theorem card_pullCell_fst {d : Cell D} (hd : D.scope d ⊆ Finset.univ.image f) :
    (D.pullCell f d).1.card = (D.scope d).card := by
  rw [← Finset.card_image_of_injective _ f.injective, image_pullCell_fst D f hd]

/-- The graded preorder is reflected by pulling back visible cells. -/
theorem gradedLe_pullCell_iff {a b : Cell D} (ha : D.scope a ⊆ Finset.univ.image f) :
    GradedLe (D.pullCell f a) (D.pullCell f b) ↔ GradedLe (D.cell a) (D.cell b) := by
  simp only [GradedLe, pullCell, cell_eq]
  refine and_congr_left' ⟨fun h x hx => ?_, fun h i hi => ?_⟩
  · obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp (ha hx)
    exact (Finset.mem_filter.mp (h (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hx⟩))).2
  · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, h (Finset.mem_filter.mp hi).2⟩

/-- The **face restriction** of a cell scheme along `f : Fin m ↪ Fin n` whose range is a
visible face (Knight, Def. 3.1.5; the scheme part of Knight-VC `typeMap`): the pullback plan
`{C ⊆ Fin m | f[C] ∈ D.plan}`, and the cells of `D` visible through `f`, pulled back along `f`
and enumerated in increasing order. -/
noncomputable def restrictFace (hr : Finset.univ.image f ∈ D.plan) :
    CellScheme (ι := Fin m) Finset.univ where
  plan := (Finset.univ : Finset (Fin m)).powerset.filter (fun C => C.image f ∈ D.plan)
  isPlan := Plan.pullback_isPlan_fin f D.isPlan hr
  card := (D.visibleCells f).card
  cell i := D.pullCell f ((D.visibleCells f).orderEmbOfFin rfl i)
  cell_mem i := by
    have hvis := (D.mem_visibleCells f).mp ((D.visibleCells f).orderEmbOfFin_mem rfl i)
    refine Plan.mem_gradedPlan.mpr ⟨?_, D.grade_pos _, ?_⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (Finset.subset_univ _),
        by rw [image_pullCell_fst D f hvis]; exact D.scope_mem_plan _⟩
    · rw [card_pullCell_fst D f hvis]; exact D.grade_le_card_scope _

variable (hr : Finset.univ.image f ∈ D.plan)

theorem restrictFace_plan :
    (D.restrictFace f hr).plan =
      (Finset.univ : Finset (Fin m)).powerset.filter (fun C => C.image f ∈ D.plan) := rfl

/-- The plan of the restriction is the (defined) pullback plan. -/
theorem pullbackPlan_eq_restrictFace_plan :
    Plan.pullbackPlan f D.plan = some (D.restrictFace f hr).plan :=
  Plan.pullbackPlan_eq_some f hr

/-- Membership in the restricted plan: a face of `Fin m` is visible iff its image is. -/
theorem mem_restrictFace_plan {C : Finset (Fin m)} :
    C ∈ (D.restrictFace f hr).plan ↔ C.image f ∈ D.plan := by
  simp [restrictFace_plan]

theorem card_restrictFace : (D.restrictFace f hr).card = (D.visibleCells f).card := rfl

namespace restrictFace

/-- The cell map of a face restriction: the `i`-th cell of `D.restrictFace f hr` is the `i`-th
visible cell of `D` in increasing order (Knight-VC: `canonEquivFin` of the visible subtype). -/
noncomputable def toCell : Cell (D.restrictFace f hr) ↪o Cell D :=
  (D.visibleCells f).orderEmbOfFin (D.card_restrictFace f hr).symm

theorem scope_toCell_subset (i : Cell (D.restrictFace f hr)) :
    D.scope (toCell D f hr i) ⊆ Finset.univ.image f :=
  (D.mem_visibleCells f).mp ((D.visibleCells f).orderEmbOfFin_mem _ i)

theorem toCell_strictMono : StrictMono (toCell D f hr) := (toCell D f hr).strictMono

theorem toCell_injective : Function.Injective (toCell D f hr) := (toCell D f hr).injective

/-- Every visible cell of `D` is hit by the cell map. -/
theorem exists_toCell_eq {d : Cell D} (hd : D.scope d ⊆ Finset.univ.image f) :
    ∃ i, toCell D f hr i = d := by
  have hmem : d ∈ Set.range (toCell D f hr) := by
    rw [toCell, Finset.range_orderEmbOfFin]; exact (D.mem_visibleCells f).mpr hd
  exact hmem

theorem cell_eq (i : Cell (D.restrictFace f hr)) :
    (D.restrictFace f hr).cell i = D.pullCell f (toCell D f hr i) := rfl

@[simp] theorem scope_restrictFace (i : Cell (D.restrictFace f hr)) :
    (D.restrictFace f hr).scope i =
      Finset.univ.filter (fun j => f j ∈ D.scope (toCell D f hr i)) := rfl

@[simp] theorem grade_restrictFace (i : Cell (D.restrictFace f hr)) :
    (D.restrictFace f hr).grade i = D.grade (toCell D f hr i) := rfl

/-- The image under `f` of a restricted scope is the original scope. -/
theorem image_scope_restrictFace (i : Cell (D.restrictFace f hr)) :
    ((D.restrictFace f hr).scope i).image f = D.scope (toCell D f hr i) :=
  image_pullCell_fst D f (scope_toCell_subset D f hr i)

/-- The graded preorder of the restriction is the graded preorder of `D` on the visible
cells. -/
theorem gradedLe_restrictFace_iff {i j : Cell (D.restrictFace f hr)} :
    GradedLe ((D.restrictFace f hr).cell i) ((D.restrictFace f hr).cell j) ↔
      GradedLe (D.cell (toCell D f hr i)) (D.cell (toCell D f hr j)) :=
  gradedLe_pullCell_iff D f (scope_toCell_subset D f hr i)

/-- Knight-VC `gradedLe_pullback_to_orig`. -/
theorem gradedLe_of_restrictFace {i j : Cell (D.restrictFace f hr)}
    (h : GradedLe ((D.restrictFace f hr).cell i) ((D.restrictFace f hr).cell j)) :
    GradedLe (D.cell (toCell D f hr i)) (D.cell (toCell D f hr j)) :=
  (gradedLe_restrictFace_iff D f hr).mp h

/-- Transport of the lower set below a restricted cell `Sig` into the lower set below
`toCell Sig` in `D` (the index map of the semantic rows). -/
noncomputable def belowMap (Sig : Cell (D.restrictFace f hr)) :
    (D.restrictFace f hr).below ((D.restrictFace f hr).cell Sig) →
      D.below (D.cell (toCell D f hr Sig)) :=
  fun d => ⟨toCell D f hr d.1, gradedLe_of_restrictFace D f hr d.2⟩

@[simp] theorem belowMap_val (Sig : Cell (D.restrictFace f hr))
    (d : (D.restrictFace f hr).below ((D.restrictFace f hr).cell Sig)) :
    (belowMap D f hr Sig d).1 = toCell D f hr d.1 := rfl

/-! The canonical enumeration is determined by its range: any strictly monotone `e : Fin k → Cell D`
whose range is exactly the visible cells is `toCell` up to `Fin.cast`.  This is the one fact
behind the restriction laws. -/

section Emb

variable {k : ℕ} {e : Fin k → Cell D}

theorem visibleCells_eq_image_of_emb (hvis : ∀ c, D.scope (e c) ⊆ Finset.univ.image f)
    (hsurj : ∀ d, D.scope d ⊆ Finset.univ.image f → ∃ c, e c = d) :
    D.visibleCells f = Finset.univ.image e := by
  ext d
  rw [mem_visibleCells, Finset.mem_image]
  exact ⟨fun hd => (hsurj d hd).imp fun c hc => ⟨Finset.mem_univ _, hc⟩,
    fun ⟨c, _, hc⟩ => hc ▸ hvis c⟩

theorem card_restrictFace_of_emb (he : StrictMono e)
    (hvis : ∀ c, D.scope (e c) ⊆ Finset.univ.image f)
    (hsurj : ∀ d, D.scope d ⊆ Finset.univ.image f → ∃ c, e c = d) :
    (D.restrictFace f hr).card = k := by
  rw [card_restrictFace, visibleCells_eq_image_of_emb D f hvis hsurj,
    Finset.card_image_of_injective _ he.injective, Finset.card_univ, Fintype.card_fin]

theorem toCell_cast_eq_of_emb (he : StrictMono e)
    (hvis : ∀ c, D.scope (e c) ⊆ Finset.univ.image f)
    (hk : (D.restrictFace f hr).card = k) (c : Fin k) :
    toCell D f hr (Fin.cast hk.symm c) = e c := by
  have hk' : (D.visibleCells f).card = k := hk
  rw [Finset.orderEmbOfFin_unique hk' (fun c => (D.mem_visibleCells f).mpr (hvis c)) he, toCell,
    Finset.orderEmbOfFin_eq_orderEmbOfFin_iff, Fin.val_cast]

end Emb

end restrictFace

end CellScheme

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.AmalgamatedBoundaryPlan
section _Consolidated_002

/-! # Uniform geometry of a binary support-plan step

Every proper graded pair belongs entirely to one inherited face. The proof
uses the common restriction, not a finite enumeration of scopes or grades.
Every nontrivial support plan admits the input data used here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.AmalgamatedBoundaryPlan

open AmalgamationPlan

variable {ι : Type*} [DecidableEq ι]

structure Step (A : Finset ι) where
  a : ι
  b : ι
  ha : a ∈ A
  hb : b ∈ A
  different : a ≠ b
  left : Finset (Finset ι)
  right : Finset (Finset ι)
  left_plan : Plan.IsPlan (A.erase a) left
  right_plan : Plan.IsPlan (A.erase b) right
  common_left : (A.erase a).erase b ∈ left
  common_right : (A.erase a).erase b ∈ right
  common : Plan.restrictPlan left ((A.erase a).erase b) =
    Plan.restrictPlan right ((A.erase a).erase b)

variable {A : Finset ι} (s : Step A)

def Step.plan : Finset (Finset ι) := s.left ∪ s.right ∪ {A}

theorem isPlan : Plan.IsPlan A s.plan :=
  Plan.IsPlan.step s.ha s.hb s.different s.left_plan s.right_plan
    ⟨s.common_left, s.common_right⟩ s.common rfl

private theorem restrict_union {A B C : Finset ι} {Q R : Finset (Finset ι)}
    (hQ : Plan.IsPlan B Q) (hR : Plan.IsPlan C R) (hne : ¬ A ⊆ B)
    (hcommon : Plan.restrictPlan Q (B ∩ C) = Plan.restrictPlan R (B ∩ C)) :
    Plan.restrictPlan (Q ∪ R ∪ {A}) B = Q := by
  ext S
  simp only [Plan.restrictPlan, Finset.mem_inter, Finset.mem_union,
    Finset.mem_singleton, Finset.mem_powerset]
  constructor
  · rintro ⟨(hS | hS) | rfl, hSB⟩
    · exact hS
    · have hc : S ∈ Plan.restrictPlan R (B ∩ C) :=
        Finset.mem_inter.mpr ⟨hS, Finset.mem_powerset.mpr
          (Finset.subset_inter hSB (hR.subset_of_mem hS))⟩
      rw [← hcommon] at hc
      exact (Finset.mem_inter.mp hc).1
    · exact False.elim (hne hSB)
  · intro hS
    exact ⟨Or.inl (Or.inl hS), hQ.subset_of_mem hS⟩

theorem erased_inter : A.erase s.a ∩ A.erase s.b = (A.erase s.a).erase s.b := by
  ext x
  simp only [Finset.mem_inter, Finset.mem_erase]
  tauto

theorem restrict_left : Plan.restrictPlan s.plan (A.erase s.a) = s.left := by
  apply restrict_union s.left_plan s.right_plan
  · intro h
    exact Finset.notMem_erase s.a A (h s.ha)
  · rw [erased_inter]
    exact s.common

theorem restrict_right : Plan.restrictPlan s.plan (A.erase s.b) = s.right := by
  have h := restrict_union s.right_plan s.left_plan (A := A) (by
    intro h
    exact Finset.notMem_erase s.b A (h s.hb))
  have hc : Plan.restrictPlan s.right (A.erase s.b ∩ A.erase s.a) =
      Plan.restrictPlan s.left (A.erase s.b ∩ A.erase s.a) := by
    rw [Finset.inter_comm, erased_inter]
    exact s.common.symm
  simpa only [Step.plan, Finset.union_comm s.right s.left] using h hc

theorem proper_index_cover {BJ : Finset ι × ℕ}
    (hBJ : BJ ∈ Plan.gradedPlan s.plan) (hB : BJ.1 ≠ A) :
    BJ ∈ Plan.gradedPlan s.left ∨ BJ ∈ Plan.gradedPlan s.right := by
  obtain ⟨hmem, hpos, hcard⟩ := Plan.mem_gradedPlan.mp hBJ
  rcases Finset.mem_union.mp hmem with hmem | hmem
  · rcases Finset.mem_union.mp hmem with hmem | hmem
    · exact Or.inl (Plan.mem_gradedPlan.mpr ⟨hmem, hpos, hcard⟩)
    · exact Or.inr (Plan.mem_gradedPlan.mpr ⟨hmem, hpos, hcard⟩)
  · exact False.elim (hB (Finset.mem_singleton.mp hmem))

/-- A proper target and every graded source below it lie in the same old face. -/
theorem proper_pair_cover {CI BJ : Finset ι × ℕ}
    (hCI : CI ∈ Plan.gradedPlan s.plan) (hBJ : BJ ∈ Plan.gradedPlan s.plan)
    (h : GradedLe CI BJ) (hB : BJ.1 ≠ A) :
    (CI ∈ Plan.gradedPlan s.left ∧ BJ ∈ Plan.gradedPlan s.left) ∨
      (CI ∈ Plan.gradedPlan s.right ∧ BJ ∈ Plan.gradedPlan s.right) := by
  have hC := Plan.mem_gradedPlan.mp hCI
  rcases proper_index_cover s hBJ hB with hl | hr
  · refine Or.inl ⟨Plan.mem_gradedPlan.mpr ⟨?_, hC.2⟩, hl⟩
    have hc : CI.1 ∈ Plan.restrictPlan s.plan (A.erase s.a) :=
      Finset.mem_inter.mpr ⟨hC.1, Finset.mem_powerset.mpr
        (h.1.trans (s.left_plan.subset_of_mem (Plan.mem_gradedPlan.mp hl).1))⟩
    rwa [restrict_left] at hc
  · refine Or.inr ⟨Plan.mem_gradedPlan.mpr ⟨?_, hC.2⟩, hr⟩
    have hc : CI.1 ∈ Plan.restrictPlan s.plan (A.erase s.b) :=
      Finset.mem_inter.mpr ⟨hC.1, Finset.mem_powerset.mpr
        (h.1.trans (s.right_plan.subset_of_mem (Plan.mem_gradedPlan.mp hr).1))⟩
    rwa [restrict_right] at hc

/-- The uniform step data are available for every nontrivial support plan. -/
theorem exists_step {P : Finset (Finset ι)} (hP : Plan.IsPlan A P) (hA : 2 ≤ A.card) :
    ∃ s : Step A, s.plan = P := by
  cases hP with
  | empty => simp at hA
  | singleton x => simp at hA
  | step ha hb hab hQ hR hmem heq hP =>
    exact ⟨⟨_, _, ha, hb, hab, _, _, hQ, hR, hmem.1, hmem.2, heq⟩, hP.symm⟩

end VaughtConjecture.Knight.AmalgamatedBoundaryPlan

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.Transform
section _Consolidated_003

/-! # Knight's transformation calculus on labelled cells

Ported from Knight-VC `KnightVC/Transforms.lean` @ f7c7847d, with Knight-VC's `arity`
renamed `grade` (the grade function `D → ℕ` of a family of cells; see `docs/TERMINOLOGY.md`).

A family of cells `D` with grades `grade : D → ℕ` carries labellings `p : D → ExtOrd`
(Knight, Defs. 2.3.*):

* `IsOrderly grade p` (Def. 2.3.4): every label is self-visible at the grade of its cell,
  `p d = p d ⊔⁺_{grade d} grade d`;
* `IsGradeSuppression grade p q g` (Def. 2.3.5): `q` is `p` capped by an antitone, self-visible
  suppressor `g` evaluated at the grade of each cell;
* `TransformsTo grade p q` (Def. 2.3.9, the directed approximation `p ⇒ q`): there are a
  suppressor `g` and a "shifter" `σ : ExtOrd → ExtOrd` (fixing `⊥`, monotone, and commuting
  with visibility replacement `⊔⁺_k i`, `i ≤ k`, on labels `α` with `σ α ≤ g k`) with
  `q d = min (σ (p d)) (g (grade d))`;
* `Equivalent grade p q` is `p ⇒ q ∧ q ⇒ p` (the two-sided relation, analogous to Def. 2.3.2's
  `⇔_K` for `⇒_K`; the paper does not name it separately).

## Fidelity status

`TransformsTo` is the **faithful** transcription of Def. 2.3.9 (and `Equivalent` its two-sided
form); these are the only relations in the repository (#85).  Knight-VC's relation — the shifter
additionally **inflationary** (`∀ x, x ≤ σ x`) and clause 5 **guarded** by `g k ≠ ⊤` — was kept
here transitionally (as `LegacyTransformsTo`) while faithful closure under vertical reduction was
blocked, because the stage-type instance then truncated labels *and* rows and the transport
needed inflationarity (`truncExt_comp_infl`); it was **retired** (#88 (2/2), #89) once the
faithful closure with the semantics fixed landed (`TransformsTo.truncExt_target`).  The paper
argues Lemma 3.1.3 through transitivity of `⇒` (Lemma 2.3.14), whose printed composite witness
`(min (h, τ ∘ g), τ ∘ σ)` is refuted at the equality orbit (Knight-VC
`docs/paper/formalization-discrepancies.md`, Section 2.3 / item 5); the reduction half of
Lemma 3.1.3 with the rows kept is nevertheless available, by a direct witness and without
transitivity (`TransformsTo.truncExt_target`, #89; see its docstring).

Facts.  `TransformsTo` is reflexive (`TransformsTo.refl`, witnesses `σ = id`, `g = ⊤`),
pulls back along any reindexing of the cells (`TransformsTo.reindex`), every labelling
transforms to its truncation at a limit stage (`TransformsTo.truncExt_self`, witnesses
`σ = truncExt α`, `g = ⊤`, by `truncExt_evr_comm`), and `⇒` is closed under strict truncation
of the target at a limit stage, source fixed (`TransformsTo.truncExt_target`, witnesses
`truncExt α ∘ g`, `truncExt α ∘ σ`). General existential transitivity is false:
`SharpWitnessCompositionControls.not_transitive` proves a counterexample. Restricted
post-composition remains available in `RestrictedComposition.lean`; the counterexample
does not invalidate those guarded statements.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

namespace Transform

open Value ExtOrd

section

variable {D : Type*} (grade : D → ℕ)

/-- Orderliness (Knight, Def. 2.3.4): each label of `p` is self-visible at the grade of its
cell, `p d = extVisibilityReplace (p d) (grade d) (grade d)`. -/
def IsOrderly (p : D → ExtOrd) : Prop :=
  ∀ d : D, p d = extVisibilityReplace (p d) (grade d) (grade d)

/-- Grade suppression (Knight, Def. 2.3.5): `q d = min (p d) (g (grade d))` for an antitone,
self-visible suppressor `g : ℕ → ExtOrd` (`g n` is self-visible at threshold `n`). -/
def IsGradeSuppression (p q : D → ExtOrd) (g : ℕ → ExtOrd) : Prop :=
  (∀ n m : ℕ, n < m → g m ≤ g n) ∧
  (∀ n : ℕ, g n = extVisibilityReplace (g n) n n) ∧
  (∀ d : D, q d = min (p d) (g (grade d)))

/-- The transformation relation `p ⇒ q` (Knight, Def. 2.3.9, verbatim): there are a
suppressor `g : ℕ → ExtOrd` and a shifter `σ : ExtOrd → ExtOrd` with

1. `g` antitone: `n < m → g m ≤ g n`;
2. `g` self-visible: `g n = g n ⊔⁺_n n`;
3. `σ ⊥ = ⊥`;
4. `σ` monotone;
5. for all `α` and `k` with `σ α ≤ g k` and all `i ≤ k`, `σ (α ⊔⁺_k i) = σ α ⊔⁺_k i`;

such that `q d = min (σ (p d)) (g (grade d))` for every cell `d`.  (No inflationarity of `σ`
and no guard on clause 5, unlike Knight-VC's relation; see the module docstring.) -/
def TransformsTo (p q : D → ExtOrd) : Prop :=
  ∃ (g : ℕ → ExtOrd) (σ : ExtOrd → ExtOrd),
    (∀ n m : ℕ, n < m → g m ≤ g n) ∧
    (∀ n : ℕ, g n = extVisibilityReplace (g n) n n) ∧
    (σ (⊥ : ExtOrd) = ⊥) ∧
    Monotone σ ∧
    (∀ (α : ExtOrd) (k : ℕ),
        σ α ≤ g k →
        ∀ i : ℕ, i ≤ k →
          σ (extVisibilityReplace α k i) = extVisibilityReplace (σ α) k i) ∧
    (∀ d : D, q d = min (σ (p d)) (g (grade d)))

/-- Two-sided transformation `p ⇔ q`: `p ⇒ q` and `q ⇒ p` (analogous to Def. 2.3.2's `⇔_K`). -/
def Equivalent (p q : D → ExtOrd) : Prop :=
  TransformsTo grade p q ∧ TransformsTo grade q p

end

variable {D : Type*} {grade : D → ℕ}

/-! ### The faithful relation -/

/-- Reflexivity: every labelling transforms to itself, with witnesses `σ = id` and `g = ⊤`
(clause 5 holds for `id` trivially). -/
theorem TransformsTo.refl (p : D → ExtOrd) : TransformsTo grade p p :=
  ⟨fun _ => ⊤, id,
    fun _ _ _ => le_refl ⊤,
    fun _ => rfl,
    rfl,
    monotone_id,
    fun _ _ _ _ _ => rfl,
    fun d => (min_top_right (p d)).symm⟩

/-- Reindexing: a transformation on cells `D` pulls back along any map `φ : D' → D` of cell
families (same witnesses `g`, `σ`; used to transport locality along face restriction). -/
theorem TransformsTo.reindex {D' : Type*} {p q : D → ExtOrd} (h : TransformsTo grade p q)
    (φ : D' → D) : TransformsTo (grade ∘ φ) (p ∘ φ) (q ∘ φ) := by
  obtain ⟨g, σ, hg_dec, hg_vis, hσ_bot, hσ_mono, hσ_vis, hσ_eq⟩ := h
  exact ⟨g, σ, hg_dec, hg_vis, hσ_bot, hσ_mono, hσ_vis, fun d => hσ_eq (φ d)⟩

/-- Every labelling transforms to its vertical truncation at a limit stage `α`:
`p ⇒ truncExt α ∘ p`, with witnesses `σ = truncExt α` and `g = ⊤` (clause 5 is
`truncExt_evr_comm`).  This is the reduction map as a transformation; the paper combines it
with transitivity (Lemma 2.3.14) to keep the rows under reduction (Lemma 3.1.3). -/
theorem TransformsTo.truncExt_self {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    (p : D → ExtOrd) : TransformsTo grade p (truncExt α ∘ p) :=
  ⟨fun _ => ⊤, truncExt α,
    fun _ _ _ => le_refl ⊤,
    fun _ => rfl,
    rfl,
    truncExt_mono α,
    fun x k _ i _ => truncExt_evr_comm hα x k i,
    fun _ => (min_top_right _).symm⟩

/-- **Faithful closure under strict truncation of the target, source fixed** (the reduction
half of Lemma 3.1.3, proved directly at a limit stage `α`, without transitivity): if `p ⇒ q`
then `p ⇒ truncExt α ∘ q`, with the truncated witnesses `(truncExt α ∘ g, truncExt α ∘ σ)`.

Clause 5 for the truncated witnesses, given `truncExt α (σ x) ≤ truncExt α (g k)` and `i ≤ k`:
the right-hand side is `truncExt α (evr (σ x) k i)` (`truncExt_evr_comm`).  If `σ x ≤ g k`
the original clause applies.  Otherwise `g k < σ x`, so the two truncations coincide and are
`⊤` (if they were `< ofOrd α` both labels would be fixed and equal), i.e. `ofOrd α ≤ g k` and
`ofOrd α ≤ σ x`.  The right-hand side is then `⊤` (`extVisReplace_ge_of_ge_limit`), and the
left-hand side is `⊤` once `ofOrd α ≤ σ (evr x k i)`: clear if `evr x k i ≥ x` (monotonicity
of `σ`; this covers `x = ⊤`, the untriggered case `k ≤ finitePart ξ`, and `i ≥ finitePart ξ`),
and otherwise `x = ofOrd ξ` with `i < finitePart ξ =: m < k`, `y := evr x k i =
ofOrd (limitPart ξ + i)` satisfies `evr y k m = x`; if `σ y < ofOrd α ≤ g k`, the original
clause at `y` gives `σ x = evr (σ y) k m < ofOrd α` (`extVisReplace_lt_of_lt_limit`), a
contradiction.  This is exactly the case Knight-VC's guard `g k ≠ ⊤` excludes (there
`truncExt α (g k) = ⊤` makes the clause vacuous), which is why the route needed the faithful
relation. -/
theorem TransformsTo.truncExt_target {α : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {p q : D → ExtOrd} (h : TransformsTo grade p q) :
    TransformsTo grade p (truncExt α ∘ q) := by
  obtain ⟨g, σ, hg_dec, hg_vis, hσ_bot, hσ_mono, hσ_vis, hσ_eq⟩ := h
  refine ⟨truncExt α ∘ g, truncExt α ∘ σ,
    fun n m h => truncExt_mono α (hg_dec n m h),
    fun k => (truncExt_preserves_selfVis α _ _ (hg_vis k).symm).symm,
    by rw [Function.comp_apply, hσ_bot]; rfl,
    fun x y hxy => truncExt_mono α (hσ_mono hxy),
    ?_,
    fun d => by simp only [Function.comp_apply]; rw [hσ_eq d, truncExt_min]⟩
  intro x k hle i hi
  simp only [Function.comp_apply] at hle ⊢
  rw [← truncExt_evr_comm hα (σ x) k i]
  by_cases hxk : σ x ≤ g k
  · -- the original clause applies
    rw [hσ_vis x k hxk i hi]
  -- `g k < σ x`: both truncations are `⊤`
  have hlt : g k < σ x := not_le.mp hxk
  have htop : truncExt α (g k) = ⊤ := by
    have heq : truncExt α (g k) = truncExt α (σ x) :=
      le_antisymm (truncExt_mono α hlt.le) hle
    rcases truncExt_bound α (g k) with hb | hb
    · exfalso
      have hgk : truncExt α (g k) = g k :=
        truncExt_id_of_lt ((truncExt_le_self α (g k)).trans_lt hb)
      have hσx : truncExt α (σ x) = σ x :=
        truncExt_id_of_lt ((truncExt_le_self α (σ x)).trans_lt (heq ▸ hb))
      exact hlt.ne (by rw [← hgk, heq, hσx])
    · exact hb
  have hαg : ofOrd α ≤ g k := truncExt_eq_top_iff.mp htop
  have hασ : ofOrd α ≤ σ x := hαg.trans hlt.le
  rw [truncExt_eq_top_of_ge (extVisReplace_ge_of_ge_limit hα hασ k i)]
  apply truncExt_eq_top_of_ge
  -- it remains to see `ofOrd α ≤ σ (evr x k i)`
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · exact absurd (hσ_bot ▸ hlt) (not_lt_bot)
  · simpa [extVisibilityReplace_top] using hασ
  rw [extVisibilityReplace_ofOrd]
  unfold visibilityReplace
  split_ifs with hfp
  · unfold ordinalReplace
    rcases le_or_gt (finitePart ξ) i with hmi | him
    · -- `i ≥ finitePart ξ`: the replaced label dominates `x`
      have hxy : ofOrd ξ ≤ ofOrd (limitPart ξ + i) := by
        rw [ofOrd_le_ofOrd]
        calc ξ = limitPart ξ + (finitePart ξ : Ordinal) := (decomposition ξ).symm
          _ ≤ limitPart ξ + (i : Ordinal) :=
              add_le_add_right (Nat.cast_le.mpr hmi : (finitePart ξ : Ordinal) ≤ i) _
      exact hασ.trans (hσ_mono hxy)
    · -- `i < finitePart ξ < k`: replacing back at `finitePart ξ` recovers `x`
      by_contra hcon
      have hσy_lt : σ (ofOrd (limitPart ξ + i)) < ofOrd α := not_le.mp hcon
      have hback : extVisibilityReplace (ofOrd (limitPart ξ + i)) k (finitePart ξ) = ofOrd ξ := by
        rw [extVisibilityReplace_ofOrd, visibilityReplace,
          ite_eq_left (by rw [finitePart_limitPart_add_nat]; exact him.trans hfp),
          ordinalReplace, limitPart_limitPart_add_nat, decomposition]
      have hclause := hσ_vis (ofOrd (limitPart ξ + i)) k (hσy_lt.le.trans hαg)
        (finitePart ξ) hfp.le
      rw [hback] at hclause
      exact absurd (hclause ▸ hασ)
        (not_le.mpr (extVisReplace_lt_of_lt_limit hα hσy_lt k (finitePart ξ)))
  · exact hασ

/-- `Equivalent` is reflexive. -/
theorem Equivalent.refl (p : D → ExtOrd) : Equivalent grade p p :=
  ⟨TransformsTo.refl p, TransformsTo.refl p⟩

/-- Every labelling transforms to the constantly-`−∞` labelling (witnesses `σ ≡ ⊥`, `g ≡ ⊤`;
clause 5 is `⊥ = ⊥`). -/
theorem TransformsTo.to_bot {X : Type*} {grade : X → ℕ} (p : X → ExtOrd) :
    TransformsTo grade p (fun _ => ⊥) :=
  ⟨fun _ => ⊤, fun _ => ⊥,
    fun _ _ _ => le_refl ⊤,
    fun _ => rfl,
    rfl,
    monotone_const,
    fun _ _ _ _ _ => (extVisibilityReplace_bot _ _).symm,
    fun _ => (min_eq_left bot_le).symm⟩

end Transform

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.Semantics
section _Consolidated_004

/-! # Knight's semantic rows, respect of semantics, and consistent semantics

Ported from Knight-VC `KnightVC/Semantics.lean` @ f7c7847d (`Sem.Semantics`,
`Sem.Semantics.ext`, `Sem.RespectsSemantics`), over the cell schemes of `Knight.Cell`
(Knight-VC's `Domain`, here `CellScheme`; `arity` is `grade`), and extended by the clauses of
Knight's Defs. 2.5.4 and 2.5.12 that Knight-VC left out.

A **semantics** on a cell scheme `D` (Knight, Def. 2.5.3, lightweight version) assigns to each
cell `Sig` its **semantic row** `E Sig`: a labelling of the lower set `D.below (D.cell Sig)` of
cells below `Sig` in the graded preorder, orderly at the grades of those cells.  Knight calls
`Sig` the controlling cell and the row `E(Σ)` its local entailment profile.

A labelling `p : Cell D → ExtOrd` **respects** a semantics `sem` (Def. 2.5.4) when

* `p` is orderly (Def. 2.5.4 presupposes it);
* **locality** (clause 1): for every cell `Sig`, the semantic row `sem.E Sig` transforms
  (`Transform.TransformsTo`, Def. 2.3.9) to the labelling `d ↦ min (p d) (p Sig)` of the cells
  below `Sig` — Knight's `E(Σ) ⇒ (p ↾ D⟨B,j⟩) ∧ p(Σ)`, with `∧ γ` the pointwise cap at `γ`
  and the grade function the restriction of `D.grade`;
* **availability** (clause 2): if `C ⊆ B`, `Σ ∈ D^{C,i}` and `D^{B,i} ≠ ∅`, there is
  `Ξ ∈ D^{B,i}` with `p Ξ ≥ p Σ`.  Encoded with a witness of non-emptiness: for cells
  `Sig Xi₀` with `D.scope Sig ⊆ D.scope Xi₀` and `D.grade Sig = D.grade Xi₀` (so `Xi₀` shows
  `D^{scope Xi₀, grade Sig} ≠ ∅`), there is a cell `Xi` with `D.cell Xi = D.cell Xi₀` and
  `p Sig ≤ p Xi`.

A semantics is **consistent** (Def. 2.5.12, `Semantics.IsConsistent`) when every row `E Σ`,
as a labelling of `D⟨B,j⟩ = D.below (D.cell Σ)`, respects the restricted semantics `E⟨B,j⟩`
of `D⟨B,j⟩`.  The restricted scheme has cells `D.below BJ` and, for each such cell `Sig'`, the
row `E Sig'` on `D⟨B,j⟩⟨Sig'⟩ = D.below (D.cell Sig')` (a subset of `D.below BJ` by
`GradedLe.trans`); respect of it by a labelling of `D.below BJ` is spelled out as
`RespectsSemanticsBelow sem BJ r` (the same three clauses, read on the lower set), so that
`IsConsistent` is literally "every row respects the restricted semantics".

## Fidelity status

`RespectsSemantics` (all clauses of Def. 2.5.4, with the faithful `TransformsTo`) and
`Semantics.IsConsistent` (Def. 2.5.12) are the notions in use (#85); Knight-VC's predicate
(orderliness and locality only, with Knight-VC's guarded, inflationary relation) was kept here
transitionally (as `LegacyRespectsSemantics`) and **retired** with #88 (2/2)/#89: the stage types
(`Knight.Type`) carry the faithful `RespectsSemantics` of the associated semantics
(`Knight.SemScheme`), and vertical reduction transports it **with the semantics fixed**
(`RespectsSemantics.truncate`, at a limit stage, via `TransformsTo.truncExt_target`), which is
the paper's reading of Lemma 3.1.3 (rows kept).  No lemmas about `IsConsistent` are proved yet.

**Transport along face restriction** (`CellScheme.restrictFace`, the scheme part of Knight-VC's
`typeMap`): the rows of `D` restrict to rows of `D.restrictFace f hr` by reading each row at the
underlying visible cell (`Semantics.restrictFace`, via `restrictFace.belowMap`), and respect of
semantics transports to the restricted labelling `p ∘ toCell` (`RespectsSemantics.restrictFace`,
used by `Knight.Type.typeMap`; locality by `TransformsTo.reindex`, availability by lifting the
witness along `toCell`).  `Semantics.E_congr` is the congruence lemma for rows at
propositionally equal indices (Knight-VC `sem_E_congr`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}

/-- A semantics on a cell scheme `D` (Knight, Def. 2.5.3, lightweight version): for each cell
`Sig`, the **semantic row** `E Sig` is a labelling of the cells below `Sig`, orderly at their
grades. -/
structure Semantics (D : CellScheme A) where
  /-- The semantic row of each cell, a labelling of the cells below it. -/
  E : (Sig : Cell D) → (D.below (D.cell Sig) → ExtOrd)
  /-- Each semantic row is orderly at the grades of its cells. -/
  orderly : ∀ Sig : Cell D,
    IsOrderly (fun d : D.below (D.cell Sig) => D.grade d.1) (E Sig)

variable {D : CellScheme A}

/-- Extensionality: two semantics on the same scheme are equal when their rows agree
(`orderly` is a proof). -/
@[ext]
theorem Semantics.ext {s₁ s₂ : Semantics D} (h_E : s₁.E = s₂.E) : s₁ = s₂ := by
  obtain ⟨E₁, _⟩ := s₁
  obtain ⟨E₂, _⟩ := s₂
  subst h_E; rfl

/-- A labelling `p` of the cells **respects** the semantics `sem` (Knight, Def. 2.5.4, all
clauses): `p` is orderly; **locality** — for every cell `Sig` the semantic row `sem.E Sig`
transforms (Def. 2.3.9) to the labelling `d ↦ min (p d) (p Sig)` of the cells below `Sig`;
**availability** — whenever `Sig` and `Xi₀` are cells with `D.scope Sig ⊆ D.scope Xi₀` and the
same grade (so `Xi₀` witnesses that `D^{scope Xi₀, grade Sig}` is non-empty), some cell `Xi`
with the graded index of `Xi₀` has `p Sig ≤ p Xi`. -/
structure RespectsSemantics (sem : Semantics D) (p : Cell D → ExtOrd) : Prop where
  /-- `p` is orderly on the whole scheme. -/
  orderly : IsOrderly D.grade p
  /-- Locality (Def. 2.5.4(1)): each semantic row transforms to `p` below `Sig`, capped by
  `p Sig`. -/
  locality :
    ∀ Sig : Cell D,
      TransformsTo (fun d : D.below (D.cell Sig) => D.grade d.1)
        (sem.E Sig)
        (fun d => min (p d.1) (p Sig))
  /-- Availability (Def. 2.5.4(2)): a label at scope `C` and grade `i` is dominated by a label
  at every larger scope `B ⊇ C` (in the plan) at which grade `i` occurs. -/
  availability :
    ∀ Sig Xi₀ : Cell D, D.scope Sig ⊆ D.scope Xi₀ → D.grade Sig = D.grade Xi₀ →
      ∃ Xi : Cell D, D.cell Xi = D.cell Xi₀ ∧ p Sig ≤ p Xi

/-- The identically bottom labelling respects every semantics. -/
theorem RespectsSemantics.bot {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    (sem : Semantics D) : RespectsSemantics sem (fun _ => ⊥) where
  orderly _ := (Value.extVisibilityReplace_bot _ _).symm
  locality c := TransformsTo.to_bot (sem.E c)
  availability _ Xi₀ _ _ := ⟨Xi₀, rfl, le_rfl⟩

/-! ### Restricted semantics and consistent semantics -/

/-- The row of `sem` at a cell `Sig` of the lower set `D.below BJ` has domain
`D.below (D.cell Sig)`, which embeds in `D.below BJ` (`GradedLe.trans`): this is the
restricted scheme's own "below" of `Sig`, `D⟨B,j⟩⟨Sig⟩ = D⟨Sig⟩`. -/
def CellScheme.below.incl {BJ : Finset ι × ℕ} (Sig : D.below BJ)
    (d : D.below (D.cell Sig.1)) : D.below BJ :=
  ⟨d.1, d.2.trans Sig.2⟩

/-- A labelling `r` of the lower set `D.below BJ` respects the **restricted semantics**
`E⟨B,j⟩` of `D⟨B,j⟩` (Knight, Def. 2.5.4 applied to the restricted scheme `D⟨B,j⟩`, whose
cells are `D.below BJ` and whose rows are the rows of `sem` at those cells): `r` is orderly
at the grades; locality — for each `Sig` below `BJ`, the row `sem.E Sig` transforms to
`d ↦ min (r d) (r Sig)` on `D.below (D.cell Sig)`; availability within `D.below BJ`. -/
structure RespectsSemanticsBelow (sem : Semantics D) (BJ : Finset ι × ℕ)
    (r : D.below BJ → ExtOrd) : Prop where
  /-- `r` is orderly on the lower set. -/
  orderly : IsOrderly (fun d : D.below BJ => D.grade d.1) r
  /-- Locality in the restricted scheme. -/
  locality :
    ∀ Sig : D.below BJ,
      TransformsTo (fun d : D.below (D.cell Sig.1) => D.grade d.1)
        (sem.E Sig.1)
        (fun d => min (r (CellScheme.below.incl Sig d)) (r Sig))
  /-- Availability in the restricted scheme. -/
  availability :
    ∀ Sig Xi₀ : D.below BJ, D.scope Sig.1 ⊆ D.scope Xi₀.1 → D.grade Sig.1 = D.grade Xi₀.1 →
      ∃ Xi : D.below BJ, D.cell Xi.1 = D.cell Xi₀.1 ∧ r Sig ≤ r Xi

/-- A labelling respecting the semantics of the whole scheme (Def. 2.5.4) respects the
restricted semantics `E⟨B,j⟩` on every lower set (the converse of
`RespectsSemanticsBelow.toRespects`, with no hypothesis on `BJ`): locality and orderliness
are read off the underlying cells, and the availability witness — which has the graded index of
`Xi₀` — lies in the lower set. -/
theorem RespectsSemantics.toBelow {sem : Semantics D} {p : Cell D → ExtOrd}
    (h : RespectsSemantics sem p) (BJ : Finset ι × ℕ) :
    RespectsSemanticsBelow sem BJ (fun d => p d.1) where
  orderly d := h.orderly d.1
  locality Sig := h.locality Sig.1
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hc, hle⟩ := h.availability Sig.1 Xi₀.1 hs hg
    exact ⟨⟨Xi, hc ▸ Xi₀.2⟩, hc, hle⟩

/-- A labelling of a lower set containing every cell respects the semantics (Def. 2.5.4) as a
labelling of the whole scheme when it respects the restricted semantics `E⟨B,j⟩`
(`RespectsSemanticsBelow`).  This is the case `D⟨A,|A|⟩ = D` used by Prop. 4.3.24. -/
theorem RespectsSemanticsBelow.toRespects {sem : Semantics D} {BJ : Finset ι × ℕ}
    {r : D.below BJ → ExtOrd} (h : RespectsSemanticsBelow sem BJ r)
    (hall : ∀ d : Cell D, GradedLe (D.cell d) BJ) :
    RespectsSemantics sem (fun d => r ⟨d, hall d⟩) where
  orderly d := h.orderly ⟨d, hall d⟩
  locality Sig := h.locality ⟨Sig, hall Sig⟩
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hc, hle⟩ := h.availability ⟨Sig, hall Sig⟩ ⟨Xi₀, hall Xi₀⟩ hs hg
    exact ⟨Xi.1, hc, hle⟩

/-- The all-bottom labelling is lawful on every lower set of any semantics. -/
theorem RespectsSemanticsBelow.bot (sem : Semantics D) (BJ : Finset ι × ℕ) :
    RespectsSemanticsBelow sem BJ (fun _ => ⊥) :=
  (RespectsSemantics.bot sem).toBelow BJ

/-- A bottom diagonal forces a bottom label, regardless of the other rows. -/
theorem RespectsSemanticsBelow.eq_bot_of_diagonal {sem : Semantics D} {BJ : Finset ι × ℕ}
    {r : D.below BJ → ExtOrd} (h : RespectsSemanticsBelow sem BJ r) (c : D.below BJ)
    (hc : sem.E c.1 ⟨c.1, GradedLe.refl _⟩ = ⊥) : r c = ⊥ := by
  obtain ⟨g, σ, _, _, hbot, _, _, heq⟩ := h.locality c
  have hread := heq ⟨c.1, GradedLe.refl _⟩
  change min (r c) (r c) = min (σ (sem.E c.1 ⟨c.1, GradedLe.refl _⟩)) _ at hread
  simpa only [min_self, hc, hbot, min_eq_left bot_le] using hread

/-- The whole-scheme form of bottom-diagonal rigidity. -/
theorem RespectsSemantics.eq_bot_of_diagonal {sem : Semantics D} {p : Cell D → ExtOrd}
    (h : RespectsSemantics sem p) (c : Cell D)
    (hc : sem.E c ⟨c, GradedLe.refl _⟩ = ⊥) : p c = ⊥ :=
  (h.toBelow (D.cell c)).eq_bot_of_diagonal ⟨c, GradedLe.refl _⟩ hc

/-- A semantics is **consistent** (Knight, Def. 2.5.12): for every cell `Sig` with graded
index `(B, j)`, the row `E Sig`, a labelling of `D⟨B,j⟩ = D.below (D.cell Sig)`, respects the
restricted semantics `E⟨B,j⟩` (`RespectsSemanticsBelow`).  (Orderliness of the row is already
`sem.orderly Sig`.) -/
def Semantics.IsConsistent (sem : Semantics D) : Prop :=
  ∀ Sig : Cell D, RespectsSemanticsBelow sem (D.cell Sig) (sem.E Sig)

/-- Two values of a semantic row at propositionally equal indices are equal (Knight-VC
`sem_E_congr`; the index of `E` is dependent, so this is stated with both equalities). -/
theorem Semantics.E_congr (sem : Semantics D) {a b : Cell D} (hab : a = b) {c d : Cell D}
    {hc : GradedLe (D.cell c) (D.cell a)} {hd : GradedLe (D.cell d) (D.cell b)} (hcd : c = d) :
    sem.E a ⟨c, hc⟩ = sem.E b ⟨d, hd⟩ := by
  subst hab; subst hcd; rfl

/-! ### Transport along vertical truncation (semantics fixed) -/

/-- Faithful respect of semantics is preserved by the strict vertical truncation of the
labelling at a limit stage `α`, **with the semantics fixed** (the reduction half of
Lemma 3.1.3, rows kept as in the paper): if `p` respects `sem` then so does `truncExt α ∘ p`.
Orderliness is `truncExt_preserves_selfVis`; locality is `TransformsTo.truncExt_target`
(the truncated labelling below `Sig` capped at the truncated `p Sig` is the truncation of the
capped labelling, `truncExt_min`); availability is monotonicity of `truncExt α`. -/
theorem RespectsSemantics.truncate {sem : Semantics D} {p : Cell D → ExtOrd}
    {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) (h : RespectsSemantics sem p) :
    RespectsSemantics sem (Value.truncExt α ∘ p) where
  orderly d := (Value.truncExt_preserves_selfVis α (p d) (D.grade d) (h.orderly d).symm).symm
  locality Sig := by
    have key := (h.locality Sig).truncExt_target hα
    have heq : Value.truncExt α ∘ (fun d : D.below (D.cell Sig) => min (p d.1) (p Sig)) =
        fun d => min ((Value.truncExt α ∘ p) d.1) ((Value.truncExt α ∘ p) Sig) := by
      funext d
      simp only [Function.comp_apply, Value.truncExt_min]
    rwa [heq] at key
  availability Sig Xi₀ hscope hgrade := by
    obtain ⟨Xi, hcell, hle⟩ := h.availability Sig Xi₀ hscope hgrade
    exact ⟨Xi, hcell, Value.truncExt_mono α hle⟩

/-! ### Transport along face restriction -/

section RestrictFace

open CellScheme.restrictFace (toCell belowMap)

variable {m n : ℕ} {D : CellScheme (ι := Fin n) Finset.univ} {f : Fin m ↪ Fin n}
  {hr : Finset.univ.image f ∈ D.plan}

/-- The rows of `D` restricted to the face `f`: the row of a restricted cell `Sig` is the row
of its underlying cell `toCell Sig`, read at the underlying cells (Knight, Def. 3.1.5; the
row part of Knight-VC `typeMap`). -/
noncomputable def Semantics.restrictFace (sem : Semantics D) (f : Fin m ↪ Fin n)
    (hr : Finset.univ.image f ∈ D.plan) : Semantics (D.restrictFace f hr) where
  E Sig d := sem.E (toCell D f hr Sig) (belowMap D f hr Sig d)
  orderly Sig d := sem.orderly (toCell D f hr Sig) (belowMap D f hr Sig d)

@[simp] theorem Semantics.restrictFace_E (sem : Semantics D) (Sig : Cell (D.restrictFace f hr))
    (d : (D.restrictFace f hr).below ((D.restrictFace f hr).cell Sig)) :
    (sem.restrictFace f hr).E Sig d = sem.E (toCell D f hr Sig) (belowMap D f hr Sig d) := rfl

/-- Faithful respect of semantics (Def. 2.5.4, both clauses) transports along face
restriction: the restricted labelling `p ∘ toCell` respects the restricted rows.  Locality is
`TransformsTo.reindex` along `belowMap`; availability lifts the witness: the scopes of
restricted cells are the `f`-preimages of the scopes of the underlying cells, so an inclusion of
restricted scopes is an inclusion of the underlying scopes, the paper's witness `Xi` has the
graded index of the underlying cell of `Xi₀`, hence is visible, hence is `toCell` of a restricted
cell (`exists_toCell_eq`), whose pulled-back index is that of `Xi₀` (`pullCell_congr`). -/
theorem RespectsSemantics.restrictFace {sem : Semantics D} {p : Cell D → ExtOrd}
    (h : RespectsSemantics sem p) (f : Fin m ↪ Fin n) (hr : Finset.univ.image f ∈ D.plan) :
    RespectsSemantics (sem.restrictFace f hr) (fun i => p (toCell D f hr i)) where
  orderly i := h.orderly (toCell D f hr i)
  locality Sig := (h.locality (toCell D f hr Sig)).reindex (belowMap D f hr Sig)
  availability Sig Xi₀ hscope hgrade := by
    have hscope' : D.scope (toCell D f hr Sig) ⊆ D.scope (toCell D f hr Xi₀) := by
      rw [← CellScheme.restrictFace.image_scope_restrictFace D f hr Sig,
        ← CellScheme.restrictFace.image_scope_restrictFace D f hr Xi₀]
      exact Finset.image_subset_image hscope
    obtain ⟨Xi', hcell, hle⟩ :=
      h.availability (toCell D f hr Sig) (toCell D f hr Xi₀) hscope' hgrade
    have hvis : D.scope Xi' ⊆ Finset.univ.image f := by
      change (D.cell Xi').1 ⊆ _
      rw [hcell]
      exact CellScheme.restrictFace.scope_toCell_subset D f hr Xi₀
    obtain ⟨Xi, rfl⟩ := CellScheme.restrictFace.exists_toCell_eq D f hr hvis
    exact ⟨Xi, CellScheme.pullCell_congr D f hcell, hle⟩

end RestrictFace

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.VisibilityAlgebra
section _Consolidated_005

/-! # Scalar visibility algebra

General visibility, order, and suppressor facts, independent of semantic
schemes, recoding inventories, model acquisition, and controller examples.
Extracted with the original names and proofs (up to lint-only edits) from
`Repair`, `CountedRecoding`, `CountedEncoding`, `RowCorrectness`, and
`WitnessSplice`, and `CoupledGradeTwoRetune`; those modules retain their
compatibility import surfaces.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-- Self-visibility of a label at threshold `k`, spelled with `extVisibilityReplace`. -/
abbrev SelfVis (k : ℕ) (x : ExtOrd) : Prop := extVisibilityReplace x k k = x

theorem selfVis_mono {k k' : ℕ} {x : ExtOrd} (h : SelfVis k x) (hk : k' ≤ k) :
    SelfVis k' x :=
  extVisReplace_self_of_le h hk

theorem selfVis_min {k : ℕ} {x y : ExtOrd} (hx : SelfVis k x) (hy : SelfVis k y) :
    SelfVis k (min x y) := by
  rcases le_total x y with h | h
  · rwa [min_eq_left h]
  · rwa [min_eq_right h]

theorem selfVis_bot (k : ℕ) : SelfVis k ⊥ := extVisibilityReplace_bot k k

theorem SelfVis.mono {k k' : ℕ} {x : ExtOrd} (h : SelfVis k x) (hle : k' ≤ k) : SelfVis k' x :=
  selfVis_mono h hle

theorem evr_eq_self_of_selfVis {k : ℕ} {x : ExtOrd} (h : SelfVis k x) (i : ℕ) :
    extVisibilityReplace x k i = x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · simp
  · simp
  · unfold SelfVis at h
    rw [extVisibilityReplace_ofOrd, ofOrd_inj] at h
    rw [extVisibilityReplace_ofOrd, ofOrd_inj]
    unfold visibilityReplace at h ⊢
    split_ifs with hfp
    · rw [ite_eq_left hfp] at h
      exfalso
      unfold ordinalReplace at h
      have := congrArg finitePart h
      rw [finitePart_limitPart_add_nat] at this
      omega
    · rfl

theorem extVisibilityReplace_of_le_finitePart {α : Ordinal.{0}} {k : ℕ} (h : k ≤ finitePart α)
    (i : ℕ) :
    extVisibilityReplace (ofOrd α) k i = ofOrd α := by
  rw [extVisibilityReplace_ofOrd, visibilityReplace, ite_eq_right (not_lt.mpr h)]

theorem extVisibilityReplace_of_finitePart_lt {α : Ordinal.{0}} {k : ℕ} (h : finitePart α < k)
    (i : ℕ) :
    extVisibilityReplace (ofOrd α) k i = ofOrd (limitPart α + i) := by
  rw [extVisibilityReplace_ofOrd, visibilityReplace, ite_eq_left h]; rfl

theorem limitPart_add_finitePart (α : Ordinal.{0}) : limitPart α + finitePart α = α :=
  decomposition α

/-- Visibility replacement at threshold `N` with offset `i ≤ N` does not push a label above a
self-visible-at-`N` bound it lies below. -/
theorem extVisibilityReplace_le_of_le_selfVis {x y : ExtOrd} {N i : ℕ} (hi : i ≤ N)
    (hy : extVisibilityReplace y N N = y) (hxy : x ≤ y) :
    extVisibilityReplace x N i ≤ y := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · simp
  · rw [extVisibilityReplace_top]; exact hxy
  · rcases ExtOrd.cases y with rfl | rfl | ⟨δ, rfl⟩
    · exact absurd hxy (not_ofOrd_le_bot β)
    · exact le_top
    · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
      rw [extVisibilityReplace_self_iff] at hy
      rcases hy with h | h | ⟨δ', hδ, hN⟩
      · exact absurd h (ofOrd_ne_bot δ)
      · exact absurd h (ofOrd_ne_top δ)
      · rw [ofOrd_inj] at hδ; subst hδ
        exact visReplace_le_of_le_selfVis (ofOrd_le_ofOrd.mp hxy) hN hi

/-- The antitone suppressor is bounded below at grade `≤ N` by its value at `N`. -/
theorem suppressor_le_of_grade_le {g : ℕ → ExtOrd} (hanti : ∀ n m : ℕ, n < m → g m ≤ g n)
    {k N : ℕ} (hk : k ≤ N) : g N ≤ g k := by
  rcases hk.lt_or_eq with hlt | heq
  · exact hanti _ _ hlt
  · rw [heq]

/-- Between distinct limit parts there is room for a whole block. -/
theorem lt_limitPart_of_limitPart_lt {ξ α : Ordinal.{0}} (h : limitPart ξ < limitPart α) :
    ξ < limitPart α := by
  unfold limitPart at h ⊢
  have hq : ξ / Ordinal.omega0 < α / Ordinal.omega0 := by
    by_contra hcon
    rw [not_lt] at hcon
    exact absurd h (not_lt.mpr (mul_le_mul_right hcon _))
  have h1 : Ordinal.omega0 * (ξ / Ordinal.omega0 + 1) ≤ Ordinal.omega0 * (α / Ordinal.omega0) :=
    mul_le_mul_right (Order.add_one_le_of_lt hq) _
  refine lt_of_lt_of_le ?_ h1
  rw [mul_add_one]
  calc ξ = limitPart ξ + ↑(finitePart ξ) := (decomposition ξ).symm
    _ < limitPart ξ + Ordinal.omega0 :=
      add_lt_add_right (Ordinal.natCast_lt_omega0 _) _

/-! ## Visibility replacement is monotone -/

theorem visibilityReplace_mono {α β : Ordinal.{0}} (h : α ≤ β) {k i : ℕ} (hi : i ≤ k) :
    visibilityReplace α k i ≤ visibilityReplace β k i := by
  unfold visibilityReplace
  split_ifs with ha hb hb
  · exact add_le_add (limitPart_mono h) le_rfl
  · unfold ordinalReplace
    rw [not_lt] at hb
    calc limitPart α + (i : Ordinal) ≤ limitPart β + (k : Ordinal) :=
          add_le_add (limitPart_mono h) (by exact_mod_cast hi)
      _ ≤ limitPart β + (finitePart β : Ordinal) := add_le_add_right (by exact_mod_cast hb) _
      _ = β := decomposition β
  · unfold ordinalReplace
    rw [not_lt] at ha
    have hlt : limitPart α < limitPart β := by
      rcases lt_or_eq_of_le (limitPart_mono h) with hlt | heq
      · exact hlt
      · exfalso
        have : β < α := by
          calc β = limitPart β + ↑(finitePart β) := (decomposition β).symm
            _ = limitPart α + ↑(finitePart β) := by rw [heq]
            _ < limitPart α + ↑(finitePart α) := add_lt_add_right
                (Nat.cast_lt.mpr (lt_of_lt_of_le hb ha) :
                  ((finitePart β : ℕ) : Ordinal) < (finitePart α : ℕ)) _
            _ = α := decomposition α
        exact absurd h (not_le.mpr this)
    exact le_trans (le_of_lt (lt_limitPart_of_limitPart_lt hlt)) le_self_add
  · exact h

theorem evr_mono {x y : ExtOrd} (h : x ≤ y) {k i : ℕ} (hi : i ≤ k) :
    extVisibilityReplace x k i ≤ extVisibilityReplace y k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot]; exact bot_le
  · rw [top_le_iff.mp h]
  · rcases ExtOrd.cases y with rfl | rfl | ⟨β, rfl⟩
    · exact absurd h (not_ofOrd_le_bot α)
    · rw [extVisibilityReplace_top]; exact le_top
    · rw [extVisibilityReplace_ofOrd, extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
      exact visibilityReplace_mono (ofOrd_le_ofOrd.mp h) hi

theorem extVisibilityReplace_max (x y : ExtOrd) {k i : ℕ} (hi : i ≤ k) :
    extVisibilityReplace (max x y) k i =
      max (extVisibilityReplace x k i) (extVisibilityReplace y k i) := by
  have hm : Monotone (fun z : ExtOrd => extVisibilityReplace z k i) := fun a b h => evr_mono h hi
  exact hm.map_max

/-- A self-visible-at-`N` lower bound survives visibility replacement at threshold `N`. -/
theorem le_extVisibilityReplace_of_selfVis_le {x y : ExtOrd} {N i : ℕ}
    (hy : extVisibilityReplace y N N = y) (hyx : y ≤ x) : y ≤ extVisibilityReplace x N i := by
  rcases ExtOrd.cases y with rfl | rfl | ⟨δ, rfl⟩
  · exact bot_le
  · rw [top_le_iff.mp hyx, extVisibilityReplace_top]
  · rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
    · exact absurd hyx (not_ofOrd_le_bot δ)
    · rw [extVisibilityReplace_top]; exact le_top
    · rw [extVisibilityReplace_ofOrd, ofOrd_le_ofOrd]
      rw [extVisibilityReplace_self_iff] at hy
      obtain ⟨δ', hδ, hN⟩ := (hy.resolve_left (ofOrd_ne_bot δ)).resolve_left (ofOrd_ne_top δ)
      rw [ofOrd_inj] at hδ; subst hδ
      have hβδ := ofOrd_le_ofOrd.mp hyx
      unfold visibilityReplace
      split_ifs with hfp
      · unfold ordinalReplace
        have hlp : limitPart δ < limitPart β := by
          by_contra hle
          push Not at hle
          have heq : limitPart β = limitPart δ := le_antisymm hle (limitPart_mono hβδ)
          have hlt : β < δ := by
            calc β = limitPart β + finitePart β := (decomposition β).symm
              _ = limitPart δ + finitePart β := by rw [heq]
              _ < limitPart δ + finitePart δ := by
                  exact (add_lt_add_iff_left _).mpr
                    (Nat.cast_lt.mpr (lt_of_lt_of_le hfp hN))
              _ = δ := decomposition δ
          exact absurd hβδ (not_le.mpr hlt)
        have hω : limitPart δ + Ordinal.omega0 ≤ limitPart β := by
          unfold limitPart at hlp ⊢
          have hab : δ / Ordinal.omega0 < β / Ordinal.omega0 := by
            by_contra hle
            push Not at hle
            exact absurd hlp (not_lt.mpr (by
              first

                | exact mul_le_mul_right hle _))
          calc Ordinal.omega0 * (δ / Ordinal.omega0) + Ordinal.omega0
              = Ordinal.omega0 * Order.succ (δ / Ordinal.omega0) := (Ordinal.mul_succ _ _).symm
            _ ≤ Ordinal.omega0 * (β / Ordinal.omega0) := by
                first

                  | exact mul_le_mul_right (Order.succ_le_of_lt hab) _
        have hδlt : δ < limitPart β + i := by
          calc δ = limitPart δ + finitePart δ := (decomposition δ).symm
            _ < limitPart δ + Ordinal.omega0 :=
                (add_lt_add_iff_left _).mpr (Ordinal.natCast_lt_omega0 _)
            _ ≤ limitPart β := hω
            _ ≤ limitPart β + i := le_self_add
        exact hδlt.le
      · exact hβδ

/-- Visibility replacement of a nonbottom label is nonbottom. -/
theorem extVisibilityReplace_ne_bot {a : ExtOrd} (ha : a ≠ ⊥) (k i : ℕ) :
    extVisibilityReplace a k i ≠ ⊥ := by
  rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
  · exact absurd rfl ha
  · rw [extVisibilityReplace_top]; exact top_ne_bot
  · rw [extVisibilityReplace_ofOrd]; exact ofOrd_ne_bot _

/-- Visibility replacement above a `k`-visible ordinal cutoff stays strictly above it. -/
theorem visReplace_gt_of_gt {ξ α : Ordinal.{0}} {k i : ℕ} (hk : k ≤ finitePart ξ) (hα : ξ < α) :
    ξ < visibilityReplace α k i := by
  unfold visibilityReplace
  split_ifs with hfp
  · unfold ordinalReplace
    have hlp : limitPart ξ ≤ limitPart α := limitPart_mono hα.le
    rcases lt_or_eq_of_le hlp with hlt | heq
    · exact lt_of_lt_of_le (lt_limitPart_of_limitPart_lt hlt) le_self_add
    · exfalso
      have h3 : α < ξ := by
        calc α = limitPart α + ↑(finitePart α) := (decomposition α).symm
          _ = limitPart ξ + ↑(finitePart α) := by rw [heq]
          _ < limitPart ξ + ↑(finitePart ξ) := add_lt_add_right
              (Nat.cast_lt.mpr (lt_of_lt_of_le hfp hk) :
                ((finitePart α : ℕ) : Ordinal) < (finitePart ξ : ℕ)) _
          _ = ξ := decomposition ξ
      exact absurd hα (not_lt.mpr h3.le)
  · exact hα

theorem visReplace_eq (α : Ordinal.{0}) (k i : ℕ) :
    visibilityReplace α k i =
      limitPart α + ((if finitePart α < k then i else finitePart α : ℕ) : Ordinal) := by
  unfold visibilityReplace
  split_ifs with h
  · rfl
  · exact (decomposition α).symm

end VaughtConjecture.Knight

end

end _Consolidated_005
